package com.flower.controller;

import com.flower.entity.User;
import com.flower.service.UserService;
import com.flower.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 用户控制器
 */
@RestController
@RequestMapping("/api/user")
public class UserController {

    @Autowired
    private UserService userService;

    // 用户登录
    @PostMapping("/login")
    public Result<User> login(@RequestParam String username, 
                             @RequestParam String password, 
                             HttpSession session) {
        User user = userService.login(username, password);
        if (user != null) {
            session.setAttribute("user", user);
            // 不返回密码
            user.setPassword(null);
            return Result.success("登录成功", user);
        }
        return Result.error("用户名或密码错误");
    }

    // 用户注册
    @PostMapping("/register")
    public Result<String> register(@RequestBody User user) {
        if (userService.register(user)) {
            return Result.success("注册成功");
        }
        return Result.error("注册失败，用户名可能已存在");
    }

    // 用户退出
    @PostMapping("/logout")
    public Result<String> logout(HttpSession session) {
        session.removeAttribute("user");
        return Result.success("退出成功");
    }

    // 获取当前用户信息
    @GetMapping("/current")
    public Result<User> getCurrentUser(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user != null) {
            user.setPassword(null);
            return Result.success(user);
        }
        return Result.error("未登录");
    }

    // 根据ID查询用户
    @GetMapping("/{id}")
    public Result<User> getUserById(@PathVariable Integer id) {
        User user = userService.getUserById(id);
        if (user != null) {
            user.setPassword(null);
            return Result.success(user);
        }
        return Result.error("用户不存在");
    }

    // 查询所有用户(管理员功能)
    @GetMapping("/all")
    public Result<List<User>> getAllUsers() {
        List<User> users = userService.getAllUsers();
        // 不返回密码
        users.forEach(user -> user.setPassword(null));
        return Result.success(users);
    }

    // 更新用户信息
    @PutMapping("/{id}")
    public Result<String> updateUser(@PathVariable Integer id, @RequestBody User user) {
        user.setId(id);
        if (userService.updateUser(user)) {
            return Result.success("更新成功");
        }
        return Result.error("更新失败");
    }

    // 删除用户(管理员功能)
    @DeleteMapping("/{id}")
    public Result<String> deleteUser(@PathVariable Integer id) {
        if (userService.deleteUser(id)) {
            return Result.success("删除成功");
        }
        return Result.error("删除失败");
    }
}