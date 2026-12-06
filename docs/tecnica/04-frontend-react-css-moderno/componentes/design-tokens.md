# Design Tokens del frontend (TS-148)

Los design tokens son la **fuente de verdad** de la identidad visual del frontend.
Viven en `frontend/src/styles/branding/` y se organizan en **17 archivos CSS por
propiedad**, más 3 archivos de tema (solo colores).

**Regla**: los componentes **nunca** hardcodean valores (`2px`, `5s`, `#0f172a`,
`z-index: 1300`, `scale(0.97)`, etc.). Siempre consumen `var(--...)` desde
`branding/`.

## Archivos de `branding/`

| Archivo              | Tokens que contiene                                                                                              |
| -------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `colors.css`         | `--color-*` (brand, semantic, text, bg, surface, border, inverse, muted)                                         |
| `typography.css`     | `--font-*`, `--font-size-*`, `--font-weight-*`, `--line-height-*`, `--letter-spacing-*`, `--button-typography-*` |
| `space.css`          | `--space-*`, `--button-spacing-*`, `--button-gap-*`                                                              |
| `breakpoint.css`     | `--breakpoint-*`                                                                                                 |
| `grid.css`           | `--grid-*`                                                                                                       |
| `z-index.css`        | `--z-index-*`                                                                                                    |
| `radius.css`         | `--radius-*` + `--radius-none`                                                                                   |
| `shadow.css`         | `--shadow-*`                                                                                                     |
| `card.css`           | `--card-*`                                                                                                       |
| `table.css`          | `--table-*`                                                                                                      |
| `alert.css`          | `--alert-*`                                                                                                      |
| `opacity.css`        | `--opacity-*` (disabled, transparent, wave-thin, wave-thick, shine)                                              |
| `outline.css`        | `--outline-width`, `--outline-offset`                                                                            |
| `scale.css`          | `--scale-*` (graduales: 0, 0.97, 2, 2.5)                                                                         |
| `motion.css`         | `--motion-duration-*`, `--motion-easing-*`, `--motion-stagger-*`                                                 |
| `motion-wave.css`    | `--motion-duration-wave`, `--button-motion-wave-ring-thin`, `--button-motion-wave-ring-thick`                    |
| `motion-shine.css`   | `--motion-duration-shine`, `--button-motion-shine-lift`                                                          |
| `motion-vibrate.css` | `--motion-duration-vibrate`, `--button-motion-vibrate-offset`                                                    |

## Archivos de tema (solo colores)

| Archivo                    | Tokens que contiene                      |
| -------------------------- | ---------------------------------------- |
| `themes/light.css`         | Solo `--color-*` (valores light)         |
| `themes/dark.css`          | Solo `--color-*` (valores dark)          |
| `themes/high-contrast.css` | Solo `--color-*` (valores high-contrast) |

## Reglas

1. **Todo valor visual** (color, spacing, tipografía, radius, shadow, z-index, opacidad, outline, scale, motion) debe venir de un token de `branding/`.
2. **Si falta un token**, se crea en el archivo correspondiente por propiedad de `branding/` (`space.css`, `radius.css`, `grid.css`, `z-index.css`, `shadow.css`, `typography.css`, `motion.css`, etc.). Si es transversal, se elige el archivo de la propiedad más cercana. **No se hardcodea**.
3. **Excepción**: efectos especiales, modernos o llamativos (ej. animaciones complejas, gradientes únicos) pueden vivir en el CSS del componente, pero deben documentarse y justificarse.
4. **Los nombres de los tokens no cambian** una vez creados (otros componentes dependen de ellos).
5. **`branding/` se edita con ayuda del agente** (archivos y ediciones). Ya no se regenera con Style Dictionary (TS-148).

## Uso en componentes

```css
/* ✅ Correcto */
.button {
  padding: var(--button-spacing-padding-m);
  color: var(--color-text-inverse);
  border-radius: var(--radius-md);
  box-shadow: var(--shadow-sm);
  transition: transform var(--motion-duration-fast) var(--motion-easing-out);
}

/* ❌ Incorrecto (hardcodeo) */
.button {
  padding: 8px 24px;
  color: #ffffff;
  border-radius: 8px;
  box-shadow: 0 1px 2px 0 rgba(15, 23, 42, 0.05);
  transition: transform 0.15s cubic-bezier(0, 0, 0.2, 1);
}
```
