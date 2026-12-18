import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
