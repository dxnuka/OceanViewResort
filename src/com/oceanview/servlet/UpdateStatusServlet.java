package com.oceanview.servlet;

import com.oceanview.dao.*;
import com.oceanview.model.*;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/updateStatus")
public class UpdateStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action");
        String message = request.getParameter("message");

        ReservationDAO reservationDAO = new ReservationDAO();

        if ("approve".equalsIgnoreCase(action)) {

            Reservation res = reservationDAO.getReservationById(id);

            if (res == null) {
                response.sendRedirect(request.getContextPath() + "/staffDashboard");
                return;
            }

            boolean available = reservationDAO.isRoomAvailable(
                    res.getRoomId(),
                    res.getCheckIn(),
                    res.getCheckOut()
            );

            if (!available) {
                reservationDAO.updateStatus(id, "DECLINED",
                        "Room not available for selected dates");
            } else {

                reservationDAO.updateStatus(id, "APPROVED", message);

                try {
                    RoomDAO roomDAO = new RoomDAO();
                    Room room = roomDAO.getRoomById(res.getRoomId());

                    long nights = (res.getCheckOut().getTime() - res.getCheckIn().getTime())
                            / (1000 * 60 * 60 * 24);
                    if (nights <= 0) nights = 1;

                    double ratePerNight = room.getPricePerNight();
                    double totalAmount = nights * ratePerNight;

                    BillDAO billDAO = new BillDAO();

                    if (!billDAO.billExistsForReservation(res.getReservationId())) {
                        billDAO.createBill(
                                res.getReservationId(),
                                res.getUserId(),
                                nights,
                                ratePerNight,
                                0.0,
                                totalAmount
                        );
                    }

                } catch (Exception e) {
                    e.printStackTrace();
                }
            }

        } else {
            reservationDAO.updateStatus(id, "DECLINED", message);
        }

        response.sendRedirect(request.getContextPath() + "/staffDashboard");
    }
}