"""Generate the self-contained Lean companion from the two exact rule sources."""

import argparse
import importlib.util
import json
from pathlib import Path


def load_checker(path):
    spec = importlib.util.spec_from_file_location("followup_rules", path)
    if spec is None or spec.loader is None:
        raise RuntimeError(f"Cannot load {path}")
    checker = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(checker)
    return checker


def numeral_list(values):
    return "[" + ", ".join(map(str, values)) + "]"


def literal(name, modulus, a, b, cycle):
    lean_name = json.dumps(name, ensure_ascii=False)
    return (
        f"literal {lean_name} {modulus} #{numeral_list(a)}\n"
        f"    #{numeral_list(b)} {numeral_list(cycle)}"
    )


def followup_term(name, record):
    if name.startswith("Deleted cells d="):
        return "deletedCells " + name.split("=")[1]
    if name.startswith("Thue-Morse d="):
        return "thueMorse " + name.split("=")[1]
    return literal(name, *record)


def generate(maps_json, checker_path, template):
    historical = json.loads(maps_json.read_text())
    if [row["number"] for row in historical] != list(range(1, 30)):
        raise ValueError("The historical catalogue must retain IDs 1 through 29")
    checker = load_checker(checker_path)
    followup = checker.original_followup_cases() | checker.second_batch_cases() | checker.third_batch_cases()
    terms = [
        literal(row["name"], row["modulus"], row["a"], row["b"], row["cycle"])
        for row in historical
    ] + [followup_term(name, record) for name, record in followup.items()]
    if len(terms) != 59 or list(followup)[26] != "Vicsek cross adjacency":
        raise ValueError("Check catalogue numbering and the Vicsek theorem target")
    lines = []
    for index, term in enumerate(terms, 1):
        lines.append(f"def rule{index:02} : Rule :=\n  {term}")
    for index in range(1, len(terms) + 1):
        lines.append(f"def conjecture{index:02} : Prop := rule{index:02}.UniversalCycleEntry")
    rows = [
        ", ".join(f"rule{index:02}" for index in range(start, min(start + 10, len(terms) + 1)))
        for start in range(1, len(terms) + 1, 10)
    ]
    lines.append("def catalogue : List Rule :=\n  [" + ",\n   ".join(rows) + "]")
    certificates = [
        f"theorem rule{index:02}_certificate : rule{index:02}.CycleCertificate :=\n"
        f"  catalogue_cycleCertificate rule{index:02} (by simp [catalogue])"
        for index in range(30, 60)
    ]
    audits = [f"#print axioms rule{index:02}_certificate" for index in range(30, 60)]
    return (
        template.read_text()
        .replace("@@CATALOGUE@@", "\n\n".join(lines))
        .replace("@@NAMED_CERTIFICATES@@", "\n\n".join(certificates) + "\n\n" + "\n".join(audits))
    )


def main():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("maps_json", type=Path)
    args.add_argument("checker", type=Path)
    args.add_argument(
        "--template", type=Path, default=Path(__file__).with_name("Fractal59.lean.in")
    )
    options = args.parse_args()
    print(generate(options.maps_json, options.checker, options.template), end="")


if __name__ == "__main__":
    main()
