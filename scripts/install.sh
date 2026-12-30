#!/usr/bin/env bash
# Install hermes-openbot template into an OpenBot agent workspace.
# Usage: ./scripts/install.sh /path/to/OpenBot/Agents/<agent-id>
set -euo pipefail

SRC="$(cd "$(dirname "$0")/.." && pwd)"
DST="${1:-}"

if [ -z "$DST" ]; then
  echo "Usage: $0 /path/to/OpenBot/Agents/<agent-id>" >&2
  exit 1
fi
mkdir -p "$DST"

# Never wipe an existing memory: refuse if memories are non-empty.
for f in memories/MEMORY.md memories/USER.md; do
  if [ -s "$DST/$f" ]; then
    echo "Refusing: $DST/$f is not empty. Back it up or empty it first." >&2
    exit 1
  fi
done

mkdir -p "$DST/memories" "$DST/cron/output" "$DST/sessions" "$DST/logs"
cp "$SRC/SOUL.md" "$SRC/AGENTS.md" "$DST/"
cp "$SRC/memories/MEMORY.md" "$SRC/memories/USER.md" "$DST/memories/"
cp -r "$SRC/skills" "$DST/"

echo "Installed hermes-openbot into $DST"
echo "Next: set the agent profile (title/description) as in README, start a new chat, introduce yourself."
