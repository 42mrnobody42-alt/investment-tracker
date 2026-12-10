# Button (ejemplo provisional)

> **Estado**: Ejemplo provisional creado en **TS-007** para ilustrar las convenciones.
> Se reemplazará por la versión definitiva en **FT-003 (Design System: átomos)**.

## Ubicación

- Componente: `frontend/src/components/atoms/Button/`
- CSS Module: `Button.module.css`
- Tipos: `Button.types.ts`
- Barrel: `index.ts`

## Props

| Prop       | Tipo                                              | Default     | Descripción                  |
| ---------- | ------------------------------------------------- | ----------- | ---------------------------- |
| `variant`  | `'primary' \| 'secondary' \| 'ghost' \| 'danger'` | `'primary'` | Variante visual              |
| `size`     | `'sm' \| 'md' \| 'lg'`                            | `'md'`      | Tamaño                       |
| `loading`  | `boolean`                                         | `false`     | Estado de carga              |
| `children` | `ReactNode`                                       | —           | Contenido del botón          |
| `...rest`  | `ButtonHTMLAttributes<HTMLButtonElement>`         | —           | Props nativas del `<button>` |

## Uso

```tsx
import { Button } from '@components/atoms/Button';

<Button onClick={handleClick}>Enviar</Button>
<Button variant="secondary" size="sm">Cancelar</Button>
<Button variant="danger" loading>Eliminando...</Button>
```

## Convenciones aplicadas

- **Named export** (`export function Button`), no default.
- **CSS Module** con clases en **camelCase** (`.button`, `.primary`, `.sm`).
- **Props tipadas** en archivo separado (`Button.types.ts`).
- **JSDoc** en campos públicos de props.
- **Barrel export** en `index.ts`.
- Alias `@components` para importar desde otros módulos.

## Estado actual (TS-145)

- Tests unitarios: pendientes (se añadirán en FT-003).
- Stories de Storybook: **completadas** (6 stories por dispositivo + 4 stories de truncado: `TruncateTooltip`, `TruncateLineClamp2`, `TruncateLineClamp4`, `TruncateNone`).
- Variantes adicionales y estados: pendientes (FT-003).
- Tokens: **completados** (TS-017 + TS-144). El botón consume tokens de `branding/` (0 hardcodeado).

## Truncado (TS-145)

El botón soporta 3 tipos de truncado vía `truncateType`:

- **`tooltip`** (default): 1 línea + `...` + tooltip nativo (`title`) al hover. El botón **no crece verticalmente**.
- **`lineclamp`**: N líneas (`truncateLines` 1-4) + `...`. El botón **crece verticalmente** hasta N líneas.
- **`none`**: sin truncado.

**Componentes**: `TruncateTooltip` (`Utilities/TruncateTooltip/`) y `TruncateLineClamp` (`Utilities/TruncateLineClamp/`).

**Ancho máximo**: el `maxWidth` del botón (tokens `xs`-`xl`, porcentajes, `none`, `auto`) se aplica como `width` + `maxWidth` inline en el `<button>`. El host del truncate recibe el mismo `maxWidth` para que el texto se corte al ancho del botón.

- Tests unitarios (`Button.test.tsx`).
- Stories de Storybook (`Button.stories.tsx`).
- Variantes adicionales y estados revisados contra el design system.
- Reemplazar colores hardcodeados por tokens cuando llegue **TS-017** (`styles/tokens.css`).

## Variantes de motion (TS-147)

El `Button` tiene 3 variantes de motion en `frontend/src/components/atoms/buttons/`:

- `ButtonMotionShine` — shine sweep + lift.
- `ButtonMotionWave` — onda expansiva desde el click.
- `ButtonMotionVibrate` — vibración lateral.

Ver [`button-motion.md`](button-motion.md) para la API completa.
