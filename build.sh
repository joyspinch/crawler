#!/usr/bin/env bash
# macOS/Linux 构建：./build.sh [zanc 额外参数]  → build/mac/crawler
set -euo pipefail
cd "$(dirname "$0")"
ZAN_HOME="${ZAN_HOME:-$(cd "$(dirname "$0")" && while [ "$PWD" != "/" ] && [ ! -d "$PWD/zan-lang" ]; do cd ..; done; [ -d "$PWD/zan-lang" ] && echo "$PWD/zan-lang" || echo "$HOME/Desktop/zan-lang")}"
ZAN_PKG_ARGS=()
if [ ! -d "$ZAN_HOME/packages" ]; then
  ZAN_PACKAGES_DIR="${ZAN_PACKAGES_DIR:-$(dirname "$ZAN_HOME")/zan-packages-split}"
  [ -d "$ZAN_PACKAGES_DIR" ] && ZAN_PKG_ARGS=(--pkg-dir "$ZAN_PACKAGES_DIR")
fi
if [ "$(uname)" = Darwin ] && [ -z "${DYLD_LIBRARY_PATH:-}" ]; then
  for d in "$HOME/.homebrew/opt/llvm/lib" "$(dirname "$(dirname "$ZAN_HOME")")/.homebrew/opt/llvm/lib" /opt/homebrew/opt/llvm/lib /usr/local/opt/llvm/lib; do
    if [ -d "$d" ]; then export DYLD_LIBRARY_PATH="$d"; break; fi
  done
fi
OUT="${OUT:-build/mac/crawler}"
mkdir -p "$(dirname "$OUT")"
python3 ../tools/lang.py gen client/src >/dev/null
rm -f "$OUT"   # 先删旧产物：编译失败时 test -x 才能报错，不会误用旧二进制
"$ZAN_HOME/build/zanc" client/src ../common/kit ../common/platform/src --auto-stdlib --package-project "$ZAN_HOME" ${ZAN_PKG_ARGS[@]+"${ZAN_PKG_ARGS[@]}"} --publish --no-strict-null --link-mode static "$@" -o "$OUT" 2>&1 \
  | grep -v -E "debug info with an invalid version|duplicate libraries|nounwind|^Optimization report|^  (Escape|ARC|DCE|Devirt):" || true
test -x "$OUT"
