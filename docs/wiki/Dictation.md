# Dictation

Click where the text should go, then:

| Shortcut | What it does |
|---|---|
| Hold **⌥ `** | Listens while you hold it. Let go to type. |
| Press **⌥ 1** | Starts listening. Press again to type. Good for longer text. |
| **Esc** | Cancels. Nothing is typed. |

Change them on the **Shortcuts** page. There is no time limit.

![The Dictation page](https://raw.githubusercontent.com/Le-Xuan-Thang/bloodvox/main/docs/images/dictation.png)

## Choose your language

Bloodvox can detect the language by itself. Choosing it on the **Dictation** page is more reliable. [Models](Models.md) says how to add languages.

## Live text

With **Live text** on, words appear at the cursor while you speak and correct themselves. Typing or clicking stops that, because the cursor may have moved. If no text field is active, the words show in the small pill at the bottom of the screen.

## Words it always gets wrong

A Vietnamese model writes "commit" as "com mít". On the **Corrections** page, enter what it writes and what you mean. From then on it is right, in dictations, Live text and meetings. This works offline.

## A second look by a language model

Set up a language model on the **Models** page, then turn on **Check with a language model** on the **Corrections** page. After each dictation it looks for misheard words from the context:

- 🟢 **Fixed**: it was sure. **Undo** brings the old word back.
- 🟡 **Maybe**: it has a suggestion. **Use** takes it.
- 🔴 **Looks wrong**: something is off, but it has no good guess.

![The review panel](https://raw.githubusercontent.com/Le-Xuan-Thang/bloodvox/main/docs/images/review.png)

Your choices are remembered as hints for the next time. With Live text off, the words wait for the answer; **Esc** types them as they were heard. If the model does not answer, you get them that way too.

**Use** and **Undo** change the text where it was typed, as long as you have not typed or clicked elsewhere. Otherwise the new text goes to the clipboard.

## Paste or type

Bloodvox pastes your words, so the last dictation stays on the clipboard and **⌘V** pastes it again. If an app does not accept pasting, choose **Type** in **Settings**.
