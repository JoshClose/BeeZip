# BeeZip's brand marks

The sources the app's icons and in-app art are made from. Colours are the app's own palette
(`apps/desktop/src/index.css`): amber `#E0A21A`, deep amber `#9A6700`, ink `#1F2023`, cream
`#FBEFCF`, white.

| File | What it is | Where it goes |
|---|---|---|
| `logo.svg` | The logo: a top-down bee in an amber-outlined comb cell. | The installer, About, the README. |
| `app-icon.svg` | The logo with its cell filled white, so the ink bee reads on a dark taskbar, grown until the cell reaches the top and bottom edges, as Windows' app icons do. | Every Windows and Linux app icon from 24 px up, the website's favicon, and the cell on each archive type's icon. |
| `app-icon-margin.svg` | The same at the logo's size, the cell spanning 84% of the height. | macOS's `icon.icns` (Apple's icon grid leaves a margin) and the 150 px tiles, which Windows 10 shows on a plate; the website's header in dark mode. |
| `app-icon-16.svg` | The bee alone, cropped to fill the square, with a white edge for dark taskbars. | The 16 px image in `icon.ico`. |
| `comb-lifted.svg` | Seven comb cells, one lifted out of the rosette: a file leaving the archive. | The job window while it extracts (the cell comes out, again and again, and rests out), and the website. |
| `comb-placing.svg` | The same comb, the ink cell going back into its outlined place: a file going into an archive. | The job window while it compresses or adds (the cell goes in, and rests in), and the website. |
| `comb-rosette.svg` | Seven comb cells, amber and deep amber around an ink centre. | The job window while it tests (the cells glow in turn), the website's loading mark and footer, and `.bhive` files' icon. |

Each is drawn on a 120 × 120 grid with no background, except `app-icon-16.svg`, which crops to
the bee's 88 × 88. The app draws the three combs itself, from the same cells
(`apps/desktop/src/components/CombMark.tsx`, moving in `index.css`), so a change here goes there
too.

## The app's icons

`apps/desktop/src-tauri/icons` and the Store package's logos in `packaging/windows/store/Assets`
are made from `app-icon.svg`, `app-icon-margin.svg` and `app-icon-16.svg`, never edited by hand:

```powershell
pnpm --dir apps/desktop install    # once: Tauri's CLI renders the SVGs
cargo xtask icons                  # rewrites the icons; commit them with the SVG change
```

At 16 px the cell's outline would take the edge pixels and leave the bee about 7 px wide, so
`icon.ico`'s 16 px image is the bee alone. CI runs `cargo xtask icons --check`, which fails when
the committed icons don't match the SVGs.

## File-type icons

Each archive type BeeZip registers on Windows gets its own icon: Windows 11's blank page, with
the app icon's cell on it (the comb rosette for `.bhive`) and, from 48 px up, the extension
across its foot (`.squashfs` says SQFS). A file's icon follows its last extension, so a `.tar.gz`
says GZ. The letters are strokes drawn in `xtask/src/filetypes.rs`, BeeZip's own rounded
capitals, so no font is needed.

They're made from `app-icon.svg` and `comb-rosette.svg` when they're needed, not committed:
`cargo xtask dist` renders them on Windows for the installer (`filetypes\<ext>.ico`, set as each
type's icon) and the Store package (each file type's logo), and

```powershell
cargo xtask file-icons             # every one, in target/file-icons, with letters.svg
```

renders them to look at. 16 and 32 px (also drawn at 24) have no label: there's no room.
