<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register Receptionist | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    
    <link rel="stylesheet" href="css/admindashboard.css"> <link rel="stylesheet" href="css/receptionReg.css">
</head>
<body>

    <jsp:include page="sidebar.jsp" />
    
    <main class="main-content">
        <div class="fade-in">
            <jsp:include page="topbar.jsp" />
            
            <div class="content-card">
                <div class="form-header">
                    <h2>New Receptionist Registration</h2>
                    <p>Please fill in all the required information to register a new receptionist</p>
                </div>
                
                <% 
                    String status = request.getParameter("status");
                    if ("success".equals(status)) {
                %>
                    <div class="alert success">
                        <i class="fas fa-check-circle"></i>
                        <span>Receptionist registered successfully!</span>
                    </div>
                <% 
                    } else if ("failed".equals(status)) {
                %>
                    <div class="alert error">
                        <i class="fas fa-exclamation-circle"></i>
                        <span>Registration failed. Please try again.</span>
                    </div>
                <% 
                    }
                %>
                
                <div class="form-note">
                    <i class="fas fa-info-circle"></i>
                    <strong>Note:</strong> Ensure the receptionist's credentials are saved securely.
                </div>
                
                <form action="RegisterReceptionist" method="post" id="receptionistForm">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="fullName"><i class="fas fa-user"></i> Full Name</label>
                            <input type="text" id="fullName" name="fullName" class="form-control" placeholder="Enter full name" required>
                        </div>
                        <div class="form-group">
                            <label for="email"><i class="fas fa-envelope"></i> Email Address</label>
                            <input type="email" id="email" name="email" class="form-control" placeholder="example@oceanview.com" required>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="phone"><i class="fas fa-phone"></i> Phone Number</label>
                            <input type="tel" id="phone" name="phone" class="form-control" placeholder="+94 XX XXX XXXX" required>
                        </div>
                        <div class="form-group">
                            <label for="address"><i class="fas fa-map-marker-alt"></i> Address</label>
                            <input type="text" id="address" name="address" class="form-control" placeholder="Enter address" required>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="username"><i class="fas fa-user-circle"></i> Username</label>
                            <input type="text" id="username" name="username" class="form-control" placeholder="Create username" minlength="4" required>
                        </div>
                        <div class="form-group">
                            <label for="password"><i class="fas fa-lock"></i> Password</label>
                            <div class="password-field">
                                <input type="password" id="password" name="password" class="form-control" placeholder="Create password" minlength="6" required>
                                <i class="fas fa-eye password-toggle" id="togglePassword"></i>
                            </div>
                            <div class="password-strength" id="passwordStrength">
                                <div class="strength-bar"><div class="strength-fill"></div></div>
                                <span class="strength-text"></span>
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <button type="submit" class="btn-submit"><i class="fas fa-user-plus"></i> Register</button>
                        <button type="button" class="btn-cancel" onclick="resetForm()"><i class="fas fa-redo"></i> Reset</button>
                    </div>
                </form>
            </div>
        </div>
    </main>
    
    <script src="js/receptionReg.js"></script>
</body>
</html>