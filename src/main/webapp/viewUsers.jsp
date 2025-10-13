<%@ page import="java.sql.*,java.util.*,com.dineswift.util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || !"ADMIN".equals(sessionObj.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = DBConnection.getConnection();
    Statement stmt = conn.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT user_id, username, email, full_name, role, created_at FROM users");
%>
<html>
<head>
    <title>DineSwift - Admin</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #faf4ed;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
        }

        .users-box {
            background-color: #faf9f6;
            border: 2px solid #004d4d;
            border-radius: 12px;
            padding: 30px 40px;
            margin-top: 40px;
            width: 90%;
            max-width: 1000px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.15);
        }

        .users-box h2 {
            color: #ff6f3c;
            text-align: center;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            margin-top: 10px;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #004E64;
            color: #fff;
        }

        tr:nth-child(even) {
            background: #f2f2f2;
        }

        .back-link {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background: #ff6f3c;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
        }

        .back-link:hover {
            background: #004E64;
        }
    </style>
</head>
<body>
    <div class="users-box">
        <h2>👥 Registered Users</h2>
        <table>
            <tr>
                <th>ID</th><th>Username</th><th>Email</th><th>Full Name</th><th>Role</th><th>Created At</th>
            </tr>
            <% while (rs.next()) { %>
                <tr>
                    <td><%= rs.getInt("user_id") %></td>
                    <td><%= rs.getString("username") %></td>
                    <td><%= rs.getString("email") %></td>
                    <td><%= rs.getString("full_name") %></td>
                    <td><%= rs.getString("role") %></td>
                    <td><%= rs.getTimestamp("created_at") %></td>
                </tr>
            <% } %>
        </table>
        <div style="text-align:center;">
            <a class="back-link" href="adminDashboard.jsp">⬅ Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
<%
    rs.close();
    stmt.close();
    conn.close();
%>
