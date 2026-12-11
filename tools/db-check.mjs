// GJ (2026-12-11): prints one SQL query that checks the live database against the app.
// Run:  node tools/db-check.mjs > /tmp/db-check.sql   then run that SQL (Supabase SQL editor or MCP execute_sql).
// Expected: missing_rpcs {} · rpcs_without_auth_execute {} · missing_tables {} · tables_without_rls {}
import { readFileSync } from "node:fs";
const src = ["index.html", "store.supabase.js"].map(f => readFileSync(f, "utf8")).join("\n");
const uniq = re => [...new Set([...src.matchAll(re)].map(m => m[1]))].sort();
const rpcs = uniq(/rpc\("([a-z_0-9]+)"/g);
const tables = uniq(/(?<!storage\.)from\("([a-z_0-9]+)"\)/g).filter(t => t !== "videos");   // "videos" is the storage bucket
const arr = a => `array[${a.map(x => `'${x}'`).join(",")}]::text[]`;
const fn = `(select p.oid from pg_proc p join pg_namespace n on n.oid=p.pronamespace where n.nspname='public' and p.proname=x limit 1)`;
console.log(`-- ${rpcs.length} rpcs, ${tables.length} tables called by the app
select
  array(select x from unnest(${arr(rpcs)}) x where ${fn} is null) as missing_rpcs,
  array(select x from unnest(${arr(rpcs)}) x where ${fn} is not null and not has_function_privilege('authenticated', ${fn}, 'execute')) as rpcs_without_auth_execute,
  array(select x from unnest(${arr(tables)}) x where to_regclass('public.'||x) is null) as missing_tables,
  array(select c.relname::text from pg_class c join pg_namespace n on n.oid=c.relnamespace where n.nspname='public' and c.relkind='r' and not c.relrowsecurity) as tables_without_rls;`);
