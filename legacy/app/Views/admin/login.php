<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login — Tick Tick</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Barlow:wght@400;500;600;700;800&family=Inter:wght@400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="<?= base_url('assets/css/admin.css') ?>">
</head>
<body class="tt-login-body">
<div class="d.flex">
    <img src="<?= base_url('assets/images/logo.png') ?>" alt="Tick Tick" class="tt-login-logo" onerror="this.style.display='none';this.nextElementSibling.style.display='block'">
    <span class="tt-login-logo-text" style="display:none">TICK<span>TICK</span></span>
</div>
    
<div class="tt-login-wrap">
  <div class="tt-login-card">
    <div class="tt-login-brand">
      <p class="tt-login-subtitle">Admin Panel</p>
    </div>

    <?php if (session()->getFlashdata('error')): ?>
      <div class="tt-flash tt-flash-error mb-4">
        <i class="bi bi-exclamation-circle-fill"></i>
        <?= session()->getFlashdata('error') ?>
      </div>
    <?php endif; ?>
    <?php if (session()->getFlashdata('success')): ?>
      <div class="tt-flash tt-flash-success mb-4">
        <i class="bi bi-check-circle-fill"></i>
        <?= session()->getFlashdata('success') ?>
      </div>
    <?php endif; ?>

    <form action="<?= base_url('admin/login') ?>" method="post">
      <?= csrf_field() ?>
      <div class="tt-form-group">
        <label class="tt-form-label">Username</label>
        <div class="tt-input-wrap">
          <i class="bi bi-person tt-input-icon"></i>
          <input type="text" name="username" class="tt-form-input tt-input-padded" value="<?= old('username') ?>" placeholder="Enter username" autofocus required>
        </div>
      </div>
      <div class="tt-form-group">
        <label class="tt-form-label">Password</label>
        <div class="tt-input-wrap">
          <i class="bi bi-lock tt-input-icon"></i>
          <input type="password" name="password" class="tt-form-input tt-input-padded" id="pwField" placeholder="Enter password" required>
          <button type="button" class="tt-input-eye" onclick="var f=document.getElementById('pwField');f.type=f.type==='password'?'text':'password'">
            <i class="bi bi-eye"></i>
          </button>
        </div>
      </div>
      <button type="submit" class="tt-btn-login w-100 mt-2">
        <span>Sign In</span>
        <i class="bi bi-arrow-right"></i>
      </button>
    </form>

    <a href="<?= base_url('/') ?>" class="tt-login-back">
      <i style="margin-right: 5px;" class="bi bi-arrow-left me-1"></i>Back to store
    </a>

  </div>
</div>
</body>
</html>
