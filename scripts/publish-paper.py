# ╔══════════════════════════════════════════════════════════════════════╗
# ║  TANISH'S SETUP TOOLKIT · tanisheesh.in                              ║
# ║  Paper draft (Markdown) → PDF → Zenodo preprint with its own DOI.    ║
# ╚══════════════════════════════════════════════════════════════════════╝
#
# /// script
# requires-python = ">=3.11"
# dependencies = ["pypandoc-binary>=1.15", "typst>=0.13"]
# ///
"""Turn docs/paper/draft.md into a PDF and publish it on Zenodo as a preprint.

Run it inside the target repo. Only uv is needed:

  uv run <TOOLKIT>/scripts/publish-paper.py build      # PDF only, no network
  uv run <TOOLKIT>/scripts/publish-paper.py draft      # private Zenodo draft, PDF names the DOI
  uv run <TOOLKIT>/scripts/publish-paper.py publish --confirm <DOI>   # public and PERMANENT

`draft` and `publish` need ZENODO_TOKEN. The author has to read the PDF between the two.
A repo that has published once gets a new version of the same record.
"""

from __future__ import annotations

import argparse
import datetime
import hashlib
import json
import os
import re
import sys
import urllib.error
import urllib.request
from dataclasses import dataclass
from pathlib import Path
from typing import Any

API = os.environ.get("ZENODO_URL", "https://zenodo.org").rstrip("/") + "/api/deposit/depositions"
TEMPLATE = r"""
#set document(title: [@TITLE@], author: "@AUTHOR@")
#set page(paper: "a4", margin: (x: 2.4cm, y: 2.4cm), numbering: "1")
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(justify: true, leading: 0.62em)
#set enum(spacing: 0.8em)
#set table(stroke: none, inset: (x: 5pt, y: 4pt))
#show heading: set block(above: 1.5em, below: 0.8em)
#show heading.where(level: 1): set text(size: 13pt)
#show heading.where(level: 2): set text(size: 11.5pt)
#show table: set text(size: 8.5pt)
#show table: set par(justify: false)
#show figure: set block(breakable: false, above: 1.4em, below: 1.4em)
#show figure.where(kind: image): set figure(placement: auto)
#show figure.caption: set text(size: 9pt)
#set image(width: 78%)
#show link: set text(fill: rgb("#1d4ed8"))
#show raw: set text(size: 9pt)
#let horizontalrule = none

#align(center)[
  #text(size: 19pt, weight: "bold", hyphenate: false)[#par(justify: false)[@TITLE@]]
  #v(0.5em)
  #text(size: 12pt)[@AUTHOR@] \
  #text(size: 9.5pt)[@CONTACT@] \
  #text(size: 9.5pt)[@DATE@]
  #v(0.2em)
  #text(size: 9.5pt)[@NOTE@]
]
#v(0.6em)
#pad(x: 1cm)[
  #align(center)[*Abstract*]
  @ABSTRACT@
]
#v(0.6em)

@BODY@
"""


@dataclass(frozen=True)
class Paper:
    title: str
    abstract: str
    body: str


def fail(message: str) -> None:
    raise SystemExit(f"error: {message}")


def read_paper(source: str) -> Paper:
    """Split the draft: `# Title`, a byline, the abstract, then the sections."""
    text = source.replace("\r\n", "\n").split('\n<div align="center">', 1)[0]
    if "{{" in text or "TODO" in text:
        fail("the draft still has a placeholder or a TODO")
    title = re.match(r"# (.+)\n", text)
    abstract = re.search(r"(?ms)^(?:\*\*Abstract\.\*\*|## Abstract\n)\s*(.+?)\n\s*(?:---|(?=## ))", text)
    if not title or not abstract:
        fail("the draft needs a '# Title' line and an abstract ('**Abstract.**' or '## Abstract')")
    for heading in ("References", "Use of AI"):
        if not re.search(rf"(?m)^## (?:\d+\. )?{heading}\s*$", text):
            fail(f"the draft has no '## {heading}' section")
    body = re.sub(r"(?m)^---\s*$", "", text[abstract.end() :])
    return Paper(title[1].strip(), " ".join(abstract[1].split()), body.strip())


