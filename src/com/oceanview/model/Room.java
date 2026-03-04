package com.oceanview.model;

public class Room {

    private int roomId;
    private String type;
    private int number;
    private double pricePerNight;

    public Room() {}

    public Room(int roomId, String type, int number, double pricePerNight) {
        this.roomId = roomId;
        this.type = type;
        this.number = number;
        this.pricePerNight = pricePerNight;
    }

    public int getRoomId() { return roomId; }
    public void setRoomId(int roomId) { this.roomId = roomId; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public int getNumber() { return number; }
    public void setNumber(int number) { this.number = number; }

    public double getPricePerNight() { return pricePerNight; }
    public void setPricePerNight(double pricePerNight) { this.pricePerNight = pricePerNight; }
}