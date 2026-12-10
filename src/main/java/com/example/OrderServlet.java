package com.example;

import entity.Products;
import entity.ProductsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/shop")
public class OrderServlet extends HttpServlet {
    private final ProductsDAO productDAO = new ProductsDAO();
    private static final String CART_KEY = "candleCart";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Map<Integer, Integer> cart = getCart(session);
        int cartCount = cart.values().stream().mapToInt(Integer::intValue).sum();

        if ("checkout".equals(request.getParameter("action"))) {
            List<CartLine> lines = new ArrayList<>();
            BigDecimal subtotal = BigDecimal.ZERO;

            for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
                Products product = productDAO.get(entry.getKey()).orElse(null);

                if (product != null) {
                    int quantity = entry.getValue();
                    BigDecimal lineTotal = BigDecimal.valueOf(product.getPrice())
                            .multiply(BigDecimal.valueOf(quantity))
                            .setScale(2, RoundingMode.HALF_UP);

                    lines.add(new CartLine(product, quantity, lineTotal));
                    subtotal = subtotal.add(lineTotal);
                }
            }

            subtotal = subtotal.setScale(2, RoundingMode.HALF_UP);

            BigDecimal discount = BigDecimal.ZERO.setScale(2);
            int discountPercent = 0;

            if (cartCount >= 10) {
                discount = subtotal
                        .multiply(new BigDecimal("0.10"))
                        .setScale(2, RoundingMode.HALF_UP);
                discountPercent = 10;
            }

            BigDecimal finalTotal = subtotal.subtract(discount)
                    .setScale(2, RoundingMode.HALF_UP);

            request.setAttribute("cartLines", lines);
            request.setAttribute("cartSubtotal", subtotal);
            request.setAttribute("discountAmount", discount);
            request.setAttribute("discountPercent", discountPercent);
            request.setAttribute("cartTotal", finalTotal);
            request.getRequestDispatcher("/order.jsp").forward(request, response);
            return;
        }

        request.setAttribute("products", productDAO.getAll());
        request.setAttribute("cartCount", cartCount);
        request.getRequestDispatcher("/candle.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession();
        Map<Integer, Integer> cart = getCart(session);
        String action = request.getParameter("action");

        try {
            int productId = positiveInt(request.getParameter("productId"));

            if ("add".equals(action)) {
                int quantity = positiveInt(request.getParameter("quantity"));

                if (quantity > 100) {
                    throw new IllegalArgumentException("Maximum quantity is 100.");
                }

                if (productDAO.get(productId).isEmpty()) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Candle not found");
                    return;
                }

                cart.merge(productId, quantity, Integer::sum);
            } else if ("remove".equals(action)) {
                cart.remove(productId);
            } else {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Unknown cart action"
                );
                return;
            }
        } catch (IllegalArgumentException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());
            return;
        }

        response.sendRedirect(request.getContextPath() + "/shop");
    }

    @SuppressWarnings("unchecked")
    private Map<Integer, Integer> getCart(HttpSession session) {
        Map<Integer, Integer> cart =
                (Map<Integer, Integer>) session.getAttribute(CART_KEY);

        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute(CART_KEY, cart);
        }

        return cart;
    }

    private int positiveInt(String value) {
        try {
            int number = Integer.parseInt(value);

            if (number <= 0) {
                throw new NumberFormatException();
            }

            return number;
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("Enter a valid positive number.");
        }
    }

    public static class CartLine {
        private final Products product;
        private final int quantity;
        private final BigDecimal lineTotal;

        public CartLine(Products product, int quantity, BigDecimal lineTotal) {
            this.product = product;
            this.quantity = quantity;
            this.lineTotal = lineTotal;
        }

        public Products getProduct() {
            return product;
        }

        public int getQuantity() {
            return quantity;
        }

        public BigDecimal getLineTotal() {
            return lineTotal;
        }
    }
}