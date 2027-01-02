# Troubleshooting

### The shortcuts do nothing

Switch on Bloodvox under **System Settings → Privacy & Security → Accessibility**. After an update the switch can look on while macOS still refuses. Turn it off and on again, or remove Bloodvox from the list and add it again.

### It hears no speech

Switch on Bloodvox under **Privacy & Security → Microphone**, and check which microphone your Mac uses under **Sound → Input**.

### A meeting does not hear this Mac

Switch on Bloodvox under **Privacy & Security → Screen & System Audio Recording**, then quit and reopen it.

### The words do not appear

Press **⌘V**: your last dictation is on the clipboard. If that happens often in one app, choose **Type** instead of **Paste** in **Settings**.

### The words are wrong

Choose the spoken language instead of detecting it. Add words it always gets wrong on the **Corrections** page. For hard cases, [a language model](Models.md#a-language-model) can look over each dictation.

### The translation is slow or missing

Press **Test** on the **Models** page to see how long your model takes. Set **Thinking** to **Short** if it thinks first, or use a smaller model. A line that could not be translated is shown as it was said.

### One person has two letters

Voices that change a lot, short answers and noise can split a person. Headphones and a close microphone help.

### macOS says the app is damaged or cannot be opened

See step 2 of [Install](Install.md).

Still stuck? [Open an issue](https://github.com/Le-Xuan-Thang/bloodvox/issues/new/choose) with your macOS version and the version from the **Settings** page.
