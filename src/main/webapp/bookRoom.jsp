<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist, Model.Guest, Model.Room, java.util.List" %>
<%
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    if (loggedIn == null) { response.sendRedirect("login.jsp"); return; }

    String status    = request.getParameter("status");
    String resNum    = request.getParameter("resNum");
    String dateError = (String) request.getAttribute("dateError");

    List<Guest> guests         = (List<Guest>) request.getAttribute("guests");
    List<Room>  availableRooms = (List<Room>)  request.getAttribute("availableRooms");

    String reservationNumber = (String) request.getAttribute("reservationNumber");
    String selectedGuestId   = (String) request.getAttribute("selectedGuestId");
    String selectedGuestName = (String) request.getAttribute("selectedGuestName");
    String roomType          = (String) request.getAttribute("roomType");
    String checkInDate       = (String) request.getAttribute("checkInDate");
    String checkOutDate      = (String) request.getAttribute("checkOutDate");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Room | Ocean View Resort</title>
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
        <h2>Book a Room</h2>
        <p>Search for a guest, select dates and room type, then confirm the reservation</p>
    </div>

    <% if ("success".equals(status)) { %>
        <div class="alert success"><i class="fas fa-check-circle"></i>
            <span>Booking confirmed! Reservation No: <strong><%= resNum %></strong></span></div>
    <% } else if ("failed".equals(status)) { %>
        <div class="alert error"><i class="fas fa-exclamation-circle"></i>
            <span>Booking failed. Please try again.</span></div>
    <% } %>

   
    <div class="step-card">
        <div class="step-title"><span class="step-badge">1</span> Search Guest</div>
        <form action="BookRoom" method="post">
            <input type="hidden" name="action" value="searchGuest">
            <div class="form-row">
                <div class="form-group">
                    <label><i class="fas fa-search"></i> Guest Name or ID Number</label>
                    <input type="text" name="keyword" class="form-control"
                           placeholder="Type name or ID number..."
                           value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>" required>
                </div>
                <div class="form-group" style="display:flex;align-items:flex-end;">
                    <button type="submit" class="btn-submit" style="margin-bottom:0;">
                        <i class="fas fa-search"></i> Search
                    </button>
                </div>
            </div>
        </form>

        <% if (guests != null) { %>
            <% if (guests.isEmpty()) { %>
                <div class="empty-state"><i class="fas fa-user-slash"></i>
                    <p>No guests found. <a href="addGuest.jsp">Register a new guest</a> first.</p></div>
            <% } else { %>
                <div class="results-table-wrapper">
                <table class="results-table">
                    <thead><tr><th>ID</th><th>Name</th><th>Phone</th><th>Email</th><th>ID No.</th><th>Select</th></tr></thead>
                    <tbody>
                    <% for (Guest g : guests) { %>
                    <tr>
                        <td><%= g.getGuestId() %></td>
                        <td><%= g.getGuestName() %></td>
                        <td><%= g.getPhone() %></td>
                        <td><%= g.getEmail() %></td>
                        <td><%= g.getIdNumber() %></td>
                        <td><button class="btn-select" type="button"
                            onclick="selectGuest('<%= g.getGuestId() %>','<%= g.getGuestName() %>')">
                            <i class="fas fa-check"></i> Select</button></td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
                </div>
            <% } %>
        <% } %>
    </div>

    
    <div class="step-card" id="step2Card">
        <div class="step-title"><span class="step-badge">2</span> Select Dates &amp; Room Type</div>

        <% if (dateError != null) { %>
            <div class="alert error"><i class="fas fa-exclamation-circle"></i>
                <span><%= dateError %></span></div>
        <% } %>

        <form action="BookRoom" method="post" id="roomSearchForm">
            <input type="hidden" name="action"    value="searchRooms">
            <input type="hidden" name="guestId"   id="guestIdField"
                   value="<%= selectedGuestId != null ? selectedGuestId : "" %>">
            <input type="hidden" name="guestName" id="guestNameField"
                   value="<%= selectedGuestName != null ? selectedGuestName : "" %>">

            <% if (selectedGuestName != null) { %>
                <div class="selected-guest-banner">
                    <i class="fas fa-user-check"></i> Selected Guest:
                    <strong><%= selectedGuestName %></strong> (ID: <%= selectedGuestId %>)
                </div>
            <% } else { %>
                <div class="selected-guest-banner muted" id="guestBanner">
                    <i class="fas fa-info-circle"></i> No guest selected yet. Search above first.
                </div>
            <% } %>

            <div class="form-row">
                <div class="form-group">
                    <label><i class="fas fa-bed"></i> Room Type</label>
                    <select name="roomType" class="form-control" required>
                        <option value="">Select type</option>
                        <option value="Single"  <%= "Single".equals(roomType)  ? "selected":"" %>>Single</option>
                        <option value="Double"  <%= "Double".equals(roomType)  ? "selected":"" %>>Double</option>
                        <option value="Deluxe"  <%= "Deluxe".equals(roomType)  ? "selected":"" %>>Deluxe</option>
                        <option value="Suite"   <%= "Suite".equals(roomType)   ? "selected":"" %>>Suite</option>
                    </select>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-calendar-alt"></i> Check-in Date</label>
                    <input type="date" id="checkInDate" name="checkInDate" class="form-control"
                           value="<%= checkInDate != null ? checkInDate : "" %>" required>
                </div>
                <div class="form-group">
                    <label><i class="fas fa-calendar-check"></i> Check-out Date</label>
                    <input type="date" id="checkOutDate" name="checkOutDate" class="form-control"
                           value="<%= checkOutDate != null ? checkOutDate : "" %>" required>
                </div>
            </div>
            <button type="submit" class="btn-submit">
                <i class="fas fa-search"></i> Find Available Rooms
            </button>
        </form>
    </div>

    
    <% if (availableRooms != null) { %>
    <div class="step-card">
        <div class="step-title"><span class="step-badge">3</span> Select Room &amp; Confirm</div>
        <% if (availableRooms.isEmpty()) { %>
            <div class="empty-state"><i class="fas fa-door-closed"></i>
                <p>No available rooms for those dates. Please try different dates.<br>
                <small>Note: If a room is booked Mar 3–9, the next available date is Mar 10.</small></p>
            </div>
        <% } else { %>
            <div class="form-note">
                <i class="fas fa-info-circle"></i>
                Res. No: <strong><%= reservationNumber %></strong> &nbsp;|&nbsp;
                Guest: <strong><%= selectedGuestName %></strong> &nbsp;|&nbsp;
                <%= checkInDate %> &rarr; <%= checkOutDate %>
            </div>
            <form action="BookRoom" method="post">
                <input type="hidden" name="action"            value="confirmBooking">
                <input type="hidden" name="reservationNumber" value="<%= reservationNumber %>">
                <input type="hidden" name="guestId"           value="<%= selectedGuestId %>">
                <input type="hidden" name="checkInDate"       value="<%= checkInDate %>">
                <input type="hidden" name="checkOutDate"      value="<%= checkOutDate %>">
                <input type="hidden" name="roomId"            id="selectedRoomId" value="">
                <div class="results-table-wrapper">
                <table class="results-table">
                    <thead><tr><th>Pick</th><th>Room No.</th><th>Type</th><th>Price/Night</th><th>Capacity</th><th>Description</th></tr></thead>
                    <tbody>
                    <% for (Room r : availableRooms) { %>
                    <tr class="room-row" onclick="selectRoom(<%= r.getId() %>, this)">
                        <td><input type="radio" name="roomSelect" value="<%= r.getId() %>"
                            onchange="selectRoom(<%= r.getId() %>, this.closest('tr'))"></td>
                        <td><strong><%= r.getRoomNumber() %></strong></td>
                        <td><span class="badge-type"><%= r.getRoomType() %></span></td>
                        <td>LKR <%= String.format("%,.2f", r.getPrice()) %></td>
                        <td><%= r.getCapacity() %></td>
                        <td><%= r.getDescription() != null ? r.getDescription() : "-" %></td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
                </div>
                <div style="margin-top:15px;">
                    <button type="submit" class="btn-submit" id="confirmBtn" disabled>
                        <i class="fas fa-calendar-check"></i> Confirm Booking
                    </button>
                </div>
            </form>
        <% } %>
    </div>
    <% } %>

</div>
</div>
</main>
<script>
    const today = new Date().toISOString().split('T')[0];
    document.getElementById('checkInDate').min  = today;
    document.getElementById('checkOutDate').min = today;

    document.getElementById('checkInDate').addEventListener('change', function () {
        
        const ci = new Date(this.value);
        ci.setDate(ci.getDate() + 1);
        document.getElementById('checkOutDate').min   = ci.toISOString().split('T')[0];
        document.getElementById('checkOutDate').value = '';
    });

    function selectGuest(id, name) {
        document.getElementById('guestIdField').value   = id;
        document.getElementById('guestNameField').value = name;
        const banner = document.getElementById('guestBanner');
        if (banner) {
            banner.classList.remove('muted');
            banner.innerHTML = '<i class="fas fa-user-check"></i> Selected Guest: <strong>'
                + name + '</strong> (ID: ' + id + ')';
        }
        document.getElementById('step2Card').scrollIntoView({ behavior: 'smooth' });
    }

    function selectRoom(roomId, row) {
        document.querySelectorAll('.room-row').forEach(r => r.classList.remove('selected-row'));
        row.classList.add('selected-row');
        document.getElementById('selectedRoomId').value = roomId;
        row.querySelector('input[type=radio]').checked  = true;
        document.getElementById('confirmBtn').disabled  = false;
    }
</script>
</body>
</html>
