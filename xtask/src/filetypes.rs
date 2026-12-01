//! The icons of the file types BeeZip registers on Windows: Windows 11's own blank page, with
//! BeeZip's comb cell on it (the comb rosette for `.bhive`, BeeZip's own format) and, from 48 px
//! up, the extension written across its foot. `dist` renders them into `target/dist/filetypes`
//! for the installer (`<ext>.ico`) and the Microsoft Store package (`store/`), and
//! `cargo xtask file-icons` renders them anywhere to look at.
//!
//! - **The page** is Windows' blank-file icon at each size, measured from what the shell draws, so
//!   archives sit beside every other file in Explorer.
//! - **Each size is drawn for itself:** 16 px (an amber cell with an ink body: the bee is too small
//!   to draw), 32 px (also rendered at 24), 48 px and 256 px. The labels fit only from 48 px up.
//! - **The letters are strokes** ([`LETTERS`]), BeeZip's own rounded capitals, so no font is
//!   needed and every machine renders them alike.
//! - **A file's icon follows its last extension:** a `.tar.gz` shows GZ. A label too long for the
//!   page has a short form ([`label`]).
//!
//! The Store package's icons are plain `targetsize` images: for a file type's logo Explorer takes
//! those, draws them as they are, and passes over `altform-unplated` ones; with `scale` images
//! only, Extra large icons come out tiny (a test package showed all three on Windows 11 26300).
//! Every logo needs an image for the default context, which `targetsize-256` is, or Windows
//! refuses to register the package (0x80073B0C).

use std::io::Cursor;
use std::path::Path;

use anyhow::{Context, bail};

use crate::icons::tauri_icon;

/// The sizes an `.ico` holds, in pixels, each drawn for itself except 24, the 32 px drawing.
pub const ICO_SIZES: [u32; 5] = [16, 24, 32, 48, 256];

/// The Store package's logos for a file type: `<ext>.targetsize-<n>.png`, in this folder of
/// its `Assets`.
pub const STORE_DIR: &str = "FileTypes";

