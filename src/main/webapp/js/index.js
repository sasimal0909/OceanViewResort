const video = document.getElementById('heroVideo');
const btnIcon = document.getElementById('btnIcon');

window.addEventListener('DOMContentLoaded', function () {
    video.play().then(function () {
        btnIcon.textContent = '⏸';
    }).catch(function (error) {
        setTimeout(function () {
            video.play().then(function () {
                btnIcon.textContent = '⏸';
            }).catch(function (err) {
                btnIcon.textContent = '▶';
            });
        }, 100);
    });
});

window.addEventListener('scroll', function () {
    const header = document.getElementById('header');
    if (window.scrollY > 100) {
        header.classList.add('scrolled');
    } else {
        header.classList.remove('scrolled');
    }
});

function toggleMenu() {
    document.getElementById('sideMenu').classList.toggle('active');
}

function toggleVideo() {
    if (video.paused) {
        video.play();
        btnIcon.textContent = '⏸';
    } else {
        video.pause();
        btnIcon.textContent = '▶';
    }
}

document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({ behavior: 'smooth' });
            if (document.getElementById('sideMenu').classList.contains('active')) {
                toggleMenu();
            }
        }
    });
});