<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
  <title>Make Reservation</title>
  <style>
    body{margin:0;font-family:'Segoe UI',sans-serif;background:#0A194A;color:white;}
    .container{width:90%;max-width:1000px;margin:50px auto;background:#111f55;padding:40px;border-radius:20px;box-shadow:0 0 30px rgba(0,0,0,0.6);}
    h2{color:#D4AF37;}
    input, select{width:100%;padding:12px;margin:10px 0 20px 0;border-radius:8px;border:none;}
    button{padding:12px 25px;background:#D4AF37;border:none;border-radius:8px;font-weight:bold;cursor:pointer;transition:0.3s;}
    button:hover{background:#FFD700;}
    table{width:100%;border-collapse:collapse;margin-top:30px;}
    th{background:#D4AF37;color:#0A194A;padding:12px;}
    td{padding:12px;border-bottom:1px solid #D4AF37;text-align:center;}
    .status-pending{color:orange;}
    .status-approved{color:lightgreen;}
    .status-declined{color:#ff6b6b;}
  </style>
</head>
<body>
<div class="container">
  <h2>Make Reservation - ${type}</h2>

  <c:if test="${not empty error}">
    <p style="color:red;">${error}</p>
  </c:if>

  <form id="reservationForm" action="reservation" method="post">
    <!-- Room Type Dropdown: Shows type + price -->
    <label>Room Type</label>
    <select name="type" id="roomType" required>
      <option value="">-- Select Room Type --</option>
      <c:forEach var="t" items="${allTypes}">
        <option value="${t}" <c:if test="${t == type}">selected</c:if>>
            ${t} - Rs.${prices[t]}/night
        </option>
      </c:forEach>
    </select>

    <label>Check In</label>
    <input type="date" name="checkIn" id="checkIn" required
           min="<%= java.time.LocalDate.now().plusDays(1) %>"
           value="${param.checkIn}">

    <label>Check Out</label>
    <input type="date" name="checkOut" id="checkOut" required
           min="<%= java.time.LocalDate.now().plusDays(1) %>"
           value="${param.checkOut}">

    <!-- Available Rooms Dropdown: Shows only numbers -->
    <label>Select Available Room</label>
    <select name="roomId" id="roomDropdown" required>
      <option value="">-- Select Room --</option>
      <c:if test="${not empty rooms}">
        <c:forEach var="room" items="${rooms}">
          <option value="${room.roomId}">Room ${room.number}</option>
        </c:forEach>
      </c:if>
    </select>

    <button type="submit">Reserve Now</button>
  </form>

  <hr>

  <c:choose>
    <c:when test="${not empty reservations}">
      <h2>Your Reservations</h2>
      <table>
        <tr>
          <th>ID</th><th>Room</th><th>Type</th><th>Check In</th><th>Check Out</th><th>Status</th><th>Message</th><th>Bill</th>
        </tr>
        <c:forEach var="res" items="${reservations}">
          <tr>
            <td><c:out value="${res.reservationId}" /></td>
            <td><c:out value="${res.roomNumber}" /></td>
            <td><c:out value="${res.roomType}" /></td>
            <td><c:out value="${res.checkIn}" /></td>
            <td><c:out value="${res.checkOut}" /></td>
            <td class="status-${res.status.toLowerCase()}"><c:out value="${res.status}" /></td>
            <td><c:out value="${res.message}" /></td>
            <td>
            <td>
              <c:if test="${res.status == 'APPROVED' && res.billId != null}">
                <a href="${pageContext.request.contextPath}/bill?id=${res.billId}">View Bill</a>
              </c:if>
            </td>
            </td>
          </tr>
        </c:forEach>
      </table>
    </c:when>
    <c:otherwise>
      <h2>Your Reservations</h2>
      <p style="color:#D4AF37;">You haven't made a reservation before.</p>
    </c:otherwise>
  </c:choose>
</div>

<script>
  const roomType = document.getElementById('roomType');
  const checkIn = document.getElementById('checkIn');
  const checkOut = document.getElementById('checkOut');

  function refreshRooms() {
    const typeVal = roomType.value;
    const checkInVal = checkIn.value;
    const checkOutVal = checkOut.value;
    if(typeVal && checkInVal && checkOutVal){
      const url = new URL(window.location.href);
      url.searchParams.set('type', typeVal);
      url.searchParams.set('checkIn', checkInVal);
      url.searchParams.set('checkOut', checkOutVal);
      window.location.href = url.toString();
    }
  }

  roomType.addEventListener('change', refreshRooms);
  checkIn.addEventListener('change', refreshRooms);
  checkOut.addEventListener('change', refreshRooms);
</script>
</body>
</html>