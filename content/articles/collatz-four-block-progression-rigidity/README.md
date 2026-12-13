# Arithmetic Progression Rigidity for Four Expanding Collatz Blocks

Ilakkuvaselvi Manoharan | Independent Researcher, Naperville, Illinois, USA | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416)

Version 1, December 12, 2026. The PDF was built in GitHub Codespaces from the Markdown manuscript using Pandoc and pdfLaTeX. Run bash build-paper.sh to regenerate the TeX and PDF. The generated TeX file is also included.

The Lean file was checked in Lean 4.33.1 under Formal Conjectures commit 9097e2f90e66d2f6244209cb1c07f7120d17ec53. From its Lake environment, run lake env lean -j 1 -DElab.async=false /path/to/FourBlockRigidity.lean. The exact printed dependencies are in Formal/AXIOMS.txt. Run python3 Formal/check_progressions.py for the depth-five enumeration. The all-depth count and gap classification are paper proofs.
