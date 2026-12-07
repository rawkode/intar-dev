#!/usr/bin/env bash
# Sourced at the top of a workflow step that uses production credentials or
# changes something outside the runner:
#   . "$(dirname "$0")/../lib/github-only.sh"
# It refuses to go on outside GitHub Actions, so a local `cuenv task` cannot
# reach production with a developer's credentials.
if [[ "${GITHUB_ACTIONS:-}" != true ]]; then
  echo "$0 changes production and runs only in GitHub Actions." >&2
  exit 1
fi
