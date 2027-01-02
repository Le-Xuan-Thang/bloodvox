# scripts

| Script | What it does |
|---|---|
| `fetch-tinyasr.sh` | run once: builds the pinned TinyASR and downloads the models, with their checksums |
| `bundle.sh` | builds and signs `build/Bloodvox.app`. Set `SIGN_IDENTITY` to sign with your own certificate |
| `dmg.sh [APP]` | packs the app into `Bloodvox-VERSION.dmg` |
| `release-notes.sh VERSION` | prints the notes of a version from `CHANGELOG.md`, and how to install it |
| `icon.swift` | draws `assets/icon.icns`: `swift scripts/icon.swift` |
| [`staging/`](staging/README.md) | the checks of a release in a clean copy |

[GitHub](../.github/workflows/README.md) runs the first four for every pull request and release.
