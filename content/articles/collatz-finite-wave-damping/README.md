# Finite Wave Damping and Parity Certificates for Collatz

Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416).

This version 1 bundle includes the publication manuscript, rendered PDF, standalone TeX source, and exact Lean source from Left to Solve PRs [#277414](https://github.com/lefttosolve2/open-math-agents/pull/277414) and [#277443](https://github.com/lefttosolve2/open-math-agents/pull/277443). The manuscript records the theorem scopes and which arguments were checked by Lean. The full Collatz conjecture remains open.

To regenerate the PDF from the manuscript, run `sh build-paper.sh` with Pandoc and pdfLaTeX available. To render the included standalone source directly, run `pdflatex paper.tex` three times to settle the table widths. For the Lean checks, follow section 5 of the manuscript. The exact source commit and blob identifiers are in `lean/AXIOMS.txt`.

OpenAI Codex assisted substantially with mathematical derivation, Lean formalization, and writing.
