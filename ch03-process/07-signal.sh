#!/usr/bin/env bash
# シグナルで一時停止・再開・終了させる

# #region start
sleep 1000 &
pid=$!
sleep 1
ps -o pid,stat,args -p $pid
# #endregion

# #region stop
kill -STOP $pid
sleep 1
ps -o pid,stat,args -p $pid
# #endregion

# #region cont
kill -CONT $pid
sleep 1
ps -o pid,stat,args -p $pid
# #endregion

# #region term
kill $pid
wait $pid 2>/dev/null
echo $?
# #endregion

# #region kill
sleep 1000 &
pid=$!
kill -9 $pid
wait $pid 2>/dev/null
echo $?
# #endregion
