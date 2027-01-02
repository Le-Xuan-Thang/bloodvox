# Models

Everything Bloodvox uses to recognize, correct and translate is on the **Models** page.

## Language packs

Vietnamese and English are included. About 70 more languages come in packs of 30 to 40 MB: Chinese, Cantonese, Japanese, Korean, Spanish, French, German, Thai, Indonesian, Hindi, Arabic and many others. Click **Download**, then choose the language on the **Dictation** page. Each pack is checked by its SHA-256 before use and works offline.

## Your own speech server

Choose **My server** to use any model you run, on any server with OpenAI's `/v1/audio/transcriptions`: whisper.cpp, faster-whisper, vLLM, LocalAI and others. For example, with whisper.cpp:

```sh
whisper-server -m ggml-large-v3-turbo.bin --port 8080
```

Enter `http://127.0.0.1:8080/inference` and press **Test connection**. For a server with OpenAI's paths, enter its base address, such as `http://127.0.0.1:8000/v1`.

Every recording then goes to that address. Use `https` if the server is not on your own network. Speech servers that need an API key are not supported yet.

![The Models page set to your own server](https://raw.githubusercontent.com/Le-Xuan-Thang/bloodvox/main/docs/images/server.png)

## A language model

Optional. One model [checks your dictations](Dictation.md#a-second-look-by-a-language-model) and [translates meetings](Meetings.md#translation). Any provider with OpenAI's `/v1/chat/completions` works: your own server, or Claude at `https://api.anthropic.com/v1`.

1. Enter the address, the name of the model and, if it needs one, the API key.
2. If the model thinks before it answers, set **Thinking** to **Short**. Subtitles cannot wait for long thoughts.
3. Press **Test**. It translates a sentence, corrects another and shows how long each took.

The key is kept in your macOS keychain and belongs to that one address. Only text is sent, never sound.
