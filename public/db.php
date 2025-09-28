<?php
$host = "localhost";  // thường là localhost
$user = "root";       // tài khoản mặc định phpMyAdmin
$pass = "";           // mật khẩu (mặc định rỗng)
$db   = "sports_store"; // tên database

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die("Kết nối thất bại: " . $conn->connect_error);
}
?>
