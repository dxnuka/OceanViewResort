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


    .header-section {
      display: flex;
      flex-direction: column;
      align-items: center;
      margin-bottom: 20px;
      position: relative;
    }

    .welcome-msg {
      color: #D4AF37;
      font-size: 28px;
      margin: 0;
      text-align: center;
    }

    .user-info-right {
      position: absolute;
      top: 0;
      right: 0;
      text-align: right;
    }

    .user-info-right span {
      margin-right: 10px;
      font-weight: bold;
      color: #FFD700;
    }

    .user-info-right a {
      color: #FFFFFF;
      background-color: #808080;
      font-weight: bold;
      text-decoration: none;
      margin-left: 5px;
      padding: 6px 12px;
      border-radius: 6px;
      transition: background 0.3s ease;
    }

    .user-info-right a:hover {
      background-color: #666666;
      text-decoration: none;
    }


    @media (max-width: 768px) {
      .user-info-right {
        position: static;
        margin-top: 8px;
      }
    }



    .filter-bar {
      display:flex;
      align-items:center;
      gap:10px;
      margin-bottom:15px;
      flex-wrap:wrap;
    }

    .filter-bar label {
      font-weight:bold;
    }

    .filter-bar select {
      padding:6px;
      border-radius:6px;
      border:none;
    }

    h2{
      text-align:center;
      color:#D4AF37;
      margin-top:0;
    }

    table{
      width:100%;
      border-collapse:collapse;
      margin-top:10px;
      table-layout: fixed;
    }
    th{
      background:#D4AF37;
      color:#0A194A;
      padding:12px;
    }
    td{
      padding:8px;
      border-bottom:1px solid #D4AF37;
      text-align:center;
      word-wrap: break-word;
    }


    th.id-col, td.id-col { width:2%; }
    th.guest-col, td.guest-col { width:12%; }
    th.room-col, td.room-col { width:8%; }
    th.type-col, td.type-col { width:13%; }
    th.dates-col, td.dates-col { width:15%; }
    th.status-col, td.status-col { width:10%; }
    th.message-col, td.message-col { width:20%; text-align:left; }
    th.action-col, td.action-col { width:13%; }
    th.time-col, td.time-col { width:7%; }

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
      width:90%;
    }
    .no-data {
      text-align:center;
      color:#FFD700;
      padding:20px;
    }

    .status-PENDING { color: orange; font-weight:bold; }
    .status-APPROVED { color: lightgreen; font-weight:bold; }
    .status-DECLINED { color: #ff6b6b; font-weight:bold; }
  </style>
</head>
<body>
<jsp:include page="/jsp/components/navbar.jsp" />

<div class="container">


  <div class="header-section">
    <h1 class="welcome-msg">Welcome, <%= user.getFirstName() != null ? user.getFirstName() : "Staff" %>!</h1>
    <div class="user-info-right">
      <span><%= user.getRole() %></span>
      <a href="<%= request.getContextPath() %>/logout">Logout</a>
    </div>
  </div>

  <h2>All Reservations</h2>


  <form method="get" action="${pageContext.request.contextPath}/staffDashboard" class="filter-bar">
    <label for="statusSelect"> Status </label>
    <select id="statusSelect" name="status" onchange="this.form.submit()">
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
          <th class="id-col">ID</th>
          <th class="guest-col">Guest</th>
          <th class="room-col">Room</th>
          <th class="type-col">Type</th>
          <th class="dates-col">Dates</th>
          <th class="status-col">Status</th>
          <th class="message-col">Message</th>
          <th class="action-col">Action</th>
          <th class="time-col">Time</th>
        </tr>

        <c:forEach var="res" items="${allReservations}">
          <tr>
            <td class="id-col"><c:out value="${res.reservationId}" /></td>
            <td class="guest-col"><c:out value="${res.guestName != null ? res.guestName : 'Unknown'}" /></td>
            <td class="room-col"><c:out value="${res.roomNumber != null ? res.roomNumber : 'N/A'}" /></td>
            <td class="type-col"><c:out value="${res.roomType != null ? res.roomType : 'N/A'}" /></td>
            <td class="dates-col"><c:out value="${res.checkIn}" /> - <c:out value="${res.checkOut}" /></td>
            <td class="status-col status-${res.status}"><c:out value="${res.status != null ? res.status : '-'}" /></td>
            <td class="message-col"><c:out value="${res.message != null ? res.message : '-'}" /></td>
            <td class="action-col">
              <c:if test="${res.status == 'PENDING'}">
                <form action="updateStatus" method="post">
                  <input type="hidden" name="id" value="${res.reservationId}" />
                  <input type="text" name="message" placeholder="Optional message" />
                  <button name="action" value="approve" class="approve">Approve</button>
                  <button name="action" value="decline" class="decline">Decline</button>
                </form>
              </c:if>
            </td>
            <td class="time-col"><c:out value="${res.createdAt != null ? res.createdAt : '-'}" /></td>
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