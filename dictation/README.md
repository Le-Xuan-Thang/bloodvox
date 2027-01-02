# dictation

The rules of a dictation, without any macOS call.

| File | What it does |
|---|---|
| `dictation.blood` | which key presses start, stop or cancel, and which ones the app in front must not see |
| `dictation_tests.blood` | its tests |
| `corrections.blood` | words the speech model keeps getting wrong, and what they mean |

## Worth knowing

- Only the user ends a dictation. When macOS pauses the listener, a release may have been missed; pressing the shortcut once more then ends it.
- A shortcut needs Control, Option or Command, except for function keys. Otherwise typing would start it.
- When two shortcuts fit, such as ⌥ 1 and ⌥⇧ 1, the longer one wins.
- A rule the user wrote always replaces the word. A *learned* one comes from a choice in the review panel and is only a hint for the language model: "tú" can mean "push" once and a name the next time.
