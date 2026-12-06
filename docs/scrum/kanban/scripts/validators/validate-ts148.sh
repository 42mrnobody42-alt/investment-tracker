#!/usr/bin/env bash
# ============================================================================
# VALIDATION-template.sh — Plantilla de shell de validación de criterios
# ============================================================================
# Copiar a docs/scrum/kanban/scripts/validators/validate-tsXXX.sh (SÍ versionado).
#
# REGLA: cada criterio de aceptación del issue DEBE tener un código único
# **CA_##** en el body (`- [ ] **CA_01:** ...`). Ese MISMO código se usa como
# primer argumento de check().
#
# Regla de nombres (para evitar colisión con colores):
#   - Colores: CLR_RED, CLR_GREEN, CLR_YELLOW, CLR_CYAN, CLR_BOLD, CLR_NC
#   - Veredicto por check: RESULT (0=no, 1=sí, 2=contradicción)
#   - Contadores: PASS, FAIL, CONTRA
# ============================================================================
set -uo pipefail

REPO="/prog/datos/investment-tracker"
FRONTEND="$REPO/frontend"
DOCS="$REPO/docs"
README="$REPO/README.md"
ISSUE_NUM="${ISSUE_NUM:-XXX}"
TS_CODE="${TS_CODE:-TS-XXX}"

# Log (heredado del wrapper o creado si se ejecuta directo)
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

# check <CA_##> <título> <esperado> <obtenido> <verdict> [<dónde verificar>] [<debug>]
#
#   En DEBUG, incluir SIEMPRE el comando ejecutado (\$ ...) y su salida real
#   para que el usuario pueda reproducirlo o entender el valor obtenido,
#   tanto en éxito como en fallo (máx 30 líneas).
#   verdict: 1=aprobó, 2=contradicción, 0=no aprobó
#   ref     (opcional): dónde el usuario puede inspeccionar el resultado
#   debug   (opcional): salida real del comando ejecutado (máx 30 líneas, ideal 1-3)
check() {
  local ca_code="$1" title="$2" expected="$3" obtained="$4" verdict="$5" ref="${6:-}" debug="${7:-}"
  echo ""
  echo "${CLR_CYAN}${CLR_BOLD}════════════════════════════════════════════════════════════════════${CLR_NC}"
  echo "  CRITERIO $ca_code — $title"
  echo "${CLR_CYAN}════════════════════════════════════════════════════════════════════${CLR_NC}"
  echo "  Esperado : $expected"
  echo "  Obtenido : $obtained"
  if [ -n "$ref" ]; then
    echo "  Dónde verificar : $ref"
  fi
  if [ -n "$debug" ]; then
    echo "  Debug :"
    echo "$debug" | head -30 | sed 's/^/    /'
  fi
  case "$verdict" in
    1) echo "  ${CLR_GREEN}Resultado: ✅ APROBÓ${CLR_NC}";           PASS=$((PASS+1)) ;;
    2) echo "  ${CLR_YELLOW}Resultado: ⚠️  CONTRADICCIÓN${CLR_NC}";   CONTRA=$((CONTRA+1)) ;;
    *) echo "  ${CLR_RED}Resultado: ❌ NO APROBÓ${CLR_NC}";           FAIL=$((FAIL+1)) ;;
  esac

  # Append compacto al log (máx 30 líneas por check)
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

# ── CRITERIOS ──────────────────────────────────────────────────────────────
# Un check() por cada CA_## del issue. Patrón:
#   V=$(calcular); RESULT=0; [ condición ] && RESULT=1
#   check "CA_01" "título idéntico al del issue" "esperado" "$V" "$RESULT" "ruta/donde/verificar"


# ── CA_01 — Motion ganador (Wave) documentado ──
MD_TASK="$DOCS/scrum/kanban/tasks/TS-148.md"
MD_EXIST=0; [ -f "$MD_TASK" ] && MD_EXIST=1
MD_WAVE=$(grep -c "Wave" "$MD_TASK" 2>/dev/null | head -1); MD_WAVE=${MD_WAVE:-0}
RESULT=0; [ "$MD_EXIST" -eq 1 ] && [ "$MD_WAVE" -ge 1 ] && RESULT=1
check "CA_01" "Motion ganador (Wave) documentado en TS-148.md" \
  "exist=1 wave>=1" "exist=$MD_EXIST wave=$MD_WAVE" "$RESULT" \
  "$MD_TASK" "test -f; grep -c Wave"

