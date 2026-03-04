<%@ page import="com.oceanview.model.User" %>
<%@ page session="true" %>

<%
  User user = (User) session.getAttribute("loggedUser");
  if (user == null || !"CUSTOMER".equals(user.getRole().toUpperCase())) {
    response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
    return;
  }

%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
  <title>OceanView Resort - Dashboard</title>

  <style>
    body{
      margin:0;
      font-family: 'Segoe UI', sans-serif;
      background:#0A194A;
      color:#D4AF37;
    }

    .header{
      text-align:center;
      padding:30px;
      font-size:28px;
      font-weight:bold;
    }

    .container{
      display:grid;
      grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
      gap:30px;
      padding:40px 80px;
    }

    .card{
      background:linear-gradient(145deg,#ffffff,#f8f3e3);
      color:#0A194A;
      border-radius:18px;
      padding:30px;
      text-align:center;
      box-shadow:0 12px 25px rgba(0,0,0,0.4);
      transition:all 0.3s ease;
    }

    .card:hover{
      transform:translateY(-8px);
      box-shadow:0 18px 40px rgba(212,175,55,0.5);
    }

    .card h3{
      margin-bottom:20px;
    }

    .card a{
      display:inline-block;
      padding:10px 20px;
      background:#D4AF37;
      color:#0A194A;
      text-decoration:none;
      border-radius:8px;
      font-weight:bold;
      transition:0.3s;
    }

    .card a:hover{
      background:#FFD700;
    }
  </style>
</head>
<body>

<h1>Welcome, <%= user.getFirstName() %>!</h1>
<p>Role: <%= user.getRole() %></p>
<a href="<%=request.getContextPath()%>/logout">Logout</a>

<div class="header">
  Welcome to OceanView Resort
</div>

<div class="container">

  <div class="card">
    <h3>Luxury Ocean View</h3>
    <a href="<%= request.getContextPath() %>/reservation?type=Luxury%20Ocean%20View">Reserve</a>
  </div>
  <div class="card">
    <h3>Luxury Garden View</h3>
    <a href="<%= request.getContextPath() %>/reservation?type=Luxury%20Garden%20View">Reserve</a>
  </div>
  <div class="card">
    <h3>Standard Ocean View</h3>
    <a href="<%= request.getContextPath() %>/reservation?type=Standard%20Ocean%20View">Reserve</a>
  </div>
  <div class="card">
    <h3>Standard Garden View</h3>
    <a href="<%= request.getContextPath() %>/reservation?type=Standard%20Garden%20View">Reserve</a>
  </div>
</div>

</body>
</html>