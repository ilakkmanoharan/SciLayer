"""Enumerate the surviving residues and ordered progressions through depth five."""

ALLOWED = {7, 9, 15, 27}


def shortcut(value):
    return (3 * value + 1) // 2 if value % 2 else value // 2


def apply_blocks(value, depth):
    for _ in range(5 * depth):
        value = shortcut(value)
    return value


def main():
    residues, modulus = {0}, 1
    print("depth  surviving residues  ordered nonconstant progressions")
    for depth in range(1, 6):
        parent_modulus = modulus
        residues = {
            lifted
            for start in residues
            for digit in range(32)
            if apply_blocks(lifted := start + modulus * digit, depth - 1) % 32 in ALLOWED
        }
        modulus *= 32
        gaps = [
            (middle - left) % modulus
            for left in residues
            for middle in residues
            if left != middle and (2 * middle - left) % modulus in residues
        ]
        assert set(gaps) == {12 * parent_modulus, 20 * parent_modulus}
        assert len(residues) == 4 ** depth
        assert len(gaps) == 2 * 4 ** (depth - 1)
        print(f"{depth:5}  {len(residues):17}  {len(gaps):31}")


if __name__ == "__main__":
    main()
