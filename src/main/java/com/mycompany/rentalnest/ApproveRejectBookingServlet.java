package com.mycompany.rentalnest;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ApproveRejectBookingServlet")
public class ApproveRejectBookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BookingDAO bookingDAO;

    public void init() {
        bookingDAO = new BookingDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String bookingIdStr = request.getParameter("bookingId");
        String action = request.getParameter("action");

        if (bookingIdStr != null && action != null) {
            int bookingId = Integer.parseInt(bookingIdStr);
            bookingDAO.updateBookingStatus(bookingId, action);
        }

        response.sendRedirect("ownerBookings.jsp");
    }
}
