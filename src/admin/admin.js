import { createClient } from '@supabase/supabase-js';
import { SUPABASE_URL, SUPABASE_KEY, WHATSAPP, upload, thumb, thumbPath } from '../lib/config.js';

// The public site reads the catalogue live, so saved changes appear there
// within about half a minute; nothing needs publishing.

const sb = createClient(SUPABASE_URL, SUPABASE_KEY);
const $ = (id) => document.getElementById(id);
const esc = (v) => String(v ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const pad = (n) => String(n).padStart(2, '0');

/* ── Flash messages ───────────────────────────────────────── */
let flashTimer;
function flash(type, html, target = 'flash') {
  const box = $(target);
  if (!box) return;
  const icon = type === 'success' ? 'bi-check-circle-fill' : 'bi-exclamation-circle-fill';
  box.innerHTML = `<div class="tt-flash tt-flash-${type} mb-4"><i class="bi ${icon}"></i><div>${html}</div>
    <button class="tt-flash-close" type="button" aria-label="Close"><i class="bi bi-x"></i></button></div>`;
  box.querySelector('.tt-flash-close').onclick = () => (box.innerHTML = '');
  clearTimeout(flashTimer);
  if (type === 'success') flashTimer = setTimeout(() => (box.innerHTML = ''), 8000);
  window.scrollTo({ top: 0, behavior: 'smooth' });
}
// A flash to show on the next view (after navigating).
let pendingFlash = null;
const go = (hash, f) => { pendingFlash = f || null; location.hash = hash; };

/* ── Helpers ─────────────────────────────────────────────── */
function slugify(name) {
  return name.toLowerCase().trim().replace(/[^a-z0-9-]+/g, '-');
}
async function uniqueSlug(table, name, excludeId) {
  const base = slugify(name) || 'item';
  const { data } = await sb.from(table).select('id,slug').like('slug', `${base}%`);
  const taken = new Set((data || []).filter((r) => r.id !== excludeId).map((r) => r.slug));
  let slug = base, i = 1;
  while (taken.has(slug)) slug = `${base}-${i++}`;
  return slug;
}

// Large phone photos are scaled down before upload so pages stay fast.
async function prepareImage(file, { maxSide = 2000, keepUnder = 1.5e6 } = {}) {
  if (file.size <= keepUnder || !/^image\/(jpeg|png|webp)$/.test(file.type)) return file;
  try {
    const bmp = await createImageBitmap(file);
    const scale = Math.min(1, maxSide / Math.max(bmp.width, bmp.height));
    const c = document.createElement('canvas');
    c.width = Math.round(bmp.width * scale); c.height = Math.round(bmp.height * scale);
    c.getContext('2d').drawImage(bmp, 0, 0, c.width, c.height);
    const toBlob = (type, q) => new Promise((r) => c.toBlob(r, type, q));
    let blob = await toBlob('image/webp', 0.9);
    if (!blob || blob.type !== 'image/webp') blob = await toBlob(file.type === 'image/png' ? 'image/png' : 'image/jpeg', 0.9);
    return blob && blob.size < file.size ? blob : file;
  } catch { return file; }
}
const extFor = (blob, name) => ({ 'image/webp': 'webp', 'image/jpeg': 'jpg', 'image/png': 'png', 'image/svg+xml': 'svg', 'image/gif': 'gif' }[blob.type]
  || (name.split('.').pop() || 'jpg').toLowerCase());

// Small WebP copy for cards and lists (the site shows it instead of the
// full photo); same name under thumbs/. A failure here never blocks a save:
// the site falls back to the original.
async function makeThumb(source, path, width) {
  try {
    const bmp = await createImageBitmap(source);
    const scale = Math.min(1, width / bmp.width);
    const c = document.createElement('canvas');
    c.width = Math.round(bmp.width * scale); c.height = Math.round(bmp.height * scale);
    c.getContext('2d').drawImage(bmp, 0, 0, c.width, c.height);
    const blob = await new Promise((r) => c.toBlob(r, 'image/webp', 0.8));
    if (!blob) return;
    await sb.storage.from('uploads').upload(thumbPath(path), blob, { contentType: blob.type, cacheControl: '31536000', upsert: true });
  } catch { /* keep going without a small copy */ }
}

async function uploadFile(folder, file, opts) {
  const blob = await prepareImage(file, opts);
  const path = `${folder}/${Date.now()}_${Math.random().toString(36).slice(2, 10)}.${extFor(blob, file.name || '')}`;
  const { error } = await sb.storage.from('uploads').upload(path, blob, { contentType: blob.type || file.type, cacheControl: '31536000' });
  if (error) throw error;
  await makeThumb(blob, path, folder === 'brands' ? 400 : 640);
  return path;
}
const removeFiles = async (paths) => {
  const p = paths.filter(Boolean);
  if (p.length) await sb.storage.from('uploads').remove([...p, ...p.map(thumbPath)]);
};

function check(res) { if (res.error) throw res.error; return res.data; }
function errText(e) { return esc(e?.message || String(e)); }

function busy(form, on) { form?.classList.toggle('tt-busy', on); }

/* ── Views ───────────────────────────────────────────────── */
const view = () => $('view');
function header(title, sub, action = '') {
  $('topbarTitle').textContent = title;
  document.title = `${title} — Tick Tick`;
  return `<div class="tt-page-header"><div><h1 class="tt-page-title">${esc(title)}</h1><p class="tt-page-sub">${sub}</p></div>${action}</div>`;
}

async function dashboard() {
  const [b, p, a] = await Promise.all([
    sb.from('brands').select('id', { count: 'exact', head: true }),
    sb.from('products').select('id', { count: 'exact', head: true }),
    sb.from('admin_users').select('id', { count: 'exact', head: true }),
  ]);
  view().innerHTML = header('Dashboard', `Welcome back, <strong>${esc(me.username)}</strong>`,
    `<a href="/" target="_blank" class="tt-btn-outline-sm"><i class="bi bi-globe me-1"></i>View Store</a>`) + `
  <div class="row g-4 mb-5">
    ${[['teal', 'award', 'Total Brands', b.count, '#/brands'], ['lime', 'watch', 'Total Products', p.count, '#/products'], ['dark', 'people', 'Admin Users', a.count, me.role === 'superadmin' ? '#/users' : '']]
      .map(([c, i, l, n, h]) => `<div class="col-sm-6 col-lg-4"><div class="tt-stat-card tt-stat-${c}"><div class="tt-stat-icon"><i class="bi bi-${i}"></i></div>
        <div class="tt-stat-body"><p class="tt-stat-label">${l}</p><h2 class="tt-stat-num">${n ?? '—'}</h2></div>
        ${h ? `<a href="${h}" class="tt-stat-link"><i class="bi bi-arrow-right"></i></a>` : ''}</div></div>`).join('')}
  </div>
  <div class="row g-4">
    <div class="col-lg-6"><div class="tt-card"><div class="tt-card-head"><h5 class="tt-card-title">Quick Actions</h5></div><div class="tt-card-body">
      <a href="#/products/new" class="tt-quick-action"><div class="tt-qa-icon"><i class="bi bi-plus-circle"></i></div><div><p class="tt-qa-title">Add New Product</p><p class="tt-qa-sub">Upload images, assign brand, add details</p></div><i class="bi bi-chevron-right tt-qa-arrow"></i></a>
      <a href="#/brands/new" class="tt-quick-action"><div class="tt-qa-icon"><i class="bi bi-plus-circle"></i></div><div><p class="tt-qa-title">Add New Brand</p><p class="tt-qa-sub">Create a brand with logo and description</p></div><i class="bi bi-chevron-right tt-qa-arrow"></i></a>
      <a href="/products" class="tt-quick-action" target="_blank"><div class="tt-qa-icon tt-qa-icon-lime"><i class="bi bi-eye"></i></div><div><p class="tt-qa-title">View Collection</p><p class="tt-qa-sub">See the live product listing</p></div><i class="bi bi-chevron-right tt-qa-arrow"></i></a>
    </div></div></div>
    <div class="col-lg-6"><div class="tt-card tt-card-teal"><div class="tt-card-body p-4"><div class="tt-wa-widget">
      <div class="tt-wa-icon"><i class="bi bi-whatsapp"></i></div>
      <h5 class="tt-wa-title">WhatsApp Inquiries</h5>
      <p class="tt-wa-sub">Your WhatsApp number is configured and active. Customers can inquire directly from every product page.</p>
      <div class="tt-wa-num"><i class="bi bi-telephone me-2"></i>+${WHATSAPP}</div>
    </div></div></div></div>
  </div>`;
}

/* Brands */
async function brandsList() {
  const [brands, products] = await Promise.all([
    sb.from('brands').select('*').order('sort_order').order('id').then(check),
    sb.from('products').select('brand_id').then(check),
  ]);
  view().innerHTML = header('Brands', `${brands.length} brands in database`,
    `<a href="#/brands/new" class="tt-btn-primary-sm"><i class="bi bi-plus-lg me-1"></i>Add Brand</a>`) + `
  <div class="tt-card"><div class="table-responsive"><table class="tt-table">
    <thead><tr><th>#</th><th>Logo</th><th>Name</th><th>Featured</th><th>Order</th><th>Actions</th></tr></thead>
    <tbody>${brands.length ? brands.map((b, i) => `<tr>
      <td class="tt-td-num">${pad(i + 1)}</td>
      <td>${b.logo ? `<img src="${thumb(b.logo)}" onerror="this.onerror=null;this.src='${upload(b.logo)}'" class="tt-table-thumb" alt="">` : `<div class="tt-table-initial">${esc(b.name.slice(0, 2).toUpperCase())}</div>`}</td>
      <td><p class="tt-td-title">${esc(b.name)}</p><p class="tt-td-sub">${esc(b.slug)} · ${products.filter((p) => p.brand_id === b.id).length} products</p></td>
      <td>${b.is_featured ? '<span class="tt-badge tt-badge-lime">Featured</span>' : '<span class="tt-badge tt-badge-muted">No</span>'}</td>
      <td class="tt-td-center">${b.sort_order}</td>
      <td><div class="tt-actions">
        <a href="/brands/${esc(b.slug)}" class="tt-action-btn" title="View live" target="_blank"><i class="bi bi-eye"></i></a>
        <a href="#/brands/${b.id}" class="tt-action-btn" title="Edit"><i class="bi bi-pencil"></i></a>
        <button type="button" class="tt-action-btn tt-action-danger" title="Delete" data-del-brand="${b.id}"><i class="bi bi-trash"></i></button>
      </div></td></tr>`).join('')
      : `<tr><td colspan="6" class="tt-table-empty"><i class="bi bi-award"></i><p>No brands yet. <a href="#/brands/new">Add your first brand.</a></p></td></tr>`}
    </tbody></table></div></div>`;
  view().querySelectorAll('[data-del-brand]').forEach((btn) => btn.onclick = async () => {
    const b = brands.find((x) => x.id === Number(btn.dataset.delBrand));
    const n = products.filter((p) => p.brand_id === b.id).length;
    if (!confirm(`Delete ${b.name}${n ? ` and its ${n} products` : ''}? This cannot be undone.`)) return;
    try {
      const prods = check(await sb.from('products').select('id').eq('brand_id', b.id));
      const ids = prods.map((p) => p.id);
      if (ids.length) {
        const imgs = check(await sb.from('product_images').select('image_path').in('product_id', ids));
        check(await sb.from('products').delete().in('id', ids));
        await removeFiles(imgs.map((x) => x.image_path));
      }
      check(await sb.from('brands').delete().eq('id', b.id));
      await removeFiles([b.logo]);
      pendingFlash = ['success', 'Brand deleted.'];
      brandsList().then(showPending);
    } catch (e) { flash('error', errText(e)); }
  });
}

async function brandForm(id) {
  const brand = id ? check(await sb.from('brands').select('*').eq('id', id).maybeSingle()) : null;
  if (id && !brand) return go('#/brands', ['error', 'That brand no longer exists.']);
  const title = brand ? 'Edit Brand' : 'Add Brand';
  view().innerHTML = header(title, brand ? 'Update brand details' : 'Add a new brand to the catalogue',
    `<a href="#/brands" class="tt-btn-outline-sm"><i class="bi bi-arrow-left me-1"></i>Back</a>`) + `
  <div class="row g-4"><div class="col-lg-8"><div class="tt-card"><div class="tt-card-head"><h5 class="tt-card-title">Brand Details</h5></div><div class="tt-card-body">
    <form id="brandForm">
      <div class="row g-3">
        <div class="col-md-8"><div class="tt-form-group"><label class="tt-form-label">Brand Name <span class="tt-required">*</span></label>
          <input type="text" name="name" class="tt-form-input" value="${esc(brand?.name)}" placeholder="e.g. Rolex" required maxlength="150"></div></div>
        <div class="col-md-4"><div class="tt-form-group"><label class="tt-form-label">Sort Order</label>
          <input type="number" name="sort_order" class="tt-form-input" value="${brand?.sort_order ?? 0}" min="0"></div></div>
        <div class="col-12"><div class="tt-form-group"><label class="tt-form-label">Description</label>
          <textarea name="description" class="tt-form-input tt-form-textarea" rows="4" placeholder="Short brand story...">${esc(brand?.description)}</textarea></div></div>
        <div class="col-12"><div class="tt-form-group"><label class="tt-form-label">Brand Logo</label>
          <div class="tt-file-drop"><i class="bi bi-cloud-upload"></i><p>Click to upload or drag &amp; drop</p><span>PNG, JPG, SVG — recommended size 300×200px</span>
            <input type="file" name="logo" accept="image/*" class="tt-file-input" id="logoInput"></div>
          <div class="tt-img-preview mt-2" id="previewBrand" ${brand?.logo ? '' : 'style="display:none"'}>
            ${brand?.logo ? `<img src="${upload(brand.logo)}" alt="Current Logo"><p class="tt-preview-label">Current logo</p>` : ''}</div>
        </div></div>
      </div>
      <div class="tt-form-footer">
        <div class="tt-toggle-field"><input type="checkbox" name="is_featured" id="is_featured" ${brand?.is_featured ? 'checked' : ''}>
          <label for="is_featured"><span class="tt-toggle-switch"></span><span class="tt-toggle-text">Featured on homepage</span></label></div>
        <div class="d-flex gap-2"><a href="#/brands" class="tt-btn-outline-sm">Cancel</a>
          <button type="submit" class="tt-btn-primary-sm"><i class="bi bi-check-lg me-1"></i>${brand ? 'Update Brand' : 'Create Brand'}</button></div>
      </div>
    </form>
  </div></div></div>
  <div class="col-lg-4"><div class="tt-card tt-card-hint"><div class="tt-card-body"><h6 class="tt-hint-title"><i class="bi bi-lightbulb me-2"></i>Tips</h6>
    <ul class="tt-hint-list"><li>Use a transparent PNG for the logo for best results</li><li>Featured brands appear on the homepage brand section</li>
    <li>Sort order controls display sequence (lower = first)</li><li>The web address (slug) is made from the name when the brand is created, and stays the same after that so links keep working</li></ul>
  </div></div></div></div>`;

  const form = $('brandForm');
  $('logoInput').onchange = (e) => {
    const f = e.target.files[0]; if (!f) return;
    const p = $('previewBrand');
    p.innerHTML = `<img src="${URL.createObjectURL(f)}" style="max-height:80px;border-radius:6px;border:1px solid #e0ebeb"><p class="tt-preview-label">New image selected</p>`;
    p.style.display = '';
  };
  form.onsubmit = async (e) => {
    e.preventDefault();
    busy(form, true);
    try {
      const fd = new FormData(form);
      const name = fd.get('name').trim();
      const row = { name, description: fd.get('description').trim() || null, sort_order: Number(fd.get('sort_order') || 0), is_featured: form.is_featured.checked };
      const file = $('logoInput').files[0];
      let oldLogo = null;
      if (file) { row.logo = await uploadFile('brands', file, { keepUnder: 3e6 }); oldLogo = brand?.logo; }
      if (brand) check(await sb.from('brands').update(row).eq('id', brand.id));
      else { row.slug = await uniqueSlug('brands', name); check(await sb.from('brands').insert(row)); }
      await removeFiles([oldLogo]);
      go('#/brands', ['success', brand ? 'Brand updated.' : 'Brand created.']);
    } catch (err) { flash('error', errText(err)); } finally { busy(form, false); }
  };
}

/* Products */
let productQuery = '';
async function productsList() {
  const [products, brands, images] = await Promise.all([
    sb.from('products').select('*').order('sort_order').order('id').then(check),
    sb.from('brands').select('id,name').then(check),
    sb.from('product_images').select('product_id,image_path,is_primary,sort_order').order('is_primary', { ascending: false }).order('sort_order').order('id').then(check),
  ]);
  const brandName = new Map(brands.map((b) => [b.id, b.name]));
  const firstImg = new Map();
  images.forEach((im) => { if (!firstImg.has(im.product_id)) firstImg.set(im.product_id, im.image_path); });

  view().innerHTML = header('Products', `${products.length} timepieces in collection`,
    `<a href="#/products/new" class="tt-btn-primary-sm"><i class="bi bi-plus-lg me-1"></i>Add Product</a>`) + `
  <div class="mb-3"><input type="search" id="prodSearch" class="tt-form-input tt-search-admin" placeholder="Search name, model or brand…" value="${esc(productQuery)}"></div>
  <div class="tt-card"><div class="table-responsive"><table class="tt-table">
    <thead><tr><th>#</th><th>Image</th><th>Product</th><th>Brand</th><th>Model</th><th>Featured</th><th>Actions</th></tr></thead>
    <tbody id="prodRows"></tbody></table></div></div>`;

  const rows = products.map((p, i) => ({ p, html: `<tr>
    <td class="tt-td-num">${pad(i + 1)}</td>
    <td>${firstImg.has(p.id) ? `<img src="${thumb(firstImg.get(p.id))}" onerror="this.onerror=null;this.src='${upload(firstImg.get(p.id))}'" class="tt-table-thumb" alt="" loading="lazy">` : '<div class="tt-table-initial"><i class="bi bi-watch"></i></div>'}</td>
    <td><p class="tt-td-title">${esc(p.name)}</p></td>
    <td><span class="tt-badge tt-badge-teal">${esc(brandName.get(p.brand_id))}</span></td>
    <td class="tt-td-sub">${esc(p.model)}</td>
    <td>${p.is_featured ? '<span class="tt-badge tt-badge-lime">Yes</span>' : '<span class="tt-badge tt-badge-muted">No</span>'}</td>
    <td><div class="tt-actions">
      <a href="/products/${esc(p.slug)}" class="tt-action-btn" title="View live" target="_blank"><i class="bi bi-eye"></i></a>
      <a href="#/products/${p.id}" class="tt-action-btn" title="Edit"><i class="bi bi-pencil"></i></a>
      <button type="button" class="tt-action-btn tt-action-danger" title="Delete" data-del-product="${p.id}"><i class="bi bi-trash"></i></button>
    </div></td></tr>`, text: `${p.name} ${p.model} ${brandName.get(p.brand_id)}`.toLowerCase() }));

  const render = () => {
    const q = productQuery.trim().toLowerCase();
    const shown = rows.filter((r) => !q || r.text.includes(q));
    $('prodRows').innerHTML = shown.length ? shown.map((r) => r.html).join('')
      : products.length ? `<tr><td colspan="7" class="tt-table-empty"><i class="bi bi-search"></i><p>No products match “${esc(productQuery)}”.</p></td></tr>`
      : `<tr><td colspan="7" class="tt-table-empty"><i class="bi bi-watch"></i><p>No products yet. <a href="#/products/new">Add your first timepiece.</a></p></td></tr>`;
    $('prodRows').querySelectorAll('[data-del-product]').forEach((btn) => btn.onclick = () => deleteProduct(Number(btn.dataset.delProduct)));
  };
  $('prodSearch').oninput = (e) => { productQuery = e.target.value; render(); };
  render();
}

async function deleteProduct(id) {
  if (!confirm('Delete this product and all its images?')) return;
  try {
    const imgs = check(await sb.from('product_images').select('image_path').eq('product_id', id));
    check(await sb.from('products').delete().eq('id', id));
    await removeFiles(imgs.map((x) => x.image_path));
    pendingFlash = ['success', 'Product deleted.'];
    productsList().then(showPending);
  } catch (e) { flash('error', errText(e)); }
}

async function productForm(id) {
  const [brands, product, images] = await Promise.all([
    sb.from('brands').select('id,name').order('sort_order').order('id').then(check),
    id ? sb.from('products').select('*').eq('id', id).maybeSingle().then(check) : null,
    id ? sb.from('product_images').select('*').eq('product_id', id).order('is_primary', { ascending: false }).order('sort_order').order('id').then(check) : [],
  ]);
  if (id && !product) return go('#/products', ['error', 'That product no longer exists.']);
  const title = product ? 'Edit Product' : 'Add Product';
  view().innerHTML = header(title, product ? 'Update product details and images' : 'Add a new timepiece to the collection',
    `<a href="#/products" class="tt-btn-outline-sm"><i class="bi bi-arrow-left me-1"></i>Back</a>`) + `
  <form id="productForm"><div class="row g-4">
    <div class="col-lg-8">
      <div class="tt-card mb-4"><div class="tt-card-head"><h5 class="tt-card-title">Product Details</h5></div><div class="tt-card-body"><div class="row g-3">
        <div class="col-md-6"><div class="tt-form-group"><label class="tt-form-label">Brand <span class="tt-required">*</span></label>
          <select name="brand_id" class="tt-form-input" required><option value="">— Select Brand —</option>
          ${brands.map((b) => `<option value="${b.id}" ${product?.brand_id === b.id ? 'selected' : ''}>${esc(b.name)}</option>`).join('')}</select></div></div>
        <div class="col-md-6"><div class="tt-form-group"><label class="tt-form-label">Product Name <span class="tt-required">*</span></label>
          <input type="text" name="name" class="tt-form-input" value="${esc(product?.name)}" placeholder="e.g. Rolex Submariner" required maxlength="200"></div></div>
        <div class="col-md-6"><div class="tt-form-group"><label class="tt-form-label">Model Reference <span class="tt-required">*</span></label>
          <input type="text" name="model" class="tt-form-input" value="${esc(product?.model)}" placeholder="e.g. Ref. 126610LN" required maxlength="150"></div></div>
        <div class="col-md-6"><div class="tt-form-group"><label class="tt-form-label">Sort Order</label>
          <input type="number" name="sort_order" class="tt-form-input" value="${product?.sort_order ?? 0}" min="0"></div></div>
        <div class="col-12"><div class="tt-form-group"><label class="tt-form-label">Description</label>
          <textarea name="description" class="tt-form-input tt-form-textarea" rows="6" placeholder="Describe this timepiece...">${esc(product?.description)}</textarea></div></div>
      </div></div></div>

      <div class="tt-card"><div class="tt-card-head"><h5 class="tt-card-title">Product Images</h5><span class="tt-card-hint-text">The primary image shows on cards and first in the gallery</span></div>
        <div class="tt-card-body">
          <div class="tt-img-grid mb-4" id="currentImages" ${images.length ? '' : 'hidden'}>
            ${images.map((img) => `<div class="tt-img-item" data-img="${img.id}">
              <img src="${thumb(img.image_path)}" onerror="this.onerror=null;this.src='${upload(img.image_path)}'" alt="">
              ${img.is_primary ? '<span class="tt-img-primary">Primary</span>' : `<button type="button" class="tt-img-make" data-primary="${img.id}">Make primary</button>`}
              <button type="button" class="tt-img-del" data-del-img="${img.id}" aria-label="Remove image"><i class="bi bi-x-lg"></i></button></div>`).join('')}
          </div>
          <div class="tt-file-drop"><i class="bi bi-images"></i><p>Click to upload multiple images</p><span>JPG, PNG, WEBP — high resolution recommended</span>
            <input type="file" accept="image/*" multiple class="tt-file-input" id="productImages"></div>
          <div class="tt-img-grid mt-3" id="newImagesPreview"></div>
        </div></div>
    </div>
    <div class="col-lg-4">
      <div class="tt-card mb-4"><div class="tt-card-head"><h5 class="tt-card-title">Visibility</h5></div><div class="tt-card-body">
        <div class="tt-toggle-field"><input type="checkbox" name="is_featured" id="is_featured" ${product?.is_featured ? 'checked' : ''}>
          <label for="is_featured"><span class="tt-toggle-switch"></span><span class="tt-toggle-text">Featured on homepage</span></label></div>
      </div></div>
      <div class="tt-card tt-card-hint mb-4"><div class="tt-card-body"><h6 class="tt-hint-title"><i class="bi bi-whatsapp me-2" style="color:#25D366"></i>WhatsApp Button</h6>
        <p class="tt-hint-text">Every product automatically gets an "Inquire on WhatsApp" button with a pre-filled message containing the product name, model, and URL.</p></div></div>
      <div class="d-grid gap-2">
        <button type="submit" class="tt-btn-primary-sm justify-content-center"><i class="bi bi-check-lg me-1"></i>${product ? 'Update Product' : 'Create Product'}</button>
        <a href="#/products" class="tt-btn-outline-sm justify-content-center">Cancel</a>
      </div>
    </div>
  </div></form>`;

  const form = $('productForm');
  const fileInput = $('productImages');
  fileInput.onchange = () => {
    $('newImagesPreview').innerHTML = [...fileInput.files].map((f) => `<div class="tt-img-item"><img src="${URL.createObjectURL(f)}" alt=""></div>`).join('');
  };

  // Image changes on an existing product apply at once, as before.
  view().querySelectorAll('[data-del-img]').forEach((btn) => btn.onclick = async () => {
    if (!confirm('Remove this image?')) return;
    const img = images.find((x) => x.id === Number(btn.dataset.delImg));
    try {
      check(await sb.from('product_images').delete().eq('id', img.id));
      await removeFiles([img.image_path]);
      const rest = images.filter((x) => x.id !== img.id);
      if (img.is_primary && rest.length) check(await sb.from('product_images').update({ is_primary: true }).eq('id', rest[0].id));
      pendingFlash = ['success', 'Image removed.'];
      productForm(id).then(showPending);
    } catch (e) { flash('error', errText(e)); }
  });
  view().querySelectorAll('[data-primary]').forEach((btn) => btn.onclick = async () => {
    try {
      check(await sb.from('product_images').update({ is_primary: false }).eq('product_id', id));
      check(await sb.from('product_images').update({ is_primary: true }).eq('id', Number(btn.dataset.primary)));
      pendingFlash = ['success', 'Primary image updated.'];
      productForm(id).then(showPending);
    } catch (e) { flash('error', errText(e)); }
  });

  form.onsubmit = async (e) => {
    e.preventDefault();
    busy(form, true);
    try {
      const fd = new FormData(form);
      const name = fd.get('name').trim();
      const row = {
        brand_id: Number(fd.get('brand_id')), name, model: fd.get('model').trim(),
        description: fd.get('description').replace(/\r\n/g, '\n').trim() || null,
        sort_order: Number(fd.get('sort_order') || 0), is_featured: form.is_featured.checked,
      };
      let pid = product?.id;
      if (product) check(await sb.from('products').update(row).eq('id', pid));
      else {
        row.slug = await uniqueSlug('products', name);
        pid = check(await sb.from('products').insert(row).select('id').single()).id;
      }
      const files = [...fileInput.files];
      if (files.length) {
        let hasPrimary = images.some((x) => x.is_primary);
        let order = images.reduce((m, x) => Math.max(m, x.sort_order), -1) + 1;
        for (const f of files) {
          const path = await uploadFile('products', f);
          check(await sb.from('product_images').insert({ product_id: pid, image_path: path, is_primary: !hasPrimary, sort_order: order++ }));
          hasPrimary = true;
        }
      }
      go('#/products', ['success', product ? 'Product updated.' : 'Product created.']);
    } catch (err) { flash('error', errText(err)); } finally { busy(form, false); }
  };
}

/* Users (Super Admin only) */
async function usersList() {
  const users = check(await sb.from('admin_users').select('*').order('created_at').order('username'));
  view().innerHTML = header('Users', `${users.length} admin accounts`,
    `<a href="#/users/new" class="tt-btn-primary-sm"><i class="bi bi-plus-lg me-1"></i>Add User</a>`) + `
  <div class="tt-card"><div class="table-responsive"><table class="tt-table">
    <thead><tr><th>#</th><th>User</th><th>Email</th><th>Role</th><th>Status</th><th>Created</th><th>Actions</th></tr></thead>
    <tbody>${users.map((u, i) => `<tr>
      <td class="tt-td-num">${pad(i + 1)}</td>
      <td><div class="tt-user-cell"><div class="tt-user-avatar-sm">${esc(u.username.slice(0, 1).toUpperCase())}</div><p class="tt-td-title">${esc(u.username)}</p></div></td>
      <td class="tt-td-sub">${esc(u.email)}</td>
      <td>${u.role === 'superadmin' ? '<span class="tt-badge tt-badge-lime">Super Admin</span>' : '<span class="tt-badge tt-badge-teal">Admin</span>'}</td>
      <td>${u.is_active ? '<span class="tt-badge tt-badge-green">Active</span>' : '<span class="tt-badge tt-badge-muted">Inactive</span>'}</td>
      <td class="tt-td-sub">${new Date(u.created_at).toLocaleDateString('en-GB', { day: '2-digit', month: 'short', year: 'numeric' })}</td>
      <td><div class="tt-actions">
        <a href="#/users/${u.id}" class="tt-action-btn" title="Edit"><i class="bi bi-pencil"></i></a>
        ${u.id === me.id
          ? '<span class="tt-action-btn tt-action-disabled" title="Cannot delete yourself"><i class="bi bi-trash"></i></span>'
          : `<button type="button" class="tt-action-btn tt-action-danger" title="Delete" data-del-user="${u.id}"><i class="bi bi-trash"></i></button>`}
      </div></td></tr>`).join('')}
    </tbody></table></div></div>`;
  view().querySelectorAll('[data-del-user]').forEach((btn) => btn.onclick = async () => {
    if (!confirm('Delete this user?')) return;
    try {
      check(await sb.rpc('admin_delete_user', { p_id: btn.dataset.delUser }));
      pendingFlash = ['success', 'User deleted.'];
      usersList().then(showPending);
    } catch (e) { flash('error', errText(e)); }
  });
}

async function userForm(id) {
  const user = id ? check(await sb.from('admin_users').select('*').eq('id', id).maybeSingle()) : null;
  if (id && !user) return go('#/users', ['error', 'Not found.']);
  const title = user ? 'Edit User' : 'Add User';
  view().innerHTML = header(title, user ? 'Update user account details' : 'Create a new admin account',
    `<a href="#/users" class="tt-btn-outline-sm"><i class="bi bi-arrow-left me-1"></i>Back</a>`) + `
  <div class="row g-4"><div class="col-lg-7"><div class="tt-card"><div class="tt-card-head"><h5 class="tt-card-title">Account Details</h5></div><div class="tt-card-body">
    <form id="userForm">
      <div class="row g-3">
        <div class="col-md-6"><div class="tt-form-group"><label class="tt-form-label">Username <span class="tt-required">*</span></label>
          <input type="text" name="username" class="tt-form-input" value="${esc(user?.username)}" placeholder="e.g. johndoe" required maxlength="100" autocapitalize="off"></div></div>
        <div class="col-md-6"><div class="tt-form-group"><label class="tt-form-label">Email <span class="tt-required">*</span></label>
          <input type="email" name="email" class="tt-form-input" value="${esc(user?.email)}" placeholder="john@example.com" required maxlength="150"></div></div>
        <div class="col-md-6"><div class="tt-form-group"><label class="tt-form-label">Password ${user ? '<span class="tt-form-hint">(leave blank to keep current)</span>' : '<span class="tt-required">*</span>'}</label>
          <div class="tt-input-wrap"><input type="password" name="password" class="tt-form-input" id="userPw" placeholder="Min. 6 characters" minlength="6" autocomplete="new-password" ${user ? '' : 'required'}>
            <button type="button" class="tt-input-eye" id="userPwEye" aria-label="Show password"><i class="bi bi-eye"></i></button></div></div></div>
        <div class="col-md-6"><div class="tt-form-group"><label class="tt-form-label">Role <span class="tt-required">*</span></label>
          <select name="role" class="tt-form-input" required>
            <option value="admin" ${user?.role === 'admin' ? 'selected' : ''}>Admin</option>
            <option value="superadmin" ${user?.role === 'superadmin' ? 'selected' : ''}>Super Admin</option>
          </select></div></div>
        <div class="col-12"><div class="tt-toggle-field"><input type="checkbox" name="is_active" id="is_active" ${!user || user.is_active ? 'checked' : ''}>
          <label for="is_active"><span class="tt-toggle-switch"></span><span class="tt-toggle-text">Account is active</span></label></div></div>
      </div>
      <div class="tt-form-footer mt-4"><div></div><div class="d-flex gap-2">
        <a href="#/users" class="tt-btn-outline-sm">Cancel</a>
        <button type="submit" class="tt-btn-primary-sm"><i class="bi bi-check-lg me-1"></i>${user ? 'Update User' : 'Create User'}</button>
      </div></div>
    </form>
  </div></div></div>
  <div class="col-lg-5"><div class="tt-card tt-card-hint"><div class="tt-card-body"><h6 class="tt-hint-title"><i class="bi bi-shield-lock me-2"></i>Role Permissions</h6>
    <div class="tt-role-info">
      <div class="tt-role-row"><span class="tt-badge tt-badge-lime">Super Admin</span><p>Full access — can manage brands, products, and all users including other admins.</p></div>
      <div class="tt-role-row"><span class="tt-badge tt-badge-teal">Admin</span><p>Limited access — can manage brands and products only. Cannot access user management.</p></div>
    </div>
  </div></div></div></div>`;
  $('userPwEye').onclick = () => { const f = $('userPw'); f.type = f.type === 'password' ? 'text' : 'password'; };
  const form = $('userForm');
  form.onsubmit = async (e) => {
    e.preventDefault();
    busy(form, true);
    try {
      check(await sb.rpc('admin_save_user', {
        p_id: user?.id ?? null, p_username: form.username.value, p_email: form.email.value,
        p_password: form.password.value || null, p_role: form.role.value, p_active: form.is_active.checked,
      }));
      go('#/users', ['success', user ? 'User updated.' : 'User created.']);
    } catch (err) { flash('error', errText(err)); } finally { busy(form, false); }
  };
}

/* ── Router & auth ───────────────────────────────────────── */
function showPending() { if (pendingFlash) { flash(...pendingFlash); pendingFlash = null; } }

let me = null;
function showLogin(msg) {
  document.body.className = 'tt-login-body';
  $('appView').hidden = true; $('loginView').hidden = false;
  document.title = 'Admin Login — Tick Tick';
  if (msg) flash(...msg, 'loginFlash');
}

async function route() {
  const { data: { session } } = await sb.auth.getSession();
  $('boot').hidden = true;
  if (!session) return showLogin();
  me = (await sb.from('admin_users').select('*').eq('id', session.user.id).maybeSingle()).data;
  if (!me || !me.is_active) {
    await sb.auth.signOut();
    return showLogin(['error', 'This account does not have admin access.']);
  }
  document.body.className = 'tt-admin-body';
  $('loginView').hidden = true; $('appView').hidden = false;
  $('userName').textContent = me.username;
  $('userAvatar').textContent = me.username.slice(0, 1).toUpperCase();
  $('userRole').textContent = me.role;
  $('systemNav').hidden = me.role !== 'superadmin';

  const [, section = 'dashboard', sub] = (location.hash || '#/dashboard').split('/');
  if (section === 'logout') {
    await sb.auth.signOut();
    history.replaceState(null, '', location.pathname);
    return showLogin(['success', 'You have been logged out.']);
  }
  document.querySelectorAll('[data-nav]').forEach((a) => a.classList.toggle('active', a.dataset.nav === section));
  $('ttSidebar').classList.remove('open'); $('sidebarBackdrop').classList.remove('open');
  $('flash').innerHTML = '';
  view().innerHTML = '<p class="tt-page-sub">Loading…</p>';
  try {
    if (section === 'brands') await (sub ? brandForm(sub === 'new' ? null : Number(sub)) : brandsList());
    else if (section === 'products') await (sub ? productForm(sub === 'new' ? null : Number(sub)) : productsList());
    else if (section === 'users') {
      if (me.role !== 'superadmin') return go('#/dashboard', ['error', 'Access denied.']);
      await (sub ? userForm(sub === 'new' ? null : sub) : usersList());
    }
    else await dashboard();
    showPending();
  } catch (e) {
    view().innerHTML = '';
    flash('error', `Something went wrong: ${errText(e)}`);
  }
}

$('loginForm').onsubmit = async (e) => {
  e.preventDefault();
  const form = e.target;
  const login = $('loginUser').value.trim();
  const password = $('pwField').value;
  if (!login || !password) return flash('error', 'Please fill in all fields.', 'loginFlash');
  busy(form, true);
  // A username maps to the account's email, which Supabase signs in with.
  const { data: email } = await sb.rpc('admin_login_email', { p_login: login });
  const { error } = email ? await sb.auth.signInWithPassword({ email, password }) : { error: true };
  busy(form, false);
  if (error) return flash('error', 'Invalid username or password.', 'loginFlash');
  $('loginFlash').innerHTML = '';
  $('pwField').value = '';
  if (location.hash === '#/dashboard') route();
  else location.hash = '#/dashboard';
};
$('pwEye').onclick = () => { const f = $('pwField'); f.type = f.type === 'password' ? 'text' : 'password'; };
$('sidebarToggle').onclick = () => { $('ttSidebar').classList.add('open'); $('sidebarBackdrop').classList.add('open'); };
$('sidebarClose').onclick = $('sidebarBackdrop').onclick = () => { $('ttSidebar').classList.remove('open'); $('sidebarBackdrop').classList.remove('open'); };
document.addEventListener('dragover', (e) => { if (e.target.classList?.contains('tt-file-input')) e.target.parentElement.style.borderColor = 'var(--teal)'; });
document.addEventListener('dragleave', (e) => { if (e.target.classList?.contains('tt-file-input')) e.target.parentElement.style.borderColor = ''; });
window.addEventListener('hashchange', route);
route();
