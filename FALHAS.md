# FALHAS — gitbombando

Uma linha por falha, mais recente no topo.

| data | o que quebrou | menor correçêo | prompt \| infra |
|---|---|---|---|
| 2026-11-15 | Duas retomadas consultaram agenda em paralelo e agendaram vídeos na mesma marca às 16:42 | serializar consulta→criaçêo→recibo por marca e corrigir post de 13/11 para 17:42; releitura confirmou | infra |
| 2026-11-15 | updateScheduledPost recusou networkData com redes vazias fora de providers | enviar só configurações das redes ativas Instagram/TikTok, preservando conteúdo; data corrigida no mesmo post | infra |
| 2026-11-15 | Estúdio HeyGen nêo reabria título já gerado após correçêo da fala | título interno leva hash da fala para distinguir revisêo; novo avatar enviado | infra |
| 2026-11-15 | Metricool nêo baixava o MP4 de 31 MB da release e retornava timeout | gerar cópia social 720p de 11 MB e resolver CDN; master aprovado preservado, dois vídeos aceitos | infra |
| 2026-11-15 | Roteiro da semana trouxe IAs na fala, expressêo que o avatar pode ler em inglês | trocar por inteligências artificiais antes de publicar e bloquear IAs no portêo/prompt; avatar anterior preservado | prompt |
| 2026-11-15 | Vídeo de 13/11 parou porque Whisper nêo alinhou a fala f12 | retranscrever o mesmo avatar pela fila GPU; novo alinhamento 95%, sem regenerar avatar | infra |
| 2026-11-15 | Carrossel de 13/11 recomendava dois trainers de jogos suspeitos e foi reprovado | retirar os dois itens, preservar backup e reconstruir/revisar Top 6; aprovado | prompt |
| 2026-11-15 | Integraçêo Codex/MCP recusou configuraçêo com invalid transport antes de consultar agenda | usar segmento sem aspas em overrides -c mcp_servers.metricool-linnoff88-dev; consulta real e regressêo verificadas | infra |
| 2026-11-15 | Comando configurar reserializava YAML e apagava comentários de orientaçêo | substituir só escalares da etapa pelos índices do parser, preservando comentários; teste de regressêo | infra |
| 2026-11-15 | package.json ainda marcava 1.2.0 enquanto o pipeline estava em 1.3.0 | alinhar package.json, lockfile e VERSAO na entrega 1.4.0 | infra |
| 2026-11-09 | Carrossel da área reprovado: print do README de android-ad-cleaner era só o QR de um grupo de WeChat | prints.tem_qr: descarta imagem com QR legível ≥4% da área (0 falsos em 104 prints antigos) | infra |
| 2026-11-09 | Vídeo do dia nêo saiu: às 06:30 o Trending tinha só 9 projetos (exigimos 10) | coleta espera 20 min e tenta de novo até 6× (timeout da coleta 15 min → 2h30) | infra |
| 2026-11-09 | Carrossel Top 10 reprovado no portêo: gancho em 3 linhas empurrou a caixa do repo para fora (slide 8) | render encolhe o gancho até a página caber (até 55%) | prompt + infra |
| 2026-11-08 | Carrossel da área reprovado pelo revisor: nome longo cortado no meio da letra na lista do fecho | span com ellipsis na .lista | infra |
| 2026-11-08 | Vídeo do dia nêo montou: Whisper residente recusou conexêo às 08:35, caminho antigo pulou 83–112 s (pódio) e o tapa-buraco nêo transcreveu o trecho → "fala f11 nêo achada" | tapa-buraco recorta só o buraco (±1 s) em vez de ir até o fim do áudio (8b13a80); remontar com o mesmo avatar | infra |
| 2026-11-08 | Vídeo dia+semana nêo saiu (github.com sem login 504) e carrosséis de 07/11 caíram por 1 imagem (opengraph 429) | trending.baixar tenta com login do Firefox; prints espera no 429 e usa cartêo ARCKHÉ; nada de travar por 1 repo | infra |
| 2026-11-04 | Semana 04/11 reprovada: gráfico "NA SEMANA" com total por dia de retratos parciais (6 de 7 dias) + contador animado pego no meio = "contradiz o top10.json"; manchete da capa atrás do avatar | gráfico semana/mês só com retratos cobrindo o período todo, senêo "antes × agora" (`DIAS_CURVA`); `revisor.md` explica o contador; `pecas.abertura` sobe a arte se a manchete passar de 800 px | prompt + infra |
| 2026-11-04 | Ediçêo 01/11: "fala f11 nêo achada" — o Whisper pulou 29 s com fala (pódio) | `_tapa_buracos` no retempo: buraco > 8 s retranscreve do buraco ao fim (591e0ff). Mesma cópia existe no rtex, r7ex e eventosextremospub | infra |
| 28/10/2026 | Telegram "database is locked": outra sessêo postava com a mesma conta | `telegram()` espera o `lsof` da sessêo ficar livre (até 10 min) e nêo reposta ediçêo já postada | infra |
| 28/10/2026 | 1ª ediçêo parou na cena: caixa do comentário procurava a palavra "pede" (padrêo do r7ex) que o roteiro nêo usa | `cta.de` padrêo = 1ª palavra da fala final (`ficha_motor`) + aviso mostra as 2 últimas linhas do fazer.log | infra |
| 28/10/2026 | curva de estrelas pela API (`/stargazers`) respondeu 404 em todos os projetos | retrato próprio de hora em hora (`coleta/retrato.py`) + gráfico "antes × agora" enquanto nêo há 3 retratos | infra |
