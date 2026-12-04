#!/usr/bin/env node
// Generates TypeScript types for supabase-js from the hosted database catalog (stand-in for
// `supabase gen types typescript`, which needs the CLI — D13). Output shape = supabase-js `Database`.
//
// Usage (from hrapp/supabase/scripts):  node gen-types.mjs [out-file]
//   default out-file: ../../../web/src/lib/database.types.ts
// Connection: same ../.env as db.mjs (SUPABASE_PROJECT_REF, SUPABASE_DB_PASSWORD, SUPABASE_DB_HOST or DATABASE_URL).
//
// Args are `T | null` (SQL arguments are nullable; the server validates). Defaulted args are optional.
// Scope: schema `public` — tables, views, and only the functions `authenticated` or `anon` may EXECUTE (the API surface).

import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import pg from 'pg';

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, '..');
const outFile = path.resolve(process.argv[2] ?? path.join(root, '../../web/src/lib/database.types.ts'));

function loadEnv(file) {
  if (!fs.existsSync(file)) return {};
  return Object.fromEntries(
    fs
      .readFileSync(file, 'utf8')
      .split('\n')
      .map((l) => l.trim())
      .filter((l) => l && !l.startsWith('#') && l.includes('='))
      .map((l) => [l.slice(0, l.indexOf('=')), l.slice(l.indexOf('=') + 1)]),
  );
}

function clientConfig() {
  const env = { ...loadEnv(path.join(root, '.env')), ...process.env };
  if (env.DATABASE_URL) return { connectionString: env.DATABASE_URL, ssl: { rejectUnauthorized: false } };
  for (const k of ['SUPABASE_PROJECT_REF', 'SUPABASE_DB_PASSWORD', 'SUPABASE_DB_HOST']) {
    if (!env[k]) throw new Error(`Missing ${k} in hrapp/supabase/.env (see .env.example)`);
  }
  return {
    host: env.SUPABASE_DB_HOST,
    port: Number(env.SUPABASE_DB_PORT || 5432),
    database: 'postgres',
    user: `postgres.${env.SUPABASE_PROJECT_REF}`,
    password: env.SUPABASE_DB_PASSWORD,
    ssl: { rejectUnauthorized: false },
    connectionTimeoutMillis: 15000,
  };
}

const SCALAR = {
  bool: 'boolean',
  int2: 'number', int4: 'number', int8: 'number', float4: 'number', float8: 'number', numeric: 'number', oid: 'number',
  json: 'Json', jsonb: 'Json',
  text: 'string', varchar: 'string', bpchar: 'string', citext: 'string', name: 'string', uuid: 'string',
  date: 'string', time: 'string', timetz: 'string', timestamp: 'string', timestamptz: 'string', interval: 'string',
  inet: 'string', cidr: 'string', bytea: 'string', tsrange: 'string', tstzrange: 'string', daterange: 'string',
  geography: 'unknown', geometry: 'unknown',
  void: 'undefined', record: 'Record<string, unknown>', trigger: 'unknown',
};

const q = (s) => (/^[A-Za-z_$][\w$]*$/.test(s) ? s : JSON.stringify(s));
const byName = (a, b) => (a.name < b.name ? -1 : a.name > b.name ? 1 : 0);

