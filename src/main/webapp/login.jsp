<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/login.css">
</head>
<body>
<%
    String loginStatus = request.getParameter("status");
    String loginType   = request.getParameter("type");
    boolean showError     = "failed".equals(loginStatus);
    boolean showLoggedOut = "loggedout".equals(loginStatus);
%>
    <div class="login-container">

        
        <div class="login-left">
            <div class="logo-section">
                <div class="logo-text">OCEAN VIEW</div>
                <div class="logo-subtitle">Resort Management System</div>
            </div>

            <div class="welcome-text">
                <h2>Welcome Back!</h2>
                <p>Access your dashboard to manage reservations, guests, and daily operations efficiently.</p>
            </div>

            <ul class="features">
                <li><i class="fas fa-check-circle"></i><span>Streamlined Booking Management</span></li>
                <li><i class="fas fa-check-circle"></i><span>Real-time Room Availability</span></li>
                <li><i class="fas fa-check-circle"></i><span>Comprehensive Reporting</span></li>
                <li><i class="fas fa-check-circle"></i><span>Secure &amp; Reliable System</span></li>
            </ul>
        </div>

        
        <div class="login-right">
            <div class="login-header">
                <h1>Sign In</h1>
                <p>Enter your credentials to access your account</p>
            </div>

           
            <% if (showError) { %>
                <div class="error-message" id="errorMessage" style="display:flex;">
                    <i class="fas fa-exclamation-circle"></i>
                    <% if ("ADMIN".equals(loginType)) { %>
                        &nbsp;Invalid admin credentials. Please try again.
                    <% } else if ("RECEPTIONIST".equals(loginType)) { %>
                        &nbsp;Receptionist not found. Check your username and password.
                    <% } else { %>
                        &nbsp;Invalid credentials. Please try again.
                    <% } %>
                </div>
            <% } else { %>
                <div class="error-message" id="errorMessage" style="display:none;">
                    <i class="fas fa-exclamation-circle"></i>
                    <span id="errorText">&nbsp;Invalid credentials. Please try again.</span>
                </div>
            <% } %>

            
            <% if (showLoggedOut) { %>
                <div class="success-message" id="successMessage" style="display:flex;">
                    <i class="fas fa-check-circle"></i>&nbsp;You have been logged out successfully.
                </div>
            <% } else { %>
                <div class="success-message" id="successMessage" style="display:none;">
                    <i class="fas fa-check-circle"></i>&nbsp;Login successful! Redirecting...
                </div>
            <% } %>

            
            <form id="loginForm" action="Login" method="post" onsubmit="handleLogin(event)">
                <div class="form-group">
                    <label>User Type</label>
                    <div class="input-wrapper">
                        <i class="fas fa-user-tag"></i>
                        <select id="userType" name="userType" required>
                            <option value="">Select User Type</option>
                            <option value="ADMIN">Administrator</option>
                            <option value="RECEPTIONIST">Receptionist</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label>Username</label>
                    <div class="input-wrapper">
                        <i class="fas fa-user"></i>
                        <input type="text" id="username" name="username"
                               placeholder="Enter your username" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <div class="input-wrapper">
                        <i class="fas fa-lock"></i>
                        <input type="password" id="password" name="password"
                               placeholder="Enter your password" required>
                        <i class="fas fa-eye password-toggle" id="togglePassword"
                           onclick="togglePasswordVisibility()"></i>
                    </div>
                </div>

                <div class="form-options">
                    <label class="remember-me">
                        <input type="checkbox" id="rememberMe">
                        <span>Remember me</span>
                    </label>
                    <a href="#" class="forgot-password" onclick="showForgotPassword()">Forgot Password?</a>
                </div>

                <button type="submit" class="login-btn">
                    <i class="fas fa-sign-in-alt"></i> Sign In
                </button>
            </form>

            <div class="divider"><span>OR</span></div>

            <div class="back-home">
                <a href="index.jsp"><i class="fas fa-home"></i> Back to Home</a>
            </div>

            <div class="demo-credentials">
                <h4><i class="fas fa-info-circle"></i> Demo Credentials</h4>
                <p><strong>Admin:</strong> Username: admin | Password: admin123</p>
                <p><strong>Receptionist:</strong> Use credentials registered by admin</p>
            </div>
        </div>

    </div>

    <script src="js/login.js"></script>
</body>
</html>
