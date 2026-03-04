package com.oceanview.servlet;

import com.oceanview.dao.ReservationDAO;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/updateStatus")
public class UpdateStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action");
        String message = request.getParameter("message");

        String status = action.equals("approve")
                ? "APPROVED"
                : "DECLINED";

        ReservationDAO dao = new ReservationDAO();
        dao.updateStatus(id, status, message);

        response.sendRedirect("staffDashboard.jsp");
    }
}