<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Candle products | CandleStore</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">
<nav class="navbar navbar-dark bg-dark shadow-sm">
  <div class="container py-2 d-flex flex-wrap gap-3">
    <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/index.jsp">CandleStore</a>
    <div class="d-flex flex-wrap align-items-center gap-3">
      <a class="text-white text-decoration-none" href="${pageContext.request.contextPath}/products">Products</a>
      <a class="text-white text-decoration-none" href="${pageContext.request.contextPath}/product_create.jsp">Add product</a>
      <form action="${pageContext.request.contextPath}/logout" method="post" class="m-0">
        <button class="btn btn-outline-light btn-sm" type="submit">Logout</button>
      </form>
    </div>
  </div>
</nav>

<main class="container py-5 flex-grow-1">
  <header class="mb-4">
    <p class="text-primary fw-bold small text-uppercase">Store management</p>
    <h1 class="fw-bold">Candle products</h1>
    <p class="text-secondary">View the products in your store.</p>
  </header>

  <div class="card border-0 shadow-sm">
    <div class="card-body p-4">
      <h2 class="h5 mb-3">Product list</h2>
      <div class="table-responsive">
        <table class="table table-striped table-hover align-middle mb-0">
          <thead class="table-dark">
            <tr>
              <th>ID</th>
              <th>Name</th>
              <th>Description / scent</th>
              <th>Color</th>
              <th>Size</th>
              <th>Price</th>
              <th>Actions</th>
              <th>Image</th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="prod" items="${products}">
              <tr>
                <td><c:out value="${prod.ID}"/></td>
                <td><c:out value="${prod.name}"/></td>
                <td><c:out value="${prod.description}"/></td>
                <td><c:out value="${prod.color}"/></td>
                <td><c:out value="${prod.size}"/></td>
                <td><c:out value="${prod.price}"/></td>
                <td class="text-nowrap">
                  <a class="btn btn-sm btn-outline-primary"
                     href="${pageContext.request.contextPath}/products?action=update&id=${prod.ID}">
                    Update
                  </a>
                  <a class="btn btn-sm btn-outline-danger"
                     href="${pageContext.request.contextPath}/products?action=delete&id=${prod.ID}">
                    Delete
                  </a>
                </td>
                <td>
                  <c:if test="${not empty prod.image}">
                    <img src="${pageContext.request.contextPath}/${prod.image}"
                         alt="Candle product image"
                         style="max-width: 100px; max-height: 80px; object-fit: cover;">
                  </c:if>
                </td>
              </tr>
            </c:forEach>
            <c:if test="${empty products}">
              <tr>
                <td colspan="8" class="text-center text-secondary py-4">No products yet.</td>
              </tr>
            </c:if>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</main>

<footer class="border-top bg-white py-3 text-center text-secondary small">
  CandleStore &middot; Java Web Application
</footer>
</body>
</html>