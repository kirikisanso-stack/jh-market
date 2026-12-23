-- JH MARKET: восстановление и назначение ролей администраторов.
-- Выполнить в Supabase -> SQL Editor -> New query -> Run.
-- Сначала оба аккаунта должны существовать в Authentication -> Users.
-- Этот запрос создаёт/обновляет профили на основе auth.users и назначает роли по email.

insert into public.profiles (id, email, full_name, phone, role, updated_at)
select
  u.id,
  u.email,
  coalesce(u.raw_user_meta_data->>'full_name', ''),
  coalesce(u.raw_user_meta_data->>'phone', ''),
  case
    when lower(u.email) = lower('kirikisanso@gmail.com') then 'OWNER'
    when lower(u.email) = lower('alievbaas2@gmail.com') then 'ADMIN'
  end,
  now()
from auth.users u
where lower(u.email) in (lower('kirikisanso@gmail.com'), lower('alievbaas2@gmail.com'))
on conflict (id) do update set
  email = excluded.email,
  role = excluded.role,
  updated_at = now();

-- Проверка результата: должны быть две строки с ролями OWNER и ADMIN.
select email, role from public.profiles
where lower(email) in (lower('kirikisanso@gmail.com'), lower('alievbaas2@gmail.com'))
order by email;
