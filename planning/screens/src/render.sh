#!/bin/zsh
# Renders every screens/src/NN-*.html to screens/NN-*.png at 2x (1280 x 720).
# Usage: zsh screens/src/render.sh [name-filter]
cd "${0:A:h}"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
for f in [0-9][0-9]-*.html; do
  [[ -n "$1" && "$f" != *"$1"* ]] && continue
  out="../${f:r}.png"; size=640,360; grep -q "class=\"s3\"" "$f" && size=960,540
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
    --force-device-scale-factor=2 --window-size=$size --virtual-time-budget=2000 \
    --screenshot="$PWD/$out" "file://$PWD/$f" >/dev/null 2>&1 && echo "rendered $out"
done
