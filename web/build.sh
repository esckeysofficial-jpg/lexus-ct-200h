#!/bin/sh
# Builds the GitHub Pages site: the same app as the Claude artifact,
# plus the install (PWA) files and the Firebase config.
#   sh web/build.sh                -> prod build into _site
#   sh web/build.sh _site/dev dev  -> dev build into _site/dev (separate data, DEV badge)
set -e
OUT="${1:-_site}"
ENV="${2:-prod}"
rm -rf "$OUT" && mkdir -p "$OUT"
cp service-log/index.html service-log/car-model.txt service-log/e36-model.txt "$OUT"/
cp web/manifest.webmanifest web/sw.js web/firebase-config.js web/*.png "$OUT"/
if [ "$ENV" = dev ]; then cp web/dev-env.js "$OUT"/; fi
# Add the install and config tags to the page head (first </title> only; the second is inside the artifact's save code).
OUT="$OUT" ENV="$ENV" python3 - <<'PY'
import os
out,env=os.environ['OUT'],os.environ['ENV']
p=out+'/index.html';s=open(p,encoding='utf-8').read()
h=open('web/head.html',encoding='utf-8').read().strip()
if env=='dev':
  # dev-env.js runs before firebase-config.js: it sets the separate data namespace.
  h='<script src="dev-env.js"></script>'+h
i=s.index('</title>')+len('</title>')
open(p,'w',encoding='utf-8').write(s[:i]+h+s[i:])
if env=='dev':
  m=out+'/manifest.webmanifest';t=open(m,encoding='utf-8').read()
  t=t.replace('"CT 200h Service Log"','"DEV CT 200h Service Log"').replace('"short_name": "CT 200h"','"short_name": "CT 200h DEV"')
  open(m,'w',encoding='utf-8').write(t)
  w=out+'/sw.js';t=open(w,encoding='utf-8').read()
  t=t.replace("const V='ct200h-v","const V='ct200h-dev-v")
  open(w,'w',encoding='utf-8').write(t)
PY
touch "$OUT"/.nojekyll
