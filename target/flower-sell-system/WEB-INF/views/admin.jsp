<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>鲜花销售系统 - 管理员后台</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            background: #f5f5f5;
            display: flex;
            flex-direction: column;
            height: 100vh;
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
        
        .logout-btn {
            background: rgba(255,255,255,0.2);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            transition: background 0.3s;
        }
        
        .logout-btn:hover {
            background: rgba(255,255,255,0.3);
        }
        
        .main-container {
            display: flex;
            flex: 1;
            overflow: hidden;
        }
        
        .sidebar {
            width: 250px;
            background: white;
            box-shadow: 2px 0 8px rgba(0,0,0,0.1);
            overflow-y: auto;
        }
        
        .sidebar-menu {
            list-style: none;
        }
        
        .menu-item {
            padding: 15px 20px;
            cursor: pointer;
            transition: all 0.3s;
            border-left: 3px solid transparent;
        }
        
        .menu-item:hover {
            background: #f8f9fa;
        }
        
        .menu-item.active {
            background: #e3f2fd;
            border-left-color: #667eea;
            color: #667eea;
            font-weight: 600;
        }
        
        .menu-item-icon {
            margin-right: 10px;
            font-size: 18px;
        }
        
        .content-area {
            flex: 1;
            padding: 20px;
            overflow-y: auto;
            background: #f5f5f5;
        }
        
        .content-panel {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            min-height: 100%;
        }
        
        .content-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .content-header h2 {
            color: #333;
            font-size: 24px;
        }
        
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-primary {
            background: #667eea;
            color: white;
        }
        
        .btn-primary:hover {
            background: #5a6fd8;
        }
        
        .btn-success {
            background: #28a745;
            color: white;
        }
        
        .btn-success:hover {
            background: #218838;
        }
        
        .btn-warning {
            background: #ffc107;
            color: #212529;
        }
        
        .btn-warning:hover {
            background: #e0a800;
        }
        
        .btn-danger {
            background: #dc3545;
            color: white;
        }
        
        .btn-danger:hover {
            background: #c82333;
        }
        
        .btn-info {
            background: #17a2b8;
            color: white;
        }
        
        .btn-info:hover {
            background: #138496;
        }
        
        .table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        
        .table th, .table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        
        .table th {
            background: #f8f9fa;
            font-weight: 600;
            color: #333;
        }
        
        .table tr:hover {
            background: #f8f9fa;
        }
        
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 20px;
        }
        
        .page-btn {
            padding: 8px 12px;
            border: 1px solid #ddd;
            background: white;
            cursor: pointer;
            border-radius: 4px;
        }
        
        .page-btn:hover, .page-btn.active {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }
        
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.5);
        }
        
        .modal-content {
            background: white;
            margin: 5% auto;
            padding: 20px;
            border-radius: 8px;
            width: 90%;
            max-width: 600px;
            max-height: 80vh;
            overflow-y: auto;
        }
        
        .modal-header {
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
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 500;
            color: #333;
        }
        
        .form-group input, .form-group textarea, .form-group select {
            width: 100%;
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }
        
        .form-group textarea {
            height: 80px;
            resize: vertical;
        }
        
        .form-group input[type="file"] {
            padding: 5px;
        }
        
        .image-preview {
            margin-top: 10px;
            max-width: 200px;
            max-height: 200px;
            border: 1px solid #ddd;
            border-radius: 4px;
            display: none;
        }
        
        .image-preview img {
            width: 100%;
            height: auto;
            display: block;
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
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }
        
        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        
        .stat-card:nth-child(2) {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        }
        
        .stat-card:nth-child(3) {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }
        
        .stat-card:nth-child(4) {
            background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
        }
        
        .stat-icon {
            font-size: 48px;
            margin-bottom: 10px;
        }
        
        .stat-value {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 5px;
        }
        
        .stat-label {
            font-size: 14px;
            opacity: 0.9;
        }
        
        .status-select {
            padding: 4px 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            cursor: pointer;
        }
        
        .hidden {
            display: none;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>🌸 鲜花销售系统 - 管理员后台</h1>
        <div class="user-info">
            <span id="adminName">管理员</span>
            <button class="logout-btn" onclick="logout()">退出登录</button>
        </div>
    </div>

    <div class="main-container">
        <!-- 左侧栏 -->
        <div class="sidebar">
            <ul class="sidebar-menu">
                <li class="menu-item active" onclick="showUsers()">
                    <span class="menu-item-icon">👥</span>
                    用户管理
                </li>
                <li class="menu-item" onclick="showProducts()">
                    <span class="menu-item-icon">📦</span>
                    商品管理
                </li>
                <li class="menu-item" onclick="showOrders()">
                    <span class="menu-item-icon">📋</span>
                    订单管理
                </li>
                <li class="menu-item" onclick="showStatistics()">
                    <span class="menu-item-icon">📊</span>
                    系统统计
                </li>
            </ul>
        </div>

        <!-- 右侧内容区域 -->
        <div class="content-area">
            <div class="content-panel" id="contentPanel">
                <!-- 内容将通过JavaScript动态加载 -->
            </div>
        </div>
    </div>

    <!-- 添加商品模态框 -->
    <div id="addProductModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>添加商品</h3>
                <span class="close" onclick="closeModal('addProductModal')">&times;</span>
            </div>
            <form id="addProductForm">
                <div class="form-group">
                    <label>商品名称 *</label>
                    <input type="text" name="name" required>
                </div>
                <div class="form-group">
                    <label>商品描述</label>
                    <textarea name="description"></textarea>
                </div>
                <div class="form-group">
                    <label>商品价格 *</label>
                    <input type="number" name="price" step="0.01" required>
                </div>
                <div class="form-group">
                    <label>库存数量 *</label>
                    <input type="number" name="stock" required>
                </div>
                <div class="form-group">
                    <label>商品图片</label>
                    <input type="file" name="imageFile" id="addImageFile" accept="image/*" onchange="previewImage(this, 'addImagePreview')">
                    <div class="image-preview" id="addImagePreview"></div>
                </div>
                <div class="form-group">
                    <label>商品分类</label>
                    <select name="category">
                        <option value="玫瑰">玫瑰</option>
                        <option value="康乃馨">康乃馨</option>
                        <option value="百合">百合</option>
                        <option value="向日葵">向日葵</option>
                        <option value="混合">混合</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>商品状态</label>
                    <select name="status">
                        <option value="1">上架</option>
                        <option value="0">下架</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-success">添加商品</button>
            </form>
        </div>
    </div>

    <!-- 编辑商品模态框 -->
    <div id="editProductModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>编辑商品</h3>
                <span class="close" onclick="closeModal('editProductModal')">&times;</span>
            </div>
            <form id="editProductForm">
                <input type="hidden" name="id">
                <div class="form-group">
                    <label>商品名称 *</label>
                    <input type="text" name="name" required>
                </div>
                <div class="form-group">
                    <label>商品描述</label>
                    <textarea name="description"></textarea>
                </div>
                <div class="form-group">
                    <label>商品价格 *</label>
                    <input type="number" name="price" step="0.01" required>
                </div>
                <div class="form-group">
                    <label>库存数量 *</label>
                    <input type="number" name="stock" required>
                </div>
                <div class="form-group">
                    <label>商品图片</label>
                    <input type="file" name="imageFile" id="editImageFile" accept="image/*" onchange="previewImage(this, 'editImagePreview')">
                    <div class="image-preview" id="editImagePreview"></div>
                    <div id="currentImage" style="margin-top: 10px;"></div>
                </div>
                <div class="form-group">
                    <label>商品分类</label>
                    <select name="category">
                        <option value="玫瑰">玫瑰</option>
                        <option value="康乃馨">康乃馨</option>
                        <option value="百合">百合</option>
                        <option value="向日葵">向日葵</option>
                        <option value="混合">混合</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>商品状态</label>
                    <select name="status">
                        <option value="1">上架</option>
                        <option value="0">下架</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-warning">更新商品</button>
            </form>
        </div>
    </div>

    <script>
        let currentUser = null;
        let currentPage = 1;
        let pageSize = 10;

        // 页面加载时初始化
        window.onload = function() {
            getCurrentUser();
            showUsers(); // 默认显示用户管理
        };

        // 获取当前用户信息
        function getCurrentUser() {
            fetch('${pageContext.request.contextPath}/api/user/current')
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    currentUser = data.data;
                    document.getElementById('adminName').textContent = data.data.realName || data.data.username;
                } else {
                    window.location.href = '${pageContext.request.contextPath}/login';
                }
            });
        }

        // 退出登录
        function logout() {
            fetch('${pageContext.request.contextPath}/api/user/logout', {method: 'POST'})
            .then(() => {
                window.location.href = '${pageContext.request.contextPath}/login';
            });
        }

        // 切换菜单项
        function setActiveMenu(menuText) {
            const menuItems = document.querySelectorAll('.menu-item');
            menuItems.forEach(item => {
                if (item.textContent.includes(menuText)) {
                    item.classList.add('active');
                } else {
                    item.classList.remove('active');
                }
            });
        }

        // 显示用户管理
        function showUsers() {
            setActiveMenu('用户管理');
            setContentTitle('用户管理', '');
            loadUsers();
        }

        // 显示商品管理
        function showProducts() {
            setActiveMenu('商品管理');
            setContentTitle('商品管理', '<button class="btn btn-success" onclick="showAddProductModal()">添加商品</button>');
            loadProducts(1);
        }

        // 显示订单管理
        function showOrders() {
            setActiveMenu('订单管理');
            setContentTitle('订单管理', '');
            loadOrders(1);
        }

        // 显示系统统计
        function showStatistics() {
            setActiveMenu('系统统计');
            setContentTitle('系统统计', '');
            loadStatistics();
        }

        // 设置内容标题
        function setContentTitle(title, action) {
            const contentPanel = document.getElementById('contentPanel');
            contentPanel.innerHTML = `
                <div class="content-header">
                    <h2>\${title}</h2>
                    <div>\${action}</div>
                </div>
                <div id="contentBody"></div>
            `;
        }

        // 加载用户列表
        function loadUsers() {
            fetch('${pageContext.request.contextPath}/api/user/all')
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    displayUsersTable(data.data);
                } else {
                    showAlert('加载用户失败: ' + data.message, 'error');
                }
            });
        }

        // 显示用户表格
        function displayUsersTable(users) {
            let html = `
                <table class="table">
                    <thead>
                        <tr>
                            <th>用户ID</th>
                            <th>用户名</th>
                            <th>真实姓名</th>
                            <th>手机号</th>
                            <th>邮箱</th>
                            <th>角色</th>
                            <th>创建时间</th>
                        </tr>
                    </thead>
                    <tbody>
            `;

            users.forEach(user => {
                html += `
                    <tr>
                        <td>\${user.id}</td>
                        <td>\${user.username}</td>
                        <td>\${user.realName || '-'}</td>
                        <td>\${user.phone || '-'}</td>
                        <td>\${user.email || '-'}</td>
                        <td>\${user.role === 'admin' ? '管理员' : '普通用户'}</td>
                        <td>\${formatDate(user.createTime)}</td>
                    </tr>
                `;
            });

            html += '</tbody></table>';
            document.getElementById('contentBody').innerHTML = html;
        }

        // 加载商品列表（分页）
        function loadProducts(pageNum) {
            currentPage = pageNum;
            fetch(`${pageContext.request.contextPath}/api/product/page?pageNum=\${pageNum}&pageSize=\${pageSize}`)
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    displayProductsTable(data.data.list);
                    displayPagination(data.data, loadProducts);
                } else {
                    showAlert('加载商品失败: ' + data.message, 'error');
                }
            });
        }

        // 显示商品表格
        function displayProductsTable(products) {
            let html = `
                <div style="margin-bottom: 15px;">
                    <button class="btn btn-danger" onclick="deleteSelectedProducts()">批量删除</button>
                </div>
                <table class="table">
                    <thead>
                        <tr>
                            <th><input type="checkbox" onchange="toggleAllProducts(this)"></th>
                            <th>ID</th>
                            <th>商品名称</th>
                            <th>价格</th>
                            <th>库存</th>
                            <th>分类</th>
                            <th>状态</th>
                            <th>创建时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
            `;

            products.forEach(product => {
                html += `
                    <tr>
                        <td><input type="checkbox" class="product-checkbox" value="\${product.id}"></td>
                        <td>\${product.id}</td>
                        <td>\${product.name}</td>
                        <td>¥\${product.price}</td>
                        <td>\${product.stock}</td>
                        <td>\${product.category || '-'}</td>
                        <td>\${product.status === 1 ? '上架' : '下架'}</td>
                        <td>\${formatDate(product.createTime)}</td>
                        <td>
                            <button class="btn btn-warning" onclick="editProduct(\${product.id})">编辑</button>
                            <button class="btn btn-danger" onclick="deleteProduct(\${product.id})">删除</button>
                        </td>
                    </tr>
                `;
            });

            html += '</tbody></table>';
            document.getElementById('contentBody').innerHTML = html;
        }

        // 加载订单列表（分页）
        function loadOrders(pageNum) {
            currentPage = pageNum;
            fetch(`${pageContext.request.contextPath}/api/order/page?pageNum=\${pageNum}&pageSize=\${pageSize}`)
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    displayOrdersTable(data.data.list);
                    displayPagination(data.data, loadOrders);
                } else {
                    showAlert('加载订单失败: ' + data.message, 'error');
                }
            });
        }

        // 显示订单表格
        function displayOrdersTable(orders) {
            let html = `
                <table class="table">
                    <thead>
                        <tr>
                            <th>订单ID</th>
                            <th>订单号</th>
                            <th>用户ID</th>
                            <th>总金额</th>
                            <th>状态</th>
                            <th>收货人</th>
                            <th>创建时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
            `;

            orders.forEach(order => {
                html += `
                    <tr>
                        <td>\${order.id}</td>
                        <td>\${order.orderNo}</td>
                        <td>\${order.userId}</td>
                        <td>¥\${order.totalAmount}</td>
                        <td>
                            <select class="status-select" onchange="updateOrderStatus(\${order.id}, this.value)" data-current="\${order.status}">
                                <option value="pending" \${order.status === 'pending' ? 'selected' : ''}>待处理</option>
                                <option value="paid" \${order.status === 'paid' ? 'selected' : ''}>已支付</option>
                                <option value="shipped" \${order.status === 'shipped' ? 'selected' : ''}>已发货</option>
                                <option value="completed" \${order.status === 'completed' ? 'selected' : ''}>已完成</option>
                                <option value="cancelled" \${order.status === 'cancelled' ? 'selected' : ''}>已取消</option>
                            </select>
                        </td>
                        <td>\${order.receiverName}</td>
                        <td>\${formatDate(order.createTime)}</td>
                        <td>
                            <button class="btn btn-info" onclick="viewOrderDetail(\${order.id})">查看详情</button>
                        </td>
                    </tr>
                `;
            });

            html += '</tbody></table>';
            document.getElementById('contentBody').innerHTML = html;
        }

        // 显示系统统计
        function loadStatistics() {
            Promise.all([
                fetch('${pageContext.request.contextPath}/api/product/all'),
                fetch('${pageContext.request.contextPath}/api/order/all'),
                fetch('${pageContext.request.contextPath}/api/user/all')
            ])
            .then(responses => Promise.all(responses.map(r => r.json())))
            .then(([products, orders, users]) => {
                const productCount = products.data ? products.data.length : 0;
                const orderCount = orders.data ? orders.data.length : 0;
                const userCount = users.data ? users.data.length : 0;
                
                // 计算总销售额
                let totalSales = 0;
                if (orders.data) {
                    orders.data.forEach(order => {
                        if (order.totalAmount) {
                            totalSales += parseFloat(order.totalAmount);
                        }
                    });
                }
                
                const html = `
                    <div class="stats-grid">
                        <div class="stat-card">
                            <div class="stat-icon">📦</div>
                            <div class="stat-value">\${productCount}</div>
                            <div class="stat-label">商品总数</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-icon">📋</div>
                            <div class="stat-value">\${orderCount}</div>
                            <div class="stat-label">订单总数</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-icon">👥</div>
                            <div class="stat-value">\${userCount}</div>
                            <div class="stat-label">用户总数</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-icon">💰</div>
                            <div class="stat-value">¥\${totalSales.toFixed(2)}</div>
                            <div class="stat-label">总销售额</div>
                        </div>
                    </div>
                `;
                document.getElementById('contentBody').innerHTML = html;
            });
        }

        // 显示分页
        function displayPagination(pageInfo, loadFunction) {
            let html = '<div class="pagination">';
            
            if (pageInfo.hasPreviousPage) {
                html += `<button class="page-btn" onclick="\${loadFunction.name}(\${pageInfo.prePage})">上一页</button>`;
            }
            
            for (let i = 1; i <= pageInfo.pages; i++) {
                const activeClass = i === pageInfo.pageNum ? 'active' : '';
                html += `<button class="page-btn \${activeClass}" onclick="\${loadFunction.name}(\${i})">\${i}</button>`;
            }
            
            if (pageInfo.hasNextPage) {
                html += `<button class="page-btn" onclick="\${loadFunction.name}(\${pageInfo.nextPage})">下一页</button>`;
            }
            
            html += '</div>';
            document.getElementById('contentBody').innerHTML += html;
        }

        // 工具函数
        function formatDate(dateString) {
            if (!dateString) return '-';
            return new Date(dateString).toLocaleString('zh-CN');
        }

        function showAlert(message, type) {
            const alertDiv = document.createElement('div');
            alertDiv.className = `alert alert-\${type}`;
            alertDiv.textContent = message;
            const contentBody = document.getElementById('contentBody');
            contentBody.insertBefore(alertDiv, contentBody.firstChild);
            setTimeout(() => alertDiv.remove(), 3000);
        }

        // 模态框相关
        function showAddProductModal() {
            document.getElementById('addProductModal').style.display = 'block';
            document.getElementById('addProductForm').reset();
            document.getElementById('addImagePreview').style.display = 'none';
        }

        function closeModal(modalId) {
            document.getElementById(modalId).style.display = 'none';
        }

        // 图片预览
        function previewImage(input, previewId) {
            const preview = document.getElementById(previewId);
            if (input.files && input.files[0]) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    preview.innerHTML = '<img src="' + e.target.result + '">';
                    preview.style.display = 'block';
                };
                reader.readAsDataURL(input.files[0]);
            } else {
                preview.style.display = 'none';
            }
        }

        // 商品相关操作
        document.getElementById('addProductForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const formData = new FormData(this);
            const imageFile = formData.get('imageFile');
            
            // 如果有图片文件，先上传
            if (imageFile && imageFile.size > 0) {
                const uploadFormData = new FormData();
                uploadFormData.append('file', imageFile);
                
                fetch('${pageContext.request.contextPath}/api/file/upload/image', {
                    method: 'POST',
                    body: uploadFormData
                })
                .then(response => response.json())
                .then(uploadData => {
                    if (uploadData.code === 200) {
                        // 图片上传成功，继续添加商品
                        addProduct(formData, uploadData.data);
                    } else {
                        showAlert('图片上传失败: ' + uploadData.message, 'error');
                    }
                });
            } else {
                // 没有图片，直接添加商品
                addProduct(formData, null);
            }
        });

        function addProduct(formData, imagePath) {
            const productData = {
                name: formData.get('name'),
                description: formData.get('description'),
                price: parseFloat(formData.get('price')),
                stock: parseInt(formData.get('stock')),
                imageUrl: imagePath || '',
                category: formData.get('category'),
                status: parseInt(formData.get('status'))
            };
            
            fetch('${pageContext.request.contextPath}/api/product', {
                method: 'POST',
                headers: {'Content-Type': 'application/json'},
                body: JSON.stringify(productData)
            })
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    closeModal('addProductModal');
                    showProducts();
                    showAlert('商品添加成功', 'success');
                } else {
                    showAlert('添加失败: ' + data.message, 'error');
                }
            });
        }

        function editProduct(id) {
            fetch(`${pageContext.request.contextPath}/api/product/\${id}`)
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    const product = data.data;
                    const form = document.getElementById('editProductForm');
                    form.id.value = product.id;
                    form.name.value = product.name;
                    form.description.value = product.description || '';
                    form.price.value = product.price;
                    form.stock.value = product.stock;
                    form.category.value = product.category || '';
                    form.status.value = product.status;
                    
                    // 显示当前图片
                    const currentImageDiv = document.getElementById('currentImage');
                    if (product.imageUrl) {
                        currentImageDiv.innerHTML = `
                            <p style="margin-bottom: 5px;">当前图片:</p>
                            <img src="${pageContext.request.contextPath}\${product.imageUrl}" style="max-width: 200px; max-height: 200px; border: 1px solid #ddd; border-radius: 4px;">
                        `;
                    } else {
                        currentImageDiv.innerHTML = '<p style="color: #999;">暂无图片</p>';
                    }
                    
                    document.getElementById('editImagePreview').style.display = 'none';
                    document.getElementById('editProductModal').style.display = 'block';
                }
            });
        }

        document.getElementById('editProductForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const formData = new FormData(this);
            const imageFile = formData.get('imageFile');
            const productId = formData.get('id');
            
            // 如果有新图片文件，先上传
            if (imageFile && imageFile.size > 0) {
                const uploadFormData = new FormData();
                uploadFormData.append('file', imageFile);
                
                fetch('${pageContext.request.contextPath}/api/file/upload/image', {
                    method: 'POST',
                    body: uploadFormData
                })
                .then(response => response.json())
                .then(uploadData => {
                    if (uploadData.code === 200) {
                        updateProduct(formData, uploadData.data);
                    } else {
                        showAlert('图片上传失败: ' + uploadData.message, 'error');
                    }
                });
            } else {
                // 没有新图片，使用原有图片路径
                const currentProduct = {id: productId};
                fetch(`${pageContext.request.contextPath}/api/product/\${productId}`)
                .then(response => response.json())
                .then(data => {
                    if (data.code === 200) {
                        updateProduct(formData, data.data.imageUrl || '');
                    }
                });
            }
        });

        function updateProduct(formData, imagePath) {
            const productData = {
                name: formData.get('name'),
                description: formData.get('description'),
                price: parseFloat(formData.get('price')),
                stock: parseInt(formData.get('stock')),
                imageUrl: imagePath,
                category: formData.get('category'),
                status: parseInt(formData.get('status'))
            };
            const id = formData.get('id');
            
            fetch(`${pageContext.request.contextPath}/api/product/\${id}`, {
                method: 'PUT',
                headers: {'Content-Type': 'application/json'},
                body: JSON.stringify(productData)
            })
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    closeModal('editProductModal');
                    showProducts();
                    showAlert('商品更新成功', 'success');
                } else {
                    showAlert('更新失败: ' + data.message, 'error');
                }
            });
        }

        function deleteProduct(id) {
            if (confirm('确定要删除这个商品吗？')) {
                fetch(`${pageContext.request.contextPath}/api/product/\${id}`, {method: 'DELETE'})
                .then(response => response.json())
                .then(data => {
                    if (data.code === 200) {
                        showProducts();
                        showAlert('商品删除成功', 'success');
                    } else {
                        showAlert('删除失败: ' + data.message, 'error');
                    }
                });
            }
        }

        function toggleAllProducts(checkbox) {
            const checkboxes = document.querySelectorAll('.product-checkbox');
            checkboxes.forEach(cb => cb.checked = checkbox.checked);
        }

        function deleteSelectedProducts() {
            const checkboxes = document.querySelectorAll('.product-checkbox:checked');
            if (checkboxes.length === 0) {
                showAlert('请选择要删除的商品', 'error');
                return;
            }
            
            if (confirm(`确定要删除选中的 \${checkboxes.length} 个商品吗？`)) {
                const ids = Array.from(checkboxes).map(cb => parseInt(cb.value));
                fetch('${pageContext.request.contextPath}/api/product/batch', {
                    method: 'DELETE',
                    headers: {'Content-Type': 'application/json'},
                    body: JSON.stringify(ids)
                })
                .then(response => response.json())
                .then(data => {
                    if (data.code === 200) {
                        showProducts();
                        showAlert('批量删除成功', 'success');
                    } else {
                        showAlert('删除失败: ' + data.message, 'error');
                    }
                });
            }
        }

        // 更新订单状态
        function updateOrderStatus(orderId, newStatus) {
            fetch(`${pageContext.request.contextPath}/api/order/\${orderId}/status?status=\${newStatus}`, {method: 'PUT'})
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    showAlert('订单状态更新成功', 'success');
                } else {
                    showAlert('更新失败: ' + data.message, 'error');
                    // 恢复原状态
                    loadOrders(currentPage);
                }
            });
        }

        // 查看订单详情
        function viewOrderDetail(orderId) {
            fetch(`${pageContext.request.contextPath}/api/order/\${orderId}/detail`)
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    displayOrderDetailModal(data.data);
                } else {
                    showAlert('查询失败: ' + data.message, 'error');
                }
            });
        }

        function displayOrderDetailModal(order) {
            let html = `
                <div style="margin-bottom: 20px;">
                    <h4>订单基本信息</h4>
                    <p><strong>订单号:</strong> \${order.orderNo}</p>
                    <p><strong>用户:</strong> \${order.user ? order.user.realName : '未知用户'}</p>
                    <p><strong>总金额:</strong> ¥\${order.totalAmount}</p>
                    <p><strong>状态:</strong> \${getOrderStatusText(order.status)}</p>
                    <p><strong>收货人:</strong> \${order.receiverName}</p>
                    <p><strong>收货电话:</strong> \${order.receiverPhone}</p>
                    <p><strong>收货地址:</strong> \${order.receiverAddress}</p>
                    <p><strong>创建时间:</strong> \${formatDate(order.createTime)}</p>
                </div>
            `;

            if (order.orderItems && order.orderItems.length > 0) {
                html += `
                    <div>
                        <h4>订单商品</h4>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>商品名称</th>
                                    <th>单价</th>
                                    <th>数量</th>
                                    <th>小计</th>
                                </tr>
                            </thead>
                            <tbody>
                `;

                order.orderItems.forEach(item => {
                    html += `
                        <tr>
                            <td>\${item.productName}</td>
                            <td>¥\${item.productPrice}</td>
                            <td>\${item.quantity}</td>
                            <td>¥\${item.subtotal}</td>
                        </tr>
                    `;
                });

                html += '</tbody></table></div>';
            }

            // 创建详情模态框
            const modal = document.createElement('div');
            modal.className = 'modal';
            modal.style.display = 'block';
            modal.innerHTML = `
                <div class="modal-content">
                    <div class="modal-header">
                        <h3>订单详情</h3>
                        <span class="close" onclick="this.closest('.modal').remove()">&times;</span>
                    </div>
                    \${html}
                </div>
            `;
            document.body.appendChild(modal);

            // 点击外部关闭
            modal.onclick = function(e) {
                if (e.target === modal) {
                    modal.remove();
                }
            };
        }

        function getOrderStatusText(status) {
            const statusMap = {
                'pending': '待处理',
                'paid': '已支付',
                'shipped': '已发货',
                'completed': '已完成',
                'cancelled': '已取消'
            };
            return statusMap[status] || status;
        }

        // 点击模态框外部关闭
        window.onclick = function(event) {
            const modals = document.querySelectorAll('.modal');
            modals.forEach(modal => {
                if (event.target === modal) {
                    modal.style.display = 'none';
                }
            });
        }
    </script>
</body>
</html>