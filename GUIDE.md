# 🕐 Tick Tick — Luxury Watch Store
## Complete Deployment Guide for cPanel (OrangeHost)

---

## ✅ What's Included

| Layer | Details |
|-------|---------|
| Framework | CodeIgniter 4 (you install via Composer — see below) |
| Backend | PHP 8.3, MVC, Session Auth |
| Frontend | HTML5, Bootstrap 5, Cormorant Garamond + Jost fonts |
| Admin | Full CRUD: Brands, Products, Users |
| Features | AJAX search, Multi-image gallery, WhatsApp inquiry |
| Database | MySQL with FK relationships + seed data |

---

## 📁 Project Structure

```
ticktick/                     ← This folder
├── app/
│   ├── Config/               ← App, Database, Routes, Filters
│   ├── Controllers/          ← Public + Admin controllers
│   ├── Filters/              ← AdminAuthFilter
│   ├── Models/               ← Brand, Product, ProductImage, User
│   └── Views/                ← All pages + admin panel
├── public/                   ← Web root (point domain here)
│   ├── assets/css/           ← style.css + admin.css
│   ├── assets/js/            ← app.js + admin.js
│   ├── uploads/              ← Brand logos + product images
│   ├── .htaccess
│   └── index.php
├── writable/                 ← Cache, logs, sessions (chmod 775)
├── system/                   ← CodeIgniter core (Composer installs this)
├── .env                      ← YOUR CONFIG FILE
├── .htaccess                 ← Root redirect to public/
└── ticktick.sql              ← Full database with sample data
```

---

## 🚀 Step-by-Step Deployment

### STEP 1 — Install CodeIgniter 4 Core

This project contains only your APP code. You need to install CI4:

**Option A: Composer (recommended)**
```bash
# On your local machine or via SSH:
cd /path/to/ticktick
composer require codeigniter4/framework
```

**Option B: Manual download**
1. Download CodeIgniter 4 from https://codeigniter.com/download
2. Copy the `system/` folder into your `ticktick/` folder
3. Copy `vendor/` folder too if it exists

---

### STEP 2 — Upload to cPanel

**File Manager approach:**

1. Zip your entire `ticktick/` folder
2. In cPanel File Manager → go to `/home/youraccount/`
3. Upload and extract the zip
4. Your structure should be:
   ```
   /home/youraccount/ticktick/
   /home/youraccount/ticktick/public/      ← This is your web root
   ```

**Point your domain to `/home/youraccount/ticktick/public/`**
- cPanel → Domains → find your domain → Document Root → set to `ticktick/public`

---

### STEP 3 — Create Database

1. cPanel → MySQL Databases
2. Create database: `ticktick` (or any name)
3. Create a MySQL user with full privileges
4. Go to phpMyAdmin → select the database → Import → upload `ticktick.sql`

---

### STEP 4 — Configure .env

Edit `/home/youraccount/ticktick/.env`:

```env
CI_ENVIRONMENT = production

app.baseURL = 'https://yourdomain.com/'

database.default.hostname = localhost
database.default.database = cpanelusername_ticktick
database.default.username = cpanelusername_dbuser
database.default.password = YourPassword123

whatsapp.number = 60123456789
```

> ⚠️ On cPanel, database names are prefixed: `cpanelusername_dbname`

---

### STEP 5 — Set Permissions

Via cPanel File Manager or SSH:
```bash
chmod 775 writable/
chmod 775 writable/cache
chmod 775 writable/logs
chmod 775 writable/session
chmod 775 public/uploads
chmod 775 public/uploads/brands
chmod 775 public/uploads/products
```

---

### STEP 6 — Test the Site

Visit: `https://yourdomain.com`
Admin: `https://yourdomain.com/admin/login`

**Default Login Credentials:**
| Username | Password | Role |
|----------|----------|------|
| superadmin | Admin@1234 | Super Admin |
| admin | Admin@1234 | Admin |

> ⚠️ **Change passwords immediately after first login!**

---

## 🔐 Admin Panel Features

| URL | Description |
|-----|-------------|
| `/admin/login` | Login page |
| `/admin/dashboard` | Stats overview |
| `/admin/brands` | Manage brands |
| `/admin/products` | Manage products + images |
| `/admin/users` | Manage users (Super Admin only) |

**Role Permissions:**
- **Super Admin** — Full access including user management
- **Admin** — Brands and Products only

---

## 📲 WhatsApp Integration

Each product detail page has an "Inquire on WhatsApp" button.

Message auto-fills:
```
Hello, I would like to inquire about:
Product: Rolex Submariner
Model: Ref. 126610LN
Link: https://yourdomain.com/products/rolex-submariner
```

To change the WhatsApp number, edit `.env`:
```
whatsapp.number = 60123456789
```

---

## 🔍 AJAX Search

The live search in the header searches by:
- Product name
- Model reference
- Brand name

Results appear as a dropdown with image, name, and brand — clicking goes directly to the product page.

---

## 🎨 Customising Design

CSS variables in `public/assets/css/style.css`:
```css
:root {
  --primary:   #0a0a0a;   /* Dark background / text */
  --secondary: #c9a84c;   /* Gold accent colour */
  --accent:    #e8d5a3;   /* Lighter gold */
  --font-serif: 'Cormorant Garamond', serif;
  --font-sans:  'Jost', sans-serif;
}
```

---

## ⚠️ Common Issues

| Problem | Fix |
|---------|-----|
| 500 Error | Check `.env` database credentials. Enable `CI_ENVIRONMENT = development` temporarily to see errors |
| Images not showing | Check `public/uploads/` permissions (775) |
| Session errors | Check `writable/session/` permissions (775) |
| 404 on all pages | Check `.htaccess` — ensure `mod_rewrite` is enabled on your host |
| CSRF errors | Clear browser cookies and retry |
| Base URL wrong | Set `app.baseURL` exactly with trailing slash |

---

## 📦 Adding Real Products

1. Login to `/admin`
2. Go to **Brands** → Add your brands with logos
3. Go to **Products** → Add products, assign brand, upload multiple images
4. Set `is_featured = Yes` to show on the home page

---

## 🔒 Security Checklist

- [ ] Change default admin passwords
- [ ] Set `CI_ENVIRONMENT = production` in `.env`
- [ ] Ensure `.env` is not web-accessible (`.htaccess` blocks it)
- [ ] Set `app.forceGlobalSecureRequests = true` if on HTTPS
- [ ] Backup `writable/` and `public/uploads/` regularly

---

## 📞 WhatsApp Number Format

Use international format WITHOUT the `+`:
- Malaysia: `60123456789`
- UAE: `971501234567`
- UK: `447911123456`

---

*Tick Tick — Built with CodeIgniter 4 + Bootstrap 5*
