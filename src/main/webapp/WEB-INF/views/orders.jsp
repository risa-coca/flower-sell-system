<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>鲜花销售系统 - 我的订单</title>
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
        
        .btn-primary {
            background: #667eea;
            color: white;
        }
        
        .btn-primary:hover {
            background: #5a6fd8;
        }
        
        .btn-info {
            background: #17a2b8;
            color: white;
        }
        
        .btn-info:hover {
            background: #138496;
        }
        
        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }
        
        .page-title {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        
        .page-title h2 {
            color: #333;
            margin-bottom: 10px;
        }
        
        .orders-list {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        
        .order-card {
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
            transition: box-shadow 0.3s;
        }
        
        .order-card:hover {
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .order-info {
            flex: 1;
        }
        
        .order-no {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }
        
        .order-meta {
            font-size: 14px;
            color: #666;
        }
        
        .order-status {
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 14px;
            font-weight: 500;
        }
        
        .status-pending {
            background: #fff3cd;
            color: #856404;
        }
        
        .status-paid {
            background: #d1ecf1;
            color: #0c5460;
        }
        
        .status-shipped {
            background: #cce5ff;
            color: #004085;
        }
        
        .status-completed {
            background: #d4edda;
            color: #155724;
        }
        
        .status-cancelled {
            background: #f8d7da;
            color: #721c24;
        }
        
        .order-items {
            margin-bottom: 15px;
        }
        
        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .order-item:last-child {
            border-bottom: none;
        }
        
        .item-info {
            flex: 1;
        }
        
        .item-name {
            font-weight: 500;
            margin-bottom: 5px;
        }
        
        .item-detail {
            font-size: 14px;
            color: #666;
        }
        
        .item-price {
            font-weight: 600;
            color: #e74c3c;
        }
        
        .order-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #e0e0e0;
        }
        
        .order-total {
            font-size: 18px;
            font-weight: 700;
            color: #e74c3c;
        }
        
        .order-actions {
            display: flex;
            gap: 10px;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }
        
        .empty-state-icon {
            font-size: 64px;
            margin-bottom: 20px;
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
            max-width: 800px;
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
        
        .detail-section {
            margin-bottom: 20px;
        }
        
        .detail-section h4 {
            margin-bottom: 10px;
            color: #333;
        }
        
        .detail-row {
            display: flex;
            padding: 8px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .detail-label {
            width: 120px;
            font-weight: 500;
            color: #666;
        }
        
        .detail-value {
            flex: 1;
            color: #333;
        }
        
        .alert {
            padding: 12px;
            border-radius: 4px;
            margin-bottom: 15px;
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
            <a href="${pageContext.request.contextPath}/products" class="btn btn-light">返回商品</a>
            <button class="btn btn-light" onclick="logout()">退出登录</button>
        </div>
    </div>

    <div class="container">
        <div class="page-title">
            <h2>我的订单</h2>
            <p>查看您的所有订单信息</p>
        </div>

        <div id="message"></div>

        <div class="orders-list" id="ordersList">
            <!-- 订单列表将通过JavaScript动态生成 -->
        </div>

        <div id="pagination"></div>
    </div>

    <!-- 订单详情模态框 -->
    <div id="orderDetailModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>订单详情</h3>
                <span class="close" onclick="closeOrderDetail()">&times;</span>
            </div>
            <div id="orderDetailContent"></div>
        </div>
    </div>

    <script>
        let currentUser = null;
        let currentPage = 1;
        let pageSize = 10;

        // 页面加载时初始化
        window.onload = function() {
            getCurrentUser();
        };

        // 获取当前用户信息
        function getCurrentUser() {
            fetch('${pageContext.request.contextPath}/api/user/current')
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    currentUser = data.data;
                    document.getElementById('userName').textContent = data.data.realName || data.data.username;
                    loadOrders();
                } else {
                    window.location.href = '${pageContext.request.contextPath}/login';
                }
            });
        }

        // 加载订单列表
        function loadOrders() {
            if (!currentUser) {
                showMessage('请先登录', 'error');
                return;
            }

            // 直接使用用户ID查询订单
            fetch(`${pageContext.request.contextPath}/api/order/user/\${currentUser.id}`)
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    // 实现前端分页
                    const totalOrders = data.data;
                    const startIndex = (currentPage - 1) * pageSize;
                    const endIndex = startIndex + pageSize;
                    const pageOrders = totalOrders.slice(startIndex, endIndex);
                    
                    displayOrders(pageOrders);
                    
                    // 创建分页信息
                    const totalPages = Math.ceil(totalOrders.length / pageSize);
                    const pageInfo = {
                        pageNum: currentPage,
                        pages: totalPages,
                        hasPreviousPage: currentPage > 1,
                        hasNextPage: currentPage < totalPages,
                        prePage: currentPage - 1,
                        nextPage: currentPage + 1
                    };
                    displayPagination(pageInfo);
                } else {
                    showMessage('加载订单失败: ' + data.message, 'error');
                }
            })
            .catch(error => {
                showMessage('加载订单失败，请重试', 'error');
            });
        }

        // 显示订单列表
        function displayOrders(orders) {
            const ordersList = document.getElementById('ordersList');
            
            if (!orders || orders.length === 0) {
                ordersList.innerHTML = `
                    <div class="empty-state">
                        <div class="empty-state-icon">📦</div>
                        <h3>暂无订单</h3>
                        <p>您还没有任何订单，快去选购商品吧！</p>
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-primary" style="margin-top: 20px;">去购物</a>
                    </div>
                `;
                return;
            }

            let html = '';
            orders.forEach(order => {
                html += `
                    <div class="order-card">
                        <div class="order-header">
                            <div class="order-info">
                                <div class="order-no">订单号: \${order.orderNo}</div>
                                <div class="order-meta">
                                    下单时间: \${formatDate(order.createTime)} | 
                                    收货人: \${order.receiverName} | 
                                    电话: \${order.receiverPhone}
                                </div>
                            </div>
                            <div class="order-status status-\${order.status}">
                                \${getOrderStatusText(order.status)}
                            </div>
                        </div>
                        <div class="order-items" id="items-\${order.id}">
                            <p style="color: #999; text-align: center;">加载中...</p>
                        </div>
                        <div class="order-footer">
                            <div class="order-total">总计: ¥\${order.totalAmount}</div>
                            <div class="order-actions">
                                <button class="btn btn-info" onclick="viewOrderDetail(\${order.id})">查看详情</button>
                            </div>
                        </div>
                    </div>
                `;
            });

            ordersList.innerHTML = html;

            // 异步加载每个订单的商品详情
            orders.forEach(order => {
                loadOrderItems(order.id);
            });
        }

        // 加载订单商品列表
        function loadOrderItems(orderId) {
            fetch(`${pageContext.request.contextPath}/api/order/\${orderId}/detail`)
            .then(response => response.json())
            .then(data => {
                if (data.code === 200 && data.data.orderItems) {
                    const itemsContainer = document.getElementById(`items-\${orderId}`);
                    let itemsHtml = '';
                    data.data.orderItems.forEach(item => {
                        itemsHtml += `
                            <div class="order-item">
                                <div class="item-info">
                                    <div class="item-name">\${item.productName}</div>
                                    <div class="item-detail">
                                        单价: ¥\${item.productPrice} × 数量: \${item.quantity}
                                    </div>
                                </div>
                                <div class="item-price">¥\${item.subtotal}</div>
                            </div>
                        `;
                    });
                    itemsContainer.innerHTML = itemsHtml;
                }
            });
        }

        // 显示分页
        function displayPagination(pageInfo) {
            if (!pageInfo || pageInfo.pages <= 1) {
                document.getElementById('pagination').innerHTML = '';
                return;
            }

            let html = '';
            
            if (pageInfo.hasPreviousPage) {
                html += `<button class="page-btn" onclick="changePage(\${pageInfo.prePage})">上一页</button>`;
            }
            
            for (let i = 1; i <= pageInfo.pages; i++) {
                const activeClass = i === pageInfo.pageNum ? 'active' : '';
                html += `<button class="page-btn \${activeClass}" onclick="changePage(\${i})">\${i}</button>`;
            }
            
            if (pageInfo.hasNextPage) {
                html += `<button class="page-btn" onclick="changePage(\${pageInfo.nextPage})">下一页</button>`;
            }
            
            document.getElementById('pagination').innerHTML = html;
        }

        // 切换页面
        function changePage(page) {
            currentPage = page;
            loadOrders();
        }

        // 查看订单详情
        function viewOrderDetail(orderId) {
            fetch(`${pageContext.request.contextPath}/api/order/\${orderId}/detail`)
            .then(response => response.json())
            .then(data => {
                if (data.code === 200) {
                    displayOrderDetail(data.data);
                    document.getElementById('orderDetailModal').style.display = 'block';
                } else {
                    showMessage('查询订单详情失败: ' + data.message, 'error');
                }
            });
        }

        // 显示订单详情
        function displayOrderDetail(order) {
            let html = `
                <div class="detail-section">
                    <h4>订单基本信息</h4>
                    <div class="detail-row">
                        <div class="detail-label">订单号:</div>
                        <div class="detail-value">\${order.orderNo}</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">订单状态:</div>
                        <div class="detail-value">
                            <span class="order-status status-\${order.status}">
                                \${getOrderStatusText(order.status)}
                            </span>
                        </div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">订单金额:</div>
                        <div class="detail-value" style="color: #e74c3c; font-weight: 600;">¥\${order.totalAmount}</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">下单时间:</div>
                        <div class="detail-value">\${formatDate(order.createTime)}</div>
                    </div>
                </div>

                <div class="detail-section">
                    <h4>收货信息</h4>
                    <div class="detail-row">
                        <div class="detail-label">收货人:</div>
                        <div class="detail-value">\${order.receiverName}</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">联系电话:</div>
                        <div class="detail-value">\${order.receiverPhone}</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">收货地址:</div>
                        <div class="detail-value">\${order.receiverAddress}</div>
                    </div>
                    <div class="detail-row">
                        <div class="detail-label">订单备注:</div>
                        <div class="detail-value">\${order.remark || '无'}</div>
                    </div>
                </div>
            `;

            if (order.user) {
                html += `
                    <div class="detail-section">
                        <h4>用户信息</h4>
                        <div class="detail-row">
                            <div class="detail-label">用户名:</div>
                            <div class="detail-value">\${order.user.username}</div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">真实姓名:</div>
                            <div class="detail-value">\${order.user.realName || '-'}</div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">联系电话:</div>
                            <div class="detail-value">\${order.user.phone || '-'}</div>
                        </div>
                        <div class="detail-row">
                            <div class="detail-label">邮箱:</div>
                            <div class="detail-value">\${order.user.email || '-'}</div>
                        </div>
                    </div>
                `;
            }

            if (order.orderItems && order.orderItems.length > 0) {
                html += `
                    <div class="detail-section">
                        <h4>订单商品</h4>
                        <table style="width: 100%; border-collapse: collapse;">
                            <thead>
                                <tr style="background: #f8f9fa;">
                                    <th style="padding: 10px; text-align: left; border-bottom: 2px solid #ddd;">商品名称</th>
                                    <th style="padding: 10px; text-align: center; border-bottom: 2px solid #ddd;">单价</th>
                                    <th style="padding: 10px; text-align: center; border-bottom: 2px solid #ddd;">数量</th>
                                    <th style="padding: 10px; text-align: right; border-bottom: 2px solid #ddd;">小计</th>
                                </tr>
                            </thead>
                            <tbody>
                `;

                order.orderItems.forEach(item => {
                    html += `
                        <tr style="border-bottom: 1px solid #f0f0f0;">
                            <td style="padding: 10px;">
                                <strong>\${item.productName}</strong>
                                \${item.product ? `<br><small style="color: #999;">分类: \${item.product.category || '-'}</small>` : ''}
                            </td>
                            <td style="padding: 10px; text-align: center;">¥\${item.productPrice}</td>
                            <td style="padding: 10px; text-align: center;">\${item.quantity}</td>
                            <td style="padding: 10px; text-align: right; font-weight: 600; color: #e74c3c;">¥\${item.subtotal}</td>
                        </tr>
                    `;
                });

                html += `
                            </tbody>
                        </table>
                    </div>
                `;
            }

            document.getElementById('orderDetailContent').innerHTML = html;
        }

        // 关闭订单详情
        function closeOrderDetail() {
            document.getElementById('orderDetailModal').style.display = 'none';
        }

        // 工具函数
        function formatDate(dateString) {
            if (!dateString) return '-';
            return new Date(dateString).toLocaleString('zh-CN');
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

        function showMessage(message, type) {
            const messageDiv = document.getElementById('message');
            messageDiv.innerHTML = `<div class="alert alert-\${type}">\${message}</div>`;
            setTimeout(() => {
                messageDiv.innerHTML = '';
            }, 3000);
        }

        // 退出登录
        function logout() {
            fetch('${pageContext.request.contextPath}/api/user/logout', {method: 'POST'})
            .then(() => {
                window.location.href = '${pageContext.request.contextPath}/login';
            });
        }

        // 点击模态框外部关闭
        window.onclick = function(event) {
            const modal = document.getElementById('orderDetailModal');
            if (event.target === modal) {
                closeOrderDetail();
            }
        }
    </script>
</body>
</html>