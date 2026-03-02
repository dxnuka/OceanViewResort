package com.oceanview.servlet;

import com.oceanview.dao.UserDAO;
import com.oceanview.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User user = dao.loginUser(email, password);

        if (user != null) {

            HttpSession session = req.getSession();
            session.setAttribute("loggedUser", user);
            session.setAttribute("role", user.getRole());


            if ("STAFF".equalsIgnoreCase(user.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/jsp/staffDashboard.jsp");
            } else {
                resp.sendRedirect(req.getContextPath() + "/jsp/customerDashboard.jsp");
            }
        } else {

            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp?error=invalid");
        }
    }
}