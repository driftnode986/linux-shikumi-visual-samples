# 動かして学ぶLinuxの仕組み サンプル

書籍『動かして学ぶLinuxの仕組み - 図解でわかるOS・カーネル・メモリ・コンテナ』の、実験のスクリプト47本と実行結果です。

> **必ず練習用の Ubuntu で実行してください。** プロセスの強制終了やサービスの追加など、環境に影響する操作が含まれます。業務で使っている環境では実行しないでください。詳しくは [DISCLAIMER.md](DISCLAIMER.md) を読んでください。

## 本とサンプルの対応

本では、コマンドの上に `ch03-process/05-zombie.sh` のようなファイル名が書いてあります。これが、このページの中の場所です。

- `ch03-process`: 第3章のディレクトリ
- `05-zombie.sh`: その章で5番目の実験のスクリプト
- `ch03-process/logs/2604/05-zombie.txt`: 本に載せた実行結果（Ubuntu 26.04 LTS）
- `ch03-process/logs/2404/05-zombie.txt`: Ubuntu 24.04 LTS での実行結果

章のページを開くと、本の節・スクリプト・実行結果の対応が表で見られます。

| 章 | スクリプト | 試すことの例 |
|---|---|---|
| [第1章　OSは何をしているのか](ch01-what-os-does/README.md) | 4本 | CPU の数とプロセスの数を比べる |
| [第2章　システムコールの仕組み](ch02-system-call/README.md) | 5本 | echo が呼び出すシステムコールを strace で見る |
| [第3章　プロセスの一生](ch03-process/README.md) | 7本 | 終了コードを受け取らない親を作り、ゾンビプロセスを見る |
| [第4章　CPUの割り当てとスケジューラ](ch04-cpu-scheduler/README.md) | 4本 | 2つの処理を、別々の CPU と、同じ CPU で動かして比べる |
| [第5章　空きメモリとページキャッシュ](ch05-page-cache/README.md) | 3本 | 500 MiB のファイルを読む前と後で、空きメモリを比べる |
| [第6章　仮想メモリの仕組み](ch06-virtual-memory/README.md) | 3本 | sleep の VSZ と RSS、アドレスの範囲を見る |
| [第7章　ファイルシステムとinode](ch07-filesystem-inode/README.md) | 3本 | 開いたままのファイルを削除して、空き容量の変化を見る |
| [第8章　ディスクへの書き込み](ch08-disk-write/README.md) | 3本 | コピーが終わった直後と、sync の後で、ディスクに書かれた量を比べる |
| [第9章　権限とroot](ch09-permission-root/README.md) | 5本 | root が所有するファイルを、一般ユーザーで削除する |
| [第10章　パイプとネットワーク](ch10-pipe-network/README.md) | 5本 | 同じマシンの中で、TCP で HELLO を送る |
| [第11章　Linuxの起動とsystemd](ch11-boot-systemd/README.md) | 2本 | サービスを作り、起動・自動起動・再起動を確かめる |
| [第12章　コンテナの仕組み](ch12-container/README.md) | 3本 | chroot・名前空間・cgroup を組み合わせて、小さなコンテナを動かす |

## 準備

Windows か Mac に [Multipass](https://canonical.com/multipass/install) を入れ、PowerShell かターミナルで、練習用の Ubuntu を作ります。詳しい手順は、本の 1-1 にあります。

```bash
multipass launch 26.04 -n linux-lab -c 2 -m 2G -d 10G
multipass shell linux-lab
```

プロンプトが `ubuntu@linux-lab:~$` に変われば、Ubuntu の中に入っています。

## 使い方

### 本を読みながら、1つずつ入力する

この使い方がおすすめです。入力するコマンドは本に載っているので、サンプルをダウンロードする必要はありません。入力の間違いを探すときや、結果を見比べるときに、章のページを開きます。

### スクリプトをまとめて動かす

Ubuntu の中で、サンプルをダウンロードして実行します。

```bash
cd ~
git clone https://github.com/driftnode986/linux-shikumi-visual-samples.git
cd linux-shikumi-visual-samples
bash ch03-process/05-zombie.sh
```

- 管理者の権限が要るコマンドには、スクリプトの中で `sudo` が付いています
- 実験に使うファイルは `~/linux-lab` に作ります。最後まで動くと、作ったファイルや起動したプロセスは片付けられます
- `# #region 名前` と `# #endregion` は、本に載せた範囲を示す目印です。実行には影響しません

## 結果が本と違うとき

PID・時刻・容量・時間は、実行するたびに変わります。値そのものではなく、実験の前と後での変わり方を見てください。

本に載せた結果は、Mac（Apple シリコン）の仮想マシンで動かした Ubuntu 26.04 LTS のものです。Ubuntu 24.04 LTS と、Intel・AMD の CPU（x86_64）の仮想マシンでも、すべてのスクリプトが動くことを確かめています。WSL2 では確かめていません。

途中で止めて元に戻せなくなったときは、Ubuntu の外で仮想マシンを削除し、「準備」のコマンドで作り直します。中のファイルはすべて消えます。

```bash
multipass delete --purge linux-lab
```

## そのほかのファイル

- [tools](tools/README.md): 実行結果を取り直したり、サンプルを検査したりするためのもの。本を読み進めるときは使いません
- [DISCLAIMER.md](DISCLAIMER.md): 免責事項
