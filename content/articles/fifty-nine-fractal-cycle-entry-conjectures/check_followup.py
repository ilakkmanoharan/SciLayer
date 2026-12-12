"""Exact-integer orbit and competing-cycle checks for the companion note."""

import argparse
from math import gcd


def middle_digits(n, d):
    count = 0
    for _ in range(d):
        n, r = divmod(n, 3)
        count += r == 1
    return count


def carpet_sponge(d):
    m = 3**d
    h = (m - 1) // 2
    expand = {r for r in range(m) if middle_digits(r, d) >= 2}
    a = [m + 1 if r in expand else 1 for r in range(m)]
    b = [0] + [r + 1 if r in expand else h for r in range(1, m)]
    return m, a, b, tuple(range(h, 5 * 3**(d - 2) + 1))


def thue_morse(d):
    m = 2**d
    expand = {r for r in range(m) if r.bit_count() % 2 == 1}
    a = [m + 1 if r in expand else 1 for r in range(m)]
    b = [0] + [r + 1 if r in expand else 1 for r in range(1, m)]
    return m, a, b, (1, 2, 3)


def audit(name, config, bound):
    m, a, b, cycle = config

    def step(n):
        q, r = divmod(n, m)
        return a[r] * q + b[r]

    assert len(set(cycle)) == len(cycle) and min(cycle) > 0
    assert b[0] == 0 and min(b[1:]) > 0 and min(a) > 0
    assert all(step(cycle[i-1]) == n for i, n in enumerate(cycle))
    certified = {n: 0 for n in cycle}
    latest = (0, 1)
    for start in range(1, bound + 1):
        n = start
        trail, seen = [], set()
        while n not in certified:
            if n in seen:
                print(name, 'COMPETING CYCLE', start, trail[trail.index(n):], flush=True)
                return False
            if len(trail) >= 20000 or n.bit_length() >= 8192:
                print(name, 'OPEN SEED', start, 'steps', len(trail), flush=True)
                return False
            seen.add(n)
            trail.append(n)
            n = step(n)
        steps = certified[n]
        for state in reversed(trail):
            steps += 1
            certified[state] = steps
        if steps > latest[0]:
            latest = steps, start

    print(name, 'PASS', bound, 'last', latest, 'cycle', len(cycle), flush=True)
    if name == 'Hilbert octant':
        assert 9**17 * 2 < 15 * 8**17 and 9**18 > 8**19
        for k in (17, 18, 19, 20, 25, 50, 100):
            n = 8**k - 15
            steps = 0
            while n not in certified and steps < 20000 and n.bit_length() < 8192:
                n = step(n)
                steps += 1
            print(name, 'power seed', k, steps + certified[n] if n in certified else 'unresolved', flush=True)
    return True


