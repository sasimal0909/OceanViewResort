<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Room Management | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/admindashboard.css">
    <link rel="stylesheet" href="css/receptionReg.css">
</head>
<body>

    <jsp:include page="sidebar.jsp" />

    <main class="main-content">
        <div class="fade-in">
            <jsp:include page="topbar.jsp" />

            <div class="content-card">
                <div class="form-header">
                    <h2>Add New Room</h2>
                    <p>Register a new room unit into the resort inventory</p>
                </div>

                <%
                    String status = request.getParameter("status");
                    if ("success".equals(status)) {
                %>
                    <div class="alert success">
                        <i class="fas fa-check-circle"></i>
                        <span>Room added successfully!</span>
                    </div>
                <%
                    } else if ("failed".equals(status)) {
                %>
                    <div class="alert error">
                        <i class="fas fa-exclamation-circle"></i>
                        <span>Failed to add room. Please try again.</span>
                    </div>
                <%
                    }
                %>

                <div class="form-note">
                    <i class="fas fa-info-circle"></i>
                    <strong>Note:</strong> All newly added rooms are set to <strong>Available</strong> by default.
                </div>

                <form action="AddRoom" method="post" id="roomForm">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="roomNumber"><i class="fas fa-door-open"></i> Room Number</label>
                            <input type="text" id="roomNumber" name="roomNumber" class="form-control" placeholder="e.g. 101-A" required>
                        </div>
                        <div class="form-group">
                            <label for="roomType"><i class="fas fa-bed"></i> Room Type</label>
                            <select id="roomType" name="roomType" class="form-control" required>
                                <option value="" disabled selected>Select room type</option>
                                <option value="Single">Single</option>
                                <option value="Double">Double</option>
                                <option value="Deluxe">Deluxe</option>
                                <option value="Suite">Suite</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="price"><i class="fas fa-dollar-sign"></i> Price Per Night ($)</label>
                            <input type="number" id="price" name="price" step="0.01" min="0" class="form-control" placeholder="e.g. 150.00" required>
                        </div>
                        <div class="form-group">
                            <label for="capacity"><i class="fas fa-users"></i> Capacity</label>
                            <input type="number" id="capacity" name="capacity" min="1" max="10" class="form-control" placeholder="e.g. 2" required>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="description"><i class="fas fa-align-left"></i> Description</label>
                        <select id="description" name="description" class="form-control">
                            <option value="">-- Select View Type --</option>
                            <option value="View - Garden">View - Garden</option>
                            <option value="View - City">View - City</option>
                            <option value="View - Ocean">View - Ocean</option>
                            <option value="View - Pool">View - Pool</option>
                            <option value="View - Mountains">View - Mountains</option>
                        </select>
                    </div>

                    <div class="form-row">
                        <button type="submit" class="btn-submit"><i class="fas fa-plus-circle"></i> Add Room</button>
                        <button type="reset" class="btn-cancel"><i class="fas fa-redo"></i> Reset</button>
                    </div>
                </form>
            </div>
        </div>
    </main>

</body>
</html>
