#!/bin/bash
# Rebuilds assets/Resume-Sriramanan-N.pdf from resume-src/resume.html
# Usage (from anywhere):  ./build-resume.sh
set -e
cd "$(dirname "$0")"

CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
OUT="assets/Resume-Sriramanan-N.pdf"

if [ ! -x "$CHROME" ]; then
  echo "Google Chrome not found. Open resume-src/resume.html in a browser and use Print > Save as PDF instead."
  exit 1
fi

"$CHROME" --headless=new --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="$OUT" "file://$PWD/resume-src/resume.html" 2>/dev/null

PAGES=$(python3 -c "import re;print(len(re.findall(rb'/Type\s*/Page[^s]',open('$OUT','rb').read())))")
echo "Built $OUT ($PAGES page(s))"
if [ "$PAGES" != "1" ]; then
  echo "Warning: resume is longer than 1 page. Shorten some bullets in resume-src/resume.html."
fi
