#!/usr/bin/env bash
# ファイル名と inode の関係を、2種類のリンクで見る
set -euo pipefail
trap 'rm -f ~/linux-lab/ch07/{a,b,s}.txt' EXIT

# #region number
mkdir -p ~/linux-lab/ch07
cd ~/linux-lab/ch07
echo hello >a.txt
ls -ligo a.txt
# #endregion

# #region hard
ln a.txt b.txt
ls -ligo a.txt b.txt
# #endregion

# #region symbolic
ln -s a.txt s.txt
ls -ligo a.txt b.txt s.txt
# #endregion

# #region remove
rm a.txt
ls -ligo b.txt s.txt
cat b.txt
# #endregion

set +e
# #region broken
cat s.txt
# #endregion

# #region cleanup
rm b.txt s.txt
# #endregion
