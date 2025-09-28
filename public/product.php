<?php
require 'config.php';

$id = isset($_GET['id']) ? (int)$_GET['id'] : 0;
$stmt = $pdo->prepare("SELECT * FROM products WHERE id = ?");
$stmt->execute([$id]);
$product = $stmt->fetch(PDO::FETCH_ASSOC);
if (!$product) {
    echo "
    <section class='products'>
        <h2>❌ Sản phẩm không tồn tại</h2>
        <div class='not-found'>
            <p>Xin lỗi, sản phẩm bạn tìm kiếm không có trong cửa hàng.</p>
            <a href='index.php' class='back-home'>← Quay lại trang chủ</a>
        </div>
    </section>
    ";
    exit;
}
?>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title><?php echo htmlspecialchars($product['name']) ?> | BEO STORE</title>
  <link rel="stylesheet" href="css/style.css">
  <link rel="stylesheet" href="css/product.css">
</head>
<body>
  <header>
    <div><a href="index.php">← Trang chủ</a></div>
    <div><a href="cart.php">🛒 Giỏ hàng</a></div>
  </header>

  <main class="product-detail">
    <img src="uploads/<?php echo htmlspecialchars($product['image'] ?: 'placeholder.png') ?>" alt="">
    <div class="info">
      <h1><?php echo htmlspecialchars($product['name']) ?></h1>
      <p class="price"><?php echo money($product['price']) ?></p>
      <p><?php echo nl2br(htmlspecialchars($product['description'])) ?></p>
      <p><strong>Kho:</strong> <?php echo $product['stock'] ?></p>
      <button class="add-to-cart" data-id="<?php echo $product['id'] ?>">Thêm vào giỏ hàng</button>
    </div>
  </main>

  <script src="js/main.js"></script>
</body>
</html>
