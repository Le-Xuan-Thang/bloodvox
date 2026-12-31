#!/bin/sh
# Packs an app into "Bloodvox-VERSION.dmg", next to a link to Applications to drag it to.
# Usage: scripts/dmg.sh [APP]; the default is build/Bloodvox.app.
set -eu
app=${1:-$(dirname "$0")/../build/Bloodvox.app}
version=$(plutil -extract CFBundleShortVersionString raw "$app/Contents/Info.plist")
codesign --verify --strict "$app"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
ditto "$app" "$tmp/Bloodvox.app"
ln -s /Applications "$tmp/Applications"
hdiutil create -quiet -ov -volname "Bloodvox $version" -srcfolder "$tmp" -fs HFS+ -format UDZO "Bloodvox-$version.dmg"
hdiutil verify -quiet "Bloodvox-$version.dmg"
echo "Bloodvox-$version.dmg"
