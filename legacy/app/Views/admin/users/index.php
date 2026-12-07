<?php ob_start(); ?>

<div class="tt-page-header">
  <div>
    <h1 class="tt-page-title">Users</h1>
    <p class="tt-page-sub"><?= count($users) ?> admin accounts</p>
  </div>
  <a href="<?= base_url('admin/users/create') ?>" class="tt-btn-primary-sm">
    <i class="bi bi-plus-lg me-1"></i>Add User
  </a>
</div>

<div class="tt-card">
  <div class="table-responsive">
    <table class="tt-table">
      <thead>
        <tr>
          <th>#</th>
          <th>User</th>
          <th>Email</th>
          <th>Role</th>
          <th>Status</th>
          <th>Created</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($users as $i => $u): ?>
        <tr>
          <td class="tt-td-num"><?= str_pad($i+1, 2, '0', STR_PAD_LEFT) ?></td>
          <td>
            <div class="tt-user-cell">
              <div class="tt-user-avatar-sm"><?= strtoupper(substr($u['username'],0,1)) ?></div>
              <p class="tt-td-title"><?= esc($u['username']) ?></p>
            </div>
          </td>
          <td class="tt-td-sub"><?= esc($u['email']) ?></td>
          <td>
            <?php if ($u['role'] === 'superadmin'): ?>
              <span class="tt-badge tt-badge-lime">Super Admin</span>
            <?php else: ?>
              <span class="tt-badge tt-badge-teal">Admin</span>
            <?php endif; ?>
          </td>
          <td>
            <?php if ($u['is_active']): ?>
              <span class="tt-badge tt-badge-green">Active</span>
            <?php else: ?>
              <span class="tt-badge tt-badge-muted">Inactive</span>
            <?php endif; ?>
          </td>
          <td class="tt-td-sub"><?= date('d M Y', strtotime($u['created_at'])) ?></td>
          <td>
            <div class="tt-actions">
              <a href="<?= base_url('admin/users/edit/'.$u['id']) ?>" class="tt-action-btn" title="Edit">
                <i class="bi bi-pencil"></i>
              </a>
              <?php if ($u['id'] != session()->get('admin_id')): ?>
              <form action="<?= base_url('admin/users/delete/'.$u['id']) ?>" method="post" class="d-inline" onsubmit="return confirm('Delete this user?')">
                <?= csrf_field() ?>
                <button type="submit" class="tt-action-btn tt-action-danger" title="Delete">
                  <i class="bi bi-trash"></i>
                </button>
              </form>
              <?php else: ?>
              <span class="tt-action-btn tt-action-disabled" title="Cannot delete yourself">
                <i class="bi bi-trash"></i>
              </span>
              <?php endif; ?>
            </div>
          </td>
        </tr>
        <?php endforeach; ?>
      </tbody>
    </table>
  </div>
</div>

<?php $adminContent = ob_get_clean(); echo view('admin/layout', ['title' => $title, 'adminContent' => $adminContent]); ?>
