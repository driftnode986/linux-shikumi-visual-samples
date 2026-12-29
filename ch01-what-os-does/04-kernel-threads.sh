#!/usr/bin/env bash
# カーネルスレッドと、それ以外のプロセスの数を比べる

# #region args
ps -o pid,args -p 1,2,4
# #endregion

# #region count
ps --ppid 2 -p 2 --no-headers | wc -l
ps --ppid 2 -p 2 -N --no-headers | wc -l
# #endregion
