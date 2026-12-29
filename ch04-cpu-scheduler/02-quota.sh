#!/usr/bin/env bash
# CPU の使用率に 20% の上限を付ける
trap 'sudo systemctl stop quota-lab 2>/dev/null' EXIT

# #region start
sudo systemd-run --unit=quota-lab -p CPUQuota=20% \
  -p CPUQuotaPeriodSec=1s -p StandardOutput=null yes
pid=$(systemctl show -P MainPID quota-lab)
# #endregion

# #region usage
top -b -d 5 -n 2 -p "$pid" | tail -n 2 |
  awk '{ print $1, $4, $9, $12 }'
# #endregion

# #region stat
group=/sys/fs/cgroup/system.slice/quota-lab.service
cat $group/cpu.max
grep -E 'nr_periods|nr_throttled' $group/cpu.stat
# #endregion

# #region cleanup
sudo systemctl stop quota-lab
# #endregion
