import { catalogue } from '../lib/data.js';
import { upload } from '../lib/config.js';

// Index for the header search, built with the site (replaces /search/live).
export async function GET() {
  const { products } = await catalogue();
  const rows = products.map((p) => ({
    name: p.name,
    model: p.model || '',
    brand_name: p.brand_name,
    url: `/products/${p.slug}`,
    image: p.primary_image ? upload(p.primary_image.image_path) : '/assets/images/placeholder.svg',
  }));
  return new Response(JSON.stringify(rows), { headers: { 'Content-Type': 'application/json' } });
}
