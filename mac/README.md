# mac

Every call to macOS. The rest of the app uses these files and never calls the system itself.

| File | What it does |
|---|---|
| `mac.blood` | the bindings, permissions, the pointer and the app itself |
| `keyboard.blood` | the global shortcuts, through an event tap |
| `paste.blood` | puts text at the cursor, pasted or typed, and changes it there |
| `mic.blood` | records the microphone |
| `sound.blood` | records what this Mac plays |
| `keychain.blood` | API keys |
| `tray.blood` | the menu bar icon |
| `wake.blood` | wakes the event loop from callbacks and workers |

## Worth knowing

- **The event tap must never wait.** It queues an action and returns.
- **Input methods such as EVKey** take the keys this app types and send them again as their own. Typed events therefore carry the space key, and those repeated keys are not taken for the user's. Test with one running when you change `paste.blood` or `keyboard.blood`.
- **Accessibility belongs to one exact build.** After an update the switch can look on while macOS refuses.
- **The sound of this Mac** arrives on a thread of its own that may not touch the app's memory, so it crosses over through a socket.
- **`kCFRunLoopCommonModes`** is compared by address. Use the system's constant, not an equal string.
- **The pointer** over the subtitles can change while another app is in front only with a call macOS does not document (`allow_hands`).
- A new C function also needs its name in [`package.blood`](../package.blood).