def to_typst(markdown: str) -> str:
    import pypandoc

    text: str = pypandoc.convert_text(
        markdown, "typst", format="gfm-raw_html+implicit_figures", extra_args=["--shift-heading-level-by=-1", "--wrap=none"]
    )
    text = text.replace("\r\n", "\n")  # pandoc on Windows
    text = re.sub(r"(?s)caption: \[\s+(.*?)\s+\]\n\)", r"caption: [\1])", text)  # "Figure 1: ..." on one line
    # A "**Table 1.** ..." paragraph is the caption of the table below it: keep both on one page.
    text = re.sub(r"(?ms)^(#strong\[Table \d+\.\].*?)\n\n", r"#block(sticky: true)[\1]\n\n", text)
    return re.sub(r"(?m)^<[^<>\n]+>$", "", text)  # labels made from headings can clash


def absolute_links(markdown: str, folder: str, blob: str) -> str:
    """Relative links would be dead in a PDF. Pictures stay local."""

    def fix(match: re.Match[str]) -> str:
        path = os.path.normpath(f"{folder}/{match[2]}").replace("\\", "/")
        return f"[{match[1]}]({blob}/{path})"

    return re.sub(r"(?<!!)\[([^\]]*)\]\((?!https?:|mailto:|#)([^)]+)\)", fix, markdown)


def build(args: argparse.Namespace, meta: dict[str, Any], doi: str | None) -> Paper:
    import typst

    paper = read_paper(args.draft.read_text(encoding="utf-8"))
    repo = repo_url(meta)
    creator = meta["creators"][0]
    family, _, given = creator["name"].partition(", ")
    day = datetime.date.fromisoformat(args.date)
    note = f"Preprint. Code and data: [{repo.removeprefix('https://')}]({repo})"
    if doi:
        note += f"\n\nDOI: [{doi}](https://doi.org/{doi})"
    values = {
        "TITLE": to_typst(paper.title).strip(),
        "AUTHOR": f"{given} {family}".strip(),
        "CONTACT": to_typst(
            f"[{args.email}](mailto:{args.email}) · ORCID [{creator['orcid']}](https://orcid.org/{creator['orcid']})"
        ).strip(),
        "DATE": f"{day.day} {day:%B %Y}",
        "NOTE": to_typst(note).strip(),
        "ABSTRACT": to_typst(paper.abstract).strip(),
        "BODY": to_typst(absolute_links(paper.body, args.draft.parent.as_posix(), f"{repo}/blob/{args.ref}")),
    }
    text = re.sub(r"@([A-Z]+)@", lambda m: values[m[1]], TEMPLATE)
    # The source has to sit next to the draft, so that relative pictures are found.
    source = args.draft.parent / ".paper-build.typ"
    source.write_text(text, encoding="utf-8")
    try:
        args.pdf.parent.mkdir(parents=True, exist_ok=True)
        typst.compile(str(source), output=str(args.pdf), root=".")
    finally:
        source.unlink(missing_ok=True)
    print(f"wrote {args.pdf} ({args.pdf.stat().st_size // 1024} KiB)")
    return paper


def repo_url(meta: dict[str, Any]) -> str:
    for item in meta.get("related_identifiers", []):
        if re.fullmatch(r"https://github\.com/[\w.-]+/[\w.-]+", item["identifier"]):
            return str(item["identifier"])
    fail(".zenodo.json has no related GitHub repository")
    raise AssertionError


def request(method: str, url: str, data: Any = None) -> Any:
    token = os.environ.get("ZENODO_TOKEN", "").strip()
    if not token:
        fail("ZENODO_TOKEN is not set. Load <TOOLKIT>/.env in the same command")
    body = data if isinstance(data, bytes) or data is None else json.dumps(data).encode()
    kind = "application/octet-stream" if isinstance(data, bytes) else "application/json"
    call = urllib.request.Request(url, data=body, method=method)
    call.add_header("Authorization", f"Bearer {token}")
    call.add_header("Content-Type", kind)
    try:
        with urllib.request.urlopen(call, timeout=120) as response:
            return json.loads(response.read() or b"null")
    except urllib.error.HTTPError as error:
        fail(f"Zenodo {method} failed ({error.code}): {error.read().decode(errors='replace')[:500]}")


def zenodo_metadata(meta: dict[str, Any], paper: Paper, args: argparse.Namespace) -> dict[str, Any]:
    # Never relate the paper to the bare repository URL: release.yml finds the software
    # record by that URL and would add the next release to the paper instead.
    return {
        "title": paper.title,
        "description": f"<p>{paper.abstract}</p>",
        "upload_type": "publication",
        "publication_type": "preprint",
        "access_right": "open",
        "license": "cc-by-4.0",
        "language": "eng",
        "creators": meta["creators"],
        "keywords": meta.get("keywords", []),
        "publication_date": args.date,
        "related_identifiers": [
            {"identifier": f"{repo_url(meta)}/tree/{args.ref}", "relation": "isSupplementedBy", "scheme": "url"}
        ],
        "prereserve_doi": True,
    }


