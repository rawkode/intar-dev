#!/usr/bin/env bash
# deploy.yml, job deploy-web, step "Deploy production at 100 percent".
set -euo pipefail
# shellcheck source=../lib/github-only.sh
. "$(dirname "$0")/../lib/github-only.sh"
# The tested configuration with the verified pin, maintenance off. From
# a maintenance version this deploy is what reopens the site.
WEB_DEPLOY_LABEL=standard tools/deploy/deploy-web.sh \
  "${DEPLOYMENT_CONFIG}" \
  "${DATABASE_ID}" \
  "${RUNNER_TEMP}/web-production.json"
