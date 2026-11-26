package com.flower.mapper;

import com.flower.entity.Product;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 商品Mapper接口
 */
public interface ProductMapper {
    
    // 根据ID查询商品
    Product selectById(@Param("id") Integer id);
    
    // 查询所有商品
    List<Product> selectAll();
    
    // 分页查询商品
    List<Product> selectByPage();
    
    // 根据分类查询商品
    List<Product> selectByCategory(@Param("category") String category);
    
    // 根据状态查询商品
    List<Product> selectByStatus(@Param("status") Integer status);
    
    // 添加商品
    int insert(Product product);
    
    // 更新商品
    int update(Product product);
    
    // 删除商品
    int deleteById(@Param("id") Integer id);
    
    // 批量删除商品
    int deleteByIds(@Param("ids") List<Integer> ids);
    
    // 更新库存
    int updateStock(@Param("id") Integer id, @Param("stock") Integer stock);
}