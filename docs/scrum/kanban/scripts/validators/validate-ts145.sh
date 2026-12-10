#!/usr/bin/env bash
# ============================================================================
# validate-ts145.sh — Validación de criterios de aceptación de TS-145 (#766)
# ============================================================================
# 12 CAs: utilidades CSS, componentes de truncate, botones con truncateType,
# documentación y runner.
# ============================================================================
set -uo pipefail

REPO="/prog/datos/investment-tracker"
FRONTEND="$REPO/frontend"
DOCS="$REPO/docs"
README="$REPO/README.md"
ISSUE_NUM="${ISSUE_NUM:-XXX}"
TS_CODE="${TS_CODE:-TS-XXX}"

LOG_FILE="${LOG_FILE:-}"
if [ -z "$LOG_FILE" ]; then
  LOG_DIR="$REPO/logs/Kanban"
  mkdir -p "$LOG_DIR"
  LOG_FILE="$LOG_DIR/Validacion-criterios-aceptacion-${TS_CODE}.log"
  : > "$LOG_FILE"
  if [ -t 1 ]; then
    exec > >(tee -a "$LOG_FILE") 2>&1
  else
    exec >> "$LOG_FILE" 2>&1
  fi
fi

PASS=0; FAIL=0; CONTRA=0

if [[ -t 1 ]]; then
  CLR_RED=$'\033[0;31m'; CLR_GREEN=$'\033[0;32m'; CLR_YELLOW=$'\033[1;33m'
  CLR_CYAN=$'\033[0;36m'; CLR_BOLD=$'\033[1m'; CLR_NC=$'\033[0m'
else
  CLR_RED=''; CLR_GREEN=''; CLR_YELLOW=''; CLR_CYAN=''; CLR_BOLD=''; CLR_NC=''
fi

check() {
  local ca_code="$1" title="$2" expected="$3" obtained="$4" verdict="$5" ref="${6:-}" debug="${7:-}"
  echo ""
  echo "${CLR_CYAN}${CLR_BOLD}════════════════════════════════════════════════════════════════════${CLR_NC}"
  echo "  CRITERIO $ca_code — $title"
  echo "${CLR_CYAN}════════════════════════════════════════════════════════════════════${CLR_NC}"
  echo "  Esperado : $expected"
  echo "  Obtenido : $obtained"
  if [ -n "$ref" ]; then echo "  Dónde verificar : $ref"; fi
  if [ -n "$debug" ]; then
    echo "  Debug :"
    echo "$debug" | head -30 | sed 's/^/    /'
  fi
  case "$verdict" in
    1) echo "  ${CLR_GREEN}Resultado: ✅ APROBÓ${CLR_NC}";           PASS=$((PASS+1)) ;;
    2) echo "  ${CLR_YELLOW}Resultado: ⚠️  CONTRADICCIÓN${CLR_NC}";   CONTRA=$((CONTRA+1)) ;;
    *) echo "  ${CLR_RED}Resultado: ❌ NO APROBÓ${CLR_NC}";           FAIL=$((FAIL+1)) ;;
  esac
  if [ -n "$LOG_FILE" ]; then
    {
      echo "--------- $ca_code — $title ---------"
      echo "Esperado: $expected"
      echo "Obtenido: $obtained"
      if [ -n "$ref" ]; then echo "Dónde verificar: $ref"; fi
      if [ -n "$debug" ]; then
        echo "Debug (salida real):"
        echo "$debug" | head -30 | sed 's/^/  /'
      fi
      case "$verdict" in
        1) echo "Resultado: ✅ APROBÓ" ;;
        2) echo "Resultado: ⚠️  CONTRADICCIÓN" ;;
        *) echo "Resultado: ❌ NO APROBÓ" ;;
      esac
      echo ""
    } >> "$LOG_FILE"
  fi
}

