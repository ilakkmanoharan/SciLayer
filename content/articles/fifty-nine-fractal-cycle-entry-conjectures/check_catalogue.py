"""Reproduce the 59-map exact-integer audit with Python 3."""

import argparse
import json
from itertools import combinations
from math import lcm
from pathlib import Path


def step(rule, n):
    q, r = divmod(n, rule["modulus"])
    return rule["a"][r] * q + rule["b"][r]


def check_cycle(rule):
    modulus = rule["modulus"]
    a, b, cycle = (rule[key] for key in ("a", "b", "cycle"))
    assert modulus >= 2 and len(a) == len(b) == modulus
    assert min(a) > 0 and b[0] == 0 and min(b[1:]) > 0
    assert cycle and min(cycle) > 0 and len(cycle) == len(set(cycle))
    assert all(step(rule, n) == cycle[(i + 1) % len(cycle)] for i, n in enumerate(cycle))


def check_distinct(rules):
    for left, right in combinations(rules, 2):
        common = lcm(left["modulus"], right["modulus"])
        if all(step(left, n) == step(right, n) for n in range(1, 2 * common + 1)):
            raise ValueError(f"Duplicate functions {left['number']} and {right['number']}")


def basin(rule, bound):
    certified = dict.fromkeys(rule["cycle"], 0)
    maximum = 0
    witness = 1
    for seed in range(1, bound + 1):
        n = seed
        path, seen = [], set()
        while n not in certified:
            if n in seen:
                raise ValueError(f"Competing cycle for rule {rule['number']} from {seed}")
            if len(path) >= 20_000 or n.bit_length() >= 8_192:
                raise ValueError(f"Inconclusive for rule {rule['number']} from {seed}")
            path.append(n)
            seen.add(n)
            n = step(rule, n)
        distance = certified[n]
        for state in reversed(path):
            distance += 1
            certified[state] = distance
        if distance > maximum:
            maximum = distance
            witness = seed
    return {"number": rule["number"], "checked": bound, "latest": maximum, "witness": witness}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bound", type=int, default=1_000_000)
    parser.add_argument("--rules", type=Path, default=Path(__file__).with_name("maps.json"))
    parser.add_argument("--output", type=Path, default=Path("orbit-audit.json"))
    args = parser.parse_args()
    if args.bound < 1:
        parser.error("--bound must be positive")
    rules = json.loads(args.rules.read_text())
    assert [rule["number"] for rule in rules] == list(range(1, 60))
    for rule in rules:
        check_cycle(rule)
    check_distinct(rules)
    assert sum(1 in rule["cycle"] for rule in rules) == 29
    print("59 cycle traces and least periods, 1711 pairs of exact functions", flush=True)
    rows = []
    for rule in rules:
        row = basin(rule, args.bound)
        rows.append(row)
        print(rule["name"], row, flush=True)
    args.output.write_text(json.dumps(rows, indent=2) + "\n")


if __name__ == "__main__":
    main()
