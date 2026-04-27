<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dashboard - Maybelline</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&family=Lato:wght@300;400&display=swap" rel="stylesheet">
<style>
  body { font-family: 'Lato', sans-serif; background-color: #fdf3e7; color: #333; }

  .top-nav { background-color: #fff; border-bottom: 2px solid #c8a97e; padding: 15px 0; }
  .brand-name { font-family: 'Playfair Display', serif; font-size: 28px; color: #5c3d2e; font-weight: 700; text-decoration: none; }
  .nav-user { font-size: 13px; color: #888; }
  .btn-logout { background-color: transparent; color: #5c3d2e; border: 1px solid #5c3d2e; padding: 7px 18px; font-size: 13px; text-decoration: none; }
  .btn-logout:hover { background-color: #5c3d2e; color: #fff; }

  .page-hero { background-color: #5c3d2e; padding: 45px 0; border-bottom: 3px solid #c8a97e; }
  .page-tag { font-size: 12px; color: #c8a97e; text-transform: uppercase; letter-spacing: 3px; margin-bottom: 10px; }
  .page-title { font-family: 'Playfair Display', serif; font-size: 38px; color: #fff; margin-bottom: 6px; }
  .page-sub { font-size: 14px; color: #c8a97e; }

  .main-content { padding: 50px 0; }

  .form-box { background-color: #fff; border: 1px solid #ecddd0; border-top: 3px solid #c8a97e; padding: 35px; }
  .box-title { font-family: 'Playfair Display', serif; font-size: 22px; color: #5c3d2e; margin-bottom: 20px; }
  .field { margin-bottom: 16px; }
  .field label { display: block; font-size: 12px; text-transform: uppercase; letter-spacing: 1px; color: #888; margin-bottom: 6px; }
  .field input { border: 1px solid #ddd; padding: 11px; font-size: 14px; width: 100%; font-family: 'Lato', sans-serif; }
  .field input:focus { border-color: #c8a97e; outline: none; }
  .btn-add { background-color: #5c3d2e; color: #fff; border: none; padding: 12px 30px; font-size: 13px; text-transform: uppercase; width: 100%; margin-top: 8px; cursor: pointer; }
  .btn-add:hover { background-color: #c8a97e; }

  .table-box { background-color: #fff; border: 1px solid #ecddd0; border-top: 3px solid #c8a97e; padding: 35px; }
  .product-table { width: 100%; border-collapse: collapse; margin-top: 10px; }
  .product-table th { background-color: #5c3d2e; color: #fff; padding: 12px 16px; font-size: 12px; text-transform: uppercase; letter-spacing: 1px; text-align: left; }
  .product-table td { padding: 12px 16px; font-size: 14px; border-bottom: 1px solid #f0e8e0; color: #555; }
  .product-table tr:last-child td { border-bottom: none; }
  .product-table tr:hover td { background-color: #fdf3e7; }
  .product-table img { width: 55px; height: 55px; object-fit: cover; border: 1px solid #ecddd0; }
  .empty-msg { text-align: center; padding: 30px; color: #bbb; font-size: 14px; }
  .success-banner { background-color: #f0faf0; color: #2e7d32; padding: 12px 16px; border-left: 3px solid #2e7d32; margin-bottom: 20px; font-size: 13px; }

  .footer-section { background-color: #5c3d2e; padding: 25px 0; text-align: center; margin-top: 40px; }
  .footer-text { font-size: 12px; color: #a08060; margin: 0; }
</style>
</head>
<body>

<nav class="top-nav navbar navbar-expand-lg">
<div class="container d-flex align-items-center justify-content-between">
  <a class="brand-name" href="${pageContext.request.contextPath}/home">MAYBELLINE</a>
  <div class="d-flex align-items-center gap-3">
    <span class="nav-user"><i class="bi bi-person-circle me-1"></i>Welcome, <strong>${username}</strong></span>
    <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
  </div>
</div>
</nav>

<section class="page-hero">
<div class="container">
  <p class="page-tag">✦ Admin Panel</p>
  <h1 class="page-title">Product Dashboard</h1>
  <p class="page-sub">Add products — they will appear live on the homepage</p>
</div>
</section>

<section class="main-content">
<div class="container">
  <div class="row g-4">

    <!-- ADD PRODUCT FORM -->
    <div class="col-md-4">
      <div class="form-box">
        <div class="box-title">Add New Product</div>

        <c:if test="${param.success != null}">
          <div class="success-banner"><i class="bi bi-check-circle me-2"></i>Product added successfully!</div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/dashboard/add">
          <div class="field">
            <label>Product Name</label>
            <input type="text" name="name" placeholder="e.g. Lipstick" required>
          </div>
          <div class="field">
            <label>Subtitle</label>
            <input type="text" name="subtitle" placeholder="e.g. Rich & Long-lasting" required>
          </div>
          <div class="field">
            <label>Price (NPR)</label>
            <input type="number" name="price" placeholder="e.g. 1200" step="0.01" min="0" required>
          </div>
          <div class="field">
            <label>Image URL</label>
            <input type="text" name="imageUrl" placeholder="https://..." required>
          </div>
          <div class="field">
            <label>Shop Now Link</label>
            <input type="text" name="link" placeholder="e.g. /lipstick">
          </div>
          <button type="submit" class="btn-add"><i class="bi bi-plus-circle me-2"></i>Add Product</button>
        </form>
      </div>
    </div>

    <!-- PRODUCT TABLE -->
    <div class="col-md-8">
      <div class="table-box">
        <div class="box-title">All Products <span style="font-size:14px; color:#bbb; font-family:'Lato',sans-serif;">(${products.size()} items)</span></div>

        <c:choose>
          <c:when test="${empty products}">
            <div class="empty-msg">
              <i class="bi bi-box-seam" style="font-size:36px; display:block; margin-bottom:10px;"></i>
              No products yet. Add your first product using the form.
            </div>
          </c:when>
          <c:otherwise>
            <table class="product-table">
              <thead>
                <tr>
                  <th>#</th>
                  <th>Image</th>
                  <th>Name</th>
                  <th>Subtitle</th>
                  <th>Price</th>
                  <th>Link</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="p" items="${products}" varStatus="s">
                  <tr>
                    <td>${s.count}</td>
                    <td><img src="${p.imageUrl}" alt="${p.name}"></td>
                    <td><strong>${p.name}</strong></td>
                    <td>${p.subtitle}</td>
                    <td>NPR ${p.price}</td>
                    <td>${p.link}</td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </c:otherwise>
        </c:choose>

      </div>
    </div>

  </div>
</div>
</section>

<footer class="footer-section">
<div class="container">
  <p class="footer-text">© 2026 Maybelline Beauty. All rights reserved.</p>
</div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
