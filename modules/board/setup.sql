-- 關卡 4 留言板：全選複製，貼到 Supabase 的 SQL Editor，按 Run。只要跑一次。
-- 建立 messages 表、開啟 RLS（權限保護），只允許匿名「讀取」和「新增」，不能改也不能刪。

create table if not exists public.messages (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  author text check (author is null or char_length(author) <= 20),
  body text not null check (char_length(body) between 1 and 300)
);

alter table public.messages enable row level security;

drop policy if exists "board read" on public.messages;
create policy "board read" on public.messages
  for select to anon using (true);

drop policy if exists "board insert" on public.messages;
create policy "board insert" on public.messages
  for insert to anon with check (char_length(body) between 1 and 300);

grant select, insert on public.messages to anon;
