create table public.app_settings (
  id text primary key default 'global' check (id = 'global'),
  theme text not null default 'default' check (theme in ('default','ocean','sage','lavender','sand','slate')),
  appearance text not null default 'light' check (appearance in ('light','dark')),
  font text not null default 'ibm' check (font in ('system','ibm','cairo','tajawal','noto','tahoma')),
  font_size text not null default 'medium' check (font_size in ('small','medium','large','xlarge')),
  density text not null default 'comfortable' check (density in ('comfortable','compact')),
  updated_by uuid references auth.users(id),
  updated_at timestamptz not null default now()
);

insert into public.app_settings (id)
values ('global')
on conflict (id) do nothing;

alter table public.app_settings enable row level security;
grant select, insert, update on public.app_settings to authenticated;

create policy app_settings_read_authenticated
on public.app_settings
for select to authenticated
using (true);

create policy app_settings_owner_manage
on public.app_settings
for all to authenticated
using (private.is_owner_admin())
with check (private.is_owner_admin());

alter publication supabase_realtime add table public.app_settings;
alter publication supabase_realtime add table public.category_groups;
alter publication supabase_realtime add table public.headcount_job_titles;
