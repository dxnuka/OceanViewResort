package com.oceanview.dao;

import com.oceanview.database.DBConnection;
import com.oceanview.model.Reservation;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDAO {

    public boolean isRoomAvailable(int roomId, Date checkIn, Date checkOut) {
        String sql = "SELECT * FROM reservations " +
                "WHERE room_id=? AND status='APPROVED' " +
                "AND (? < check_out AND ? > check_in)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, roomId);
            ps.setDate(2, checkIn);
            ps.setDate(3, checkOut);

            try (ResultSet rs = ps.executeQuery()) {
                return !rs.next();
            }

        } catch (SQLException e) {
            System.err.println("ERROR in isRoomAvailable: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public void createReservation(int userId, int roomId, Date checkIn, Date checkOut) {
        String sql = "INSERT INTO reservations(user_id, room_id, check_in, check_out, status) " +
                "VALUES (?, ?, ?, ?, 'PENDING')";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, roomId);
            ps.setDate(3, checkIn);
            ps.setDate(4, checkOut);

            int affected = ps.executeUpdate();
            System.out.println("DEBUG: createReservation affected rows = " + affected);

        } catch (SQLException e) {
            System.err.println("ERROR in createReservation: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public void updateStatus(int reservationId, String status, String message) {
        String sql = "UPDATE reservations SET status=?, message=? WHERE reservation_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setString(2, message);
            ps.setInt(3, reservationId);

            int affected = ps.executeUpdate();
            System.out.println("DEBUG: updateStatus affected rows = " + affected);

        } catch (SQLException e) {
            System.err.println("ERROR in updateStatus: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public List<Reservation> getReservationsByUser(int userId) {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT r.*, rm.number FROM reservations r " +
                "JOIN rooms rm ON r.room_id = rm.room_id " +
                "WHERE r.user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Reservation res = new Reservation();
                    res.setReservationId(rs.getInt("reservation_id"));
                    res.setUserId(rs.getInt("user_id"));
                    res.setRoomId(rs.getInt("room_id"));
                    res.setRoomNumber(rs.getInt("number"));
                    res.setCheckIn(rs.getDate("check_in"));
                    res.setCheckOut(rs.getDate("check_out"));
                    res.setStatus(rs.getString("status"));
                    res.setMessage(rs.getString("message"));
                    list.add(res);
                }
            }

        } catch (SQLException e) {
            System.err.println("ERROR in getReservationsByUser: " + e.getMessage());
            e.printStackTrace();
        }

        System.out.println("DEBUG: getReservationsByUser returned " + list.size() + " reservations");
        return list;
    }

    public List<Reservation> getAllReservationsWithGuestAndRoom() {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT r.reservation_id, r.user_id, r.room_id, r.check_in, r.check_out, " +
                "r.status, r.message, u.first_name, u.last_name, rm.number " +
                "FROM reservations r " +
                "LEFT JOIN users u ON r.user_id = u.user_id " +
                "LEFT JOIN rooms rm ON r.room_id = rm.room_id";

        System.out.println("DEBUG: Running SQL for staff dashboard");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            int count = 0;
            while (rs.next()) {
                count++;
                Reservation res = new Reservation();
                res.setReservationId(rs.getInt("reservation_id"));
                res.setUserId(rs.getInt("user_id"));
                res.setRoomId(rs.getInt("room_id"));
                res.setRoomNumber(rs.getInt("number"));
                res.setCheckIn(rs.getDate("check_in"));
                res.setCheckOut(rs.getDate("check_out"));
                res.setStatus(rs.getString("status"));
                res.setMessage(rs.getString("message"));
                String firstName = rs.getString("first_name");
                String lastName = rs.getString("last_name");
                res.setGuestName(((firstName != null) ? firstName : "") + " " + ((lastName != null) ? lastName : "").trim());
                list.add(res);
            }

            System.out.println("DEBUG: getAllReservationsWithGuestAndRoom fetched " + count + " reservations");

        } catch (SQLException e) {
            System.err.println("ERROR in getAllReservationsWithGuestAndRoom: " + e.getMessage());
            e.printStackTrace();
        }

        return list;
    }
}