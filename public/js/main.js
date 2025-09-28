// main.js
document.addEventListener('click', function(e){
  if (e.target.matches('.add-to-cart')) {
    const id = e.target.dataset.id;
    fetch('product_action.php', {
      method: 'POST',
      headers: {'Content-Type':'application/x-www-form-urlencoded'},
      body: 'action=add&id=' + encodeURIComponent(id)
    }).then(r=>r.json()).then(data=>{
      if (data.success) {
        alert('Đã thêm vào giỏ (tổng: ' + data.cart_count + ')');
      } else {
        alert(data.msg || 'Lỗi');
      }
    });
  }

  if (e.target.matches('.remove')) {
    const id = e.target.dataset.id;
    fetch('product_action.php', {
      method: 'POST',
      headers: {'Content-Type':'application/x-www-form-urlencoded'},
      body: 'action=remove&id=' + encodeURIComponent(id)
    }).then(r=>r.json()).then(data=>{
      if (data.success) location.reload();
    });
  }
});
