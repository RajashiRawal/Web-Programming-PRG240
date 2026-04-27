<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>About Us - Maybelline</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lato:wght@300;400&display=swap" rel="stylesheet">
<style>
  body { font-family: 'Lato', sans-serif; background-color: #fff; color: #333; }
  .top-nav { background-color: #fff; border-bottom: 2px solid #c8a97e; padding: 15px 0; }
  .brand-name { font-family: 'Playfair Display', serif; font-size: 28px; color: #5c3d2e; font-weight: 700; text-decoration: none; }
  .nav-link { color: #555 !important; font-size: 13px; text-transform: uppercase; }
  .nav-link:hover { color: #c8a97e !important; }
  .page-hero { background-color: #fdf3e7; padding: 70px 0; text-align: center; border-bottom: 3px solid #c8a97e; }
  .page-tag { font-size: 12px; color: #c8a97e; text-transform: uppercase; letter-spacing: 3px; margin-bottom: 14px; }
  .page-title { font-family: 'Playfair Display', serif; font-size: 48px; color: #5c3d2e; margin-bottom: 14px; }
  .page-desc { font-size: 15px; color: #888; font-weight: 300; }
  .story-section { padding: 75px 0; background-color: #fff; }
  .section-tag { font-size: 12px; color: #c8a97e; text-transform: uppercase; letter-spacing: 3px; margin-bottom: 10px; }
  .section-title { font-family: 'Playfair Display', serif; font-size: 36px; color: #5c3d2e; margin-bottom: 18px; }
  .section-text { font-size: 15px; color: #888; line-height: 1.9; font-weight: 300; }
  .value-card { background-color: #fdf3e7; padding: 35px 25px; text-align: center; border-top: 2px solid #c8a97e; }
  .value-icon { font-size: 36px; color: #c8a97e; margin-bottom: 14px; }
  .value-title { font-family: 'Playfair Display', serif; font-size: 20px; color: #5c3d2e; margin-bottom: 10px; }
  .value-text { font-size: 14px; color: #888; line-height: 1.8; }
  .stats-section { background-color: #5c3d2e; padding: 50px 0; }
  .stat-number { font-family: 'Playfair Display', serif; font-size: 42px; color: #c8a97e; }
  .stat-text { font-size: 11px; color: #fff; text-transform: uppercase; letter-spacing: 2px; }
  .mission-section { padding: 75px 0; background-color: #fff; }
  .mission-section img { width: 100%; height: 380px; object-fit: cover; }
  .footer-section { background-color: #5c3d2e; padding: 45px 0 25px; text-align: center; }
  .footer-brand { font-family: 'Playfair Display', serif; font-size: 26px; color: #c8a97e; letter-spacing: 4px; }
  .footer-text { font-size: 12px; color: #a08060; margin-top: 8px; }
  .footer-icon { color: #a08060; font-size: 18px; margin: 0 8px; }
  .footer-icon:hover { color: #c8a97e; }
</style>
</head>
<body>

<nav class="top-nav navbar navbar-expand-lg">
<div class="container">
  <a class="brand-name" href="${pageContext.request.contextPath}/home">MAYBELLINE</a>
  <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#nav">
    <span class="navbar-toggler-icon"></span>
  </button>
  <div class="collapse navbar-collapse justify-content-end" id="nav">
    <ul class="navbar-nav align-items-lg-center gap-2">
      <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Home</a></li>
      <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/about">About</a></li>
      <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/contact">Contact</a></li>
    </ul>
  </div>
</div>
</nav>

<section class="page-hero">
<div class="container">
  <p class="page-tag">✦ Who We Are</p>
  <h1 class="page-title">About Maybelline</h1>
  <p class="page-desc">Empowering Beauty Since Decades</p>
</div>
</section>

<section class="story-section">
<div class="container">
  <div class="row mb-5">
    <div class="col-lg-8 mx-auto text-center">
      <p class="section-tag">✦ Our Story</p>
      <h2 class="section-title">A Legacy of Beauty</h2>
      <p class="section-text">Maybelline is a leading cosmetics brand dedicated to empowering individuals to express their unique beauty. With decades of experience in the beauty industry, we offer high-quality makeup products that enhance natural beauty and boost confidence.</p>
    </div>
  </div>
  <div class="row g-4">
    <div class="col-md-4">
      <div class="value-card">
        <div class="value-icon">💄</div>
        <div class="value-title">Quality Products</div>
        <p class="value-text">Professional-grade cosmetics crafted with premium ingredients for exceptional results.</p>
      </div>
    </div>
    <div class="col-md-4">
      <div class="value-card">
        <div class="value-icon">✨</div>
        <div class="value-title">Innovation</div>
        <p class="value-text">Cutting-edge formulas and trending colors to keep you ahead in the beauty game.</p>
      </div>
    </div>
    <div class="col-md-4">
      <div class="value-card">
        <div class="value-icon">🌟</div>
        <div class="value-title">For Everyone</div>
        <p class="value-text">Beauty products designed for all skin types, tones, and styles.</p>
      </div>
    </div>
  </div>
</div>
</section>

<section class="stats-section">
<div class="container">
  <div class="row text-center g-4">
    <div class="col-6 col-md-3"><div class="stat-number">50+</div><div class="stat-text">Years Experience</div></div>
    <div class="col-6 col-md-3"><div class="stat-number">100+</div><div class="stat-text">Products</div></div>
    <div class="col-6 col-md-3"><div class="stat-number">1M+</div><div class="stat-text">Happy Customers</div></div>
    <div class="col-6 col-md-3"><div class="stat-number">50+</div><div class="stat-text">Countries</div></div>
  </div>
</div>
</section>

<section class="mission-section">
<div class="container">
  <div class="row align-items-center g-5">
    <div class="col-md-6">
      <p class="section-tag">✦ Our Mission</p>
      <h2 class="section-title">Beauty For Everyone</h2>
      <p class="section-text">To make professional-quality cosmetics accessible to everyone. From lipsticks to foundations, mascaras to compact powders, we provide a wide range of products designed to meet diverse beauty needs.</p>
      <p class="section-text mt-3">We believe that beauty is for everyone, and our products are crafted with care to ensure the best results for all skin types and tones.</p>
    </div>
    <div class="col-md-6">
      <img src="https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=600" alt="Makeup">
    </div>
  </div>
</div>
</section>

<footer class="footer-section">
<div class="container">
  <div class="footer-brand">MAYBELLINE</div>
  <p class="footer-text">Luxury Beauty · Premium Quality · Timeless Elegance</p>
  <div class="mt-3 mb-3">
    <a href="#" class="footer-icon"><i class="bi bi-facebook"></i></a>
    <a href="#" class="footer-icon"><i class="bi bi-instagram"></i></a>
    <a href="#" class="footer-icon"><i class="bi bi-twitter"></i></a>
    <a href="#" class="footer-icon"><i class="bi bi-youtube"></i></a>
  </div>
  <p class="footer-text">© 2026 Maybelline Beauty. All rights reserved.</p>
</div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
