package com.dineswift.dao;

import java.sql.*;
import java.util.*;
import com.dineswift.model.Restaurant;

public class RestaurantDAO {
    private Connection conn;

    public RestaurantDAO(Connection conn) {
        this.conn = conn;
    }

    //Showing all Restaurants
    public List<Restaurant> getAllActiveRestaurants() {
        List<Restaurant> list = new ArrayList<>();
        String sql = "SELECT * FROM restaurants";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Restaurant r = new Restaurant();
                r.setRestaurantId(rs.getInt("restaurant_id"));
                r.setName(rs.getString("name"));
                r.setAddress(rs.getString("address"));
                r.setPhone(rs.getString("phone"));
                r.setCuisineType(rs.getString("cuisine_type"));
                r.setDeliveryTimeMinutes(rs.getInt("delivery_time_minutes"));
                r.setRating(rs.getDouble("rating"));
                r.setImagePath(rs.getString("image_path"));
                r.setIsActive(rs.getBoolean("is_active"));
                r.setCreatedAt(rs.getTimestamp("created_at"));

                list.add(r);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("❌ Error fetching restaurants: " + e.getMessage());
        }

        return list;
    }

   // Shows restaurant by Id
    public Restaurant getRestaurantById(int id) {
        String sql = "SELECT restaurant_id, name, address, phone, cuisine_type, " +
                     "delivery_time_minutes, rating, image_path, is_active, created_at " +
                     "FROM restaurants WHERE restaurant_id = ?";

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Restaurant r = new Restaurant();
                    r.setRestaurantId(rs.getInt("restaurant_id"));
                    r.setName(rs.getString("name"));
                    r.setAddress(rs.getString("address"));
                    r.setPhone(rs.getString("phone"));
                    r.setCuisineType(rs.getString("cuisine_type"));
                    r.setDeliveryTimeMinutes(rs.getInt("delivery_time_minutes"));
                    r.setRating(rs.getDouble("rating"));
                    r.setImagePath(rs.getString("image_path"));
                    r.setIsActive(rs.getBoolean("is_active"));
                    r.setCreatedAt(rs.getTimestamp("created_at"));
                    return r;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("❌ Error fetching restaurant by ID: " + e.getMessage());
        }
        return null;
    }
}
