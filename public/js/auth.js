// Verificar sesión al cargar la página
async function verificarSesion() {
    const response = await fetch('/api/auth/verificar.php');
    const data = await response.json();
    
    if (!data.authenticated) {
        window.location.href = 'login.html';
        return;
    }
    
    const userName = document.getElementById('user-name');
    if (userName) {
        userName.textContent = 'Hola, ' + data.data.nombre;
    }
}

// Cerrar sesión
async function cerrarSesion() {
    await fetch('/api/auth/logout.php', {method: 'POST'});
    window.location.href = 'login.html';
}

// Configurar botón de logout
document.addEventListener('DOMContentLoaded', () => {
    verificarSesion();
    
    const logoutBtn = document.getElementById('logout-btn');
    if (logoutBtn) {
        logoutBtn.addEventListener('click', cerrarSesion);
    }
});
