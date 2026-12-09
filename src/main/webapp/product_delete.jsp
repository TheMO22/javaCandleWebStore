<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Delete candle | CandleStore</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">

<nav class="navbar navbar-dark bg-dark shadow-sm">
  <div class="container py-2 d-flex justify-content-between">
    <a class="navbar-brand fw-bold"
       href="${pageContext.request.contextPath}/index.jsp">CandleStore</a>
    <a class="text-white text-decoration-none"
       href="${pageContext.request.contextPath}/products">Products</a>
  </div>
</nav>

<main class="container py-5 flex-grow-1">
  <header class="mb-4">
    <p class="text-danger fw-bold small text-uppercase">Store management</p>
    <h1 class="fw-bold">Delete candle</h1>
  </header>

  <div class="card border-0 shadow-sm">
    <div class="card-body p-4">
      <p>Are you sure you want to delete this candle?</p>

      <dl class="row">
        <dt class="col-sm-3">Name</dt>
        <dd class="col-sm-9"><c:out value="${product.name}"/></dd>

        <dt class="col-sm-3">Description / scent</dt>
        <dd class="col-sm-9"><c:out value="${product.description}"/></dd>

        <dt class="col-sm-3">Color</dt>
        <dd class="col-sm-9"><c:out value="${product.color}"/></dd>

        <dt class="col-sm-3">Size</dt>
        <dd class="col-sm-9"><c:out value="${product.size}"/> oz</dd>

        <dt class="col-sm-3">Price</dt>
        <dd class="col-sm-9">$<c:out value="${product.price}"/></dd>
      </dl>

      <form action="${pageContext.request.contextPath}/products" method="post">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="id" value="${product.ID}">

        <button class="btn btn-danger" type="submit">Confirm delete</button>
        <a class="btn btn-outline-secondary"
           href="${pageContext.request.contextPath}/products">Cancel</a>
      </form>
    </div>
  </div>
</main>

<footer class="border-top bg-white py-3 text-center text-secondary small">
  CandleStore &middot; Java Web Application
</footer>

</body>
</html>