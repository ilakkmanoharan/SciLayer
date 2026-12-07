"""Exact scan of 4096 consecutive starts above 2**73."""
import json

START = 2**73 + 1
COUNT = 4096
LIMIT = 10000


def trace(start):
    n = peak = start
    descent = None
    for k in range(1, LIMIT + 1):
        n = n // 2 if n % 2 == 0 else 3 * n + 1
        peak = max(peak, n)
        if descent is None and n < start:
            descent = k
        if n == 1:
            return dict(start=str(start), steps=k, descent=descent, peak=str(peak))
    raise RuntimeError(f"Step cap reached for {start}")


if __name__ == "__main__":
    rows = [trace(n) for n in range(START, START + COUNT)]
    print(json.dumps(dict(
        first=rows[0], last=rows[-1]["start"], count=COUNT, limit=LIMIT,
        longest=max(rows, key=lambda row: row["steps"]),
        latest_descent=max(rows, key=lambda row: row["descent"]),
        highest_peak=max(rows, key=lambda row: int(row["peak"])),
    ), indent=2))
