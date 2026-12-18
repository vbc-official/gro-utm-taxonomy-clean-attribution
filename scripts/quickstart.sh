#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="340"
SKILL_SLUG="gro-utm-taxonomy-clean-attribution"
REPO_URL="https://github.com/vbc-official/gro-utm-taxonomy-clean-attribution.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Active Marketing Channels" "Complete list of paid ads, email/SMS, social, affiliates, influencers, QR codes, and PR placements."
  printf '  - %s: %s\n' "Analytics & Attribution Tools" "GA4 channel groupings, CRM hidden form fields, or third-party attribution tool."
  printf '  - %s: %s\n' "Current Messy UTM Export" "Last 90 days of utm_source, utm_medium, and utm_campaign values from analytics."
  printf '  - %s: %s\n' "Redirect & Shortener Inventory" "List of link shorteners, vanity URLs, and 301/302 redirect rules that might strip query parameters."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Canonical UTM taxonomy specification table (source, medium, campaign, content, term)."
  printf '%s\n' "2. [ ] Platform-specific dynamic URL parameter strings for Meta, Google, TikTok, and LinkedIn."
  printf '%s\n' "3. [ ] Validated dropdown UTM link-builder template."
  printf '%s\n' "4. [ ] Internal-link UTM scan and redirect preservation test log."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
