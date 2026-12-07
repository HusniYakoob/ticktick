<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><?= esc($pageData['title'] ?? 'Tick Tick') ?></title>
<meta name="description" content="Tick Tick — Make Every Second Count">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Barlow:ital,wght@0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,300;1,400&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="<?= base_url('assets/css/style.css') ?>">
<link rel="shortcut icon" type="image/x-icon" href="<?= base_url('assets/images/favicon.png') ?>">
</head>
<body>
<?= view('layouts/header') ?>
<main id="tt-main">
<?= $content ?>
</main>
<?= view('layouts/footer') ?>

<!-- Dark mode toggle -->
<button class="tt-dm-toggle" id="dmToggle" aria-label="Toggle dark mode">
  <i class="bi bi-moon-fill" id="dmIcon"></i>
</button>

<!-- Scroll to top -->
<button class="tt-scroll-top" id="scrollTop" aria-label="Scroll to top">
  <i class="bi bi-arrow-up"></i>
</button>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>var BASE_URL = "<?= base_url() ?>";</script>
<script src="<?= base_url('assets/js/app.js') ?>"></script>
</body>
</html>
