import { SUPABASE_URL, SUPABASE_KEY } from './config.js';

// Read the catalogue once per build and share it between pages.
async function rest(path) {
  const res = await fetch(`${SUPABASE_URL}/rest/v1/${path}`, {
    headers: { apikey: SUPABASE_KEY, Authorization: `Bearer ${SUPABASE_KEY}` },
  });
  if (!res.ok) throw new Error(`Supabase ${path}: ${res.status} ${await res.text()}`);
  return res.json();
}

// One read serves every part of a page (layout, page, footer); it is never
// kept longer than a few seconds, so edits in the admin always come through.
let cache, cachedAt = 0;
export function catalogue() {
  if (!cache || Date.now() - cachedAt > 5000) { cachedAt = Date.now(); cache = load(); cache.catch(() => { cache = null; }); }
  return cache;
}
function load() {
  return (async () => {
    const [brands, products, images] = await Promise.all([
      rest('brands?select=*&order=sort_order.asc,id.asc'),
      rest('products?select=*&order=sort_order.asc,id.asc&limit=10000'),
      rest('product_images?select=*&order=is_primary.desc,sort_order.asc,id.asc&limit=100000'),
    ]);
    const brandById = new Map(brands.map((b) => [b.id, b]));
    const imagesByProduct = new Map();
    for (const img of images) {
      if (!imagesByProduct.has(img.product_id)) imagesByProduct.set(img.product_id, []);
      imagesByProduct.get(img.product_id).push(img);
    }
    for (const p of products) {
      const b = brandById.get(p.brand_id);
      p.brand_name = b?.name ?? '';
      p.brand_slug = b?.slug ?? '';
      p.images = imagesByProduct.get(p.id) ?? [];
      // Same rule as before: the image marked primary, else the first in order.
      p.primary_image = p.images[0] ?? null;
    }
    for (const b of brands) b.product_count = products.filter((p) => p.brand_id === b.id).length;
    return {
      brands,
      products,
      featuredBrands: brands.filter((b) => b.is_featured),
      featuredProducts: products.filter((p) => p.is_featured),
    };
  })();
}
