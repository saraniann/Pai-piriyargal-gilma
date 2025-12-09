package com.icekacang.model;

import java.sql.Timestamp;

public class OrderTracking {
    private int trackingId;
    private int orderId;
    private String status;
    private Timestamp updatedAt;

    public OrderTracking() {
    }

    public OrderTracking(int trackingId, int orderId, String status, Timestamp updatedAt) {
        this.trackingId = trackingId;
        this.orderId = orderId;
        this.status = status;
        this.updatedAt = updatedAt;
    }

    public int getTrackingId() {
        return trackingId;
    }

    public void setTrackingId(int trackingId) {
        this.trackingId = trackingId;
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
}
