#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
APP="build/Pipeliner Lite.app"
if [ ! -x "$APP/Contents/MacOS/PipelinerLite" ]; then
  echo 'Build the application first: bash build-macos.sh' >&2
  exit 1
fi
codesign --verify --strict "$APP"
VERSION=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$APP/Contents/Info.plist")
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo 'Invalid version' >&2; exit 1; }
DMG="Pipeliner-Lite-${VERSION}-macOS.dmg"
STAGING=$(mktemp -d "$PWD/build/dmg-staging.XXXXXX")
trap 'rm -rf "$STAGING"' EXIT
# Preserve the signed bundle and provide Finder's familiar drag-to-Applications install.
ditto "$APP" "$STAGING/Pipeliner Lite.app"
ln -s /Applications "$STAGING/Applications"
hdiutil create -volname "Pipeliner Lite $VERSION" -srcfolder "$STAGING" -fs HFS+ -format UDZO -ov "$DMG"
hdiutil verify "$DMG"
shasum -a 256 "$DMG" > "$DMG.sha256"
printf 'Verified disk image: %s\n' "$DMG"
