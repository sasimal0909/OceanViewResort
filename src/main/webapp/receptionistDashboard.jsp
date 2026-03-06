<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist" %>
<%
    
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    if (loggedIn == null) {
        response.sendRedirect("receptionistLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Receptionist Dashboard | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/admindashboard.css">
    <link rel="stylesheet" href="css/receptionistDashboard.css">
</head>
<body>

    <jsp:include page="receptionistSidebar.jsp" />

    <main class="main-content">
        <div class="fade-in">

            <jsp:include page="receptionistHeader.jsp" />

            
            <div class="stats-grid receptionist-stats">

                <div class="stat-card">
                    <div class="stat-icon primary"><i class="fas fa-bed"></i></div>
                    <div class="stat-label">Available Rooms</div>
                    <div class="stat-value">18</div>
                    <div class="stat-change up">
                        <i class="fas fa-arrow-up"></i> Ready for booking
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon success"><i class="fas fa-calendar-check"></i></div>
                    <div class="stat-label">Today's Check-ins</div>
                    <div class="stat-value">7</div>
                    <div class="stat-change up">
                        <i class="fas fa-arrow-up"></i> +2 since morning
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon warning"><i class="fas fa-sign-out-alt"></i></div>
                    <div class="stat-label">Today's Check-outs</div>
                    <div class="stat-value">4</div>
                    <div class="stat-change down">
                        <i class="fas fa-arrow-down"></i> 2 pending
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon accent"><i class="fas fa-users"></i></div>
                    <div class="stat-label">Current Guests</div>
                    <div class="stat-value">31</div>
                    <div class="stat-change up">
                        <i class="fas fa-arrow-up"></i> Across all rooms
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon info"><i class="fas fa-file-invoice-dollar"></i></div>
                    <div class="stat-label">Pending Bills</div>
                    <div class="stat-value">5</div>
                    <div class="stat-change down">
                        <i class="fas fa-arrow-down"></i> Awaiting payment
                    </div>
                </div>

                <div class="stat-card">
                    <div class="stat-icon danger"><i class="fas fa-tools"></i></div>
                    <div class="stat-label">Rooms in Maintenance</div>
                    <div class="stat-value">2</div>
                    <div class="stat-change down">
                        <i class="fas fa-arrow-down"></i> Unavailable
                    </div>
                </div>

            </div>
        </div>
    </main>

    <script>
        
        const links = document.querySelectorAll('.nav-link');
        links.forEach(link => {
            link.addEventListener('click', function () {
                links.forEach(l => l.classList.remove('active'));
                this.classList.add('active');
            });
        });

        function handleReceptionistLogout() {
            if (confirm('Are you sure you want to logout?')) {
                window.location.href = 'ReceptionistLogout';
            }
        }
    </script>
</body>
</html>
