package com.icekacang.dao;

import com.icekacang.model.OrderTracking;
import com.icekacang.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class OrderTrackingDAO {

    public void addTrackingStatus(int orderId, String status) {
        String sql = "INSERT INTO ORDER_TRACKING (order_id, status) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, orderId);
            pstmt.setString(2, status);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<OrderTracking> getTrackingHistory(int orderId) {
        List<OrderTracking> history = new ArrayList<>();
        String sql = "SELECT * FROM ORDER_TRACKING WHERE order_id = ? ORDER BY updated_at DESC";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, orderId);
            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    history.add(new OrderTracking(
                            rs.getInt("tracking_id"),
                            rs.getInt("order_id"),
                            rs.getString("status"),
                            rs.getTimestamp("updated_at")));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return history;
    }
}
