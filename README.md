# Pipeliner Lite for macOS

Local-first video production planning for independent creators. The standalone Lite edition retains the Pipeliner project workflow and board design, including projects, stages, deadlines, research notes, manual RU/EN scripts, narration estimates, manual storyboard checklists, references, and Markdown export and JSON backup/restore. Its native Swift/AppKit host displays the React interface inside its own macOS window (WKWebView), not a browser tab. It uses a separate application identifier and private data directory; it does not read or modify the full edition's data.

## Development status

Early community preview (0.1.0). The JavaScript model tests and frontend bundling passed locally; the Swift source passed syntax checking. A complete macOS app build and runtime smoke test have not yet been verified. This is not a production-ready release.

## Build and run

Requires macOS 14+, Xcode Command Line Tools, and Node.js 22+.

```sh
npm install
npm test
bash build-macos.sh
open 'build/Pipeliner Lite.app'
```

The local build is ad-hoc signed, not Developer ID signed/notarized. Do not distribute unsigned downloads as trusted installers. No AI credentials, cloud accounts, or network access are required. Data is saved in `~/Library/Application Support/studio.prodai.pipeliner.lite/board.json`. Export a backup periodically. Use Restore backup from the sidebar to recover a saved JSON board; the app asks before replacing current projects.

## Scope

Lite includes planning and manual production tracking. The full edition's native video editor, automatic AI workflows, private integrations, model assets, and rendering engine are intentionally not included.


## Continuous integration

The repository workflow tests the model, builds the frontend and attempts a macOS app bundle on a GitHub-hosted Intel macOS runner with an attempted universal binary build for Apple Silicon and Intel. See Actions for actual build results.

## Contributing

Report issues with a reproducible example and no personal data. Tests cover the project templates, episode codes, narration calculations and Markdown export.

## License and scope

Copyright © 2026 Valentyn (prodaiistudio-dot). The Lite source code is licensed under GNU GPL v3.0. The separate full Pipeliner product and its private code, tools, AI workflows and assets are not included or licensed here.
