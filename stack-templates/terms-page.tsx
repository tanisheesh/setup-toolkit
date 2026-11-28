import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Terms of Use",
  description: "Terms of use, acceptable use rules, and open-source licensing for {{PROJECT_NAME}}.",
  alternates: { canonical: "/terms" },
};

export default function TermsPage() {
  return (
    <main className="mx-auto max-w-3xl px-6 py-12 text-sm leading-7 text-neutral-700 dark:text-neutral-300">
      <h1 className="text-3xl font-semibold tracking-tight text-neutral-900 dark:text-neutral-100">
        Terms of Use
      </h1>
      <p className="mt-2 text-xs text-neutral-500 dark:text-neutral-400">
        Last updated: {{YYYY-MM-DD}} · Applies to {{PROJECT_NAME}} ({{LIVE_URL}})
      </p>

      <section className="mt-8 space-y-3">
        <h2 className="text-lg font-semibold text-neutral-900 dark:text-neutral-100">
          1. Use of Service
        </h2>
        <p>
          By accessing {{PROJECT_NAME}}, you agree to use the service lawfully and responsibly. Do
          not attempt to bypass rate limits, disrupt availability, or probe unauthorized endpoints.
        </p>
      </section>

      <section className="mt-8 space-y-3">
        <h2 className="text-lg font-semibold text-neutral-900 dark:text-neutral-100">
          2. Open-Source License
        </h2>
        <p>
          Source code for {{PROJECT_NAME}} is available at{" "}
          <a
            href="https://github.com/tanisheesh/{{REPO_NAME}}"
            target="_blank"
            rel="noopener noreferrer"
            className="font-medium text-neutral-900 underline underline-offset-4 dark:text-neutral-100"
          >
            github.com/tanisheesh/{{REPO_NAME}}
          </a>{" "}
          under the GNU General Public License (GPL-3.0) unless otherwise noted in the repository.
        </p>
      </section>

      <section className="mt-8 space-y-3">
        <h2 className="text-lg font-semibold text-neutral-900 dark:text-neutral-100">
          3. No Warranty
        </h2>
        <p>
          {{PROJECT_NAME}} is provided &ldquo;as is&rdquo; without warranties of any kind. Outputs
          are informational and should be independently verified before relying on them for
          critical decisions.
        </p>
      </section>

      <section className="mt-8 space-y-3">
        <h2 className="text-lg font-semibold text-neutral-900 dark:text-neutral-100">
          4. Contact
        </h2>
        <p>
          Questions regarding these terms can be sent to{" "}
          <a
            href="mailto:hi@tanisheesh.in"
            className="font-medium text-neutral-900 underline underline-offset-4 dark:text-neutral-100"
          >
            hi@tanisheesh.in
          </a>
          .
        </p>
      </section>
    </main>
  );
}
