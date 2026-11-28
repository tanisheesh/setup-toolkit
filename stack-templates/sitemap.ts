import type { MetadataRoute } from "next";

const SITE_URL = (process.env.NEXT_PUBLIC_APP_URL ?? "{{LIVE_URL}}").replace(/\/$/, "");

// Use real last-modified dates for static routes (never stamp `new Date()` on unchanged pages).
const STATIC_ROUTES: Array<{
  path: string;
  lastModified: string;
  changeFrequency: MetadataRoute.Sitemap[number]["changeFrequency"];
  priority: number;
}> = [
  { path: "/", lastModified: "{{YYYY-MM-DD}}", changeFrequency: "weekly", priority: 1.0 },
  { path: "/privacy", lastModified: "{{YYYY-MM-DD}}", changeFrequency: "yearly", priority: 0.3 },
  { path: "/terms", lastModified: "{{YYYY-MM-DD}}", changeFrequency: "yearly", priority: 0.3 },
  // Add project-specific public routes here (or fetch dynamic slugs from your data source).
];

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  return STATIC_ROUTES.map((route) => ({
    url: `${SITE_URL}${route.path === "/" ? "" : route.path}`,
    lastModified: new Date(route.lastModified),
    changeFrequency: route.changeFrequency,
    priority: route.priority,
  }));
}
