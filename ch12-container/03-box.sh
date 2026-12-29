#!/usr/bin/env bash
# chroot・名前空間・cgroup を組み合わせて、小さなコンテナを動かす
# shellcheck disable=SC2164 # 直前の mkdir で必ずある
set -u
cleanup() {
  rm -rf ~/linux-lab/ch12/root ~/linux-lab/ch12/box.sh
  sudo systemctl reset-failed box 2>/dev/null
}
trap cleanup EXIT
mkdir -p ~/linux-lab/ch12/root/bin ~/linux-lab/ch12/root/proc
cd ~/linux-lab/ch12
cp /usr/bin/busybox root/bin/
for c in sh ls ps head mount umount; do
  ln -s busybox root/bin/$c
done

# #region make
for c in cat cut hostname ip tail uname; do
  ln -s busybox root/bin/$c
done
mkdir root/dev
sudo mknod root/dev/zero c 1 5
cat >box.sh <<'EOF'
sudo systemd-run -q --wait --pipe --unit=box \
  -p MemoryMax=30M -p MemorySwapMax=0 \
  unshare --uts --pid --net --mount --fork \
  chroot "$PWD/root" /bin/sh -c "
    export PATH=/bin
    mount -t proc proc /proc
    hostname box
    $1"
EOF
# #endregion

# #region run
bash box.sh '
  hostname
  ls -1 /
  ps -o pid,comm
  ip -o link | cut -d : -f 2'
# #endregion

# #region oom
bash box.sh 'head -c 100m /dev/zero | tail'
systemctl show -P Result box
journalctl -k | grep '(tail)' | tail -n 1 |
  grep -oE 'Killed process.*\)|anon-rss:[0-9]+kB'
sudo systemctl reset-failed box
# #endregion

# #region kernel
uname -r
cat /proc/sys/kernel/random/boot_id
bash box.sh '
  uname -r
  cat /proc/sys/kernel/random/boot_id'
# #endregion

# #region cleanup
rm -rf root box.sh
# #endregion
