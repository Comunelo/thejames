-- =============================================================
-- The James — sugestões de nov/2026 + nova votação
-- Fonte: fixtures/2026_11_30_The_James_Repertorio_Sugestoes.txt
-- (20 linhas, 19 músicas: "Go Your Own Way" veio duas vezes, com dois
-- links do Andre — vira uma candidata só, com os dois links na nota).
--
-- O que faz, numa transação só (ou tudo ou nada):
--   1. cadastra as 19 músicas como candidatas (pula as que já existem);
--   2. abre uma votação nova só com essas 19.
--
-- Link: Spotify quando a faixa de estúdio foi localizada (12 músicas);
-- nas outras 7 fica o link do YouTube da planilha. O link do YouTube
-- original vai sempre na nota.
--
-- Rode UMA vez no SQL Editor. Rodar de novo não duplica nada: o script
-- para com erro porque as candidatas já estarão 'em_votacao'.
--
-- >>> AJUSTE ANTES DE RODAR, se quiser: título, vagas e prazo abaixo. <<<
-- =============================================================

begin;

create temp table _votacao_cfg on commit drop as
select
  'Novas músicas — dezembro/2026'::text        as titulo,
  5::int                                        as vagas,   -- nº de vencedoras = votos por integrante
  '2026-12-14 23:59:00-03'::timestamptz         as prazo;

