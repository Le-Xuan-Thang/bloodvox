# language

Questions to a language model the user chose: anything with OpenAI's `/v1/chat/completions`, Claude included.

| File | What it does |
|---|---|
| `proof.blood` | asks which words of a dictation look misheard, and translates meetings |

## Worth knowing

- The model only points at words; the app decides what to change. An answer can never rewrite the rest of a text.
- It says how sure it is. Sure changes are made at once, others are offered or only marked. A long change counts as a rewrite, so it is only offered.
- Answers can be messy: thoughts, code fences, miscounted lines. What does not fit the text is left out. Each of these has a test; add one when you meet a new kind.
- The API key goes to curl on standard input, because every program can read the arguments of another. It belongs to one address and is never sent to another.
- If there is no answer, the dictation is typed as it was heard.

Try a provider or a model with [`tools/prooftest`](../tools/README.md).
