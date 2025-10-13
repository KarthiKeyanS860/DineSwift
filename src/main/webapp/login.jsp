<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>DineSwift - Login</title>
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
            padding: 40px 50px;
            text-align: center;
            background: linear-gradient(135deg, #F0FAF8, #FFF8F0);
            box-shadow: 0 6px 15px rgba(0,0,0,0.18);
            max-width: 420px;
            width: 90%;
        }
        .main-title { color: #FF6B35; margin-bottom: 25px; }
        form { display: flex; flex-direction: column; gap: 12px; text-align: left; }
        label { font-weight: bold; color: #004E64; }
        input[type="text"], input[type="password"] {
            padding: 10px;
            border: 2px solid #004E64;
            border-radius: 8px;
            font-size: 14px;
        }
        input[type="submit"] {
            padding: 10px;
            background-color: #004E64;
            color: #fff;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        input[type="submit"]:hover { background-color: #FF6B35; }
        p a { text-decoration: none; color: #004E64; font-weight: bold; }
        p a:hover { color: #FF6B35; }
        .message-success {
            border: 2px solid #2E7D32;
            background: #E8F5E9;
            color: #2E7D32;
            padding: 10px;
            border-radius: 8px;
            margin-top: 15px;
        }
        .message-error {
            border: 2px solid #C62828;
            background: #FFEBEE;
            color: #C62828;
            padding: 10px;
            border-radius: 8px;
            margin-top: 15px;
        }
        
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
    <header>
        <img src="images/overlay.png" alt="DineSwift Logo" class="header-logo">
        <div class="header-title">DineSwift - Savor Swiftly, Dine Happily!</div>
    </header>

    <!-- Offers Section  -->
    <div class="offers-box">
        <h2>✨ Exclusive Offers ✨</h2>
        <div class="offer-item">🛒 Get <span>5% OFF</span> on cart value above ₹1000</div>
        <div class="offer-item">🎉 Enjoy <span>15% OFF</span> on cart value above ₹2000</div>
        <div class="offer-item">🍀 Don’t miss our <span>Everyday Lucky Offer!</span></div>
    </div>
    <!-- Main Section  -->
    <div class="content">
        <div class="box">
            <h2 class="main-title">User Login</h2>
            <form action="login" method="post">
                <label>Username:</label>
                <input type="text" name="username" required>
                <label>Password:</label>
                <input type="password" name="password" required>
                <input type="submit" value="Login">
            </form>
            <p>Don't have an account? <a href="register.jsp">Register here</a></p>
            <% if (session.getAttribute("message") != null) { %>
                <div class="message-success"><%= session.getAttribute("message") %></div>
                <% session.removeAttribute("message"); %>
            <% } %>
            <% if (session.getAttribute("error") != null) { %>
                <div class="message-error"><%= session.getAttribute("error") %></div>
                <% session.removeAttribute("error"); %>
            <% } %>
        </div>
    </div>
    <footer>
        &copy; <%= java.time.Year.now() %> DineSwift. All Rights Reserved.
    </footer>
</body>
</html>
