<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>鲜花销售系统 - 商品展示</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background: #f5f5f5;
        }
        
        .header {
            background: #667eea;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .header h1 {
            font-size: 24px;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
        }
        
        .btn-light {
            background: rgba(255,255,255,0.2);
            color: white;
        }
        
        .btn-light:hover {
            background: rgba(255,255,255,0.3);
        }
        
        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }
        
        .filters {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        
        .filter-group {
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .filter-group label {
            font-weight: 500;
        }
        
        .filter-group select, .filter-group input {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        
        .btn-primary {
            background: #667eea;
            color: white;
        }
        
        .btn-primary:hover {
            background: #5a6fd8;
        }
        
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .product-card {
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            transition: transform 0.2s;
        }
        
        .product-card:hover {
            transform: translateY(-2px);
        }
        
        .product-image {
            width: 100%;
            height: 200px;
            background: #f8f9fa;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
            color: #dee2e6;
        }
        
        .product-info {
            padding: 15px;
        }
        
        .product-name {
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 8px;
            color: #333;
        }
        
        .product-description {
            color: #666;
            font-size: 14px;
            margin-bottom: 10px;
            line-height: 1.4;
        }
        
        .product-price {
            font-size: 20px;
            font-weight: 700;
            color: #e74c3c;
            margin-bottom: 10px;
        }
        
        .product-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            font-size: 14px;
            color: #666;
        }
        
        .product-actions {
            display: flex;
            gap: 10px;
        }
        
        .btn-success {
            background: #28a745;
            color: white;
            flex: 1;
        }
        
        .btn-success:hover {
            background: #218838;
        }
        
        .btn-info {
            background: #17a2b8;
            color: white;
        }
        
        .btn-info:hover {
            background: #138496;
        }
        
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 30px;
        }
        
        .page-btn {
            padding: 8px 12px;
            border: 1px solid #ddd;
            background: white;
            cursor: pointer;
            border-radius: 4px;
            text-decoration: none;
            color: #333;
        }
        
        .page-btn:hover, .page-btn.active {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }
        
        .cart-modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
        }
        
        .cart-content {
            background: white;
            margin: 5% auto;
            padding: 20px;
            border-radius: 8px;
            width: 90%;
            max-width: 600px;
            max-height: 80vh;
            overflow-y: auto;
        }
        
        .cart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #ddd;
        }
        
        .close {
            font-size: 24px;
            cursor: pointer;
            color: #999;
        }
        
        .close:hover {
            color: #333;
        }
        
        .cart-items {
            margin-bottom: 20px;
        }
        
        .cart-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #eee;
        }
        
        .cart-item:last-child {
            border-bottom: none;
        }
        
        .item-info {
            flex: 1;
        }
        
        .item-name {
            font-weight: 600;
            margin-bottom: 5px;
        }
        
        .item-price {
            color: #e74c3c;
        }
        
        .quantity-controls {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .quantity-btn {
            width: 30px;
            height: 30px;
            border: 1px solid #ddd;
            background: white;
            cursor: pointer;
            border-radius: 4px;
        }
        
        .quantity-input {
            width: 60px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 4px;
            padding: 5px;
        }
        
        .cart-total {
            text-align: right;
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 20px;
            padding-top: 15px;
            border-top: 2px solid #ddd;
        }
        
        .checkout-form {
            border-top: 1px solid #ddd;
            padding-top: 20px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
        }
        
        .form-group input, .form-group textarea {
            width: 100%;
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        
        .form-group textarea {
            height: 80px;
            resize: vertical;
        }
        
        .alert {
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        
        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>🌸 鲜花销售系统</h1>
        <div class="user-info">
            <span id="userName">用户</span>
            <button class="btn btn-light" onclick="showCart()">购物车 (<span id="cartCount">0</span>)</button>
            <button class="btn btn-light" onclick="showMyOrders()">我的订单</button>
            <button class="btn btn-light" onclick="logout()">退出登录</button>
        </div>
    </div>

    <div class="container">
        <!-- 筛选区域 -->
        <div class="filters">
            <div class="filter-group">
                <label>分类筛选:</label>
                <select id="categoryFilter">
                    <option value="">全部分类</option>
                    <option value="玫瑰">玫瑰</option>
                    <option value="康乃馨">康乃馨</option>
                    <option value="百合">百合</option>
                    <option value="向日葵">向日葵</option>
                    <option value="混合">混合</option>
                </select>
                
                <label>价格范围:</label>
                <input type="number" id="minPrice" placeholder="最低价格" style="width: 120px;">
                <span>-</span>
                <input type="number" id="maxPrice" placeholder="最高价格" style="width: 120px;">
                
                <button class="btn btn-primary" onclick="filterProducts()">筛选</button>
                <button class="btn btn-light" onclick="resetFilters()">重置</button>
            </div>
        </div>

        <!-- 商品网格 -->
        <div class="products-grid" id="productsGrid">
            <!-- 商品卡片将通过JavaScript动态生成 -->
        </div>

        <!-- 分页 -->
        <div id="pagination"></div>
    </div>

    <!-- 购物车模态框 -->
    <div id="cartModal" class="cart-modal">
        <div class="cart-content">
            <div class="cart-header">
                <h3>购物车</h3>
                <span class="close" onclick="closeCart()">&times;</span>
            </div>
            
            <div id="cartMessage"></div>
            
            <div class="cart-items" id="cartItems">
                <!-- 购物车商品将通过JavaScript动态生成 -->
            </div>
            
            <div class="cart-total">
                总计: ¥<span id="cartTotal">0.00</span>
            </div>
            
            <div class="checkout-form">
                <h4>收货信息</h4>
                <form id="checkoutForm">
                    <div class="form-group">
                        <label>收货人姓名 *</label>
                        <input type="text" name="receiverName" required>
                    </div>
                    <div class="form-group">
                        <label>收货人电话 *</label>
                        <input type="tel" name="receiverPhone" required>
                    </div>
                    <div class="form-group">
                        <label>收货地址 *</label>
                        <input type="text" name="receiverAddress" required>
                    </div>
                    <div class="form-group">
                        <label>订单备注</label>
                        <textarea name="remark" placeholder="请输入订单备注信息"></textarea>
                    </div>
                    <button type="submit" class="btn btn-success" style="width: 100%;">提交订单</button>
                </form>
            </div>
        </div>
    </div>

    <script>
        // 全局变量
        let currentUser = null;
        let allProducts = [];
        let filteredProducts = [];
        let cart = [];
        let currentPage = 1;
        let pageSize = 8;

        // 页面加载时初始化
        window.onload = function() {
            getCurrentUser();
            loadProducts();
        };

        // 获取当前用户信息
        function getCurrentUser() {
            fetch('${pageContext.request.contextPath}/api/user/current')
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    currentUser = data.data;
                    document.getElementById('userName').textContent = data.data.realName || data.data.username;
                } else {
                    window.location.href = '${pageContext.request.contextPath}/login';
                }
            });
        }

        // 加载商品
        function loadProducts() {
            fetch('${pageContext.request.contextPath}/api/product/status/1')
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    allProducts = data.data;
                    filteredProducts = [...allProducts];
                    displayProducts();
                } else {
                    showAlert('加载商品失败: ' + data.message, 'error');
                }
            });
        }

        // 显示商品
        function displayProducts() {
            const startIndex = (currentPage - 1) * pageSize;
            const endIndex = startIndex + pageSize;
            const productsToShow = filteredProducts.slice(startIndex, endIndex);
            
            let html = '';
            productsToShow.forEach(product => {
                html += `
                    <div class="product-card">
                        <div class="product-image">
                            \${product.imageUrl ? `<img src="${pageContext.request.contextPath}\${product.imageUrl}" alt="\${product.name}" style="width:100%;height:100%;object-fit:cover;" onerror="this.style.display='none'; this.parentElement.innerHTML='🌸';">` : '🌸'}
                        </div>
                        <div class="product-info">
                            <div class="product-name">\${product.name}</div>
                            <div class="product-description">\${product.description || '暂无描述'}</div>
                            <div class="product-price">¥\${product.price}</div>
                            <div class="product-meta">
                                <span>库存: \${product.stock}</span>
                                <span>分类: \${product.category || '未分类'}</span>
                            </div>
                            <div class="product-actions">
                                <button class="btn btn-success" onclick="addToCart(\${product.id})" \${product.stock <= 0 ? 'disabled' : ''}>
                                    \${product.stock <= 0 ? '缺货' : '加入购物车'}
                                </button>
                                <button class="btn btn-info" onclick="quickOrder(\${product.id})">立即购买</button>
                            </div>
                        </div>
                    </div>
                `;
            });
            
            document.getElementById('productsGrid').innerHTML = html;
            displayPagination();
        }

        // 显示分页
        function displayPagination() {
            const totalPages = Math.ceil(filteredProducts.length / pageSize);
            let html = '';
            
            if (currentPage > 1) {
                html += `<button class="page-btn" onclick="changePage(\${currentPage - 1})">上一页</button>`;
            }
            
            for (let i = 1; i <= totalPages; i++) {
                const activeClass = i === currentPage ? 'active' : '';
                html += `<button class="page-btn \${activeClass}" onclick="changePage(\${i})">\${i}</button>`;
            }
            
            if (currentPage < totalPages) {
                html += `<button class="page-btn" onclick="changePage(\${currentPage + 1})">下一页</button>`;
            }
            
            document.getElementById('pagination').innerHTML = html;
        }

        // 切换页面
        function changePage(page) {
            currentPage = page;
            displayProducts();
        }

        // 筛选商品
        function filterProducts() {
            const category = document.getElementById('categoryFilter').value;
            const minPrice = parseFloat(document.getElementById('minPrice').value) || 0;
            const maxPrice = parseFloat(document.getElementById('maxPrice').value) || Infinity;
            
            filteredProducts = allProducts.filter(product => {
                const categoryMatch = !category || product.category === category;
                const priceMatch = product.price >= minPrice && product.price <= maxPrice;
                return categoryMatch && priceMatch;
            });
            
            currentPage = 1;
            displayProducts();
        }

        // 重置筛选
        function resetFilters() {
            document.getElementById('categoryFilter').value = '';
            document.getElementById('minPrice').value = '';
            document.getElementById('maxPrice').value = '';
            filteredProducts = [...allProducts];
            currentPage = 1;
            displayProducts();
        }

        // 添加到购物车
        function addToCart(productId) {
            const product = allProducts.find(p => p.id === productId);
            if (!product) return;
            
            const existingItem = cart.find(item => item.productId === productId);
            if (existingItem) {
                if (existingItem.quantity < product.stock) {
                    existingItem.quantity++;
                } else {
                    showAlert('库存不足', 'error');
                    return;
                }
            } else {
                cart.push({
                    productId: productId,
                    productName: product.name,
                    productPrice: product.price,
                    quantity: 1,
                    stock: product.stock
                });
            }
            
            updateCartCount();
            showAlert('已添加到购物车', 'success');
        }

        // 立即购买
        function quickOrder(productId) {
            cart = [];
            addToCart(productId);
            showCart();
        }

        // 显示购物车
        function showCart() {
            updateCartDisplay();
            document.getElementById('cartModal').style.display = 'block';
        }

        // 关闭购物车
        function closeCart() {
            document.getElementById('cartModal').style.display = 'none';
        }

        // 更新购物车显示
        function updateCartDisplay() {
            let html = '';
            let total = 0;
            
            if (cart.length === 0) {
                html = '<p style="text-align: center; color: #666;">购物车为空</p>';
            } else {
                cart.forEach((item, index) => {
                    const subtotal = item.productPrice * item.quantity;
                    total += subtotal;
                    
                    html += `
                        <div class="cart-item">
                            <div class="item-info">
                                <div class="item-name">\${item.productName}</div>
                                <div class="item-price">¥\${item.productPrice}</div>
                            </div>
                            <div class="quantity-controls">
                                <button class="quantity-btn" onclick="updateQuantity(\${index}, -1)">-</button>
                                <input type="number" class="quantity-input" value="\${item.quantity}" 
                                       onchange="setQuantity(\${index}, this.value)" min="1" max="\${item.stock}">
                                <button class="quantity-btn" onclick="updateQuantity(\${index}, 1)">+</button>
                                <button class="btn btn-danger" onclick="removeFromCart(\${index})" style="margin-left: 10px;">删除</button>
                            </div>
                        </div>
                    `;
                });
            }
            
            document.getElementById('cartItems').innerHTML = html;
            document.getElementById('cartTotal').textContent = total.toFixed(2);
        }

        // 更新数量
        function updateQuantity(index, change) {
            const item = cart[index];
            const newQuantity = item.quantity + change;
            
            if (newQuantity <= 0) {
                removeFromCart(index);
            } else if (newQuantity <= item.stock) {
                item.quantity = newQuantity;
                updateCartDisplay();
                updateCartCount();
            } else {
                showAlert('库存不足', 'error');
            }
        }

        // 设置数量
        function setQuantity(index, quantity) {
            const item = cart[index];
            const newQuantity = parseInt(quantity);
            
            if (newQuantity <= 0) {
                removeFromCart(index);
            } else if (newQuantity <= item.stock) {
                item.quantity = newQuantity;
                updateCartDisplay();
                updateCartCount();
            } else {
                showAlert('库存不足', 'error');
                updateCartDisplay();
            }
        }

        // 从购物车移除
        function removeFromCart(index) {
            cart.splice(index, 1);
            updateCartDisplay();
            updateCartCount();
        }

        // 更新购物车数量显示
        function updateCartCount() {
            const count = cart.reduce((sum, item) => sum + item.quantity, 0);
            document.getElementById('cartCount').textContent = count;
        }

        // 提交订单
        document.getElementById('checkoutForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            if (cart.length === 0) {
                showAlert('购物车为空', 'error');
                return;
            }
            
            if (!currentUser) {
                showAlert('请先登录', 'error');
                return;
            }
            
            const formData = new FormData(this);
            const orderData = {
                userId: currentUser.id,
                receiverName: formData.get('receiverName'),
                receiverPhone: formData.get('receiverPhone'),
                receiverAddress: formData.get('receiverAddress'),
                remark: formData.get('remark'),
                items: cart.map(item => ({
                    productId: item.productId,
                    quantity: item.quantity
                }))
            };
            
            fetch('${pageContext.request.contextPath}/api/order', {
                method: 'POST',
                headers: {'Content-Type': 'application/json'},
                body: JSON.stringify(orderData)
            })
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    showAlert('订单提交成功！订单号: ' + data.data.orderNo, 'success');
                    cart = [];
                    updateCartCount();
                    updateCartDisplay();
                    this.reset();
                    setTimeout(() => closeCart(), 2000);
                    loadProducts(); // 重新加载商品以更新库存
                } else {
                    showAlert('订单提交失败: ' + data.message, 'error');
                }
            });
        });

        // 查看我的订单
        function showMyOrders() {
            if (!currentUser) {
                showAlert('请先登录', 'error');
                return;
            }
            
            // 跳转到订单页面
            window.location.href = '${pageContext.request.contextPath}/orders';
        }

        // 退出登录
        function logout() {
            fetch('${pageContext.request.contextPath}/api/user/logout', {method: 'POST'})
            .then(() => {
                window.location.href = '${pageContext.request.contextPath}/login';
            });
        }

        // 显示提示信息
        function showAlert(message, type) {
            const alertDiv = document.createElement('div');
            alertDiv.className = `alert alert-\${type}`;
            alertDiv.textContent = message;
            
            const messageContainer = document.getElementById('cartMessage');
            messageContainer.innerHTML = '';
            messageContainer.appendChild(alertDiv);
            
            setTimeout(() => {
                alertDiv.remove();
            }, 3000);
        }

        // 点击模态框外部关闭
        window.onclick = function(event) {
            const modal = document.getElementById('cartModal');
            if (event.target === modal) {
                closeCart();
            }
        }
    </script>
</body>
</html>