#!/usr/bin/env bash
# Local and CI checks: syntax, duplicate names, config integrity, CSV shape.
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
status=0

for file in "$root"/.bash_aliases "$root"/aliases/*.sh "$root"/bin/*.sh; do
    [ -f "$file" ] || continue
    if ! bash -n "$file"; then
        printf 'syntax error: %s\n' "$file" >&2
        status=1
    fi
done

report=$("$root/bin/alias-report.sh")
if [ "$(printf '%s\n' "$report" | head -n 1)" != "group,name,definition" ]; then
    printf 'unexpected report header\n' >&2
    status=1
fi

duplicates=$(printf '%s\n' "$report" | tail -n +2 | cut -d, -f2 | sort | uniq -d)
if [ -n "$duplicates" ]; then
    printf 'duplicate alias names:\n%s\n' "$duplicates" >&2
    status=1
fi

python3 - "$root" <<'PY'
import json
import pathlib
import sys

root = pathlib.Path(sys.argv[1])
config = json.loads((root / "config" / "alias-groups.json").read_text(encoding="utf-8"))
for group in config["groups"]:
    target = root / group["file"]
    if not target.is_file():
        raise SystemExit(f"missing alias file: {group['file']}")
print(f"groups ok: {len(config['groups'])}")
PY

exit "$status"
