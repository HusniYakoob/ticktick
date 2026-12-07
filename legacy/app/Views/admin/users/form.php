<?php ob_start(); ?>

<div class="tt-page-header">
  <div>
    <h1 class="tt-page-title"><?= esc($title) ?></h1>
    <p class="tt-page-sub"><?= $user ? 'Update user account details' : 'Create a new admin account' ?></p>
  </div>
  <a href="<?= base_url('admin/users') ?>" class="tt-btn-outline-sm">
    <i class="bi bi-arrow-left me-1"></i>Back
  </a>
</div>

<?php if (session()->getFlashdata('errors')): ?>
  <div class="tt-flash tt-flash-error mb-4">
    <i class="bi bi-exclamation-circle-fill"></i>
    <div><?php foreach (session()->getFlashdata('errors') as $e): ?><div><?= esc($e) ?></div><?php endforeach; ?></div>
  </div>
<?php endif; ?>

<div class="row g-4">
  <div class="col-lg-7">
    <div class="tt-card">
      <div class="tt-card-head"><h5 class="tt-card-title">Account Details</h5></div>
      <div class="tt-card-body">
        <form action="<?= $user ? base_url('admin/users/update/'.$user['id']) : base_url('admin/users/store') ?>" method="post">
          <?= csrf_field() ?>
          <div class="row g-3">
            <div class="col-md-6">
              <div class="tt-form-group">
                <label class="tt-form-label">Username <span class="tt-required">*</span></label>
                <input type="text" name="username" class="tt-form-input" value="<?= old('username', $user['username'] ?? '') ?>" placeholder="e.g. johndoe" required>
              </div>
            </div>
            <div class="col-md-6">
              <div class="tt-form-group">
                <label class="tt-form-label">Email <span class="tt-required">*</span></label>
                <input type="email" name="email" class="tt-form-input" value="<?= old('email', $user['email'] ?? '') ?>" placeholder="john@example.com" required>
              </div>
            </div>
            <div class="col-md-6">
              <div class="tt-form-group">
                <label class="tt-form-label">
                  Password <?= $user ? '<span class="tt-form-hint">(leave blank to keep current)</span>' : '<span class="tt-required">*</span>' ?>
                </label>
                <div class="tt-input-wrap">
                  <input type="password" name="password" class="tt-form-input" id="pwField" placeholder="Min. 6 characters" <?= !$user ? 'required' : '' ?> minlength="6">
                  <button type="button" class="tt-input-eye" onclick="var f=document.getElementById('pwField');f.type=f.type==='password'?'text':'password'">
                    <i class="bi bi-eye"></i>
                  </button>
                </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="tt-form-group">
                <label class="tt-form-label">Role <span class="tt-required">*</span></label>
                <select name="role" class="tt-form-input" required>
                  <option value="admin"      <?= old('role', $user['role'] ?? '') === 'admin'      ? 'selected' : '' ?>>Admin</option>
                  <option value="superadmin" <?= old('role', $user['role'] ?? '') === 'superadmin' ? 'selected' : '' ?>>Super Admin</option>
                </select>
              </div>
            </div>
            <div class="col-12">
              <div class="tt-toggle-field">
                <input type="checkbox" name="is_active" id="is_active" value="1" <?= old('is_active', $user['is_active'] ?? 1) ? 'checked' : '' ?>>
                <label for="is_active">
                  <span class="tt-toggle-switch"></span>
                  <span class="tt-toggle-text">Account is active</span>
                </label>
              </div>
            </div>
          </div>

          <div class="tt-form-footer mt-4">
            <div></div>
            <div class="d-flex gap-2">
              <a href="<?= base_url('admin/users') ?>" class="tt-btn-outline-sm">Cancel</a>
              <button type="submit" class="tt-btn-primary-sm">
                <i class="bi bi-check-lg me-1"></i><?= $user ? 'Update User' : 'Create User' ?>
              </button>
            </div>
          </div>
        </form>
      </div>
    </div>
  </div>
  <div class="col-lg-5">
    <div class="tt-card tt-card-hint">
      <div class="tt-card-body">
        <h6 class="tt-hint-title"><i class="bi bi-shield-lock me-2"></i>Role Permissions</h6>
        <div class="tt-role-info">
          <div class="tt-role-row">
            <span class="tt-badge tt-badge-lime">Super Admin</span>
            <p>Full access — can manage brands, products, and all users including other admins.</p>
          </div>
          <div class="tt-role-row">
            <span class="tt-badge tt-badge-teal">Admin</span>
            <p>Limited access — can manage brands and products only. Cannot access user management.</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<?php $adminContent = ob_get_clean(); echo view('admin/layout', ['title' => $title, 'adminContent' => $adminContent]); ?>
