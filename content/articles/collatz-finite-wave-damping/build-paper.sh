#!/usr/bin/env sh
set -eu

cd "$(dirname "$0")"
slug=collatz-finite-wave-damping
render_dir=$(mktemp -d)
trap 'rm -rf "$render_dir"' EXIT
sed -n '/^## Abstract/,$p' manuscript.md | sed 's/^## /# /' > "$render_dir/body.md"
pandoc --from=markdown+tex_math_dollars --to=latex --wrap=none --standalone --no-highlight \
  --template=paper-template.tex "$render_dir/body.md" -o "$render_dir/paper.tex"
export SOURCE_DATE_EPOCH=1797033600
export FORCE_SOURCE_DATE=1
(
  cd "$render_dir"
  pdflatex -interaction=nonstopmode -halt-on-error paper.tex
  pdflatex -interaction=nonstopmode -halt-on-error paper.tex
  pdflatex -interaction=nonstopmode -halt-on-error paper.tex
  if grep -E 'Warning|Overfull' paper.log; then
    exit 1
  fi
)
cp "$render_dir/paper.tex" paper.tex
cp "$render_dir/paper.pdf" "$slug.pdf"
