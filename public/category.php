<?php
require 'config.php';

// Nhận tham số danh mục từ URL
$category = isset($_GET['cat']) ? $_GET['cat'] : null;

// Nếu không có category thì quay về index
if (!$category) {
    header("Location: index.php");
    exit;
}

// Lấy sản phẩm theo danh mục
$stmt = $pdo->prepare("SELECT * FROM products WHERE category = ? ORDER BY created_at DESC");
$stmt->execute([$category]);
$products = $stmt->fetchAll(PDO::FETCH_ASSOC);

if (!function_exists('money')) {
    function money($amount) {
        return number_format($amount, 0, ',', '.') . ' ₫';
    }
}
?>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title><?php echo ucfirst($category) ?> - BEO STORE</title>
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
        <a href="products.php">Sản phẩm</a>
        <a href="cart.php">Giỏ hàng (<?php echo isset($_SESSION['cart']) ? array_sum($_SESSION['cart']) : 0; ?>)</a>
    </nav>
</header>

<section class="products">
    <h2>Sản phẩm trong mục <?php echo ucfirst($category) ?></h2>
    <div class="grid">
        <?php if ($products): ?>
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
        <?php else: ?>
            <p>Không có sản phẩm nào trong danh mục này.</p>
        <?php endif; ?>
    </div>
</section>
</body>
</html>
