#!/usr/bin/env bash
# root でも失敗する操作と、ケーパビリティを見る
# shellcheck disable=SC2164 # 直前の mkdir で必ずある
set -uo pipefail
cleanup() {
  cd ~/linux-lab/ch09 || exit 1
  sudo chattr -i keep.txt 2>/dev/null
  sudo umount ro 2>/dev/null
  rm -rf keep.txt ro
}
trap cleanup EXIT
mkdir -p ~/linux-lab/ch09

# #region immutable
cd ~/linux-lab/ch09
touch keep.txt
sudo chattr +i keep.txt
lsattr keep.txt
sudo rm -f keep.txt
# #endregion

# #region readonly
mkdir ro
sudo mount -t tmpfs -o ro tmpfs ro
sudo touch ro/new.txt
# #endregion

# #region port
timeout 1 nc -l 1023
timeout 1 nc -l 1024
echo $?
# #endregion

# #region capability
grep CapEff /proc/self/status
sudo grep CapEff /proc/self/status
# #endregion

# #region cleanup
sudo chattr -i keep.txt
sudo umount ro
rm -r keep.txt ro
# #endregion
