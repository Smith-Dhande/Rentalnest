package com.mycompany.rentalnest;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/requestBooking")
public class RequestBookingServlet extends HttpServlet {
    private BookingDAO bookingDAO;

    public void init() {
        bookingDAO = new BookingDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String userEmail = (String) session.getAttribute("userEmail");
        int roomId = Integer.parseInt(request.getParameter("roomId"));

        if (userEmail == null) {
            response.sendRedirect("login.html");
            return;
        }

        boolean success = bookingDAO.requestBooking(roomId, userEmail);
        if (success) {
            response.sendRedirect("myBookings.jsp");
        } else {
            response.getWriter().println("<h3 style='color:red;'>Failed to request booking. Try again!</h3>");
        }
    }
}
