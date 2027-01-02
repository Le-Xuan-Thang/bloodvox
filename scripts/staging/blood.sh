#!/bin/sh
set -eu
for d in vendor models; do
  [ -e "$d" ] || cp -Rc "${BLOODVOX_ASSETS:?set it to a checkout with vendor and models}/$d" "$d"
done
exec blood "$@"
