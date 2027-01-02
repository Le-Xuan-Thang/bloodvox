# speech

Sound in, words out. All sound is 16 kHz mono.

| File | What it does |
|---|---|
| `asr.blood` | TinyASR: whole recordings, live words, and which language is spoken |
| `steady.blood` | keeps live text calm while the engine changes its mind |
| `voices.blood` | hears who speaks, with two Core ML models |
| `models.blood` | the language packs, their checksums and downloads; languages to translate into |
| `server.blood` | a speech server of the user, with OpenAI's `/v1/audio/transcriptions` |
| `audio.blood` | reads WAV files for the tools |

## Worth knowing

- TinyASR drops the first words of a clip that starts abruptly, so silence is added at both ends.
- Packs load at their first use.
- Automatic detection chooses only among English, Vietnamese and the languages the user added. Fewer candidates make fewer mistakes.
- The voice models run on the Neural Engine, which leaves the processor to speech recognition. They always hear 10 s, so a short answer is judged together with what came before it.
- The download address in `models.blood` names one fixed revision, so the checksums always match. Change both together.
