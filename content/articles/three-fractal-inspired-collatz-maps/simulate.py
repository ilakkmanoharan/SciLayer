maps=[
(6,[1,4,7,2,3,7],[0,16,5,8,3,10],[1,16,9,10,6]),
(7,[1,2,2,1,10,5,13],[0,15,15,14,19,12,1],[2,15,19,22,21,3,14]),
(20,[1,9,31,13,32,39,6,13,7,23,1,6,16,7,39,15,3,8,7,15],[0,18,14,8,26,33,54,53,43,10,52,13,6,58,8,46,48,37,25,21],[46,66,72,54,86,78])]
from itertools import product
import json

def analyze(m, a, b, cycle):
    def step(n):
        q, r = divmod(n, m)
        return a[r] * q + b[r]

    assert all(step(x) == y for x, y in zip(cycle, cycle[1:] + cycle[:1]))
    assert len(set(cycle)) == len(cycle)
    target = set(cycle)
    maximum, first_witness = -1, None
    for start in range(1, 1_000_001):
        n = start
        for distance in range(1_000):
            if n in target:
                break
            n = step(n)
        else:
            raise RuntimeError(f"start {start} did not reach the designated cycle")
        if distance > maximum:
            maximum, first_witness = distance, start

    def affine_return(word):
        A, B, M = 1, 0, 1
        for r in word:
            A, B, M = a[r] * A, a[r] * B + (m * b[r] - a[r] * r) * M, m * M
        return A, B, M

    counts = []
    for length in range(1, 5):
        accepted = 0
        for word in product(range(m), repeat=length):
            A, B, M = affine_return(word)
            if A == M:
                assert B != 0, f"identity word needs separate analysis: {word}"
                continue
            n, remainder = divmod(B, M - A)
            if remainder or n < 1:
                continue
            current = n
            for r in word:
                if current % m != r:
                    break
                current = step(current)
            else:
                assert current == n
                accepted += 1
        counts.append(accepted)
    return dict(modulus=m, multipliers=a, quotient_offsets=b, cycle=cycle,
                tested_through=1_000_000, maximum_entry_time=maximum,
                first_witness=first_witness, accepted_words_lengths_1_to_4=counts,
                cycle_return_A_B_M=affine_return([n % m for n in cycle]))

if __name__ == "__main__":
    print(json.dumps([analyze(*entry) for entry in maps], indent=2))
