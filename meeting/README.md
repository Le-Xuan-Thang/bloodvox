# meeting

The logic of a meeting. It gets sound and text and knows nothing about windows or models, so most of it has tests.

| File | What it does |
|---|---|
| `ears.blood` | the microphone, the sound of this Mac, or both as one |
| `meeting.blood` | cuts sound into passages at silence, and keeps the transcript |
| `speakers.blood` | compares voices and gives out the letters A, B, C |
| `subtitles.blood` | the frame of the subtitles: place, grips and how it is split |

## The numbers

| What | Value | Why |
|---|---|---|
| Silence that ends a passage | 0.7 s | shorter cuts sentences apart |
| Longest passage | 20 s | a monologue still reaches the transcript |
| Cut at a breath, with subtitles on | after 7 s, at 0.3 s | translations do not wait for the end of a long speech |
| Speech before someone gets a letter | 4 s | a cough or a bad guess gets none |
| Shortest turn | 0.8 s | shorter ones stay with the words around them |

Measure before you change one of them: `tools/voicetest` prints who speaks when in a recording.

## Worth knowing

- A voice is a list of numbers, compared only with others of the same meeting and never saved.
- Two people can turn out to be one. Keep the person with a line and look up the letter when you show it.
- Until macOS allows it, the sound of this Mac is pure silence, not an error.
