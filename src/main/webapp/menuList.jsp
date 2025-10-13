<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.dineswift.model.Menu" %>
<%@ page import="com.dineswift.model.CartItem" %>
<%
    String ctx = request.getContextPath();
    List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    boolean hasItems = (cart != null && !cart.isEmpty());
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
            background: #004E64;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: center;   
            align-items: center;
            position: fixed;
            top: 0;
            left: 0;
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
        header h2 {
            margin: 0;
            font-size: 1.8em;
            text-align: center;
            color: #fff;
        }

        
        header .logout-btn {
            position: absolute;   
            right: 50px;          
            top: 50%;
            transform: translateY(-50%);
            background: #FF6B35;
            color: #fff;
            border: none;
            border-radius: 5px;   
            padding: 8px 14px;    
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s ease;
            text-decoration: none;
        }
        header .logout-btn:hover {
            background: #d9531e;
        }

        
        main {
            padding: 20px;
            margin-top: 15px; 
            margin-bottom: 80px;
        }

        
        .menu-container {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 25px;
        }
         h2.page-title {
            text-align: center; color: #FF6B35; margin-top: 5px; margin-bottom: 20px;
        }

        
        .menu-card {
            border: 3px solid #004E64;
            border-radius: 14px;
            background: linear-gradient(135deg, #F0FAF8, #FFF8F0);
            box-shadow: 0 6px 15px rgba(0,0,0,0.18);
            padding: 20px;
            width: 280px;
            text-align: center;
            transition: transform 0.2s ease-in-out;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .menu-card:hover {
            transform: translateY(-4px);
        }

        .menu-card img {
            width: 100%;
            aspect-ratio: 1 / 1;
            object-fit: cover;
            border-radius: 8px;
            margin: 12px 0;
            box-shadow: 0 3px 8px rgba(0,0,0,0.15);
        }

        .menu-card h3 {
            color: #004E64;
            margin: 8px 0;
        }

        .menu-card p {
            margin: 6px 0;
            color: #555;
        }

        .menu-card button {
            padding: 10px 15px;
            background: #004E64;
            color: #fff;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 15px;
        }

        .menu-card button:hover {
            background-color: #FF6B35;
            color: #fff;
        }

        .menu-card p[style] {
            color: red !important;
            margin-top: auto;
        }

        
        .floating-cart {
            position: fixed;
            bottom: 80px;
            right: 20px;
            background: #004E64;
            color: #fff;
            border-radius: 50px;
            padding: 12px 18px;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.18);
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .floating-cart:hover {
            background-color: #FF6B35;
            color: #fff;
        }

        .cart-badge {
            background: red;
            color: white;
            font-size: 12px;
            font-weight: bold;
            border-radius: 50%;
            padding: 4px 7px;
            margin-left: 6px;
            display: inline-block;
            min-width: 20px;
            text-align: center;
            transition: transform 0.3s ease;
        }

        .cart-badge.bump {
            animation: bump 0.4s ease;
        }

        @keyframes bump {
            0%   { transform: scale(1); }
            20%  { transform: scale(1.3); }
            50%  { transform: scale(0.9); }
            80%  { transform: scale(1.1); }
            100% { transform: scale(1); }
        }

        
        footer {
            position: relative;   
            bottom: 0;
            width: 100%;
            background: #004E64;
            color: #fff;
            text-align: center;
            padding: 12px 0;
            font-size: 14px;
            box-shadow: 0 -3px 8px rgba(0,0,0,0.2);
        }
        
        
		.offers-box {
		    border-radius: 12px;
		    padding: 18px 25px;
		    background: linear-gradient(135deg, #FFEDD5, #FFF0E5);
		    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
		    text-align: center;
		    max-width: 900px;
		    width: 92%;
		    margin: 100px auto 10px auto; /* add top margin equal to header height + spacing */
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
    <h2>DineSwift - Savor Swiftly, Dine Happily!</h2>
    <a href="<%= ctx %>/logout" class="logout-btn">Logout</a>
</header>

<!-- Offers Section  -->
<div class="offers-box">
    <h2>✨ Exclusive Offers ✨</h2>
    <div class="offer-item">🛒 Get <span>5% OFF</span> on cart value above ₹1000</div>
    <div class="offer-item">🎉 Enjoy <span>15% OFF</span> on cart value above ₹2000</div>
    <div class="offer-item">🍀 Don’t miss our <span>Everyday Lucky Offer!</span></div>
</div>
	
<main>
<!-- Menu Section  -->
<h2 class="page-title">Menu Available</h2>
<%
    if (menuList != null && !menuList.isEmpty()) {
%>
    <div class="menu-container">
        <%
            for (Menu m : menuList) {
        %>
            <div class="menu-card">
                <img src="<%= m.getImagePath() %>" alt="Menu Image">
                <h3><%= m.getName() %></h3>
                <p><%= m.getDescription() %></p>
                <p><b>₹<%= m.getPrice() %></b></p>
                <% if (m.isAvailable()) { %>
                    <form class="add-to-cart-form" data-menuid="<%= m.getMenuId() %>">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                        <input type="hidden" name="name" value="<%= m.getName() %>">
                        <input type="hidden" name="price" value="<%= m.getPrice() %>">
                        <input type="hidden" name="imagePath" value="<%= m.getImagePath() %>">
                        <button type="submit">Add to Cart</button>
                    </form>
                <% } else { %>
                    <p style="color:red; margin-top:auto;">Not Available</p>
                <% } %>
            </div>
        <%
            }
        %>
    </div>
<%
    } else {
%>
    <p>No menu items available for this restaurant.</p>
<%
    }
%>
</main>

<!-- Floating View Cart -->
<a href="<%= ctx %>/cart" class="floating-cart" id="floatingCart">
    🛒 View Cart
    <span id="cartBadge" class="cart-badge"><%= (cart != null) ? cart.size() : 0 %></span>
</a>

<footer>
    &copy; <%= java.time.Year.now() %> DineSwift. All Rights Reserved.
</footer>

<script>
document.addEventListener("DOMContentLoaded", function () {
    const ctx = "<%= ctx %>";
    const forms = document.querySelectorAll(".add-to-cart-form");

    forms.forEach(form => {
        form.addEventListener("submit", function (e) {
            e.preventDefault();

            const fd = new FormData(this);
            const params = new URLSearchParams(fd);

            fetch(ctx + "/cart", {
                method: "POST",
                headers: { 
                    "Content-Type": "application/x-www-form-urlencoded",
                    "X-Requested-With": "XMLHttpRequest"
                },
                body: params.toString(),
                credentials: "same-origin"
            })
            .then(res => res.json())
            .then(data => {
                if (data && typeof data.cartSize !== "undefined") {
                    const badge = document.getElementById("cartBadge");
                    badge.textContent = data.cartSize;
                    badge.classList.add("bump");
                    setTimeout(() => badge.classList.remove("bump"), 400);
                }
            })
            .catch(err => {
                console.error("Add to cart failed:", err);
                alert("❌ Could not add item to cart.");
            });
        });
    });
});
</script>

</body>
</html>
