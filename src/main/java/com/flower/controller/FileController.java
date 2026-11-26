package com.flower.controller;

import com.flower.util.FileUploadUtil;
import com.flower.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpServletRequest;

/**
 * 文件上传控制器
 */
@RestController
@RequestMapping("/api/file")
public class FileController {

    @Autowired
    private ServletContext servletContext;

    // 上传图片
    @PostMapping("/upload/image")
    public Result<String> uploadImage(@RequestParam("file") MultipartFile file, HttpServletRequest request) {
        // 检查文件是否为空
        if (file == null || file.isEmpty()) {
            return Result.error("请选择要上传的文件");
        }
        
        // 检查是否为图片文件
        if (!FileUploadUtil.isImageFile(file)) {
            return Result.error("只能上传图片文件");
        }
        
        // 检查文件大小
        if (!FileUploadUtil.isValidSize(file, 5)) {
            return Result.error("文件大小不能超过5MB");
        }
        
        // 获取ServletContext
        ServletContext context = request.getServletContext();
        if (context == null) {
            context = servletContext;
        }
        
        // 上传文件
        try {
            String imagePath = FileUploadUtil.uploadImage(file, context);
            if (imagePath != null) {
                return Result.success("上传成功", imagePath);
            } else {
                return Result.error("上传失败");
            }
        } catch (Exception e) {
            return Result.error("上传失败: " + e.getMessage());
        }
    }
    
    // 删除图片
    @DeleteMapping("/delete/image")
    public Result<String> deleteImage(@RequestParam("imagePath") String imagePath, HttpServletRequest request) {
        // 获取ServletContext
        ServletContext context = request.getServletContext();
        if (context == null) {
            context = servletContext;
        }
        
        if (FileUploadUtil.deleteImage(imagePath, context)) {
            return Result.success("删除成功");
        } else {
            return Result.error("删除失败");
        }
    }
}