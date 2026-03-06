<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
  <title>Bill - Reservation ${bill.reservationId}</title>
  <style>
    html, body {
      margin: 0;
      padding: 0;
    }
    body {
      font-family: 'Segoe UI', sans-serif;
      background: #f5f5f5;
      margin: 0;
      padding: 0;
    }
    .container {
      width: 700px;
      margin: 50px auto;
      background: white;
      padding: 30px;
      border-radius: 15px;
      box-shadow: 0 0 20px rgba(0,0,0,0.2);
    }
    h1, h2 {
      text-align: center;
      color: #0A194A;
    }
    table {
      width: 100%;
      border-collapse: collapse;
      margin-top: 20px;
    }
    th, td {
      padding: 12px;
      border-bottom: 1px solid #ddd;
      text-align: left;
    }
    th {
      background-color: #0A194A;
      color: #fff;
    }
    .total-row th, .total-row td {
      font-weight: bold;
      font-size: 1.1em;
    }
    .print-btn {
      margin-top: 20px;
      text-align: center;
    }
    .print-btn button {
      padding: 10px 20px;
      font-size: 16px;
      background: #0A194A;
      color: white;
      border: none;
      border-radius: 8px;
      cursor: pointer;
    }
    .print-btn button:hover {
      background: #1f2e66;
    }

    @media print {
      .navbar { display: none; }
      body { margin: 0; }
      .container { box-shadow: none; }
    }

    @media print {
      .navbar {
        display: none !important;
      }
      body {
        margin: 0;
        background: #fff;
      }
      .container {
        box-shadow: none;
        margin: 0;
        width: 100%;
        padding: 0;
        border-radius: 0;
      }
      .print-btn {
        display: none;
      }
    }
  </style>
</head>
<body>
<jsp:include page="/jsp/components/navbar.jsp" />
<div class="container">
  <h1>OceanView Resort</h1>
  <h2>Bill for Reservation #<c:out value="${bill.reservationId}" /></h2>

  <p><strong>Customer:</strong> <c:out value="${bill.customerName}" /></p>
  <p><strong>Room Number:</strong> <c:out value="${bill.roomNumber}" /></p>
  <p><strong>Check-in:</strong> <c:out value="${bill.checkIn}" /> |
    <strong>Check-out:</strong> <c:out value="${bill.checkOut}" /></p>
  <p><strong>Bill Status:</strong> <c:out value="${bill.status}" /></p>

  <table>
    <tr>
      <th>Description</th>
      <th>Amount (Rs.)</th>
    </tr>
    <tr>
      <td>Room Charge (<c:out value="${bill.nights}" /> nights @ Rs.<c:out value="${bill.ratePerNight}" />/night)</td>
      <td>
        <c:out value="${bill.nights * bill.ratePerNight}" />
      </td>
    </tr>
    <tr>
      <td>Additional Charges</td>
      <td><c:out value="${bill.additionalCharges}" /></td>
    </tr>
    <tr class="total-row">
      <td>Total</td>
      <td><c:out value="${bill.totalAmount}" /></td>
    </tr>
  </table>

  <div class="print-btn">
    <button onclick="window.print()">Print Bill</button>
  </div>
</div>
</body>
</html>