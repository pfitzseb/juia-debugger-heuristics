#!/bin/bash
# Run higher_order_examples.jl on each minor Julia version from 1.6 to 1.13.
# Requires `juliaup` to be installed for switching versions.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for minor in $(seq 6 13); do
    version="1.${minor}"
    echo "=== Julia ${version} ==="

    if ! juliaup add "${version}" 2>/dev/null; then
        echo "  Skipping: could not install Julia ${version}"
        echo
        continue
    fi

    julia "+${version}" --startup-file=no "${SCRIPT_DIR}/main.jl"
    echo
done
