<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Shop candles | CandleStore</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">

<nav class="navbar navbar-dark bg-dark shadow-sm">
  <div class="container py-2 d-flex flex-wrap align-items-center gap-3">
    <a class="navbar-brand fw-bold"
       href="${pageContext.request.contextPath}/index.jsp">CandleStore</a>

    <div class="d-flex flex-wrap align-items-center gap-3 ms-auto">
      <a class="text-white text-decoration-none"
         href="${pageContext.request.contextPath}/shop">Shop candles</a>
      <a class="btn btn-primary btn-sm"
         href="${pageContext.request.contextPath}/shop?action=checkout">
        Checkout (<c:out value="${cartCount}"/>)
      </a>
      <form action="${pageContext.request.contextPath}/logout"
            method="post" class="m-0">
        <button class="btn btn-outline-light btn-sm" type="submit">Logout</button>
      </form>
    </div>
  </div>
</nav>

<main class="container py-5 flex-grow-1">
  <header class="mb-4">
    <p class="text-primary fw-bold small text-uppercase">CandleStore</p>
    <h1 class="fw-bold">Shop candles</h1>
    <p class="text-secondary">Choose candles and quantities, then check out to see your total.</p>
  </header>

  <c:if test="${empty products}">
    <div class="alert alert-info">No candles are available yet.</div>
  </c:if>

  <div class="row g-4">
    <c:forEach var="prod" items="${products}">
      <div class="col-md-6 col-lg-4">
        <div class="card h-100 border-0 shadow-sm overflow-hidden">

          <c:choose>
            <c:when test="${not empty prod.image}">
              <img src="${pageContext.request.contextPath}/${prod.image}"
                   class="card-img-top" alt="Candle"
                   style="height: 260px; object-fit: cover;">
            </c:when>
            <c:otherwise>
              <div class="bg-white text-secondary d-flex align-items-center justify-content-center"
                   style="height: 260px;">
                No image added
              </div>
            </c:otherwise>
          </c:choose>

          <div class="card-body d-flex flex-column">
            <h2 class="h4"><c:out value="${prod.name}"/></h2>
            <p class="text-secondary"><c:out value="${prod.description}"/></p>
            <p class="mb-1">Color: <c:out value="${prod.color}"/></p>
            <p class="mb-2">Size: <c:out value="${prod.size}"/> oz</p>
            <p class="fs-4 fw-bold">$<c:out value="${prod.price}"/></p>

            <form action="${pageContext.request.contextPath}/shop"
                  method="post" class="mt-auto">
              <input type="hidden" name="action" value="add">
              <input type="hidden" name="productId" value="${prod.ID}">

              <label class="form-label" for="quantity-${prod.ID}">Quantity</label>
              <input class="form-control mb-3"
                     id="quantity-${prod.ID}"
                     name="quantity"
                     type="number"
                     min="1"
                     max="100"
                     value="1"
                     required>

              <button class="btn btn-primary w-100" type="submit">
                Add to order
              </button>
            </form>
          </div>
        </div>
      </div>
    </c:forEach>
  </div>
</main>

<footer class="border-top bg-white py-3 text-center text-secondary small">
  CandleStore &middot; Java Web Application
</footer>

</body>
</html>