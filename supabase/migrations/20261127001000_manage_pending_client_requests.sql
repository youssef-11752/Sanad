create or replace function public.update_pending_service_request(
  p_order_id uuid,
  p_address text,
  p_description text,
  p_visit_date date,
  p_time_slot text,
  p_scheduled_at timestamp with time zone
)
returns boolean
language plpgsql
security definer
set search_path = pg_catalog, public
as $function$
declare
  v_user_id uuid := auth.uid();
  v_issue_id uuid;
begin
  if v_user_id is null then
    raise exception 'not authenticated';
  end if;

  if coalesce(btrim(p_address), '') = '' then
    raise exception 'address is required';
  end if;
  if char_length(btrim(coalesce(p_description, ''))) < 5 then
    raise exception 'description must contain at least 5 characters';
  end if;
  if p_visit_date is null or p_scheduled_at is null then
    raise exception 'visit date and scheduled time are required';
  end if;
  if p_time_slot is null or p_time_slot not in (
    '٩–١١ صباحًا',
    '١١–١ ظهرًا',
    '٢–٤ مساءً',
    '٤–٦ مساءً',
    '٦–٨ مساءً'
  ) then
    raise exception 'invalid time slot';
  end if;

  select o.issue_id
  into v_issue_id
  from public.orders as o
  where o.id = p_order_id
    and o.user_id = v_user_id
    and o.status = 'pending'
  for update;

  if not found then
    raise exception 'pending request not found';
  end if;

  update public.orders
  set address = btrim(p_address),
      notes = btrim(p_description),
      scheduled_at = p_scheduled_at,
      updated_at = pg_catalog.now()
  where id = p_order_id
    and user_id = v_user_id
    and status = 'pending';

  if v_issue_id is not null then
    update public.issues
    set address = btrim(p_address),
        description = btrim(p_description),
        visit_date = p_visit_date,
        time_slot = p_time_slot,
        updated_at = pg_catalog.now()
    where id = v_issue_id
      and user_id = v_user_id
      and status = 'pending';

    if not found then
      raise exception 'pending request details not found';
    end if;
  end if;

  return true;
end;
$function$;

revoke all on function public.update_pending_service_request(
  uuid, text, text, date, text, timestamp with time zone
) from public, anon;
grant execute on function public.update_pending_service_request(
  uuid, text, text, date, text, timestamp with time zone
) to authenticated;

create or replace function public.cancel_pending_service_request(
  p_order_id uuid
)
returns boolean
language plpgsql
security definer
set search_path = pg_catalog, public
as $function$
declare
  v_user_id uuid := auth.uid();
  v_issue_id uuid;
begin
  if v_user_id is null then
    raise exception 'not authenticated';
  end if;

  select o.issue_id
  into v_issue_id
  from public.orders as o
  where o.id = p_order_id
    and o.user_id = v_user_id
    and o.status = 'pending'
  for update;

  if not found then
    raise exception 'pending request not found';
  end if;

  if v_issue_id is not null then
    update public.issues
    set status = 'cancelled',
        updated_at = pg_catalog.now()
    where id = v_issue_id
      and user_id = v_user_id
      and status = 'pending';

    if not found then
      raise exception 'pending request details not found';
    end if;
  end if;

  update public.orders
  set status = 'cancelled',
      updated_at = pg_catalog.now()
  where id = p_order_id
    and user_id = v_user_id
    and status = 'pending';

  return true;
end;
$function$;

revoke all on function public.cancel_pending_service_request(uuid)
  from public, anon;
grant execute on function public.cancel_pending_service_request(uuid)
  to authenticated;
