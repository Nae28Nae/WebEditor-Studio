# WebEditor Studio

**Browser-native visual studio for building multi-slide presentations and structured web pages — with zero backend required and self-contained offline `.zip` / `.html` export.**

WebEditor Studio runs completely inside your browser from a single standalone HTML file (`index.html` / `WebEditor-Studio.html`) with no installation, no `npm`, and no server required. Design slides and scrollable web pages with Text, Markdown, Images, Audio, Video, Interactive Tables, Navigation Bars, and Shapes, attach local files (like PDFs, documents, apps, or archives), and export portable projects ready for GitHub Pages, Google Drive, or offline sharing.

---

## Features

### Dual Authoring Modes

- **Slides (`16:9` Presentation Mode):** Build multi-slide decks (`1200×675` default) with built-in presenter controls, keyboard navigation (`←`, `→`, `Space`), and slide-to-slide jump links.
- **Web Page Mode:** Create scrollable structured web pages (`1120×900` / `1120×1100` presets or custom sizes up to `4000×6000`) with persistent navigation bars and anchor/page links.
- **Blank Start & Built-In Showcase:** Every new project starts on a clean empty canvas with a **10px** grid and **10px** snap. Load the included 6-slide showcase deck anytime via **File → Open Source Deck (YouTube & GitHub)**.

### Rich Frame Library

- **Text & Markdown Frames:** Plain text or rendered Markdown (`#`, lists, bold/italic), inline double-click editing on canvas, `.txt`/`.md` file import, custom font families, sizes (`8–180px`), colors, and alignment.
- **Image Frames:** Upload local images (stored in IndexedDB with in-memory fallback) or paste image URLs. Adjust **Framing** (`cover`, `contain`, `fill`), **Zoom** (`50%–300%`), **Image Rotation** (`-90°`, `+90°`, or custom angle), and **Visible Zone** (`Visible X / Y` pan).
- **Audio Frames:** Upload local MP3/WAV/OGG tracks or link external audio URLs with custom track title, subtitle/artist, loop, and autoplay settings.
- **Video Frames:** Upload local MP4/WebM clips or embed **YouTube** / **Vimeo** URLs with loop, mute, controls, and autoplay options.
- **Interactive Tables:** Configure `1–20` rows and `1–10` columns with optional header styling. Each cell supports **visible caption text**, **embedded image/audio/video** (for example, a book cover thumbnail), and a **hidden click link** (slide jump, URL, or bundled PDF/file).
- **Navigation Bars:** Customize bar background, link color, font, and menu links pointing to internal slides/pages or external URLs.
- **Shapes (Rectangle & Circle/Ellipse):** Customize fill, border, corner radius, opacity, rotation, visible label text (with inline editing), and optional cover image with zoom/rotation/visible-zone framing.

### Precision Canvas & Bilingual UI

- **Configurable Grid & Snap:** `1px–100px` grid and snap spacing (default `10px`) plus smart center-canvas alignment guides.
- **Transform & Layer Tools:** Drag-to-move, 8-handle resize, drag-to-rotate handle on selected frames, layer z-order controls (`Front`, `Forward`, `Backward`, `Back`), and 40-step Undo/Redo.
- **Bilingual Interface (`EN | RO`):** Instant switching between **English** and **Romanian** in the header bar.

### Portable Export & Self-Contained Packaging

- **Export HTML:** Generates a single standalone `.html` file with embedded base64 media and built-in presentation/scroll navigation.

- **Export Project (.zip) & Save to Folder…:** Packages your project into a clean, portable directory structure with relative `./assets/...` paths so moving the folder to GitHub or Google Drive never breaks local media or linked files:

  ```text
  <project-name>/
    index.html          # Playable presentation or website
    project.json        # Editable WebEditor Studio project manifest
    assets/
      doc/              # Linked PDFs, .docx, .txt, .md, .csv, spreadsheets
      img/              # Images, slide backgrounds, shape & table cover art
      audio/            # Local MP3, WAV, OGG, FLAC audio tracks
      video/            # Local MP4, WebM, MOV video files
      apps/             # Linked HTML, JS, Python, shell scripts, binaries
      archive/          # Linked ZIP, TAR, 7Z, RAR archives
  ```

  *External cloud links (`https://...`, YouTube, Vimeo) remain untouched as external links.*

