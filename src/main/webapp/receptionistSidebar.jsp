<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist" %>

<%
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    String receptionistName = (loggedIn != null) ? loggedIn.getFullName() : "Receptionist";

    String currentPage = request.getRequestURI();
%>

<aside class="sidebar" id="receptionistSidebar">
    
    <div class="sidebar-header">
        <div class="logo-text">OCEAN VIEW</div>
        <div class="admin-badge">Receptionist Panel</div>
    </div>

    <div class="user-info">
        <div class="user-name">
            <i class="fas fa-user-tie"></i>
            <span><%= receptionistName %></span>
        </div>
        <div class="user-role">Front Desk Receptionist</div>
    </div>

    <ul class="nav-menu">

        <li>
            <a href="receptionistDashboard.jsp" class="nav-link <%= currentPage.contains("receptionistDashboard.jsp") ? "active" : "" %>">
                <i class="fas fa-th-large"></i> Dashboard
            </a>
        </li>

        <li>
            <a href="addGuest.jsp" class="nav-link <%= currentPage.contains("addGuest.jsp") ? "active" : "" %>">
                <i class="fas fa-user-plus"></i> Add Guest
            </a>
        </li>

        <li>
            <a href="bookRoom.jsp" class="nav-link <%= currentPage.contains("bookRoom.jsp") ? "active" : "" %>">
                <i class="fas fa-calendar-plus"></i> Reservations
            </a>
        </li>

        <li>
            <a href="viewRooms.jsp" class="nav-link <%= currentPage.contains("viewRooms.jsp") ? "active" : "" %>">
                <i class="fas fa-bed"></i> All Reservations
            </a>
        </li>

        <li>
            <a href="viewGuests.jsp" class="nav-link <%= currentPage.contains("viewGuests.jsp") ? "active" : "" %>">
                <i class="fas fa-users"></i> View Guests
            </a>
        </li>

        <li>
            <a href="allRooms.jsp" class="nav-link <%= currentPage.contains("allRooms.jsp") ? "active" : "" %>">
                <i class="fas fa-bed"></i> View Rooms
            </a>
        </li>

        <li>
            <a href="printBill.jsp" class="nav-link <%= currentPage.contains("printBill.jsp") ? "active" : "" %>">
                <i class="fas fa-file-invoice-dollar"></i> Print Bill
            </a>
        </li>

        <li>
            <a href="help.jsp" class="nav-link <%= currentPage.contains("help.jsp") ? "active" : "" %>">
                <i class="fas fa-question-circle"></i> Help
            </a>
        </li>

    </ul>

    <div class="logout-section">
        <button class="logout-btn" onclick="handleReceptionistLogout()">
            <i class="fas fa-sign-out-alt"></i> Logout
        </button>
    </div>

</aside>

<script>
function handleReceptionistLogout(){
    window.location.href="login.jsp";
}
</script>