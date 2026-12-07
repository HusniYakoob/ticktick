<?php ob_start(); ?>

<div class="tt-page-header">
  <div>
    <h1 class="tt-page-title">Dashboard</h1>
    <p class="tt-page-sub">Welcome back, <strong><?= esc(session()->get('admin_username')) ?></strong></p>
  </div>
  <a href="<?= base_url('/') ?>" target="_blank" class="tt-btn-outline-sm">
    <i class="bi bi-globe me-1"></i>View Store
  </a>
</div>

<!-- STAT CARDS -->
<div class="row g-4 mb-5">
  <div class="col-sm-6 col-lg-4">
    <div class="tt-stat-card tt-stat-teal">
      <div class="tt-stat-icon"><i class="bi bi-award"></i></div>
      <div class="tt-stat-body">
        <p class="tt-stat-label">Total Brands</p>
        <h2 class="tt-stat-num"><?= $total_brands ?></h2>
      </div>
      <a href="<?= base_url('admin/brands') ?>" class="tt-stat-link"><i class="bi bi-arrow-right"></i></a>
    </div>
  </div>
  <div class="col-sm-6 col-lg-4">
    <div class="tt-stat-card tt-stat-lime">
      <div class="tt-stat-icon"><i class="bi bi-watch"></i></div>
      <div class="tt-stat-body">
        <p class="tt-stat-label">Total Products</p>
        <h2 class="tt-stat-num"><?= $total_products ?></h2>
      </div>
      <a href="<?= base_url('admin/products') ?>" class="tt-stat-link"><i class="bi bi-arrow-right"></i></a>
    </div>
  </div>
  <div class="col-sm-6 col-lg-4">
    <div class="tt-stat-card tt-stat-dark">
      <div class="tt-stat-icon"><i class="bi bi-people"></i></div>
      <div class="tt-stat-body">
        <p class="tt-stat-label">Admin Users</p>
        <h2 class="tt-stat-num"><?= $total_users ?></h2>
      </div>
      <?php if (session()->get('admin_role') === 'superadmin'): ?>
      <a href="<?= base_url('admin/users') ?>" class="tt-stat-link"><i class="bi bi-arrow-right"></i></a>
      <?php endif; ?>
    </div>
  </div>
</div>

<!-- QUICK ACTIONS -->
<div class="row g-4">
  <div class="col-lg-6">
    <div class="tt-card">
      <div class="tt-card-head">
        <h5 class="tt-card-title">Quick Actions</h5>
      </div>
      <div class="tt-card-body">
        <a href="<?= base_url('admin/products/create') ?>" class="tt-quick-action">
          <div class="tt-qa-icon"><i class="bi bi-plus-circle"></i></div>
          <div>
            <p class="tt-qa-title">Add New Product</p>
            <p class="tt-qa-sub">Upload images, assign brand, add details</p>
          </div>
          <i class="bi bi-chevron-right tt-qa-arrow"></i>
        </a>
        <a href="<?= base_url('admin/brands/create') ?>" class="tt-quick-action">
          <div class="tt-qa-icon"><i class="bi bi-plus-circle"></i></div>
          <div>
            <p class="tt-qa-title">Add New Brand</p>
            <p class="tt-qa-sub">Create a brand with logo and description</p>
          </div>
          <i class="bi bi-chevron-right tt-qa-arrow"></i>
        </a>
        <a href="<?= base_url('products') ?>" class="tt-quick-action" target="_blank">
          <div class="tt-qa-icon tt-qa-icon-lime"><i class="bi bi-eye"></i></div>
          <div>
            <p class="tt-qa-title">View Collection</p>
            <p class="tt-qa-sub">See the live product listing</p>
          </div>
          <i class="bi bi-chevron-right tt-qa-arrow"></i>
        </a>
      </div>
    </div>
  </div>
  <div class="col-lg-6">
    <div class="tt-card tt-card-teal">
      <div class="tt-card-body p-4">
        <div class="tt-wa-widget">
          <div class="tt-wa-icon"><i class="bi bi-whatsapp"></i></div>
          <h5 class="tt-wa-title">WhatsApp Inquiries</h5>
          <p class="tt-wa-sub">Your WhatsApp number is configured and active. Customers can inquire directly from every product page.</p>
          <div class="tt-wa-num">
            <i class="bi bi-telephone me-2"></i>
            +<?= env('whatsapp.number','60123456789') ?>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<?php $adminContent = ob_get_clean(); echo view('admin/layout', ['title' => $title, 'adminContent' => $adminContent]); ?>
