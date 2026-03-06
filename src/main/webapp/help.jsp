<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Receptionist" %>
<%
    Receptionist loggedIn = (Receptionist) session.getAttribute("receptionist");
    if (loggedIn == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Help | Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="css/admindashboard.css">
    <link rel="stylesheet" href="css/receptionReg.css">
    <link rel="stylesheet" href="css/receptionistDashboard.css">
    <link rel="stylesheet" href="css/help.css">
</head>
<body>
<jsp:include page="receptionistSidebar.jsp" />
<main class="main-content">
<div class="fade-in">
<jsp:include page="receptionistHeader.jsp" />

<div class="content-card help-card">
    <div class="form-header">
        <h2><i class="fas fa-question-circle" style="color:var(--accent);"></i> Receptionist Help Guide</h2>
        <p>Step-by-step instructions for all system features</p>
    </div>

    
    <div class="help-nav">
        <a href="#sec-guest"    class="help-nav-pill"><i class="fas fa-user-plus"></i> Add Guest</a>
        <a href="#sec-book"     class="help-nav-pill"><i class="fas fa-calendar-plus"></i> Book Room</a>
        <a href="#sec-view"     class="help-nav-pill"><i class="fas fa-list"></i> View Reservations</a>
        <a href="#sec-checkin"  class="help-nav-pill"><i class="fas fa-sign-in-alt"></i> Check In</a>
        <a href="#sec-checkout" class="help-nav-pill"><i class="fas fa-sign-out-alt"></i> Check Out</a>
        <a href="#sec-bill"     class="help-nav-pill"><i class="fas fa-file-invoice"></i> Billing</a>
        <a href="#sec-rooms"    class="help-nav-pill"><i class="fas fa-bed"></i> View Rooms</a>
        <a href="#sec-status"   class="help-nav-pill"><i class="fas fa-info-circle"></i> Statuses</a>
    </div>

    
    <div class="help-section" id="sec-guest">
        <div class="help-section-header">
            <div class="help-icon-wrap" style="background:rgba(44,95,93,0.1); color:var(--primary);">
                <i class="fas fa-user-plus"></i>
            </div>
            <div>
                <h3>Step 1 — Add a New Guest</h3>
                <p>Before making any booking, the guest must be registered in the system.</p>
            </div>
        </div>
        <div class="help-steps">
            <div class="help-step">
                <span class="help-step-num">1</span>
                <div>Click <strong>Add Guest</strong> in the left sidebar.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">2</span>
                <div>Fill in the guest's <strong>Full Name</strong>, <strong>Email</strong>, <strong>Phone Number</strong>, <strong>ID Number</strong> (NIC or Passport), and <strong>Address</strong>.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">3</span>
                <div>Click <strong>Add Guest</strong>. A success message confirms the guest is registered.</div>
            </div>
        </div>
        <div class="help-note">
            <i class="fas fa-lightbulb"></i>
            <span>Each guest's <strong>Email</strong> and <strong>ID Number</strong> must be unique. If you see a "failed" message, the guest may already be registered — check <strong>View Guests</strong> first.</span>
        </div>
    </div>

   
    <div class="help-section" id="sec-book">
        <div class="help-section-header">
            <div class="help-icon-wrap" style="background:rgba(201,160,99,0.15); color:var(--accent);">
                <i class="fas fa-calendar-plus"></i>
            </div>
            <div>
                <h3>Step 2 — Book a Room</h3>
                <p>A 3-step process: find guest → set dates → confirm room.</p>
            </div>
        </div>
        <div class="help-steps">
            <div class="help-step">
                <span class="help-step-num">1</span>
                <div>Click <strong>Book Room</strong> in the sidebar. In Step 1, type the guest's name or ID number and click <strong>Search</strong>.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">2</span>
                <div>Click <strong>Select</strong> next to the guest from the results table.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">3</span>
                <div>In Step 2, choose the <strong>Room Type</strong>, <strong>Check-in Date</strong> and <strong>Check-out Date</strong>. Check-out must be at least 1 day after check-in.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">4</span>
                <div>Click <strong>Find Available Rooms</strong>. Only rooms with no conflicting bookings will appear.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">5</span>
                <div>Click a room row to select it, then click <strong>Confirm Booking</strong>. A unique Reservation Number is auto-generated.</div>
            </div>
        </div>
        <div class="help-note">
            <i class="fas fa-lightbulb"></i>
            <span>If a room is booked from March 3 to March 9, the next available date is <strong>March 10</strong>. The room will not appear for any overlapping dates.</span>
        </div>
    </div>

    
    <div class="help-section" id="sec-view">
        <div class="help-section-header">
            <div class="help-icon-wrap" style="background:rgba(23,162,184,0.1); color:var(--info);">
                <i class="fas fa-list-alt"></i>
            </div>
            <div>
                <h3>Step 3 — View Reservations</h3>
                <p>See all bookings and manage their status.</p>
            </div>
        </div>
        <div class="help-steps">
            <div class="help-step">
                <span class="help-step-num">1</span>
                <div>Click <strong>View Rooms</strong> in the sidebar to see the full reservations table.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">2</span>
                <div>Each row shows the Reservation Number, Guest, Room, Dates, and Status.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">3</span>
                <div>Click the <strong>View</strong> button on any row to open the detail panel below the table.</div>
            </div>
        </div>
    </div>

    
    <div class="help-section" id="sec-checkin">
        <div class="help-section-header">
            <div class="help-icon-wrap" style="background:rgba(40,167,69,0.1); color:var(--success);">
                <i class="fas fa-sign-in-alt"></i>
            </div>
            <div>
                <h3>Step 4 — Check In a Guest</h3>
                <p>Mark the guest as arrived and the room as occupied.</p>
            </div>
        </div>
        <div class="help-steps">
            <div class="help-step">
                <span class="help-step-num">1</span>
                <div>Open the reservation from <strong>View Rooms</strong> using the <strong>View</strong> button.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">2</span>
                <div>In the detail panel, click the green <strong>Check In</strong> button. This is only active when the reservation status is <strong>Pending</strong>.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">3</span>
                <div>The reservation status changes to <strong>CheckedIn</strong> and the room status changes to <strong>Booked</strong>.</div>
            </div>
        </div>
        <div class="help-note">
            <i class="fas fa-lightbulb"></i>
            <span>The <strong>Check In</strong> button is disabled for reservations that are already CheckedIn, CheckedOut, or Cancelled.</span>
        </div>
    </div>

    
    <div class="help-section" id="sec-checkout">
        <div class="help-section-header">
            <div class="help-icon-wrap" style="background:rgba(23,162,184,0.1); color:var(--info);">
                <i class="fas fa-sign-out-alt"></i>
            </div>
            <div>
                <h3>Step 5 — Check Out a Guest</h3>
                <p>Complete the guest's stay and proceed to billing.</p>
            </div>
        </div>
        <div class="help-steps">
            <div class="help-step">
                <span class="help-step-num">1</span>
                <div>Open the reservation (status must be <strong>CheckedIn</strong>) and click <strong>Check Out</strong>.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">2</span>
                <div>If today's date matches the scheduled checkout date, the system will proceed to the <strong>Checkout Summary</strong> page.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">3</span>
                <div>If today is <strong>before</strong> the scheduled checkout date, you will see an <em>"Early Checkout"</em> warning. Update the checkout date using the <strong>Update Date</strong> form first, then click Check Out again.</div>
            </div>
        </div>
        <div class="help-note warning-note">
            <i class="fas fa-exclamation-triangle"></i>
            <span>You <strong>cannot</strong> set the checkout date to the same day as check-in. The system will show an error if you attempt this.</span>
        </div>
    </div>

    
    <div class="help-section" id="sec-bill">
        <div class="help-section-header">
            <div class="help-icon-wrap" style="background:rgba(201,160,99,0.15); color:var(--accent);">
                <i class="fas fa-file-invoice-dollar"></i>
            </div>
            <div>
                <h3>Step 6 — Generate Bill &amp; Print Receipt</h3>
                <p>Create the final bill and print a receipt for the guest.</p>
            </div>
        </div>
        <div class="help-steps">
            <div class="help-step">
                <span class="help-step-num">1</span>
                <div>After clicking <strong>Check Out</strong>, the <strong>Checkout Summary</strong> page appears showing guest details, room, dates, nights stayed, price per night (LKR), and total amount.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">2</span>
                <div>Review the details. Total = <strong>Nights Stayed × Price per Night (LKR)</strong>.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">3</span>
                <div>Click <strong>Generate Bill &amp; Checkout</strong>. The bill is saved with a unique Bill Number and the reservation is marked <strong>CheckedOut</strong>. The room becomes <strong>Available</strong> again.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">4</span>
                <div>The <strong>Receipt</strong> page loads automatically. Click <strong>Print Receipt</strong> to open the browser print dialog and print or save as PDF.</div>
            </div>
        </div>
    </div>

    
    <div class="help-section" id="sec-rooms">
        <div class="help-section-header">
            <div class="help-icon-wrap" style="background:rgba(44,95,93,0.1); color:var(--primary);">
                <i class="fas fa-bed"></i>
            </div>
            <div>
                <h3>Viewing All Rooms</h3>
                <p>Check room inventory and current availability at a glance.</p>
            </div>
        </div>
        <div class="help-steps">
            <div class="help-step">
                <span class="help-step-num">1</span>
                <div>Click <strong>View Rooms</strong> (the room inventory page, not reservations) in the sidebar.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">2</span>
                <div>Use the filter buttons (<strong>All / Available / Booked / Maintenance</strong>) to narrow the list.</div>
            </div>
            <div class="help-step">
                <span class="help-step-num">3</span>
                <div>Use the search box to find a specific room by number or type.</div>
            </div>
        </div>
    </div>

    
    <div class="help-section" id="sec-status">
        <div class="help-section-header">
            <div class="help-icon-wrap" style="background:rgba(255,193,7,0.1); color:var(--warning);">
                <i class="fas fa-info-circle"></i>
            </div>
            <div>
                <h3>Status Reference Guide</h3>
                <p>What each status means across the system.</p>
            </div>
        </div>

        <div class="status-ref-grid">
            <div class="status-ref-group">
                <div class="status-ref-title">Reservation Statuses</div>
                <div class="status-ref-row">
                    <span class="status-badge status-pending">Pending</span>
                    <span>Booking confirmed but guest has not yet arrived.</span>
                </div>
                <div class="status-ref-row">
                    <span class="status-badge status-checkedin">CheckedIn</span>
                    <span>Guest is currently staying in the room.</span>
                </div>
                <div class="status-ref-row">
                    <span class="status-badge status-checkedout">CheckedOut</span>
                    <span>Guest has departed. Bill has been generated.</span>
                </div>
                <div class="status-ref-row">
                    <span class="status-badge status-cancelled">Cancelled</span>
                    <span>Reservation was cancelled before check-in.</span>
                </div>
            </div>
            <div class="status-ref-group">
                <div class="status-ref-title">Room Statuses</div>
                <div class="status-ref-row">
                    <span class="status-badge status-checkedin">Available</span>
                    <span>Room is free and can be booked.</span>
                </div>
                <div class="status-ref-row">
                    <span class="status-badge status-pending">Booked</span>
                    <span>Room is currently occupied by a checked-in guest.</span>
                </div>
                <div class="status-ref-row">
                    <span class="status-badge status-cancelled">Maintenance</span>
                    <span>Room is under maintenance and cannot be booked.</span>
                </div>
            </div>
        </div>
    </div>

    
    <div class="help-contact">
        <i class="fas fa-headset"></i>
        <div>
            <strong>Need further help?</strong>
            <p>Contact the system administrator or call the IT support desk at <strong>+94 11 234 5678</strong>.</p>
        </div>
    </div>

</div>
</div>
</main>
</body>
</html>
