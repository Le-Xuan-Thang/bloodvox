<p align="center">
  <img src="docs/images/icon.png" width="112" alt="Bloodvox icon: a red voice waveform on black">
</p>
<h1 align="center">Bloodvox</h1>
<p align="center">
  <strong>Speak. Release. It's typed.</strong><br>
  Voice typing and live meeting subtitles for your Mac. Free, open source, and offline by default.
</p>
<p align="center">
  <b>English</b> ·
  <a href="docs/readme/README.vi.md">Tiếng Việt</a> ·
  <a href="docs/readme/README.zh-CN.md">简体中文</a> ·
  <a href="docs/readme/README.ja.md">日本語</a> ·
  <a href="docs/readme/README.ko.md">한국어</a> ·
  <a href="docs/readme/README.es.md">Español</a>
</p>
<p align="center">
  <a href="https://github.com/Le-Xuan-Thang/bloodvox/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/Le-Xuan-Thang/bloodvox?color=e02428"></a>
  <a href="https://github.com/Le-Xuan-Thang/bloodvox/actions/workflows/build.yml"><img alt="Build" src="https://github.com/Le-Xuan-Thang/bloodvox/actions/workflows/build.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-blue"></a>
  <img alt="macOS 15 or later, Apple silicon" src="https://img.shields.io/badge/macOS-15%2B%20Apple%20silicon-lightgrey">
</p>
<p align="center">
  <a href="https://github.com/Le-Xuan-Thang/bloodvox/releases/latest"><b>⬇︎ Download for Mac</b></a>
</p>
<p align="center">
  <img src="docs/images/demo.gif" width="900" alt="Hold a shortcut and speak to type in any app; then live subtitles of a three-person call, with speakers A, B and C and an English translation beside the original">
</p>

Typing is slower than talking. With Bloodvox you hold a shortcut in any app, say what you mean and let go, and your words are at the cursor. In a meeting, it shows who says what while they say it, in their language and in yours.

No account, no subscription, no tracking. Your voice stays on your Mac unless you choose a server yourself.

## New in 0.2

- **Subtitles for everything you hear.** Online meetings, videos, a talk in the room. They float over every app, and you shape the frame by dragging any edge.
- **Who said what.** People get a letter and a color, A, B, C, worked out on your Mac.
- **Translation as they speak**, into 20 languages, with a language model of your choice.
- **A second look at your dictation.** A language model finds misheard words and lets you decide on the doubtful ones.
- **Your own corrections.** Say once that "com mít" means "commit", and it stays right.
- **Dictate for as long as you like.** The two-minute limit is gone.

Everything that changed is in the [changelog](CHANGELOG.md).

## What it does

| | |
|---|---|
| 🎙️ **Type by voice, anywhere** | Hold **⌥ `** and speak, or press **⌥ 1** to start and again to stop. Turn on Live text to see the words while you talk. |
| 🌍 **About 70 languages** | Vietnamese and English are included. Others are packs of 30 to 40 MB that you add with one click. |
| 💬 **Meetings with subtitles** | Press **⌥ 2**. Bloodvox listens to your microphone, to your Mac, or to both, and saves a transcript with times. |
| 🔌 **Bring your own models** | Any speech server with OpenAI's `/v1/audio/transcriptions`, any language model with `/v1/chat/completions`. |
| 🔒 **Private by design** | Works offline. Sound is never written to disk. API keys are kept in your keychain. |

<table>
  <tr>
    <td><img src="docs/images/meeting.png" alt="The Meeting page: what to listen to, where subtitles go, and the language to translate into"></td>
    <td><img src="docs/images/corrections-light.png" alt="The Corrections page in the light look"></td>
  </tr>
  <tr>
    <td align="center">Meetings, subtitles and translation</td>
    <td align="center">Corrections, in the light look</td>
  </tr>
</table>

## Install

You need a Mac with Apple silicon and macOS 15 or later.

1. Download the `.dmg` from the [latest release](https://github.com/Le-Xuan-Thang/bloodvox/releases/latest), open it and drag **Bloodvox** to Applications.
2. Open it. macOS blocks it the first time, because the app is not signed with a paid Apple certificate. Go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**.
3. Allow **Accessibility** (to type for you) and **Microphone** (to hear you).

Now click into any text field, hold **⌥ `** and say hello. 👋

Something not working? See [Troubleshooting](docs/wiki/Troubleshooting.md).

## Learn more

- [Dictation](docs/wiki/Dictation.md): shortcuts, Live text and corrections
- [Meetings](docs/wiki/Meetings.md): subtitles, speakers and translation
- [Models](docs/wiki/Models.md): language packs, your own server and language models
- [Privacy](docs/wiki/Privacy.md): what stays on your Mac, and what leaves it when
- [How it works](docs/wiki/Architecture.md): the flow of the app, for the curious and for contributors

## How it works

```mermaid
flowchart LR
  you(["🎙️ You speak"]) --> key["Shortcut"]
  key --> speech["Speech recognition<br>on your Mac or your server"]
  speech --> fix["Your corrections"]
  fix --> check{"Language model?<br>optional"}
  check -- off --> type["Typed at the cursor"]
  check -- on --> review["Misheard words<br>fixed or marked"] --> type
  call(["💬 A meeting"]) --> cut["Cut into sentences<br>and speakers A, B, C"] --> speech
  fix --> subs["Subtitles, translation<br>and transcript"]
```

The app is about 3 MB of [Blood](https://blood-lang.org), a young programming language, plus the speech models. Each folder has a README that says what it is for:

| Folder | What is in it |
|---|---|
| [`core/`](core/README.md) | the program: event loop, background workers, settings |
| [`windows/`](windows/README.md) | everything you see |
| [`dictation/`](dictation/README.md) | shortcut rules and corrections |
| [`meeting/`](meeting/README.md) | passages, speakers and the subtitle frame |
| [`speech/`](speech/README.md) | recognition, voices and language packs |
| [`language/`](language/README.md) | the language model: checking and translating |
| [`mac/`](mac/README.md) | keyboard, sound, clipboard and other macOS calls |
| [`tools/`](tools/README.md), [`scripts/`](scripts/README.md), [`docs/`](docs/README.md), [`assets/`](assets/README.md) | helpers, building, documentation, files for the app |

## Help it grow

- ⭐ **Star the project** if it saves you typing. It helps others find it.
- 🗣️ **Test your language** and [tell us](https://github.com/Le-Xuan-Thang/bloodvox/issues/new/choose) how well it does.
- 🛠️ **Contribute.** [CONTRIBUTING.md](CONTRIBUTING.md) takes you from clone to pull request, and there is plenty to do without writing code.

What comes next is on the [roadmap](ROADMAP.md).

## License

[MIT](LICENSE) © 2026 Le Xuan Thang. Speech recognition is [TinyASR](https://github.com/dkaraush/tinyasr) under the [Apache License 2.0](https://github.com/dkaraush/tinyasr/blob/main/LICENSE). The voice models come from pyannote and WeSpeaker, converted by Fluid Inference, under [CC BY 4.0](assets/VOICES-NOTICE). The name and the icon are not under the MIT license: see [TRADEMARK.md](TRADEMARK.md).
