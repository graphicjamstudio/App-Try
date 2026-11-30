-- Run this in Supabase SQL Editor.
create table if not exists public.allowed_emails (
  email text primary key
);
alter table public.allowed_emails enable row level security;
-- A signed-in user can see only their own allow-list row; this makes the task policies work without exposing the other email.
create policy "users can check their own allow-list entry"
on public.allowed_emails for select
using (lower(email)=lower(auth.jwt()->>'email'));
-- The allow-list is intentionally not readable by normal users.
create table if not exists public.wedding_tasks (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  section text not null check (section in ('common','groom','bride')),
  parent_id uuid references public.wedding_tasks(id) on delete cascade,
  status text not null default 'Yet to start' check (status in ('Yet to start','In progress','To discuss','Completed','Discarded')),
  notes text not null default '',
  deadline date,
  created_at timestamptz not null default now()
);
alter table public.wedding_tasks enable row level security;
create policy "approved emails can access tasks"
on public.wedding_tasks for all
using (exists(select 1 from public.allowed_emails a where lower(a.email)=lower(auth.jwt()->>'email')))
with check (exists(select 1 from public.allowed_emails a where lower(a.email)=lower(auth.jwt()->>'email')));
-- Add the two users' email addresses (replace these placeholders):
insert into public.allowed_emails(email) values ('you@example.com'), ('fiancee@example.com');
-- Enable Realtime updates for this table:
alter publication supabase_realtime add table public.wedding_tasks;

-- If this database was created before deadlines were added, run this migration:
alter table public.wedding_tasks add column if not exists deadline date;
