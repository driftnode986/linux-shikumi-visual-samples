# サンプルを検査する手順

サンプルを作る側の手順です。本を読み進めるときは使いません。[トップのページに戻る](../README.md)

- `run-in-vm.sh`: Multipass の仮想マシンでスクリプトを動かし、結果を `logs/` に保存する
- `check.sh`: 章ごとに、ShellCheck・shfmt・1行の長さ・結果の有無と新しさを検査する
- `check-width.py`: 1行の長さを検査する（`check.sh` が使う）

```bash
# 結果を取り直す（仮想マシンの名前、Ubuntu の版、スクリプト）
bash tools/run-in-vm.sh linux-lab 2604 ch03-process/05-zombie.sh

# 章を検査する
(cd ch03-process && bash ../tools/check.sh)
```
