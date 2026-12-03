# ╔══════════════════════════════════════════════════════════════════════╗
# ║  TANISH'S SETUP TOOLKIT                                              ║
# ║  The standard for every repo by Tanish Poddar · tanisheesh.in        ║
# ╚══════════════════════════════════════════════════════════════════════╝
#
# setup-search-indexing.ps1
# Automates root-domain DNS TXT verification (GoDaddy) and search engine
# indexing (IndexNow for Bing/ChatGPT Search, Bing Webmaster API, and
# Google Search Console Sitemap API).
#
# Usage:
#   1. Add a DNS TXT verification record safely (preserves existing TXT records):
#      .\setup-search-indexing.ps1 -VerifyTxt "google-site-verification=..."
#   2. Submit a live site's sitemap & ping IndexNow:
#      .\setup-search-indexing.ps1 -SiteUrl "https://myapp.tanisheesh.in"
#
# The Google Search Console step needs PowerShell 7+ (pwsh); the other steps
# also run on Windows PowerShell 5.1.

param(
    [string]$SiteUrl,
    [string]$SitemapUrl,
    [string]$VerifyTxt,
    [string]$TxtName        = "@",
    [string]$Domain         = "tanisheesh.in",
    [string]$GoDaddyKey     = $env:GODADDY_KEY,
    [string]$IndexNowKey    = $env:INDEXNOW_KEY,
    [string]$BingApiKey     = $env:BING_WEBMASTER_API_KEY,
    [string]$GscKeyFile     = $env:GSC_SERVICE_ACCOUNT_JSON
)

$ErrorActionPreference = "Stop"

function Get-HttpErrorText($errRecord) {
    if ($errRecord.ErrorDetails -and $errRecord.ErrorDetails.Message) {
        return $errRecord.ErrorDetails.Message
    }
    return $errRecord.Exception.Message
}

function Add-GoDaddyTxtRecord([string]$recordName, [string]$txtValue) {
    $gddyExe = "$env:LOCALAPPDATA\Programs\gddy\gddy.exe"
    if ($gddyExe -and (Test-Path $gddyExe)) {
        try {
            $existingOut = & $gddyExe dns list $Domain --type TXT 2>&1 | Out-String
            if ($LASTEXITCODE -eq 0 -and $existingOut -match [regex]::Escape($txtValue)) {
                Write-Host "    [GoDaddy] TXT record already present on $recordName.$Domain (via gddy)" -ForegroundColor Green
                return
            }
            $addOut = & $gddyExe dns add $Domain --type TXT --name $recordName --data $txtValue --ttl 600 2>&1 | Out-String
            if ($LASTEXITCODE -eq 0) {
                Write-Host "    [GoDaddy] Added TXT record on $recordName.$Domain (via gddy CLI)" -ForegroundColor Green
                return
            }
            Write-Host "    [GoDaddy] gddy CLI add skipped ($($addOut.Trim())); trying REST API..." -ForegroundColor Yellow
        } catch {
            Write-Host "    [GoDaddy] gddy CLI error: $($_.Exception.Message); trying REST API..." -ForegroundColor Yellow
        }
    }

    if (-not $GoDaddyKey) {
        throw "Missing GODADDY_KEY in environment (format KEY:SECRET)."
    }

    $getUri = "https://api.godaddy.com/v1/domains/$Domain/records/TXT/$recordName"
    $patchUri = "https://api.godaddy.com/v1/domains/$Domain/records"
    $lastErr = $null

    foreach ($authHeader in @("sso-key $GoDaddyKey", "Bearer $GoDaddyKey")) {
        $headers = @{ "Authorization" = $authHeader; "Content-Type" = "application/json" }
        try {
            $existing = @(Invoke-RestMethod -Method GET -Uri $getUri -Headers $headers)
            if ($existing | Where-Object { $_.data -eq $txtValue }) {
                Write-Host "    [GoDaddy] TXT record already present on $recordName.$Domain" -ForegroundColor Green
                return
            }
            $payload = ConvertTo-Json @(@{ type = "TXT"; name = $recordName; data = $txtValue; ttl = 600 }) -Compress
            Invoke-RestMethod -Method PATCH -Uri $patchUri -Headers $headers -Body $payload | Out-Null
            Write-Host "    [GoDaddy] Appended TXT record on $recordName.$Domain (existing TXT records preserved)" -ForegroundColor Green
            return
        } catch {
            $lastErr = Get-HttpErrorText $_
            if ($authHeader -notlike "Bearer*") { continue }
        }
    }
    throw "GoDaddy TXT update failed: $lastErr"
}

