package com.icekacang.dao;

import com.icekacang.model.Cart;
import com.icekacang.model.CartItem;
import com.icekacang.model.Order;
import com.icekacang.model.OrderItem;
import com.icekacang.model.Topping;
import com.icekacang.model.User;
import com.icekacang.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    public int createOrder(User user, Cart cart, String shippingAddress) {
        String insertOrderSQL = "INSERT INTO ORDERS (user_id, total_amount, shipping_address) VALUES (?, ?, ?)";
        String insertOrderItemSQL = "INSERT INTO ORDER_ITEMS (order_id, product_id, quantity, subtotal) VALUES (?, ?, ?, ?)";
        String insertOrderToppingSQL = "INSERT INTO ORDER_TOPPINGS (order_item_id, topping_id) VALUES (?, ?)";

        Connection conn = null;
        PreparedStatement pstmtOrder = null;
        PreparedStatement pstmtItem = null;
        PreparedStatement pstmtTopping = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Start transaction

            // 1. Insert Order
            pstmtOrder = conn.prepareStatement(insertOrderSQL, Statement.RETURN_GENERATED_KEYS);
            pstmtOrder.setInt(1, user.getId());
            pstmtOrder.setBigDecimal(2, cart.getTotalAmount());
            pstmtOrder.setString(3, shippingAddress);
            pstmtOrder.executeUpdate();

            rs = pstmtOrder.getGeneratedKeys();
            int orderId = -1;
            if (rs.next()) {
                orderId = rs.getInt(1);
            } else {
                throw new SQLException("Creating order failed, no ID obtained.");
            }

            // 2. Insert Order Items
            pstmtItem = conn.prepareStatement(insertOrderItemSQL, Statement.RETURN_GENERATED_KEYS);
            pstmtTopping = conn.prepareStatement(insertOrderToppingSQL);

            for (CartItem item : cart.getItems()) {
                pstmtItem.setInt(1, orderId);
                pstmtItem.setInt(2, item.getProduct().getId());
                pstmtItem.setInt(3, item.getQuantity());
                pstmtItem.setBigDecimal(4, item.getSubtotal());
                pstmtItem.executeUpdate();

                rs = pstmtItem.getGeneratedKeys();
                int orderItemId = -1;
                if (rs.next()) {
                    orderItemId = rs.getInt(1);
                }

                // 3. Insert Order Toppings
                if (item.getToppings() != null && !item.getToppings().isEmpty()) {
                    for (Topping t : item.getToppings()) {
                        pstmtTopping.setInt(1, orderItemId);
                        pstmtTopping.setInt(2, t.getId());
                        pstmtTopping.addBatch();
                    }
                    pstmtTopping.executeBatch();
                }
            }

            conn.commit(); // Commit transaction
            return orderId;

        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return -1;
        } finally {
            try {
                if (rs != null)
                    rs.close();
                if (pstmtOrder != null)
                    pstmtOrder.close();
                if (pstmtItem != null)
                    pstmtItem.close();
                if (pstmtTopping != null)
                    pstmtTopping.close();
                if (conn != null)
                    conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.username FROM ORDERS o JOIN USERS u ON o.user_id = u.id ORDER BY o.order_date DESC";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql);
                ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {
                Order order = new Order(
                        rs.getInt("id"),
                        rs.getInt("user_id"),
                        rs.getBigDecimal("total_amount"),
                        rs.getString("status"),
                        rs.getString("payment_status"),
                        rs.getTimestamp("order_date"),
                        rs.getString("shipping_address"));
                order.setUsername(rs.getString("username"));
                orders.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.username FROM ORDERS o JOIN USERS u ON o.user_id = u.id WHERE o.user_id = ? ORDER BY o.order_date DESC";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order(
                            rs.getInt("id"),
                            rs.getInt("user_id"),
                            rs.getBigDecimal("total_amount"),
                            rs.getString("status"),
                            rs.getString("payment_status"),
                            rs.getTimestamp("order_date"),
                            rs.getString("shipping_address"));
                    order.setUsername(rs.getString("username"));
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    public Order getOrderById(int orderId) {
        String sql = "SELECT o.*, u.username FROM ORDERS o JOIN USERS u ON o.user_id = u.id WHERE o.id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, orderId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Order order = new Order(
                            rs.getInt("id"),
                            rs.getInt("user_id"),
                            rs.getBigDecimal("total_amount"),
                            rs.getString("status"),
                            rs.getString("payment_status"),
                            rs.getTimestamp("order_date"),
                            rs.getString("shipping_address"));
                    order.setUsername(rs.getString("username"));
                    return order;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateOrderStatus(int orderId, String status) {
        String updateOrderSQL = "UPDATE ORDERS SET status = ? WHERE id = ?";
        String insertTrackingSQL = "INSERT INTO ORDER_TRACKING (order_id, status) VALUES (?, ?)";

        Connection conn = null;
        PreparedStatement pstmtOrder = null;
        PreparedStatement pstmtTracking = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            pstmtOrder = conn.prepareStatement(updateOrderSQL);
            pstmtOrder.setString(1, status);
            pstmtOrder.setInt(2, orderId);
            int rows = pstmtOrder.executeUpdate();

            if (rows > 0) {
                pstmtTracking = conn.prepareStatement(insertTrackingSQL);
                pstmtTracking.setInt(1, orderId);
                pstmtTracking.setString(2, status);
                pstmtTracking.executeUpdate();
                conn.commit();
                return true;
            } else {
                conn.rollback();
                return false;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return false;
        } finally {
            try {
                if (pstmtOrder != null)
                    pstmtOrder.close();
                if (pstmtTracking != null)
                    pstmtTracking.close();
                if (conn != null)
                    conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public boolean updatePaymentStatus(int orderId, String status) {
        String sql = "UPDATE ORDERS SET payment_status = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, status);
            pstmt.setInt(2, orderId);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
