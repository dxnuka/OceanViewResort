package com.oceanview.servlet;

import com.oceanview.dao.ReservationDAO;
import com.oceanview.model.Reservation;
import com.oceanview.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/staffDashboard")
public class StaffDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        // SESSION + ROLE CHECK
        if (user == null || !"STAFF".equalsIgnoreCase(user.getRole())) {
            System.out.println("DEBUG: Unauthorized access to staffDashboard, redirecting to login");
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }

        System.out.println("DEBUG: Logged in user: " + user.getFirstName() + " (" + user.getRole() + ")");

        // ====== NEW: STATUS FILTER PARAM ======
        String statusFilter = request.getParameter("status");

        ReservationDAO reservationDAO = new ReservationDAO();
        List<Reservation> allReservations;

        if (statusFilter != null && !statusFilter.isEmpty()) {
            // Fetch reservations by status
            allReservations = reservationDAO.getReservationsByStatus(statusFilter);
            System.out.println("DEBUG: Filtering reservations by status = " + statusFilter);
        } else {
            // Fetch all reservations
            allReservations = reservationDAO.getAllReservationsWithGuestAndRoom();
            System.out.println("DEBUG: Fetching all reservations (no status filter)");
        }

        if (allReservations.isEmpty()) {
            System.out.println("DEBUG: No reservations found for staff dashboard");
        } else {
            System.out.println("DEBUG: Reservations fetched:");
            for (Reservation r : allReservations) {
                System.out.println("  ID=" + r.getReservationId() +
                        ", Guest=" + r.getGuestName() +
                        ", Room=" + r.getRoomNumber() +
                        ", Status=" + r.getStatus());
            }
        }

        // ====== NEW: SET SELECTED STATUS FOR JSP ======
        request.setAttribute("selectedStatus", statusFilter);

        // Pass data to JSP
        request.setAttribute("loggedUser", user);
        request.setAttribute("allReservations", allReservations);

        request.getRequestDispatcher("/jsp/staffDashboard.jsp").forward(request, response);
    }
}