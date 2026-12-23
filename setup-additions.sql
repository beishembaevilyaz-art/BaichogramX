-- Дополнения к setup.sql для Baichogram (выполни в SQL Editor Supabase ПОСЛЕ setup.sql)

-- 1. Реальное время: подключаем таблицы кRealtime
alter publication supabase_realtime add table posts;
alter publication supabase_realtime add table comments;
alter publication supabase_realtime add table auras;
alter publication supabase_realtime add table profiles;

-- 2. Время постановки Aura (для уведомлений "N мин назад")
alter table auras add column if not exists created_at timestamptz not null default now();

-- 3. Индексы для скорости
create index if not exists posts_uid_idx on posts(uid desc);
create index if not exists posts_created_idx on posts(created_at desc);
create index if not exists comments_post_idx on comments(post);
create index if not exists auras_post_idx on auras(post);

-- 4. (Опционально) Регистрация без подтверждения email:
--    Dashboard -> Authentication -> Sign In / Providers -> Email -> выключи "Confirm email"
