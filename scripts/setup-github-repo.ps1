# ╔══════════════════════════════════════════════════════════════════════╗
# ║  TANISH'S SETUP TOOLKIT                                              ║
# ║  The standard for every repo by Tanish Poddar · tanisheesh.in        ║
# ╚══════════════════════════════════════════════════════════════════════╝
#
# setup-github-repo.ps1
# Configures ONE GitHub repo:
#   • description, homepage URL, topics
#   • clean merge & feature settings (squash-only w/ PR title+body, auto-delete branches, wiki & projects off, immutable releases, sponsorships on)
#   • Dependabot alerts + private vulnerability reporting (disables Dependabot PRs when BOT_TOKEN is set)
#   • Secret scanning + push protection + non-provider patterns + validity checks (where supported by repo tier)
#   • Least-privilege Actions workflow token (default read, cannot approve PRs)
#   • Branch ruleset on default branch (ci required, CodeQL gate on public repos, no force-push/deletion) + release tag protection (`v*`)
#   • Standard repository labels (security, docs, tests, frontend, backend, etc.)
#   • Actions secrets & vars (MAIL_USERNAME, MAIL_PASSWORD, ALERTS_TOKEN, BOT_TOKEN, ZENODO_TOKEN, BING_WEBMASTER_API_KEY, INDEXNOW_KEY, optional AI keys)
#
# Usage:
#   .\setup-github-repo.ps1 -Repo "<repo-name>" `
#       -Description "<one-line description>" `
#       -Homepage "https://<subdomain>.tanisheesh.in" `
#       -Topics "api-monitoring","self-hosted","developer-tools","opentelemetry"

param(
    [Parameter(Mandatory)][string]$Repo,
    [Parameter(Mandatory)][string]$Description,
    [string]$Homepage = "",
    [string[]]$Topics = @(),
    [string]$Owner = "tanisheesh",
    [string]$GitHubToken = $env:GITHUB_TOKEN,
    [switch]$StrictRuleset,
    [switch]$EnableDiscussions,
    [switch]$SkipSponsorships,
    [switch]$SkipRepoSettings,
    [switch]$SkipSecurity,
    [switch]$SkipRuleset,
    [switch]$SkipLabels,
    [switch]$SkipSecrets
)

$ErrorActionPreference = "Stop"

# ── Helpers ───────────────────────────────────────────────────────────────────

function Get-Headers {
    @{
        "Authorization"        = "Bearer $GitHubToken"
        "Accept"               = "application/vnd.github+json"
        "X-GitHub-Api-Version" = "2022-11-28"
        "Content-Type"         = "application/json"
    }
}

function Get-ApiErrorMessage($errRecord) {
    $detail = $errRecord.ErrorDetails.Message
    if ($detail) {
        try {
            $parsed = $detail | ConvertFrom-Json -ErrorAction Stop
            if ($parsed.message) { return $parsed.message }
        } catch {}
        return $detail
    }
    return $errRecord.Exception.Message
}

