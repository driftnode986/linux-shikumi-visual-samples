#!/usr/bin/env bash
# echo が呼び出すシステムコールを strace で見る
set -euo pipefail

# #region prepare
mkdir -p ~/linux-lab/ch02
cd ~/linux-lab/ch02
# #endregion
trap 'rm -f ~/linux-lab/ch02/*.txt' EXIT

# #region run
strace -o echo.txt /usr/bin/echo hello
# #endregion

# #region write
grep 'hello\\n' echo.txt
# #endregion

# #region type
type -a echo
# #endregion

# #region builtin
strace -o bash.txt bash -c 'echo hello'
grep 'hello\\n' bash.txt
# #endregion
