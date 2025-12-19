<%@ page import="com.mycompany.rentalnest.RoomDAO, com.mycompany.rentalnest.Room" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    if(userEmail == null){
        response.sendRedirect("login.html");
        return;
    }

    int roomId = Integer.parseInt(request.getParameter("roomId"));
    RoomDAO roomDAO = new RoomDAO();
    Room room = roomDAO.getRoomById(roomId);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Rental Nest | Room Details</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f4f4; margin: 0; padding: 0; }
        header { background: #1E3D59; color: #fff; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        header h1 { font-size: 24px; }
        nav a { color: #fff; text-decoration: none; margin-left: 20px; font-weight: 500; }
        nav a:hover { text-decoration: underline; }

        .container { max-width: 800px; margin: 40px auto; background: #fff; padding: 20px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .room-image { width: 100%; max-height: 400px; object-fit: cover; border-radius: 12px; }
        h2 { color: #1E3D59; margin-top: 20px; }
        p { font-size: 16px; color: #333; margin-bottom: 10px; }
        .price { color: #F5C518; font-weight: bold; font-size: 18px; }
        .request-btn { margin-top: 20px; padding: 12px 25px; background: #F5C518; color: #1E3D59; border: none; border-radius: 6px; cursor: pointer; font-weight: bold; font-size: 16px; transition: 0.3s; }
        .request-btn:hover { background: #d4a812; }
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

<div class="container">
    <img class="room-image" src="<%= room.getImageUrl() %>" alt="Room Image">
    <h2><%= room.getTitle() %></h2>
    <p><strong>Owner:</strong> <%= room.getOwnerEmail() %></p>
    <p><strong>Location:</strong> <%= room.getLocation() %></p>
    <p><strong>Capacity:</strong> <%= room.getCapacity() %> persons</p>
    <p class="price">₹<%= room.getPrice() %> / month</p>
    <p><strong>Facilities:</strong> <%= room.getFacilities() %></p>
    <p><strong>Description:</strong> <%= room.getDescription() %></p>

    <form action="requestBooking" method="post">
    <input type="hidden" name="roomId" value="<%= room.getId() %>">
    <button type="submit" class="request-btn">Request to Rent</button>
</form>

</div>

</body>
</html>
