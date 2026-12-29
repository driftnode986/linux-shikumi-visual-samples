#!/usr/bin/env bash
# sudo で UID が変わることと、setuid を見る
set -uo pipefail
# 端末があるときと同じ結果にするため、端末を用意して実行し直す
if [ ! -t 1 ]; then
  script -qec "bash '$0'" /dev/null | tr -d '\r' | sed 's/\^@//g'
  exit
fi

# #region sudo
id -u
sudo id -u
# #endregion

# #region setuid
ls -lL "$(command -v sudo)"
# #endregion

# #region process
sudo sleep 300 &
sleep 1
ps -o pid,ruid,euid,args -C sudo,sleep
# #endregion

# #region stop
sudo pkill -fx 'sleep 300'
# #endregion
wait
