// Concise AI-search index served at /llms.txt (Next.js App Router).
// Goes to: <repo>/src/app/llms.txt/route.ts
// Keep routes and descriptions aligned with sitemap.ts.

const SITE_URL = (process.env.NEXT_PUBLIC_APP_URL ?? "{{LIVE_URL}}").replace(/\/$/, "");

const LLMS_TXT = `# {{PROJECT_NAME}}

> {{ONE_LINE_DESCRIPTION}}

## Key Pages

- [Home](${SITE_URL}/): Overview and interactive workspace for {{PROJECT_NAME}}.
- [API Docs](${SITE_URL}/api-docs): OpenAPI interactive API reference and live request tester.
- [Privacy Policy](${SITE_URL}/privacy): Data handling, third-party services, and contact details.
- [Terms of Use](${SITE_URL}/terms): Usage terms and open-source licensing.

## Source & Author

- [GitHub Repository](https://github.com/tanisheesh/{{REPO_NAME}}): Source code, architecture docs, and issue tracker.
- [Author — Tanish Poddar](https://tanisheesh.in): Portfolio and contact (hi@tanisheesh.in).
- [Sponsor](https://github.com/sponsors/tanisheesh): Support ongoing open-source maintenance.
`;

export function GET() {
  return new Response(LLMS_TXT, {
    status: 200,
    headers: {
      "Content-Type": "text/plain; charset=utf-8",
      "Cache-Control": "public, max-age=3600",
    },
  });
}
