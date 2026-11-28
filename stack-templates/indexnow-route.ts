// IndexNow ownership verification route for Bing, ChatGPT Search & Copilot.
// Goes to: <repo>/src/app/indexnow-key.txt/route.ts
// Set INDEXNOW_KEY in your host env vars (matches setup-toolkit/.env).

export const dynamic = "force-dynamic";

export function GET() {
  const key = process.env.INDEXNOW_KEY?.trim();
  if (!key) {
    return new Response("Not Found", { status: 404 });
  }

  return new Response(key, {
    status: 200,
    headers: {
      "Content-Type": "text/plain; charset=utf-8",
      "Cache-Control": "public, max-age=3600",
    },
  });
}
