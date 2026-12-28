<div align="center">

<sub><b>TANISH'S SETUP TOOLKIT</b> · the engineering standard for every repo by <a href="https://tanisheesh.in">Tanish Poddar</a></sub>

</div>

<p align="center">
  <img src="assets/logo.svg" width="60" height="60" alt="setup-toolkit logo">
</p>

<h1 align="center">setup-toolkit</h1>

<p align="center">
  <strong>One playbook to standardize, harden, index, and ship every repository — deep docs, runtime AI guardrails, anti-slop UI, OpenAPI docs, SEO &amp; AI search, security scanning, GHCR/Zenodo releases, and multi-host DNS provisioning.</strong>
</p>

<p align="center">
  <a href="https://setup-toolkit.tanisheesh.in"><strong>Live Docs Site</strong></a> ·
  <a href="AGENTS.md">Setup Playbook</a> ·
  <a href="guidelines/dev-guidelines.md">Guidelines</a> ·
  <a href="stack-templates">Stack Templates</a> ·
  <a href="https://github.com/sponsors/tanisheesh">Sponsor</a>
</p>

<p align="center">
  <a href="https://github.com/tanisheesh/setup-toolkit/actions/workflows/toolkit-ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/tanisheesh/setup-toolkit/toolkit-ci.yml?branch=main&style=flat-square&logo=githubactions&logoColor=white&label=Toolkit_CI" alt="Toolkit CI"></a>
  <a href="https://github.com/tanisheesh/setup-toolkit/actions/workflows/pages.yml"><img src="https://img.shields.io/github/actions/workflow/status/tanisheesh/setup-toolkit/pages.yml?branch=main&style=flat-square&logo=githubpages&logoColor=white&label=Docs_Site" alt="Docs Site"></a>
  <img src="https://img.shields.io/badge/License-GPL--3.0-F59E0B?style=flat-square" alt="License">
  <a href="https://github.com/sponsors/tanisheesh"><img src="https://img.shields.io/badge/Sponsor-GitHub_Sponsors-EA4AAA?style=flat-square&logo=githubsponsors&logoColor=white" alt="Sponsor"></a>
  <a href="https://buymeacoffee.com/tanisheesh"><img src="https://img.shields.io/badge/Buy_Me_a_Coffee-FFDD00?style=flat-square&logo=buymeacoffee&logoColor=black" alt="Buy Me a Coffee"></a>
  <br>
  <img src="https://img.shields.io/badge/PowerShell-5391FE?style=flat-square&logo=powershell&logoColor=white" alt="PowerShell">
  <img src="https://img.shields.io/badge/GitHub_Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white" alt="GitHub Actions">
  <img src="https://img.shields.io/badge/Material_for_MkDocs-526CFE?style=flat-square&logo=materialformkdocs&logoColor=white" alt="Material for MkDocs">
  <img src="https://img.shields.io/badge/Vercel-000000?style=flat-square&logo=vercel&logoColor=white" alt="Vercel">
  <img src="https://img.shields.io/badge/Render-46E3B7?style=flat-square&logo=render&logoColor=black" alt="Render">
  <img src="https://img.shields.io/badge/Railway-0B0D0E?style=flat-square&logo=railway&logoColor=white" alt="Railway">
  <img src="https://img.shields.io/badge/GoDaddy_DNS-1BDBDB?style=flat-square&logo=godaddy&logoColor=black" alt="GoDaddy DNS">
  <img src="https://img.shields.io/badge/Zenodo-024DAD?style=flat-square&logo=zenodo&logoColor=white" alt="Zenodo">
</p>

---

## What is this?

