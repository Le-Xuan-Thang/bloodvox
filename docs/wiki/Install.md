# Install

You need a Mac with Apple silicon and macOS 15 or later.

1. Download the `.dmg` from the [latest release](https://github.com/Le-Xuan-Thang/bloodvox/releases/latest). Open it and drag **Bloodvox** to Applications.
2. Open the app. macOS blocks it the first time, because it is not signed with a paid Apple certificate. Go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**.
3. Allow what macOS asks for:

| Permission | Why |
|---|---|
| Accessibility | to hear the shortcuts and to type for you |
| Microphone | to hear you |
| Screen & System Audio Recording | only for meetings that listen to your Mac. Bloodvox takes the sound, not the screen. |

Bloodvox lives in the menu bar. Closing its window does not quit it.

## Update

A button in the sidebar appears when there is a new version. Install it like the first time. macOS ties the Accessibility permission to one exact build, so it may ask again.

## Check the download

Each release has a `SHA256SUMS.txt`. Put it next to the `.dmg` and run:

```sh
shasum -a 256 -c SHA256SUMS.txt
```

## Remove

Quit Bloodvox and move it to the Trash. Settings, language packs and transcripts are in `~/Library/Application Support/Bloodvox`; delete that folder too if you do not need them. Remove saved API keys on the **Models** page first.

To build the app yourself, see [CONTRIBUTING](https://github.com/Le-Xuan-Thang/bloodvox/blob/main/CONTRIBUTING.md).
