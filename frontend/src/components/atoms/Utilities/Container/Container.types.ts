import type { HTMLAttributes, ReactNode } from 'react';

export type ContainerKind = 'card' | 'grid' | 'sidebar' | 'main' | 'header' | 'workspace';

export interface ContainerProps extends HTMLAttributes<HTMLDivElement> {
  /** Tipo de contenedor (define container-name). Default: 'card'. */
  kind?: ContainerKind;
  /** Contenido del contenedor. */
  children: ReactNode;
}
