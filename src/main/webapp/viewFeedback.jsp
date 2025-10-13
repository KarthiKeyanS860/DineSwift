<%@ page import="java.sql.*, com.dineswift.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>DineSwift - Admin</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body { font-family: Arial, sans-serif; background-color: #FFF8F0; padding: 30px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 2px solid #004E64; padding: 12px; text-align: center; }
        th { background-color: #004E64; color: white; }
        tr:nth-child(even) { background-color: #F9F9F9; }
        h2 { color: #FF6B35; text-align: center; }
    </style>
</head>
<body>
    <h2>📋 User Feedback & Reviews</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>User ID</th>
            <th>Restaurant ID</th>
            <th>Rating</th>
            <th>Comments</th>
            <th>Created At</th>
        </tr>
        <%
            try (Connection conn = DBConnection.getConnection()) {
                String sql = "SELECT * FROM feedback_reviews ORDER BY created_at DESC";
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getInt("user_id") %></td>
            <td><%= rs.getInt("restaurant_id") %></td>
            <td><%= rs.getInt("rating") %> ⭐</td>
            <td><%= rs.getString("comments") %></td>
            <td><%= rs.getTimestamp("created_at") %></td>
        </tr>
        <%      }
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </table>
</body>
</html>
