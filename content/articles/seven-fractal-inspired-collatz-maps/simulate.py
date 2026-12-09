"""Exact orbit and short-cycle checks for the seven maps.
Run with Python 3. The JSON report is written to stdout.
"""
from itertools import product
from math import gcd, prod
import json
cases=[
(3,[1,4,1],[0,8,7],[4,8,5]),
(4,[1,1,7,5],[0,11,2,13],[3,7,12]),
(4,[1,1,5,5],[0,7,14,17],[1,2,6,11,18,26,36,9,4]),
(5,[1,7,8,9,1],[0,23,29,13,21],[1,6,13,26,41,62,105,21,34,11,20,4,5]),
(7,[1,11,1,2,8,8,5],[0,3,40,29,52,2,33],[1,2,6,9,7]),
(8,[1,3,1,1,11,9,5,5],[0,53,38,53,4,3,34,5],[1,7,5,6,8]),
(9,[1,2,17,2,7,10,11,16,1],[0,25,11,48,53,13,51,14,37],[5,7,14,17,6,13,16,30,12,8]),
]

def verify_map(name, m, a, b, cycle, limit=1_000_000, depth=6, cap=1_000):
    assert len(a) == len(b) == m and all(gcd(v, m) == 1 for v in a)
    for r in range(m):
        q, remainder = divmod(a[r] * (r or m) + b[r], m)
        assert remainder == 0 and q > 0

    def step(n):
        r = n % m
        return (a[r] * n + b[r]) // m

    assert len(cycle) == len(set(cycle))
    assert [step(n) for n in cycle] == cycle[1:] + cycle[:1]
    targets = set(cycle)
    max_time, first_at_max, peak, first_at_peak = -1, None, 0, None
    for start in range(1, limit + 1):
        n = start
        for time in range(cap + 1):
            if n > peak:
                peak, first_at_peak = n, start
            if n in targets:
                break
            if time < cap:
                n = step(n)
        else:
            raise RuntimeError((name, start, n))
        if time > max_time:
            max_time, first_at_max = time, start

    positive_cycles = set()
    for k in range(1, depth + 1):
        for word in product(range(m), repeat=k):
            A, B, D = 1, 0, 1
            for r in word:
                A, B, D = a[r] * A, a[r] * B + b[r] * D, m * D
            assert A != D
            n, rem = divmod(B, D - A)
            if n <= 0 or rem:
                continue
            x = n
            for r in word:
                if x % m != r:
                    break
                x = step(x)
            else:
                assert x == n and n in targets
                positive_cycles.add(tuple(cycle))

    assert bool(positive_cycles) == (len(cycle) <= depth)
    return dict(name=name, modulus=m, multipliers=a, offsets=b, cycle=cycle,
                tested_through=limit, step_cap=cap, max_entry_steps=max_time,
                smallest_start_at_max=first_at_max, peak_through_entry=peak,
                smallest_start_at_peak=first_at_peak, cycle_word_depth=depth,
                words_checked=sum(m**k for k in range(1, depth + 1)),
                positive_cycles_through_depth=sorted(positive_cycles),
                slope_product=prod(a), drift_threshold=m**m)

if __name__ == "__main__":
    names = ["Sierpiński triangle", "Koch curve", "Cantor dust", "Vicsek fractal",
             "Hexaflake", "Sierpiński carpet", "Three-of-four Cantor product"]
    print(json.dumps([verify_map(name, *case) for name, case in zip(names, cases)],
                     ensure_ascii=False, indent=2))
