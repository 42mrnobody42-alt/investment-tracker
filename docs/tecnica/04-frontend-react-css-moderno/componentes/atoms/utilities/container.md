# Container (utilidad CSS)

**Ubicación**: 'frontend/src/styles/branding/utilities/container.css'
**Componente React**: 'frontend/src/components/atoms/Utilities/Container/'
**Story**: 'Atoms/Utilities/Container'

## Qué es

Utilidad CSS que declara 'container-type: inline-size' + 'container-name' en
los contenedores autorizados. Permite que los hijos usen '@container' para
adaptarse al ancho del contenedor (no al viewport).

## Clases disponibles

| Clase                | 'container-name' | Uso                                |
| -------------------- | ---------------- | ---------------------------------- |
| '.card-container'    | 'card'           | Contenedor de Card                 |
| '.grid-container'    | 'grid'           | Contenedor de Grid                 |
| '.sidebar-container' | 'sidebar'        | Contenedor de Sidebar              |
| '.main-container'    | 'main'           | Contenedor principal del Workspace |

## Cómo se usa

```css
/* En el CSS Module de un componente hijo */
@container card (min-width: 400px) {
  .title {
    font-size: var(--font-size-lg);
  }
}
```

```tsx
/* En el componente padre */
import { Container } from "@components/atoms/Utilities/Container";

<Container kind="card">
  <Card>...</Card>
</Container>;
```

## Reglas

- Las reglas '@container' específicas viven en el CSS Module de cada componente.
  'container.css' solo declara la identidad del contenedor.
- Los umbrales ('min-width: 400px') deben ser tokens de 'space.css' (no
  hardcodeados).
- No centralizar '@container' en 'container.css': cada componente tiene su
  propio comportamiento responsivo.

## `.truncate-text-container` (TS-145)

Contenedor para el truncado de texto. Se aplica en el host de `TruncateTooltip` y `TruncateLineClamp`:

| Clase | `container-name` | Uso |
| --- | --- | --- |
| `.truncate-text-container` | `truncate-text` | Host de `TruncateTooltip` (1 línea + tooltip) y `TruncateLineClamp` (N líneas) |

**Reglas**:

- `container-type: inline-size` permite que el host se adapte al ancho del padre (el botón).
- `max-width: 100%` limita el host al ancho del padre.
- **No se usa `width: 100%`** en el contenedor: el ancho lo define el botón (inline `width` + `maxWidth`), y el host lo hereda.
- Se importa en `index.css` y `preview.tsx` (junto con `truncate.css`).

**Componentes que lo usan**:

- `Atoms/Utilities/TruncateTooltip` — host con `.truncateText` (display: block + text-overflow: ellipsis).
- `Atoms/Utilities/TruncateLineClamp` — host con `.truncate-2/3/4` (display: -webkit-box + -webkit-line-clamp).
