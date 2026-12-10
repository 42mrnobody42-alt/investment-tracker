import type { Meta, StoryObj } from '@storybook/react-vite';

import { TruncateLineClamp } from './TruncateLineClamp';

const meta: Meta<typeof TruncateLineClamp> = {
  title: 'Atoms/Utilities/TruncateLineClamp',
  component: TruncateLineClamp,
  argTypes: {
    lines: { control: 'select', options: [1, 2, 3, 4] },
    as: { control: 'select', options: ['span', 'p', 'div', 'h1', 'h2', 'h3', 'h4'] },
  },
  parameters: {
    docs: {
      description: {
        component: [
          'Corta texto con ellipsis por N líneas (line-clamp).',
          'Usa `branding/utilities/truncate.css`.',
          '',
          '| Líneas | Clase |',
          '| --- | --- |',
          '| 1 | `.truncateText` |',
          '| 2 | `.truncate-2` |',
          '| 3 | `.truncate-3` |',
          '| 4 | `.truncate-4` |',
        ].join('\n'),
      },
    },
  },
};

export default meta;
type Story = StoryObj<typeof TruncateLineClamp>;

const LONG_TEXT =
  'Este es un texto extremadamente largo de ejemplo que se debe cortar con ellipsis. ' +
  'Se repite varias veces para asegurar que excede el ancho del contenedor de 320px. ' +
  'Palabra tras palabra, línea tras línea, hasta que el truncate tenga efecto. ' +
  'El line-clamp cortará el texto al número de líneas configurado. ' +
  'Fin del texto de ejemplo.';

const cardStyle: React.CSSProperties = {
  width: '320px',
  padding: 'var(--space-2)',
  border: 'var(--border-width) solid var(--color-border)',
  borderRadius: 'var(--radius-md)',
  background: 'var(--color-surface)',
};

export const Default: Story = {
  args: { lines: 1 },
  render: (args) => (
    <div style={cardStyle}>
      <TruncateLineClamp {...args}>{LONG_TEXT}</TruncateLineClamp>
    </div>
  ),
};

export const TwoLines: Story = {
  args: { lines: 2 },
  render: (args) => (
    <div style={cardStyle}>
      <TruncateLineClamp {...args}>{LONG_TEXT}</TruncateLineClamp>
    </div>
  ),
};

export const FourLines: Story = {
  args: { lines: 4 },
  render: (args) => (
    <div style={cardStyle}>
      <TruncateLineClamp {...args}>{LONG_TEXT}</TruncateLineClamp>
    </div>
  ),
};

export const DarkMode: Story = {
  args: { lines: 2 },
  render: (args) => (
    <div data-theme="dark" style={{ ...cardStyle, background: 'var(--color-bg)' }}>
      <TruncateLineClamp {...args}>{LONG_TEXT}</TruncateLineClamp>
    </div>
  ),
};
