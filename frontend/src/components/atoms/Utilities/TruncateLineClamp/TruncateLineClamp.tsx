import styles from './TruncateLineClamp.module.css';

import type { FC } from 'react';

import type { TruncateLineClampProps } from './TruncateLineClamp.types';

export const TruncateLineClamp: FC<TruncateLineClampProps> = ({
  lines = 1,
  children,
  as: Tag = 'span',
  className,
  maxWidth,
  style,
  ...rest
}) => {
  const cls = lines === 1 ? 'truncateText' : `truncate-${lines}`;
  const classes = ['truncate-text-container', cls, styles.truncateHost, className]
    .filter(Boolean)
    .join(' ');
  const mergedStyle = maxWidth ? { ...style, maxWidth } : style;

  return (
    <Tag className={classes} style={mergedStyle} {...rest}>
      {children}
    </Tag>
  );
};
