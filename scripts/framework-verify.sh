#!/usr/bin/env bash
# Bidder OS — framework self-check. Exits 0 with RESULT: PASS, or 1 with RESULT: FAIL.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

errors=0
ok()  { printf '  ok: %s\n' "$1"; }
die() { printf '  FAIL: %s\n' "$1"; errors=$((errors + 1)); }

# --self-test: prove the checks can fail. Runs this script on a temp copy of the
# framework, first clean (must PASS), then with planted defects (each must be caught).
if [[ "${1:-}" == "--self-test" ]]; then
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  cp -a "$ROOT/." "$tmp/fw"
  rm -rf "$tmp/fw/.work.bidder"
  if ! bash "$tmp/fw/scripts/framework-verify.sh" >"$tmp/clean.out" 2>&1; then
    cat "$tmp/clean.out"; echo "self-test: clean copy did not PASS"; echo "RESULT: FAIL"; exit 1
  fi
  sed -i 's/[Oo]perator handoff contract/handoff/g' "$tmp/fw/skills/bidder-intake/skill.md"
  sed -i 's/^## Search & discovery/## Search/' "$tmp/fw/concepts/platform-adaptation/platforms/malt.md"
  sed -i 's/fiverr | malt | /malt | /' "$tmp/fw/CONVENTIONS.md"
  rm "$tmp/fw/concepts/platform-adaptation/platforms/fiverr.md"
  if bash "$tmp/fw/scripts/framework-verify.sh" >"$tmp/broken.out" 2>&1; then
    echo "self-test: planted defects were NOT caught"; echo "RESULT: FAIL"; exit 1
  fi
  missed=0
  for want in 'bidder-intake missing operator handoff contract' \
              'malt.md missing section: ## Search & discovery' \
              'CONVENTIONS.md slug list differs' \
              'missing dossier: concepts/platform-adaptation/platforms/fiverr.md'; do
    if grep -qF "$want" "$tmp/broken.out"; then echo "  caught: $want"; else echo "  MISSED: $want"; missed=1; fi
  done
  if [[ "$missed" -ne 0 ]]; then echo "RESULT: FAIL"; exit 1; fi
  echo "RESULT: PASS"
  exit 0
fi

echo "Bidder OS framework verify"

# 1. Core files exist
for f in README.md START_HERE.md CONVENTIONS.md CHANGELOG.md .cursorrules AGENTS.md; do
  if [[ -f "$f" ]]; then ok "$f exists"; else die "missing core file: $f"; fi
done

# 2. AGENTS.md is a pointer to .cursorrules
if grep -qF '.cursorrules' AGENTS.md 2>/dev/null; then
  ok "AGENTS.md references .cursorrules"
else
  die "AGENTS.md does not reference .cursorrules"
fi

# 3. Root .cursorrules carries the Agent OS axioms block
for marker in AGENT_OS_AXIOMS_BEGIN AGENT_OS_AXIOMS_END; do
  if grep -qF "$marker" .cursorrules 2>/dev/null; then
    ok ".cursorrules contains $marker"
  else
    die ".cursorrules missing $marker"
  fi
done

# 4. Ten skills: folder + skill.md + frontmatter name + registry + handoff contract
skills=(bidder-session bidder-bootstrap bidder-deploy-basic bidder-profile bidder-presence bidder-intake bidder-match bidder-offer bidder-review bidder-director)
for id in "${skills[@]}"; do
  if [[ ! -f "skills/$id/skill.md" ]]; then
    die "missing skills/$id/skill.md"
    continue
  fi
  fm="$(sed -n 's/^name:[[:space:]]*//p' "skills/$id/skill.md" | head -n1)"
  if [[ "$fm" != "$id" ]]; then
    die "skills/$id/skill.md frontmatter name '$fm' != '$id'"
  fi
  if grep -qF '`'"$id"'`' skills/README.md 2>/dev/null; then
    ok "skill $id present and registered"
  else
    die "skill $id not registered in skills/README.md"
  fi
  if grep -qi 'operator handoff contract' "skills/$id/skill.md"; then
    ok "$id references the operator handoff contract"
  else
    die "$id missing operator handoff contract reference"
  fi
done

# 5. Doc-generating skills reference the document clarity contract
docgen=(bidder-bootstrap bidder-intake bidder-match bidder-offer bidder-presence bidder-profile bidder-review)
for id in "${docgen[@]}"; do
  if grep -qi 'document clarity contract' "skills/$id/skill.md" 2>/dev/null; then
    ok "$id references the document clarity contract"
  else
    die "$id missing document clarity contract reference"
  fi
done

# 6. SKILL_DEPENDENCIES.md carries both contracts + the global gate
for needle in '## Operator handoff contract' '## Document clarity contract' 'profiles-ready'; do
  if grep -qF "$needle" skills/SKILL_DEPENDENCIES.md 2>/dev/null; then
    ok "SKILL_DEPENDENCIES.md has: $needle"
  else
    die "SKILL_DEPENDENCIES.md missing: $needle"
  fi
done

