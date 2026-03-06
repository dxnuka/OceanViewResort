<%@ page import="com.oceanview.model.User" %>
<%
  User user = (User) session.getAttribute("loggedUser");
  if (user == null || !"STAFF".equalsIgnoreCase(user.getRole())) {
    response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
    return;
  }
%>
<!DOCTYPE html>
<html>
<head>
  <title>Help - Staff</title>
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
  <h1>Staff Help</h1>
  <p>Welcome to OceanView Resort Staff Help page. Here you can find guidance on:</p>

  <ul>
    <li>Viewing and updating bills
      <ul>
        <li>Go to <a href="<%=request.getContextPath()%>/bill">Bills</a> page to see all bills along with reservation details.</li>
        <li>Confirm with the cashier and mark as paid using the button in the table if paid.</li>
        <li>Click the view button to see the bill the customer will be receiving.</li>
      </ul>
    </li>

    <li>Approving or managing reservations
      <ul>
        <li>Go to the <a href="<%=request.getContextPath()%>/staffDashboard">Dashboard</a> to see all reservations in a table.</li>
        <li>Use the status dropdown to filter through pending, approved, and declined reservations.</li>
        <li>The rooms are free of prior reservations automatically.</li>
        <li>Check with maintenance department to see if a room will be unavailable for repairs or other reasons.</li>
        <li>If it is unavailable, type the reason in the message box and reject the reservation using the buttons in the table.</li>
        <li>If it is available, accept the reservation and send a message if desired.</li>
      </ul>
    </li>

    <li>Contacting administration support
      <ul>
        <li>If you need further assistance, please contact your system administrator or send an email to <strong>admin@oceanviewresort.com</strong>.</li>
      </ul>
    </li>
  </ul>
</div>

</body>
</html>