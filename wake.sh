#!/bin/bash
# 日本時間の日付で担当を決めて /healthz を呼ぶ。60 秒待っても失敗したら次の番号へ。
# 23:50 以降は翌日の担当も先に起こす。
set -u
mapfile -t S < <(grep -E '^https://' servers.txt)
N=${#S[@]}
wake_from() { # $1 = 担当の番号 (0 始まり)
  for k in $(seq 0 $((N-1))); do
    i=$(( ($1 + k) % N )); u="${S[$i]}/healthz"
    code=$(curl -s -o /dev/null -w '%{http_code}' -m 60 --retry 2 --retry-delay 5 --retry-all-errors "$u")
    echo "$(TZ=Asia/Tokyo date '+%F %T') $u -> $code"
    [ "$code" = "200" ] && return 0
  done
  return 1
}
D=$(TZ=Asia/Tokyo date +%-d); HM=$(TZ=Asia/Tokyo date +%H%M)
wake_from $(( (D - 1) % N ))
if [ "$HM" -ge 2350 ]; then
  D2=$(TZ=Asia/Tokyo date -d tomorrow +%-d); wake_from $(( (D2 - 1) % N ))
fi
exit 0
