<p align="center">
  <img src="../images/icon.png" width="112" alt="Bloodvox">
</p>
<h1 align="center">Bloodvox</h1>
<p align="center">
  <strong>말하고, 놓으면, 입력됩니다.</strong><br>
  Mac을 위한 음성 입력과 실시간 회의 자막. 무료 오픈 소스이며 기본적으로 오프라인에서 동작합니다.
</p>
<p align="center">
  <a href="../../README.md">English</a> ·
  <a href="README.vi.md">Tiếng Việt</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <b>한국어</b> ·
  <a href="README.es.md">Español</a>
</p>
<p align="center">
  <a href="https://github.com/Le-Xuan-Thang/bloodvox/releases/latest"><b>⬇︎ Mac용 다운로드</b></a>
</p>
<p align="center">
  <img src="../images/demo.gif" width="900" alt="단축키를 누른 채 말해 글을 입력하고, 이어서 세 사람의 통화에 실시간 자막과 번역이 표시되는 모습">
</p>

말하기는 타자보다 빠릅니다. 어떤 앱에서든 단축키를 누른 채 말하고 손을 떼면, 말한 내용이 커서 위치에 입력됩니다. 회의에서는 누가 무슨 말을 하는지 원문과 내 언어로 바로 보여 줍니다.

계정도, 구독도, 추적도 없습니다. 직접 서버를 선택하지 않는 한 목소리는 Mac 밖으로 나가지 않습니다.

## 0.2의 새로운 기능

- **들리는 모든 것에 자막을.** 온라인 회의, 동영상, 현장 대화까지. 자막은 모든 앱 위에 떠 있고, 어느 가장자리든 끌어서 크기를 바꿀 수 있습니다.
- **누가 말했는지 구분합니다.** 사람마다 글자와 색이 붙습니다(A, B, C). 모두 Mac 안에서 처리합니다.
- **말하는 동안 번역합니다.** 20개 언어를 지원하며 원하는 언어 모델을 사용합니다.
- **입력한 글을 다시 살핍니다.** 언어 모델이 잘못 들은 단어를 찾고, 애매한 단어는 직접 결정합니다.
- **나만의 교정 목록.** 늘 틀리는 단어는 한 번만 알려 주세요.
- **원하는 만큼 말하세요.** 2분 제한이 없어졌습니다.

## 사용 방법

- **⌥ `** 를 누른 채 말하고, 놓으면 입력됩니다.
- **⌥ 1** 로 시작하고 다시 누르면 끝납니다. 긴 글에 좋습니다.
- **⌥ 2** 로 회의를 시작하거나 끝냅니다.
- **Esc** 로 취소합니다.

베트남어와 영어가 들어 있습니다. 한국어를 포함한 약 70개 언어는 **Models** 페이지에서 클릭 한 번으로 추가합니다(팩당 30~40 MB). 앱 화면은 현재 영어입니다.

## 설치

Apple 실리콘 Mac과 macOS 15 이상이 필요합니다.

1. [최신 릴리스](https://github.com/Le-Xuan-Thang/bloodvox/releases/latest)에서 `.dmg` 파일을 내려받아 열고 **Bloodvox** 를 Applications(응용 프로그램)로 끌어다 놓습니다.
2. 앱을 엽니다. Apple 유료 인증서로 서명하지 않아 처음에는 macOS가 차단합니다. **시스템 설정 → 개인정보 보호 및 보안** 에서 아래로 내려 **그래도 열기** 를 클릭하세요.
3. **손쉬운 사용**(글자 입력)과 **마이크**(음성 듣기)를 허용합니다.

## 개인정보 보호

소리는 디스크에 저장하지 않습니다. API 키는 macOS 키체인에 보관합니다. 텍스트는 언어 모델을 켰을 때만, 직접 입력한 주소로만 보냅니다.

## 함께 만들기

도움이 되었다면 ⭐ 를 눌러 주세요. 사용하는 언어를 얼마나 잘 알아듣는지 [알려 주시거나](https://github.com/Le-Xuan-Thang/bloodvox/issues/new/choose) [기여 안내](../../CONTRIBUTING.md)를 읽어 보세요.

📖 [전체 안내서(영어)](../wiki/Home.md)

## 라이선스

[MIT](../../LICENSE) © 2026 Le Xuan Thang
