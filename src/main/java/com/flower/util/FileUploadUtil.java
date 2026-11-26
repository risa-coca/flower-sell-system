package com.flower.util;

import org.springframework.web.multipart.MultipartFile;

import javax.servlet.ServletContext;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.UUID;

/**
 * 文件上传工具类
 */
public class FileUploadUtil {
    
    // 访问路径前缀
    private static final String ACCESS_PATH = "/static/images/";

    private static final String PROJECT_WEBAPP_PATH =
            "E:\\截图\\考试\\考试\\2025\\1227\\javawebSSM商城系统\\SSM鲜花商城系统\\flower-sell-system\\src\\main\\webapp";
    
    /**
     * 获取项目webapp路径
     */
    private static String getProjectWebappPath() {
        File webappDir = new File(PROJECT_WEBAPP_PATH);
        if (webappDir.exists() && webappDir.isDirectory()) {
            return webappDir.getAbsolutePath() + File.separator;
        }
        return null;
    }
    
    /**
     * 上传图片文件 - 同时保存到部署目录和源码目录
     */
    public static String uploadImage(MultipartFile file, ServletContext servletContext) {
        if (file == null || file.isEmpty()) {
            return null;
        }
        
        InputStream is = null;
        
        try {
            // 使用部署目录
            String deployPath = null;
            if (servletContext != null) {
                deployPath = servletContext.getRealPath("/");
            }
            
            // 获取项目源码路径
            String sourcePath = getProjectWebappPath();
            
            // 生成文件名
            String originalFilename = file.getOriginalFilename();
            String extension = "";
            if (originalFilename != null && originalFilename.contains(".")) {
                extension = originalFilename.substring(originalFilename.lastIndexOf("."));
            }
            String newFilename = UUID.randomUUID().toString() + extension;
            
            // 读取文件内容到内存（用于同时保存到两个位置）
            is = file.getInputStream();
            byte[] fileBytes = new byte[(int) file.getSize()];
            is.read(fileBytes);
            is.close();
            
            // 保存到部署目录
            if (deployPath != null && !deployPath.isEmpty()) {
                String deployImagesDir = deployPath + "static" + File.separator + "images";
                File deployDir = new File(deployImagesDir);
                if (!deployDir.exists()) {
                    deployDir.mkdirs();
                }
                String deployFullPath = deployImagesDir + File.separator + newFilename;
                File deployFile = new File(deployFullPath);
                
                FileOutputStream deployFos = new FileOutputStream(deployFile);
                deployFos.write(fileBytes);
                deployFos.flush();
                deployFos.close();
            }
            
            // 同时保存到源码目录
            if (sourcePath != null && !sourcePath.isEmpty() && !sourcePath.equals(deployPath)) {
                String sourceImagesDir = sourcePath + "static" + File.separator + "images";
                File sourceDir = new File(sourceImagesDir);
                if (!sourceDir.exists()) {
                    sourceDir.mkdirs();
                }
                String sourceFullPath = sourceImagesDir + File.separator + newFilename;
                File sourceFile = new File(sourceFullPath);
                
                FileOutputStream sourceFos = new FileOutputStream(sourceFile);
                sourceFos.write(fileBytes);
                sourceFos.flush();
                sourceFos.close();
            }
            
            return ACCESS_PATH + newFilename;
            
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        } finally {
            try {
                if (is != null) is.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }
    
    /**
     * 删除图片文件
     */
    public static boolean deleteImage(String imagePath, ServletContext servletContext) {
        if (imagePath == null || !imagePath.startsWith(ACCESS_PATH)) {
            return false;
        }
        
        try {
            String filename = imagePath.substring(ACCESS_PATH.length());
            
            // 删除部署目录中的文件
            if (servletContext != null) {
                String deployPath = servletContext.getRealPath("/");
                if (deployPath != null && !deployPath.isEmpty()) {
                    String deployFullPath = deployPath + "static" + File.separator + "images" + File.separator + filename;
                    File deployFile = new File(deployFullPath);
                    if (deployFile.exists()) {
                        deployFile.delete();
                    }
                }
            }
            
            // 同时删除源码目录中的文件
            String sourcePath = getProjectWebappPath();
            if (sourcePath != null) {
                String sourceFullPath = sourcePath + "static" + File.separator + "images" + File.separator + filename;
                File sourceFile = new File(sourceFullPath);
                if (sourceFile.exists()) {
                    return sourceFile.delete();
                }
            }
            
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * 检查文件是否为图片
     */
    public static boolean isImageFile(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            return false;
        }
        String contentType = file.getContentType();
        return contentType != null && contentType.startsWith("image/");
    }
    
    /**
     * 检查文件大小是否合法
     */
    public static boolean isValidSize(MultipartFile file, long maxSizeInMB) {
        if (file == null || file.isEmpty()) {
            return false;
        }
        long maxSizeInBytes = maxSizeInMB * 1024 * 1024;
        return file.getSize() <= maxSizeInBytes;
    }
}
