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
  sed -i 's#profiles/platforms/README.md#.work.bidder/platforms/README.md#' "$tmp/fw/skills/bidder-match/skill.md"
  sed -i 's/^- \*\*Account types\*\*/- Account types/' "$tmp/fw/concepts/platform-adaptation/platforms/guru.md"
  sed -i 's/operating-guide\.md/guide.md/g' "$tmp/fw/skills/bidder-presence/skill.md"
  sed -i '/^\*\*Last verified:\*\*/d' "$tmp/fw/concepts/platform-adaptation/platforms/twine.md"
  sed -i 's/^## Setup score (binding)/## Score/' "$tmp/fw/standards/20261220-PLATFORM-PROFILE-STANDARD.md"
  sed -i 's/^### setup — /### walk — /' "$tmp/fw/skills/bidder-presence/skill.md"
  sed -i 's/^## Offer score (binding)/## Score/' "$tmp/fw/standards/20261220-OFFER-STANDARD.md"
  sed -i 's/^## Must not/## Avoid/' "$tmp/fw/examples/scenarios/offer-listing-change.md"
  sed -i '/OFFER_PATTERNS\.md\.template/d' "$tmp/fw/templates/bootstrap.sh"
  sed -i 's/opportunity-records/records/g' "$tmp/fw/skills/bidder-offer/skill.md"
  sed -i 's#offers/<offer-id>/#offer/#g' "$tmp/fw/standards/20261220-OFFER-STANDARD.md"
  sed -i '/^| `restore_files` |/d' "$tmp/fw/concepts/opportunity-store/README.md"
  sed -i 's/`bidder_status`/`bin\/bidder-data check`/' "$tmp/fw/skills/bidder-session/skill.md"
  sed -i 's/mcp-register\.py/register.py/g' "$tmp/fw/skills/bidder-deploy-basic/skill.md"
  if bash "$tmp/fw/scripts/framework-verify.sh" >"$tmp/broken.out" 2>&1; then
    echo "self-test: planted defects were NOT caught"; echo "RESULT: FAIL"; exit 1
  fi
  missed=0
  for want in 'bidder-intake missing operator handoff contract' \
              'malt.md missing section: ## Search & discovery' \
              'CONVENTIONS.md slug list differs' \
              'missing dossier: concepts/platform-adaptation/platforms/fiverr.md' \
              'legacy profile path in skills/bidder-match/skill.md' \
              'guru.md missing line: **Account types**' \
              'bidder-presence missing platform profile file: operating-guide.md' \
              'twine.md missing **Last verified:** date' \
              'platform profile standard missing: ## Setup score (binding)' \
              'bidder-presence missing mode: setup' \
              'offer standard missing: ## Offer score (binding)' \
              'offer-listing-change.md missing section: ## Must not' \
              'bootstrap.sh does not scaffold reference/OFFER_PATTERNS.md' \
              'bidder-offer does not reference opportunity-records' \
              'old single-offer path: standards/20261220-OFFER-STANDARD.md' \
              'Bidder MCP tests failed' \
              'bidder-session does not start with bidder_status' \
              'old terminal bridge in skills/bidder-session/skill.md' \
              'bidder-deploy-basic does not register the Bidder MCP'; do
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

# 4. Eleven skills: folder + skill.md + frontmatter name + registry + handoff contract
skills=(bidder-session bidder-bootstrap bidder-deploy-basic bidder-profile bidder-presence bidder-intake bidder-match bidder-offer bidder-review bidder-director bidder-pipeline)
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
docgen=(bidder-bootstrap bidder-intake bidder-match bidder-offer bidder-presence bidder-profile bidder-review bidder-pipeline)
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

# 7. The four binding standards exist
for f in standards/20261220-BIDDER-CONVENTIONS.md standards/20261220-OFFER-STANDARD.md standards/20261220-PROFILE-STANDARD.md standards/20261220-PLATFORM-PROFILE-STANDARD.md; do
  if [[ -f "$f" ]]; then ok "$f exists"; else die "missing standard: $f"; fi
