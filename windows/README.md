# windows

Everything you see. Nothing here calls macOS: a page draws an `App` and sends a `Msg`, and [`core/`](../core/README.md) does the work. So `tools/preview` can show every page without a microphone.

| File | What it does |
|---|---|
| `app.blood` | `App`, what the windows show; `Msg`, what the user can do; `VERSION` |
| `words.blood` | the texts that depend on the state |
| `pen.blood` | colors, headings, cards and rows that the pages share |
| `main_window.blood` | the sidebar and the page beside it |
| `*_page.blood` | one file for each page |
| `pill.blood` | the small pill at the bottom while you dictate |
| `review_window.blood` | the panel with the words in doubt |
| `subtitles_window.blood` | the subtitles and their frame |
| `windows.blood` | which windows are open, and where |

## Add a button

1. Add a case to `Msg` in `app.blood`.
2. Draw the button on its page with the parts in `pen.blood`.
3. Handle the case in `core/main.blood`. The compiler tells you if you forget.
4. Look at the page in dark and light with [`tools/preview`](../tools/README.md).

Write short labels that say what happens, and a line below that says why one would want it.
