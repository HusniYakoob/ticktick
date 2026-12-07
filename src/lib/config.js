// Public values only: the publishable key is meant for browsers and can only
// read the catalogue (row level security blocks writes for non-admins).
export const SUPABASE_URL = 'https://ozobxmwjwnqqbaanwebp.supabase.co';
export const SUPABASE_KEY = 'sb_publishable_4ZMfu3T4PI9ZyCvhstaNhg_MRZHPmqn';
export const WHATSAPP = '94711553595';
export const EMAIL = 'hello@ticktick.site';
export const PHONE = '+94711553595';
export const PHONE_LABEL = '+94 71 155 3595';
export const SOCIALS = {
  instagram: 'https://www.instagram.com/_ticktick_?igsh=MTRzM3dvZDJlcGM5ZA%3D%3D&utm_source=qr',
  facebook: 'https://www.facebook.com/share/1Dpyp22BMR/?mibextid=wwXIfr',
  tiktok: 'https://www.tiktok.com/@_ticktick_0?_r=1&_t=ZS-94yuXwSYrZN',
};
export const upload = (path) => `${SUPABASE_URL}/storage/v1/object/public/uploads/${path}`;
// Small WebP copy of an uploaded photo (made by the admin on upload) for cards
// and lists; the original is used for the large gallery image.
export const thumbPath = (path) => 'thumbs/' + path.replace(/\.[^./]+$/, '') + '.webp';
export const thumb = (path) => upload(thumbPath(path));
// If a small copy is ever missing, fall back to the original.
export const fallback = (path) => `this.onerror=null;this.src='${upload(path)}'`;
