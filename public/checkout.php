<?php
require 'config.php';

$cart = $_SESSION['cart'] ?? [];
if (empty($cart)) {
    header('Location: cart.php'); exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name = $_POST['name'] ?? '';
    $address = $_POST['address'] ?? '';
    $phone = $_POST['phone'] ?? '';

    // tính tổng
    $ids = array_keys($cart);
    $in = str_repeat('?,', count($ids) - 1) . '?';
    $stmt = $pdo->prepare("SELECT id, price, stock FROM products WHERE id IN ($in)");
    $stmt->execute($ids);
    $rows = $stmt->fetchAll(PDO::FETCH_ASSOC);

    $total = 0;
    foreach ($rows as $r) {
        $qty = $cart[$r['id']];
        $total += $qty * $r['price'];
        // giảm stock (đơn giản)
        $newStock = max(0, $r['stock'] - $qty);
        $stmt2 = $pdo->prepare("UPDATE products SET stock = ? WHERE id = ?");
        $stmt2->execute([$newStock, $r['id']]);
    }

    // tạo order
    $stmt = $pdo->prepare("INSERT INTO orders (customer_name, address, phone, total) VALUES (?, ?, ?, ?)");
    $stmt->execute([$name, $address, $phone, $total]);
    $orderId = $pdo->lastInsertId();

    // lưu order_items
    $stmtItem = $pdo->prepare("INSERT INTO order_items (order_id, product_id, quantity, price) VALUES (?, ?, ?, ?)");
    foreach ($rows as $r) {
        $qty = $cart[$r['id']];
        $stmtItem->execute([$orderId, $r['id'], $qty, $r['price']]);
    }

    // clear cart
    unset($_SESSION['cart']);
    echo "<p>Đặt hàng thành công! Mã đơn: #$orderId</p><p><a href='index.php'>Tiếp tục mua</a></p>";
    exit;
}
?>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>Thanh toán</title>
  <link rel="stylesheet" href="css/checkout.css">
</head>
<body class="checkout-body">
  <header><a href="cart.php">← Quay lại giỏ hàng</a></header>
  <main class="checkout-container">
    <h2>📝 Thông tin thanh toán</h2>
    <form method="post" class="checkout-form">
      <div class="form-group">
        <label for="name">Họ và tên</label>
        <input id="name" name="name" required>
      </div>

      <div class="form-group">
        <label for="address">Địa chỉ</label>
        <textarea id="address" name="address" required></textarea>
      </div>

      <div class="form-group">
        <label for="phone">Số điện thoại</label>
        <input id="phone" name="phone" required>
      </div>

      <button type="submit" class="btn-submit">✅ Xác nhận đơn hàng</button>
    </form>
  </main>
</body>
</html>

