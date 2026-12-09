#!/usr/bin/env bash
# No trailing whitespace in a workflow or a host script.
set -euo pipefail
if git grep -nI -E '[[:blank:]]+$' -- \
  '.github/workflows/*.yml' \
  'deploy/stargate/scripts/*' \
  'deploy/heliopolis/scripts/*' \
  'tools/ci/*.sh' \
  'tools/workflows/*/*.sh'; then
  echo 'Trailing whitespace found in a workflow or a host script.' >&2
  exit 1
fi
