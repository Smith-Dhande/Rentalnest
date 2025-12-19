package com.mycompany.rentalnest;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateBookingServlet")
public class UpdateBookingServlet extends HttpServlet {
    private BookingDAO bookingDAO;

    @Override
    public void init() {
        bookingDAO = new BookingDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String bookingIdStr = request.getParameter("bookingId");
        String action = request.getParameter("action");

        if (bookingIdStr != null && action != null) {
            int bookingId = Integer.parseInt(bookingIdStr);

            if ("approve".equals(action)) {
                bookingDAO.updateBookingStatus(bookingId, "Approved");
            } else if ("reject".equals(action)) {
                bookingDAO.updateBookingStatus(bookingId, "Rejected");
            }
        }
        response.sendRedirect("manageRequests.jsp");
    }
}
