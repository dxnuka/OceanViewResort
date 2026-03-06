<%@ taglib prefix="c" uri="jakarta.tags.core" %>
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
  <title>All Bills - Staff</title>
  <style>
    body { font-family: 'Segoe UI', sans-serif; background:#0A194A; color:white; }
    .container { width:95%; margin:40px auto; }
    h1 { text-align:center; color:#D4AF37; }
    table { width:100%; border-collapse: collapse; margin-top:20px; }
    th, td { padding:10px; border-bottom:1px solid #D4AF37; text-align:center; }
    th { background:#D4AF37; color:#0A194A; }
    select { padding:6px; border-radius:6px; border:none; margin-bottom:10px; }
    .paid { color: lightgreen; font-weight:bold; }
    .unpaid { color: red; font-weight:bold; }
    form { display:inline; }
    button {
      padding:5px 10px;
      border:none;
      border-radius:5px;
      cursor:pointer;
      margin:2px;
    }
    .view-btn { background:#3498db; color:white; }
    .paid-btn { background:#2ecc71; color:white; }
  </style>
</head>
<body>
<jsp:include page="/jsp/components/navbar.jsp" />
<div class="container">
  <h1>All Bills</h1>

  <form method="get" action="${pageContext.request.contextPath}/bill">
    <label>Filter by Status:</label>
    <select name="status" onchange="this.form.submit()">
      <option value="">All</option>
      <option value="PAID" ${selectedStatus == 'PAID' ? 'selected' : ''}>PAID</option>
      <option value="UNPAID" ${selectedStatus == 'UNPAID' ? 'selected' : ''}>UNPAID</option>
    </select>
  </form>

  <c:if test="${not empty bills}">
    <table>
      <tr>
        <th>Bill ID</th>
        <th>Reservation ID</th>
        <th>Customer</th>
        <th>Room</th>
        <th>Total (Rs.)</th>
        <th>Status</th>
        <th>Created</th>
        <th>Actions</th>
      </tr>

      <c:forEach var="bill" items="${bills}">
        <tr>
          <td>${bill.billId}</td>
          <td>${bill.reservationId}</td>
          <td>${bill.customerName}</td>
          <td>${bill.roomNumber}</td>
          <td>${bill.totalAmount}</td>
          <td class="${bill.status.toLowerCase()}">${bill.status}</td>
          <td>${bill.createdAt}</td>
          <td>


            <a href="${pageContext.request.contextPath}/bill?id=${bill.billId}">
              <button type="button" class="view-btn">View</button>
            </a>


            <c:if test="${bill.status == 'UNPAID'}">
              <form method="post" action="${pageContext.request.contextPath}/bill">
                <input type="hidden" name="billId" value="${bill.billId}" />
                <input type="hidden" name="status" value="PAID" />
                <button class="paid-btn">Mark Paid</button>
              </form>
            </c:if>

          </td>
        </tr>
      </c:forEach>
    </table>
  </c:if>

  <c:if test="${empty bills}">
    <p style="color:#FFD700;">No bills found.</p>
  </c:if>
</div>
</body>
</html>