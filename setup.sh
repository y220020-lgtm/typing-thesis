#!/usr/bin/env bash
# Codespaces を作ったときに 1 回だけ: 依存を入れ、デモ用の DB を作り、画面をビルドする
set -euo pipefail
cd "$(dirname "$0")/../app"
npm ci
mkdir -p data
DB_PATH=data/codespace.db npm run db:init
npm run build
