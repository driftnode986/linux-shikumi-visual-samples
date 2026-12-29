#!/usr/bin/env bash
# 実行ファイルが1つだけのディレクトリを作り、そこを / にして動かす
# shellcheck disable=SC2164,SC2012 # 実験のため、わざとこう書く
set -u
trap 'rm -rf ~/linux-lab/ch12/root' EXIT

# #region make
mkdir -p ~/linux-lab/ch12
cd ~/linux-lab/ch12
mkdir -p root/bin root/proc
cp /usr/bin/busybox root/bin/
for c in sh ls ps head mount umount; do
  ln -s busybox root/bin/$c
done
ls -1 root root/bin
# #endregion

# #region chroot
ls -x -w 50 -T 0 /
sudo chroot root /bin/ls -1 /
# #endregion

# #region leak
sudo chroot root /bin/sh -c '
  mount -t proc proc /proc
  ps -o pid,comm | head -n 2
  umount /proc'
# #endregion
