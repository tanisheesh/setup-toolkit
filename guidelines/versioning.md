<div align="center">

<sub><b>TANISH'S SETUP TOOLKIT</b> · the standard for every repo by <a href="https://tanisheesh.in">Tanish Poddar</a></sub>

</div>

# Versioning (mandatory)

Every version everywhere has **two numbers** and **starts at 1.0**: git tags, GitHub Releases, `CHANGELOG.md`, `CITATION.cff`, `.zenodo.json`, the OpenAPI `info.version`, Docker image tags, Zenodo, and the paper.

| Release | Version |
|---|---|
| First public release | `1.0` (tag `v1.0`) |
| New feature, fix, docs, or dependency update | minor +1: `1.0` → `1.1` → `1.2` … → `1.10` |
| Big change: breaking API or data format, rewrite, new product direction | major +1, minor back to 0: `1.7` → `2.0` |

**Never:**

- `0.x` versions (`0.1.0`, `0.2`). A project that is public is `1.0`. Work before the first release goes under `[Unreleased]` in `CHANGELOG.md`, with no version.
- A third number (`1.0.1`, `1.2.3`). A fix is a new minor version (`1.3`), not a patch.
- Skipped or reused numbers. Every release is the next number, and a published tag is never moved or deleted (the "Protect release tags" ruleset blocks it).

**Pre-releases** add a suffix to the version they lead to: `v2.0-beta.1`, `v2.0-rc.1`. `release.yml` marks them as pre-releases.

## Files that require three numbers

Some tools reject `1.0`. Only there, write the same version with `.0` at the end. The tag and every other place keep two numbers.

| File / tool | Write | Why |
|---|---|---|
| `package.json` `"version"` (npm, pnpm, Bun) | `"1.1.0"` for version 1.1 | npm accepts only full semver |
| Go module tags | `v1.1.0` instead of `v1.1` | `go get` and pkg.go.dev ignore tags without three numbers |
| `Cargo.toml`, `pubspec.yaml` | `1.1.0` | Cargo and Dart require full semver |

`pyproject.toml` (PEP 440), `CITATION.cff`, `.zenodo.json`, Docker tags, and OpenAPI accept `1.1` as it is.

## Releasing

```bash
git tag v1.1 && git push origin v1.1
```

Before tagging, move the `[Unreleased]` entries in `CHANGELOG.md` under `## [1.1] — YYYY-MM-DD` and update the version in `CITATION.cff` and the files above. `release.yml` stops with an error on a tag that breaks these rules (`v0.*`, a third number other than `.0`, or no `v`).

## Fixing an existing repo

Do not delete or move tags that are already published: people, Zenodo, and package registries point at them. Use two numbers from the next release on:

- The repo is still at `0.x`: the next release is `1.0`.
- The repo is at `1.0.0` or above: drop the third number and count on as usual, e.g. `1.2.0` → `1.3` or `2.1.3` → `2.2`. Go to the next major only for a big change, as in the table above.

Update `CHANGELOG.md`, `CITATION.cff`, and the other files in the same commit.

---

<div align="center">

<h3>Tanish Poddar</h3>

<a href="https://tanisheesh.in"><img src="https://img.shields.io/badge/Website-tanisheesh.in-111111?style=flat-square&logo=googlechrome&logoColor=white" alt="Website"></a>
<a href="https://linkedin.com/in/tanisheesh"><img src="https://img.shields.io/badge/LinkedIn-tanisheesh-0A66C2?style=flat-square" alt="LinkedIn"></a>
<a href="https://github.com/tanisheesh"><img src="https://img.shields.io/badge/GitHub-tanisheesh-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
<a href="mailto:hi@tanisheesh.in"><img src="https://img.shields.io/badge/Email-hi%40tanisheesh.in-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>

</div>
