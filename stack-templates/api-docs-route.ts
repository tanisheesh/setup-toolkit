// Interactive API Reference (Scalar) served at /api-docs for Next.js App Router.
// Goes to: <repo>/src/app/api-docs/route.ts  (paired with /api/openapi.json)
// Note: if your app enforces a strict CSP blocking CDN scripts, use
// `@scalar/api-reference-react` or `swagger-ui-react` instead.

const HTML = `<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>{{PROJECT_NAME}} — API Docs</title>
  </head>
  <body>
    <script
      id="api-reference"
      data-url="/api/openapi.json"
      data-configuration='{"theme":"default","darkMode":true,"layout":"modern"}'
    ></script>
    <script src="https://cdn.jsdelivr.net/npm/@scalar/api-reference"></script>
  </body>
</html>`;

export function GET() {
  return new Response(HTML, {
    status: 200,
    headers: {
      "Content-Type": "text/html; charset=utf-8",
      "Cache-Control": "public, max-age=300",
    },
  });
}
