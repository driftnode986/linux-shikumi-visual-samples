#!/usr/bin/env bash
# 無いファイルを読ませて、エラーがどこから来るかを見る
set -uo pipefail
mkdir -p ~/linux-lab/ch02
cd ~/linux-lab/ch02 || exit 1
trap 'rm -f ~/linux-lab/ch02/*.txt' EXIT

# #region run
strace -o cat.txt cat /no-such-file
# #endregion

# #region enoent
grep no-such-file cat.txt | grep ENOENT | fold -s -w 55
# #endregion

# #region stdout
cat /no-such-file >out.txt
wc -c out.txt
# #endregion

# #region stderr
cat /no-such-file 2>err.txt
cat err.txt
# #endregion
