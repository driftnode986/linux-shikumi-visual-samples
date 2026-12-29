#!/usr/bin/env bash
# プログラムが 500 MiB を使ったときの free を見る

# #region before
free -m | cut -c 1-4,16-44,57-80
# #endregion

# #region use
(
  head -c 500M /dev/zero
  sleep 30
) | tail >/dev/null &
sleep 5
free -m | cut -c 1-4,16-44,57-80
# #endregion

# #region after
wait
free -m | cut -c 1-4,16-44,57-80
# #endregion

# #region swap
vmstat 1 3 | cut -c 1-57
# #endregion
