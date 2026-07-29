#!/usr/bin/env bash
# Send a completed result archive from a pod via runpodctl's bundled croc
# transport, not the RunPod SSH gateway. runpodctl send appends the chosen
# relay index to the code; the local receiver loops over indices 0-20.
set -euo pipefail

if [[ "$#" -ne 3 ]]; then
  echo "usage: $0 <runpodctl-binary> <archive> <rendezvous-code-base>" >&2
  exit 2
fi

cli="$1"
archive="$2"
code="$3"
test -x "$cli"
test -f "$archive"

attempt=1
max_attempts="${SSH_FREE_SEND_MAX_ATTEMPTS:-15}"
while [[ "$attempt" -le "$max_attempts" ]]; do
  echo "runpodctl send attempt $attempt/$max_attempts"
  if timeout 300 "$cli" send --code "$code" "$archive"; then
    echo "runpodctl send completed"
    exit 0
  fi
  attempt=$((attempt + 1))
  sleep 20
done
echo "runpodctl send exhausted retries" >&2
exit 1
