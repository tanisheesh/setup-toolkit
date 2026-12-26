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

When asked to **prepare a Launch Kit** (or *"launch this product"*) on any repo, generate these ready-to-paste blocks grounded strictly in real code & measured numbers (block 6 only on Research repos):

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
6. **Research Kit (Research repos only):**
   - JOSS `paper.md` draft (at minimum *Summary* and *Statement of need*, following the current JOSS template) built only from the repo's real method and results, a 3-sentence `r/MachineLearning [P]`-style post, and a Hugging Face model/dataset card or Space README when ML artifacts exist.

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
   If the upload to Zenodo fails (it can be slow), finish the newest release with `gh workflow run release.yml -f tag=v1.0.0`. It continues the unfinished draft and never mints a second DOI for a version that is already published.
4. Add the minted DOI badge to `README.md` Line 1. ORCID picks up the DOI by itself once auto-update is on (see below).

### Paper as a Preprint (Free, Same Day, No Endorsement)

The default route for every project with a real write-up. It costs nothing, takes any topic, and needs no endorsement, institutional email, or review. The paper gets **its own** Zenodo record and DOI, apart from the software record of `release.yml`.

**Once per account (the user does this):**
- **ORCID auto-update:** sign in with ORCID at `profiles.datacite.org`, open *Settings*, and choose *Get ORCID Token*. It only covers DOIs registered afterwards. Add older ones by hand through DataCite Commons.
- **Google Scholar profile:** create it and make it public.

**For every paper:**

| # | Step | Who |
|---|---|---|
| 1 | Write `docs/paper/draft.md` from `repo-template/docs/paper/draft.md`, following `paper-guidelines.md` and its checklist: real results only, limits, an honest **Use of AI** section, complete references | Agent |
| 2 | `publish-paper.py build` makes the PDF, `publish-paper.py draft` reserves the DOI and uploads a private draft | Agent |
| 3 | **Read the whole PDF and approve it.** Never skip this | User |
| 4 | `publish-paper.py publish --confirm <DOI>` | Agent, only after step 3 |
| 5 | Site page from `stack-templates/paper-page.tsx` at `/paper`, with the PDF at `/paper.pdf`. Add it to `sitemap.ts` and `llms.txt` | Agent |
| 6 | DOI in the README Citation section and in `CITATION.cff` (`preferred-citation`) | Agent |
| 7 | Google Scholar profile → **+** → *Add article manually* | User |

**Rules:**
- A published DOI is **permanent**. A mistake is fixed with a new version (`draft` again), and the old one stays online.
- Say **preprint**, never "published paper" or "peer-reviewed", in the README, on the site, and on a CV.
- A manual Scholar entry shows on the profile at once. Scholar search indexes the paper by itself, within weeks and without a guarantee.
- Never pay for a journal that promises quick acceptance.

---

## 6. Research Discovery (Beyond the DOI)

A DOI makes the work **citable**, but nobody finds a project through its DOI. Researchers search Google Scholar, arXiv, and Hugging Face, so a research repo needs a presence there too. Work down this list in order; stop where the project has nothing real to show.

| # | Channel | When | What to do |
|---|---|---|---|
| 1 | **Software Heritage** | Every research repo (2 minutes) | Submit the repo URL at `archive.softwareheritage.org/save` ("Save code now"). This gives a permanent archive and a SWHID that pins the exact source code; cite it alongside the Zenodo DOI. |
| 2 | **Zenodo preprint + ORCID + Scholar profile** | Every research repo with a write-up | The default route, free and same day. Follow "Paper as a Preprint" in §5. Crossref auto-update on ORCID covers later journal/JOSS DOIs. |
| 3 | **Hugging Face** | ML / CV / NLP / geospatial-ML repos | Publish trained models with a real model card and datasets with a dataset card, and a free **Space** (Gradio/Streamlit) as the try-it-in-10-seconds demo. If there is a paper, link the repo, models, and Space from its **Hugging Face Papers** page (Papers with Code now redirects there). |
| 4 | **arXiv preprint** | Only when there is a real write-up: method, experiments, results | Submit to the matching category (`cs.LG`, `cs.CV`, `eess.IV`, `physics.ao-ph`...). Optional: first-time submitters need an endorsement, and an institutional email alone no longer gives one. Do not wait for it, publish the Zenodo preprint first. Put the GitHub URL in the abstract and add an arXiv badge to README Line 1. |
| 5 | **JOSS (Journal of Open Source Software)** | Research software with an OSI license (GPL-3.0 qualifies) that has been developed in public for more than six months | Free, open peer review on GitHub. Disclose AI use. The paper is about the software, not about new results. Write `paper.md` + `paper.bib` following the current JOSS paper template, and submit at `joss.theoj.org`. On acceptance JOSS asks for an archive DOI of the reviewed version, which `release.yml` already mints on Zenodo. The paper gets a Crossref DOI and shows up in Google Scholar. **Highest-value step for research credibility.** |
| 6 | **Google Scholar search** | After the preprint is on the site | Scholar indexes papers, not repos. `stack-templates/paper-page.tsx` has the `citation_*` tags it reads. The PDF must sit in the same folder as the page (`/paper` and `/paper.pdf`) and have searchable text and a "References" section. |
| 7 | **Project page structured data** | Research repos with a live site | Add grounded JSON-LD: `SoftwareSourceCode` (`codeRepository`, `programmingLanguage`, `license`, `identifier` = DOI, `author` with ORCID in `sameAs`) and `ScholarlyArticle` for any paper. See `guidelines/seo-guidelines.md`. |
| 8 | **Research communities** | After the demo or paper is live | `r/MachineLearning` (`[P]` project posts), `r/computervision`, `r/remotesensing`, `r/gis`, the field's mailing lists and workshop demo tracks, and academic X/Bluesky. Lead with the result and the figure, then link the paper, demo, and repo. Never post a bare link. |

