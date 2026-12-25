# vyslo-tube-waker

Vyslo TUBE / MUSIC の作業員（Render 無料サービス、今は 2 台: tube-2 / tube-3）を 10 分ごとに起こす。

- 日本時間の日付で担当を決める: `(日 - 1) % 台数`（`servers.txt` の並び順）→ 今は奇数日 tube-2・偶数日 tube-3
- tube-1 (re1) は Render がカード登録を求めたため作っていない。作ったら `servers.txt` の先頭に戻す
- 担当の `/healthz` が 60 秒たっても返らなければ、次の番号のサーバーを呼ぶ
- 日本時間 23:50 以降は翌日の担当も起こしておく
- サーバーの URL は `servers.txt`。**公開リポジトリなので秘密情報は置かない。**
