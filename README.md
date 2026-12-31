# Pipeliner Lite for macOS

Local-first video production planning for independent creators. The standalone Lite edition retains the Pipeliner project workflow and board design, including projects, stages, deadlines, research notes, manual RU/EN scripts, narration estimates, manual storyboard checklists, references, and Markdown export and JSON backup/restore. Its native Swift/AppKit host displays the React interface inside its own macOS window (WKWebView), not a browser tab. It uses a separate application identifier and private data directory; it does not read or modify the full edition's data.

## Development status

Early community preview (0.1.0). Automated model tests, frontend bundling, universal macOS compilation and signature verification passed in GitHub Actions. A runtime smoke test on a real Mac has not yet been verified. This is not a production-ready release.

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

Lite includes planning and manual production tracking. The full edition's native video editor, automatic AI workflows, private integrations, model assets, and rendering engine are intentionally not included.


## Continuous integration

The repository workflow tests the model, builds the frontend and builds a macOS app bundle and creates a verified DMG on a GitHub-hosted Intel macOS runner with an attempted universal binary build for Apple Silicon and Intel. See Actions for actual build results.

## Contributing

Report issues with a reproducible example and no personal data. Tests cover the project templates, episode codes, narration calculations and Markdown export.

## License and scope

Copyright © 2026 Valentyn (prodaiistudio-dot). The Lite source code is licensed under GNU GPL v3.0. The separate full Pipeliner product and its private code, tools, AI workflows and assets are not included or licensed here.
