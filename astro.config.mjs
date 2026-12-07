import { defineConfig } from 'astro/config';
import vercel from '@astrojs/vercel';

// Pages are rendered on Vercel from the Supabase catalogue and cached for a
// few seconds (see src/middleware.js), so admin changes show up on their own.
export default defineConfig({
  site: 'https://ticktick.site',
  output: 'server',
  adapter: vercel(),
  trailingSlash: 'never',
});
