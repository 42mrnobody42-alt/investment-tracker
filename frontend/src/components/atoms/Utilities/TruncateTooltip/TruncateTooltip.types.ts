import type { HTMLAttributes, ReactNode } from 'react';

export interface TruncateTooltipProps extends HTMLAttributes<HTMLElement> {
  /** Texto a mostrar (y a usar como tooltip nativo). */
  children: ReactNode;
  /** Etiqueta HTML a usar (default: 'span'). */
  as?: 'span' | 'p' | 'div' | 'h1' | 'h2' | 'h3' | 'h4';
  /** Ancho máximo del host (ej. '320px', '100%'). */
  maxWidth?: string;
}
