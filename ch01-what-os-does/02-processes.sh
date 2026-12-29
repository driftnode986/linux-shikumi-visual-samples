#!/usr/bin/env bash
# CPU の数とプロセスの数を比べる
# shellcheck disable=SC2046 # PID を1つずつ渡す
# shellcheck disable=SC2009 # 状態の列で絞る

# #region count
nproc
ps -e --no-headers | wc -l
# #endregion

# #region list
ps -eo pid,stat,comm | head -n 6
# #endregion

# #region states
ps -eo s --no-headers | sort | uniq -c
# #endregion

# #region running
ps -eo s,comm --no-headers | grep '^R'
# #endregion

# #region sleep
sleep 300 &
sleep 300 &
sleep 300 &
ps -o pid,stat,comm -C sleep
# #endregion

# #region again
ps -e --no-headers | wc -l
ps -eo s --no-headers | sort | uniq -c
# #endregion

# #region cleanup
kill $(jobs -p)
# #endregion
wait

# #region after
ps -e --no-headers | wc -l
# #endregion
