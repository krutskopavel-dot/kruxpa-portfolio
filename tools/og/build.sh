#!/bin/sh
# Screenshots tools/og/og.html into the link-preview images the site serves: public/og/<page>.jpg
# (1200×630). Needs Google Chrome and macOS `sips`.
set -eu

here="$(cd "$(dirname "$0")" && pwd)"
out="$here/../../public/og"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
tmp="$(mktemp -d)"
mkdir -p "$out"

for page in home disio artchain propeller yachtswaps; do
  "$chrome" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size=1200,630 --virtual-time-budget=5000 \
    --screenshot="$tmp/$page.png" "file://$here/og.html?page=$page" 2>/dev/null
  sips -s format jpeg -s formatOptions 88 "$tmp/$page.png" --out "$out/$page.jpg" >/dev/null
  echo "Wrote $out/$page.jpg"
done

rm -rf "$tmp"
