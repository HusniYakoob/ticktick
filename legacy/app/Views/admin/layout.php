<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><?= esc($title ?? 'Admin') ?> — Tick Tick</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Barlow:wght@300;400;500;600;700;800&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="<?= base_url('assets/css/admin.css') ?>">
<link rel="shortcut icon" type="image/x-icon" href="<?= base_url('assets/images/favicon.png') ?>">
</head>
<body class="tt-admin-body">

<div class="tt-admin-wrap">

  <!-- ═══ SIDEBAR ═══ -->
  <aside class="tt-sidebar" id="ttSidebar">
    <div class="tt-sidebar-top">
      <a href="<?= base_url('admin/dashboard') ?>" class="tt-sidebar-brand">
        <img src="<?= base_url('assets/images/logo.png') ?>" alt="Tick Tick" class="tt-sidebar-logo" onerror="this.style.display='none';this.nextElementSibling.style.display='block'">
        <span class="tt-sidebar-logo-text" style="display:none">TICK<span>TICK</span></span>
      </a>
      <button class="tt-sidebar-close" id="sidebarClose"><i class="bi bi-x-lg"></i></button>
    </div>

    <nav class="tt-sidebar-nav">
      <div class="tt-nav-group-label">Main</div>
      <a href="<?= base_url('admin/dashboard') ?>" class="tt-slink <?= (uri_string()==='admin/dashboard'||uri_string()==='admin/'||uri_string()==='admin')?'active':'' ?>">
        <span class="tt-slink-icon"><i class="bi bi-grid-1x2"></i></span>
        <span class="tt-slink-label">Dashboard</span>
      </a>

      <div class="tt-nav-group-label">Catalogue</div>
      <a href="<?= base_url('admin/brands') ?>" class="tt-slink <?= (strpos(uri_string(),'admin/brands')===0)?'active':'' ?>">
        <span class="tt-slink-icon"><i class="bi bi-award"></i></span>
        <span class="tt-slink-label">Brands</span>
      </a>
      <a href="<?= base_url('admin/products') ?>" class="tt-slink <?= (strpos(uri_string(),'admin/products')===0)?'active':'' ?>">
        <span class="tt-slink-icon"><i class="bi bi-watch"></i></span>
        <span class="tt-slink-label">Products</span>
      </a>

      <?php if (session()->get('admin_role') === 'superadmin'): ?>
      <div class="tt-nav-group-label">System</div>
      <a href="<?= base_url('admin/users') ?>" class="tt-slink <?= (strpos(uri_string(),'admin/users')===0)?'active':'' ?>">
        <span class="tt-slink-icon"><i class="bi bi-people"></i></span>
        <span class="tt-slink-label">Users</span>
      </a>
      <?php endif; ?>
    </nav>

    <div class="tt-sidebar-foot">
      <a href="<?= base_url('/') ?>" class="tt-slink" target="_blank">
        <span class="tt-slink-icon"><i class="bi bi-globe"></i></span>
        <span class="tt-slink-label">View Store</span>
      </a>
      <a href="<?= base_url('admin/logout') ?>" class="tt-slink tt-slink-logout">
        <span class="tt-slink-icon"><i class="bi bi-box-arrow-left"></i></span>
        <span class="tt-slink-label">Logout</span>
      </a>
    </div>
  </aside>

  <!-- ═══ MAIN ═══ -->
  <div class="tt-admin-main" id="ttMain">

    <!-- TOPBAR -->
    <header class="tt-topbar">
      <button class="tt-topbar-toggle" id="sidebarToggle">
        <i class="bi bi-list"></i>
      </button>
      <div class="tt-topbar-title" id="topbarTitle"><?= esc($title ?? 'Admin') ?></div>
      <div class="tt-topbar-right">
        <div class="tt-topbar-user">
          <div class="tt-user-avatar"><?= strtoupper(substr(session()->get('admin_username') ?? 'A', 0, 1)) ?></div>
          <div class="tt-user-info">
            <span class="tt-user-name"><?= esc(session()->get('admin_username')) ?></span>
            <span class="tt-user-role"><?= esc(session()->get('admin_role')) ?></span>
          </div>
        </div>
      </div>
    </header>

    <!-- CONTENT -->
    <div class="tt-content">
      <?php if (session()->getFlashdata('success')): ?>
        <div class="tt-flash tt-flash-success">
          <i class="bi bi-check-circle-fill"></i>
          <?= session()->getFlashdata('success') ?>
          <button class="tt-flash-close" onclick="this.parentElement.remove()"><i class="bi bi-x"></i></button>
        </div>
      <?php endif; ?>
      <?php if (session()->getFlashdata('error')): ?>
        <div class="tt-flash tt-flash-error">
          <i class="bi bi-exclamation-circle-fill"></i>
          <?= session()->getFlashdata('error') ?>
          <button class="tt-flash-close" onclick="this.parentElement.remove()"><i class="bi bi-x"></i></button>
        </div>
      <?php endif; ?>

      <?= $adminContent ?>
    </div>

  </div>
</div>

<!-- SIDEBAR BACKDROP -->
<div class="tt-sidebar-backdrop" id="sidebarBackdrop"></div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="<?= base_url('assets/js/admin.js') ?>"></script>
</body>
</html>
