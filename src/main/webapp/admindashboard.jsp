<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/sidebar.css">
    <link rel="stylesheet" href="css/topbar.css">
    <link rel="stylesheet" href="css/admindashboard.css">
</head>
<body>

    <jsp:include page="sidebar.jsp" />

    <main class="main-content">
        <div class="fade-in">

            <jsp:include page="topbar.jsp" />

            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon primary"><i class="fas fa-bed"></i></div>
                    <div class="stat-label">Total Rooms</div>
                    <div class="stat-value">50</div>
                    <div class="stat-change up">
                        <i class="fas fa-arrow-up"></i> 100% Available
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon success"><i class="fas fa-calendar-check"></i></div>
                    <div class="stat-label">Active Reservations</div>
                    <div class="stat-value">32</div>
                    <div class="stat-change up">
                        <i class="fas fa-arrow-up"></i> +8 from last week
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon accent"><i class="fas fa-users"></i></div>
                    <div class="stat-label">Guests Today</div>
                    <div class="stat-value">45</div>
                    <div class="stat-change up">
                        <i class="fas fa-arrow-up"></i> +5 check-ins
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon info"><i class="fas fa-dollar-sign"></i></div>
                    <div class="stat-label">Revenue (Monthly)</div>
                    <div class="stat-value">2.4M</div>
                    <div class="stat-change up">
                        <i class="fas fa-arrow-up"></i> +12% vs last month
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon warning"><i class="fas fa-percentage"></i></div>
                    <div class="stat-label">Occupancy Rate</div>
                    <div class="stat-value">64%</div>
                    <div class="stat-change up">
                        <i class="fas fa-arrow-up"></i> Above average
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon danger"><i class="fas fa-exclamation-triangle"></i></div>
                    <div class="stat-label">Pending Issues</div>
                    <div class="stat-value">3</div>
                    <div class="stat-change down">
                        <i class="fas fa-arrow-down"></i> Needs attention
                    </div>
                </div>
            </div>

        </div>
    </main>

    <script src="js/admindashboard.js"></script>
</body>
</html>
