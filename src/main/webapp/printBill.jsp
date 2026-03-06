<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist, Model.Reservation, Model.Bill, Dao.ReservationDao, Dao.BillDao, java.time.temporal.ChronoUnit" %>
<%
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    if (loggedIn == null) { response.sendRedirect("login.jsp"); return; }

    BillDao        billDao        = new BillDao();
    ReservationDao reservationDao = new ReservationDao();

    String billNumberParam  = request.getParameter("billNumber");
    String reservationIdStr = request.getParameter("reservationId");
    String roomIdStr        = request.getParameter("roomId");
    boolean showReceipt     = "true".equals(request.getParameter("receipt"));
    String statusParam      = request.getParameter("status");

    Bill        bill        = null;
    Reservation reservation = null;
    long        nights      = 0;
    double      pricePerNightLKR = 0;
    double      totalLKR    = 0;

    if (billNumberParam != null && !billNumberParam.isEmpty()) {
        bill   = billDao.getBillByNumber(billNumberParam);
        nights = bill != null ? bill.getNightsStayed() : 0;
        pricePerNightLKR = bill != null ? bill.getPricePerNight() : 0;
        totalLKR         = bill != null ? bill.getTotalAmount()   : 0;
    } else if (reservationIdStr != null && !reservationIdStr.isEmpty()) {
        int resId   = Integer.parseInt(reservationIdStr);
        reservation = reservationDao.getReservationById(resId);
        if (reservation != null) {
            nights = ChronoUnit.DAYS.between(
                reservation.getCheckInDate().toLocalDate(),
                reservation.getCheckOutDate().toLocalDate()
            );
            if (nights < 1) nights = 1;
            pricePerNightLKR = reservation.getRoomPrice();
            totalLKR         = nights * pricePerNightLKR;
        }
    }

    java.text.NumberFormat nf = java.text.NumberFormat.getNumberInstance(java.util.Locale.US);
    nf.setMinimumFractionDigits(2);
    nf.setMaximumFractionDigits(2);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= showReceipt ? "Receipt" : "Checkout & Bill" %> | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/admindashboard.css">
    <link rel="stylesheet" href="css/receptionReg.css">
    <link rel="stylesheet" href="css/receptionistDashboard.css">
    <link rel="stylesheet" href="css/printBill.css">
</head>
<body>

<% if (!showReceipt) { %>
<jsp:include page="receptionistSidebar.jsp" />
<% } %>

<main class="<%= showReceipt ? "receipt-only-main" : "main-content" %>">
<div class="fade-in">
<% if (!showReceipt) { %>
<jsp:include page="receptionistHeader.jsp" />
<% } %>

<% if ("error".equals(statusParam)) { %>
    <div class="alert error" style="max-width:700px;margin:30px auto;">
        <i class="fas fa-exclamation-circle"></i>
        <span>Failed to generate bill. Please try again.</span>
    </div>
<% } %>


