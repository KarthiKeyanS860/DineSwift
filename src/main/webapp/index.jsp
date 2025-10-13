<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        header {
            background-color: #004E64;
            color: #fff;
            padding: 15px;
            text-align: center;
            font-size: 1.5em;
            font-weight: bold;
        }

        .main-content {
            display: flex;
            flex: 1;
            width: 100%;
            min-height: calc(100vh - 70px);
        }

        
        .left-side {
            flex: 1;
            position: relative; 
            
            
        }
        .left-side img.main-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .left-side img.overlay-img {
		    position: absolute;
		    top: 50%;
		    left: 50%;
		    transform: translate(-50%, -50%);
		    width: 65%;
		    height: auto;
		    border-radius: 50%;
		    box-shadow: 0px 20px 40px rgba(0, 0, 0, 0.9);
		}


        
        .right-side {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }

        .brand-box {
            border: 3px solid #004E64;
            border-radius: 14px;
            padding: 40px 60px;
            text-align: center;
            background: linear-gradient(135deg, #F0FAF8, #FFF8F0);
            box-shadow: 0 6px 15px rgba(0,0,0,0.18);
            max-width: 600px;
            width: 100%;
            margin-bottom: 30px;
        }

        h1 {
            color: #FF6B35;
            font-size: 2.2em;
            margin-bottom: 25px;
        }

        .links { margin-top: 20px; }
        a {
            text-decoration: none;
            color: #004E64;
            font-weight: bold;
            padding: 10px 18px;
            border: 2px solid #004E64;
            border-radius: 6px;
            margin: 0 12px;
            transition: all 0.3s ease;
            font-size: 1.05em;
            display: inline-block;
        }
        a:hover {
            background-color: #FF6B35;
            color: #fff;
            border-color: #FF6B35;
        }

        
        .offers-box {
            border-radius: 14px;
            padding: 25px 35px;
            background: linear-gradient(135deg, #FFEDD5, #FFF0E5);
            box-shadow: 0 4px 12px rgba(0,0,0,0.12);
            text-align: center;
            max-width: 600px;
            width: 100%;
            animation: popIn 1s ease;
        }
        .offers-box h2 {
            color: #004E64;
            font-size: 1.8em;
            margin-bottom: 20px;
        }
        .offer-item {
            font-size: 1.1em;
            margin: 12px 0;
            color: #333;
            font-weight: 500;
        }
        .offer-item span {
            color: #FF6B35;
            font-weight: bold;
            font-size: 1.2em;
        }

        @keyframes popIn {
            from { transform: scale(0.9); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        footer {
            background-color: #004E64;
            color: #fff;
            padding: 10px;
            text-align: center;
        }
        @media screen and (max-width: 900px) {
		    .main-content {
		        flex-direction: column;
		    }
		
		    .left-side, .right-side {
		        width: 100%;
		        position: relative;
		    }
		
		    .left-side img.main-img {
		        height: 250px;
		    }
		
		    .left-side img.overlay-img {
		        width: 150px;
		        top: 50%;
		        left: 50%;
		        transform: translate(-50%, -50%);
		    }
		}
    </style>
</head>
<body>
    <header>DineSwift - Savor Swiftly, Dine Happily!</header>
    <div class="main-content">
        <div class="left-side">
            <img src="images/logo.png" alt="DineSwift Promo" class="main-img">
            <img src="images/overlay.png" alt="Special Highlight" class="overlay-img">
        </div>
        <div class="right-side">
            <div class="brand-box">
                <h1>Welcome to DineSwift</h1>
                <div class="links">
                    <a href="register.jsp">Register</a> 
                    <a href="login.jsp">Login</a>
                </div>
            </div>

            <div class="offers-box">
                <h2>✨ Exclusive Offers for You ✨</h2>
                <div class="offer-item">🛒 Get <span>5% OFF</span> on cart value above ₹1000</div>
                <div class="offer-item">🎉 Enjoy <span>15% OFF</span> on cart value above ₹2000</div>
                <div class="offer-item">🍀 Don’t miss our <span>Everyday Lucky Offer!</span></div>
            </div>
        </div>
    </div>
    <footer>
        &copy; <%= java.time.Year.now() %> DineSwift. All Rights Reserved.
    </footer>
</body>
</html>
