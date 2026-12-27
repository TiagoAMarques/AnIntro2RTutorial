#!/usr/bin/env bash
set -euo pipefail

mkdir -p _site
# Keep the resource list and instructions in the README as the single source.
sed '/^\*\*\[Open the tutorial website\]/d' README.md |
pandoc --from=markdown --to=html5 --standalone \
  --toc --toc-depth=2 --template=website/template.html \
  --metadata pagetitle="An Introduction to R Tutorial" \
  --output=_site/index.html

cp website/style.css _site/
cp -r images extfiles AQuikIntro2RandRStudioInQuarto_files _site/
cp AQuikIntro2RandRStudioInQuarto.html TAMsIntro2RviaRStudioTutorial.{html,pdf,docx,qmd} \
  dados1.csv mydatafile.txt _site/
