package com.flower.service;

import com.flower.entity.Product;
import com.github.pagehelper.PageInfo;

import java.util.List;

/**
 * 商品服务接口
 */
public interface ProductService {
    
    // 根据ID查询商品
    Product getProductById(Integer id);
    
    // 查询所有商品
    List<Product> getAllProducts();
    
    // 分页查询商品
    PageInfo<Product> getProductsByPage(int pageNum, int pageSize);
    
    // 根据分类查询商品
    List<Product> getProductsByCategory(String category);
    
    // 根据状态查询商品
    List<Product> getProductsByStatus(Integer status);
    
    // 添加商品
    boolean addProduct(Product product);
    
    // 更新商品
    boolean updateProduct(Product product);
    
    // 删除商品
    boolean deleteProduct(Integer id);
    
    // 批量删除商品
    boolean deleteProducts(List<Integer> ids);
    
    // 更新库存
    boolean updateStock(Integer id, Integer stock);
}