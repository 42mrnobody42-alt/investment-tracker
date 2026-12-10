import type { Meta, StoryObj } from '@storybook/react-vite';

import { Container } from './Container';

const meta: Meta<typeof Container> = {
  title: 'Atoms/Utilities/Container',
  component: Container,
  argTypes: {
    kind: {
      control: 'select',
      options: ['card', 'grid', 'sidebar', 'main', 'header', 'workspace'],
    },
  },
  parameters: {
    docs: {
      description: {
        component: [
          'Declara `container-type: inline-size` + `container-name` para que los hijos usen `@container`.',
          'Usa `branding/utilities/container.css`.',
          '',
          '| kind | container-name | Uso |',
          '| --- | --- | --- |',
          '| card | `card` | Contenedor de Card |',
          '| grid | `grid` | Contenedor de Grid |',
          '| sidebar | `sidebar` | Barra lateral plegable |',
          '| main | `main` | Contenedor principal del Main |',
          '| header | `header` | Barra superior (TopBar) |',
          '| workspace | `workspace` | Área de trabajo |',
        ].join('\n'),
      },
    },
  },
};

export default meta;
type Story = StoryObj<typeof Container>;

const boxStyle: React.CSSProperties = { padding: '8px', border: '1px dashed var(--color-border)' };

export const Card: Story = {
  args: { kind: 'card' },
  render: (args) => (
    <Container {...args}>
      <div style={boxStyle}>Contenido de card.</div>
    </Container>
  ),
};

export const Grid: Story = {
  args: { kind: 'grid' },
  render: (args) => (
    <Container {...args}>
      <div style={boxStyle}>1</div>
      <div style={boxStyle}>2</div>
      <div style={boxStyle}>3</div>
    </Container>
  ),
};

export const Sidebar: Story = {
  args: { kind: 'sidebar' },
  render: (args) => (
    <Container {...args}>
      <div style={boxStyle}>Sidebar plegable.</div>
    </Container>
  ),
};

export const Main: Story = {
  args: { kind: 'main' },
  render: (args) => (
    <Container {...args}>
      <div style={boxStyle}>Main ocupa el resto del espacio.</div>
    </Container>
  ),
};

export const Header: Story = {
  args: { kind: 'header' },
  render: (args) => (
    <Container {...args}>
      <div style={boxStyle}>Header (TopBar).</div>
    </Container>
  ),
};

export const Workspace: Story = {
  args: { kind: 'workspace' },
  render: (args) => (
    <Container {...args}>
      <div style={boxStyle}>Workspace (área de trabajo).</div>
    </Container>
  ),
};
