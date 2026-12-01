#!/usr/bin/env bash
# Agenda o reel do "Bombando no GitHub" no Instagram + TikTok ARCKHÉ.tds pelo Metricool da conta linnoff88-dev
# (conector MCP "metricool-linnoff88-dev", apelido "metritds"). Pedido do Nei em 01/11/2026:
# "direcione o gitbombando publicar além do lives também para o metricool-linnoff88-dev".
# uso: auto/metritds.sh <pasta-da-ediçêo>
#   publica em agora + 10 min. RASCUNHO=1 agenda como rascunho · SEM_BOT=1 nêo avisa no v3 · FORCAR=1 refaz.
# Vídeo público para o Metricool: anexo da release "social" do repo público linnoff88-dev/gitbombando.
set -uo pipefail
export PATH="$HOME/.local/bin:$HOME/.npm-global/bin:$PATH"
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
ED="$(cd "$1" && pwd)"; V="$ED/video.mp4"
LOG="$ED/metritds.log"; exec > >(tee -a "$LOG") 2>&1
echo "== $(date '+%F %T') metritds $ED"
[ -s "$V" ] || { echo "sem video.mp4"; exit 1; }
[ -s "$ED/metritds.txt" ] && [ -z "${RASCUNHO:-}${FORCAR:-}" ] && { echo "já agendado ($(head -1 "$ED/metritds.txt")): nada a fazer"; exit 0; }

# Cópia de distribuiçêo menor; preserva o master aprovado e seus tempos.
SOCIAL="$ED/video-social.mp4"
if [ ! -s "$SOCIAL" ] || [ "$V" -nt "$SOCIAL" ]; then
  "$HOME/projetos/wifi/scripts/fila-vaga" render gitbombando-social -- \
    ffmpeg -v error -y -i "$V" -vf 'scale=720:-2' -c:v libx264 -crf 26 -preset medium \
    -maxrate 1200k -bufsize 2400k -c:a aac -b:a 96k -movflags +faststart "$SOCIAL" \
    || { echo "Falhou: cópia de distribuiçêo"; exit 1; }
fi
V="$SOCIAL"

# A consulta e o agendamento formam uma operaçêo serial por marca.
mkdir -p "$HOME/.local/share/metricool-intervalo"
exec 7>"$HOME/.local/share/metricool-intervalo/linnoff88-dev_ARCKHÉ.tds.publicacao.lock"
flock -w 1800 7 || { echo "trava de publicaçêo ocupada"; exit 1; }
[ -s "$ED/metritds.txt" ] && [ -z "${RASCUNHO:-}${FORCAR:-}" ] && { echo "já agendado por outra execuçêo"; exit 0; }

ALVO=$(( $(date +%s) + 600 ))
# dia × semana × mês com 2 h entre si no Instagram/TikTok (Nei, 08/11/2026: "2 horas de diferença… deixa o Metricool fazer"):
# dia = agora + 10 min (sai ~GB_PUBLICAR_AS); semana = GB_PUBLICAR_AS + 2 h; mês = + 4 h. Se a hora já passou, agora + 10 min.
case "$(basename "$ED")" in *-top10-semana) DESLOC=2 ;; *-top10-mes) DESLOC=4 ;; *) DESLOC=0 ;; esac
if [ "$DESLOC" != 0 ]; then
  DIA_ED=$(basename "$ED" | cut -c1-10)
  ESC=$(( $(date -d "$DIA_ED ${GB_PUBLICAR_AS:-11:00}" +%s) + DESLOC * 3600 ))
  [ "$ESC" -gt "$ALVO" ] && ALVO=$ESC
  REC_DIA="$RAIZ/edicoes/$DIA_ED-top10-dia/metritds-agendamento.json"
  if [ -s "$REC_DIA" ]; then
    BASE_DIA=$(python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))["epoch"])' "$REC_DIA")
    ESC=$(( BASE_DIA + DESLOC * 3600 ))
    [ "$ESC" -gt "$ALVO" ] && ALVO=$ESC
  fi
