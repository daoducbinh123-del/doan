<?php
require 'config.php';

// Xử lý form thêm sản phẩm
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['action'])) {
    $act = $_POST['action'];
    if ($act === 'add') {
        $name = $_POST['name']; $category = $_POST['category']; $price = (int)$_POST['price']; $stock = (int)$_POST['stock']; $desc = $_POST['description'];
        // upload image
        $imgName = null;
        if (!empty($_FILES['image']['name'])) {
            $imgName = time() . '_' . basename($_FILES['image']['name']);
            move_uploaded_file($_FILES['image']['tmp_name'], __DIR__ . '/uploads/' . $imgName);
        }
        $stmt = $pdo->prepare("INSERT INTO products (name, category, price, stock, image, description) VALUES (?, ?, ?, ?, ?, ?)");
        $stmt->execute([$name,$category,$price,$stock,$imgName,$desc]);
    } elseif ($act === 'delete') {
        $id = (int)$_POST['id'];
        $stmt = $pdo->prepare("DELETE FROM products WHERE id = ?");
        $stmt->execute([$id]);
    }
    header('Location: admin.php'); exit;
}

// lấy danh sách products
$stmt = $pdo->query("SELECT * FROM products ORDER BY created_at DESC");
$products = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<!doctype html>
<html>
<head><meta charset="utf-8"><title>Admin - Products</title>
<link rel="stylesheet" href="css/style.css"></head>
<body>
  <h2>Quản lý sản phẩm</h2>
  <form method="post" enctype="multipart/form-data">
    <input type="hidden" name="action" value="add">
    <label>Tên</label><input name="name" required>
    <label>Danh mục</label><input name="category" required>
    <label>Giá (VND)</label><input name="price" required type="number">
    <label>Stock</label><input name="stock" required type="number">
    <label>Ảnh</label><input name="image" type="file">
    <label>Mô tả</label><textarea name="description"></textarea>
    <button type="submit">Thêm sản phẩm</button>
  </form>

  <h3>Danh sách sản phẩm</h3>
  <table>
    <thead><tr><th>ID</th><th>Tên</th><th>Category</th><th>Giá</th><th>Stock</th><th>Ảnh</th><th>Action</th></tr></thead>
    <tbody>
      <?php foreach ($products as $p): ?>
        <tr>
          <td><?php echo $p['id'] ?></td>
          <td><?php echo htmlspecialchars($p['name']) ?></td>
          <td><?php echo htmlspecialchars($p['category']) ?></td>
          <td><?php echo money($p['price']) ?></td>
          <td><?php echo $p['stock'] ?></td>
          <td><?php if ($p['image']): ?><img src="uploads/<?php echo $p['image'] ?>" style="height:40px"><?php endif; ?></td>
          <td>
            <form method="post" style="display:inline">
              <input type="hidden" name="action" value="delete">
              <input type="hidden" name="id" value="<?php echo $p['id'] ?>">
              <button type="submit" onclick="return confirm('Xóa?')">Xóa</button>
            </form>
          </td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
</body>
</html>
