---
name: gro-utm-taxonomy-clean-attribution
description: >-
  Use when: Analytics reports show fragmented sources like 'Facebook', 'facebook.com', 'fb', and 'paid_social' for the same channel. Establishes a strict, lowercase UTM naming taxonomy and automated QA governance to eliminate 'Direct / (none)' pollution and broken cross-channel attribution. Produces: Canonical UTM taxonomy specification table (source, medium, campaign, content, term). | Kích hoạt khi cần: Chuẩn hóa quy ước đặt tên UTM và giữ sạch dữ liệu phân bổ đa kênh - Thiết lập bộ quy tắc đặt tên UTM chữ thường chặt chẽ cùng quy trình kiểm tra tự động để loại bỏ nhiễu 'Direct / (none)' và lỗi đứt gãy phân bổ đa kênh..
---

# Strict UTM Naming Conventions and Cross-Channel Attribution Hygiene (Chuẩn hóa quy ước đặt tên UTM và giữ sạch dữ liệu phân bổ đa kênh)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Growth, Paid Ads & CRO | **Repository:** `vbc-official/gro-utm-taxonomy-clean-attribution`
> **VI Summary:** Thiết lập bộ quy tắc đặt tên UTM chữ thường chặt chẽ cùng quy trình kiểm tra tự động để loại bỏ nhiễu 'Direct / (none)' và lỗi đứt gãy phân bổ đa kênh.

## 1. When to Use / Khi nào kích hoạt
- Analytics reports show fragmented sources like 'Facebook', 'facebook.com', 'fb', and 'paid_social' for the same channel.
- High 'Direct' or 'Unassigned' traffic spikes right after launching new paid, email, or influencer campaigns.
- Multiple agencies, creators, and internal marketers create tracking links independently.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Enforce strict lowercase, underscore-or-hyphen-consistent naming with zero spaces.
- Never use UTM parameters on internal website links (it overwrites the original acquisition session).
- Centralize link generation in a validated UTM builder rather than manual URL typing.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Active Marketing Channels** | Complete list of paid ads, email/SMS, social, affiliates, influencers, QR codes, and PR placements. |
| **Analytics & Attribution Tools** | GA4 channel groupings, CRM hidden form fields, or third-party attribution tool. |
| **Current Messy UTM Export** | Last 90 days of utm_source, utm_medium, and utm_campaign values from analytics. |
| **Redirect & Shortener Inventory** | List of link shorteners, vanity URLs, and 301/302 redirect rules that might strip query parameters. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Formatting Law: Lowercase only (`a-z`, `0-9`, `_`, `-`); never use spaces, `&`, `?`, or `#` inside parameter values.
- Internal Link Law: Zero UTMs on internal navigation, banners, or blog links.
- Use `utm_id` (Campaign ID) alongside `utm_campaign` for reliable cost-data joins in GA4.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Tagging internal homepage hero banners with `utm_campaign=hero_promo`, wiping out the user's original Google/Meta attribution.
- [!] Allowing `utm_medium=paid` in one campaign and `utm_medium=cpc` in another, splitting GA4 Paid Search reporting.
- [!] Using dynamic `{{campaign.name}}` macros without locking campaign naming conventions, resulting in messy spaces and special characters.

### Verification Checklist
- [ ] Canonical UTM taxonomy specification table (source, medium, campaign, content, term).
- [ ] Platform-specific dynamic URL parameter strings for Meta, Google, TikTok, and LinkedIn.
- [ ] Validated dropdown UTM link-builder template.
- [ ] Internal-link UTM scan and redirect preservation test log.
