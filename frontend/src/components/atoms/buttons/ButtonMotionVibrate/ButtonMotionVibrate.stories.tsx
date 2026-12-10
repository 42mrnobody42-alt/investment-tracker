import type { Meta, StoryObj } from '@storybook/react-vite';

import { ButtonMotionVibrate } from './ButtonMotionVibrate';

const meta: Meta<typeof ButtonMotionVibrate> = {
  title: 'Atoms/buttons/ButtonMotionVibrate',
  component: ButtonMotionVibrate,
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
          'Botón con **vibración lateral** (2s) + hundirse al click.',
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
type Story = StoryObj<typeof ButtonMotionVibrate>;
export const Default: Story = { args: { children: 'MotionVibrate' } };

export const Mobile: Story = {
  args: { children: 'Mobile', size: 's', fontSize: 'sm' },
  parameters: { viewport: { defaultViewport: 'mobile1' } },
};

export const Tablet: Story = {
  args: { children: 'Tablet', size: 'm', fontSize: 'base' },
  parameters: { viewport: { defaultViewport: 'tablet' } },
};

export const Desktop: Story = {
  args: { children: 'Desktop', size: 'm', fontSize: 'base' },
  parameters: { viewport: { defaultViewport: 'desktop' } },
};

export const TvFhd: Story = {
  args: { children: 'TV FHD', size: 'l', fontSize: 'lg' },
  parameters: { viewport: { defaultViewport: 'tv' } },
};

export const Tv4k: Story = {
  args: { children: 'TV 4K', size: 'xl', fontSize: 'xl' },
  parameters: { viewport: { defaultViewport: 'tv' } },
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
};
