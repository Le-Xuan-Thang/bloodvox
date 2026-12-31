#!/bin/sh
# Prints the notes of one version from CHANGELOG.md, then how to install it.
set -eu
cd "$(dirname "$0")/.."
notes=$(awk -v v="$1" '/^## /{on = ($2 == v); next} on' CHANGELOG.md)
[ -n "$notes" ] || { echo "CHANGELOG.md has no version $1" >&2; exit 1; }
cat <<NOTES
$notes

## Install

For macOS 15 or later on Apple silicon.

1. Download \`Bloodvox-$1.zip\` below, unzip it and move **Bloodvox** to Applications.
2. Open it. The app is not signed with an Apple developer certificate, so macOS blocks it the first time. Go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**.
3. Allow **Accessibility** and **Microphone** when macOS asks. After an update you may have to allow Accessibility again.
NOTES
