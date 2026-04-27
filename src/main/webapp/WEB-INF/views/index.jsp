<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Maybelline Beauty</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lato:wght@300;400&display=swap" rel="stylesheet">

<style>
  body { font-family: 'Lato', sans-serif; background-color: #fff; color: #333; }

  .top-nav { background-color: #fff; border-bottom: 2px solid #c8a97e; padding: 15px 0; }
  .brand-name { font-family: 'Playfair Display', serif; font-size: 28px; color: #5c3d2e; font-weight: 700; }
  .nav-link { color: #555 !important; font-size: 13px; text-transform: uppercase; }
  .nav-link:hover { color: #c8a97e !important; }
  .btn-login { background-color: #fff; color: #5c3d2e; border: 1px solid #5c3d2e; padding: 7px 18px; font-size: 13px; text-decoration: none; }
  .btn-login:hover { background-color: #5c3d2e; color: #fff; }
  .btn-signup { background-color: #5c3d2e; color: #fff; border: none; padding: 7px 18px; font-size: 13px; text-decoration: none; }
  .btn-signup:hover { background-color: #c8a97e; color: #fff; }

  .hero-section { background-color: #fdf3e7; padding: 80px 0; }
  .hero-tag { font-size: 12px; color: #c8a97e; text-transform: uppercase; letter-spacing: 3px; margin-bottom: 15px; }
  .hero-title { font-family: 'Playfair Display', serif; font-size: 52px; color: #5c3d2e; line-height: 1.2; margin-bottom: 20px; }
  .hero-desc { font-size: 15px; color: #888; line-height: 1.8; margin-bottom: 35px; }
  .btn-explore { background-color: #5c3d2e; color: #fff; border: none; padding: 13px 35px; font-size: 13px; text-transform: uppercase; text-decoration: none; }
  .btn-explore:hover { background-color: #c8a97e; color: #fff; }
  .btn-consult { background-color: #fff; color: #5c3d2e; border: 1px solid #5c3d2e; padding: 13px 35px; font-size: 13px; text-transform: uppercase; text-decoration: none; }
  .btn-consult:hover { background-color: #5c3d2e; color: #fff; }
  .hero-img { width: 100%; height: 460px; object-fit: cover; }

  .stats-section { background-color: #5c3d2e; padding: 35px 0; }
  .stat-number { font-family: 'Playfair Display', serif; font-size: 32px; color: #c8a97e; }
  .stat-text { font-size: 11px; color: #fff; text-transform: uppercase; letter-spacing: 2px; }

  .offer-section { background-color: #fdf3e7; padding: 75px 0; border-top: 3px solid #c8a97e; border-bottom: 3px solid #c8a97e; text-align: center; }
  .offer-tag { font-size: 12px; color: #c8a97e; text-transform: uppercase; letter-spacing: 3px; margin-bottom: 14px; }
  .offer-title { font-family: 'Playfair Display', serif; font-size: 38px; color: #5c3d2e; margin-bottom: 15px; }
  .offer-desc { font-size: 15px; color: #888; margin-bottom: 28px; }

  .products-section { background-color: #fff; padding: 80px 0; }
  .section-tag { font-size: 12px; color: #c8a97e; text-transform: uppercase; letter-spacing: 3px; margin-bottom: 10px; }
  .section-title { font-family: 'Playfair Display', serif; font-size: 38px; color: #5c3d2e; margin-bottom: 40px; }
  .product-card { background-color: #fff; border: 1px solid #ecddd0; overflow: hidden; }
  .product-card img { width: 100%; height: 270px; object-fit: cover; }
  .product-body { padding: 18px; border-top: 2px solid #c8a97e; }
  .product-name { font-family: 'Playfair Display', serif; font-size: 18px; color: #5c3d2e; margin-bottom: 4px; }
  .product-sub { font-size: 11px; color: #bbb; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 10px; }
  .shop-now { font-size: 11px; color: #c8a97e; text-transform: uppercase; letter-spacing: 1px; text-decoration: none; }
  .shop-now:hover { color: #5c3d2e; }

  .modal-content { border-top: 3px solid #c8a97e; border-radius: 0; }
  .modal-header { background-color: #fdf3e7; border-bottom: 1px solid #ecddd0; }
  .modal-title { font-family: 'Playfair Display', serif; color: #5c3d2e; font-size: 22px; }
  .form-control { border-radius: 0; border: 1px solid #ddd; }
  .form-control:focus { border-color: #c8a97e; box-shadow: none; }
  .form-label { font-size: 12px; text-transform: uppercase; color: #888; }
  .btn-modal { background-color: #5c3d2e; color: #fff; border: none; padding: 12px; font-size: 13px; text-transform: uppercase; width: 100%; }
  .btn-modal:hover { background-color: #c8a97e; color: #fff; }

  .footer-section { background-color: #5c3d2e; padding: 45px 0 25px; text-align: center; }
  .footer-brand { font-family: 'Playfair Display', serif; font-size: 26px; color: #c8a97e; letter-spacing: 4px; }
  .footer-text { font-size: 12px; color: #a08060; margin-top: 8px; }
  .footer-icon { color: #a08060; font-size: 18px; margin: 0 8px; }
  .footer-icon:hover { color: #c8a97e; }
</style>
</head>
<body>

<!-- NAVBAR -->
<nav class="top-nav navbar navbar-expand-lg">
<div class="container">
  <span class="brand-name">MAYBELLINE</span>
  <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#nav">
    <span class="navbar-toggler-icon"></span>
  </button>
  <div class="collapse navbar-collapse justify-content-end" id="nav">
    <ul class="navbar-nav align-items-lg-center gap-2">
      <li class="nav-item"><a class="nav-link" href="#home">Home</a></li>
      <li class="nav-item dropdown">
        <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown">Services</a>
        <ul class="dropdown-menu">
          <li><a class="dropdown-item" href="${pageContext.request.contextPath}/booking"><i class="bi bi-calendar-check me-2"></i>Booking</a></li>
          <li><a class="dropdown-item" href="${pageContext.request.contextPath}/consultation"><i class="bi bi-chat-dots me-2"></i>Consultation</a></li>
        </ul>
      </li>
      <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/about">About</a></li>
      <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/contact">Contact</a></li>
      <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/signup">Register</a></li>
      <li class="nav-item"><a href="${pageContext.request.contextPath}/login" class="btn-login">Login</a></li>
      <li class="nav-item"><a href="${pageContext.request.contextPath}/signup" class="btn-signup">Sign Up</a></li>
    </ul>
  </div>
</div>
</nav>

<!-- HERO -->
<section class="hero-section" id="home">
<div class="container">
  <div class="row align-items-center g-5">
    <div class="col-lg-6">
      <p class="hero-tag">✦ Luxury Beauty Since 1915</p>
      <h1 class="hero-title">Feel Beautiful<br>Every Day</h1>
      <p class="hero-desc">Premium makeup crafted for every skin tone. Elevate your beauty ritual with Maybelline's iconic collection.</p>
      <div class="d-flex gap-3 flex-wrap">
        <a href="#gallery" class="btn-explore">Explore Collection</a>
        <a href="${pageContext.request.contextPath}/consultation" class="btn-consult">Free Consultation</a>
      </div>
    </div>
    <div class="col-lg-6">
      <img src="https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9?w=800&q=80" class="hero-img" alt="Maybelline Beauty">
    </div>
  </div>
</div>
</section>

<!-- STATS -->
<section class="stats-section">
<div class="container">
  <div class="row text-center g-4">
    <div class="col-6 col-md-3"><div class="stat-number">500+</div><div class="stat-text">Products</div></div>
    <div class="col-6 col-md-3"><div class="stat-number">100+</div><div class="stat-text">Countries</div></div>
    <div class="col-6 col-md-3"><div class="stat-number">1M+</div><div class="stat-text">Happy Clients</div></div>
    <div class="col-6 col-md-3"><div class="stat-number">109</div><div class="stat-text">Years of Beauty</div></div>
  </div>
</div>
</section>

<!-- OFFER -->
<section class="offer-section">
<div class="container">
  <p class="offer-tag"><i class="bi bi-gift me-2"></i>Exclusive Offer</p>
  <h2 class="offer-title">15% Off Your First Beauty Consultation</h2>
  <p class="offer-desc">Book a session with our expert beauty consultants and discover your perfect look.</p>
  <a href="${pageContext.request.contextPath}/booking" class="btn-explore">Book Now &rarr;</a>
</div>
</section>

<!-- PRODUCTS -->
<section class="products-section" id="gallery">
<div class="container">
  <div class="text-center">
    <p class="section-tag"> Our Collection</p>
    <h2 class="section-title">Premium Products</h2>
  </div>
  <div class="row g-4">

    <div class="col-sm-6 col-lg-3">
      <div class="product-card">
        <a href="${pageContext.request.contextPath}/lipstick" class="text-decoration-none">
          <img src="https://img.drz.lazcdn.com/static/np/p/75a9d5d0c684f4dac7549f16215d6454.jpg" alt="Lipstick">
          <div class="product-body">
            <div class="product-name">Lipstick</div>
            <div class="product-sub">Rich & Long-lasting</div>
            <span class="shop-now">Shop Now &rarr;</span>
          </div>
        </a>
      </div>
    </div>

    <div class="col-sm-6 col-lg-3">
      <div class="product-card">
        <a href="${pageContext.request.contextPath}/foundation" class="text-decoration-none">
          <img src="https://media6.ppl-media.com/mediafiles/blogs/maybelline_fit_me_l_51f94da4c2.jpg" alt="Foundation">
          <div class="product-body">
            <div class="product-name">Foundation</div>
            <div class="product-sub">Flawless Coverage</div>
            <span class="shop-now">Shop Now &rarr;</span>
          </div>
        </a>
      </div>
    </div>

    <div class="col-sm-6 col-lg-3">
      <div class="product-card">
        <a href="${pageContext.request.contextPath}/mascara" class="text-decoration-none">
          <img src="https://static-01.daraz.com.np/p/6d47027e90ec8f5088c98415cbea7e18.jpg" alt="Mascara">
          <div class="product-body">
            <div class="product-name">Mascara</div>
            <div class="product-sub">Volume & Length</div>
            <span class="shop-now">Shop Now &rarr;</span>
          </div>
        </a>
      </div>
    </div>

    <div class="col-sm-6 col-lg-3">
      <div class="product-card">
        <a href="${pageContext.request.contextPath}/compact" class="text-decoration-none">
          <img src="https://img.drz.lazcdn.com/static/np/p/1e4aa13e787f681c0cd14819fca70926.jpg" alt="Compact Powder">
          <div class="product-body">
            <div class="product-name">Compact Powder</div>
            <div class="product-sub">Matte Finish</div>
            <span class="shop-now">Shop Now &rarr;</span>
          </div>
        </a>
      </div>
    </div>

  </div>
</div>
</section>

<!-- Login Modal -->
<div class="modal fade" id="loginModal" tabindex="-1">
<div class="modal-dialog">
  <div class="modal-content">
    <div class="modal-header">
      <h5 class="modal-title">Welcome Back</h5>
      <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
    </div>
    <div class="modal-body p-4">
      <form>
        <div class="mb-3"><label class="form-label">Email Address</label><input type="email" class="form-control" required></div>
        <div class="mb-4"><label class="form-label">Password</label><input type="password" class="form-control" required></div>
        <button type="submit" class="btn-modal">Login</button>
      </form>
    </div>
  </div>
</div>
</div>

<!-- Sign Up Modal -->
<div class="modal fade" id="signupModal" tabindex="-1">
<div class="modal-dialog">
  <div class="modal-content">
    <div class="modal-header">
      <h5 class="modal-title">Create Account</h5>
      <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
    </div>
    <div class="modal-body p-4">
      <form>
        <div class="mb-3"><label class="form-label">Full Name</label><input type="text" class="form-control" required></div>
        <div class="mb-3"><label class="form-label">Email Address</label><input type="email" class="form-control" required></div>
        <div class="mb-4"><label class="form-label">Password</label><input type="password" class="form-control" required></div>
        <button type="submit" class="btn-modal">Create Account</button>
      </form>
    </div>
  </div>
</div>
</div>

<!-- FOOTER -->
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
