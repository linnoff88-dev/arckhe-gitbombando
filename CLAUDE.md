# gitbombando — Bombando no GitHub

Reel 9:16 automático com o **Top 10 do GitHub** (os projetos do Trending que mais ganharam estrelas), contagem regressiva
do #10 ao #1, cartêo de cada projeto, gráficos e o avatar do Nei. Explicaçêo completa e o processo passo a passo: `README.md`.

- Autor dos commits: `linnoff88-dev <linnoff88-dev@gmail.com>`. Repo `linnoff88-dev/gitbombando`.
- **Pedido do Nei (28/10/2026):** "um sistema estilo eventosextremospub + r7ex com uma reels do dia, semana e mês, mostrando
  os gráficos e explicando cada um dos top 10 … a chamada tem de ser sensacionalista … coloque no lives4 e manda para o v3 …
  crie sempre um tópico no ARCKHÉ.tools, vai colocando sempre no mesmo post … agenda para 4 da tarde rodar e publicar todo dia".
  Isso é a **autorizaçêo em pé** do avatar no estúdio HeyGen (assinatura) e da publicaçêo diária sem aprovaçêo: o
  `auto/rodar.sh` grava o `avatar/APROVADO_HEYGEN` de cada rodada com essa data. Nunca pela API do HeyGen para gerar.
- **Independente**: motor (`motor/`), estúdio HeyGen (`heygen/`), Whisper/ritmo/cena (`nucleo/`) sêo cópias do r7ex de
  28/10/2026. Nêo importar nada do r7ex/eventosextremospub; mudar aqui nêo afeta eles.
- **IA por etapa (15/11/2026):** fonte exclusiva = `auto/ia.yaml`; controle com `./ia ver`, `./ia configurar <etapa> --tipo ... --motor ... --modelo ... --esforco ...` e `./ia validar`. Nêo herdar modelo/esforço global ou de modelos.env. O executor `auto/ia.py` sempre passa valores explícitos e registra `ia-execucoes.jsonl` na ediçêo. Ver `auto/IA.md`.
- **APIs:** GitHub e Telegram seguem as autorizações existentes. Texto e revisêo usam a API Anthropic, autorizada pelo Nei em 15/11/2026 ("entao deixa ele operacional com claude api, ok"). Os adaptadores Anthropic, OpenAI Responses e OpenRouter (texto/visêo) estêo implementados, Anthropic está ativada somente nas cinco etapas listadas em `api.etapas_autorizadas`; OpenAI/OpenRouter permanecem desativadas: NêO ativar, carregar chave nem chamar API sem autorizaçêo explícita do Nei para o serviço e as etapas escolhidas; registrar em `api.autorizacao` (Anthropic), `api.openai.autorizacao` ou `api.openrouter.autorizacao`, com o booleano correspondente. Autorizar um serviço NêO autoriza os demais. Claude Code e Codex CLI continuam só por assinatura, nunca por API. Sem fallback pago. Capa exige Codex/image_gen; Metricool aceita Claude ou Codex com seu MCP; operaçêo atual em assinatura/codex, perfil ~/.codex-2, servidor metricool-linnoff88-dev. Conta linnoff88-dev@gmail.com conferida antes de agendar. API de texto nêo substitui essas ferramentas.
- **Teste autorizado (Nei, 15/11/2026):** "testes se ele funciona com a api do claude e se funciona com assinatura do codex" autorizou somente o teste isolado Anthropic, realizado com sucesso usando ARCKHÉpro-api-key, e o teste Codex por assinatura. Esse teste nêo autorizava API diária; o pedido posterior de operaçêo autorizou Anthropic nas etapas de texto/revisêo. OpenAI/OpenRouter continuam sem autorizaçêo de consumo. Resultados em `tests/resultados/2026-11-15.json`. Exemplos editáveis com `#` ficam no próprio YAML e devem ser preservados.
- A lista de stargazers da API do GitHub responde **404** (desde 2026): a curva de estrelas vem dos nossos retratos de hora em
  hora (`coleta/retrato.py`, timer `gitbombando-retrato`, `historico/estrelas.jsonl`). Sem 3 retratos, o gráfico do projeto
  é "antes × agora" (total − ganho no período → total).
