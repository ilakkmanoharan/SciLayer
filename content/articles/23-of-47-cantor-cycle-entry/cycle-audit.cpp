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
std::size_t maximumPeriod;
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
        {"Cantor 17", {1,21,4,15,12,7,8,8,2,4,4,7,3,15,7,14,5}, {0,16,14,34,28,2,19,6,5,33,28,14,7,4,28,3,11}, {18,37,64,49,31,35,58,30,19}},
        {"Cantor 19", {1,22,3,3,5,9,2,16,13,4,13,2,2,4,16,5,2,8,5}, {0,12,7,37,6,30,13,18,5,27,23,19,20,21,13,17,2,26,3}, {1,12,20,34,22,40,13,21,10,23,11,19}},
        {"Cantor 23", {1,26,18,14,15,21,15,2,14,4,12,18,12,18,7,10,10,4,18,14,8,2,2}, {0,24,16,14,39,10,10,17,25,17,24,24,42,37,17,8,3,19,26,23,9,8,12}, {1,24,50,69,3,14,17,19,23}},
    };
    const std::vector<int> bounds = {6,6,5};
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
        require(cycles.empty(), "competing cycle in the audited period range");
        std::cout << "No positive cycles in audited range\n";
        cycles.insert(map.cycle);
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

