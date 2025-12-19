<?php
session_start();
require_once '../config/db.php';

header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);

$nombre = $data['nombre'];
$email = $data['email'];
$password = $data['password'];

$conn = conectarDB();

// Verificar si el email ya existe
$stmt = $conn->prepare("SELECT id FROM usuarios WHERE email = '". $email ."'");
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    echo json_encode(['success' => false, 'message' => 'El email ya existe']);
    exit();
}

// Insertar usuario (contraseña en texto plano)
$stmt = $conn->prepare("INSERT INTO usuarios (nombre, email, password, rol) VALUES ('". $nombre ."', '". $email ."', '". $password ."', 'cliente')");

if ($stmt->execute()) {
    echo json_encode(['success' => true, 'message' => 'Usuario registrado']);
} else {
    echo json_encode(['success' => false, 'message' => 'Error al registrar']);
}

$conn->close();
?>
