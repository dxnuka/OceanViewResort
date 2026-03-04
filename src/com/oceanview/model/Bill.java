package com.oceanview.model;

import java.sql.Date;
import java.sql.Timestamp;

public class Bill {

    private int billId;
    private int reservationId;
    private int customerId;
    private String customerName;
    private int roomNumber;
    private double totalAmount;
    private double additionalCharges; // extra charges if any
    private double ratePerNight;      // room rate
    private int nights;               // number of nights
    private Date checkIn;             // check-in date
    private Date checkOut;            // check-out date
    private String status;            // PAID or UNPAID
    private Timestamp createdAt;

    public Bill() {}

    // Getters and Setters
    public int getBillId() { return billId; }
    public void setBillId(int billId) { this.billId = billId; }

    public int getReservationId() { return reservationId; }
    public void setReservationId(int reservationId) { this.reservationId = reservationId; }

    public int getCustomerId() { return customerId; }
    public void setCustomerId(int customerId) { this.customerId = customerId; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public int getRoomNumber() { return roomNumber; }
    public void setRoomNumber(int roomNumber) { this.roomNumber = roomNumber; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public double getAdditionalCharges() { return additionalCharges; }
    public void setAdditionalCharges(double additionalCharges) { this.additionalCharges = additionalCharges; }

    public double getRatePerNight() { return ratePerNight; }
    public void setRatePerNight(double ratePerNight) { this.ratePerNight = ratePerNight; }

    public int getNights() { return nights; }
    public void setNights(int nights) { this.nights = nights; }

    public Date getCheckIn() { return checkIn; }
    public void setCheckIn(Date checkIn) { this.checkIn = checkIn; }

    public Date getCheckOut() { return checkOut; }
    public void setCheckOut(Date checkOut) { this.checkOut = checkOut; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}