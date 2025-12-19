package com.mycompany.rentalnest;

import java.sql.Timestamp;

public class Booking {
    private int id;
    private int roomId;
    private String requesterEmail;
    private String status;
    private Timestamp requestDate;
    private String roomTitle; // For display purpose

    public Booking() {
        // empty constructor
    }

    public Booking(int id, int roomId, String requesterEmail, String status, Timestamp requestDate, String roomTitle) {
        this.id = id;
        this.roomId = roomId;
        this.requesterEmail = requesterEmail;
        this.status = status;
        this.requestDate = requestDate;
        this.roomTitle = roomTitle;
    }

    // Getters
    public int getId() {
        return id;
    }

    public int getRoomId() {
        return roomId;
    }

    public String getRequesterEmail() {
        return requesterEmail;
    }

    public String getStatus() {
        return status;
    }

    public Timestamp getRequestDate() {
        return requestDate;
    }

    public String getRoomTitle() {
        return roomTitle;
    }

    // Setters
    public void setId(int id) {
        this.id = id;
    }

    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }

    public void setRequesterEmail(String requesterEmail) {
        this.requesterEmail = requesterEmail;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setRequestDate(Timestamp requestDate) {
        this.requestDate = requestDate;
    }

    public void setRoomTitle(String roomTitle) {
        this.roomTitle = roomTitle;
    }
}
