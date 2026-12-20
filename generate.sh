#!/bin/bash
set -euo pipefail

spec_dir=$(mktemp -d)
trap 'rm -f "$spec_dir/openapi-jwt.yaml"; rmdir "$spec_dir"' EXIT
spec="$spec_dir/openapi-jwt.yaml"
if [[ $# -gt 0 ]]; then
  cp "$1" "$spec"
else
  curl -fsSL https://raw.githubusercontent.com/formkiq/formkiq-core/refs/heads/master/docs/openapi/openapi-jwt.yaml -o "$spec"
fi

# Read info.version from the same specification used for generation.
version=$(awk '/^info:/ {info=1; next} /^[^[:space:]]/ {info=0} info && /^  version:/ {print $2; exit}' "$spec")
if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Expected a numeric FormKiQ API version in info.version" >&2
  exit 1
fi

openapi-generator generate \
  -i "$spec" \
  -g python \
  --git-user-id formkiq --git-repo-id formkiq-client-sdk-python \
  -o . \
  --additional-properties="packageName=formkiq_client,packageVersion=$version"
