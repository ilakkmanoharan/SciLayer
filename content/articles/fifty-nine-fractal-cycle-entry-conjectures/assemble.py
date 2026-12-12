"""Render the article and its exact rule and verification appendices from release data."""

import argparse
import json
from pathlib import Path


TITLE = "Fifty-Nine Fractal-Inspired Collatz Cycle-Entry Conjectures"
ORCID = "https://orcid.org/0009-0008-8073-5416"


def array_text(values):
    return "(" + ", ".join(map(str, values)) + ")"


def appendix(rules, audits, proposals):
    yield "## Appendix A. The numbered catalogue\n"
    yield (
        "The coefficient arrays start at residue zero. Each listed sequence is in forward "
        "order and closes back to its first term. The preceding rule definitions generate "
        "the longer family sequences. The machine-readable catalogue ships the full arrays "
        "and full cycles for every concrete entry.\n"
    )
    for rule in rules:
        number = rule["number"]
        cycle = rule["cycle"]
        hit = "contains 1" if 1 in cycle else "omits 1"
        yield f"### {number:02d}. {rule['name']}\n"
        yield f"Modulus {rule['modulus']:,}. Target cycle has least period {len(cycle):,} and {hit}.\n"
        if rule["modulus"] <= 27:
            yield f"- Multipliers \\(a\\) = {array_text(rule['a'])}"
            yield f"- Offsets \\(b\\) = {array_text(rule['b'])}"
        elif 34 <= number <= 42:
            yield f"- Coefficients follow the deleted-cell rule of Section 3.1 with \\(d={number - 32}\\)."
        else:
            yield f"- Coefficients follow the Thue–Morse rule of Section 3.1 with \\(d={number - 41}\\)."
        if len(cycle) <= 20:
            yield "- Ordered cycle (" + ", ".join(map(str, cycle)) + ")"
        else:
            yield f"- Ordered cycle runs from {cycle[0]:,} to {cycle[-1]:,} by unit steps."
        row = audits[number]
        assert row["checked"] == 1_000_000
        yield f"- Latest entry in the sampled interval took {row['latest']:,} steps from {row['witness']:,}."
        qualifier = "Source audit excludes competing cycles" if number <= 29 else "Competing cycles excluded"
        yield f"- {qualifier} through ordinary period {rule['period_audit']:,}."
        proposal = proposals.get(str(number)) or rule.get("proposal")
        if proposal:
            yield f"- [Left to Solve proposal]({proposal})"
        yield ""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--directory", default=Path(__file__).parent, type=Path)
    args = parser.parse_args()
    release = args.directory
    rules = json.loads((release / "maps.json").read_text())
    audits = {row["number"]: row for row in json.loads((release / "orbit-audit.json").read_text())}
    pr_path = release / "proposal-links.json"
    proposals = json.loads(pr_path.read_text()) if pr_path.exists() else {}
    article = (release / "article.md").read_text()
    lean = (release / "formalization.md").read_text().strip()
    body = article.replace("@@LEAN@@", lean).replace("@@CATALOGUE@@", "\n".join(appendix(rules, audits, proposals)))
    assert "@@" not in body
    title = f"# {TITLE}\n\n"
    byline = f"Ilakkuvaselvi Manoharan  \nIndependent Researcher, Naperville, Illinois, USA  \n[ORCID 0009-0008-8073-5416]({ORCID})\n\nDecember 12, 2026\n\n"
    body = body.replace(r"\(", "$").replace(r"\)", "$")
    affiliation = r"""\begin{center}
Independent Researcher, Naperville, Illinois, USA\\
\href{https://orcid.org/0009-0008-8073-5416}{ORCID 0009-0008-8073-5416}
\end{center}

"""
    (release / "manuscript.md").write_text(title + byline + body)
    (release / "pdf-source.md").write_text(affiliation + body)


if __name__ == "__main__":
    main()
