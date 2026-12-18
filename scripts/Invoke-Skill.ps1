<#
.SYNOPSIS
PowerShell runner for standalone skill repository gro-utm-taxonomy-clean-attribution.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/gro-utm-taxonomy-clean-attribution'
)

$ErrorActionPreference = 'Stop'
$SkillId = '340'
$SkillSlug = 'gro-utm-taxonomy-clean-attribution'
$RepoUrl = 'https://github.com/vbc-official/gro-utm-taxonomy-clean-attribution.git'

$RequiredInputs = @(
    @{ Field = 'Active Marketing Channels'; Detail = 'Complete list of paid ads, email/SMS, social, affiliates, influencers, QR codes, and PR placements.' },
    @{ Field = 'Analytics & Attribution Tools'; Detail = 'GA4 channel groupings, CRM hidden form fields, or third-party attribution tool.' },
    @{ Field = 'Current Messy UTM Export'; Detail = 'Last 90 days of utm_source, utm_medium, and utm_campaign values from analytics.' },
    @{ Field = 'Redirect & Shortener Inventory'; Detail = 'List of link shorteners, vanity URLs, and 301/302 redirect rules that might strip query parameters.' }
)
$Checklist = @(
    'Canonical UTM taxonomy specification table (source, medium, campaign, content, term).',
    'Platform-specific dynamic URL parameter strings for Meta, Google, TikTok, and LinkedIn.',
    'Validated dropdown UTM link-builder template.',
    'Internal-link UTM scan and redirect preservation test log.'
)

$WorkflowSteps = @(
    @{ Step = 'Audit Current UTM Fragmentation'; Actions = @('Export all source/medium combinations from the past 90 days and highlight case mismatches, typos, and ''Unassigned'' sessions.', 'Check for internal links containing `utm_` tags and flag them for immediate removal.') },
    @{ Step = 'Define Canonical Source and Medium Standards'; Actions = @('Lock `utm_medium` to GA4-compatible standards (cpc, paid_social, email, sms, affiliate, influencer, organic_social, qr).', 'Lock `utm_source` to lowercase platform identifiers (google, meta, tiktok, linkedin, klaviyo, youtube).') },
    @{ Step = 'Standardize Campaign, Content, and Term Templates'; Actions = @('Define structured `utm_campaign` syntax: `{geo}_{funnel}_{objective}_{offer}_{yyyymm}` (e.g., `us_prospecting_conv_bfcm_202611`).', 'Map dynamic ad platform macros (`{{campaign.name}}`, `{{adset.name}}`, `{{ad.name}}` on Meta; ValueTrack `{campaignid}`, `{keyword}` on Google).') },
    @{ Step = 'Deploy Self-Validating Link Builder & CRM Capture'; Actions = @('Provide a locked dropdown UTM builder sheet or tool that blocks spaces, uppercase letters, and unapproved mediums.', 'Verify first-touch and last-touch UTM parameters persist into hidden CRM lead/checkout fields.') },
    @{ Step = 'Set Up Redirect Preservation and Monthly Audits'; Actions = @('Test 301/302 redirects and link shorteners to confirm query strings are preserved end-to-end.', 'Schedule a monthly 15-minute audit of GA4 ''Unassigned'' traffic to catch rogue links early.') }
)
$Rules = @(
    'Formatting Law: Lowercase only (`a-z`, `0-9`, `_`, `-`); never use spaces, `&`, `?`, or `#` inside parameter values.',
    'Internal Link Law: Zero UTMs on internal navigation, banners, or blog links.',
    'Use `utm_id` (Campaign ID) alongside `utm_campaign` for reliable cost-data joins in GA4.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Strict UTM Naming Conventions and Cross-Channel Attribution Hygiene'
            Category = 'Growth, Paid Ads & CRO'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
