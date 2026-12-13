#!/usr/bin/env bash
set -euo pipefail

slug=$1
title=$(sed -n '1s/^# //p' manuscript.md)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
sed -n '/^## Abstract/,$p' manuscript.md | sed 's/^## /# /' > "$work/body.md"
sed -e "s/Finite Wave Damping and Parity Certificates for Collatz/$title/g" \
    -e 's/Finite Wave Damping for Collatz/Collatz research, version 1/g' \
    -e 's/Collatz conjecture; research preprint, version 1/Collatz conjecture, research preprint version 1/g' \
    -e 's/Collatz conjecture, parity certificates, first descent, Lean/Collatz conjecture, discrete dynamics, first descent, Lean/g' \
    paper-template.tex > "$work/template.tex"
pandoc --from=markdown+tex_math_dollars+tex_math_single_backslash --to=latex \
  --wrap=none --standalone --no-highlight --template="$work/template.tex" \
  "$work/body.md" -o "$work/paper.tex"

export SOURCE_DATE_EPOCH=1797033600 FORCE_SOURCE_DATE=1
(
  cd "$work"
  pdflatex -interaction=nonstopmode -halt-on-error paper.tex > render.log || { tail -80 render.log; exit 1; }
  pdflatex -interaction=nonstopmode -halt-on-error paper.tex > render.log || { tail -80 render.log; exit 1; }
  pdflatex -interaction=nonstopmode -halt-on-error paper.tex > render.log || { tail -80 render.log; exit 1; }
  if grep -E 'Overfull|Warning' paper.log; then
    exit 1
  fi
)

cp "$work/paper.tex" paper.tex
cp "$work/paper.pdf" "$slug.pdf"
pdfinfo "$slug.pdf" | grep -E '^(Title|Author|Pages):'
pdftotext -layout "$slug.pdf" "$work/pdf.txt"
for credit in 'Ilakkuvaselvi Manoharan' 'Independent Researcher, Naperville, Illinois, USA' '0009-0008-8073-5416'; do
  grep -Fq "$credit" "$work/pdf.txt"
done
mkdir -p preview
pdftoppm -r 90 -png "$slug.pdf" "preview/$slug"
zip -q -r "$slug-source.zip" manuscript.md paper.tex paper-template.tex build-paper.sh Formal
sha256sum "$slug.pdf" "$slug-source.zip"