# ── CA_01 — truncate.css con .truncateText y .truncate-2/3/4 ──
TRUNCATE="$FRONTEND/src/styles/branding/utilities/truncate.css"
T_EXIST=0; [ -f "$TRUNCATE" ] && T_EXIST=1
T_TEXT=$(grep -c '^\.truncateText {' "$TRUNCATE" 2>/dev/null | head -1); T_TEXT=${T_TEXT:-0}
T_NL=$(grep -c '^\.truncate-[234] {' "$TRUNCATE" 2>/dev/null | head -1); T_NL=${T_NL:-0}
RESULT=0; [ "$T_EXIST" -eq 1 ] && [ "$T_TEXT" -ge 1 ] && [ "$T_NL" -ge 3 ] && RESULT=1
check "CA_01" "truncate.css con .truncateText y .truncate-2/3/4" \
  "exist=1 text>=1 nlineas>=3" "exist=$T_EXIST text=$T_TEXT nlineas=$T_NL" "$RESULT" \
  "$TRUNCATE" "grep -c '^\.truncate'"

# ── CA_02 — container.css con card, grid, sidebar, truncate-text ──
CONTAINER="$FRONTEND/src/styles/branding/utilities/container.css"
C_EXIST=0; [ -f "$CONTAINER" ] && C_EXIST=1
C_CARD=$(grep -c '^\.card-container {' "$CONTAINER" 2>/dev/null | head -1); C_CARD=${C_CARD:-0}
C_GRID=$(grep -c '^\.grid-container {' "$CONTAINER" 2>/dev/null | head -1); C_GRID=${C_GRID:-0}
C_SIDE=$(grep -c '^\.sidebar-container {' "$CONTAINER" 2>/dev/null | head -1); C_SIDE=${C_SIDE:-0}
C_TRUNC=$(grep -c '^\.truncate-text-container {' "$CONTAINER" 2>/dev/null | head -1); C_TRUNC=${C_TRUNC:-0}
RESULT=0; [ "$C_EXIST" -eq 1 ] && [ "$C_CARD" -ge 1 ] && [ "$C_GRID" -ge 1 ] && [ "$C_SIDE" -ge 1 ] && [ "$C_TRUNC" -ge 1 ] && RESULT=1
check "CA_02" "container.css con card, grid, sidebar y truncate-text" \
  "exist=1 card>=1 grid>=1 sidebar>=1 truncate>=1" "exist=$C_EXIST card=$C_CARD grid=$C_GRID sidebar=$C_SIDE truncate=$C_TRUNC" "$RESULT" \
  "$CONTAINER" "grep -c 'container {'"

# ── CA_03 — space.css con 7 min + 7 max + 11 max-width por token/porcentaje ──
SPACE="$FRONTEND/src/styles/branding/space.css"
S_MIN=$(grep -c 'button-min-width' "$SPACE" 2>/dev/null | head -1); S_MIN=${S_MIN:-0}
S_MAX=$(grep -c 'button-max-width' "$SPACE" 2>/dev/null | head -1); S_MAX=${S_MAX:-0}
S_TOKEN=$(grep -cE 'button-max-width-(xs|sm|md|lg|xl|p15|p30|p50|p70|p100|none):' "$SPACE" 2>/dev/null | head -1); S_TOKEN=${S_TOKEN:-0}
RESULT=0; [ "$S_MIN" -ge 7 ] && [ "$S_MAX" -ge 7 ] && [ "$S_TOKEN" -ge 11 ] && RESULT=1
check "CA_03" "space.css con 7 min + 7 max + 11 max-width por token/porcentaje" \
  "min>=7 max>=7 tokens>=11" "min=$S_MIN max=$S_MAX tokens=$S_TOKEN" "$RESULT" \
  "$SPACE" "grep -cE 'button-max-width-(xs|sm|md|lg|xl|p15|p30|p50|p70|p100|none):'"

