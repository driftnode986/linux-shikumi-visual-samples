#!/usr/bin/env bash
# シェルがコマンドのファイルを探す場所を見る
# shellcheck disable=SC2164 # /usr は必ずある

# #region path
echo "$PATH" | tr ':' '\n'
type -P ls
# #endregion

# #region missing
bash -c 'PATH=/no-such-dir; ls -d /; /usr/bin/ls -d /'
# #endregion

# #region cd
type cd
# #endregion

# #region cd-child
cd /usr
bash -c 'cd /etc; pwd'
pwd
# #endregion
