<?php
require 'config.php';

$cart = $_SESSION['cart'] ?? [];
$items = [];
$total = 0;
if (!empty($cart)) {
    $ids = array_keys($cart);
    $in = str_repeat('?,', count($ids) - 1) . '?';
    $stmt = $pdo->prepare("SELECT * FROM products WHERE id IN ($in)");
    $stmt->execute($ids);
    $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);
    foreach ($rows as $r) {
        $qty = $cart[$r['id']];
        $r['quantity'] = $qty;
        $r['subtotal'] = $qty * $r['price'];
        $total += $r['subtotal'];
        $items[] = $r;
    }
}
?>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>Giỏ hàng</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <header></header>
  <main>
    
    <h2>Giỏ hàng</h2>
    <?php if (empty($items)): ?>
      <p>Giỏ hàng trống.</p>
    <?php else: ?>
      <table class="cart-table">
        <thead><tr><th>Sản phẩm</th><th>Giá</th><th>Số lượng</th><th>Subtotal</th><th></th></tr></thead>
        <tbody>
        <?php foreach ($items as $it): ?>
          <tr>
            <td><?php echo htmlspecialchars($it['name']) ?></td>
            <td><?php echo money($it['price']) ?></td>
            <td><?php echo $it['quantity'] ?></td>
            <td><?php echo money($it['subtotal']) ?></td>
            <td><button class="remove" data-id="<?php echo $it['id'] ?>">Xóa</button></td>
          </tr>
        <?php endforeach; ?>
        </tbody>
      </table>
      <div class="cart-summary">
        <h3>Tổng: <?php echo money($total) ?></h3>
        <div class="cart-actions">
          <a href="index.php" class="btn btn-continue">← Tiếp tục mua</a>
          <a href="checkout.php" class="btn btn-checkout">Thanh toán</a>
        </div>
      </div>

    <?php endif; ?>
  </main>

  <script src="js/main.js"></script>
</body>
</html>
