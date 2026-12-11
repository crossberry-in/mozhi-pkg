#!/bin/sh
# Run identical benchmark workloads repeatedly across available runtimes.
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
RUNS=${RUNS:-5}
TIME_BIN=/usr/bin/time

if [ ! -x "$TIME_BIN" ]; then
    echo "error: /usr/bin/time is required" >&2
    exit 1
fi

run_samples() {
    label=$1
    shift
    echo "== $label ($RUNS runs) =="
    i=1
    while [ "$i" -le "$RUNS" ]; do
        printf 'run %s: ' "$i"
        "$TIME_BIN" -f 'elapsed=%e s user=%U s sys=%S s max-rss=%M KB' "$@"
        i=$((i + 1))
    done
    echo
}

cd "$ROOT"

if command -v mz >/dev/null 2>&1; then
    run_samples "Mozhi" mz run benchmarks/mozhi.mz
else
    echo "skip Mozhi: mz not found"
fi

if command -v python3 >/dev/null 2>&1; then
    run_samples "Python" python3 benchmarks/reference.py
else
    echo "skip Python: python3 not found"
fi

if command -v cc >/dev/null 2>&1; then
    TMP_DIR=$(mktemp -d)
    trap 'rm -rf "$TMP_DIR"' EXIT HUP INT TERM
    cc -O2 -o "$TMP_DIR/reference" benchmarks/reference.c
    run_samples "C (-O2; compile excluded)" "$TMP_DIR/reference"
else
    echo "skip C: cc not found"
fi
