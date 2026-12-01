import Link from "next/link";
import { cookies } from "next/headers";
import { redirect } from "next/navigation";
import { ADMIN_COOKIE } from "@/lib/adminAuth";

async function logout() {
  "use server";
  const cookieStore = await cookies();
  cookieStore.delete(ADMIN_COOKIE);
  redirect("/admin/login");
}

export default function AdminLayout({ children }: { children: React.ReactNode }) {
  return (
    <div>
      <nav className="border-b border-stone-200 bg-white px-6 py-3">
        <div className="mx-auto flex max-w-4xl items-center justify-between">
          <div className="flex gap-4 text-sm font-medium">
            <Link href="/admin">Dashboard</Link>
            <Link href="/admin/import">Import</Link>
            <Link href="/admin/backlog">Backlog</Link>
          </div>
          <form action={logout}>
            <button type="submit" className="text-sm text-stone-500 hover:text-stone-800">
              Sign out
            </button>
          </form>
        </div>
      </nav>
      {children}
    </div>
  );
}
