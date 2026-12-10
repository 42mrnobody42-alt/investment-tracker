import styles from './TruncateTooltip.module.css';

import type { FC } from 'react';

import type { TruncateTooltipProps } from './TruncateTooltip.types';

/**
 * TruncateTooltip — corta el texto en 1 línea con ellipsis y muestra el
 * texto completo en un tooltip nativo (`title`) al hacer hover.
 * Usa las clases de `branding/utilities/truncate.css` + `TruncateTooltip.module.css`.
 */
export const TruncateTooltip: FC<TruncateTooltipProps> = ({
  children,
  as: Tag = 'span',
  className,
  title,
  maxWidth,
  style,
  ...rest
}) => {
  const text = typeof children === 'string' ? children : '';
  const classes = ['truncate-text-container', 'truncateText', styles.host, className]
    .filter(Boolean)
    .join(' ');
  const mergedStyle = maxWidth ? { ...style, maxWidth } : style;

  return (
    <Tag className={classes} title={title ?? text} style={mergedStyle} {...rest}>
      {children}
    </Tag>
  );
};
