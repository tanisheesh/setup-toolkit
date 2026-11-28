<!--
  ╔══════════════════════════════════════════════════════════════╗
  ║  TANISH'S SETUP TOOLKIT · template · tanisheesh.in            ║
  ║  Keep the author footer at the bottom of the generated file.  ║
  ╚══════════════════════════════════════════════════════════════╝

  ACCESSIBILITY STATEMENT TEMPLATE (CONDITIONAL)
  Goes to: <repo>/ACCESSIBILITY.md  (GitHub Community Standards)
  Include for repos with a web/mobile/desktop UI; omit for pure CLI/backend repos.
  How to fill: replace {{PLACEHOLDERS}}, keep known limitations honest,
  then delete these comments.
-->

# Accessibility Statement — {{PROJECT_NAME}}

**{{PROJECT_NAME}}** is committed to providing an accessible experience for all users, including people navigating with keyboards, screen readers, zoom, or reduced-motion preferences.

---

## Conformance Target

We aim to conform to **WCAG 2.1 Level AA** across all core user workflows on [{{LIVE_URL}}]({{LIVE_URL}}).

---

## Supported Environments

| Category | Supported Targets |
|---|---|
| **Desktop Browsers** | Latest Chromium (Chrome / Edge), Firefox, and Safari (`1280px+`) |
| **Mobile Viewports** | Modern iOS Safari and Android Chrome (`375px+`, zero horizontal scroll) |
| **Input & Navigation** | Full keyboard navigation (`Tab`, `Shift+Tab`, `Enter`, `Space`, `Escape`) with visible `focus-visible` indicators |
| **Assistive Technology** | Semantic HTML landmarks (`<main>`, `<nav>`, `<footer>`), labeled form controls, and ARIA live regions (`aria-live="polite"`) for dynamic status |

---

## Built-In Practices & Testing

- **Semantic structure & contrast:** Text and interactive controls target WCAG AA contrast ratios (≥ 4.5:1 normal text, ≥ 3:1 large text and UI components).
- **Predictable async states:** Loading skeletons, empty states, and error banners announce status cleanly without trapping keyboard focus or breaking layout stability.
- **Automated verification:** {{e.g. Playwright + `@axe-core/playwright` checks run against `375px` and `1280px` viewports to block critical and serious WCAG violations in CI.}}

---

## Known Limitations

<!-- List any honest limitations (e.g. interactive WebGL 3D canvases, complex SVG charts, third-party embeds). Delete rows or replace with "None currently known." if none apply. -->

| Area | Limitation | Planned Mitigation / Workaround |
|---|---|---|
| {{e.g. Interactive 3D canvas / chart}} | {{e.g. Visual canvas cannot be inspected directly by screen readers}} | {{e.g. Key metrics and controls are mirrored in accessible HTML tables and buttons}} |

---

## Reporting Accessibility Barriers

If you encounter an accessibility barrier on **{{PROJECT_NAME}}**, please let us know so we can fix it:

1. **GitHub Issue:** [Open a bug report](../../issues/new?template=bug_report.yml) mentioning the page URL, browser/assistive tech used, and barrier encountered.
2. **Email:** [hi@tanisheesh.in](mailto:hi@tanisheesh.in) with the subject `Accessibility: {{PROJECT_NAME}}`.

We aim to acknowledge accessibility reports within **5 business days** and prioritize fixes that block core navigation or content access.

---

<div align="center">

<h3>Tanish Poddar</h3>

<a href="https://tanisheesh.in"><img src="https://img.shields.io/badge/Website-tanisheesh.in-111111?style=flat-square&logo=googlechrome&logoColor=white" alt="Website"></a>
<a href="https://linkedin.com/in/tanisheesh"><img src="https://img.shields.io/badge/LinkedIn-tanisheesh-0A66C2?style=flat-square" alt="LinkedIn"></a>
<a href="https://github.com/tanisheesh"><img src="https://img.shields.io/badge/GitHub-tanisheesh-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
<a href="mailto:hi@tanisheesh.in"><img src="https://img.shields.io/badge/Email-hi%40tanisheesh.in-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>

</div>
