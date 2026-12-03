#!/usr/bin/env node
// Minimal migration + pgTAP runner for the hosted Supabase project.
// Used instead of the Supabase CLI (not installed on the dev machine — see TASKS.md A-00).
// Applied migrations are recorded in supabase_migrations.schema_migrations (same table the CLI uses),
// so switching to `supabase db push` later keeps working.
//
// Usage (from hrapp/supabase/scripts, after `npm install`):
//   node db.mjs status            # applied vs pending migrations
//   node db.mjs migrate           # apply pending migrations, one transaction each
//   node db.mjs test [file…]      # run pgTAP files in ../tests (default: all *.sql), each rolled back
//   node db.mjs sql "<query>"     # run an ad-hoc query and print rows
//   node db.mjs seed [--dry]      # run ../seed.sql (SEED_PASSWORD from .env); --dry rolls back
//
// Connection settings come from ../.env (gitignored): SUPABASE_PROJECT_REF, SUPABASE_DB_PASSWORD,
// SUPABASE_DB_HOST (session pooler, IPv4). DATABASE_URL overrides all of them if set.

import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import pg from 'pg';

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, '..');
const migrationsDir = path.join(root, 'migrations');
const testsDir = path.join(root, 'tests');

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
  if (env.DATABASE_URL) {
    return { connectionString: env.DATABASE_URL, ssl: { rejectUnauthorized: false } };
  }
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

async function withClient(fn) {
  const c = new pg.Client(clientConfig());
  await c.connect();
  try {
    return await fn(c);
  } finally {
    await c.end();
  }
}

function migrationFiles() {
  if (!fs.existsSync(migrationsDir)) return [];
  return fs
    .readdirSync(migrationsDir)
    .filter((f) => /^\d+_.+\.sql$/.test(f))
    .sort()
    .map((f) => {
      const [, version, name] = f.match(/^(\d+)_(.+)\.sql$/);
      return { file: f, version, name };
    });
}

async function ensureHistoryTable(c) {
  await c.query(`
    create schema if not exists supabase_migrations;
    create table if not exists supabase_migrations.schema_migrations (
      version text primary key,
      statements text[],
      name text
    );`);
}

async function applied(c) {
  await ensureHistoryTable(c);
  const r = await c.query('select version from supabase_migrations.schema_migrations');
  return new Set(r.rows.map((x) => x.version));
}

async function status() {
  await withClient(async (c) => {
    const done = await applied(c);
    const files = migrationFiles();
    for (const m of files) console.log(`${done.has(m.version) ? 'applied' : 'PENDING'}  ${m.file}`);
    const known = new Set(files.map((m) => m.version));
    for (const v of done) if (!known.has(v)) console.log(`applied (no local file!)  ${v}`);
    if (!files.length) console.log('no migrations');
  });
}

async function migrate() {
  await withClient(async (c) => {
    const done = await applied(c);
    const pending = migrationFiles().filter((m) => !done.has(m.version));
    if (!pending.length) return console.log('up to date');
    for (const m of pending) {
      const sql = fs.readFileSync(path.join(migrationsDir, m.file), 'utf8');
      process.stdout.write(`applying ${m.file} … `);
      try {
        await c.query('begin');
        await c.query(sql);
        await c.query(
          'insert into supabase_migrations.schema_migrations(version, statements, name) values ($1, $2, $3)',
          [m.version, [sql], m.name],
        );
        await c.query('commit');
        console.log('ok');
      } catch (e) {
        await c.query('rollback').catch(() => {});
        console.log('FAILED');
        console.error(formatPgError(e, sql));
        process.exitCode = 1;
        return;
      }
    }
  });
}

function formatPgError(e, sql) {
  let msg = `${e.severity || 'ERROR'}: ${e.message}`;
  if (e.detail) msg += `\nDETAIL: ${e.detail}`;
  if (e.hint) msg += `\nHINT: ${e.hint}`;
  if (e.where) msg += `\nWHERE: ${e.where}`;
  if (e.position && sql) {
    const pos = Number(e.position);
    const line = sql.slice(0, pos).split('\n').length;
    msg += `\nat line ${line}: ${sql.split('\n')[line - 1]?.trim()}`;
  }
  return msg;
}

