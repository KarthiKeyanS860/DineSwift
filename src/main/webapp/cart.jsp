<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.dineswift.model.CartItem" %>
<html>
<head>
    <title>DineSwift</title>
     <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #FFF8F0;
            color: #333;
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
            color: #fff;
        }

        .logout-btn {
            position: absolute;
            right: 50px;
            background: #FF6B35;
            border: none;
            color: #fff;
            padding: 8px 14px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .logout-btn:hover {
            background: #e05220;
        }

        h2.page-title {
            text-align: center;
            color: #FF6B35;
            margin-top: 100px; 
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #F0FAF8;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 6px 15px rgba(0,0,0,0.12);
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #004E64;
            color: #fff;
            font-weight: bold;
        }

        tr:nth-child(even) {
            background-color: #fafafa;
        }

        tr:hover {
            background-color: #f1f9f8;
            transition: background 0.3s ease;
        }

        img {
            max-width: 80px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }

        /* Buttons */
        .btn {
            padding: 6px 12px;
            margin: 2px;
            border: none;
            cursor: pointer;
            border-radius: 6px;
            font-weight: bold;
            transition: all 0.3s ease;
        }

        .btn-inc {
            background: #28a745;
            color: white;
        }
        .btn-inc:hover { background: #218838; }

        .btn-dec {
            background: #ffc107;
            color: black;
        }
        .btn-dec:hover { background: #e0a800; }

        .btn-remove {
            background: #dc3545;
            color: white;
        }
        .btn-remove:hover { background: #c82333; }

        .checkout-btn {
            padding: 12px 20px;
            background-color: #004E64;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
            transition: all 0.3s ease;
        }
        .checkout-btn:hover { background-color: #FF6B35; }

        .btn-clear {
            padding: 12px 20px;
            background-color: #FF6B35;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        .btn-clear:hover { background-color: #e85c28; }

        .cart-actions {
            margin-top: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }

        .offer-section {
            margin: 20px 0;
            background: #FFF3E0;
            border-left: 5px solid #FF6B35;
            padding: 12px 18px;
            border-radius: 8px;
            font-size: 14px;
        }

        .offer-section label {
            display: block;
            margin: 6px 0;
            cursor: pointer;
        }

        .empty-cart {
            text-align: center;
            font-size: 18px;
            color: #888;
            margin-top: 120px;
        }

        footer {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            background: #004E64;
            color: #fff;
            text-align: center;
            padding: 12px 0;
            font-size: 14px;
            box-shadow: 0 -3px 8px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>

<header>
	<img src="images/overlay.png" alt="DineSwift Logo" class="header-logo">
    <h2>DineSwift - Savor Swiftly, Dine Happily!</h2>
    <button class="logout-btn" onclick="location.href='logout'">Logout</button>
</header>

<h2 class="page-title">Your Cart</h2>

<%
    List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
    double total = 0; // declared outside if for JS access
    if (cart != null && !cart.isEmpty()) {
        for (CartItem item : cart) {
            total += item.getPrice() * item.getQuantity();
        }
%>
    <table>
        <tr>
            <th>Image</th>
            <th>Name</th>
            <th>Price</th>
            <th>Quantity</th>
            <th>Subtotal</th>
            <th>Action</th>
        </tr>
        <%
            for (CartItem item : cart) {
                double subtotal = item.getPrice() * item.getQuantity();
        %>
        <tr>
            <td><img src="<%= item.getImagePath() %>" alt="Menu"></td>
            <td><%= item.getName() %></td>
            <td>₹<%= item.getPrice() %></td>
            <td>
                <form action="cart" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="decrease">
                    <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                    <button type="submit" class="btn btn-dec">-</button>
                </form>
                <span><%= item.getQuantity() %></span>
                <form action="cart" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="increase">
                    <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                    <button type="submit" class="btn btn-inc">+</button>
                </form>
            </td>
            <td>₹<%= subtotal %></td>
            <td>
                <form action="cart" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="remove">
                    <input type="hidden" name="menuId" value="<%= item.getMenuId() %>">
                    <button type="submit" class="btn btn-remove">Remove</button>
                </form>
            </td>
        </tr>
        <%
            }
        %>
        <tr>
            <td colspan="4" style="text-align:right;"><b>Total:</b></td>
            <td colspan="2" id="total-display"><b>₹<%= total %></b></td>
        </tr>
    </table>

    <!-- Offers Section -->
	<div class="offer-section">
	    <label>
	        <input type="checkbox" name="offer" value="5" onclick="handleOffer(this)" id="offer5"> 5% off on total above ₹1000
	    </label>
	    <label>
	        <input type="checkbox" name="offer" value="15" onclick="handleOffer(this)" id="offer15"> 15% off on total above ₹2000
	    </label>
	    <label>
	        <input type="checkbox" name="offer" value="lucky" onclick="handleOffer(this)" id="offerLucky"> Lucky Offer (random % discount)
	    </label>
	</div>


    <!-- Checkout and Clear -->
    <div class="cart-actions">
        <form action="cart" method="post" style="margin:0;">
            <input type="hidden" name="action" value="clear">
            <button type="submit" class="btn-clear">Clear Cart</button>
        </form>

        <form action="checkout.jsp" method="get" style="margin:0;">
            <input type="hidden" name="discount" id="discount-value" value="0">
            <button type="submit" class="checkout-btn">Proceed to Checkout</button>
        </form>
    </div>

<%
    } else {
%>
    <p class="empty-cart">Your cart is empty.</p>
<%
    }
%>

<footer>
    &copy; 2025 DineSwift. All rights reserved.
</footer>

<script>
let originalTotal = <%= total %>;

// Disable offers if total <= 1000
window.onload = function() {
    document.getElementById('offer5').disabled = originalTotal <= 1000;
    document.getElementById('offer15').disabled = originalTotal <= 2000;
    document.getElementById('offerLucky').disabled = originalTotal <= 1000;
};

function handleOffer(checkbox) {
    let checkboxes = document.getElementsByName('offer');
    let selectedValue = 0;

    // uncheck all other checkboxes
    checkboxes.forEach(cb => {
        if (cb !== checkbox) cb.checked = false;
    });

    if (!checkbox.checked) {
        selectedValue = 0;
    } else {
        // Apply limits based on total
        if (checkbox.value === '5' && originalTotal <= 1000) {
            alert("Cart total must be above ₹1000 for this offer.");
            checkbox.checked = false;
            return;
        }
        if (checkbox.value === '15' && originalTotal <= 2000) {
            alert("Cart total must be above ₹2000 for this offer.");
            checkbox.checked = false;
            return;
        }
        if (checkbox.value === 'lucky' && originalTotal <= 1000) {
            alert("Cart total must be above ₹1000 for lucky offer.");
            checkbox.checked = false;
            return;
        }

        if (checkbox.value === 'lucky') {
            selectedValue = Math.floor(Math.random() * 20) + 1; // 1% to 20%
            alert('Lucky discount applied: ' + selectedValue + '%');
        } else {
            selectedValue = parseFloat(checkbox.value);
        }
    }

    
    let discountedTotal = originalTotal;
    if (selectedValue > 0) {
        discountedTotal = originalTotal * (1 - selectedValue / 100);
    }
    document.getElementById('total-display').innerHTML = '<b>₹' + discountedTotal.toFixed(2) + '</b>';

    // Update hidden field for checkout
    document.getElementById('discount-value').value = selectedValue;
}
</script>

</body>
</html>
