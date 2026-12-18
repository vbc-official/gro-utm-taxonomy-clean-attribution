#!/usr/bin/env python3
"""Python runner and input validator for gro-utm-taxonomy-clean-attribution."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "340",
  "slug": "gro-utm-taxonomy-clean-attribution",
  "title": "Strict UTM Naming Conventions and Cross-Channel Attribution Hygiene",
  "description": "Establishes a strict, lowercase UTM naming taxonomy and automated QA governance to eliminate 'Direct / (none)' pollution and broken cross-channel attribution.",
  "category": "Growth, Paid Ads & CRO",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Active Marketing Channels",
      "detail": "Complete list of paid ads, email/SMS, social, affiliates, influencers, QR codes, and PR placements."
    },
    {
      "field": "Analytics & Attribution Tools",
      "detail": "GA4 channel groupings, CRM hidden form fields, or third-party attribution tool."
    },
    {
      "field": "Current Messy UTM Export",
      "detail": "Last 90 days of utm_source, utm_medium, and utm_campaign values from analytics."
    },
    {
      "field": "Redirect & Shortener Inventory",
      "detail": "List of link shorteners, vanity URLs, and 301/302 redirect rules that might strip query parameters."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Audit Current UTM Fragmentation",
      "actions": [
        "Export all source/medium combinations from the past 90 days and highlight case mismatches, typos, and 'Unassigned' sessions.",
        "Check for internal links containing `utm_` tags and flag them for immediate removal."
      ]
    },
    {
      "stepTitle": "Define Canonical Source and Medium Standards",
      "actions": [
        "Lock `utm_medium` to GA4-compatible standards (cpc, paid_social, email, sms, affiliate, influencer, organic_social, qr).",
        "Lock `utm_source` to lowercase platform identifiers (google, meta, tiktok, linkedin, klaviyo, youtube)."
      ]
    },
    {
      "stepTitle": "Standardize Campaign, Content, and Term Templates",
      "actions": [
        "Define structured `utm_campaign` syntax: `{geo}_{funnel}_{objective}_{offer}_{yyyymm}` (e.g., `us_prospecting_conv_bfcm_202611`).",
        "Map dynamic ad platform macros (`{{campaign.name}}`, `{{adset.name}}`, `{{ad.name}}` on Meta; ValueTrack `{campaignid}`, `{keyword}` on Google)."
      ]
    },
    {
      "stepTitle": "Deploy Self-Validating Link Builder & CRM Capture",
      "actions": [
        "Provide a locked dropdown UTM builder sheet or tool that blocks spaces, uppercase letters, and unapproved mediums.",
        "Verify first-touch and last-touch UTM parameters persist into hidden CRM lead/checkout fields."
      ]
    },
    {
      "stepTitle": "Set Up Redirect Preservation and Monthly Audits",
      "actions": [
        "Test 301/302 redirects and link shorteners to confirm query strings are preserved end-to-end.",
        "Schedule a monthly 15-minute audit of GA4 'Unassigned' traffic to catch rogue links early."
      ]
    }
  ],
  "rules": [
    "Formatting Law: Lowercase only (`a-z`, `0-9`, `_`, `-`); never use spaces, `&`, `?`, or `#` inside parameter values.",
    "Internal Link Law: Zero UTMs on internal navigation, banners, or blog links.",
    "Use `utm_id` (Campaign ID) alongside `utm_campaign` for reliable cost-data joins in GA4."
  ],
  "pitfalls": [
    "Tagging internal homepage hero banners with `utm_campaign=hero_promo`, wiping out the user's original Google/Meta attribution.",
    "Allowing `utm_medium=paid` in one campaign and `utm_medium=cpc` in another, splitting GA4 Paid Search reporting.",
    "Using dynamic `{{campaign.name}}` macros without locking campaign naming conventions, resulting in messy spaces and special characters."
  ],
  "checklist": [
    "Canonical UTM taxonomy specification table (source, medium, campaign, content, term).",
    "Platform-specific dynamic URL parameter strings for Meta, Google, TikTok, and LinkedIn.",
    "Validated dropdown UTM link-builder template.",
    "Internal-link UTM scan and redirect preservation test log."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
