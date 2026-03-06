<%@ page import="com.oceanview.model.User" %>
<%
  User navUser = (User) session.getAttribute("loggedUser");
  String role = navUser != null ? navUser.getRole() : "";

  String currentURI = request.getRequestURI();
  String contextPath = request.getContextPath();
%>

<nav class="navbar">
  <a href="<%=contextPath%>/jsp/index.jsp" class="navbar-brand">
    <img src="<%=contextPath%>/images/logo/lb.png" alt="OceanView Resort Logo" />
  </a>

  <div class="nav-links">
    <% if ("CUSTOMER".equalsIgnoreCase(role)) { %>
    <a href="<%=contextPath%>/customerDashboard"
       class="<%= currentURI.contains("customerDashboard") ? "active" : "" %>">Dashboard</a>
    <a href="<%=contextPath%>/reservation"
       class="<%= currentURI.contains("reservation") ? "active" : "" %>">Reservation</a>
    <a href="<%=contextPath%>/jsp/help.jsp"
       class="<%= currentURI.contains("help.jsp") ? "active" : "" %>">Help</a>
    <% } else if ("STAFF".equalsIgnoreCase(role)) { %>
    <a href="<%=contextPath%>/staffDashboard"
       class="<%= currentURI.contains("staffDashboard") ? "active" : "" %>">Dashboard</a>
    <a href="<%=contextPath%>/bill"
       class="<%= currentURI.contains("bill") ? "active" : "" %>">Bills</a>
    <a href="<%=contextPath%>/jsp/staffhelp.jsp"
       class="<%= currentURI.contains("staffhelp.jsp") ? "active" : "" %>">Help</a>
    <% } %>
  </div>
</nav>

<style>
  html, body {
    margin: 0;
    padding: 0;
  }
  .navbar {
    position: sticky;
    top: 0;
    width: 100%;
    height: 90px;
    background: linear-gradient(135deg, #F5E1A4, #E6C97D);
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 20px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.25);
    z-index: 999;
  }

  .navbar .navbar-brand img {
    height: 70px;
    transition: transform 0.3s ease, filter 0.3s ease;
  }

  .navbar .navbar-brand:hover img {
    transform: scale(1.1);
    filter: drop-shadow(0 0 6px #001f5c);
  }


  .nav-links {
    display: flex;
    gap: 15px;
    padding-right: 10px;
    flex-shrink: 0;
  }

  .nav-links a {
    white-space: nowrap;
    padding: 10px 15px;
    background-color: #003366;
    color: #F5E1A4;
    font-weight: bold;
    border-radius: 6px;
    text-decoration: none;
    transition: all 0.3s ease;
  }

  .nav-links a.active {
    background-color: #001f3c;
    color: #FFD700;
  }

  .nav-links a:hover {
    transform: scale(1.05);
    box-shadow: 0 0 10px rgba(212,175,55,0.6);
  }

  @media (max-width: 768px) {
    .navbar {
      flex-direction: column;
      height: auto;
      padding: 10px;
    }
    .nav-links {
      width: 100%;
      justify-content: center;
      padding-right: 0;
      gap: 10px;
      flex-wrap: wrap;
      margin-top: 5px;
    }
    .navbar .navbar-brand img {
      height: 55px;
      margin-bottom: 5px;
    }
  }
</style>