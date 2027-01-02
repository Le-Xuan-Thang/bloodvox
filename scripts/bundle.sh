#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
version=$(sed -n 's/^pub const VERSION: str = "\(.*\)"$/\1/p' windows/app.blood)
[ -n "$version" ] || { echo "no VERSION in windows/app.blood" >&2; exit 1; }
app="build/Bloodvox.app/Contents"
mkdir -p "$app/MacOS" "$app/Resources/models"
blood build bloodvox.main --opt 3 -o "$app/MacOS/bloodvox"
cp models/vi.tzf models/en-ru-uk.tzf models/tinylid.bin models/silero_vad.onnx "$app/Resources/models/"
rm -rf "$app/Resources/models/voices"
cp -R models/voices "$app/Resources/models/"
cp vendor/TINYASR-LICENSE LICENSE assets/VOICES-NOTICE "$app/Resources/"
cp assets/icon.icns "$app/Resources/icon.icns"
cat > "$app/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>Bloodvox</string>
  <key>CFBundleIdentifier</key><string>io.github.le-xuan-thang.bloodvox</string>
  <key>CFBundleExecutable</key><string>bloodvox</string>
  <key>CFBundleIconFile</key><string>icon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$version</string>
  <key>LSMinimumSystemVersion</key><string>15.0</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>NSMicrophoneUsageDescription</key>
  <string>Bloodvox uses the microphone to transcribe speech locally on this Mac.</string>
  <key>NSAudioCaptureUsageDescription</key>
  <string>Bloodvox listens to the sound this Mac plays to transcribe online meetings and videos.</string>
</dict>
</plist>
PLIST
codesign --force --sign "${SIGN_IDENTITY:--}" "build/Bloodvox.app"
echo "built build/Bloodvox.app"
