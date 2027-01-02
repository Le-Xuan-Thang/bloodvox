<p align="center">
  <img src="../images/icon.png" width="112" alt="Bloodvox">
</p>
<h1 align="center">Bloodvox</h1>
<p align="center">
  <strong>开口说，松开键，字就打好了。</strong><br>
  Mac 上的语音输入与实时会议字幕。免费、开源，默认离线运行。
</p>
<p align="center">
  <a href="../../README.md">English</a> ·
  <a href="README.vi.md">Tiếng Việt</a> ·
  <b>简体中文</b> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a> ·
  <a href="README.es.md">Español</a>
</p>
<p align="center">
  <a href="https://github.com/Le-Xuan-Thang/bloodvox/releases/latest"><b>⬇︎ 下载 Mac 版</b></a>
</p>
<p align="center">
  <img src="../images/demo.gif" width="900" alt="按住快捷键说话即可输入文字；随后是三人通话的实时字幕和翻译">
</p>

说话比打字快。在任何应用里按住快捷键，说出想写的内容，然后松开，文字就出现在光标处。开会时，它会实时显示谁在说什么，同时显示原文和你的语言。

无需账号，无需订阅，没有跟踪。除非你自己选择服务器，否则你的声音只留在 Mac 上。

## 0.2 版新功能

- **为你听到的一切加字幕**：线上会议、视频、现场讲话。字幕浮在所有应用之上，拖动任意一边即可调整大小。
- **分清谁在说话。** 每个人有自己的字母和颜色：A、B、C。识别在你的 Mac 上完成。
- **边说边译**，支持 20 种语言，使用你选择的语言模型。
- **检查刚说的话。** 语言模型找出听错的词，拿不准的由你决定。
- **自己的纠错表。** 某个词总是写错，只需告诉它一次。
- **想说多久就说多久。** 不再有两分钟的限制。

## 使用方法

- 按住 **⌥ `** 说话，松开即输入。
- 按 **⌥ 1** 开始，再按一次结束，适合较长的内容。
- 按 **⌥ 2** 开始或结束会议。
- 按 **Esc** 取消。

内置越南语和英语。中文、粤语等约 70 种语言可在 **Models** 页面一键下载，每个语言包 30 到 40 MB。应用界面目前为英文。

## 安装

需要搭载 Apple 芯片、macOS 15 或更高版本的 Mac。

1. 从[最新版本](https://github.com/Le-Xuan-Thang/bloodvox/releases/latest)下载 `.dmg` 文件，打开后把 **Bloodvox** 拖到 Applications（应用程序）。
2. 打开应用。由于没有使用 Apple 的付费证书签名，macOS 第一次会阻止它。前往 **系统设置 → 隐私与安全性**，向下滚动并点击 **仍要打开**。
3. 允许 **辅助功能**（用来替你输入）和 **麦克风**（用来听你说话）。

## 隐私

声音从不写入磁盘。API 密钥保存在 macOS 钥匙串中。只有在你启用语言模型后才会发送文字，并且只发送到你填写的地址。

## 一起改进

如果 Bloodvox 帮你少打了字，请给项目点一颗 ⭐。也欢迎[告诉我们](https://github.com/Le-Xuan-Thang/bloodvox/issues/new/choose)它对你的语言识别得如何，或阅读[贡献指南](../../CONTRIBUTING.md)。

📖 [完整指南（英文）](../wiki/Home.md)

## 许可证

[MIT](../../LICENSE) © 2026 Le Xuan Thang
