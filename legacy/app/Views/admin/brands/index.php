<?php ob_start(); ?>

<div class="tt-page-header">
  <div>
    <h1 class="tt-page-title">Brands</h1>
    <p class="tt-page-sub"><?= count($brands) ?> brands in database</p>
  </div>
  <a href="<?= base_url('admin/brands/create') ?>" class="tt-btn-primary-sm">
    <i class="bi bi-plus-lg me-1"></i>Add Brand
  </a>
</div>

<div class="tt-card">
  <div class="table-responsive">
    <table class="tt-table">
      <thead>
        <tr>
          <th>#</th>
          <th>Logo</th>
          <th>Name</th>
          <th>Featured</th>
          <th>Order</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php if (empty($brands)): ?>
        <tr>
          <td colspan="6" class="tt-table-empty">
            <i class="bi bi-award"></i>
            <p>No brands yet. <a href="<?= base_url('admin/brands/create') ?>">Add your first brand.</a></p>
          </td>
        </tr>
        <?php else: ?>
        <?php foreach ($brands as $i => $b): ?>
        <tr>
          <td class="tt-td-num"><?= str_pad($i+1, 2, '0', STR_PAD_LEFT) ?></td>
          <td>
            <?php if (!empty($b['logo'])): ?>
              <img src="<?= base_url('uploads/'.$b['logo']) ?>" class="tt-table-thumb" alt="">
            <?php else: ?>
              <div class="tt-table-initial"><?= strtoupper(substr($b['name'],0,2)) ?></div>
            <?php endif; ?>
          </td>
          <td>
            <p class="tt-td-title"><?= esc($b['name']) ?></p>
            <p class="tt-td-sub"><?= esc($b['slug']) ?></p>
          </td>
          <td>
            <?php if ($b['is_featured']): ?>
              <span class="tt-badge tt-badge-lime">Featured</span>
            <?php else: ?>
              <span class="tt-badge tt-badge-muted">No</span>
            <?php endif; ?>
          </td>
          <td class="tt-td-center"><?= $b['sort_order'] ?></td>
          <td>
            <div class="tt-actions">
              <a href="<?= base_url('admin/brands/edit/'.$b['id']) ?>" class="tt-action-btn" title="Edit">
                <i class="bi bi-pencil"></i>
              </a>
              <form action="<?= base_url('admin/brands/delete/'.$b['id']) ?>" method="post" class="d-inline" onsubmit="return confirm('Delete this brand and all its products?')">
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
