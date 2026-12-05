//! The Microsoft Store package (docs/M12.md §2): `bundle/store/BeeZip_<V>_<arch>.msix` (`x64` or
//! `arm64`, docs/M20.md §3.1), the installer's programs with a full manifest (`packaging/windows/store/AppxManifest.xml`), the
//! logos `xtask icons` makes and a `resources.pri` indexing them. `dist` builds it on Windows from
//! the portable copy's staged files, so a signed build's programs are signed in it too.
//!
//! The package itself is never signed: Microsoft signs it after certification, under Partner
//! Center's publisher, which no certificate of ours has. The layout stays beside it, so
//! `Add-AppxPackage -Register <layout>\AppxManifest.xml` installs it under Developer Mode.

use std::path::{Path, PathBuf};
use std::process::Command;

use anyhow::{Context, bail};
use beezip_commands::shell::store;
use beezip_menu::clsid;
use serde_json::Value;

use crate::dist::{Arch, Os, associations};
use crate::filetypes::{ICO_SIZES, STORE_DIR};
use crate::icons::{STORE_ASSETS, STORE_ASSETS_DIR};
use crate::locales;
use crate::sparse::{package_version, run, sdk_tool};

/// The manifest's template.
const TEMPLATE: &str = "packaging/windows/store/AppxManifest.xml";
/// makepri's config: one `resources.pri`, no resource packages.
const PRI_CONFIG: &str = "packaging/windows/store/priconfig.xml";
/// The installer's documents that go in, beside the programs. The portable copy's README is
/// about unzipping it, so it stays out.
const DOCUMENTS: [&str; 3] = ["LICENSE-MIT", "LICENSE-APACHE", "THIRD_PARTY_NOTICES.md"];

/// The package's name, beside the installer's `BeeZip_<V>_<arch>-setup.exe`.
pub fn msix_name(version: &str, arch: Arch) -> String {
    format!("BeeZip_{version}_{}.msix", arch.name())
}

/// Whether `version` can be a Store version. A package version drops a pre-release's suffix, so
/// `0.7.0-rc.1` would be `0.7.0.0`, the release's own number in the Store.
pub fn has_store_version(version: &str) -> bool {
    !version.contains(['-', '+'])
}

/// One `uap:FileTypeAssociation` per association `dist` gives the installer. A name must be
/// lowercase letters, digits and `-`, starting with a letter: `7z` is `x7z`, `001` is `x001`.
/// Each names the Store preview as its preview handler (docs/M16.md §4.2), after its file types
/// as the schema orders them.
fn associations_xml(associations: &[Value]) -> anyhow::Result<String> {
    let preview = bare(clsid::STORE_PREVIEW);
    let mut out = Vec::new();
    for a in associations {
        for ext in a["ext"].as_array().into_iter().flatten() {
            let ext = ext
                .as_str()
                .context("an association's extension isn't a string")?
                .to_ascii_lowercase();
            let name = association_name(&ext);
            // Its name in each language is in resources.pri (`resw`).
            let description = format!("ms-resource:{}", type_resource(&ext));
            out.push(format!(
                "        <uap:Extension Category=\"windows.fileTypeAssociation\">\n\
                 \x20         <uap:FileTypeAssociation Name=\"{name}\">\n\
                 \x20           <uap:DisplayName>{}</uap:DisplayName>\n\
                 \x20           <uap:Logo>Assets\\{STORE_DIR}\\{}.png</uap:Logo>\n\
                 \x20           <uap:SupportedFileTypes><uap:FileType>.{}</uap:FileType></uap:SupportedFileTypes>\n\
                 \x20           <desktop2:DesktopPreviewHandler Clsid=\"{preview}\" />\n\
                 \x20         </uap:FileTypeAssociation>\n\
                 \x20       </uap:Extension>",
                xml_text(&description),
                xml_text(&ext),
                xml_text(&ext),
            ));
        }
    }
    if out.is_empty() {
        bail!("no file associations for the Store package");
    }
    Ok(out.join("\n"))
}

