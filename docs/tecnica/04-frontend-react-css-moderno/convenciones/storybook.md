# Storybook — Guia operativa

> **Version instalada**: Storybook 10.6.1
> **Puerto dev**: `3010`
> **Configuracion**: `frontend/.storybook/`
> **Framework**: `@storybook/react-vite` (integrado con Vite 8)

## Comandos

| Comando                   | Accion                                                   |
| ------------------------- | -------------------------------------------------------- |
| `npm run storybook`       | Levanta el dev server en `http://localhost:3010/`        |
| `npm run build-storybook` | Genera el sitio estatico en `frontend/storybook-static/` |

## Estructura

- `frontend/.storybook/main.ts` — Configuracion principal (addons, framework, stories glob)
- `frontend/.storybook/preview.tsx` — Decoradores globales y parametros aplicados a todas las stories
- `frontend/.storybook/manager.ts` — Personalizacion de la UI del Storybook

## Addons configurados

| Addon                     | Proposito                                         |
| ------------------------- | ------------------------------------------------- |
| `@storybook/addon-docs`   | Generacion automatica de documentacion (autodocs) |
| `@storybook/addon-a11y`   | Auditoria de accesibilidad WCAG 2.2 AA            |
| `@storybook/addon-themes` | Cambio de tema claro/oscuro                       |

## Autodocs — Configuracion global

### Como esta configurado

En este proyecto **autodocs esta activado globalmente** para todas las stories,
sin necesidad de declarar `tags: ['autodocs']` en cada archivo `.stories.tsx`.

La configuracion vive en `frontend/.storybook/preview.tsx`:

    const preview: Preview = {
      tags: ['autodocs'],
      parameters: { ... },
    };

**Efecto**: cualquier story creada bajo `src/**/*.stories.tsx` obtiene
automaticamente una pagina **Docs** generada con `react-docgen-typescript`.

### Historia — Por que no esta en `main.ts`

En Storybook 8, la opcion `docs.autodocs: 'tag'` vivia en `main.ts`. En
**Storybook 10 fue deprecada y eliminada del tipo `DocsOptions`**, por lo que
declararla genera un error de TypeScript:

    TS2353: Object literal may only specify known properties, and 'autodocs'
    does not exist in type 'DocsOptions'.

La forma correcta en Storybook 10+ es declarar `tags: ['autodocs']` en
`preview.tsx`, que aplica el tag a nivel global. **No usar `docs.autodocs`**.

### Optimizacion: solo autodocs global, sin tags por story

Como autodocs es global, **no hace falta** declarar `tags: ['autodocs']` en cada
`.stories.tsx`. El patron recomendado es:

**Correcto (recomendado)**:

    // preview.tsx
    const preview: Preview = {
      tags: ['autodocs'],
      // ...
    };

    // Button.stories.tsx
    const meta: Meta<typeof Button> = {
      title: 'Atoms/Button',
      component: Button,
    };
    // sin tags: ['autodocs']

**Redundante (evitar)**:

    // Button.stories.tsx
    const meta: Meta<typeof Button> = {
      title: 'Atoms/Button',
      component: Button,
      tags: ['autodocs'], // redundante, ya esta en preview.tsx
    };

### Casos de uso que sobreescriben el default global

Si una story **NO** debe tener autodocs (por ejemplo, un sandbox interno), se
puede sobreescribir localmente:

    export const Sandbox: Story = {
      tags: ['!autodocs'], // desactiva autodocs para esta story
    };

Si un archivo entero debe quedar sin autodocs, se declara en el `meta`:

    const meta: Meta<typeof Component> = {
      title: 'Internal/Sandbox',
      component: Component,
      tags: ['!autodocs'],
    };

### Configuracion adicional de la pagina Docs

Se puede ajustar el comportamiento del autodocs con parametros en `preview.tsx`
o por story:

    parameters: {
      docs: {
        toc: true,           // muestra tabla de contenidos
        inlineStories: true, // renderiza stories inline en la pagina Docs
      },
    };

### Verificacion

Para confirmar que autodocs esta funcionando en una story nueva:

