<section class="tt-page-hero">
  <div class="tt-page-hero-bg"></div>
  <div class="container-fluid px-4 px-lg-5 position-relative">
    <nav class="tt-breadcrumbs tt-reveal">
      <a href="<?= base_url('brands') ?>">Brands</a>
      <i class="bi bi-chevron-right"></i>
      <span><?= esc($brand['name']) ?></span>
    </nav>
    <!-- <?php if (!empty($brand['logo'])): ?>
      <div class="tt-page-hero-logo tt-reveal">
        <img src="<?= base_url('uploads/'.$brand['logo']) ?>" alt="<?= esc($brand['name']) ?>">
      </div>
    <?php endif; ?> -->
    <h1 class="tt-page-headline tt-reveal"><?= esc($brand['name']) ?></h1>
    <?php if (!empty($brand['description'])): ?>
      <p class="tt-page-hero-sub tt-reveal" style="max-width:640px"><?= esc($brand['description']) ?></p>
    <?php endif; ?>
  </div>
</section>

<section class="tt-section">
  <div class="container-fluid px-4 px-lg-5">
    <?php if (empty($products)): ?>
      <div class="tt-empty tt-reveal">
        <i class="bi bi-watch"></i>
        <p>No timepieces found for this brand yet.</p>
        <a href="<?= base_url('products') ?>" class="tt-btn-outline-dark">Browse All Collection</a>
      </div>
    <?php else: ?>
    <div class="tt-section-header mb-4 tt-reveal">
      <p class="tt-overline"><?= count($products) ?> timepiece<?= count($products)!=1?'s':'' ?></p>
      <h2 class="tt-section-title"><?= esc($brand['name']) ?> <span class="tt-title-accent">Collection</span></h2>
    </div>
    <div class="tt-products-grid">
      <?php foreach ($products as $i => $product): ?>
      <a href="<?= base_url('products/'.$product['slug']) ?>" class="tt-product-card tt-reveal" style="--delay:<?= $i*80 ?>ms">
        <div class="tt-product-media">
          <?php if (!empty($product['primary_image']['image_path'])): ?>
            <img src="<?= base_url('uploads/'.$product['primary_image']['image_path']) ?>" alt="<?= esc($product['name']) ?>" class="tt-product-img" loading="lazy">
          <?php else: ?>
            <div class="tt-product-no-img"><i class="bi bi-watch"></i></div>
          <?php endif; ?>
          <div class="tt-product-media-overlay">
            <span class="tt-product-cta">View Details <i class="bi bi-arrow-right"></i></span>
          </div>
          <div class="tt-product-brand-tag"><?= esc($product['brand_name']) ?></div>
        </div>
        <div class="tt-product-body">
          <h3 class="tt-product-name"><?= esc($product['name']) ?></h3>
          <p class="tt-product-model"><i class="bi bi-upc-scan me-1"></i><?= esc($product['model']) ?></p>
          <!-- <div class="tt-product-footer">
            <span class="tt-product-inquire">Inquire <i class="bi bi-whatsapp"></i></span>
          </div> -->
        </div>
      </a>
      <?php endforeach; ?>
    </div>
    <?php endif; ?>
  </div>
</section>
