# core

The program itself. One thread owns the windows, the keyboard and the sound; everything slow runs in a worker and answers through a channel. Start with `main.blood`, then `tick.blood`. The [architecture](../docs/wiki/Architecture.md) page shows how it fits together.

| File | What it does |
|---|---|
| `main.blood` | starts everything, and handles what the user does in a window |
| `tick.blood` | runs when something may have happened: shortcuts, sound, timers |
| `collect.blood` | takes in the workers' answers |
| `state.blood` | `State`: the `App` the windows show, plus what only the program needs |
| `messages.blood` | the questions to the workers and `Done`, their answers |
| `dictate.blood` | starting, ending and typing a dictation |
| `review.blood` | the language model's look at a dictation |
| `meet.blood` | running a meeting |
| `translation.blood` | which passages to translate, and when |
| `frame.blood` | moving and resizing the subtitles |
| `speech_worker.blood` | owns the speech engine and the voice models |
| `language_worker.blood` | asks the language model |
| `network_worker.blood` | downloads packs and looks for updates |
| `settings.blood` | the settings file |
| `update.blood` | asks GitHub for the newest version |

## Worth knowing

- Never wait on the main thread. macOS switches off a keyboard listener that is slow.
- An idle app sleeps. Workers and callbacks wake the loop through `mac/wake.blood`.
- Unknown or missing settings keep their defaults, so an old or damaged file never blocks a start. A new setting needs a line in the test in `settings.blood`.
- Recording goes on for a moment after the shortcut is released, to catch the last syllable.
