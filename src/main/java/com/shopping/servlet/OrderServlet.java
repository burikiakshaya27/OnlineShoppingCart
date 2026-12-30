package com.shopping.servlet;

import com.shopping.dao.DBConnection;
import com.shopping.dao.ProductDAO;
import com.shopping.model.Product;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.*;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/placeOrder")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("customerName");
        String email = request.getParameter("customerEmail");
        String address = request.getParameter("customerAddress");

        if (name == null || name.trim().isEmpty()
                || email == null || !email.contains("@")
                || address == null || address.trim().isEmpty()) {

            response.sendError(400, "Please enter valid customer details.");
            return;
        }

        HttpSession session = request.getSession();

        Map<Integer, Integer> cart =
            (Map<Integer, Integer>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/products");
            return;
        }

        List<Product> products = new ProductDAO().getAllProducts();

        double total = 0;

        for (Product p : products) {
            Integer qty = cart.get(p.getId());

            if (qty != null) {
                total += p.getPrice() * qty;
            }
        }

        if (total <= 0) {
            response.sendError(400, "Invalid cart.");
            return;
        }

        String orderSQL =
            "INSERT INTO orders " +
            "(user_id, customer_name, customer_email, " +
            "customer_address, total_amount) " +
            "VALUES (NULL, ?, ?, ?, ?)";

        String detailSQL =
            "INSERT INTO order_details " +
            "(order_id, product_id, quantity, price) " +
            "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {
                int orderId;

                try (PreparedStatement ps =
                     con.prepareStatement(
                         orderSQL,
                         Statement.RETURN_GENERATED_KEYS)) {

                    ps.setString(1, name.trim());
                    ps.setString(2, email.trim());
                    ps.setString(3, address.trim());
                    ps.setDouble(4, total);

                    ps.executeUpdate();

                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        if (!rs.next()) {
                            throw new SQLException("Order ID not generated.");
                        }
                        orderId = rs.getInt(1);
                    }
                }

                try (PreparedStatement ps =
                     con.prepareStatement(detailSQL)) {

                    for (Product p : products) {

                        Integer qty = cart.get(p.getId());

                        if (qty != null && qty > 0) {
                            ps.setInt(1, orderId);
                            ps.setInt(2, p.getId());
                            ps.setInt(3, qty);
                            ps.setDouble(4, p.getPrice());

                            ps.addBatch();
                        }
                    }

                    ps.executeBatch();
                }

                con.commit();

                session.removeAttribute("cart");

                session.setAttribute("orderId", orderId);
                session.setAttribute("orderTotal", total);
                session.setAttribute("customerName", name.trim());
                session.setAttribute("customerEmail", email.trim());
                session.setAttribute("customerAddress", address.trim());

                response.sendRedirect(
                    request.getContextPath() + "/receipt.jsp");

            } catch (Exception e) {

                con.rollback();
                throw e;
            }

        } catch (Exception e) {

            throw new ServletException(
                "Unable to place order. Please try again.", e);
        }
    }
}
