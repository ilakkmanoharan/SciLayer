"""Assemble one independently replayable Lean file for the catalogue."""
from pathlib import Path

root = Path(__file__).resolve().parent
modules = ("SurvivorExhaustion", "HarmonicCriterion", "OddWindowArithmetic")
parts = ["import Init\n\n/-!\n# Analytic reductions for Collatz\n\n"
         "Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA.\n"
         "ORCID 0009-0008-8073-5416. OpenAI Codex assisted with the formalization.\n"
         "Generated from the three preserved modules in this directory.\n-/\n"]
for name in modules:
    lines = (root / f"{name}.lean").read_text(encoding="utf-8").splitlines(keepends=True)
    if lines[0].strip() != "import Init":
        raise ValueError(f"Unexpected first line in {name}")
    parts.append("".join(lines[1:]))
parts.append("""
#print axioms CollatzWindowArithmetic.sequence_envelope
#print axioms CollatzWindowArithmetic.below_of_envelope
#print axioms CollatzOddArithmetic.ordinary_prefix
#print axioms CollatzOddArithmetic.shortcut_envelope
#print axioms CollatzOddArithmetic.ratio_margin
#print axioms CollatzOddArithmetic.dyadic_window_forces_below
#print axioms CollatzOddArithmetic.positive_window_forces_descent
#print axioms CollatzOddArithmetic.shortcut_hits_one_below_500
#print axioms CollatzOddArithmetic.dyadic_window_hits_one_by
#print axioms CollatzOddArithmetic.ordinary_hits_one_of_window
""")
(root / "CollatzAnalyticReductions.lean").write_text(
    "\n".join(parts), encoding="utf-8", newline="\n")
