<section class="tt-page-hero">
  <div class="tt-page-hero-bg"></div>
  <div class="container-fluid px-4 px-lg-5 position-relative">
    <p class="tt-overline tt-reveal">Our Selection</p>
    <h1 class="tt-page-headline tt-reveal">The <span class="tt-title-accent">Collection</span></h1>
    <p class="tt-page-hero-sub tt-reveal"><?= count($products) ?> curated timepieces</p>
  </div>
</section>

<section class="tt-section">
  <div class="container-fluid px-4 px-lg-5">
    <!-- FILTER BAR -->
    <div class="tt-filter-bar tt-reveal">
      <a href="<?= base_url('products') ?>" class="tt-filter-chip <?= empty($currentBrand) ? 'active' : '' ?>">
        <i class="bi bi-grid-3x3-gap me-1"></i>All
      </a>
      <?php foreach ($brands as $b): ?>
        <a href="<?= base_url('products?brand='.$b['slug']) ?>" class="tt-filter-chip <?= (!empty($currentBrand) && $currentBrand['id'] == $b['id']) ? 'active' : '' ?>">
          <?= esc($b['name']) ?>
        </a>
      <?php endforeach; ?>
    </div>

    <?php if (empty($products)): ?>
      <div class="tt-empty tt-reveal">
        <i class="bi bi-watch"></i>
        <p>No timepieces found.</p>
        <a href="<?= base_url('products') ?>" class="tt-btn-outline-dark">View All</a>
      </div>
    <?php else: ?>
    <div class="tt-products-grid mt-5">
      <?php foreach ($products as $i => $product): ?>
      <a href="<?= base_url('products/'.$product['slug']) ?>" class="tt-product-card tt-reveal" style="--delay:<?= ($i%4)*80 ?>ms">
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
