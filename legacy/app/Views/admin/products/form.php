<?php ob_start(); ?>

<div class="tt-page-header">
  <div>
    <h1 class="tt-page-title"><?= esc($title) ?></h1>
    <p class="tt-page-sub"><?= $product ? 'Update product details and images' : 'Add a new timepiece to the collection' ?></p>
  </div>
  <a href="<?= base_url('admin/products') ?>" class="tt-btn-outline-sm">
    <i class="bi bi-arrow-left me-1"></i>Back
  </a>
</div>

<?php if (session()->getFlashdata('errors')): ?>
  <div class="tt-flash tt-flash-error mb-4">
    <i class="bi bi-exclamation-circle-fill"></i>
    <div><?php foreach (session()->getFlashdata('errors') as $e): ?><div><?= esc($e) ?></div><?php endforeach; ?></div>
  </div>
<?php endif; ?>

<form action="<?= $product ? base_url('admin/products/update/'.$product['id']) : base_url('admin/products/store') ?>" method="post" enctype="multipart/form-data">
  <?= csrf_field() ?>
  <div class="row g-4">

    <div class="col-lg-8">
      <div class="tt-card mb-4">
        <div class="tt-card-head"><h5 class="tt-card-title">Product Details</h5></div>
        <div class="tt-card-body">
          <div class="row g-3">
            <div class="col-md-6">
              <div class="tt-form-group">
                <label class="tt-form-label">Brand <span class="tt-required">*</span></label>
                <select name="brand_id" class="tt-form-input" required>
                  <option value="">— Select Brand —</option>
                  <?php foreach ($brands as $b): ?>
                    <option value="<?= $b['id'] ?>" <?= old('brand_id', $product['brand_id'] ?? '') == $b['id'] ? 'selected' : '' ?>>
                      <?= esc($b['name']) ?>
                    </option>
                  <?php endforeach; ?>
                </select>
              </div>
            </div>
            <div class="col-md-6">
              <div class="tt-form-group">
                <label class="tt-form-label">Product Name <span class="tt-required">*</span></label>
                <input type="text" name="name" class="tt-form-input" value="<?= old('name', $product['name'] ?? '') ?>" placeholder="e.g. Rolex Submariner" required>
              </div>
            </div>
            <div class="col-md-6">
              <div class="tt-form-group">
                <label class="tt-form-label">Model Reference <span class="tt-required">*</span></label>
                <input type="text" name="model" class="tt-form-input" value="<?= old('model', $product['model'] ?? '') ?>" placeholder="e.g. Ref. 126610LN" required>
              </div>
            </div>
            <div class="col-md-6">
              <div class="tt-form-group">
                <label class="tt-form-label">Sort Order</label>
                <input type="number" name="sort_order" class="tt-form-input" value="<?= old('sort_order', $product['sort_order'] ?? 0) ?>" min="0">
              </div>
            </div>
            <div class="col-12">
              <div class="tt-form-group">
                <label class="tt-form-label">Description</label>
                <textarea name="description" class="tt-form-input tt-form-textarea" rows="6" placeholder="Describe this timepiece..."><?= old('description', $product['description'] ?? '') ?></textarea>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="tt-card">
        <div class="tt-card-head">
          <h5 class="tt-card-title">Product Images</h5>
          <span class="tt-card-hint-text">First uploaded image becomes the primary</span>
        </div>
        <div class="tt-card-body">
          <?php if (!empty($images)): ?>
          <div class="tt-img-grid mb-4">
            <?php foreach ($images as $img): ?>
            <div class="tt-img-item">
              <img src="<?= base_url('uploads/'.$img['image_path']) ?>" alt="">
              <?php if ($img['is_primary']): ?>
                <span class="tt-img-primary">Primary</span>
              <?php endif; ?>
              
              <button type="button" class="tt-img-del" onclick="deleteImg('<?= base_url('admin/products/delete-image/'.$img['id']) ?>')">
                <i class="bi bi-x-lg"></i>
              </button>
            </div>
            <?php endforeach; ?>
          </div>
          <?php endif; ?>

          <div class="tt-file-drop" id="fileDropProduct">
            <i class="bi bi-images"></i>
            <p>Click to upload multiple images</p>
            <span>JPG, PNG, WEBP — high resolution recommended</span>
            <input type="file" name="images[]" accept="image/*" multiple class="tt-file-input" id="productImages" onchange="previewMultiple(this)">
          </div>
          <div class="tt-img-grid mt-3" id="newImagesPreview"></div>
        </div>
      </div>
    </div>

    <div class="col-lg-4">
      <div class="tt-card mb-4">
        <div class="tt-card-head"><h5 class="tt-card-title">Visibility</h5></div>
        <div class="tt-card-body">
          <div class="tt-toggle-field">
            <input type="checkbox" name="is_featured" id="is_featured" value="1" <?= old('is_featured', $product['is_featured'] ?? 0) ? 'checked' : '' ?>>
            <label for="is_featured">
              <span class="tt-toggle-switch"></span>
              <span class="tt-toggle-text">Featured on homepage</span>
            </label>
          </div>
        </div>
      </div>

      <div class="tt-card tt-card-hint mb-4">
        <div class="tt-card-body">
          <h6 class="tt-hint-title"><i class="bi bi-whatsapp me-2" style="color:#25D366"></i>WhatsApp Button</h6>
          <p class="tt-hint-text">Every product automatically gets an "Inquire on WhatsApp" button with a pre-filled message containing the product name, model, and URL.</p>
        </div>
      </div>

      <div class="d-grid gap-2">
        <button type="submit" class="tt-btn-primary-sm justify-content-center">
          <i class="bi bi-check-lg me-1"></i><?= $product ? 'Update Product' : 'Create Product' ?>
        </button>
        <a href="<?= base_url('admin/products') ?>" class="tt-btn-outline-sm justify-content-center">Cancel</a>
      </div>
    </div>

  </div>
</form>

<form id="imgDeleteForm" method="post">
    <?= csrf_field() ?>
</form>

<script>
function deleteImg(url) {
    if (confirm('Remove this image?')) {
        const form = document.getElementById('imgDeleteForm');
        form.action = url;
        form.submit();
    }
}
</script>

<?php $adminContent = ob_get_clean(); echo view('admin/layout', ['title' => $title, 'adminContent' => $adminContent]); ?>