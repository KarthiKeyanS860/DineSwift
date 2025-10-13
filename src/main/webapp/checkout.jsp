<%@ page contentType="text/html;charset=UTF-8" language="java" %> 
<%
    // Safely fetch values from session
    Integer restaurantId = (session.getAttribute("restaurantId") != null) 
                            ? (Integer) session.getAttribute("restaurantId") 
                            : 0;

    Double total = (session.getAttribute("cartTotal") != null) 
                            ? (Double) session.getAttribute("cartTotal") 
                            : 0.0;

    String ctx = request.getContextPath();
%>
<html>
<head>
    <title>DineSwift</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background-color: #FFF8F0; 
            color: #333;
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

        h2 {
            text-align: center;
            color: #FF6B35;
            margin-top: 120px; 
            margin-bottom: 25px;
        }

        form {
            max-width: 500px;
            margin: auto;
            background: #F0FAF8;
            padding: 25px;
            border-radius: 14px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.15);
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        label {
            font-weight: bold;
            margin-bottom: 6px;
            color: #004E64;
        }

        input, select, textarea {
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
            width: 100%;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }

        input:focus, select:focus, textarea:focus {
            border-color: #004E64;
            box-shadow: 0 0 6px rgba(0,78,100,0.3);
            outline: none;
        }

        .btn-submit {
            background-color: #004E64;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        .btn-submit:hover {
            background-color: #FF6B35;
        }

        
        footer {
            background-color: #004E64;
            color: #fff;
            padding: 10px;
            text-align: center;
            margin-top: auto;
        }
    </style>
</head>
<body>

<header>
	<img src="images/overlay.png" alt="DineSwift Logo" class="header-logo">
    DineSwift - Savor Swiftly, Dine Happily!
    <button class="logout-btn" onclick="location.href='<%= ctx %>/logout'">Logout</button>
</header>

<h2>Checkout</h2>

<form action="orderSuccess.jsp" method="post">
    <!--  --> 
    <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
    <input type="hidden" name="total" value="<%= total %>">

    <!-- Address -->
    <div>
        <label for="address">Delivery Address:</label>
        <textarea id="address" name="address" rows="3" required></textarea>
    </div>

    <!-- Payment -->
    <div>
        <label for="paymentMode">Payment Mode:</label>
        <select id="paymentMode" name="paymentMode" required>
            <option value="">-- Select Payment Method --</option>
            <option value="Cash on Delivery">Cash on Delivery</option>
            <option value="Card">Credit/Debit Card</option>
            <option value="UPI">UPI</option>
        </select>
    </div>

    <!-- Submit -->
    <button type="submit" class="btn-submit">Place Order</button>
</form>

<footer>
    &copy; <%= java.time.Year.now() %> DineSwift. All Rights Reserved.
</footer>

</body>
</html>