**README for research repos:** keep the DOI badge (plus arXiv / JOSS badges once they exist) on Line 1 and the **Citation** section filled from the Zenodo concept DOI, so readers can cite the project in one copy.

---

## 7. Common Post (Any Research Project, Free, Same Day)

Sites that take any topic, cost nothing, and publish at once, without an endorsement or an invite. One file, `docs/launch/post.md`, holds the text for all of them.

| Site | Text | Who posts |
|---|---|---|
| **LinkedIn** | *Long* + picture | `publish-post.py`, through bundle.social |
| **DEV** | *Article* (or *Long*) + AI note, with title and tags | `publish-post.py` |
| **Bluesky** | *Short* + picture | `publish-post.py` |
| **Mastodon** | *Short* + AI note + picture | `publish-post.py` |
| **Threads** | *Short* + picture | `publish-post.py`, through bundle.social |
| **Reddit** | Title + *Long*, on the own profile (`reddit: u/tanisheesh`) | `publish-post.py`, through bundle.social |
| **X** | *Short* + picture | User, by hand |

| # | Step | Who |
|---|---|---|
| 1 | Demo, DOI, and repo are live | Agent |
| 2 | Copy `repo-template/docs/launch/post.md` and fill it with real results | Agent |
| 3 | `publish-post.py preview` shows every text | Agent |
| 4 | **Read the texts, change what does not sound like you, and approve them** | User |
| 5 | `publish-post.py post --confirm <CODE>` | Agent, only after step 4 |
| 6 | Paste the X text | User |

**Writing rules (no AI slop):**
- Open with the problem or the finding, never with "Excited to share" or "I'm thrilled".
- Two or three real numbers, each with what it is compared to. No "game-changing", "revolutionary", "seamless", or "unlock".
- Say one thing that went wrong or surprised you, and the limits.
- Short plain sentences, no wall of hashtags, no emoji bullets.
- A picture of a real result, never a generated illustration.
- Say **preprint** where it is one.
- The AI note goes only to DEV and Mastodon, where the rules ask for it (`ai:` in the post file). Without a note, skip these two. The paper always keeps its "Use of AI" section.
- One post per project and site. Do not repost the same text.
- `reddit: r/<name>` works too, but only after reading the rules of that community. Many remove self-promotion or AI-written text, and some ban for it. Empty leaves Reddit out.

**Not in the common set (checked in December 2026):** X (a post with a link costs $0.20 through the API, by hand it is free), Hashnode (its API needs a paid plan), Medium (no new API tokens), Hacker News (does not want generated text). Ready-made posting tools that ask for the account password, cookies, or a login token are off limits. bundle.social uses the sites' own login, and its access can be removed in the settings of each site.

---

<div align="center">

<h3>Tanish Poddar</h3>

<a href="https://tanisheesh.in"><img src="https://img.shields.io/badge/Website-tanisheesh.in-111111?style=flat-square&logo=googlechrome&logoColor=white" alt="Website"></a>
<a href="https://linkedin.com/in/tanisheesh"><img src="https://img.shields.io/badge/LinkedIn-tanisheesh-0A66C2?style=flat-square" alt="LinkedIn"></a>
<a href="https://github.com/tanisheesh"><img src="https://img.shields.io/badge/GitHub-tanisheesh-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
<a href="mailto:hi@tanisheesh.in"><img src="https://img.shields.io/badge/Email-hi%40tanisheesh.in-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>

</div>
