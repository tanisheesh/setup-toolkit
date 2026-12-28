import type { MetadataRoute } from "next";

const SITE_URL = (process.env.NEXT_PUBLIC_APP_URL ?? "{{LIVE_URL}}").replace(/\/$/, "");

export default function robots(): MetadataRoute.Robots {
  // Google needs the OpenAPI file to render /api-docs. Remove it if the API docs are private.
  const allowed = ["/", "/api/openapi.json"];
  const disallowed = ["/api/", "/admin/", "/dashboard/", "/sign-in", "/sign-up"];

  return {
    rules: [
      {
        userAgent: "*",
        allow: allowed,
        disallow: disallowed,
      },
      {
        userAgent: [
          "GPTBot",
          "OAI-SearchBot",
          "ChatGPT-User",
          "ClaudeBot",
          "PerplexityBot",
          "Google-Extended",
        ],
        allow: allowed,
        disallow: disallowed,
      },
    ],
    sitemap: `${SITE_URL}/sitemap.xml`,
    host: SITE_URL,
  };
}
