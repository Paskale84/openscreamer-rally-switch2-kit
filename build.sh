#!/bin/bash
# Build OpenScreamer Rally for Switch 2 (needs git and Docker)
set -e
cd "$(dirname "$0")"
SRC=work/openscreamer
STAMP="$(cat switch2.patch icon.jpg | cksum)"
# a newer patch or icon: start again from a clean copy
if [ "$(cat "$SRC/.patched" 2>/dev/null)" != "$STAMP" ]; then
  rm -rf "$SRC"; mkdir -p work
  git clone -q https://github.com/Zer0one/openscreamer "$SRC"
  git -C "$SRC" checkout -q a8251ec64266dd1212e4f78d53ae7a0e7205cf16
  git -C "$SRC" apply --whitespace=nowarn "$PWD/switch2.patch"
  mkdir -p "$SRC/switch2"
  cp icon.jpg "$SRC/switch2/icon.jpg"
  echo "$STAMP" > "$SRC/.patched"
fi
docker build -t openscreamer-rally-switch2 .
mkdir -p out
docker run --rm -v "$PWD:/kit" -w "/kit/$SRC" openscreamer-rally-switch2 bash /kit/compile.sh
