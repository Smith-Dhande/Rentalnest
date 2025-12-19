package com.mycompany.rentalnest;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    private final String jdbcURL = "jdbc:mysql://localhost:3306/rentalnest";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "Anushka#1";

    public BookingDAO() {
        // Default constructor
    }

    // Establish JDBC connection
    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    /**
     * Request a room booking by a user
     */
    public boolean requestBooking(int roomId, String userEmail) {
        String sql = "INSERT INTO bookings (room_id, requester_email) VALUES (?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, roomId);
            ps.setString(2, userEmail);

            return ps.executeUpdate() > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace(); // Replace with proper logging if needed
        }
        return false;
    }

    /**
     * Get all bookings made by a specific user
     */
    public List<Booking> getBookingsByUser(String userEmail) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.*, r.title, r.id AS room_id " +
                     "FROM bookings b " +
                     "JOIN rooms r ON b.room_id = r.id " +
                     "WHERE b.requester_email = ? " +
                     "ORDER BY b.request_date DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, userEmail);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Booking booking = new Booking(
                    rs.getInt("id"),
                    rs.getInt("room_id"),
                    rs.getString("requester_email"),
                    rs.getString("status"),
                    rs.getTimestamp("request_date"),
                    rs.getString("title")
                );
                bookings.add(booking);
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return bookings;
    }

    /**
     * Get all booking requests for rooms owned by a specific owner
     */
    public List<Booking> getBookingsForOwner(String ownerEmail) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.id, r.title, b.requester_email, b.status, b.request_date " +
                     "FROM bookings b " +
                     "JOIN rooms r ON b.room_id = r.id " +
                     "WHERE r.owner_email = ? " +
                     "ORDER BY b.request_date DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, ownerEmail);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Booking booking = new Booking();
                booking.setId(rs.getInt("id"));
                booking.setRoomTitle(rs.getString("title"));
                booking.setRequesterEmail(rs.getString("requester_email"));
                booking.setStatus(rs.getString("status"));
                booking.setRequestDate(rs.getTimestamp("request_date"));
                bookings.add(booking);
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return bookings;
    }

    /**
     * Update the status of a booking (approve or reject)
     */
    public boolean updateBookingStatus(int bookingId, String status) {
        String sql = "UPDATE bookings SET status = ? WHERE id = ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, bookingId);

            return ps.executeUpdate() > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return false;
    }

    /**
     * Delete a booking (used to cancel a request)
     */
    public boolean deleteBooking(int bookingId) {
        String sql = "DELETE FROM bookings WHERE id = ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, bookingId);
            return ps.executeUpdate() > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return false;
    }
}