- **Round-Trip Import (`Open Project (.json / .zip)`):** Re-open exported `.zip` archives (automatically restoring `assets/*` back into browser storage) as well as `.json` projects (including legacy Editor Web Canvas v3 JSON files).

- **Offline PC Distribution (`Download Studio App (.zip)`):** Exports `WebEditor-Studio-App.zip` containing `WebEditor-Studio.html` (runs directly in any modern browser via double-click without `npm` or a backend server) plus `run.sh` / `run.bat` optional local HTTP launchers.

---

## Quick Start

### Option 1: Zero-Install Offline Browser App (Recommended for PC)

1. Click **File → Download Studio App (.zip)** inside WebEditor Studio (or download `WebEditor-Studio-App.zip` from GitHub Releases).
2. Extract the archive anywhere on your PC.
3. Double-click **`WebEditor-Studio.html`** (or **`index.html`**) to open the full editor directly in Chrome, Edge, or Firefox.
4. *(Optional)* Run `./run.sh` (Linux/macOS) or `run.bat` (Windows) to launch via a free local Python HTTP port—this also enables Chrome/Edge's **File → Save to Folder…** direct disk writer.

### Option 2: Launch Live Directly in Your Browser (GitHub Pages)

Open the hosted app right away in your browser with no download required:

- **[Launch WebEditor Studio Live](https://www.google.com/url?sa=E&q=https%3A%2F%2Fnae28nae.github.io%2FWebEditor-Studio%2FWebEditor-Studio.html)

> **Note:** Clicking `index.html` inside the normal GitHub file list (`github.com/.../blob/...`) only displays the HTML source code. To run `index.html` live as a web application, enable **Settings → Pages → Source: Deploy from a branch (`main` / `/ (root)`)** and open the `github.io` link generated there.

---

## How to Use

1. **Choose Mode:** Toggle **Slides** or **Web Page** in the toolbar (or pick **File → New Presentation Deck / New Web Page Project**).
2. **Add Frames:** Click any tool in the left **Frame Library** to quick-insert it, or click a tool and drag a rectangle directly on the canvas.
3. **Edit Content:**
   - Double-click a **Text** or **Shape** frame to edit text inline.
   - Double-click an **Image**, **Audio**, or **Video** frame to upload local media, or paste a URL in the right **Frame Properties** panel.
   - Double-click a **Table** to add cell captions, cover images, and hidden PDF/page/URL links.
   - Double-click a **Navigation** bar to link menu buttons to slides or external pages.
4. **Adjust Layout & Framing:** Use the right inspector for exact `X / Y / W / H`, `Rot°`, `Opacity`, fill/border/radius, image **Fit / Zoom / Rotate / Visible X & Y**, and **Click Link Action** (`Pick File…` bundles local PDFs/apps/archives right into `assets/`).
5. **Present or Export:**
   - Click **Present** / **Preview** in the top-right to test navigation and playback.
   - Click **Export ZIP** to download a complete self-contained folder for GitHub, Google Drive, or offline sharing.

---

## Keyboard Shortcuts

| Shortcut               | Action                                |
| :--------------------- | :------------------------------------ |
| `Arrow Keys`           | Nudge selected frame by `1px`         |
| `Shift + Arrow Keys`   | Nudge selected frame by `10px`        |
| `Q` / `E`              | Rotate selected frame `-5°` / `+5°`   |
| `Ctrl/Cmd + Z` / `Y`   | Undo / Redo                           |
| `Ctrl/Cmd + D`         | Duplicate selected frame              |
| `Ctrl/Cmd + S`         | Save project `.json`                  |
| `Ctrl/Cmd + Click`     | Open frame link directly from canvas  |
| `Delete` / `Backspace` | Delete selected frame                 |
| `Esc`                  | Cancel drawing mode or deselect frame |
| `←` / `→` / `Space`    | Step slides in Presenter mode         |

---

## Browser Architecture

- **Zero-Backend Execution:** 100% client-side HTML5, CSS, and JavaScript bundled into a single portable file
- **Local Storage & Packaging:** Browser IndexedDB (`webeditor-studio-media`), `localStorage` autosave, and JSZip archive export/import

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](./LICENSE) file for details.
