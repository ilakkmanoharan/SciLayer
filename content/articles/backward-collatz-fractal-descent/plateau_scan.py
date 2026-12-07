"""Check the least representative plateau for n=2**(2*m)-1."""
import json

from residue_scan import certificate


def plateau(m):
    n = 2**(2*m)-1
    for depth in range(2*m, 3*m+1):
        assert n % 2**depth == n and n > 1
    first = certificate(n)["shortcut_steps"]
    assert first > 3*m
    return dict(m=m, start=str(n), plateau_from=2*m,
                plateau_through=3*m, first_shortcut_descent=first)


if __name__ == "__main__":
    rows = [plateau(m) for m in range(1, 257)]
    print(json.dumps(dict(
        checked=len(rows),
        examples=[rows[m-1] for m in (1, 4, 16, 32, 64, 128, 256)],
        maximum=max(rows, key=lambda row: row["first_shortcut_descent"]),
    ), indent=2))
