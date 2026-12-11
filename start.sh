#!/usr/bin/env bash
# Codespaces を開くたびに: アプリを裏で起動する（ログは app/data/server.log）
set -euo pipefail
cd "$(dirname "$0")/../app"
if curl -s -m 2 http://127.0.0.1:3000/api/auth-mode >/dev/null; then exit 0; fi
DB_PATH=data/codespace.db HOST=0.0.0.0 PORT=3000 AUTH_MODE=local \
  TEACHER_IDS=t001 \
  nohup npm start > data/server.log 2>&1 &
echo "タイピング練習を起動しています: ポート 3000（「ポート」タブから開けます）"
