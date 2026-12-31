#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
npm run build
APP="build/Pipeliner Lite.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources/web"
cp native/Info.plist "$APP/Contents/Info.plist"
cp dist/{index.html,app.js,app.css} "$APP/Contents/Resources/web/"
# Native by default; CI can cross-compile both Apple Silicon and Intel.
read -r -a archs <<< "${TARGET_ARCHS:-$(uname -m)}"
binaries=()
for arch in "${archs[@]}"; do
  case "$arch" in arm64|x86_64) ;; *) echo "Unsupported architecture: $arch" >&2; exit 1 ;; esac
  mkdir -p "build/module-cache-$arch"
  swiftc -O -module-cache-path "$PWD/build/module-cache-$arch" -target "$arch-apple-macosx14.0" native/main.swift -o "build/pipeliner-$arch" -framework AppKit -framework WebKit
  binaries+=("build/pipeliner-$arch")
done
if [ "${#binaries[@]}" -eq 1 ]; then
  cp "${binaries[0]}" "$APP/Contents/MacOS/PipelinerLite"
else
  lipo -create "${binaries[@]}" -output "$APP/Contents/MacOS/PipelinerLite"
fi
lipo -archs "$APP/Contents/MacOS/PipelinerLite"
codesign --force --sign - "$APP"
printf 'Built %s\n' "$APP"
