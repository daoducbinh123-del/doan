<?php
require 'config.php';

header('Content-Type: application/json');

$action = $_POST['action'] ?? '';

if ($action === 'add') {
    $id = (int)($_POST['id'] ?? 0);
    $qty = max(1, (int)($_POST['qty'] ?? 1));
    // Lấy hàng tồn kho (tùy chọn)
    $stmt = $pdo->prepare("SELECT stock FROM products WHERE id = ?");
    $stmt->execute([$id]);
    $p = $stmt->fetch(PDO::FETCH_ASSOC);
    if (!$p) {
        echo json_encode(['success'=>false,'msg'=>'Sản phẩm không tồn tại']); exit;
    }
    if (!isset($_SESSION['cart'])) $_SESSION['cart'] = [];
    if (!isset($_SESSION['cart'][$id])) $_SESSION['cart'][$id] = 0;
    $_SESSION['cart'][$id] += $qty;
    // giới hạn theo stock
    if ($_SESSION['cart'][$id] > $p['stock']) $_SESSION['cart'][$id] = $p['stock'];
    echo json_encode(['success'=>true,'cart_count'=>array_sum($_SESSION['cart'])]);
    exit;
}

if ($action === 'remove') {
    $id = (int)($_POST['id'] ?? 0);
    if (isset($_SESSION['cart'][$id])) {
        unset($_SESSION['cart'][$id]);
    }
    echo json_encode(['success'=>true,'cart_count'=>isset($_SESSION['cart'])?array_sum($_SESSION['cart']):0]);
    exit;
}

if ($action === 'clear') {
    unset($_SESSION['cart']);
    echo json_encode(['success'=>true,'cart_count'=>0]);
    exit;
}

echo json_encode(['success'=>false,'msg'=>'Action không hợp lệ']);
