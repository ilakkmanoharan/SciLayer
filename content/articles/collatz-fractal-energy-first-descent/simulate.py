"""Exact-integer first descent and independent parity-cylinder audit."""
import argparse
from collections import Counter
import json
from math import log


def orbit(start, cap):
    value = peak = start
    for step in range(1, cap + 1):
        value = (3 * value + 1) // 2 if value % 2 else value // 2
        if value < start:
            return step, value, peak
        peak = max(peak, value)
    return None, value, peak


def cylinders(depth, audit_limit):
    # Each state stores the residue, affine coefficients and upper bound.
    states = [(0, 1, 0, None)]
    for level in range(1, depth + 1):
        half = 1 << (level - 1)
        period = 2 * half
        children = []
        survivors = unbounded = 0
        for residue, a, b, upper in states:
            for lift in (residue, residue + half):
                odd = ((a * lift + b) // half) % 2
                scale = 3 if odd else 1
                next_a = scale * a
                next_b = scale * b + odd * half
                bound = upper
                if next_a < period:
                    threshold = next_b // (period - next_a)
                    bound = threshold if upper is None else min(upper, threshold)
                first = lift if lift >= 2 else lift + period
                if bound is not None and first > bound:
                    continue
                children.append((lift, next_a, next_b, bound))
                unbounded += bound is None
                last = audit_limit if bound is None else min(audit_limit, bound)
                if first <= last:
                    survivors += 1 + (last - first) // period
        yield dict(depth=level, classes=period, surviving_classes=len(children),
                   unbounded_classes=unbounded, audit_survivors=survivors)
        states = children


def run(limit, cap, depth, audit_limit):
    times = Counter()
    audit = Counter()
    longest = dict(steps=0)
    for start in range(2, limit + 1):
        step, endpoint, peak = orbit(start, cap)
        times[step] += 1
        if start <= audit_limit:
            audit[step] += 1
        if step is not None and step > longest["steps"]:
            longest = dict(start=start, steps=step, endpoint=endpoint, peak=peak,
                           peak_log_gain=log(peak) - log(start))
    rows = list(cylinders(depth, audit_limit))
    for row in rows:
        direct = sum(count for step, count in audit.items()
                     if step is None or step > row["depth"])
        if direct != row["audit_survivors"]:
            raise RuntimeError(f"Cylinder audit failed at depth {row['depth']}")
    stress = []
    for k in (8, 16, 32, 64, 128, 256):
        start = (1 << k) - 1
        early_step, after_k, _ = orbit(start, k)
        if early_step is not None or after_k != 3 ** k - 1:
            raise RuntimeError(f"All-odd stress check failed at k={k}")
        step, endpoint, peak = orbit(start, cap)
        stress.append(dict(k=k, start=str(start), after_k=str(after_k),
                           steps=step, endpoint=str(endpoint),
                           peak_log_gain=log(peak) - log(start)))
    return dict(limit=limit, cap=cap, depth=depth, audit_limit=audit_limit,
                capped=times[None], longest=longest, cylinder_scan=rows, stress=stress,
                histogram=dict(sorted((k, v) for k, v in times.items() if k is not None)))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--limit", type=int, default=1_000_000)
    parser.add_argument("--cap", type=int, default=10_000)
    parser.add_argument("--depth", type=int, default=24)
    parser.add_argument("--audit-limit", type=int, default=100_000)
    args = parser.parse_args()
    if not (2 <= args.audit_limit <= args.limit and 1 <= args.depth <= args.cap):
        parser.error("require 2 <= audit-limit <= limit and 1 <= depth <= cap")
    print(json.dumps(run(**vars(args)), indent=2))
