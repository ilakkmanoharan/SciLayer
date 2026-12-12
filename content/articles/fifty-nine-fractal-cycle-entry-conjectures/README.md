# Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

The catalogue fixes 59 concrete rules and their designated cycles. The million-start interval and the period cutoffs are finite. All universal cycle-entry claims remain open.

## Reproduction in GitHub Codespaces

Run the exact-integer auditor with Python 3. Use a separate output file to compare with the archived run.

    python3 check_catalogue.py --output reproduced-orbit-audit.json
    diff -u orbit-audit.json reproduced-orbit-audit.json
    python3 check_followup.py
    lean +leanprover/lean4:v4.33.1 Formal/Fractal59.lean

The last command prints the Lean axiom dependencies. The file Formal/axioms.txt records the archived checker output. The follow-up checker reproduces the newer competing-period cutoffs. The historical 29 cutoffs are documented in the old catalogue's linked proposals and source audits.

Run python3 assemble.py to regenerate the article and its numbered appendix from the archived evidence. Pandoc and pdfLaTeX render the PDF source. The preprint discloses OpenAI Codex assistance in proposing follow-up rules, research, experiments, drafting, and Lean formalization.
