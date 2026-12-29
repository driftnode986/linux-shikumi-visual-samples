#!/usr/bin/env bash
# 待ち受けるアドレスで、届く範囲が変わることを確かめる
set -u
trap 'pkill -fx "nc -l .*9000"' EXIT

# #region loopback
ip=$(hostname -I | cut -d ' ' -f 1)
nc -l 127.0.0.1 9000 </dev/null &
sleep 1
echo HELLO | nc -v -N "$ip" 9000 2>&1 |
  grep -o 'failed.*'
pkill -fx 'nc -l 127.0.0.1 9000'
# #endregion
sleep 0.5

# #region any
nc -l 0.0.0.0 9000 </dev/null &
sleep 1
ss -Hltnp 'sport = 9000' | awk '{ print $1, $4, $6 }'
echo HELLO | nc -N "$ip" 9000
# #endregion
