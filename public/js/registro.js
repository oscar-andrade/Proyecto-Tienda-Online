document.getElementById('registro-form').addEventListener('submit', async (e) => {
    e.preventDefault();
    
    const nombre = document.getElementById('nombre').value;
    const email = document.getElementById('email').value;
    const password = document.getElementById('password').value;
    
    const response = await fetch('/api/auth/registro.php', {
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
        body: JSON.stringify({nombre, email, password})
    });
    
    const data = await response.json();
    const mensaje = document.getElementById('mensaje');
    
    if (data.success) {
        mensaje.innerHTML = '<div class="alert alert-success">Registro exitoso. Redirigiendo...</div>';
        setTimeout(() => window.location.href = 'login.html', 1500);
    } else {
        mensaje.innerHTML = '<div class="alert alert-error">' + data.message + '</div>';
    }
});
