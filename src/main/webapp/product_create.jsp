<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Add a candle | CandleStore</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">

<nav class="navbar navbar-dark bg-dark shadow-sm">
  <div class="container py-2 d-flex flex-wrap gap-3">
    <a class="navbar-brand fw-bold"
       href="${pageContext.request.contextPath}/index.jsp">CandleStore</a>
    <div class="d-flex align-items-center gap-3">
      <a class="text-white text-decoration-none"
         href="${pageContext.request.contextPath}/products">Products</a>
      <form action="${pageContext.request.contextPath}/logout"
            method="post" class="m-0">
        <button class="btn btn-outline-light btn-sm" type="submit">Logout</button>
      </form>
    </div>
  </div>
</nav>

<main class="container py-5 flex-grow-1">
  <header class="mb-4">
    <p class="text-primary fw-bold small text-uppercase">Store management</p>
    <h1 class="fw-bold">Add a candle</h1>
    <p class="text-secondary">
      Enter the candle’s details below. Include its scent in the description.
    </p>
  </header>

  <div class="card border-0 shadow-sm">
    <div class="card-body p-4">
      <form action="${pageContext.request.contextPath}/products"
            method="post" class="row g-3">

        <div class="col-md-6">
          <label class="form-label" for="name">Product name</label>
          <input class="form-control" id="name" name="name"
                 type="text" required maxlength="20">
        </div>

        <div class="col-md-6">
          <label class="form-label" for="description">Description / scent</label>
          <input class="form-control" id="description" name="description"
                 type="text" required maxlength="50">
        </div>

        <div class="col-md-6">
          <label class="form-label" for="color">Color</label>
          <input class="form-control" id="color" name="color"
                 type="text" required maxlength="50">
        </div>

        <div class="col-md-6">
          <label class="form-label" for="size">Size (oz)</label>
          <input class="form-control" id="size" name="size"
                 type="number" required min="0.01" max="99999999" step="0.01">
        </div>

        <div class="col-md-6">
          <label class="form-label" for="price">Price ($)</label>
          <input class="form-control" id="price" name="price"
                 type="number" required min="0" max="99999999" step="0.01">
        </div>

        <div class="col-md-6">
          <label class="form-label" for="image">Image filename</label>
          <input class="form-control" id="image" name="image"
                 type="text" maxlength="500" placeholder="Wood.jpeg">
          <div class="form-text">
            Enter the image filename from src/main/webapp.
          </div>
        </div>

        <div class="col-12 d-flex gap-2">
          <button class="btn btn-primary" type="submit">Save Candle</button>
          <a class="btn btn-outline-secondary"
             href="${pageContext.request.contextPath}/products">Cancel</a>
        </div>
      </form>
    </div>
  </div>
</main>

<footer class="border-top bg-white py-3 text-center text-secondary small">
  CandleStore &middot; Java Web Application
</footer>

</body>
</html>