<?php
$title   = esc($title ?? '404 — Page Not Found');
$message = esc($message ?? 'The page you requested was not found.');
?><!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title><?= $title ?></title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
body{font-family:'Inter',system-ui,sans-serif;background:#0d1e1e;color:#e8f0f0;min-height:100vh;display:flex;align-items:center;justify-content:center;padding:2rem;text-align:center}
.wrap{max-width:520px;width:100%}
.num{font-size:clamp(6rem,15vw,10rem);font-weight:900;color:rgba(200,230,60,0.08);line-height:1;display:block;margin-bottom:-.5rem}
h1{font-size:1.8rem;font-weight:800;color:#fff;margin-bottom:.75rem}
p{font-size:.9rem;color:rgba(255,255,255,0.4);line-height:1.7;margin-bottom:2rem}
a{display:inline-flex;align-items:center;gap:.5rem;padding:.75rem 1.75rem;background:#C8E63C;color:#082e2e;border-radius:999px;font-size:.8rem;font-weight:700;letter-spacing:.08em;text-transform:uppercase;text-decoration:none;transition:opacity .2s}
a:hover{opacity:.85}
</style>
</head>
<body>
<div class="wrap">
  <span class="num">404</span>
  <h1>Page Not Found</h1>
  <p><?= $message ?></p>
  <a href="/">← Return Home</a>
</div>
</body>
</html>
