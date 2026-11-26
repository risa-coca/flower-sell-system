package com.flower.mapper;

import com.flower.entity.OrderInfo;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 订单Mapper接口
 */
public interface OrderMapper {
    
    // 根据ID查询订单
    OrderInfo selectById(@Param("id") Integer id);
    
    // 根据订单号查询订单
    OrderInfo selectByOrderNo(@Param("orderNo") String orderNo);
    
    // 查询所有订单
    List<OrderInfo> selectAll();
    
    // 分页查询订单
    List<OrderInfo> selectByPage();
    
    // 根据用户ID查询订单
    List<OrderInfo> selectByUserId(@Param("userId") Integer userId);
    
    // 查询订单详情(包含用户和商品信息)
    OrderInfo selectOrderDetail(@Param("id") Integer id);
    
    // 添加订单
    int insert(OrderInfo orderInfo);
    
    // 更新订单
    int update(OrderInfo orderInfo);
    
    // 更新订单状态
    int updateStatus(@Param("id") Integer id, @Param("status") String status);
    
    // 删除订单
    int deleteById(@Param("id") Integer id);
}