<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.dineswift.model.Restaurant"%>
<%@ page import="com.dineswift.model.CartItem"%>
<%
    String ctx = request.getContextPath();
    List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
%>

<html>
<head>
    <title>DineSwift</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #FFF8F0;
            color: #333333;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        header {
            background-color: #004E64;
            color: #fff;
            padding: 15px;
            text-align: center;
            font-size: 1.5em;
            font-weight: bold;
            position: fixed;
            top: 0; left: 0;
            width: 100%;
            z-index: 1000;
        }
        
        .header-logo {
		    position: absolute;
		    left: 20px;
		    top: 50%;
		    transform: translateY(-50%);
		    height: 40px;
		    width: auto;
		}
		.header-title {
		    text-align: center;
		    font-size: 1.5em;
		    font-weight: bold;
		}
        .logout-btn {
            position: absolute;
            right: 50px;
            top: 50%;
            transform: translateY(-50%);
            background: #FF6B35;
            border: none;
            color: #fff;
            padding: 8px 14px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }
        .logout-btn:hover { background: #e05220; }
        footer {
            background-color: #004E64;
            color: #fff;
            padding: 10px;
            text-align: center;
            margin-top: auto;
        }
        .page-title { text-align: center; color: #FF6B35; margin-top: 10px; margin-bottom: 10px; }
        .restaurant-container {
            display: flex; justify-content: center; flex-wrap: wrap;
            gap: 25px; padding: 20px; padding-bottom: 80px;
        }
        .restaurant-card {
            border: 3px solid #004E64;
            border-radius: 14px;
            background: linear-gradient(135deg, #F0FAF8, #FFF8F0);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.18);
            padding: 20px; width: 280px; text-align: center;
            transition: transform 0.2s ease-in-out;
        }
        .restaurant-card:hover { transform: translateY(-4px); }
        .restaurant-image {
            width: 100%; aspect-ratio: 1/1; object-fit: cover;
            border-radius: 8px; margin: 12px 0;
        }
        .view-menu-btn {
            display: inline-block; padding: 10px 15px;
            background: #004E64; color: #fff;
            border-radius: 6px; text-decoration: none;
            font-weight: bold; margin-top: 15px;
        }
        .view-menu-btn:hover { background: #FF6B35; }
        .floating-cart {
            position: fixed; bottom: 80px; right: 20px;
            background: #004E64; color: #fff;
            border-radius: 50px; padding: 12px 18px;
            text-decoration: none; display: flex; align-items: center;
            gap: 8px; font-weight: bold;
        }
        .floating-cart:hover { background: #FF6B35; }
        .cart-badge {
            background: red; color: white; font-size: 12px;
            border-radius: 50%; padding: 4px 7px; margin-left: 6px;
        }
        
        
		.offers-box {
		    border-radius: 12px;
		    padding: 18px 25px;
		    background: linear-gradient(135deg, #FFEDD5, #FFF0E5);
		    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
		    text-align: center;
		    max-width: 900px;
		    width: 92%;
		    margin: 100px auto 20px auto; /* add top margin equal to header height + spacing */
		    animation: fadeIn 0.8s ease;
		}
		.offers-box h2 {
		    color: #004E64;
		    font-size: 1.6em;
		    margin-bottom: 12px;
		}
		.offer-item {
		    font-size: 1.05em;
		    margin: 6px 0;
		    color: #333;
		    font-weight: 500;
		}
		.offer-item span {
		    color: #FF6B35;
		    font-weight: bold;
		}
		@keyframes fadeIn {
		    from { opacity: 0; transform: translateY(-10px); }
		    to { opacity: 1; transform: translateY(0); }
		}

    </style>
</head>
<body>
<header>
<img src="images/overlay.png" alt="DineSwift Logo" class="header-logo">
    DineSwift - Savor Swiftly, Dine Happily!
    
    <button class="logout-btn" onclick="location.href='logout'">Logout</button>
</header>

<!-- Offers Section -->
<div class="offers-box">
    <h2>✨ Exclusive Offers ✨</h2>
    <div class="offer-item">🛒 Get <span>5% OFF</span> on cart value above ₹1000</div>
    <div class="offer-item">🎉 Enjoy <span>15% OFF</span> on cart value above ₹2000</div>
    <div class="offer-item">🍀 Don’t miss our <span>Everyday Lucky Offer!</span></div>
</div>
    


<h2 class="page-title">Available Restaurants</h2>

<%
    if (restaurants != null && !restaurants.isEmpty()) {
%>
    <div class="restaurant-container">
        <% for (Restaurant r : restaurants) { %>
            <div class="restaurant-card">
                <h3><%= r.getName() %></h3>
                <p><b>Cuisine:</b> <%= r.getCuisineType() %></p>
                <p><b>Address:</b> <%= r.getAddress() %></p>
                <p><b>Phone:</b> <%= r.getPhone() %></p>
                <p><b>Delivery:</b> <%= r.getDeliveryTimeMinutes() %> mins</p>
                <p><b>Rating:</b> <%= r.getRating() %></p>
                <% if (r.getImagePath() != null) { %>
                    <img src="<%= r.getImagePath() %>" alt="Restaurant Image" class="restaurant-image">
                <% } %>
                <a class="view-menu-btn"
                   href="<%= ctx %>/menu?restaurantId=<%= r.getRestaurantId() %>">View Menu</a>
            </div>
        <% } %>
    </div>
<% } else { %>
    <h3 style="text-align:center; color:#888;">No restaurants found.</h3>
<% } %>

<a href="<%= ctx %>/cart" class="floating-cart">
    🛒 View Cart
    <span class="cart-badge"><%= (cart != null) ? cart.size() : 0 %></span>
</a>

<footer>
    &copy; <%= java.time.Year.now() %> DineSwift. All Rights Reserved.
</footer>
</body>
</html>
