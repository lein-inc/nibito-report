#!/bin/bash
# nibito-report: src/index.html → staticrypt 暗号化（モノクロテンプレート）→ ルート index.html
set -e
cd "$(dirname "$0")"
STATICRYPT_PASSWORD="nibito-report-2026" npx -y staticrypt src/index.html -d . --short --remember 30 \
  -t ~/Sites/_templates/staticrypt_password_template_mono.html \
  --template-title "株式会社ニビト サイト分析レポート" --template-instructions "パスワードを入力してください" \
  --template-button "閲覧する" --template-placeholder "パスワード" --template-remember "このブラウザを記憶する" \
  --template-error "パスワードが違います" --template-toggle-show "表示" --template-toggle-hide "非表示"
echo "built: $(pwd)/index.html"