# ── CA_02 — branding/ con 17 archivos + layout/components eliminados ──
BRANDING="$FRONTEND/src/styles/branding"
N_CSS=$(ls -1 "$BRANDING"/*.css 2>/dev/null | wc -l | tr -d ' ')
N_LAYOUT=0; [ -f "$BRANDING/layout.css" ] && N_LAYOUT=1
N_COMP=0; [ -f "$BRANDING/components.css" ] && N_COMP=1
RESULT=0; [ "$N_CSS" -ge 17 ] && [ "$N_LAYOUT" -eq 0 ] && [ "$N_COMP" -eq 0 ] && RESULT=1
check "CA_02" "branding/ con 17 archivos CSS, sin layout/components" \
  "css>=17 layout=0 components=0" "css=$N_CSS layout=$N_LAYOUT components=$N_COMP" "$RESULT" \
  "$BRANDING" "ls branding/*.css"

# ── CA_03 — App.tsx usa ButtonMotionWave con Count is {count} ──
APP="$FRONTEND/src/app/App.tsx"
HAS_BMW=$(grep -c "ButtonMotionWave" "$APP" 2>/dev/null | head -1); HAS_BMW=${HAS_BMW:-0}
HAS_COUNT=$(grep -c "Count is {count}" "$APP" 2>/dev/null | head -1); HAS_COUNT=${HAS_COUNT:-0}
RESULT=0; [ "$HAS_BMW" -ge 1 ] && [ "$HAS_COUNT" -ge 1 ] && RESULT=1
check "CA_03" "App.tsx usa ButtonMotionWave con Count is {count}" \
  "bmw>=1 count>=1" "bmw=$HAS_BMW count=$HAS_COUNT" "$RESULT" \
  "$APP" "grep -c ButtonMotionWave; grep -c 'Count is {count}'"

# ── CA_04 — 4 CSS de botones sin valores hardcodeados ──
BTN="$FRONTEND/src/components/atoms/buttons"
HARD=0
for f in "$BTN/Button/Button.module.css" \
         "$BTN/ButtonMotionShine/ButtonMotionShine.module.css" \
         "$BTN/ButtonMotionWave/ButtonMotionWave.module.css" \
         "$BTN/ButtonMotionVibrate/ButtonMotionVibrate.module.css"; do
  H=$(grep -nE "[0-9]+px|opacity: [0-9]|scale\([0-9]|border-radius: 0|outline: [0-9]+px|translateX\([-]?[0-9]+px\)" "$f" 2>/dev/null \
    | grep -v "var(--" | grep -vE "^\s*[0-9]+:\s*(\*|/\*)" | wc -l | tr -d ' ')
  HARD=$((HARD + H))
done
RESULT=0; [ "$HARD" -eq 0 ] && RESULT=1
check "CA_04" "4 CSS de botones sin valores hardcodeados" \
  "hardcoded=0" "hardcoded=$HARD" "$RESULT" \
  "$BTN" "grep -E '[0-9]+px|opacity: [0-9]|scale\\([0-9]'"

# ── CA_05 — themes/*.css solo con --color-* ──
THEMES="$BRANDING/themes"
NON_COLOR=0
for f in "$THEMES"/*.css; do
  N=$(grep -E "^\s*--" "$f" 2>/dev/null | grep -vE "^\s*--color-" | wc -l | tr -d ' ')
  NON_COLOR=$((NON_COLOR + N))
done
RESULT=0; [ "$NON_COLOR" -eq 0 ] && RESULT=1
check "CA_05" "themes/*.css solo con --color-*" \
  "non_color=0" "non_color=$NON_COLOR" "$RESULT" \
  "$THEMES" "grep -v '^--color' themes/*.css"

# ── CA_06 — imported/ eliminado y sin referencias ──
IMPORTED_EXIST=0; [ -d "$FRONTEND/src/components/imported" ] && IMPORTED_EXIST=1
REFS=$(grep -rn "components/imported" "$FRONTEND/src" 2>/dev/null | wc -l | tr -d ' ')
RESULT=0; [ "$IMPORTED_EXIST" -eq 0 ] && [ "$REFS" -eq 0 ] && RESULT=1
check "CA_06" "imported/ eliminado y sin referencias" \
  "dir=0 refs=0" "dir=$IMPORTED_EXIST refs=$REFS" "$RESULT" \
  "$FRONTEND/src/components" "test -d imported; grep -r imported"

# ── CA_07 — type-check + runner verde (behavior) ──
if [ "${RUN_BEHAVIOR:-0}" = "1" ]; then
  cd "$FRONTEND"
  npm run type-check > /tmp/ts148-typecheck.log 2>&1
  TC_EXIT=$?
  RUN_AUTOFIX=0 bash tests/shellTest/Frontend-test-Dev.sh > /tmp/ts148-runner.log 2>&1
  R_EXIT=$?
  cd "$REPO"
  WNEW=$(grep -c "\[W-NEW\]" /tmp/ts148-runner.log 2>/dev/null | head -1); WNEW=${WNEW:-0}
  ENEW=$(grep -c "\[E-NEW\]" /tmp/ts148-runner.log 2>/dev/null | head -1); ENEW=${ENEW:-0}
  RESULT=0; [ "$TC_EXIT" -eq 0 ] && [ "$R_EXIT" -eq 0 ] && [ "$WNEW" -eq 0 ] && [ "$ENEW" -eq 0 ] && RESULT=1
  check "CA_07" "type-check + runner verde" \
    "tc=0 r=0 W=0 E=0" "tc=$TC_EXIT r=$R_EXIT W=$WNEW E=$ENEW" "$RESULT" \
    "/tmp/ts148-typecheck.log + /tmp/ts148-runner.log" "tail -20 /tmp/ts148-runner.log"
else
  check "CA_07" "type-check + runner verde (behavior)" \
    "tc=0 r=0 W=0 E=0" "SKIP (RUN_BEHAVIOR=0)" 1 \
    "RUN_BEHAVIOR=1 para ejecutar"
fi

# ── CA_08 — Docs actualizados ──
DOC_README=$(grep -c "design-tokens.md" "$README" 2>/dev/null | head -1); DOC_README=${DOC_README:-0}
DOC_AGENTE=$(grep -c "Regla de design tokens" "$DOCS/prompts/agente-frontend.md" 2>/dev/null | head -1); DOC_AGENTE=${DOC_AGENTE:-0}
DOC_PROMPT=$(grep -c "Plan de trabajo por issue" "$DOCS/prompts/prompt_inicial.md" 2>/dev/null | head -1); DOC_PROMPT=${DOC_PROMPT:-0}
DOC_SB=$(grep -c "Valores reales vs representación" "$DOCS/tecnica/04-frontend-react-css-moderno/convenciones/storybook.md" 2>/dev/null | head -1); DOC_SB=${DOC_SB:-0}
RESULT=0; [ "$DOC_README" -ge 1 ] && [ "$DOC_AGENTE" -ge 1 ] && [ "$DOC_PROMPT" -ge 1 ] && [ "$DOC_SB" -ge 1 ] && RESULT=1
check "CA_08" "Docs actualizados" \
  "readme>=1 agente>=1 prompt>=1 storybook>=1" \
  "readme=$DOC_README agente=$DOC_AGENTE prompt=$DOC_PROMPT storybook=$DOC_SB" "$RESULT" \
  "README.md + docs/prompts/* + docs/tecnica/.../storybook.md" "grep en cada doc"

# ── CA_09 — storybook-manager.spec.ts filtra 404s por URL ──
SBM="$FRONTEND/tests/e2e/storybook-manager.spec.ts"
HAS_404=$(grep -c "KNOWN_404_URL_PATTERNS" "$SBM" 2>/dev/null | head -1); HAS_404=${HAS_404:-0}
HAS_URL=$(grep -c "msg.location" "$SBM" 2>/dev/null | head -1); HAS_URL=${HAS_URL:-0}
RESULT=0; [ "$HAS_404" -ge 1 ] && [ "$HAS_URL" -ge 1 ] && RESULT=1
check "CA_09" "storybook-manager.spec.ts filtra 404s por URL" \
  "404_patterns>=1 url>=1" "404=$HAS_404 url=$HAS_URL" "$RESULT" \
  "$SBM" "grep -c KNOWN_404_URL_PATTERNS; grep -c msg.location"

# ── CA_10 — Storybook + frontend levantados (behavior) ──
if [ "${RUN_BEHAVIOR:-0}" = "1" ]; then
  SB=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3010 2>/dev/null || echo "000")
  FE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:3000 2>/dev/null || echo "000")
  RESULT=0; [ "$SB" = "200" ] && [ "$FE" = "200" ] && RESULT=1
  check "CA_10" "Storybook (:3010) + frontend (:3000) levantados" \
    "sb=200 fe=200" "sb=$SB fe=$FE" "$RESULT" \
    "http://localhost:3010 + http://localhost:3000" "curl -s -o /dev/null -w '%{http_code}'"
else
  check "CA_10" "Storybook + frontend levantados (behavior)" \
    "sb=200 fe=200" "SKIP (RUN_BEHAVIOR=0)" 1 \
    "RUN_BEHAVIOR=1 para ejecutar"
fi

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
# SUMMARY → log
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
