<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us | Ocean View Resort — Barefoot Luxury in Galle</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;0,700;1,300;1,400&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        :root {
            --primary: #2c5f5d;
            --accent:  #c9a063;
            --dark:    #1a3a3a;
        }

        body {
            font-family: 'Lato', sans-serif;
            color: var(--dark);
            overflow-x: hidden;
        }

        h1, h2, h3, h4 {
            font-family: 'Cormorant Garamond', serif;
            font-weight: 400;
        }

       
        .header {
            position: fixed;
            top: 0;
            width: 100%;
            padding: 25px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            z-index: 1000;
            transition: 0.3s;
        }

        .header.scrolled {
            background: rgba(255,255,255,0.98);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
            padding: 10px 50px;
        }

        .logo-container { display: flex; align-items: center; }

        .logo-img {
            height: 135px;
            width: auto;
            display: block;
            transition: 0.3s;
        }

        .header.scrolled .logo-img { height: 45px; }

        .header-right { display: flex; gap: 30px; align-items: center; }

        .contact-info {
            display: flex;
            gap: 20px;
            font-size: 13px;
            color: white;
        }

        .header.scrolled .contact-info { color: var(--dark); }

        .contact-info a {
            color: inherit;
            text-decoration: none;
            transition: 0.3s;
        }

        .contact-info a:hover { color: var(--accent); }

        .book-btn {
            background: var(--accent);
            color: white;
            padding: 12px 30px;
            text-decoration: none;
            font-size: 11px;
            letter-spacing: 2px;
            text-transform: uppercase;
            transition: 0.3s;
        }

        .book-btn:hover { background: var(--primary); }

        .menu-toggle {
            width: 30px;
            height: 20px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            cursor: pointer;
        }

        .menu-toggle span {
            width: 100%;
            height: 2px;
            background: white;
            transition: 0.3s;
        }

        .header.scrolled .menu-toggle span { background: var(--dark); }

        
        .side-menu {
            position: fixed;
            top: 0;
            right: -100%;
            width: 100%;
            max-width: 450px;
            height: 100vh;
            background: var(--primary);
            z-index: 2000;
            transition: 0.4s;
            padding: 80px 50px;
            overflow-y: auto;
        }

        .side-menu.active { right: 0; }

        .menu-close {
            position: absolute;
            top: 25px;
            right: 30px;
            font-size: 40px;
            color: white;
            cursor: pointer;
            background: none;
            border: none;
            line-height: 1;
        }

        .menu-nav { list-style: none; margin-top: 40px; }
        .menu-nav li { margin-bottom: 5px; }

        .menu-nav a {
            color: white;
            text-decoration: none;
            font-size: 36px;
            font-family: 'Cormorant Garamond', serif;
            font-weight: 300;
            display: block;
            padding: 15px 0;
            transition: 0.3s;
        }

        .menu-nav a:hover { color: var(--accent); padding-left: 10px; }

        .menu-lang { margin-top: 50px; color: white; font-size: 14px; letter-spacing: 2px; }

        
        .page-hero {
            position: relative;
            height: 70vh;
            display: flex;
            align-items: flex-end;
            background: linear-gradient(
                rgba(26,58,58,0.55),
                rgba(26,58,58,0.75)
            ),
            url('https://images.unsplash.com/photo-1540541338287-41700207dee6?w=1920')
            center/cover no-repeat;
        }

        .page-hero-content {
            position: relative;
            z-index: 2;
            padding: 0 50px 80px;
            color: white;
        }

        .page-hero .label {
            font-size: 12px;
            letter-spacing: 4px;
            text-transform: uppercase;
            color: var(--accent);
            margin-bottom: 20px;
        }

        .page-hero h1 {
            font-size: 90px;
            font-weight: 300;
            line-height: 1.05;
        }

        
        .breadcrumb {
            background: white;
            padding: 18px 50px;
            font-size: 13px;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            border-bottom: 1px solid #e8e3dc;
        }

        .breadcrumb a {
            color: var(--primary);
            text-decoration: none;
            transition: 0.3s;
        }

        .breadcrumb a:hover { color: var(--accent); }

        .breadcrumb span { color: #999; }

        
        .label {
            font-size: 12px;
            letter-spacing: 3px;
            text-transform: uppercase;
            color: var(--accent);
            margin-bottom: 20px;
        }

        .section-header { text-align: center; margin-bottom: 70px; }
        .section-header h2 { font-size: 56px; margin-bottom: 20px; }

        .description {
            font-size: 18px;
            line-height: 1.9;
            color: #666;
            max-width: 800px;
            margin: 0 auto;
        }

        
        .story-section {
            padding: 130px 50px;
            background: white;
        }

        .story-grid {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 80px;
            align-items: center;
        }

        .story-image-wrap {
            position: relative;
            height: 580px;
        }

        .story-img-main {
            position: absolute;
            inset: 0;
            background: url('https://images.unsplash.com/photo-1561501900-3701fa6a0864?w=900')
                        center/cover no-repeat;
        }

        .story-img-badge {
            position: absolute;
            bottom: -30px;
            right: -30px;
            width: 180px;
            height: 180px;
            background: var(--primary);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
            padding: 20px;
        }

        .story-img-badge strong {
            font-size: 52px;
            font-family: 'Cormorant Garamond', serif;
            line-height: 1;
        }

        .story-img-badge span {
            font-size: 11px;
            letter-spacing: 2px;
            text-transform: uppercase;
            opacity: 0.85;
        }

        .story-content h2 {
            font-size: 52px;
            margin-bottom: 30px;
            line-height: 1.15;
        }

        .story-content h2 em {
            font-style: italic;
            color: var(--accent);
        }

        .story-content p {
            font-size: 16px;
            line-height: 1.9;
            color: #666;
            margin-bottom: 20px;
        }

        .story-content p strong { color: var(--primary); font-weight: 600; }

        
        .mvv-section {
            padding: 130px 50px;
            background: #f8f6f3;
        }

        .mvv-grid {
            max-width: 1200px;
            margin: 80px auto 0;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 2px;
            background: #e8e3dc;
        }

        .mvv-card {
            background: white;
            padding: 60px 50px;
            text-align: center;
            transition: 0.4s;
            position: relative;
        }

        .mvv-card::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 0;
            height: 3px;
            background: var(--accent);
            transition: 0.4s;
        }

        .mvv-card:hover::after { width: 100%; }
        .mvv-card:hover { background: #fafaf8; }

        .mvv-icon {
            font-size: 60px;
            margin-bottom: 25px;
            display: block;
        }

        .mvv-card h3 { font-size: 32px; margin-bottom: 20px; }

        .mvv-card p {
            font-size: 15px;
            color: #666;
            line-height: 1.8;
        }

        
        .features-section {
            padding: 130px 50px;
            background: white;
        }

        .features-grid {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 50px;
        }

        .feature-item {
            text-align: center;
            padding: 50px 30px;
            border: 1px solid #e8e3dc;
            transition: 0.4s;
        }

        .feature-item:hover {
            border-color: var(--accent);
            transform: translateY(-8px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.08);
        }

        .feature-item .icon {
            font-size: 52px;
            margin-bottom: 22px;
            display: block;
        }

        .feature-item h4 { font-size: 24px; margin-bottom: 14px; }

        .feature-item p { font-size: 15px; color: #666; line-height: 1.7; }

        
        .team-section {
            padding: 130px 50px;
            background: var(--dark);
        }

        .team-section .section-header h2 { color: white; }
        .team-section .description { color: rgba(255,255,255,0.65); }

        .team-grid {
            max-width: 1200px;
            margin: 80px auto 0;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 2px;
            background: rgba(255,255,255,0.1);
        }

        .team-member {
            background: var(--dark);
            padding: 50px 30px;
            text-align: center;
            transition: 0.4s;
        }

        .team-member:hover { background: var(--primary); }

        .team-avatar {
            font-size: 70px;
            display: block;
            margin-bottom: 20px;
        }

        .team-member h4 { font-size: 24px; color: white; margin-bottom: 10px; }
        .team-member .role-title { font-size: 14px; color: var(--accent); letter-spacing: 1.5px; text-transform: uppercase; margin-bottom: 10px; }
        .team-member .role-desc { font-size: 13px; color: rgba(255,255,255,0.5); font-style: italic; }

        
        .timeline-section {
            padding: 130px 50px;
            background: #f8f6f3;
        }

        .timeline {
            max-width: 900px;
            margin: 80px auto 0;
            position: relative;
        }

        .timeline::before {
            content: '';
            position: absolute;
            left: 50%;
            top: 0;
            bottom: 0;
            width: 1px;
            background: #c9a063;
            transform: translateX(-50%);
        }

        .timeline-item {
            display: grid;
            grid-template-columns: 1fr 60px 1fr;
            gap: 0;
            margin-bottom: 70px;
            align-items: start;
        }

        .timeline-item:nth-child(odd) .tl-content { grid-column: 1; text-align: right; padding-right: 50px; }
        .timeline-item:nth-child(odd) .tl-empty { grid-column: 2; }
        .timeline-item:nth-child(odd) .tl-blank { grid-column: 3; }

        .timeline-item:nth-child(even) .tl-blank { grid-column: 1; }
        .timeline-item:nth-child(even) .tl-empty { grid-column: 2; }
        .timeline-item:nth-child(even) .tl-content { grid-column: 3; text-align: left; padding-left: 50px; }

        .tl-dot {
            width: 14px;
            height: 14px;
            background: var(--accent);
            border-radius: 50%;
            margin: 0 auto;
            position: relative;
            top: 6px;
        }

        .tl-year {
            font-size: 42px;
            font-family: 'Cormorant Garamond', serif;
            color: var(--primary);
            line-height: 1;
            margin-bottom: 10px;
        }

        .tl-content h4 { font-size: 22px; margin-bottom: 12px; }
        .tl-content p { font-size: 15px; color: #666; line-height: 1.8; }

        
        .stats-section {
            padding: 100px 50px;
            background: var(--primary);
        }

        .stats-grid {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 2px;
            background: rgba(255,255,255,0.15);
        }

        .stat-card {
            background: var(--primary);
            padding: 60px 30px;
            text-align: center;
            transition: 0.4s;
        }

        .stat-card:hover { background: var(--dark); }

        .stat-num {
            font-size: 56px;
            color: white;
            font-family: 'Cormorant Garamond', serif;
            font-weight: 600;
            margin-bottom: 12px;
            display: block;
        }

        .stat-label {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: rgba(255,255,255,0.65);
        }

        
        .contact-section {
            padding: 130px 50px;
            background: white;
        }

        .contact-grid {
            max-width: 1100px;
            margin: 80px auto 0;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
        }

        .contact-card {
            padding: 50px;
            border: 1px solid #e8e3dc;
        }

        .contact-card h3 {
            font-size: 32px;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--accent);
        }

        .contact-item {
            display: flex;
            align-items: flex-start;
            gap: 20px;
            margin-bottom: 25px;
            font-size: 16px;
            color: #555;
            line-height: 1.6;
        }

        .contact-item .icon { font-size: 22px; flex-shrink: 0; margin-top: 2px; }

        
        .cta-section {
            padding: 130px 50px;
            background: #f8f6f3;
            text-align: center;
        }

        .cta-section h2 { font-size: 64px; margin-bottom: 20px; }
        .cta-section p { font-size: 18px; color: #666; margin-bottom: 50px; max-width: 600px; margin-left: auto; margin-right: auto; }

        .cta-btns { display: flex; gap: 20px; justify-content: center; flex-wrap: wrap; }

        .btn-primary {
            background: var(--accent);
            color: white;
            padding: 18px 50px;
            text-decoration: none;
            font-size: 11px;
            letter-spacing: 2.5px;
            text-transform: uppercase;
            transition: 0.3s;
        }

        .btn-primary:hover { background: var(--primary); }

        .btn-outline-dark {
            border: 1px solid var(--dark);
            color: var(--dark);
            padding: 18px 50px;
            text-decoration: none;
            font-size: 11px;
            letter-spacing: 2.5px;
            text-transform: uppercase;
            transition: 0.3s;
        }

        .btn-outline-dark:hover { background: var(--dark); color: white; }

        
        .footer {
            background: var(--dark);
            color: white;
            padding: 80px 50px 40px;
        }

        .footer-grid {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr;
            gap: 60px;
            max-width: 1400px;
            margin: 0 auto 60px;
        }

        .footer h3 { font-size: 26px; margin-bottom: 20px; }

        .footer p {
            font-size: 15px;
            line-height: 1.8;
            color: rgba(255,255,255,0.7);
            margin-bottom: 25px;
        }

        

        .dashboard-btn {
            display: inline-block;
            padding: 12px 25px;
            color: white;
            text-decoration: none;
            font-size: 12px;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            transition: 0.3s;
        }

        .social { display: flex; gap: 15px; margin-top: 25px; }

        .social a {
            width: 40px;
            height: 40px;
            border: 1px solid rgba(255,255,255,0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-decoration: none;
            transition: 0.3s;
        }

        .social a:hover { background: var(--accent); border-color: var(--accent); }

        .footer-links { list-style: none; }
        .footer-links li { margin-bottom: 12px; }

        .footer-links a {
            color: rgba(255,255,255,0.7);
            text-decoration: none;
            font-size: 15px;
            transition: 0.3s;
        }

        .footer-links a:hover { color: var(--accent); }

        .footer-bottom {
            text-align: center;
            padding-top: 40px;
            border-top: 1px solid rgba(255,255,255,0.1);
            font-size: 13px;
            opacity: 0.6;
        }

        
        .scroll-top {
            position: fixed;
            bottom: 40px;
            right: 40px;
            width: 50px;
            height: 50px;
            background: var(--accent);
            color: white;
            border: none;
            cursor: pointer;
            font-size: 20px;
            opacity: 0;
            visibility: hidden;
            transition: 0.4s;
            z-index: 999;
        }

        .scroll-top.show { opacity: 1; visibility: visible; }
        .scroll-top:hover { background: var(--primary); }

        
        @media (max-width: 1024px) {
            .story-grid, .mvv-grid, .features-grid, .contact-grid { grid-template-columns: 1fr; }
            .team-grid { grid-template-columns: repeat(2,1fr); }
            .stats-grid { grid-template-columns: repeat(2,1fr); }
            .footer-grid { grid-template-columns: 1fr 1fr; }
        }

        @media (max-width: 768px) {
            .header { padding: 20px; }
            .contact-info { display: none; }
            .page-hero h1 { font-size: 52px; }
            .page-hero-content { padding: 0 20px 60px; }
            .story-grid, .features-grid, .team-grid, .stats-grid, .contact-grid, .mvv-grid { grid-template-columns: 1fr; }
            .footer-grid { grid-template-columns: 1fr; }
            .timeline::before { left: 20px; }
            .timeline-item { grid-template-columns: 30px 1fr; }
            .timeline-item:nth-child(odd) .tl-content,
            .timeline-item:nth-child(even) .tl-content { grid-column: 2; text-align: left; padding-left: 20px; padding-right: 0; }
            .timeline-item:nth-child(odd) .tl-empty,
            .timeline-item:nth-child(even) .tl-empty { grid-column: 1; }
            .timeline-item:nth-child(odd) .tl-blank,
            .timeline-item:nth-child(even) .tl-blank { display: none; }
            .story-img-badge { bottom: -20px; right: 10px; }
            .section-header h2 { font-size: 40px; }
            .page-hero h1 { font-size: 44px; }
        }
    </style>
</head>
<body>

   
    <header class="header" id="header">
        <a href="welcome.jsp" class="logo-container">
            <img src="images/Ocienview logo.png" alt="Ocean View Resort Logo" class="logo-img">
        </a>
        <div class="header-right">
            <div class="contact-info">
                <a href="mailto:info@oceanview.lk">info@oceanview.lk</a>
                <a href="tel:+94771234567">+94 (0)77 123 4567</a>
            </div>
            <a href="login.jsp" class="book-btn">Book Your Stay</a>
            <div class="menu-toggle" onclick="toggleMenu()">
                <span></span><span></span><span></span>
            </div>
        </div>
    </header>

    
    <div class="side-menu" id="sideMenu">
        <button class="menu-close" onclick="toggleMenu()">×</button>
        <ul class="menu-nav">
            <li><a href="index.jsp#about">About Us</a></li>
            <li><a href="receotionReg.jsp">Sleeping</a></li>
            <li><a href="index.jsp#experience">Restaurant</a></li>
            <li><a href="index.jsp#experience">Experience</a></li>
            <li><a href="index.jsp#gallery">Gallery</a></li>
            <li><a href="index.jsp#contact">Contact Us</a></li>
            <li><a href="login.jsp">Login</a></li>
        </ul>
        <div class="menu-lang">EN</div>
    </div>

    
    <section class="page-hero">
        <div class="page-hero-content">
            <p class="label">Our Story — Est. 2020</p>
            <h1>About Ocean<br>View Resort</h1>
        </div>
    </section>

    
    <div class="breadcrumb">
        <a href="index.jsp">Home</a> &nbsp;/&nbsp; <span>About Us</span>
    </div>

    
    <section class="story-section">
        <div class="story-grid">
            <div class="story-image-wrap">
                <div class="story-img-main"></div>
                <div class="story-img-badge">
                    <strong>5+</strong>
                    <span>Years of<br>Excellence</span>
                </div>
            </div>
            <div class="story-content">
                <p class="label">Our Beginning</p>
                <h2>A Sanctuary<br><em>Born from the Sea</em></h2>
                <p>Founded in <strong>2020</strong>, Ocean View Resort emerged from a simple vision — to create a place where barefoot luxury and conscious hospitality exist side by side. Nestled on the pristine shores of Galle Bay, our resort was built not just for guests, but for the community that surrounds it.</p>
                <p>What began as a dream to honour Sri Lanka's coastal beauty has grown into a world-class destination. Every corner of this property carries intention — from the organic garden that feeds our kitchen to the handwoven textiles crafted by local artisans.</p>
                <p>We've welcomed thousands of travellers, each leaving with something more than a holiday: a <strong>genuine connection</strong> to place, people, and purpose.</p>
            </div>
        </div>
    </section>

    
    <section class="mvv-section">
        <div class="section-header">
            <p class="label">What Drives Us</p>
            <h2>Our Guiding Principles</h2>
        </div>
        <div class="mvv-grid">
            <div class="mvv-card">
                <span class="mvv-icon">🎯</span>
                <h3>Mission</h3>
                <p>To provide world-class hospitality that exceeds expectations — creating unforgettable experiences in a breathtaking oceanfront setting, while championing sustainable tourism and empowering our local community.</p>
            </div>
            <div class="mvv-card">
                <span class="mvv-icon">🔭</span>
                <h3>Vision</h3>
                <p>To be recognised as Sri Lanka's most thoughtful beachside retreat — celebrated for exceptional service, environmental stewardship, and transformative guest experiences that inspire return visits.</p>
            </div>
            <div class="mvv-card">
                <span class="mvv-icon">💎</span>
                <h3>Values</h3>
                <p>Excellence in service. Integrity in all dealings. Respect for environment and culture. Innovation in hospitality. And genuine care for every guest, every team member, and every neighbour.</p>
            </div>
        </div>
    </section>

    
    <section class="features-section">
        <div class="section-header">
            <p class="label">What Sets Us Apart</p>
            <h2>The Ocean View Difference</h2>
            <p class="description">Every detail — from architecture to amenities — has been shaped by a single question: does this serve the guest, the community, and the coast?</p>
        </div>
        <div class="features-grid">
            <div class="feature-item">
                <span class="icon">🌊</span>
                <h4>Prime Location</h4>
                <p>Direct beach access on Galle's most beautiful shoreline, steps from the Indian Ocean.</p>
            </div>
            <div class="feature-item">
                <span class="icon">🏨</span>
                <h4>50 Luxury Rooms</h4>
                <p>From intimate garden singles to panoramic presidential suites, each space is unique.</p>
            </div>
            <div class="feature-item">
                <span class="icon">🍽️</span>
                <h4>Farm-to-Table Dining</h4>
                <p>Our kitchen draws from a ¼-acre organic garden, celebrating Sri Lankan flavours.</p>
            </div>
            <div class="feature-item">
                <span class="icon">💆</span>
                <h4>Spa & Wellness</h4>
                <p>Traditional Ayurvedic treatments and modern wellness therapies in a coastal sanctuary.</p>
            </div>
            <div class="feature-item">
                <span class="icon">🏊</span>
                <h4>Infinity Pool</h4>
                <p>An oceanfront pool where the horizon dissolves into the sea at golden hour.</p>
            </div>
            <div class="feature-item">
                <span class="icon">🌱</span>
                <h4>Plastic-Free Promise</h4>
                <p>No visible plastics across all guest-facing areas. A conscious resort, always.</p>
            </div>
        </div>
    </section>

    
    <section class="team-section">
        <div class="section-header">
            <p class="label" style="color:var(--accent)">The People Behind It All</p>
            <h2>Meet Our Team</h2>
            <p class="description">Our team is our heartbeat — a group of passionate hospitality professionals dedicated to making every stay extraordinary.</p>
        </div>
        <div class="team-grid">
            <div class="team-member">
                <span class="team-avatar">👨‍💼</span>
                <h4>Rajesh Fernando</h4>
                <p class="role-title">General Manager</p>
                <p class="role-desc">20 years hospitality experience</p>
            </div>
            <div class="team-member">
                <span class="team-avatar">👩‍💼</span>
                <h4>Priya Silva</h4>
                <p class="role-title">Operations Manager</p>
                <p class="role-desc">Expert in luxury hospitality</p>
            </div>
            <div class="team-member">
                <span class="team-avatar">👨‍🍳</span>
                <h4>Chef Kumar Perera</h4>
                <p class="role-title">Executive Chef</p>
                <p class="role-desc">International culinary awards</p>
            </div>
            <div class="team-member">
                <span class="team-avatar">👩‍💻</span>
                <h4>Nisha Jayawardena</h4>
                <p class="role-title">IT & Systems Manager</p>
                <p class="role-desc">Digital transformation expert</p>
            </div>
        </div>
    </section>

    
    <section class="timeline-section">
        <div class="section-header">
            <p class="label">Milestones</p>
            <h2>Our Journey</h2>
        </div>
        <div class="timeline">

            <div class="timeline-item">
                <div class="tl-content">
                    <div class="tl-year">2020</div>
                    <h4>Grand Opening</h4>
                    <p>Ocean View Resort opened its doors with 30 rooms, immediately becoming a favourite among travellers seeking beachside luxury on the Galle coast.</p>
                </div>
                <div class="tl-empty"><div class="tl-dot"></div></div>
                <div class="tl-blank"></div>
            </div>

            <div class="timeline-item">
                <div class="tl-blank"></div>
                <div class="tl-empty"><div class="tl-dot"></div></div>
                <div class="tl-content">
                    <div class="tl-year">2021</div>
                    <h4>Expansion & Awards</h4>
                    <p>Expanded to 50 rooms and received the "Best Beach Resort" award from Sri Lanka Tourism Board, welcoming guests from over 40 countries.</p>
                </div>
            </div>

            <div class="timeline-item">
                <div class="tl-content">
                    <div class="tl-year">2023</div>
                    <h4>Spa & Wellness Centre</h4>
                    <p>Launched our world-class spa featuring traditional Ayurvedic treatments, sound healing, and modern wellness therapies in a dedicated oceanfront pavilion.</p>
                </div>
                <div class="tl-empty"><div class="tl-dot"></div></div>
                <div class="tl-blank"></div>
            </div>

            <div class="timeline-item">
                <div class="tl-blank"></div>
                <div class="tl-empty"><div class="tl-dot"></div></div>
                <div class="tl-content">
                    <div class="tl-year">2025</div>
                    <h4>Digital Transformation</h4>
                    <p>Implemented a cutting-edge reservation management system, enhancing guest experience and operational efficiency across all 50 rooms.</p>
                </div>
            </div>

        </div>
    </section>

    
    <section class="stats-section">
        <div class="stats-grid">
            <div class="stat-card">
                <span class="stat-num">5000+</span>
                <div class="stat-label">Happy Guests</div>
            </div>
            <div class="stat-card">
                <span class="stat-num">50+</span>
                <div class="stat-label">Luxury Rooms</div>
            </div>
            <div class="stat-card">
                <span class="stat-num">4.9★</span>
                <div class="stat-label">Guest Rating</div>
            </div>
            <div class="stat-card">
                <span class="stat-num">24/7</span>
                <div class="stat-label">Service</div>
            </div>
        </div>
    </section>

    
    <section class="contact-section">
        <div class="section-header">
            <p class="label">Find Us</p>
            <h2>Get In Touch</h2>
        </div>
        <div class="contact-grid">
            <div class="contact-card">
                <h3>Location</h3>
                <div class="contact-item">
                    <span class="icon">🏨</span>
                    <div>123 Galle Road, Galle 80000, Sri Lanka</div>
                </div>
                <div class="contact-item">
                    <span class="icon">🚗</span>
                    <div>120 km from Colombo Bandaranaike International Airport</div>
                </div>
                <div class="contact-item">
                    <span class="icon">🏖️</span>
                    <div>Direct beach access on the Indian Ocean</div>
                </div>
            </div>
            <div class="contact-card">
                <h3>Contact Details</h3>
                <div class="contact-item">
                    <span class="icon">📞</span>
                    <div>+94 (0)77 123 4567</div>
                </div>
                <div class="contact-item">
                    <span class="icon">📧</span>
                    <div>info@oceanview.lk</div>
                </div>
                <div class="contact-item">
                    <span class="icon">🌐</span>
                    <div>www.oceanviewresort.lk</div>
                </div>
                <div class="contact-item">
                    <span class="icon">⏰</span>
                    <div>Reception: 24/7 Available</div>
                </div>
            </div>
        </div>
    </section>

    
    <section class="cta-section">
        <p class="label">Your Journey Starts Here</p>
        <h2>Ready to Experience Paradise?</h2>
        <p>Book your stay and discover the art of slow living by the sea.</p>
        <div class="cta-btns">
            <a href="login.jsp" class="btn-primary">Book Your Stay</a>
            <a href="help.jsp" class="btn-outline-dark">Need Help?</a>
        </div>
    </section>

    
    <footer class="footer" id="contact">
        <div class="footer-grid">
            <div>
                <h3>Ocean View Resort</h3>
                <p>A coastal sanctuary in Galle, Sri Lanka, where mindful hospitality meets barefoot luxury. Experience the art of slow living by the sea.</p>

                <div class="social">
                    <a href="#">f</a>
                    <a href="#">i</a>
                    <a href="#">t</a>
                </div>
            </div>
            <div>
                <h3>See also</h3>
                <ul class="footer-links">
                    <li><a href="index.jsp#rooms">Sleeping</a></li>
                    <li><a href="index.jsp#experience">Restaurant</a></li>
                    <li><a href="index.jsp#experience">Experience</a></li>
                    <li><a href="index.jsp#gallery">Gallery</a></li>
                </ul>
            </div>
            <div>
                <h3>Quick Links</h3>
                <ul class="footer-links">
                    <li><a href="aboutus.jsp">About</a></li>
                    <li><a href="#">Privacy Policy</a></li>
                    <li><a href="login.jsp">Login</a></li>
                </ul>
            </div>
            <div>
                <h3>Contact</h3>
                <p>123 Galle Road<br>Galle 80000<br>Sri Lanka</p>
                <p>+94 (0)77 123 4567<br>info@oceanview.lk</p>
            </div>
        </div>
        <div class="footer-bottom">
            <p>© 2025 Ocean View Resort. All rights reserved.</p>
        </div>
    </footer>

    
    <button class="scroll-top" id="scrollBtn" onclick="window.scrollTo({top:0,behavior:'smooth'})">↑</button>

    <script>
        
        window.addEventListener('scroll', function() {
            const header = document.getElementById('header');
            const scrollBtn = document.getElementById('scrollBtn');
            if (window.scrollY > 100) {
                header.classList.add('scrolled');
            } else {
                header.classList.remove('scrolled');
            }
            if (window.scrollY > 300) {
                scrollBtn.classList.add('show');
            } else {
                scrollBtn.classList.remove('show');
            }
        });

        
        function toggleMenu() {
            document.getElementById('sideMenu').classList.toggle('active');
        }

        
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function(e) {
                const href = this.getAttribute('href');
                if (href === '#') return;
                const target = document.querySelector(href);
                if (target) {
                    e.preventDefault();
                    target.scrollIntoView({ behavior: 'smooth' });
                    if (document.getElementById('sideMenu').classList.contains('active')) {
                        toggleMenu();
                    }
                }
            });
        });
    </script>

</body>
</html>
