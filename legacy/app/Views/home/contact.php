<section class="tt-page-hero">
  <div class="tt-page-hero-bg"></div>
  <div class="container-fluid px-4 px-lg-5 position-relative">
    <p class="tt-overline tt-reveal">Contact Us</p>
    <h1 class="tt-page-headline tt-reveal">We respond fast. <span class="tt-title-accent">Always.</span></h1>
    <!-- <p class="tt-page-hero-sub tt-reveal">We respond fast. Always.</p> -->
  </div>
</section>

<section class="tt-section">
  <div class="container-fluid px-4 px-lg-5">
    <div class="row g-5">
      <div class="col-lg-5 tt-reveal">
  <h2 class="tt-section-title mb-4">Let's Talk<br><span class="tt-title-accent">Timepieces!</span></h2>
  <p class="tt-body-text">Whether you need expert guidance, warranty support, or are looking for a specific original reference, we are ready to assist you.</p>

  <div class="tt-contact-methods mt-5">
          <a href="tel:+94711553595" class="tt-contact-card">

            <div class="tt-contact-card-icon"><i class="bi bi-telephone"></i></div>

            <div>

              <p class="tt-contact-card-label">Call Us</p>

              <p class="tt-contact-card-val">+94 71 155 3595</p>

            </div>

            <i class="bi bi-arrow-up-right ms-auto"></i>

          </a>
          <a href="mailto:hello@ticktick.com" class="tt-contact-card">

            <div class="tt-contact-card-icon"><i class="bi bi-envelope"></i></div>

            <div>

              <p class="tt-contact-card-label">Email Us</p>

              <p class="tt-contact-card-val">hello@ticktick.site</p>

            </div>

            <i class="bi bi-arrow-up-right ms-auto"></i>

          </a>

    <div class="tt-social-connect mt-3">
      <p class="tt-overline mb-3" style="font-size: 0.7rem;">Connect Socially</p>
      <div class="d-flex gap-3">
        <a href="https://wa.me/<?= env('whatsapp.number') ?>" target="_blank" class="tt-social-icon wa" title="WhatsApp">
          <i class="bi bi-whatsapp"></i>
        </a>
        <a href="https://www.instagram.com/_ticktick_?igsh=MTRzM3dvZDJlcGM5ZA%3D%3D&utm_source=qr" target="_blank" class="tt-social-icon ig" title="Instagram">
          <i class="bi bi-instagram"></i>
        </a>
        <a href="https://www.facebook.com/share/1Dpyp22BMR/?mibextid=wwXIfr" target="_blank" class="tt-social-icon fb" title="Facebook">
          <i class="bi bi-facebook"></i>
        </a>
        <a href="https://www.tiktok.com/@_ticktick_0?_r=1&_t=ZS-94yuXwSYrZN" target="_blank" class="tt-social-icon tt" title="TikTok">
          <i class="bi bi-tiktok"></i>
        </a>
      </div>
    </div>
  </div>
</div>

      <div class="col-lg-6 offset-lg-1 tt-reveal" style="--delay:150ms">
        <?php if (session()->getFlashdata('success')): ?>
          <div class="tt-alert tt-alert-success mb-4">
            <i class="bi bi-check-circle-fill me-2"></i><?= session()->getFlashdata('success') ?>
          </div>
        <?php endif; ?>
        <?php if (session()->getFlashdata('errors')): ?>
          <div class="tt-alert tt-alert-error mb-4">
            <?php foreach (session()->getFlashdata('errors') as $e): ?>
              <div><i class="bi bi-exclamation-circle me-2"></i><?= esc($e) ?></div>
            <?php endforeach; ?>
          </div>
        <?php endif; ?>

        <div class="tt-form-card">
          <h3 class="tt-form-card-title">Send us your Messages</h3>
          <form action="<?= base_url('contact/send') ?>" method="post">
            <?= csrf_field() ?>
            <div class="tt-form-group">
              <label class="tt-form-label">Your Name</label>
              <input type="text" name="name" class="tt-form-input" placeholder="John Doe" value="<?= old('name') ?>" required>
            </div>
            <div class="tt-form-group">
              <label class="tt-form-label">Email Address</label>
              <input type="email" name="email" class="tt-form-input" placeholder="john@example.com" value="<?= old('email') ?>" required>
            </div>
            <div class="tt-form-group">
              <label class="tt-form-label">Your Message</label>
              <textarea name="message" class="tt-form-input tt-form-textarea" rows="5" placeholder="Tell us what you are looking for..." required><?= old('message') ?></textarea>
            </div>
            <button type="submit" class="tt-btn-primary w-100 justify-content-center">
              <span>Send Message</span><i class="bi bi-send"></i>
            </button>
          </form>
        </div>
      </div>
    </div>
  </div>
</section>
