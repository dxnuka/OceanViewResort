package com.oceanview.servlet;

import com.oceanview.dao.BillDAO;
import com.oceanview.model.Bill;
import com.oceanview.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/bill")
public class BillServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("loggedUser");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }

        BillDAO billDAO = new BillDAO();
        String idParam = request.getParameter("id");

        if (idParam != null) {
            // Show single bill by BILL ID (not reservation ID)
            int billId = Integer.parseInt(idParam);
            Bill bill = billDAO.getBillById(billId); // <-- UPDATED METHOD

            if (bill != null) {
                // Only allow owner or staff
                if (user.getUserId() != bill.getCustomerId() && !"STAFF".equalsIgnoreCase(user.getRole())) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "You cannot view this bill.");
                    return;
                }

                // Compute total including additional charges
                double roomCharge = bill.getRatePerNight() * bill.getNights();
                double additionalCharges = bill.getAdditionalCharges();
                double total = roomCharge + additionalCharges;

                request.setAttribute("bill", bill);
                request.setAttribute("roomCharge", roomCharge);
                request.setAttribute("additionalCharges", additionalCharges);
                request.setAttribute("total", total);

                request.getRequestDispatcher("/jsp/bill.jsp").forward(request, response);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Bill not found.");
            }

        } else {
            // Staff view all bills
            if (!"STAFF".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
                return;
            }

            String statusFilter = request.getParameter("status"); // PAID/UNPAID
            java.util.List<Bill> bills = billDAO.getAllBills(statusFilter);
            request.setAttribute("bills", bills);
            request.setAttribute("selectedStatus", statusFilter);
            request.getRequestDispatcher("/jsp/staffBills.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Only staff can update bill status
        User user = (User) request.getSession().getAttribute("loggedUser");
        if (user == null || !"STAFF".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
            return;
        }

        int billId = Integer.parseInt(request.getParameter("billId"));
        String status = request.getParameter("status"); // PAID or UNPAID

        BillDAO billDAO = new BillDAO();
        billDAO.updateBillStatus(billId, status);

        response.sendRedirect(request.getContextPath() + "/bill");
    }
}