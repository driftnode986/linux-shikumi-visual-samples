#!/usr/bin/env bash
# シェルが ls を起動するところを記録する
set -euo pipefail

# #region prepare
mkdir -p ~/linux-lab/ch03
cd ~/linux-lab/ch03
# #endregion
trap 'rm -f ~/linux-lab/ch03/ls.txt' EXIT

# #region run
strace -f -o ls.txt \
  -e trace=clone,execve,wait4,exit_group -e signal=none \
  bash -c 'ls / >/dev/null; true'
head -n 8 ls.txt | cut -c 1-57
# #endregion
