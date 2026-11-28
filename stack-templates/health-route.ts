import { NextResponse } from "next/server";

export const dynamic = "force-dynamic";

const startedAt = Date.now();

type CheckResult = "ok" | "error";

async function runHealthChecks(): Promise<Record<string, CheckResult>> {
  const checks: Record<string, CheckResult> = {
    app: "ok",
  };

  // Optional: ping backing services (DB / Redis) with a strict 2s timeout.
  // Never include connection strings, credentials, or raw stack traces in responses.
  // try {
  //   await Promise.race([
  //     db.$queryRaw`SELECT 1`,
  //     new Promise((_, reject) => setTimeout(() => reject(new Error("timeout")), 2000)),
  //   ]);
  //   checks.database = "ok";
  // } catch {
  //   checks.database = "error";
  // }

  return checks;
}

export async function GET() {
  const checks = await runHealthChecks();
  const isHealthy = Object.values(checks).every((state) => state === "ok");

  return NextResponse.json(
    {
      status: isHealthy ? "ok" : "degraded",
      service: "{{REPO_NAME}}",
      uptimeSeconds: Math.floor((Date.now() - startedAt) / 1000),
      timestamp: new Date().toISOString(),
      checks,
    },
    {
      status: isHealthy ? 200 : 503,
      headers: {
        "Cache-Control": "no-store, max-age=0",
      },
    },
  );
}
