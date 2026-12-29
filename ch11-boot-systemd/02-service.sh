#!/usr/bin/env bash
# サービスを作り、起動・自動起動・再起動を確かめる
# shellcheck disable=SC2164 # systemd があれば必ずあるディレクトリ
set -u
cleanup() {
  sudo systemctl disable --now --quiet lab 2>/dev/null
  sudo rm -f /etc/systemd/system/lab.service
  sudo systemctl daemon-reload
  sudo systemctl reset-failed lab 2>/dev/null
}
trap cleanup EXIT

# #region make
cd /etc/systemd/system
sudo tee lab.service <<'EOF'
[Unit]
Description=Restart test

[Service]
ExecStart=/usr/bin/sleep 1000
Restart=always

[Install]
WantedBy=multi-user.target
EOF
sudo systemctl daemon-reload
# #endregion

# #region start
sudo systemctl start lab
systemctl is-active lab
systemctl is-enabled lab
# #endregion

# #region enable
sudo systemctl enable --quiet lab
systemctl is-enabled lab
ls multi-user.target.wants/lab.service
# #endregion

# #region before
sudo systemctl restart lab
systemctl show -p MainPID -p NRestarts lab
# #endregion

# #region kill
sudo kill -9 "$(systemctl show --value -p MainPID lab)"
sleep 1
systemctl show -p MainPID -p NRestarts lab
# #endregion

# #region log
journalctl -u lab -n 5 -o cat --no-pager | cut -d : -f 2-
# #endregion

# #region stop
sudo systemctl stop lab
sleep 1
systemctl is-active lab
# #endregion

# 続けて動かすと起動の回数の上限に達するので、数え直す
sudo systemctl reset-failed lab

# #region edit
sudo systemctl start lab
sudo sed -i 's/sleep 1000/sleep 2000/' lab.service
sudo systemctl restart lab 2>/dev/null
sleep 1
ps -o args= -p "$(systemctl show --value -p MainPID lab)"
systemctl show -p NeedDaemonReload lab
# #endregion

# #region reload
sudo systemctl daemon-reload
sudo systemctl restart lab
sleep 1
ps -o args= -p "$(systemctl show --value -p MainPID lab)"
# #endregion

# #region loop
sudo sed -i 's/sleep 2000/false/' lab.service
sudo systemctl daemon-reload
sudo systemctl reset-failed lab
sudo systemctl restart lab
sleep 3
systemctl show -p ActiveState -p NRestarts lab
journalctl -u lab -n 3 -o cat --no-pager | cut -d : -f 2-
# #endregion

# #region cleanup
sudo systemctl disable --now --quiet lab
sudo rm lab.service
sudo systemctl daemon-reload
sudo systemctl reset-failed lab
systemctl is-active lab
find /etc/systemd/system -name lab.service
cd
# #endregion
