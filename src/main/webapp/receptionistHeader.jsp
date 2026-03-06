<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist" %>
<%
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    String receptionistName = (loggedIn != null) ? loggedIn.getFullName() : "Receptionist";
    
    java.util.Calendar cal = java.util.Calendar.getInstance();
    int hour = cal.get(java.util.Calendar.HOUR_OF_DAY);
    String greeting = (hour < 12) ? "Good Morning" : (hour < 17) ? "Good Afternoon" : "Good Evening";
%>

<style>
    
    .receptionist-header {
        background: white;
        padding: 15px 30px;
        border-radius: 12px;
        margin-bottom: 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        border: 1px solid rgba(44, 95, 93, 0.1);
        font-family: 'Lato', sans-serif;
    }

    
    .header-left .page-title {
        font-family: 'Cormorant Garamond', serif;
        font-size: 28px;
        font-weight: 700;
        color: #2c5f5d; 
        line-height: 1.2;
    }

    .header-left .breadcrumb {
        font-size: 13px;
        color: #888;
        margin-top: 4px;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    .header-left .breadcrumb a {
        color: #c9a063; 
        text-decoration: none;
    }

    
    .header-right {
        display: flex;
        align-items: center;
        gap: 20px;
    }

    .header-greeting {
        font-size: 15px;
        color: #1a3a3a;
    }

    .greeting-icon {
        color: #ffc107;
        margin-right: 8px;
    }

    .header-divider {
        width: 1px;
        height: 30px;
        background: #eee;
    }

    
    .header-profile {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .profile-avatar {
        width: 40px;
        height: 40px;
        background: #2c5f5d;
        color: white;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        box-shadow: 0 2px 8px rgba(44, 95, 93, 0.2);
    }

    
    .header-time {
        display: flex;
        align-items: center;
        gap: 8px;
        background: #f8f6f3;
        padding: 8px 15px;
        border-radius: 20px;
        color: #2c5f5d;
        font-weight: 600;
        min-width: 110px;
    }

    @media (max-width: 768px) {
        .header-greeting, .header-divider { display: none; }
    }
</style>

<header class="receptionist-header">
    <div class="header-left">
        <div class="page-title" id="headerPageTitle">Dashboard</div>
        <div class="breadcrumb">
            <a href="receptionistDashboard.jsp">Home</a>
            <span id="headerBreadcrumb"></span>
        </div>
    </div>

    <div class="header-right">
        <div class="header-greeting">
            <i class="fas fa-sun greeting-icon"></i>
            <span><%= greeting %>, <strong><%= receptionistName %></strong></span>
        </div>

        <div class="header-divider"></div>

        <div class="header-profile">
            <div class="profile-avatar"><i class="fas fa-user-tie"></i></div>
            <div class="profile-name"><%= receptionistName %></div>
        </div>

        <div class="header-divider"></div>

        <div class="header-time" id="headerClock">
            <i class="fas fa-clock"></i>
            <span id="currentTime">--:--</span>
        </div>
    </div>
</header>

<script>
    function updateClock() {
        const now = new Date();
        const h = String(now.getHours()).padStart(2, '0');
        const m = String(now.getMinutes()).padStart(2, '0');
        const s = String(now.getSeconds()).padStart(2, '0');
        document.getElementById('currentTime').textContent = h + ':' + m + ':' + s;
    }
    updateClock();
    setInterval(updateClock, 1000);
</script>