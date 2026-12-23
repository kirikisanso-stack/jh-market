JH MARKET — ИНСТРУКЦИЯ ПО ЗАПУСКУ

1. СОЗДАЙ ПРОЕКТ SUPABASE
- Открой https://supabase.com и создай новый проект.
- В Project Settings -> API скопируй Project URL и anon/public key.
- Открой index.html и вставь значения в SUPABASE_URL и SUPABASE_ANON_KEY.
- Никогда не вставляй service_role / secret key в HTML или GitHub.

2. СОЗДАЙ БАЗУ
- В Supabase открой SQL Editor -> New query.
- Вставь весь файл supabase-schema.sql и нажми Run.

3. СОЗДАЙ ДВА АККАУНТА НА САЙТЕ
Сначала зарегистрируй оба аккаунта через форму регистрации на сайте:
- kirikisanso@gmail.com — главный владелец OWNER.
- alievbaas2@gmail.com — администратор ADMIN.
Пароли задай отдельно и не используй пароль, который отправлялся в переписке.
Если включено подтверждение email, подтверди обе почты и войди в аккаунты.

4. НАЗНАЧЬ РОЛИ
После регистрации обоих аккаунтов открой Supabase -> SQL Editor -> New query и выполни:

update public.profiles set role='OWNER', updated_at=now()
where lower(email)=lower('kirikisanso@gmail.com');

update public.profiles set role='ADMIN', updated_at=now()
where lower(email)=lower('alievbaas2@gmail.com');

Проверь, что обе строки обновлены (для каждой должно быть UPDATE 1).
Выйди из аккаунта на сайте и войди снова. kirikisanso@gmail.com получит OWNER, alievbaas2@gmail.com — ADMIN.

5. РОЛИ В МАГАЗИНЕ
- OWNER: полный контроль, управление ролями сотрудников; роль владельца защищена.
- ADMIN: товары, заказы, аналитика и настройки магазина.
- MANAGER: просмотр заказов и изменение их статусов.
- CUSTOMER: покупки, профиль и история своих заказов.
Изменять роли через панель может только OWNER. Для назначения роли OWNER предусмотрен только первоначальный SQL-шаг в Supabase.

6. ПУБЛИКАЦИЯ
- Загрузи index.html в GitHub-репозиторий как index.html.
- Включи Settings -> Pages -> Deploy from branch -> main / root.
- Открой выданную GitHub Pages ссылку.

ВАЖНО О ТЕКУЩЕЙ ВЕРСИИ
- Аккаунты и заказы хранятся в Supabase.
- Каталог товаров и настройки сайта пока сохраняются локально в браузере устройства администратора, а не синхронизируются между устройствами.
- Изображения товаров сейчас сохраняются в localStorage; для полноценного магазина нужно подключить Supabase Storage и таблицу товаров.
- WhatsApp/Instagram можно изменить в панели, когда подключено соответствующее хранилище настроек (в этой версии настройки локальные).
- Не отправляй никому пароль, anon key вместе с другими секретами или service_role key.
