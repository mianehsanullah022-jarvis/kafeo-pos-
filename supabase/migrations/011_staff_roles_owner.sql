-- KAFEO POS update 11: dedicated order-taker logins and owner account mapping.
-- Run once in Supabase SQL Editor after the Owner email exists in Authentication → Users.
-- Safe to re-run.
alter table public.profiles drop constraint if exists profiles_role_check;
alter table public.profiles
  add constraint profiles_role_check
  check (role in ('owner', 'cashier', 'order_taker', 'kitchen', 'rider'));

insert into public.profiles (id, name, role, active)
select id, 'Ehsanullah', 'owner', true
from auth.users
where lower(email) = lower('mianehsanullah022@gmail.com')
on conflict (id) do update
set name = excluded.name,
    role = 'owner',
    active = true;
