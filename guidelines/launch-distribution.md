<div align="center">

<sub><b>TANISH'S SETUP TOOLKIT</b> · the standard for every repo by <a href="https://tanisheesh.in">Tanish Poddar</a></sub>

</div>

# 🚀 Visibility, Launch & Sponsorship Distribution Playbook

Random directory spam brings zero active users and zero sponsorship revenue. Focus effort strictly on **Tier-1 high-intent channels** where real developers, self-hosters, and buyers adopt tools and sponsor maintainers.

---

## 1. Pre-Launch Conversion Readiness

Before posting anywhere, make sure visitors can **try in 10 seconds** and **sponsor in 2 clicks**:

- [ ] Live URL loads fast (`< 2.5s` mobile), `/api/health` returns `200 ok`, and footer shows live `All Systems Functional`, `♥ Sponsor`, and `Buy Me a Coffee`
- [ ] Self-hosted / backend apps ship a **1-command install** in `README.md` (`docker run ghcr.io/tanisheesh/<repo>:latest`, `pip install ...`, or `npx ...`) — `release.yml` builds & pushes GHCR automatically whenever a root `Dockerfile` exists
- [ ] `README.md` has a crisp 1-sentence pitch, clean 2-row badges, real measured numbers, and a `< 45s` `/brag` launch video
- [ ] High-intent GitHub Topics (8–12 tags from 4 buckets), clean About ⚙️ sidebar (`Releases`/`Packages`/`Deployments` toggled honestly), custom `1280×640px` GitHub Social Preview image, and `.github/FUNDING.yml` (`GitHub Sponsors` + `Buy Me a Coffee`) active
- [ ] SEO & AI-search live: `sitemap.xml`, `robots.txt` (AI crawlers allowed), `/llms.txt`, real `404`, `1200×630` OG image (`stack-templates/opengraph-image.tsx`; check the preview at `opengraph.xyz` before posting), and `setup-search-indexing.ps1` run (Google Search Console + Bing + IndexNow)
- [ ] **Value-moment support nudge (optional, anti-slop):** On high-utility web apps, after a user completes a real outcome (e.g., exports a playlist, generates a report, downloads an app), show one calm, dismissible inline line: *"Saved you time? Help keep this tool free → GitHub Sponsors · Buy Me a Coffee."* Never use blocking popups or nag modals.

---

## 2. Monetization Channels (Dual Stack)

| Audience | Channel | URL | Why |
|---|---|---|---|
| **Developers, OSS users & companies** | **GitHub Sponsors** | `https://github.com/sponsors/tanisheesh` | 0% GitHub fee, USD recurring/one-time tiers (`$5`–`$150/mo`), trusted by company engineering budgets |
| **Non-GitHub web visitors & casual users** | **Buy Me a Coffee** | `https://buymeacoffee.com/tanisheesh` | 2-click card / Apple Pay / Google Pay tips without requiring a GitHub account |

---

## 3. Tier-1 Platforms (Highest Real Users + Sponsor Conversion)

### A. Open-Source Tools, Infra & Self-Hosted Apps
*(Best fit: monitoring, CLI tools, forensic engines, automation, dev infra)*

| Platform | URL | Playbook |
|---|---|---|
| **Hacker News (`Show HN`)** | `news.ycombinator.com/submit` | **Highest ROI for dev tools & company sponsors.** Title: `Show HN: <Name> – <plain technical pitch>`. Immediately post a grounded technical first comment explaining architecture, tradeoffs, benchmarks, and why you built it. |
| **Reddit Niche Communities** | `r/selfhosted` · `r/opensource` · `r/commandline` · `r/Python` · `r/golang` · `r/Ergonomics` | Value-first demo + 1-line Docker/install command + architecture breakdown. Never drop bare links; reply genuinely to feedback. |
| **OpenAlternative** | `openalternative.co/submit` | High-intent directory of open-source alternatives to paid SaaS — attracts self-hosters and technical founders. |
| **AlternativeTo** | `alternativeto.net` | Position explicitly as a free/open-source alternative to paid incumbents; ranks strongly in Google & AI assistant queries. |
| **GitHub Awesome Lists** | `awesome-selfhosted` · `awesome-monitoring` · `awesome-cli-apps` · `awesome-fastapi` · `awesome-computer-vision` · `awesome-robotics` | Submit clean PRs matching each list's style guide. Compounds organic GitHub stars and authority backlinks every month. |
| **Curated Newsletters** | `console.dev` · `selfh.st` | Read directly by senior engineers and homelab builders who actively sponsor open-source maintainers. |

### B. Visual Web Products & AI Apps
*(Best fit: instant-try web studios, productivity tools, interactive demos)*