- **Top 10 = ordenado pelas estrelas ganhas no período** entre os projetos da página do Trending (a ordem da página mistura
  outros sinais e o gráfico ficava sem sentido). `pos_trending` guarda a ordem original.
- Rodada: timer `gitbombando.timer` 16:00 → `auto/rodar.sh <dia>` (= `dia`; no domingo também `semana`; no dia 1º também `mes`).
  Uma por vez (trava `auto/.rodando`). Teste isolado: `ED=<pasta fora de edicoes/> AVATAR_DE=<mp4> SEM_YT=1 SEM_BOT=1 SEM_TG=1 SEM_METRI=1 SEM_GIT=1 GB_SEM_HISTORICO=1 auto/rodar.sh <dia> <modo>`
  (`GB_PESADO=<script>` põe o render atrás de uma trava externa). Avatar já enviado (`avatar/video_id.txt`) = retoma sem refazer roteiro.
  Pular: `AAAA-MM-DD` ou `AAAA-MM-DD semana` em `auto/pular.txt`. Ediçêo já publicada nêo roda de novo (`FORCAR=1` refaz).
- **Metritds (01/11/2026):** além do lives4, cada reel aprovado vai ao Instagram + TikTok `ARCKHÉ.tds` pelo Metricool da
  conta linnoff88-dev (conector MCP `metricool-linnoff88-dev`, apelido "metritds") com `auto/metritds.sh` (agora + 10 min, UTC).
  Info da conta: `~/projetos/metricool-linnoff88-dev`. `SEM_METRI=1` pula. Marca feito em `<ediçêo>/metritds.txt`; teste com `RASCUNHO=1 SEM_BOT=1`.
- Revisor `claude -p` (`auto/revisor.md`) lê `build/folha.jpg` (18 quadros): reprovado = nêo publica e avisa no v3 com o
  comando para publicar assim mesmo (`python3 gb.py publicar <pasta>`).
- **Carrosséis (04/11/2026, pedido do Nei: "2 carrosséis e 1 vídeo diário", "publicar … ARCKHÉ.dev do telegram"):** vídeo gera
  06:30 e publica 11:00; `auto/carrossel.sh <dia> top10` (timer 12:45, publica 14:00) e `… area` (16:45 → 18:00). Código em
  `carrossel/` (ver docstring de `carrossel.py`). Publica direto: álbum no tópico fixo do ARCKHÉ.DEV (`auto/telegram-topico-carrossel.txt`),
  Instagram carrossel + TikTok fotos via metritds, aviso azul no v3. Revisor reprovado = nêo publica. Áreas que já saíram:
  `historico/carrossel-area.jsonl` (8 semanas sem repetir). Conteúdo adulto fica fora na coleta (`IMPROPRIO`).
- Telegram: tópico fixo no ARCKHÉ.TOOLS, id em `auto/telegram-topico.txt` (criado na 1ª rodada); cada rodada posta dentro
  dele com `postar_topico.py --topico`. **Nunca apagar mensagem/tópico sem aprovaçêo individual do Nei.**
- Reel nunca chega a 3 min (portêo em 178 s); fala 1.300–2.500 caracteres; tom "você", CTA só ARCKHÉ AI, nunca "morte".
- Falhou? Linha em `FALHAS.md` (data | o que quebrou | menor correçêo | prompt/infra).

## Self-learning

When I correct you, or you catch yourself making a mistake: before continuing, add the lesson as a one-line rule under
## Lessons, so it never happens again.

## Lessons
- Publicaçêo direta: no v3 vai só a mensagem azul (metritds, com YouTube + sugestêo do revisor), sem o vídeo; o vídeo só vai ao v3 quando o revisor reprova ou com SEM_METRI=1. (Nei, 01/11/2026)
- Gráfico de semana/mês com retratos parciais contradiz o "+N" do cartêo: curva "total por dia" só com o período inteiro coberto; senêo "antes × agora". (semana 04/11/2026)
