<%@ page import="com.oceanview.model.User" %>
<%
  User user = (User) session.getAttribute("loggedUser");
  if (user == null || !"CUSTOMER".equalsIgnoreCase(user.getRole())) {
    response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
    return;
  }
%>
<!DOCTYPE html>
<html>
<head>
  <title>Help - Customer</title>
  <style>
    html, body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #0A194A, #1A2A6C);
      color: #fff;
    }

    .help-container {
      width: 80%;
      margin: 50px auto;
      background: rgba(255,255,255,0.05);
      padding: 30px 40px;
      border-radius: 15px;
      box-shadow: 0 12px 25px rgba(0,0,0,0.5);
    }

    h1 {
      text-align: center;
      color: #FFD700;
      text-shadow: 1px 1px 4px rgba(0,0,0,0.6);
      margin-bottom: 30px;
    }

    p {
      line-height: 1.8;
      margin-bottom: 15px;
      font-size: 16px;
    }

    ul {
      margin-left: 20px;
      margin-bottom: 20px;
    }

    li {
      margin-bottom: 10px;
    }

    li a {
      color: #D4AF37;
      text-decoration: none;
      font-weight: bold;
      transition: 0.3s;
    }

    li a:hover {
      color: #FFD700;
      text-decoration: underline;
    }
  </style>
</head>
<body>
<jsp:include page="/jsp/components/navbar.jsp" />

<div class="help-container">
  <h1>Customer Help</h1>
  <p>Welcome to OceanView Resort Customer Help page. Here you can find guidance on:</p>

  <ul>
    <li>How to make a reservation
      <ul>
        <li>Pick a room type you would like from the <a href="<%=request.getContextPath()%>/customerDashboard">Dashboard</a> or go to the <a href="<%=request.getContextPath()%>/reservation">reservation form</a>.</li>
        <li>Select a room type if not auto selected and pick your check-in & check-out dates.</li>
        <li>Then the available rooms in that period will show up. Select your preferable room.</li>
        <li>Click the "Reserve Now" button and it will be added to the table below pending acceptance.</li>
      </ul>
    </li>

    <li>Viewing your existing reservations
      <ul>
        <li>In the table below the <a href="<%=request.getContextPath()%>/reservation">reservation form</a> all your reservations will appear.</li>
        <li>Once it is accepted you will see it as approved in the table. If your reservation is declined, the staff will provide the reason briefly.</li>
      </ul>
    </li>

    <li>Accessing and printing your bills
      <ul>
        <li>In the above-mentioned table there will be an option to <a href="<%=request.getContextPath()%>/reservation">View Bill</a> for each accepted reservation.</li>
        <li>After clicking, the bill will appear and towards the bottom there will be a button to print the bill.</li>
      </ul>
    </li>

    <li>Contacting support
      <ul>
        <li>If you need further assistance, please contact our support team at <strong>support@oceanviewresort.com</strong>.</li>
      </ul>
    </li>
  </ul>
</div>

</body>
</html>