Every project I ship — across TypeScript, Next.js, Python, Go, Flutter, and multi-service monorepos — shares one engineering contract: code-grounded docs (`PRD`, Mermaid `ARCHITECTURE`, quantitative `DECISIONS`, `SETUP`, `DEPLOY`, optional `USAGE`), a strict runtime `AGENTS.md`, production web-shell & SEO starters, automated SAST + secret scanning, custom-branded dependency maintenance via [**Yantra [bot]**](https://github.com/tanisheesh-bot), automated GHCR Docker & Zenodo DOI releases, and live DNS + search-indexing provisioning under `*.tanisheesh.in`.

> **Live docs site →** [https://setup-toolkit.tanisheesh.in](https://setup-toolkit.tanisheesh.in)

A coding agent reads [`AGENTS.md`](AGENTS.md), audits the target codebase, asks only for what cannot be inferred from code, commits atomically in emoji style, and — after approval — configures GitHub, Vercel, GoDaddy DNS, and Google/Bing/IndexNow search indexing.

---

## How to run it on a repo

Clone `setup-toolkit` alongside your project folders:

```text
Projects/
  setup-toolkit/     ← this toolkit
  my-app/            ← target repo
```

Open your coding agent inside `my-app/` and say:

> Follow `../setup-toolkit/AGENTS.md` for this repo.

### Repo Profiles

[`AGENTS.md`](AGENTS.md) runs one standard setup flow and adapts automatically based on repo type (always preserving useful facts from existing docs):

| Profile | How it behaves |
|---|---|
| **Portfolio** | `GPL-3.0`, GitHub Sponsors & Buy Me a Coffee, `*.tanisheesh.in`, `/brag` demo slot, web shell + SEO/AI search + legal pages, full docs & scanning |
| **OSS Package / CLI** | Adds `docs/USAGE.md` (install, flags/SDK signatures, release flow), Sponsors & Buy Me a Coffee, GHCR/registry & launch playbook; omits UI-only files when headless |
| **Research / Academic** | Adds `CITATION.cff` + `.zenodo.json` (ORCID-linked automatic Zenodo DOI minting on release) + DOI badge slot, and a free same-day route for the paper (PDF → Zenodo preprint DOI → ORCID → Google Scholar) on top of standard docs & CI |
| **Private Product** | Omits `GPL-3.0`, Sponsors & stealth URLs, keeps internal architecture/runbooks sharp, and handles private-repo scan gates cleanly |
| **Client Website** | Preserves client branding, custom client domain, client legal/footer, and client copyright without forcing `GPL-3.0`, Sponsors, or `*.tanisheesh.in` |

---

## What's inside

| Path | Purpose |
|---|---|
| [`AGENTS.md`](AGENTS.md) | 8-step repo setup playbook with a final pass (video, posts, docs, SEO, GitHub page), safety rules, high-intent topic buckets, and verification checklist |
| [`repo-template/`](repo-template) | 1:1 repo mirror: runtime `AGENTS.md`, `README.md`, deep `docs/`, `SECURITY.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `ACCESSIBILITY.md`, `CITATION.cff`, `.zenodo.json`, `.coderabbit.yaml`, `.editorconfig`, and `.github/` (`FUNDING.yml`, templates, Renovate, workflows) |
| [`stack-templates/`](stack-templates) | Drop-in starters: `vercel.json`, `render.yaml`, `site-footer.tsx` (dynamic copyright + live `/api/health` + Sponsor & Buy Me a Coffee + legal), `health-route.ts`, `openapi-route.ts` + `api-docs-route.ts` (Scalar), SEO (`robots.ts`, `sitemap.ts`, `llms-route.ts`, `indexnow-route.ts`, `opengraph-image.tsx` social card), `project-posts.tsx` (demo video + post links), core pages (`not-found.tsx`, `error.tsx`, `privacy-page.tsx`, `terms-page.tsx`), and Playwright smoke + a11y + SEO checks |
| [`guidelines/commit-style.md`](guidelines/commit-style.md) | Emoji commit format: `<emoji> [#issue] [scope:] <present tense lowercase message>` |
| [`guidelines/versioning.md`](guidelines/versioning.md) | Two-number versions from `1.0`: `1.1`, `1.2` … big change `2.0`. No `0.x`, no patch number; `release.yml` rejects tags that break it |
| [`guidelines/dev-guidelines.md`](guidelines/dev-guidelines.md) | Engineering standards, reusable component layering (`ui/` vs `features/` vs `lib/`), `/api/health` + OpenAPI docs, PR rules, and git safety |
| [`guidelines/ui-guidelines.md`](guidelines/ui-guidelines.md) | Anti-AI-slop UI rules, mandatory 4-state UI contract, hosted site footer + live health standard, WCAG AA accessibility, and visual checks |
| [`guidelines/security-guidelines.md`](guidelines/security-guidelines.md) | Zod/Pydantic boundary validation, Auth/IDOR guards, server-only secrets, HMAC webhooks, SSRF, and LLM safety |
| [`guidelines/testing-guidelines.md`](guidelines/testing-guidelines.md) | 4-layer testing pyramid across Web/Playwright, Node/TS, Python, Go, Flutter/Dart, and CLIs |
| [`guidelines/seo-guidelines.md`](guidelines/seo-guidelines.md) | Google + AI-search (ChatGPT/Perplexity/Gemini) checklist: SSR, `sitemap.xml`, `robots.txt` AI crawlers, real `404`, canonicals, JSON-LD, `/llms.txt`, and Search Console/Bing/IndexNow automation |
| [`guidelines/paper-guidelines.md`](guidelines/paper-guidelines.md) | How to write a research paper: order of work, what each section must contain, and a checklist based on NeurIPS, SIGPLAN, and Simon Peyton Jones |
| [`guidelines/launch-distribution.md`](guidelines/launch-distribution.md) | ROI-ranked launch & sponsorship playbook (niche Reddit, OpenAlternative, AlternativeTo, Awesome Lists, Peerlist, DevHunt, Product Hunt), Launch Kit templates, GHCR & Zenodo archiving, and research discovery (Software Heritage, Hugging Face, Google Scholar) |
| [`scripts/setup-github-repo.ps1`](scripts/setup-github-repo.ps1) | Sets metadata, high-intent topics, squash-only (`PR_TITLE`+`PR_BODY`), wiki/projects off, immutable releases, Sponsorships, Secret Scanning (incl. non-provider patterns & validity checks), read-only Actions token, `Protect main` (CI + CodeQL) & `Protect release tags` rulesets, labels, Secrets/Vars, and `Yantra [bot]` collaborator auto-accept |
| [`scripts/setup-vercel-project.ps1`](scripts/setup-vercel-project.ps1) | Auto-detects framework & Node runtime (incl. monorepo `RootDirectory`) and sets Vercel security, region (`bom1`), Fluid compute, and docs-ignore builds |
| [`scripts/setup-subdomain.ps1`](scripts/setup-subdomain.ps1) | Wires `<sub>.tanisheesh.in` on **Vercel**, **Render**, **Railway**, **GitHub Pages**, or **Custom** targets via host APIs + GoDaddy CNAME |
| [`scripts/setup-search-indexing.ps1`](scripts/setup-search-indexing.ps1) | Appends GoDaddy DNS TXT verification records safely and submits sitemaps/URLs to **IndexNow**, **Bing Webmaster API**, and **Google Search Console API** |
| [`scripts/publish-paper.py`](scripts/publish-paper.py) | Turns `docs/paper/draft.md` into a PDF and publishes it as a **Zenodo preprint** with its own DOI: private draft first, public only after the author confirms the DOI |
| [`scripts/publish-post.py`](scripts/publish-post.py) | Posts one approved text to **DEV, Bluesky, and Mastodon** through their free official APIs and to **LinkedIn, Threads, and Reddit** through bundle.social |
| `mkdocs.yml` & `.github/workflows/pages.yml` | Compiles single-source repo Markdown, drop-in code starters, and script references directly into [`setup-toolkit.tanisheesh.in`](https://setup-toolkit.tanisheesh.in) with zero duplicated docs |

---

## Automated Quality, Security, Release & Maintenance Loop

Every repo configured with [`repo-template/`](repo-template) gets:

- **Universal CI (`ci.yml`):** `CI_DIRS: "auto"` discovers single apps and monorepos (`backend/`, `frontend/`, `sdk/`, `collector/`, `proxy-go/`, `mobile/`, `electron/`, etc.) across **Node / pnpm / Bun**, **Python (`uv` / `ruff` / `mypy` / `pytest`)**, **Go (`go vet` / `go test -race` / `go build`)**, **Flutter/Dart (`flutter analyze` / `flutter test`)**, **Playwright E2E**, and **static HTML**.
- **Security Scanning:** `codeql.yml` (JS/TS, Python, Go), `secret-scan.yml` (Gitleaks), `dependency-review.yml` (high/critical CVEs + GPL-3.0-incompatible license denylist), plus GitHub Secret Scanning + Push Protection.
- **Releases, Search Indexing & PR Review:** `release.yml` creates GitHub Release notes, auto-publishes `ghcr.io/<owner>/<repo>` when a `Dockerfile` exists, and auto-mints a **Zenodo DOI** when `.zenodo.json` exists; `seo-ping.yml` pings IndexNow + Bing once the push is deployed; `.coderabbit.yaml` enforces `AGENTS.md` + anti-slop rules on PRs; `/brag` powers launch demos.
- **Custom-Branded Dependency Maintenance (`Yantra [bot]`):** Uses [`@tanisheesh-bot`](https://github.com/tanisheesh-bot) (`BOT_TOKEN`) + `.github/renovate.json` so PRs, commits, and the Contributors list carry a cohesive `Yantra [bot]` identity instead of `dependabot[bot]`:

| When (IST) | What happens |
|---|---|
| Monday 06:00 | `renovate.yml` runs as `Yantra [bot]`, opening grouped minor/patch PRs (3-day release cooldown) and individual `major` + OSV security PRs |
| Monday 10:00 | `maintenance-report.yml` emails merged/open PRs, Dependabot alerts, CodeQL alerts, Secret Scanning alerts, and default-branch CI health |
| Monday 10:45 | Weekly scheduled CodeQL scan runs on the default branch |
| On each PR | `ci.yml`, `codeql.yml`, `secret-scan.yml`, `dependency-review.yml`, and `labeler.yml` run |
| CI passes | `dependency-auto-merge.yml` squash-merges verified dependency PRs as `Yantra [bot]` automatically |
| CI fails | PR stays open with `needs-review` label and comment |
| On push / tag | `seo-ping.yml` notifies Bing & ChatGPT Search (IndexNow); `release.yml` cuts GitHub Release + GHCR image + Zenodo DOI |

---

## Credentials & Manual Scripts

Copy [`.env.example`](.env.example) to `.env` (gitignored), fill in the tokens you use (`GITHUB_TOKEN`, `BOT_TOKEN`, `VERCEL_TOKEN`, `RENDER_API_KEY`, `GODADDY_KEY`, `MAIL_USERNAME`, `MAIL_PASSWORD`, `ALERTS_TOKEN`, `ZENODO_TOKEN`, `INDEXNOW_KEY`, `BING_WEBMASTER_API_KEY`, `GSC_SERVICE_ACCOUNT_JSON`, `DEVTO_API_KEY`, `BLUESKY_HANDLE`, `BLUESKY_APP_PASSWORD`, `MASTODON_URL`, `MASTODON_ACCESS_TOKEN`, `BUNDLE_SOCIAL_API_KEY`), and load `.env` into your PowerShell session before running scripts manually:

```powershell
Get-Content .\.env | Where-Object { $_ -match '^\s*([A-Z_]+)\s*=\s*(.+)$' } |
  ForEach-Object { [Environment]::SetEnvironmentVariable($Matches[1], $Matches[2].Trim(), 'Process') }

.\scripts\setup-github-repo.ps1 -Repo "my-app" `
  -Description "One-line pitch" -Homepage "https://myapp.tanisheesh.in" `
  -Topics "api-monitoring","llm-observability","opentelemetry","self-hosted","developer-tools","python-sdk"

.\scripts\setup-vercel-project.ps1 -Project "my-app" -RepoPath "..\my-app" -Region "bom1" -IgnoreDocsOnlyBuilds
.\scripts\setup-subdomain.ps1 -Subdomain "myapp" -Platform Vercel -VercelProject "my-app"
.\scripts\setup-subdomain.ps1 -Subdomain "myapp" -Platform Render -RenderHost "my-app.onrender.com"
.\scripts\setup-subdomain.ps1 -Subdomain "myapp" -Platform Railway -TargetHost "my-app.up.railway.app"
.\scripts\setup-subdomain.ps1 -Subdomain "myapp" -Platform GitHubPages
.\scripts\setup-search-indexing.ps1 -SiteUrl "https://myapp.tanisheesh.in"

# Inside a research repo with docs/paper/draft.md
uv run ..\setup-toolkit\scripts\publish-paper.py build

# Inside the repo. The post lives in Downloads\Social Media Posts\<repo folder>\post.md
uv run ..\setup-toolkit\scripts\publish-post.py preview
```

---

<div align="center">

<h3>Tanish Poddar</h3>

<a href="https://tanisheesh.in"><img src="https://img.shields.io/badge/Website-tanisheesh.in-111111?style=flat-square&logo=googlechrome&logoColor=white" alt="Website"></a>
<a href="https://linkedin.com/in/tanisheesh"><img src="https://img.shields.io/badge/LinkedIn-tanisheesh-0A66C2?style=flat-square" alt="LinkedIn"></a>
<a href="https://github.com/tanisheesh"><img src="https://img.shields.io/badge/GitHub-tanisheesh-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
<a href="mailto:hi@tanisheesh.in"><img src="https://img.shields.io/badge/Email-hi%40tanisheesh.in-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>

</div>