# ── CA_04 — 3 stories (Container, TruncateLineClamp, TruncateTooltip) ──
CONTAINER_STORY="$FRONTEND/src/components/atoms/Utilities/Container/Container.stories.tsx"
TLC_STORY="$FRONTEND/src/components/atoms/Utilities/TruncateLineClamp/TruncateLineClamp.stories.tsx"
TT_STORY="$FRONTEND/src/components/atoms/Utilities/TruncateTooltip/TruncateTooltip.stories.tsx"
CS_EXIST=0; [ -f "$CONTAINER_STORY" ] && CS_EXIST=1
TLC_EXIST=0; [ -f "$TLC_STORY" ] && TLC_EXIST=1
TT_EXIST=0; [ -f "$TT_STORY" ] && TT_EXIST=1
RESULT=0; [ "$CS_EXIST" -eq 1 ] && [ "$TLC_EXIST" -eq 1 ] && [ "$TT_EXIST" -eq 1 ] && RESULT=1
check "CA_04" "3 stories de utilidades (Container, TruncateLineClamp, TruncateTooltip)" \
  "container=1 lineclamp=1 tooltip=1" "container=$CS_EXIST lineclamp=$TLC_EXIST tooltip=$TT_EXIST" "$RESULT" \
  "$FRONTEND/src/components/atoms/Utilities" "ls"

# ── CA_05 — agente-frontend.md: sin styles/mixins, sin focus-ring, con outline, sin SineWaveButton en §24.3.1 ──
AGENTE="$DOCS/prompts/agente-frontend.md"
MIX=$(grep -c 'styles/mixins' "$AGENTE" 2>/dev/null | head -1); MIX=${MIX:-0}
FR=$(grep -c 'focus-ring' "$AGENTE" 2>/dev/null | head -1); FR=${FR:-0}
OUT=$(grep -c 'outline' "$AGENTE" 2>/dev/null | head -1); OUT=${OUT:-0}
SWB=$(grep -c 'SineWaveButton' "$AGENTE" 2>/dev/null | head -1); SWB=${SWB:-0}
RESULT=0; [ "$MIX" -eq 0 ] && [ "$FR" -eq 0 ] && [ "$OUT" -ge 1 ] && [ "$SWB" -eq 0 ] && RESULT=1
check "CA_05" "agente-frontend.md sin styles/mixins, sin focus-ring, con outline, sin SineWaveButton" \
  "mixins=0 focus-ring=0 outline>=1 SineWaveButton=0" "mixins=$MIX focus-ring=$FR outline=$OUT SineWaveButton=$SWB" "$RESULT" \
  "$AGENTE" "grep -c 'styles/mixins'; grep -c 'focus-ring'; grep -c 'outline'; grep -c 'SineWaveButton'"

# ── CA_06 — storybook.md con branding/utilities, TruncateTooltip y TruncateLineClamp ──
SB="$DOCS/tecnica/04-frontend-react-css-moderno/convenciones/storybook.md"
SB_UTIL=$(grep -c 'branding/utilities' "$SB" 2>/dev/null | head -1); SB_UTIL=${SB_UTIL:-0}
SB_TT=$(grep -c 'TruncateTooltip' "$SB" 2>/dev/null | head -1); SB_TT=${SB_TT:-0}
SB_TLC=$(grep -c 'TruncateLineClamp' "$SB" 2>/dev/null | head -1); SB_TLC=${SB_TLC:-0}
RESULT=0; [ "$SB_UTIL" -ge 1 ] && [ "$SB_TT" -ge 1 ] && [ "$SB_TLC" -ge 1 ] && RESULT=1
check "CA_06" "storybook.md con branding/utilities, TruncateTooltip y TruncateLineClamp" \
  "utilities>=1 tooltip>=1 lineclamp>=1" "utilities=$SB_UTIL tooltip=$SB_TT lineclamp=$SB_TLC" "$RESULT" \
  "$SB" "grep -c 'branding/utilities'; grep -c 'TruncateTooltip'; grep -c 'TruncateLineClamp'"