done

# 8. Concepts: registry + five concept docs
for f in concepts/README.md concepts/profile-model/README.md concepts/platform-adaptation/README.md concepts/opportunity-fit/README.md concepts/winning-playbook/README.md concepts/opportunity-flow/README.md concepts/opportunity-records/README.md; do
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
  # Platform profiles depend on these two lines in § Platform profile & listings
  for line in '**Account types**' '**Ranking & conversion signals**'; do
    if grep -qF -- "- $line" "$f"; then ok "$slug dossier has: $line"; else die "$f missing line: $line"; fi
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

# 10. Shell syntax of every framework script
for f in templates/bootstrap.sh scripts/*.sh; do
  if bash -n "$f" 2>/dev/null; then ok "bash -n $f"; else die "syntax error in $f"; fi
done

# 11. Every copy_if_missing source in bootstrap.sh exists under templates/work/
while IFS= read -r rel; do
  if [[ -f "templates/work/$rel" ]]; then ok "bootstrap source $rel exists"; else die "bootstrap copies missing template: $rel"; fi
done < <(sed -n 's/^copy_if_missing "${TPL}\/\([^"]*\)".*/\1/p' templates/bootstrap.sh)
n_ptpl=0
while IFS= read -r rel; do
  n_ptpl=$((n_ptpl + 1))
  if [[ -f "templates/profiles/$rel" ]]; then ok "bootstrap profiles source $rel exists"; else die "bootstrap copies missing profiles template: $rel"; fi
done < <(sed -n 's/^ *copy_if_missing "${PTPL}\/\([^"]*\)".*/\1/p' templates/bootstrap.sh)
if [[ "$n_ptpl" -eq 2 ]]; then ok "bootstrap scaffolds profiles/ and profiles/platforms/"; else die "bootstrap.sh copies $n_ptpl profiles templates (expected 2: README.md, platforms/README.md)"; fi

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
for f in examples/INDEX.md examples/profiles/profile-EXAMPLE.md examples/platforms/presence-EXAMPLE-upwork.md examples/platforms/operating-guide-EXAMPLE-upwork.md examples/platforms/listing-EXAMPLE-fiverr.md examples/platforms/research-EXAMPLE-fiverr.md examples/platforms/setup-score-EXAMPLE-upwork.md examples/opportunities/opp-EXAMPLE-brief.md examples/opportunities/opp-EXAMPLE-fit.md examples/opportunities/opp-EXAMPLE-offer.md examples/opportunities/opp-EXAMPLE-inbound.md examples/opportunities/opp-EXAMPLE-listing-change.md; do
  if [[ -f "$f" ]]; then ok "$f exists"; else die "missing example: $f"; fi
done

# 15. Ledger work templates carry exactly one '## Next action'
for f in templates/work/gates.md.template templates/work/context/HANDOFF.md.template templates/work/plans/NEXT.md.template templates/work/plans/UNKNOWNS.md.template templates/work/opportunities/tracker.md.template templates/work/reference/PLATFORM_NOTES.md.template templates/work/reference/OFFER_PATTERNS.md.template templates/work/research/research_index.md.template templates/work/reports/README.md.template templates/profiles/README.md.template templates/profiles/platforms/README.md.template; do
  if [[ ! -f "$f" ]]; then die "missing work template: $f"; continue; fi
  n="$(grep -c '^## Next action' "$f" || true)"
  if [[ "$n" == "1" ]]; then ok "$f has exactly one Next action"; else die "$f has $n '## Next action' headings (expected 1)"; fi
done

# 16. Profiles live at the project root: no live reference to the legacy
#     .work.bidder/profiles or .work.bidder/platforms layout (lines that talk
#     about the legacy layout or migration are allowed).
for f in .cursorrules README.md START_HERE.md CONVENTIONS.md templates/cursorrules.bidder.template templates/bootstrap.sh \
         $(find skills standards templates/work templates/profiles -type f | sort); do
  hits="$(grep -nE '\.work\.bidder/(profiles|platforms)' "$f" | grep -viE 'legacy|migrat' || true)"
  if [[ -n "$hits" ]]; then die "legacy profile path in $f: ${hits%%$'\n'*}"; fi
