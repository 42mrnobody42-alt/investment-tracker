import type { Meta, StoryObj } from '@storybook/react-vite';

import { ButtonMotionShine } from './ButtonMotionShine';

const meta: Meta<typeof ButtonMotionShine> = {
  title: 'Atoms/buttons/ButtonMotionShine',
  component: ButtonMotionShine,
  argTypes: {
    children: { control: 'text' },
    variant: { control: 'select', options: ['primary', 'secondary', 'ghost', 'danger'] },
    size: { control: 'select', options: ['xxs', 'xs', 's', 'm', 'l', 'xl', 'xxl'] },
    radius: { control: 'select', options: ['none', 'sm', 'md', 'lg', 'xl', 'full'] },
    shadow: { control: 'select', options: ['none', 'xs', 'sm', 'md', 'lg', 'xl', '2xl'] },
    fontFamily: { control: 'select', options: ['sans', 'mono'] },
    fontSize: { control: 'select', options: ['xs', 'sm', 'base', 'lg', 'xl', '2xl'] },
    fontWeight: { control: 'select', options: ['regular', 'medium', 'semibold', 'bold'] },
    lineHeight: { control: 'select', options: ['tight', 'normal', 'relaxed'] },
    letterSpacing: { control: 'select', options: ['tight', 'normal', 'wide'] },
    theme: { control: 'select', options: [undefined, 'light', 'dark', 'high-contrast'] },
    maxWidth: {
      control: 'select',
      options: ['auto', 'xs', 'sm', 'md', 'lg', 'xl', '15%', '30%', '50%', '70%', '100%', 'none'],
    },
    truncateType: { control: 'select', options: ['none', 'tooltip', 'lineclamp'] },
    truncateLines: {
      control: 'select',
      options: [1, 2, 3, 4],
      if: { arg: 'truncateType', eq: 'lineclamp' },
    },
    loading: { control: 'boolean' },
    disabled: { control: 'boolean' },
  },
  parameters: {
    docs: {
      description: {
        component: [
          'Botón con **shine sweep** + hundirse al click.',
          '',
          '| Prop | Opciones | Default |',
          '| --- | --- | --- |',
          '| `truncateType` | none, tooltip, lineclamp | tooltip |',
          '| `truncateLines` | 1, 2, 3, 4 | 2 |',
          '| `maxWidth` | auto, xs, sm, md, lg, xl, 15%, 30%, 50%, 70%, 100%, none | auto |',
        ].join('\n'),
      },
    },
  },
};
export default meta;
type Story = StoryObj<typeof ButtonMotionShine>;
export const Default: Story = { args: { children: 'MotionShine' } };

export const Mobile: Story = {
  args: { children: 'Mobile', size: 's', fontSize: 'sm' },
  parameters: {
    viewport: { defaultViewport: 'mobile1' },
    docs: { description: { story: '393×873' } },
  },
};

export const Tablet: Story = {
  args: { children: 'Tablet', size: 'm', fontSize: 'base' },
  parameters: {
    viewport: { defaultViewport: 'tablet' },
    docs: { description: { story: '768×1024' } },
  },
};

export const Desktop: Story = {
  args: { children: 'Desktop', size: 'm', fontSize: 'base' },
  parameters: {
    viewport: { defaultViewport: 'desktop' },
    docs: { description: { story: '1920×1080' } },
  },
};

export const TvFhd: Story = {
  args: { children: 'TV FHD', size: 'l', fontSize: 'lg' },
  parameters: {
    viewport: { defaultViewport: 'tv' },
    docs: { description: { story: '1920×1080 (tv-fhd)' } },
  },
};

export const Tv4k: Story = {
  args: { children: 'TV 4K', size: 'xl', fontSize: 'xl' },
  parameters: {
    viewport: { defaultViewport: 'tv' },
    docs: { description: { story: '3840×2160 (tv-4k)' } },
  },
};

export const TruncateTooltip: Story = {
  args: {
    children:
      'Este es un texto extremadamente largo de ejemplo que se debe cortar con ellipsis. ' +
      'Se repite varias veces para asegurar que excede el ancho del botón. ' +
      'Palabra tras palabra, línea tras línea, hasta que el truncate tenga efecto. ' +
      'Fin del texto de ejemplo.',
    truncateType: 'tooltip',
    maxWidth: 'lg',
  },
  parameters: {
    docs: {
      description: { story: 'truncateType="tooltip" (1 línea) + maxWidth="lg". Tooltip al hover.' },
    },
  },
};

export const TruncateLineClamp2: Story = {
  args: {
    children:
      'Este es un texto extremadamente largo de ejemplo que se debe cortar con ellipsis. ' +
      'Se repite varias veces para asegurar que excede el ancho del botón. ' +
      'Palabra tras palabra, línea tras línea, hasta que el truncate tenga efecto. ' +
      'Fin del texto de ejemplo.',
    truncateType: 'lineclamp',
    truncateLines: 2,
    maxWidth: 'lg',
  },
  parameters: {
    docs: {
      description: {
        story: 'truncateType="lineclamp" + truncateLines=2. El botón crece a 2 líneas.',
      },
    },
  },
};

export const TruncateLineClamp4: Story = {
  args: {
    children:
      'Este es un texto extremadamente largo de ejemplo que se debe cortar con ellipsis. ' +
      'Se repite varias veces para asegurar que excede el ancho del botón. ' +
      'Palabra tras palabra, línea tras línea, hasta que el truncate tenga efecto. ' +
      'Fin del texto de ejemplo.',
    truncateType: 'lineclamp',
    truncateLines: 4,
    maxWidth: 'lg',
  },
  parameters: {
    docs: {
      description: {
        story: 'truncateType="lineclamp" + truncateLines=4. El botón crece a 4 líneas.',
      },
    },
  },
};

export const TruncateNone: Story = {
  args: {
    children:
      'Este es un texto extremadamente largo de ejemplo que se debe cortar con ellipsis. ' +
      'Se repite varias veces para asegurar que excede el ancho del botón. ' +
      'Palabra tras palabra, línea tras línea, hasta que el truncate tenga efecto. ' +
      'Fin del texto de ejemplo.',
    truncateType: 'none',
    maxWidth: 'lg',
  },
  parameters: {
    docs: { description: { story: 'truncateType="none". Sin truncado.' } },
  },
};
