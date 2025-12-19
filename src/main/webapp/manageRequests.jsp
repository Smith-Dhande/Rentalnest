<%@ page import="com.mycompany.rentalnest.BookingDAO, com.mycompany.rentalnest.Booking" %>
<%@ page import="java.util.List" %>
<%
    String ownerEmail = (String) session.getAttribute("userEmail");
    if(ownerEmail == null){
        response.sendRedirect("login.html");
        return;
    }

    BookingDAO bookingDAO = new BookingDAO();
    List<Booking> ownerRequests = bookingDAO.getBookingsForOwner(ownerEmail);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Manage Requests</title>
<style>
    body { font-family: 'Segoe UI', sans-serif; margin: 0; background: #f4f4f4; }
    header { background: #1E3D59; color: #fff; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
    header h1 { font-size: 22px; }
    nav a { color: #fff; margin-left: 20px; text-decoration: none; }
    nav a:hover { text-decoration: underline; }

    .container { max-width: 1000px; margin: 30px auto; padding: 20px; background: #fff; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
    h2 { margin-bottom: 20px; color: #1E3D59; }
    table { width: 100%; border-collapse: collapse; }
    th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: left; }
    th { background: #1E3D59; color: #fff; }
    tr:hover { background: #f9f9f9; }

    .status { font-weight: bold; }
    .Pending { color: #FFA500; }
    .Approved { color: #4CAF50; }
    .Rejected { color: #F44336; }

    .btn { padding: 6px 12px; border: none; border-radius: 4px; cursor: pointer; font-size: 14px; }
    .btn-approve { background: #4CAF50; color: white; }
    .btn-reject { background: #F44336; color: white; }
    .btn-approve:hover { background: #388E3C; }
    .btn-reject:hover { background: #d32f2f; }
</style>
</head>
<body>
<header>
    <h1>Rental Nest</h1>
    <nav>
        <a href="home.jsp">Browse Rooms</a>
        <a href="ListRoom.jsp">List Room</a>
        <a href="manageRequests.jsp">Manage Requests</a>
        <a href="LogoutServlet">Logout</a>
    </nav>
</header>

<div class="container">
    <h2>Booking Requests for My Rooms</h2>

    <table>
    <tr>
        <th>Room</th>
        <th>Requester</th>
        <th>Status</th>
        <th>Requested On</th>
        <th>Action</th>
    </tr>

    <%
    for(Booking b : ownerRequests) {
    %>
    <tr>
        <td><%= b.getRoomTitle() %></td>
        <td><%= b.getRequesterEmail() %></td>
        <td class="status <%= b.getStatus() %>"><%= b.getStatus() %></td>
        <td><%= b.getRequestDate() %></td>
        <td>
            <% if("Pending".equals(b.getStatus())) { %>
                <form action="UpdateBookingServlet" method="post" style="display:inline;">
                    <input type="hidden" name="bookingId" value="<%= b.getId() %>">
                    <input type="hidden" name="action" value="approve">
                    <button type="submit" class="btn btn-approve">Approve</button>
                </form>
                <form action="UpdateBookingServlet" method="post" style="display:inline;">
                    <input type="hidden" name="bookingId" value="<%= b.getId() %>">
                    <input type="hidden" name="action" value="reject">
                    <button type="submit" class="btn btn-reject">Reject</button>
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
