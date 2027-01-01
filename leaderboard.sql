-- Run once in the Supabase SQL Editor
create table public.scores (
  player uuid primary key,
  name text not null check (name ~ '^[A-Z][a-z]+ [A-Z][a-z]+ [0-9]{2}$'),
  mach int not null check (mach between 1 and 500),
  updated timestamptz not null default now()
);
create index on public.scores (mach desc, updated);
alter table public.scores enable row level security; -- no direct access

create function public.submit_score(p_player uuid, p_name text, p_mach int)
returns void language sql security definer set search_path = '' as $$
  insert into public.scores as s (player, name, mach) values (p_player, p_name, p_mach)
  on conflict (player) do update set mach = excluded.mach, updated = now()
  where excluded.mach > s.mach;
$$;

create function public.get_board(p_player uuid)
returns json language sql security definer set search_path = '' as $$
  select json_build_object(
    'top', coalesce((select json_agg(t) from (
      select name, mach, player = p_player as me from public.scores
      order by mach desc, updated limit 20) t), '[]'::json),
    'total', (select count(*) from public.scores),
    'mine', (select mach from public.scores where player = p_player),
    'rank', (select 1 + (select count(*) from public.scores o where o.mach > m.mach)
             from public.scores m where m.player = p_player));
$$;

create function public.delete_score(p_player uuid)
returns void language sql security definer set search_path = '' as $$
  delete from public.scores where player = p_player;
$$;

grant execute on function public.submit_score, public.get_board, public.delete_score to anon;
