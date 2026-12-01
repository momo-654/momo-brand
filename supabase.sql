-- 협업 문의 저장 테이블
create table if not exists public.inquiries (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 50),
  company text check (char_length(company) <= 100),
  email text not null check (char_length(email) between 3 and 120),
  phone text check (char_length(phone) <= 30),
  type text check (char_length(type) <= 50),
  schedule text check (char_length(schedule) <= 100),
  message text not null check (char_length(message) between 1 and 3000),
  status text not null default 'new'
);

alter table public.inquiries enable row level security;

-- 방문자는 문의 등록(insert)만 가능, 조회/수정/삭제 불가
drop policy if exists "anyone can submit inquiry" on public.inquiries;
create policy "anyone can submit inquiry"
  on public.inquiries for insert
  to anon, authenticated
  with check (status = 'new');

grant insert on public.inquiries to anon, authenticated;
