<%@ page import="com.mycompany.rentalnest.BookingDAO, com.mycompany.rentalnest.Booking" %>
<%@ page import="java.util.List" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    if(userEmail == null){
        response.sendRedirect("login.html");
        return;
    }

    BookingDAO bookingDAO = new BookingDAO();
    List<Booking> myBookings = bookingDAO.getBookingsByUser(userEmail);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Rental Nest | My Bookings</title>
<style>
    body { font-family: 'Segoe UI', sans-serif; margin: 0; background: #f4f4f4; }
    header { background: #1E3D59; color: #fff; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
    header h1 { font-size: 22px; }
    nav a { color: #fff; margin-left: 20px; text-decoration: none; }
    nav a:hover { text-decoration: underline; }

    .container { max-width: 900px; margin: 30px auto; padding: 20px; background: #fff; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
    h2 { margin-bottom: 20px; color: #1E3D59; }
    table { width: 100%; border-collapse: collapse; }
    th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: left; }
    th { background: #1E3D59; color: #fff; }
    tr:hover { background: #f9f9f9; }

    .status { font-weight: bold; }
    .Pending { color: #FFA500; }
    .Approved { color: #4CAF50; }
    .Rejected { color: #F44336; }

    .btn-cancel {
        background: #F44336;
        color: white;
        padding: 6px 12px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 14px;
    }
    .btn-cancel:hover { background: #d32f2f; }
</style>
</head>
<body>
<header>
    <h1>Rental Nest</h1>
    <nav>
        <a href="home.jsp">Browse Rooms</a>
        <a href="ListRoom.jsp">List Room</a>
        <a href="myBookings.jsp">My Bookings</a>
        <a href="LogoutServlet">Logout</a>
    </nav>
</header>

<div class="container">
    <h2>My Booking Requests</h2>

    <table>
    <tr>
        <th>Room</th>
        <th>Status</th>
        <th>Requested On</th>
        <th>Action</th>
    </tr>

    <%
    for(Booking b : myBookings) {
    %>
    <tr>
        <td><%= b.getRoomTitle() %></td>
        <td class="status <%= b.getStatus() %>"><%= b.getStatus() %></td>
        <td><%= b.getRequestDate() %></td>
        <td>
            <% if("Pending".equals(b.getStatus())) { %>
                <form action="CancelBookingServlet" method="post" style="display:inline;">
                    <input type="hidden" name="bookingId" value="<%= b.getId() %>">
                    <button type="submit" class="btn-cancel">Cancel</button>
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
</div>
</body>
</html>
