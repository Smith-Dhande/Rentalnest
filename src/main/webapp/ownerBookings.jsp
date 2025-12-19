<%@ page import="java.util.*, com.mycompany.rentalnest.BookingDAO, com.mycompany.rentalnest.Booking" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String ownerEmail = (String) session.getAttribute("userEmail");
    if(ownerEmail == null){
        response.sendRedirect("login.html");
        return;
    }

    BookingDAO bookingDAO = new BookingDAO();
    List<Booking> bookings = bookingDAO.getRequestsByOwner(ownerEmail);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Rental Nest | Booking Requests</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f9f9f9; margin: 0; padding: 0; }
        header { background: #1E3D59; color: #fff; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        header h1 { font-size: 22px; }
        nav a { color: #fff; margin-left: 20px; text-decoration: none; }
        nav a:hover { text-decoration: underline; }

        .container { max-width: 900px; margin: 30px auto; padding: 20px; background: #fff; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: center; }
        th { background: #1E3D59; color: white; }
        tr:hover { background: #f1f1f1; }
        .btn { padding: 6px 12px; border: none; border-radius: 4px; cursor: pointer; }
        .approve { background: #4CAF50; color: white; }
        .reject { background: #F44336; color: white; }
    </style>
</head>
<body>
<header>
    <h1>Rental Nest - Owner Dashboard</h1>
    <nav>
        <a href="home.jsp">Browse Rooms</a>
        <a href="ListRoom.jsp">List Room</a>
        <a href="ownerBookings.jsp">Booking Requests</a>
        <a href="LogoutServlet">Logout</a>
    </nav>
</header>

<div class="container">
    <h2>Booking Requests for Your Rooms</h2>
    <%
        if (bookings.isEmpty()) {
    %>
        <p>No booking requests found.</p>
    <%
        } else {
    %>
    <table>
        <tr>
            <th>Room Title</th>
            <th>Requester Email</th>
            <th>Status</th>
            <th>Requested On</th>
            <th>Action</th>
        </tr>
        <%
            for (Booking booking : bookings) {
        %>
        <tr>
            <td><%= booking.getRoomTitle() %></td>
            <td><%= booking.getRequesterEmail() %></td>
            <td><%= booking.getStatus() %></td>
            <td><%= booking.getRequestDate() %></td>
            <td>
                <form action="ApproveRejectBookingServlet" method="post" style="display:inline;">
                    <input type="hidden" name="bookingId" value="<%= booking.getId() %>">
                    <input type="hidden" name="action" value="Approved">
                    <button type="submit" class="btn approve">Approve</button>
                </form>
                <form action="ApproveRejectBookingServlet" method="post" style="display:inline;">
                    <input type="hidden" name="bookingId" value="<%= booking.getId() %>">
                    <input type="hidden" name="action" value="Rejected">
                    <button type="submit" class="btn reject">Reject</button>
                </form>
            </td>
        </tr>
        <%
            }
        %>
    </table>
    <%
        }
    %>
</div>
</body>
</html>
