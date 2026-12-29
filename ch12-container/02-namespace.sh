#!/usr/bin/env bash
# 名前空間で、ホスト名・プロセス・ネットワークを分ける
set -u
trap 'sudo pkill -fx "sleep 1000"' EXIT

# #region uts
sudo unshare --uts sh -c 'hostname box; hostname'
hostname
# #endregion

# #region pid
sudo unshare --pid --fork --mount-proc \
  sh -c 'echo $$; ps -o pid,ppid,args'
# #endregion

# #region outside
sudo unshare --pid --fork --mount-proc sleep 1000 &
sleep 1
pid=$(pgrep -fx 'sleep 1000')
grep NSpid "/proc/$pid/status"
# #endregion

# #region ns
sudo readlink "/proc/$pid/ns/pid"
readlink /proc/self/ns/pid
# #endregion

# #region stop
sudo kill -9 "$pid"
# #endregion

# #region net
ip -br link | awk '{ print $1, $2 }'
echo ---
sudo unshare --net ip -br link | awk '{ print $1, $2 }'
# #endregion
