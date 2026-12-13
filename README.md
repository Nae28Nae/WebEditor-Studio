# WebEditor Studio

**Browser-native visual studio for building multi-slide presentations and structured web pages — with zero backend required and self-contained offline .zip / .html export.**

WebEditor Studio runs completely inside your browser (from a single standalone WebEditor-Studio.html file or via Vite during development). Design slides and scrollable web pages with Text, Markdown, Images, Audio, Video, Interactive Tables, Navigation Bars, and Shapes, attach local files (like PDFs, documents, apps, or archives), and export portable projects ready for GitHub Pages, Google Drive, or offline sharing.

------



## Features

### Dual Authoring Modes

- 
- **Slides (16:9 Presentation Mode):** Build multi-slide decks (1200×675 default) with built-in presenter controls, keyboard navigation (←, →, Space), and slide-to-slide jump links.
- **Web Page Mode:** Create scrollable structured web pages (1120×900 / 1120×1100 presets or custom sizes up to 4000×6000) with persistent navigation bars and anchor/page links.
- **Blank Start & Built-In Showcase:** Every new project starts on a clean empty canvas with a **10px** grid and **10px** snap. Load the included 6-slide showcase deck anytime via **File → Open Source Deck (YouTube & GitHub)**.

### Rich Frame Library

- 
- **Text & Markdown Frames:** Plain text or rendered Markdown (#, lists, bold/italic), inline double-click editing on canvas, .txt/.md file import, custom font families, sizes (8–180px), colors, and alignment.
- **Image Frames:** Upload local images (stored in IndexedDB with in-memory fallback) or paste image URLs. Adjust **Framing** (cover, contain, fill), **Zoom** (50%–300%), **Image Rotation** (-90°, +90°, or custom angle), and **Visible Zone** (Visible X / Y pan).
- **Audio Frames:** Upload local MP3/WAV/OGG tracks or link external audio URLs with custom track title, subtitle/artist, loop, and autoplay settings.
- **Video Frames:** Upload local MP4/WebM clips or embed **YouTube** / **Vimeo** URLs with loop, mute, controls, and autoplay options.
- **Interactive Tables:** Configure 1–20 rows and 1–10 columns with optional header styling. Each cell supports **visible caption text**, **embedded image/audio/video** (for example, a book cover thumbnail), and a **hidden click link** (slide jump, URL, or bundled PDF/file).
- **Navigation Bars:** Customize bar background, link color, font, and menu links pointing to internal slides/pages or external URLs.
- **Shapes (Rectangle & Circle/Ellipse):** Customize fill, border, corner radius, opacity, rotation, visible label text (with inline editing), and optional cover image with zoom/rotation/visible-zone framing.

### Precision Canvas & Bilingual UI

- 
- **Configurable Grid & Snap:** 1px–100px grid and snap spacing (default 10px) plus smart center-canvas alignment guides.
- **Transform & Layer Tools:** Drag-to-move, 8-handle resize, drag-to-rotate handle on selected frames, layer z-order controls (Front, Forward, Backward, Back), and 40-step Undo/Redo.
- **Bilingual Interface (EN | RO):** Instant switching between **English** and **Romanian** in the header bar.

### Portable Export & Self-Contained Packaging

- 
- **Export HTML:** Generates a single standalone .html file with embedded base64 media and built-in presentation/scroll navigation.
- **Export Project (.zip) & Save to Folder…:** Packages your project into a clean, portable directory structure with relative ./assets/... paths so moving the folder to GitHub or Google Drive never breaks local media or linked files:Text`<project-name>/  index.html          # Playable presentation or website  project.json        # Editable WebEditor Studio project manifest  assets/    doc/              # Linked PDFs, .docx, .txt, .md, .csv, spreadsheets    img/              # Images, slide backgrounds, shape & table cover art    audio/            # Local MP3, WAV, OGG, FLAC audio tracks    video/            # Local MP4, WebM, MOV video files    apps/             # Linked HTML, JS, Python, shell scripts, binaries    archive/          # Linked ZIP, TAR, 7Z, RAR archives`*External cloud links ([https://...](https://www.google.com/url?sa=E&q=https%3A%2F%2F...), YouTube, Vimeo) remain untouched as external links.*
- **Round-Trip Import (Open Project (.json / .zip)):** Re-open exported .zip archives (automatically restoring assets/* back into browser storage) as well as .json projects (including legacy Editor Web Canvas v3 JSON files).
- **Offline PC Distribution (Download Studio App (.zip)):** Exports WebEditor-Studio-App.zip containing WebEditor-Studio.html (runs directly in any modern browser via double-click without npm or a backend server) plus run.sh / run.bat optional local HTTP launchers.

------



## Quick Start

### Option: Zero-Install Offline Browser App (Recommended for Users)

1. 
2. Click **File → Download Studio App (.zip)** inside WebEditor Studio (or download WebEditor-Studio-App.zip from GitHub Releases).
3. Extract the archive anywhere on your PC.
4. Double-click **WebEditor-Studio.html** to open the full editor directly in Chrome, Edge, or Firefox.
5. *(Optional)* Run ./run.sh (Linux/macOS) or run.bat (Windows) to launch via a free local Python HTTP port—this also enables Chrome/Edge's **File → Save to Folder…** direct disk writer.