def public_name(args: argparse.Namespace, meta: dict[str, Any]) -> str:
    """The name readers see on Zenodo and after a download, for example poddar-2026-ciphercut.pdf."""
    family = meta["creators"][0]["name"].partition(",")[0]
    parts = [family, args.date[:4], repo_url(meta).rstrip("/").rsplit("/", 1)[1]]
    return re.sub(r"[^a-z0-9]+", "-", " ".join(parts).lower()).strip("-") + ".pdf"


def make_draft(args: argparse.Namespace, meta: dict[str, Any], state: dict[str, Any]) -> None:
    paper = read_paper(args.draft.read_text(encoding="utf-8"))
    if state.get("published"):
        latest = request("POST", f"{API}/{state['id']}/actions/newversion")["links"]["latest_draft"]
        record = request("GET", latest)
    elif state:
        record = request("GET", f"{API}/{state['id']}")
    else:
        record = request("POST", API, {})
    url = f"{API}/{record['id']}"
    record = request("PUT", url, {"metadata": zenodo_metadata(meta, paper, args)})
    doi = record["metadata"]["prereserve_doi"]["doi"]
    save(args.state, {"id": record["id"], "doi": doi, "published": False})
    build(args, meta, doi)
    for old in record.get("files", []):
        request("DELETE", f"{url}/files/{old['id']}")
    request("PUT", f"{record['links']['bucket']}/{public_name(args, meta)}", args.pdf.read_bytes())
    print(f"file name:     {public_name(args, meta)}")
    print(f"private draft: {record['links']['html']}")
    print(f"reserved DOI:  {doi}")
    print("Nothing is public yet. The author reads the PDF, then run: publish --confirm <DOI>")


def publish(args: argparse.Namespace, state: dict[str, Any]) -> None:
    if not state or state.get("published"):
        fail("there is no unpublished draft. Run 'draft' first")
    if args.confirm != state["doi"]:
        fail(f"--confirm must repeat the reserved DOI, {state['doi']}")
    url = f"{API}/{state['id']}"
    files = request("GET", url).get("files", [])
    digest = hashlib.md5(args.pdf.read_bytes(), usedforsecurity=False).hexdigest()
    if [item["checksum"].removeprefix("md5:") for item in files] != [digest]:
        fail(f"the draft does not hold exactly {args.pdf}. Run 'draft' again and read the new PDF")
    record = request("POST", f"{url}/actions/publish")
    save(args.state, {"id": record["id"], "doi": record["doi"], "published": True})
    print(f"published: https://doi.org/{record['doi']}")


def save(path: Path, state: dict[str, Any]) -> None:
    path.write_text(json.dumps(state, indent=2) + "\n", encoding="utf-8", newline="\n")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("command", choices=["build", "draft", "publish"])
    parser.add_argument("--draft", type=Path, default=Path("docs/paper/draft.md"))
    parser.add_argument("--pdf", type=Path, default=Path("docs/paper/paper.pdf"), help="with a website: its public folder")
    parser.add_argument("--state", type=Path, default=Path("docs/paper/zenodo.json"), help="record id and DOI, commit it")
    parser.add_argument("--ref", default="main", help="tag that the links in the PDF point to")
    parser.add_argument("--date", default=datetime.date.today().isoformat())
    parser.add_argument("--email", default="hi@tanisheesh.in")
    parser.add_argument("--confirm", default="", metavar="DOI")
    args = parser.parse_args()
    meta = json.loads(Path(".zenodo.json").read_text(encoding="utf-8"))
    state = json.loads(args.state.read_text(encoding="utf-8")) if args.state.exists() else {}
    if args.command == "build":
        build(args, meta, None if state.get("published") else state.get("doi"))
    elif args.command == "draft":
        make_draft(args, meta, state)
    else:
        publish(args, state)


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")  # type: ignore[union-attr]
    main()

# ──────────────────────────────────────────────────────────────────────────
#  Tanish Poddar
#  Website   https://tanisheesh.in
#  LinkedIn  https://linkedin.com/in/tanisheesh
#  GitHub    https://github.com/tanisheesh
#  Email     hi@tanisheesh.in
# ──────────────────────────────────────────────────────────────────────────
