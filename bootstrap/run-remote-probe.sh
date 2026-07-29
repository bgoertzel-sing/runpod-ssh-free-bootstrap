#!/usr/bin/env bash
# Self-starting no-science probe for a RunPod container with no SSH dependency.
# v3: uses runpodctl's bundled croc transport. runpodctl send appends the
# chosen relay index to the code; the local receiver loops over indices 0-20.
set -euo pipefail

if [[ "$#" -lt 1 || "$#" -gt 2 ]]; then
  echo "usage: $0 <croc-rendezvous-code-base> [--no-send]" >&2
  exit 2
fi

code="$1"
mode="${2:-send}"
if [[ "$mode" != "send" && "$mode" != "--no-send" ]]; then
  echo "second argument must be --no-send when present" >&2
  exit 2
fi

root="${SSH_FREE_PROBE_ROOT:-/workspace/ssh-free-transport-probe}"
rm -rf "$root"
mkdir -p "$root/source" "$root/result" "$root/bin"
source_url="https://github.com/bgoertzel-sing/runpod-ssh-free-bootstrap/releases/download/v0.1.0/relaleap-settle-sweep-v1-source.tar.gz"
source_sha="f11cbb652b13d983b6498503522760906a6a4e26cccdf13f87c496fb21987889"
source_archive="$root/source/relaleap-source.tar.gz"

curl --fail --location --proto '=https' --tlsv1.2 --output "$source_archive" "$source_url"
actual_source_sha="$(sha256sum "$source_archive" | awk '{print $1}')"
if [[ "$actual_source_sha" != "$source_sha" ]]; then
  echo "source bundle SHA-256 mismatch" >&2
  exit 1
fi
tar -xzf "$source_archive" -C "$root/source"
test -f "$root/source/relaleap-settle-sweep/scripts/run_cleanroom_epc_settle_sweep_grid.sh"

{
  echo "schema=runpod-ssh-free-bootstrap.remote-probe.v3"
  date -u +"observed_at=%Y-%m-%dT%H:%M:%SZ"
  echo "hostname=$(hostname)"
  echo "kernel=$(uname -sr)"
  python3 --version
  echo "source_sha256=$actual_source_sha"
  nvidia-smi --query-gpu=name,driver_version --format=csv,noheader 2>&1 || true
} > "$root/result/probe.txt"
(cd "$root/result" && sha256sum probe.txt > SHA256SUMS)
tar -C "$root/result" -czf "$root/probe-result.tar.gz" probe.txt SHA256SUMS

if [[ "$mode" == "--no-send" ]]; then
  echo "$root/probe-result.tar.gz"
  exit 0
fi

cli="$root/bin/runpodctl"
cli_url="https://github.com/runpod/runpodctl/releases/download/v2.7.2/runpodctl-linux-amd64"
cli_sha="acf5c49a3192b522e95cae92539fa6fcd8be8c48802aa26c7f3f2ec980ab4f5c"
curl --fail --location --proto '=https' --tlsv1.2 --output "$cli" "$cli_url"
actual_cli_sha="$(sha256sum "$cli" | awk '{print $1}')"
if [[ "$actual_cli_sha" != "$cli_sha" ]]; then
  echo "runpodctl SHA-256 mismatch" >&2
  exit 1
fi
chmod 755 "$cli"

attempt=1
max_attempts="${SSH_FREE_SEND_MAX_ATTEMPTS:-15}"
while [[ "$attempt" -le "$max_attempts" ]]; do
  echo "runpodctl send attempt $attempt/$max_attempts"
  if timeout 300 "$cli" send --code "$code" "$root/probe-result.tar.gz"; then
    echo "runpodctl send completed"
    exit 0
  fi
  attempt=$((attempt + 1))
  sleep 20
done
echo "runpodctl send exhausted retries" >&2
exit 1
