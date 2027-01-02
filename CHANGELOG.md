# Changelog

## 0.2.0 (2027-01-02)

- New: a meeting can listen to the sound your Mac plays, so it hears the other side of an online meeting or a video, also with headphones. Choose the microphone, this Mac or both. macOS asks for permission the first time.
- New: subtitles while a meeting runs, over every app and in full screen, in a frame you can drag anywhere by its top and resize from every edge and corner. The original and the translation are side by side, or one above the other when the frame is higher than wide.
- New: a meeting tells its speakers apart. Once there are two, each gets a letter and a color, A, B, C, in the subtitles, their translation and the transcript. It happens on your Mac, and no voice is saved.
- New: meetings can be translated into 20 languages with your language model. The translation is in the subtitles and in the transcript. It follows the speaker while they talk, or waits for each pause if you prefer fewer questions to your model.
- New: a language model of your choice can look over each dictation. It fixes words that were clearly misheard, and a small panel marks the others in yellow or red for you to decide. It works with any provider that has OpenAI's `/v1/chat/completions`, Claude included, and it remembers your choices. Off until you turn it on; the API key is kept in your keychain.
- New: a Corrections page. Tell the app what a word it keeps getting wrong should be, such as "com mít" → "commit". Dictations, Live text and meetings all use it.
- Fixed: a dictation stopped taking in speech after two minutes. There is no time limit any more.
- Fixed: when macOS paused the shortcut listener for a moment, the dictation was thrown away. Now it goes on until you end it.
- Your own server gets more time to answer for longer recordings.
- The code is now in folders, each with a README, and there is a [guide](https://github.com/Le-Xuan-Thang/bloodvox/blob/main/docs/wiki/Home.md) and a README in six languages.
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
