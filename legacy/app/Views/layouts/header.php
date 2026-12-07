<header class="tt-header" id="ttHeader">
  <div class="tt-header-inner">
    <a class="tt-brand" href="<?= base_url('/') ?>">
      <img src="<?= base_url('assets/images/logo.png') ?>" alt="Tick Tick" class="tt-logo-img" onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
      <span class="tt-logo-fallback">
        <span class="tt-logo-text">TICK<span class="tt-logo-accent">TICK</span></span>
      </span>
    </a>

    <nav class="tt-nav" id="ttNav">
      <a class="tt-nav-link <?= (uri_string()==='') ? 'active':'' ?>" href="<?= base_url('/') ?>">Home</a>
      <a class="tt-nav-link <?= (strpos(uri_string(),'brands')===0)?'active':'' ?>" href="<?= base_url('brands') ?>">Brands</a>
      <a class="tt-nav-link <?= (strpos(uri_string(),'products')===0)?'active':'' ?>" href="<?= base_url('products') ?>">Collection</a>
      <a class="tt-nav-link <?= (uri_string()==='about')?'active':'' ?>" href="<?= base_url('about') ?>">About</a>
      <a class="tt-nav-link <?= (uri_string()==='contact')?'active':'' ?>" href="<?= base_url('contact') ?>">Contact</a>
    </nav>

    <div class="tt-header-actions">
      <!-- Search trigger -->
      <button class="tt-search-trigger" id="searchTrigger" aria-label="Search">
        <i class="bi bi-search"></i>
      </button>
      <!-- Mobile menu -->
      <button class="tt-menu-btn" id="menuBtn" aria-label="Menu">
        <span></span><span></span><span></span>
      </button>
    </div>
  </div>

  <!-- Search overlay -->
  <div class="tt-search-overlay" id="searchOverlay">
    <div class="tt-search-inner">
      <div class="tt-search-box">
        <i class="bi bi-search tt-search-icon"></i>
        <input type="text" id="liveSearch" class="tt-search-input" placeholder="Search watches, brands, models..." autocomplete="off" autofocus>
        <button class="tt-search-close" id="searchClose"><i class="bi bi-x-lg"></i></button>
      </div>
      <div id="searchResults" class="tt-search-results"></div>
      <p class="tt-search-hint">Try: Rolex Submariner, Nautilus, AP Royal Oak</p>
    </div>
  </div>

  <!-- Mobile nav drawer -->
  <div class="tt-mobile-nav" id="mobileNav">
    <a class="tt-mobile-link" href="<?= base_url('/') ?>">Home</a>
    <a class="tt-mobile-link" href="<?= base_url('brands') ?>">Brands</a>
    <a class="tt-mobile-link" href="<?= base_url('products') ?>">Collection</a>
    <a class="tt-mobile-link" href="<?= base_url('about') ?>">About</a>
    <a class="tt-mobile-link" href="<?= base_url('contact') ?>">Contact</a>
    <!-- <a class="tt-mobile-link tt-mobile-wa" href="https://wa.me/<?= env('whatsapp.number','60123456789') ?>" target="_blank">
      <i class="bi bi-whatsapp me-2"></i>WhatsApp Us
    </a> -->
  </div>
  <div class="tt-nav-backdrop" id="navBackdrop"></div>
</header>
