<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.dineswift.util.DBConnection" %>

<html>
<head>
    <title>DineSwift - Admin</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f8f9fa;
            margin: 0;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #004E64;
            margin-bottom: 20px;
        }
        table {
            width: 90%;
            margin: auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px 15px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background-color: #004E64;
            color: #fff;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        .btn {
            display: inline-block;
            margin: 20px auto;
            padding: 10px 18px;
            background-color: #004E64;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        .btn:hover {
            background-color: #FF6B35;
            color: #fff;
        }
        .container {
            text-align: center;
        }
    </style>
</head>
<body>
    <h2>📦 All Orders</h2>

    <table>
        <tr>
            <th>Order ID</th>
            <th>User ID</th>
            <th>Restaurant ID</th>
            <th>Total Amount</th>
            <th>Status</th>
            <th>Delivery Address</th>
            <th>Payment Mode</th>
            <th>Created At</th>
        </tr>

        <%
            Connection conn = null;
            Statement stmt = null;
            ResultSet rs = null;

            try {
                conn = DBConnection.getConnection();
                stmt = conn.createStatement();
                String sql = "SELECT * FROM orders ORDER BY created_at DESC";
                rs = stmt.executeQuery(sql);

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("order_id") %></td>
            <td><%= rs.getInt("user_id") %></td>
            <td><%= rs.getInt("restaurant_id") %></td>
            <td>₹<%= rs.getDouble("total_amount") %></td>
            <td><%= rs.getString("status") %></td>
            <td><%= rs.getString("delivery_address") %></td>
            <td><%= rs.getString("payment_mode") %></td>
            <td><%= rs.getTimestamp("created_at") %></td>
        </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='8'>Error: " + e.getMessage() + "</td></tr>");
            } finally {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            }
        %>
    </table>

    <div class="container">
        <a href="adminDashboard.jsp" class="btn">⬅ Back to Dashboard</a>
    </div>
</body>
</html>
