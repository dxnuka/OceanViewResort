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
    html, body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', sans-serif;
    }

    body {
      background: linear-gradient(135deg, #0A194A, #1A2A6C);
      color: #fff;
    }

    .welcome-container {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20px 80px;
      background: rgba(0,0,0,0.4);
    }

    .welcome-container h1 {
      margin: 0;
      font-size: 28px;
    }

    .logout-btn {
      padding: 10px 20px;
      background: #808080;
      color: #FFFFFF;
      text-decoration: none;
      border-radius: 8px;
      font-weight: bold;
      transition: 0.3s;
    }

    .logout-btn:hover {
      background: #666666;
      transform: scale(1.05);
    }

    .header {
      text-align: center;
      padding: 30px;
      font-size: 28px;
      font-weight: bold;
      color: #FFD700;
      text-shadow: 1px 1px 5px rgba(0,0,0,0.5);
    }

    .container {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 30px;
      padding: 40px 80px;
    }

    .card {
      background: linear-gradient(145deg, #ffffff, #f8f3e3);
      color: #0A194A;
      border-radius: 18px;
      padding: 20px;
      text-align: center;
      box-shadow: 0 12px 25px rgba(0,0,0,0.4);
      transition: all 0.3s ease;
      display: flex;
      flex-direction: column;
      align-items: center;
    }

    .card:hover {
      transform: translateY(-8px);
      box-shadow: 0 18px 40px rgba(212,175,55,0.5);
    }

    .card img {
      width: 100%;
      height: 180px;
      object-fit: cover;
      border-radius: 12px;
      margin-bottom: 15px;
      transition: transform 0.3s ease;
    }

    .card img:hover {
      transform: scale(1.05);
    }

    .card h3 {
      margin-bottom: 10px;
    }

    .card p {
      font-size: 14px;
      color: #333;
      margin-bottom: 20px;
    }

    .card a {
      display: inline-block;
      padding: 10px 20px;
      background: #D4AF37;
      color: #0A194A;
      text-decoration: none;
      border-radius: 8px;
      font-weight: bold;
      transition: 0.3s;
    }

    .card a:hover {
      background: #FFD700;
      transform: scale(1.05);
    }

    @media (max-width: 768px) {
      .welcome-container {
        flex-direction: column;
        align-items: flex-start;
        gap: 10px;
      }
      .container {
        padding: 20px;
        gap: 20px;
      }
    }
  </style>
</head>
<body>
<jsp:include page="/jsp/components/navbar.jsp" />

<div class="welcome-container">
  <h1>Welcome, <%= user.getFirstName() %> !</h1>
  <a href="<%=request.getContextPath()%>/logout" class="logout-btn">Logout</a>
</div>

<div class="header">
  Explore Our Rooms
</div>

<div class="container">

  <div class="card">
    <img src="<%=request.getContextPath()%>/images/rh1.jpg" alt="Luxury Ocean View">
    <h3>Luxury Ocean View</h3>
    <p>Enjoy breathtaking ocean views with premium amenities and spacious interiors.</p>
    <a href="<%= request.getContextPath() %>/reservation?type=Luxury%20Ocean%20View">Reserve</a>
  </div>

  <div class="card">
    <img src="<%=request.getContextPath()%>/images/rh2.jpg" alt="Luxury Garden View">
    <h3>Luxury Garden View</h3>
    <p>Relax in lush gardens sights with luxurious rooms designed for comfort and style.</p>
    <a href="<%= request.getContextPath() %>/reservation?type=Luxury%20Garden%20View">Reserve</a>
  </div>

  <div class="card">
    <img src="<%=request.getContextPath()%>/images/rh3.jpg" alt="Standard Ocean View">
    <h3>Standard Ocean View</h3>
    <p>Cozy rooms with ocean views, perfect for a peaceful and relaxing stay.</p>
    <a href="<%= request.getContextPath() %>/reservation?type=Standard%20Ocean%20View">Reserve</a>
  </div>

  <div class="card">
    <img src="<%=request.getContextPath()%>/images/rh5.jpg" alt="Standard Garden View">
    <h3>Standard Garden View</h3>
    <p>Comfortable rooms facing the garden, ideal for families and couples.</p>
    <a href="<%= request.getContextPath() %>/reservation?type=Standard%20Garden%20View">Reserve</a>
  </div>

</div>

</body>
</html>