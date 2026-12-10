#include <algorithm>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>

using Integer = std::int64_t;
constexpr Integer lastStart = 1'000'000;
constexpr int orbitLimit = 700;
int maximumPeriod;
std::uint64_t words;
std::set<std::vector<Integer>> cycles;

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
        ++words;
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
                    std::vector<Integer> cycle;
                    do {
                        cycle.push_back(n);
                        n = map.step(n);
                    } while (n != start);
                    std::rotate(cycle.begin(), std::min_element(cycle.begin(), cycle.end()), cycle.end());
                    cycles.insert(cycle);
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
        {"Arrowhead", {1,5,2}, {0,5,1}, {1,5,3}},
        {"Quadratic Koch", {1,7,3,2,4}, {0,7,9,5,1}, {1,7,12,15,3,5}},
        {"Revised Peano", {1,11,5,4,7,2,8,5,4}, {0,11,13,9,3,3,2,6,7}, {2,13,10,22,17,11,18}},
    };
    const std::vector<int> bounds = {14,10,8};
    for (std::size_t i=0; i<maps.size(); ++i) {
        const auto& map = maps[i];
        maximumPeriod = bounds[i];
        words = 0;
        cycles.clear();
        for (std::size_t j=0; j<map.cycle.size(); ++j) {
            require(map.step(map.cycle[j]) == map.cycle[(j+1)%map.cycle.size()], "incorrect designated cycle");
        }
        std::vector<Integer> word;
        auditWords(map, word, 1, 0, 1);
        require(cycles.count(map.cycle) == 1, "designated cycle missing from enumeration");
        std::cout << map.name << " | bound " << maximumPeriod << " | words " << words << "\n";
        std::map<Integer, Integer> basins;
        std::vector<Integer> cycleStates;
        for (const auto& cycle : cycles) {
            std::cout << "cycle";
            for (Integer n : cycle) std::cout << " " << n;
            std::cout << "\n";
            cycleStates.insert(cycleStates.end(), cycle.begin(), cycle.end());
        }
        int longest = 0;
        Integer witness = 0;
        for (Integer start=1; start<=lastStart; ++start) {
            Integer n=start;
            int steps=0;
            while (std::find(cycleStates.begin(), cycleStates.end(), n) == cycleStates.end() && steps<orbitLimit) {
                n=map.step(n);
                ++steps;
            }
            require(std::find(cycleStates.begin(), cycleStates.end(), n) != cycleStates.end(), "unresolved start " + std::to_string(start));
            for (const auto& cycle : cycles) {
                if (std::find(cycle.begin(), cycle.end(), n) != cycle.end()) ++basins[cycle.front()];
            }
            if (steps>longest) { longest=steps; witness=start; }
        }
        for (const auto& [first, count] : basins) std::cout << "basin " << first << " count " << count << "\n";
        std::cout << "longest entry " << longest << " from " << witness << std::endl;
    }
}

