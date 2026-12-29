#!/usr/bin/env bash
# root が所有するファイルを、一般ユーザーで削除する
# shellcheck disable=SC2164 # 直前の mkdir で必ずある
set -uo pipefail
trap 'sudo rm -rf ~/linux-lab/ch09/box' EXIT
mkdir -p ~/linux-lab/ch09

# #region make
cd ~/linux-lab/ch09
mkdir box
sudo install -m 600 /etc/hostname box/root.txt
ls -ld box
ls -l box/root.txt
# #endregion

# #region remove
cat box/root.txt
rm -f box/root.txt
ls box
# #endregion

# #region readonly-dir
sudo install -m 600 /etc/hostname box/root.txt
chmod u-w box
ls -ld box
rm -f box/root.txt
# #endregion

# #region cleanup
chmod u+w box
rm -rf box
# #endregion