// Collect every text cell from every result set (pgTAP emits TAP lines as rows).
function tapLines(result) {
  const sets = Array.isArray(result) ? result : [result];
  const out = [];
  for (const s of sets) {
    for (const row of s.rows || []) {
      for (const v of Object.values(row)) if (typeof v === 'string') out.push(...v.split('\n'));
    }
  }
  return out;
}

async function test(args) {
  const files = args.length
    ? args.map((f) => (path.isAbsolute(f) ? f : path.join(testsDir, path.basename(f))))
    : fs.existsSync(testsDir)
      ? fs
          .readdirSync(testsDir)
          .filter((f) => f.endsWith('.sql') && !f.startsWith('_'))
          .sort()
          .map((f) => path.join(testsDir, f))
      : [];
  if (!files.length) return console.log('no test files');
  // tests/_helpers.sql runs inside each test's transaction, before the test file (rolled back with it)
  const helpersFile = path.join(testsDir, '_helpers.sql');
  const helpers = fs.existsSync(helpersFile) ? fs.readFileSync(helpersFile, 'utf8') : null;
  let failedFiles = 0;
  let total = 0;
  await withClient(async (c) => {
    for (const f of files) {
      const sql = fs.readFileSync(f, 'utf8');
      const name = path.basename(f);
      let lines;
      try {
        await c.query('begin');
        if (helpers) await c.query(helpers);
        lines = tapLines(await c.query(sql));
      } catch (e) {
        console.log(`✗ ${name} — error`);
        console.error(formatPgError(e, sql));
        failedFiles++;
        continue;
      } finally {
        await c.query('rollback').catch(() => {});
      }
      const oks = lines.filter((l) => /^ok \d+/.test(l)).length;
      const notOk = lines.filter((l) => /^not ok \d+/.test(l));
      const plan = lines.find((l) => /^1\.\.\d+/.test(l));
      const planned = plan ? Number(plan.split('..')[1]) : null;
      const diag = lines.filter((l) => l.startsWith('#'));
      total += oks + notOk.length;
      const pass = notOk.length === 0 && planned !== null && planned === oks;
      if (pass) {
        console.log(`✓ ${name} (${oks})`);
      } else {
        failedFiles++;
        console.log(`✗ ${name} (${oks}/${planned ?? '?'} ok)`);
        for (const l of [...notOk, ...diag]) console.log(`    ${l}`);
      }
    }
  });
  console.log(`\n${files.length - failedFiles}/${files.length} files passed, ${total} assertions`);
  if (failedFiles) process.exitCode = 1;
}

async function sql(query) {
  await withClient(async (c) => {
    const r = await c.query(query);
    for (const s of Array.isArray(r) ? r : [r]) if (s.rows?.length) console.table(s.rows);
  });
}

async function seed(dry) {
  const env = { ...loadEnv(path.join(root, '.env')), ...process.env };
  if (!env.SEED_PASSWORD) throw new Error('Missing SEED_PASSWORD in hrapp/supabase/.env');
  const sql = fs.readFileSync(path.join(root, 'seed.sql'), 'utf8');
  await withClient(async (c) => {
    try {
      await c.query('begin');
      await c.query("select set_config('seed.password', $1, true)", [env.SEED_PASSWORD]);
      await c.query(sql);
      await c.query(dry ? 'rollback' : 'commit');
      console.log(dry ? 'seed ok (dry run, rolled back)' : 'seed applied');
    } catch (e) {
      await c.query('rollback').catch(() => {});
      console.error(formatPgError(e, sql));
      process.exitCode = 1;
    }
  });
}

const [cmd, ...rest] = process.argv.slice(2);
const commands = { status, migrate, test: () => test(rest), sql: () => sql(rest.join(' ')), seed: () => seed(rest.includes('--dry')) };
if (!commands[cmd]) {
  console.log('usage: node db.mjs <status|migrate|test [file…]|sql "<query>"|seed [--dry]>');
  process.exit(cmd ? 1 : 0);
}
commands[cmd]().catch((e) => {
  console.error(e.message);
  process.exit(1);
});
