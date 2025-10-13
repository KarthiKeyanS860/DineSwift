package com.dineswift.model;

public class CartItem {
    private int menuId;
    private String name;
    private double price;
    private int quantity;
    private String imagePath;
    private double totalPrice; 

    public CartItem(int menuId, String name, double price, int quantity, String imagePath) {
        this.menuId = menuId;
        this.name = name;
        this.price = price;
        this.quantity = quantity;
        this.imagePath = imagePath;
        this.totalPrice = price * quantity; 
    }

    // Getters
    public int getMenuId() {
        return menuId;
    }

    public String getName() {
        return name;
    }

    public double getPrice() {
        return price;
    }

    public int getQuantity() {
        return quantity;
    }

    public String getImagePath() {
        return imagePath;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    // Setters
    public void setQuantity(int quantity) {
        this.quantity = quantity;
        this.totalPrice = this.price * this.quantity; // keep in sync
    }

    public void setPrice(double price) {
        this.price = price;
        this.totalPrice = this.price * this.quantity; // keep in sync
    }
}