/// A letter of the labels: its width and its centreline, on a cap height of 14 units with y
/// down, stroked [`STROKE`] wide with round caps and joins. Arcs have a radius of about 4, so
/// the round letters are stadiums.
const LETTERS: &[(char, f64, &str)] = &[
    ('A', 8.0, "M0 14 L4 0 L8 14 M1.5 9 H6.5"),
    (
        'B',
        8.5,
        "M0 0 V14 H5 A3.5 3.5 0 0 0 5 7 H0 M0 7 H4.5 A3.5 3.5 0 0 0 4.5 0 H0",
    ),
    ('C', 8.0, "M8 4 A4 4 0 0 0 0 4 V10 A4 4 0 0 0 8 10"),
    ('D', 8.0, "M0 0 V14 H4 A4 4 0 0 0 8 10 V4 A4 4 0 0 0 4 0 Z"),
    ('E', 7.5, "M7.5 0 H0 V14 H7.5 M0 7 H6"),
    ('F', 7.5, "M7.5 0 H0 V14 M0 7 H6"),
    (
        'G',
        8.0,
        "M8 4 A4 4 0 0 0 0 4 V10 A4 4 0 0 0 8 10 V7.5 H4.5",
    ),
    ('H', 8.0, "M0 0 V14 M8 0 V14 M0 7 H8"),
    ('I', 0.0, "M0 0 V14"),
    ('J', 7.0, "M7 0 V10 A3.5 3.5 0 0 1 0 10"),
    ('K', 8.5, "M0 0 V14 M8.5 0 L0 8.5 M3.4 5.4 L8.5 14"),
    ('L', 7.0, "M0 0 V14 H7"),
    ('M', 10.0, "M0 14 V0 L5 9 L10 0 V14"),
    ('N', 8.0, "M0 14 V0 L8 14 V0"),
    ('O', 8.0, "M0 4 A4 4 0 0 1 8 4 V10 A4 4 0 0 1 0 10 Z"),
    ('P', 8.25, "M0 14 V0 H4.5 A3.75 3.75 0 0 1 4.5 7.5 H0"),
    (
        'Q',
        8.0,
        "M0 4 A4 4 0 0 1 8 4 V10 A4 4 0 0 1 0 10 Z M5 10.5 L8.5 14",
    ),
    (
        'R',
        8.25,
        "M0 14 V0 H4.5 A3.75 3.75 0 0 1 4.5 7.5 H0 M4.5 7.5 L8.25 14",
    ),
    ('S', 7.5, "M7.5 3 A3.5 3.5 0 1 0 4 7 A3.5 3.5 0 1 1 0.5 11"),
    ('T', 8.0, "M0 0 H8 M4 0 V14"),
    ('U', 8.0, "M0 0 V10 A4 4 0 0 0 8 10 V0"),
    ('V', 8.0, "M0 0 L4 14 L8 0"),
    ('W', 11.0, "M0 0 L2.75 14 L5.5 3 L8.25 14 L11 0"),
    ('X', 8.0, "M0 0 L8 14 M8 0 L0 14"),
    ('Y', 8.0, "M0 0 L4 7 L8 0 M4 7 V14"),
    ('Z', 8.0, "M0 0 H8 L0 14 H8"),
    (
        '0',
        6.5,
        "M0 3.25 A3.25 3.25 0 0 1 6.5 3.25 V10.75 A3.25 3.25 0 0 1 0 10.75 Z",
    ),
    ('1', 4.0, "M0.5 3 L4 0 V14"),
    (
        '2',
        7.6,
        "M0 4 A3.8 3.8 0 0 1 7.6 4 Q7.6 6 5.8 7.8 L0 14 H7.6",
    ),
    (
        '3',
        7.6,
        "M0.4 2.2 A3.5 3.5 0 1 1 3.8 7 A3.5 3.5 0 1 1 0.4 11.8",
    ),
    ('4', 8.5, "M6 14 V0 L0 9.5 H8.5"),
    ('5', 7.8, "M7.4 0 H0.6 V6 H3.8 A4 4 0 0 1 3.8 14 H0.2"),
    (
        '6',
        8.0,
        "M7 0 H4 A4 4 0 0 0 0 4 V10 A4 4 0 0 0 8 10 A4 4 0 0 0 4 6 H0",
    ),
    ('7', 8.0, "M0 0 H8 L3 14"),
    (
        '8',
        8.0,
        "M4 0 A3.5 3.5 0 1 1 4 7 A3.5 3.5 0 1 1 4 0 M4 7 A4 3.5 0 1 1 4 14 A4 3.5 0 1 1 4 7",
    ),
    (
        '9',
        8.0,
        "M1 14 H4 A4 4 0 0 0 8 10 V4 A4 4 0 0 0 0 4 A4 4 0 0 0 4 8 H8",
    ),
];
/// The letters' stroke, in letter units.
const STROKE: f64 = 3.0;
/// From one letter's right edge to the next one's left, in letter units, centrelines: a visual
/// gap of 1.8.
const GAP: f64 = 4.8;

/// The label for `ext`: its letters in capitals, with a short form where they'd overflow the
/// page.
pub fn label(ext: &str) -> String {
    match ext {
        "squashfs" => "SQFS".to_owned(),
        _ => ext.to_ascii_uppercase(),
    }
}

/// The width of `text`'s centrelines, in letter units, or the first character with no letter.
fn text_width(text: &str) -> Result<f64, char> {
    let mut width = 0.0;
    for (i, c) in text.chars().enumerate() {
        let (_, w, _) = LETTERS.iter().find(|(l, _, _)| *l == c).ok_or(c)?;
        width += w + if i > 0 { GAP } else { 0.0 };
    }
    Ok(width)
}

/// `text` stroked in `colour`, centred on (`cx`, `cy`), its letters `height` tall strokes
/// included; and its width from centreline to centreline, in pixels.
fn letters(
    text: &str,
    cx: f64,
    cy: f64,
    height: f64,
    colour: &str,
) -> anyhow::Result<(String, f64)> {
    let scale = height / (14.0 + STROKE);
    let width = text_width(text).map_err(|c| anyhow::anyhow!("no letter for {c:?} in {text:?}"))?;
    let mut x = -width / 2.0;
    let mut paths = String::new();
    for c in text.chars() {
        let (_, w, d) = LETTERS
            .iter()
            .find(|(l, _, _)| *l == c)
            .expect("checked above");
        paths.push_str(&format!(
            r#"<path transform="translate({x:.2} 0)" d="{d}"/>"#
        ));
        x += w + GAP;
    }
    Ok((
        format!(
            r#"<g transform="translate({cx} {cy}) scale({scale:.4}) translate(0 -7)" fill="none" stroke="{colour}" stroke-width="{STROKE}" stroke-linecap="round" stroke-linejoin="round">{paths}</g>"#
        ),
        width * scale,
    ))
}

