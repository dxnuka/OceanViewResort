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
            ps.executeUpdate();

        } catch (SQLException e) {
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
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public Integer getBillIdByReservation(int reservationId) {
        String sql = "SELECT bill_id FROM bills WHERE reservation_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reservationId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int billId = rs.getInt("bill_id");
                    return rs.wasNull() ? null : billId;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Reservation> getReservationsByUser(int userId) {
        List<Reservation> list = new ArrayList<>();

        String sql = "SELECT r.*, rm.number, rm.type, b.bill_id " +
                "FROM reservations r " +
                "JOIN rooms rm ON r.room_id = rm.room_id " +
                "LEFT JOIN bills b ON r.reservation_id = b.reservation_id " +
                "WHERE r.user_id=? ORDER BY r.created_at DESC";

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
                    res.setRoomType(rs.getString("type"));
                    res.setCheckIn(rs.getDate("check_in"));
                    res.setCheckOut(rs.getDate("check_out"));
                    res.setStatus(rs.getString("status"));
                    res.setMessage(rs.getString("message"));
                    res.setCreatedAt(rs.getTimestamp("created_at"));

                    int billId = rs.getInt("bill_id");
                    if (rs.wasNull()) {
                        res.setBillId(null);
                    } else {
                        res.setBillId(billId);
                    }

                    list.add(res);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<Reservation> getAllReservationsWithGuestAndRoom() {
        List<Reservation> list = new ArrayList<>();

        String sql = "SELECT r.*, rm.number, rm.type, u.first_name, u.last_name, b.bill_id " +
                "FROM reservations r " +
                "LEFT JOIN users u ON r.user_id = u.id " +
                "LEFT JOIN rooms rm ON r.room_id = rm.room_id " +
                "LEFT JOIN bills b ON r.reservation_id = b.reservation_id " +
                "ORDER BY r.created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Reservation res = new Reservation();
                res.setReservationId(rs.getInt("reservation_id"));
                res.setUserId(rs.getInt("user_id"));
                res.setRoomId(rs.getInt("room_id"));
                res.setRoomNumber(rs.getInt("number"));
                res.setRoomType(rs.getString("type"));
                res.setCheckIn(rs.getDate("check_in"));
                res.setCheckOut(rs.getDate("check_out"));
                res.setStatus(rs.getString("status"));
                res.setMessage(rs.getString("message"));
                res.setCreatedAt(rs.getTimestamp("created_at"));

                res.setGuestName(
                        (rs.getString("first_name") != null ? rs.getString("first_name") : "") +
                                " " +
                                (rs.getString("last_name") != null ? rs.getString("last_name") : "")
                );

                int billId = rs.getInt("bill_id");
                if (rs.wasNull()) {
                    res.setBillId(null);
                } else {
                    res.setBillId(billId);
                }

                list.add(res);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<Reservation> getReservationsByStatus(String status) {
        List<Reservation> list = new ArrayList<>();

        String sql = "SELECT r.*, rm.number, rm.type, u.first_name, u.last_name, b.bill_id " +
                "FROM reservations r " +
                "LEFT JOIN users u ON r.user_id = u.id " +
                "LEFT JOIN rooms rm ON r.room_id = rm.room_id " +
                "LEFT JOIN bills b ON r.reservation_id = b.reservation_id " +
                "WHERE r.status=? ORDER BY r.created_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {

                    Reservation res = new Reservation();
                    res.setReservationId(rs.getInt("reservation_id"));
                    res.setUserId(rs.getInt("user_id"));
                    res.setRoomId(rs.getInt("room_id"));
                    res.setRoomNumber(rs.getInt("number"));
                    res.setRoomType(rs.getString("type"));
                    res.setCheckIn(rs.getDate("check_in"));
                    res.setCheckOut(rs.getDate("check_out"));
                    res.setStatus(rs.getString("status"));
                    res.setMessage(rs.getString("message"));
                    res.setCreatedAt(rs.getTimestamp("created_at"));

                    res.setGuestName(
                            (rs.getString("first_name") != null ? rs.getString("first_name") : "") +
                                    " " +
                                    (rs.getString("last_name") != null ? rs.getString("last_name") : "")
                    );

                    int billId = rs.getInt("bill_id");
                    if (rs.wasNull()) {
                        res.setBillId(null);
                    } else {
                        res.setBillId(billId);
                    }

                    list.add(res);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public Reservation getReservationById(int reservationId) {

        String sql = "SELECT r.*, rm.number, rm.type, u.first_name, u.last_name, b.bill_id " +
                "FROM reservations r " +
                "LEFT JOIN rooms rm ON r.room_id = rm.room_id " +
                "LEFT JOIN users u ON r.user_id = u.id " +
                "LEFT JOIN bills b ON r.reservation_id = b.reservation_id " +
                "WHERE r.reservation_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reservationId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Reservation res = new Reservation();
                    res.setReservationId(rs.getInt("reservation_id"));
                    res.setUserId(rs.getInt("user_id"));
                    res.setRoomId(rs.getInt("room_id"));
                    res.setRoomNumber(rs.getInt("number"));
                    res.setRoomType(rs.getString("type"));
                    res.setCheckIn(rs.getDate("check_in"));
                    res.setCheckOut(rs.getDate("check_out"));
                    res.setStatus(rs.getString("status"));
                    res.setMessage(rs.getString("message"));
                    res.setCreatedAt(rs.getTimestamp("created_at"));

                    res.setGuestName(
                            (rs.getString("first_name") != null ? rs.getString("first_name") : "") +
                                    " " +
                                    (rs.getString("last_name") != null ? rs.getString("last_name") : "")
                    );

                    int billId = rs.getInt("bill_id");
                    if (rs.wasNull()) {
                        res.setBillId(null);
                    } else {
                        res.setBillId(billId);
                    }

                    return res;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }
}