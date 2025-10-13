<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>DineSwift - Admin</title>
    <link rel="icon" type="image/png" href="images/overlay.png">
    <style>
        body { font-family: Arial, sans-serif; background: #F7F9FC; display: flex; justify-content: center; align-items: center; height: 100vh; }
        .form-box { background: #fff; padding: 30px; border-radius: 14px; box-shadow: 0 6px 15px rgba(0,0,0,0.15); width: 400px; }
        h2 { color: #004E64; margin-bottom: 20px; text-align: center; }
        label { display: block; margin-top: 10px; font-weight: bold; }
        input { width: 100%; padding: 10px; margin-top: 5px; border-radius: 8px; border: 1px solid #ccc; }
        .btn { margin-top: 20px; padding: 12px; background: #004E64; color: #fff; border: none; border-radius: 8px; width: 100%; cursor: pointer; }
        .btn:hover { background: #FF6B35; }
    </style>
</head>
<body>
<div class="form-box">
    <h2>Edit Restaurant</h2>
    <form action="AdminServlet" method="post">
        <input type="hidden" name="action" value="edit">
        <label>Restaurant ID:</label>
        <input type="number" name="id" required>
        <label>Name:</label>
        <input type="text" name="name" required>
        <label>Cuisine:</label>
        <input type="text" name="cuisine" required>
        <label>Phone:</label>
        <input type="text" name="phone" required>
        <label>Address:</label>
        <input type="text" name="address" required>
        <label>Delivery Time (minutes):</label>
        <input type="number" name="delivery" required>
        <label>Rating:</label>
        <input type="number" step="0.1" name="rating" required>
        <label>Image Path:</label>
        <input type="text" name="imagePath" required>
        <button type="submit" class="btn">Update Restaurant</button>
    </form>
</div>
</body>
</html>