/// Windows 11's blank page at one size, in pixels: its edges, the fold's size and the
/// outline's width.
struct Page {
    left: f64,
    top: f64,
    right: f64,
    bottom: f64,
    fold: f64,
    line: f64,
}

impl Page {
    fn svg(&self) -> String {
        let Page {
            left: l,
            top: t,
            right: r,
            bottom: b,
            fold: f,
            line: w,
        } = self;
        format!(
            r##"<path d="M{l} {t} H{} L{r} {} V{b} H{l} Z" fill="#FAFAFA" stroke="#797774" stroke-width="{w}" stroke-linejoin="round"/><path d="M{} {t} V{} H{r}" fill="none" stroke="#797774" stroke-width="{w}" stroke-linejoin="round"/>"##,
            r - f,
            t + f,
            r - f,
            t + f,
        )
    }
}

const PAGE_256: Page = Page {
    left: 46.5,
    top: 18.5,
    right: 209.5,
    bottom: 237.5,
    fold: 48.5,
    line: 3.0,
};
const PAGE_48: Page = Page {
    left: 7.5,
    top: 2.5,
    right: 40.5,
    bottom: 45.5,
    fold: 9.5,
    line: 1.0,
};
const PAGE_32: Page = Page {
    left: 5.5,
    top: 1.5,
    right: 26.5,
    bottom: 30.5,
    fold: 6.5,
    line: 1.0,
};
const PAGE_16: Page = Page {
    left: 2.5,
    top: 0.5,
    right: 13.5,
    bottom: 15.5,
    fold: 4.0,
    line: 1.0,
};

/// The marks, from `packaging/brand`: the app icon's art (its cell and bee) and the comb
/// rosette's cells, each on a 120-unit grid.
pub struct Marks {
    cell: String,
    comb: String,
}

impl Marks {
    pub fn read(root: &Path) -> anyhow::Result<Marks> {
        let read = |name: &str| {
            let path = root.join("packaging/brand").join(name);
            std::fs::read_to_string(&path).with_context(|| format!("reading {}", path.display()))
        };
        Ok(Marks {
            cell: inner(&read("app-icon.svg")?).context("app-icon.svg has no <svg> element")?,
            comb: between(&read("comb-rosette.svg")?, r#"<g id="cells">"#, "</g>")
                .context(r#"comb-rosette.svg has no <g id="cells">"#)?
                .to_owned(),
        })
    }

    fn for_ext(&self, ext: &str) -> (&str, bool) {
        if ext == "bhive" {
            (&self.comb, true)
        } else {
            (&self.cell, false)
        }
    }
}

/// What's between `start` and the next `end`.
fn between<'a>(text: &'a str, start: &str, end: &str) -> Option<&'a str> {
    let from = text.find(start)? + start.len();
    let to = from + text[from..].find(end)?;
    Some(&text[from..to])
}

/// An SVG document's content, without its title and comments.
fn inner(svg: &str) -> Option<String> {
    let open = svg.find("<svg")?;
    let from = open + svg[open..].find('>')? + 1;
    let to = svg.rfind("</svg>")?;
    let mut body = svg[from..to].to_owned();
    for (start, end) in [("<title>", "</title>"), ("<!--", "-->")] {
        while let Some(at) = body.find(start) {
            let stop = at + body[at..].find(end)? + end.len();
            body.replace_range(at..stop, "");
        }
    }
    Some(body)
}

/// `mark` (120 units square) scaled by `scale` and centred on (`cx`, `cy`).
fn place(mark: &str, cx: f64, cy: f64, scale: f64) -> String {
    format!(
        r#"<g transform="translate({:.2} {:.2}) scale({scale})">{mark}</g>"#,
        cx - 60.0 * scale,
        cy - 60.0 * scale
    )
}

fn document(size: u32, body: &str) -> String {
    format!(
        r#"<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {size} {size}" width="{size}" height="{size}">{body}</svg>"#
    )
}