# 7. The three binding standards exist
for f in standards/20261220-BIDDER-CONVENTIONS.md standards/20261220-OFFER-STANDARD.md standards/20261220-PROFILE-STANDARD.md; do
  if [[ -f "$f" ]]; then ok "$f exists"; else die "missing standard: $f"; fi
done

# 8. Concepts: registry + three concept docs
for f in concepts/README.md concepts/profile-model/README.md concepts/platform-adaptation/README.md concepts/opportunity-fit/README.md concepts/winning-playbook/README.md; do
  if [[ -f "$f" ]]; then ok "$f exists"; else die "missing concept doc: $f"; fi
done

# 9. Ten platform dossiers exist and are registered
platforms=(upwork freelancer fiverr malt peopleperhour workana guru contra truelancer twine)
for slug in "${platforms[@]}"; do
  if [[ ! -f "concepts/platform-adaptation/platforms/$slug.md" ]]; then
    die "missing dossier: concepts/platform-adaptation/platforms/$slug.md"
    continue
  fi
  if grep -qF '`'"$slug"'`' concepts/platform-adaptation/README.md 2>/dev/null; then
    ok "dossier $slug registered in platform-adaptation README"
  else
    die "dossier $slug not registered in concepts/platform-adaptation/README.md"
  fi
done

# 9b. Every dossier carries the sections presence/match/offer rely on
for slug in "${platforms[@]}"; do
  f="concepts/platform-adaptation/platforms/$slug.md"
  [[ -f "$f" ]] || continue
  for sec in '## Platform profile & listings' '## Search & discovery' '## Bidder OS adaptation rules'; do
    if grep -qF "$sec" "$f"; then ok "$slug dossier has: $sec"; else die "$f missing section: $sec"; fi
  done
done

# 9c. The canonical slug list is identical everywhere it is spelled out
canon='`upwork | freelancer | fiverr | malt | peopleperhour | workana | guru | contra | truelancer | twine | generic`'
for f in CONVENTIONS.md skills/bidder-intake/skill.md templates/work/opportunities/tracker.md.template; do
  if grep -qF "$canon" "$f"; then ok "$f carries the canonical slug list"; else die "$f slug list differs from the registry"; fi
done

# 9d. Offer skill keeps the playbook hooks review depends on
for needle in 'Tactics used' 'followup' 'interview' 'winning-playbook'; do
  if grep -qF "$needle" skills/bidder-offer/skill.md; then ok "bidder-offer has: $needle"; else die "bidder-offer missing: $needle"; fi
done

# 10. Shell syntax of both scripts
for f in templates/bootstrap.sh scripts/framework-verify.sh; do
  if bash -n "$f" 2>/dev/null; then ok "bash -n $f"; else die "syntax error in $f"; fi
done

# 11. Every copy_if_missing source in bootstrap.sh exists under templates/work/
while IFS= read -r rel; do
  if [[ -f "templates/work/$rel" ]]; then ok "bootstrap source $rel exists"; else die "bootstrap copies missing template: $rel"; fi
done < <(sed -n 's/^copy_if_missing "${TPL}\/\([^"]*\)".*/\1/p' templates/bootstrap.sh)

# 12. Cursorrules template carries the managed-block markers + source token
for marker in 'BIDDER_OS_BEGIN' 'BIDDER_OS_END' 'REPLACE_BIDDER_SOURCE'; do
  if grep -qF "$marker" templates/cursorrules.bidder.template 2>/dev/null; then
    ok "cursorrules template has $marker"
  else
    die "cursorrules template missing $marker"
  fi
done

# 13. No leftover REPLACE: scaffolding in templates/work/ or examples/
if grep -rn 'REPLACE:' templates/work examples 2>/dev/null; then
  die "leftover REPLACE: tokens found (listed above)"
else
  ok "no REPLACE: tokens in templates/work/ or examples/"
fi

# 14. Examples exist
for f in examples/INDEX.md examples/profiles/profile-EXAMPLE.md examples/platforms/presence-EXAMPLE-upwork.md examples/opportunities/opp-EXAMPLE-brief.md examples/opportunities/opp-EXAMPLE-fit.md examples/opportunities/opp-EXAMPLE-offer.md; do
  if [[ -f "$f" ]]; then ok "$f exists"; else die "missing example: $f"; fi
done

# 15. Ledger work templates carry exactly one '## Next action'
for f in templates/work/gates.md.template templates/work/context/HANDOFF.md.template templates/work/plans/NEXT.md.template templates/work/plans/UNKNOWNS.md.template templates/work/opportunities/tracker.md.template templates/work/reference/PLATFORM_NOTES.md.template templates/work/research/research_index.md.template templates/work/reports/README.md.template templates/work/profiles/README.md.template templates/work/platforms/README.md.template; do
  if [[ ! -f "$f" ]]; then die "missing work template: $f"; continue; fi
  n="$(grep -c '^## Next action' "$f" || true)"
  if [[ "$n" == "1" ]]; then ok "$f has exactly one Next action"; else die "$f has $n '## Next action' headings (expected 1)"; fi
done

if [[ "$errors" -gt 0 ]]; then
  echo "RESULT: FAIL ($errors error(s))"
  exit 1
fi
echo "RESULT: PASS"