1. Correr `npm run storybook`.
2. Abrir `http://localhost:3010/`.
3. Verificar que la story aparece con 2 pestanas: **Docs** y **[nombre de la story]**.
4. La pestana **Docs** debe mostrar:
   - La descripcion del componente (desde JSDoc).
   - La tabla de props con tipos y defaults.
   - Las stories renderizadas inline.

Si la pestana Docs no aparece, revisar:

- Que el archivo este bajo `src/**/*.stories.tsx` (el glob de `main.ts`).
- Que `preview.tsx` tenga `tags: ['autodocs']`.
- Que el addon `@storybook/addon-docs` este en `main.ts`.
- Que la story no tenga `tags: ['!autodocs']`.

## Decoradores

### Activos (TS-009)

Configurados en `frontend/.storybook/preview.tsx`:

| Decorador        | Proposito                                      | Parametro                        |
| ---------------- | ---------------------------------------------- | -------------------------------- |
| `withPadding`    | Padding uniforme de 24px alrededor de la story | (ninguno)                        |
| `withBackground` | Fondo claro u oscuro segun el parametro        | `parameters.backgrounds.default` |
| `withViewport`   | Ancho fijo segun el parametro                  | `parameters.viewportWidth` (px)  |

**Ejemplo de uso** en una story:

    export const Mobile: Story = {
      parameters: { viewportWidth: 375 },
      render: () => <Button>En movil</Button>,
    };

### Pendientes — registrados como ADRs

Los siguientes decoradores requieren providers que **aun no existen** en el
codigo. Estan registrados como deudas tecnicas en `deuda-tecnica/` y se
conectaran cuando sus providers se construyan:

