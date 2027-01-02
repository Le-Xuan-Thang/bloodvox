# Privacy

Bloodvox has no account, no analytics and no server of its own.

| What | Where it goes |
|---|---|
| Sound | Kept in memory while you speak. Never written to disk. Sent only if you choose your own speech server, and only there. |
| Text of a dictation | Typed where your cursor is, and put on the clipboard. Sent to a language model only if you turn that on. |
| Text of a meeting | Saved on your Mac as a text file. Sent to a language model only if you choose a language to translate into. |
| Voices of speakers | Compared in memory during a meeting. Never saved. |
| API keys | Kept in your macOS keychain, one for each address. |
| Settings and corrections | A file in `~/Library/Application Support/Bloodvox`. |

## When it uses the network

- to download a language pack you ask for;
- to reach the speech server or language model you set;
- to ask GitHub once a day for a new version. That says nothing about you, and you can switch it off in **Settings**.

The code is open, so you can check all of this. If you find something that does not match, please [report it](https://github.com/Le-Xuan-Thang/bloodvox/blob/main/SECURITY.md).
