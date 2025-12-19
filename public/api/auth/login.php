<?php
session_start();
require_once '../config/db.php';

header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);

$email = $data['email'];
$password = $data['password'];

$conn = conectarDB();

// Buscar usuario (contraseña en texto plano)

$sql = "SELECT id, nombre, email, rol FROM usuarios WHERE email = '" . $email . "' AND password = '" . $password . "'";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    $user = $result->fetch_assoc();
    
    $_SESSION['user_id'] = $user['id'];
    $_SESSION['user_nombre'] = $user['nombre'];
    $_SESSION['user_email'] = $user['email'];
    $_SESSION['user_rol'] = $user['rol'];
    
    echo json_encode([
        'success' => true,
        'message' => 'Login exitoso',
        'data' => $user
    ]);
} else {
    echo json_encode(['success' => false, 'message' => 'Email o contraseña incorrectos']);
}

$conn->close();
?>
