<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist, Model.Reservation, Dao.ReservationDao, java.util.List" %>
<%
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    if (loggedIn == null) { response.sendRedirect("login.jsp"); return; }

    ReservationDao dao = new ReservationDao();
    List<Reservation> reservations = dao.getAllReservations();

    String idParam = request.getParameter("id");
    Reservation selected = null;
    if (idParam != null && !idParam.isEmpty()) {
        selected = dao.getReservationById(Integer.parseInt(idParam));
    }

    String status        = request.getParameter("status");
    String action        = request.getParameter("action");
    String scheduledDate = request.getParameter("scheduledDate");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Reservations | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/admindashboard.css">
    <link rel="stylesheet" href="css/receptionReg.css">
    <link rel="stylesheet" href="css/receptionistDashboard.css">
    <link rel="stylesheet" href="css/bookRoom.css">
</head>
<body>
<jsp:include page="receptionistSidebar.jsp" />
<main class="main-content">
<div class="fade-in">
<jsp:include page="receptionistHeader.jsp" />

<div class="content-card">
    <div class="form-header">
        <h2>All Reservations</h2>
        <p>View and manage all room reservations</p>
    </div>

   
    <% if ("success".equals(status) && "checkIn".equals(action)) { %>
        <div class="alert success"><i class="fas fa-check-circle"></i>
            <span>Guest checked in. Room is now <strong>Booked</strong>.</span></div>
    <% } else if ("success".equals(status) && "checkOut".equals(action)) { %>
        <div class="alert success"><i class="fas fa-check-circle"></i>
            <span>Guest checked out. Room is now <strong>Available</strong>.</span></div>
    <% } else if ("cancelled".equals(status)) { %>
        <div class="alert success"><i class="fas fa-check-circle"></i>
            <span>Reservation has been <strong>cancelled</strong> successfully.</span></div>
    <% } else if ("cancelFailed".equals(status)) { %>
        <div class="alert error"><i class="fas fa-exclamation-circle"></i>
            <span>Cannot cancel — only <strong>Pending</strong> reservations can be cancelled.</span></div>
    <% } else if ("dateUpdated".equals(status)) { %>
        <div class="alert success"><i class="fas fa-check-circle"></i>
            <span>Checkout date updated successfully. You can now proceed with checkout.</span></div>
    <% } else if ("earlyCheckout".equals(status)) { %>
        <div class="alert error"><i class="fas fa-exclamation-circle"></i>
            <span>Early checkout detected. The scheduled checkout date is <strong><%= scheduledDate %></strong>.
            Please update the checkout date below before proceeding.</span></div>
    <% } else if ("failed".equals(status)) { %>
        <div class="alert error"><i class="fas fa-exclamation-circle"></i>
            <span>Action failed. Please try again.</span></div>
    <% } %>

    
    <% if (reservations.isEmpty()) { %>
        <div class="empty-state"><i class="fas fa-calendar-times"></i>
            <p>No reservations found. <a href="bookRoom.jsp">Make a booking</a> first.</p></div>
    <% } else { %>
        <div class="results-table-wrapper">
        <table class="results-table">
            <thead>
                <tr><th>#</th><th>Res. No.</th><th>Guest</th><th>Room</th><th>Type</th>
                    <th>Check-in</th><th>Check-out</th><th>Status</th><th>Action</th></tr>
            </thead>
            <tbody>
            <% int i = 1; for (Reservation r : reservations) { %>
            <tr class="<%= (selected != null && selected.getReservationId() == r.getReservationId()) ? "selected-row" : "" %>">
                <td><%= i++ %></td>
                <td><strong><%= r.getReservationNumber() %></strong></td>
                <td><%= r.getGuestName() %></td>
                <td><%= r.getRoomNumber() %></td>
                <td><span class="badge-type"><%= r.getRoomType() %></span></td>
                <td><%= r.getCheckInDate() %></td>
                <td><%= r.getCheckOutDate() %></td>
                <td><span class="status-badge status-<%= r.getStatus().toLowerCase() %>"><%= r.getStatus() %></span></td>
                <td><a href="viewRooms.jsp?id=<%= r.getReservationId() %>" class="btn-view">
                    <i class="fas fa-eye"></i> View</a></td>
            </tr>
            <% } %>
            </tbody>
        </table>
        </div>
    <% } %>

    
    <% if (selected != null) { %>
    <div class="detail-panel" id="detailPanel">
        <div class="detail-header">
            <h3><i class="fas fa-file-alt"></i> Reservation Details</h3>
            <a href="viewRooms.jsp" class="close-detail"><i class="fas fa-times"></i></a>
        </div>

        <div class="detail-grid">
            <div class="detail-item">
                <span class="detail-label"><i class="fas fa-hashtag"></i> Reservation No.</span>
                <span class="detail-value"><strong><%= selected.getReservationNumber() %></strong></span>
            </div>
            <div class="detail-item">
                <span class="detail-label"><i class="fas fa-user"></i> Guest Name</span>
                <span class="detail-value"><%= selected.getGuestName() %></span>
            </div>
            <div class="detail-item">
                <span class="detail-label"><i class="fas fa-door-open"></i> Room Number</span>
                <span class="detail-value"><%= selected.getRoomNumber() %></span>
            </div>
            <div class="detail-item">
                <span class="detail-label"><i class="fas fa-bed"></i> Room Type</span>
                <span class="detail-value"><span class="badge-type"><%= selected.getRoomType() %></span></span>
            </div>
            <div class="detail-item">
                <span class="detail-label"><i class="fas fa-calendar-alt"></i> Check-in</span>
                <span class="detail-value"><%= selected.getCheckInDate() %></span>
            </div>
            <div class="detail-item">
                <span class="detail-label"><i class="fas fa-calendar-check"></i> Check-out</span>
                <span class="detail-value"><%= selected.getCheckOutDate() %></span>
            </div>
            <div class="detail-item">
                <span class="detail-label"><i class="fas fa-info-circle"></i> Status</span>
                <span class="detail-value">
                    <span class="status-badge status-<%= selected.getStatus().toLowerCase() %>">
                        <%= selected.getStatus() %></span></span>
            </div>
        </div>

        
        <div class="detail-actions">

            
            <form action="ReservationAction" method="post" style="display:inline;">
                <input type="hidden" name="reservationId" value="<%= selected.getReservationId() %>">
                <input type="hidden" name="roomId"        value="<%= selected.getRoomId() %>">
                <input type="hidden" name="action"        value="checkIn">
                <button type="submit" class="btn-checkin"
                    <%= !"Pending".equals(selected.getStatus()) ? "disabled" : "" %>>
                    <i class="fas fa-sign-in-alt"></i> Check In
                </button>
            </form>

           
            <form action="ReservationAction" method="post" style="display:inline;">
                <input type="hidden" name="reservationId" value="<%= selected.getReservationId() %>">
                <input type="hidden" name="roomId"        value="<%= selected.getRoomId() %>">
                <input type="hidden" name="action"        value="checkOut">
                <button type="submit" class="btn-checkout"
                    <%= !"CheckedIn".equals(selected.getStatus()) ? "disabled" : "" %>>
                    <i class="fas fa-sign-out-alt"></i> Check Out
                </button>
            </form>

            
            <% if ("Pending".equals(selected.getStatus())) { %>
            <form action="ReservationAction" method="post" style="display:inline;"
                  onsubmit="return confirm('Cancel this reservation? This cannot be undone.');">
                <input type="hidden" name="reservationId" value="<%= selected.getReservationId() %>">
                <input type="hidden" name="roomId"        value="<%= selected.getRoomId() %>">
                <input type="hidden" name="action"        value="cancel">
                <button type="submit" class="btn-cancel-res">
                    <i class="fas fa-times-circle"></i> Cancel Reservation
                </button>
            </form>
            <% } %>
        </div>

        
        <% if ("CheckedIn".equals(selected.getStatus())) { %>
        <div class="update-checkout-box">
            <p><i class="fas fa-edit"></i> <strong>Need to update the checkout date?</strong>
               Update it here before performing checkout.</p>
            <form action="ReservationAction" method="post" style="display:flex; gap:10px; align-items:center; flex-wrap:wrap;">
                <input type="hidden" name="reservationId" value="<%= selected.getReservationId() %>">
                <input type="hidden" name="roomId"        value="<%= selected.getRoomId() %>">
                <input type="hidden" name="action"        value="updateCheckout">
                <input type="date"   name="newCheckoutDate" class="form-control"
                       style="width:auto;" min="<%= selected.getCheckInDate() %>" required>
                <button type="submit" class="btn-submit" style="margin-top:0; width:auto; padding:10px 20px;">
                    <i class="fas fa-save"></i> Update Date
                </button>
            </form>
        </div>
        <% } %>

        
        <% if ("Pending".equals(selected.getStatus())) { %>
            <p class="detail-hint"><i class="fas fa-lightbulb"></i>
               Click <strong>Check In</strong> when the guest arrives, or <strong>Cancel</strong> if the booking is no longer needed.</p>
        <% } else if ("CheckedIn".equals(selected.getStatus())) { %>
            <p class="detail-hint"><i class="fas fa-lightbulb"></i>
               Click <strong>Check Out</strong> on the scheduled checkout date. If the date changed, update it first.</p>
        <% } else { %>
            <p class="detail-hint"><i class="fas fa-check-double"></i>
               This reservation is <strong><%= selected.getStatus() %></strong>. No further action needed.</p>
        <% } %>
    </div>

    <script>
        document.getElementById('detailPanel').scrollIntoView({ behavior: 'smooth', block: 'start' });
    </script>
    <% } %>

</div>
</div>
</main>
</body>
</html>
