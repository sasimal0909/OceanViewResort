
function togglePasswordVisibility() {
    const passwordInput = document.getElementById('password');
    const toggleIcon    = document.getElementById('togglePassword');

    if (passwordInput.type === 'password') {
        passwordInput.type = 'text';
        toggleIcon.classList.remove('fa-eye');
        toggleIcon.classList.add('fa-eye-slash');
    } else {
        passwordInput.type = 'password';
        toggleIcon.classList.remove('fa-eye-slash');
        toggleIcon.classList.add('fa-eye');
    }
}


function handleLogin(event) {
    const userType = document.getElementById('userType').value;
    const username = document.getElementById('username').value.trim();
    const password = document.getElementById('password').value.trim();

    const errorMessage   = document.getElementById('errorMessage');
    const successMessage = document.getElementById('successMessage');

    
    errorMessage.style.display   = 'none';
    successMessage.style.display = 'none';

    
    if (userType === 'ADMIN') {
        event.preventDefault(); 

        if (username === 'admin' && password === 'admin123') {
            successMessage.style.display = 'flex';
            sessionStorage.setItem('user', username);
            sessionStorage.setItem('role', 'ADMIN');
            setTimeout(() => {
                window.location.href = 'admindashboard.jsp';
            }, 1000);
        } else {
            errorMessage.querySelector('#errorText') 
                ? document.getElementById('errorText').textContent = ' Invalid admin credentials. Please try again.'
                : null;
            errorMessage.style.display = 'flex';
        }
        return;
    }

   
}


function showForgotPassword() {
    alert('Password reset functionality coming soon!\n\nDemo Credentials:\nAdmin: admin / admin123\nReceptionist: Use credentials registered by admin');
}


window.onload = function () {
    const user = sessionStorage.getItem('user');
    const role = sessionStorage.getItem('role');

    if (user && role) {
        if (role === 'ADMIN') {
            window.location.href = 'admindashboard.jsp';
        } else if (role === 'RECEPTIONIST') {
            window.location.href = 'receptionistDashboard.jsp';
        }
    }
};