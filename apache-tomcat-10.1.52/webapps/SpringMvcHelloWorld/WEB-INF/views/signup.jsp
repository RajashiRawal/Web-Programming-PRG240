<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sign Up - Maybelline</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lato:wght@300;400&display=swap" rel="stylesheet">
<style>
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body { font-family: 'Lato', sans-serif; background-color: #fdf3e7; color: #333; }

  /* NAVBAR */
  .top-nav { background-color: #fff; border-bottom: 2px solid #c8a97e; padding: 15px 30px; }
  .brand-name { font-family: 'Playfair Display', serif; font-size: 28px; color: #5c3d2e; font-weight: 700; text-decoration: none; }

  /* PAGE */
  .page-wrap { padding: 60px 15px; }
  .form-box { background-color: #fff; border: 1px solid #ecddd0; border-top: 3px solid #c8a97e; padding: 45px; width: 100%; max-width: 460px; margin: 0 auto; }

  /* FORM TEXT */
  .form-tag { font-size: 12px; color: #c8a97e; text-transform: uppercase; letter-spacing: 3px; margin-bottom: 10px; }
  .form-title { font-family: 'Playfair Display', serif; font-size: 32px; color: #5c3d2e; margin-bottom: 6px; }
  .form-sub { font-size: 14px; color: #888; margin-bottom: 28px; }

  /* INPUTS */
  .field { margin-bottom: 18px; }
  .field label { display: block; font-size: 12px; text-transform: uppercase; letter-spacing: 1px; color: #888; margin-bottom: 6px; }
  .field input { border: 1px solid #ddd; padding: 12px; font-size: 14px; width: 100%; font-family: 'Lato', sans-serif; }
  .field input:focus { border-color: #c8a97e; outline: none; }

  /* BUTTON */
  .btn-submit { background-color: #5c3d2e; color: #fff; border: none; padding: 13px; font-size: 13px; text-transform: uppercase; letter-spacing: 1px; width: 100%; margin-top: 8px; cursor: pointer; font-family: 'Lato', sans-serif; }
  .btn-submit:hover { background-color: #c8a97e; }

  /* LINK */
  .form-link { font-size: 13px; color: #888; text-align: center; margin-top: 20px; }
  .form-link a { color: #5c3d2e; text-decoration: none; font-weight: 600; }
  .form-link a:hover { color: #c8a97e; }

  /* BANNERS */
  .error-banner { background-color: #fff5f5; color: #c0392b; padding: 12px 16px; border-left: 3px solid #c0392b; margin-bottom: 20px; font-size: 13px; }

  /* FOOTER */
  .footer-section { background-color: #5c3d2e; padding: 25px 0; text-align: center; margin-top: 40px; }
  .footer-text { font-size: 12px; color: #a08060; margin: 0; }
</style>
</head>
<body>

<nav class="top-nav">
  <a class="brand-name" href="${pageContext.request.contextPath}/home">MAYBELLINE</a>
</nav>

<div class="page-wrap">
  <div class="form-box">
    <p class="form-tag">✦ Join Us</p>
    <div class="form-title">Create Account</div>
    <p class="form-sub">Sign up for your Maybelline account</p>

    <% if (request.getAttribute("error") != null) { %>
      <div class="error-banner">${error}</div>
    <% } %>

    <form id="signupForm">
      <div class="field">
        <label>Username</label>
        <input type="text" id="username" name="username" required>
      </div>
      <div class="field">
        <label>Email</label>
        <input type="email" id="email" name="email" required>
      </div>
      <div class="field">
        <label>Password (min 6 characters)</label>
        <input type="password" id="password" name="password" required minlength="6">
      </div>
      <button type="submit" class="btn-submit">Create Account &rarr;</button>
    </form>

    <p class="form-link">Already have an account? <a href="${pageContext.request.contextPath}/login">Log In</a></p>
  </div>
</div>

<footer class="footer-section">
  <p class="footer-text">© 2026 Maybelline Beauty. All rights reserved.</p>
</footer>

<script>
  document.getElementById('signupForm').addEventListener('submit', function(e) {
    e.preventDefault();
    var errorBanner = document.querySelector('.error-banner');
    if (errorBanner) errorBanner.remove();

    var payload = {
      username: document.getElementById('username').value,
      password: document.getElementById('password').value,
      email: document.getElementById('email').value
    };

    fetch('${pageContext.request.contextPath}/api/auth/register', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(payload)
    })
    .then(function(res) { return res.json().then(function(data) { return { ok: res.ok, data: data }; }); })
    .then(function(result) {
      if (result.ok) {
        window.location.href = '${pageContext.request.contextPath}/login?registered=true';
      } else {
        var banner = document.createElement('div');
        banner.className = 'error-banner';
        banner.textContent = result.data.message;
        document.querySelector('.form-sub').insertAdjacentElement('afterend', banner);
      }
    })
    .catch(function() {
      var banner = document.createElement('div');
      banner.className = 'error-banner';
      banner.textContent = 'Registration failed. Please try again.';
      document.querySelector('.form-sub').insertAdjacentElement('afterend', banner);
    });
  });
</script>
</body>
</html>