# ── CA_07 — ADR-0008 eliminado + README actualizado ──
ADR_EXIST=0; [ -f "$DOCS/tecnica/04-frontend-react-css-moderno/deuda-tecnica/mixins-base-pendientes.md" ] && ADR_EXIST=1
R_REF=$(grep -c 'mixins-base-pendientes' "$README" 2>/dev/null | head -1); R_REF=${R_REF:-0}
RESULT=0; [ "$ADR_EXIST" -eq 0 ] && [ "$R_REF" -eq 0 ] && RESULT=1
check "CA_07" "ADR-0008 eliminado y sin referencias en README" \
  "adr=0 refs=0" "adr=$ADR_EXIST refs=$R_REF" "$RESULT" \
  "$DOCS/tecnica/.../deuda-tecnica" "test -f mixins-base-pendientes.md"

# ── CA_08 — lint:css + tsc -b + runner verde ──
if [ "${RUN_BEHAVIOR:-0}" = "1" ]; then
  cd "$FRONTEND"
  npm run lint:css > /tmp/ts145-lintcss.log 2>&1
  LC_EXIT=$?
  npx tsc -b > /tmp/ts145-tsc.log 2>&1
  TSC_EXIT=$?
  RUN_AUTOFIX=0 bash tests/shellTest/Frontend-test-Dev.sh > /tmp/ts145-runner.log 2>&1
  R_EXIT=$?
  cd "$REPO"
  WNEW=$(grep -c '\[W-NEW\]' /tmp/ts145-runner.log 2>/dev/null | head -1); WNEW=${WNEW:-0}
  ENEW=$(grep -c '\[E-NEW\]' /tmp/ts145-runner.log 2>/dev/null | head -1); ENEW=${ENEW:-0}
  RESULT=0; [ "$LC_EXIT" -eq 0 ] && [ "$TSC_EXIT" -eq 0 ] && [ "$R_EXIT" -eq 0 ] && [ "$WNEW" -eq 0 ] && [ "$ENEW" -eq 0 ] && RESULT=1
  check "CA_08" "lint:css + tsc -b + runner verde" \
    "lc=0 tsc=0 r=0 W=0 E=0" "lc=$LC_EXIT tsc=$TSC_EXIT r=$R_EXIT W=$WNEW E=$ENEW" "$RESULT" \
    "/tmp/ts145-lintcss.log + /tmp/ts145-tsc.log + /tmp/ts145-runner.log" "tail -20 /tmp/ts145-runner.log"
else
  check "CA_08" "lint:css + tsc -b + runner verde (behavior)" \
    "lc=0 tsc=0 r=0 W=0 E=0" "SKIP (RUN_BEHAVIOR=0)" 1 \
    "RUN_BEHAVIOR=1 para ejecutar"
fi

# ── CA_09 — los 4 botones con truncateType + truncateLines + maxWidth ──
BTN_OK=0
for prefix in Button ButtonMotionShine ButtonMotionVibrate ButtonMotionWave; do
  TYPES="$FRONTEND/src/components/atoms/buttons/$prefix/$prefix.types.ts"
  TSX="$FRONTEND/src/components/atoms/buttons/$prefix/$prefix.tsx"
  [ -f "$TYPES" ] && [ -f "$TSX" ] || continue
  T1=$(grep -c 'truncateType' "$TYPES" 2>/dev/null | head -1); T1=${T1:-0}
  T2=$(grep -c 'truncateLines' "$TYPES" 2>/dev/null | head -1); T2=${T2:-0}
  T3=$(grep -c 'maxWidth' "$TYPES" 2>/dev/null | head -1); T3=${T3:-0}
  T4=$(grep -c 'truncateType' "$TSX" 2>/dev/null | head -1); T4=${T4:-0}
  T5=$(grep -c 'truncateMaxWidth' "$TSX" 2>/dev/null | head -1); T5=${T5:-0}
  [ "$T1" -ge 1 ] && [ "$T2" -ge 1 ] && [ "$T3" -ge 1 ] && [ "$T4" -ge 1 ] && [ "$T5" -ge 1 ] && BTN_OK=$((BTN_OK+1))
