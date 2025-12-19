document.getElementById('login-form').addEventListener('submit', async (e) => {
    e.preventDefault();
    
    const email = document.getElementById('email').value;
    const password = document.getElementById('password').value;
    
    const response = await fetch('/api/auth/login.php', {
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
        body: JSON.stringify({email, password})
    });
    
    const data = await response.json();
    const mensaje = document.getElementById('mensaje');
    
    if (data.success) {
        mensaje.innerHTML = '<div class="alert alert-success">Login exitoso. Redirigiendo...</div>';
        setTimeout(() => window.location.href = 'index.html', 1000);
    } else {
        mensaje.innerHTML = '<div class="alert alert-error">' + data.message + '</div>';
    }
});
