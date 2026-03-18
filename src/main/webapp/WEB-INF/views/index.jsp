<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Maybelline Beauty</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">

</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark shadow-sm"
style="background: linear-gradient(135deg,#8d6e63 0%,#6d4c41 100%);">

<div class="container">

<a class="navbar-brand fw-bold fs-3" href="#">✨ Maybelline</a>

<button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#nav">
<span class="navbar-toggler-icon"></span>
</button>

<div class="collapse navbar-collapse justify-content-end" id="nav">

<ul class="navbar-nav align-items-lg-center gap-2">

<li class="nav-item">
<a class="nav-link" href="#home">Home</a>
</li>

<!-- SERVICES DROPDOWN -->
<li class="nav-item dropdown">
<a class="nav-link dropdown-toggle" data-bs-toggle="dropdown">Services</a>

<ul class="dropdown-menu">

<li>
<a class="dropdown-item" href="booking.html">
<i class="bi bi-calendar-check me-2"></i>Booking
</a>
</li>

<li>
<a class="dropdown-item" href="consultation.html">
<i class="bi bi-chat-dots me-2"></i>Consultation
</a>
</li>

</ul>
</li>

<li class="nav-item">
<a class="nav-link" href="about.html">About</a>
</li>

<li class="nav-item">
<a class="nav-link" href="contact.html">Contact</a>
</li>

<li class="nav-item">
<button class="btn btn-outline-light btn-sm" data-bs-toggle="modal" data-bs-target="#loginModal">
Login
</button>
</li>

<li class="nav-item">
<button class="btn btn-light btn-sm" data-bs-toggle="modal" data-bs-target="#signupModal">
Sign Up
</button>
</li>

</ul>

</div>
</div>
</nav>

<!-- HERO SECTION -->
<section class="bg-light py-5" id="home">

<div class="container py-5">
<div class="row align-items-center g-5">

<div class="col-lg-6">

<h1 class="display-4 fw-bold mb-3" style="color:#6d4c41;">
Feel Beautiful Every Day
</h1>

<p class="lead mb-4 text-muted">
Maybelline provides high-quality makeup products to enhance your natural beauty.
</p>

<a href="#gallery" class="btn btn-lg px-4"
style="background:#8d6e63; color:white; border:none;">
<i class="bi bi-arrow-right-circle me-2"></i>Explore Products
</a>

</div>

<div class="col-lg-6">

<img src="https://i5.walmartimages.com/dfw/8822aef6-9e74/k2-_e924e2d0-1565-41aa-8f28-56ce6bce3137.v1.jpg"
class="img-fluid rounded-4 shadow-lg"
alt="Maybelline Products">

</div>

</div>
</div>

</section>

<!-- SPECIAL OFFER -->
<section class="py-5 text-center text-white"
style="background: linear-gradient(135deg,#8d6e63 0%,#6d4c41 100%);">

<div class="container">

<h2 class="display-6 fw-bold mb-3">
<i class="bi bi-gift me-2"></i>Special Offer
</h2>

<p class="lead">
Get 15% discount on your first beauty consultation!
</p>

<a href="booking.html" class="btn btn-light btn-lg mt-3">
Book Now
</a>

</div>
</section>

<!-- GALLERY -->
<section class="py-5 bg-light" id="gallery">

<div class="container">

<div class="text-center mb-5">
<h2 class="display-5 fw-bold mb-3">Our Products</h2>
<p class="text-muted">Discover our premium beauty collection</p>
</div>

<div class="row g-4">

<!-- Lipstick -->
<div class="col-sm-6 col-lg-3">
<div class="card border-0 shadow-sm h-100">

<a href="lipstick.html" class="text-decoration-none">

<img src="https://img.drz.lazcdn.com/static/np/p/75a9d5d0c684f4dac7549f16215d6454.jpg"
class="card-img-top"
style="height:300px; object-fit:cover;">

<div class="card-body text-center">

<h5 class="fw-bold" style="color:#6d4c41;">Lipstick</h5>
<p class="text-muted small">Rich & Long-lasting</p>

