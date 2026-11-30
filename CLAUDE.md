# The James — contexto para o Claude

Site da banda (covers de classic rock e pop), live em https://www.thejames.com.br via GitHub Pages.
Setup completo e passos pendentes: ver README.md.

## Convenções
- HTML/CSS/JS puro, sem build. Deploy = push na `main` (~1 min).
- Um módulo JS por página em `js/`; cliente e helpers compartilhados em `js/db.js`.
- Toda a segurança está no Postgres (RLS + funções em `supabase/schema.sql`), nunca no front.
- UI em português; a banda é sempre "**a** The James" (artigo feminino).
- Identidade visual em `css/style.css` (tokens no `:root`): público = carmim
  #AF072A (do cartaz de show), backstage = âmbar de camarim #F0B43C
  (`body.banda`, com fundo fotográfico e fileira de lâmpadas de marquise).
- Cartazes de shows ficam em `media/banners_shows/` e são listados no manifesto
  `js/shows-data.js` (cartaz novo = salvar arquivo + acrescentar linha lá).
  Fotos profissionais em `media/photos/`; hero e faixas p&b derivados delas
  em `media/*.jpg`. Foto de cada integrante em `media/avatars/<usuario>.jpg`
  (usuário = slug do login); o backstage a mostra no dashboard e no perfil
  via `avatarEl` (`js/db.js`), com a inicial do nome como fallback.
- Scripts SQL que o admin roda no SQL Editor: `schema.sql` (instalação),
  `migracao-login-senha.sql`, `seed-repertorio.sql`, `update-spotify.sql`
  (os três últimos já rodados no banco de produção em 12/07/2026) e
  `adicionar-candidatas-votacao.sql` (coluna `poll_candidates.added_at` +
  função `add_poll_candidates`; rodar ANTES do deploy do front que a usa),
  `remover-rosanna-duplicada.sql` (merge da Rosanna duplicada + índice único
  `candidates_unicas` em `slugify(title), slugify(artist)`),
  `ajuste-encerrar-so-admin.sql` (já rodado em produção) e
  `ajuste-encerrar-sem-promover.sql` (novo `close_poll(uuid)` sem promoção ao
  repertório e sem desempate — encerrar só publica o ranking; rodar ANTES do
  deploy do front que o usa),
  `criar-setlists.sql` (Set Lists: tabelas `setlists`/`setlist_items`,
  colunas `songs.duration_sec`/`songs.energy`, `shows.setlist_id`; rodar
  ANTES do deploy do front que o usa) e
  `seed-duracao-energia.sql` (estimativas opcionais de duração/energia) e
  `criar-setlist-encouracado.sql` (set list do show de 26/06/2026 criada da
  setlist tocada + vínculo em `shows.setlist_id`) e
  `criar-agenda-disponibilidade.sql` (Agenda: `members.is_active`, tabelas
  `availability_windows`/`availability_marks`/`band_events` e funções
  `set_availability`, `add/remove_availability_window`,
  `promote_event_to_show`, `cancel/reopen_band_event`, `set_member_active`;
  rodar ANTES do deploy do front que a usa) e
  `ajuste-possivel-show.sql` (comentários de catálogo + mensagens de
  `promote_event_to_show` na nomenclatura "possível show"; sem mudança de
  lógica — rodar ANTES do deploy do front que o usa) e
  `criar-votacao-dez-2026.sql` (19 candidatas das sugestões de nov/2026 +
  votação "Novas músicas — dezembro/2026"; rodado em produção em 30/11/2026).
- Scripts para o SQL Editor do Supabase: nada de tabela temporária (nem
  `begin/commit`) atravessando comandos — o editor não as mantém entre
  comandos; pôr tudo num único bloco `do $$ … $$`. No SQL Editor `auth.uid()`
  é NULL, então RPCs que exigem integrante logado (`create_poll` etc.) não
  servem: inserir direto nas tabelas.
- O campo `spotify_url` de candidatas pode guardar link do YouTube quando não
  há faixa no Spotify; `spotifyAnchor` (`js/db.js`) troca o rótulo sozinho.

