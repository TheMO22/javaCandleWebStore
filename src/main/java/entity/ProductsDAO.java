package entity;

import core.DB;
import java.sql.*;
import java.util.*;

public class ProductsDAO implements DAO<Products> {

    private Products read(ResultSet rs) throws SQLException {
        return new Products(
                rs.getInt("Product_ID"),
                rs.getString("Product_Name"),
                rs.getString("Product_Description"),
                rs.getString("Product_Color"),
                rs.getDouble("Product_Size"),
                rs.getDouble("Product_Price"),
                rs.getString("Product_Image")
        );
    }

    public Optional<Products> get(int id) {
        String sql = "SELECT * FROM Product WHERE Product_ID = ?";

        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setInt(1, id);

            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? Optional.of(read(rs)) : Optional.empty();
            }
        } catch (SQLException e) {
            throw new IllegalStateException("Database read failed", e);
        }
    }

    public List<Products> getAll() {
        List<Products> result = new ArrayList<>();
        String sql = "SELECT * FROM Product ORDER BY Product_ID";

        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                result.add(read(rs));
            }
            return result;
        } catch (SQLException e) {
            throw new IllegalStateException("Database read failed", e);
        }
    }

    public void insert(Products value) {
        String sql = "INSERT INTO Product " +
                "(Product_Name, Product_Description, Product_Color, Product_Size, Product_Price, Product_Image) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setString(1, value.getName());
            stmt.setString(2, value.getDescription());
            stmt.setString(3, value.getColor());
            stmt.setDouble(4, value.getSize());
            stmt.setDouble(5, value.getPrice());
            stmt.setString(6, value.getImage());
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Database insert failed", e);
        }
    }

    public void update(Products value) {
        String sql = "UPDATE Product SET Product_Name=?, Product_Description=?, " +
                "Product_Color=?, Product_Size=?, Product_Price=?, Product_Image=? " +
                "WHERE Product_ID=?";

        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setString(1, value.getName());
            stmt.setString(2, value.getDescription());
            stmt.setString(3, value.getColor());
            stmt.setDouble(4, value.getSize());
            stmt.setDouble(5, value.getPrice());
            stmt.setString(6, value.getImage());
            stmt.setInt(7, value.getID());
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Database update failed", e);
        }
    }

    public void delete(Products value) {
        String sql = "DELETE FROM Product WHERE Product_ID = ?";

        try (Connection c = DB.getInstance().connect();
             PreparedStatement stmt = c.prepareStatement(sql)) {
            stmt.setInt(1, value.getID());
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new IllegalStateException("Database delete failed", e);
        }
    }

    public List<String> getColumnNames() {
        return Arrays.asList(
                "Product_ID", "Product_Name", "Product_Description",
                "Product_Color", "Product_Size", "Product_Price", "Product_Image"
        );
    }
}