/// A file type's name in the manifest: lowercase letters, digits and `-`, starting with a letter.
fn association_name(ext: &str) -> String {
    let mut name: String = ext
        .chars()
        .map(|c| if c.is_ascii_alphanumeric() { c } else { '-' })
        .collect();
    if !name.starts_with(|c: char| c.is_ascii_alphabetic()) {
        name.insert(0, 'x');
    }
    name
}

/// The string resource with a file type's name: `Type_x7z`.
fn type_resource(ext: &str) -> String {
    format!("Type_{}", association_name(ext).replace('-', "_"))
}

/// The `<Resource>` of each language the package has (docs/M19.md §4).
fn resources_xml() -> String {
    locales::languages()
        .iter()
        .map(|tag| format!("    <Resource Language=\"{}\" />", locales::appx(tag)))
        .collect::<Vec<_>>()
        .join("\n")
}

/// `Strings/<language>/Resources.resw` for each language, under `indexed`: the description,
/// and each file type's name, which the manifest names by `ms-resource:`.
fn write_strings(indexed: &Path) -> anyhow::Result<()> {
    for tag in locales::languages() {
        let mut entries = vec![(
            "Description".to_owned(),
            locales::setup(tag).get("setup-description"),
        )];
        for a in crate::dist::descriptions_in(Os::Windows, tag)? {
            entries.push((type_resource(&a.ext), a.description));
        }
        let dir = indexed.join("Strings").join(locales::appx(tag));
        std::fs::create_dir_all(&dir)?;
        std::fs::write(dir.join("Resources.resw"), resw(&entries))?;
    }
    Ok(())
}

/// A `.resw` file of strings.
fn resw(entries: &[(String, String)]) -> String {
    let mut text = String::from("<?xml version=\"1.0\" encoding=\"utf-8\"?>\n<root>\n");
    for (name, value) in entries {
        text.push_str(&format!(
            "  <data name=\"{}\" xml:space=\"preserve\"><value>{}</value></data>\n",
            xml_text(name),
            xml_text(value)
        ));
    }
    text.push_str("</root>\n");
    text
}

/// A class as a manifest writes it: `E6ACE5B2-5C8B-4F4B-AB86-8A29BE5AAB16`, without braces.
fn bare(class: u128) -> String {
    clsid::braced(class).trim_matches(['{', '}']).to_owned()
}

fn xml_text(s: &str) -> String {
    s.replace('&', "&amp;")
        .replace('<', "&lt;")
        .replace('>', "&gt;")
        .replace('"', "&quot;")
}

/// The manifest for `version` on `arch`, naming `dll` and this version's preview DLL, with
/// `associations` (`dist::associations`).
pub fn manifest(
    root: &Path,
    version: &str,
    arch: Arch,
    dll: &str,
    associations: &[Value],
) -> anyhow::Result<String> {
    let path = root.join(TEMPLATE);
    let template =
        std::fs::read_to_string(&path).with_context(|| format!("reading {}", path.display()))?;
    let text = template
        .replace("{{NAME}}", store::NAME)
        .replace("{{PUBLISHER}}", &xml_text(store::PUBLISHER))
        .replace(
            "{{PUBLISHER_DISPLAY_NAME}}",
            &xml_text(store::PUBLISHER_DISPLAY_NAME),
        )
        .replace("{{VERSION}}", &package_version(version)?)
        .replace("{{ARCH}}", arch.name())
        .replace("{{DLL}}", dll)
        .replace("{{CLSID}}", &bare(clsid::STORE_ROOT))
        .replace("{{CLOSE_CLSID}}", &bare(clsid::STORE_CLOSE))
        .replace("{{PREVIEW_DLL}}", &crate::dist::preview_dll_name(version))
        .replace("{{PREVIEW_CLSID}}", &bare(clsid::STORE_PREVIEW))
        .replace("{{RESOURCES}}", &resources_xml())
        .replace("{{ASSOCIATIONS}}", &associations_xml(associations)?);
    if let Some(at) = text.find("{{") {
        bail!("{} has an unknown placeholder at byte {at}", path.display());
    }
    Ok(text)
}

