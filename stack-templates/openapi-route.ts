import { NextResponse } from "next/server";

export const dynamic = "force-dynamic";

const OPENAPI_SPEC = {
  openapi: "3.1.0",
  info: {
    title: "{{PROJECT_NAME}} API",
    version: "1.0.0",
    description: "{{ONE_LINE_DESCRIPTION}}",
    contact: {
      name: "Tanish Poddar",
      url: "https://tanisheesh.in",
    },
  },
  servers: [
    {
      url: "/",
      description: "Current deployment",
    },
  ],
  components: {
    securitySchemes: {
      BearerAuth: {
        type: "http",
        scheme: "bearer",
        bearerFormat: "JWT",
      },
    },
  },
  tags: [
    { name: "Health", description: "Runtime liveness and dependency health checks" },
    // Add project-specific tags here
  ],
  paths: {
    "/api/health": {
      get: {
        tags: ["Health"],
        summary: "Service health status",
        description: "Returns liveness status, uptime, and backing dependency checks.",
        responses: {
          "200": {
            description: "All systems functional",
            content: {
              "application/json": {
                schema: {
                  type: "object",
                  properties: {
                    status: { type: "string", enum: ["ok"] },
                    service: { type: "string" },
                    uptimeSeconds: { type: "integer" },
                    timestamp: { type: "string", format: "date-time" },
                    checks: {
                      type: "object",
                      additionalProperties: { type: "string", enum: ["ok", "error"] },
                    },
                  },
                  required: ["status", "service", "uptimeSeconds", "timestamp", "checks"],
                },
              },
            },
          },
          "503": {
            description: "One or more backing dependencies are degraded",
          },
        },
      },
    },
    // Document every project API route here with request schemas, auth requirements, and error codes.
  },
} as const;

export function GET() {
  return NextResponse.json(OPENAPI_SPEC, {
    headers: {
      "Cache-Control": "public, max-age=300",
    },
  });
}
