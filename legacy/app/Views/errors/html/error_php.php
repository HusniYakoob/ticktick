<?php
/**
 * CI4 PHP Error View — shown for native PHP errors
 */
?><!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>PHP Error</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Inter',system-ui,sans-serif;background:#0d1e1e;color:#e8f0f0;min-height:100vh;padding:3rem 2rem}
.wrap{max-width:900px;margin:0 auto}
.badge{display:inline-block;background:rgba(239,68,68,0.12);color:#f87171;border:1px solid rgba(239,68,68,0.3);border-radius:999px;padding:.3rem 1rem;font-size:.7rem;font-weight:700;letter-spacing:.15em;text-transform:uppercase;margin-bottom:1.5rem}
h1{font-size:1.5rem;font-weight:700;color:#fff;margin-bottom:1.25rem}
.error-block{background:rgba(255,255,255,0.03);border:1px solid rgba(255,255,255,0.07);border-radius:8px;padding:1.25rem 1.5rem;margin-bottom:1rem}
.error-block dt{font-size:.68rem;font-weight:700;letter-spacing:.15em;text-transform:uppercase;color:rgba(255,255,255,0.3);margin-bottom:.4rem}
.error-block dd{font-size:.88rem;color:rgba(255,255,255,0.7);word-break:break-word;font-family:'Courier New',monospace}
</style>
</head>
<body>
<div class="wrap">
  <span class="badge">PHP Error</span>
  <h1>A PHP Error Was Encountered</h1>
  <?php if (!empty($errors)): ?>
    <?php foreach ($errors as $error): ?>
    <div class="error-block">
      <dl>
        <dt>Severity</dt>
        <dd><?= esc($error['type'] ?? 'Unknown') ?></dd>
        <dt>Message</dt>
        <dd><?= esc($error['message'] ?? '') ?></dd>
        <dt>File</dt>
        <dd><?= esc($error['file'] ?? '') ?> &nbsp;(line <?= esc($error['line'] ?? '') ?>)</dd>
      </dl>
    </div>
    <?php endforeach; ?>
  <?php else: ?>
    <div class="error-block"><dl><dt>Message</dt><dd>An unknown PHP error occurred.</dd></dl></div>
  <?php endif; ?>
</div>
</body>
</html>
