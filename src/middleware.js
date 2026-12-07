// Cache public pages at Vercel's edge briefly: fast for visitors, and an
// edit in the admin is live within about half a minute.
export async function onRequest({ url, request }, next) {
  const res = await next();
  if (request.method === 'GET' && !url.pathname.startsWith('/admin') && res.status < 500) {
    res.headers.set('Cache-Control', 'public, max-age=0, must-revalidate');
    res.headers.set('Vercel-CDN-Cache-Control', 'max-age=30, stale-while-revalidate=60');
  }
  return res;
}
