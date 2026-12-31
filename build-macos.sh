#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
npm run build
APP="build/Pipeliner Lite.app"; mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources/web" build/module-cache
cp native/Info.plist "$APP/Contents/Info.plist"
cp dist/{index.html,app.js,app.css} "$APP/Contents/Resources/web/"
swiftc -O -module-cache-path "$PWD/build/module-cache" -target "$(uname -m)-apple-macosx14.0" native/main.swift -o "$APP/Contents/MacOS/PipelinerLite" -framework AppKit -framework WebKit
codesign --force --sign - "$APP"
printf 'Built %s\n' "$APP"
