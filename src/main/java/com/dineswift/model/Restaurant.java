package com.dineswift.model;

import java.sql.Timestamp;

public class Restaurant {
    private int restaurantId;
    private String name;
    private String address;
    private String phone;
    private String cuisineType;
    private int deliveryTimeMinutes;
    private double rating;
    private String imagePath;
    private boolean isActive;
    private Timestamp createdAt;

    // Getters and Setters
    public int getRestaurantId() {
        return restaurantId;
    }
    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }

    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    public String getAddress() {
        return address;
    }
    public void setAddress(String address) {
        this.address = address;
    }

    public String getPhone() {
        return phone;
    }
    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getCuisineType() {
        return cuisineType;
    }
    public void setCuisineType(String cuisineType) {
        this.cuisineType = cuisineType;
    }

    // ✅ Delivery Time must match DB column "delivery_time_minutes"
    public int getDeliveryTimeMinutes() {
        return deliveryTimeMinutes;
    }
    public void setDeliveryTimeMinutes(int deliveryTimeMinutes) {
        this.deliveryTimeMinutes = deliveryTimeMinutes;
    }

    public double getRating() {
        return rating;
    }
    public void setRating(double rating) {
        this.rating = rating;
    }

    public String getImagePath() {
        return imagePath;
    }
    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public boolean getIsActive() {
        return isActive;
    }
    public void setIsActive(boolean isActive) {
        this.isActive = isActive;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    // --- Extra helper for JSP ---
    public String getImageUrl() {
        if (imagePath == null || imagePath.trim().isEmpty()) {
            return "images/default.jpg"; // fallback if no image in DB
        }
        if (imagePath.startsWith("http")) {
            return imagePath; // full URL
        }
        return "images/" + imagePath; // relative to webapp/images/
    }
}
