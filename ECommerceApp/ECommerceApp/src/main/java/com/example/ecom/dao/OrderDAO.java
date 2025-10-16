package com.example.ecom.dao;

import com.example.ecom.models.Order;
import com.example.ecom.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    // Insert new order
    public int createOrder(Order order) throws SQLException {
        String sql = "INSERT INTO orders (user_id, order_date, total_amount, status) VALUES (?,?,?,?)";
        try (Connection c = DBUtil.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, order.getUserId());
            ps.setTimestamp(2, Timestamp.valueOf(order.getOrderDate()));
            ps.setDouble(3, order.getTotalAmount());
            ps.setString(4, order.getStatus());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1); // return order id
                }
            }
        }
        return -1;
    }

    // Find order by ID
    public Order findById(int id) throws SQLException {
        String sql = "SELECT id, user_id, order_date, total_amount, status FROM orders WHERE id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setOrderDate(rs.getTimestamp("order_date").toLocalDateTime());
                    o.setTotalAmount(rs.getDouble("total_amount"));
                    o.setStatus(rs.getString("status"));
                    return o;
                }
            }
        }
        return null;
    }

    // List orders for a user
    public List<Order> listByUser(int userId) throws SQLException {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT id, user_id, order_date, total_amount, status FROM orders WHERE user_id=? ORDER BY order_date DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setOrderDate(rs.getTimestamp("order_date").toLocalDateTime());
                    o.setTotalAmount(rs.getDouble("total_amount"));
                    o.setStatus(rs.getString("status"));
                    list.add(o);
                }
            }
        }
        return list;
    }

    // Update order status
    public boolean updateStatus(int id, String status) throws SQLException {
        String sql = "UPDATE orders SET status=? WHERE id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        }
    }
}
