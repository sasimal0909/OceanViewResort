<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist" %>
<%
    // Session guard
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    if (loggedIn == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Guest | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/admindashboard.css">
    <link rel="stylesheet" href="css/receptionReg.css">
    <link rel="stylesheet" href="css/receptionistDashboard.css">
</head>
<body>

    <jsp:include page="receptionistSidebar.jsp" />

    <main class="main-content">
        <div class="fade-in">

            <jsp:include page="receptionistHeader.jsp" />

            <div class="content-card">
                <div class="form-header">
                    <h2>Add New Guest</h2>
                    <p>Please fill in all the required information to register a new guest</p>
                </div>

                <%
                    String status = request.getParameter("status");
                    if ("success".equals(status)) {
                %>
                    <div class="alert success">
                        <i class="fas fa-check-circle"></i>
                        <span>Guest registered successfully!</span>
                    </div>
                <%
                    } else if ("failed".equals(status)) {
                %>
                    <div class="alert error">
                        <i class="fas fa-exclamation-circle"></i>
                        <span>Registration failed. Please check the details and try again.</span>
                    </div>
                <%
                    }
                %>

                <div class="form-note">
                    <i class="fas fa-info-circle"></i>
                    <strong>Note:</strong> Guest ID Number and Email must be unique for each guest.
                </div>

                <form action="AddGuest" method="post" id="addGuestForm">

                    <div class="form-row">
                        <div class="form-group">
                            <label for="guestName">
                                <i class="fas fa-user"></i> Guest Name
                            </label>
                            <input type="text" id="guestName" name="guestName"
                                   class="form-control" placeholder="Enter full name" required>
                        </div>
                        <div class="form-group">
                            <label for="email">
                                <i class="fas fa-envelope"></i> Email Address
                            </label>
                            <input type="email" id="email" name="email"
                                   class="form-control" placeholder="example@email.com" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="phone">
                                <i class="fas fa-phone"></i> Phone Number
                            </label>
                            <input type="tel" id="phone" name="phone"
                                   class="form-control" placeholder="+94 XX XXX XXXX" required>
                        </div>
                        <div class="form-group">
                            <label for="idNumber">
                                <i class="fas fa-id-card"></i> ID Number
                            </label>
                            <input type="text" id="idNumber" name="idNumber"
                                   class="form-control" placeholder="National ID / Passport No." required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="address">
                            <i class="fas fa-map-marker-alt"></i> Address
                        </label>
                        <input type="text" id="address" name="address"
                               class="form-control" placeholder="Enter full address" required>
                    </div>

                    <div class="form-row">
                        <button type="submit" class="btn-submit">
                            <i class="fas fa-user-plus"></i> Add Guest
                        </button>
                        <button type="reset" class="btn-cancel">
                            <i class="fas fa-redo"></i> Reset
                        </button>
                    </div>

                </form>
            </div>

        </div>
    </main>

</body>
</html>
