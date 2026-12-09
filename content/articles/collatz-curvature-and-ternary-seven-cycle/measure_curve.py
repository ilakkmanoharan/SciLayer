"""Compare Collatz curves with exact integer trajectories and controls."""
from collections import Counter
from pathlib import Path
import json

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np


def step(n, policy):
    if not n % 2:
        return n // 2
    if policy == "halving":
        return (n + 1) // 2
    return (3 * n + policy) // 2


def trace(n, policy, limit=10000):
    values, index = [], {}
    while n not in index and len(values) < limit:
        index[n] = len(values)
        values.append(n)
        n = step(n, policy)
    if n not in index:
        return values, ()
    cycle = values[index[n]:]
    i = cycle.index(min(cycle))
    return values + [n], tuple(cycle[i:] + cycle[:i])


def main():
    destination = Path(__file__).parent
    results = {}
    for name, policy in (("Collatz +1", 1), ("Reflected −1", -1),
                         ("Halving to 1", "halving")):
        groups = Counter()
        for n in range(1, 100001):
            _, cycle = trace(n, policy)
            groups[cycle] += 1
        results[name] = [{
            "cycle": list(cycle), "count": count
        } for cycle, count in sorted(groups.items())]
    (destination / "binary-results.json").write_text(json.dumps(results, ensure_ascii=False, indent=2) + "\n")

    x = np.linspace(1, 8, 1500)
    p = (1 - np.cos(np.pi * x)) / 2
    cosine = x / 2 + (x + 0.5) * p
    smoothstep = x / 2 + (x + 0.5) * p**2 * (3 - 2 * p)
    fig, (curves, orbits) = plt.subplots(1, 2, figsize=(11, 4.15), layout="constrained")
    curves.plot(x, cosine, color="#15507c", label="Cosine interpolation")
    curves.plot(x, smoothstep, color="#a44422", linestyle="--", label="Zero curvature at integers")
    grid = list(range(1, 9))
    curves.scatter(grid, [step(n, 1) for n in grid], color="#24303d", zorder=4, label="Exact Collatz updates")
    curves.set(title="Same integer updates, different curvature", xlabel="Input x", ylabel="Output F(x)")
    curves.legend(frameon=False, fontsize=8.5, loc="upper left")

    for name, policy, color, marker in (("3n + 1", 1, "#15507c", "o"),
                                        ("3n − 1", -1, "#a44422", "s"),
                                        ("Ceiling halving", "halving", "#39745e", "^")):
        ys = [5]
        for _ in range(9):
            ys.append(step(ys[-1], policy))
        orbits.plot(range(len(ys)), ys, marker=marker, markersize=4, color=color, label=name)
    orbits.set(title="Exact integer dynamics from 5", xlabel="Shortcut step", ylabel="Integer value")
    orbits.legend(frameon=False, fontsize=8.5, loc="upper right")
    for axis in (curves, orbits):
        axis.grid(axis="y", alpha=0.23)
        axis.spines[["top", "right"]].set_visible(False)
    fig.savefig(destination / "curve-and-orbits.png", dpi=150)


if __name__ == "__main__":
    main()
