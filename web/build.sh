#!/bin/sh
# Builds the GitHub Pages site into _site: the same app as the Claude artifact,
# plus the install (PWA) files and the Firebase config.
set -e
rm -rf _site && mkdir _site
cp service-log/index.html service-log/car-model.txt service-log/e36-model.txt _site/
cp web/manifest.webmanifest web/sw.js web/firebase-config.js web/*.png _site/
# Add the install and config tags to the page head (first </title> only; the second is inside the artifact's save code).
python3 - <<'PY'
p='_site/index.html';s=open(p,encoding='utf-8').read()
h=open('web/head.html',encoding='utf-8').read().strip()
i=s.index('</title>')+len('</title>')
open(p,'w',encoding='utf-8').write(s[:i]+h+s[i:])
PY
touch _site/.nojekyll
