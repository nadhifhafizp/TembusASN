import { NextResponse } from "next/server";
import { getCurrentUser, getServerClient } from "@/lib/supabase/auth";
import { getSupabaseEnv } from "@/lib/supabase/env";

export const dynamic = "force-dynamic";

export async function POST() {
  if (!getSupabaseEnv()) {
    return NextResponse.json({ ok: false }, { status: 200 });
  }

  try {
    const [supabase, user] = await Promise.all([
      getServerClient(),
      getCurrentUser(),
    ]);

    if (!user) {
      return NextResponse.json({ ok: false }, { status: 200 });
    }

    await supabase.from("user_presence").upsert(
      {
        user_id: user.id,
        last_seen_at: new Date().toISOString(),
      },
      { onConflict: "user_id" }
    );

    return NextResponse.json({ ok: true });
  } catch {
    return NextResponse.json({ ok: false }, { status: 200 });
  }
}