/// The icon of `ext` drawn for `size` pixels (16, 32, 48 or 256), as an SVG document.
pub fn svg(marks: &Marks, ext: &str, size: u32) -> anyhow::Result<String> {
    let (mark, comb) = marks.for_ext(ext);
    let body = match size {
        256 => {
            let mark = place(mark, 128.0, 120.0, if comb { 1.2 } else { 0.85 });
            let (text, width) = letters(&label(ext), 128.0, 206.0, 20.0, "#FFFFFF")?;
            let band = (width + 28.0).max(64.0);
            format!(
                r##"{}{mark}<rect x="{:.2}" y="189" width="{band:.2}" height="34" rx="7" fill="#1F2023"/>{text}"##,
                PAGE_256.svg(),
                128.0 - band / 2.0,
            )
        }
        48 => {
            let mark = place(mark, 24.0, 19.0, if comb { 0.2 } else { 0.15 });
            let (text, width) = letters(&label(ext), 24.0, 38.5, 7.2, "#FFFFFF")?;
            let band = (width + 5.0).clamp(14.0, 31.0);
            format!(
                r##"{}{mark}<rect x="{:.2}" y="33" width="{band:.2}" height="11" rx="2" fill="#1F2023"/>{text}"##,
                PAGE_48.svg(),
                24.0 - band / 2.0,
            )
        }
        32 => format!(
            "{}{}",
            PAGE_32.svg(),
            place(mark, 16.0, 19.0, if comb { 0.22 } else { 0.155 })
        ),
        16 if comb => format!("{}{}", PAGE_16.svg(), place(mark, 8.0, 9.6, 0.105)),
        // The bee is too small to draw: an amber cell with an ink body.
        16 => format!(
            r##"{}<polygon points="8,5.2 11.7,7.35 11.7,11.65 8,13.8 4.3,11.65 4.3,7.35" fill="#E0A21A"/><ellipse cx="8" cy="9.6" rx="1.4" ry="2.4" fill="#1F2023"/>"##,
            PAGE_16.svg()
        ),
        _ => bail!("file icons are drawn at 16, 32, 48 and 256 px, not {size}"),
    };
    Ok(document(size, &body))
}

/// Renders the icons of `exts` into `out`, emptied first: `<ext>.ico` ([`ICO_SIZES`]) and
/// `store/<ext>.targetsize-<n>.png`. The 16 and 32 px drawings are shared (one with the cell,
/// one with the comb), so they're rendered once.
pub fn render(root: &Path, exts: &[String], out: &Path) -> anyhow::Result<()> {
    if out.exists() {
        std::fs::remove_dir_all(out).with_context(|| format!("emptying {}", out.display()))?;
    }
    let (work, store) = (out.join("work"), out.join("store"));
    std::fs::create_dir_all(&store)?;
    let marks = Marks::read(root)?;
    // Draws `ext` at `size` and renders it at `pixels`, into a folder of its own.
    let draw =
        |name: &str, ext: &str, size: u32, pixels: &[u32]| -> anyhow::Result<std::path::PathBuf> {
            let dir = work.join(name);
            std::fs::create_dir_all(&dir)?;
            let source = dir.join("icon.svg");
            std::fs::write(&source, svg(&marks, ext, size)?)?;
            tauri_icon(root, &source, &dir, pixels)?;
            Ok(dir)
        };
    let mut small = std::collections::HashMap::new();
    for (kind, ext) in [("cell", "zip"), ("comb", "bhive")] {
        small.insert(
            kind,
            (
                draw(&format!("{kind}-16"), ext, 16, &[16])?,
                draw(&format!("{kind}-32"), ext, 32, &[24, 32])?,
            ),
        );
    }
    println!("rendering {} file icons", exts.len());
    for ext in exts {
        let (s16, s32) = &small[if ext == "bhive" { "comb" } else { "cell" }];
        let s48 = draw(&format!("{ext}-48"), ext, 48, &[48])?;
        let s256 = draw(&format!("{ext}-256"), ext, 256, &[256])?;
        let mut ico = ico::IconDir::new(ico::ResourceType::Icon);
        for size in ICO_SIZES {
            let dir = match size {
                16 => s16,
                24 | 32 => s32,
                48 => &s48,
                _ => &s256,
            };
            let png = dir.join(format!("{size}x{size}.png"));
            let bytes =
                std::fs::read(&png).with_context(|| format!("Tauri made no {}", png.display()))?;
            let image = ico::IconImage::read_png(Cursor::new(&bytes))
                .with_context(|| format!("reading {}", png.display()))?;
            ico.add_entry(ico::IconDirEntry::encode(&image)?);
            std::fs::write(store.join(format!("{ext}.targetsize-{size}.png")), &bytes)?;
        }
        let mut bytes = Vec::new();
        ico.write(&mut bytes)?;
        std::fs::write(out.join(format!("{ext}.ico")), bytes)?;
    }
    std::fs::remove_dir_all(&work)?;
    // Every letter, to look at.
    let all: String = LETTERS.iter().map(|(c, _, _)| *c).collect();
    let (text, width) = letters(&all, 0.0, 30.0, 34.0, "#1F2023")?;
    let w = (width + 40.0).ceil();
    std::fs::write(
        out.join("letters.svg"),
        format!(
            r##"<svg xmlns="http://www.w3.org/2000/svg" viewBox="{} 0 {w} 60" width="{w}" height="60"><rect x="{}" width="{w}" height="60" fill="#FFFFFF"/>{text}</svg>"##,
            -w / 2.0,
            -w / 2.0
        ),
    )?;
    Ok(())
}

