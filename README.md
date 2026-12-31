<p align="center">
  <img src="docs/images/icon.png" width="128" alt="Bloodvox icon: a red voice waveform on black">
</p>
<h1 align="center">Bloodvox</h1>
<p align="center">
  <strong>Speak. Release. It's typed.</strong><br>
  Free, open source voice typing for macOS, written in <a href="https://blood-lang.org">Blood</a>.<br>
  It runs on your Mac, or on a speech model you host yourself.
</p>
<p align="center">
  <a href="https://github.com/Le-Xuan-Thang/bloodvox/actions/workflows/build.yml"><img alt="Build" src="https://github.com/Le-Xuan-Thang/bloodvox/actions/workflows/build.yml/badge.svg"></a>
  <a href="https://github.com/Le-Xuan-Thang/bloodvox/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/Le-Xuan-Thang/bloodvox"></a>
</p>
<p align="center">
  <img src="docs/images/dictation.png" width="780" alt="The Dictation page with Live text">
</p>

Hold a shortcut in any app, speak, and let go. Your words appear at the cursor. The name is Blood, the language it is written in, plus *vox*, Latin for voice. There is no account, no subscription and no telemetry.

## Features

- **Works offline.** [TinyASR](https://github.com/dkaraush/tinyasr) recognizes speech on your Mac. Vietnamese and English are included, and you can download packs for about 70 more languages, 30 to 40 MB each.
- **Live text.** Turn it on and the words appear at the cursor while you speak, correcting themselves as you go on. If the cursor is not in a text field, they show in the floating pill.
- **On the clipboard too.** Every dictation is also copied, so ⌘V pastes it again.
- **Bring your own model.** Point the app at any server with OpenAI's `/v1/audio/transcriptions`, such as whisper.cpp, faster-whisper, vLLM or LocalAI, and use whatever model you run there.
- **A shortcut for each function.** Hold to talk, press to start and stop, and start a meeting each have their own keys, and you can change all of them.
- **Meetings.** Record a long conversation and get a transcript with times, saved after every sentence.
- **Updates.** When a new release is out, a button in the sidebar takes you to it.
- **Paste or type.** Paste through the clipboard, or have the characters typed.
- **Small.** The program is about 3 MB. The included models are about 85 MB.

## Install

Bloodvox needs macOS 15 or later on Apple silicon.

1. Download the Bloodvox zip file from the [latest release](https://github.com/Le-Xuan-Thang/bloodvox/releases/latest), unzip it and move **Bloodvox** to Applications.
2. Open it. The app is not signed with an Apple developer certificate, so macOS blocks it the first time. Go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**.
3. Allow **Accessibility** and **Microphone** when macOS asks, then hold **⌥ `** and speak.

After an update, macOS may ask for Accessibility again.

### Build from source

You need [Blood](https://blood-lang.org) 0.0.28, [Rust](https://rustup.rs) and the Xcode command line tools.

```sh
git clone https://github.com/Le-Xuan-Thang/bloodvox
cd bloodvox
scripts/fetch-tinyasr.sh   # once: builds TinyASR and downloads the models
scripts/bundle.sh          # makes "build/Bloodvox.app"
```

Builds are signed ad hoc, so macOS forgets the Accessibility permission after each rebuild. Set `SIGN_IDENTITY` to a certificate to keep it.

## Use your own speech server

For example, with whisper.cpp:

```sh
whisper-server -m ggml-large-v3-turbo.bin --port 8080
```

In **Models**, choose **My server**, enter `http://127.0.0.1:8080/inference` and click **Test connection**. For a server with OpenAI's paths, enter its base address, such as `http://127.0.0.1:8000/v1`.

Every recording is then sent to that address. Use `https` if the server is not on your own network. Servers that need an API key are not supported yet.

<p align="center">
  <img src="docs/images/server.png" width="780" alt="The Models page set to your own server">
</p>

## Privacy

Sound is kept in memory while you speak and is never written to disk. The app uses the network only to download a language pack you ask for, to reach the server you set, and to ask GitHub once a day whether there is a new version. That question carries nothing about you, and you can switch it off in Settings. Meeting transcripts are plain text files in `~/Library/Application Support/Bloodvox/meetings`.

## Status

This is an early version. Not done yet: servers that need an API key, meeting translation, and Windows and Linux. See the [roadmap](ROADMAP.md).

## Code

| File | Does |
|---|---|
| `main.blood` | wires the windows, keyboard, microphone and the speech worker together |
| `app.blood` | what the windows show |
| `dictation.blood` | the three shortcuts and push-to-talk rules, with tests |
| `meeting.blood` | cuts a meeting into passages and keeps its transcript |
| `settings.blood` | the user's choices, as JSON |
| `keyboard.blood`, `mic.blood`, `paste.blood`, `tray.blood`, `mac.blood` | the macOS side |
| `asr.blood` | TinyASR through its C API |
| `steady.blood` | keeps live text from flickering |
| `models.blood` | the language packs and how to download them |
| `update.blood` | asks GitHub for the newest release |
| `server.blood` | the user's own speech server |
| `tools/transcribe.blood` | transcribes WAV files from the command line |
| `tools/keytest.blood` | checks the shortcut listener end to end with its own key presses |
| `tools/modeltest.blood` | checks a pack download and a real server |
| `tools/livetest.blood` | shows every change of the live text for a WAV file |
| `tools/preview.blood` | shows the windows in one state, without microphone or keyboard |

Bug reports, language testing and pull requests are welcome. Start with [CONTRIBUTING.md](CONTRIBUTING.md).

## Tiếng Việt

Bloodvox là ứng dụng gõ chữ bằng giọng nói cho macOS, miễn phí, mã nguồn mở và viết bằng ngôn ngữ Blood. Giữ phím tắt, nói, thả ra là chữ hiện ở con trỏ. Tiếng Việt có sẵn và chạy ngay trên máy, không cần mạng. Bật Live text thì chữ hiện dần ngay khi bạn đang nói. Bạn cũng có thể dùng model riêng trên máy chủ của mình.

## License

[MIT](LICENSE) © 2026 Le Xuan Thang. TinyASR and its models are under the [Apache License 2.0](https://github.com/dkaraush/tinyasr/blob/main/LICENSE). The Bloodvox name and icon are not covered by the MIT license: see [TRADEMARK.md](TRADEMARK.md).
