<?php
session_start();
include 'db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $username = $_POST['username'];
    $password = $_POST['password'];

    $stmt = $conn->prepare("SELECT * FROM users WHERE username=?");
    $stmt->bind_param("s", $username);
    $stmt->execute();
    $result = $stmt->get_result();
    $user = $result->fetch_assoc();

    if ($user && password_verify($password, $user['password'])) {
        $_SESSION['username'] = $user['username'];
        echo "<script>alert('Đăng nhập thành công!'); window.location='index.php';</script>";
    } else {
        echo "<script>alert('Sai tên đăng nhập hoặc mật khẩu');</script>";
    }
}
?>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập - Sports Store</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/login.css">
</head>
<body class="login-bg">

<div class="overlay">
    <div class="container d-flex justify-content-center align-items-center vh-100">
        <div class="card login-card p-4">
            <h3 class="text-center mb-4 text-primary">Đăng nhập</h3>
            <form method="post">
                <div class="mb-3">
                    <label class="form-label">Tên người dùng</label>
                    <input type="text" name="username" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Mật khẩu</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Đăng nhập</button>
            </form>
            <p class="mt-3 text-center">Chưa có tài khoản? 
                <a href="register.php" class="text-decoration-none text-danger">Đăng ký</a>
            </p>
        </div>
    </div>
</div>

</body>
</html>
