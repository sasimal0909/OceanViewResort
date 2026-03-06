<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist, Model.Guest, java.util.List, java.sql.*, Dao.DBConnection" %>
<%
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    if (loggedIn == null) { response.sendRedirect("login.jsp"); return; }

    List<Guest> guests = new java.util.ArrayList<>();
    String sql = "SELECT * FROM guests ORDER BY created_at DESC";
    try (Connection conn = DBConnection.getConnection();
         java.sql.PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {
        while (rs.next()) {
            Guest g = new Guest();
            g.setGuestId(rs.getInt("guest_id"));
            g.setGuestName(rs.getString("guest_name"));
            g.setAddress(rs.getString("address"));
            g.setPhone(rs.getString("phone"));
            g.setEmail(rs.getString("email"));
            g.setIdNumber(rs.getString("id_number"));
            guests.add(g);
        }
    } catch (Exception e) { e.printStackTrace(); }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Guests | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/admindashboard.css">
    <link rel="stylesheet" href="css/receptionReg.css">
    <link rel="stylesheet" href="css/receptionistDashboard.css">
    <link rel="stylesheet" href="css/bookRoom.css">
    <link rel="stylesheet" href="css/help.css">
</head>
<body>
<jsp:include page="receptionistSidebar.jsp" />
<main class="main-content">
<div class="fade-in">
<jsp:include page="receptionistHeader.jsp" />

<div class="content-card">
    <div class="form-header">
        <h2>All Guests</h2>
        <p>Complete list of registered guests in the system</p>
    </div>

    <!-- Summary chip -->
    <div class="room-summary-bar">
        <div class="summary-chip chip-total">
            <i class="fas fa-users"></i>
            <span class="chip-count"><%= guests.size() %></span>
            <span class="chip-label">Total Guests</span>
        </div>
        <div style="margin-left:auto;">
            <a href="addGuest.jsp" class="btn-generate" style="text-decoration:none; padding:10px 20px; font-size:14px;">
                <i class="fas fa-user-plus"></i> Add New Guest
            </a>
        </div>
    </div>

    <!-- Search -->
    <div class="filter-bar">
        <input type="text" id="guestSearch" class="form-control"
               placeholder="Search by name, email, phone or ID number..."
               style="max-width:400px;"
               oninput="filterGuests()">
    </div>

    <% if (guests.isEmpty()) { %>
        <div class="empty-state">
            <i class="fas fa-user-slash"></i>
            <p>No guests registered yet. <a href="addGuest.jsp">Add a guest</a> to get started.</p>
        </div>
    <% } else { %>
    <div class="results-table-wrapper">
    <table class="results-table" id="guestsTable">
        <thead>
            <tr>
                <th>#</th>
                <th>Guest Name</th>
                <th>Phone</th>
                <th>Email</th>
                <th>ID Number</th>
                <th>Address</th>
            </tr>
        </thead>
        <tbody>
        <% int i = 1; for (Guest g : guests) { %>
        <tr data-search="<%= g.getGuestName().toLowerCase() %> <%= g.getEmail().toLowerCase() %> <%= g.getPhone() %> <%= g.getIdNumber().toLowerCase() %>">
            <td><%= i++ %></td>
            <td>
                <div style="display:flex; align-items:center; gap:10px;">
                    <div class="guest-avatar"><%= g.getGuestName().substring(0,1).toUpperCase() %></div>
                    <strong><%= g.getGuestName() %></strong>
                </div>
            </td>
            <td><i class="fas fa-phone" style="color:var(--accent);margin-right:6px;"></i><%= g.getPhone() %></td>
            <td><i class="fas fa-envelope" style="color:var(--accent);margin-right:6px;"></i><%= g.getEmail() %></td>
            <td><span class="badge-type"><%= g.getIdNumber() %></span></td>
            <td style="max-width:180px; color:#777; font-size:13px;"><%= g.getAddress() %></td>
        </tr>
        <% } %>
        </tbody>
    </table>
    </div>
    <p class="table-count" id="guestCount">Showing <%= guests.size() %> guest(s)</p>
    <% } %>
</div>
</div>
</main>

<script>
    function filterGuests() {
        const keyword = document.getElementById('guestSearch').value.toLowerCase();
        const rows    = document.querySelectorAll('#guestsTable tbody tr');
        let visible   = 0;
        rows.forEach(row => {
            const match        = row.dataset.search.includes(keyword);
            row.style.display  = match ? '' : 'none';
            if (match) visible++;
        });
        document.getElementById('guestCount').textContent = 'Showing ' + visible + ' guest(s)';
    }
</script>
</body>
</html>
