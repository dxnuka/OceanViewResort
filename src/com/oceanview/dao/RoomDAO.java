package com.oceanview.dao;

import com.oceanview.model.Room;
import com.oceanview.database.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoomDAO {

    public List<String> getAllRoomTypes() {
        List<String> types = new ArrayList<>();
        String sql = "SELECT DISTINCT type FROM rooms";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                types.add(rs.getString("type"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return types;
    }

    public Double getPriceByType(String type) {
        String sql = "SELECT price_per_night FROM rooms WHERE type=? LIMIT 1";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, type);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble("price_per_night");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    // Get available rooms between dates
    public List<Room> getAvailableRooms(String type, Date checkIn, Date checkOut) {
        List<Room> rooms = new ArrayList<>();
        String sql = "SELECT * FROM rooms r WHERE r.type=? " +
                "AND r.room_id NOT IN (" +
                " SELECT room_id FROM reservations " +
                " WHERE status='APPROVED' " +
                " AND (? < check_out AND ? > check_in)" +
                ")";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, type);
            ps.setDate(2, checkIn);
            ps.setDate(3, checkOut);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Room room = new Room();
                room.setRoomId(rs.getInt("room_id"));
                room.setType(rs.getString("type"));
                room.setNumber(rs.getInt("number"));
                room.setPricePerNight(rs.getDouble("price_per_night"));
                rooms.add(room);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return rooms;
    }

    // Get a single room by ID
    public Room getRoomById(int roomId) {
        String sql = "SELECT * FROM rooms WHERE room_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, roomId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Room room = new Room();
                room.setRoomId(rs.getInt("room_id"));
                room.setType(rs.getString("type"));
                room.setNumber(rs.getInt("number"));
                room.setPricePerNight(rs.getDouble("price_per_night"));
                return room;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; // not found
    }
}