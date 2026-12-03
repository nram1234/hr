// invite-employees · HR sends invite emails to imported/created employees and links employees.user_id.
//
// Request  (POST, Authorization: Bearer <HR user JWT>)
//   { "employee_ids": ["uuid", …], "redirect_to": "https://dashboard.example.com/invite" }   // redirect_to optional
// Super Admin onboarding (tenant_admin mode): { "employee_ids": [admin_employee_id], "tenant_admin": true }
//   → only employees from sa_create_tenant; after linking, roles company_admin + hr are granted.
// Response 200
//   { "invited": [{ "employee_id": "uuid", "user_id": "uuid" }],
//     "skipped": [{ "employee_id": "uuid", "reason": "not_invitable" | "no_email" | "already_registered" | "<auth error>" }] }
//
// Authorisation: public.invitable_employees() runs as the caller, so only HR of the same tenant gets rows back
// (and only employees without a linked user). The service role is used only for the Auth admin calls + linking.
import { adminClient, error, json, serve, userClient } from "../_shared/http.ts";

serve(async (req) => {
  const body = await req.json().catch(() => null) as { employee_ids?: unknown; redirect_to?: unknown; tenant_admin?: unknown } | null;
  const tenantAdmin = body?.tenant_admin === true;
  const ids = Array.isArray(body?.employee_ids) ? body!.employee_ids.filter((x): x is string => typeof x === "string") : [];
  if (!ids.length || ids.length > 500) return error("invalid_request", "employee_ids: 1..500 uuids");
  const redirectTo = typeof body?.redirect_to === "string" ? body.redirect_to : undefined;

  const user = userClient(req);
  const { data: rows, error: rpcError } = await user.rpc(tenantAdmin ? "sa_invitable_admins" : "invitable_employees", { p_ids: ids });
  if (rpcError) return error("forbidden", rpcError.message, 403);

  const admin = adminClient();
  const invited: { employee_id: string; user_id: string }[] = [];
  const skipped: { employee_id: string; reason: string }[] = [];
  const allowed = new Set((rows ?? []).map((r: { employee_id: string }) => r.employee_id));
  for (const id of ids) if (!allowed.has(id)) skipped.push({ employee_id: id, reason: "not_invitable" });

  for (const r of (rows ?? []) as { employee_id: string; tenant_id: string; email: string | null; full_name_ar: string }[]) {
    if (!r.email) {
      skipped.push({ employee_id: r.employee_id, reason: "no_email" });
      continue;
    }
    const { data, error: inviteError } = await admin.auth.admin.inviteUserByEmail(r.email, {
      redirectTo,
      data: { full_name_ar: r.full_name_ar, tenant_id: r.tenant_id },
    });
    if (inviteError || !data?.user) {
      skipped.push({ employee_id: r.employee_id, reason: inviteError?.message?.includes("registered") ? "already_registered" : (inviteError?.message ?? "invite_failed") });
      continue;
    }
    const { error: linkError } = await admin
      .from("employees")
      .update({ user_id: data.user.id })
      .eq("id", r.employee_id)
      .eq("tenant_id", r.tenant_id)
      .is("user_id", null);
    if (linkError) {
      skipped.push({ employee_id: r.employee_id, reason: linkError.message });
      continue;
    }
    if (tenantAdmin) {
      const { error: roleError } = await admin.from("user_roles").insert([
        { tenant_id: r.tenant_id, user_id: data.user.id, role: "company_admin" },
        { tenant_id: r.tenant_id, user_id: data.user.id, role: "hr" },
      ]);
      if (roleError) {
        skipped.push({ employee_id: r.employee_id, reason: roleError.message });
        continue;
      }
    }
    invited.push({ employee_id: r.employee_id, user_id: data.user.id });
  }
  return json({ invited, skipped });
});