def period_bound(config, covered, limit):
    m, a, b, _ = config
    low, high = sorted(set(a))
    assert low < m < high and gcd(low * high, m) == 1
    c = [m * b[r] - r * a[r] for r in range(m)]
    assert min(c) >= 0
    # A cycle must have strict coefficient contraction if any branch has c > 0.
    # Otherwise its slope must be exactly 1, impossible for unit coefficients.
    n_min = covered + 1
    denominator = m * n_min
    grow_num = high * n_min + max(c[r] for r in range(m) if a[r] == high)
    shrink_num = low * n_min + max(c[r] for r in range(m) if a[r] == low)
    if shrink_num >= denominator:
        return 0
    coefficient_product = denominator_power = 1
    grow_count = 0
    for period in range(1, limit + 1):
        denominator_power *= m
        coefficient_product *= low
        while (coefficient_product // low) * high < denominator_power:
            coefficient_product = (coefficient_product // low) * high
            grow_count += 1
        if grow_num**grow_count * shrink_num**(period - grow_count) >= denominator**period:
            return period - 1
    return limit


def hilbert_block_bound(limit):
    # For a competing cycle, the analytic first-descent proof gives x >= 8**18.
    minimum = 8**18
    numerator = denominator = 1
    for blocks in range(1, limit + 1):
        denominator *= 8
        # Find the greatest total number of growth steps with product slope < 1.
        while numerator * 9 < denominator * 8:
            numerator *= 9
            denominator *= 8
        if numerator * (minimum + 111)**blocks >= denominator * minimum**blocks:
            return blocks - 1
    return limit


def three_slope_period_bound(config, covered, limit):
    m, a, b, _ = config
    minimum = covered + 1
    offset = [m * b[r] - r * a[r] for r in range(m)]
    assert min(offset) >= 0
    low, middle, high = sorted(set(a))
    assert low == 1 and m < middle < high and gcd(middle * high, m) == 1
    low_num, middle_num, high_num = (
        slope * minimum + max(offset[r] for r in range(m) if a[r] == slope)
        for slope in (low, middle, high)
    )
    denominator = m * minimum
    if low_num >= denominator:
        return 0

    # Enumerate counts of the higher slope. For each count, maximize the
    # number of middle-slope steps subject to strict coefficient contraction.
    for period in range(1, limit + 1):
        cap = m**period
        product_limit = denominator**period
        middle_count = 0
        middle_power = high_power = 1
        while middle_power * middle < cap:
            middle_power *= middle
            middle_count += 1
        for high_count in range(period):
            if high_power >= cap:
                break
            while high_power * middle_power >= cap:
                middle_power //= middle
                middle_count -= 1
            low_count = period - high_count - middle_count
            if low_num**low_count * middle_num**middle_count * high_num**high_count >= product_limit:
                return period - 1
            high_power *= high
    return limit


def original_followup_cases():
    cases = {
        'Hilbert octant': (8, (1, 9, 8, 8, 8, 8, 8, 8), (0, 3, 8, 8, 8, 8, 8, 8), (1, 3, 8)),
        'Vicsek corners and center': (
            9, (10, 1, 10, 1, 10, 1, 10, 1, 10), (0, 2, 4, 2, 6, 4, 8, 4, 10), (2, 4, 6, 8, 10, 3)
        ),
        'Ternary Cantor endpoints': (3, (4, 1, 4), (0, 2, 3), (3, 4)),
        'Binary Sierpinski triangle': (4, (1, 1, 1, 5), (0, 2, 3, 4), (1, 2, 3, 4)),
    }
    cases.update({f'Deleted cells d={d}': carpet_sponge(d) for d in range(2, 11)})
    cases.update({f'Thue-Morse d={d}': thue_morse(d) for d in range(2, 11)})
    return cases


def second_batch_cases():
    return {
        'Bedford-McMullen carpet': (
            6, (7, 7, 7, 1, 7, 1), (0, 2, 3, 1, 5, 1), (1, 2, 3)
        ),
        'Pascal cells modulo 3': (
            9, (10, 1, 1, 10, 10, 1, 10, 19, 10), (0, 3, 3, 4, 5, 3, 7, 15, 9), (3, 4, 5)
        ),
        'Fibonacci-word curve': (
            13,
            (1, 14, 1, 1, 14, 1, 14, 1, 1, 14, 1, 1, 14),
            (0, 2, 1, 1, 5, 1, 7, 1, 1, 10, 1, 1, 13),
            (1, 2),
        ),
        'Paperfolding dragon': (
            16,
            (1, 17, 17, 1, 17, 17, 1, 1, 17, 17, 17, 1, 1, 17, 1, 1),
            (0, 2, 3, 8, 5, 6, 8, 8, 9, 10, 11, 8, 8, 14, 8, 8),
            (8, 9, 10, 11),
        ),
    }


def third_batch_cases():
    return {
        'Vicsek cross adjacency': (
            5, (3, 3, 9, 3, 3), (0, 2, 4, 2, 3), (2, 4, 3)
        ),
        'Rauzy substitution': (
            7, (1, 8, 1, 15, 1, 8, 1), (0, 2, 3, 7, 3, 6, 3), (1, 2, 3, 7)
        ),
        'Sierpinski tetrahedron omitted-corner weights': (
            8, (1, 1, 1, 9, 1, 9, 9, 17), (0, 3, 3, 4, 3, 6, 7, 15), (3, 4)
        ),
        'Koch turns at two scales': (
            16,
            (1, 1, 17, 1, 1, 1, 17, 1, 33, 1, 17, 1, 1, 1, 17, 1),
            (0, 8, 3, 8, 8, 8, 7, 8, 17, 8, 11, 8, 8, 8, 15, 8),
            (8, 17, 9),
        ),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('start_bound', nargs='?', type=int, default=1_000_000)
    parser.add_argument('--period-limit', type=int, default=2_000)
    args = parser.parse_args()
    if args.start_bound < 1 or args.period_limit < 1:
        parser.error('bounds must be positive')

    cases = original_followup_cases()
    cases.update(second_batch_cases())
    cases.update(third_batch_cases())
    success = True
    for name, config in cases.items():
        if not audit(name, config, args.start_bound):
            success = False
        elif name == 'Hilbert octant':
            print(name, 'block bound', hilbert_block_bound(args.period_limit), flush=True)
        elif len(set(config[1])) == 3:
            print(name, 'period bound', three_slope_period_bound(config, args.start_bound, args.period_limit), flush=True)
        else:
            print(name, 'period bound', period_bound(config, args.start_bound, args.period_limit), flush=True)
    return 0 if success else 1


if __name__ == '__main__':
    raise SystemExit(main())
