package com.mycompany.rentalnest;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/rentalnest";
    private String jdbcUsername = "root";
    private String jdbcPassword = "Anushka#1";

    // SQL queries
    private static final String INSERT_USER_SQL = "INSERT INTO users (name, email, phone, password) VALUES (?, ?, ?, ?)";
    private static final String VALIDATE_USER_SQL = "SELECT * FROM users WHERE email=? AND password=?";
    private static final String GET_USER_BY_EMAIL_SQL = "SELECT * FROM users WHERE email=?";

    // Get database connection
    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // Insert a new user (registration)
    public boolean insertUser(User user) {
        boolean result = false;
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(INSERT_USER_SQL)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getPassword()); // ⚠ Hash in production

            result = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // Validate user login
    public boolean validateUser(String email, String password) {
        boolean result = false;
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(VALIDATE_USER_SQL)) {

            ps.setString(1, email);
            ps.setString(2, password); // ⚠ Compare hashed password in production

            try (ResultSet rs = ps.executeQuery()) {
                result = rs.next();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    // Get user by email
    public User getUserByEmail(String email) {
        User user = null;
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(GET_USER_BY_EMAIL_SQL)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    user = new User(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("phone"),
                        rs.getString("password")
                    );
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
}
