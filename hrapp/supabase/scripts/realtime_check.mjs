// Live Realtime check (I-02 support): HR of NILE-TECH receives attendance inserts without `position`;
// the second tenant receives nothing. Usage: cd hrapp/supabase/scripts && npm i @supabase/supabase-js@2 && node realtime_check.mjs ../.env
import fs from 'node:fs';
import { createClient } from '@supabase/supabase-js';
import pg from 'pg';
const env = Object.fromEntries(fs.readFileSync(process.argv[2], 'utf8').split('\n').filter((l) => l.includes('=')).map((l) => [l.slice(0, l.indexOf('=')), l.slice(l.indexOf('=') + 1)]));
const url = env.SUPABASE_URL, key = env.SUPABASE_ANON_KEY;
async function login(email) {
  const c = createClient(url, key, { auth: { persistSession: false } });
  const { error } = await c.auth.signInWithPassword({ email, password: env.SEED_PASSWORD });
  if (error) throw error;
  c.realtime.setAuth((await c.auth.getSession()).data.session.access_token);
  return c;
}
const hr = await login('hala.ramadan@niletech.test');
const other = await login('hr@riyada.test');
const tenant = JSON.parse(Buffer.from((await hr.auth.getSession()).data.session.access_token.split('.')[1], 'base64url')).tenant_id;
const otherTenant = JSON.parse(Buffer.from((await other.auth.getSession()).data.session.access_token.split('.')[1], 'base64url')).tenant_id;
const got = [], otherGot = [];
const sub = (c, t, arr) => new Promise((res) => c.channel('rt-' + t).on('postgres_changes', { event: 'INSERT', schema: 'public', table: 'attendance_events', filter: 'tenant_id=eq.' + t }, (p) => arr.push(p.new)).subscribe((s) => s === 'SUBSCRIBED' && res()));
await sub(hr, tenant, got);
await sub(other, tenant, otherGot); // tries to listen to Nile Tech's rows
const days = [];
await new Promise((res) => hr.channel('rt-days').on('postgres_changes', { event: 'INSERT', schema: 'public', table: 'attendance_days', filter: 'tenant_id=eq.' + tenant }, (p) => days.push(p.new)).subscribe((s) => s === 'SUBSCRIBED' && res()));
await new Promise((r) => setTimeout(r, 1500));
const db = new pg.Client({ host: env.SUPABASE_DB_HOST, port: 5432, database: 'postgres', user: 'postgres.' + env.SUPABASE_PROJECT_REF, password: env.SUPABASE_DB_PASSWORD, ssl: { rejectUnauthorized: false } });
await db.connect();
const key2 = 'rt-probe-' + Date.now();
const emp = (await db.query("select id from public.employees where email = 'laila.ibrahim@niletech.test'")).rows[0].id;
await db.query(`insert into public.attendance_events (tenant_id, employee_id, kind, work_date, server_time, position, accuracy_m, distance_m, idempotency_key, result, reject_reason)
  values ($1, $2, 'in', current_date - 400, now(), 'SRID=4326;POINT(31.49 30.02)', 9, 50, $3, 'rejected', 'rt_probe')`, [tenant, emp, key2]);
await db.query(`insert into public.attendance_days (tenant_id, employee_id, work_date, status) values ($1, $2, current_date - 400, 'absent')`, [tenant, emp]);
await new Promise((r) => setTimeout(r, 4000));
await db.query(`delete from public.attendance_days where employee_id = $1 and work_date = current_date - 400`, [emp]);
await db.query("delete from public.attendance_events where idempotency_key = $1", [key2]).catch((e) => console.log('cleanup note:', e.message));
await db.end();
const mine = got.find((r) => r.idempotency_key === key2);
console.log(JSON.stringify({
  hr_received: !!mine,
  has_position_key: mine ? Object.prototype.hasOwnProperty.call(mine, 'position') : null,
  received_keys: mine ? Object.keys(mine).length : 0,
  days_received: days.length,
  other_tenant_received: otherGot.some((r) => r.idempotency_key === key2),
}));
process.exit(0);
