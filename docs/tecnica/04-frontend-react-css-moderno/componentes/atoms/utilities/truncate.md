# Truncate (utilidad CSS)

**Ubicación**: `frontend/src/styles/branding/utilities/truncate.css`
**Componentes React**: `frontend/src/components/atoms/Utilities/TruncateTooltip/` y `frontend/src/components/atoms/Utilities/TruncateLineClamp/`
**Stories**: `Atoms/Utilities/TruncateTooltip` y `Atoms/Utilities/TruncateLineClamp`

## Qué es

Utilidad CSS para cortar texto con ellipsis. Soporta 2 modos:

- **1 línea con tooltip nativo** (`.truncateText`): `display: block` + `text-overflow: ellipsis` + `white-space: nowrap`. Usado por `TruncateTooltip`.
- **N líneas con line-clamp** (`.truncate-2/3/4`): `display: -webkit-box` + `-webkit-line-clamp: N`. Usado por `TruncateLineClamp`.

## Clases disponibles

| Clase           | Líneas | Display       | Componente          | Uso                                |
| --------------- | ------ | ------------- | ------------------- | ---------------------------------- |
| `.truncateText` | 1      | `block`       | `TruncateTooltip`   | 1 línea + tooltip nativo (`title`) |
| `.truncate-2`   | 2      | `-webkit-box` | `TruncateLineClamp` | 2 líneas con `...`                 |
| `.truncate-3`   | 3      | `-webkit-box` | `TruncateLineClamp` | 3 líneas con `...`                 |
| `.truncate-4`   | 4      | `-webkit-box` | `TruncateLineClamp` | 4 líneas con `...`                 |

> **Nota**: `.truncate` (sin sufijo) existe como alias de `.truncateText` para compatibilidad, pero los componentes usan `.truncateText` explícitamente.

## Cómo se usa

### TruncateTooltip (1 línea + tooltip)

```tsx
import { TruncateTooltip } from "@components/atoms/Utilities/TruncateTooltip";

<TruncateTooltip maxWidth="320px">
  Texto largo que se corta a 1 línea con ellipsis y tooltip al hover.
</TruncateTooltip>;
```

### TruncateLineClamp (N líneas)

```tsx
import { TruncateLineClamp } from "@components/atoms/Utilities/TruncateLineClamp";

<TruncateLineClamp lines={2} maxWidth="320px">
  Texto largo que se corta a 2 líneas con ellipsis.
</TruncateLineClamp>;
```

## Reglas

- Usa `-webkit-line-clamp` + `line-clamp` (estándar CSS Overflow 4) para compatibilidad.
- **`.truncateText`** (tooltip): `display: block` + `overflow: hidden` + `text-overflow: ellipsis` + `white-space: nowrap`. El `max-width` inline (del `maxWidth` del botón) limita el ancho.
- **`.truncate-2/3/4`** (lineclamp): `display: -webkit-box` + `-webkit-box-orient: vertical` + `-webkit-line-clamp: N` + `overflow: hidden` + `width: 100%`. El `width: 100%` es necesario para que el `-webkit-box` ocupe el ancho del padre y calcule las líneas.
- **No aplicar `display: block` al host de `lineclamp`**: el `display: block` del `.label` del botón sobrescribe el `display: -webkit-box` y rompe el `line-clamp`. Por eso el botón **no pasa `className={labelClasses}`** al `TruncateLineClamp`.
- **El ancho del host** lo define el `maxWidth` inline (del `maxWidth` del botón). No hardcodear anchos.
- El texto debe venir por i18n en componentes reales (las stories usan texto de demostración).

## Integración con los botones (TS-145)

Los 4 botones (`Button`, `ButtonMotionShine`, `ButtonMotionVibrate`, `ButtonMotionWave`) usan estos componentes vía `truncateType`:

- `truncateType="tooltip"` → `TruncateTooltip` (1 línea + tooltip). El botón no crece.
- `truncateType="lineclamp"` → `TruncateLineClamp` con `lines={truncateLines}` (1-4). El botón crece verticalmente.
- `truncateType="none"` → `<span className={labelClasses}>` sin truncado.

El `maxWidth` del botón se pasa al host del truncate para que el texto se corte al ancho del botón.
