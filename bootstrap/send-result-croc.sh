#!/usr/bin/env bash
# Send a completed result archive via Croc, not the RunPod SSH gateway.
set -euo pipefail

if [[ "$#" -ne 3 ]]; then
  echo "usage: $0 <runpodctl-binary> <archive> <rendezvous-code>" >&2
  exit 2
fi

cli="$1"
archive="$2"
code="$3"
test -x "$cli"
test -f "$archive"
exec "$cli" send "$archive" --code "$code"
