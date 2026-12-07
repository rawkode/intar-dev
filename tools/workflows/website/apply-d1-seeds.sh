#!/usr/bin/env bash
# deploy.yml, job deploy-web, step "Apply production D1 seeds".
set -euo pipefail
# shellcheck source=../lib/github-only.sh
. "$(dirname "$0")/../lib/github-only.sh"
bun tools/database/apply-seeds.ts
