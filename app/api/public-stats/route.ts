import { NextResponse } from "next/server";
import { getPublicPlatformStats } from "@/lib/queries/public-stats";

export const dynamic = "force-dynamic";

export async function GET() {
  const stats = await getPublicPlatformStats();
  return NextResponse.json(stats, {
    headers: {
      "Cache-Control": "no-store, max-age=0",
    },
  });
}
