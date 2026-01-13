#!/bin/bash
latexmk -pdf -lualatex -shell-escape -interaction=nonstopmode -f -outdir=log hauptdatei.tex
PDF=""
if [ -f "log/hauptdatei.pdf" ]; then
  PDF="log/hauptdatei.pdf"
elif [ -f "hauptdatei.pdf" ]; then
  PDF="hauptdatei.pdf"
else
  echo "Build failed: PDF not found"
  exit 1
fi
cp -f "$PDF" ./hauptdatei.pdf
cp -f ./hauptdatei.pdf "/var/www/html/$USER/" 2>/dev/null || true
