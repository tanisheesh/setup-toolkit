// Interactive API Reference (Scalar) served at /api-docs for Next.js App Router.
// Goes to: <repo>/src/app/api-docs/route.ts  (paired with /api/openapi.json)
// robots.ts must allow /api/openapi.json, or Google renders this page empty ("Soft 404").
// Crawlers that run no JavaScript read the <noscript> part: list the main endpoints there.
// Note: if your app enforces a strict CSP blocking CDN scripts, use
// `@scalar/api-reference-react` or `swagger-ui-react` instead.

const HTML = `<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>{{PROJECT_NAME}} — API Docs</title>
    <meta name="description" content="API reference for {{PROJECT_NAME}}: {{ONE_LINE_DESCRIPTION}}" />
    <link rel="canonical" href="{{LIVE_URL}}/api-docs" />
  </head>
  <body>
    <noscript>
      <h1>{{PROJECT_NAME}} API</h1>
      <p>{{ONE_LINE_DESCRIPTION}}</p>
      <h2>GET /api/health</h2>
      <p>Returns the status and uptime of the service as JSON: 200 if it works, 503 if a check failed.</p>
      <p><a href="/api/openapi.json">OpenAPI description</a> · <a href="/">Home</a></p>
    </noscript>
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
