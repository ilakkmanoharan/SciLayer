"""Read the eight map records from maps.json and check their affine returns."""
import json
from pathlib import Path

def audit(row):
    mod = row["modulus"]
    a, b, cycle = (row[k] for k in ("multipliers", "offsets", "cycle"))
    assert len(a) == len(b) == mod
    assert cycle and len(set(cycle)) == len(cycle) and min(cycle) > 0
    A, B, D = 1, 0, 1
    for index, n in enumerate(cycle):
        r = n % mod
        nxt, remainder = divmod(a[r] * n + b[r], mod)
        assert not remainder and nxt == cycle[(index + 1) % len(cycle)]
        A, B, D = a[r] * A, a[r] * B + b[r] * D, mod * D
    assert (D - A) * cycle[0] == B
    return dict(name=row["name"], period=len(cycle), A=A, B=B, D=D)

if __name__ == "__main__":
    rows = json.loads(Path(__file__).with_name("maps.json").read_text())
    print(json.dumps([audit(row) for row in rows], indent=2))
