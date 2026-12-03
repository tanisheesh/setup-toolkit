"use client";

import { useEffect, useState } from "react";

type HealthState = "checking" | "ok" | "degraded";

export interface SiteFooterProps {
  /** Health check URL polled on mount (defaults to "/api/health"). */
  healthEndpoint?: string;
  /** Optional interactive API docs URL (e.g. "/api-docs" or "/docs"). */
  apiDocsHref?: string;
  /** Privacy Policy route (defaults to "/privacy"; pass null to omit). */
  privacyHref?: string | null;
  /** Terms of Use route (defaults to "/terms"; pass null to omit). */
  termsHref?: string | null;
  /** GitHub Sponsors URL (defaults to Tanish's Sponsors profile; pass null on Client Websites). */
  sponsorHref?: string | null;
  /** Buy Me a Coffee URL for non-GitHub visitors (defaults to Tanish's page; pass null on Client Websites). */
  coffeeHref?: string | null;
  /** Optional extra Tailwind classes for layout integration. */
  className?: string;
}

const STATUS_META: Record<HealthState, { dotClass: string; label: string }> = {
  checking: {
    dotClass: "bg-neutral-400",
    label: "Checking status...",
  },
  ok: {
    dotClass: "bg-emerald-500",
    label: "All Systems Functional",
  },
  degraded: {
    dotClass: "bg-amber-500",
    label: "System Degraded",
  },
};

export function SiteFooter({
  healthEndpoint = "/api/health",
  apiDocsHref,
  privacyHref = "/privacy",
  termsHref = "/terms",
  sponsorHref = "https://github.com/sponsors/tanisheesh",
  coffeeHref = "https://buymeacoffee.com/tanisheesh",
  className = "",
}: SiteFooterProps) {
  const [health, setHealth] = useState<HealthState>("checking");
  const currentYear = new Date().getFullYear();

  useEffect(() => {
    const controller = new AbortController();
    // A 5s timeout counts as degraded; an unmount abort does not.
    let timedOut = false;
    const timeoutId = setTimeout(() => {
      timedOut = true;
      controller.abort();
    }, 5000);

    async function checkHealth() {
      try {
        const res = await fetch(healthEndpoint, {
          cache: "no-store",
          signal: controller.signal,
        });
        if (!res.ok) {
          setHealth("degraded");
          return;
        }
        const data: unknown = await res.json();
        const status =
          typeof data === "object" && data !== null && "status" in data
            ? (data as { status?: unknown }).status
            : undefined;
        setHealth(status === "ok" || status === "healthy" ? "ok" : "degraded");
      } catch {
        if (timedOut || !controller.signal.aborted) {
          setHealth("degraded");
        }
      } finally {
        clearTimeout(timeoutId);
      }
    }

    void checkHealth();

    return () => {
      clearTimeout(timeoutId);
      controller.abort();
    };
  }, [healthEndpoint]);

  const { dotClass, label } = STATUS_META[health];
  const linkClass =
    "transition-colors hover:text-neutral-900 focus-visible:outline-2 focus-visible:outline-offset-2 dark:hover:text-neutral-100";

  return (
    <footer
      className={`border-t border-neutral-200 dark:border-neutral-800 py-6 px-4 text-xs text-neutral-600 dark:text-neutral-400 ${className}`.trim()}
    >
      <div className="mx-auto flex max-w-6xl flex-col items-center justify-between gap-3 sm:flex-row">
        <p className="text-center sm:text-left">
          © <span suppressHydrationWarning>{currentYear}</span> |{" "}
          <a
            href="https://tanisheesh.in"
            target="_blank"
            rel="noopener noreferrer"
            className="font-medium text-neutral-900 underline-offset-4 transition-colors hover:underline focus-visible:outline-2 focus-visible:outline-offset-2 dark:text-neutral-100"
          >
            Tanish Poddar
          </a>{" "}
          — crafted with{" "}
          <span aria-hidden="true" className="text-red-500">
            ❤
          </span>
        </p>

        <nav
          aria-label="Footer links and system status"
          className="flex flex-wrap items-center justify-center gap-x-3 gap-y-2"
        >
          <a
            href={healthEndpoint}
            target="_blank"
            rel="noopener noreferrer"
            aria-live="polite"
            className={`inline-flex items-center gap-2 ${linkClass}`}
          >
            <span
              aria-hidden="true"
              className={`inline-block h-2 w-2 rounded-full ${dotClass}`}
            />
            <span>{label}</span>
          </a>

          {apiDocsHref ? (
            <>
              <span aria-hidden="true" className="text-neutral-400 dark:text-neutral-600">
                ·
              </span>
              <a href={apiDocsHref} className={linkClass}>
                API Docs
              </a>
            </>
          ) : null}

          {privacyHref ? (
            <>
              <span aria-hidden="true" className="text-neutral-400 dark:text-neutral-600">
                ·
              </span>
              <a href={privacyHref} className={linkClass}>
                Privacy
              </a>
            </>
          ) : null}

          {termsHref ? (
            <>
              <span aria-hidden="true" className="text-neutral-400 dark:text-neutral-600">
                ·
              </span>
              <a href={termsHref} className={linkClass}>
                Terms
              </a>
            </>
          ) : null}

          {sponsorHref ? (
            <>
              <span aria-hidden="true" className="text-neutral-400 dark:text-neutral-600">
                ·
              </span>
              <a
                href={sponsorHref}
                target="_blank"
                rel="noopener noreferrer"
                className={`inline-flex items-center gap-1 ${linkClass}`}
              >
                <span aria-hidden="true" className="text-pink-500">
                  ♥
                </span>
                <span>Sponsor</span>
              </a>
            </>
          ) : null}

          {coffeeHref ? (
            <>
              <span aria-hidden="true" className="text-neutral-400 dark:text-neutral-600">
                ·
              </span>
              <a
                href={coffeeHref}
                target="_blank"
                rel="noopener noreferrer"
                className={linkClass}
              >
                Buy Me a Coffee
              </a>
            </>
          ) : null}
        </nav>
      </div>
    </footer>
  );
}
