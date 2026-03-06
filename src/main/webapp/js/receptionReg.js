window.onload = function() {
  
    const user = sessionStorage.getItem('user');
    const role = sessionStorage.getItem('role');
    
    if (!user || role !== 'ADMIN') {
        window.location.href = 'login.jsp';
        return;
    }
    
    if(document.getElementById('displayUsername')) {
        document.getElementById('displayUsername').textContent = user;
    }

    
    const togglePassword = document.getElementById('togglePassword');
    const passwordInput = document.getElementById('password');
    
    if (togglePassword && passwordInput) {
        togglePassword.addEventListener('click', function() {
            const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
            passwordInput.setAttribute('type', type);
            this.classList.toggle('fa-eye');
            this.classList.toggle('fa-eye-slash');
        });
    }

    
    const passwordStrength = document.getElementById('passwordStrength');
    if (passwordInput && passwordStrength) {
        passwordInput.addEventListener('input', function() {
            const password = this.value;
            if (password.length === 0) {
                passwordStrength.style.display = 'none';
                return;
            }
            
            passwordStrength.style.display = 'block';
            let strength = 0;
            if (password.length >= 6) strength++;
            if (password.length >= 10) strength++;
            if (/[a-z]/.test(password) && /[A-Z]/.test(password)) strength++;
            if (/\d/.test(password)) strength++;
            if (/[^a-zA-Z\d]/.test(password)) strength++;
            
            passwordStrength.className = 'password-strength';
            const strengthText = passwordStrength.querySelector('.strength-text');
            
            if (strength <= 2) {
                passwordStrength.classList.add('strength-weak');
                strengthText.textContent = 'Weak';
            } else if (strength <= 4) {
                passwordStrength.classList.add('strength-medium');
                strengthText.textContent = 'Medium';
            } else {
                passwordStrength.classList.add('strength-strong');
                strengthText.textContent = 'Strong';
            }
        });
    }
};


function resetForm() {
    if (confirm('Are you sure you want to clear the form?')) {
        document.getElementById('receptionistForm').reset();
        document.getElementById('passwordStrength').style.display = 'none';
    }
}