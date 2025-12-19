package com.mycompany.rentalnest;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    // Database credentials
    private final String jdbcURL = "jdbc:mysql://localhost:3306/rentalnest";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "Anushka#1";

    // Establish DB connection
    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    /**
     * Insert a new room into the database
     * @param room Room object to insert
     * @return true if insert was successful, false otherwise
     */
    public boolean insertRoom(Room room) {
        String sql = "INSERT INTO rooms (owner_email, title, description, location, capacity, price, facilities, image_url) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, room.getOwnerEmail());
            ps.setString(2, room.getTitle());
            ps.setString(3, room.getDescription());
            ps.setString(4, room.getLocation());
            ps.setInt(5, room.getCapacity());
            ps.setDouble(6, room.getPrice());
            ps.setString(7, room.getFacilities());
            ps.setString(8, room.getImageUrl());

            return ps.executeUpdate() > 0;

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return false;
    }

    /**
     * Get all rooms from the database, ordered by latest
     * @return List of Room objects
     */
    public List<Room> getAllRooms() {
        List<Room> rooms = new ArrayList<>();
        String sql = "SELECT * FROM rooms ORDER BY created_at DESC";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                rooms.add(new Room(
                        rs.getInt("id"),
                        rs.getString("owner_email"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("location"),
                        rs.getInt("capacity"),
                        rs.getDouble("price"),
                        rs.getString("facilities"),
                        rs.getString("image_url")
                ));
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return rooms;
    }

    /**
     * Get a single room by its ID
     * @param id Room ID
     * @return Room object if found, null otherwise
     */
    public Room getRoomById(int id) {
        Room room = null;
        String sql = "SELECT * FROM rooms WHERE id = ?";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    room = new Room(
                            rs.getInt("id"),
                            rs.getString("owner_email"),
                            rs.getString("title"),
                            rs.getString("description"),
                            rs.getString("location"),
                            rs.getInt("capacity"),
                            rs.getDouble("price"),
                            rs.getString("facilities"),
                            rs.getString("image_url")
                    );
                }
            }

        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }

        return room;
    }
}
