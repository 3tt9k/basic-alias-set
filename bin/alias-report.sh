#!/usr/bin/env bash
# Print the alias inventory as CSV on stdout.
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)

printf 'group,name,definition\n'
for file in "$root"/aliases/*.sh; do
    group=$(basename -- "$file" .sh)
    while IFS= read -r line; do
        name=${line#alias }
        name=${name%%=*}
        definition=${line#*=}
        printf '%s,%s,"%s"\n' "$group" "$name" "${definition//\"/\"\"}"
    done < <(grep -E '^alias [A-Za-z0-9_.-]+=' "$file" || true)
done
