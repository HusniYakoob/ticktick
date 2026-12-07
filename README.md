# Tick Tick: ticktick.site

Being rebuilt from the original PHP site (CodeIgniter 4 + MySQL on OrangeHost)
into a static site on Vercel with Supabase for the catalogue, photos and admin.

- `legacy/`: the original site, kept as the reference for the rebuild.
  `legacy/app` (controllers, models, views), `legacy/public` (assets and the
  uploaded brand logos and watch photos) and `legacy/ticktick.sql` (the
  database export, without the admin password hash). No secrets are kept here.
