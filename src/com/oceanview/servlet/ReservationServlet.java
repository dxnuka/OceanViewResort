package com.oceanview.servlet;

import com.oceanview.dao.ReservationDAO;
import com.oceanview.dao.RoomDAO;
import com.oceanview.model.Room;
import com.oceanview.model.Reservation;
import com.oceanview.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/reservation")
public class ReservationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Check login
        User user = (User) request.getSession().getAttribute("loggedUser");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }
        int userId = user.getUserId();

        // All room types
        RoomDAO roomDAO = new RoomDAO();
        List<String> allTypes = roomDAO.getAllRoomTypes();
        request.setAttribute("allTypes", allTypes);

        // Map room type to price
        Map<String, Double> prices = new HashMap<>();
        for (String t : allTypes) {
            Double price = roomDAO.getPriceByType(t);
            prices.put(t, price != null ? price : 0.0);
        }
        request.setAttribute("prices", prices);

        // Selected type
        String type = request.getParameter("type");

        // Check-in/out dates
        String checkInStr = request.getParameter("checkIn");
        String checkOutStr = request.getParameter("checkOut");
        List<Room> availableRooms = null;

        if (type != null && !type.isEmpty() &&
                checkInStr != null && checkOutStr != null) {
            try {
                Date checkIn = Date.valueOf(checkInStr);
                Date checkOut = Date.valueOf(checkOutStr);
                availableRooms = roomDAO.getAvailableRooms(type, checkIn, checkOut);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // User reservations
        ReservationDAO reservationDAO = new ReservationDAO();
        List<Reservation> reservations = reservationDAO.getReservationsByUser(userId);

        // Min selectable date
        request.setAttribute("minDate", LocalDate.now().plusDays(1));
        request.setAttribute("type", type);
        request.setAttribute("rooms", availableRooms);
        request.setAttribute("reservations", reservations);

        request.getRequestDispatcher("/jsp/reservation.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("loggedUser");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }

        int userId = user.getUserId();
        int roomId = Integer.parseInt(request.getParameter("roomId"));
        Date checkIn = Date.valueOf(request.getParameter("checkIn"));
        Date checkOut = Date.valueOf(request.getParameter("checkOut"));
        String type = request.getParameter("type");

        ReservationDAO reservationDAO = new ReservationDAO();

        // Check availability before creating
        if (!reservationDAO.isRoomAvailable(roomId, checkIn, checkOut)) {
            request.setAttribute("error", "Selected room is not available for these dates.");
            doGet(request, response); // reload page with error
            return;
        }

        reservationDAO.createReservation(userId, roomId, checkIn, checkOut);

        // Redirect back to the same page to show updated reservations and clear POST
        response.sendRedirect(request.getContextPath() + "/reservation?type=" + type);
    }
}