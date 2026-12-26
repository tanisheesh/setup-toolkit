import type { Metadata } from "next";

// Copy to src/app/paper/page.tsx once the preprint has its DOI, and put the PDF at public/paper.pdf.
// Google Scholar reads the citation_* tags, and only accepts a PDF from the same folder as the page.
const SITE_URL = (process.env.NEXT_PUBLIC_APP_URL ?? "{{LIVE_URL}}").replace(/\/$/, "");

const PAPER = {
  title: "{{PAPER_TITLE}}",
  abstract: "{{PAPER_ABSTRACT}}",
  doi: "{{PAPER_DOI}}",
  published: "{{YYYY-MM-DD}}",
  pdf: "/paper.pdf",
} as const;

const DOI_URL = `https://doi.org/${PAPER.doi}`;
const BIBTEX = `@misc{tanisheesh_{{REPO_NAME}}_paper,
  author    = {Poddar, Tanish},
  title     = {${PAPER.title}},
  year      = {${PAPER.published.slice(0, 4)}},
  publisher = {Zenodo},
  doi       = {${PAPER.doi}},
  url       = {${DOI_URL}},
  note      = {Preprint, not peer reviewed}
}`;

export const metadata: Metadata = {
  title: "{{PAPER_SHORT_TITLE}}",
  description: "{{PAPER_DESCRIPTION}}",
  alternates: { canonical: "/paper" },
  other: {
    citation_title: PAPER.title,
    citation_author: "Poddar, Tanish",
    citation_publication_date: PAPER.published.replaceAll("-", "/"),
    citation_doi: PAPER.doi,
    citation_pdf_url: `${SITE_URL}${PAPER.pdf}`,
  },
};

const JSON_LD = {
  "@context": "https://schema.org",
  "@type": "ScholarlyArticle",
  headline: PAPER.title,
  abstract: PAPER.abstract,
  datePublished: PAPER.published,
  creativeWorkStatus: "Preprint",
  identifier: DOI_URL,
  url: `${SITE_URL}/paper`,
  license: "https://creativecommons.org/licenses/by/4.0/",
  author: {
    "@type": "Person",
    name: "Tanish Poddar",
    url: "https://tanisheesh.in",
    sameAs: "https://orcid.org/0009-0008-3809-4192",
  },
};

const LINK = "font-medium text-neutral-900 underline underline-offset-4 dark:text-neutral-100";

export default function PaperPage() {
  return (
    <main className="mx-auto max-w-3xl px-6 py-12 text-sm leading-7 text-neutral-700 dark:text-neutral-300">
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(JSON_LD).replace(/</g, "\\u003c") }}
      />
      <h1 className="text-3xl font-semibold tracking-tight text-neutral-900 dark:text-neutral-100">
        {PAPER.title}
      </h1>
      <p className="mt-3">
        Tanish Poddar · <time dateTime={PAPER.published}>{PAPER.published}</time> · Preprint, not
        peer reviewed
      </p>
      <p className="mt-3 flex flex-wrap gap-x-5">
        <a href={PAPER.pdf} className={LINK}>
          Read the PDF
        </a>
        <a href={DOI_URL} className={LINK}>
          doi.org/{PAPER.doi}
        </a>
      </p>
      <h2 className="mt-8 text-lg font-semibold text-neutral-900 dark:text-neutral-100">
        Abstract
      </h2>
      <p className="mt-2">{PAPER.abstract}</p>
      <h2 className="mt-8 text-lg font-semibold text-neutral-900 dark:text-neutral-100">
        Cite this paper
      </h2>
      <pre
        tabIndex={0}
        aria-label="BibTeX entry"
        className="mt-3 overflow-x-auto rounded-md border border-neutral-200 p-4 text-xs leading-6 dark:border-neutral-800"
      >
        {BIBTEX}
      </pre>
    </main>
  );
}
