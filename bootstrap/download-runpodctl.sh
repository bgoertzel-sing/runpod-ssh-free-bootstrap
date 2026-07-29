#!/usr/bin/env bash
# Download the official Linux CLI for its bundled Croc transport, then hash it.
set -euo pipefail

if [[ "$#" -ne 1 ]]; then
  echo "usage: $0 <destination-directory>" >&2
  exit 2
fi

dest="$1"
mkdir -p "$dest"
binary="$dest/runpodctl"
expected="acf5c49a3192b522e95cae92539fa6fcd8be8c48802aa26c7f3f2ec980ab4f5c"
url="https://github.com/runpod/runpodctl/releases/download/v2.7.2/runpodctl-linux-amd64"

curl --fail --location --proto '=https' --tlsv1.2 --output "$binary" "$url"
actual="$(sha256sum "$binary" | awk '{print $1}')"
if [[ "$actual" != "$expected" ]]; then
  echo "runpodctl SHA-256 mismatch" >&2
  exit 1
fi
chmod 755 "$binary"
