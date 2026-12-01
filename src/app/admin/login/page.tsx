import { cookies, headers } from "next/headers";
import { redirect } from "next/navigation";
import { ADMIN_COOKIE, checkPassword, expectedSessionValue } from "@/lib/adminAuth";

async function login(formData: FormData) {
  "use server";
  const password = String(formData.get("password") ?? "");
  const ok = await checkPassword(password);
  if (!ok) {
    redirect("/admin/login?error=1");
  }
  // Only mark the cookie Secure if we're actually behind TLS (e.g. a reverse
  // proxy setting x-forwarded-proto). This app currently runs over plain HTTP
  // on the LAN, and browsers silently drop Secure cookies sent over HTTP.
  const isHttps = (await headers()).get("x-forwarded-proto") === "https";
  const cookieStore = await cookies();
  cookieStore.set(ADMIN_COOKIE, await expectedSessionValue(), {
    httpOnly: true,
    sameSite: "lax",
    secure: isHttps,
    path: "/",
    maxAge: 60 * 60 * 24 * 30,
  });
  redirect("/admin");
}

export default async function AdminLoginPage({
  searchParams,
}: {
  searchParams: Promise<{ error?: string }>;
}) {
  const { error } = await searchParams;

  return (
    <main className="mx-auto max-w-sm px-6 py-24">
      <h1 className="text-xl font-bold">Chronicle Admin</h1>
      <form action={login} className="mt-6 space-y-3">
        <input
          type="password"
          name="password"
          placeholder="Password"
          autoFocus
          className="w-full rounded-md border border-stone-300 px-3 py-2"
        />
        <button
          type="submit"
          className="w-full rounded-md bg-stone-900 px-3 py-2 text-white hover:bg-stone-700"
        >
          Sign in
        </button>
        {error && <p className="text-sm text-red-600">Wrong password.</p>}
      </form>
    </main>
  );
}
