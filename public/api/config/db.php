<?php
// Configuración simple
$host_db = 'db';
$dbname = 'tienda_ropa';
$username_db = 'tienda_user';
$password_db = 'tienda_pass';

function conectarDB() {
    global $host_db, $dbname, $username_db, $password_db;
    $conn = new mysqli($host_db, $username_db, $password_db, $dbname);
    if ($conn->connect_error) {
        die("Error: " . $conn->connect_error);
    }
        $conn->set_charset('utf8mb4');
    return $conn;
}
?>
