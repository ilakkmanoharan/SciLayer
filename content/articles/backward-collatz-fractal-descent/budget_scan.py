"""Compare the first exact odd-budget violation with observed first descent."""
import json
from collections import Counter

from scan import START, COUNT, LIMIT


def measure(n):
    value, odd_count, coefficient, denominator = n, 0, 1, 1
    first_descent = None
    for k in range(1, LIMIT+1):
        if value % 2:
            value = (3*value+1)//2
            odd_count += 1
            coefficient *= 3
        else:
            value //= 2
        denominator *= 2
        if value < n and first_descent is None:
            first_descent = k
        if coefficient < denominator and (3*n+1)**odd_count < denominator*n**odd_count:
            assert first_descent is not None
            return dict(start=str(n), bits=n.bit_length(), first_descent=first_descent,
                        exit_bound=k, odd_count=odd_count, lag=k-first_descent)
    return dict(start=str(n), bits=n.bit_length(), first_descent=first_descent,
                exit_bound=None, odd_count=None, lag=None)


def summarize(starts):
    rows = [measure(n) for n in starts]
    witnesses = [r for r in rows if r['exit_bound'] is not None]
    return dict(count=len(rows), certified=len(witnesses),
                lag_histogram=dict(sorted(Counter(r['lag'] for r in witnesses).items())),
                latest=max(witnesses, key=lambda r: r['exit_bound']),
                widest_gap=max(witnesses, key=lambda r: r['lag']))


if __name__ == "__main__":
    print(json.dumps(dict(
        frontier=summarize(range(START, START+COUNT)),
        plateaus=summarize(2**(2*m)-1 for m in range(1, 257)),
        small=summarize(range(2, 10001)),
        sample=[measure(n) for n in (3, 7, 9, 27, START, 2**128-1)],
    ), indent=2))
