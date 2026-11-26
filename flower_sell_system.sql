/*
 Navicat Premium Data Transfer

 Source Server         : 11111
 Source Server Type    : MySQL
 Source Server Version : 80027
 Source Host           : localhost:3306
 Source Schema         : flower_sell_system

 Target Server Type    : MySQL
 Target Server Version : 80027
 File Encoding         : 65001

 Date: 14/01/2026 23:41:19
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for order_info
-- ----------------------------
DROP TABLE IF EXISTS `order_info`;
CREATE TABLE `order_info`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `order_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '订单号',
  `user_id` int(0) NOT NULL COMMENT '用户ID',
  `total_amount` decimal(10, 2) NOT NULL COMMENT '订单总金额',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT '订单状态(pending-待处理, paid-已支付, shipped-已发货, completed-已完成, cancelled-已取消)',
  `receiver_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收货人姓名',
  `receiver_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收货人电话',
  `receiver_address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '收货地址',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '订单备注',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `order_no`(`order_no`) USING BTREE,
  INDEX `idx_user_id`(`user_id`) USING BTREE,
  CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_info
-- ----------------------------
INSERT INTO `order_info` VALUES (1, 'ORDER176839223007291D5631B', 4, 232.00, 'shipped', '小美', '123456789', '北京市朝阳大街102号', '无', '2026-01-14 20:03:50', '2026-01-14 23:29:08');
INSERT INTO `order_info` VALUES (2, 'ORDER1768393310566438DA642', 4, 408.00, 'paid', '小美', '123456789', '北京市朝阳大街102号', '', '2026-01-14 20:21:50', '2026-01-14 21:37:58');
INSERT INTO `order_info` VALUES (3, 'ORDER176840462419215EBDEE6', 2, 492.00, 'pending', '小美', '5415441', '北京市朝阳大街102号', '送给小美', '2026-01-14 23:30:24', '2026-01-14 23:30:24');
INSERT INTO `order_info` VALUES (4, 'ORDER1768404663008A0C54042', 2, 300.00, 'pending', '小美', '5415441', '北京市朝阳大街102号', '再送给小美', '2026-01-14 23:31:03', '2026-01-14 23:31:03');

-- ----------------------------
-- Table structure for order_item
-- ----------------------------
DROP TABLE IF EXISTS `order_item`;
CREATE TABLE `order_item`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '订单详情ID',
  `order_id` int(0) NOT NULL COMMENT '订单ID',
  `product_id` int(0) NOT NULL COMMENT '商品ID',
  `product_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品名称',
  `product_price` decimal(10, 2) NOT NULL COMMENT '商品价格',
  `quantity` int(0) NOT NULL COMMENT '购买数量',
  `subtotal` decimal(10, 2) NOT NULL COMMENT '小计金额',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_order_id`(`order_id`) USING BTREE,
  INDEX `idx_product_id`(`product_id`) USING BTREE,
  CONSTRAINT `fk_order_item_order` FOREIGN KEY (`order_id`) REFERENCES `order_info` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_order_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '订单详情表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_item
-- ----------------------------
INSERT INTO `order_item` VALUES (1, 1, 4, '向日葵花束', 58.00, 4, 232.00);
INSERT INTO `order_item` VALUES (2, 2, 2, '康乃馨花束', 68.00, 6, 408.00);
INSERT INTO `order_item` VALUES (3, 3, 2, '康乃馨花束', 68.00, 3, 204.00);
INSERT INTO `order_item` VALUES (4, 3, 12, '混合花', 100.00, 2, 200.00);
INSERT INTO `order_item` VALUES (5, 3, 3, '百合花束', 88.00, 1, 88.00);
INSERT INTO `order_item` VALUES (6, 4, 12, '混合花', 100.00, 3, 300.00);

-- ----------------------------
-- Table structure for product
-- ----------------------------
DROP TABLE IF EXISTS `product`;
CREATE TABLE `product`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '商品ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商品名称',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '商品描述',
  `price` decimal(10, 2) NOT NULL COMMENT '商品价格',
  `stock` int(0) NOT NULL DEFAULT 0 COMMENT '库存数量',
  `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商品图片URL',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商品分类',
  `status` tinyint(0) NOT NULL DEFAULT 1 COMMENT '商品状态(1-上架, 0-下架)',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '商品表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product
-- ----------------------------
INSERT INTO `product` VALUES (2, '康乃馨花束', '温馨康乃馨，母亲节首选', 68.00, 21, '/static/images/f9f829b7-3167-4e71-91b4-7f8b51efe988.png', '康乃馨', 1, '2026-01-14 18:05:31', '2026-01-14 23:30:24');
INSERT INTO `product` VALUES (3, '百合花束', '纯洁百合花，婚庆必备', 88.00, 24, '/static/images/a6c599d2-62ac-42f5-bd1b-28980a7510f6.png', '百合', 1, '2026-01-14 18:05:31', '2026-01-14 23:30:24');
INSERT INTO `product` VALUES (4, '向日葵花束', '阳光向日葵，传递正能量', 58.00, 36, '/static/images/f026e20d-3d4b-4238-971a-8920ca653c18.png', '向日葵', 1, '2026-01-14 18:05:31', '2026-01-14 23:29:57');
INSERT INTO `product` VALUES (5, '混合花束', '多种花卉搭配，色彩丰富', 128.00, 20, '/static/images/a00c507a-fd03-40c6-bb6f-e2f32390d710.png', '混合', 1, '2026-01-14 18:05:31', '2026-01-14 23:05:59');
INSERT INTO `product` VALUES (12, '混合花', '美好', 100.00, 95, '/static/images/9512a3dc-dc52-4baf-99a6-51929bd8f1e6.png', '混合', 1, '2026-01-14 23:02:31', '2026-01-14 23:31:03');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int(0) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '真实姓名',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '手机号',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '邮箱',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '地址',
  `role` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user' COMMENT '角色(admin-管理员, user-普通用户)',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'admin', '123456', '管理员', '13800138000', 'admin@flower.com', NULL, 'admin', '2026-01-14 18:05:31', '2026-01-14 18:05:31');
INSERT INTO `user` VALUES (2, 'user1', '123456', '张三', '13800138001', 'user1@flower.com', '北京市朝阳区xxx街道', 'user', '2026-01-14 18:05:31', '2026-01-14 18:05:31');
INSERT INTO `user` VALUES (3, 'user2', '123456', '李四', '13800138002', 'user2@flower.com', '上海市浦东新区xxx路', 'user', '2026-01-14 18:05:31', '2026-01-14 18:05:31');
INSERT INTO `user` VALUES (4, 'user4', '123456', '卢克', '154521551', '11@qq.com', '北京市朝阳大街101号', 'user', '2026-01-14 20:01:42', '2026-01-14 20:01:42');
INSERT INTO `user` VALUES (5, 'user5', '123456', '马云', '481151515', '113@qq.com', '北京市朝阳大街101号', 'user', '2026-01-14 23:28:53', '2026-01-14 23:28:53');

SET FOREIGN_KEY_CHECKS = 1;
