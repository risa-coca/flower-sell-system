package com.flower.service;

import com.flower.entity.User;

import java.util.List;

/**
 * 用户服务接口
 */
public interface UserService {
    
    // 根据ID查询用户
    User getUserById(Integer id);
    
    // 根据用户名查询用户
    User getUserByUsername(String username);
    
    // 查询所有用户
    List<User> getAllUsers();
    
    // 用户登录
    User login(String username, String password);
    
    // 用户注册
    boolean register(User user);
    
    // 更新用户信息
    boolean updateUser(User user);
    
    // 删除用户
    boolean deleteUser(Integer id);
}