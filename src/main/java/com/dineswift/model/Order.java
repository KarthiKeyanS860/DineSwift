package com.dineswift.model;

import java.sql.Timestamp;

public class Order {
    private int id;
    private int userId;
    private int restaurantId;
    private double totalAmount;
    private String status;
    private Timestamp createdAt;
    private String deliveryAddress;
    private String paymentMode;

    public Order() {}

    // Getters
    public int getId() { return id; }
    public int getUserId() { return userId; }
    public int getRestaurantId() { return restaurantId; }
    public double getTotalAmount() { return totalAmount; }
    public String getStatus() { return status; }
    public Timestamp getCreatedAt() { return createdAt; }
    public String getDeliveryAddress() { return deliveryAddress; }
    public String getPaymentMode() { return paymentMode; }

    // Setters
    public void setId(int id) { this.id = id; }
    public void setUserId(int userId) { this.userId = userId; }
    public void setRestaurantId(int restaurantId) { this.restaurantId = restaurantId; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }
    public void setStatus(String status) { this.status = status; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public void setDeliveryAddress(String deliveryAddress) { this.deliveryAddress = deliveryAddress; }
    public void setPaymentMode(String paymentMode) { this.paymentMode = paymentMode; }
}
