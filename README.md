# Strict UTM Naming Conventions and Cross-Channel Attribution Hygiene (Chuẩn hóa quy ước đặt tên UTM và giữ sạch dữ liệu phân bổ đa kênh)

> **Category / Danh mục:** Growth, Paid Ads & CRO | **Repository:** `vbc-official/gro-utm-taxonomy-clean-attribution` | **License:** MIT

- **EN:** Establishes a strict, lowercase UTM naming taxonomy and automated QA governance to eliminate 'Direct / (none)' pollution and broken cross-channel attribution.
- **VI:** **Chuẩn hóa quy ước đặt tên UTM và giữ sạch dữ liệu phân bổ đa kênh** - Thiết lập bộ quy tắc đặt tên UTM chữ thường chặt chẽ cùng quy trình kiểm tra tự động để loại bỏ nhiễu 'Direct / (none)' và lỗi đứt gãy phân bổ đa kênh.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Strict UTM Naming Conventions and Cross-Channel Attribution Hygiene** (**Chuẩn hóa quy ước đặt tên UTM và giữ sạch dữ liệu phân bổ đa kênh**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Analytics reports show fragmented sources like 'Facebook', 'facebook.com', 'fb', and 'paid_social' for the same channel.
- High 'Direct' or 'Unassigned' traffic spikes right after launching new paid, email, or influencer campaigns.
- Multiple agencies, creators, and internal marketers create tracking links independently.

**Sample Prompts (EN / VI):**
- *"Use `gro-utm-taxonomy-clean-attribution` to execute Strict UTM Naming Conventions and Cross-Channel Attribution Hygiene for my current project."*
- *"Áp dụng skill `gro-utm-taxonomy-clean-attribution` (Chuẩn hóa quy ước đặt tên UTM và giữ sạch dữ liệu phân bổ đa kênh) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Strict UTM Naming Conventions and Cross-Channel Attribution Hygiene."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Enforce strict lowercase, underscore-or-hyphen-consistent naming with zero spaces.
- Never use UTM parameters on internal website links (it overwrites the original acquisition session).
- Centralize link generation in a validated UTM builder rather than manual URL typing.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Active Marketing Channels** | Complete list of paid ads, email/SMS, social, affiliates, influencers, QR codes, and PR placements. |
| **Analytics & Attribution Tools** | GA4 channel groupings, CRM hidden form fields, or third-party attribution tool. |
| **Current Messy UTM Export** | Last 90 days of utm_source, utm_medium, and utm_campaign values from analytics. |
| **Redirect & Shortener Inventory** | List of link shorteners, vanity URLs, and 301/302 redirect rules that might strip query parameters. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Active Marketing Channels": "<Complete list of paid ads, email/SMS, social, af>",
  "Analytics & Attribution Tools": "<GA4 channel groupings, CRM hidden form fields, o>",
  "Current Messy UTM Export": "<Last 90 days of utm_source, utm_medium, and utm_>",
  "Redirect & Shortener Inventory": "<List of link shorteners, vanity URLs, and 301/30>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Audit Current UTM Fragmentation
  - Export all source/medium combinations from the past 90 days and highlight case mismatches, typos, and 'Unassigned' sessions.
  - Check for internal links containing `utm_` tags and flag them for immediate removal.

### Step 2: Define Canonical Source and Medium Standards
  - Lock `utm_medium` to GA4-compatible standards (cpc, paid_social, email, sms, affiliate, influencer, organic_social, qr).
  - Lock `utm_source` to lowercase platform identifiers (google, meta, tiktok, linkedin, klaviyo, youtube).

### Step 3: Standardize Campaign, Content, and Term Templates
  - Define structured `utm_campaign` syntax: `{geo}_{funnel}_{objective}_{offer}_{yyyymm}` (e.g., `us_prospecting_conv_bfcm_202611`).
  - Map dynamic ad platform macros (`{{campaign.name}}`, `{{adset.name}}`, `{{ad.name}}` on Meta; ValueTrack `{campaignid}`, `{keyword}` on Google).

### Step 4: Deploy Self-Validating Link Builder & CRM Capture
  - Provide a locked dropdown UTM builder sheet or tool that blocks spaces, uppercase letters, and unapproved mediums.
  - Verify first-touch and last-touch UTM parameters persist into hidden CRM lead/checkout fields.

### Step 5: Set Up Redirect Preservation and Monthly Audits
  - Test 301/302 redirects and link shorteners to confirm query strings are preserved end-to-end.
  - Schedule a monthly 15-minute audit of GA4 'Unassigned' traffic to catch rogue links early.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Formatting Law: Lowercase only (`a-z`, `0-9`, `_`, `-`); never use spaces, `&`, `?`, or `#` inside parameter values.
- Internal Link Law: Zero UTMs on internal navigation, banners, or blog links.
- Use `utm_id` (Campaign ID) alongside `utm_campaign` for reliable cost-data joins in GA4.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Tagging internal homepage hero banners with `utm_campaign=hero_promo`, wiping out the user's original Google/Meta attribution.
- [!] Allowing `utm_medium=paid` in one campaign and `utm_medium=cpc` in another, splitting GA4 Paid Search reporting.
- [!] Using dynamic `{{campaign.name}}` macros without locking campaign naming conventions, resulting in messy spaces and special characters.

### Verification Checklist
- [ ] Canonical UTM taxonomy specification table (source, medium, campaign, content, term).
- [ ] Platform-specific dynamic URL parameter strings for Meta, Google, TikTok, and LinkedIn.
- [ ] Validated dropdown UTM link-builder template.
- [ ] Internal-link UTM scan and redirect preservation test log.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/gro-utm-taxonomy-clean-attribution.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\gro-utm-taxonomy-clean-attribution` (Windows) or `~/.gemini/config/plugins/gro-utm-taxonomy-clean-attribution` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/gro-utm-taxonomy-clean-attribution/` into `.agents/skills/gro-utm-taxonomy-clean-attribution` or `.claude/skills/gro-utm-taxonomy-clean-attribution`.

### Repository Layout / Cấu trúc tệp
```text
gro-utm-taxonomy-clean-attribution/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/gro-utm-taxonomy-clean-attribution/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
