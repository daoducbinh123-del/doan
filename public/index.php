<?php
// Bắt đầu session (quan trọng cho giỏ hàng / đăng nhập)
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

require 'config.php';

// Lấy danh sách categories
$stmt = $pdo->query("SELECT DISTINCT category FROM products");
$categories = $stmt->fetchAll(PDO::FETCH_COLUMN);

// Hàm định dạng giá
if (!function_exists('money')) {
    function money($amount) {
        return number_format($amount, 0, ',', '.') . ' ₫';
    }
}

// Lấy sản phẩm (tối đa 60 sp mới nhất)
$stmt = $pdo->query("SELECT * FROM products ORDER BY created_at DESC LIMIT 60");
$products = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>BEO STORE</title>
    <link rel="stylesheet" href="css/style.css"> 
</head>
<body>
<header class="nav">
    <h1>
        <a href="index.php">
            <img src="uploads/logo1.png" alt="BEO STORE Logo" class="header-logo">
        </a>
    </h1>
    <nav>
        <a href="index.php">Trang chủ</a>
        <a href="product.php">Sản phẩm</a>
        <?php if (isset($_SESSION['username'])): ?>
            <span>Xin chào, <?php echo htmlspecialchars($_SESSION['username']); ?></span>
            <a href="logout.php">Đăng xuất</a>
        <?php else: ?>
            <a href="login.php">Đăng nhập</a>
            <a href="register.php">Đăng ký</a>
        <?php endif; ?>
        <a href="cart.php">Giỏ hàng (<span id="cart-count"><?php echo isset($_SESSION['cart']) ? array_sum($_SESSION['cart']) : 0; ?></span>)</a>
    </nav>
</header>

<section class="categories">
    <h2>Danh mục nổi bật</h2>
    <ul>
        <?php foreach ($categories as $c): ?>
            <li><a href="category.php?cat=<?php echo urlencode($c) ?>"><?php echo ucfirst($c) ?></a></li>
        <?php endforeach; ?>
    </ul>
</section>

<section class="products">
    <h2>Sản phẩm mới nhất</h2>
    <div class="grid">
        <?php foreach ($products as $p): ?>
            <div class="card">
                <a href="product.php?id=<?php echo $p['id'] ?>">
                    <img src="uploads/<?php echo htmlspecialchars($p['image'] ?: 'placeholder.png') ?>" alt="">
                    <h3><?php echo htmlspecialchars($p['name']) ?></h3>
                </a>
                <p class="price"><?php echo money($p['price']) ?></p>
                <button class="add-to-cart" data-id="<?php echo $p['id'] ?>">Add to cart</button>
            </div>
        <?php endforeach; ?>
    </div>
</section>

<script src="js/main.js"></script>
</body>
</html>
