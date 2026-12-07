#!/usr/bin/env bash
# Trims Bootstrap and Bootstrap Icons to the classes the public pages use,
# writing public/assets/vendor/{bootstrap,bootstrap-icons}.min.css from the
# untouched *.full.css copies. Re-run after using a new Bootstrap class or icon
# in src/ or public/assets/js/app.js:  bash scripts/vendor-css.sh
set -euo pipefail
cd "$(dirname "$0")/.."
V=public/assets/vendor
TMP=$(mktemp -d); mkdir -p "$TMP/out"
CONTENT="src/layouts/**/*.astro src/components/**/*.astro src/pages/*.astro src/pages/brands/*.astro src/pages/products/*.astro public/assets/js/app.js"
for name in bootstrap bootstrap-icons; do
  cp "$V/$name.full.css" "$TMP/$name.css"
  # shellcheck disable=SC2086
  npx --yes purgecss@6.0.0 --css "$TMP/$name.css" --content $CONTENT \
    --safelist revealed open active visible scrolled show visually-hidden --output "$TMP/out" >/dev/null
  npx --yes esbuild@0.24.0 "$TMP/out/$name.css" --minify --loader:.css=css --log-level=warning --outfile="$V/$name.min.css"
  echo "$V/$name.min.css: $(wc -c < "$V/$name.min.css") bytes"
done
rm -rf "$TMP"

# Icon font cut down to the icons kept above (needs fonttools:
# pip install fonttools brotli). Without it the full font is used.
ICONS_CSS="$V/bootstrap-icons.min.css"
if command -v pyftsubset >/dev/null 2>&1; then
  CODES=$(grep -oE 'content:"\\[0-9a-f]+"' "$ICONS_CSS" | grep -oE '[0-9a-f]{4,5}' | sort -u | sed 's/^/U+/' | paste -sd, -)
  pyftsubset "$V/fonts/bootstrap-icons.woff2" --unicodes="$CODES" --flavor=woff2 --output-file="$V/fonts/bootstrap-icons.subset.woff2"
  # Point the stylesheet at the small font only.
  sed -i -E 's#src:url\("?(\./)?fonts/bootstrap-icons\.woff2[^}]*#src:url(fonts/bootstrap-icons.subset.woff2) format("woff2")#; s#font-display:block#font-display:swap#' "$ICONS_CSS"
  echo "$V/fonts/bootstrap-icons.subset.woff2: $(wc -c < "$V/fonts/bootstrap-icons.subset.woff2") bytes ($(echo "$CODES" | tr ',' '\n' | wc -l) icons)"
fi
