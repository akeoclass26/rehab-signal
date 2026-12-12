create schema if not exists private;
revoke all on schema private from public;
grant usage on schema private to anon, authenticated;
alter function public.is_demo_user(uuid) set schema private;
revoke execute on function private.is_demo_user(uuid) from public;
grant execute on function private.is_demo_user(uuid) to anon, authenticated;
