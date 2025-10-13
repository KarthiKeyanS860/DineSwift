<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.dineswift.util.DBConnection" %>

<%
    // Only process when form is submitted
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String cuisineType = request.getParameter("cuisineType");
        String deliveryTimeStr = request.getParameter("deliveryTimeMinutes");
        String ratingStr = request.getParameter("rating");
        String imagePath = request.getParameter("imagePath");
        boolean isActive = (request.getParameter("isActive") != null);

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            // Parse numbers safely
            int deliveryTimeMinutes = (deliveryTimeStr != null && !deliveryTimeStr.isEmpty())
                                      ? Integer.parseInt(deliveryTimeStr) : 0;
            double rating = (ratingStr != null && !ratingStr.isEmpty())
                            ? Double.parseDouble(ratingStr) : 0.0;

            conn = DBConnection.getConnection();
            String sql = "INSERT INTO restaurants " +
                         "(name, address, phone, cuisine_type, delivery_time_minutes, rating, image_path, is_active, created_at) " +
                         "VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW())";

            ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, address);
            ps.setString(3, phone);
            ps.setString(4, cuisineType);
            ps.setInt(5, deliveryTimeMinutes);
            ps.setDouble(6, rating);
            ps.setString(7, imagePath);
            ps.setBoolean(8, isActive);

            ps.executeUpdate();

            response.sendRedirect("adminDashboard.jsp?success=added");
            return; 
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<p style='color:red;'>❌ Error adding restaurant: " + e.getMessage() + "</p>");
        } finally {
            if (ps != null) try { ps.close(); } catch (Exception ignore) {}
            if (conn != null) try { conn.close(); } catch (Exception ignore) {}
        }
    }
%>

<html>
<head>
    <title>DineSwift - Admin</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body { font-family: Arial, sans-serif; background:#FFF8F0; padding:40px; }
        .box { max-width:500px; margin:auto; background:#fff; border:2px solid #004E64; border-radius:12px; padding:25px; }
        h2 { color:#004E64; }
        label { display:block; margin-top:10px; font-weight:bold; }
        input, select { width:100%; padding:8px; margin-top:5px; border:1px solid #ccc; border-radius:6px; }
        button { margin-top:15px; padding:10px; background:#004E64; color:#fff; border:none; border-radius:6px; cursor:pointer; }
        button:hover { background:#FF6B35; }
    </style>
</head>
<body>
    <div class="box">
        <h2>Add Restaurant</h2>
        <form method="post">
            <label>Name:</label>
            <input type="text" name="name" required>

            <label>Address:</label>
            <input type="text" name="address" required>

            <label>Phone:</label>
            <input type="text" name="phone">

            <label>Cuisine Type:</label>
            <input type="text" name="cuisineType">

            <label>Delivery Time (minutes):</label>
            <input type="number" name="deliveryTimeMinutes" min="0">

            <label>Rating:</label>
            <input type="number" step="0.1" name="rating" min="0" max="5">

            <label>Image Path:</label>
            <input type="text" name="imagePath">

            <label style="display:inline-flex; align-items:center; gap:6px; margin-top:10px;">
    <input type="checkbox" name="isActive"> Active
</label>

<br>

            <button type="submit">Add Restaurant</button>
        </form>
    </div>
</body>
</html>
