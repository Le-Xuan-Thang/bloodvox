#!/bin/sh
set -eu
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
i=0
while [ $i -lt 9 ]; do
  echo "Hôm nay tôi muốn phát triển một tính năng mới cho ứng dụng này, sau đó kiểm tra lại toàn bộ kết quả. Sáng mai mình họp lúc chín giờ, nhớ mang theo máy tính. Phần thiết kế sẽ xong trước ngày mười lăm."
  i=$((i + 1))
done > "$tmp/text"
echo "Đây là câu cuối cùng của bài nói rất dài." >> "$tmp/text"
say -v Linh -o "$tmp/long.wav" --data-format=LEI16@16000 --file-format=WAVE -f "$tmp/text"
seconds=$(( ($(stat -f %z "$tmp/long.wav") - 44) / 32000 ))
[ "$seconds" -gt 125 ] || { echo "only $seconds s of sound"; exit 1; }
for tool in transcribe livetest; do
  sh scripts/staging/blood.sh build "bloodvox.tools.$tool.main" --opt 3 -o "$tmp/$tool" >/dev/null
  "$tmp/$tool" models vi "$tmp/long.wav" | tail -1 > "$tmp/$tool.out"
  grep -q "câu cuối cùng của bài nói rất dài" "$tmp/$tool.out" || { echo "$tool lost the end of $seconds s"; exit 1; }
done
echo "$seconds s of sound, last sentence kept live and whole"