function ConvertTo-Base64Url([byte[]]$bytes) {
    return [Convert]::ToBase64String($bytes).TrimEnd("=").Replace("+", "-").Replace("/", "_")
}

function Get-GscAccessToken([string]$keyPath) {
    if ($PSVersionTable.PSVersion.Major -lt 7) {
        throw "Google Search Console submit needs PowerShell 7+ (RSA.ImportFromPem). Re-run this script with pwsh."
    }
    if (-not (Test-Path $keyPath)) {
        throw "GSC service account JSON file not found: $keyPath"
    }
    $sa = Get-Content $keyPath -Raw | ConvertFrom-Json
    $now = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()

    $jwtHeader = ConvertTo-Base64Url ([Text.Encoding]::UTF8.GetBytes((ConvertTo-Json @{ alg = "RS256"; typ = "JWT" } -Compress)))
    $jwtClaim = ConvertTo-Base64Url ([Text.Encoding]::UTF8.GetBytes((ConvertTo-Json @{
        iss   = $sa.client_email
        scope = "https://www.googleapis.com/auth/webmasters"
        aud   = "https://oauth2.googleapis.com/token"
        iat   = $now
        exp   = $now + 3600
    } -Compress)))

    $unsigned = "$jwtHeader.$jwtClaim"
    $rsa = [System.Security.Cryptography.RSA]::Create()
    try {
        $rsa.ImportFromPem($sa.private_key)
        $sigBytes = $rsa.SignData(
            [Text.Encoding]::UTF8.GetBytes($unsigned),
            [System.Security.Cryptography.HashAlgorithmName]::SHA256,
            [System.Security.Cryptography.RSASignaturePadding]::Pkcs1
        )
    } finally {
        $rsa.Dispose()
    }

    $assertion = "$unsigned.$(ConvertTo-Base64Url $sigBytes)"
    $tokRes = Invoke-RestMethod -Method POST -Uri "https://oauth2.googleapis.com/token" -ContentType "application/x-www-form-urlencoded" -Body @{
        grant_type = "urn:ietf:params:oauth:grant-type:jwt-bearer"
        assertion  = $assertion
    }
    return $tokRes.access_token
}

function Submit-GscSitemap([string]$rootDomain, [string]$sitemapUrlToSubmit) {
    if (-not $GscKeyFile) {
        Write-Host "    [GSC]     Skipped: GSC_SERVICE_ACCOUNT_JSON not set" -ForegroundColor Yellow
        return
    }
    try {
        $accessToken = Get-GscAccessToken $GscKeyFile
        $siteProp = [uri]::EscapeDataString("sc-domain:$rootDomain")
        $feedEnc = [uri]::EscapeDataString($sitemapUrlToSubmit)
        $uri = "https://www.googleapis.com/webmasters/v3/sites/$siteProp/sitemaps/$feedEnc"
        Invoke-RestMethod -Method PUT -Uri $uri -Headers @{ Authorization = "Bearer $accessToken" } | Out-Null
        Write-Host "    [GSC]     Submitted $sitemapUrlToSubmit under sc-domain:$rootDomain" -ForegroundColor Green
    } catch {
        Write-Host "    [GSC]     WARN: $(Get-HttpErrorText $_)" -ForegroundColor Yellow
    }
}

function Submit-BingSitemap([string]$siteOrigin, [string]$sitemapUrlToSubmit) {
    if (-not $BingApiKey) {
        Write-Host "    [Bing]    Skipped: BING_WEBMASTER_API_KEY not set" -ForegroundColor Yellow
        return
    }
    try {
        $uri = "https://ssl.bing.com/webmaster/api.svc/json/SubmitFeed?apikey=$([uri]::EscapeDataString($BingApiKey))"
        $body = ConvertTo-Json @{ siteUrl = "$siteOrigin/"; feedUrl = $sitemapUrlToSubmit } -Compress
        Invoke-RestMethod -Method POST -Uri $uri -ContentType "application/json; charset=utf-8" -Body $body | Out-Null
        Write-Host "    [Bing]    Submitted $sitemapUrlToSubmit" -ForegroundColor Green
    } catch {
        Write-Host "    [Bing]    WARN: $(Get-HttpErrorText $_)" -ForegroundColor Yellow
    }
}

