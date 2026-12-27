#!/usr/bin/env bash
# Публикует /tmp/vendor_boot.img как GitHub Release.
# Использование: ghrelease.sh <tag>
# Переменная GITHUB_TOKEN должна быть задана (secrets.GITHUB_TOKEN).
set -euo pipefail

TAG="$1"
REPO="${GITHUB_REPOSITORY:-nikolaykaz70/twrp_oukitel_wp27}"
IMG=/tmp/vendor_boot.img

if [ ! -f "$IMG" ]; then
  echo "vendor_boot.img не найден"
  exit 1
fi

echo "Создаю релиз $TAG ..."
RESP=$(curl -sL -H "Authorization: Bearer $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github+json" \
  -X POST "https://api.github.com/repos/$REPO/releases" \
  -d "{\"tag_name\":\"$TAG\",\"name\":\"TWRP for Oukitel WP27 $TAG\",\"body\":\"TWRP для Oukitel WP27 (MediaTek Helio G99 / MT6789, Android 12, A/B). Прошивка: \`fastboot --slot current flash vendor_boot vendor_boot.img\` (загрузчик должен быть разблокирован). Сток для отката: https://oukitel.com/pages/download-center\",\"draft\":false,\"prerelease\":false}")

RELEASE_ID=$(echo "$RESP" | python3 -c "import sys,json; print(json.load(sys.stdin).get('id',''))" 2>/dev/null || echo "")
if [ -z "$RELEASE_ID" ]; then
  echo "Не удалось создать релиз:"
  echo "$RESP" | head -c 500
  exit 1
fi
echo "Релиз ID: $RELEASE_ID"

echo "Загружаю vendor_boot.img ..."
ASSET=$(curl -sL -H "Authorization: Bearer $GITHUB_TOKEN" \
  -H "Content-Type: application/octet-stream" \
  -X POST "https://uploads.github.com/repos/$REPO/releases/$RELEASE_ID/assets?name=vendor_boot.img" \
  --data-binary @"$IMG")

URL=$(echo "$ASSET" | python3 -c "import sys,json; print(json.load(sys.stdin).get('browser_download_url',''))" 2>/dev/null || echo "")
echo "Готово! Скачать: $URL"
