package com.flower.controller;

import com.flower.entity.Product;
import com.flower.service.ProductService;
import com.flower.util.Result;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 商品控制器
 */
@RestController
@RequestMapping("/api/product")
public class ProductController {

    @Autowired
    private ProductService productService;

    // 根据ID查询商品
    @GetMapping("/{id}")
    public Result<Product> getProductById(@PathVariable Integer id) {
        Product product = productService.getProductById(id);
        if (product != null) {
            return Result.success(product);
        }
        return Result.error("商品不存在");
    }

    // 查询所有商品
    @GetMapping("/all")
    public Result<List<Product>> getAllProducts() {
        List<Product> products = productService.getAllProducts();
        return Result.success(products);
    }

    // 分页查询商品
    @GetMapping("/page")
    public Result<PageInfo<Product>> getProductsByPage(
            @RequestParam(defaultValue = "1") int pageNum,
            @RequestParam(defaultValue = "10") int pageSize) {
        PageInfo<Product> pageInfo = productService.getProductsByPage(pageNum, pageSize);
        return Result.success(pageInfo);
    }

    // 根据分类查询商品
    @GetMapping("/category/{category}")
    public Result<List<Product>> getProductsByCategory(@PathVariable String category) {
        List<Product> products = productService.getProductsByCategory(category);
        return Result.success(products);
    }

    // 根据状态查询商品
    @GetMapping("/status/{status}")
    public Result<List<Product>> getProductsByStatus(@PathVariable Integer status) {
        List<Product> products = productService.getProductsByStatus(status);
        return Result.success(products);
    }

    // 添加商品(管理员功能)
    @PostMapping
    public Result<String> addProduct(@RequestBody Product product) {
        if (productService.addProduct(product)) {
            return Result.success("添加成功");
        }
        return Result.error("添加失败");
    }

    // 更新商品(管理员功能)
    @PutMapping("/{id}")
    public Result<String> updateProduct(@PathVariable Integer id, @RequestBody Product product) {
        product.setId(id);
        if (productService.updateProduct(product)) {
            return Result.success("更新成功");
        }
        return Result.error("更新失败");
    }

    // 删除商品(管理员功能)
    @DeleteMapping("/{id}")
    public Result<String> deleteProduct(@PathVariable Integer id) {
        if (productService.deleteProduct(id)) {
            return Result.success("删除成功");
        }
        return Result.error("删除失败");
    }

    // 批量删除商品(管理员功能)
    @DeleteMapping("/batch")
    public Result<String> deleteProducts(@RequestBody List<Integer> ids) {
        if (productService.deleteProducts(ids)) {
            return Result.success("批量删除成功");
        }
        return Result.error("批量删除失败");
    }

    // 更新库存(管理员功能)
    @PutMapping("/{id}/stock")
    public Result<String> updateStock(@PathVariable Integer id, @RequestParam Integer stock) {
        if (productService.updateStock(id, stock)) {
            return Result.success("库存更新成功");
        }
        return Result.error("库存更新失败");
    }
}