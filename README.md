# gitbombando ê¢â¬â Bombando no GitHub

<div align="center">
  <img src="capa/logo.svg" alt="ARCKHÉ AI" height="48" />
  <p><strong>ARCKHÉ AI</strong></p>
</div>


[![Bombando no GitHub](guia/assets/banner.jpg)](https://linnoff88-dev.github.io/

**ê°Å¸â¡Â§ê°Å¸â¡Â· [PortuguêÂªs](README.md) êÂ· ê°Å¸â¡Âºê°Å¸â¡Â¸ [English](README.en.md) êÂ· ê°Å¸â¡Âªê°Å¸â¡Â¸ [EspaêÂ±ol](README.es.md)**

## O que êÂ©

O gitbombando faz sozinho, todo dia, um reel vertical (9:16) chamado **Bombando no GitHub** (sai êÂ s 11h) e dois carrossêÂ©is de
Instagram: o **Top 10 do GitHub** (14h) e o **Top da êÂ¡rea** (18h, uma êÂ¡rea por dia da semana). O reel mostra os 10 projetos que mais
ganharam estrelas no GitHub naquele dia, em contagem regressiva do #10 ao #1. Cada projeto aparece num cartêÂ£o com a posiêÂ§êÂ£o,
a foto do dono, o que ele faz em portuguêÂªs simples e o nêÂºmero de estrelas, com um contador e um grêÂ¡fico embaixo. O avatar do
Nei apresenta tudo com chamada forte e fecha pedindo um comentêÂ¡rio. Aos domingos sai tambêÂ©m o Top 10 da semana, e no dia 1êÂº o
do mêÂªs. O vêÂ­deo vai para o YouTube (canal lives4), para o Instagram e o TikTok @ARCKHê.tds, para o bot do Nei e para um têÂ³pico fixo
do grupo ARCKHê.TOOLS no Telegram. Os carrossêÂ©is vêÂ£o para o Instagram e o TikTok @ARCKHê.tds e para um têÂ³pico fixo do grupo
ARCKHê.DEV no Telegram. êâ° para quem quer saber o que estêÂ¡ bombando em tecnologia sem ler inglêÂªs nem cêÂ³digo. Roda na mêÂ¡quina do ARCKHê
(Python, Node, Codex, Claude Code e a assinatura do HeyGen).

## Controle de IA por etapa

O motor, modelo e esforêÂ§o de cada etapa ficam em `auto/ia.yaml`, exclusivos deste projeto.
Veja com `./ia ver`; altere, por exemplo, com `./ia configurar roteiro --modelo claude-opus-5-5 --esforco medium`.
Para trocar texto/visêÂ£o para Codex: `./ia configurar roteiro --tipo assinatura --motor codex --modelo gpt-6.1-sol --esforco medium`.
Confira com `./ia validar` (sem chamadas de IA). InstruêÂ§êÂµes e limites: [auto/IA.md](auto/IA.md).
As cinco opêÂ§êÂµes estêÂ£o documentadas com `#` no prêÂ³prio YAML: assinaturas Claude/Codex e APIs Anthropic/OpenAI/OpenRouter. A **API Anthropic estêÂ¡ ativa nos crons para texto e revisêÂ£o**, conforme autorizaêÂ§êÂ£o do Nei; OpenAI/OpenRouter seguem desativadas. Capa permanece Codex; Metricool usa Codex por assinatura/MCP (Claude tambêÂ©m pode ser selecionado). Os testes reais de roteiro passaram com API Anthropic e assinatura Codex; detalhes em [auto/IA.md](auto/IA.md).

## ê°Å¸ââ Guia de uso

Guia completo (landing + passo a passo): **https://linnoff88-dev.github.io/

---

## O processo, do inêÂ­cio ao fim (13 passos)

ê°Å¸Â§Â  = sessêÂ£o com o Nei (gasta tokens) êÂ· ê¢Å¡â¢ê¯Â¸Â = script/timer (zero token) êÂ· ê°Å¸Â¤â = `claude -p` curto (sessêÂ£o nova)

| # | Passo | Comando / o que acontece | Quem |
|---|---|---|---|
| 0 | Retrato das estrelas | timer `gitbombando-retrato` de hora em hora: `coleta/retrato.py` guarda as estrelas dos projetos em alta em `historico/estrelas.jsonl` (vira a curva dos grêÂ¡ficos) | ê¢Å¡â¢ê¯Â¸Â |
| 1 | Agenda | timer `gitbombando.timer` êÂ s **09:00** ê¢â â `auto/rodar.sh <dia>` (gera com o estêÂºdio do HeyGen livre): o dia sempre, publicado êÂ s **11:00** (`GB_PUBLICAR_AS`); no domingo, depois dele, a semana e, no dia 1êÂº, o mêÂªs, que saem assim que ficam prontos (comeêÂ§o da tarde) | ê¢Å¡â¢ê¯Â¸Â |
| 2 | Coleta | `coleta/trending.py <pasta> dia\|semana\|mes`: pêÂ¡gina do GitHub Trending + API do GitHub (descriêÂ§êÂ£o, README, linguagem, estrelas, foto do dono); Top 10 ordenado pelas estrelas ganhas ê¢â â `pesquisa/top10.json`; com menos de 10 no Trending espera atêÂ© 1 h e, se ainda faltar, segue com Top N (mêÂ­nimo 5) | ê¢Å¡â¢ê¯Â¸Â |
| 3 | Roteiro | `claude -p` com `auto/roteiro.md` escreve `ficha.yaml`: gancho sensacionalista com o fato mais forte, panorama, #10 ê¢â â #1, pergunta final | ê°Å¸Â¤â |
| 4 | PortêÂ£o do roteiro | `python3 gb.py checar <pasta>`: N+3 partes na ordem (13 no Top 10), projetos certos, 1.300ê¢â¬â2.500 caracteres, manchete ê¢â°Â¤ 6 palavras, sem algarismo na fala, "vocêÂª", CTA sêÂ³ ARCKHê AI | ê¢Å¡â¢ê¯Â¸Â |
| 5 | Avatar + imagens | `gb.py fazer`: fala ao estêÂºdio do HeyGen (assinatura; autorizaêÂ§êÂ£o em pêÂ© do Nei, 28/10/2026) e, ao mesmo tempo, capa com a manchete (Codex), ranking, 10 cartêÂµes e a imagem padrêÂ£o do ARCKHê AI | ê¢Å¡â¢ê¯Â¸Â |
| 6 | Montagem | tempo de cada palavra (Whisper), ritmo (~182 palavras/min, pausa antes do #1), cena com contador e grêÂ¡fico em cada projeto, render no motor de telejornal | ê¢Å¡â¢ê¯Â¸Â |
| 7 | RevisêÂ£o | `claude -p` com `auto/revisor.md` lêÂª a folha de 18 quadros: aprovado segue; reprovado para e avisa no v3 | ê°Å¸Â¤â |
| 8 | Publicar | `gb.py publicar`: YouTube **lives4** (yt-pubx, têÂ­tulo com #Shorts, links dos 10 na descriêÂ§êÂ£o) ê¢â â bot **v3** ê¢â â têÂ³pico fixo **BOMBANDO NO GITHUB** no ARCKHê.TOOLS | ê¢Å¡â¢ê¯Â¸Â |
| 8b | Metritds | `auto/metritds.sh <pasta>`: sobe o vêÂ­deo na release `social` do repo e agenda (agora + 10 min) no **Instagram + TikTok ARCKHê.tds** (marca do lives4) pelo Metricool da conta linnoff88-dev (conector `metricool-linnoff88-dev`, via `claude -p`); dia ~11:10, semana 13:00, mêÂªs 15:00; aviso azul no v3 | ê°Å¸Â¤â |
| 9 | Guardar | git commit + push (roteiro, dados e histêÂ³rico; mêÂ­dia fica fora) | ê¢Å¡â¢ê¯Â¸Â |
| 10 | Carrossel Top 10 | timer `gitbombando-carrossel-top10` êÂ s 12:45 ê¢â â `auto/carrossel.sh <dia> top10` (publica êÂ s **14:00**): reusa a coleta do vêÂ­deo; `claude -p` com `carrossel/textos.md` escreve gancho, "o que êÂ©", 2 benefêÂ­cios e o fluxo de cada um; print de cada projeto tirado do README (`carrossel/prints.py`); 12 slides 1080êâ1350 (`carrossel/render.mjs`); portêÂ£o do texto e do desenho; revisor `claude -p` (`carrossel/revisor.md`) | ê¢Å¡â¢ê¯Â¸Âê°Å¸Â¤â |
| 11 | Carrossel da êÂ¡rea | timer `gitbombando-carrossel-area` êÂ s 16:45 ê¢â â `auto/carrossel.sh <dia> area` (publica êÂ s **18:00**): `carrossel/area.py` busca no GitHub os repositêÂ³rios da êÂ¡rea do dia criados nos êÂºltimos 120 dias, ordenados por estrelas por dia, sem repetir as êÂºltimas 8 semanas e sem conteêÂºdo adulto; depois o mesmo caminho do passo 10 com 8 projetos | ê¢Å¡â¢ê¯Â¸Âê°Å¸Â¤â |
| 12 | Publicar o carrossel | `carrossel/carrossel.py publicar`: êÂ¡lbum no têÂ³pico fixo **BOMBANDO NO GITHUB - CarrossêÂ©is diêÂ¡rios** do **ARCKHê.DEV** (Telegram) ê¢â â carrossel no Instagram + fotos no TikTok **ARCKHê.tech** (marca FTD = lives3, desde 09/11/2026; Metricool, agora + 10 min, legenda sem link) ê¢â â aviso azul no v3 ê¢â â git. Reprovado = nêÂ£o publica e avisa no v3 | ê¢Å¡â¢ê¯Â¸Âê°Å¸Â¤â |

Teste sem publicar: `ED=/tmp/teste-video AVATAR_DE=<avatar.mp4> SEM_YT=1 SEM_BOT=1 SEM_TG=1 SEM_METRI=1 SEM_GIT=1 GB_SEM_HISTORICO=1 auto/rodar.sh 2026-10-28 dia`.
Carrossel sem publicar: `ED=/tmp/teste SEM_TG=1 SEM_METRI=1 SEM_BOT=1 SEM_GIT=1 auto/carrossel.sh 2026-11-04 area`
(`RASCUNHO=1` no lugar de `SEM_METRI=1` agenda no Metricool como rascunho).
Pular um dia: linha `AAAA-MM-DD` (ou `AAAA-MM-DD semana`, `AAAA-MM-DD carrossel`, `AAAA-MM-DD carrossel-top10`, `AAAA-MM-DD carrossel-area`) em `auto/pular.txt`.

## InstalaêÂ§êÂ£o dos timers (uma vez)

```bash
cp auto/systemd/gitbombando* ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now gitbombando-retrato.timer gitbombando.timer gitbombando-carrossel-top10.timer gitbombando-carrossel-area.timer
```

## O que aparece no vêÂ­deo

- **Capa (quadro 0):** chamada grande "TOP 10 DO GITHUB" no alto + manchete de atêÂ© 6 palavras desenhada pelo Codex, com o nêÂºmero mais forte do dia em amarelo.
- **Panorama:** os 10 em barras (estrelas ganhas) e a soma num contador.
- **Cada projeto:** cartêÂ£o com `#posiêÂ§êÂ£o`, foto do dono, nome, o que faz em portuguêÂªs, linguagem, total de estrelas e data de
  criaêÂ§êÂ£o. Embaixo, o contador das estrelas ganhas chegando ao nêÂºmero no instante em que êÂ© dito e o grêÂ¡fico: a curva por hora
  (dia) ou por dia (semana/mêÂªs) quando jêÂ¡ hêÂ¡ retratos, ou "antes êâ agora" com o crescimento em %.
- **Fecho:** pergunta em caixa vermelha, o gesto do comentêÂ¡rio sendo digitado e a pêÂ­lula ARCKHê AI.

## Os carrossêÂ©is

- **Capa:** mosaico com os prints dos projetos, "TOP 10 DO GITHUB HOJE" (ou "TOP 8" + a êÂ¡rea), uma manchete de atêÂ© 6 palavras e
  a soma das estrelas.
- **Um slide por projeto** (do #1 em diante): posiêÂ§êÂ£o, nome, gancho de 2 linhas, o print do README com as estrelas ganhas, "O que
  êÂ©", 2 benefêÂ­cios, "como usa" em 3 passos e o link do repositêÂ³rio com o total de estrelas.
- **Fecho:** "os links estêÂ£o na legenda", a lista dos projetos, a agenda do dia e ARCKHê AI. A legenda traz os links.
- **êÂreas:** segunda agentes de IA êÂ· terêÂ§a Claude Code e MCP êÂ· quarta IA para vêÂ­deo e imagem êÂ· quinta seguranêÂ§a êÂ· sexta
  automaêÂ§êÂ£o êÂ· sêÂ¡bado dev web e apps êÂ· domingo IA no seu PC (`carrossel/area.py`, `AREAS`).

## Fontes e limites

- SêÂ³ a pêÂ¡gina github.com/trending e a API do GitHub. A lista de stargazers da API responde 404 desde 2026, por isso a curva
  nasce dos retratos de hora em hora do prêÂ³prio projeto.
- O Top 10 êÂ© ordenado pelas estrelas ganhas no perêÂ­odo (a ordem da pêÂ¡gina do Trending mistura outros sinais).

LicenêÂ§a MIT.

---

<div align="center">
  <img src="capa/logo.svg" alt="ARCKHÉ AI" height="32" />
  <p><strong>ARCKHÉ AI</strong></p>
</div>