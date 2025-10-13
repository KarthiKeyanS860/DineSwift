<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>DineSwift</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #FFF8F0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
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
        
        .box {
            width: 450px;
            padding: 30px;
            border: 3px solid #004E64;
            border-radius: 14px;
            background: linear-gradient(135deg, #F0FAF8, #FFF8F0);
            box-shadow: 0 6px 15px rgba(0,0,0,0.18);
            text-align: center;
        }
        h2 { color: #FF6B35; margin-bottom: 20px; }
        textarea, select {
            width: 100%; padding: 10px; margin: 10px 0;
            border: 2px solid #004E64; border-radius: 8px;
        }
        input[type="submit"] {
            background-color: #004E64;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s ease;
        }
        input[type="submit"]:hover { background-color: #FF6B35; }
        .btn-back {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 18px;
            background-color: #FF6B35;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
        }
        .btn-back:hover { background-color: #004E64; }
        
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
    <div class="box">
        <h2>💬 Leave Your Feedback & Review</h2>
        <form action="FeedbackServlet" method="post">
            <label for="rating">Rate Us (1-5):</label>
            <select name="rating" id="rating" required>
                <option value="">Select</option>
                <option value="1">⭐</option>
                <option value="2">⭐⭐</option>
                <option value="3">⭐⭐⭐</option>
                <option value="4">⭐⭐⭐⭐</option>
                <option value="5">⭐⭐⭐⭐⭐</option>
            </select>

            <label for="comments">Your Feedback & Review:</label>
            <textarea name="comments" id="comments" rows="5" required></textarea>

            <!-- Restaurant ID -->
            <input type="hidden" name="restaurant_id" value="<%= request.getParameter("restaurant_id") != null ? request.getParameter("restaurant_id") : 1 %>">

            <input href="restaurants" type="submit" value="Submit Feedback">
        </form>
        
    </div>
    <footer>
    &copy; 2025 DineSwift. All rights reserved.
</footer>
</body>
</html>
