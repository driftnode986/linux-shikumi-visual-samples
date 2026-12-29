#!/usr/bin/env bash
# CPU を使う処理を2つ動かして、ロードアベレージの変化を見る
# shellcheck disable=SC2046 # PID を1つずつ渡す
trap 'kill $(jobs -p) 2>/dev/null' EXIT
# 前の実験の影響が消えるのを待つ
sleep 240

# #region run
cat /proc/loadavg
yes >/dev/null &
yes >/dev/null &
sleep 60
cat /proc/loadavg
# #endregion

# #region cleanup
kill $(jobs -p)
# #endregion
exit 0
