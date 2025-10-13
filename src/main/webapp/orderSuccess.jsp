<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Clear cart after successful order
    session.removeAttribute("cart");
    session.removeAttribute("cartTotal"); 
    String ctx = request.getContextPath(); 
%>
<html>
<head>
    <title>DineSwift</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body { 
            font-family: Arial, sans-serif; 
            text-align: center; 
            background-color: #FFF8F0; 
            color: #333; 
            margin: 0;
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

        .box { 
            display: inline-block; 
            padding: 30px 40px; 
            border: 3px solid #004E64; 
            border-radius: 14px; 
            background: linear-gradient(135deg, #F0FAF8, #FFF8F0); 
            box-shadow: 0 6px 15px rgba(0,0,0,0.18); 
            margin: auto;
            margin-top: 140px; 
        }
        h2 { 
            color: #28a745; 
            margin-bottom: 20px; 
        }
        .btn { 
            display: inline-block;
            margin: 15px 10px 0 10px; 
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

<div class="box">
    <h2>✅ Your food is on the way!</h2>

    
    <br>
    <a class="btn" href="<%= ctx %>/restaurants">🛍️ Continue Shopping</a>
    <a href="feedbackReview.jsp?restaurant_id=<%= request.getAttribute("restaurantId") != null ? request.getAttribute("restaurantId") : 1 %>" 
       class="btn">✍️ Leave Feedback</a>
</div>

<footer>
    &copy; <%= java.time.Year.now() %> DineSwift. All Rights Reserved.
</footer>

</body>
</html>
