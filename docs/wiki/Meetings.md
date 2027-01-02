# Meetings

Press **⌥ 2**, or **Start meeting** on the **Meeting** page. Press it again to end.

![The Meeting page](https://raw.githubusercontent.com/Le-Xuan-Thang/bloodvox/main/docs/images/meeting.png)

## What it listens to

- **Microphone**: people in the room.
- **This Mac**: an online meeting or a video, also with headphones.
- **Both**: you and the people online.

With both on loudspeakers, the microphone hears the others a second time. Headphones give clearer words.

## Subtitles

Words show while they are spoken, over every app and in full screen.

- **Move**: take the frame by its top.
- **Resize**: drag any edge or corner. Wide puts the original and the translation side by side; tall puts one above the other.
- **Put it back**: choose **Bottom** or **Top** on the **Meeting** page.

Bloodvox remembers the place.

## Speakers A, B and C

When more than one person speaks, each gets a letter and a color. This happens on your Mac. Bloodvox does not know who anybody is and never saves a voice.

- A new speaker has no letter for the first 4 seconds of speech.
- A line has no letter when the voice is not clear.
- Very short answers, similar voices and people talking at once can get the wrong letter, and one person can end up with two.

On six recorded English meetings with up to four people, 93.5 to 99.6% of the speech that got a letter had the right one. Four of them were also used to tune it.

## Translation

Pick one of 20 languages under **Translate into**. The translation comes from the language model you set up on the [Models](Models.md) page. The text goes to that address; the sound never does.

- **While speaking**: a first translation follows the speaker and corrects itself. It asks the model several times for each sentence.
- **At pauses**: one request for each sentence. Choose this if you pay for each request.

## Transcripts

Every sentence is saved at once, with its time, speaker and translation, as plain text:

```
[00:00:07] B: Em thấy thiết kế mới rất đẹp.
           I think the new design is very beautiful.
```

**Show files** opens the folder `~/Library/Application Support/Bloodvox/meetings`.

Please tell people before you record what they say. In many places the law asks for it.
