package com.flower.mapper;

import com.flower.entity.User;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 用户Mapper接口
 */
public interface UserMapper {
    
    // 根据ID查询用户
    User selectById(@Param("id") Integer id);
    
    // 根据用户名查询用户
    User selectByUsername(@Param("username") String username);
    
    // 查询所有用户
    List<User> selectAll();
    
    // 添加用户
    int insert(User user);
    
    // 更新用户
    int update(User user);
    
    // 删除用户
    int deleteById(@Param("id") Integer id);
}