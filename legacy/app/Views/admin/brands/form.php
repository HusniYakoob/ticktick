<?php ob_start(); ?>

<div class="tt-page-header">
  <div>
    <h1 class="tt-page-title"><?= esc($title) ?></h1>
    <p class="tt-page-sub"><?= $brand ? 'Update brand details' : 'Add a new brand to the catalogue' ?></p>
  </div>
  <a href="<?= base_url('admin/brands') ?>" class="tt-btn-outline-sm">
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
  <div class="col-lg-8">
    <div class="tt-card">
      <div class="tt-card-head"><h5 class="tt-card-title">Brand Details</h5></div>
      <div class="tt-card-body">
        <form action="<?= $brand ? base_url('admin/brands/update/'.$brand['id']) : base_url('admin/brands/store') ?>" method="post" enctype="multipart/form-data">
          <?= csrf_field() ?>
          <div class="row g-3">
            <div class="col-md-8">
              <div class="tt-form-group">
                <label class="tt-form-label">Brand Name <span class="tt-required">*</span></label>
                <input type="text" name="name" class="tt-form-input" value="<?= old('name', $brand['name'] ?? '') ?>" placeholder="e.g. Rolex" required>
              </div>
            </div>
            <div class="col-md-4">
              <div class="tt-form-group">
                <label class="tt-form-label">Sort Order</label>
                <input type="number" name="sort_order" class="tt-form-input" value="<?= old('sort_order', $brand['sort_order'] ?? 0) ?>" min="0">
              </div>
            </div>
            <div class="col-12">
              <div class="tt-form-group">
                <label class="tt-form-label">Description</label>
                <textarea name="description" class="tt-form-input tt-form-textarea" rows="4" placeholder="Short brand story..."><?= old('description', $brand['description'] ?? '') ?></textarea>
              </div>
            </div>
            <div class="col-12">
              <div class="tt-form-group">
                <label class="tt-form-label">Brand Logo</label>
                <div class="tt-file-drop" id="fileDropBrand">
                  <i class="bi bi-cloud-upload"></i>
                  <p>Click to upload or drag &amp; drop</p>
                  <span>PNG, JPG, SVG — recommended size 300×200px</span>
                  <input type="file" name="logo" accept="image/*" class="tt-file-input" onchange="previewImage(this,'previewBrand')">
                </div>
                <?php if (!empty($brand['logo'])): ?>
                  <div class="tt-img-preview mt-2" id="previewBrand">
                    <img src="<?= base_url('uploads/'.$brand['logo']) ?>" alt="Current Logo">
                    <p class="tt-preview-label">Current logo</p>
                  </div>
                <?php else: ?>
                  <div class="tt-img-preview mt-2" id="previewBrand" style="display:none"></div>
                <?php endif; ?>
              </div>
            </div>
          </div>

          <div class="tt-form-footer">
            <div class="tt-toggle-field">
              <input type="checkbox" name="is_featured" id="is_featured" value="1" <?= old('is_featured', $brand['is_featured'] ?? 0) ? 'checked' : '' ?>>
              <label for="is_featured">
                <span class="tt-toggle-switch"></span>
                <span class="tt-toggle-text">Featured on homepage</span>
              </label>
            </div>
            <div class="d-flex gap-2">
              <a href="<?= base_url('admin/brands') ?>" class="tt-btn-outline-sm">Cancel</a>
              <button type="submit" class="tt-btn-primary-sm">
                <i class="bi bi-check-lg me-1"></i><?= $brand ? 'Update Brand' : 'Create Brand' ?>
              </button>
            </div>
          </div>
        </form>
      </div>
    </div>
  </div>
  <div class="col-lg-4">
    <div class="tt-card tt-card-hint">
      <div class="tt-card-body">
        <h6 class="tt-hint-title"><i class="bi bi-lightbulb me-2"></i>Tips</h6>
        <ul class="tt-hint-list">
          <li>Use a transparent PNG for the logo for best results</li>
          <li>Featured brands appear on the homepage brand section</li>
          <li>Sort order controls display sequence (lower = first)</li>
          <li>Brand slug is auto-generated from the name</li>
        </ul>
      </div>
    </div>
  </div>
</div>

<?php $adminContent = ob_get_clean(); echo view('admin/layout', ['title' => $title, 'adminContent' => $adminContent]); ?>