fi
# trava de 1 h entre posts da mesma marca (Nei, 12/11/2026); INTERVALO_LIVRE=1 = o Nei autorizou juntar
INT_ERRO=""
if [ -z "${RASCUNHO:-}" ]; then
  NOVO=$(python3 "$RAIZ/auto/intervalo.py" --conector metricool-linnoff88-dev --marca "ARCKHÉ.tds" --alvo "$ALVO" --cwd "$ED") && ALVO="$NOVO" || INT_ERRO=1
fi
QUANDO_UTC=$(date -u -d "@$ALVO" +%Y-%m-%dT%H:%M:00)   # UTC: o Metricool deslocou 1 h horário local perto da meia-noite (liçêo do metricool-pub2)
QUANDO_BR=$(TZ=America/Sao_Paulo date -d "@$ALVO" '+%d/%m %H:%M')

# 1. link público do vídeo
NOME="gitbombando-$(basename "$ED").mp4"
gh release view social -R linnoff88-dev/gitbombando >/dev/null 2>&1 || \
  gh release create social -R linnoff88-dev/gitbombando --title "Vídeos para redes sociais" \
     --notes "Cópias dos reels do Bombando no GitHub usadas pelo Metricool (Instagram/TikTok ARCKHÉ.tds)." >/dev/null
TMP="$(mktemp -d)"; cp "$V" "$TMP/$NOME"
gh release upload social "$TMP/$NOME" -R linnoff88-dev/gitbombando --clobber || { echo "Falhou: upload na release"; rm -rf "$TMP"; exit 1; }
rm -rf "$TMP"
MEDIA="https://github.com/linnoff88-dev/arckhe-gitbombando/releases/download/social/$NOME"
# Entregar a URL do CDN evita timeout do fetcher do Metricool no redirecionamento GitHub.
MEDIA=$(python3 "$RAIZ/auto/resolver_midia.py" "$MEDIA") || exit 1

# 2. legenda: título + top 10 (yt.txt) + YouTube + hashtags
TIT=$(python3 - "$ED" <<'PY'
import sys, yaml, pathlib
print(yaml.safe_load(pathlib.Path(sys.argv[1], "ficha.yaml").read_text())["publicar"]["titulo"])
PY
)
YTID=$(head -1 "$ED/youtube-lives4.txt" 2>/dev/null)
{
  if [ -s "$ED/yt.txt" ]; then head -c 1500 "$ED/yt.txt"; else echo "$TIT"; fi
  echo
  echo "Curso gratuito em ARCKHÉ AI"
  echo "#github #opensource #ia #programacao #ARCKHÉclub"
} > "$ED/metritds-texto.txt"
python3 $HOME/projetos/metricool-linnoff88-dev/sem_links.py "$ED/metritds-texto.txt" || exit 2   # sem link no Metricool (Nei, 05/11/2026)

