package com.flower.service;

import com.flower.dto.OrderRequest;
import com.flower.entity.OrderInfo;
import com.github.pagehelper.PageInfo;

import java.util.List;

/**
 * 订单服务接口
 */
public interface OrderService {
    
    // 根据ID查询订单
    OrderInfo getOrderById(Integer id);
    
    // 根据订单号查询订单
    OrderInfo getOrderByOrderNo(String orderNo);
    
    // 查询所有订单
    List<OrderInfo> getAllOrders();
    
    // 分页查询订单
    PageInfo<OrderInfo> getOrdersByPage(int pageNum, int pageSize);
    
    // 根据用户ID查询订单
    List<OrderInfo> getOrdersByUserId(Integer userId);
    
    // 查询订单详情(包含用户和商品信息)
    OrderInfo getOrderDetail(Integer id);
    
    // 创建订单
    OrderInfo createOrder(OrderRequest orderRequest);
    
    // 更新订单状态
    boolean updateOrderStatus(Integer id, String status);
    
    // 删除订单
    boolean deleteOrder(Integer id);
}