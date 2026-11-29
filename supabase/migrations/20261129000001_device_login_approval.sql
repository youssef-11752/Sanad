create table if not exists public.trusted_login_devices (
  user_id uuid not null references auth.users(id) on delete cascade,
  device_id uuid not null,
  device_name text not null,
  created_at timestamptz not null default pg_catalog.now(),
  last_seen_at timestamptz not null default pg_catalog.now(),
  primary key (user_id, device_id)
);

create table if not exists public.device_login_requests (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  requesting_device_id uuid not null,
  requesting_device_name text not null,
  status text not null default 'pending'
    check (status in ('pending', 'approved', 'rejected', 'expired')),
  created_at timestamptz not null default pg_catalog.now(),
  expires_at timestamptz not null,
  decided_by_device_id uuid
);

create unique index if not exists device_login_requests_one_pending_per_device
  on public.device_login_requests (user_id, requesting_device_id)
  where status = 'pending';

create index if not exists device_login_requests_user_status_expiry
  on public.device_login_requests (user_id, status, expires_at);

alter table public.trusted_login_devices enable row level security;
alter table public.device_login_requests enable row level security;

revoke all on public.trusted_login_devices from anon, authenticated;
revoke all on public.device_login_requests from anon, authenticated;
grant select on public.device_login_requests to authenticated;

drop policy if exists "Users can view their device login requests"
  on public.device_login_requests;
create policy "Users can view their device login requests"
  on public.device_login_requests
  for select
  to authenticated
  using (user_id = (select auth.uid()));

create or replace function public.start_device_login(
  p_device_id uuid,
  p_device_name text
)
returns jsonb
language plpgsql
security definer
set search_path = pg_catalog, public, auth
as $function$
declare
  v_user_id uuid := auth.uid();
  v_request public.device_login_requests%rowtype;
  v_device_name text := left(btrim(coalesce(p_device_name, '')), 80);
begin
  if v_user_id is null then
    raise exception 'not authenticated';
  end if;
  if p_device_id is null or v_device_name = '' then
    raise exception 'device id and name are required';
  end if;

  perform 1 from auth.users where id = v_user_id for update;

  update public.device_login_requests
  set status = 'expired'
  where user_id = v_user_id
    and requesting_device_id = p_device_id
    and status = 'pending'
    and expires_at <= pg_catalog.now();

  if exists (
    select 1
    from public.trusted_login_devices
    where user_id = v_user_id and device_id = p_device_id
  ) then
    update public.trusted_login_devices
    set device_name = v_device_name,
        last_seen_at = pg_catalog.now()
    where user_id = v_user_id and device_id = p_device_id;
    return pg_catalog.jsonb_build_object('status', 'approved');
  end if;

  select *
  into v_request
  from public.device_login_requests
  where user_id = v_user_id
    and requesting_device_id = p_device_id
    and status = 'pending'
  for update;

  if found then
    return pg_catalog.jsonb_build_object(
      'status', 'pending',
      'request_id', v_request.id,
      'expires_at', v_request.expires_at
    );
  end if;

  if not exists (
    select 1 from public.trusted_login_devices where user_id = v_user_id
  ) then
    insert into public.trusted_login_devices (
      user_id, device_id, device_name
    )
    values (v_user_id, p_device_id, v_device_name);
    return pg_catalog.jsonb_build_object('status', 'approved');
  end if;

  insert into public.device_login_requests (
    user_id,
    requesting_device_id,
    requesting_device_name,
    expires_at
  )
  values (
    v_user_id,
    p_device_id,
    v_device_name,
    pg_catalog.now() + interval '1 minute'
  )
  returning * into v_request;

  if pg_catalog.to_regclass('public.notifications') is not null then
    execute
      'insert into public.notifications (user_id, type, order_id, data) '
      'values ($1, $2, null, $3)'
    using
      v_user_id,
      'device_login_attempt',
      pg_catalog.jsonb_build_object(
        'device_name', v_device_name,
        'request_id', v_request.id
      );
  end if;

  return pg_catalog.jsonb_build_object(
    'status', 'pending',
    'request_id', v_request.id,
    'expires_at', v_request.expires_at
  );
end;
$function$;

create or replace function public.respond_to_device_login(
  p_request_id uuid,
  p_device_id uuid,
  p_approved boolean
)
returns text
language plpgsql
security definer
set search_path = pg_catalog, public, auth
as $function$
declare
  v_user_id uuid := auth.uid();
  v_request public.device_login_requests%rowtype;
  v_status text;
begin
  if v_user_id is null then
    raise exception 'not authenticated';
  end if;
  if p_request_id is null or p_device_id is null or p_approved is null then
    raise exception 'request, device and decision are required';
  end if;

  perform 1 from auth.users where id = v_user_id for update;

  if not exists (
    select 1
    from public.trusted_login_devices
    where user_id = v_user_id and device_id = p_device_id
  ) then
    raise exception 'device is not trusted';
  end if;

  select *
  into v_request
  from public.device_login_requests
  where id = p_request_id and user_id = v_user_id
  for update;

  if not found then
    raise exception 'login request not found';
  end if;

  if v_request.status <> 'pending' then
    return v_request.status;
  end if;

  if v_request.expires_at <= pg_catalog.now() then
    update public.device_login_requests
    set status = 'expired',
        decided_by_device_id = p_device_id
    where id = p_request_id;
    return 'expired';
  end if;

  v_status := case when p_approved then 'approved' else 'rejected' end;

  update public.device_login_requests
  set status = v_status,
      decided_by_device_id = p_device_id
  where id = p_request_id;

  if p_approved then
    insert into public.trusted_login_devices (
      user_id, device_id, device_name
    )
    values (
      v_user_id,
      v_request.requesting_device_id,
      v_request.requesting_device_name
    )
    on conflict (user_id, device_id)
    do update set
      device_name = excluded.device_name,
      last_seen_at = pg_catalog.now();
  end if;

  return v_status;
end;
$function$;

revoke all on function public.start_device_login(uuid, text)
  from public, anon;
grant execute on function public.start_device_login(uuid, text)
  to authenticated;

revoke all on function public.respond_to_device_login(uuid, uuid, boolean)
  from public, anon;
grant execute on function public.respond_to_device_login(uuid, uuid, boolean)
  to authenticated;

do $block$
begin
  if exists (
    select 1 from pg_catalog.pg_publication where pubname = 'supabase_realtime'
  ) and not exists (
    select 1
    from pg_catalog.pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'device_login_requests'
  ) then
    alter publication supabase_realtime
      add table public.device_login_requests;
  end if;
end;
$block$;
