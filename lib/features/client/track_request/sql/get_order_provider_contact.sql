-- Run this once in the Supabase SQL editor.
--
-- Why it is needed: the client can only read his own row in public.users (RLS),
-- so the app can't read the provider's phone directly. This function returns the
-- provider's name and phone ONLY to the client who owns the order, and only
-- while the order is not cancelled.

create or replace function public.get_order_provider_contact(p_order_id uuid)
returns table (provider_name text, phone text)
language sql
stable
security definer
set search_path = pg_catalog, public
as $$
  select
    p.name::text,
    nullif(btrim(u.phone), '')::text
  from public.orders o
  join public.providers p on p.id = o.provider_id
  left join public.users u on u.id = p.id
  where o.id = p_order_id
    and o.user_id = auth.uid()
    and o.status <> 'cancelled';
$$;

revoke all on function public.get_order_provider_contact(uuid) from public, anon;
grant execute on function public.get_order_provider_contact(uuid) to authenticated;

-- To test the call button, give a provider a phone number, for example:
-- update public.users set phone = '01000000000' where id = '<provider uuid>';
