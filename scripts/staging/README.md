# scripts/staging

Checks for a clean copy of the repository, which lacks `vendor/` and `models/`. [`.ship-proof/staging.toml`](../../.ship-proof/README.md) lists them.

| Script | What it does |
|---|---|
| `blood.sh` | runs `blood` in the clean copy |
| `long-speech.sh` | speaks for more than two minutes with the Mac's Vietnamese voice, and checks that the last sentence is recognized, live and whole |

Set `BLOODVOX_ASSETS` to a checkout that has `vendor/` and `models/`.
