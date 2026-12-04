#!/bin/bash
# ゲスト専用版（__GUEST_ONLY__）と主催者専用版（__HOST_ONLY__）の2種類を生成する
set -e
cd "$(dirname "$0")"
mkdir -p public-guest public-host
python3 - <<'PY'
html = open('index.html', encoding='utf-8').read()
guest = html.replace('<head>', '<head><script>window.__GUEST_ONLY__=true;</script>', 1)
host = html.replace('<head>', '<head><script>window.__HOST_ONLY__=true;</script>', 1)
open('public-guest/index.html', 'w', encoding='utf-8').write(guest)
open('public-host/index.html', 'w', encoding='utf-8').write(host)
print('variants built')
PY
