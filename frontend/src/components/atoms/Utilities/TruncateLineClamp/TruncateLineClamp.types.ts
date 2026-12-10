import type { HTMLAttributes, ReactNode } from 'react';

export type TruncateLineClampLines = 1 | 2 | 3 | 4;

export interface TruncateLineClampProps extends HTMLAttributes<HTMLElement> {
  /** Número de líneas antes de cortar con ellipsis. Default: 1. */
  lines?: TruncateLineClampLines;
  /** Contenido a truncar. */
  children: ReactNode;
  /** Etiqueta HTML a usar (default: 'span'). */
  as?: 'span' | 'p' | 'div' | 'h1' | 'h2' | 'h3' | 'h4';
  /** Ancho máximo del host (ej. '320px', '100%'). */
  maxWidth?: string;
}
