package com.flower.controller;

import com.flower.dto.OrderRequest;
import com.flower.entity.OrderInfo;
import com.flower.service.OrderService;
import com.flower.util.Result;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 订单控制器
 */
@RestController
@RequestMapping("/api/order")
public class OrderController {

    @Autowired
    private OrderService orderService;

    // 根据ID查询订单
    @GetMapping("/{id}")
    public Result<OrderInfo> getOrderById(@PathVariable Integer id) {
        OrderInfo order = orderService.getOrderById(id);
        if (order != null) {
            return Result.success(order);
        }
        return Result.error("订单不存在");
    }

    // 根据订单号查询订单
    @GetMapping("/orderNo/{orderNo}")
    public Result<OrderInfo> getOrderByOrderNo(@PathVariable String orderNo) {
        OrderInfo order = orderService.getOrderByOrderNo(orderNo);
        if (order != null) {
            return Result.success(order);
        }
        return Result.error("订单不存在");
    }

    // 查询所有订单(管理员功能)
    @GetMapping("/all")
    public Result<List<OrderInfo>> getAllOrders() {
        List<OrderInfo> orders = orderService.getAllOrders();
        return Result.success(orders);
    }

    // 分页查询订单
    @GetMapping("/page")
    public Result<PageInfo<OrderInfo>> getOrdersByPage(
            @RequestParam(defaultValue = "1") int pageNum,
            @RequestParam(defaultValue = "10") int pageSize) {
        PageInfo<OrderInfo> pageInfo = orderService.getOrdersByPage(pageNum, pageSize);
        return Result.success(pageInfo);
    }

    // 根据用户ID查询订单
    @GetMapping("/user/{userId}")
    public Result<List<OrderInfo>> getOrdersByUserId(@PathVariable Integer userId) {
        List<OrderInfo> orders = orderService.getOrdersByUserId(userId);
        return Result.success(orders);
    }

    // 查询订单详情(包含用户和商品信息)
    @GetMapping("/{id}/detail")
    public Result<OrderInfo> getOrderDetail(@PathVariable Integer id) {
        OrderInfo orderDetail = orderService.getOrderDetail(id);
        if (orderDetail != null) {
            return Result.success(orderDetail);
        }
        return Result.error("订单不存在");
    }

    // 创建订单
    @PostMapping
    public Result<OrderInfo> createOrder(@RequestBody OrderRequest orderRequest) {
        try {
            OrderInfo order = orderService.createOrder(orderRequest);
            return Result.success("订单创建成功", order);
        } catch (RuntimeException e) {
            return Result.error(e.getMessage());
        }
    }

    // 更新订单状态(管理员功能)
    @PutMapping("/{id}/status")
    public Result<String> updateOrderStatus(@PathVariable Integer id, @RequestParam String status) {
        if (orderService.updateOrderStatus(id, status)) {
            return Result.success("订单状态更新成功");
        }
        return Result.error("订单状态更新失败");
    }

    // 删除订单(管理员功能)
    @DeleteMapping("/{id}")
    public Result<String> deleteOrder(@PathVariable Integer id) {
        if (orderService.deleteOrder(id)) {
            return Result.success("删除成功");
        }
        return Result.error("删除失败");
    }
}