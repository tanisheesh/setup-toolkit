<!--
  ╔══════════════════════════════════════════════════════════════╗
  ║  TANISH'S SETUP TOOLKIT · template · tanisheesh.in            ║
  ║  Keep the author footer at the bottom of the generated file.  ║
  ╚══════════════════════════════════════════════════════════════╝
-->

<!--
  UNIVERSAL README TEMPLATE — Tanish Poddar
  ==========================================
  Instructions (delete this block before publishing):

  1. Replace every {{PLACEHOLDER}} with real values grounded in the code.
  2. For LOGO: use an SVG icon from lucide.dev or heroicons.com,
     pick a color that matches your project vibe, and save it as
     docs/assets/logo.svg. NEVER paste an <svg> into this file:
     GitHub strips inline SVG, so the logo would not show.
  3. For BADGES:
     - ALWAYS keep <a href="..."><img ...></a> on ONE line with ZERO inner
       spaces/newlines so GitHub does not render stray blue underlines.
     - One block without <br>, in this order: CI, CodeQL, tech stack, package or DOI badge,
       License, Sponsor, Buy Me a Coffee, views.
     - Tech stack badges: only what this repo really uses, NEVER with version numbers
       (e.g. "Next.js", not "Next.js 16").
  4. Delete any section or link that doesn't apply (e.g. API Docs if no backend API,
     Demo if no video yet, Posts if nothing was posted, By the Numbers if no verified numbers,
     Traction if zero users, Citation on non-research repos, the views badge on Private Product repos).
     NEVER include a Quick Start / local install guide here — keep that
     in docs/SETUP.md and end-user API/CLI guides in docs/USAGE.md.
  5. Keep the file crisp (~130-160 rendered lines max).
-->

<p align="center">
  <img src="docs/assets/logo.svg" width="64" height="64" alt="{{PROJECT_NAME}} logo">
</p>

<h1 align="center">{{PROJECT_NAME}}</h1>

<p align="center">
  <strong>{{ONE_LINE_DESCRIPTION}}</strong>
</p>

<p align="center">
  <a href="{{LIVE_URL}}"><strong>Live Demo</strong></a> ·
  <a href="{{LIVE_URL}}/api-docs">API Docs</a> ·
  <a href="docs/ARCHITECTURE.md">Architecture</a> ·
  <a href="docs/SETUP.md">Setup</a> ·
  <a href="docs/DECISIONS.md">Decisions</a>
</p>

