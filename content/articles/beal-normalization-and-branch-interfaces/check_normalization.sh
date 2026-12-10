#!/usr/bin/env bash
set -euo pipefail

mode=${1:?Expected exact-definition or upstream-module}
checkout=${2:?Expected the pinned Formal Conjectures checkout path}
library_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
pinned_revision=9097e2f90e66d2f6244209cb1c07f7120d17ec53
cd -- "$checkout"
if [[ "$(git rev-parse HEAD)" != "$pinned_revision" ]]; then
    printf 'Expected Formal Conjectures revision %s\n' "$pinned_revision" >&2
    exit 1
fi

scratch=$(mktemp -d)
module_source=
cleanup() {
    if [[ -n "$module_source" ]]; then
        rm -f -- "$module_source"
    fi
    rm -rf -- "$scratch"
}
trap cleanup EXIT
proof="$scratch/BealReplay.lean"
case "$mode" in
    exact-definition)
        upstream=FormalConjectures/Wikipedia/BealConjecture.lean
        {
            printf '%s\n' 'import Mathlib.Algebra.GCDMonoid.Finset' \
                'import Mathlib.Data.Nat.Prime.Basic' 'import Mathlib.NumberTheory.FLT.Basic'
            git show "$pinned_revision:$upstream" | awk '
                /^namespace BealConjecture$/ { inside=1 }
                inside && /^\/--/ { inside=0 }
                inside { print }
            '
            printf 'end BealConjecture\n'
            tail -n +2 "$library_dir/BealPieces.lean"
        } > "$proof"
        ;;
    upstream-module)
        {
            printf 'module\n\n'
            sed -n '1s/^import /public import /p' "$library_dir/BealPieces.lean"
            printf '\npublic section\n'
            tail -n +2 "$library_dir/BealPieces.lean"
        } > "$proof"
        ;;
    *)
        printf 'Unknown mode %s\n' "$mode" >&2
        exit 1
        ;;
esac

sed -n 's/^theorem \([a-z_]*\).*/#print axioms BealResearch.\1/p' \
    "$library_dir/BealPieces.lean" >> "$proof"
if [[ "$mode" == upstream-module ]]; then
    suffix=$(basename -- "$scratch" | tr -cd 'a-zA-Z0-9')
    module_name="BealNormalizationReplay$suffix"
    module_source="FormalConjectures/Wikipedia/$module_name.lean"
    cp -- "$proof" "$module_source"
    lake build "+FormalConjectures.Wikipedia.$module_name:olean" | tee "$scratch/axioms.txt"
else
    lake env lean --trust=0 "$proof" | tee "$scratch/axioms.txt"
fi
expected=$(awk '/^theorem / { n++ } END { print n+0 }' "$library_dir/BealPieces.lean")
awk -v expected="$expected" '
    /does not depend on any axioms/ { checked++ }
    /depends on axioms: / {
        checked++
        line=$0
        sub(/^.*depends on axioms: \[/, "", line)
        sub(/\]$/, "", line)
        count=split(line, items, ", ")
        for (i=1; i<=count; i++) {
            if (items[i] != "propext" && items[i] != "Classical.choice" && items[i] != "Quot.sound") {
                print "Unexpected axiom: " items[i] > "/dev/stderr"
                bad=1
            }
        }
    }
    END {
        if (checked != expected) {
            print "Expected " expected " declaration audits, received " checked+0 > "/dev/stderr"
            bad=1
        }
        exit bad
    }
' "$scratch/axioms.txt"
