<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>DineSwift</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #FFF8F0;
            margin: 0;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
        header {
		    background-color: #004E64;
		    color: #fff;
		    padding: 15px;
		    position: relative;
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
        footer {
            background-color: #004E64;
            color: #fff;
            padding: 10px;
            text-align: center;
            margin-top: auto;
        }
        .content {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 10px;
        }
        .box {
            border: 3px solid #004E64;
            border-radius: 14px;
            padding: 40px;
            background: #F0FAF8;
            box-shadow: 0 6px 15px rgba(0,0,0,0.18);
            width: 400px;
        }
        h2 { color: #FF6B35; margin-bottom: 20px; text-align: center; }
        form { display: flex; flex-direction: column; gap: 12px; }
        label { font-weight: bold; color: #004E64; }
        input[type="text"], input[type="password"], input[type="email"] {
            padding: 10px;
            border: 2px solid #004E64;
            border-radius: 8px;
        }
        input[type="submit"] {
            background: #004E64;
            color: #fff;
            border: none;
            padding: 10px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }
        input[type="submit"]:hover { background: #FF6B35; }
        p a { text-decoration: none; color: #004E64; font-weight: bold; }
        p a:hover { color: #FF6B35; }
        
        
		.offers-box {
		    border-radius: 12px;
		    padding: 18px 25px;
		    background: linear-gradient(135deg, #FFEDD5, #FFF0E5);
		    box-shadow: 0 3px 10px rgba(0,0,0,0.1);
		    text-align: center;
		    max-width: 900px;
		    width: 92%;
		    margin: 20px auto;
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
    <!-- Header -->
    <header>
    <img src="images/overlay.png" alt="DineSwift Logo" class="header-logo">
    <div class="header-title">DineSwift - Savor Swiftly, Dine Happily!</div>
</header>
	
	<!--  Offers Section -->
	<div class="offers-box">
	    <h2>✨ Exclusive Offers ✨</h2>
	    <div class="offer-item">🛒 Get <span>5% OFF</span> on cart value above ₹1000</div>
	    <div class="offer-item">🎉 Enjoy <span>15% OFF</span> on cart value above ₹2000</div>
	    <div class="offer-item">🍀 Don’t miss our <span>Everyday Lucky Offer!</span></div>
	</div>
    <!-- Content -->
    <div class="content">
        <div class="box">
            <h2>User Registration</h2>
            <form action="register" method="post">
                <label>Full Name:</label>
                <input type="text" name="full_name" required>

                <label>Username:</label>
                <input type="text" name="username" required>

                <label>Email:</label>
                <input type="email" name="email" required>
                <label>Password:</label>
                <input type="password" name="password" required>

                <input type="submit" value="Register">
            </form>
            <p>Already have an account? <a href="login.jsp">Login here</a></p>

            <% if (session.getAttribute("error") != null) { %>
                <div style="color:#C62828; margin-top:10px;">
                    <%= session.getAttribute("error") %>
                </div>
                <% session.removeAttribute("error"); %>
            <% } %>
        </div>
    </div>
    
    

    
    <footer>
    &copy; <%= java.time.Year.now() %> DineSwift. All Rights Reserved.
</footer>
</body>
</html>
