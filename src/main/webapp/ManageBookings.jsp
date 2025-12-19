<%@ page import="com.mycompany.rentalnest.BookingDAO, com.mycompany.rentalnest.Booking" %>
<%@ page import="java.util.List" %>
<%
    String ownerEmail = (String) session.getAttribute("userEmail");
    if(ownerEmail == null){
        response.sendRedirect("login.html");
        return;
    }

    BookingDAO bookingDAO = new BookingDAO();
List<Booking> bookings = bookingDAO.getBookingsForOwner(ownerEmail);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Manage Bookings</title>
<style>
    body { font-family: 'Segoe UI', sans-serif; margin: 20px; background: #f4f4f4; }
    table { width: 100%; border-collapse: collapse; background: #fff; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
    th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: left; }
    th { background: #1E3D59; color: #fff; }
    .btn { padding: 6px 12px; border: none; border-radius: 6px; cursor: pointer; }
    .approve { background: #4CAF50; color: #fff; }
    .reject { background: #F44336; color: #fff; }
</style>
</head>
<body>
<h2>Manage Booking Requests</h2>

<table>
<tr>
    <th>Room</th>
    <th>Requester</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<%
for(Booking b : bookings) {
%>
<tr>
    <td><%= b.getRoomTitle() %></td>
    <td><%= b.getRequesterEmail() %></td>
    <td><%= b.getStatus() %></td>
    <td>
        <% if(b.getStatus().equals("Pending")) { %>
            <form style="display:inline;" action="updateBookingStatus" method="post">
                <input type="hidden" name="bookingId" value="<%= b.getId() %>">
                <button type="submit" name="status" value="Approved" class="btn approve">Approve</button>
                <button type="submit" name="status" value="Rejected" class="btn reject">Reject</button>
            </form>
        <% } else { %>
            -
        <% } %>
    </td>
</tr>
<%
}
%>
</table>
</body>
</html>
