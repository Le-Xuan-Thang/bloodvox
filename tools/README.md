# tools

Small programs to try one part of the app. They are not in the release. Build one by its name:

```sh
blood build bloodvox.tools.preview --opt 3 -o build/preview
```

| Tool | Use | What it does |
|---|---|---|
| `preview` | `preview STATE [light]` | shows the windows in one state, without microphone or keyboard |
| `transcribe` | `transcribe MODELS LANGUAGE WAV...` | time and text for each file. `LANGUAGE` is `vi`, or a list such as `en,vi` to detect it |
| `livetest` | `livetest MODELS LANGUAGE WAV` | feeds a file as live sound and prints every change |
| `voicetest` | `voicetest WAV` | who speaks when: `from to letter`, in samples |
| `prooftest` | `prooftest URL MODEL [short] [into=LANGUAGE] TEXT...` | has a language model check or translate a text, with the key from your keychain |
| `soundtest` | `soundtest SECONDS FILE` | records what this Mac plays, as raw 32-bit samples at 16 kHz |
| `modeltest` | `modeltest FOLDER CODE URL WAV` | downloads and loads a pack, then tries a speech server |
| `keytest` | `keytest` | presses keys by itself and checks the shortcuts. Needs the Accessibility permission, and takes over the keyboard for a moment |

WAV files are 16 kHz, mono, 16-bit. `MODELS` is the `models` folder. Run the tools from the root of the repository.

States for `preview`: `listening`, `writing`, `ready`, `shortcuts`, `models`, `server`, `meeting`, `subtitles`, `corrections`, `check`, `language-model`, `review`, `settings`, `help`, `update`. For the subtitles you can add a size and a place for the pointer: `preview subtitles 420x520 corner` (or `head`, `edge`).
