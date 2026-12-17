#!/bin/bash
# Regenerates docs/ (served by GitHub Pages at usecloche.app) from site/. Run after editing the landing page.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p docs/fonts
{
  cat <<'HEAD'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<meta name="description" content="Cloche is a free, open-source Claude Desktop extension for Mac that lets Claude search and read all your mailboxes (Gmail, Infomaniak, iCloud and more) in strict read-only mode. It can't send, reply, move or delete.">
<meta name="theme-color" content="#ffc627">
<meta property="og:title" content="Cloche: your inbox, under glass">
<meta property="og:description" content="Let Claude read every mailbox you own. It can't send, reply, move or delete. Free and open source, for Mac.">
<meta property="og:image" content="https://usecloche.app/icon.png">
<meta property="og:url" content="https://usecloche.app/">
<meta name="twitter:card" content="summary">
<link rel="canonical" href="https://usecloche.app/">
<link rel="icon" href="icon.png">
<link rel="preload" href="fonts/geist-latin.woff2" as="font" type="font/woff2" crossorigin>
<script defer data-website-id="dfid_AOhH1s3A1ulXo1EHSyVFe" data-domain="usecloche.app" src="https://datafa.st/js/script.js"></script>
</head>
<body>
HEAD
  cat site/index.html
  printf '\n</body>\n</html>\n'
} > docs/index.html
cp site/fonts/*.woff2 docs/fonts/
cp branding/icon-1024.png docs/icon.png
touch docs/.nojekyll
echo "usecloche.app" > docs/CNAME
echo "docs/ updated"
