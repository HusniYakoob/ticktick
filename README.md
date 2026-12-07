# Tick Tick — ticktick.site

Astro site on Vercel. The catalogue (brands, watches, photos) lives in
Supabase; pages are rendered from it on request and cached at Vercel's edge
for 30 seconds, so changes made in the admin go live on their own.

- `src/pages` — public pages (same markup and `public/assets/css/style.css` as the old PHP site)
- `src/pages/admin` + `src/admin/admin.js` — admin panel at `/admin` (Supabase login)
- `src/lib/config.js` — Supabase URL + publishable key, WhatsApp number, socials
- `legacy/` — the old CodeIgniter site, kept for reference only (not deployed)

## Admin access
Same as the old site: sign in with username and password; Super Admins manage
users (Admin / Super Admin, active or not), Admins manage brands and products.
Accounts are Supabase Auth users listed in `admin_users`; row level security
lets only active admins change data or upload photos, and user changes go
through the `admin_save_user` / `admin_delete_user` database functions.

## Local
    npm ci && npm run dev

Commits must use an identity linked to a GitHub account, or Vercel refuses the deploy.
