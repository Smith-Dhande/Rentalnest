/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.rentalnest;



public class Room {
    private int id;
    private String ownerEmail;
    private String title;
    private String description;
    private String location;
    private int capacity;
    private double price;
    private String facilities;
    private String imageUrl;

    public Room() {}

    public Room(String ownerEmail, String title, String description, String location,
                int capacity, double price, String facilities, String imageUrl) {
        this.ownerEmail = ownerEmail;
        this.title = title;
        this.description = description;
        this.location = location;
        this.capacity = capacity;
        this.price = price;
        this.facilities = facilities;
        this.imageUrl = imageUrl;
    }

    public Room(int id, String ownerEmail, String title, String description, String location,
                int capacity, double price, String facilities, String imageUrl) {
        this.id = id;
        this.ownerEmail = ownerEmail;
        this.title = title;
        this.description = description;
        this.location = location;
        this.capacity = capacity;
        this.price = price;
        this.facilities = facilities;
        this.imageUrl = imageUrl;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getOwnerEmail() { return ownerEmail; }
    public void setOwnerEmail(String ownerEmail) { this.ownerEmail = ownerEmail; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }
    public int getCapacity() { return capacity; }
    public void setCapacity(int capacity) { this.capacity = capacity; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public String getFacilities() { return facilities; }
    public void setFacilities(String facilities) { this.facilities = facilities; }
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
}