create temp table _sugestoes on commit drop as
select * from (values
  ('It''s a Heartache', 'Bonnie Tyler',
   'https://open.spotify.com/track/2d10xpiRQMtRfMiIi8CNL9',
   'YouTube: https://youtu.be/bEOl38y8Nj8', 'Brenda', 'Brenda Menezes', '2026-11-14'::timestamptz),
  ('Sounds Like a Melody', 'Alphaville',
   'https://open.spotify.com/track/3GR5Qd34nif6bskCrhTZue',
   'YouTube: https://youtu.be/sUz2DK-ucWc', 'Brenda', 'Brenda Menezes', '2026-11-14'::timestamptz),
  ('Home at Last', 'Steely Dan',
   'https://www.youtube.com/results?search_query=Steely+Dan+Home+at+Last',
   'Sugestão de 16/11/2026 (sem link direto; busca no YouTube)', 'James', 'James Liberato', '2026-11-16'::timestamptz),
  ('Josie', 'Steely Dan',
   'https://www.youtube.com/results?search_query=Steely+Dan+Josie',
   'Sugestão de 16/11/2026 (sem link direto; busca no YouTube)', 'James', 'James Liberato', '2026-11-16'::timestamptz),
  ('Go Your Own Way', 'Fleetwood Mac',
   'https://open.spotify.com/track/07GvNcU1WdyZJq3XxP0kZa',
   'YouTube: https://youtu.be/qNM6IuA87eM (17/11) e https://youtu.be/p8Ojjn35kP8 (28/11)', 'Andre', 'Andre Johannpeter', '2026-11-17'::timestamptz),
  ('Dreams', 'Fleetwood Mac',
   'https://open.spotify.com/track/0ofHAoxe9vBkTCp2UQIavz',
   'Sugestão de 17/11/2026', 'James', 'James Liberato', '2026-11-17'::timestamptz),
  ('La Grange', 'ZZ Top',
   'https://open.spotify.com/track/0u6JFVn0KHHlidZxNL9gVE',
   'YouTube: https://www.youtube.com/watch?v=rG6b8gjMEkw', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('Hard to Handle', 'The Black Crowes',
   'https://www.youtube.com/watch?v=BRcs_OzQb14',
   'YouTube: https://www.youtube.com/watch?v=BRcs_OzQb14', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('6th Avenue Heartache', 'The Wallflowers',
   'https://www.youtube.com/watch?v=kXDiGtgPL6E',
   'YouTube: https://www.youtube.com/watch?v=kXDiGtgPL6E', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('Open Your Eyes', 'Snow Patrol',
   'https://www.youtube.com/watch?v=fk1Q9y6VVy0',
   'YouTube: https://www.youtube.com/watch?v=fk1Q9y6VVy0', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('D''yer Mak''er', 'Led Zeppelin',
   'https://open.spotify.com/track/5uUhS7XDkyycNa5FaNfPGT',
   'YouTube: https://www.youtube.com/watch?v=rwy07azI8nc', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('Ace of Spades', 'Motörhead',
   'https://open.spotify.com/track/3CIOopLwvyMvXk97ZEksKO',
   'YouTube: https://www.youtube.com/watch?v=3mbvWn1EY6g', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('Killing in the Name', 'Rage Against the Machine',
   'https://open.spotify.com/track/3FUS56gKr9mVBmzvlnodlh',
   'YouTube: https://www.youtube.com/watch?v=bWXazVhlyxQ', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('The Kids Aren''t Alright', 'The Offspring',
   'https://www.youtube.com/watch?v=7iNbnineUCI',
   'YouTube: https://www.youtube.com/watch?v=7iNbnineUCI', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('Overkill', 'Men at Work',
   'https://open.spotify.com/track/3iA4foXIFpekwHyma7pRs1',
   'YouTube: https://www.youtube.com/watch?v=RY7S6EgSlCI', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('Mystify', 'INXS',
   'https://open.spotify.com/track/7LV9R3L1YfTSoefglhUyPD',
   'YouTube: https://www.youtube.com/watch?v=26ELh7P2ZtA', 'Cláudio', 'Cláudio', '2026-11-26'::timestamptz),
  ('Rock and Roll', 'Led Zeppelin',
   'https://youtu.be/IbW5K2F1N28',
   'YouTube: https://youtu.be/IbW5K2F1N28', 'Andre', 'Andre Johannpeter', '2026-11-28'::timestamptz),
  ('A Rodar Mi Vida', 'Fito Páez',
   'https://open.spotify.com/track/24LCJ8C0D8kx6iplic9SDV',
   'YouTube: https://youtu.be/NuC3QMZ0HOU', 'Andre', 'Andre Johannpeter', '2026-11-28'::timestamptz),
  ('Under Pressure', 'Queen',
   'https://open.spotify.com/track/2nrG5UtAcqXbYttu7MXP1p',
   'YouTube: https://youtu.be/sK3DUUCegIY', 'Andre', 'Andre Johannpeter', '2026-11-28'::timestamptz)
) as v(title, artist, url, note, autor, autor_completo, posted);

-- 1) Candidatas (a mesma regra do índice candidates_unicas: título + artista
--    slugificados). Quem sugeriu é casado com members pelo usuário; se o
--    integrante não existir, a candidata fica sem autor.
insert into public.candidates (title, artist, spotify_url, note, suggested_by, created_at)
select s.title, s.artist, s.url, s.note,
       (select m.id from public.members m
         where m.username in (public.slugify(s.autor), public.slugify(s.autor_completo))
         limit 1),
       s.posted
from _sugestoes s
where not exists (
  select 1 from public.candidates c
  where public.slugify(c.title)  = public.slugify(s.title)
    and public.slugify(c.artist) = public.slugify(s.artist)
);

-- 2) Votação. Insere direto nas tabelas porque create_poll exige integrante
--    logado (auth.uid()), que não existe no SQL Editor; a lógica é a mesma.
do $$
declare
  v_cfg     record;
  v_ids     uuid[];
  v_presas  text;
  v_poll_id uuid;
begin
  select * into v_cfg from _votacao_cfg;

  -- Alguma das 19 já está em outra votação, aprovada ou arquivada? Para tudo.
  select string_agg(c.title || ' (' || c.status || ')', ', ')
    into v_presas
  from _sugestoes s
  join public.candidates c
    on public.slugify(c.title)  = public.slugify(s.title)
   and public.slugify(c.artist) = public.slugify(s.artist)
  where c.status <> 'sugerida';
  if v_presas is not null then
    raise exception 'Candidatas fora da caixa de sugestões — nada foi alterado: %', v_presas;
  end if;

  select array_agg(c.id) into v_ids
  from _sugestoes s
  join public.candidates c
    on public.slugify(c.title)  = public.slugify(s.title)
   and public.slugify(c.artist) = public.slugify(s.artist);

  if coalesce(array_length(v_ids, 1), 0) <> (select count(*) from _sugestoes) then
    raise exception 'Esperava % candidatas, encontrei %.',
      (select count(*) from _sugestoes), coalesce(array_length(v_ids, 1), 0);
  end if;
  if array_length(v_ids, 1) <= v_cfg.vagas then
    raise exception 'A votação precisa ter mais candidatas do que vagas.';
  end if;

  insert into public.polls (title, num_winners, deadline, created_by)
  values (v_cfg.titulo, v_cfg.vagas, v_cfg.prazo,
          (select id from public.members where is_admin order by created_at limit 1))
  returning id into v_poll_id;

  insert into public.poll_candidates (poll_id, candidate_id)
  select v_poll_id, unnest(v_ids);

  update public.candidates set status = 'em_votacao' where id = any(v_ids);
end $$;

commit;

-- Conferência: deve listar 19 candidatas 'em_votacao' na votação nova.
select p.title as votacao, p.num_winners as vagas,
       to_char(p.deadline at time zone 'America/Sao_Paulo', 'DD/MM/YYYY HH24:MI') as prazo,
       c.title, c.artist, m.name as sugerida_por, c.status
from public.polls p
join public.poll_candidates pc on pc.poll_id = p.id
join public.candidates c on c.id = pc.candidate_id
left join public.members m on m.id = c.suggested_by
where p.status = 'aberta'
order by p.created_at desc, c.created_at, c.title;
