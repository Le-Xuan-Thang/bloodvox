#!/bin/sh
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
rev=c2e03f2
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$here/vendor/lib" "$here/models"

if [ ! -f "$here/vendor/lib/libtinyasr.a" ]; then
  git clone -q --filter=blob:none --no-checkout https://github.com/dkaraush/tinyasr "$tmp/t"
  cd "$tmp/t"
  git sparse-checkout set --no-cone '/src' '/include' '/Cargo.toml' '/LICENSE'
  git checkout -q "$rev"
  cargo build --release --features c-api
  cp target/release/libtinyasr.a "$here/vendor/lib/"
  cp LICENSE "$here/vendor/TINYASR-LICENSE"
fi

base=https://huggingface.co/TelegramMessenger/TinyASR/resolve/main/models
while read -r sum name; do
  [ -f "$here/models/$name" ] && continue
  curl -fL --retry 3 -o "$tmp/$name.gz" "$base/$name.gz"
  gunzip "$tmp/$name.gz"
  echo "$sum  $tmp/$name" | shasum -a 256 -c - >/dev/null
  mv "$tmp/$name" "$here/models/$name"
  echo "ok $name"
done <<'SUMS'
78ab8bfdf294829dcc804ec9403283bb9ce4e69483ea59812c49ea5934b7ee69  en-ru-uk.tzf
f6f4407b41e05e277e7f5cfd9b9ae957b1dfe763c6076a934734c0b448e09b31  silero_vad.onnx
fd4535843d26625a3267b5ca269e145007c62188da718672930bb409653e64bc  tinylid.bin
6c4f2ad58ad6444bae8c636c98d0ed6ef8305f266bac5769d948dcb366ade31f  vi.tzf
SUMS

base=https://huggingface.co/FluidInference/speaker-diarization-coreml/resolve/7eab74f3463c736418d0eb10296261ae581146c9
while read -r sum name; do
  [ -f "$here/models/voices/$name" ] && continue
  mkdir -p "$tmp/$(dirname "$name")" "$here/models/voices/$(dirname "$name")"
  curl -fsSL --retry 3 -o "$tmp/$name" "$base/$name"
  echo "$sum  $tmp/$name" | shasum -a 256 -c - >/dev/null
  mv "$tmp/$name" "$here/models/voices/$name"
  echo "ok $name"
done <<'SUMS'
8d6706436639b53830b4dbe8aaf9c9a843f7f582d63e16f3cb8bb7c6ccd58682  Embedding.mlmodelc/analytics/coremldata.bin
4a705bac27d151d9642f37609296042a15602a42253039e0921dc9e75da7e004  Embedding.mlmodelc/coremldata.bin
1854371eb6b438fb8aeac96afb45c999af7902581c06afdfcd7ff3cb1ce66be5  Embedding.mlmodelc/metadata.json
22fa958aef72a561c21f874a07cbdcd30fdf40ee961c0bc2fb67c119273b46d3  Embedding.mlmodelc/model.mil
99356b2985b8d43880a657024d941d450b38820451ccff903f76ed4e52d1868b  Embedding.mlmodelc/weights/weight.bin
0e8bd3a8b82ac123580989f490e4d9245127c535857630b543311268accc3f0a  FBank.mlmodelc/analytics/coremldata.bin
57ac436bb0671cbb5527a339134d695f752eb77f7a18966b93c6835335595759  FBank.mlmodelc/coremldata.bin
2623785f5d186893b82d01e84aa33a7704ef763c3309e02055f22dc9d871ce9a  FBank.mlmodelc/metadata.json
27aaeb21569e81bdbe2eef87789f50a37cfea800039bd134448a9417de2f30ed  FBank.mlmodelc/model.mil
9e83fdd3ea78064b078069e4d9141603c61c47a27fd19e7e3142ff7476f8db36  FBank.mlmodelc/weights/weight.bin
64265f8e7ad41a5f68d630c15288c2499cca5892ad49e20096819cdeac004cdb  Segmentation.mlmodelc/analytics/coremldata.bin
ea51481b8bd3e496ad3cf16f066ddaa37f20e8772eaac76b3393c28de20e06bc  Segmentation.mlmodelc/coremldata.bin
88dbf0b07208fe142e1729c2b4c974ad3599fcb2ae5d5f18fce782b225384124  Segmentation.mlmodelc/metadata.json
d37e4ce30b406a6b34f765f769b9baed3178cc0c2b2e299c641daa43a052dd3f  Segmentation.mlmodelc/model.mil
c3189a64946c75bc24fcb98afe89ad78c52bdbadfdf65e857fb1b81e2cc9fbb2  Segmentation.mlmodelc/weights/weight.bin
SUMS
