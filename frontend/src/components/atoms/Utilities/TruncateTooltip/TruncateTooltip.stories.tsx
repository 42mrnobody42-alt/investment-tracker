import type { Meta, StoryObj } from '@storybook/react-vite';

import { TruncateTooltip } from './TruncateTooltip';

const meta: Meta<typeof TruncateTooltip> = {
  title: 'Atoms/Utilities/TruncateTooltip',
  component: TruncateTooltip,
  argTypes: {
    as: { control: 'select', options: ['span', 'p', 'div', 'h1', 'h2', 'h3', 'h4'] },
  },
  parameters: {
    docs: {
      description: {
        component: [
          'Corta el texto en 1 línea con ellipsis y muestra el texto completo',
          'en un tooltip nativo (`title`) al hacer hover.',
          'Usa `branding/utilities/truncate.css` (`.truncateText`).',
        ].join('\n'),
      },
    },
  },
};

export default meta;
type Story = StoryObj<typeof TruncateTooltip>;

const LONG_TEXT =
  'Este es un texto extremadamente largo de ejemplo que se debe cortar con ellipsis. ' +
  'Se repite varias veces para asegurar que excede el ancho del contenedor de 320px. ' +
  'Palabra tras palabra, línea tras línea, hasta que el truncate tenga efecto. ' +
  'El tooltip nativo mostrará este texto completo al hacer hover sobre el elemento. ' +
  'Fin del texto de ejemplo.';

const cardStyle: React.CSSProperties = {
  width: '320px',
  padding: 'var(--space-2)',
  border: 'var(--border-width) solid var(--color-border)',
  borderRadius: 'var(--radius-md)',
  background: 'var(--color-surface)',
};

export const Default: Story = {
  render: (args) => (
    <div style={cardStyle}>
      <TruncateTooltip {...args}>{LONG_TEXT}</TruncateTooltip>
    </div>
  ),
};

export const DarkMode: Story = {
  render: (args) => (
    <div data-theme="dark" style={{ ...cardStyle, background: 'var(--color-bg)' }}>
      <TruncateTooltip {...args}>{LONG_TEXT}</TruncateTooltip>
    </div>
  ),
};