async function main() {
  const c = new pg.Client(clientConfig());
  await c.connect();
  try {
    const enums = (
      await c.query(`
        select t.typname as name, array_agg(e.enumlabel::text order by e.enumsortorder) as labels
        from pg_type t join pg_enum e on e.enumtypid = t.oid join pg_namespace n on n.oid = t.typnamespace
        where n.nspname = 'public' group by t.typname`)
    ).rows.sort(byName);
    const enumNames = new Set(enums.map((e) => e.name));

    // Map a pg type (by oid) to TS.
    const types = new Map(
      (
        await c.query(`
          select t.oid::int as oid, t.typname, t.typtype, t.typelem::int as elem, n.nspname,
                 coalesce(t.typrelid, 0)::int as relid
          from pg_type t join pg_namespace n on n.oid = t.typnamespace`)
      ).rows.map((r) => [r.oid, r]),
    );
    const relNames = new Map(
      (await c.query(`select c.oid::int as oid, c.relname from pg_class c join pg_namespace n on n.oid = c.relnamespace where n.nspname = 'public'`)).rows.map(
        (r) => [r.oid, r.relname],
      ),
    );
    function tsType(oid) {
      const t = types.get(oid);
      if (!t) return 'unknown';
      if (t.typname.startsWith('_') && t.elem) return `${wrap(tsType(t.elem))}[]`;
      if (t.nspname === 'public' && enumNames.has(t.typname)) return `Database["public"]["Enums"][${JSON.stringify(t.typname)}]`;
      if (t.typtype === 'c' && relNames.has(t.relid)) return `Record<string, unknown>`;
      if (t.typtype === 'd') return 'string';
      return SCALAR[t.typname] ?? 'unknown';
    }
    const wrap = (s) => (s.includes('|') ? `(${s})` : s);

    const cols = (
      await c.query(`
        select c.relname as rel, c.relkind, a.attname as name, a.atttypid::int as type, a.attnotnull as notnull,
               (a.atthasdef or a.attidentity <> '') as hasdef, a.attgenerated <> '' as generated, a.attnum
        from pg_attribute a join pg_class c on c.oid = a.attrelid join pg_namespace n on n.oid = c.relnamespace
        where n.nspname = 'public' and c.relkind in ('r', 'p', 'v', 'm') and a.attnum > 0 and not a.attisdropped
        order by c.relname, a.attnum`)
    ).rows;
    const rels = new Map();
    for (const r of cols) {
      if (!rels.has(r.rel)) rels.set(r.rel, { kind: r.relkind, cols: [] });
      rels.get(r.rel).cols.push(r);
    }

    const fks = (
      await c.query(`
        select con.conname as name, src.relname as src, dst.relname as dst,
               array(select a.attname::text from unnest(con.conkey) with ordinality k(n, i) join pg_attribute a on a.attrelid = con.conrelid and a.attnum = k.n order by k.i) as cols,
               array(select a.attname::text from unnest(con.confkey) with ordinality k(n, i) join pg_attribute a on a.attrelid = con.confrelid and a.attnum = k.n order by k.i) as refcols,
               exists (select 1 from pg_constraint u where u.conrelid = con.conrelid and u.contype in ('p', 'u')
                        and (select array_agg(x order by x) from unnest(u.conkey) x) = (select array_agg(x order by x) from unnest(con.conkey) x)) as one_to_one
        from pg_constraint con
        join pg_class src on src.oid = con.conrelid join pg_namespace sn on sn.oid = src.relnamespace
        join pg_class dst on dst.oid = con.confrelid join pg_namespace dn on dn.oid = dst.relnamespace
        where con.contype = 'f' and sn.nspname = 'public' and dn.nspname = 'public'
        order by con.conname`)
    ).rows;

    const fns = (
      await c.query(`
        select p.proname as name, p.proretset as setof, p.prorettype::int as rettype,
               coalesce(p.proallargtypes, p.proargtypes::oid[])::int[] as argtypes,
               coalesce(p.proargmodes, array_fill('i'::"char", array[p.pronargs]))::text[] as modes,
               coalesce(p.proargnames, array_fill(''::text, array[coalesce(array_length(p.proallargtypes, 1), p.pronargs)])) as argnames,
               p.pronargs as nargs, p.pronargdefaults as ndefaults
        from pg_proc p join pg_namespace n on n.oid = p.pronamespace
        where n.nspname = 'public' and p.prokind = 'f'
          and (has_function_privilege('authenticated', p.oid, 'execute') or has_function_privilege('anon', p.oid, 'execute'))
        order by p.proname, p.oid`)
    ).rows;

    const L = [];
    L.push('// Generated by hrapp/supabase/scripts/gen-types.mjs from the hosted catalog — do not edit by hand.');
    L.push('// Re-run after every migration: `npm run gen-types` in web/.');
    L.push('');
    L.push('export type Json = string | number | boolean | null | { [key: string]: Json | undefined } | Json[]');
    L.push('');
    L.push('export type Database = {');
    L.push('  public: {');

    const field = (col, mode) => {
      let t = tsType(col.type);
      const nullable = !col.notnull || col.relkind === 'v' || col.relkind === 'm';
      if (nullable) t = `${t} | null`;
      const optional = mode === 'update' || (mode === 'insert' && (col.hasdef || !col.notnull));
      return `${q(col.name)}${optional ? '?' : ''}: ${t}`;
    };
    const relationships = (rel, indent) => {
      const list = fks.filter((f) => f.src === rel);
      if (!list.length) return `${indent}Relationships: []`;
      const out = [`${indent}Relationships: [`];
      for (const f of list) {
        out.push(`${indent}  {`);
        out.push(`${indent}    foreignKeyName: ${JSON.stringify(f.name)}`);
        out.push(`${indent}    columns: ${JSON.stringify(f.cols)}`);
        out.push(`${indent}    isOneToOne: ${f.one_to_one}`);
        out.push(`${indent}    referencedRelation: ${JSON.stringify(f.dst)}`);
        out.push(`${indent}    referencedColumns: ${JSON.stringify(f.refcols)}`);
        out.push(`${indent}  },`);
      }
      out.push(`${indent}]`);
      return out.join('\n');
    };

    for (const [section, kinds] of [['Tables', ['r', 'p']], ['Views', ['v', 'm']]]) {
      L.push(`    ${section}: {`);
      const names = [...rels.keys()].filter((n) => kinds.includes(rels.get(n).kind)).sort();
      for (const name of names) {
        const { cols: cs } = rels.get(name);
        L.push(`      ${q(name)}: {`);
        L.push('        Row: {');
        for (const col of cs) L.push(`          ${field(col, 'row')}`);
        L.push('        }');
        if (section === 'Tables') {
          L.push('        Insert: {');
          for (const col of cs.filter((x) => !x.generated)) L.push(`          ${field(col, 'insert')}`);
          L.push('        }');
          L.push('        Update: {');
          for (const col of cs.filter((x) => !x.generated)) L.push(`          ${field(col, 'update')}`);
          L.push('        }');
        }
        L.push(relationships(name, '        '));
        L.push('      }');
      }
      L.push('    }');
    }

    // Functions (overloads → union of signatures)
    L.push('    Functions: {');
    const grouped = new Map();
    for (const f of fns) {
      if (!grouped.has(f.name)) grouped.set(f.name, []);
      grouped.get(f.name).push(f);
    }
    for (const [name, list] of [...grouped.entries()].sort((a, b) => (a[0] < b[0] ? -1 : 1))) {
      const sigs = list.map((f) => {
        const ins = [];
        const outs = [];
        f.argtypes.forEach((t, i) => {
          const mode = f.modes[i];
          const argName = f.argnames[i] || `arg${i}`;
          if (mode === 'i' || mode === 'b' || mode === 'v') ins.push({ name: argName, type: t });
          if (mode === 'o' || mode === 'b' || mode === 't') outs.push({ name: argName, type: t });
        });
        const firstDefault = ins.length - f.ndefaults;
        const args = ins.length
          ? `{ ${ins.map((a, i) => `${q(a.name)}${i >= firstDefault ? '?' : ''}: ${tsType(a.type)} | null`).join('; ')} }`
          : 'never';
        let ret;
        if (outs.length) ret = `{ ${outs.map((o) => `${q(o.name)}: ${tsType(o.type)} | null`).join('; ')} }`;
        else {
          const rt = types.get(f.rettype);
          if (rt && rt.typtype === 'c' && relNames.has(rt.relid)) ret = `Database["public"]["Tables"][${JSON.stringify(relNames.get(rt.relid))}]["Row"]`;
          else ret = tsType(f.rettype);
        }
        if (f.setof) ret = `${wrap(ret)}[]`;
        return { args, ret };
      });
      L.push(`      ${q(name)}:`);
      sigs.forEach((s, i) => L.push(`        ${list.length > 1 ? '| ' : ''}{ Args: ${s.args}; Returns: ${s.ret} }${i === sigs.length - 1 ? '' : ''}`));
    }
    L.push('    }');

    L.push('    Enums: {');
    for (const e of enums) L.push(`      ${q(e.name)}: ${e.labels.map((x) => JSON.stringify(x)).join(' | ')}`);
    L.push('    }');
    L.push('    CompositeTypes: {');
    L.push('      [_ in never]: never');
    L.push('    }');
    L.push('  }');
    L.push('}');
    L.push('');
    L.push('type PublicSchema = Database["public"]');
    L.push('export type Tables<T extends keyof PublicSchema["Tables"]> = PublicSchema["Tables"][T]["Row"]');
    L.push('export type TablesInsert<T extends keyof PublicSchema["Tables"]> = PublicSchema["Tables"][T]["Insert"]');
    L.push('export type TablesUpdate<T extends keyof PublicSchema["Tables"]> = PublicSchema["Tables"][T]["Update"]');
    L.push('export type Views<T extends keyof PublicSchema["Views"]> = PublicSchema["Views"][T]["Row"]');
    L.push('export type Functions<T extends keyof PublicSchema["Functions"]> = PublicSchema["Functions"][T]');
    L.push('');

    fs.mkdirSync(path.dirname(outFile), { recursive: true });
    fs.writeFileSync(outFile, L.join('\n'));
    const nT = [...rels.values()].filter((r) => 'rp'.includes(r.kind)).length;
    const nV = rels.size - nT;
    console.log(`wrote ${path.relative(process.cwd(), outFile)}: ${nT} tables, ${nV} views, ${grouped.size} functions, ${enums.length} enums`);
  } finally {
    await c.end();
  }
}

main().catch((e) => {
  console.error(e.message);
  process.exit(1);
});
