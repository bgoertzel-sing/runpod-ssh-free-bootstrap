#!/usr/bin/env bash
# Local receive loop for runpodctl croc transfers. runpodctl send appends the
# chosen relay index (0-20) to the code base; try each index until the room
# is found or the deadline hits.
# Usage: receive-result-croc.sh <output-dir> <code-base> [deadline-seconds]
set -euo pipefail

outdir="$1"
code="$2"
deadline="${3:-1800}"

mkdir -p "$outdir"
end=$(( $(date +%s) + deadline ))
while [[ "$(date +%s)" -lt "$end" ]]; do
  for i in $(seq 0 20); do
    if (cd "$outdir" && timeout 300 runpodctl receive "${code}-${i}"); then
      echo "runpodctl receive completed (relay index $i)"
      exit 0
    fi
  done
  sleep 10
done
echo "runpodctl receive deadline reached" >&2
exit 1
