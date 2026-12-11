-- GJ (2026-12-11): one row per public table - columns (with not null) and row-level-security policies. Used to write
-- supabase/SCHEMA_CURRENT.md. Read-only.
select c.relname as table_name,
       (select string_agg(a.attname||' '||format_type(a.atttypid,a.atttypmod)||case when a.attnotnull then ' not null' else '' end, ', ' order by a.attnum)
          from pg_attribute a where a.attrelid=c.oid and a.attnum>0 and not a.attisdropped) as columns,
       coalesce((select string_agg(p.polname||' ('||case p.polcmd when 'r' then 'select' when 'a' then 'insert' when 'w' then 'update' when 'd' then 'delete' else 'all' end||')', '; ')
          from pg_policy p where p.polrelid=c.oid), '') as policies,
       c.relrowsecurity as rls_on
  from pg_class c join pg_namespace n on n.oid=c.relnamespace
 where n.nspname='public' and c.relkind='r'
 order by 1;
