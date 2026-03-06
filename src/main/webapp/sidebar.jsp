<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String currentPage = request.getRequestURI();
%>

<aside class="sidebar" id="sidebar">
<a href="sidebar.jsp" class="logo-container">
            <img src="images/Ocienview logo.png" alt="Ocean View Resort Logo" class="logo-img">
        </a>

<div class="sidebar-header">
    <div class="logo-text">OCEAN VIEW</div>
    <div class="admin-badge">Admin Panel</div>
</div>

<div class="user-info">
    <div class="user-name">
        <i class="fas fa-user-shield"></i>
        <span id="displayUsername">Admin</span>
    </div>
    <div class="user-role">System Administrator</div>
</div>

<ul class="nav-menu">

    <li>
        <a href="admindashboard.jsp"
           class="nav-link <%= currentPage.contains("admindashboard.jsp") ? "active" : "" %>">
            <i class="fas fa-th-large"></i> Dashboard
        </a>
    </li>

    <li>
        <a href="roomManagement.jsp"
           class="nav-link <%= currentPage.contains("roomManagement.jsp") ? "active" : "" %>">
            <i class="fas fa-bed"></i> Add Rooms
        </a>
    </li>

    <li>
        <a href="receptionReg.jsp"
           class="nav-link <%= currentPage.contains("receptionReg.jsp") ? "active" : "" %>">
            <i class="fas fa-user-plus"></i> Register Receptionist
        </a>
    </li>

    <li>
        <a href="viewReceptionists.jsp"
           class="nav-link <%= currentPage.contains("viewReceptionists.jsp") ? "active" : "" %>">
            <i class="fas fa-users-cog"></i> View Receptionists
        </a>
    </li>

</ul>

<div class="logout-section">
    <button class="logout-btn" onclick="handleLogout()">
        <i class="fas fa-sign-out-alt"></i> Logout
    </button>
</div>


</aside>

<script>
function handleLogout(){
    window.location.href="login.jsp";
}
</script>
