package com.dineswift.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.dineswift.model.Menu;
import com.dineswift.util.DBConnection;

public class MenuDAO {
    // Getting Menu by Restauarant Id
    public List<Menu> getMenusByRestaurantId(int restaurantId) {
        List<Menu> menuList = new ArrayList<>();
        String query = "SELECT * FROM menu WHERE restaurant_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, restaurantId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Menu m = new Menu();
                m.setMenuId(rs.getInt("menu_id"));
                m.setRestaurantId(rs.getInt("restaurant_id"));
                m.setName(rs.getString("name"));
                m.setDescription(rs.getString("description"));
                m.setPrice(rs.getDouble("price"));
                m.setImagePath(rs.getString("image_path"));
                m.setAvailable(rs.getBoolean("is_available"));
                menuList.add(m);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return menuList;
    }
}