<p align="center">
  <!-- One block, in this order. Zero inner spaces inside <a>. -->
  <a href="https://github.com/tanisheesh/{{REPO_NAME}}/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/tanisheesh/{{REPO_NAME}}/ci.yml?branch=main&style=flat-square&logo=githubactions&logoColor=white&label=CI" alt="CI"></a>
  <a href="https://github.com/tanisheesh/{{REPO_NAME}}/actions/workflows/codeql.yml"><img src="https://img.shields.io/github/actions/workflow/status/tanisheesh/{{REPO_NAME}}/codeql.yml?branch=main&style=flat-square&logo=github&logoColor=white&label=CodeQL" alt="CodeQL"></a>
  <!-- Tech stack actually used (NO version numbers, delete what doesn't apply) -->
  <img src="https://img.shields.io/badge/Next.js-000000?style=flat-square&logo=next.js&logoColor=white" alt="Next.js">
  <img src="https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white" alt="TypeScript">
  <img src="https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python">
  <img src="https://img.shields.io/badge/Go-00ADD8?style=flat-square&logo=go&logoColor=white" alt="Go">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Node.js-339933?style=flat-square&logo=node.js&logoColor=white" alt="Node.js">
  <img src="https://img.shields.io/badge/React-61DAFB?style=flat-square&logo=react&logoColor=black" alt="React">
  <img src="https://img.shields.io/badge/Expo-000020?style=flat-square&logo=expo&logoColor=white" alt="Expo">
  <img src="https://img.shields.io/badge/Electron-47848F?style=flat-square&logo=electron&logoColor=white" alt="Electron">
  <img src="https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white" alt="FastAPI">
  <img src="https://img.shields.io/badge/Flask-000000?style=flat-square&logo=flask&logoColor=white" alt="Flask">
  <img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL">
  <img src="https://img.shields.io/badge/Redis-DC382D?style=flat-square&logo=redis&logoColor=white" alt="Redis">
  <img src="https://img.shields.io/badge/Supabase-3ECF8E?style=flat-square&logo=supabase&logoColor=white" alt="Supabase">
  <img src="https://img.shields.io/badge/AWS-232F3E?style=flat-square&logo=amazon-aws&logoColor=white" alt="AWS">
  <img src="https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white" alt="Docker">
  <img src="https://img.shields.io/badge/Claude_API-D97757?style=flat-square" alt="Claude API">
  <img src="https://img.shields.io/badge/Groq-F55036?style=flat-square" alt="Groq">
  <!-- Optional package/SDK badge if published (pkg.go.dev / PyPI / npm), or Zenodo DOI badge for research repos -->
  <!-- <a href="https://doi.org/10.5281/zenodo.{{ZENODO_ID}}"><img src="https://img.shields.io/badge/DOI-10.5281%2Fzenodo.{{ZENODO_ID}}-007EC6?style=flat-square" alt="DOI"></a> -->
  <img src="https://img.shields.io/badge/License-GPL--3.0-{{BRAND_COLOR_NO_HASH}}?style=flat-square" alt="License">
  <a href="https://github.com/sponsors/tanisheesh"><img src="https://img.shields.io/badge/Sponsor-GitHub_Sponsors-EA4AAA?style=flat-square&logo=githubsponsors&logoColor=white" alt="Sponsor"></a>
  <a href="https://buymeacoffee.com/tanisheesh"><img src="https://img.shields.io/badge/Buy_Me_a_Coffee-FFDD00?style=flat-square&logo=buymeacoffee&logoColor=black" alt="Buy Me a Coffee"></a>
  <!-- komarev.com adds one each time the README is loaded and starts at 0. Delete on Private Product repos -->
  <img src="https://komarev.com/ghpvc/?username=tanisheesh-{{REPO_NAME}}&style=flat-square&color=06b6d4&label=views" alt="Views">
</p>

---

## What is {{PROJECT_NAME}}?

{{2-3 SENTENCES — what problem it solves, who it's for, what makes it
different from the obvious alternative. No bullet points here — write
it like a product pitch, not a feature list.}}

> **Live demo →** [{{LIVE_URL}}]({{LIVE_URL}})
> {{IF CREDENTIALS NEEDED}} Login with `{{demo_email}}` / `{{demo_password}}`

---

## Demo

<!-- Made with `/brag` in the final pass (AGENTS.md, Step 7). Rename `brag.mp4` to
     `{{REPO_NAME}}-demo.mp4` BEFORE uploading it anywhere: the name stays visible afterwards.
     Recommended: drag-and-drop the renamed file into GitHub's editor to get a native inline
     player URL (`https://github.com/user-attachments/assets/...`) without bloating Git, or
     link the poster picture to the video on the website. Delete if no demo yet. -->

{{VIDEO_OR_GIF_EMBED}}

---

## Posts about this project

<!-- Filled in the final pass (AGENTS.md, Step 7). The links are in post.json in the posts folder.
     Keep only the sites with a real post, delete the section if there is none. -->

Find the blog post and the other posts about {{PROJECT_NAME}} here:

<p align="center">
  <a href="{{DEV_URL}}"><img src="https://img.shields.io/badge/DEV-0A0A0A?style=flat-square&logo=devdotto&logoColor=white" alt="DEV"></a>
  <a href="{{LINKEDIN_URL}}"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square" alt="LinkedIn"></a>
  <a href="{{X_URL}}"><img src="https://img.shields.io/badge/X-000000?style=flat-square&logo=x&logoColor=white" alt="X"></a>
  <a href="{{THREADS_URL}}"><img src="https://img.shields.io/badge/Threads-000000?style=flat-square&logo=threads&logoColor=white" alt="Threads"></a>
  <a href="{{BLUESKY_URL}}"><img src="https://img.shields.io/badge/Bluesky-0285FF?style=flat-square&logo=bluesky&logoColor=white" alt="Bluesky"></a>
  <a href="{{MASTODON_URL}}"><img src="https://img.shields.io/badge/Mastodon-6364FF?style=flat-square&logo=mastodon&logoColor=white" alt="Mastodon"></a>
  <a href="{{REDDIT_URL}}"><img src="https://img.shields.io/badge/Reddit-FF4500?style=flat-square&logo=reddit&logoColor=white" alt="Reddit"></a>
</p>

---

## What you get

<!-- Keep this tight — 3 to 5 features max, each one line -->

- **{{FEATURE_1}}** — {{what it does and why it matters}}
- **{{FEATURE_2}}** — {{what it does and why it matters}}
- **{{FEATURE_3}}** — {{what it does and why it matters}}
- **{{FEATURE_4}}** — {{what it does and why it matters}}

---

## By the numbers

<!-- Strictly real, verifiable numbers from code, configs, tests, or benchmarks.
     Delete rows you haven't measured; delete the whole section if none exist. -->

| Metric | Value | Source |
|---|---|---|
| {{e.g. API timeout / latency budget}} | {{e.g. < 250ms p95 / 30s LLM hard cap}} | {{e.g. `vercel.json` / benchmark}} |
| {{e.g. Rate limit}} | {{e.g. 30 req/min per user}} | {{e.g. `src/lib/ratelimit.ts`}} |
| {{e.g. Automated test suite}} | {{e.g. 42 unit + 8 Playwright E2E + a11y checks}} | {{e.g. `tests/`}} |
| {{e.g. Payload / token cap}} | {{e.g. 4,000 input / 1,500 output tokens max}} | {{e.g. `src/lib/ai.ts`}} |

---

## Stack

<!-- One line per layer — label on the left, core technologies on the right (no version clutter) -->

| Layer | Tech |
|---|---|
| Frontend | {{e.g. Next.js · Tailwind CSS · Recharts}} |
| Backend | {{e.g. Node.js · Express · BullMQ}} |
| Database | {{e.g. PostgreSQL · Prisma · TimescaleDB}} |
| Auth | {{e.g. Clerk · Auth.js · Supabase Auth}} |
| AI | {{e.g. Claude API · Groq · Llama}} |
| Infra | {{e.g. Vercel · Render · Upstash Redis · Docker}} |

---

## Engineering Decisions

<!-- THIS SECTION IS YOUR INTERVIEW DIFFERENTIATOR.
     Write 3-5 real decisions you made and why, citing concrete tradeoffs.
     Format: bold question → 1-2 sentence answer. -->

**Why {{TECH_A}} over {{TECH_B}}?**
{{Honest reason — latency numbers, monthly cost, constraints, tradeoffs.}}

**Why {{DESIGN_DECISION}}?**
{{e.g. "Burnout score is calculated deterministically, not by AI — so every score is auditable and traceable to raw commit data."}}

**Why {{ARCHITECTURE_CHOICE}}?**
{{e.g. "Z-score anomaly detection runs before the LLM — the model receives only structured findings (< 800 tokens), never raw telemetry."}}

**What would you improve next?**
{{Honest answer — shows self-awareness and clear threshold for change.}}

---

## Traction

<!-- Only include this section if you have real numbers.
     Leave it out rather than showing zeros. -->

| Metric | Value |
|---|---|
| {{e.g. Signed-up users}} | {{number}} |
| {{e.g. PyPI downloads}} | {{number}} |
| {{e.g. PRs reviewed}} | {{number}} |
| {{e.g. Messages/day}} | {{number}} |

---

## Citation

<!-- Research / Academic repos only; delete on every other profile. Use the Zenodo concept DOI
     (it resolves to the latest version and cites all versions). GitHub's "Cite this repository"
     button is generated from CITATION.cff automatically. -->

If you use {{PROJECT_NAME}} in your research, please cite it:

```bibtex
@software{tanisheesh_{{REPO_NAME}},
  author    = "Poddar, Tanish",
  title     = "{{PROJECT_NAME}}",
  year      = "{{YYYY}}",
  publisher = "Zenodo",
  doi       = "10.5281/zenodo.{{ZENODO_ID}}",
  url       = "https://doi.org/10.5281/zenodo.{{ZENODO_ID}}"
}
```

---

## Docs

| Document | Description |
|---|---|
| [PRD](docs/PRD.md) | Product requirements — quantified impact, acceptance criteria, edge cases, unit economics |
| [Architecture](docs/ARCHITECTURE.md) | System topology (Mermaid), API contracts, schema/indexes, caching, scale ceilings |
| [Decisions](docs/DECISIONS.md) | Technical ADRs — comparison matrices, tradeoffs, and reversal triggers |
| [Usage](docs/USAGE.md) | End-user CLI / SDK / API reference and examples *(keep only if applicable)* |
| [Setup](docs/SETUP.md) | Local dev onboarding, env var matrix, seed data, and troubleshooting |
| [Deploy](docs/DEPLOY.md) | Production topology, zero-downtime migrations, smoke checks, and incident runbooks |
| [Contributing](CONTRIBUTING.md) | Branching, PR gates, emoji commit style, and AI contribution rules |
| [Changelog](CHANGELOG.md) | Release history mapped to commit history |
| [Security](SECURITY.md) | Vulnerability reporting SLAs, automated controls, and Safe Harbor |
| [Accessibility](ACCESSIBILITY.md) | WCAG AA commitment, testing coverage, and barrier reporting *(keep for web/UI repos)* |

---

<div align="center">

<h3>Tanish Poddar</h3>

<a href="https://tanisheesh.in"><img src="https://img.shields.io/badge/Website-tanisheesh.in-111111?style=flat-square&logo=googlechrome&logoColor=white" alt="Website"></a>
<a href="https://linkedin.com/in/tanisheesh"><img src="https://img.shields.io/badge/LinkedIn-tanisheesh-0A66C2?style=flat-square" alt="LinkedIn"></a>
<a href="https://github.com/tanisheesh"><img src="https://img.shields.io/badge/GitHub-tanisheesh-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
<a href="mailto:hi@tanisheesh.in"><img src="https://img.shields.io/badge/Email-hi%40tanisheesh.in-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>

</div>
