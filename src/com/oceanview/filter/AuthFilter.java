package com.oceanview.filter;

import com.oceanview.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request,
                         ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        String path = req.getRequestURI().substring(req.getContextPath().length());


        boolean isPublic = path.startsWith("/jsp/index.jsp")
                || path.startsWith("/jsp/login.jsp")
                || path.startsWith("/jsp/register.jsp")
                || path.startsWith("/register")
                || path.startsWith("/login")
                || path.startsWith("/css/")
                || path.startsWith("/js/")
                || path.startsWith("/images/");


        if (user == null && !isPublic) {
            resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
            return;
        }


        if (user != null && (path.startsWith("/jsp/login.jsp") || path.startsWith("/jsp/register.jsp")
                || path.startsWith("/register") || path.startsWith("/login"))) {

            if ("STAFF".equalsIgnoreCase(user.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/staffDashboard");
            } else if ("CUSTOMER".equalsIgnoreCase(user.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/customerDashboard");
            } else {
                resp.sendRedirect(req.getContextPath() + "/jsp/index.jsp");
            }
            return;
        }


        if (user != null && path.startsWith("/jsp/staffDashboard.jsp")) {
            if (!"STAFF".equalsIgnoreCase(user.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
                return;
            }
        }


        if (user != null && path.startsWith("/jsp/customerDashboard.jsp")) {
            if (!"CUSTOMER".equalsIgnoreCase(user.getRole())) {
                resp.sendRedirect(req.getContextPath() + "/jsp/login.jsp");
                return;
            }
        }


        chain.doFilter(request, response);
    }
}