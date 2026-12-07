<section class="tt-page-hero">
  <div class="tt-page-hero-bg"></div>
  <div class="container-fluid px-4 px-lg-5 position-relative">
    <p class="tt-overline tt-reveal">The Maisons</p>
    <h1 class="tt-page-headline tt-reveal">All <span class="tt-title-accent">Brands</span></h1>
    <p class="tt-page-hero-sub tt-reveal"><?= count($brands) ?> prestige houses</p>
  </div>
</section>

<section class="tt-section">
  <div class="container-fluid px-4 px-lg-5">
    <div class="tt-brands-list">
      <?php foreach ($brands as $i => $brand): ?>
      <a href="<?= base_url('brands/'.$brand['slug']) ?>" class="tt-brand-row tt-reveal" style="--delay:<?= $i * 60 ?>ms">
        <!-- <div class="tt-brand-row-num"><?= str_pad($i+1, 2, '0', STR_PAD_LEFT) ?></div> -->
        <div class="tt-brand-row-logo">
          <?php if (!empty($brand['logo'])): ?>
            <img src="<?= base_url('uploads/'.$brand['logo']) ?>" alt="<?= esc($brand['name']) ?>">
          <?php else: ?>
            <span class="tt-brand-row-initial"><?= strtoupper(substr($brand['name'],0,2)) ?></span>
          <?php endif; ?>
        </div>
        <div class="tt-brand-row-info">
          <h3 class="tt-brand-row-name"><?= esc($brand['name']) ?></h3>
          <?php if (!empty($brand['description'])): ?>
            <p class="tt-brand-row-desc"><?= esc(mb_substr($brand['description'], 0, 90)) ?>...</p>
          <?php endif; ?>
        </div>
        <div class="tt-brand-row-count">
          <strong><?= (int)$brand['product_count'] ?></strong>
          <span><?= $brand['product_count'] == 1 ? 'piece' : 'pieces' ?></span>
        </div>
        <div class="tt-brand-row-arrow"><i class="bi bi-arrow-right"></i></div>
      </a>
      <?php endforeach; ?>
    </div>
  </div>
</section>
