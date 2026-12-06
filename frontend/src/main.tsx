import '@styles/branding/colors.css';
import '@styles/branding/typography.css';
import '@styles/branding/radius.css';
import '@styles/branding/shadow.css';
import '@styles/branding/card.css';
import '@styles/branding/table.css';
import '@styles/branding/alert.css';
import '@styles/branding/opacity.css';
import '@styles/branding/outline.css';
import '@styles/branding/scale.css';
import '@styles/branding/space.css';
import '@styles/branding/breakpoint.css';
import '@styles/branding/grid.css';
import '@styles/branding/z-index.css';
import '@styles/branding/motion.css';
import '@styles/index.css';

import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';

import App from '@app/App.tsx';

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <App />
  </StrictMode>,
);