- Set Lists (`banda/setlists.html`): listas reutilizáveis do repertório com
  ordem, intervalos, mapa de energia (rampa âmbar `.e1`–`.e5` no CSS) e
  duração estimada. "Associar e aplicar" grava `shows.setlist_id` E copia as
  músicas para `show_songs` (a página Shows, a impressão e a setlist pública
  seguem lendo só `show_songs` — não mexer nisso sem re-sincronizar).
  Duração/energia das músicas são editadas no Repertório do backstage
  (helpers `fmtDur`/`parseDur` em `js/db.js`).

- Agenda (`banda/agenda.html`): calendário do semestre corrente (6 meses;
  a partir de junho/dezembro o semestre seguinte aparece embaixo) só com as
  datas que o admin liberou (`availability_windows`, sem sobreposição).
  Cada integrante marca ensaio e/ou show por dia; quando TODOS os
  `members.is_active` marcam o mesmo (dia, tipo), o banco cria o evento em
  `band_events` (match detectado em `set_availability`/`eval_band_event`
  com advisory lock — nunca no front). Para ensaio isso é confirmação; para
  show é só **possível show** (convenção: `status='confirmado'` + `show_id`
  NULL, documentada em `ajuste-possivel-show.sql`) — o show é confirmado
  pelo admin via `promote_event_to_show` (grava `show_id`, nasce
  `is_public=false`), e excluir o show regride o dia a possível show (FK
  `on delete set null`). Desmarcar antes de confirmar degrada o evento para
  `em_risco`. Cores: show confirmado = âmbar sólido ★, possível show =
  âmbar contornado ☆ (`.calday.match-show.possible`, `.tag.poss`,
  `.evicon.show.poss`), ensaio = verde ♪ (CSS `.calday`/`.dayblock`).
- Ferramentas do backstage com mais de um contexto usam abas (`.tabs`/`.tab`,
  ver Votações e Shows); tabelas têm cabeçalhos ordenáveis (`th.sortable`).
- Em módulos ES com `await` no topo: a carga inicial fica no FIM do arquivo
  (chamar antes das declarações `let` dá erro de TDZ — já quebrou a página
  de votações uma vez).
- Páginas do backstage são testáveis sem credenciais: sessão falsa no
  localStorage (`sb-<ref>-auth-token`) + Playwright interceptando
  `lpadlajkeqepdabitgvp.supabase.co` com um mock em memória. Suítes prontas
  em `testes-e2e/` (gitignored, só no Dropbox): subir
  `python -m http.server 8123 --bind 127.0.0.1` na raiz e rodar os `.py`
  com `PYTHONIOENCODING=utf-8`.

## Cuidados neste ambiente
- `git push` pode falhar com erro HTTP2 → usar `git -c http.version=HTTP/1.1 push`.
- O Supabase free tier PAUSA o projeto após ~1 semana sem atividade de API
  (aconteceu em 23/08/2026: host `lpadlajkeqepdabitgvp.supabase.co` vira
  NXDOMAIN e o backstage inteiro cai). Remédio: admin restaura no painel
  (supabase.com/dashboard → Restore project, ~2 min, dados preservados).
  Prevenção: `.github/workflows/keep-alive.yml` pinga a API REST 2x/semana
  (seg+qui); se a run ficar vermelha, o projeto provavelmente pausou de novo.
  ATENÇÃO: o ping NÃO bastou — pausou de novo entre 12 e 15/10/2026 com o
  ping dando HTTP 200 duas vezes por semana (causa não apurada; restaurado em
  30/11/2026). E o GitHub desativa o cron após 60 dias sem commits (aconteceu
  no fim de out/2026; reativar com `gh workflow enable keep-alive.yml`).
  Backstage fora do ar → primeiro checar o DNS do host e `gh run list`.
- `js/config.js` contém a anon key do Supabase — pública por design, não é segredo.
- Login do backstage é usuário + senha (Supabase Auth com e-mail sintético
  `<usuario>@thejames.local`; usuário = nome slugificado, senha inicial =
  telefone). Nada de e-mail/SMTP — magic link foi abandonado porque caixas
  corporativas Microsoft quarentenavam as mensagens. Integrantes são criados
  pelo admin com `admin_create_member` no SQL Editor.
