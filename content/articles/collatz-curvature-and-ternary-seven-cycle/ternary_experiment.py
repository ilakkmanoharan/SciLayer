"""Exact orbit and short-cycle catalogues for two ternary Collatz-type maps."""
import argparse
from collections import Counter
from itertools import product
import json


def update(n, offsets):
    return (n + offsets[0]) // 3 if n % 3 == 0 else (4 * n + offsets[n % 3]) // 3


def canonical_cycle(ring):
    i = ring.index(min(ring))
    return tuple(ring[i:] + ring[:i])


def survey(limit, cap, offsets):
    basins = [None] * (limit + 1)
    counts = Counter()
    screening = Counter()
    capped = []
    for start in range(1, limit + 1):
        path, positions = [], {}
        value = start
        for transitions in range(cap + 1):
            if value <= limit and basins[value] is not None:
                cycle = basins[value]
                break
            if value in positions:
                cycle = canonical_cycle(path[positions[value]:])
                break
            if transitions == cap:
                capped.append(start)
                cycle = None
                break
            positions[value] = len(path)
            path.append(value)
            value = update(value, offsets)
        if cycle is not None:
            for node in path:
                if node <= limit:
                    basins[node] = cycle
            counts[cycle] += 1
            if start <= 30_000:
                screening[cycle] += 1
    return {"limit": limit, "explicit_transition_cap": cap,
            "capped_starts": capped,
            "cycles": [{"cycle": c, "starts": n,
                        "starts_at_most_30000": screening[c]}
                       for c, n in sorted(counts.items())]}


def short_cycles(max_period, offsets):
    found = set()
    for period in range(1, max_period + 1):
        q = 3 ** period
        for word in product(range(3), repeat=period):
            a = 4 ** (period - word.count(0))
            if a >= q:
                continue
            b, scale = 0, 1
            for digit in word:
                b = (4 if digit else 1) * b + offsets[digit] * scale
                scale *= 3
            n, remainder = divmod(b, q - a)
            if n < 1 or remainder:
                continue
            value, ring = n, []
            for digit in word:
                if value % 3 != digit:
                    break
                ring.append(value)
                value = update(value, offsets)
            else:
                assert value == n
                first = ring.index(n, 1) if n in ring[1:] else len(ring)
                found.add(canonical_cycle(ring[:first]))
    return sorted(found)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--limit", type=int, default=1_000_000)
    parser.add_argument("--cap", type=int, default=10_000)
    parser.add_argument("--cycle-depth", type=int, default=12)
    args = parser.parse_args()
    stats = {}
    for name, offsets in (("ceiling_4n_over_3", (0, 2, 1)),
                          ("seven_cycle_candidate", (0, 8, 1))):
        stats[name] = survey(args.limit, args.cap, offsets)
        stats[name]["short_cycle_search_depth"] = args.cycle_depth
        stats[name]["cycles_up_to_depth"] = short_cycles(args.cycle_depth, offsets)
        for k in (2, 5, 10, 25, 50, 100):
            n = 3**k - offsets[1]
            for j in range(k):
                assert n % 3 == 1
                assert n == 4**j * 3**(k-j) - offsets[1]
                n = update(n, offsets)
            assert n == 4**k - offsets[1]
    print(json.dumps(stats, indent=2))


if __name__ == "__main__":
    main()
