<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Contact Us - Maybelline</title>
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
  .contact-section { padding: 75px 0; background-color: #fff; }
  .form-box { border: 1px solid #ecddd0; padding: 45px; }
  .form-title { font-family: 'Playfair Display', serif; font-size: 28px; color: #5c3d2e; margin-bottom: 6px; }
  .form-sub { font-size: 14px; color: #888; margin-bottom: 28px; }
  .form-label { font-size: 12px; text-transform: uppercase; letter-spacing: 1px; color: #888; }
  .form-control { border-radius: 0; border: 1px solid #ddd; padding: 12px; font-size: 14px; }
  .form-control:focus { border-color: #c8a97e; box-shadow: none; }
  .btn-submit { background-color: #5c3d2e; color: #fff; border: none; padding: 14px; font-size: 13px; text-transform: uppercase; letter-spacing: 1px; width: 100%; }
  .btn-submit:hover { background-color: #c8a97e; color: #fff; }
  .form-note { font-size: 12px; color: #bbb; text-align: center; margin-top: 16px; }
  .info-card { background-color: #fdf3e7; padding: 30px; border-top: 2px solid #c8a97e; margin-bottom: 20px; }
  .info-icon { font-size: 24px; color: #c8a97e; margin-bottom: 10px; }
  .info-title { font-family: 'Playfair Display', serif; font-size: 18px; color: #5c3d2e; margin-bottom: 6px; }
  .info-text { font-size: 14px; color: #888; line-height: 1.8; }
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
  <p class="page-tag">✦ Get In Touch</p>
  <h1 class="page-title">Contact Us</h1>
  <p class="page-desc">Have questions? We'd love to hear from you.</p>
</div>
</section>

<section class="contact-section">
<div class="container">
  <div class="row g-5">
    <div class="col-md-4">
      <div class="info-card"><div class="info-icon"><i class="bi bi-geo-alt"></i></div><div class="info-title">Our Location</div><p class="info-text">Kathmandu, Nepal<br>Beauty District, Main Street</p></div>
      <div class="info-card"><div class="info-icon"><i class="bi bi-envelope"></i></div><div class="info-title">Email Us</div><p class="info-text">hello@maybelline.com<br>support@maybelline.com</p></div>
      <div class="info-card"><div class="info-icon"><i class="bi bi-telephone"></i></div><div class="info-title">Call Us</div><p class="info-text">+977 01-XXXXXXX<br>Mon – Sat, 9am – 6pm</p></div>
    </div>
    <div class="col-md-8">
      <div class="form-box">
        <div class="form-title">Send a Message</div>
        <p class="form-sub">Fill in the form below and we will get back to you within 24 hours.</p>
        <form>
          <div class="row g-3">
            <div class="col-md-6"><label class="form-label">First Name</label><input type="text" class="form-control" required></div>
            <div class="col-md-6"><label class="form-label">Last Name</label><input type="text" class="form-control" required></div>
            <div class="col-12"><label class="form-label">Email</label><input type="email" class="form-control" required></div>
            <div class="col-12"><label class="form-label">Message</label><textarea class="form-control" rows="5" required></textarea></div>
            <div class="col-12"><button type="submit" class="btn-submit">Send Message &rarr;</button><p class="form-note">We usually respond within 24 hours.</p></div>
          </div>
        </form>
      </div>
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
