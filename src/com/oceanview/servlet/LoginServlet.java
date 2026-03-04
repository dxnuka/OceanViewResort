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

        if (email == null || password == null
                || email.isEmpty() || password.isEmpty()) {

            resp.sendRedirect(req.getContextPath()
                    + "/jsp/login.jsp?error=empty");
            return;
        }

        User user = dao.loginUser(email, password);

        if (user != null) {

            HttpSession session = req.getSession(true);

            // 🔥 Store entire user object
            session.setAttribute("loggedUser", user);

            // Optional (not required since role is inside User)
            session.setAttribute("role", user.getRole());

            // Optional but recommended
            session.setMaxInactiveInterval(30 * 60); // 30 minutes

            if ("STAFF".equalsIgnoreCase(user.getRole())) {
                resp.sendRedirect(req.getContextPath()
                        + "/jsp/staffDashboard.jsp");
            } else {
                resp.sendRedirect(req.getContextPath()
                        + "/jsp/customerDashboard.jsp");
            }

        } else {

            resp.sendRedirect(req.getContextPath()
                    + "/jsp/login.jsp?error=invalid");
        }
    }
}