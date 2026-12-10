<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Checkout | CandleStore</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">
</head>
<body class="bg-body-tertiary d-flex flex-column min-vh-100">

<nav class="navbar navbar-dark bg-dark shadow-sm">
  <div class="container py-2 d-flex justify-content-between">
    <a class="navbar-brand fw-bold"
       href="${pageContext.request.contextPath}/index.jsp">CandleStore</a>
    <a class="text-white text-decoration-none"
       href="${pageContext.request.contextPath}/shop">Continue shopping</a>
  </div>
</nav>

<main class="container py-5 flex-grow-1">
  <header class="mb-4">
    <p class="text-primary fw-bold small text-uppercase">Checkout</p>
    <h1 class="fw-bold">Your order</h1>
  </header>

  <c:choose>
    <c:when test="${empty cartLines}">
      <div class="alert alert-info">Your order is empty.</div>
      <a class="btn btn-primary"
         href="${pageContext.request.contextPath}/shop">Shop candles</a>
    </c:when>

    <c:otherwise>
      <div class="card border-0 shadow-sm">
        <div class="card-body p-4">
          <div class="table-responsive">
            <table class="table align-middle">
              <thead class="table-dark">
                <tr>
                  <th>Candle</th>
                  <th>Price</th>
                  <th>Quantity</th>
                  <th>Line total</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="line" items="${cartLines}">
                  <tr>
                    <td>
                      <c:if test="${not empty line.product.image}">
                        <img src="${pageContext.request.contextPath}/${line.product.image}"
                             alt="Candle" class="me-2 rounded"
                             style="width: 60px; height: 60px; object-fit: cover;">
                      </c:if>
                      <c:out value="${line.product.name}"/>
                    </td>
                    <td>$<c:out value="${line.product.price}"/></td>
                    <td><c:out value="${line.quantity}"/></td>
                    <td>$<c:out value="${line.lineTotal}"/></td>
                    <td>
                      <form action="${pageContext.request.contextPath}/shop"
                            method="post" class="m-0">
                        <input type="hidden" name="action" value="remove">
                        <input type="hidden" name="productId"
                               value="<c:out value='${line.product.ID}'/>">
                        <button class="btn btn-sm btn-outline-danger" type="submit">
                          Remove
                        </button>
                      </form>
                    </td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>

          <p class="text-secondary text-end mb-3">
            Orders of 10 or more candles receive 10% off.
          </p>

          <div class="ms-auto" style="max-width: 360px;">
            <div class="d-flex justify-content-between mb-2">
              <span>Subtotal</span>
              <span>$<c:out value="${cartSubtotal}"/></span>
            </div>
            <div class="d-flex justify-content-between mb-2 text-success">
              <span>Discount</span>
              <span>−$<c:out value="${discountAmount}"/></span>
            </div>
            <hr>
            <div class="d-flex justify-content-between mb-4">
              <strong class="fs-5">Total</strong>
              <strong class="fs-5">$<c:out value="${cartTotal}"/></strong>
            </div>
          </div>

          <a class="btn btn-outline-secondary"
             href="${pageContext.request.contextPath}/shop">Continue shopping</a>
        </div>
      </div>
    </c:otherwise>
  </c:choose>
</main>

<footer class="border-top bg-white py-3 text-center text-secondary small">
  CandleStore &middot; Java Web Application
</footer>

</body>
</html>