<% if (!showReceipt && reservation != null) { %>
<div class="content-card bill-card">
    <div class="form-header">
        <h2><i class="fas fa-file-invoice-dollar"></i> Checkout Summary</h2>
        <p>Review the details below and click Generate Bill to complete checkout</p>
    </div>

    <div class="bill-details-grid">
        <div class="bill-detail-row">
            <span class="bill-label"><i class="fas fa-user"></i> Guest Name</span>
            <span class="bill-value"><%= reservation.getGuestName() %></span>
        </div>
        <div class="bill-detail-row">
            <span class="bill-label"><i class="fas fa-door-open"></i> Room Number</span>
            <span class="bill-value"><%= reservation.getRoomNumber() %></span>
        </div>
        <div class="bill-detail-row">
            <span class="bill-label"><i class="fas fa-bed"></i> Room Type</span>
            <span class="bill-value"><span class="badge-type"><%= reservation.getRoomType() %></span></span>
        </div>
        <div class="bill-detail-row">
            <span class="bill-label"><i class="fas fa-calendar-alt"></i> Check-in Date</span>
            <span class="bill-value"><%= reservation.getCheckInDate() %></span>
        </div>
        <div class="bill-detail-row">
            <span class="bill-label"><i class="fas fa-calendar-check"></i> Check-out Date</span>
            <span class="bill-value"><%= reservation.getCheckOutDate() %></span>
        </div>
        <div class="bill-detail-row">
            <span class="bill-label"><i class="fas fa-moon"></i> Nights Stayed</span>
            <span class="bill-value"><%= nights %> night<%= nights != 1 ? "s" : "" %></span>
        </div>
        <div class="bill-detail-row">
            <span class="bill-label"><i class="fas fa-tag"></i> Price per Night</span>
            <span class="bill-value">LKR <%= nf.format(pricePerNightLKR) %></span>
        </div>
        <div class="bill-detail-row total-row">
            <span class="bill-label"><i class="fas fa-coins"></i> Total Amount</span>
            <span class="bill-value total-amount">LKR <%= nf.format(totalLKR) %></span>
        </div>
    </div>

    <form action="GenerateBill" method="post" style="margin-top:25px;">
        <input type="hidden" name="reservationId" value="<%= reservation.getReservationId() %>">
        <input type="hidden" name="roomId"        value="<%= reservation.getRoomId() %>">

        
        <div style="display:flex; gap:15px; flex-wrap:wrap; align-items:center;">

            
            <button type="submit" class="btn-generate">
                <i class="fas fa-file-invoice"></i> Generate Bill &amp; Checkout
            </button>

            
            <a href="viewRooms.jsp?id=<%= reservation.getReservationId() %>" class="btn-back">
                <i class="fas fa-arrow-left"></i> Back
            </a>

            
            

        </div>
    </form>
</div>


<% } else if (showReceipt && bill != null) { %>
<div class="receipt-wrapper" id="receiptArea">

    <div class="receipt-header">
        <div class="receipt-logo">OCEAN VIEW</div>
        <div class="receipt-subtitle">Resort Management System</div>
        <div class="receipt-tagline">Luxury by the Sea, Comfort at Heart</div>
        <div class="receipt-divider"></div>
    </div>

    <div class="receipt-title-row">
        <h2>OFFICIAL RECEIPT</h2>
        <div class="receipt-meta">
            <span><strong>Bill No:</strong> <%= bill.getBillNumber() %></span>
            <span><strong>Date:</strong> <%= bill.getBillDate() %></span>
        </div>
    </div>

    <div class="receipt-section">
        <div class="receipt-section-title">Guest Information</div>
        <div class="receipt-row"><span>Guest Name</span><span><%= bill.getGuestName() %></span></div>
        <div class="receipt-row"><span>Reservation No.</span><span><%= bill.getReservationNumber() %></span></div>
    </div>

    <div class="receipt-section">
        <div class="receipt-section-title">Room Information</div>
        <div class="receipt-row"><span>Room Number</span><span><%= bill.getRoomNumber() %></span></div>
        <div class="receipt-row"><span>Room Type</span><span><%= bill.getRoomType() %></span></div>
        <div class="receipt-row"><span>Check-in Date</span><span><%= bill.getCheckInDate() %></span></div>
        <div class="receipt-row"><span>Check-out Date</span><span><%= bill.getCheckOutDate() %></span></div>
    </div>

    <div class="receipt-section">
        <div class="receipt-section-title">Billing Summary</div>
        <div class="receipt-row"><span>Nights Stayed</span><span><%= bill.getNightsStayed() %> night<%= bill.getNightsStayed() != 1 ? "s" : "" %></span></div>
        <div class="receipt-row"><span>Price per Night</span><span>LKR <%= nf.format(bill.getPricePerNight()) %></span></div>
        <div class="receipt-row receipt-total">
            <span>TOTAL AMOUNT</span>
            <span>LKR <%= nf.format(bill.getTotalAmount()) %></span>
        </div>
    </div>

    <div class="receipt-footer">
        <div class="receipt-divider"></div>
        <p>Thank you for choosing <strong>Ocean View Resort</strong>!</p>
        <p>We hope to welcome you again soon.</p>
        <p class="receipt-contact">
            <i class="fas fa-phone"></i> +94 11 234 5678 &nbsp;&nbsp;
            <i class="fas fa-envelope"></i> info@oceanviewresort.lk &nbsp;&nbsp;
            <i class="fas fa-map-marker-alt"></i> Colombo, Sri Lanka
        </p>
    </div>
</div>

<div class="receipt-actions no-print">
    <button onclick="window.print()" class="btn-print">
        <i class="fas fa-print"></i> Print Receipt
    </button>
    <a href="viewRooms.jsp" class="btn-back">
        <i class="fas fa-list"></i> Back to Reservations
    </a>
</div>
<% } %>

</div>
</main>
</body>
</html>
