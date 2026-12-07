<?php /** @var array $featured_brands @var array $featured_products */ ?>

<!-- ═══ HERO ═══ -->
<section class="tt-hero">
  <div class="tt-hero-canvas">
    <div class="tt-hero-gradient"></div>
    <div class="tt-hero-grid"></div>
  </div>
  <div class="container-fluid">
    <div class="row align-items-center">
      <div class="col-lg-8 tt-hero-body">
        <div class="tt-hero-eyebrow">
          <span class="tt-eyebrow-dot"></span>
          Welcome to Tick Tick
          <span class="tt-eyebrow-dot"></span>
        </div>
        <h1 class="tt-hero-headline">
          The World's Finest<br>
          <em class="tt-hero-em">Timepieces</em>
        </h1>
        <p class="tt-hero-desc">Where authenticity meets artistry. Explore a curated selection of <b>100% Original</b> masterworks, sourced for those who know the difference.</p>
        <div class="tt-hero-actions">
          <a href="<?= base_url('products') ?>" class="tt-btn-primary">
            <span>Explore Collection</span>
            <i class="bi bi-arrow-right"></i>
          </a>
          <a href="<?= base_url('brands') ?>" class="tt-btn-outline">View Brands</a>
        </div>
        <!-- <div class="tt-hero-stats">
          <div class="tt-hero-stat">
            <strong>8+</strong><span>Prestige Brands</span>
          </div>
          <div class="tt-hero-stat-div"></div>
          <div class="tt-hero-stat">
            <strong>100%</strong><span>Authentic</span>
          </div>
          <div class="tt-hero-stat-div"></div>
          <div class="tt-hero-stat">
            <strong>Direct</strong><span>Inquiry</span>
          </div>
        </div> -->
      </div>
      <div class="col-lg-4 text-center mt-5 mt-lg-0 tt-reveal" style="--delay:200ms">
        <div class="tt-hero-img-wrap">
            <img src="<?= base_url('assets/images/hero-image-1.png') ?>" alt="Luxury Watch" class="img-fluid tt-floating-img tt-hero-slide active">
            <img src="<?= base_url('assets/images/hero-image-2.png') ?>" alt="Luxury Watch" class="img-fluid tt-floating-img tt-hero-slide" style="display: none;">
            <img src="<?= base_url('assets/images/hero-image-3.png') ?>" alt="Luxury Watch" class="img-fluid tt-floating-img tt-hero-slide" style="display: none;">
            <img src="<?= base_url('assets/images/hero-image-4.png') ?>" alt="Luxury Watch" class="img-fluid tt-floating-img tt-hero-slide" style="display: none;">
            <img src="<?= base_url('assets/images/hero-image-5.png') ?>" alt="Luxury Watch" class="img-fluid tt-floating-img tt-hero-slide" style="display: none;">
      </div>
    </div>
    </div>
  </div>
  <div class="tt-hero-scroll-indicator">
    <div class="tt-scroll-mouse"><div class="tt-scroll-wheel"></div></div>
    <span>Scroll</span>
  </div>
</section>

<!-- ═══ TICKER MARQUEE ═══ -->
<div class="tt-marquee-wrap">
  <div class="tt-marquee-track">
    <?php 
    $features = [
        ['icon' => 'bi-truck', 'text' => 'Secure Island-wide Delivery'],
        ['icon' => 'bi-shield-check', 'text' => 'Certified Local Warranty'],
        ['icon' => 'bi-patch-check', 'text' => '100% Genuine Products'],
        ['icon' => 'bi-headset', 'text' => 'Dedicated Customer Support']
    ]; 
    ?>
    
    <?php for($r=0; $r<4; $r++): foreach($features as $f): ?>
      <span class="tt-marquee-item">
        <i class="bi <?= $f['icon'] ?> me-2" style="color: var(--lime);"></i>
        <?= $f['text'] ?>
        <!-- <span class="mx-4" style="opacity: 0.3;">|</span> -->
      </span>
    <?php endforeach; endfor; ?>
  </div>
</div>

<!-- ═══ FEATURED BRANDS ═══ -->
<?php if (!empty($featured_brands)): ?>
<section class="tt-section" id="brands-section">
  <div class="container-fluid px-4 px-lg-5">
    <div class="tt-section-header tt-reveal">
      <div>
        <p class="tt-overline">The Maisons</p>
        <h2 class="tt-section-title">Prestige <span class="tt-title-accent">Brands</span></h2>
      </div>
      <a href="<?= base_url('brands') ?>" class="tt-link-more">All Brands <i class="bi bi-arrow-right"></i></a>
    </div>
    <div class="tt-brands-grid">
      <?php foreach ($featured_brands as $brand): ?>
      <a href="<?= base_url('brands/'.$brand['slug']) ?>" class="tt-brand-pill tt-reveal">
        <?php if (!empty($brand['logo'])): ?>
          <img src="<?= base_url('uploads/'.$brand['logo']) ?>" alt="<?= esc($brand['name']) ?>" class="tt-brand-pill-logo">
        <?php else: ?>
          <span class="tt-brand-pill-text"><?= esc($brand['name']) ?></span>
        <?php endif; ?>
        <span class="tt-brand-pill-name"><?= esc($brand['name']) ?></span>
        <i class="bi bi-arrow-up-right tt-brand-pill-arrow"></i>
      </a>
      <?php endforeach; ?>
    </div>
  </div>
