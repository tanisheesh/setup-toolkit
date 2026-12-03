<div align="center">

<sub><b>TANISH'S SETUP TOOLKIT</b> · the standard for every repo by <a href="https://tanisheesh.in">Tanish Poddar</a></sub>

</div>

# Commit Style

```text
<emoji> [#issue] [scope:] <message in present tense in lowercase>

🚨 BREAKING CHANGE: <what breaks>
```

## 📖 Examples

**Chore**

```text
🔨 update build script config
```

**Bug Fix**

```text
🐛 #22 fix browser window failing to open
🐛 fix production build failure
🐛 database: fix connection timeout on startup
🐛 #44 cli: fix wrong variables in help command
```

**Pull request titles**

Repos squash-merge with `PR_TITLE` as the commit title, so the PR title becomes the commit on `main`. Write it in the same format:

```text
🐛 worker: fix deaf socket after reconnect
```

## 😀 Emojis & Their Meanings

| Emoji | Meaning | Description |
|---|---|---|
| 🔨 | Chore | Updating build files, configs, etc. (**no production code changes**). |
| 🐛 | Bug fix | Fixing a user-facing bug (**not build files or configs**). |
| ✨ | New feature | Adding new user-facing functionality. |
| 🎊 | Improvement | Improving an existing feature without adding a new one. |
| 📚 | Docs | Updating documentation only (**no code changes**). |
| ♻️ | Refactor | Refactoring application code (**not configs or build scripts**) with no behavior change. |
| 💀 | Code deletion | Removing unused application code (**not scripts or config files**). |
| 🧪 | Tests | Adding or updating tests (**no production code changes**). |
| 🎨 | Code formatting | Code formatting only (indentation, quotes, whitespace, etc.). |
| 👷 | CI/CD changes | Updating CI/CD workflows or build scripts. |
| 👆 | Dependency updates | Updating dependencies and any required compatibility changes. |
| 🚀 | New release | Cutting a new release of the project. |
| 🔒 | Security | Security fixes, hardening, or vulnerability patches. |
| 🗺️ | Internationalization | Internationalization and localization updates (translations, locale formatting). |
| 📁 | Database change | Database schema, index, or migration changes. |

---

<div align="center">

<h3>Tanish Poddar</h3>

<a href="https://tanisheesh.in"><img src="https://img.shields.io/badge/Website-tanisheesh.in-111111?style=flat-square&logo=googlechrome&logoColor=white" alt="Website"></a>
<a href="https://linkedin.com/in/tanisheesh"><img src="https://img.shields.io/badge/LinkedIn-tanisheesh-0A66C2?style=flat-square" alt="LinkedIn"></a>
<a href="https://github.com/tanisheesh"><img src="https://img.shields.io/badge/GitHub-tanisheesh-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
<a href="mailto:hi@tanisheesh.in"><img src="https://img.shields.io/badge/Email-hi%40tanisheesh.in-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>

</div>
