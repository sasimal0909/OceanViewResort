<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ocean View Resort | Barefoot Luxury in Galle</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600;700&family=Lato:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/index.css">
    <script src="js/index.js"></script>
</head>
<body>
    <header class="header" id="header">
        <a href="index.jsp" class="logo-container">
            <img src="images/Ocienview logo.png" alt="Ocean View Resort Logo" class="logo-img">
        </a>
        <div class="header-right">
            <div class="contact-info">
                <a href="mailto:info@oceanview.lk">info@oceanview.lk</a>
                <a href="tel:+94771234567">+94 (0)77 123 4567</a>
            </div>
            <a href="login.jsp" class="book-btn">Book Your Stay</a>
            <div class="menu-toggle" onclick="toggleMenu()">
                <span></span>
                <span></span>
                <span></span>
            </div>
        </div>
    </header>

    <div class="side-menu" id="sideMenu">
        <button class="menu-close" onclick="toggleMenu()">×</button>
        <ul class="menu-nav">
            <li><a href="aboutus.jsp">About Us</a></li>
            <li><a href="receotionReg.jsp">Sleeping</a></li>
            <li><a href="#experience">Restaurant</a></li>
            <li><a href="#experience">Experience</a></li>
            <li><a href="#gallery">Gallery</a></li>
            <li><a href="#contact">Contact Us</a></li>
            <li><a href="login.jsp">Login</a></li>
        </ul>
        <div class="menu-lang">EN</div>
    </div>

    <section class="hero">
        <div class="hero-fallback"></div>
        <video class="hero-video" autoplay muted loop playsinline id="heroVideo">
            <source src="videos/ocean_view_resort_intro.MP4" type="video/MP4">
        </video>
        <div class="hero-overlay"></div>
        <div class="hero-content">
            <p class="hero-subtitle">ESCAPE TO GALLE BAY – A PLACE OF CALM WATERS, WILD BEAUTY, AND CONSCIOUS HOSPITALITY.</p>
            <h1>Where Barefoot<br>Luxury Meets<br>Purpose</h1>
        </div>
        <div class="video-controls">
            <button class="play-pause" onclick="toggleVideo()" id="playBtn">
                <span id="btnIcon">⏸</span>
            </button>
        </div>
    </section>

    <section class="about" id="about">
        <div class="about-container">
            <p class="label">Hospitality with Intention</p>
            <h2>Ocean View Resort</h2>
            <p class="description">Nestled on the shores of tranquil Galle Bay, Ocean View Resort is more than just a boutique hotel — it's a community-driven, sustainability-focused retreat for those who seek simplicity, beauty, and meaning in their travels. Here, every ingredient has a story, every experience supports the village, and every guest becomes part of something purposeful.</p>
            <div class="stats">
                <div class="stat-box">
                    <div class="stat-num">50+</div>
                    <div class="stat-label">Luxury Rooms</div>
                </div>
                <div class="stat-box">
                    <div class="stat-num">5000+</div>
                    <div class="stat-label">Happy Guests</div>
                </div>
                <div class="stat-box">
                    <div class="stat-num">4.9★</div>
                    <div class="stat-label">Guest Rating</div>
                </div>
                <div class="stat-box">
                    <div class="stat-num">24/7</div>
                    <div class="stat-label">Service</div>
                </div>
            </div>
            <a href="#contact" class="contact-cta">Get in Touch</a>
        </div>
    </section>

    <section class="rooms" id="rooms">
        <div class="section-header">
            <p class="label">Accommodations</p>
            <h2>Rooms</h2>
        </div>
        <div class="rooms-grid">
            <div class="room-card">
                <div class="room-image" style="background-image: url('images/photo-1596394516093-501ba68a0ba6.jpg');"></div>
                <div class="room-info">
                    <p class="room-cat">Classic</p>
                    <h3>Garden View Single</h3>
                    <p class="room-desc">Comfortable single room with garden view, perfect for solo travelers seeking tranquility.</p>
                    <div class="room-bottom">
                        <div class="room-price">
                            <strong>LKR 5,000</strong>
                            per night
                        </div>
                        <a href="login.jsp" class="room-link">Book →</a>
                    </div>
                </div>
            </div>

            <div class="room-card">
                <div class="room-image" style="background-image: url('images/photo-1582719478250-c89cae4dc85b.jpg');"></div>
                <div class="room-info">
                    <p class="room-cat">Premium</p>
                    <h3>Garden Double Suite</h3>
                    <p class="room-desc">Spacious double room with garden view and private balcony for relaxation.</p>
                    <div class="room-bottom">
                        <div class="room-price">
                            <strong>LKR 7,500</strong>
                            per night
                        </div>
                        <a href="login.jsp" class="room-link">Book →</a>
                    </div>
                </div>
            </div>

            <div class="room-card">
                <div class="room-image" style="background-image: url('images/photo-1566665797739-1674de7a421a.jpg');"></div>
                <div class="room-info">
                    <p class="room-cat">Deluxe</p>
                    <h3>Ocean View Deluxe</h3>
                    <p class="room-desc">Premium room with spectacular ocean views and luxury amenities throughout.</p>
                    <div class="room-bottom">
                        <div class="room-price">
                            <strong>LKR 12,000</strong>
                            per night
                        </div>
                        <a href="login.jsp" class="room-link">Book →</a>
                    </div>
                </div>
            </div>

            <div class="room-card">
                <div class="room-image" style="background-image: url('images/photo-1631049307264-da0ec9d70304.jpg');"></div>
                <div class="room-info">
                    <p class="room-cat">Signature</p>
                    <h3>Presidential Suite</h3>
                    <p class="room-desc">Spacious suite with separate living area and stunning panoramic ocean views.</p>
                    <div class="room-bottom">
                        <div class="room-price">
                            <strong>LKR 20,000</strong>
                            per night
                        </div>
                        <a href="login.jsp" class="room-link">Book →</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="experience" id="experience">
        <div class="about-container">
            <p class="label">The Ocean View Experience</p>
            <h2>How We Care</h2>
            <p class="description">Discover a curated collection of meaningful experiences. From ocean adventures and spiritual stillness to vibrant local culture, your journey begins here.</p>
            <div class="exp-grid">
                <div class="exp-card">
                    <div class="exp-icon">🌱</div>
                    <h4>Plastic-Free Promise</h4>
                    <p>No visible plastics across guest-facing areas</p>
                </div>
                <div class="exp-card">
                    <div class="exp-icon">🍃</div>
                    <h4>Organic Garden</h4>
                    <p>¼ Acre organic garden feeding our kitchen</p>
                </div>
                <div class="exp-card">
                    <div class="exp-icon">🍹</div>
                    <h4>Zero-Waste Bar</h4>
                    <p>Cocktails with conscience and sustainability</p>
                </div>
                <div class="exp-card">
                    <div class="exp-icon">🤝</div>
                    <h4>Community Support</h4>
                    <p>Empowering local women & families</p>
                </div>
            </div>
        </div>
    </section>

    <section class="gallery" id="gallery">
        <div class="gallery-item" style="background-image: url('images/photo-1540541338287-41700207dee6.jpg');"></div>
        <div class="gallery-item" style="background-image: url('images/photo-1561501900-3701fa6a0864.jpg');"></div>
        <div class="gallery-item" style="background-image: url('images/photo-1566073771259-6a8506099945.jpg');"></div>
        <div class="gallery-item" style="background-image: url('images/photo-1571003123894-1f0594d2b5d9.jpg');"></div>
        <div class="gallery-item" style="background-image: url('images/photo-1571896349842-33c89424de2d.jpg');"></div>
        <div class="gallery-item" style="background-image: url('images/photo-1582719508461-905c673771fd.jpg');"></div>
        <div class="gallery-item" style="background-image: url('images/photo-1584132967334-10e028bd69f7.jpg');"></div>
        <div class="gallery-item" style="background-image: url('images/photo-1602002418082-a4443e081dd1.jpg');"></div>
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
                    <li><a href="#rooms">Sleeping</a></li>
                    <li><a href="#experience">Restaurant</a></li>
                    <li><a href="#experience">Experience</a></li>
                    <li><a href="#gallery">Gallery</a></li>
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

    <script src="index.js"></script>
</body>
</html>
