#!/bin/sh
# Builds the pinned TinyASR engine and downloads its model packs. Run once before `blood build`.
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
