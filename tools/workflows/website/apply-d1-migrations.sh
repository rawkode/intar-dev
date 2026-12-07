#!/usr/bin/env bash
# deploy.yml, job deploy-web, step "Apply pending D1 migrations".
set -euo pipefail
# shellcheck source=../lib/github-only.sh
. "$(dirname "$0")/../lib/github-only.sh"
bun tools/database/apply-generated-migrations.ts 2>&1 | \
  tee "${RUNNER_TEMP}/production-d1-migrate.log"
