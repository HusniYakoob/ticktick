<?php ob_start(); ?>

<div class="tt-page-header">
  <div>
    <h1 class="tt-page-title">Products</h1>
    <p class="tt-page-sub"><?= count($products) ?> timepieces in collection</p>
  </div>
  <a href="<?= base_url('admin/products/create') ?>" class="tt-btn-primary-sm">
    <i class="bi bi-plus-lg me-1"></i>Add Product
  </a>
</div>

<div class="tt-card">
  <div class="table-responsive">
    <table class="tt-table">
      <thead>
        <tr>
          <th>#</th>
          <th>Image</th>
          <th>Product</th>
          <th>Brand</th>
          <th>Model</th>
          <th>Featured</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php if (empty($products)): ?>
        <tr>
          <td colspan="7" class="tt-table-empty">
            <i class="bi bi-watch"></i>
            <p>No products yet. <a href="<?= base_url('admin/products/create') ?>">Add your first timepiece.</a></p>
          </td>
        </tr>
        <?php else: ?>
        <?php foreach ($products as $i => $p): ?>
        <tr>
          <td class="tt-td-num"><?= str_pad($i+1, 2, '0', STR_PAD_LEFT) ?></td>
          <td>
            <?php if (!empty($p['primary_image']['image_path'])): ?>
              <img src="<?= base_url('uploads/'.$p['primary_image']['image_path']) ?>" class="tt-table-thumb" alt="">
            <?php else: ?>
              <div class="tt-table-initial"><i class="bi bi-watch"></i></div>
            <?php endif; ?>
          </td>
          <td>
            <p class="tt-td-title"><?= esc($p['name']) ?></p>
          </td>
          <td>
            <span class="tt-badge tt-badge-teal"><?= esc($p['brand_name']) ?></span>
          </td>
          <td class="tt-td-sub"><?= esc($p['model']) ?></td>
          <td>
            <?php if ($p['is_featured']): ?>
              <span class="tt-badge tt-badge-lime">Yes</span>
            <?php else: ?>
              <span class="tt-badge tt-badge-muted">No</span>
            <?php endif; ?>
          </td>
          <td>
            <div class="tt-actions">
              <a href="<?= base_url('products/'.$p['slug']) ?>" class="tt-action-btn" title="View live" target="_blank">
                <i class="bi bi-eye"></i>
              </a>
              <a href="<?= base_url('admin/products/edit/'.$p['id']) ?>" class="tt-action-btn" title="Edit">
                <i class="bi bi-pencil"></i>
              </a>
              <form action="<?= base_url('admin/products/delete/'.$p['id']) ?>" method="post" class="d-inline" onsubmit="return confirm('Delete this product and all its images?')">
                <?= csrf_field() ?>
                <button type="submit" class="tt-action-btn tt-action-danger" title="Delete">
                  <i class="bi bi-trash"></i>
                </button>
              </form>
            </div>
          </td>
        </tr>
        <?php endforeach; ?>
        <?php endif; ?>
      </tbody>
    </table>
  </div>
</div>

<?php $adminContent = ob_get_clean(); echo view('admin/layout', ['title' => $title, 'adminContent' => $adminContent]); ?>
