<%@ page import="com.oceanview.model.User" %>
<%@ page session="true" %>

<%
  User user = (User) session.getAttribute("loggedUser");
  if (user == null || !"CUSTOMER".equals(user.getRole().toUpperCase())) {
    response.sendRedirect(request.getContextPath() + "/jsp/login.jsp");
    return;
  }
%>

<html>
<head>
  <title>Customer Dashboard</title>
</head>
<body>
<h1>Welcome, <%= user.getFirstName() %>!</h1>
<p>Role: <%= user.getRole() %></p>
<a href="<%=request.getContextPath()%>/logout">Logout</a>
</body>
</html>