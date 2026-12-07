<?php
/**
 * CI4 Exception Error View
 */
$title   = esc($title ?? 'Application Error');
$message = esc($message ?? '(null)');
?><!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><?= $title ?></title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Inter',system-ui,sans-serif;background:#0d1e1e;color:#e8f0f0;min-height:100vh;display:flex;align-items:center;justify-content:center;padding:2rem}
.wrap{max-width:760px;width:100%}
.badge{display:inline-block;background:rgba(200,230,60,0.12);color:#C8E63C;border:1px solid rgba(200,230,60,0.3);border-radius:999px;padding:.3rem 1rem;font-size:.7rem;font-weight:700;letter-spacing:.15em;text-transform:uppercase;margin-bottom:1.5rem}
h1{font-size:2rem;font-weight:800;color:#fff;margin-bottom:1rem;line-height:1.2}
.msg{background:rgba(255,255,255,0.04);border:1px solid rgba(255,255,255,0.08);border-radius:8px;padding:1.25rem 1.5rem;font-size:.9rem;color:rgba(255,255,255,0.6);line-height:1.7;margin-bottom:1.5rem;word-break:break-word}
.meta{font-size:.78rem;color:rgba(255,255,255,0.25);margin-bottom:.5rem}
.trace{background:#071212;border:1px solid rgba(255,255,255,0.06);border-radius:8px;padding:1.25rem;font-size:.78rem;font-family:'Courier New',monospace;color:rgba(255,255,255,0.4);overflow-x:auto;white-space:pre-wrap;word-break:break-all;margin-top:1rem}
</style>
</head>
<body>
<div class="wrap">
  <span class="badge">Application Error</span>
  <h1><?= $title ?></h1>
  <div class="msg"><?= $message ?></div>
  <?php if (defined('ENVIRONMENT') && ENVIRONMENT !== 'production'): ?>
    <?php if (!empty($exception)): ?>
      <p class="meta">
        <?= esc(get_class($exception)) ?> thrown in
        <strong><?= esc($exception->getFile()) ?></strong>
        on line <strong><?= $exception->getLine() ?></strong>
      </p>
      <details>
        <summary style="cursor:pointer;color:rgba(200,230,60,0.6);font-size:.8rem;margin-top:.5rem">Stack Trace</summary>
        <div class="trace"><?= esc($exception->getTraceAsString()) ?></div>
      </details>
    <?php endif; ?>
  <?php else: ?>
    <p class="meta">Please contact the administrator.</p>
  <?php endif; ?>
</div>
</body>
</html>
