#!/bin/bash
# ゲスト専用版（__GUEST_ONLY__）と主催者版の2種類を生成する
set -e
cd "$(dirname "$0")"
mkdir -p public-guest public-host
python3 - <<'PY'
html = open('index.html', encoding='utf-8').read()
marker = '<script>window.__GUEST_ONLY__=true;</script>'
guest = html.replace('<head>', '<head>' + marker, 1)
open('public-guest/index.html', 'w', encoding='utf-8').write(guest)
open('public-host/index.html', 'w', encoding='utf-8').write(html)
print('variants built')
PY
