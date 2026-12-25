import { defineConfig } from 'astro/config';
import tailwindcss from '@tailwindcss/vite';

export default defineConfig({
  site: 'https://rhemvi.github.io',
  base: '/omaclip-docs/',
  markdown: { shikiConfig: { theme: 'github-dark' } },
  vite: { plugins: [tailwindcss()] },
  devToolbar: { enabled: false },
});
