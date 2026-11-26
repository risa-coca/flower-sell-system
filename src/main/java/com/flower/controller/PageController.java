package com.flower.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * 页面控制器
 */
@Controller
public class PageController {

    // 首页
    @GetMapping("/")
    public String index() {
        return "index";
    }

    // 商品列表页面
    @GetMapping("/products")
    public String products() {
        return "products";
    }

    // 商品详情页面
    @GetMapping("/product-detail")
    public String productDetail() {
        return "product-detail";
    }

    // 购物车页面
    @GetMapping("/cart")
    public String cart() {
        return "cart";
    }

    // 订单页面
    @GetMapping("/orders")
    public String orders() {
        return "orders";
    }

    // 订单详情页面
    @GetMapping("/order-detail")
    public String orderDetail() {
        return "order-detail";
    }

    // 登录页面
    @GetMapping("/login")
    public String login() {
        return "login";
    }

    // 注册页面
    @GetMapping("/register")
    public String register() {
        return "register";
    }

    // 管理员页面
    @GetMapping("/admin")
    public String admin() {
        return "admin";
    }

    // 管理员商品管理页面
    @GetMapping("/admin/products")
    public String adminProducts() {
        return "admin-products";
    }

    // 管理员订单管理页面
    @GetMapping("/admin/orders")
    public String adminOrders() {
        return "admin-orders";
    }
}