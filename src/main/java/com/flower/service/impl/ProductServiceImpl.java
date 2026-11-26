package com.flower.service.impl;

import com.flower.entity.Product;
import com.flower.mapper.ProductMapper;
import com.flower.service.ProductService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 商品服务实现类
 */
@Service
public class ProductServiceImpl implements ProductService {

    @Autowired
    private ProductMapper productMapper;

    @Override
    public Product getProductById(Integer id) {
        return productMapper.selectById(id);
    }

    @Override
    public List<Product> getAllProducts() {
        return productMapper.selectAll();
    }

    @Override
    public PageInfo<Product> getProductsByPage(int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Product> products = productMapper.selectByPage();
        return new PageInfo<>(products);
    }

    @Override
    public List<Product> getProductsByCategory(String category) {
        return productMapper.selectByCategory(category);
    }

    @Override
    public List<Product> getProductsByStatus(Integer status) {
        return productMapper.selectByStatus(status);
    }

    @Override
    public boolean addProduct(Product product) {
        return productMapper.insert(product) > 0;
    }

    @Override
    public boolean updateProduct(Product product) {
        return productMapper.update(product) > 0;
    }

    @Override
    public boolean deleteProduct(Integer id) {
        return productMapper.deleteById(id) > 0;
    }

    @Override
    public boolean deleteProducts(List<Integer> ids) {
        return productMapper.deleteByIds(ids) > 0;
    }

    @Override
    public boolean updateStock(Integer id, Integer stock) {
        return productMapper.updateStock(id, stock) > 0;
    }
}