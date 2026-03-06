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

            session.setAttribute("loggedUser", user);
            session.setMaxInactiveInterval(30 * 60);

            if ("STAFF".equalsIgnoreCase(user.getRole())) {

                resp.sendRedirect(req.getContextPath() + "/staffDashboard");

            } else {

                resp.sendRedirect(req.getContextPath() + "/customerDashboard");
            }

        } else {

            resp.sendRedirect(req.getContextPath()
                    + "/jsp/login.jsp?error=invalid");
        }
    }
}