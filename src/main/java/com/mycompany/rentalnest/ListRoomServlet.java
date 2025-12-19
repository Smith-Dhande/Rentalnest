package com.mycompany.rentalnest;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;

@WebServlet("/ListRoomServlet")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 1, // 1MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 20    // 20MB
)
public class ListRoomServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private RoomDAO roomDAO;

    public void init() {
        roomDAO = new RoomDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if user is logged in
        String ownerEmail = (String) request.getSession().getAttribute("userEmail");
        if (ownerEmail == null) {
            response.sendRedirect("login.html");
            return;
        }

        // Form parameters
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String location = request.getParameter("location");
        int capacity = Integer.parseInt(request.getParameter("capacity"));
        double price = Double.parseDouble(request.getParameter("price"));
        String facilities = request.getParameter("facilities");

        // Handle file upload
        Part filePart = request.getPart("image");
        String fileName = Path.of(filePart.getSubmittedFileName()).getFileName().toString();

        // Create uploads directory inside webapp if not exists
        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir(); // Create directory
        }

        // Save the uploaded file
        File file = new File(uploadDir, fileName);
        try (InputStream fileContent = filePart.getInputStream()) {
            Files.copy(fileContent, file.toPath());
        } catch (Exception e) {
            e.printStackTrace();
        }

        String imageUrl = "uploads/" + fileName; // Path to store in DB

        // Create Room object
        Room room = new Room(ownerEmail, title, description, location, capacity, price, facilities, imageUrl);

        boolean success = roomDAO.insertRoom(room);

        // Response
        response.setContentType("text/html");
        if (success) {
            response.getWriter().println("<h3 style='color:green;'>Room listed successfully! <a href='home.jsp'>Browse Rooms</a></h3>");
        } else {
            response.getWriter().println("<h3 style='color:red;'>Failed to list room. Try again.</h3>");
            request.getRequestDispatcher("ListRoom.jsp").include(request, response);
        }
    }
}