# 3. agenda pelo conector metricool-linnoff88-dev (claude -p, assinatura)
PEDIDO="Use só as ferramentas do servidor MCP metricool-linnoff88-dev.
1) getBrandSettings: confirme ownerUsername linnoff88-dev@gmail.com; escolha SOMENTE a marca label ARCKHÉ.tds, blogId 7797870, e confira instagram e tiktok. Nêo escolha outra marca.
2) getScheduledPosts da marca no dia alvo: se a MESMA mídia já estiver agendada, nêo crie outra e retorne ok=true com as redes/planner existentes. Caso contrário, createScheduledPost UMA vez, com todas as redes conectadas (das duas) em providers:
   date = ${QUANDO_UTC}Z ; publicationDate = {dateTime: \"${QUANDO_UTC}\", timezone: \"UTC\"}
   media = [\"$MEDIA\"] ; text = conteúdo exato do arquivo $ED/metritds-texto.txt (conteúdo anexado pelo executor, sem shell)
   draft = $([ -n "${RASCUNHO:-}" ] && echo true || echo false) ; autoPublish = true
   tiktokData = {privacyOption: \"PUBLIC_TO_EVERYONE\", title: primeira linha do texto (até 90 caracteres), isAigc: true}
   instagramData (só se instagram estiver conectado) = {type: \"REEL\", showReelOnFeed: true, isAiGenerated: true}
3) Responda APENAS uma linha JSON, sem crase: {\"ok\":true|false,\"redes\":[...],\"faltam\":[redes nêo conectadas],\"planner\":[plannerUrl...],\"erro\":\"texto do erro ou vazio\"}"
cd "$ED"
if [ -n "$INT_ERRO" ]; then OUT='{"ok":false,"erro":"trava de 1 h: nêo consegui ler a agenda da marca, nêo agendei"}'; else
OUT=$(printf '%s' "$PEDIDO" | python3 "$RAIZ/auto/ia.py" executar metricool_publicacao --pasta "$ED" --agente --arquivo "$ED/metritds-texto.txt" \
      --ferramentas "mcp__metricool-linnoff88-dev__getBrandSettings mcp__metricool-linnoff88-dev__getScheduledPosts mcp__metricool-linnoff88-dev__createScheduledPost Read" 2>&1)
fi
echo "claude: $OUT"
J=$(printf '%s' "$OUT" | grep -o '{.*"ok".*}' | tail -1)
campo() { printf '%s' "$J" | python3 -c "import sys,json
try: d=json.loads(sys.stdin.read())
except Exception: d={}
v=d.get('$1','');print(', '.join(v) if isinstance(v,list) else v)" 2>/dev/null; }
OK=$(printf '%s' "$J" | python3 -c 'import sys,json;print("1" if json.loads(sys.stdin.read() or "{}").get("ok") else "")' 2>/dev/null)
REDES=$(campo redes); FALTAM=$(campo faltam); PLAN=$(campo planner); ERRO=$(campo erro)

FAIXA="🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦🟦"
if [ -n "$OK" ]; then
  [ -z "${RASCUNHO:-}" ] && printf '%s\n%s\n' "$QUANDO_BR" "$REDES" > "$ED/metritds.txt"
  if [ -z "${RASCUNHO:-}" ]; then
    python3 - "$ED/metritds-agendamento.json" "$ALVO" "$REDES" <<'RECIBO'
import json,sys
from pathlib import Path
Path(sys.argv[1]).write_text(json.dumps({"epoch":int(sys.argv[2]),"redes":sys.argv[3]},ensure_ascii=False)+"\n")
RECIBO
  fi
  [ -z "${RASCUNHO:-}" ] && python3 "$RAIZ/auto/intervalo.py" --registrar --marca "ARCKHÉ.tds" --alvo "$ALVO"
  # deu certo: o v3 recebe só o aviso normal do YouTube, sem faixa azul nem links do Metricool (Nei, 06/11/2026)
  MSG="Publicado no YouTube lives4 · Bombando no GitHub · $TIT
$(cat "$ED/v3-resumo.txt" 2>/dev/null)"
else
  MSG="$FAIXA
⚠ METRITDS: NêO AGENDOU (Instagram/TikTok ARCKHÉ.tds)
$FAIXA
Bombando no GitHub · $TIT
Erro: ${ERRO:-$(printf '%s' "$OUT" | tail -c 300)}
Log: $LOG
$(cat "$ED/v3-resumo.txt" 2>/dev/null)"
fi
echo "$MSG"
if [ -z "${SEM_BOT:-}" ] && [ -z "$OK" ]; then  # (Nei, 06/11/2026: aviso do YouTube no v3 só se der erro)
  CAPA="$ED/metritds-capa.jpg"
  ffmpeg -v error -y -ss 3 -i "$V" -frames:v 1 -vf scale=540:-2 "$CAPA"
  rm -f "$CAPA.envio-v3.json"
  node "$RAIZ/bin/enviar_bot_v3.mjs" "$CAPA" "$MSG" || echo "falhou o envio ao bot"
fi
[ -n "$OK" ]
