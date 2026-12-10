"""Check positivity, the designated cycles and a finite range of starting values."""
import argparse
import json
from pathlib import Path


def check(rule, limit):
    m, a, b = (rule[k] for k in ("modulus", "a", "b"))
    cycle = rule["cycle"]

    def step(n):
        q, r = divmod(n, m)
        return a[r] * q + b[r]

    if not (m == len(a) == len(b) and min(a) > 0
            and all(step(n) > 0 for n in range(1, m + 1))):
        raise ValueError(f"Invalid positive-integer map: {rule['name']}")
    target = set(cycle)
    if (len(target) != len(cycle) or min(cycle) < 1
            or [step(n) for n in cycle] != cycle[1:] + cycle[:1]):
        raise ValueError(f"Invalid designated cycle: {rule['name']}")
    latest, witness = -1, None
    for start in range(1, limit + 1):
        n = start
        for elapsed in range(1001):
            if n in target:
                if elapsed > latest:
                    latest, witness = elapsed, start
                break
            n = step(n)
        else:
            raise RuntimeError(f"Entry cap exceeded: {rule['name']}, start {start}")
    return dict(number=rule["number"], checked=limit, latest=latest, witness=witness)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--limit", type=int, default=1_000_000)
    args = parser.parse_args()
    if args.limit < 1:
        parser.error("--limit must be positive")
    rows = json.loads(Path(__file__).with_name("maps.json").read_text())
    if len(rows) != 29 or len({(tuple(r["a"]), tuple(r["b"])) for r in rows}) != 29:
        raise ValueError("Expected 29 distinct rules")
    print(json.dumps([check(rule, args.limit) for rule in rows], indent=2))
