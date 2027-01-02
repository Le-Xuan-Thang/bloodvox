# Architecture

One thread owns the windows, the keyboard and the sound. Everything slow runs in workers that answer through a channel, so the keyboard never waits.

```mermaid
flowchart TB
  subgraph main["Main thread (core/main, core/tick)"]
    loop["Event loop"] --> tick["tick: what happened since the last look?"]
    tick --> collect["collect: what did the workers finish?"]
    collect --> state[("State + App")]
    state --> draw["windows/: draw"]
    draw -- "Msg" --> loop
  end
  keys["mac/keyboard<br>event tap"] -- "Action" --> tick
  mic["mac/mic, mac/sound"] -- "samples" --> tick
  tick -- "Work" --> speech["speech_worker<br>TinyASR, voices, your server"]
  tick -- "Ask, Say" --> lang["language_worker ×4<br>check, translate ×2, sketch"]
  loop -- "Fetch" --> net["network_worker ×2<br>packs, updates"]
  speech -- "Done" --> collect
  lang -- "Done" --> collect
  net -- "Done" --> collect
```

## The words used in the code

| Word | Meaning |
|---|---|
| `App` | everything the windows show; no macOS calls, so pages can be tested without a screen |
| `State` | `App` plus what only the program needs: microphone, queues, workers' news |
| `Msg` | what the user did in a window |
| `Action` | what a shortcut asks for |
| `Work`, `Ask`, `Say`, `Fetch` | questions to the workers |
| `Done` | every answer of a worker |
| `Bell` | wakes the event loop, so an idle app sleeps |

## A dictation

```mermaid
sequenceDiagram
  actor You
  participant K as keyboard + dictation rules
  participant M as main thread
  participant S as speech worker
  participant L as language worker
  You->>K: hold ⌥ `
  K->>M: Start
  M->>M: open the microphone
  loop Live text on
    M->>S: LiveSound (100 ms)
    S-->>M: Live words
    M->>You: words change at the cursor
  end
  You->>K: let go
  K->>M: Stop (120 ms later, for the last syllable)
  M->>S: Once (whole recording)
  S-->>M: Text
  M->>M: your corrections
  opt Check is on
    M->>L: Check
    L-->>M: Checked: places that look wrong
  end
  M->>You: typed
```

## A meeting

```mermaid
flowchart LR
  ears["ears<br>microphone + Mac"] --> seg["Segmenter<br>cuts at silence"]
  seg -- "unfinished" --> live["live words"] --> draft["draft translation"]
  seg -- "finished passage" --> voices["voices + speakers<br>cut where the speaker changes"]
  voices --> asr["recognition<br>one part per speaker"]
  asr --> line["Line: time, who, text"]
  line --> translate["final translation"]
  line --> file[("transcript")]
  translate --> file
  live --> sub["subtitles"]
  draft --> sub
  line --> sub
  translate --> sub
```

- A passage ends after 0.7 s of silence. With subtitles on, a speech of 7 s ends at a breath of 0.3 s.
- A speaker's letter can change later, when two voices turn out to be one. Lines keep the person, and the letter is looked up when it is shown.
- Only final translations are written to the transcript.

## Where to change what

| You want to | Look at |
|---|---|
| change a page | `windows/NAME_page.blood` |
| add a button | `Msg` in `windows/app.blood`, the page, and the loop in `core/main.blood` |
| add a setting | `core/settings.blood` (with its test), `App`, `save` in `core/state.blood` |
| add a language to translate into | `TARGETS` in `speech/models.blood` |
| change what a shortcut does | `dictation/dictation.blood` and its tests |
| change how speakers are told apart | `meeting/speakers.blood`; measure with `tools/voicetest` |
| change what the language model is asked | `language/proof.blood`; try it with `tools/prooftest` |
| call something new in macOS | `mac/`, and its name in `package.blood` |
