// Cargar categorías
async function cargarCategorias() {
    const loading = document.getElementById('loading');
    const container = document.getElementById('categorias-container');
    
    loading.classList.remove('hidden');
    
    const response = await fetch('/api/categorias/listar.php');
    const data = await response.json();
    
    loading.classList.add('hidden');
    
    if (data.success) {
        container.innerHTML = '';
        data.data.forEach(cat => {
            container.innerHTML += `
                <div class="grid-item">
                    <div class="grid-item-image" style="background: linear-gradient(135deg, #667eea, #764ba2); display: flex; align-items: center; justify-content: center; color: white; font-size: 3rem;">
                        👕
                    </div>
                    <div class="grid-item-content">
                        <h3 class="grid-item-title">${cat.nombre}</h3>
                        <p class="grid-item-description">${cat.descripcion}</p>
                    </div>
                </div>
            `;
        });
        container.classList.remove('hidden');
    }
}

document.addEventListener('DOMContentLoaded', cargarCategorias);
