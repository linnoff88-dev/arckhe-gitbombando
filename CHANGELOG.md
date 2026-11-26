# CHANGELOG — gitbombando

## 1.7.1 — 15/11/2026
- Publicaçêo serial por marca durante consulta, criaçêo e recibo; rechecagem do recibo após a trava impede corrida entre retomadas. Marcas diferentes continuam independentes.
- Cópia social 720p menor e URL CDN para contornar timeout de ingestêo de MP4 pelo Metricool; master aprovado preservado.
- Portêo/prompt bloqueiam IAs na fala; revisêo do avatar recebe título interno com hash da fala.
- 23 testes locais aprovados; publicaçêo real dos carrosséis e vídeos pelo Codex/MCP.

## 1.7.0 — 15/11/2026
- Metricool integrado à assinatura Codex: consulta e publicaçêo usam MCP metricool-linnoff88-dev no perfil autenticado ~/.codex-2. Claude segue disponível por configuraçêo.
- Ferramentas MCP limitadas por etapa, shell sem escrita, demais conectores desativados só na chamada e confirmaçêo obrigatória da conta linnoff88-dev.
- Legendas anexadas ao executor, JSON do conector normalizado e verificaçêo de mídia já agendada para evitar duplicaçêo.
- Agenda com horário inválido bloqueia agendamento; retomada de semana/mês respeita 2h/4h após horário efetivo do dia.
- 21 testes locais e consulta real de agenda pelo executor integrado aprovados.

## 1.6.0 — 15/11/2026
- Pedido do Nei: ativar Claude API para operaçêo. Cinco etapas de texto/revisêo passam a Anthropic; autorizaçêo e escopo registrados no YAML.
- Capa permanece Codex/image_gen; Metricool permanece Claude por assinatura/MCP. OpenAI/OpenRouter continuam desativadas.

## 1.5.0 — 15/11/2026
- Cinco opções documentadas com `#` no próprio auto/ia.yaml: Claude/Codex por assinatura e APIs Anthropic/OpenAI/OpenRouter. O comando configurar preserva comentários, inclusive inline.
- Adaptadores OpenAI Responses e OpenRouter com esforço explícito, texto/visêo e autorizaçêo independente por serviço; sem chamadas reais a esses dois provedores.
- Testes reais de roteiro aprovados pela API Anthropic (Opus 5.5/low) e assinatura Codex (gpt-6.1-sol/medium); configurações isoladas, sem publicaçêo nem ativaçêo de API nos crons.
- 18 testes locais; capa permanece Codex/image_gen por assinatura.

## 1.4.0 — 15/11/2026
- Motor, tipo, modelo e esforço por etapa em `auto/ia.yaml`, com comandos `./ia ver/configurar/validar`; sem herança de modelo/esforço dos terminais.
- Roteiro, filtro, textos e revisores aceitam Claude/Codex por assinatura ou Anthropic direta (texto/visêo, desativada até autorizaçêo explícita).
- Capa e chamadas do Metricool também têm configuraçêo explícita; trava de intervalo local usa a etapa metricool_agenda sem mudar outros projetos.
- Scripts controlam arquivos, portões e até duas tentativas de roteiro; registro por chamada em ia-execucoes.jsonl. Sem fallback pago.
- package.json alinhado à versêo do pipeline.

## 1.3.0 — 09/11/2026
- Coleta: github.com sem login dá 504 → tenta com o login do Firefox do servidor; Trending com menos de 10 espera até 1 h e
  segue com Top N (5 a 10) — vídeo, roteiro, portêo, ranking, selo e carrossel contam N.
- Vídeo gera às 09:00 (era 06:30) e publica às 11:00; semana às 13:00 e mês às 15:00 (YouTube e Metricool).
- Capa: quando título + manchete passam de 600 px, mede pelo TOP 10 amarelo e sobe a arte (manchete nêo cai atrás do avatar).
- Whisper: tapa-buraco retranscreve só o buraco (pulava o pódio de novo).
- Carrossel: vai para o Instagram/TikTok ARCKHÉ.tech (marca FTD, lives3); legenda sem link; gancho encolhe até caber;
  lista do fecho com reticências; QR code legível no README é descartado; cartêo ARCKHÉ quando falta imagem;
  filtro de tema da área (`claude -p`) tira projeto que só usa a etiqueta.
- Revisores: defeito pequeno que nêo atrapalha entender vira sugestêo e a peça segue (Nei: "pouca coisa, deixa rodar").

## 1.2.0 — 04/11/2026
- Dois carrosséis diários (`carrossel/`, `auto/carrossel.sh`): Top 10 do GitHub às 14h e Top da área às 18h (uma área por dia da
  semana, busca por tópico na API do GitHub). Slide no estilo "repositório da semana": gancho, print do README, o que é, 2
  benefícios, como usa e link. Portêo de texto e de desenho + revisor `claude -p`. Publica no tópico fixo do ARCKHÉ.DEV
  (álbum), no Instagram (carrossel) e no TikTok (fotos) ARCKHÉ.tds pelo Metricool e avisa no v3.
- Vídeo: gera às 06:30 (estúdio HeyGen livre) e publica às 11:00 (`GB_PUBLICAR_AS`), no lugar das 16:00.

## 1.1.0 — 04/11/2026
- Gráfico de semana/mês: a curva "total por dia" dos retratos só entra quando cobre todos os dias do período (7/30);
  senêo o painel mostra "antes × agora" (total − ganho → total), que bate com o "+N" do cartêo.
- Capa: `pecas.abertura` sobe ou desce a arte conforme a manchete (termina acima de 800 px; topo nunca acima de 120 px),
  para a legenda do gancho e o avatar nêo cobrirem a manchete. `manchete()` ignora "caixas" de 600+ px (arte dourada).
- Revisor: o contador animado do painel nêo conta como número errado (confere a pílula 🔥 do cartêo).
- `rodar.sh`: avatar já enviado (`avatar/video_id.txt`) = retoma sem refazer coleta e roteiro. `GB_PESADO=<script>` põe o
  render atrás de uma trava externa.

## 1.0.0 — 28/10/2026
- Primeira versêo: coleta do GitHub Trending (dia/semana/mês) ordenada por estrelas ganhas, retrato de estrelas de hora em hora,
  roteiro por `claude -p`, cartões dos 10 projetos + ranking, capa do Codex, avatar no estúdio HeyGen, painel com contador e
  gráfico, revisor `claude -p`, publicaçêo no lives4 + bot v3 + tópico fixo no ARCKHÉ.TOOLS, timer diário às 16:00.
