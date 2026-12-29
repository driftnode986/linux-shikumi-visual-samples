#!/usr/bin/env bash
# 終了コードを受け取らない親を作り、ゾンビプロセスを見る
trap 'kill "$parent" 2>/dev/null' EXIT

# #region make
bash -c 'sleep 60 & exec sleep 1000' &
parent=$!
sleep 1
child=$(pgrep -P "$parent")
ps -o pid,ppid,stat,rss,args -p "$parent,$child"
# #endregion

# #region zombie
sleep 60
ps -o pid,ppid,stat,rss,args -p "$parent,$child"
# #endregion

# #region kill9
kill -9 "$child"
sleep 1
ps -o pid,ppid,stat,rss,args -p "$parent,$child"
# #endregion

# #region parent
kill "$parent"
sleep 1
ps -o pid,ppid,stat,rss,args -p "$parent,$child"
# #endregion
exit 0
