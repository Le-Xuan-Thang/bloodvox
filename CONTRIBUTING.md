# Contributing

Bug reports, tests in your language, and pull requests are all welcome.

## Set up

You need macOS 15 or later on Apple silicon, [Blood](https://blood-lang.org) 0.0.28, [Rust](https://rustup.rs) (for TinyASR) and the Xcode command line tools.

```sh
scripts/fetch-tinyasr.sh   # once
scripts/bundle.sh          # builds build/Bloodvox.app
```

The README lists what each file does. To look at a page without the microphone or keyboard, build `bloodvox.tools.preview.main` and run it with a state such as `ready`, `models`, `server` or `settings light`.

## Before a pull request

```sh
blood check --all-errors
blood test
```

- Add tests for logic. `dictation`, `meeting`, `settings`, `models` and `server` are easy to test.
- For a visible change, add a dark and a light screenshot, and a line in [CHANGELOG.md](CHANGELOG.md).
- Open an issue first for anything that stores sound or text, or uses the network in a new way.
- If you change how text is typed, also test with an input method running, such as EVKey. Those send the app's keys again as their own.

## Releases

Set the version in `app.blood` and `package.blood`, date its section in `CHANGELOG.md`, and merge that through a pull request. Then push a tag such as `v0.1.1` on `main`. GitHub builds the app and publishes it with those notes.

Your contributions are under the [MIT license](LICENSE).