done
ok "no legacy .work.bidder/profiles or .work.bidder/platforms references"

# 17. Platform profile contract: the presence skill and the standard name every file
for file in PLATFORM_PROFILE.md profile-copy.md listings.md setup-checklist.md operating-guide.md claims-map.md; do
  for f in skills/bidder-presence/skill.md standards/20261220-PLATFORM-PROFILE-STANDARD.md; do
    id="$(basename "$(dirname "$f")")"; [[ "$f" == standards/* ]] && id="platform profile standard"
    if grep -qF "$file" "$f"; then ok "$id names $file"; else die "$id missing platform profile file: $file"; fi
  done
done
for mode in '### plan' '### write' '### research' '### setup' '### sync' '### review' '### live' '### status'; do
  if grep -qF "$mode" skills/bidder-presence/skill.md; then ok "bidder-presence has mode: ${mode#\#\#\# }"; else die "bidder-presence missing mode: ${mode#\#\#\# }"; fi
done

# 18. Core profiles carry a Kind (personal | business)
if grep -qF 'Kind:   personal | business' standards/20261220-PROFILE-STANDARD.md; then ok "profile standard defines Kind"; else die "profile standard missing Kind header"; fi
if grep -qF '| Kind |' templates/profiles/README.md.template; then ok "core profile index has a Kind column"; else die "templates/profiles/README.md.template missing Kind column"; fi
for mode in '### create' '### migrate' '### audit'; do
  if grep -qF "$mode" skills/bidder-profile/skill.md; then ok "bidder-profile has mode: ${mode#\#\#\# }"; else die "bidder-profile missing mode: ${mode#\#\#\# }"; fi
done

# 19. Platform expertise freshness: every dossier is dated; warn past 90 days
age_days() {
  local s
  s="$(date -d "$1" +%s 2>/dev/null || date -j -f %Y-%m-%d "$1" +%s 2>/dev/null)" || return 1
  echo $(( ( $(date +%s) - s ) / 86400 ))
}
for slug in "${platforms[@]}"; do
  f="concepts/platform-adaptation/platforms/$slug.md"
  [[ -f "$f" ]] || continue
  d="$(sed -n 's/^\*\*Last verified:\*\* \([0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\}\).*/\1/p' "$f" | head -n1)"
  if [[ -z "$d" ]]; then die "$slug.md missing **Last verified:** date"; continue; fi
  if age="$(age_days "$d")"; then
    if [[ "$age" -gt 90 ]]; then printf '  warn: %s dossier last verified %s (%s days ago) — re-check its dated facts\n' "$slug" "$d" "$age"
    else ok "$slug dossier verified $d ($age days ago)"; fi
  else
    die "$slug.md has an unreadable Last verified date: $d"
  fi
done

# 20. Goal 1 contract: setup score, guided setup, listing standard, market research
for needle in '## Setup score (binding)' '## Guided setup' '## Listing standard (binding)' '## Market research' '| D1 |' '| D8 |' '| L1 |' '| L10 |' 'Honesty cap'; do
  if grep -qF -- "$needle" standards/20261220-PLATFORM-PROFILE-STANDARD.md; then ok "platform profile standard has: $needle"; else die "platform profile standard missing: $needle"; fi
done
for needle in 'Setup score' 'research/' 'S<n>'; do
  if grep -qF -- "$needle" skills/bidder-presence/skill.md; then ok "bidder-presence has: $needle"; else die "bidder-presence missing: $needle"; fi
done

# 21. Goal 2 contract: price position, offer score, pattern library
for needle in '### Price position (binding)' '## Offer score (binding)' '## Pattern library' '| O1 |' '| O8 |' 'Honesty cap'; do
  if grep -qF -- "$needle" standards/20261220-OFFER-STANDARD.md; then ok "offer standard has: $needle"; else die "offer standard missing: $needle"; fi
done
for needle in 'Price position' 'Offer score' 'Patterns used' 'OFFER_PATTERNS.md'; do
  if grep -qF -- "$needle" skills/bidder-offer/skill.md; then ok "bidder-offer has: $needle"; else die "bidder-offer missing: $needle"; fi
done
if grep -qF 'OFFER_PATTERNS' skills/bidder-review/skill.md; then ok "bidder-review proposes pattern-library entries"; else die "bidder-review missing pattern library (OFFER_PATTERNS)"; fi
if grep -qF 'reference/OFFER_PATTERNS.md.template' templates/bootstrap.sh; then ok "bootstrap scaffolds reference/OFFER_PATTERNS.md"; else die "bootstrap.sh does not scaffold reference/OFFER_PATTERNS.md"; fi

# 22. Scenario fixtures: inputs, command, expected properties, must-not; both goals covered
n_setup=0; n_offer=0
for f in examples/scenarios/*.md; do
  [[ "$(basename "$f")" == README.md ]] && continue
  case "$(basename "$f")" in setup-*) n_setup=$((n_setup + 1)) ;; offer-*) n_offer=$((n_offer + 1)) ;; esac
  for sec in '## Inputs' '## Command' '## Expected properties' '## Must not'; do
    grep -qF "$sec" "$f" || die "$(basename "$f") missing section: $sec"
  done
done
if [[ "$n_setup" -ge 3 && "$n_offer" -ge 3 ]]; then ok "scenario fixtures: $n_setup setup, $n_offer offer"; else die "scenario fixtures: need >=3 setup and >=3 offer (have $n_setup, $n_offer)"; fi

# 23. Opportunity records: one format, used by every pipeline skill; no old single-offer path
rec=concepts/opportunity-records/README.md
for needle in 'bidder:record opportunity v1' 'bidder:record offer v1' '**Stage:**' '**Board:**' '**Status:**' '**Updated by:**' 'bidder:begin notes' 'bidder:end notes'; do
  if grep -qF -- "$needle" "$rec" 2>/dev/null; then ok "record format has: $needle"; else die "record format missing: $needle"; fi
done
for id in bidder-intake bidder-match bidder-offer bidder-pipeline bidder-review; do
  if grep -qF 'opportunity-records' "skills/$id/skill.md"; then ok "$id follows opportunity-records"; else die "$id does not reference opportunity-records"; fi
done
hits="$(grep -rnE '(`|<opp-id>/)offer/' skills standards templates concepts CONVENTIONS.md START_HERE.md README.md | grep -v '^concepts/opportunity-records/' || true)"
if [[ -n "$hits" ]]; then die "old single-offer path: ${hits%%$'\n'*}"; else ok "no old single-offer paths"; fi

# 24. Bidder MCP: server and registration work, the contract names every tool, and the skills use it
if out="$(PYTHONDONTWRITEBYTECODE=1 python3 mcp/test_bidder_mcp.py 2>&1)"; then ok "Bidder MCP tests"; else printf '%s\n' "$out" | tail -n 20; die "Bidder MCP tests failed"; fi
for id in bidder-session bidder-intake bidder-match bidder-offer bidder-pipeline bidder-review; do
  if grep -qF 'Call `bidder_status`' "skills/$id/skill.md"; then ok "$id starts with bidder_status"; else die "$id does not start with bidder_status"; fi
done
hits="$(grep -rnE 'bidder-data`? ?(check|list|sync|context|show|restore)' skills standards templates concepts CONVENTIONS.md START_HERE.md README.md || true)"
if [[ -n "$hits" ]]; then die "old terminal bridge in ${hits%%$'\n'*}"; else ok "no old terminal bridge"; fi
if grep -qF 'scripts/mcp-register.py' skills/bidder-deploy-basic/skill.md; then ok "bidder-deploy-basic registers the Bidder MCP"; else die "bidder-deploy-basic does not register the Bidder MCP"; fi

if [[ "$errors" -gt 0 ]]; then
  echo "RESULT: FAIL ($errors error(s))"
  exit 1
fi
echo "RESULT: PASS"