/// The files `layout` copies from the portable copy's stage: the programs, at the paths the
/// manifest names, and the documents.
pub fn program_files(version: &str) -> Vec<String> {
    let mut files = vec![
        "BeeZip.exe".to_owned(),
        "bin/beezip.exe".to_owned(),
        crate::dist::dll_name(version),
        crate::dist::preview_dll_name(version),
    ];
    files.extend(DOCUMENTS.iter().map(|d| (*d).to_owned()));
    files
}

/// Lays out `arch`'s package in `layout`, emptied first: the programs from `stage` (the portable
/// copy's), the logos, each file type's icons from `file_icons` (`filetypes::render`'s output),
/// the manifest and `resources.pri`. `work` holds the copy of the logos makepri indexes.
pub fn layout(
    root: &Path,
    stage: &Path,
    version: &str,
    arch: Arch,
    layout: &Path,
    work: &Path,
    file_icons: &Path,
) -> anyhow::Result<()> {
    for dir in [layout, work] {
        if dir.exists() {
            std::fs::remove_dir_all(dir).with_context(|| format!("emptying {}", dir.display()))?;
        }
        std::fs::create_dir_all(dir)?;
    }
    for name in program_files(version) {
        let (from, to) = (stage.join(&name), layout.join(&name));
        std::fs::create_dir_all(to.parent().unwrap_or(layout))?;
        std::fs::copy(&from, &to)
            .with_context(|| format!("copying {} to {}", from.display(), to.display()))?;
    }
    // The logos go into the layout, and into a folder of their own for makepri to index, so
    // the index holds the logos and not every program as a resource too.
    let indexed = work.join("indexed");
    for dir in [layout.join("Assets"), indexed.join("Assets")] {
        std::fs::create_dir_all(&dir)?;
        for (name, _) in STORE_ASSETS {
            let from = root.join(STORE_ASSETS_DIR).join(name);
            std::fs::copy(&from, dir.join(name))
                .with_context(|| format!("copying {}: run `cargo xtask icons`", from.display()))?;
        }
    }
    // Each file type's icon, as plain target-size images: what Explorer draws for a file.
    let associations = associations(Os::Windows)?;
    for dir in [layout.join("Assets"), indexed.join("Assets")] {
        let dir = dir.join(STORE_DIR);
        std::fs::create_dir_all(&dir)?;
        for a in &associations {
            let ext = a["ext"][0]
                .as_str()
                .context("an association without an extension")?;
            for size in ICO_SIZES {
                let name = format!("{ext}.targetsize-{size}.png");
                let from = file_icons.join("store").join(&name);
                std::fs::copy(&from, dir.join(&name))
                    .with_context(|| format!("copying {}", from.display()))?;
            }
        }
    }
    write_strings(&indexed)?;
    let manifest_path = layout.join("AppxManifest.xml");
    std::fs::write(
        &manifest_path,
        manifest(
            root,
            version,
            arch,
            &crate::dist::dll_name(version),
            &associations,
        )?,
    )?;

    let makepri = sdk_tool("makepri.exe")?;
    let config = root.join(PRI_CONFIG);
    run(Command::new(&makepri)
        .args(["new", "/pr"])
        .arg(&indexed)
        .arg("/cf")
        .arg(&config)
        .arg("/mn")
        .arg(&manifest_path)
        .arg("/of")
        .arg(layout.join("resources.pri"))
        .arg("/o"))
    .context("makepri new")?;
    // One index: a split one (`resources.scale-200.pri`) belongs in a bundle's resource package.
    for entry in std::fs::read_dir(layout)? {
        let name = entry?.file_name().to_string_lossy().into_owned();
        if name.ends_with(".pri") && name != "resources.pri" {
            bail!("makepri wrote {name} beside resources.pri: check {PRI_CONFIG}");
        }
    }
    Ok(())
}