| Decorador    | Provider requerido | Se resuelve en | ADR                                                             |
| ------------ | ------------------ | -------------- | --------------------------------------------------------------- |
| `withTheme`  | `ThemeProvider`    | TS-024 (#629)  | [ADR-0005](../deuda-tecnica/decorador-with-theme-pendiente.md)  |
| `withI18n`   | `I18nextProvider`  | TS-026 (#631)  | [ADR-0006](../deuda-tecnica/decorador-with-i18n-pendiente.md)   |
| `withRouter` | React Router       | TS-070 (#675)  | [ADR-0007](../deuda-tecnica/decorador-with-router-pendiente.md) |

**Al cerrar cada ADR**: agregar el decorador a `preview.tsx`, verificarlo en las
stories, actualizar esta tabla, eliminar el ADR y tachar la fila en la tabla del
`README.md`.

## Estado actual

### TS-008 (completado)

- `main.ts` con los 3 addons
- `preview.tsx` con `tags: ['autodocs']` global
- `manager.ts` como stub
- Primera story: `Button.stories.tsx` con `Default`

### TS-009 (completado)

- 6 stories del Button: `Default`, `Mobile`, `Tablet`, `Desktop`, `TvFhd`, `Tv4k`
- 3 decoradores activos: `withPadding`, `withBackground`, `withViewport`
- TODOs documentados para los 3 decoradores pendientes
- 3 ADRs creados (ADR-0005, ADR-0006, ADR-0007)

### TS-010 (completado)

Story `DesignTokens/Overview` (9 sub-stories). Componente `DesignTokens`
(`frontend/src/components/DesignTokens/`) tratado como átomo del Design
System. Consume **todos** los tokens de `frontend/src/styles/branding/` + `branding/themes/{light,dark,high-contrast}.css` y los lee
con `getComputedStyle` para reflejar el tema activo (`data-theme`).

#### Sub-stories y sus subgrupos

**`Colors`** — 3 bloques por tema (`light`, `dark`, `high-contrast`), cada uno con
3 subgrupos:

- `Brand` — 5 tokens (`--color-brand-primary`, `--color-brand-primary-hover`,
  `--color-brand-primary-light`, `--color-brand-accent`, `--color-brand-accent-hover`).
- `Semantic` — 8 tokens (success, danger, warning, info + variantes `-hover`).
- `Neutral` — 6 tokens (bg, surface, border, text, text-muted, text-inverse).

**`Typography`** — 6 subgrupos:

- `Font families` — `--font-sans`, `--font-mono`.
- `Font sizes` — 8 escalas (`xs` → `4xl`).
- `Font weights` — 4 pesos (regular, medium, semibold, bold).
- `Line heights` — 3 valores (tight, normal, relaxed).
- `Letter spacing` — 3 valores (tight, normal, wide).
- `Demo` — muestra `h1`, `h2`, `h3`, párrafo y `code` reales.

**`Spacing`** — 8 tokens (`--space-1` → `--space-10`) con barra proporcional y valor.

**`Radius`** — 5 tokens (`--radius-sm` → `--radius-full`) con caja cuadrada demostrativa.

**`Shadows`** — 6 tokens (`--shadow-xs/sm/md/lg/xl/2xl`) sobre fondo tintado para
hacer visible el salto entre intensidades.

**`Layout`** — 3 subgrupos:

- `Grid` — `--grid-columns`, `--grid-gutter` (ejemplo visual de espaciado entre
  celdas), `--grid-container-max-width`.
- `Breakpoints` — 5 tokens (`sm` → `2xl`) con barra escalada.
- `Z-index` — 8 tokens (`base` → `toast`) con pila visual + tabla lateral
  (Token / Profundidad / Valor).

**`Motion`** — 4 subgrupos:

- `Durations` — 5 tokens (`instant` → `slower`) con replay animado.
- `Easings` — 5 curvas (`linear`, `in`, `out`, `in-out`, `spring`) con SVG + bola
  animada, más 2 easings compuestos: `--motion-easing-pendulum` y `--motion-easing-pendulum-damped`
  (amplitud parametrizable vía `--motion-pendulum-amplitude`).
- `Stagger` — 3 tokens (`fast`, `normal`, `slow`) con 5 puntos que aparecen
  escalonados.
- `Barrido de página (4 direcciones)` — basado en `--motion-pasar-pagina`, con grid 8×4 y
  4 variantes diagonales: `sweepCellTlBr`, `sweepCellTrBl`, `sweepCellBlTr`,
  `sweepCellBrTl`. Cada bloque muestra la dirección + el nombre de la clase CSS
  aplicable.

**`Dark`** — todo el catálogo (7 secciones) con `data-theme="dark"`.

**`HighContrast`** — todo el catálogo con `data-theme="high-contrast"`.

### TS-011 (completado)

- Comando `npm run build-storybook` genera `storybook-static/` (~8.5 MB).
- `storybook-static/` está en `frontend/.gitignore` (no versionado; reproducible con el comando).
- Fuentes self-hosted movidas a `src/styles/fuentes/` (Inter + JetBrains Mono), importadas vía `typography.css`.
- `preview-head.html` eliminado (no era necesario; las fuentes se cargan vía `preview.tsx` → `typography.css` → `fuentes.css`).
- Warnings conocidos y aceptados: `Skipping docgen` + `chunkSizeWarningLimit` (internos de Storybook).

### Pendiente

- (nada)

- Build estatico versionado (TS-011)

## Build estático

`npm run build-storybook` genera el sitio estático en `frontend/storybook-static/`
(~8.5 MB). El directorio **no se versiona** en git: está en `frontend/.gitignore`.
Se regenera con el comando cuando se necesita revisar o desplegar.

### Verificación del build

```bash
cd frontend
npm run build-storybook    # debe terminar con exit 0
ls storybook-static/        # debe contener index.html + assets/ + sb-*/
```

### Warnings esperados (no bloqueantes)

| Warning                                                   | Origen                      | Estado   |
| --------------------------------------------------------- | --------------------------- | -------- |
| \`Skipping docgen for .storybook/preview.tsx\`            | \`react-docgen-typescript\` | Aceptado |
| \`Some chunks are larger than 500 kB after minification\` | Vite (chunks de Storybook)  | Aceptado |

Ambos son internos de Storybook/Vite, no del código del proyecto. Documentación
detallada en [\`warnings-storybook.md\`](./warnings-storybook.md).

---

## Convenciones de stories

Segun agente-frontend.md seccion 5, cada componente atomico/molecular/organismo
debe tener su archivo .stories.tsx con las siguientes stories minimas:

| Story      | Cuando                                          |
| ---------- | ----------------------------------------------- |
| Default    | Estado base del componente                      |
| Variants   | Todas las variantes visuales (colores, tamanos) |
| States     | loading, disabled, error, empty                 |
| Responsive | Viewports: mobile-vertical, tablet, desktop, tv |
| DarkMode   | Variante en tema oscuro                         |

En TS-008 se creo solo `Default` del Button como ejemplo. En TS-009 se
completaron las 5 stories: `Default`, `Variants`, `Sizes`, `States`, `DarkMode`.

## Ubicacion de las stories

Junto al componente, en su carpeta:

- `frontend/src/components/atoms/Button/Button.tsx`
- `frontend/src/components/atoms/Button/Button.module.css`
- `frontend/src/components/atoms/Button/Button.types.ts`
- `frontend/src/components/atoms/Button/Button.stories.tsx`
- `frontend/src/components/atoms/Button/index.ts`

Y para el átomo DesignTokens (TS-010):

- `frontend/src/components/DesignTokens/DesignTokens.tsx`
- `frontend/src/components/DesignTokens/DesignTokens.module.css`
- `frontend/src/components/DesignTokens/DesignTokens.types.ts`
- `frontend/src/components/DesignTokens/DesignTokens.stories.tsx`
- `frontend/src/components/DesignTokens/index.ts`

## Valores reales vs representación en Storybook (TS-148)

**Los valores reales de los design tokens viven en `frontend/src/styles/branding/`**
(17 archivos CSS por propiedad + 3 themes). **Storybook es solo la representación
visual** de esos valores; no es la fuente de verdad.

- **Fuente de verdad**: `frontend/src/styles/branding/` (ver [`design-tokens.md`](../../componentes/design-tokens.md)).
- **Storybook**: representa los tokens en stories (`DesignTokens/Overview`, `Atoms/Button`, etc.) para validación visual.
- **Regla**: si un token cambia en `branding/`, Storybook lo refleja automáticamente (porque las stories consumen `var(--...)`). No hay que duplicar valores en las stories.

## Utilidades CSS (`branding/utilities/`)

Además de los tokens, `branding/utilities/` contiene 2 archivos de utilidades
reutilizables:

- `container.css` — `.card-container`, `.grid-container`, `.sidebar-container`,
  `.main-container` (declaran `container-type: inline-size` + `container-name`).
- `truncate.css` — `.truncate` (1 línea) y `.truncate-2/3/4` (N líneas).

**Componentes de truncado** (TS-145):

- `Atoms/Utilities/TruncateTooltip` — 1 línea + tooltip nativo (`.truncateText`).
- `Atoms/Utilities/TruncateLineClamp` — N líneas (`.truncate-2/3/4`).

Los 4 botones (`Button`, `ButtonMotionShine`, `ButtonMotionVibrate`, `ButtonMotionWave`) tienen 4 stories adicionales para validar `truncateType`: `TruncateTooltip`, `TruncateLineClamp2`, `TruncateLineClamp4`, `TruncateNone`.

**Documentación de los componentes**:

- [`componentes/atoms/utilities/container.md`](../../componentes/atoms/utilities/container.md)
- [`componentes/atoms/utilities/truncate.md`](../../componentes/atoms/utilities/truncate.md)

Estas utilidades se usan en los componentes `Atoms/Utilities/Container` y
`Atoms/Utilities/Truncate` (stories con Default + DarkMode). Los `@container`
específicos viven en el CSS Module de cada componente, usando los tokens de
`space.css` para los umbrales.

## Configuracion del glob

main.ts busca stories en:

    stories: ['../src/**/*.stories.@(ts|tsx)']

Cualquier archivo .stories.tsx bajo src/ es detectado automaticamente.

## Fuentes self-hosted

Las fuentes de la plataforma viven en \`frontend/src/styles/fuentes/\`:

- \`fuentes.css\` — declara los \`@font-face\` para \`Inter\` (400/500/600/700) y \`JetBrains Mono\` (400/500).
- \`Inter-_.woff2\`, \`JetBrainsMono-_.woff2\` — archivos referenciados con rutas relativas.

Storybook los carga vía \`preview.tsx\` → \`branding/typography.css\` → \`fuentes/fuentes.css\`.
Vite los hashea al build (\`Inter-Regular-<hash>.woff2\`), aplicando cache inmutable.

### Verificar que las fuentes cargan

En Storybook (\`http://localhost:3010/\`), abrir DevTools → Console del iframe
(cambiar el dropdown de \`top\` al iframe \`sb-show-preview\`) y ejecutar:

```js
document.fonts.forEach(f => console.log(\`\${f.family} | peso \${f.weight} | \${f.status}\`));
```

Salida esperada:

```
Inter | peso 400 | loaded
Inter | peso 500 | loaded
Inter | peso 600 | unloaded  (se carga al abrir \`Typography\`)
Inter | peso 700 | unloaded  (idem)
JetBrains Mono | peso 400 | unloaded  (se carga al mostrar \`code\`)
JetBrains Mono | peso 500 | unloaded  (idem)
```

\`unloaded\` no es error: significa declarada pero sin texto visible que la use.

---

## Warnings conocidos

### `Skipping docgen` para `.storybook/preview.tsx`

Storybook muestra en cada build:

    - Vite [plugin vite:react-docgen-typescript] Skipping docgen for
      ".../.storybook/preview.tsx" because it is not included in the
      active TypeScript project.

**Es informativo, no bloqueante.** Documentación completa en:

[`warnings-storybook.md`](./warnings-storybook.md)

## Referencias

- agente-frontend.md seccion 5 (Storybook)
- agente-frontend.md seccion 2 (estructura .storybook/)
- Storybook docs: https://storybook.js.org/docs
- Autodocs: https://storybook.js.org/docs/writing-docs/autodocs
- Warning aceptado: [`warnings-storybook.md`](./warnings-storybook.md)

---

## Motion demos del Button (TS-147)

Los 3 componentes de motion del Button tienen stories por dispositivo, con
valores estáticos de `size` y `fontSize` basados en los estándares del proyecto:

| Story     | Viewport  | `size` | `fontSize` | Fuente                                               |
| --------- | --------- | ------ | ---------- | ---------------------------------------------------- |
| `Default` | —         | `m`    | (size)     | —                                                    |
| `Mobile`  | 393×873   | `s`    | `sm`       | `mobile-chrome` / `mobile-android` / `mobile-safari` |
| `Tablet`  | 768×1024  | `m`    | `base`     | `tablet` (iPad portrait)                             |
| `Desktop` | 1920×1080 | `m`    | `base`     | `desktop`                                            |
| `TvFhd`   | 1920×1080 | `l`    | `lg`       | `tv-fhd` (fuente ≥18px, target ≥48px)                |
| `Tv4k`    | 3840×2160 | `xl`   | `xl`       | `tv-4k`                                              |

**Criterio "usuario elige"**: los 3 componentes se evalúan visualmente en
Storybook (`Atoms/ButtonMotionShine`, `Atoms/ButtonMotionWave`,
`Atoms/ButtonMotionVibrate`); el elegido se promueve a componente estable y los
otros 2 se conservan como referencia.

**Props personalizables** (comunes a los 3): `variant`, `size`, `radius`,
`shadow`, `fontFamily`, `fontSize`, `fontWeight`, `lineHeight`,
`letterSpacing`, `theme` (`light`/`dark`/`high-contrast`), `children`.

**Tema dark + ghost**: el texto usa `--color-brand-primary` (cian en dark) para
no perderse sobre el fondo oscuro.

---

## Página principal usa ButtonMotionWave (TS-148)

La página principal (`frontend/src/app/App.tsx`) usa `<ButtonMotionWave>` en lugar
del botón nativo `.counter`. El botón mantiene el texto `Count is {count}` y el
contador, y añade la onda expansiva de `ButtonMotionWave` en cada click.

- **Componente**: `frontend/src/components/atoms/buttons/ButtonMotionWave/`
- **Story**: `Atoms/ButtonMotionWave`
- **Validación visual**: el botón de la página de inicio (`:3000`) debe verse y
  comportarse como el de Storybook (`:3010`).
