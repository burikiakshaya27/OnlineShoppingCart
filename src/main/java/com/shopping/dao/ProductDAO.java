package com.shopping.dao;

import com.shopping.model.Product;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductDAO {
    public List<Product> getAllProducts() {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT product_id, product_name, price, description, image FROM products";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                products.add(new Product(
                    rs.getInt("product_id"),
                    rs.getString("product_name"),
                    rs.getDouble("price"),
                    rs.getString("description"),
                    rs.getString("image")
                ));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Unable to load products. Check MySQL setup and connection.", e);
        }
        return products;
    }
}
