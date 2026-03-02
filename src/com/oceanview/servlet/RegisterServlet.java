package com.oceanview.servlet;

import com.oceanview.dao.UserDAO;
import com.oceanview.model.User;
import com.oceanview.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.regex.Pattern;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO dao = new UserDAO();

    private static final Pattern EMAIL_PATTERN =
            Pattern.compile("^[A-Za-z0-9+_.-]+@(.+)$");

    private static final Pattern PHONE_PATTERN =
            Pattern.compile("^[0-9]{10}$");

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String f = trim(request.getParameter("firstName"));
        String l = trim(request.getParameter("lastName"));
        String email = trim(request.getParameter("email"));
        String password = trim(request.getParameter("password"));
        String phone = trim(request.getParameter("phone"));


        if (f == null || f.length() < 2) {
            redirectWithError(response, "firstName", "First name must contain at least 2 characters.", request);
            return;
        }

        if (l == null || l.length() < 2) {
            redirectWithError(response, "lastName", "Last name must contain at least 2 characters.", request);
            return;
        }

        if (email == null || !EMAIL_PATTERN.matcher(email).matches()) {
            redirectWithError(response, "email", "Invalid email format.", request);
            return;
        }

        if (password == null || password.length() < 6) {
            redirectWithError(response, "password", "Password must be at least 6 characters.", request);
            return;
        }

        if (phone == null || !PHONE_PATTERN.matcher(phone).matches()) {
            redirectWithError(response, "phone", "Phone must contain exactly 10 digits.", request);
            return;
        }

        if (dao.emailExists(email)) {
            redirectWithError(response, "email", "Email already registered.", request);
            return;
        }


        String role = email.endsWith("@oceanviewlk.com") ? "STAFF" : "CUSTOMER";


        String hashedPassword = PasswordUtil.hashPassword(password);

        User user = new User(f, l, email, hashedPassword, phone, role);

        if (dao.registerUser(user)) {

            response.sendRedirect(request.getContextPath() + "/jsp/login.jsp?message=registered");
        } else {
            redirectWithError(response, "register", "Registration failed. Try again.", request);
        }
    }

    private void redirectWithError(HttpServletResponse response, String field, String msg, HttpServletRequest request) throws IOException {

        String redirectUrl = request.getContextPath() + "/jsp/register.jsp?error=" + msg;
        response.sendRedirect(redirectUrl);
    }

    private String trim(String value) {
        return value == null ? null : value.trim();
    }
}