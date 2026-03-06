<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist, Model.Room, java.util.List, java.sql.*, Dao.DBConnection" %>
<%
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    if (loggedIn == null) { response.sendRedirect("login.jsp"); return; }

    
    List<Room> rooms = new java.util.ArrayList<>();
    String sql = "SELECT * FROM rooms ORDER BY room_type, room_number";
    try (Connection conn = DBConnection.getConnection();
         java.sql.PreparedStatement ps = conn.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {
        while (rs.next()) {
            Room r = new Room();
            r.setId(rs.getInt("room_id"));
            r.setRoomNumber(rs.getString("room_number"));
            r.setRoomType(rs.getString("room_type"));
            r.setPrice(rs.getDouble("price"));
            r.setCapacity(rs.getInt("capacity"));
            r.setDescription(rs.getString("description"));
            r.setStatus(rs.getString("status"));
            rooms.add(r);
        }
    } catch (Exception e) { e.printStackTrace(); }

    // Count by status
    long available   = rooms.stream().filter(r -> "Available".equals(r.getStatus())).count();
    long booked      = rooms.stream().filter(r -> "Booked".equals(r.getStatus())).count();
    long maintenance = rooms.stream().filter(r -> "Maintenance".equals(r.getStatus())).count();

    java.text.NumberFormat nf = java.text.NumberFormat.getNumberInstance(java.util.Locale.US);
    nf.setMinimumFractionDigits(2); nf.setMaximumFractionDigits(2);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Rooms | Ocean View Resort</title>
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
        <h2>All Rooms</h2>
        <p>Complete inventory of all resort rooms and their current status</p>
    </div>

    
    <div class="room-summary-bar">
        <div class="summary-chip chip-total">
            <i class="fas fa-bed"></i>
            <span class="chip-count"><%= rooms.size() %></span>
            <span class="chip-label">Total Rooms</span>
        </div>
        <div class="summary-chip chip-available">
            <i class="fas fa-check-circle"></i>
            <span class="chip-count"><%= available %></span>
            <span class="chip-label">Available</span>
        </div>
        <div class="summary-chip chip-booked">
            <i class="fas fa-door-closed"></i>
            <span class="chip-count"><%= booked %></span>
            <span class="chip-label">Booked</span>
        </div>
        
    </div>

    
    <div class="filter-bar">
        <input type="text" id="roomSearch" class="form-control"
               placeholder="&#xf002;  Search by room number or type..."
               style="max-width:320px; font-family:'Font Awesome 6 Free', 'Lato', sans-serif;"
               oninput="filterRooms()">
        <div class="filter-btns">
            <button class="filter-btn active" onclick="filterByStatus('all',   this)">All</button>
            <button class="filter-btn"        onclick="filterByStatus('Available',   this)">Available</button>
            <button class="filter-btn"        onclick="filterByStatus('Booked',      this)">Booked</button>
            
        </div>
    </div>

    <% if (rooms.isEmpty()) { %>
        <div class="empty-state">
            <i class="fas fa-bed"></i>
            <p>No rooms found in the system.</p>
        </div>
    <% } else { %>
    <div class="results-table-wrapper">
    <table class="results-table" id="roomsTable">
        <thead>
            <tr>
                <th>#</th>
                <th>Room No.</th>
                <th>Type</th>
                <th>Price / Night</th>
                <th>Capacity</th>
                <th>Description</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
        <% int i = 1; for (Room r : rooms) { %>
        <tr data-status="<%= r.getStatus() %>" data-search="<%= r.getRoomNumber().toLowerCase() %> <%= r.getRoomType().toLowerCase() %>">
            <td><%= i++ %></td>
            <td><strong><%= r.getRoomNumber() %></strong></td>
            <td><span class="badge-type"><%= r.getRoomType() %></span></td>
            <td>LKR <%= nf.format(r.getPrice()) %></td>
            <td><i class="fas fa-user" style="color:var(--accent);margin-right:4px;"></i><%= r.getCapacity() %> person(s)</td>
            <td style="max-width:200px; color:#777; font-size:13px;">
                <%= (r.getDescription() != null && !r.getDescription().isEmpty()) ? r.getDescription() : "—" %>
            </td>
            <td>
                <span class="status-badge
                    <%= "Available".equals(r.getStatus())   ? "status-checkedin"  :
                        "Booked".equals(r.getStatus())      ? "status-pending"    :
                                                              "status-cancelled"  %>">
                    <i class="fas
                        <%= "Available".equals(r.getStatus())   ? "fa-check-circle" :
                            "Booked".equals(r.getStatus())      ? "fa-lock"         :
                                                                  "fa-tools"         %>"></i>
                    &nbsp;<%= r.getStatus() %>
                </span>
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>
    </div>
    <p class="table-count" id="tableCount">Showing <%= rooms.size() %> room(s)</p>
    <% } %>
</div>
</div>
</main>

<script>
    let currentStatus = 'all';

    function filterRooms() {
        applyFilters();
    }

    function filterByStatus(status, btn) {
        currentStatus = status;
        document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
        applyFilters();
    }

    function applyFilters() {
        const keyword = document.getElementById('roomSearch').value.toLowerCase();
        const rows    = document.querySelectorAll('#roomsTable tbody tr');
        let visible   = 0;

        rows.forEach(row => {
            const matchStatus  = currentStatus === 'all' || row.dataset.status === currentStatus;
            const matchSearch  = row.dataset.search.includes(keyword);
            const show         = matchStatus && matchSearch;
            row.style.display  = show ? '' : 'none';
            if (show) visible++;
        });

        document.getElementById('tableCount').textContent = 'Showing ' + visible + ' room(s)';
    }
</script>
</body>
</html>