function Set-SecretStdin([string]$name, [string]$value, [string]$targetRepo) {
    $psi = [System.Diagnostics.ProcessStartInfo]::new()
    $psi.FileName = "gh"
    $psi.Arguments = "secret set $name -R `"$targetRepo`""
    $psi.RedirectStandardInput = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.UseShellExecute = $false
    $psi.Environment["GH_TOKEN"] = $GitHubToken

    $proc = [System.Diagnostics.Process]::Start($psi)
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($value)
    $proc.StandardInput.BaseStream.Write($bytes, 0, $bytes.Length)
    $proc.StandardInput.Close()
    $proc.WaitForExit()
    return $proc.ExitCode
}

# ── Repo Actions ──────────────────────────────────────────────────────────────

function Update-RepoMeta($repoName, $homepageUrl, $desc) {
    $uri = "https://api.github.com/repos/$Owner/$([uri]::EscapeDataString($repoName))"
    $body = @{ description = $desc }
    if ($homepageUrl -ne "") { $body.homepage = $homepageUrl }

    if (-not $SkipRepoSettings) {
        $body.allow_squash_merge = $true
        $body.squash_merge_commit_title = "PR_TITLE"
        $body.squash_merge_commit_message = "PR_BODY"
        $body.allow_merge_commit = $false
        $body.allow_rebase_merge = $false
        $body.delete_branch_on_merge = $true
        $body.allow_auto_merge = $true
        $body.allow_update_branch = $true
        $body.has_wiki = $false
        $body.has_projects = $false
        $body.has_discussions = [bool]$EnableDiscussions
    }

    $repoInfo = $null
    try {
        $repoInfo = Invoke-RestMethod -Method PATCH -Uri $uri -Headers (Get-Headers) -Body ($body | ConvertTo-Json -Depth 5)
        if ($SkipRepoSettings) {
            Write-Host "    [Meta]     Description + homepage set" -ForegroundColor Green
        } else {
            $discLabel = if ($EnableDiscussions) { "discussions on" } else { "wiki/projects off" }
            Write-Host "    [Meta]     Description, homepage + merge settings updated ($discLabel)" -ForegroundColor Green
        }
    } catch {
        Write-Host "    [Meta]     ERROR: $(Get-ApiErrorMessage $_)" -ForegroundColor Red
    }

    if (-not $SkipRepoSettings) {
        try {
            Invoke-RestMethod -Method PUT -Uri "$uri/immutable-releases" -Headers (Get-Headers) | Out-Null
            Write-Host "    [Releases] Immutable releases enabled" -ForegroundColor Green
        } catch {
            Write-Host "    [Releases] Immutable releases skipped: $(Get-ApiErrorMessage $_)" -ForegroundColor Yellow
        }

        if (-not $SkipSponsorships -and $repoInfo -and $repoInfo.private -eq $false -and $repoInfo.node_id) {
            try {
                $gqlBody = @{
                    query     = 'mutation($id: ID!) { updateRepository(input: { repositoryId: $id, hasSponsorshipsEnabled: true }) { repository { name } } }'
                    variables = @{ id = $repoInfo.node_id }
                } | ConvertTo-Json -Depth 5
                Invoke-RestMethod -Method POST -Uri "https://api.github.com/graphql" -Headers (Get-Headers) -Body $gqlBody | Out-Null
                Write-Host "    [Meta]     Sponsorships enabled" -ForegroundColor Green
            } catch {
                Write-Host "    [Meta]     Sponsorships toggle skipped: $(Get-ApiErrorMessage $_)" -ForegroundColor Yellow
            }
        }
    }
}

function Update-RepoTopics($repoName, $topicList) {
    $genericTags = @(
        "nextjs", "next", "react", "reactjs", "typescript", "javascript", "js", "ts",
        "tailwindcss", "tailwind", "html", "css", "nodejs", "node", "python",
        "frontend", "backend", "fullstack", "web-app", "webapp", "website", "portfolio", "project", "app", "ai"
    )
    $cleanTopics = @($topicList | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ } | Select-Object -Unique)
    if ($cleanTopics.Count -gt 20) {
        Write-Host "    [Topics]   WARN: GitHub allows max 20 topics; truncating from $($cleanTopics.Count) to 20" -ForegroundColor Yellow
        $cleanTopics = @($cleanTopics | Select-Object -First 20)
    }
    foreach ($t in $cleanTopics) {
        if ($t -in $genericTags) {
            Write-Host "    [Topics]   WARN: Generic tag '$t' has low discovery value — prefer problem/use-case/curated topics" -ForegroundColor Yellow
        }
    }

    $uri = "https://api.github.com/repos/$Owner/$([uri]::EscapeDataString($repoName))/topics"
    $body = @{ names = @($cleanTopics) } | ConvertTo-Json
    try {
        Invoke-RestMethod -Method PUT -Uri $uri -Headers (Get-Headers) -Body $body | Out-Null
        Write-Host "    [Topics]   $($cleanTopics -join ', ')" -ForegroundColor Green
    } catch {
        Write-Host "    [Topics]   ERROR: $(Get-ApiErrorMessage $_)" -ForegroundColor Red
    }
}

function Enable-RepoSecurity($repoName) {
    $base = "https://api.github.com/repos/$Owner/$([uri]::EscapeDataString($repoName))"
    $hasBotToken = [bool][Environment]::GetEnvironmentVariable("BOT_TOKEN")
    $features = [ordered]@{
        "vulnerability-alerts"            = "Dependabot alerts"
        "private-vulnerability-reporting" = "Private vulnerability reporting"
    }
    if (-not $hasBotToken) {
        $features["automated-security-fixes"] = "Dependabot security updates"
    }
    foreach ($path in $features.Keys) {
        try {
            Invoke-RestMethod -Method PUT -Uri "$base/$path" -Headers (Get-Headers) | Out-Null
            Write-Host "    [Security] $($features[$path]) enabled" -ForegroundColor Green
        } catch {
            Write-Host "    [Security] $($features[$path]) ERROR: $(Get-ApiErrorMessage $_)" -ForegroundColor Red
        }
    }
    if ($hasBotToken) {
        try {
            Invoke-RestMethod -Method DELETE -Uri "$base/automated-security-fixes" -Headers (Get-Headers) | Out-Null
            Write-Host "    [Security] Built-in Dependabot PRs disabled (Renovate custom bot handles updates)" -ForegroundColor Green
        } catch {}
    }

    # Secret scanning + push protection + non-provider patterns + validity checks (fallback cascade by repo tier)
    $secPayloads = @(
        @{
            Label = "Secret scanning + push protection + non-provider patterns + validity checks + AI detection"
            Body  = @{
                security_and_analysis = @{
                    secret_scanning                      = @{ status = "enabled" }
                    secret_scanning_push_protection      = @{ status = "enabled" }
                    secret_scanning_non_provider_patterns = @{ status = "enabled" }
                    secret_scanning_validity_checks      = @{ status = "enabled" }
                    secret_scanning_ai_detection         = @{ status = "enabled" }
                }
            }
        },
        @{
            Label = "Secret scanning + push protection + non-provider patterns + validity checks"
            Body  = @{
                security_and_analysis = @{
                    secret_scanning                      = @{ status = "enabled" }
                    secret_scanning_push_protection      = @{ status = "enabled" }
                    secret_scanning_non_provider_patterns = @{ status = "enabled" }
                    secret_scanning_validity_checks      = @{ status = "enabled" }
                }
            }
        },
        @{
            Label = "Secret scanning + push protection + non-provider patterns"
            Body  = @{
                security_and_analysis = @{
                    secret_scanning                      = @{ status = "enabled" }
                    secret_scanning_push_protection      = @{ status = "enabled" }
                    secret_scanning_non_provider_patterns = @{ status = "enabled" }
                }
            }
        },
        @{
            Label = "Secret scanning + push protection + AI detection"
            Body  = @{
                security_and_analysis = @{
                    secret_scanning                 = @{ status = "enabled" }
                    secret_scanning_push_protection = @{ status = "enabled" }
                    secret_scanning_ai_detection    = @{ status = "enabled" }
                }
            }
        },
        @{
            Label = "Secret scanning + push protection"
            Body  = @{
                security_and_analysis = @{
                    secret_scanning                 = @{ status = "enabled" }
                    secret_scanning_push_protection = @{ status = "enabled" }
                }
            }
        }
    )

    $secApplied = $false
    foreach ($attempt in $secPayloads) {
        try {
            Invoke-RestMethod -Method PATCH -Uri $base -Headers (Get-Headers) -Body ($attempt.Body | ConvertTo-Json -Depth 6) | Out-Null
            Write-Host "    [Security] $($attempt.Label) enabled" -ForegroundColor Green
            $secApplied = $true
            break
        } catch {}
    }
    if (-not $secApplied) {
        Write-Host "    [Security] Secret scanning not available for this repo tier (skipped)" -ForegroundColor Yellow
    }
}

function Sync-ActionsPermissions($repoName) {
    $uri = "https://api.github.com/repos/$Owner/$([uri]::EscapeDataString($repoName))/actions/permissions/workflow"
    $body = @{
        default_workflow_permissions     = "read"
        can_approve_pull_request_reviews = $false
    } | ConvertTo-Json
    try {
        Invoke-RestMethod -Method PUT -Uri $uri -Headers (Get-Headers) -Body $body | Out-Null
        Write-Host "    [Actions]  Default GITHUB_TOKEN set to read-only (PR approvals disabled)" -ForegroundColor Green
    } catch {
        Write-Host "    [Actions]  Workflow permissions skipped: $(Get-ApiErrorMessage $_)" -ForegroundColor Yellow
    }
}

function Sync-RepoRuleset($repoName) {
    $repoUri = "https://api.github.com/repos/$Owner/$([uri]::EscapeDataString($repoName))"
    $base = "$repoUri/rulesets"
    $rulesetName = "Protect main"
    $tagRulesetName = "Protect release tags"

    $allowCodeScanningRule = $false
    try {
        $rInfo = Invoke-RestMethod -Method GET -Uri $repoUri -Headers (Get-Headers)
        $ghasOn = ($rInfo.security_and_analysis.advanced_security.status -eq "enabled") -or
                  ($rInfo.security_and_analysis.code_security.status -eq "enabled")
        if ($rInfo.private -eq $false -or $ghasOn) {
            try {
                Invoke-RestMethod -Method GET -Uri "$repoUri/contents/.github/workflows/codeql.yml" -Headers (Get-Headers) | Out-Null
                $allowCodeScanningRule = $true
            } catch {}
        }
    } catch {}

    $bypassActors = @()
    if (-not $StrictRuleset) {
        # RepositoryRole actor_id 5 = Repository Admin
        $bypassActors = @(
            @{
                actor_id    = 5
                actor_type  = "RepositoryRole"
                bypass_mode = "always"
            }
        )
    }

    $baseRules = @(
        @{ type = "deletion" },
        @{ type = "non_fast_forward" },
        @{ type = "required_linear_history" },
        @{
            type       = "pull_request"
            parameters = @{
                allowed_merge_methods            = @("squash")
                dismiss_stale_reviews_on_push    = $true
                require_code_owner_review        = $false
                require_last_push_approval       = $false
                required_approving_review_count  = 0
                required_review_thread_resolution = $false
            }
        },
        @{
            type       = "required_status_checks"
            parameters = @{
                do_not_enforce_on_create             = $false
                strict_required_status_checks_policy = $false
                required_status_checks               = @(
                    @{ context = "ci" }
                )
            }
        }
    )

    $codeScanningRule = @{
        type       = "code_scanning"
        parameters = @{
            code_scanning_tools = @(
                @{
                    alerts_threshold          = "errors"
                    security_alerts_threshold = "high_or_higher"
                    tool                      = "CodeQL"
                }
            )
        }
    }

    $payloadBase = @{
        name          = $rulesetName
        target        = "branch"
        enforcement   = "active"
        bypass_actors = $bypassActors
        conditions    = @{
            ref_name = @{
                include = @("~DEFAULT_BRANCH")
                exclude = @()
            }
        }
        rules         = $baseRules
    }

    $tagPayload = @{
        name          = $tagRulesetName
        target        = "tag"
        enforcement   = "active"
        bypass_actors = $bypassActors
        conditions    = @{
            ref_name = @{
                include = @("refs/tags/v*")
                exclude = @()
            }
        }
        rules         = @(
            @{ type = "deletion" },
            @{ type = "update" }
        )
    }

    try {
        $rawRulesets = Invoke-RestMethod -Method GET -Uri "${base}?targets=branch,tag" -Headers (Get-Headers)
        $existing = @() + $rawRulesets
        $match = $existing | Where-Object { $_.name -eq $rulesetName -and $_.target -eq "branch" } | Select-Object -First 1

        $appliedBranch = $false
        $attempts = @()
        if ($allowCodeScanningRule) {
            $withScan = $payloadBase.Clone()
            $withScan.rules = $baseRules + @($codeScanningRule)
            $attempts += @{ Payload = $withScan; Desc = "CI + CodeQL high/critical required, squash-only, no force-push" }
        }
        $attempts += @{ Payload = $payloadBase; Desc = "CI required, squash-only, no force-push" }

        foreach ($att in $attempts) {
            try {
                $json = $att.Payload | ConvertTo-Json -Depth 10
                if ($match) {
                    Invoke-RestMethod -Method PUT -Uri "$base/$($match.id)" -Headers (Get-Headers) -Body $json | Out-Null
                    Write-Host "    [Ruleset]  Updated '$rulesetName' ($($att.Desc))" -ForegroundColor Green
                } else {
                    Invoke-RestMethod -Method POST -Uri $base -Headers (Get-Headers) -Body $json | Out-Null
                    Write-Host "    [Ruleset]  Created '$rulesetName' ($($att.Desc))" -ForegroundColor Green
                }
                $appliedBranch = $true
                break
            } catch {}
        }
        if (-not $appliedBranch) {
            Write-Host "    [Ruleset]  WARN: Could not sync '$rulesetName'" -ForegroundColor Yellow
        }

        $tagMatch = $existing | Where-Object { $_.name -eq $tagRulesetName -and $_.target -eq "tag" } | Select-Object -First 1
        $tagJson = $tagPayload | ConvertTo-Json -Depth 10
        try {
            if ($tagMatch) {
                Invoke-RestMethod -Method PUT -Uri "$base/$($tagMatch.id)" -Headers (Get-Headers) -Body $tagJson | Out-Null
                Write-Host "    [Ruleset]  Updated '$tagRulesetName' (protects v* tags from delete/update)" -ForegroundColor Green
            } else {
                Invoke-RestMethod -Method POST -Uri $base -Headers (Get-Headers) -Body $tagJson | Out-Null
                Write-Host "    [Ruleset]  Created '$tagRulesetName' (protects v* tags from delete/update)" -ForegroundColor Green
            }
        } catch {
            Write-Host "    [Ruleset]  Tag ruleset skipped: $(Get-ApiErrorMessage $_)" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "    [Ruleset]  Skipped/WARN: $(Get-ApiErrorMessage $_)" -ForegroundColor Yellow
    }
}

function Sync-RepoLabels($repoName) {
    $base = "https://api.github.com/repos/$Owner/$([uri]::EscapeDataString($repoName))/labels"
    $labels = @(
        @{ name = "bug";          color = "D73A4A"; description = "Something isn't working" },
        @{ name = "enhancement";  color = "A2EEEF"; description = "New feature or improvement" },
        @{ name = "security";     color = "B60205"; description = "Security fix or hardening" },
        @{ name = "needs-review"; color = "D93F0B"; description = "Needs manual review" },
        @{ name = "dependencies"; color = "0366D6"; description = "Pull requests that update a dependency file" },
        @{ name = "major";        color = "E11D48"; description = "Major version dependency update" },
        @{ name = "docs";         color = "0075CA"; description = "Documentation updates" },
        @{ name = "tests";        color = "0E8A16"; description = "Unit, integration, or E2E tests" },
        @{ name = "ci";           color = "EDEDED"; description = "GitHub Actions or CI changes" },
        @{ name = "frontend";     color = "FBCA04"; description = "UI components and client code" },
        @{ name = "backend";      color = "5319E7"; description = "APIs, database, and server logic" }
    )

    $createdOrUpdated = 0
    foreach ($lbl in $labels) {
        $body = $lbl | ConvertTo-Json
        try {
            Invoke-RestMethod -Method POST -Uri $base -Headers (Get-Headers) -Body $body | Out-Null
            $createdOrUpdated++
        } catch {
            $status = $_.Exception.Response.StatusCode.value__
            if ($status -eq 422) {
                try {
                    Invoke-RestMethod -Method PATCH -Uri "$base/$([uri]::EscapeDataString($lbl.name))" -Headers (Get-Headers) -Body $body | Out-Null
                    $createdOrUpdated++
                } catch {}
            }
        }
    }
    Write-Host "    [Labels]   Synced $createdOrUpdated standard labels" -ForegroundColor Green
}

function Set-RepoSecrets($repoName) {
    if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
        Write-Host "    [Secrets]  Skipped: GitHub CLI (gh) not installed" -ForegroundColor Yellow
        return
    }

    $secretNames = @(
        "MAIL_USERNAME",
        "MAIL_PASSWORD",
        "ALERTS_TOKEN",
        "ZENODO_TOKEN",
        "BING_WEBMASTER_API_KEY",
        "GEMINI_API_KEY",
        "ANTHROPIC_API_KEY",
        "OPENAI_API_KEY"
    )
    $optionalSecrets = @(
        "ZENODO_TOKEN",
        "BING_WEBMASTER_API_KEY",
        "GEMINI_API_KEY",
        "ANTHROPIC_API_KEY",
        "OPENAI_API_KEY"
    )

    foreach ($name in $secretNames) {
        $value = [Environment]::GetEnvironmentVariable($name)
        if (-not $value) {
            if ($name -notin $optionalSecrets) {
                Write-Host "    [Secrets]  $name not in env, skipped" -ForegroundColor Yellow
            }
            continue
        }
        $code = Set-SecretStdin -name $name -value $value -targetRepo "$Owner/$repoName"
        if ($code -eq 0) {
            Write-Host "    [Secrets]  $name set" -ForegroundColor Green
        } else {
            Write-Host "    [Secrets]  $name ERROR (gh exit $code)" -ForegroundColor Red
        }
    }

    $indexNowKey = [Environment]::GetEnvironmentVariable("INDEXNOW_KEY")
    if ($indexNowKey) {
        $env:GH_TOKEN = $GitHubToken
        gh variable set INDEXNOW_KEY -b $indexNowKey -R "$Owner/$repoName" 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "    [Vars]     INDEXNOW_KEY set" -ForegroundColor Green
        }
    }

    $mailUser = [Environment]::GetEnvironmentVariable("MAIL_USERNAME")
    $reportEmail = [Environment]::GetEnvironmentVariable("REPORT_EMAIL")
    if (-not $reportEmail -and $mailUser) {
        $reportEmail = if ($Owner -eq "tanisheesh") { "hi@tanisheesh.in" } else { $mailUser }
    }
    if ($reportEmail) {
        $env:GH_TOKEN = $GitHubToken
        gh variable set REPORT_EMAIL -b $reportEmail -R "$Owner/$repoName" 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "    [Vars]     REPORT_EMAIL set ($reportEmail)" -ForegroundColor Green
        }
    } elseif ($mailUser) {
        Write-Host "    [Vars]     REPORT_EMAIL not set; maintenance-report emails skipped until REPORT_EMAIL is set" -ForegroundColor Yellow
    }
}

function Sync-DependencyBot($repoName) {
    $botToken = [Environment]::GetEnvironmentVariable("BOT_TOKEN")
    if (-not $botToken) {
        Write-Host "    [Bot]      BOT_TOKEN not in env — Renovate workflow will skip until BOT_TOKEN is set" -ForegroundColor Yellow
        return
    }
    if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
        Write-Host "    [Bot]      Skipped: GitHub CLI (gh) not installed" -ForegroundColor Yellow
        return
    }

    $botHeaders = @{
        "Authorization"        = "Bearer $botToken"
        "Accept"               = "application/vnd.github+json"
        "X-GitHub-Api-Version" = "2022-11-28"
    }

    try {
        $botUser = Invoke-RestMethod -Method GET -Uri "https://api.github.com/user" -Headers $botHeaders
    } catch {
        Write-Host "    [Bot]      ERROR reading BOT_TOKEN identity: $(Get-ApiErrorMessage $_)" -ForegroundColor Red
        return
    }

    $botLogin = $botUser.login
    $botName = if ($botUser.name) { $botUser.name } else { $botLogin }

    $code = Set-SecretStdin -name "BOT_TOKEN" -value $botToken -targetRepo "$Owner/$repoName"
    if ($code -eq 0) {
        Write-Host "    [Secrets]  BOT_TOKEN set ($botLogin · '$botName')" -ForegroundColor Green
    } else {
        Write-Host "    [Secrets]  BOT_TOKEN ERROR (gh exit $code)" -ForegroundColor Red
    }

    $env:GH_TOKEN = $GitHubToken
    gh variable set BOT_USERNAME -b $botLogin -R "$Owner/$repoName" 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "    [Vars]     BOT_USERNAME set ($botLogin)" -ForegroundColor Green
    }

    if ($botLogin -ne $Owner) {
        $collabUri = "https://api.github.com/repos/$Owner/$([uri]::EscapeDataString($repoName))/collaborators/$([uri]::EscapeDataString($botLogin))"
        try {
            Invoke-RestMethod -Method PUT -Uri $collabUri -Headers (Get-Headers) -Body (@{ permission = "push" } | ConvertTo-Json) | Out-Null
            Write-Host "    [Bot]      Collaborator invite sent to $botLogin" -ForegroundColor Green

            $invites = Invoke-RestMethod -Method GET -Uri "https://api.github.com/user/repository_invitations" -Headers $botHeaders
            $pending = $invites | Where-Object { $_.repository.full_name -eq "$Owner/$repoName" } | Select-Object -First 1
            if ($pending) {
                Invoke-RestMethod -Method PATCH -Uri "https://api.github.com/user/repository_invitations/$($pending.id)" -Headers $botHeaders | Out-Null
                Write-Host "    [Bot]      Collaborator invite auto-accepted for $botLogin" -ForegroundColor Green
            }
        } catch {
            Write-Host "    [Bot]      Collaborator setup WARN: $(Get-ApiErrorMessage $_)" -ForegroundColor Yellow
        }
    }
}

function Sync-PrivateScanVars($repoName) {
    $uri = "https://api.github.com/repos/$Owner/$([uri]::EscapeDataString($repoName))"
    try {
        $info = Invoke-RestMethod -Method GET -Uri $uri -Headers (Get-Headers)
        if ($info.private -eq $true) {
            $ghasEnabled = ($info.security_and_analysis.advanced_security.status -eq "enabled") -or
                           ($info.security_and_analysis.code_security.status -eq "enabled")
            if ($ghasEnabled -and (Get-Command gh -ErrorAction SilentlyContinue)) {
                $env:GH_TOKEN = $GitHubToken
                gh variable set ENABLE_CODEQL -b "true" -R "$Owner/$repoName" 2>&1 | Out-Null
                gh variable set ENABLE_DEPENDENCY_REVIEW -b "true" -R "$Owner/$repoName" 2>&1 | Out-Null
                Write-Host "    [Vars]     Private repo with GHAS: ENABLE_CODEQL + ENABLE_DEPENDENCY_REVIEW set" -ForegroundColor Green
            } else {
                Write-Host "    [Security] Private repo without GHAS: CodeQL & Dependency Review workflows are unavailable and will skip" -ForegroundColor Yellow
            }
        }
    } catch {
        Write-Host "    [Security] Could not inspect repo visibility/GHAS status: $(Get-ApiErrorMessage $_)" -ForegroundColor Yellow
    }
}

function Read-RequiredSecret([string]$prompt, [string]$envName) {
    if ([Console]::IsInputRedirected) {
        throw "Missing $envName in environment (non-interactive shell cannot prompt)."
    }
    return (Read-Host $prompt)
}

# ── Main ──────────────────────────────────────────────────────────────────────

if (-not $GitHubToken) { $GitHubToken = Read-RequiredSecret "GitHub PAT (github.com/settings/tokens -> repo scope)" "GITHUB_TOKEN" }

Write-Host "`n━━━ $Owner/$Repo ━━━`n" -ForegroundColor Cyan

Update-RepoMeta $Repo $Homepage $Description
if ($Topics.Count -gt 0) { Update-RepoTopics $Repo $Topics }
if (-not $SkipSecurity)  { Enable-RepoSecurity $Repo; Sync-ActionsPermissions $Repo; Sync-PrivateScanVars $Repo }
if (-not $SkipRuleset)   { Sync-RepoRuleset $Repo }
if (-not $SkipLabels)    { Sync-RepoLabels $Repo }
if (-not $SkipSecrets)   { Set-RepoSecrets $Repo; Sync-DependencyBot $Repo }

Write-Host "`n━━━ Done ━━━" -ForegroundColor Green
Write-Host "Tanish's Setup Toolkit · tanisheesh.in · github.com/tanisheesh" -ForegroundColor DarkGray

# ──────────────────────────────────────────────────────────────────────────
#  Tanish Poddar
#  Website   https://tanisheesh.in
#  LinkedIn  https://linkedin.com/in/tanisheesh
#  GitHub    https://github.com/tanisheesh
#  Email     hi@tanisheesh.in
# ──────────────────────────────────────────────────────────────────────────
