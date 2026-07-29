#!/usr/bin/env bash
# Fetch an immutable source bundle without executing remote content implicitly.
set -euo pipefail

if [[ "$#" -ne 3 ]]; then
  echo "usage: $0 <url> <expected-sha256> <destination>" >&2
  exit 2
fi

bundle_url="$1"
expected_sha256="$2"
destination="$3"
mkdir -p "$destination"
archive="$destination/source.tar.gz"

curl --fail --location --proto '=https' --tlsv1.2 --output "$archive" "$bundle_url"
actual_sha256="$(sha256sum "$archive" | awk '{print $1}')"
if [[ "$actual_sha256" != "$expected_sha256" ]]; then
  echo "source bundle SHA-256 mismatch" >&2
  exit 1
fi
tar -xzf "$archive" -C "$destination"
