#!/usr/bin/env bash
# bootstrap.sh — Bidder OS scaffold for any project
#
# Usage:
#   bash <bidder-os>/templates/bootstrap.sh
#   REPO_ROOT=/path/to/app BIDDER_SOURCE=/path/to/bidder-os bash <bidder-os>/templates/bootstrap.sh
#
set -euo pipefail

# The target is chosen by REPO_ROOT, never by a positional argument. Accepting one
# silently would be worse than useless: the fallback below resolves to the Bidder
# OS repo itself, so `bootstrap.sh /path/to/project` would scaffold into the
# framework instead of the project and report success.
if [[ $# -gt 0 ]]; then
  echo "bootstrap.sh: unexpected argument '$1'" >&2
  echo "" >&2
  echo "The target is set with REPO_ROOT, not a positional argument:" >&2
  echo "  REPO_ROOT=/path/to/project bash <bidder-os>/templates/bootstrap.sh" >&2
  echo "" >&2
  echo "Run with no arguments to scaffold the enclosing project." >&2
  exit 2
fi

if [[ -n "${BIDDER_SOURCE:-}" ]]; then
  BIDDER_ROOT="$(cd "$BIDDER_SOURCE" && pwd)"
else
  BIDDER_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fi
TPL="${BIDDER_ROOT}/templates/work"
PTPL="${BIDDER_ROOT}/templates/profiles"

if [[ -n "${REPO_ROOT:-}" ]]; then
  REPO_ROOT="$(cd "$REPO_ROOT" && pwd)"
elif [[ -d "${BIDDER_ROOT}/.git" ]]; then
  REPO_ROOT="${BIDDER_ROOT}"
elif [[ -d "${BIDDER_ROOT}/../.git" ]] && [[ -d "${BIDDER_ROOT}/templates" ]]; then
  REPO_ROOT="$(cd "${BIDDER_ROOT}/.." && pwd)"
else
  REPO_ROOT="${BIDDER_ROOT}"
fi

WORK="${REPO_ROOT}/.work.bidder"
PROFILES="${REPO_ROOT}/profiles"

copy_if_missing() {
  local src="$1" dest="$2"
  if [[ -e "${dest}" ]]; then
    echo "skip (exists): ${dest}"
  else
    mkdir -p "$(dirname "${dest}")"
    cp "${src}" "${dest}"
    echo "created: ${dest}"
  fi
}

echo "Bidder OS bootstrap"
echo "  BIDDER_ROOT=${BIDDER_ROOT}"
echo "  REPO_ROOT=${REPO_ROOT}"
echo ""

mkdir -p "${WORK}"

copy_if_missing "${TPL}/README.md.template" "${WORK}/README.md"
copy_if_missing "${TPL}/gates.md.template" "${WORK}/gates.md"
copy_if_missing "${TPL}/context/HANDOFF.md.template" "${WORK}/context/HANDOFF.md"
copy_if_missing "${TPL}/plans/NEXT.md.template" "${WORK}/plans/NEXT.md"
copy_if_missing "${TPL}/plans/UNKNOWNS.md.template" "${WORK}/plans/UNKNOWNS.md"
copy_if_missing "${TPL}/opportunities/tracker.md.template" "${WORK}/opportunities/tracker.md"
copy_if_missing "${TPL}/reference/PLATFORM_NOTES.md.template" "${WORK}/reference/PLATFORM_NOTES.md"
copy_if_missing "${TPL}/reference/OFFER_PATTERNS.md.template" "${WORK}/reference/OFFER_PATTERNS.md"
copy_if_missing "${TPL}/research/research_index.md.template" "${WORK}/research/research_index.md"
copy_if_missing "${TPL}/reports/README.md.template" "${WORK}/reports/README.md"

for dir in context plans opportunities reference research drafts reports; do
  mkdir -p "${WORK}/${dir}"
done

echo ""
echo "--- profiles/ (core + platform profiles, project root) ---"
# Legacy layout: profiles used to live in .work.bidder/profiles/. Never scaffold a
# second, empty profiles tree beside real ones — @bidder-profile migrate moves them.
legacy=""
if compgen -G "${WORK}/profiles/*/PROFILE.md" >/dev/null || [[ -d "${WORK}/platforms" && -n "$(ls -A "${WORK}/platforms" 2>/dev/null | grep -v '^README.md$')" ]]; then
  legacy=1
fi
if [[ -n "${legacy}" && ! -e "${PROFILES}" ]]; then
  echo "skip (legacy layout in .work.bidder/profiles or .work.bidder/platforms): ${PROFILES}"
  echo "  -> run @bidder-profile migrate to move profiles to the project root"
else
  copy_if_missing "${PTPL}/README.md.template" "${PROFILES}/README.md"
  copy_if_missing "${PTPL}/platforms/README.md.template" "${PROFILES}/platforms/README.md"
fi

echo ""
echo "--- .cursorrules ---"
# BOOTSTRAP_SKIP_CURSERRULES is the historical (misspelled) name; still honored.
if [[ -n "${BOOTSTRAP_SKIP_CURSORRULES:-}" || -n "${BOOTSTRAP_SKIP_CURSERRULES:-}" ]]; then
  echo "skip (.cursorrules owned by caller): ${REPO_ROOT}/.cursorrules"
elif [[ -f "${REPO_ROOT}/.cursorrules" ]]; then
  echo "skip (exists — use @bidder-deploy-basic to merge the managed block): ${REPO_ROOT}/.cursorrules"
else
  block="$(cat "${BIDDER_ROOT}/templates/cursorrules.bidder.template")"
  block="${block//REPLACE_BIDDER_SOURCE/${BIDDER_ROOT}}"
  printf '%s\n' "${block}" > "${REPO_ROOT}/.cursorrules"
  echo "created: ${REPO_ROOT}/.cursorrules (managed block, BIDDER_SOURCE rendered)"
fi

echo ""
echo "Next: @bidder-profile create personal - <path to your CV / portfolio / project docs>"
echo "      (or: @bidder-profile create business - <path to company material>)"
