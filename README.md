# Pipeliner Lite for macOS

Local-first video production planning for independent creators. The standalone Lite edition retains the Pipeliner project workflow and board design, including projects, stages, deadlines, a dedicated research workspace, bilingual script editor, editable project style presets and palettes, narration planning, shot inspector and manual storyboard, reference library, an edit-plan timeline, publication checklist, Markdown export and JSON backup/restore. Its native Swift/AppKit host displays the React interface inside its own macOS window (WKWebView), not a browser tab. It uses a separate application identifier and private data directory; it does not read or modify the full edition's data.

## Development status

Community preview (0.2.0). This update restores the full production-stage navigation and desktop workspace structure while keeping the implementation local-first. The montage workspace is a manual edit plan; it does not play, cut, or render media. Check the Actions tab for the current build results. A runtime smoke test on a real Mac has not yet been verified. This is not a production-ready release.

## Install from a disk image

Preview installers, when published, are available from the GitHub [Releases](https://github.com/prodaiistudio-dot/pipeliner-lite/releases) page. Download the `.dmg`, open it, and drag **Pipeliner Lite.app** into **Applications**. The disk image is read-only and the app uses a separate bundle identifier. A SHA-256 checksum accompanies the installer. The community preview is ad-hoc signed rather than Developer ID signed/notarized; macOS may display a security warning.

## Build and run

Requires macOS 14+, Xcode Command Line Tools, and Node.js 22+.

```sh
npm install
npm test
bash build-macos.sh
open 'build/Pipeliner Lite.app'
bash package-dmg.sh # optional installation disk
```

The local build is ad-hoc signed, not Developer ID signed/notarized. Do not distribute unsigned downloads as trusted installers. No AI credentials, cloud accounts, or network access are required. Data is saved in `~/Library/Application Support/studio.prodai.pipeliner.lite/board.json`. Export a backup periodically. Use Restore backup from the sidebar to recover a saved JSON board; the app asks before replacing current projects.

## Scope

Lite includes planning and manual production tracking, including editable visual style settings and shot durations. The full edition's native video editor, automatic AI workflows, private integrations, model assets, and rendering engine are intentionally not included.


## Continuous integration

The repository workflow tests the model, builds the frontend and builds a macOS app bundle and creates a verified DMG on a GitHub-hosted Intel macOS runner with an attempted universal binary build for Apple Silicon and Intel. See Actions for actual build results.

<!-- DEMO_SCREENSHOTS_START -->
## Interface preview

Screenshots from the actual Lite interface using synthetic demo projects and fictional examples. No personal projects, account information or full-edition features are shown. Captured from the renderer, not from an installed macOS window.

### Episode board
![Episode board with synthetic episodes](docs/screenshots/board.png)

### Bilingual script editor
![Script editor with fictional sample text](docs/screenshots/scripts.png)

### Manual storyboard and shot inspector
![Storyboard with example style tags](docs/screenshots/storyboard.png)

### Visual style workspace
![Style workspace with editable sample palette](docs/screenshots/style.png)

### Montage planning
![Manual edit plan](docs/screenshots/montage.png)
<!-- DEMO_SCREENSHOTS_END -->

## Contributing

Report issues with a reproducible example and no personal data. Tests cover the project templates, episode codes, narration calculations, Markdown export and backup validation.

## License and scope

Copyright © 2026 Valentyn (prodaiistudio-dot). The Lite source code is licensed under GNU GPL v3.0. The separate full Pipeliner product and its private code, tools, AI workflows and assets are not included or licensed here.
