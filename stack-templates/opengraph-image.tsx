import { ImageResponse } from "next/og";

// Next.js file convention: place at src/app/opengraph-image.tsx. Next.js renders it to a
// 1200×630 PNG at build time and adds og:image (+ width/height/alt) to every page.
// X/Twitter falls back to og:image, so set `twitter: { card: "summary_large_image" }` in
// the root layout metadata and do NOT also hardcode `openGraph.images` there.
// For a page-specific card, add another opengraph-image.tsx inside that route folder.

export const alt = "{{PROJECT_NAME}}: {{ONE_LINE_DESCRIPTION}}";
export const size = { width: 1200, height: 630 };
export const contentType = "image/png";

const PROJECT_NAME = "{{PROJECT_NAME}}";
const DESCRIPTION = "{{ONE_LINE_DESCRIPTION}}";
const BRAND_COLOR = "{{BRAND_COLOR}}"; // hex from the app theme, e.g. "#2563EB"
const SITE_URL = (process.env.NEXT_PUBLIC_APP_URL ?? "{{LIVE_URL}}").replace(/\/$/, "");

function displayHost(url: string): string {
  try {
    return new URL(url).host;
  } catch {
    return url;
  }
}

// Keep the card readable at thumbnail size: one headline, one sentence.
function clamp(text: string, max: number): string {
  return text.length > max ? `${text.slice(0, max - 1).trimEnd()}…` : text;
}

export default function OpengraphImage() {
  return new ImageResponse(
    (
      <div
        style={{
          width: "100%",
          height: "100%",
          display: "flex",
          flexDirection: "column",
          justifyContent: "space-between",
          padding: "72px 80px",
          backgroundColor: "#0B0B0C",
          color: "#FAFAFA",
          borderLeft: `16px solid ${BRAND_COLOR}`,
        }}
      >
        <div style={{ display: "flex", flexDirection: "column", gap: 28 }}>
          <div style={{ display: "flex", fontSize: 76, fontWeight: 700, letterSpacing: -2, lineHeight: 1.05 }}>
            {clamp(PROJECT_NAME, 40)}
          </div>
          <div style={{ display: "flex", fontSize: 36, lineHeight: 1.35, color: "#A1A1AA", maxWidth: 960 }}>
            {clamp(DESCRIPTION, 140)}
          </div>
        </div>

        <div
          style={{
            display: "flex",
            justifyContent: "space-between",
            alignItems: "center",
            fontSize: 26,
            color: "#D4D4D8",
          }}
        >
          <div style={{ display: "flex", color: BRAND_COLOR, fontWeight: 700 }}>{displayHost(SITE_URL)}</div>
          <div style={{ display: "flex" }}>by Tanish Poddar · tanisheesh.in</div>
        </div>
      </div>
    ),
    size,
  );
}