/// `cargo xtask file-icons [DIR]`: every Windows file type's icon, rendered into `DIR`
/// (`target/file-icons` by default), to look at.
pub fn run(out: Option<&str>) -> anyhow::Result<()> {
    let root = crate::codegen::workspace_root();
    let out = out.map_or_else(|| root.join("target/file-icons"), |o| root.join(o));
    let exts = windows_exts()?;
    render(&root, &exts, &out)?;
    println!("wrote {} file icons to {}", exts.len(), out.display());
    Ok(())
}

/// The extensions BeeZip registers on Windows, one icon each.
pub fn windows_exts() -> anyhow::Result<Vec<String>> {
    crate::dist::associations(crate::dist::Os::Windows)?
        .iter()
        .map(|a| {
            a["ext"][0]
                .as_str()
                .map(str::to_owned)
                .context("an association without an extension")
        })
        .collect()
}

#[cfg(test)]
mod tests {
    #![allow(clippy::unwrap_used)]

    use super::*;
    use crate::codegen::workspace_root;

    #[test]
    fn every_registered_extension_has_a_label_that_fits() {
        let exts = windows_exts().unwrap();
        assert!(exts.len() > 40, "{exts:?}");
        for ext in &exts {
            let text = label(ext);
            let width = text_width(&text).unwrap_or_else(|c| panic!("no letter for {c:?} ({ext})"));
            // On the 256 px page's band (at most 150 wide, the page being 163 inside) and the 48
            // px one's (31 wide, the page 33), strokes included.
            let at = |height: f64| (width + STROKE) * height / (14.0 + STROKE);
            assert!(at(20.0) + 28.0 <= 150.0, "{ext}: {} px at 256", at(20.0));
            assert!(at(7.2) <= 29.0, "{ext}: {} px at 48", at(7.2));
        }
    }

    #[test]
    fn every_letter_and_digit_is_drawn_once() {
        let mut chars: Vec<char> = LETTERS.iter().map(|(c, _, _)| *c).collect();
        chars.sort_unstable();
        chars.dedup();
        assert_eq!(chars.len(), LETTERS.len(), "a letter is drawn twice");
        let wanted: Vec<char> = ('0'..='9').chain('A'..='Z').collect();
        assert_eq!(chars, wanted);
    }

    #[test]
    fn labels_are_capitals_with_short_forms() {
        assert_eq!(label("7z"), "7Z");
        assert_eq!(label("bhive"), "BHIVE");
        assert_eq!(label("squashfs"), "SQFS");
    }

    #[test]
    fn each_size_is_drawn_for_itself() {
        let marks = Marks::read(&workspace_root()).unwrap();
        let zip = svg(&marks, "zip", 256).unwrap();
        assert!(
            zip.starts_with(r#"<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 256 256""#)
        );
        assert!(
            zip.contains(r#"<path d="M46.5 18.5 H161 L209.5 67 V237.5 H46.5 Z""#),
            "{zip}"
        );
        assert!(zip.contains("<ellipse"), "the app icon's bee: {zip}");
        assert!(!zip.contains("<title>") && !zip.contains("<!--"), "{zip}");
        assert_eq!(
            zip.matches("<path transform=").count(),
            3,
            "Z, I and P: {zip}"
        );
        let bhive = svg(&marks, "bhive", 48).unwrap();
        assert_eq!(
            bhive.matches("<polygon").count(),
            7,
            "the comb's cells: {bhive}"
        );
        assert_eq!(
            bhive.matches("<path transform=").count(),
            5,
            "BHIVE: {bhive}"
        );
        // No label at 32 and 16 px.
        for size in [16, 32] {
            assert!(
                !svg(&marks, "zip", size)
                    .unwrap()
                    .contains("<path transform=")
            );
        }
        assert!(svg(&marks, "zip", 64).is_err());
    }
}
