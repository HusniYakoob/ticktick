# Tick Tick — ticktick.site

Static Astro site on Vercel. The catalogue (brands, watches, photos) lives in
Supabase; every page is built from it at deploy time.

- `src/pages` — public pages (same markup and `public/assets/css/style.css` as the old PHP site)
- `src/pages/admin` + `src/admin/admin.js` — admin panel at `/admin` (Supabase login)
- `src/lib/config.js` — Supabase URL + publishable key, WhatsApp number, socials
- `legacy/` — the old CodeIgniter site, kept for reference only (not deployed)

## How updates go live
Saving anything in `/admin` calls a Vercel deploy hook, which rebuilds the site
(about a minute). Create the hook in Vercel → Project → Settings → Git →
Deploy Hooks (branch `main`) and paste it in `/admin` → Website Updates.

## Admin access
Logins are Supabase Auth users whose email is in the `admins` table. Row level
security lets only those users change data or upload photos.

## Local
    npm ci && npm run dev

Commits must use an identity linked to a GitHub account, or Vercel refuses the deploy.
