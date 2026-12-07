#!/bin/sh
# Prints tools/cv/cv.html to the CV that the site serves, with headless Chrome.
# Usage: tools/cv/build.sh [output.pdf]
set -eu

here="$(cd "$(dirname "$0")" && pwd)"
out="${1:-$here/../../public/Pavel_Krutsko_Senior_Product_Designer_CV.pdf}"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"

"$chrome" --headless=new --disable-gpu --no-pdf-header-footer \
  --virtual-time-budget=5000 \
  --print-to-pdf="$out" "file://$here/cv.html" 2>/dev/null

echo "Wrote $out"
