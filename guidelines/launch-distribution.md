<div align="center">

<sub><b>TANISH'S SETUP TOOLKIT</b> · the standard for every repo by <a href="https://tanisheesh.in">Tanish Poddar</a></sub>

</div>

# 🚀 Open-Source, Product Launch & Research Distribution Playbook

Shipping great code is half the job. Use this checklist when launching a public product, open-source tool, CLI/SDK, or research artifact so real users, developers, and search engines find it.

---

## 1. Pre-Launch Readiness (Check Before Posting Anywhere)

- [ ] Live URL loads fast (`< 2.5s` mobile), `/api/health` returns `200 ok`, and footer shows live `All Systems Functional` + `♥ Sponsor`
- [ ] `README.md` has a sharp 1-sentence pitch, clean 2-row badges, real numbers, and a short `< 45s` demo video/GIF (`/brag`)
- [ ] High-intent GitHub Topics (8–12 tags from 4 buckets, zero generic stack spam) + `.github/FUNDING.yml` enabled
- [ ] SEO baseline live: `sitemap.xml`, `robots.txt` (AI crawlers allowed), `/llms.txt`, real `404`, OG preview image (`1200×630`) verified
- [ ] Interactive API docs live at `/api-docs` or `/docs` (if backend/API)

---

## 2. Where to Submit by Project Type

### A. Open-Source Tools & Self-Hosted Infrastructure
*(Best fit: monitoring, dev tools, forensic engines, automation, CLIs)*

| Platform | URL | Why It Works & Tips |
|---|---|---|
| **Hacker News (`Show HN`)** | `news.ycombinator.com/submit` | Highest-intent engineering audience. Title format: `Show HN: <Name> – <plain technical pitch>`. Post a first comment explaining architecture, tradeoffs, and what surprised you while building it. |
| **GitHub Awesome Lists** | `github.com/sindresorhus/awesome` | Submit focused PRs to category-matched curated lists (`awesome-selfhosted`, `awesome-fastapi`, `awesome-nextjs`, `awesome-cli-apps`, `awesome-monitoring`, `awesome-computer-vision`, `awesome-robotics`). Permanent organic stars + high-authority backlinks. |
| **OpenAlternative** | `openalternative.co/submit` | Curated directory of open-source alternatives to commercial SaaS (great for tools replacing paid SaaS). |
| **AlternativeTo** | `alternativeto.net` | List the tool explicitly as an open-source/free alternative to paid incumbents — ranks well in Google & AI recommendation queries. |
| **DevHunt** | `devhunt.org` | Weekly launchpad built specifically for developer tools, APIs, and CLIs. |
| **Console.dev** | `console.dev` | Curated weekly developer tools newsletter (submit clean OSS tools with zero marketing fluff). |
| **Selfh.st** | `selfh.st` | Weekly self-hosted software digest (ideal for Docker / self-hosted apps). |

### B. Web Products, AI Apps & Consumer Tools
*(Best fit: interactive web apps, AI studios, productivity tools)*

| Platform | URL | Why It Works & Tips |
|---|---|---|
| **Product Hunt** | `producthunt.com` | Strong launch-day spike + permanent backlink. Prepare 3 crisp screenshots, a `< 60s` `/brag` demo video, and an honest Maker comment. |
| **Peerlist Launchpad** | `peerlist.io/launchpad` | High-engagement developer/builder community (especially strong across India & global indie builders). |
| **Uneed / Fazier / MicroLaunch** | `uneed.best` · `fazier.com` · `microlaunch.net` | Clean indie product directories that drive steady discovery and early dofollow backlinks. |
| **AI Tool Directories** *(AI apps only)* | `theresanaiforthat.com` · `futurepedia.io` | Submit only genuinely AI-powered tools with a working live demo. |
| **Indie Hackers** | `indiehackers.com` | Share build-in-public story with real architecture decisions and real numbers. |

### C. Technical Communities & Deep-Dive Writeups
- **Dev.to & Hashnode:** Publish a technical breakdown (*"How I built X without Y"*, benchmarks, architecture diagrams from `docs/ARCHITECTURE.md`) linking back to the live app and GitHub repo.
- **Reddit (strictly value-first, never link-drop spam):** Pick 1–2 relevant subreddits (`r/selfhosted`, `r/opensource`, `r/SideProject`, `r/webdev`, `r/Python`, `r/golang`, `r/computervision`, `r/robotics`, `r/LocalLLaMA`). Lead with what problem you solved, architecture details, and invite technical critique.
- **LinkedIn & X:** Post the `/brag` launch video natively (native video outperforms external links), put the live demo + GitHub URL cleanly in the post/first comment.

### D. Package Registries (CLIs, SDKs, Containers)
- **Python:** PyPI (`pypi.org`) via trusted OIDC publishing in GitHub Actions
- **Node / TS:** npm (`npmjs.com`) with provenance enabled
- **Go:** Tag semver release so `pkg.go.dev` indexes module docs automatically
- **Containers:** GitHub Container Registry (`ghcr.io/tanisheesh/<repo>`)
- **CLI Tap:** Homebrew tap (`tanisheesh/homebrew-tap`) or Winget manifest for cross-platform installs

---

## 3. Research & Academic Software Archiving (Zenodo DOI + ORCID)

For research prototypes, simulation engines, ML/geospatial pipelines, and open-hardware repos:

1. Include **`CITATION.cff`** and **`.zenodo.json`** (both pre-populated with author `Tanish Poddar` and ORCID `0009-0008-3809-4192` from `repo-template/`).
2. Ensure `ZENODO_TOKEN` is set in `setup-toolkit/.env` (`setup-github-repo.ps1` syncs it automatically as a repo secret — zero manual Zenodo GitHub toggles required).
3. Publish a GitHub Release (`git tag v1.0.0 && git push origin v1.0.0`) — `release.yml` creates the GitHub Release, automatically archives the release tarball via the Zenodo REST API (reusing the same concept record on subsequent versions), mints a permanent **DOI** (`10.5281/zenodo.xxxxxxx`), and appends the DOI link directly to the GitHub Release notes.
4. Paste the minted DOI into `README.md` Line 1 (`DOI` badge) and link the work in your **ORCID** (`https://orcid.org/0009-0008-3809-4192`) & **Google Scholar** profiles.
5. For papers/code artifacts, optionally cross-link on **Papers With Code** / **Hugging Face** (for models/datasets) or **JOSS** (Journal of Open Source Software) when mature.

---

<div align="center">

<h3>Tanish Poddar</h3>

<a href="https://tanisheesh.in"><img src="https://img.shields.io/badge/Website-tanisheesh.in-111111?style=flat-square&logo=googlechrome&logoColor=white" alt="Website"></a>
<a href="https://linkedin.com/in/tanisheesh"><img src="https://img.shields.io/badge/LinkedIn-tanisheesh-0A66C2?style=flat-square" alt="LinkedIn"></a>
<a href="https://github.com/tanisheesh"><img src="https://img.shields.io/badge/GitHub-tanisheesh-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
<a href="mailto:hi@tanisheesh.in"><img src="https://img.shields.io/badge/Email-hi%40tanisheesh.in-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>

</div>
