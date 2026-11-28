import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Privacy Policy",
  description: "How {{PROJECT_NAME}} handles user data, third-party services, and privacy requests.",
  alternates: { canonical: "/privacy" },
};

export default function PrivacyPage() {
  return (
    <main className="mx-auto max-w-3xl px-6 py-12 text-sm leading-7 text-neutral-700 dark:text-neutral-300">
      <h1 className="text-3xl font-semibold tracking-tight text-neutral-900 dark:text-neutral-100">
        Privacy Policy
      </h1>
      <p className="mt-2 text-xs text-neutral-500 dark:text-neutral-400">
        Last updated: {{YYYY-MM-DD}} · Applies to {{PROJECT_NAME}} ({{LIVE_URL}})
      </p>

      <section className="mt-8 space-y-3">
        <h2 className="text-lg font-semibold text-neutral-900 dark:text-neutral-100">
          1. Information We Process
        </h2>
        <p>
          {{PROJECT_NAME}} is built with data minimization in mind.{" "}
          {/* Replace with the exact truth for this repo:
              - Stateless demo: "Inputs submitted in the browser are processed transiently and are not stored permanently."
              - Auth/DB app: "When you sign in, we store your account identifier and workspace records solely to provide the service." */}
          {{DATA_COLLECTION_SUMMARY}}
        </p>
      </section>

      <section className="mt-8 space-y-3">
        <h2 className="text-lg font-semibold text-neutral-900 dark:text-neutral-100">
          2. Hosting & Third-Party Processors
        </h2>
        <p>
          Infrastructure logs (such as IP address, user agent, and request timestamps) may be
          processed temporarily by our hosting and API providers ({{HOSTING_AND_API_PROVIDERS}})
          strictly for security, rate limiting, and reliability. We do not sell personal data or
          run third-party ad trackers.
        </p>
      </section>

      <section className="mt-8 space-y-3">
        <h2 className="text-lg font-semibold text-neutral-900 dark:text-neutral-100">
          3. Cookies & Local Storage
        </h2>
        <p>
          {{COOKIES_AND_LOCAL_STORAGE_SUMMARY}}
        </p>
      </section>

      <section className="mt-8 space-y-3">
        <h2 className="text-lg font-semibold text-neutral-900 dark:text-neutral-100">
          4. Data Retention & Contact
        </h2>
        <p>
          To request access, correction, or deletion of any data associated with your use of{" "}
          {{PROJECT_NAME}}, email{" "}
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
