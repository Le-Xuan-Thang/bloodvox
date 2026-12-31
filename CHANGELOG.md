# Changelog

## Unreleased

- The download is now a DMG: open it and drag Bloodvox to Applications.

## 0.1.1 (2026-12-31)

- Fixed: with Live text on, long dictations flickered and lost words. The app deleted and retyped everything whenever the engine had no news. Now settled words stay, and only the end changes.
- Every dictation is also put on the clipboard, after Live text and Type too, so ⌘V pastes it again. You can switch this off in Settings.
- GitHub builds and tests the app on every change.

## 0.1.0 (2026-12-31)

First version, for macOS on Apple silicon.

- Hold to talk, or press to start and stop, in any app. Each function has its own shortcut.
- Offline speech recognition with TinyASR. Vietnamese and English are included, with packs for about 70 more languages to download.
- Your own speech server through OpenAI's `/v1/audio/transcriptions`.
- Live text: words appear at the cursor while you speak.
- Meetings with a timed transcript.
- A Help page, and a button that shows when a new release is out.
