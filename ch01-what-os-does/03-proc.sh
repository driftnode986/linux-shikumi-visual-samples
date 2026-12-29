#!/usr/bin/env bash
# /proc を読むと、カーネルがその場で中身を作る
# shellcheck disable=SC2012 # 数字の名前だけを数える

# #region size
ls -l /proc/uptime
# #endregion

# #region read
cat /proc/uptime
sleep 3
cat /proc/uptime
# #endregion

# #region meminfo
head -n 3 /proc/meminfo
# #endregion

# #region pids
ls -d /proc/[0-9]* | wc -l
ps -e --no-headers | wc -l
# #endregion

# #region mount
findmnt /proc
# #endregion
