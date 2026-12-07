<section class="tt-product-detail">
      <nav class="tt-breadcrumbs tt-reveal">
      <a href="<?= base_url('brands/'.$product['brand_slug']) ?>"><?= esc($product['brand_name']) ?></a>
      <i class="bi bi-chevron-right"></i>
      <a href="<?= base_url('products') ?>">Collection</a>
      <i class="bi bi-chevron-right"></i>
      <span><?= esc($product['name']) ?></span>
    </nav>
  <div class="container-fluid px-4 px-lg-5">
    <div class="row g-5 mt-1">
      <!-- GALLERY -->
      <div class="col-lg-6 tt-reveal">
        <?php if (!empty($images)): ?>
          <div class="tt-gallery">
            <div class="tt-gallery-stage" id="galleryStage">
              <img src="<?= base_url('uploads/'.$images[0]['image_path']) ?>" alt="<?= esc($product['name']) ?>" id="mainImg" class="tt-gallery-main-img">
              <div class="tt-gallery-zoom-hint"><i class="bi bi-zoom-in"></i></div>
            </div>
            <?php if (count($images) > 1): ?>
            <div class="tt-gallery-thumbs">
              <?php foreach ($images as $i => $img): ?>
                <div class="tt-thumb <?= $i===0?'active':'' ?>" data-src="<?= base_url('uploads/'.$img['image_path']) ?>">
                  <img src="<?= base_url('uploads/'.$img['image_path']) ?>" alt="">
                </div>
              <?php endforeach; ?>
            </div>
            <?php endif; ?>
          </div>
        <?php else: ?>
          <div class="tt-no-gallery"><i class="bi bi-watch"></i></div>
        <?php endif; ?>
      </div>

      <!-- INFO -->
      <div class="col-lg-6">
        <div class="tt-detail-sticky">
          <p class="tt-overline tt-reveal"><?= esc($product['brand_name']) ?></p>
          <h1 class="tt-detail-title tt-reveal"><?= esc($product['name']) ?></h1>
          <div class="tt-detail-ref tt-reveal">
            <i class="bi bi-upc-scan"></i>
            <span><?= esc($product['model']) ?></span>
          </div>

          <?php if (!empty($product['description'])): ?>
          <div class="tt-detail-desc tt-reveal">
            <?= nl2br(esc($product['description'])) ?>
          </div>
          <?php endif; ?>

          <div class="tt-detail-inquiry tt-reveal">
            <div class="tt-inquiry-badge">
              <i class="bi bi-shield-check"></i>
              <span>Authentic &amp; Verified</span>
            </div>
            <p class="tt-inquiry-note">Price available on inquiry. No hidden fees.</p>
            <a href="<?= $waLink ?>" target="_blank" class="tt-btn-wa-full">
              <i class="bi bi-whatsapp"></i>
              <span>Inquire on WhatsApp</span>
              <i class="bi bi-arrow-right"></i>
            </a>
          </div>

          <div class="tt-detail-specs tt-reveal">
            <div class="tt-spec-row">
              <span class="tt-spec-key">Brand</span>
              <span class="tt-spec-val"><?= esc($product['brand_name']) ?></span>
            </div>
            <div class="tt-spec-row">
              <span class="tt-spec-key">Reference</span>
              <span class="tt-spec-val"><?= esc($product['model']) ?></span>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>


<style>
.tt-breadcrumbs{display:flex;align-items:center;gap:.5rem;font-size:.78rem;color:rgba(255,255,255,0.4);flex-wrap:wrap;padding: 7rem 4rem 2rem;background-color: var(--teal-dark);}
.tt-breadcrumbs a{color:#ffffff;transition:color .2s}
.tt-breadcrumbs a:hover{color:var(--lime)}
.tt-breadcrumbs i{font-size:.65rem}
[data-theme="light"] .tt-breadcrumbs:not(.tt-page-hero .tt-breadcrumbs){color:var(--lime)}
[data-theme="light"] .tt-breadcrumbs:not(.tt-page-hero .tt-breadcrumbs) a{color:#ffffff}


@media(max-width:576px){

.tt-breadcrumbs{padding:7rem 1.5rem 2rem;}

}


</style>