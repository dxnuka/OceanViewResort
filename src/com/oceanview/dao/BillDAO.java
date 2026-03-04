package com.oceanview.dao;

import com.oceanview.database.DBConnection;
import com.oceanview.model.Bill;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BillDAO {

    // ✅ Create bill with full pricing breakdown
    public int createBill(int reservationId,
                          int userId,
                          long nights,
                          double ratePerNight,
                          double additionalCharges,
                          double totalAmount) {

        int billId = 0;

        String sql = "INSERT INTO bills " +
                "(reservation_id, customer_id, nights, rate_per_night, additional_charges, total_amount, status, created_at) " +
                "VALUES (?, ?, ?, ?, ?, ?, 'UNPAID', NOW())";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, reservationId);
            ps.setInt(2, userId);
            ps.setLong(3, nights);
            ps.setDouble(4, ratePerNight);
            ps.setDouble(5, additionalCharges);
            ps.setDouble(6, totalAmount);

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                billId = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return billId;
    }

    // ✅ Prevent duplicate bills
    public boolean billExistsForReservation(int reservationId) {
        String sql = "SELECT bill_id FROM bills WHERE reservation_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reservationId);
            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    // ✅ Get bill by BILL ID
    public Bill getBillById(int billId) {

        String sql = "SELECT b.*, r.check_in, r.check_out, r.user_id, " +
                "rm.number, rm.price_per_night, " +
                "u.first_name, u.last_name " +
                "FROM bills b " +
                "JOIN reservations r ON b.reservation_id = r.reservation_id " +
                "JOIN rooms rm ON r.room_id = rm.room_id " +
                "JOIN users u ON b.customer_id = u.id " +
                "WHERE b.bill_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, billId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                Bill bill = new Bill();

                bill.setBillId(rs.getInt("bill_id"));
                bill.setReservationId(rs.getInt("reservation_id"));
                bill.setCustomerId(rs.getInt("customer_id"));

                bill.setCustomerName(
                        (rs.getString("first_name") != null ? rs.getString("first_name") : "") +
                                " " +
                                (rs.getString("last_name") != null ? rs.getString("last_name") : "")
                );

                bill.setRoomNumber(rs.getInt("number"));
                bill.setRatePerNight(rs.getDouble("rate_per_night"));
                bill.setCheckIn(rs.getDate("check_in"));
                bill.setCheckOut(rs.getDate("check_out"));

                int nights = rs.getInt("nights");
                if (nights <= 0) nights = 1;
                bill.setNights(nights);

                bill.setAdditionalCharges(rs.getDouble("additional_charges"));
                bill.setTotalAmount(rs.getDouble("total_amount"));
                bill.setStatus(rs.getString("status"));
                bill.setCreatedAt(rs.getTimestamp("created_at"));

                return bill;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // ✅ Staff view all bills
    public List<Bill> getAllBills(String statusFilter) {

        List<Bill> list = new ArrayList<>();

        String sql = "SELECT b.*, u.first_name, u.last_name, r.reservation_id, rm.number " +
                "FROM bills b " +
                "JOIN users u ON b.customer_id = u.id " +
                "JOIN reservations r ON b.reservation_id = r.reservation_id " +
                "JOIN rooms rm ON r.room_id = rm.room_id ";

        if (statusFilter != null && !statusFilter.isEmpty()) {
            sql += " WHERE b.status = ? ";
        }

        sql += " ORDER BY b.created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            if (statusFilter != null && !statusFilter.isEmpty()) {
                ps.setString(1, statusFilter);
            }

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Bill bill = new Bill();
                bill.setBillId(rs.getInt("bill_id"));
                bill.setReservationId(rs.getInt("reservation_id"));
                bill.setCustomerId(rs.getInt("customer_id"));
                bill.setCustomerName(rs.getString("first_name") + " " + rs.getString("last_name"));
                bill.setRoomNumber(rs.getInt("number"));
                bill.setTotalAmount(rs.getDouble("total_amount"));
                bill.setStatus(rs.getString("status"));
                bill.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(bill);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public void updateBillStatus(int billId, String status) {
        String sql = "UPDATE bills SET status = ? WHERE bill_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, billId);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}