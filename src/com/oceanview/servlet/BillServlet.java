package com.oceanview.servlet;

import com.oceanview.database.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.*;

@WebServlet("/bill")
public class BillServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int reservationId =
                Integer.parseInt(request.getParameter("id"));

        String sql =
                "SELECT r.*, rm.price_per_night, rm.number " +
                        "FROM reservations r " +
                        "JOIN rooms rm ON r.room_id=rm.room_id " +
                        "WHERE r.reservation_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reservationId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                Date in = rs.getDate("check_in");
                Date out = rs.getDate("check_out");

                long nights = (out.getTime() - in.getTime())
                        / (1000 * 60 * 60 * 24);

                double rate = rs.getDouble("price_per_night");
                double total = nights * rate;

                request.setAttribute("roomNumber", rs.getInt("number"));
                request.setAttribute("nights", nights);
                request.setAttribute("rate", rate);
                request.setAttribute("total", total);
                request.setAttribute("status", rs.getString("status"));

                request.getRequestDispatcher("bill.jsp")
                        .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}