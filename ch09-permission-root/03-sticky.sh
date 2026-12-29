#!/usr/bin/env bash
# /tmp にある他人のファイルを削除できないことを確かめる
set -uo pipefail
trap 'sudo rm -f /tmp/ch09' EXIT

# #region sticky
ls -ld /tmp
sudo touch /tmp/ch09
rm -f /tmp/ch09
# #endregion

# #region cleanup
sudo rm /tmp/ch09
# #endregion
