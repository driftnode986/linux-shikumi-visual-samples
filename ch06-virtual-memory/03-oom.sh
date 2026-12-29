#!/usr/bin/env bash
# メモリの上限を 50 MiB にして、上限より少ない量と多い量を使わせる
set -uo pipefail
trap 'sudo systemctl reset-failed oom-lab 2>/dev/null' EXIT

# #region small
sudo systemd-run -q --wait --unit=oom-lab \
  -p MemoryMax=50M -p MemorySwapMax=0 \
  bash -c 'head -c 20M /dev/zero | tail >/dev/null'
echo $?
# #endregion

# #region large
sudo systemd-run -q --wait --unit=oom-lab \
  -p MemoryMax=50M -p MemorySwapMax=0 \
  bash -c 'head -c 200M /dev/zero | tail >/dev/null'
systemctl show -P Result oom-lab
# #endregion

# #region log
journalctl -k | grep 'Killed process' | tail -n 1 |
  grep -oE 'Killed process.*\)|anon-rss:[0-9]+kB'
# #endregion

# #region cleanup
sudo systemctl reset-failed oom-lab
# #endregion
