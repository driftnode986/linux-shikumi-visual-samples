#!/usr/bin/env bash
# 章のディレクトリで実行する検査: ShellCheck・shfmt・1行の長さ・結果の有無と新しさ
set -euo pipefail

shopt -s nullglob
scripts=()
for f in *.sh; do
  case "$f" in
    [0-9][0-9]-*.sh) scripts+=("$f") ;;
    *)
      echo "FAIL: 名前が NN-<名前>.sh ではない: $f"
      exit 1
      ;;
  esac
done
if [ "${#scripts[@]}" -eq 0 ]; then
  echo "FAIL: スクリプトが0本: $(basename "$PWD")"
  exit 1
fi

shellcheck "${scripts[@]}"
shfmt -d -i 2 -ci "${scripts[@]}"
python3 "$(dirname "$0")/check-width.py" 57 72 "${scripts[@]}"

fail=0
for script in "${scripts[@]}"; do
  name=${script%.sh}
  for os in 2604 2404; do
    log="logs/$os/$name.txt"
    if [ ! -s "$log" ]; then
      echo "FAIL: 結果が無い: $log"
      fail=1
      continue
    fi
    want="$(shasum -a 256 "$script" | cut -d' ' -f1)"
    want="$want $(shasum -a 256 "$log" | cut -d' ' -f1)  $os/$name"
    if ! grep -qxF "$want" logs/SHA256SUMS; then
      echo "FAIL: スクリプトか結果が、動かしたときと違う: $os/$name"
      fail=1
    fi
  done
done
for log in logs/*/*.txt; do
  name=$(basename "$log" .txt)
  if [ ! -f "$name.sh" ]; then
    echo "FAIL: スクリプトの無い結果: $log"
    fail=1
  fi
done
[ "$fail" -eq 0 ] && echo "OK: $(basename "$PWD") スクリプト ${#scripts[@]} 本"
exit "$fail"
