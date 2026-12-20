-- Gigora: read-only Supabase schema and Row Level Security audit
-- Run this in Supabase Dashboard > SQL Editor.
-- These queries only inspect metadata; they do not change data or policies.

-- 1) Confirm required columns exist on gigs and orders.
select
  table_name,
  column_name,
  data_type,
  is_nullable
from information_schema.columns
where table_schema = 'public'
  and table_name in ('gigs', 'orders')
order by table_name, ordinal_position;

-- 2) Inspect all current RLS policies for gigs and orders.
select
  schemaname,
  tablename,
  policyname,
  permissive,
  roles,
  cmd,
  qual as using_expression,
  with_check
from pg_policies
where schemaname = 'public'
  and tablename in ('gigs', 'orders')
order by tablename, policyname;

-- 3) Confirm RLS is enabled on those tables.
select
  n.nspname as schema_name,
  c.relname as table_name,
  c.relrowsecurity as rls_enabled,
  c.relforcerowsecurity as rls_forced
from pg_class c
join pg_namespace n on n.oid = c.relnamespace
where n.nspname = 'public'
  and c.relname in ('gigs', 'orders')
order by c.relname;
