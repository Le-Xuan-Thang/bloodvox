# Contributing to Bloodvox

Thank you for being here! Bloodvox types what you say, and shows and translates what others say in a meeting. It runs on your Mac, belongs to nobody's cloud, and should work as well in Vietnamese or Khmer as in English. Every bit of help brings that closer, also if you never write code.

Issues and pull requests can be in English or Vietnamese.

## Ways to help

| You have | You could |
|---|---|
| 2 minutes | ⭐ star the project, or show it to a friend who types a lot |
| 10 minutes | dictate in your language and [tell us](https://github.com/Le-Xuan-Thang/bloodvox/issues/new/choose) what comes out wrong |
| half an hour | improve a [translated README](docs/readme), or add your language |
| an evening | fix a bug, or take something from the [roadmap](ROADMAP.md) |

A good bug report says what you did, what you expected, what happened, and your macOS and Bloodvox versions. Please leave private text out of screenshots.

## Build it

You need a Mac with Apple silicon and macOS 15 or later, [Blood](https://blood-lang.org) 0.0.28, [Rust](https://rustup.rs) (for the speech engine) and the Xcode command line tools.

```sh
git clone https://github.com/Le-Xuan-Thang/bloodvox
cd bloodvox
scripts/fetch-tinyasr.sh   # once: builds the engine, downloads the models
blood test
scripts/bundle.sh          # makes build/Bloodvox.app
```

macOS ties the Accessibility permission to one exact build, so your own build asks for it again. Quit an installed Bloodvox first, or both will answer the shortcuts.

## Find your way

1. [Architecture](docs/wiki/Architecture.md) shows the flow of the app, and a table of where to change what.
2. Every folder has a README: what each file does, and what has surprised us there.
3. `git log` and `git blame` tell you why a line is the way it is.

To see a page without the microphone, use [`tools/preview`](tools/README.md).

## How we write code

- **No comments in the code.** Good names say what it does; the commit message says why. What the next person must know goes into the README of the folder.
- **Small files with one job.** When a file passes about 200 lines, look for a part that can stand alone.
- **Keep logic apart from macOS.** `dictation/`, `meeting/` and `language/` know nothing about windows, and nearly all of their code is plain logic. That is why they can be tested.
- **Never make the main thread wait.** Slow work belongs in a worker in `core/`.
- **Simple words on the screen.** Short sentences, no jargon, and errors that say what to do.

## Commits

One commit does one thing, builds on its own, and stays under 400 changed lines. The subject says what it does, as an instruction; the body says why:

```
Keep dictating until the user ends it

A dictation stopped taking in speech after two minutes, because the
recorder had a fixed buffer. The buffer now grows.
```

## Pull requests

1. For something big, or anything that stores sound or text or uses the network in a new way, open an issue first.
2. Make a branch and your commits.
3. Run `blood check --all-errors` and `blood test`. Add tests for logic.
4. If users will notice, add a line to [CHANGELOG.md](CHANGELOG.md) and update the page in [`docs/wiki/`](docs/README.md). If you add or move a file, update the README of its folder.
5. For a visible change, add a dark and a light screenshot.
6. If you change how text is typed, test with an input method such as EVKey running.
7. Open the pull request. GitHub builds and tests it, and it is merged once that is green and it has been reviewed.

## What we say no to

Accounts, analytics, a cloud service of ours, and sound written to disk. See [Privacy](docs/wiki/Privacy.md). Report a vulnerability [in private](SECURITY.md), please.

## Releases

For maintainers:

1. Set the version in `windows/app.blood` and `package.blood`, and date its section in `CHANGELOG.md`.
2. Merge that through a pull request.
3. Push a tag such as `v0.2.0` on `main`. GitHub builds the app and publishes it with the notes from the changelog.

Your contributions are under the [MIT license](LICENSE).
