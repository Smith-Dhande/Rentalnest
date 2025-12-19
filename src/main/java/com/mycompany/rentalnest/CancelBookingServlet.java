package com.mycompany.rentalnest;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/CancelBookingServlet")
public class CancelBookingServlet extends HttpServlet {
    private BookingDAO bookingDAO;

    @Override
    public void init() {
        bookingDAO = new BookingDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String bookingIdStr = request.getParameter("bookingId");
        if (bookingIdStr != null) {
            int bookingId = Integer.parseInt(bookingIdStr);
            bookingDAO.deleteBooking(bookingId); // We'll add this method in BookingDAO
        }
        response.sendRedirect("myBookings.jsp");
    }
}
