import styles from './Container.module.css';

import type { FC } from 'react';

import type { ContainerKind, ContainerProps } from './Container.types';

const KIND_CLASS: Record<ContainerKind, string> = {
  card: styles.cardKind,
  grid: styles.gridKind,
  sidebar: styles.sidebarKind,
  main: styles.mainKind,
  header: styles.headerKind,
  workspace: styles.workspaceKind,
};

export const Container: FC<ContainerProps> = ({ kind = 'card', children, className, ...rest }) => {
  const classes = [styles.host, KIND_CLASS[kind], `${kind}-container`, className]
    .filter(Boolean)
    .join(' ');

  return (
    <div className={classes} {...rest}>
      {children}
    </div>
  );
};