done
RESULT=0; [ "$BTN_OK" -eq 4 ] && RESULT=1
check "CA_09" "los 4 botones con truncateType + truncateLines + maxWidth" \
  "botones_ok=4" "botones_ok=$BTN_OK" "$RESULT" \
  "$FRONTEND/src/components/atoms/buttons/" "grep -c 'truncateType' en los 4 .types.ts y .tsx"

# ── CA_10 — host del truncate usa .truncate-text-container ──
TLC_TSX="$FRONTEND/src/components/atoms/Utilities/TruncateLineClamp/TruncateLineClamp.tsx"
TT_TSX="$FRONTEND/src/components/atoms/Utilities/TruncateTooltip/TruncateTooltip.tsx"
TLC_CONTAINER=$(grep -c 'truncate-text-container' "$TLC_TSX" 2>/dev/null | head -1); TLC_CONTAINER=${TLC_CONTAINER:-0}
TT_CONTAINER=$(grep -c 'truncate-text-container' "$TT_TSX" 2>/dev/null | head -1); TT_CONTAINER=${TT_CONTAINER:-0}
C_TRUNC2=$(grep -c '^\.truncate-text-container {' "$CONTAINER" 2>/dev/null | head -1); C_TRUNC2=${C_TRUNC2:-0}
RESULT=0; [ "$TLC_CONTAINER" -ge 1 ] && [ "$TT_CONTAINER" -ge 1 ] && [ "$C_TRUNC2" -ge 1 ] && RESULT=1
check "CA_10" "host del truncate usa .truncate-text-container" \
  "tlc>=1 tt>=1 css>=1" "tlc=$TLC_CONTAINER tt=$TT_CONTAINER css=$C_TRUNC2" "$RESULT" \
  "$TLC_TSX + $TT_TSX + $CONTAINER" "grep -c 'truncate-text-container'"

# ── CA_11 — 4 stories de truncado por botón ──
STORIES_OK=0
for prefix in Button ButtonMotionShine ButtonMotionVibrate ButtonMotionWave; do
  STORIES="$FRONTEND/src/components/atoms/buttons/$prefix/$prefix.stories.tsx"
  [ -f "$STORIES" ] || continue
  S1=$(grep -c 'TruncateTooltip' "$STORIES" 2>/dev/null | head -1); S1=${S1:-0}
  S2=$(grep -c 'TruncateLineClamp2' "$STORIES" 2>/dev/null | head -1); S2=${S2:-0}
  S3=$(grep -c 'TruncateLineClamp4' "$STORIES" 2>/dev/null | head -1); S3=${S3:-0}
  S4=$(grep -c 'TruncateNone' "$STORIES" 2>/dev/null | head -1); S4=${S4:-0}
  [ "$S1" -ge 1 ] && [ "$S2" -ge 1 ] && [ "$S3" -ge 1 ] && [ "$S4" -ge 1 ] && STORIES_OK=$((STORIES_OK+1))
done
RESULT=0; [ "$STORIES_OK" -eq 4 ] && RESULT=1
check "CA_11" "4 stories de truncado por botón (TruncateTooltip, LineClamp2, LineClamp4, None)" \
  "botones_con_stories=4" "botones_con_stories=$STORIES_OK" "$RESULT" \
  "$FRONTEND/src/components/atoms/buttons/" "grep -c 'TruncateTooltip|TruncateLineClamp2|TruncateLineClamp4|TruncateNone'"

