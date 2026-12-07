import { defineConfig } from 'astro/config';

// Static site: every page is built from the Supabase catalogue at deploy time.
export default defineConfig({
  site: 'https://ticktick.site',
  trailingSlash: 'never',
  build: { format: 'directory' },
});
