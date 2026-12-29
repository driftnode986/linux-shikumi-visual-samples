#!/usr/bin/env bash
# 仮想マシンでスクリプトを動かし、リージョンごとに分けた結果を logs/ に保存する
# 使い方: bash tools/run-in-vm.sh <VM名> <2604|2404> <chNN-xxx/MM-name.sh>
set -euo pipefail

vm=$1 os=$2 script=$3
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
chapter=$(dirname "$script")
name=$(basename "$script" .sh)
log="$chapter/logs/$os/$name.txt"

case "$os" in
  2604) want=26.04 ;;
  2404) want=24.04 ;;
  *)
    echo "OS は 2604 か 2404 を指定する: $os" >&2
    exit 2
    ;;
esac
got=$(multipass exec "$vm" -- lsb_release -rs </dev/null)
if [ "$got" != "$want" ]; then
  echo "$vm は Ubuntu ${got}。指定は ${want}" >&2
  exit 2
fi

mkdir -p "$(dirname "$log")"
tmp=$(mktemp)
src=$(mktemp)
trap 'rm -f "$tmp" "$src" "$log.new"' EXIT
# 動かすものとハッシュを取るものを同じにする
cp "$script" "$src"
# リージョンの開始と終了を結果にも出す（本に範囲を指定して載せるため）。
# 直前のコマンドの終了コード（$?）は変えない
awk '
  function mark() { print "{ __s=$?; echo \"" $0 "\"; (exit $__s); }" }
  /^# #region / { print; mark(); next }
  /^# #endregion/ { mark(); print; next }
  { print }
' "$src" >"$tmp"

# shellcheck disable=SC2016 # 変数は仮想マシンの中で展開する
remote='f=$(mktemp); cat >"$f"; bash "$f" 2>&1 </dev/null; s=$?; rm "$f"; exit $s'
status=0
multipass exec "$vm" -- bash -c "$remote" <"$tmp" >"$log.new" || status=$?
if [ "$status" -ne 0 ]; then
  cat "$log.new" >&2
  echo "失敗（終了コード ${status}）。結果は保存していない" >&2
  exit "$status"
fi
mv "$log.new" "$log"

sums="$chapter/logs/SHA256SUMS"
touch "$sums"
hash=$(shasum -a 256 "$src" | cut -d' ' -f1)
log_hash=$(shasum -a 256 "$log" | cut -d' ' -f1)
{
  grep -v "  $os/$name\$" "$sums" || true
  echo "$hash $log_hash  $os/$name"
} | LC_ALL=C sort -k3 >"$sums.new"
mv "$sums.new" "$sums"
echo "保存: $log"