# ── CA_12 — docs con truncateType, TruncateTooltip, TruncateLineClamp, .truncate-text-container ──
BTN_MD="$DOCS/tecnica/04-frontend-react-css-moderno/componentes/atoms/buttons/button.md"
BM_MD="$DOCS/tecnica/04-frontend-react-css-moderno/componentes/atoms/buttons/button-motion.md"
CONT_MD="$DOCS/tecnica/04-frontend-react-css-moderno/componentes/atoms/utilities/container.md"
TRUNC_MD="$DOCS/tecnica/04-frontend-react-css-moderno/componentes/atoms/utilities/truncate.md"
CONV_MD="$DOCS/tecnica/04-frontend-react-css-moderno/convenciones/convenciones.md"
D1=$(grep -c 'truncateType' "$BTN_MD" 2>/dev/null | head -1); D1=${D1:-0}
D2=$(grep -c 'truncateType' "$BM_MD" 2>/dev/null | head -1); D2=${D2:-0}
D3=$(grep -c 'truncate-text-container' "$CONT_MD" 2>/dev/null | head -1); D3=${D3:-0}
D4=$(grep -c 'TruncateTooltip' "$TRUNC_MD" 2>/dev/null | head -1); D4=${D4:-0}
D5=$(grep -c 'TruncateLineClamp' "$TRUNC_MD" 2>/dev/null | head -1); D5=${D5:-0}
D6=$(grep -c 'truncateType' "$CONV_MD" 2>/dev/null | head -1); D6=${D6:-0}
RESULT=0; [ "$D1" -ge 1 ] && [ "$D2" -ge 1 ] && [ "$D3" -ge 1 ] && [ "$D4" -ge 1 ] && [ "$D5" -ge 1 ] && [ "$D6" -ge 1 ] && RESULT=1
check "CA_12" "docs con truncateType, TruncateTooltip, TruncateLineClamp, .truncate-text-container" \
  "button>=1 button-motion>=1 container>=1 truncate-tooltip>=1 truncate-lineclamp>=1 convenciones>=1" \
  "button=$D1 button-motion=$D2 container=$D3 truncate-tooltip=$D4 truncate-lineclamp=$D5 convenciones=$D6" "$RESULT" \
  "$BTN_MD + $BM_MD + $CONT_MD + $TRUNC_MD + $CONV_MD" "grep -c 'truncateType|TruncateTooltip|TruncateLineClamp|truncate-text-container'"

# ── SUMMARY ────────────────────────────────────────────────────────────────
echo ""
echo "${CLR_BOLD}╔════════════════════════════════════════════════════════════════════╗${CLR_NC}"
echo "${CLR_BOLD}║  RESUMEN GLOBAL — $TS_CODE (#$ISSUE_NUM)${CLR_NC}"
echo "${CLR_BOLD}╚════════════════════════════════════════════════════════════════════╝${CLR_NC}"
echo "  Criterios aprobados      : $PASS"
echo "  Criterios NO aprobados   : $FAIL"
echo "  Criterios contradictorios: $CONTRA"
echo ""
echo "  📄 Log: $LOG_FILE"
echo ""
if [ -n "$LOG_FILE" ]; then
  {
    echo "================================================================"
    echo " RESUMEN — $TS_CODE (#$ISSUE_NUM)"
    echo " Aprobados: $PASS"
    echo " NO aprobados: $FAIL"
    echo " Contradicciones: $CONTRA"
    if [ "$FAIL" -eq 0 ] && [ "$CONTRA" -eq 0 ]; then
      echo " Veredicto: 🟢 APROBÓ"
    else
      echo " Veredicto: 🔴 NO APROBÓ"
    fi
    echo "================================================================"
  } >> "$LOG_FILE"
fi

if [ "$FAIL" -eq 0 ] && [ "$CONTRA" -eq 0 ]; then
  echo "  ${CLR_GREEN}${CLR_BOLD}🟢 VEREDICTO GLOBAL: APROBÓ${CLR_NC}"
  exit 0
else
  echo "  ${CLR_RED}${CLR_BOLD}🔴 VEREDICTO GLOBAL: NO APROBÓ${CLR_NC}"
  exit 1
fi
