"""Exact binary refinement for shortcut Collatz descent, restricted to starts > 1."""
import json

from scan import START, COUNT, LIMIT


def advance(y, a):
    return ((3*y+1)//2, 3*a) if y % 2 else (y//2, a)


def certificate(n):
    """Return the first strict descent and the least modulus refining its class."""
    y, a, m = n, 1, 1
    for k in range(1, LIMIT+1):
        y, a = advance(y, a)
        m *= 2
        if y < n:
            c = m*y-a*n
            threshold = c//(m-a)+1
            e = 0
            while True:
                modulus = m << e
                r = n % modulus
                base = r+modulus if r <= 1 else r
                if base >= threshold:
                    return dict(start=str(n), shortcut_steps=k, extra_bits=e,
                                precision_bits=k+e, base=str(base),
                                multiplier=str(a), offset=str(c), threshold=str(threshold))
                e += 1
    raise RuntimeError(f"No descent within {LIMIT} shortcut steps for {n}")


def sieve(max_depth):
    # Keep the best descent threshold over all contracting prefixes seen so far.
    live = [(0, 0, 1, None)]
    m = 1
    rows = []
    for k in range(1, max_depth+1):
        children = []
        for r, y, a, threshold in live:
            for bit in (0, 1):
                child = r+bit*m
                image, factor = advance(y+bit*a, a)
                base = child+2*m if child <= 1 else child
                best = threshold
                if factor < 2*m:
                    candidate = (2*m*image-factor*child)//(2*m-factor)+1
                    best = candidate if best is None else min(best, candidate)
                if best is None or base < best:
                    children.append((child, image, factor, best))
        m *= 2
        live = children
        first = min((r+m if r <= 1 else r) for r, _, _, _ in live)
        rows.append(dict(depth=k, surviving=len(live), classes=m,
                         smallest_unresolved_start=first))
        assert any(r == m-1 for r, _, _, _ in live)
    return rows


if __name__ == "__main__":
    records = [certificate(n) for n in range(START, START+COUNT)]
    print(json.dumps(dict(
        first=records[0],
        min_precision=min(r["precision_bits"] for r in records),
        distinct_classes=len({(r["precision_bits"], int(r["start"]) % 2**r["precision_bits"])
                              for r in records}),
        latest_shortcut_descent=max(records, key=lambda x: x['shortcut_steps']),
        max_precision=max(records, key=lambda x: x['precision_bits']),
        extra_bits_histogram={str(i): sum(r['extra_bits']==i for r in records)
                              for i in sorted({r['extra_bits'] for r in records})},
        sieve=sieve(24),
    ), indent=2))