/// Packs `layout` into `msix`, unsigned. makeappx checks the manifest against the files: the
/// programs, the DLL and the logos must be there.
pub fn pack(layout: &Path, msix: &Path) -> anyhow::Result<()> {
    let makeappx = sdk_tool("makeappx.exe")?;
    if msix.exists() {
        std::fs::remove_file(msix).with_context(|| format!("removing {}", msix.display()))?;
    }
    run(Command::new(&makeappx)
        .args(["pack", "/o", "/d"])
        .arg(layout)
        .arg("/p")
        .arg(msix))
    .context("makeappx pack")
}

/// `arch`'s package for `version` in `out` (`bundle/store`), from the portable copy's `stage` and
/// the file types' icons in `file_icons`, with its layout beside it. A pre-release gets none.
pub fn build(
    root: &Path,
    stage: &Path,
    version: &str,
    arch: Arch,
    out: &Path,
    file_icons: &Path,
) -> anyhow::Result<Option<PathBuf>> {
    if !has_store_version(version) {
        println!("no Store package for {version}: a pre-release has no Store version");
        return Ok(None);
    }
    let layout_dir = out.join("layout");
    layout(
        root,
        stage,
        version,
        arch,
        &layout_dir,
        &out.join("work"),
        file_icons,
    )?;
    let msix = out.join(msix_name(version, arch));
    pack(&layout_dir, &msix)?;
    println!("Store package: {}", msix.display());
    Ok(Some(msix))
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use serde_json::json;

    use super::*;
    use crate::codegen::workspace_root;

    fn sample() -> Vec<Value> {
        vec![
            json!({ "ext": ["7z"], "name": "BeeZip.7z", "description": "7z archive" }),
            json!({ "ext": ["001"], "name": "BeeZip.001", "description": "Split archive, first part" }),
            json!({ "ext": ["tar"], "name": "BeeZip.tar", "description": "Tar & such <archive>" }),
        ]
    }

    #[test]
    fn the_manifest_is_filled_in() {
        let text = manifest(
            &workspace_root(),
            "0.7.0",
            Arch::X64,
            "beezip_shell_0.7.0.dll",
            &sample(),
        )
        .unwrap();
        assert!(text.contains(r#"<Identity Name="CloseConsultingInc.BeeZip" Publisher="CN=B81ECA8F-95E1-4C2B-B747-FE4DA97C8BFC" Version="0.7.0.0" ProcessorArchitecture="x64" />"#));
        assert!(
            text.contains("<PublisherDisplayName>Close Consulting, Inc</PublisherDisplayName>")
        );
        assert!(text.contains(r#"Path="beezip_shell_0.7.0.dll""#));
        assert_eq!(
            text.matches(r#""E6ACE5B2-5C8B-4F4B-AB86-8A29BE5AAB16""#)
                .count(),
            3,
            "the Store root: the class and both verbs"
        );
        assert!(
            !text.contains("03CB0FA0"),
            "never the sparse package's class"
        );
        // "Close" on an open folder's background (docs/M18.md §4): the Store close, in the
        // menu's surrogate, and the background's one verb; never the class the sparse package
        // declares for it.
        assert!(text.contains(
            r#"<com:Class Id="C26CBB3F-C744-4B2A-A246-EDAF7C71D0AB" Path="beezip_shell_0.7.0.dll" ThreadingModel="STA" />"#
        ));
        assert!(text.contains(
            "<desktop5:ItemType Type=\"Directory\\Background\">\n              <desktop5:Verb Id=\"BeeZipClose\" Clsid=\"C26CBB3F-C744-4B2A-A246-EDAF7C71D0AB\" />"
        ));
        assert!(
            !text.contains("02077C5F"),
            "never the sparse package's Close"
        );
        // The preview (docs/M16.md §4.2): the Store's own class, in Windows' preview host, named
        // by every association, and never the installer's class.
        assert!(text.contains(
            r#"<com:SurrogateServer DisplayName="BeeZip archive preview" SystemSurrogate="PreviewHost">"#
        ));
        assert!(text.contains(
            r#"<com:Class Id="DED06BAC-2919-4546-AE1B-722A500EEE44" Path="beezip_preview_0.7.0.dll" ThreadingModel="STA" />"#
        ));
        assert_eq!(
            text.matches(
                r#"<desktop2:DesktopPreviewHandler Clsid="DED06BAC-2919-4546-AE1B-722A500EEE44" />"#
            )
            .count(),
            sample().len()
        );
        assert!(!text.contains("E8CB361A"), "never the installer's preview");
        // Each surrogate in a COM server of its own: beside the preview's, the menu's class
        // didn't register (its menu was missing).
        assert_eq!(text.matches("<com:ComServer>").count(), 2);
        assert_eq!(text.matches("<com:SurrogateServer ").count(), 2);
        assert!(text.contains(r#"IgnorableNamespaces="uap uap5 rescap com desktop2 "#));
        assert!(text.contains(r#"<uap5:ExecutionAlias Alias="beezip.exe" />"#));
        assert_eq!(
            text.matches("<Application ").count(),
            1,
            "the alias is the app's: a hidden application needs Microsoft's waiver (docs/M12.md §14)"
        );
        assert!(!text.contains("AppListEntry"), "docs/M12.md §14");
        assert!(
            !text.contains(r#"Name="unvirtualizedResources""#),
            "decision 1"
        );
        let comment = &text[..text.find("-->").unwrap()];
        assert!(
            !comment.contains("<uap:"),
            "nothing filled into the comment"
        );
        assert!(!text.contains("{{"));
        // Its languages, and its text from resources.pri (docs/M19.md §4).
        assert!(
            text.contains("<Resources>\n    <Resource Language=\"en-us\" />"),
            "{text}"
        );
        assert!(text.contains(r#"Description="ms-resource:Description""#));
    }

    #[test]
    fn associations_get_valid_names_and_escaped_text() {
        let xml = associations_xml(&sample()).unwrap();
        assert!(xml.contains(r#"Name="x7z""#));
        assert!(xml.contains(r#"Name="x001""#));
        assert!(xml.contains(r#"Name="tar""#));
        assert!(xml.contains("<uap:FileType>.001</uap:FileType>"));
        // Each type's name is in resources.pri, in each language (docs/M19.md §4).
        let strings = resw(&[("Type_tar".into(), "Tar & such <archive>".into())]);
        assert!(strings.contains(
            r#"<data name="Type_tar" xml:space="preserve"><value>Tar &amp; such &lt;archive&gt;</value></data>"#
        ), "{strings}");
        assert_eq!(type_resource("tar.gz"), "Type_tar_gz");
        // Each type's own icon, between its name and its extension, as the schema orders them.
        assert!(xml.contains(
            "<uap:DisplayName>ms-resource:Type_x7z</uap:DisplayName>\n            <uap:Logo>Assets\\FileTypes\\7z.png</uap:Logo>\n            <uap:SupportedFileTypes>"
        ), "{xml}");
        assert!(xml.contains(
            "<uap:FileType>.7z</uap:FileType></uap:SupportedFileTypes>\n            <desktop2:DesktopPreviewHandler Clsid=\"DED06BAC-2919-4546-AE1B-722A500EEE44\" />\n          </uap:FileTypeAssociation>"
        ), "{xml}");
        assert!(associations_xml(&[]).is_err());
    }

    /// The package associates exactly what the installer associates.
    #[test]
    fn every_installer_association_is_in_the_manifest() {
        let all = associations(Os::Windows).unwrap();
        let text = manifest(
            &workspace_root(),
            "0.7.0",
            Arch::X64,
            "beezip_shell_0.7.0.dll",
            &all,
        )
        .unwrap();
        let exts: Vec<&str> = all
            .iter()
            .flat_map(|a| a["ext"].as_array().unwrap())
            .map(|e| e.as_str().unwrap())
            .collect();
        assert_eq!(text.matches("<uap:FileType>").count(), exts.len());
        for ext in exts {
            assert!(
                text.contains(&format!("<uap:FileType>.{ext}</uap:FileType>")),
                "{ext}"
            );
        }
    }

    /// Each architecture's package says which it is, and is named for it, as Tauri names the
    /// installers (docs/M20.md §3.1): the Store gives each PC its own.
    #[test]
    fn each_architecture_has_its_own_package() {
        let arm = manifest(
            &workspace_root(),
            "0.7.0",
            Arch::Arm64,
            "beezip_shell_0.7.0.dll",
            &sample(),
        )
        .unwrap();
        assert!(arm.contains(r#"Version="0.7.0.0" ProcessorArchitecture="arm64" />"#));
        assert_eq!(arm.matches("ProcessorArchitecture=").count(), 1);
        assert_eq!(msix_name("0.7.0", Arch::X64), "BeeZip_0.7.0_x64.msix");
        assert_eq!(msix_name("0.7.0", Arch::Arm64), "BeeZip_0.7.0_arm64.msix");
    }

    #[test]
    fn pre_releases_get_no_package() {
        assert!(has_store_version("0.7.0"));
        assert!(!has_store_version("0.7.0-rc.1"));
        assert!(!has_store_version("0.7.0+build.5"));
    }

    #[test]
    fn the_programs_are_where_the_manifest_runs_them() {
        let files = program_files("0.7.0");
        let text = manifest(
            &workspace_root(),
            "0.7.0",
            Arch::X64,
            "beezip_shell_0.7.0.dll",
            &sample(),
        )
        .unwrap();
        assert!(files.contains(&"BeeZip.exe".to_owned()));
        assert!(text.contains(r#"Executable="BeeZip.exe""#));
        assert!(files.contains(&"bin/beezip.exe".to_owned()));
        assert!(text.contains(r#"Executable="bin\beezip.exe""#));
        assert!(files.contains(&"beezip_shell_0.7.0.dll".to_owned()));
        assert!(files.contains(&"beezip_preview_0.7.0.dll".to_owned()));
        assert!(text.contains(r#"Path="beezip_preview_0.7.0.dll""#));
        assert!(!files.iter().any(|f| f == "README.txt"));
    }

    /// Every logo the manifest names exists as a file of `xtask icons`, under some qualifier.
    #[test]
    fn the_manifests_logos_are_made() {
        let text = manifest(
            &workspace_root(),
            "0.7.0",
            Arch::X64,
            "beezip_shell_0.7.0.dll",
            &sample(),
        )
        .unwrap();
        for logo in ["StoreLogo", "Square44x44Logo", "Square150x150Logo"] {
            assert!(text.contains(&format!(r"Assets\{logo}.png")), "{logo}");
            assert!(
                STORE_ASSETS
                    .iter()
                    .any(|(n, _)| n.starts_with(&format!("{logo}."))),
                "{logo}"
            );
        }
        for (name, _) in STORE_ASSETS {
            assert!(
                workspace_root().join(STORE_ASSETS_DIR).join(name).is_file(),
                "{name}"
            );
        }
    }

    /// The taskbar shows a logo without a plate of the accent colour only when the package has
    /// the unplated form for the mode Windows is in: `altform-unplated` in dark mode,
    /// `altform-lightunplated` in light mode. 0.8.0 had the first alone, and in light mode its
    /// taskbar icon sat on a blue square.
    #[test]
    fn every_unplated_logo_has_its_light_mode_twin() {
        let names: Vec<&str> = STORE_ASSETS.iter().map(|(n, _)| *n).collect();
        let dark: Vec<&&str> = names
            .iter()
            .filter(|n| n.contains("_altform-unplated."))
            .collect();
        assert_eq!(dark.len(), 5, "{dark:?}");
        for name in dark {
            let light = name.replace("_altform-unplated.", "_altform-lightunplated.");
            assert!(names.contains(&light.as_str()), "{light} is missing");
            // The same picture: the logo is its own on either taskbar.
            let read = |n: &str| std::fs::read(workspace_root().join(STORE_ASSETS_DIR).join(n));
            assert_eq!(read(name).unwrap(), read(&light).unwrap(), "{light}");
        }
    }
}
