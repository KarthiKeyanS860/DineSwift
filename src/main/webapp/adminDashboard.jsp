<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    // simple auth gate: only allow ADMIN role to see dashboard
    HttpSession s = request.getSession(false);
    if (s == null || s.getAttribute("role") == null || !"ADMIN".equalsIgnoreCase(String.valueOf(s.getAttribute("role")))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String ctx = request.getContextPath();
%>
<!doctype html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>DineSwift - Admin</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body {
            margin: 0; padding: 0;
            font-family: Arial, Helvetica, sans-serif;
            background-color: #FFF8F0;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            min-height: 100vh;
            padding: 36px 20px;
            color: #222;
        }
        h1 { color: #004E64; margin-bottom: 22px; }
        .dashboard {
            width: 100%;
            max-width: 1100px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }
        .card {
            background: #ffffff;
            border-radius: 12px;
            border: 2px solid #004E64;
            padding: 18px;
            box-shadow: 0 8px 18px rgba(0,0,0,0.08);
            text-align: center;
            transition: transform .15s ease, box-shadow .15s ease;
            min-height: 140px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .card:hover { transform: translateY(-6px); box-shadow: 0 12px 30px rgba(0,0,0,0.12); }
        .card h3 { margin: 0 0 10px 0; color: #004E64; }
        .btn {
            display: inline-block;
            padding: 10px 16px;
            border-radius: 8px;
            background: #004E64;
            color: #fff;
            text-decoration: none;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: background .2s ease;
        }
        .btn:hover { background: #FF6B35; }
        .logout-btn {
            background: #C62828;
            position: relative;
            border: none;
            padding: 10px 16px;
            border-radius: 8px;
            color: #fff;
            font-weight: bold;
            cursor: pointer;
            transition: background .3s ease;
        }
        .logout-btn:hover { background: #8E0000; }
        /* small footer controls */
        .actions { width: 100%; max-width: 1100px; margin-top: 20px; display:flex; justify-content:space-between; align-items:center; gap:12px; }
        .small-note { color:#555; font-size:14px; }
    </style>
</head>
<body>
    <h1>Admin Dashboard</h1>

    <div class="dashboard">
        <div class="card">
            <h3>Add Restaurant</h3>
            <a class="btn" href="<%= ctx %>/addRestaurant.jsp">Add</a>
        </div>

        <div class="card">
            <h3>Edit Restaurant</h3>
            <a class="btn" href="<%= ctx %>/editRestaurant.jsp">Edit</a>
        </div>

        <div class="card">
            <h3>Delete Restaurant</h3>
            <a class="btn" href="<%= ctx %>/deleteRestaurant.jsp">Delete</a>
        </div>

        <div class="card">
            <h3>See Users</h3>
            <a class="btn" href="<%= ctx %>/viewUsers.jsp">View</a>
        </div>

        <div class="card">
            <h3>See Restaurants (as customer)</h3>
            <a class="btn" href="<%= ctx %>/restaurants">View</a>
        </div>

        <div class="card">
            <h3>Feedback & Reviews</h3>
            <a class="btn" href="<%= ctx %>/viewFeedback.jsp">View</a>
        </div>

        <div class="card">
            <h3>Orders</h3>
            <a class="btn" href="<%= ctx %>/viewOrders.jsp">View</a>
        </div>
    </div>

    <div class="actions">
        <div class="small-note">Logged in as <b><%= s.getAttribute("username") %></b> (<%= s.getAttribute("role") %>)</div>

        <!-- ✅ FIXED logout button same as cart.jsp -->
        <button class="logout-btn" onclick="location.href='<%= ctx %>/logout'">Logout</button>
    </div>
</body>
</html>