| Platform | URL | Playbook |
|---|---|---|
| **Peerlist Launchpad** | `peerlist.io/launchpad` | Strongest Indian + global builder/founder community; drives GitHub stars, product feedback, and inbound paid work. |
| **DevHunt** | `devhunt.org` | Weekly launchpad specifically for developer tools, APIs, and CLIs. |
| **Product Hunt** | `producthunt.com` | Launch Tuesday–Thursday (00:01 PT) with 3 crisp screenshots, a `< 60s` `/brag` video, and an honest Maker comment. |
| **Native Video on X & LinkedIn** | `x.com` · `linkedin.com` | Upload the `/brag` demo video natively (native video outperforms link previews), share a concrete engineering insight, and place the live URL + GitHub link cleanly. |
| **Dev.to & Hashnode** | `dev.to` · `hashnode.com` | Publish an architecture deep dive (*"How I built X without Y"*) reusing Mermaid diagrams from `docs/ARCHITECTURE.md`. |

### C. Tier-2 Secondary Directories (Optional SEO Backlinks Only)
- `uneed.best`, `fazier.com`, `microlaunch.net`, `indiehackers.com`, and for genuine AI tools only: `theresanaiforthat.com` / `futurepedia.io`. Spend at most 15 minutes here — prioritize Tier-1 channels first.

---

## 4. Reusable Launch Kit Templates (For Agents & Manual Launches)

When asked to **prepare a Launch Kit** (or *"launch this product"*) on any repo, generate these 5 ready-to-paste blocks grounded strictly in real code & measured numbers:

1. **Show HN:**
   - **Title:** `Show HN: {{PROJECT_NAME}} – {{concise technical pitch under 75 chars}}`
   - **First Comment:** 3 short paragraphs — (a) exact problem that annoyed you, (b) key architecture decision & tradeoffs (citing real tech/numbers), (c) self-hosting / live demo link + honest known limitations + invite technical critique.
2. **`r/selfhosted` / Niche Subreddit Post:**
   - Plain title naming what it replaces/solves + `Docker Compose` / `ghcr.io/tanisheesh/<repo>` 1-liner + `< 45s` demo clip + explicit GPL-3.0 open-source & zero-telemetry note.
3. **Product Hunt / Peerlist / DevHunt:**
   - Tagline (`< 60` chars), short description (`< 260` chars), 3 topics, Maker comment.
4. **AlternativeTo / OpenAlternative Positioning:**
   - Exact incumbent(s) it replaces + 3 concrete differences (e.g. self-hosted, deterministic, zero vendor lock-in).
5. **Awesome List PR Entry:**
   - Target repository + exact 1-line Markdown bullet matching that list's format (`- [Name](url) - One-sentence factual description. \`License\` \`Lang\``).

*(When `browse` is connected, an agent can pre-fill forms across Tier-1 platforms in your browser and hand off only the final Submit / Captcha confirmation.)*

---

## 5. Package Registries, Containers & Research Archiving

### Packages & Containers (Product / OSS Repos)
- **Docker (Automatic):** Any repo with a root `Dockerfile` automatically publishes `ghcr.io/tanisheesh/<repo>:<tag>` and `:latest` via `release.yml` on `git tag v*` (zero extra secrets).
- **Python / Node / Go:** Publish Python packages to **PyPI** (trusted OIDC), JS/TS packages to **npm** (with provenance), and Go modules via semver tags (`pkg.go.dev` auto-indexes).

### Research & Academic Software (Zenodo DOI + ORCID)
1. Include **`CITATION.cff`** and **`.zenodo.json`** (pre-populated with `Tanish Poddar` and ORCID `0009-0008-3809-4192`).
2. `setup-github-repo.ps1` syncs `ZENODO_TOKEN` automatically — zero manual Zenodo UI toggles required.
3. Push a release tag (`git tag v1.0.0 && git push origin v1.0.0`) → `release.yml` automatically archives the release tarball via Zenodo REST API, reuses the same concept record on new versions, mints a permanent **DOI**, and appends it to the GitHub Release notes.
4. Add the minted DOI badge to `README.md` Line 1 and link it on **ORCID** (`https://orcid.org/0009-0008-3809-4192`) and **Google Scholar**.

---

<div align="center">

<h3>Tanish Poddar</h3>

<a href="https://tanisheesh.in"><img src="https://img.shields.io/badge/Website-tanisheesh.in-111111?style=flat-square&logo=googlechrome&logoColor=white" alt="Website"></a>
<a href="https://linkedin.com/in/tanisheesh"><img src="https://img.shields.io/badge/LinkedIn-tanisheesh-0A66C2?style=flat-square" alt="LinkedIn"></a>
<a href="https://github.com/tanisheesh"><img src="https://img.shields.io/badge/GitHub-tanisheesh-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
<a href="mailto:hi@tanisheesh.in"><img src="https://img.shields.io/badge/Email-hi%40tanisheesh.in-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>

</div>
