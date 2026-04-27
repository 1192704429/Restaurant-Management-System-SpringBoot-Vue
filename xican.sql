/*
 Navicat Premium Data Transfer

 Source Server         : azhou
 Source Server Type    : MySQL
 Source Server Version : 50717
 Source Host           : localhost:3306
 Source Schema         : xican

 Target Server Type    : MySQL
 Target Server Version : 50717
 File Encoding         : 65001

 Date: 27/01/2025 19:09:26
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admins
-- ----------------------------
DROP TABLE IF EXISTS `admins`;
CREATE TABLE `admins`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名(select)',
  `pass_word` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `head_img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像(img)',
  `nick_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `create_time` datetime(0) NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '管理员' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admins
-- ----------------------------
INSERT INTO `admins` VALUES (1, 'admin', 'admin', 'http://localhost:8092/file/c8b722cc-004c-41b1-866e-56d4547c91ad.jpg', 'admin', '2025-01-20 15:25:39');

-- ----------------------------
-- Table structure for board
-- ----------------------------
DROP TABLE IF EXISTS `board`;
CREATE TABLE `board`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '餐桌编号',
  `board_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '餐桌名称',
  `board_people` int(11) NULL DEFAULT NULL COMMENT '人数',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态[0:维修中,1:空闲,2:占用中,3:已预订]',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `info` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '简介',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '餐桌' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of board
-- ----------------------------
INSERT INTO `board` VALUES (1, 'A1（小桌）', 2, 0, '2025-01-20 17:07:57', '小桌，可容纳2-3人');
INSERT INTO `board` VALUES (2, 'A2（小桌）', 2, 2, '2025-01-20 17:07:57', '小桌，可容纳2-3人');
INSERT INTO `board` VALUES (3, 'A3（小桌）', 2, 2, '2025-01-20 17:07:57', '小桌，可容纳2-3人');
INSERT INTO `board` VALUES (4, 'A4（小桌）', 2, 1, '2025-01-20 17:07:57', '小桌，可容纳2-3人');
INSERT INTO `board` VALUES (5, 'B1（中桌）', 5, 2, '2025-01-20 17:07:57', '中桌，5-6人');
INSERT INTO `board` VALUES (6, 'B2（中桌）', 5, 1, '2025-01-20 17:07:57', '中桌，5-6人');
INSERT INTO `board` VALUES (7, 'B3（中桌）', 5, 3, '2025-01-20 17:07:57', '中桌，5-6人');
INSERT INTO `board` VALUES (8, 'C1（大桌）', 8, 1, '2025-01-20 17:07:57', '大桌，8-12人');
INSERT INTO `board` VALUES (9, 'C2（大桌）', 8, 1, '2025-01-20 17:07:57', '大桌，8-12人');

-- ----------------------------
-- Table structure for dish
-- ----------------------------
DROP TABLE IF EXISTS `dish`;
CREATE TABLE `dish`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜品编号',
  `dish_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜品名称',
  `dish_img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '菜品图片',
  `dish_info` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '菜品简介',
  `taste` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '口味',
  `price` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '价格',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `status` int(11) NULL DEFAULT NULL COMMENT '状态[0:下架,1:上架]',
  `type_id` bigint(20) NULL DEFAULT NULL COMMENT '所属分类',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '菜品' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dish
-- ----------------------------
INSERT INTO `dish` VALUES (1, '鸡肉清汤', 'http://localhost:8092/file/2e215d24-d60b-468c-b551-4b800fc07520.png', '清淡的鸡肉汤，适合开胃。', '清淡', '30', '2025-01-20 17:31:27', 1, 1);
INSERT INTO `dish` VALUES (2, '蔬菜清汤', 'http://localhost:8092/file/0d4beaab-df14-4cef-a2c2-fc42cd7849e4.png', '新鲜蔬菜熬制而成，营养丰富。', '清淡', '25', '2025-01-20 17:31:27', 1, 1);
INSERT INTO `dish` VALUES (3, '牛肉清汤', 'http://localhost:8092/file/749e3400-2fee-4c2e-9d10-406260ea1586.png', '牛肉清汤，一道看似简单却蕴含着丰富滋味的佳肴，以其独特的口味赢得了无数食客的青睐。这碗清汤，色泽清澈透亮，如同琥珀般温润，第一眼便给人带来视觉上的享受。\n\n闻其香，一股浓郁而醇厚的牛肉香气扑鼻而来，那是经过长时间慢炖，牛肉与各种香料、蔬菜相互交融的结果。这种香气并不张扬，却能悄然钻入你的鼻腔，唤醒你沉睡的味蕾，让你瞬间感到食欲大增。\n\n![55.jpg](http://localhost:8092/file/828d295d-8505-4450-8ccf-70e0ab6cb98c.jpg)\n\n品尝一口，汤液入口，首先是那清爽的口感，仿佛山间清泉般流淌在舌尖，随后，牛肉的鲜美与醇厚缓缓散开，那是时间赋予的味道，是慢火细炖的精华所在。牛肉的鲜嫩与汤汁的甘甜相得益彰，既不油腻也不寡淡，恰到好处地平衡了口感与营养。\n\n细细品味，还能感受到一丝丝草本植物的清新与香料的微妙辛香，它们巧妙地融合在汤中，为这碗牛肉清汤增添了几分层次感和深度。每一口都是对味觉的极致诱惑，让人欲罢不能。\n\n![3.png](http://localhost:8092/file/52c7831a-af9e-44bf-b49a-6dd4caaf2004.png)\n\n牛肉清汤，不仅满足了人们对美味的追求，更在无声中传递着温暖与关怀。它不仅仅是一道菜，更是一种家的味道，一种心灵的慰藉。无论是忙碌的工作日还是悠闲的周末时光，一碗热腾腾、香气四溢的牛肉清汤，总能给人带来最纯粹的幸福感受。', '闻其香，一股浓郁而醇厚的牛肉香气扑鼻而来，那是经过长时间慢炖，牛肉与各种香料、蔬菜相互交融的结果。这种香气并不张扬，却能悄然钻入你的鼻腔，唤醒你沉睡的味蕾，让你瞬间感到食欲大增。', '35', '2025-01-20 17:31:27', 1, 1);
INSERT INTO `dish` VALUES (4, '蘑菇奶油汤', 'http://localhost:8092/file/cc7321b9-dd63-4db0-aacc-849549e7b3eb.png', '细腻的蘑菇奶油汤，香气扑鼻。', '香浓', '40', '2025-01-20 17:31:27', 1, 2);
INSERT INTO `dish` VALUES (5, '西式南瓜汤', 'http://localhost:8092/file/cce55d20-fca9-4733-b349-706d5d37b77f.png', '南瓜与奶油的完美结合，口感顺滑。', '甜', '38', '2025-01-20 17:31:27', 1, 2);
INSERT INTO `dish` VALUES (6, '海鲜奶油汤', 'http://localhost:8092/file/8aaa07ac-20d9-4c85-8513-6fd7af4ad259.png', '丰富的海鲜与奶油，味道鲜美。', '鲜美', '50', '2025-01-20 17:31:27', 1, 2);
INSERT INTO `dish` VALUES (7, '番茄蔬菜汤', 'http://localhost:8092/file/f87712a3-419b-49f3-a949-b05cb809c0bd.png', '新鲜番茄与多种蔬菜熬制而成。', '酸甜', '32', '2025-01-20 17:31:27', 1, 3);
INSERT INTO `dish` VALUES (8, '胡萝卜土豆汤', 'http://localhost:8092/file/6e10a873-caf2-4e15-815f-fe1e962e9c3e.png', '胡萝卜与土豆的营养结合。', '清淡', '28', '2025-01-20 17:31:27', 1, 3);
INSERT INTO `dish` VALUES (9, '菠菜豆腐汤', 'http://localhost:8092/file/e9c26ee0-c863-4ea5-8f8a-ab31bc29ed0a.png', '菠菜与豆腐，清爽可口。', '清淡', '30', '2025-01-20 17:31:27', 1, 3);
INSERT INTO `dish` VALUES (10, '西瓜冷汤', 'http://localhost:8092/file/5893d674-9e0f-4d2c-b891-17739ba797a5.png', '清凉的西瓜冷汤，适合夏天。', '甜', '20', '2025-01-20 17:31:27', 1, 4);
INSERT INTO `dish` VALUES (11, '黄瓜冷汤', 'http://localhost:8092/file/d1032d2f-ca61-40f0-9886-ad82ac9ec18c.png', '清爽的黄瓜冷汤，消暑佳品。', '清淡', '22', '2025-01-20 17:31:27', 1, 4);
INSERT INTO `dish` VALUES (12, '红椒冷汤', 'http://localhost:8092/file/df6ac439-8df8-4d64-963d-105f0f05e677.png', '浓郁的红椒冷汤，味道独特。', '浓郁', '25', '2025-01-20 17:31:27', 1, 4);
INSERT INTO `dish` VALUES (13, '香烤大虾', 'http://localhost:8092/file/8807cdf8-a32c-4ebd-a6a0-e9dcfbfd7c13.png', '新鲜大虾，香烤至金黄。', '鲜香', '60', '2025-01-20 17:31:27', 1, 5);
INSERT INTO `dish` VALUES (14, '清蒸石斑鱼', 'http://localhost:8092/file/8f0be5b8-f060-43ef-9edd-a4269217430a.png', '清蒸石斑鱼，保留海鲜的原汁原味。', '鲜美', '70', '2025-01-20 17:31:27', 1, 5);
INSERT INTO `dish` VALUES (15, '海鲜拼盘', 'http://localhost:8092/file/9ecc82a2-2087-4e05-96eb-1302d0aeeff4.png', '多种海鲜组合，丰富的口感。', '鲜美', '80', '2025-01-20 17:31:27', 1, 5);
INSERT INTO `dish` VALUES (16, '黑椒牛排', 'http://localhost:8092/file/ff970db4-5b68-48ed-90ee-df7854e9768e.png', '嫩滑的牛排，黑椒调味。', '香辣', '120', '2025-01-20 17:31:27', 1, 6);
INSERT INTO `dish` VALUES (17, '红烧肉', 'http://localhost:8092/file/ca07379c-730a-4eac-b691-8ed8eddccef6.png', '经典红烧肉，肥而不腻。', '甜咸', '50', '2025-01-20 17:31:27', 1, 6);
INSERT INTO `dish` VALUES (18, '宫保鸡丁', 'http://localhost:8092/file/cf1f82d6-3e32-499c-aff4-63050e6500e1.png', '经典川菜，麻辣可口。', '麻辣', '45', '2025-01-20 17:31:27', 1, 6);
INSERT INTO `dish` VALUES (19, '奶酪拼盘', 'http://localhost:8092/file/262c2926-1217-4a20-bc96-7196f0ba35cc.png', '多种奶酪组合，风味独特。', '浓郁', '55', '2025-01-20 17:31:27', 1, 7);
INSERT INTO `dish` VALUES (20, '法式软饼', 'http://localhost:8092/file/57e7febc-c3bd-42b9-95f8-cf2543a3a8fd.jpg', '外焦里嫩的法式软饼。', '香甜', '20', '2025-01-20 17:31:27', 1, 7);
INSERT INTO `dish` VALUES (21, '巧克力慕斯', 'http://localhost:8092/file/3084b203-4643-41d0-b8d4-7a619def766a.png', '浓郁巧克力味道，滑腻可口。', '甜', '35', '2025-01-20 17:31:27', 1, 7);
INSERT INTO `dish` VALUES (22, '坚果混合', 'http://localhost:8092/file/2b98c731-8175-4600-8eb8-c7079237e5ce.png', '多种坚果组合，健康美味。', '香脆', '25', '2025-01-20 17:31:27', 1, 8);
INSERT INTO `dish` VALUES (23, '干果拼盘', 'http://localhost:8092/file/2f0a01b4-f226-44cc-9dd4-225761faedb9.png', '多种干果，滋味丰富。', '甜', '30', '2025-01-20 17:31:27', 1, 8);
INSERT INTO `dish` VALUES (24, '薯片', 'http://localhost:8092/file/49d0960c-d567-4ecb-9002-dc6b4e7ef6e8.png', '香脆薯片，休闲必备。', '咸', '15', '2025-01-20 17:31:27', 1, 8);
INSERT INTO `dish` VALUES (25, '果汁布丁', 'http://localhost:8092/file/41a3986a-2871-4af2-9f77-cdf6a68096de.png', '新鲜果汁做成的布丁。', '甜', '20', '2025-01-20 17:31:27', 1, 9);
INSERT INTO `dish` VALUES (26, '香草冰激凌', 'http://localhost:8092/file/54dac6eb-3e8f-46be-b966-26489fab64a9.png', '经典香草口味冰激凌。', '甜', '25', '2025-01-20 17:31:27', 1, 9);
INSERT INTO `dish` VALUES (27, '巧克力熔岩蛋糕', 'http://localhost:8092/file/796d89e1-9f23-43f9-801f-bd24847a9f52.png', '内有流心的巧克力蛋糕。', '甜', '40', '2025-01-20 17:31:27', 1, 9);
INSERT INTO `dish` VALUES (28, '美式咖啡', 'http://localhost:8092/file/5644a187-50e1-4080-b246-1689e56c1eb4.png', '纯正的美式咖啡，提神醒脑。', '苦', '30', '2025-01-20 17:31:27', 1, 10);
INSERT INTO `dish` VALUES (29, '拿铁', 'http://localhost:8092/file/9261b69a-a550-4047-8d3e-59788a2e1df7.png', '浓郁的咖啡与奶泡，口感丰富。', '奶香', '35', '2025-01-20 17:31:27', 1, 10);
INSERT INTO `dish` VALUES (30, '摩卡', 'http://localhost:8092/file/45441970-61a7-481a-8da3-1baccd457712.png', '巧克力与咖啡的完美结合。', '甜', '40', '2025-01-20 17:31:27', 1, 10);
INSERT INTO `dish` VALUES (31, '橙汁', 'http://localhost:8092/file/806e4837-0b73-45aa-bde0-d9fb87077e27.png', '新鲜橙子榨制而成，清爽可口。', '酸甜', '20', '2025-01-20 17:31:27', 1, 11);
INSERT INTO `dish` VALUES (32, '苹果汁', 'http://localhost:8092/file/31efd6ec-3cc3-44fe-8c39-c489e63f2a1f.png', '新鲜苹果压榨，营养丰富。', '甜', '18', '2025-01-20 17:31:27', 1, 11);
INSERT INTO `dish` VALUES (33, '混合果汁', 'http://localhost:8092/file/dbc2732f-d8da-4f30-b95c-db39df4dee75.png', '多种水果混合，色香味俱佳。', '甜', '25', '2025-01-20 17:31:27', 1, 11);
INSERT INTO `dish` VALUES (34, '绿茶', 'http://localhost:8092/file/07ae83df-ad27-4b9f-a69e-58ab91385f06.png', '清新的绿茶，回味无穷。', '清香', '15', '2025-01-20 17:31:27', 1, 12);
INSERT INTO `dish` VALUES (35, '红茶', 'http://localhost:8092/file/0ae4a696-b396-4241-a2b0-bf4818048c71.png', '浓郁的红茶，适合搭配甜点。', '醇厚', '20', '2025-01-20 17:31:27', 0, 12);
INSERT INTO `dish` VALUES (36, '花茶', 'http://localhost:8092/file/fefae80f-627d-47a2-864a-9663bd234d97.png', '多种花草混合，香气怡人。', '清香', '25', '2025-01-20 17:31:27', 0, 12);

-- ----------------------------
-- Table structure for dish_type
-- ----------------------------
DROP TABLE IF EXISTS `dish_type`;
CREATE TABLE `dish_type`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '分类编号',
  `type_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '分类名称',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '菜品分类' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of dish_type
-- ----------------------------
INSERT INTO `dish_type` VALUES (1, '头盘及沙拉类', '2025-01-20 16:25:58');
INSERT INTO `dish_type` VALUES (2, '清汤', '2025-01-20 16:26:09');
INSERT INTO `dish_type` VALUES (3, '奶油汤', '2025-01-20 16:26:16');
INSERT INTO `dish_type` VALUES (4, '蔬菜汤', '2025-01-20 16:26:21');
INSERT INTO `dish_type` VALUES (5, '冷汤', '2025-01-20 16:26:26');
INSERT INTO `dish_type` VALUES (6, '海鲜', '2025-01-20 16:26:39');
INSERT INTO `dish_type` VALUES (7, '肉类菜肴', '2025-01-20 16:26:53');
INSERT INTO `dish_type` VALUES (8, '软点', '2025-01-20 16:27:11');
INSERT INTO `dish_type` VALUES (9, '干点', '2025-01-20 16:27:18');
INSERT INTO `dish_type` VALUES (10, '湿点', '2025-01-20 16:27:23');
INSERT INTO `dish_type` VALUES (11, '咖啡', '2025-01-20 16:27:28');
INSERT INTO `dish_type` VALUES (12, '果汁', '2025-01-20 16:27:34');
INSERT INTO `dish_type` VALUES (13, '茶', '2025-01-20 16:27:39');

-- ----------------------------
-- Table structure for driver
-- ----------------------------
DROP TABLE IF EXISTS `driver`;
CREATE TABLE `driver`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '外卖员编号',
  `driver_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '外卖员名称',
  `driver_sex` int(11) NULL DEFAULT NULL COMMENT '外卖员性别[0:男,1:女]',
  `driver_age` int(11) NULL DEFAULT NULL COMMENT '外卖员年龄',
  `driver_tel` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `driver_account` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '登录账号',
  `driver_password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '登录密码',
  `driver_img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '外卖员管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of driver
-- ----------------------------
INSERT INTO `driver` VALUES (1, '张三', 0, 18, '18596526323', 'wm1', 'wm1', 'http://localhost:8092/file/a7ca29d2-e573-413d-8bd6-d97bbdc9c464.png', '2025-01-20 17:05:42');
INSERT INTO `driver` VALUES (2, '李四', 0, 34, '18596526324', 'wm2', 'wm2', 'http://localhost:8092/file/7dc40b9f-a9a3-4048-9786-4187c9571243.png', '2025-01-20 17:06:06');
INSERT INTO `driver` VALUES (3, '王五', 1, 25, '18596526325', 'wm3', 'wm3', 'http://localhost:8092/file/b422e4c0-15b7-438c-8a5d-98b16c5cc904.png', '2025-01-20 17:06:29');

-- ----------------------------
-- Table structure for food_comment
-- ----------------------------
DROP TABLE IF EXISTS `food_comment`;
CREATE TABLE `food_comment`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `comment_info` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '评价内容',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户ID',
  `foods_id` bigint(20) NULL DEFAULT NULL COMMENT '美食ID',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `to_user_id` bigint(20) NULL DEFAULT NULL COMMENT '回复人编号',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父级评论编号',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '美食评价表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of food_comment
-- ----------------------------
INSERT INTO `food_comment` VALUES (14, '哈哈哈', 15, 36, '2025-01-24 14:43:50', NULL, 0);
INSERT INTO `food_comment` VALUES (15, '这个好吃', 15, 36, '2025-01-24 14:43:59', NULL, 0);
INSERT INTO `food_comment` VALUES (16, '真的吗', 16, 36, '2025-01-24 14:45:04', 15, 15);

-- ----------------------------
-- Table structure for order_detail
-- ----------------------------
DROP TABLE IF EXISTS `order_detail`;
CREATE TABLE `order_detail`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '订单详情',
  `order_id` bigint(20) NULL DEFAULT NULL COMMENT '订单编号',
  `dish_id` bigint(20) NULL DEFAULT NULL COMMENT '菜品编号',
  `dish_price` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '单价',
  `num` int(11) NULL DEFAULT NULL COMMENT '数量',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单详情' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of order_detail
-- ----------------------------
INSERT INTO `order_detail` VALUES (1, 3, 36, '25', 2, '2025-01-24 11:33:19');
INSERT INTO `order_detail` VALUES (2, 3, 32, '18', 3, '2025-01-24 11:33:19');
INSERT INTO `order_detail` VALUES (3, 4, 35, '20', 2, '2025-01-24 11:34:54');
INSERT INTO `order_detail` VALUES (4, 5, 34, '15', 1, '2025-01-24 12:42:21');
INSERT INTO `order_detail` VALUES (5, 6, 30, '40', 1, '2025-01-24 12:44:52');
INSERT INTO `order_detail` VALUES (6, 6, 35, '20', 1, '2025-01-24 12:44:52');
INSERT INTO `order_detail` VALUES (7, 7, 34, '15', 1, '2025-01-24 12:50:01');
INSERT INTO `order_detail` VALUES (8, 8, 30, '40', 1, '2025-01-24 12:51:32');
INSERT INTO `order_detail` VALUES (9, 9, 36, '25', 1, '2025-01-24 14:57:12');
INSERT INTO `order_detail` VALUES (10, 10, 36, '25', 1, '2025-01-24 14:57:52');
INSERT INTO `order_detail` VALUES (11, 11, 34, '15', 1, '2025-01-24 14:59:01');
INSERT INTO `order_detail` VALUES (12, 12, 34, '15', 1, '2025-01-24 14:59:39');
INSERT INTO `order_detail` VALUES (13, 13, 35, '20', 1, '2025-01-24 15:00:03');
INSERT INTO `order_detail` VALUES (14, 14, 33, '25', 1, '2025-01-24 15:14:57');
INSERT INTO `order_detail` VALUES (15, 15, 34, '15', 1, '2025-01-24 15:18:09');
INSERT INTO `order_detail` VALUES (16, 16, 34, '15', 1, '2025-01-26 10:23:23');

-- ----------------------------
-- Table structure for orders
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '系统编号',
  `order_no` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户ID',
  `total_price` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '总价',
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收货地址',
  `phone` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `order_type` int(11) NULL DEFAULT NULL COMMENT '订单类型[0:堂食订单,1:外卖订单]',
  `drive_id` bigint(20) NULL DEFAULT NULL COMMENT '外卖员编号',
  `order_status` int(11) NULL DEFAULT NULL COMMENT '订单状态[0:已下单,1:待上菜,2:已上菜,3:准备完成,4:待配送,5:配送中,6:已完成,7:已取消]',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `board_id` bigint(20) NULL DEFAULT NULL COMMENT '餐桌ID',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户评论',
  `reply` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商家回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '订单管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of orders
-- ----------------------------
INSERT INTO `orders` VALUES (3, '1737689598', 15, '104', '湖南省长沙市岳麓区梅溪湖1栋203', '17585966352', 1, 2, 4, '2025-01-22 11:33:18', '不要辣', NULL, NULL, NULL);
INSERT INTO `orders` VALUES (4, '1737689694', 15, '40', NULL, NULL, 0, NULL, 6, '2025-01-22 11:34:54', NULL, 4, '666', NULL);
INSERT INTO `orders` VALUES (5, '1737693740', 15, '15', NULL, NULL, 0, NULL, 6, '2025-01-23 12:42:21', NULL, 5, '哈哈哈 这个属实一般', NULL);
INSERT INTO `orders` VALUES (6, '1737693892', 15, '60', NULL, NULL, 0, NULL, 6, '2025-01-23 12:44:52', NULL, 3, '444', NULL);
INSERT INTO `orders` VALUES (7, '1737694200', 15, '15', NULL, NULL, 0, NULL, 6, '2025-01-24 12:50:01', NULL, 3, NULL, NULL);
INSERT INTO `orders` VALUES (8, '1737694292', 15, '40', NULL, NULL, 0, NULL, 6, '2025-01-24 12:51:32', NULL, 2, NULL, NULL);
INSERT INTO `orders` VALUES (9, '1737701832', 15, '25', NULL, NULL, 0, NULL, -1, '2025-01-24 14:57:12', NULL, 5, NULL, NULL);
INSERT INTO `orders` VALUES (10, '1737701872', 15, '25', NULL, NULL, 0, NULL, -1, '2025-01-24 14:57:52', NULL, 3, NULL, NULL);
INSERT INTO `orders` VALUES (11, '1737701940', 15, '15', NULL, NULL, 0, NULL, -1, '2025-01-24 14:59:01', NULL, 3, NULL, NULL);
INSERT INTO `orders` VALUES (12, '1737701978', 15, '15', NULL, NULL, 0, NULL, -1, '2025-01-24 14:59:38', NULL, 3, NULL, NULL);
INSERT INTO `orders` VALUES (13, '1737702002', 15, '20', NULL, NULL, 0, NULL, -1, '2025-01-24 15:00:03', NULL, 2, NULL, NULL);
INSERT INTO `orders` VALUES (14, '1737702896', 15, '25', NULL, NULL, 0, NULL, 0, '2025-01-24 15:14:57', NULL, 1, NULL, NULL);
INSERT INTO `orders` VALUES (15, '1737703089', 15, '15', '撒的发生', 'ffff ', 1, 1, 4, '2025-01-24 15:18:09', NULL, NULL, NULL, NULL);
INSERT INTO `orders` VALUES (16, '1737858203', 15, '15', NULL, NULL, 0, NULL, -1, '2025-01-26 10:23:23', NULL, 3, NULL, NULL);

-- ----------------------------
-- Table structure for reservation
-- ----------------------------
DROP TABLE IF EXISTS `reservation`;
CREATE TABLE `reservation`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '预约编号',
  `user_id` bigint(20) NULL DEFAULT NULL COMMENT '用户编号',
  `sub_time` datetime(0) NULL DEFAULT NULL COMMENT '预约时间',
  `board_id` bigint(20) NULL DEFAULT NULL COMMENT '餐桌编号',
  `status` int(11) NULL DEFAULT NULL COMMENT '预约状态[0:预约中,1:已完成,2:已取消]',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '预约管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of reservation
-- ----------------------------
INSERT INTO `reservation` VALUES (2, 15, '2025-01-24 16:14:58', 4, 1, '2025-01-24 16:14:59');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `pass_word` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `nick_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '昵称',
  `tel` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `head_img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES (15, 'azhou', 'azhou', 'azhouya', '15616181754', 'https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2022-05-09/f2623747-22cd-4faa-8c37-bf53f88fe34d_2.png', '2025-01-21 14:48:09');
INSERT INTO `users` VALUES (16, 'aneng', 'aneng', '客户-aneng', NULL, 'https://code-graden-server-dev.oss-cn-beijing.aliyuncs.com/2022-05-09/f2623747-22cd-4faa-8c37-bf53f88fe34d_2.png', '2025-01-24 14:44:13');

-- ----------------------------
-- Table structure for waiter
-- ----------------------------
DROP TABLE IF EXISTS `waiter`;
CREATE TABLE `waiter`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '服务员编号',
  `waiter_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '服务员名称',
  `waiter_sex` int(11) NULL DEFAULT NULL COMMENT '服务员性别[0:男,1:女]',
  `waiter_age` int(11) NULL DEFAULT NULL COMMENT '服务员年龄',
  `waiter_tel` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '手机号',
  `waiter_account` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '登录账号',
  `waiter_password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '登录密码',
  `waiter_img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '服务员管理' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of waiter
-- ----------------------------
INSERT INTO `waiter` VALUES (1, '小黄', 1, 28, '15618526395', 'fw1', 'fw1', 'http://localhost:8092/file/182d0654-0513-4455-a8a8-98c7124a1f3d.jpg', '2025-01-20 16:34:14');
INSERT INTO `waiter` VALUES (2, '小能', 0, 32, '17585635285', 'fw2', 'fw2', 'http://localhost:8092/file/3b11d471-a110-4413-adc1-7c23c1cedf98.jpg', '2025-01-20 16:37:49');
INSERT INTO `waiter` VALUES (3, '小周', 0, 28, '13125633333', 'fw3', 'fw3', 'http://localhost:8092/file/5c68d502-b562-489d-910b-d323d30da1a0.jpg', '2025-01-20 16:38:14');
INSERT INTO `waiter` VALUES (4, '小莫', 1, 33, '15685967452', 'fw4', 'fw4', 'http://localhost:8092/file/1bafd940-1c8d-437b-bab0-c6eeabbd5900.jpg', '2025-01-20 16:58:18');

SET FOREIGN_KEY_CHECKS = 1;