</div>

</a>
</div>
</div>

<!-- Foundation -->
<div class="col-sm-6 col-lg-3">
<div class="card border-0 shadow-sm h-100">

<a href="foundation.html" class="text-decoration-none">

<img src="https://media6.ppl-media.com/mediafiles/blogs/maybelline_fit_me_l_51f94da4c2.jpg"
class="card-img-top"
style="height:300px; object-fit:cover;">

<div class="card-body text-center">

<h5 class="fw-bold" style="color:#6d4c41;">Foundation</h5>
<p class="text-muted small">Flawless Coverage</p>

</div>

</a>
</div>
</div>

<!-- Mascara -->
<div class="col-sm-6 col-lg-3">
<div class="card border-0 shadow-sm h-100">

<a href="mascara.html" class="text-decoration-none">

<img src="https://static-01.daraz.com.np/p/6d47027e90ec8f5088c98415cbea7e18.jpg"
class="card-img-top"
style="height:300px; object-fit:cover;">

<div class="card-body text-center">

<h5 class="fw-bold" style="color:#6d4c41;">Mascara</h5>
<p class="text-muted small">Volume & Length</p>

</div>

</a>
</div>
</div>

<!-- Compact -->
<div class="col-sm-6 col-lg-3">
<div class="card border-0 shadow-sm h-100">

<a href="compact.html" class="text-decoration-none">

<img src="https://img.drz.lazcdn.com/static/np/p/1e4aa13e787f681c0cd14819fca70926.jpg"
class="card-img-top"
style="height:300px; object-fit:cover;">

<div class="card-body text-center">

<h5 class="fw-bold" style="color:#6d4c41;">Compact Powder</h5>
<p class="text-muted small">Matte Finish</p>

</div>

</a>
</div>
</div>

</div>
</div>

</section>

<!-- LOGIN MODAL -->
<div class="modal fade" id="loginModal">

<div class="modal-dialog">

<div class="modal-content">

<div class="modal-header">
<h5 class="modal-title">Login</h5>
<button class="btn-close" data-bs-dismiss="modal"></button>
</div>

<div class="modal-body">

<form>

<div class="mb-3">
<label class="form-label">Email</label>
<input type="email" class="form-control" required>
</div>

<div class="mb-3">
<label class="form-label">Password</label>
<input type="password" class="form-control" required>
</div>

<button type="submit" class="btn w-100"
style="background:#8d6e63; color:white; border:none;">
Login
</button>

</form>

</div>
</div>
</div>
</div>

<!-- SIGNUP MODAL -->
<div class="modal fade" id="signupModal">

<div class="modal-dialog">

<div class="modal-content">

<div class="modal-header">
<h5 class="modal-title">Sign Up</h5>
<button class="btn-close" data-bs-dismiss="modal"></button>
</div>

<div class="modal-body">

<form>

<div class="mb-3">
<label class="form-label">Full Name</label>
<input type="text" class="form-control" required>
</div>

<div class="mb-3">
<label class="form-label">Email</label>
<input type="email" class="form-control" required>
</div>

<div class="mb-3">
<label class="form-label">Password</label>
<input type="password" class="form-control" required>
</div>

<button type="submit" class="btn w-100"
style="background:#8d6e63; color:white; border:none;">
Sign Up
</button>

</form>

</div>
</div>
</div>
</div>

<!-- FOOTER -->
<footer class="py-4 text-white text-center"
style="background: linear-gradient(135deg,#8d6e63 0%,#6d4c41 100%);">

<div class="container">

<p class="mb-2">© 2026 Maybelline Beauty. All rights reserved.</p>

<div class="d-flex justify-content-center gap-3">

<a href="#" class="text-white">
<i class="bi bi-facebook fs-5"></i>
</a>

<a href="#" class="text-white">
<i class="bi bi-instagram fs-5"></i>
</a>

<a href="#" class="text-white">
<i class="bi bi-twitter fs-5"></i>
</a>

</div>
</div>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>