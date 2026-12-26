<div align="center">

<sub><b>TANISH'S SETUP TOOLKIT</b> · the standard for every repo by <a href="https://tanisheesh.in">Tanish Poddar</a></sub>

</div>

# 📝 Paper Writing Guidelines

How to turn finished experiments into a paper that a reviewer can check. It applies to research repos with real results. The skeleton is `repo-template/docs/paper/draft.md`. Publishing (PDF, DOI, ORCID, Google Scholar) is in `launch-distribution.md` §5.

There is no single correct format: every venue has its own template. This guide follows three sources that agree on what a paper must contain:

- [NeurIPS Paper Checklist](https://neurips.cc/public/guides/PaperChecklist): claims, limitations, reproducibility, statistics, compute, licences, AI use.
- [SIGPLAN Empirical Evaluation Checklist](https://github.com/SIGPLAN/empirical-evaluation/raw/master/checklist/checklist.pdf): baselines, metrics, trials, honest summaries.
- [How to write a great research paper](https://www.microsoft.com/en-us/research/academic-program/write-great-research-paper/) by Simon Peyton Jones: story, contributions, reader first.

---

## 1. Order of Work

1. **Protocol before the main run.** Write the questions, metrics, baselines, limits, and exclusions to `docs/PROTOCOL.md`. Date every later change and give the reason.
2. **Closest work.** Search before claiming anything is new. Record the search and its gaps.
3. **Contributions.** Write this list first. The rest of the paper only has to support it.
4. **Results.** Tables and figures come from saved result files through a script, never from memory.
5. **Method**, then **limits**, then **introduction** and **conclusion**.
6. **Abstract last.**
7. **Check** against §4 below, build the PDF, and look at every page.
8. **The author reads all of it** and can explain every claim without help. Only then publish.

---

## 2. What Each Section Must Do

| Section | Must contain |
|---|---|
| **Title** | The finding or the question, in words people search for. No hype |
| **Abstract** | Problem, why it matters, what was done, main result with its numbers, main limit. 150 to 250 words |
| **Introduction** | The problem with a concrete example, the research questions, and a **bulleted list of contributions**. Each one can be proven wrong and names the section with its evidence. No "the rest of this paper is organised as follows" |
| **Related work** | The closest work first and exactly what differs. Generous and accurate. It may come after the results, unless the reader needs it to judge what is new |
| **Method** | Enough to repeat the work: data and splits, model, every important setting and how it was chosen, baselines, metrics, hardware, software versions, run time |
| **Results** | One subsection per question, answered in its first lines. Failed and negative results stay in |
| **Threats to validity** | What the numbers do not show: few seeds, one dataset, proxy metrics, weak baselines, noisy timing |
| **Conclusion** | The answer to each question, no stronger than the evidence |
| **Broader impact** | Possible misuse or harm, in a few lines. Leave it out only when there is none |
| **Use of AI** | What an AI assistant wrote or ran, and with which tool |
| **Code and data** | Link, licences, and the exact commands that repeat the results |
| **References** | Authors, title, venue, year, link. Look each one up, never write one from memory |

---

## 3. Numbers, Tables, and Figures

- **Say what an interval covers** (images, seeds, runs) and how it was computed.
- **Report the whole range.** Speedups of 4%, 6%, 7%, and 49% are not "up to 49%".
- **Justify a proxy metric.** Say what it stands in for and where it can mislead.
- **Always show a trivial baseline.** It exposes experiments that failed silently.
- **Never tune on test data.** If a decision was made after seeing test scores, say so.
- **Captions stand alone.** Number every table with a `**Table 1.** What it shows.` paragraph directly above it. An image's alt text becomes its figure caption.
- **Axes** start at zero, or the text says that they do not. Name log scales.

---

## 4. Checklist Before Building the PDF

- [ ] Every claim in the abstract and introduction points to evidence in the paper, and is no broader than it
- [ ] Every number matches the saved results
- [ ] Settings, hardware, software versions, and total run time are stated
- [ ] Intervals or quartiles are given and explained, and the number of runs and seeds is stated
- [ ] Baselines are fair and got the same effort as the main method
- [ ] Limits are the relevant ones, including those that hurt
- [ ] Datasets, metrics, libraries, and earlier ideas are cited, with dataset and code licences respected
- [ ] Each reference was looked up, and the author has read what the paper says about it
- [ ] Failed runs, discarded results, and changes after the start are disclosed
- [ ] AI use is disclosed
- [ ] Terms are defined at first use, and each term keeps one name throughout
- [ ] No page has a cut-off table, a lost caption, or unreadable figure text
- [ ] Someone who does not know the project has read it, if possible

A paper can meet all of this and still be weak. The checklist makes the work checkable. It does not make the result important.

---

<div align="center">

<h3>Tanish Poddar</h3>

<a href="https://tanisheesh.in"><img src="https://img.shields.io/badge/Website-tanisheesh.in-111111?style=flat-square&logo=googlechrome&logoColor=white" alt="Website"></a>
<a href="https://linkedin.com/in/tanisheesh"><img src="https://img.shields.io/badge/LinkedIn-tanisheesh-0A66C2?style=flat-square" alt="LinkedIn"></a>
<a href="https://github.com/tanisheesh"><img src="https://img.shields.io/badge/GitHub-tanisheesh-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub"></a>
<a href="mailto:hi@tanisheesh.in"><img src="https://img.shields.io/badge/Email-hi%40tanisheesh.in-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>

</div>
