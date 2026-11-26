package com.flower.mapper;

import com.flower.entity.OrderItem;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 订单详情Mapper接口
 */
public interface OrderItemMapper {
    
    // 根据ID查询订单详情
    OrderItem selectById(@Param("id") Integer id);
    
    // 根据订单ID查询订单详情列表
    List<OrderItem> selectByOrderId(@Param("orderId") Integer orderId);
    
    // 添加订单详情
    int insert(OrderItem orderItem);
    
    // 批量添加订单详情
    int insertBatch(@Param("items") List<OrderItem> items);
    
    // 更新订单详情
    int update(OrderItem orderItem);
    
    // 删除订单详情
    int deleteById(@Param("id") Integer id);
    
    // 根据订单ID删除订单详情
    int deleteByOrderId(@Param("orderId") Integer orderId);
}