</section>
<?php endif; ?>

<!-- ═══ MARQUEE 2 — STATEMENT ═══ -->
<div class="tt-statement-band">
  <div class="container-fluid px-4 px-lg-5">
    <p class="tt-statement-text tt-reveal">"A watch is not about telling time — it is about making a statement that outlives you."</p>
  </div>
</div>

<!-- ═══ FEATURED PRODUCTS ═══ -->
<?php if (!empty($featured_products)): ?>
<section class="tt-section tt-section-light" id="featured-section">
  <div class="container-fluid px-4 px-lg-5">
    <div class="tt-section-header tt-reveal">
      <div>
        <p class="tt-overline">Curated Selection</p>
        <h2 class="tt-section-title">Featured <span class="tt-title-accent">Timepieces</span></h2>
      </div>
      <a href="<?= base_url('products') ?>" class="tt-link-more">View All <i class="bi bi-arrow-right"></i></a>
    </div>
    <div class="tt-products-grid">
      <?php foreach ($featured_products as $i => $product): ?>
      <a href="<?= base_url('products/'.$product['slug']) ?>" class="tt-product-card tt-reveal" style="--delay:<?= $i * 80 ?>ms">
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
  </div>
</section>
<?php endif; ?>

<!-- ═══ WHY TICK TICK ═══ -->
<section class="tt-section tt-why-section">
  <div class="container-fluid px-4 px-lg-5">
    <div class="row align-items-center g-5">
      <div class="col-lg-5 tt-reveal">
        <p class="tt-overline">Why Choose Us</p>
        <h2 class="tt-section-title mb-4">Precision.<br><span class="tt-title-accent">Trust.</span><br>Passion.</h2>
        <p class="tt-body-text">Tick Tick is built on one principle — every watch in our collection is chosen with obsessive care. We source only authentic, investment-grade timepieces from the world's most respected maisons.</p>
        <p class="tt-body-text">No prices displayed. Every inquiry is personal. We match you with the exact piece you are looking for.</p>
        <a href="<?= base_url('about') ?>" class="tt-btn-primary mt-3 d-inline-flex">
          <span>Learn More</span><i class="bi bi-arrow-right"></i>
        </a>
      </div>
      <div class="col-lg-7">
        <div class="tt-why-grid">
          <div class="tt-why-card tt-reveal" style="--delay:0ms">
            <div class="tt-why-icon"><i class="bi bi-patch-check"></i></div>
            <h4>Certified Warranty</h4>
            <p>Every timepiece comes with an authenticity guarantee and a dedicated service warranty for total peace of mind.</p>
          </div>

          <div class="tt-why-card tt-reveal" style="--delay:100ms">
            <div class="bi-gem tt-why-icon"><i class="bi bi-gem"></i></div>
            <h4>Pristine Quality</h4>
            <p>Exacting standards for every piece. We exclusively source watches in mint or unworn condition for our clients.</p>
          </div>

          <div class="tt-why-card tt-reveal" style="--delay:200ms">
            <div class="tt-why-icon"><i class="bi bi-truck"></i></div>
            <h4>Islandwide Delivery</h4>
            <p>Secure, insured, and white-glove delivery across Sri Lanka. Your timepiece reaches you in perfect safety.</p>
          </div>

          <div class="tt-why-card tt-reveal" style="--delay:300ms">
            <div class="tt-why-icon"><i class="bi bi-person-badge"></i></div>
            <h4>Customer Support</h4>
            <p>Beyond privacy, we offer dedicated one-on-one guidance & friendly support you with expert advice and after-purchase care, anytime.</p>
        </div>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- ═══ CTA STRIP ═══ -->
<section class="tt-cta-section">
  <div class="tt-cta-bg"></div>
  <div class="container-fluid px-4 px-lg-5 position-relative">
    <div class="row align-items-center">
      <div class="col-lg-7 tt-reveal">
        <p class="tt-overline" style="color:var(--lime)">Make Every Second Count</p>
        <h2 class="tt-cta-headline">Found Your Perfect<br>Timepiece?</h2>
        <p class="tt-cta-sub">Connect with us on WhatsApp for immediate, personal assistance.</p>
      </div>
      <div class="col-lg-5 text-lg-end mt-4 mt-lg-0 tt-reveal" style="--delay:150ms">
        <a href="https://wa.me/<?= env('whatsapp.number','60123456789') ?>" target="_blank" class="tt-btn-wa-lg">
          <i class="bi bi-whatsapp"></i>
          <span>Chat on WhatsApp</span>
          <i class="bi bi-arrow-right"></i>
        </a>
      </div>
    </div>
  </div>
</section>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const slides = document.querySelectorAll('.tt-hero-slide');
    let index = 0;

    function cycleImages() {
        // Hide the current image
        slides[index].style.display = 'none';
        slides[index].classList.remove('active');

        // Move to the next index, or back to 0
        index = (index + 1) % slides.length;

        // Show the next image
        slides[index].style.display = 'block';
        setTimeout(() => {
            slides[index].classList.add('active');
        }, 10); // Tiny delay to trigger the CSS opacity transition
    }

    // Change image every 4000ms (4 seconds)
    setInterval(cycleImages, 4000);
});
</script>