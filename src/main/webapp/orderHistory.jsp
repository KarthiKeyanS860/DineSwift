<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.dineswift.model.CartItem" %>
<html>
<head>
    <title>Order History</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        h2 { color: #007bff; }
        .order-box { border: 1px solid #ddd; padding: 15px; margin-bottom: 20px; border-radius: 6px; background: #f9f9f9; }
        .order-box h3 { margin: 0 0 10px; }
        .item { margin-left: 20px; font-size: 14px; }
    </style>
</head>
<body>
    <h2>📜 Your Order History</h2>

    <%
        List<Map<String, Object>> orderHistory = 
            (List<Map<String, Object>>) session.getAttribute("orderHistory");
        if (orderHistory != null && !orderHistory.isEmpty()) {
            for (Map<String, Object> order : orderHistory) {
    %>
        <div class="order-box">
            <h3>Order ID: <%= order.get("orderId") %></h3>
            <p><b>Address:</b> <%= order.get("address") %></p>
            <p><b>Payment Mode:</b> <%= order.get("paymentMode") %></p>
            <p><b>Total:</b> ₹<%= order.get("total") %></p>
            <p><b>Items:</b></p>
            <ul>
            <%
                List<CartItem> items = (List<CartItem>) order.get("items");
                for (CartItem item : items) {
            %>
                <li class="item"><%= item.getName() %> (x<%= item.getQuantity() %>) - ₹<%= item.getPrice() %></li>
            <%
                }
            %>
            </ul>
        </div>
    <%
            }
        } else {
    %>
        <p>No orders placed yet.</p>
    <%
        }
    %>

    <a href="restaurants">⬅ Back to Restaurants</a>
</body>
</html>
