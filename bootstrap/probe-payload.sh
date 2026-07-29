#!/usr/bin/env bash
# Produce a compact, non-secret probe artifact from a provider startup command.
set -euo pipefail

if [[ "$#" -ne 1 ]]; then
  echo "usage: $0 <output-directory>" >&2
  exit 2
fi

out_dir="$1"
mkdir -p "$out_dir"
{
  echo "schema=runpod-ssh-free-bootstrap.probe.v1"
  date -u +"observed_at=%Y-%m-%dT%H:%M:%SZ"
  echo "hostname=$(hostname)"
  echo "kernel=$(uname -sr)"
  python3 --version
  nvidia-smi --query-gpu=name,driver_version --format=csv,noheader 2>&1 || true
} > "$out_dir/probe.txt"

(cd "$out_dir" && sha256sum probe.txt > SHA256SUMS)
tar -C "$out_dir" -czf "$out_dir/probe-result.tar.gz" probe.txt SHA256SUMS
