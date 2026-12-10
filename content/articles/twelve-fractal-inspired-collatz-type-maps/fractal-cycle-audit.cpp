// Build and run:
//   c++ -std=c++17 -O2 fractal-cycle-audit.cpp -o /tmp/fractal-cycle-audit
//   /tmp/fractal-cycle-audit
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <string>
#include <vector>

using Integer = std::int64_t;
constexpr Integer lastStart = 1'000'000;
constexpr int orbitLimit = 700;
constexpr int maximumPeriod = 6;

struct Map {
    std::string name;
    std::vector<Integer> a, b, cycle;

    Integer modulus() const { return static_cast<Integer>(a.size()); }

    Integer step(Integer n) const {
        const Integer residue = n % modulus();
        const Integer quotient = n / modulus();
        if (quotient > (std::numeric_limits<Integer>::max() - b[residue]) / a[residue]) {
            throw std::overflow_error(name + ": orbit exceeds integer range");
        }
        return a[residue] * quotient + b[residue];
    }

    bool inCycle(Integer n) const {
        return std::find(cycle.begin(), cycle.end(), n) != cycle.end();
    }
};

void require(bool condition, const std::string& message) {
    if (!condition) throw std::runtime_error(message);
}

// A residue word determines the affine return (A*n+B)/D. Enumerate all
// words and replay each positive integral fixed point against its residues.
void auditWords(const Map& map, std::vector<Integer>& word, Integer A, Integer B, Integer D) {
    if (!word.empty()) {
        if (D == A) {
            require(B != 0, map.name + ": identity return requires a separate check");
        } else if (B % (D - A) == 0) {
            const Integer start = B / (D - A);
            if (start > 0) {
                Integer n = start;
                bool matches = true;
                for (const Integer residue : word) {
                    if (n % map.modulus() != residue) {
                        matches = false;
                        break;
                    }
                    n = map.step(n);
                }
                if (matches) {
                    require(n == start, map.name + ": affine composition mismatch");
                    require(map.inCycle(start), map.name + ": competing cycle at " + std::to_string(start));
                }
            }
        }
    }
    if (word.size() == maximumPeriod) return;
    for (Integer r = 0; r < map.modulus(); ++r) {
        const Integer offset = map.modulus() * map.b[r] - r * map.a[r];
        word.push_back(r);
        auditWords(map, word, map.a[r] * A, map.a[r] * B + offset * D, map.modulus() * D);
        word.pop_back();
    }
}

int main() {
    const std::vector<Map> maps = {
        {"Terdragon",
         {1, 4, 3},
         {0, 6, 3},
         {1, 6, 2, 3}},
        {"Hilbert curve",
         {1, 5, 4, 4},
         {0, 3, 4, 4},
         {1, 3, 4}},
        {"Sierpiński pentagon",
         {1, 9, 3, 3, 1},
         {0, 8, 7, 4, 9},
         {2, 7, 10}},
        {"Sierpiński hexagon",
         {1, 4, 2, 11, 1, 6},
         {0, 8, 9, 4, 6, 1},
         {2, 9, 15, 26, 17, 13, 16, 8, 11, 7, 12}},
        {"Minkowski sausage",
         {1, 2, 1, 8, 1, 4, 3, 15},
         {0, 4, 15, 2, 3, 10, 2, 3},
         {1, 4, 3, 2, 15, 18, 17, 8}},
        {"Two-by-five Cantor product",
         {1, 13, 10, 8, 4, 1, 6, 4, 8, 1},
         {0, 17, 16, 1, 20, 9, 17, 12, 11, 14},
         {16, 23, 17}},
        {"Three-by-four Cantor product",
         {1, 1, 8, 12, 17, 5, 4, 3, 10, 5, 1, 5},
         {0, 9, 1, 1, 8, 16, 3, 5, 17, 8, 3, 1},
         {1, 9, 8, 17, 21, 13, 10, 3}},
        {"Four-by-five Cantor product",
         {1, 8, 14, 10, 23, 1, 9, 3, 13, 6, 1, 12, 20, 15, 9, 13, 5, 5, 6, 17},
         {0, 16, 33, 11, 36, 14, 7, 39, 26, 14, 17, 32, 4, 9, 31, 38, 35, 14, 23, 15},
         {16, 35, 51, 56, 45}},
        {"Eleven-of-thirteen Cantor set",
         {1, 11, 5, 12, 7, 1, 2, 3, 9, 4, 11},
         {0, 22, 17, 15, 17, 3, 7, 20, 1, 14, 8},
         {3, 15, 24, 27, 5}},
        {"Thirteen-of-fifteen Cantor set",
         {1, 8, 2, 6, 2, 8, 16, 5, 1, 6, 1, 7, 6},
         {0, 15, 19, 6, 17, 1, 23, 13, 1, 13, 4, 18, 6},
         {1, 15, 21, 2, 19, 39, 3, 6, 23, 5}},
        {"Three-by-five Cantor product",
         {1, 4, 5, 5, 14, 3, 11, 29, 5, 12, 3, 3, 11, 6, 7},
         {0, 11, 11, 25, 2, 19, 12, 19, 9, 1, 12, 17, 13, 7, 26},
         {1, 11, 17, 16, 15}},
        {"Four-by-four Cantor product",
         {1, 5, 6, 2, 10, 5, 3, 23, 3, 7, 3, 16, 1, 2, 13, 10},
         {0, 19, 10, 18, 21, 3, 21, 6, 4, 29, 16, 1, 28, 1, 5, 7},
         {4, 21, 8}},
    };

    for (const auto& map : maps) {
        const Integer m = map.modulus();
        bool expandingCoprimeBranch = false;
        for (Integer r = 0; r < m; ++r) {
            expandingCoprimeBranch |= map.a[r] > m && std::gcd(map.a[r], m) == 1;
        }
        require(expandingCoprimeBranch, map.name + ": expected a coprime expanding branch");
        for (std::size_t i = 0; i < map.cycle.size(); ++i) {
            require(map.step(map.cycle[i]) == map.cycle[(i + 1) % map.cycle.size()],
                    map.name + ": incorrect cycle");
        }

        int longest = 0;
        Integer witness = 0;
        for (Integer start = 1; start <= lastStart; ++start) {
            Integer n = start;
            int steps = 0;
            while (!map.inCycle(n) && steps < orbitLimit) {
                n = map.step(n);
                ++steps;
            }
            require(map.inCycle(n), map.name + ": failed to reach the cycle from " + std::to_string(start));
            if (steps > longest) {
                longest = steps;
                witness = start;
            }
        }
        std::vector<Integer> word;
        auditWords(map, word, 1, 0, 1);
        std::cout << map.name << " | modulus " << m << " | period " << map.cycle.size()
                  << " | maximum steps " << longest << " | first witness " << witness << '\n';
    }
}
