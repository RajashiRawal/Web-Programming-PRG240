<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Lipstick - Maybelline</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lato:wght@300;400&display=swap" rel="stylesheet">
<style>
  body { font-family: 'Lato', sans-serif; background-color: #fff; color: #333; }
  .top-nav { background-color: #fff; border-bottom: 2px solid #c8a97e; padding: 15px 0; }
  .brand-name { font-family: 'Playfair Display', serif; font-size: 28px; color: #5c3d2e; font-weight: 700; text-decoration: none; }
  .btn-back-nav { background-color: transparent; color: #5c3d2e; border: 1px solid #5c3d2e; padding: 7px 18px; font-size: 13px; text-decoration: none; }
  .btn-back-nav:hover { background-color: #5c3d2e; color: #fff; }
  .product-section { background-color: #fdf3e7; padding: 75px 0; }
  .product-tag { font-size: 12px; color: #c8a97e; text-transform: uppercase; letter-spacing: 3px; margin-bottom: 14px; }
  .product-title { font-family: 'Playfair Display', serif; font-size: 42px; color: #5c3d2e; margin-bottom: 16px; }
  .product-price { font-family: 'Playfair Display', serif; font-size: 32px; color: #5c3d2e; margin-bottom: 16px; }
  .product-desc { font-size: 15px; color: #888; line-height: 1.9; font-weight: 300; margin-bottom: 24px; }
  .product-img { width: 100%; height: 440px; object-fit: cover; border: 1px solid #ecddd0; }
  .feature-item { font-size: 14px; color: #666; padding: 9px 0; border-bottom: 1px solid #ecddd0; }
  .feature-item i { color: #c8a97e; margin-right: 8px; }
  .btn-cart { background-color: #5c3d2e; color: #fff; border: none; padding: 14px 35px; font-size: 13px; text-transform: uppercase; width: 100%; margin-top: 28px; }
  .btn-cart:hover { background-color: #c8a97e; color: #fff; }
  .footer-section { background-color: #5c3d2e; padding: 45px 0 25px; text-align: center; }
  .footer-brand { font-family: 'Playfair Display', serif; font-size: 26px; color: #c8a97e; letter-spacing: 4px; }
  .footer-text { font-size: 12px; color: #a08060; margin-top: 8px; }
</style>
</head>
<body>
<nav class="top-nav navbar navbar-expand-lg">
<div class="container">
  <a class="brand-name" href="${pageContext.request.contextPath}/home">MAYBELLINE</a>
  <a href="${pageContext.request.contextPath}/home" class="btn-back-nav ms-auto"><i class="bi bi-arrow-left me-2"></i>Back</a>
</div>
</nav>
<section class="product-section">
<div class="container">
  <div class="row align-items-center g-5">
    <div class="col-md-6"><img src="https://img.drz.lazcdn.com/static/np/p/75a9d5d0c684f4dac7549f16215d6454.jpg" class="product-img" alt="Lipstick"></div>
    <div class="col-md-6">
      <p class="product-tag">✦ Maybelline Collection</p>
      <h1 class="product-title">Lipstick</h1>
      <div class="product-price">NPR 1,200</div>
      <p class="product-desc">Rich color, smooth texture, and long-lasting formula for all-day wear. Perfect for any occasion.</p>
      <div class="feature-item"><i class="bi bi-check-circle-fill"></i>Long-lasting formula</div>
      <div class="feature-item"><i class="bi bi-check-circle-fill"></i>Rich pigmentation</div>
      <div class="feature-item"><i class="bi bi-check-circle-fill"></i>Smooth application</div>
      <div class="feature-item"><i class="bi bi-check-circle-fill"></i>Multiple shades</div>
      <div class="feature-item"><i class="bi bi-check-circle-fill"></i>Moisturizing ingredients</div>
      <button class="btn-cart"><i class="bi bi-cart-plus me-2"></i>Add to Cart</button>
    </div>
  </div>
</div>
</section>
<footer class="footer-section">
<div class="container">
  <div class="footer-brand">MAYBELLINE</div>
  <p class="footer-text">© 2026 Maybelline Beauty. All rights reserved.</p>
</div>
</footer>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
