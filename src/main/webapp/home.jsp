<%@ page import="com.mycompany.rentalnest.RoomDAO, com.mycompany.rentalnest.Room" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Get logged-in user's email and role from session
    String userEmail = (String) session.getAttribute("userEmail");
    String userRole = (String) session.getAttribute("userRole"); // Must be set during login

    // Redirect to login if not logged in
    if (userEmail == null) {
        response.sendRedirect("login.html");
        return;
    }

    boolean isOwner = "owner".equalsIgnoreCase(userRole);

    // Load all rooms
    RoomDAO roomDAO = new RoomDAO();
    List<Room> rooms = roomDAO.getAllRooms();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Rental Nest | Browse Rooms</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            background: #f4f4f4;
        }

        header {
            background: #1E3D59;
            color: #fff;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header h1 {
            font-size: 24px;
        }

        nav a {
            color: #fff;
            text-decoration: none;
            margin-left: 20px;
            font-weight: 500;
        }

        nav a:hover {
            text-decoration: underline;
        }

        .owner-actions {
            text-align: right;
            padding: 20px 30px;
        }

        .container {
            max-width: 1200px;
            margin: 40px auto;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
        }

        .room-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            overflow: hidden;
            transition: transform 0.3s;
        }

        .room-card:hover {
            transform: scale(1.03);
        }

        .room-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .room-content {
            padding: 15px;
        }

        .room-content h3 {
            color: #1E3D59;
            margin-bottom: 10px;
            font-size: 18px;
        }

        .room-content p {
            font-size: 14px;
            color: #333;
            margin-bottom: 6px;
        }

        .room-content .price {
            font-weight: bold;
            color: #F5C518;
            font-size: 16px;
        }

        .details-btn {
            display: inline-block;
            margin-top: 10px;
            padding: 8px 15px;
            background: #F5C518;
            color: #1E3D59;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
            transition: 0.3s;
        }

        .details-btn:hover {
            background: #d4a812;
        }
    </style>
</head>
<body>

<header>
    <h1>Rental Nest</h1>
    <nav>
        <a href="home.jsp">Browse Rooms</a>
        <a href="ListRoom.jsp">List Your Room</a>
        <a href="myBookings.jsp">My Bookings</a>
        <a href="LogoutServlet">Logout</a>
    </nav>
</header>

<!-- Owner-only action button -->
<div class="owner-actions">
    <a href="ManageBookings.jsp" class="details-btn">View Booking Requests</a>
</div>


<!-- Room list display -->
<div class="container">
    <% if (rooms.isEmpty()) { %>
        <p style="grid-column: 1/-1; text-align:center; color:#333; font-size:18px;">
            No rooms available at the moment.
        </p>
    <% } else {
        for (Room room : rooms) {
    %>
        <div class="room-card">
            <img src="<%= room.getImageUrl() %>" alt="Room Image">
            <div class="room-content">
                <h3><%= room.getTitle() %></h3>
                <p><strong>Location:</strong> <%= room.getLocation() %></p>
                <p class="price">₹<%= room.getPrice() %> / month</p>
                <a href="roomDetails.jsp?roomId=<%= room.getId() %>" class="details-btn">View Details</a>
            </div>
        </div>
    <%  }
    } %>
</div>

</body>
</html>
