<%@ page import="com.oceanview.model.User" %>
<%@ page session="true" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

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
  <title>Staff Dashboard</title>
  <style>
    body{
      margin:0;
      font-family:'Segoe UI',sans-serif;
      background:#0A194A;
      color:white;
    }
    .container{
      width:95%;
      margin:40px auto;
    }
    h1,h2{
      text-align:center;
      color:#D4AF37;
    }
    table{
      width:100%;
      border-collapse:collapse;
      margin-top:20px;
    }
    th{
      background:#D4AF37;
      color:#0A194A;
      padding:12px;
    }
    td{
      padding:10px;
      border-bottom:1px solid #D4AF37;
      text-align:center;
    }
    button{
      padding:6px 12px;
      border:none;
      border-radius:6px;
      cursor:pointer;
    }
    .approve{
      background:lightgreen;
    }
    .decline{
      background:#ff6b6b;
      color:white;
    }
    input[type="text"]{
      padding:6px;
      border-radius:6px;
      border:none;
    }
    .no-data {
      text-align:center;
      color:#FFD700;
      padding:20px;
    }
    a {
      color:#D4AF37;
      text-decoration:none;
    }

    .status-PENDING { color: orange; font-weight:bold; }
    .status-APPROVED { color: lightgreen; font-weight:bold; }
    .status-DECLINED { color: #ff6b6b; font-weight:bold; }
  </style>
</head>
<body>

<div class="container">
  <h1>Welcome, <%= user.getFirstName() != null ? user.getFirstName() : "Staff" %>!</h1>
  <p style="text-align:center;">Role: <%= user.getRole() %> | <a href="<%= request.getContextPath() %>/logout">Logout</a></p>

  <h2>All Reservations</h2>

  <form method="get" action="${pageContext.request.contextPath}/staffDashboard">
    <select name="status" onchange="this.form.submit()">
      <option value="">All</option>
      <option value="PENDING" ${selectedStatus == 'PENDING' ? 'selected' : ''}>Pending</option>
      <option value="APPROVED" ${selectedStatus == 'APPROVED' ? 'selected' : ''}>Approved</option>
      <option value="DECLINED" ${selectedStatus == 'DECLINED' ? 'selected' : ''}>Declined</option>
    </select>
  </form>

  <c:choose>
    <c:when test="${not empty allReservations}">
      <table>
        <tr>
          <th>ID</th>
          <th>Guest</th>
          <th>Room</th>
          <th>Type</th>
          <th>Dates</th>
          <th>Status</th>
          <th>Message</th>
          <th>Action</th>
          <th>Time</th>
        </tr>

        <c:forEach var="res" items="${allReservations}">
          <tr>
            <td><c:out value="${res.reservationId}" /></td>
            <td><c:out value="${res.guestName != null ? res.guestName : 'Unknown'}" /></td>
            <td><c:out value="${res.roomNumber != null ? res.roomNumber : 'N/A'}" /></td>
            <td><c:out value="${res.roomType != null ? res.roomType : 'N/A'}" /></td>

            <td>
              <c:out value="${res.checkIn}" /> - <c:out value="${res.checkOut}" />
            </td>
            <td class="status-${res.status}">
              <c:out value="${res.status != null ? res.status : '-'}" />
            </td>
            <td><c:out value="${res.message != null ? res.message : '-'}" /></td>
            <td>
              <c:if test="${res.status == 'PENDING'}">
                <form action="updateStatus" method="post">
                  <input type="hidden" name="id" value="${res.reservationId}" />
                  <input type="text" name="message" placeholder="Optional message" />
                  <button name="action" value="approve" class="approve">Approve</button>
                  <button name="action" value="decline" class="decline">Decline</button>
                </form>
              </c:if>
            </td>
            <td>
              <c:out value="${res.createdAt != null ? res.createdAt : '-'}" />
            </td>
          </tr>
        </c:forEach>

      </table>
    </c:when>
    <c:otherwise>
      <div class="no-data">No reservations found.</div>
    </c:otherwise>
  </c:choose>

</div>

</body>
</html>