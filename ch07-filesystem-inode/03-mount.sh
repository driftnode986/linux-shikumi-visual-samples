#!/usr/bin/env bash
# 1つのファイルを仮想のディスクにして、マウントする
set -euo pipefail
cleanup() {
  sudo umount ~/linux-lab/ch07/mnt 2>/dev/null || true
  rm -rf ~/linux-lab/ch07/{disk.img,mnt,mv.txt,m.txt,n.txt}
}
trap cleanup EXIT
mkdir -p ~/linux-lab/ch07

# #region make
cd ~/linux-lab/ch07
truncate -s 20M disk.img
mkfs.ext4 -q -N 32 disk.img
mkdir mnt
echo old >mnt/old.txt
ls mnt
df -h mnt | awk '{ print $1, $2, $4, $6 }'
# #endregion

# #region mount
sudo mount disk.img mnt
sudo chown "$USER" mnt
ls mnt
df -h mnt | awk '{ print $1, $2, $4, $6 }'
# #endregion

# #region mv
echo hello >m.txt
strace -o mv.txt -e trace=/rename,/unlink,read,write \
  mv m.txt n.txt
grep -E 'txt|hello' mv.txt | sed -E 's/\(.*\) += / = /'
# #endregion

# #region mv-other
strace -o mv.txt -e trace=/rename,/unlink,read,write \
  mv n.txt mnt/n.txt
grep -E 'txt|hello' mv.txt | sed -E 's/\(.*\) += / = /'
# #endregion

# #region full
for i in $(seq 40); do
  touch "mnt/$i" || break
done
# #endregion

# #region df
df -h mnt | awk '{ print $1, $2, $3, $4, $5 }'
df -i mnt | awk '{ print $1, $2, $3, $4, $5 }'
# #endregion

# #region umount
sudo umount mnt
ls mnt
# #endregion

# #region cleanup
rm -r disk.img mnt mv.txt
# #endregion
