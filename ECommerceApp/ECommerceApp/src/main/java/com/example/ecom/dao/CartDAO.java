package com.example.ecom.dao;

import com.example.ecom.models.CartItem;
import com.example.ecom.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    // Add product to cart
    public boolean addItem(CartItem item) throws SQLException {
        String sql = "INSERT INTO cart_items (user_id, product_id, quantity, price) VALUES (?,?,?,?)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, item.getUserId());
            ps.setInt(2, item.getProductId());
            ps.setInt(3, item.getQuantity());
            ps.setBigDecimal(4, item.getPrice());
            return ps.executeUpdate() > 0;
        }
    }

    // Get all items in cart for user
    public List<CartItem> listByUser(int userId) throws SQLException {
        List<CartItem> list = new ArrayList<>();
        String sql = "SELECT id, user_id, product_id, quantity, price FROM cart_items WHERE user_id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CartItem ci = new CartItem();
                    ci.setId(rs.getInt("id"));
                    ci.setUserId(rs.getInt("user_id"));
                    ci.setProductId(rs.getInt("product_id"));
                    ci.setQuantity(rs.getInt("quantity"));
                    ci.setPrice(rs.getBigDecimal("price"));
                    list.add(ci);
                }
            }
        }
        return list;
    }

    // Update item quantity
    public boolean updateQuantity(int id, int quantity) throws SQLException {
        String sql = "UPDATE cart_items SET quantity=? WHERE id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, quantity);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }

    // Remove item
    public boolean removeItem(int id) throws SQLException {
        String sql = "DELETE FROM cart_items WHERE id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    // Clear cart for user
    public boolean clearCart(int userId) throws SQLException {
        String sql = "DELETE FROM cart_items WHERE user_id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        }
    }
}