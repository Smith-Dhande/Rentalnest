<%@ page import="jakarta.servlet.http.*,jakarta.servlet.annotation.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Rental Nest | List Your Room</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f4f4; display:flex; justify-content:center; padding:30px; }
        .container { background:#fff; padding:30px; border-radius:12px; width:450px; box-shadow:0 4px 15px rgba(0,0,0,0.1); }
        h2 { color:#1E3D59; margin-bottom:20px; text-align:center; }
        .form-group { margin-bottom:15px; }
        label { display:block; margin-bottom:5px; font-weight:600; }
        input, textarea, select { width:100%; padding:10px; border:1px solid #ccc; border-radius:6px; }
        button { width:100%; padding:12px; background:#F5C518; border:none; border-radius:6px; font-weight:bold; color:#1E3D59; cursor:pointer; margin-top:10px; }
        button:hover { background:#d4a812; }
    </style>
</head>
<body>
    <div class="container">
        <h2>List Your Room</h2>
        <form action="ListRoomServlet" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label>Title</label>
                <input type="text" name="title" required>
            </div>
            <div class="form-group">
                <label>Description</label>
                <textarea name="description" rows="3"></textarea>
            </div>
            <div class="form-group">
                <label>Location</label>
                <input type="text" name="location" required>
            </div>
            <div class="form-group">
                <label>Capacity</label>
                <input type="number" name="capacity" min="1" required>
            </div>
            <div class="form-group">
                <label>Rent (per month ₹)</label>
                <input type="number" name="price" min="0" required>
            </div>
            <div class="form-group">
                <label>Facilities (comma separated)</label>
                <input type="text" name="facilities" placeholder="AC, WiFi, Parking">
            </div>
            <div class="form-group">
                <label>Room Image</label>
                <input type="file" name="image" accept="image/*" required>
            </div>
            <button type="submit">List Room</button>
        </form>
    </div>
</body>
</html>
