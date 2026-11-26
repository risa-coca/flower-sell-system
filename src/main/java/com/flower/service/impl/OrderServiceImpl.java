package com.flower.service.impl;

import com.flower.dto.OrderRequest;
import com.flower.entity.OrderInfo;
import com.flower.entity.OrderItem;
import com.flower.entity.Product;
import com.flower.mapper.OrderItemMapper;
import com.flower.mapper.OrderMapper;
import com.flower.mapper.ProductMapper;
import com.flower.service.OrderService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/**
 * 订单服务实现类
 */
@Service
public class OrderServiceImpl implements OrderService {

    @Autowired
    private OrderMapper orderMapper;

    @Autowired
    private OrderItemMapper orderItemMapper;

    @Autowired
    private ProductMapper productMapper;

    @Override
    public OrderInfo getOrderById(Integer id) {
        return orderMapper.selectById(id);
    }

    @Override
    public OrderInfo getOrderByOrderNo(String orderNo) {
        return orderMapper.selectByOrderNo(orderNo);
    }

    @Override
    public List<OrderInfo> getAllOrders() {
        return orderMapper.selectAll();
    }

    @Override
    public PageInfo<OrderInfo> getOrdersByPage(int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<OrderInfo> orders = orderMapper.selectByPage();
        return new PageInfo<>(orders);
    }

    @Override
    public List<OrderInfo> getOrdersByUserId(Integer userId) {
        return orderMapper.selectByUserId(userId);
    }

    @Override
    public OrderInfo getOrderDetail(Integer id) {
        return orderMapper.selectOrderDetail(id);
    }

    @Override
    @Transactional
    public OrderInfo createOrder(OrderRequest orderRequest) {
        // 生成订单号
        String orderNo = "ORDER" + System.currentTimeMillis() + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
        
        // 计算订单总金额
        BigDecimal totalAmount = BigDecimal.ZERO;
        List<OrderItem> orderItems = new ArrayList<>();
        
        for (OrderRequest.OrderItemRequest itemRequest : orderRequest.getItems()) {
            Product product = productMapper.selectById(itemRequest.getProductId());
            if (product == null) {
                throw new RuntimeException("商品不存在: " + itemRequest.getProductId());
            }
            
            // 检查库存
            if (product.getStock() < itemRequest.getQuantity()) {
                throw new RuntimeException("商品库存不足: " + product.getName());
            }
            
            // 计算小计
            BigDecimal subtotal = product.getPrice().multiply(new BigDecimal(itemRequest.getQuantity()));
            totalAmount = totalAmount.add(subtotal);
            
            // 创建订单项
            OrderItem orderItem = new OrderItem();
            orderItem.setProductId(product.getId());
            orderItem.setProductName(product.getName());
            orderItem.setProductPrice(product.getPrice());
            orderItem.setQuantity(itemRequest.getQuantity());
            orderItem.setSubtotal(subtotal);
            
            orderItems.add(orderItem);
        }
        
        // 创建订单
        OrderInfo orderInfo = new OrderInfo(orderNo, orderRequest.getUserId(), totalAmount,
                orderRequest.getReceiverName(), orderRequest.getReceiverPhone(),
                orderRequest.getReceiverAddress(), orderRequest.getRemark());
        
        orderMapper.insert(orderInfo);
        
        // 设置订单ID并批量插入订单项
        for (OrderItem item : orderItems) {
            item.setOrderId(orderInfo.getId());
        }
        orderItemMapper.insertBatch(orderItems);
        
        // 更新商品库存
        for (OrderRequest.OrderItemRequest itemRequest : orderRequest.getItems()) {
            Product product = productMapper.selectById(itemRequest.getProductId());
            int newStock = product.getStock() - itemRequest.getQuantity();
            productMapper.updateStock(itemRequest.getProductId(), newStock);
        }
        
        return orderInfo;
    }

    @Override
    public boolean updateOrderStatus(Integer id, String status) {
        return orderMapper.updateStatus(id, status) > 0;
    }

    @Override
    @Transactional
    public boolean deleteOrder(Integer id) {
        // 先删除订单项
        orderItemMapper.deleteByOrderId(id);
        // 再删除订单
        return orderMapper.deleteById(id) > 0;
    }
}