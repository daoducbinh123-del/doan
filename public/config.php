<?php
// config.php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$DB_HOST = 'localhost';
$DB_NAME = 'sports_store';
$DB_USER = 'root';
$DB_PASS = ''; // chỉnh theo XAMPP / MAMP của bạn

try {
    $pdo = new PDO("mysql:host=$DB_HOST;dbname=$DB_NAME;charset=utf8mb4", $DB_USER, $DB_PASS, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
    ]);
} catch (Exception $e) {
    die('DB Connection failed: ' . $e->getMessage());
}

// helper: format tiền
function money($v) {
    return number_format($v, 0, ',', '.') . ' ₫';
}
