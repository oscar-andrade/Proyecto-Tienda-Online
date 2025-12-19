<?php
session_start();
require_once '../config/db.php';

header('Content-Type: application/json');

$conn = conectarDB();

$sql = "SELECT id, nombre, descripcion FROM categorias WHERE activo = 1";
$result = $conn->query($sql);

$categorias = [];
while ($row = $result->fetch_assoc()) {
    $categorias[] = $row;
}

echo json_encode(['success' => true, 'data' => $categorias]);

$conn->close();
?>