function Send-IndexNowPing([string]$siteOrigin, [string]$sitemapUrlToRead) {
    if (-not $IndexNowKey) {
        Write-Host "    [IndexNow] Skipped: INDEXNOW_KEY not set" -ForegroundColor Yellow
        return
    }

    $keyLocation = "$siteOrigin/indexnow-key.txt"
    try {
        $keyResp = Invoke-WebRequest -Method GET -Uri $keyLocation -TimeoutSec 15 -UseBasicParsing
        if ($keyResp.Content.Trim() -ne $IndexNowKey.Trim()) {
            Write-Host "    [IndexNow] Skipped: $keyLocation content does not match INDEXNOW_KEY" -ForegroundColor Yellow
            return
        }
    } catch {
        Write-Host "    [IndexNow] Skipped: $keyLocation not live yet (deploy stack-templates/indexnow-route.ts first)" -ForegroundColor Yellow
        return
    }

    $urls = @("$siteOrigin/")
    try {
        $smResp = Invoke-WebRequest -Method GET -Uri $sitemapUrlToRead -TimeoutSec 15 -UseBasicParsing
        $locMatches = [regex]::Matches($smResp.Content, "<loc>([^<]+)</loc>")
        $extracted = @($locMatches | ForEach-Object { $_.Groups[1].Value.Trim() } | Select-Object -Unique)
        if ($extracted.Count -gt 0) {
            $urls = $extracted | Select-Object -First 100
        }
    } catch {}

    $uriObj = [uri]$siteOrigin
    $payload = ConvertTo-Json @{
        host        = $uriObj.Host
        key         = $IndexNowKey.Trim()
        keyLocation = $keyLocation
        urlList     = @($urls)
    } -Compress

    try {
        Invoke-RestMethod -Method POST -Uri "https://api.indexnow.org/indexnow" -ContentType "application/json; charset=utf-8" -Body $payload | Out-Null
        Write-Host "    [IndexNow] Pinged $($urls.Count) URL(s) on $($uriObj.Host)" -ForegroundColor Green
    } catch {
        Write-Host "    [IndexNow] WARN: $(Get-HttpErrorText $_)" -ForegroundColor Yellow
    }
}

# ── Main ──────────────────────────────────────────────────────────────────────

if (-not $VerifyTxt -and -not $SiteUrl) {
    throw "Pass -VerifyTxt <record> and/or -SiteUrl https://<subdomain>.tanisheesh.in"
}

Write-Host "`n━━━ Search & Indexing Setup ($Domain) ━━━`n" -ForegroundColor Cyan

if ($VerifyTxt) {
    Add-GoDaddyTxtRecord -recordName $TxtName -txtValue $VerifyTxt
}

if ($SiteUrl) {
    $cleanOrigin = $SiteUrl.TrimEnd("/")
    $resolvedSitemap = if ($SitemapUrl) { $SitemapUrl } else { "$cleanOrigin/sitemap.xml" }
    Send-IndexNowPing -siteOrigin $cleanOrigin -sitemapUrlToRead $resolvedSitemap
    Submit-BingSitemap -siteOrigin $cleanOrigin -sitemapUrlToSubmit $resolvedSitemap
    Submit-GscSitemap -rootDomain $Domain -sitemapUrlToSubmit $resolvedSitemap
}

Write-Host "`n━━━ Done ━━━" -ForegroundColor Green
Write-Host "Tanish's Setup Toolkit · tanisheesh.in · github.com/tanisheesh" -ForegroundColor DarkGray

# ──────────────────────────────────────────────────────────────────────────
#  Tanish Poddar
#  Website   https://tanisheesh.in
#  LinkedIn  https://linkedin.com/in/tanisheesh
#  GitHub    https://github.com/tanisheesh
#  Email     hi@tanisheesh.in
# ──────────────────────────────────────────────────────────────────────────
