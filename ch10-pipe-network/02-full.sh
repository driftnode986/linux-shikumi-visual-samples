#!/usr/bin/env bash
# 受け取る側が読まないとき、書き込む側が待つことを確かめる
# shellcheck disable=SC2164,SC2216 # 実験のため、わざとこう書く
set -uo pipefail
trap 'pkill -fx "sleep 10[01]"; rm -f ~/linux-lab/ch10/pipe1' EXIT
mkdir -p ~/linux-lab/ch10

# #region full
cd ~/linux-lab/ch10
dd if=/dev/zero bs=1k count=100 | sleep 100 &
sleep 1
grep wchar /proc/"$(pgrep -x dd)"/io
ps -o pid,stat,wchan:16,comm -C dd
# #endregion

# #region release
pkill -fx 'sleep 100'
# #endregion
sleep 0.5

# #region sigpipe
yes | head -n 1
echo "${PIPESTATUS[@]}"
# #endregion

# #region fifo-make
mkfifo pipe1
ls -l pipe1
# #endregion
# #region fifo-write
echo HELLO >pipe1 &
# #endregion
# #region fifo-read
cat pipe1
# #endregion

# #region cleanup
rm pipe1
# #endregion
