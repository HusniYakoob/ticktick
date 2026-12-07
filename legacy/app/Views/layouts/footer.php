<footer class="tt-footer">
  <div class="tt-footer-top">
    <div class="container-fluid px-4 px-lg-5">
      <div class="row g-5">
        <div class="col-lg-4">
          <a class="tt-brand mb-1 d-inline-block" href="<?= base_url('/') ?>">
            <img src="<?= base_url('assets/images/logo.png') ?>" alt="Tick Tick" class="tt-logo-img" onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
            <span class="tt-logo-fallback"><span class="tt-logo-text">TICK<span class="tt-logo-accent">TICK</span></span></span>
          </a>
          <p class="tt-footer-tagline">Where authenticity meets artistry. Explore a curated selection of 100% Original masterworks, sourced for those who know the difference.</p>        
        </div>
        <div class="col-6 col-lg-2">
          <h6 class="tt-footer-heading text-white">Explore</h6>
          <ul class="tt-footer-links">
            <li><a href="<?= base_url('brands') ?>">All Brands</a></li>
            <li><a href="<?= base_url('products') ?>">Collection</a></li>
            <li><a href="<?= base_url('about') ?>">About Us</a></li>
            <li><a href="<?= base_url('contact') ?>">Contact</a></li>
          </ul>
        </div>
        <div class="col-6 col-lg-2">
          <h6 class="tt-footer-heading text-white">Brands</h6>
          <ul class="tt-footer-links">
              <?php if (!empty($pageData['featured_brands'])): ?>
                  <?php 
                      // Only show the top 4 brands
                      $footerBrands = array_slice($pageData['featured_brands'], 0, 4); 
                      foreach ($footerBrands as $brand): 
                  ?>
                      <li>
                          <a href="<?= base_url('brands/' . $brand['slug']) ?>">
                              <?= esc($brand['name']) ?>
                          </a>
                      </li>
                  <?php endforeach; ?>
              <?php else: ?>
                  <li><a href="<?= base_url('brands') ?>">All Brands</a></li>
              <?php endif; ?>
          </ul>
      </div>
        <div class="col-lg-4">
        <h6 class="tt-footer-heading text-white">Get In Touch</h6>
        <p class="tt-footer-desc">Every watch is available for direct inquiry.<br> No middlemen, no hidden fees.</p>

        <ul class="tt-footer-contact mt-3">
          <li>
            <i class="bi bi-envelope"></i>
            <a href="mailto:hello@ticktick.site">hello@ticktick.site</a>
          </li>
          <li>
            <i class="bi bi-telephone"></i>
            <a href="tel:+94711553595">+94 71 155 3595
        </ul>

        <div class="tt-footer-socials mt-4">
          <a href="https://wa.me/<?= env('whatsapp.number','60123456789') ?>" class="tt-social-link" target="_blank" aria-label="WhatsApp"><i class="bi bi-whatsapp"></i></a>
          <a href="https://www.instagram.com/_ticktick_?igsh=MTRzM3dvZDJlcGM5ZA%3D%3D&utm_source=qr" class="tt-social-link" target="_blank" aria-label="Instagram"><i class="bi bi-instagram"></i></a>
          <a href="https://www.facebook.com/share/1Dpyp22BMR/?mibextid=wwXIfr" class="tt-social-link" target="_blank" aria-label="Facebook"><i class="bi bi-facebook"></i></a>
          <a href="https://www.tiktok.com/@_ticktick_0?_r=1&_t=ZS-94yuXwSYrZN" class="tt-social-link" target="_blank" aria-label="TikTok"><i class="bi bi-tiktok"></i></a>
        </div>
      </div>
      </div>
    </div>
  </div>
  <div class="tt-footer-bottom">
    <div class="container-fluid px-4 px-lg-5">
      <div class="d-flex flex-column flex-md-row justify-content-between align-items-center gap-2">
        <p class="mb-0 text-white copy-text">© <span id="copyYear"></span><script type="text/javascript"> document.getElementById('copyYear').innerHTML = new Date().getFullYear()</script> Tick Tick | All Rights Reserved | Powered By <a style="color: var(--lime);" class="" href="https://www.halfmotion.com/" target="_blank" rel="noopener noreferrer">Half Motion</a></p>
      </div>
    </div>
  </div>
</footer>
