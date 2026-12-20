#!/usr/bin/env bash
# Resolve the live Agent OS gate for local invocations and installed git hooks.
set -euo pipefail
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_root="$(sed -n 's/^AGENT_OS_SOURCE=//p' "$repo_root/.cursorrules")"
if [[ -z "$source_root" || ! -f "$source_root/agent.os.framework.md" || ! -f "$source_root/scripts/blast-radius-check.sh" ]]; then
  echo "Agent OS gate unavailable: $source_root/scripts/blast-radius-check.sh" >&2
  exit 1
fi
cd "$repo_root"
exec bash "$source_root/scripts/blast-radius-check.sh" "$@"
