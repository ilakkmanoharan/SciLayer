#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
slug=collatz-four-block-progression-rigidity
render_input=$(mktemp)
trap 'rm -f "$render_input"' EXIT
{
cat <<'TEX'
\begin{center}
Independent Researcher, Naperville, Illinois, USA\\
\href{https://orcid.org/0009-0008-8073-5416}{ORCID 0009-0008-8073-5416}
\end{center}
TEX
sed -n '/^## Abstract/,$p' manuscript.md
} > "$render_input"
pandoc --from=markdown+tex_math_single_backslash --to=latex --standalone --shift-heading-level-by=-1 \
  -M 'title=Arithmetic Progression Rigidity for Four Expanding Collatz Blocks' \
  -M 'author=Ilakkuvaselvi Manoharan' -M 'date=December 12, 2026 · Version 1 · Preprint' \
  -V 'geometry=margin=1in' -V 'fontsize=11pt' -V 'colorlinks=true' -V 'urlcolor=blue' \
  --output=paper.tex "$render_input"
pdflatex -halt-on-error -interaction=nonstopmode -jobname="$slug" paper.tex
pdflatex -halt-on-error -interaction=nonstopmode -jobname="$slug" paper.tex
