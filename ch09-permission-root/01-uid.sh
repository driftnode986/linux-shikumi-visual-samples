#!/usr/bin/env bash
# プロセスの UID と、ファイルの UID・パーミッションを見る
# shellcheck disable=SC2164 # 直前の mkdir で必ずある
set -uo pipefail
trap 'rm -f ~/linux-lab/ch09/own.txt' EXIT

# #region id
id -u
id -g
ls -ln /etc/shadow /etc/passwd
# #endregion

# #region denied
head -n 1 /etc/passwd
strace -e trace=openat cat /etc/shadow 2>&1 |
  grep shadow | sed -E 's/\(.*\) += / = /'
# #endregion

# #region order
mkdir -p ~/linux-lab/ch09
cd ~/linux-lab/ch09
echo hello >own.txt
chmod 066 own.txt
ls -l own.txt
cat own.txt
# #endregion

# #region cleanup
rm -f own.txt
# #endregion
