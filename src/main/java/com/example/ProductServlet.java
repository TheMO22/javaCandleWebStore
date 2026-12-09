package com.example;

import entity.Products;
import entity.ProductsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {
    private final ProductsDAO dao = new ProductsDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("update".equals(action) || "delete".equals(action)) {
            int id = parseId(req.getParameter("id"));
            Products product = dao.get(id).orElse(null);

            if (product == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Products not found");
                return;
            }

            req.setAttribute("product", product);
            String page = "update".equals(action)
                    ? "/product_update.jsp"
                    : "/product_delete.jsp";
            req.getRequestDispatcher(page).forward(req, resp);
            return;
        }

        req.setAttribute("products", dao.getAll());
        req.getRequestDispatcher("/product_read.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        String action = req.getParameter("action");

        // The create form can omit action; treat that POST as a create.
        if (action == null || action.isBlank()) {
            action = "create";
        }

        try {
            switch (action) {
                case "create" -> dao.insert(readProduct(req, 0));
                case "update" -> {
                    int id = parseId(req.getParameter("id"));
                    dao.update(readProduct(req, id));
                }
                case "delete" -> {
                    int id = parseId(req.getParameter("id"));
                    dao.delete(new Products(id, "", "", "", 0, 0));
                }
                default -> {
                    resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown action");
                    return;
                }
            }
        } catch (IllegalArgumentException e) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, e.getMessage());
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/products");
    }

    private Products readProduct(HttpServletRequest req, int id) {
        String name = req.getParameter("name");
        String description = req.getParameter("description");
        String color = req.getParameter("color");
        String image = req.getParameter("image");

        if (image != null && image.isBlank()) {
            image = null;
        }

        if (name == null || name.isBlank() || name.length() > 20
                || description == null || description.isBlank()
                || description.length() > 50
                || color == null || color.isBlank() || color.length() > 50
                || (image != null && image.length() > 500)) {
            throw new IllegalArgumentException("Enter valid product details and image path.");
        }

        try {
            double size = Double.parseDouble(req.getParameter("size"));
            double price = Double.parseDouble(req.getParameter("price"));

            if (!Double.isFinite(size) || !Double.isFinite(price)
                    || size <= 0 || price < 0
                    || size > 99999999 || price > 99999999) {
                throw new IllegalArgumentException("Enter a valid size and price.");
            }

            return new Products(id, name, description, color, size, price, image);
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("Size and price must be numbers.");
        }
    }
    private int parseId(String value) {
        try {
            int id = Integer.parseInt(value);
            if (id <= 0) throw new NumberFormatException();
            return id;
        } catch (NumberFormatException e) {
            throw new IllegalArgumentException("Invalid product ID.");
        }
    }
}