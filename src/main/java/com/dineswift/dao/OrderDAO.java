package com.dineswift.dao;

import com.dineswift.model.CartItem;
import com.dineswift.model.Order;
import com.dineswift.util.DBConnection;

import java.sql.*;
import java.util.List;

public class OrderDAO {

    //  Save order with items
    public int saveOrder(int restaurantId, int userId, List<CartItem> cart,
                         String address, String paymentMode, double total) {
        int orderId = 0;

        String insertOrderSQL = "INSERT INTO orders (restaurantId, userId, orderDate, totalAmount, status, paymentMode, address) "
                + "VALUES (?, ?, NOW(), ?, 'PENDING', ?, ?)";
        String insertItemSQL = "INSERT INTO order_items (orderId, menuId, quantity, totalAmount) VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement psOrder = con.prepareStatement(insertOrderSQL, Statement.RETURN_GENERATED_KEYS);
             PreparedStatement psItem = con.prepareStatement(insertItemSQL)) {

            con.setAutoCommit(false);

            // Insert order
            psOrder.setInt(1, restaurantId);
            psOrder.setInt(2, userId);
            psOrder.setDouble(3, total);
            psOrder.setString(4, paymentMode);
            psOrder.setString(5, address);

            int rows = psOrder.executeUpdate();
            if (rows == 0) {
                con.rollback();
                return 0;
            }

            try (ResultSet rs = psOrder.getGeneratedKeys()) {
                if (rs.next()) {
                    orderId = rs.getInt(1);
                }
            }

            // Insert order items
            for (CartItem item : cart) {
                psItem.setInt(1, orderId);
                psItem.setInt(2, item.getMenuId());
                psItem.setInt(3, item.getQuantity());
                psItem.setDouble(4, item.getPrice() * item.getQuantity());
                psItem.addBatch();
            }

            psItem.executeBatch();
            con.commit();

        } catch (Exception e) {
            e.printStackTrace();
            orderId = 0;
        }
        return orderId;
    }

    //  Get order by ID
    public Order getOrderById(int orderId) {
        Order order = null;
        String sql = "SELECT * FROM orders WHERE orderId = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                order = new Order();
                order.setId(rs.getInt("orderId"));
                order.setRestaurantId(rs.getInt("restaurantId"));
                order.setUserId(rs.getInt("userId"));
                order.setTotalAmount(rs.getDouble("totalAmount"));
                order.setPaymentMode(rs.getString("paymentMode"));
                order.setStatus(rs.getString("status"));
                order.setCreatedAt(rs.getTimestamp("orderDate"));
                order.setDeliveryAddress(rs.getString("address"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return order;
    }
}
