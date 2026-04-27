<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Consultation - Maybelline</title>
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
  .content-section { padding: 75px 0; background-color: #fff; }
  .section-tag { font-size: 12px; color: #c8a97e; text-transform: uppercase; letter-spacing: 3px; margin-bottom: 10px; }
  .section-title { font-family: 'Playfair Display', serif; font-size: 32px; color: #5c3d2e; margin-bottom: 16px; }
  .section-text { font-size: 15px; color: #888; line-height: 1.9; font-weight: 300; }
  .service-card { background-color: #fdf3e7; padding: 30px; border-top: 2px solid #c8a97e; }
  .service-icon { font-size: 30px; color: #c8a97e; margin-bottom: 12px; }
  .service-title { font-family: 'Playfair Display', serif; font-size: 20px; color: #5c3d2e; margin-bottom: 8px; }
  .service-text { font-size: 14px; color: #888; line-height: 1.8; }
  .list-item { font-size: 14px; color: #666; padding: 8px 0; border-bottom: 1px solid #f0e8e0; }
  .list-item i { color: #c8a97e; margin-right: 8px; }
  .offer-box { background-color: #fdf3e7; padding: 45px; border-top: 3px solid #c8a97e; text-align: center; margin-top: 50px; }
  .offer-title { font-family: 'Playfair Display', serif; font-size: 30px; color: #5c3d2e; margin-bottom: 12px; }
  .offer-text { font-size: 15px; color: #888; margin-bottom: 24px; }
  .btn-book { background-color: #5c3d2e; color: #fff; border: none; padding: 13px 35px; font-size: 13px; text-transform: uppercase; text-decoration: none; }
  .btn-book:hover { background-color: #c8a97e; color: #fff; }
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
  <p class="page-tag">✦ Services</p>
  <h1 class="page-title">Beauty Consultation</h1>
  <p class="page-desc">Personalized beauty advice from our expert consultants</p>
</div>
</section>

<section class="content-section">
<div class="container">
  <div class="row g-4 mb-5">
    <div class="col-md-4">
      <div class="service-card">
        <div class="service-icon"><i class="bi bi-palette"></i></div>
        <div class="service-title">Makeup Recommendations</div>
        <p class="service-text">Personalized product picks based on your skin tone, type, and style preferences.</p>
      </div>
    </div>
    <div class="col-md-4">
      <div class="service-card">
        <div class="service-icon"><i class="bi bi-search-heart"></i></div>
        <div class="service-title">Skin Analysis</div>
        <p class="service-text">In-depth skin tone and type analysis to find the perfect foundation and coverage.</p>
      </div>
    </div>
    <div class="col-md-4">
      <div class="service-card">
        <div class="service-icon"><i class="bi bi-stars"></i></div>
        <div class="service-title">Color Matching</div>
        <p class="service-text">Expert color matching services to ensure every product complements your look.</p>
      </div>
    </div>
  </div>
  <div class="row g-5">
    <div class="col-md-6">
      <p class="section-tag">✦ What We Offer</p>
      <h2 class="section-title">Our Services Include</h2>
      <div class="list-item"><i class="bi bi-check-circle-fill"></i>Personalized makeup recommendations</div>
      <div class="list-item"><i class="bi bi-check-circle-fill"></i>Skin tone and type analysis</div>
      <div class="list-item"><i class="bi bi-check-circle-fill"></i>Product selection guidance</div>
      <div class="list-item"><i class="bi bi-check-circle-fill"></i>Application techniques and tips</div>
      <div class="list-item"><i class="bi bi-check-circle-fill"></i>Color matching services</div>
    </div>
    <div class="col-md-6">
      <p class="section-tag">✦ Consultation Types</p>
      <h2 class="section-title">How We Meet</h2>
      <p class="section-text"><strong style="color:#5c3d2e;">In-Person Consultation:</strong><br>Visit our location for a hands-on experience with our beauty experts.</p>
      <p class="section-text mt-3"><strong style="color:#5c3d2e;">Virtual Consultation:</strong><br>Connect with us online from anywhere in the world at your convenience.</p>
    </div>
  </div>
  <div class="offer-box">
    <p class="page-tag">✦ Exclusive Offer</p>
    <div class="offer-title">15% Off Your First Consultation</div>
    <p class="offer-text">Book now and discover your perfect beauty routine with our expert consultants.</p>
    <a href="${pageContext.request.contextPath}/booking" class="btn-book">Book Your Consultation &rarr;</a>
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
