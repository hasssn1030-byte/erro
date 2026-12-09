/*
 Navicat Premium Data Transfer

 Source Server         : HC姐姐
 Source Server Type    : MySQL
 Source Server Version : 50744
 Source Host           : 202.61.84.218:3306
 Source Schema         : hc

 Target Server Type    : MySQL
 Target Server Version : 50744
 File Encoding         : 65001

 Date: 29/06/2025 17:05:13
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `avatar` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `enable` int(11) NULL DEFAULT NULL,
  `last_login_ip` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `last_login_time` datetime(0) NULL DEFAULT NULL,
  `mobile_phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `qq` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `real_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `role_id` bigint(20) NOT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `department_id` bigint(20) NULL DEFAULT NULL,
  `permission` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `token` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `google_key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `remark` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_date` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `UK_gfn44sntic2k93auag97juyij`(`username`) USING BTREE,
  INDEX `FKibjnyhe6m46qfkc6vgbir1ucq`(`department_id`) USING BTREE,
  CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, '', 'admin', 0, NULL, '2024-10-10 22:07:10', '18888888888', 'E10ADC3949BA59ABBE56E057F20F883E', '000000', 'Admin', 1, 0, 'admin', 1, NULL, 'U4YyU6K2ZxyCqm6qxejvvKusD3h9fMPP', '', '拥有最高权限', '2023-01-01 03:04:47');

-- ----------------------------
-- Table structure for admin_access_log
-- ----------------------------
DROP TABLE IF EXISTS `admin_access_log`;
CREATE TABLE `admin_access_log`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `access_ip` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `access_method` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `access_time` datetime(0) NULL DEFAULT NULL,
  `admin_id` bigint(20) NULL DEFAULT NULL,
  `module` int(11) NULL DEFAULT NULL,
  `operation` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uri` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `account` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9676 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_access_log
-- ----------------------------
INSERT INTO `admin_access_log` VALUES (9286, '103.147.45.129', 'POST', '2025-04-18 12:09:57', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9287, '103.147.45.129', 'GET', '2025-04-18 12:19:10', NULL, NULL, '', '/trader/getOrderList', NULL);
INSERT INTO `admin_access_log` VALUES (9288, '103.147.45.129', 'GET', '2025-04-18 12:19:12', NULL, NULL, '', '/copyTrader/page', NULL);
INSERT INTO `admin_access_log` VALUES (9289, '103.147.45.129', 'GET', '2025-04-18 12:19:14', NULL, NULL, '', '/copyTrader/page', NULL);
INSERT INTO `admin_access_log` VALUES (9290, '103.147.45.129', 'GET', '2025-04-18 12:19:16', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9291, '103.147.45.129', 'POST', '2025-04-18 12:19:17', NULL, NULL, '', '/c2c/advertisementList', NULL);
INSERT INTO `admin_access_log` VALUES (9292, '103.147.45.129', 'POST', '2025-04-18 12:19:23', NULL, NULL, '', '/c2c/userOrderPage', NULL);
INSERT INTO `admin_access_log` VALUES (9293, '103.147.45.129', 'GET', '2025-04-18 12:19:25', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9294, '103.147.45.129', 'POST', '2025-04-18 12:19:28', NULL, NULL, '', '/forex/page', NULL);
INSERT INTO `admin_access_log` VALUES (9295, '103.147.45.129', 'POST', '2025-04-18 12:19:29', NULL, NULL, '', '/position/page', NULL);
INSERT INTO `admin_access_log` VALUES (9296, '103.147.45.129', 'POST', '2025-04-18 12:19:37', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9297, '103.147.45.129', 'POST', '2025-04-18 12:20:22', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9298, '103.147.45.129', 'POST', '2025-04-18 12:20:25', NULL, NULL, '', '/spot/getOrderPage', NULL);
INSERT INTO `admin_access_log` VALUES (9299, '103.147.45.129', 'POST', '2025-04-18 12:20:28', NULL, NULL, '', '/swap-coin/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9300, '103.147.45.129', 'POST', '2025-04-18 12:20:30', NULL, NULL, '', '/swapOrder/symbol-thumb-v2', NULL);
INSERT INTO `admin_access_log` VALUES (9301, '103.147.45.129', 'POST', '2025-04-18 12:20:31', NULL, NULL, '', '/swapOrder/getPositionListV2', NULL);
INSERT INTO `admin_access_log` VALUES (9302, '103.147.45.129', 'POST', '2025-04-18 12:20:32', NULL, NULL, '', '/microseconds/page', NULL);
INSERT INTO `admin_access_log` VALUES (9303, '103.147.45.129', 'POST', '2025-04-18 12:20:33', NULL, NULL, '', '/system/secondorder/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9304, '103.147.45.129', 'POST', '2025-04-18 12:20:36', NULL, NULL, '', '/dAdminLockMiningOrderV2/page', NULL);
INSERT INTO `admin_access_log` VALUES (9305, '103.147.45.129', 'POST', '2025-04-18 12:20:37', NULL, NULL, '', '/dAdminMiningProductV2/page', NULL);
INSERT INTO `admin_access_log` VALUES (9306, '103.147.45.129', 'POST', '2025-04-18 12:20:40', NULL, NULL, '', '/cms/system-advertise/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9307, '103.147.45.129', 'POST', '2025-04-18 12:20:42', NULL, NULL, '', '/system/announcement/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9308, '103.147.45.129', 'POST', '2025-04-18 12:20:45', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9309, '103.147.45.129', 'POST', '2025-04-18 12:20:46', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9310, '103.147.45.129', 'POST', '2025-04-18 12:20:47', NULL, NULL, '', '/memberWalletLog/page', NULL);
INSERT INTO `admin_access_log` VALUES (9311, '103.147.45.129', 'POST', '2025-04-18 12:20:49', NULL, NULL, '', '/finance/withdraw-record/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9312, '103.147.45.129', 'POST', '2025-04-18 12:20:51', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9313, '103.147.45.129', 'POST', '2025-04-18 12:20:54', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9314, '103.147.45.129', 'POST', '2025-04-18 12:20:56', NULL, NULL, '', '/finance/withdraw-record/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9315, '103.147.45.129', 'POST', '2025-04-18 12:20:57', NULL, NULL, '', '/finance/withdraw-record/withdrawSetPage', NULL);
INSERT INTO `admin_access_log` VALUES (9316, '103.147.45.126', 'POST', '2025-04-18 13:05:55', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9317, '103.147.45.126', 'POST', '2025-04-18 13:05:57', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9318, '103.147.45.126', 'POST', '2025-04-18 13:06:07', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9319, '103.147.45.126', 'POST', '2025-04-18 13:06:11', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9320, '103.147.45.126', 'POST', '2025-04-18 13:06:15', NULL, NULL, '', '/spot/getOrderPage', NULL);
INSERT INTO `admin_access_log` VALUES (9321, '103.147.45.126', 'POST', '2025-04-18 13:06:23', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9322, '103.147.45.126', 'POST', '2025-04-18 13:06:51', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9323, '103.147.45.126', 'POST', '2025-04-18 13:08:02', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9324, '103.147.45.127', 'POST', '2025-04-18 13:09:25', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9325, '103.147.45.127', 'POST', '2025-04-18 13:10:54', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9326, '103.147.45.129', 'POST', '2025-04-18 13:12:34', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9327, '103.147.45.130', 'POST', '2025-04-18 13:15:46', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9328, '103.147.45.130', 'POST', '2025-04-18 13:17:02', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9329, '103.147.45.130', 'POST', '2025-04-18 13:18:14', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9330, '103.147.45.128', 'POST', '2025-04-18 13:19:25', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9331, '103.147.45.129', 'POST', '2025-04-18 13:21:20', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9332, '103.147.45.129', 'POST', '2025-04-18 13:21:34', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9333, '103.147.45.129', 'POST', '2025-04-18 13:21:36', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9334, '103.147.45.129', 'POST', '2025-04-18 13:31:10', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9335, '103.147.45.128', 'POST', '2025-04-18 13:32:31', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9336, '103.147.45.129', 'POST', '2025-04-18 13:33:45', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9337, '103.147.45.129', 'POST', '2025-04-18 13:34:52', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9338, '103.147.45.130', 'POST', '2025-04-18 13:50:55', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9339, '103.147.45.127', 'POST', '2025-04-18 13:52:13', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9340, '101.44.82.95', 'POST', '2025-04-18 14:03:07', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9341, '101.44.82.95', 'POST', '2025-04-18 14:03:38', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9342, '101.44.82.95', 'POST', '2025-04-18 14:04:59', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9343, '101.44.82.95', 'POST', '2025-04-18 14:07:40', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9344, '101.44.82.95', 'POST', '2025-04-18 14:09:03', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9345, '101.44.82.95', 'POST', '2025-04-18 14:10:25', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9346, '101.44.82.95', 'POST', '2025-04-18 14:11:46', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9347, '101.44.82.95', 'POST', '2025-04-18 14:13:22', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9348, '101.44.82.95', 'POST', '2025-04-18 14:14:33', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9349, '101.44.82.95', 'POST', '2025-04-18 14:15:36', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9350, '101.44.82.95', 'POST', '2025-04-18 14:17:03', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9351, '101.44.82.95', 'POST', '2025-04-18 14:18:38', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9352, '101.44.82.95', 'POST', '2025-04-18 14:20:09', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9353, '101.44.82.95', 'POST', '2025-04-18 14:21:13', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9354, '101.44.82.95', 'POST', '2025-04-18 14:22:21', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9355, '101.44.82.95', 'POST', '2025-04-18 14:23:31', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9356, '101.44.82.95', 'POST', '2025-04-18 14:24:57', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9357, '101.44.82.95', 'POST', '2025-04-18 14:26:00', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9358, '101.44.82.95', 'POST', '2025-04-18 14:27:04', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9359, '101.44.82.95', 'POST', '2025-04-18 14:31:12', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9360, '101.44.82.95', 'POST', '2025-04-18 14:34:13', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9361, '101.44.82.95', 'POST', '2025-04-18 14:35:50', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9362, '101.44.82.95', 'POST', '2025-04-18 14:36:55', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9363, '101.44.82.95', 'POST', '2025-04-18 14:38:02', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9364, '101.44.82.95', 'POST', '2025-04-18 14:41:58', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9365, '101.44.82.95', 'POST', '2025-04-18 14:43:46', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9366, '101.44.82.95', 'POST', '2025-04-18 14:44:55', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9367, '101.44.82.95', 'POST', '2025-04-18 14:46:07', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9368, '101.44.82.95', 'POST', '2025-04-18 14:47:18', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9369, '101.44.82.95', 'POST', '2025-04-18 14:48:23', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9370, '101.44.82.95', 'POST', '2025-04-18 14:50:01', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9371, '101.44.82.95', 'POST', '2025-04-18 14:51:19', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9372, '101.44.82.95', 'POST', '2025-04-18 14:52:25', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9373, '101.44.82.95', 'POST', '2025-04-18 14:53:47', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9374, '103.97.2.172', 'POST', '2025-04-18 17:57:17', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9375, '103.147.45.178', 'GET', '2025-04-19 21:34:24', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9376, '103.147.45.179', 'GET', '2025-04-20 09:11:09', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9377, '103.147.45.179', 'GET', '2025-04-20 09:12:05', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9378, '103.147.45.179', 'GET', '2025-04-20 09:12:25', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9379, '165.154.21.118', 'POST', '2025-04-20 09:26:06', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9380, '165.154.21.118', 'POST', '2025-04-20 09:26:08', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9381, '165.154.21.118', 'POST', '2025-04-20 09:26:13', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9382, '165.154.21.118', 'POST', '2025-04-20 09:26:13', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9383, '165.154.21.118', 'POST', '2025-04-20 09:26:15', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9384, '165.154.21.118', 'POST', '2025-04-20 09:26:19', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9385, '165.154.21.118', 'POST', '2025-04-20 09:26:25', NULL, NULL, '', '/member/member-application/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9386, '165.154.21.118', 'POST', '2025-04-20 09:26:35', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9387, '165.154.21.170', 'POST', '2025-04-20 09:28:38', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9388, '165.154.21.170', 'POST', '2025-04-20 09:28:58', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9389, '165.154.21.191', 'GET', '2025-04-20 16:51:59', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9390, '165.154.21.191', 'POST', '2025-04-20 16:52:11', NULL, NULL, '', '/c2c/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9391, '165.154.21.191', 'GET', '2025-04-20 16:52:11', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9392, '165.154.21.191', 'GET', '2025-04-20 16:52:14', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9393, '101.44.81.150', 'GET', '2025-04-20 19:20:00', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9394, '103.147.45.187', 'GET', '2025-04-22 02:50:31', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9395, '103.97.2.37', 'POST', '2025-04-22 04:19:51', NULL, NULL, '', '/microseconds/page', NULL);
INSERT INTO `admin_access_log` VALUES (9396, '103.97.2.37', 'POST', '2025-04-22 04:19:56', NULL, NULL, '', '/microseconds/page', NULL);
INSERT INTO `admin_access_log` VALUES (9397, '103.97.2.37', 'POST', '2025-04-22 04:20:16', NULL, NULL, '', '/microseconds/saveMicroSeconds', NULL);
INSERT INTO `admin_access_log` VALUES (9398, '103.97.2.37', 'POST', '2025-04-22 04:20:17', NULL, NULL, '', '/microseconds/page', NULL);
INSERT INTO `admin_access_log` VALUES (9399, '103.43.162.153', 'POST', '2025-04-22 19:51:53', NULL, NULL, '', '/microseconds/page', NULL);
INSERT INTO `admin_access_log` VALUES (9400, '163.125.248.139', 'POST', '2025-04-22 22:13:40', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9401, '163.125.248.139', 'POST', '2025-04-22 22:13:44', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9402, '163.125.248.139', 'POST', '2025-04-22 22:14:04', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9403, '163.125.248.139', 'POST', '2025-04-22 22:14:05', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9404, '163.125.248.139', 'POST', '2025-04-22 22:14:41', NULL, NULL, '', '/swapOrder/symbol-thumb-v2', NULL);
INSERT INTO `admin_access_log` VALUES (9405, '163.125.248.139', 'POST', '2025-04-22 22:14:42', NULL, NULL, '', '/swapOrder/getPositionListV2', NULL);
INSERT INTO `admin_access_log` VALUES (9406, '163.125.248.139', 'POST', '2025-04-22 22:14:44', NULL, NULL, '', '/spot/getOrderPage', NULL);
INSERT INTO `admin_access_log` VALUES (9407, '163.125.248.139', 'POST', '2025-04-22 22:14:45', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9408, '163.125.248.139', 'GET', '2025-04-22 22:14:51', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9409, '163.125.248.139', 'POST', '2025-04-22 22:15:40', NULL, NULL, '', '/swap-coin/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9410, '163.125.248.139', 'POST', '2025-04-22 22:15:46', NULL, NULL, '', '/member/member-application/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9411, '163.125.248.139', 'POST', '2025-04-22 22:15:48', NULL, NULL, '', '/message/page', NULL);
INSERT INTO `admin_access_log` VALUES (9412, '165.154.21.191', 'POST', '2025-04-22 23:16:22', NULL, NULL, '', '/cms/system-advertise/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9413, '165.154.21.191', 'POST', '2025-04-22 23:16:26', NULL, NULL, '', '/system/announcement/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9414, '103.147.45.189', 'POST', '2025-04-23 11:17:44', NULL, NULL, '', '/cms/system-advertise/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9415, '103.43.162.228', 'POST', '2025-04-23 18:08:48', NULL, NULL, '', '/cms/system-advertise/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9416, '103.147.45.102', 'POST', '2025-04-23 18:55:35', NULL, NULL, '', '/cms/system-advertise/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9417, '223.160.200.37', 'POST', '2025-04-25 23:59:10', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9418, '223.160.200.37', 'POST', '2025-04-25 23:59:27', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9419, '223.160.200.37', 'POST', '2025-04-25 23:59:30', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9420, '223.160.200.37', 'POST', '2025-04-25 23:59:56', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9421, '223.160.200.37', 'POST', '2025-04-26 00:00:04', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9422, '223.160.200.37', 'POST', '2025-04-26 00:00:05', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9423, '223.160.200.37', 'POST', '2025-04-26 00:00:58', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9424, '223.160.200.37', 'POST', '2025-04-26 00:01:04', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9425, '223.160.200.37', 'POST', '2025-04-26 00:01:04', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9426, '223.160.200.37', 'GET', '2025-04-26 00:04:26', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9427, '223.160.200.37', 'GET', '2025-04-26 00:05:45', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9428, '223.160.200.37', 'POST', '2025-04-26 00:06:07', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9429, '103.14.33.53', 'GET', '2025-05-03 19:00:43', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9430, '103.14.33.53', 'POST', '2025-05-03 19:00:55', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9431, '103.14.33.53', 'POST', '2025-05-03 19:00:59', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9432, '103.14.33.53', 'POST', '2025-05-03 19:01:02', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9433, '103.14.33.53', 'POST', '2025-05-03 19:01:11', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9434, '103.14.33.53', 'POST', '2025-05-03 19:01:24', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9435, '103.14.33.53', 'POST', '2025-05-03 19:01:25', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9436, '223.73.143.148', 'GET', '2025-05-05 14:31:51', NULL, NULL, '', '/systemConfig/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9437, '223.73.143.148', 'POST', '2025-05-05 14:32:00', NULL, NULL, '', '/page', NULL);
INSERT INTO `admin_access_log` VALUES (9438, '150.136.144.204', 'POST', '2025-05-06 16:41:13', NULL, NULL, '', '/common/upload/local/image', NULL);
INSERT INTO `admin_access_log` VALUES (9439, '150.136.144.204', 'POST', '2025-05-06 16:41:30', NULL, NULL, '', '/systemConfig/update', NULL);
INSERT INTO `admin_access_log` VALUES (9440, '120.239.20.228', 'POST', '2025-05-06 16:42:49', NULL, NULL, '', '/systemConfig/update', NULL);
INSERT INTO `admin_access_log` VALUES (9441, '101.44.82.71', 'POST', '2025-05-06 20:48:33', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9442, '101.44.82.71', 'POST', '2025-05-06 20:48:44', NULL, NULL, '', '/forex/page', NULL);
INSERT INTO `admin_access_log` VALUES (9443, '101.44.82.71', 'POST', '2025-05-06 20:48:52', NULL, NULL, '', '/position/page', NULL);
INSERT INTO `admin_access_log` VALUES (9444, '101.44.82.71', 'POST', '2025-05-06 20:49:45', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9445, '202.43.234.114', 'POST', '2025-05-09 00:28:14', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9446, '202.43.234.114', 'POST', '2025-05-09 00:28:25', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9447, '202.43.234.114', 'POST', '2025-05-09 00:28:25', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9448, '202.43.234.116', 'POST', '2025-05-09 00:52:04', NULL, NULL, '', '/member/member-application/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9449, '202.43.234.116', 'PATCH', '2025-05-09 00:52:08', NULL, NULL, '', '/member/member-application/1/pass', NULL);
INSERT INTO `admin_access_log` VALUES (9450, '202.43.234.116', 'POST', '2025-05-09 00:52:08', NULL, NULL, '', '/member/member-application/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9451, '43.252.208.34', 'GET', '2025-05-15 05:02:58', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9452, '43.252.208.34', 'POST', '2025-05-15 05:03:04', NULL, NULL, '', '/forex/page', NULL);
INSERT INTO `admin_access_log` VALUES (9453, '43.252.208.34', 'POST', '2025-05-15 05:03:21', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9454, '43.252.208.34', 'POST', '2025-05-15 05:03:26', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9455, '103.97.2.22', 'POST', '2025-05-15 05:05:23', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9456, '103.97.2.22', 'POST', '2025-05-15 05:05:29', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9457, '103.97.2.22', 'POST', '2025-05-15 05:06:02', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9458, '103.97.2.22', 'POST', '2025-05-15 05:06:02', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9459, '103.97.2.22', 'POST', '2025-05-15 05:06:05', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9460, '103.97.2.22', 'POST', '2025-05-15 05:06:07', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9461, '103.97.2.22', 'POST', '2025-05-15 05:06:19', NULL, NULL, '', '/member/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9462, '103.97.2.22', 'POST', '2025-05-15 05:06:22', NULL, NULL, '', '/memberWalletLog/page', NULL);
INSERT INTO `admin_access_log` VALUES (9463, '103.97.2.22', 'POST', '2025-05-15 05:06:23', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9464, '103.97.2.22', 'POST', '2025-05-15 05:06:38', NULL, NULL, '', '/member/updateFundWallet', NULL);
INSERT INTO `admin_access_log` VALUES (9465, '103.97.2.22', 'POST', '2025-05-15 05:06:39', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9466, '103.97.2.22', 'POST', '2025-05-15 05:06:44', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9467, '103.97.2.22', 'POST', '2025-05-15 05:06:46', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9468, '103.97.2.22', 'POST', '2025-05-15 05:06:53', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9469, '103.97.2.22', 'POST', '2025-05-15 05:07:06', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9470, '103.97.2.22', 'POST', '2025-05-15 05:07:20', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9471, '103.97.2.22', 'POST', '2025-05-15 05:07:29', NULL, NULL, '', '/member/updateFundWallet', NULL);
INSERT INTO `admin_access_log` VALUES (9472, '103.97.2.22', 'POST', '2025-05-15 05:07:30', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9473, '103.97.2.22', 'POST', '2025-05-15 05:07:35', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9474, '103.97.2.22', 'POST', '2025-05-15 05:08:09', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9475, '103.97.2.22', 'POST', '2025-05-15 05:08:10', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9476, '103.97.2.22', 'POST', '2025-05-15 05:08:30', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9477, '101.44.80.20', 'POST', '2025-05-15 05:12:46', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9478, '101.44.80.20', 'POST', '2025-05-15 05:12:47', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9479, '101.44.81.28', 'POST', '2025-05-15 05:30:53', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9480, '101.44.81.28', 'POST', '2025-05-15 05:30:56', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9481, '101.44.81.28', 'POST', '2025-05-15 05:31:01', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9482, '101.44.81.28', 'POST', '2025-05-15 05:31:02', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9483, '101.44.81.28', 'POST', '2025-05-15 05:31:05', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9484, '101.44.81.28', 'POST', '2025-05-15 05:31:09', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9485, '101.44.81.28', 'POST', '2025-05-15 05:31:12', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9486, '101.44.81.28', 'POST', '2025-05-15 05:31:24', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9487, '101.44.81.28', 'POST', '2025-05-15 05:31:31', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9488, '101.44.81.28', 'POST', '2025-05-15 05:31:31', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9489, '101.44.81.28', 'POST', '2025-05-15 05:31:49', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9490, '103.97.2.25', 'POST', '2025-05-15 05:33:40', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9491, '103.97.2.25', 'POST', '2025-05-15 05:33:49', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9492, '103.97.2.25', 'POST', '2025-05-15 05:33:53', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9493, '103.97.2.25', 'POST', '2025-05-15 05:34:05', NULL, NULL, '', '/member/updateFundWallet', NULL);
INSERT INTO `admin_access_log` VALUES (9494, '103.97.2.25', 'POST', '2025-05-15 05:34:05', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9495, '103.97.2.25', 'POST', '2025-05-15 05:34:39', NULL, NULL, '', '/member/updateFundWallet', NULL);
INSERT INTO `admin_access_log` VALUES (9496, '103.97.2.25', 'POST', '2025-05-15 05:34:39', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9497, '103.97.2.25', 'POST', '2025-05-15 05:34:57', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9498, '103.97.2.25', 'POST', '2025-05-15 05:35:06', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9499, '103.97.2.25', 'POST', '2025-05-15 05:35:07', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9500, '103.97.2.25', 'POST', '2025-05-15 05:35:09', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9501, '103.97.2.25', 'POST', '2025-05-15 05:35:11', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9502, '101.44.80.20', 'POST', '2025-05-15 05:36:12', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9503, '101.44.80.20', 'POST', '2025-05-15 05:36:14', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9504, '101.44.80.20', 'POST', '2025-05-15 05:36:17', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9505, '101.44.80.20', 'POST', '2025-05-15 05:36:18', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9506, '185.36.195.113', 'POST', '2025-05-15 05:46:29', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9507, '185.36.195.113', 'POST', '2025-05-15 05:46:32', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9508, '185.36.195.113', 'POST', '2025-05-15 05:46:40', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9509, '185.36.195.113', 'POST', '2025-05-15 05:46:41', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9510, '160.30.128.161', 'POST', '2025-05-15 05:49:35', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9511, '160.30.128.161', 'POST', '2025-05-15 05:49:46', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9512, '160.30.128.161', 'POST', '2025-05-15 05:49:47', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9513, '160.30.128.161', 'POST', '2025-05-15 05:49:56', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9514, '160.30.128.161', 'POST', '2025-05-15 05:49:56', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9515, '160.30.128.161', 'POST', '2025-05-15 05:50:07', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9516, '101.44.80.31', 'POST', '2025-05-15 05:56:33', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9517, '101.44.80.31', 'POST', '2025-05-15 05:57:43', NULL, NULL, '给客户上下分', '/member/addUSD', NULL);
INSERT INTO `admin_access_log` VALUES (9518, '101.44.80.31', 'POST', '2025-05-15 05:57:43', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9519, '160.30.128.163', 'POST', '2025-05-15 05:58:50', NULL, NULL, '', '/member/member-application/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9520, '45.201.141.94', 'GET', '2025-05-15 06:43:43', NULL, NULL, '', '/systemConfig/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9521, '45.201.141.94', 'POST', '2025-05-15 06:43:44', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9522, '45.201.141.94', 'POST', '2025-05-15 06:43:51', NULL, NULL, '分页查找操作日志', '/system/op-log/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9523, '45.201.141.94', 'POST', '2025-05-15 06:43:52', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9524, '45.201.141.94', 'GET', '2025-05-15 06:44:32', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9525, '45.201.141.94', 'POST', '2025-05-15 06:44:34', NULL, NULL, '', '/c2c/advertisementList', NULL);
INSERT INTO `admin_access_log` VALUES (9526, '45.201.141.94', 'POST', '2025-05-15 06:44:35', NULL, NULL, '', '/c2c/userOrderPage', NULL);
INSERT INTO `admin_access_log` VALUES (9527, '139.135.127.95', 'POST', '2025-05-15 12:41:26', NULL, NULL, '', '/forex/page', NULL);
INSERT INTO `admin_access_log` VALUES (9528, '139.135.127.95', 'GET', '2025-05-15 12:41:52', NULL, NULL, '', '/copyTrader/page', NULL);
INSERT INTO `admin_access_log` VALUES (9529, '139.135.127.95', 'POST', '2025-05-15 12:42:09', NULL, NULL, '', '/forex/page', NULL);
INSERT INTO `admin_access_log` VALUES (9530, '139.135.127.95', 'POST', '2025-05-15 12:42:11', NULL, NULL, '', '/position/page', NULL);
INSERT INTO `admin_access_log` VALUES (9531, '139.135.127.95', 'POST', '2025-05-15 12:42:42', NULL, NULL, '', '/dAdminLockMiningOrderV2/page', NULL);
INSERT INTO `admin_access_log` VALUES (9532, '139.135.127.95', 'POST', '2025-05-15 12:42:45', NULL, NULL, '', '/dAdminMiningProductV2/page', NULL);
INSERT INTO `admin_access_log` VALUES (9533, '103.43.162.164', 'POST', '2025-05-15 14:37:19', NULL, NULL, '', '/member/member-application/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9534, '103.147.45.224', 'GET', '2025-05-20 14:11:20', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9535, '101.44.81.189', 'GET', '2025-05-21 01:47:08', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9536, '101.44.81.189', 'GET', '2025-05-21 01:47:23', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9537, '101.44.81.189', 'GET', '2025-05-21 01:47:54', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9538, '103.97.2.147', 'POST', '2025-05-21 01:51:54', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9539, '103.97.2.147', 'POST', '2025-05-21 01:51:58', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9540, '222.129.134.75', 'POST', '2025-05-21 13:05:43', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9541, '222.129.134.75', 'POST', '2025-05-21 13:06:12', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9542, '222.129.134.75', 'POST', '2025-05-21 13:06:20', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9543, '222.129.134.75', 'POST', '2025-05-21 13:06:46', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9544, '222.129.134.75', 'POST', '2025-05-21 13:06:46', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9545, '222.129.134.75', 'POST', '2025-05-21 13:10:02', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9546, '222.129.134.75', 'POST', '2025-05-21 13:10:08', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9547, '222.129.134.75', 'POST', '2025-05-21 13:10:16', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9548, '222.129.134.75', 'POST', '2025-05-21 13:10:16', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9549, '222.129.134.75', 'POST', '2025-05-21 13:10:23', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9550, '222.129.134.75', 'POST', '2025-05-21 13:10:31', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9551, '222.129.134.75', 'POST', '2025-05-21 13:10:32', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9552, '222.129.134.75', 'POST', '2025-05-21 13:10:50', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9553, '222.129.134.75', 'POST', '2025-05-21 13:11:01', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9554, '222.129.134.75', 'POST', '2025-05-21 13:11:46', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9555, '222.129.134.75', 'POST', '2025-05-21 13:13:00', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9556, '222.129.134.75', 'POST', '2025-05-21 13:13:05', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9557, '222.129.134.75', 'POST', '2025-05-21 13:13:05', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9558, '222.129.134.75', 'POST', '2025-05-21 13:13:24', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9559, '222.129.134.75', 'POST', '2025-05-21 13:17:35', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9560, '222.129.134.75', 'POST', '2025-05-21 13:30:38', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9561, '222.129.134.75', 'POST', '2025-05-21 13:30:41', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9562, '222.129.134.75', 'POST', '2025-05-21 13:30:53', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9563, '103.129.54.70', 'POST', '2025-05-23 07:25:23', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9564, '103.129.54.71', 'POST', '2025-05-24 16:26:53', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9565, '103.129.54.71', 'POST', '2025-05-24 16:26:54', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9566, '103.129.54.71', 'POST', '2025-05-24 16:27:05', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9567, '103.129.54.71', 'POST', '2025-05-24 16:27:06', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9568, '23.172.200.5', 'POST', '2025-05-28 18:17:51', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9569, '23.172.200.5', 'POST', '2025-05-28 18:18:17', NULL, NULL, '', '/member/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9570, '23.172.200.5', 'POST', '2025-05-28 18:18:22', NULL, NULL, '', '/memberWalletLog/page', NULL);
INSERT INTO `admin_access_log` VALUES (9571, '23.172.200.5', 'POST', '2025-05-28 18:18:25', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9572, '23.172.200.5', 'POST', '2025-05-28 18:18:36', NULL, NULL, '', '/member/memberWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9573, '23.172.200.5', 'POST', '2025-05-28 18:18:40', NULL, NULL, '', '/swap/position/swapWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9574, '23.172.200.5', 'POST', '2025-05-28 18:18:48', NULL, NULL, '', '/member/member-application/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9575, '23.172.200.5', 'POST', '2025-05-28 18:18:58', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9576, '23.172.200.5', 'POST', '2025-05-28 18:19:10', NULL, NULL, '', '/message/page', NULL);
INSERT INTO `admin_access_log` VALUES (9577, '23.172.200.5', 'GET', '2025-05-28 18:19:18', NULL, NULL, '', '/systemConfig/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9578, '23.172.200.5', 'POST', '2025-05-28 18:19:21', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9579, '23.172.200.5', 'POST', '2025-05-28 18:19:32', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9580, '23.172.200.5', 'POST', '2025-05-28 18:19:58', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9581, '23.172.200.5', 'GET', '2025-05-28 18:20:16', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9582, '23.172.200.5', 'POST', '2025-05-28 18:20:26', NULL, NULL, '', '/c2c/advertisementList', NULL);
INSERT INTO `admin_access_log` VALUES (9583, '23.172.200.5', 'POST', '2025-05-28 18:20:28', NULL, NULL, '', '/c2c/orderByAdvPage', NULL);
INSERT INTO `admin_access_log` VALUES (9584, '23.172.200.5', 'POST', '2025-05-28 18:20:32', NULL, NULL, '', '/c2c/userOrderPage', NULL);
INSERT INTO `admin_access_log` VALUES (9585, '23.172.200.5', 'POST', '2025-05-28 18:20:48', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9586, '23.172.200.5', 'POST', '2025-05-28 18:22:10', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9587, '23.172.200.5', 'POST', '2025-05-28 18:22:16', NULL, NULL, '', '/member/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9588, '23.172.200.5', 'POST', '2025-05-28 18:22:23', NULL, NULL, '', '/finance/withdraw-record/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9589, '23.172.200.5', 'POST', '2025-05-28 18:22:28', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9590, '23.172.200.5', 'POST', '2025-05-28 18:22:41', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9591, '23.172.200.5', 'POST', '2025-05-28 18:23:29', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9592, '23.172.200.5', 'POST', '2025-05-28 18:23:42', NULL, NULL, '', '/finance/rechargeRecord/audit', NULL);
INSERT INTO `admin_access_log` VALUES (9593, '23.172.200.5', 'POST', '2025-05-28 18:23:42', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9594, '23.172.200.5', 'POST', '2025-05-28 18:23:46', NULL, NULL, '', '/finance/withdraw-record/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9595, '23.172.200.5', 'POST', '2025-05-28 18:23:51', NULL, NULL, '', '/finance/withdraw-record/withdrawSetPage', NULL);
INSERT INTO `admin_access_log` VALUES (9596, '171.25.193.78', 'POST', '2025-05-29 14:12:27', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9597, '171.25.193.78', 'POST', '2025-05-29 14:13:14', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9598, '171.25.193.78', 'POST', '2025-05-29 14:13:18', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9599, '171.25.193.78', 'POST', '2025-05-29 14:13:24', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9600, '192.42.116.200', 'POST', '2025-05-29 14:14:44', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9601, '192.42.116.218', 'POST', '2025-05-29 14:15:52', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9602, '192.42.116.218', 'POST', '2025-05-29 14:16:03', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9603, '192.42.116.218', 'POST', '2025-05-29 14:16:05', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9604, '192.42.116.218', 'POST', '2025-05-29 14:16:10', NULL, NULL, '', '/finance/withdraw-record/withdrawSetPage', NULL);
INSERT INTO `admin_access_log` VALUES (9605, '192.42.116.218', 'POST', '2025-05-29 14:16:18', NULL, NULL, '', '/finance/withdraw-record/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9606, '192.42.116.218', 'POST', '2025-05-29 14:16:42', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9607, '192.42.116.218', 'POST', '2025-05-29 14:16:51', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9608, '222.129.134.75', 'POST', '2025-05-29 14:46:21', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9609, '109.70.100.65', 'POST', '2025-05-29 18:42:22', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9610, '109.70.100.65', 'POST', '2025-05-29 18:42:46', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9611, '109.70.100.65', 'POST', '2025-05-29 18:46:19', NULL, NULL, '', '/page', NULL);
INSERT INTO `admin_access_log` VALUES (9612, '109.70.100.65', 'GET', '2025-05-29 18:47:26', NULL, NULL, '', '/systemConfig/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9613, '109.70.100.65', 'POST', '2025-05-29 18:48:05', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9614, '109.70.100.65', 'POST', '2025-05-29 18:48:09', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9615, '109.70.100.65', 'POST', '2025-05-29 18:48:27', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9616, '109.70.100.65', 'POST', '2025-05-29 18:48:32', NULL, NULL, '', '/finance/withdraw-record/withdrawSetPage', NULL);
INSERT INTO `admin_access_log` VALUES (9617, '195.47.238.89', 'POST', '2025-05-30 23:14:19', NULL, NULL, '', '/finance/withdraw-record/withdrawSetPage', NULL);
INSERT INTO `admin_access_log` VALUES (9618, '195.47.238.89', 'POST', '2025-05-30 23:14:49', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9619, '45.84.107.54', 'POST', '2025-05-30 23:15:39', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9620, '45.84.107.54', 'POST', '2025-05-30 23:16:11', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9621, '45.84.107.54', 'POST', '2025-05-30 23:16:15', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9622, '45.84.107.54', 'GET', '2025-05-30 23:16:23', NULL, NULL, '', '/systemConfig/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9623, '45.84.107.54', 'POST', '2025-05-30 23:16:29', NULL, NULL, '', '/page', NULL);
INSERT INTO `admin_access_log` VALUES (9624, '45.84.107.54', 'POST', '2025-05-30 23:16:49', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9625, '45.84.107.54', 'POST', '2025-05-30 23:16:55', NULL, NULL, '', '/member/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9626, '45.84.107.54', 'POST', '2025-05-30 23:16:57', NULL, NULL, '', '/memberWalletLog/page', NULL);
INSERT INTO `admin_access_log` VALUES (9627, '45.84.107.54', 'POST', '2025-05-30 23:17:00', NULL, NULL, '', '/memberWalletLog/page', NULL);
INSERT INTO `admin_access_log` VALUES (9628, '45.84.107.54', 'POST', '2025-05-30 23:17:11', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9629, '45.84.107.54', 'POST', '2025-05-30 23:17:17', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9630, '45.84.107.54', 'POST', '2025-05-30 23:17:23', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9631, '185.220.101.64', 'POST', '2025-05-30 23:25:02', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9632, '104.244.79.50', 'POST', '2025-06-02 20:41:37', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9633, '104.244.79.50', 'POST', '2025-06-02 20:42:18', NULL, NULL, '', '/member/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9634, '104.244.79.50', 'POST', '2025-06-02 20:42:21', NULL, NULL, '', '/memberWalletLog/page', NULL);
INSERT INTO `admin_access_log` VALUES (9635, '104.244.79.50', 'POST', '2025-06-02 20:42:22', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9636, '104.244.79.50', 'POST', '2025-06-02 20:42:23', NULL, NULL, '', '/memberWalletLog/page', NULL);
INSERT INTO `admin_access_log` VALUES (9637, '104.244.79.50', 'POST', '2025-06-02 20:42:31', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9638, '104.244.79.50', 'POST', '2025-06-02 20:42:34', NULL, NULL, '', '/appConfig/page', NULL);
INSERT INTO `admin_access_log` VALUES (9639, '104.244.79.50', 'POST', '2025-06-02 20:42:39', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9640, '104.244.79.50', 'POST', '2025-06-02 20:42:59', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9641, '104.244.79.50', 'GET', '2025-06-02 20:43:35', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9642, '104.244.79.50', 'GET', '2025-06-02 20:43:40', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9643, '203.186.9.253', 'POST', '2025-06-12 13:00:20', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9644, '203.186.9.253', 'POST', '2025-06-12 13:00:31', NULL, NULL, '', '/page', NULL);
INSERT INTO `admin_access_log` VALUES (9645, '203.186.9.253', 'GET', '2025-06-12 13:00:48', NULL, NULL, '', '/systemConfig/detail', NULL);
INSERT INTO `admin_access_log` VALUES (9646, '203.186.9.253', 'POST', '2025-06-12 13:00:50', NULL, NULL, '', '/coin/page', NULL);
INSERT INTO `admin_access_log` VALUES (9647, '203.186.9.253', 'POST', '2025-06-12 13:00:56', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9648, '203.186.9.253', 'POST', '2025-06-12 13:01:15', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9649, '203.186.9.253', 'POST', '2025-06-12 13:01:19', NULL, NULL, '', '/message/page', NULL);
INSERT INTO `admin_access_log` VALUES (9650, '203.186.9.253', 'POST', '2025-06-12 13:01:20', NULL, NULL, '', '/member/member-application/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9651, '203.186.9.253', 'GET', '2025-06-12 13:01:37', NULL, NULL, '', '/copyTrader/page', NULL);
INSERT INTO `admin_access_log` VALUES (9652, '203.186.9.253', 'GET', '2025-06-12 13:01:39', NULL, NULL, '', '/c2c/page', NULL);
INSERT INTO `admin_access_log` VALUES (9653, '203.186.9.253', 'POST', '2025-06-12 13:01:54', NULL, NULL, '', '/spot/getCoinPage', NULL);
INSERT INTO `admin_access_log` VALUES (9654, '203.186.9.253', 'POST', '2025-06-12 13:02:00', NULL, NULL, '', '/dAdminLockMiningOrderV2/page', NULL);
INSERT INTO `admin_access_log` VALUES (9655, '103.40.79.20', 'GET', '2025-06-12 17:04:34', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9656, '103.97.2.79', 'GET', '2025-06-14 15:57:32', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9657, '103.97.2.79', 'GET', '2025-06-14 15:58:03', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9658, '103.97.2.79', 'GET', '2025-06-14 15:58:34', NULL, NULL, '', '/copyTrader/page', NULL);
INSERT INTO `admin_access_log` VALUES (9659, '103.97.2.79', 'GET', '2025-06-14 15:58:36', NULL, NULL, '', '/copyTrader/page', NULL);
INSERT INTO `admin_access_log` VALUES (9660, '103.97.2.79', 'POST', '2025-06-14 15:58:38', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9661, '103.97.2.79', 'POST', '2025-06-14 15:58:43', NULL, NULL, '', '/member/member-application/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9662, '103.97.2.79', 'POST', '2025-06-14 15:58:45', NULL, NULL, '', '/fundWalletPage', NULL);
INSERT INTO `admin_access_log` VALUES (9663, '103.97.2.79', 'POST', '2025-06-14 15:58:48', NULL, NULL, '', '/message/page', NULL);
INSERT INTO `admin_access_log` VALUES (9664, '183.87.122.41', 'GET', '2025-06-18 20:41:33', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9665, '103.97.2.77', 'GET', '2025-06-29 03:23:50', NULL, NULL, '', '/captcha', NULL);
INSERT INTO `admin_access_log` VALUES (9666, '103.97.2.77', 'POST', '2025-06-29 03:24:53', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9667, '103.97.2.78', 'POST', '2025-06-29 03:46:57', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9668, '103.97.2.78', 'POST', '2025-06-29 03:46:57', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9669, '103.97.2.78', 'POST', '2025-06-29 03:47:06', NULL, NULL, '', '/finance/rechargeRecord/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9670, '103.97.2.78', 'POST', '2025-06-29 03:47:15', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9671, '103.97.2.78', 'POST', '2025-06-29 03:47:19', NULL, NULL, '', '/finance/withdraw-record/page-query', NULL);
INSERT INTO `admin_access_log` VALUES (9672, '103.97.2.78', 'POST', '2025-06-29 03:47:21', NULL, NULL, '', '/finance/withdraw-record/withdrawSetPage', NULL);
INSERT INTO `admin_access_log` VALUES (9673, '103.97.2.78', 'POST', '2025-06-29 03:47:23', NULL, NULL, '', '/platformWallet/page', NULL);
INSERT INTO `admin_access_log` VALUES (9674, '103.97.2.78', 'POST', '2025-06-29 03:47:30', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);
INSERT INTO `admin_access_log` VALUES (9675, '154.84.135.73', 'POST', '2025-06-29 14:12:28', NULL, NULL, '分页查找会员列表', '/member/memberPage', NULL);

-- ----------------------------
-- Table structure for admin_permission
-- ----------------------------
DROP TABLE IF EXISTS `admin_permission`;
CREATE TABLE `admin_permission`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `parent_id` bigint(20) NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 208 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_permission
-- ----------------------------
INSERT INTO `admin_permission` VALUES (2, '角色管理', 'system:role:all', 8, 0, '角色管理');
INSERT INTO `admin_permission` VALUES (3, '用户管理', 'system:employee:page-query', 8, 0, '用户管理');
INSERT INTO `admin_permission` VALUES (4, '部门管理', 'system:department:all', 8, 0, '部门管理');
INSERT INTO `admin_permission` VALUES (5, '理财产品', 'newfinancial:product:page-query', 7, 0, '站点管理');
INSERT INTO `admin_permission` VALUES (6, '菜单管理', 'system:role:permission:all', 8, 0, '菜单管理');
INSERT INTO `admin_permission` VALUES (7, '理财模块', 'system:department:all', 0, 20, '系统日志');
INSERT INTO `admin_permission` VALUES (8, '系统管理', 'system-------', 0, 13, '系统管理');
INSERT INTO `admin_permission` VALUES (9, '广告管理', 'cms:system-advertise:page-query', 18, 0, '广告管理');
INSERT INTO `admin_permission` VALUES (10, '帮助管理', 'cms:system-help:page-query', 18, 0, '帮助管理');
INSERT INTO `admin_permission` VALUES (11, '会员管理', 'member--------', 0, 1, '会员管理');
INSERT INTO `admin_permission` VALUES (12, '会员管理', 'member:page-query', 11, 0, '会员管理');
INSERT INTO `admin_permission` VALUES (13, '实名管理', 'member:member-application:page-query', 11, 0, '实名管理');
INSERT INTO `admin_permission` VALUES (14, '会员监控', 'member--------', 11, 0, '会员监控');
INSERT INTO `admin_permission` VALUES (18, '内容管理', 'cms-------', 0, 10, '内容管理');
INSERT INTO `admin_permission` VALUES (19, '交易明细', 'finance:member-transaction:page-query', 93, 0, '交易记录');
INSERT INTO `admin_permission` VALUES (20, '提现管理', 'finance:withdraw-record:page-query', 93, 0, '提现管理');
INSERT INTO `admin_permission` VALUES (23, '币种管理', 'system:coin:page-query', 8, 0, '币币币种管理');
INSERT INTO `admin_permission` VALUES (26, '公告管理', 'cms:notice', 18, 0, '公告管理');
INSERT INTO `admin_permission` VALUES (27, '创建修改角色', 'system:role:merge', 8, 0, '创建修改角色');
INSERT INTO `admin_permission` VALUES (28, '更改角色权限', 'system:role:permission:update', 8, 0, '更改角色权限');
INSERT INTO `admin_permission` VALUES (29, '角色拥有权限', 'system:role:permission', 8, 0, '角色拥有权限');
INSERT INTO `admin_permission` VALUES (30, '全部权限树', 'system:role:permission:all', 8, 0, '全部权限树');
INSERT INTO `admin_permission` VALUES (31, '创建更改后台用户', 'system:employee:merge', 8, 0, '创建更改后台用户');
INSERT INTO `admin_permission` VALUES (32, '后台用户详情', 'system:employee:detail', 8, 0, '后台用户详情');
INSERT INTO `admin_permission` VALUES (33, '站点信息修改', 'system:website-information:alter', 8, 0, '站点信息修改');
INSERT INTO `admin_permission` VALUES (34, '系统日志详情', 'system:access-log:detail', 8, 0, '系统日志详情');
INSERT INTO `admin_permission` VALUES (35, '创建系统广告', 'cms:system-advertise:create', 18, 0, '创建系统广告');
INSERT INTO `admin_permission` VALUES (36, '所有系统广告', 'cms:system-advertise:all', 18, 0, '所有系统广告');
INSERT INTO `admin_permission` VALUES (37, '系统广告详情', 'cms:system-advertise:detail', 18, 0, '系统广告详情');
INSERT INTO `admin_permission` VALUES (38, '更新系统广告', 'cms:system-advertise:update', 18, 0, '更新系统广告');
INSERT INTO `admin_permission` VALUES (39, '删除系统广告', 'cms:system-advertise:deletes', 18, 0, '删除系统广告');
INSERT INTO `admin_permission` VALUES (40, '导出广告excel', 'cms:system-advertise:out-excel', 18, 0, '导出广告excel');
INSERT INTO `admin_permission` VALUES (41, '创建系统帮助', 'cms:system-help:create', 18, 0, '创建系统帮助');
INSERT INTO `admin_permission` VALUES (42, '系统帮助详情', 'cms:system-help:detail', 18, 0, '系统帮助详情');
INSERT INTO `admin_permission` VALUES (43, '更新系统帮助', 'cms:system-help:update', 18, 0, '更新系统帮助');
INSERT INTO `admin_permission` VALUES (44, '删除系统帮助', 'cms:system-help:deletes', 18, 0, '删除系统帮助');
INSERT INTO `admin_permission` VALUES (45, '导出系统帮助excel', 'cms:system-help:out-excel', 18, 0, '导出系统帮助excel');
INSERT INTO `admin_permission` VALUES (46, '会员详情', 'member:detail', 11, 0, '会员详情');
INSERT INTO `admin_permission` VALUES (47, '会员删除', 'member:delete', 11, 0, '会员删除');
INSERT INTO `admin_permission` VALUES (48, '会员更新', 'member:update', 11, 0, '会员更新');
INSERT INTO `admin_permission` VALUES (49, '认证商家审核', 'member:audit-business', 66, 0, '认证商家审核');
INSERT INTO `admin_permission` VALUES (50, '导出会员excel', 'member:out-excel', 11, 0, '导出会员excel');
INSERT INTO `admin_permission` VALUES (51, '实名信息详情', 'member:member-application:detail', 11, 0, '实名信息详情');
INSERT INTO `admin_permission` VALUES (52, '实名审核通过', 'member:member-application:pass', 11, 0, '实名审核通过');
INSERT INTO `admin_permission` VALUES (53, '实名审核不通过', 'member:member-application:no-pass', 11, 0, '实名审核不通过');
INSERT INTO `admin_permission` VALUES (54, '交易记录详情', 'finance:member-transaction:detail', 93, 0, '交易记录详情');
INSERT INTO `admin_permission` VALUES (55, '导出交易记录excel', 'finance:member-transaction:out-excel', 93, 0, '导出交易记录excel');
INSERT INTO `admin_permission` VALUES (56, '提现记录详情', 'finance:withdraw-record:detail', 93, 0, '提现记录详情');
INSERT INTO `admin_permission` VALUES (57, '提现记录一键审核通过', 'finance:withdraw-record:audit-pass', 93, 0, '提现记录一键审核通过');
INSERT INTO `admin_permission` VALUES (58, '提现记录一键审核不通过', 'finance:withdraw-record:audit-no-pass', 93, 0, '提现记录一键审核不通过');
INSERT INTO `admin_permission` VALUES (59, '批量打款', 'finance:withdraw-record:remittance', 93, 0, '批量打款');
INSERT INTO `admin_permission` VALUES (60, '币币管理', 'exchange-------', 0, 3, '币币管理父菜单');
INSERT INTO `admin_permission` VALUES (61, '币币交易订单详情', 'exchange:exchange-order:detail', 60, 0, '币币交易订单详情');
INSERT INTO `admin_permission` VALUES (62, '订单管理', 'exchange:exchange-order:page-query', 60, 0, '币币交易订单');
INSERT INTO `admin_permission` VALUES (63, '导出币币交易订单excel', 'exchange:exchange-order:out-excel', 60, 0, '导出币币交易订单excel');
INSERT INTO `admin_permission` VALUES (64, '币种管理', 'exchange:exchange-coin:page-query', 60, 0, '币种管理');
INSERT INTO `admin_permission` VALUES (65, '币币交易对详情', 'exchange:exchange-coin:detail', 60, 0, '币币交易对详情');
INSERT INTO `admin_permission` VALUES (66, 'OTC管理', 'otc-------', 0, 5, '法币OTC');
INSERT INTO `admin_permission` VALUES (67, '后台广告详情', 'otc:advertise:detail', 66, 0, '后台广告详情');
INSERT INTO `admin_permission` VALUES (68, '关闭后台广告', 'otc:advertise:turnoff', 66, 0, '关闭后台广告');
INSERT INTO `admin_permission` VALUES (69, '后台广告状态修改', 'otc:advertise:alter-status', 66, 0, '后台广告状态修改');
INSERT INTO `admin_permission` VALUES (70, '后台广告', 'otc:advertise:page-query', 66, 0, '后台广告');
INSERT INTO `admin_permission` VALUES (71, '后台广告导出excel', 'otc:advertise:out-excel', 66, 0, '后台广告导出excel');
INSERT INTO `admin_permission` VALUES (72, '后台申诉', 'otc:appeal:page-query', 66, 0, '后台申诉');
INSERT INTO `admin_permission` VALUES (73, '申诉详情', 'otc:appeal:detail', 66, 0, '申诉详情');
INSERT INTO `admin_permission` VALUES (74, '申诉处理', 'otc:appeal:audit', 66, 0, '申诉处理');
INSERT INTO `admin_permission` VALUES (75, '法币交易订单详情', 'otc:order:detail', 66, 0, '法币交易订单详情');
INSERT INTO `admin_permission` VALUES (76, '法币交易订单状态修改', 'otc:order:alert-status', 66, 0, '法币交易订单状态修改');
INSERT INTO `admin_permission` VALUES (77, '订单管理', 'otc:order:page-query', 66, 0, '法币交易订单');
INSERT INTO `admin_permission` VALUES (78, '导出法币交易订单excel', 'otc:order:out-excel', 66, 0, '导出法币交易订单excel');
INSERT INTO `admin_permission` VALUES (79, '创建otc币种', 'otc:otc-coin:create', 66, 0, '创建otc币种');
INSERT INTO `admin_permission` VALUES (80, 'otc币种详情', 'otc:otc-coin:detail', 66, 0, 'otc币种详情');
INSERT INTO `admin_permission` VALUES (81, 'otc币种更新', 'otc:otc-coin:update', 66, 0, 'otc币种更新');
INSERT INTO `admin_permission` VALUES (82, 'otc币种交易率修改', 'otc:otc-coin:alter-jy-rate', 66, 0, 'otc币种交易率修改');
INSERT INTO `admin_permission` VALUES (83, '币种管理', 'otc:otc-coin:page-query', 66, 0, '法币币种管理');
INSERT INTO `admin_permission` VALUES (84, '导出otc币种excel', 'otc:otc-coin:out-excel', 66, 0, '导出otc币种excel');
INSERT INTO `admin_permission` VALUES (85, '创建后台货币', 'system:coin:create', 8, 0, '创建后台货币');
INSERT INTO `admin_permission` VALUES (86, '部门详情', 'system:department:detail', 8, 0, '部门详情');
INSERT INTO `admin_permission` VALUES (87, '查询新增用户曲线', 'system:statistics:member-statistics', 8, 0, '查询新增用户曲线');
INSERT INTO `admin_permission` VALUES (88, '委托量曲线', 'system:statistics:delegation-statistics', 8, 0, '委托量曲线');
INSERT INTO `admin_permission` VALUES (89, '法币交易订单量曲线', 'system:statistics:order-statistics', 8, 0, '法币交易订单量曲线');
INSERT INTO `admin_permission` VALUES (90, 'otc_order统计', 'system:statistics:dashboard', 8, 0, 'otc_order统计');
INSERT INTO `admin_permission` VALUES (91, '余额管理', 'member:member-wallet:balance', 11, 0, '余额管理');
INSERT INTO `admin_permission` VALUES (92, '充值管理', 'finance:member-transaction:page-query:recharge', 93, 0, '充值管理');
INSERT INTO `admin_permission` VALUES (93, '财务管理', 'finance-------', 0, 7, '财务管理');
INSERT INTO `admin_permission` VALUES (94, '提币审核', 'finance:member-transaction:page-query:check', 93, 0, '提现客服审核');
INSERT INTO `admin_permission` VALUES (95, '手续费管理', 'finance:member-transaction:page-query:fee', 93, 0, '手续费管理');
INSERT INTO `admin_permission` VALUES (96, '创建公告', 'system:announcement:create', 8, 0, '创建公告');
INSERT INTO `admin_permission` VALUES (97, '分页查询公告', 'system:announcement:page-query', 8, 0, '分页查询公告');
INSERT INTO `admin_permission` VALUES (98, '删除公告', 'system:announcement:deletes', 8, 0, '删除公告');
INSERT INTO `admin_permission` VALUES (99, '公告详情', 'system:announcement:detail', 8, 0, '公告详情');
INSERT INTO `admin_permission` VALUES (100, '更新公告', 'system:announcement:update', 8, 0, '更新公告');
INSERT INTO `admin_permission` VALUES (101, '关闭公告', 'system:announcement:turn-off', 8, 0, '关闭公告');
INSERT INTO `admin_permission` VALUES (102, '打开公告', 'system:announcement:turn-on', 8, 0, '打开公告');
INSERT INTO `admin_permission` VALUES (103, '币币设置', 'exchange:set', 60, 0, '币币设置');
INSERT INTO `admin_permission` VALUES (104, '放币处理', 'otc:appeal:release-coin', 66, 0, '放币处理');
INSERT INTO `admin_permission` VALUES (105, '取消订单', 'otc:appeal:cancel-order', 66, 0, '取消订单');
INSERT INTO `admin_permission` VALUES (106, '创建修改部门', 'system:department:merge', 8, 0, '创建修改部门');
INSERT INTO `admin_permission` VALUES (107, '删除exchangeCoin', 'exchange:exchange-coin:deletes', 60, 0, '删除exchangeCoin');
INSERT INTO `admin_permission` VALUES (108, '删除otcCoin', 'otc:otc-coin:deletes', 66, 0, '删除otcCoin');
INSERT INTO `admin_permission` VALUES (109, '删除部门', 'system:department:deletes', 8, 0, '删除部门');
INSERT INTO `admin_permission` VALUES (110, '增加/修改权限', 'system:permission:merge', 8, 0, '增加权限');
INSERT INTO `admin_permission` VALUES (111, '权限管理', 'system:permission:page-query', 8, 0, '分页查询权限');
INSERT INTO `admin_permission` VALUES (112, '权限详情', 'system:permission:details', 8, 0, '权限详情');
INSERT INTO `admin_permission` VALUES (113, '权限删除', 'system:permission:deletes', 8, 0, '权限删除');
INSERT INTO `admin_permission` VALUES (114, '添加交易流水号', 'finance:withdraw-record:add-transaction-number', 93, 0, '财务提现转账成功添加流水号');
INSERT INTO `admin_permission` VALUES (115, '人工充值', 'member:member-wallet:recharge', 11, 0, '人工充值');
INSERT INTO `admin_permission` VALUES (116, '首页订单数', 'otc:order:get-order-num', 66, 0, '首页订单数');
INSERT INTO `admin_permission` VALUES (117, '投票管理', 'system:vote:merge', 8, 0, '新增/修改投票');
INSERT INTO `admin_permission` VALUES (118, '分页查询', 'system:vote:page-query', 8, 0, '分页查询');
INSERT INTO `admin_permission` VALUES (119, 'admin更改密码', 'system:employee:update-password', 8, 0, 'admin更改密码');
INSERT INTO `admin_permission` VALUES (120, '系统公告置顶', 'cms:system-help:top', 18, 0, '系统公告置顶');
INSERT INTO `admin_permission` VALUES (121, '系统广告置顶', 'cms:system-advertise:top', 18, 0, '系统广告置顶');
INSERT INTO `admin_permission` VALUES (122, '公告置顶', 'system:announcement:top', 8, 0, '公告置顶');
INSERT INTO `admin_permission` VALUES (123, '转账地址', 'system:transfer-address:page-query', 8, 0, '转账地址管理    拍币网独有');
INSERT INTO `admin_permission` VALUES (124, '新增/修改转账地址', 'system:transfer-address:merge', 8, 0, '新增/修改转账地址  拍币网独有');
INSERT INTO `admin_permission` VALUES (125, '转账地址详情', 'system:transfer-address:detail', 8, 0, '转账地址详情  拍币网独有');
INSERT INTO `admin_permission` VALUES (126, '批量删除转账地址', 'system:transfer-address:deletes', 8, 0, '批量删除转账地址   拍币网独有');
INSERT INTO `admin_permission` VALUES (128, '分红管理', 'system:dividend:page-query', 8, 0, '分红管理分页查询');
INSERT INTO `admin_permission` VALUES (129, '开始分红', 'system:dividend:start', 8, 0, '开始分红');
INSERT INTO `admin_permission` VALUES (130, '分红手续费', 'system:dividend:fee-query', 8, 0, '分红手续费');
INSERT INTO `admin_permission` VALUES (131, '充币记录', 'finance:member-deposit:page-query', 93, 0, '区块链钱包充币记录');
INSERT INTO `admin_permission` VALUES (132, '人工转账', 'system:coin:transfer', 60, 0, '热钱包转账至冷钱包');
INSERT INTO `admin_permission` VALUES (133, '转入明细', 'system:coin:hot-transfer-record:page-query', 8, 0, '热钱包转入冷钱包记录');
INSERT INTO `admin_permission` VALUES (134, '实名认证配置修改', 'system:member-application-config:merge', 8, 0, '实名认证配置修改');
INSERT INTO `admin_permission` VALUES (135, '实名认证配置详情', 'system:member-application-config:detail', 8, 0, '实名认证配置详情');
INSERT INTO `admin_permission` VALUES (136, '禁用/解禁发布广告', 'member:alter-publish-advertisement-status', 11, 0, '禁用/解禁发布广告 1表示正常');
INSERT INTO `admin_permission` VALUES (137, '禁用/解禁会员账号', 'member:alter-status', 11, 0, '禁用/解禁会员账号 0表示正常');
INSERT INTO `admin_permission` VALUES (138, '推荐会员', 'promotion:member:page-query', 143, 0, '推荐会员分页');
INSERT INTO `admin_permission` VALUES (139, '删除用户', 'system:employee:deletes', 8, 0, '批量删除用户');
INSERT INTO `admin_permission` VALUES (140, '充值管理', 'legal-wallet-recharge', 66, 0, '充值管理分页');
INSERT INTO `admin_permission` VALUES (141, '提币管理', 'legal-wallet-withdraw', 66, 0, '提币管理查询分页');
INSERT INTO `admin_permission` VALUES (142, '是否禁止交易', 'member:alter-transaction-status', 11, 0, '是否禁止交易  1表示正常');
INSERT INTO `admin_permission` VALUES (143, '推荐返佣', 'promotion-------', 0, 11, '推荐返佣');
INSERT INTO `admin_permission` VALUES (144, '新增/修改推荐返佣配置', 'promotion:reward:merge', 143, 0, '新增/修改推荐返佣配置');
INSERT INTO `admin_permission` VALUES (145, '重置会员钱包地址', 'member:member-wallet:reset-address', 11, 0, '重置会员钱包地址');
INSERT INTO `admin_permission` VALUES (146, '佣金参数', 'promotion:reward:page-query', 143, 0, '佣金参数');
INSERT INTO `admin_permission` VALUES (147, '系统信息维护', 'system:data-dictionary', 8, 0, '系统信息管理');
INSERT INTO `admin_permission` VALUES (148, '数据字典添加', 'system:data-dictionary:create', 8, 0, '数据字典添加');
INSERT INTO `admin_permission` VALUES (149, '数据字典修改', 'system:data-dictionary:update', 8, 0, '数据字典修改');
INSERT INTO `admin_permission` VALUES (150, '限时购订单列表', 'activity:order:page-query', 162, 0, '限时购订单列表');
INSERT INTO `admin_permission` VALUES (151, '添加版本信息', 'system:app-revision:create', 8, 0, '添加版本信息');
INSERT INTO `admin_permission` VALUES (152, '更新版本信息', 'system:app-revision:update', 8, 0, '更新版本信息');
INSERT INTO `admin_permission` VALUES (153, '版本信息详情', 'system:app-revision:details', 8, 0, '版本信息详情');
INSERT INTO `admin_permission` VALUES (154, '推荐会员导出', 'promotion:member:out-excel', 143, 0, '推荐会员导出');
INSERT INTO `admin_permission` VALUES (155, '推荐会员明细', 'promotion:member:details', 143, 0, '推荐会员明细');
INSERT INTO `admin_permission` VALUES (156, '测试权限', '测试名称', 18, 0, '描述');
INSERT INTO `admin_permission` VALUES (158, '取消委托', 'exchange:exchange-order:cancel', 18, 0, '取消委托订单');
INSERT INTO `admin_permission` VALUES (159, '法币交易明细', 'finance:otc:order:page-query', 93, 0, '法币交易明细');
INSERT INTO `admin_permission` VALUES (160, '提币明细', 'finance:withdraw-record:page-query:success', 93, 0, '提币明细');
INSERT INTO `admin_permission` VALUES (161, '保证金管理', 'business-auth:manager', 93, 0, '保证金管理');
INSERT INTO `admin_permission` VALUES (162, '限时购管理', 'activity-------', 0, 9, '活动管理');
INSERT INTO `admin_permission` VALUES (164, '签到新增', 'activity:sign:post', 162, 0, '签到新增');
INSERT INTO `admin_permission` VALUES (165, '签到修改', 'activity:sign:put', 162, 0, '签到修改');
INSERT INTO `admin_permission` VALUES (167, '签到管理', 'activity:sign:page-query', 162, 0, '签到分页');
INSERT INTO `admin_permission` VALUES (168, '签到详情', 'activity:sign:id:get', 162, 0, '签到详情');
INSERT INTO `admin_permission` VALUES (169, '签到提前关闭', 'activity:sign:id:early-closing', 162, 0, '签到提前关闭');
INSERT INTO `admin_permission` VALUES (170, '签到记录', 'activity:member-sign-record:page-query', 162, 0, '签到记录');
INSERT INTO `admin_permission` VALUES (171, '财务统计', 'finance:statistics:turnover', 93, 0, '成交量/成交额统计');
INSERT INTO `admin_permission` VALUES (172, '手续费合计', 'finance:statistics:fee', 93, 0, '手续费合计');
INSERT INTO `admin_permission` VALUES (173, '锁定钱包', 'member:member-wallet:lock-wallet', 11, 0, '锁定钱包');
INSERT INTO `admin_permission` VALUES (174, '解锁钱包', 'member:member-wallet:unlock-wallet', 11, 0, '解锁钱包');
INSERT INTO `admin_permission` VALUES (176, '角色删除', 'system:role:deletes', 8, 0, '角色删除');
INSERT INTO `admin_permission` VALUES (177, '保证金管理', 'business:auth:deposit', 0, 12, '保证金管理');
INSERT INTO `admin_permission` VALUES (178, '查询保证金策略', 'business:auth:deposit:page', 177, 0, '查询保证金策略');
INSERT INTO `admin_permission` VALUES (179, '创建保证金策略', 'business:auth:deposit:create', 177, 0, '创建保证金策略');
INSERT INTO `admin_permission` VALUES (180, '修改保证金策略', 'business:auth:deposit:update', 177, 0, '修改保证金策略');
INSERT INTO `admin_permission` VALUES (181, '退保审核', 'business:cancel-apply:check', 66, 0, '退保审核');
INSERT INTO `admin_permission` VALUES (182, '退保管理', 'business:cancel-apply:page-query', 66, 0, '退保申请记录');
INSERT INTO `admin_permission` VALUES (183, '退保用户详情', 'business:cancel-apply:detail', 66, 0, '退保用户详情');
INSERT INTO `admin_permission` VALUES (184, '认证商家', 'business-auth:apply:page-query', 66, 0, '认证商家');
INSERT INTO `admin_permission` VALUES (185, '佣金参数详情', 'promotion:reward:detail', 143, 0, '佣金参数详情');
INSERT INTO `admin_permission` VALUES (186, '认证商家详情', 'business-auth:apply:detail', 66, 0, '认证商家详情');
INSERT INTO `admin_permission` VALUES (187, '币种详情', 'system:coin:detail', 8, 0, '系统管理下币种详情');
INSERT INTO `admin_permission` VALUES (188, '添加交易对', 'exchange:exchange-coin:merge', 60, 0, '添加交易对');
INSERT INTO `admin_permission` VALUES (189, '修改交易对', 'exchange:exchange-coin:alter-rate', 60, 0, '修改交易对');
INSERT INTO `admin_permission` VALUES (190, '更新后台货币', 'system:coin:update', 8, 0, '系统管理下更新后台货币');
INSERT INTO `admin_permission` VALUES (191, '添加用户钱包记录', 'system:coin:newwallet', 8, 0, '系统管理下添加用户钱包记录');
INSERT INTO `admin_permission` VALUES (192, '启动交易引擎', 'exchange:exchange-coin:start-trader', 60, 0, '启动交易引擎');
INSERT INTO `admin_permission` VALUES (193, '停止交易引擎', 'exchange:exchange-coin:stop-trader', 60, 0, '停止交易引擎');
INSERT INTO `admin_permission` VALUES (194, '撤销某交易对委托', 'exchange:exchange-coin:cancel-all-order', 60, 0, '撤销某交易对所有委托单');
INSERT INTO `admin_permission` VALUES (195, '查看交易对盘面', 'exchange:exchange-coin:exchange-overview', 60, 0, '查看交易对盘面');
INSERT INTO `admin_permission` VALUES (196, '活动列表', 'activity:activity:page-query', 162, 0, '活动列表');
INSERT INTO `admin_permission` VALUES (197, '添加活动', 'activity:activity:add', 162, 0, '添加活动');
INSERT INTO `admin_permission` VALUES (198, '修改活动', 'activity:activity:modify', 162, 0, '修改活动');
INSERT INTO `admin_permission` VALUES (199, '活动详情', 'activity:activity:detail', 162, 0, '查看活动详情');
INSERT INTO `admin_permission` VALUES (200, '理财管理', 'newfinancial:product:page-query', 0, 0, '理财管理');
INSERT INTO `admin_permission` VALUES (201, '活动参与详情', 'activity:activity:orderlist', 162, 0, '活动参与详情列表');
INSERT INTO `admin_permission` VALUES (202, '派发活动币', 'activity:activity:distribute', 162, 0, '');
INSERT INTO `admin_permission` VALUES (203, 'CTC管理', 'ctc---------', 0, 6, '法币C2C');
INSERT INTO `admin_permission` VALUES (204, '订单列表', 'ctc:order:page-query', 203, 0, '用户买入卖出列表');
INSERT INTO `admin_permission` VALUES (205, '订单详情', 'ctc:order:order-detail', 203, 0, '订单详情');
INSERT INTO `admin_permission` VALUES (206, '标记付款', 'ctc:order:pay-order', 203, 0, '标记付款');
INSERT INTO `admin_permission` VALUES (207, '完成放币', 'ctc:order:complete-order', 203, 0, '完成放币');

-- ----------------------------
-- Table structure for admin_role
-- ----------------------------
DROP TABLE IF EXISTS `admin_role`;
CREATE TABLE `admin_role`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `role` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `update_time` datetime(0) NULL DEFAULT NULL,
  `update_by` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0',
  `permission` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 67 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_role
-- ----------------------------
INSERT INTO `admin_role` VALUES (1, '系统管理员', '超级管理员', '2023-01-10 03:31:17', 'root', '4000,4001,4002,4003,4004,4005');
INSERT INTO `admin_role` VALUES (61, '外部', '客服', '2023-01-10 03:31:21', 'root', '8000,8001,8002,8003,8004,8005,8006,8007,8008,8009,8010,8011,8012,8013,8014,8015,9000,9001,9002,9003,9004,9005');
INSERT INTO `admin_role` VALUES (64, '', '演示0', '2023-01-10 03:31:24', 'root', '1005,1006,1105,1006,2900,1006,5001,5002,5003');
INSERT INTO `admin_role` VALUES (65, '运营总监', 'test', '2023-01-10 03:31:27', 'root', '1002,1003,1004,1005,1006,1105,1006,2900,1006,3000,3001,3002,3003,3004,3005,4000,4001,4002,4003,4004,4005,5000,5001,5002,5003,5004,5005,6000,6001,6002,6003,6004,6005,7000,7001,7002,7003,7004,7005,8000,8001,8002,8003,8004,8005,8006,8007,8008,8009,8010,8011,8012,8013,8014,8015,9000,9001,9002,9003,9004,9005');
INSERT INTO `admin_role` VALUES (66, NULL, 'AA', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for admin_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `admin_role_permission`;
CREATE TABLE `admin_role_permission`  (
  `role_id` bigint(20) NOT NULL,
  `rule_id` bigint(20) NOT NULL,
  UNIQUE INDEX `UKplesprlvm1sob8nl9yc5rgh3m`(`role_id`, `rule_id`) USING BTREE,
  INDEX `FK52rddd3qje4p49iubt08gplb5`(`role_id`) USING BTREE,
  INDEX `FKqf3fhgl5mjqqb0jeupx7yafh0`(`rule_id`) USING BTREE,
  CONSTRAINT `admin_role_permission_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `admin_role` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `admin_role_permission_ibfk_2` FOREIGN KEY (`rule_id`) REFERENCES `admin_permission` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_role_permission
-- ----------------------------
INSERT INTO `admin_role_permission` VALUES (1, 8);
INSERT INTO `admin_role_permission` VALUES (1, 11);
INSERT INTO `admin_role_permission` VALUES (1, 12);
INSERT INTO `admin_role_permission` VALUES (1, 13);
INSERT INTO `admin_role_permission` VALUES (1, 66);
INSERT INTO `admin_role_permission` VALUES (1, 90);
INSERT INTO `admin_role_permission` VALUES (1, 116);
INSERT INTO `admin_role_permission` VALUES (1, 150);
INSERT INTO `admin_role_permission` VALUES (1, 162);
INSERT INTO `admin_role_permission` VALUES (1, 164);
INSERT INTO `admin_role_permission` VALUES (1, 165);
INSERT INTO `admin_role_permission` VALUES (1, 167);
INSERT INTO `admin_role_permission` VALUES (1, 168);
INSERT INTO `admin_role_permission` VALUES (1, 169);
INSERT INTO `admin_role_permission` VALUES (1, 170);
INSERT INTO `admin_role_permission` VALUES (1, 196);
INSERT INTO `admin_role_permission` VALUES (1, 197);
INSERT INTO `admin_role_permission` VALUES (1, 198);
INSERT INTO `admin_role_permission` VALUES (1, 199);
INSERT INTO `admin_role_permission` VALUES (1, 201);
INSERT INTO `admin_role_permission` VALUES (1, 202);
INSERT INTO `admin_role_permission` VALUES (1, 214);
INSERT INTO `admin_role_permission` VALUES (1, 215);
INSERT INTO `admin_role_permission` VALUES (1, 216);
INSERT INTO `admin_role_permission` VALUES (1, 217);
INSERT INTO `admin_role_permission` VALUES (1, 218);
INSERT INTO `admin_role_permission` VALUES (1, 254);
INSERT INTO `admin_role_permission` VALUES (1, 257);
INSERT INTO `admin_role_permission` VALUES (1, 258);
INSERT INTO `admin_role_permission` VALUES (1, 259);
INSERT INTO `admin_role_permission` VALUES (1, 262);
INSERT INTO `admin_role_permission` VALUES (1, 263);
INSERT INTO `admin_role_permission` VALUES (1, 268);
INSERT INTO `admin_role_permission` VALUES (1, 269);
INSERT INTO `admin_role_permission` VALUES (1, 270);
INSERT INTO `admin_role_permission` VALUES (1, 271);
INSERT INTO `admin_role_permission` VALUES (1, 278);
INSERT INTO `admin_role_permission` VALUES (61, 8);
INSERT INTO `admin_role_permission` VALUES (61, 9);
INSERT INTO `admin_role_permission` VALUES (61, 10);
INSERT INTO `admin_role_permission` VALUES (61, 11);
INSERT INTO `admin_role_permission` VALUES (61, 12);
INSERT INTO `admin_role_permission` VALUES (61, 13);
INSERT INTO `admin_role_permission` VALUES (61, 14);
INSERT INTO `admin_role_permission` VALUES (61, 18);
INSERT INTO `admin_role_permission` VALUES (61, 26);
INSERT INTO `admin_role_permission` VALUES (61, 35);
INSERT INTO `admin_role_permission` VALUES (61, 36);
INSERT INTO `admin_role_permission` VALUES (61, 37);
INSERT INTO `admin_role_permission` VALUES (61, 38);
INSERT INTO `admin_role_permission` VALUES (61, 39);
INSERT INTO `admin_role_permission` VALUES (61, 40);
INSERT INTO `admin_role_permission` VALUES (61, 41);
INSERT INTO `admin_role_permission` VALUES (61, 42);
INSERT INTO `admin_role_permission` VALUES (61, 43);
INSERT INTO `admin_role_permission` VALUES (61, 44);
INSERT INTO `admin_role_permission` VALUES (61, 45);
INSERT INTO `admin_role_permission` VALUES (61, 46);
INSERT INTO `admin_role_permission` VALUES (61, 47);
INSERT INTO `admin_role_permission` VALUES (61, 51);
INSERT INTO `admin_role_permission` VALUES (61, 52);
INSERT INTO `admin_role_permission` VALUES (61, 53);
INSERT INTO `admin_role_permission` VALUES (61, 66);
INSERT INTO `admin_role_permission` VALUES (61, 90);
INSERT INTO `admin_role_permission` VALUES (61, 116);
INSERT INTO `admin_role_permission` VALUES (61, 120);
INSERT INTO `admin_role_permission` VALUES (61, 121);
INSERT INTO `admin_role_permission` VALUES (61, 137);
INSERT INTO `admin_role_permission` VALUES (61, 142);
INSERT INTO `admin_role_permission` VALUES (61, 156);
INSERT INTO `admin_role_permission` VALUES (61, 158);
INSERT INTO `admin_role_permission` VALUES (61, 262);
INSERT INTO `admin_role_permission` VALUES (64, 7);
INSERT INTO `admin_role_permission` VALUES (64, 8);
INSERT INTO `admin_role_permission` VALUES (64, 9);
INSERT INTO `admin_role_permission` VALUES (64, 10);
INSERT INTO `admin_role_permission` VALUES (64, 11);
INSERT INTO `admin_role_permission` VALUES (64, 12);
INSERT INTO `admin_role_permission` VALUES (64, 13);
INSERT INTO `admin_role_permission` VALUES (64, 14);
INSERT INTO `admin_role_permission` VALUES (64, 18);
INSERT INTO `admin_role_permission` VALUES (64, 19);
INSERT INTO `admin_role_permission` VALUES (64, 20);
INSERT INTO `admin_role_permission` VALUES (64, 23);
INSERT INTO `admin_role_permission` VALUES (64, 26);
INSERT INTO `admin_role_permission` VALUES (64, 32);
INSERT INTO `admin_role_permission` VALUES (64, 33);
INSERT INTO `admin_role_permission` VALUES (64, 34);
INSERT INTO `admin_role_permission` VALUES (64, 35);
INSERT INTO `admin_role_permission` VALUES (64, 36);
INSERT INTO `admin_role_permission` VALUES (64, 37);
INSERT INTO `admin_role_permission` VALUES (64, 38);
INSERT INTO `admin_role_permission` VALUES (64, 40);
INSERT INTO `admin_role_permission` VALUES (64, 41);
INSERT INTO `admin_role_permission` VALUES (64, 42);
INSERT INTO `admin_role_permission` VALUES (64, 43);
INSERT INTO `admin_role_permission` VALUES (64, 45);
INSERT INTO `admin_role_permission` VALUES (64, 46);
INSERT INTO `admin_role_permission` VALUES (64, 48);
INSERT INTO `admin_role_permission` VALUES (64, 49);
INSERT INTO `admin_role_permission` VALUES (64, 50);
INSERT INTO `admin_role_permission` VALUES (64, 51);
INSERT INTO `admin_role_permission` VALUES (64, 52);
INSERT INTO `admin_role_permission` VALUES (64, 53);
INSERT INTO `admin_role_permission` VALUES (64, 54);
INSERT INTO `admin_role_permission` VALUES (64, 55);
INSERT INTO `admin_role_permission` VALUES (64, 56);
INSERT INTO `admin_role_permission` VALUES (64, 57);
INSERT INTO `admin_role_permission` VALUES (64, 58);
INSERT INTO `admin_role_permission` VALUES (64, 59);
INSERT INTO `admin_role_permission` VALUES (64, 60);
INSERT INTO `admin_role_permission` VALUES (64, 61);
INSERT INTO `admin_role_permission` VALUES (64, 62);
INSERT INTO `admin_role_permission` VALUES (64, 63);
INSERT INTO `admin_role_permission` VALUES (64, 64);
INSERT INTO `admin_role_permission` VALUES (64, 65);
INSERT INTO `admin_role_permission` VALUES (64, 66);
INSERT INTO `admin_role_permission` VALUES (64, 67);
INSERT INTO `admin_role_permission` VALUES (64, 68);
INSERT INTO `admin_role_permission` VALUES (64, 69);
INSERT INTO `admin_role_permission` VALUES (64, 70);
INSERT INTO `admin_role_permission` VALUES (64, 71);
INSERT INTO `admin_role_permission` VALUES (64, 72);
INSERT INTO `admin_role_permission` VALUES (64, 73);
INSERT INTO `admin_role_permission` VALUES (64, 74);
INSERT INTO `admin_role_permission` VALUES (64, 75);
INSERT INTO `admin_role_permission` VALUES (64, 76);
INSERT INTO `admin_role_permission` VALUES (64, 77);
INSERT INTO `admin_role_permission` VALUES (64, 78);
INSERT INTO `admin_role_permission` VALUES (64, 79);
INSERT INTO `admin_role_permission` VALUES (64, 80);
INSERT INTO `admin_role_permission` VALUES (64, 81);
INSERT INTO `admin_role_permission` VALUES (64, 82);
INSERT INTO `admin_role_permission` VALUES (64, 83);
INSERT INTO `admin_role_permission` VALUES (64, 84);
INSERT INTO `admin_role_permission` VALUES (64, 85);
INSERT INTO `admin_role_permission` VALUES (64, 87);
INSERT INTO `admin_role_permission` VALUES (64, 88);
INSERT INTO `admin_role_permission` VALUES (64, 89);
INSERT INTO `admin_role_permission` VALUES (64, 90);
INSERT INTO `admin_role_permission` VALUES (64, 91);
INSERT INTO `admin_role_permission` VALUES (64, 92);
INSERT INTO `admin_role_permission` VALUES (64, 93);
INSERT INTO `admin_role_permission` VALUES (64, 94);
INSERT INTO `admin_role_permission` VALUES (64, 95);
INSERT INTO `admin_role_permission` VALUES (64, 96);
INSERT INTO `admin_role_permission` VALUES (64, 97);
INSERT INTO `admin_role_permission` VALUES (64, 99);
INSERT INTO `admin_role_permission` VALUES (64, 100);
INSERT INTO `admin_role_permission` VALUES (64, 101);
INSERT INTO `admin_role_permission` VALUES (64, 102);
INSERT INTO `admin_role_permission` VALUES (64, 103);
INSERT INTO `admin_role_permission` VALUES (64, 104);
INSERT INTO `admin_role_permission` VALUES (64, 105);
INSERT INTO `admin_role_permission` VALUES (64, 106);
INSERT INTO `admin_role_permission` VALUES (64, 108);
INSERT INTO `admin_role_permission` VALUES (64, 112);
INSERT INTO `admin_role_permission` VALUES (64, 114);
INSERT INTO `admin_role_permission` VALUES (64, 115);
INSERT INTO `admin_role_permission` VALUES (64, 116);
INSERT INTO `admin_role_permission` VALUES (64, 117);
INSERT INTO `admin_role_permission` VALUES (64, 118);
INSERT INTO `admin_role_permission` VALUES (64, 119);
INSERT INTO `admin_role_permission` VALUES (64, 120);
INSERT INTO `admin_role_permission` VALUES (64, 121);
INSERT INTO `admin_role_permission` VALUES (64, 122);
INSERT INTO `admin_role_permission` VALUES (64, 123);
INSERT INTO `admin_role_permission` VALUES (64, 124);
INSERT INTO `admin_role_permission` VALUES (64, 125);
INSERT INTO `admin_role_permission` VALUES (64, 126);
INSERT INTO `admin_role_permission` VALUES (64, 128);
INSERT INTO `admin_role_permission` VALUES (64, 129);
INSERT INTO `admin_role_permission` VALUES (64, 130);
INSERT INTO `admin_role_permission` VALUES (64, 131);
INSERT INTO `admin_role_permission` VALUES (64, 132);
INSERT INTO `admin_role_permission` VALUES (64, 133);
INSERT INTO `admin_role_permission` VALUES (64, 134);
INSERT INTO `admin_role_permission` VALUES (64, 135);
INSERT INTO `admin_role_permission` VALUES (64, 136);
INSERT INTO `admin_role_permission` VALUES (64, 137);
INSERT INTO `admin_role_permission` VALUES (64, 138);
INSERT INTO `admin_role_permission` VALUES (64, 140);
INSERT INTO `admin_role_permission` VALUES (64, 141);
INSERT INTO `admin_role_permission` VALUES (64, 142);
INSERT INTO `admin_role_permission` VALUES (64, 143);
INSERT INTO `admin_role_permission` VALUES (64, 144);
INSERT INTO `admin_role_permission` VALUES (64, 145);
INSERT INTO `admin_role_permission` VALUES (64, 146);
INSERT INTO `admin_role_permission` VALUES (64, 147);
INSERT INTO `admin_role_permission` VALUES (64, 148);
INSERT INTO `admin_role_permission` VALUES (64, 149);
INSERT INTO `admin_role_permission` VALUES (64, 150);
INSERT INTO `admin_role_permission` VALUES (64, 151);
INSERT INTO `admin_role_permission` VALUES (64, 152);
INSERT INTO `admin_role_permission` VALUES (64, 153);
INSERT INTO `admin_role_permission` VALUES (64, 154);
INSERT INTO `admin_role_permission` VALUES (64, 155);
INSERT INTO `admin_role_permission` VALUES (64, 156);
INSERT INTO `admin_role_permission` VALUES (64, 158);
INSERT INTO `admin_role_permission` VALUES (64, 159);
INSERT INTO `admin_role_permission` VALUES (64, 160);
INSERT INTO `admin_role_permission` VALUES (64, 161);
INSERT INTO `admin_role_permission` VALUES (64, 162);
INSERT INTO `admin_role_permission` VALUES (64, 164);
INSERT INTO `admin_role_permission` VALUES (64, 165);
INSERT INTO `admin_role_permission` VALUES (64, 167);
INSERT INTO `admin_role_permission` VALUES (64, 168);
INSERT INTO `admin_role_permission` VALUES (64, 169);
INSERT INTO `admin_role_permission` VALUES (64, 170);
INSERT INTO `admin_role_permission` VALUES (64, 171);
INSERT INTO `admin_role_permission` VALUES (64, 172);
INSERT INTO `admin_role_permission` VALUES (64, 173);
INSERT INTO `admin_role_permission` VALUES (64, 174);
INSERT INTO `admin_role_permission` VALUES (64, 177);
INSERT INTO `admin_role_permission` VALUES (64, 178);
INSERT INTO `admin_role_permission` VALUES (64, 179);
INSERT INTO `admin_role_permission` VALUES (64, 180);
INSERT INTO `admin_role_permission` VALUES (64, 181);
INSERT INTO `admin_role_permission` VALUES (64, 182);
INSERT INTO `admin_role_permission` VALUES (64, 183);
INSERT INTO `admin_role_permission` VALUES (64, 184);
INSERT INTO `admin_role_permission` VALUES (64, 185);
INSERT INTO `admin_role_permission` VALUES (64, 186);
INSERT INTO `admin_role_permission` VALUES (64, 187);
INSERT INTO `admin_role_permission` VALUES (64, 188);
INSERT INTO `admin_role_permission` VALUES (64, 189);
INSERT INTO `admin_role_permission` VALUES (64, 190);
INSERT INTO `admin_role_permission` VALUES (64, 191);
INSERT INTO `admin_role_permission` VALUES (64, 192);
INSERT INTO `admin_role_permission` VALUES (64, 193);
INSERT INTO `admin_role_permission` VALUES (64, 194);
INSERT INTO `admin_role_permission` VALUES (64, 195);
INSERT INTO `admin_role_permission` VALUES (64, 196);
INSERT INTO `admin_role_permission` VALUES (64, 197);
INSERT INTO `admin_role_permission` VALUES (64, 198);
INSERT INTO `admin_role_permission` VALUES (64, 199);
INSERT INTO `admin_role_permission` VALUES (64, 200);
INSERT INTO `admin_role_permission` VALUES (64, 201);
INSERT INTO `admin_role_permission` VALUES (64, 202);
INSERT INTO `admin_role_permission` VALUES (64, 203);
INSERT INTO `admin_role_permission` VALUES (64, 204);
INSERT INTO `admin_role_permission` VALUES (64, 205);
INSERT INTO `admin_role_permission` VALUES (64, 206);
INSERT INTO `admin_role_permission` VALUES (64, 207);
INSERT INTO `admin_role_permission` VALUES (64, 208);
INSERT INTO `admin_role_permission` VALUES (64, 209);
INSERT INTO `admin_role_permission` VALUES (64, 210);
INSERT INTO `admin_role_permission` VALUES (64, 211);
INSERT INTO `admin_role_permission` VALUES (64, 212);
INSERT INTO `admin_role_permission` VALUES (64, 213);
INSERT INTO `admin_role_permission` VALUES (64, 214);
INSERT INTO `admin_role_permission` VALUES (64, 215);
INSERT INTO `admin_role_permission` VALUES (64, 216);
INSERT INTO `admin_role_permission` VALUES (64, 217);
INSERT INTO `admin_role_permission` VALUES (64, 218);
INSERT INTO `admin_role_permission` VALUES (64, 219);
INSERT INTO `admin_role_permission` VALUES (64, 220);
INSERT INTO `admin_role_permission` VALUES (64, 221);
INSERT INTO `admin_role_permission` VALUES (64, 222);
INSERT INTO `admin_role_permission` VALUES (64, 223);
INSERT INTO `admin_role_permission` VALUES (64, 224);
INSERT INTO `admin_role_permission` VALUES (64, 225);
INSERT INTO `admin_role_permission` VALUES (64, 226);
INSERT INTO `admin_role_permission` VALUES (64, 227);
INSERT INTO `admin_role_permission` VALUES (64, 228);
INSERT INTO `admin_role_permission` VALUES (64, 229);
INSERT INTO `admin_role_permission` VALUES (64, 230);
INSERT INTO `admin_role_permission` VALUES (64, 231);
INSERT INTO `admin_role_permission` VALUES (64, 232);
INSERT INTO `admin_role_permission` VALUES (64, 233);
INSERT INTO `admin_role_permission` VALUES (64, 234);
INSERT INTO `admin_role_permission` VALUES (64, 235);
INSERT INTO `admin_role_permission` VALUES (64, 236);
INSERT INTO `admin_role_permission` VALUES (64, 237);
INSERT INTO `admin_role_permission` VALUES (64, 238);
INSERT INTO `admin_role_permission` VALUES (64, 239);
INSERT INTO `admin_role_permission` VALUES (64, 240);
INSERT INTO `admin_role_permission` VALUES (64, 241);
INSERT INTO `admin_role_permission` VALUES (64, 242);
INSERT INTO `admin_role_permission` VALUES (64, 243);
INSERT INTO `admin_role_permission` VALUES (64, 244);
INSERT INTO `admin_role_permission` VALUES (64, 245);
INSERT INTO `admin_role_permission` VALUES (64, 246);
INSERT INTO `admin_role_permission` VALUES (64, 247);
INSERT INTO `admin_role_permission` VALUES (64, 248);
INSERT INTO `admin_role_permission` VALUES (64, 249);
INSERT INTO `admin_role_permission` VALUES (64, 250);
INSERT INTO `admin_role_permission` VALUES (64, 251);
INSERT INTO `admin_role_permission` VALUES (64, 252);
INSERT INTO `admin_role_permission` VALUES (64, 253);
INSERT INTO `admin_role_permission` VALUES (64, 254);
INSERT INTO `admin_role_permission` VALUES (64, 255);
INSERT INTO `admin_role_permission` VALUES (64, 262);
INSERT INTO `admin_role_permission` VALUES (65, 2);
INSERT INTO `admin_role_permission` VALUES (65, 3);
INSERT INTO `admin_role_permission` VALUES (65, 4);
INSERT INTO `admin_role_permission` VALUES (65, 5);
INSERT INTO `admin_role_permission` VALUES (65, 6);
INSERT INTO `admin_role_permission` VALUES (65, 7);
INSERT INTO `admin_role_permission` VALUES (65, 8);
INSERT INTO `admin_role_permission` VALUES (65, 9);
INSERT INTO `admin_role_permission` VALUES (65, 10);
INSERT INTO `admin_role_permission` VALUES (65, 18);
INSERT INTO `admin_role_permission` VALUES (65, 19);
INSERT INTO `admin_role_permission` VALUES (65, 20);
INSERT INTO `admin_role_permission` VALUES (65, 23);
INSERT INTO `admin_role_permission` VALUES (65, 26);
INSERT INTO `admin_role_permission` VALUES (65, 27);
INSERT INTO `admin_role_permission` VALUES (65, 28);
INSERT INTO `admin_role_permission` VALUES (65, 29);
INSERT INTO `admin_role_permission` VALUES (65, 30);
INSERT INTO `admin_role_permission` VALUES (65, 31);
INSERT INTO `admin_role_permission` VALUES (65, 32);
INSERT INTO `admin_role_permission` VALUES (65, 33);
INSERT INTO `admin_role_permission` VALUES (65, 34);
INSERT INTO `admin_role_permission` VALUES (65, 35);
INSERT INTO `admin_role_permission` VALUES (65, 36);
INSERT INTO `admin_role_permission` VALUES (65, 37);
INSERT INTO `admin_role_permission` VALUES (65, 38);
INSERT INTO `admin_role_permission` VALUES (65, 39);
INSERT INTO `admin_role_permission` VALUES (65, 40);
INSERT INTO `admin_role_permission` VALUES (65, 41);
INSERT INTO `admin_role_permission` VALUES (65, 42);
INSERT INTO `admin_role_permission` VALUES (65, 43);
INSERT INTO `admin_role_permission` VALUES (65, 44);
INSERT INTO `admin_role_permission` VALUES (65, 45);
INSERT INTO `admin_role_permission` VALUES (65, 49);
INSERT INTO `admin_role_permission` VALUES (65, 54);
INSERT INTO `admin_role_permission` VALUES (65, 55);
INSERT INTO `admin_role_permission` VALUES (65, 56);
INSERT INTO `admin_role_permission` VALUES (65, 57);
INSERT INTO `admin_role_permission` VALUES (65, 58);
INSERT INTO `admin_role_permission` VALUES (65, 59);
INSERT INTO `admin_role_permission` VALUES (65, 60);
INSERT INTO `admin_role_permission` VALUES (65, 61);
INSERT INTO `admin_role_permission` VALUES (65, 62);
INSERT INTO `admin_role_permission` VALUES (65, 63);
INSERT INTO `admin_role_permission` VALUES (65, 64);
INSERT INTO `admin_role_permission` VALUES (65, 65);
INSERT INTO `admin_role_permission` VALUES (65, 66);
INSERT INTO `admin_role_permission` VALUES (65, 67);
INSERT INTO `admin_role_permission` VALUES (65, 68);
INSERT INTO `admin_role_permission` VALUES (65, 69);
INSERT INTO `admin_role_permission` VALUES (65, 70);
INSERT INTO `admin_role_permission` VALUES (65, 71);
INSERT INTO `admin_role_permission` VALUES (65, 72);
INSERT INTO `admin_role_permission` VALUES (65, 73);
INSERT INTO `admin_role_permission` VALUES (65, 74);
INSERT INTO `admin_role_permission` VALUES (65, 75);
INSERT INTO `admin_role_permission` VALUES (65, 76);
INSERT INTO `admin_role_permission` VALUES (65, 77);
INSERT INTO `admin_role_permission` VALUES (65, 78);
INSERT INTO `admin_role_permission` VALUES (65, 79);
INSERT INTO `admin_role_permission` VALUES (65, 80);
INSERT INTO `admin_role_permission` VALUES (65, 81);
INSERT INTO `admin_role_permission` VALUES (65, 82);
INSERT INTO `admin_role_permission` VALUES (65, 83);
INSERT INTO `admin_role_permission` VALUES (65, 84);
INSERT INTO `admin_role_permission` VALUES (65, 85);
INSERT INTO `admin_role_permission` VALUES (65, 86);
INSERT INTO `admin_role_permission` VALUES (65, 87);
INSERT INTO `admin_role_permission` VALUES (65, 88);
INSERT INTO `admin_role_permission` VALUES (65, 89);
INSERT INTO `admin_role_permission` VALUES (65, 90);
INSERT INTO `admin_role_permission` VALUES (65, 92);
INSERT INTO `admin_role_permission` VALUES (65, 93);
INSERT INTO `admin_role_permission` VALUES (65, 94);
INSERT INTO `admin_role_permission` VALUES (65, 95);
INSERT INTO `admin_role_permission` VALUES (65, 96);
INSERT INTO `admin_role_permission` VALUES (65, 97);
INSERT INTO `admin_role_permission` VALUES (65, 98);
INSERT INTO `admin_role_permission` VALUES (65, 99);
INSERT INTO `admin_role_permission` VALUES (65, 100);
INSERT INTO `admin_role_permission` VALUES (65, 101);
INSERT INTO `admin_role_permission` VALUES (65, 102);
INSERT INTO `admin_role_permission` VALUES (65, 103);
INSERT INTO `admin_role_permission` VALUES (65, 104);
INSERT INTO `admin_role_permission` VALUES (65, 105);
INSERT INTO `admin_role_permission` VALUES (65, 106);
INSERT INTO `admin_role_permission` VALUES (65, 107);
INSERT INTO `admin_role_permission` VALUES (65, 108);
INSERT INTO `admin_role_permission` VALUES (65, 109);
INSERT INTO `admin_role_permission` VALUES (65, 110);
INSERT INTO `admin_role_permission` VALUES (65, 111);
INSERT INTO `admin_role_permission` VALUES (65, 112);
INSERT INTO `admin_role_permission` VALUES (65, 113);
INSERT INTO `admin_role_permission` VALUES (65, 114);
INSERT INTO `admin_role_permission` VALUES (65, 116);
INSERT INTO `admin_role_permission` VALUES (65, 117);
INSERT INTO `admin_role_permission` VALUES (65, 118);
INSERT INTO `admin_role_permission` VALUES (65, 119);
INSERT INTO `admin_role_permission` VALUES (65, 120);
INSERT INTO `admin_role_permission` VALUES (65, 121);
INSERT INTO `admin_role_permission` VALUES (65, 122);
INSERT INTO `admin_role_permission` VALUES (65, 123);
INSERT INTO `admin_role_permission` VALUES (65, 124);
INSERT INTO `admin_role_permission` VALUES (65, 125);
INSERT INTO `admin_role_permission` VALUES (65, 126);
INSERT INTO `admin_role_permission` VALUES (65, 128);
INSERT INTO `admin_role_permission` VALUES (65, 129);
INSERT INTO `admin_role_permission` VALUES (65, 130);
INSERT INTO `admin_role_permission` VALUES (65, 131);
INSERT INTO `admin_role_permission` VALUES (65, 132);
INSERT INTO `admin_role_permission` VALUES (65, 133);
INSERT INTO `admin_role_permission` VALUES (65, 134);
INSERT INTO `admin_role_permission` VALUES (65, 135);
INSERT INTO `admin_role_permission` VALUES (65, 138);
INSERT INTO `admin_role_permission` VALUES (65, 139);
INSERT INTO `admin_role_permission` VALUES (65, 140);
INSERT INTO `admin_role_permission` VALUES (65, 141);
INSERT INTO `admin_role_permission` VALUES (65, 143);
INSERT INTO `admin_role_permission` VALUES (65, 144);
INSERT INTO `admin_role_permission` VALUES (65, 146);
INSERT INTO `admin_role_permission` VALUES (65, 147);
INSERT INTO `admin_role_permission` VALUES (65, 148);
INSERT INTO `admin_role_permission` VALUES (65, 149);
INSERT INTO `admin_role_permission` VALUES (65, 150);
INSERT INTO `admin_role_permission` VALUES (65, 151);
INSERT INTO `admin_role_permission` VALUES (65, 152);
INSERT INTO `admin_role_permission` VALUES (65, 153);
INSERT INTO `admin_role_permission` VALUES (65, 154);
INSERT INTO `admin_role_permission` VALUES (65, 155);
INSERT INTO `admin_role_permission` VALUES (65, 156);
INSERT INTO `admin_role_permission` VALUES (65, 158);
INSERT INTO `admin_role_permission` VALUES (65, 159);
INSERT INTO `admin_role_permission` VALUES (65, 160);
INSERT INTO `admin_role_permission` VALUES (65, 161);
INSERT INTO `admin_role_permission` VALUES (65, 162);
INSERT INTO `admin_role_permission` VALUES (65, 164);
INSERT INTO `admin_role_permission` VALUES (65, 165);
INSERT INTO `admin_role_permission` VALUES (65, 167);
INSERT INTO `admin_role_permission` VALUES (65, 168);
INSERT INTO `admin_role_permission` VALUES (65, 169);
INSERT INTO `admin_role_permission` VALUES (65, 170);
INSERT INTO `admin_role_permission` VALUES (65, 171);
INSERT INTO `admin_role_permission` VALUES (65, 172);
INSERT INTO `admin_role_permission` VALUES (65, 176);
INSERT INTO `admin_role_permission` VALUES (65, 177);
INSERT INTO `admin_role_permission` VALUES (65, 178);
INSERT INTO `admin_role_permission` VALUES (65, 179);
INSERT INTO `admin_role_permission` VALUES (65, 180);
INSERT INTO `admin_role_permission` VALUES (65, 181);
INSERT INTO `admin_role_permission` VALUES (65, 182);
INSERT INTO `admin_role_permission` VALUES (65, 183);
INSERT INTO `admin_role_permission` VALUES (65, 184);
INSERT INTO `admin_role_permission` VALUES (65, 185);
INSERT INTO `admin_role_permission` VALUES (65, 186);
INSERT INTO `admin_role_permission` VALUES (65, 187);
INSERT INTO `admin_role_permission` VALUES (65, 188);
INSERT INTO `admin_role_permission` VALUES (65, 189);
INSERT INTO `admin_role_permission` VALUES (65, 190);
INSERT INTO `admin_role_permission` VALUES (65, 191);
INSERT INTO `admin_role_permission` VALUES (65, 192);
INSERT INTO `admin_role_permission` VALUES (65, 193);
INSERT INTO `admin_role_permission` VALUES (65, 194);
INSERT INTO `admin_role_permission` VALUES (65, 195);
INSERT INTO `admin_role_permission` VALUES (65, 196);
INSERT INTO `admin_role_permission` VALUES (65, 197);
INSERT INTO `admin_role_permission` VALUES (65, 198);
INSERT INTO `admin_role_permission` VALUES (65, 199);
INSERT INTO `admin_role_permission` VALUES (65, 201);
INSERT INTO `admin_role_permission` VALUES (65, 202);
INSERT INTO `admin_role_permission` VALUES (65, 203);
INSERT INTO `admin_role_permission` VALUES (65, 204);
INSERT INTO `admin_role_permission` VALUES (65, 205);
INSERT INTO `admin_role_permission` VALUES (65, 206);
INSERT INTO `admin_role_permission` VALUES (65, 207);
INSERT INTO `admin_role_permission` VALUES (65, 208);
INSERT INTO `admin_role_permission` VALUES (65, 209);
INSERT INTO `admin_role_permission` VALUES (65, 210);
INSERT INTO `admin_role_permission` VALUES (65, 211);
INSERT INTO `admin_role_permission` VALUES (65, 212);
INSERT INTO `admin_role_permission` VALUES (65, 213);
INSERT INTO `admin_role_permission` VALUES (65, 214);
INSERT INTO `admin_role_permission` VALUES (65, 215);
INSERT INTO `admin_role_permission` VALUES (65, 216);
INSERT INTO `admin_role_permission` VALUES (65, 217);
INSERT INTO `admin_role_permission` VALUES (65, 218);
INSERT INTO `admin_role_permission` VALUES (65, 219);
INSERT INTO `admin_role_permission` VALUES (65, 220);
INSERT INTO `admin_role_permission` VALUES (65, 221);
INSERT INTO `admin_role_permission` VALUES (65, 222);
INSERT INTO `admin_role_permission` VALUES (65, 223);
INSERT INTO `admin_role_permission` VALUES (65, 224);
INSERT INTO `admin_role_permission` VALUES (65, 225);
INSERT INTO `admin_role_permission` VALUES (65, 226);
INSERT INTO `admin_role_permission` VALUES (65, 227);
INSERT INTO `admin_role_permission` VALUES (65, 228);
INSERT INTO `admin_role_permission` VALUES (65, 229);
INSERT INTO `admin_role_permission` VALUES (65, 230);
INSERT INTO `admin_role_permission` VALUES (65, 231);
INSERT INTO `admin_role_permission` VALUES (65, 232);
INSERT INTO `admin_role_permission` VALUES (65, 233);
INSERT INTO `admin_role_permission` VALUES (65, 234);
INSERT INTO `admin_role_permission` VALUES (65, 235);
INSERT INTO `admin_role_permission` VALUES (65, 236);
INSERT INTO `admin_role_permission` VALUES (65, 237);
INSERT INTO `admin_role_permission` VALUES (65, 238);
INSERT INTO `admin_role_permission` VALUES (65, 239);
INSERT INTO `admin_role_permission` VALUES (65, 240);
INSERT INTO `admin_role_permission` VALUES (65, 241);
INSERT INTO `admin_role_permission` VALUES (65, 242);
INSERT INTO `admin_role_permission` VALUES (65, 243);
INSERT INTO `admin_role_permission` VALUES (65, 244);
INSERT INTO `admin_role_permission` VALUES (65, 245);
INSERT INTO `admin_role_permission` VALUES (65, 246);
INSERT INTO `admin_role_permission` VALUES (65, 247);
INSERT INTO `admin_role_permission` VALUES (65, 248);
INSERT INTO `admin_role_permission` VALUES (65, 249);
INSERT INTO `admin_role_permission` VALUES (65, 250);
INSERT INTO `admin_role_permission` VALUES (65, 251);
INSERT INTO `admin_role_permission` VALUES (65, 252);
INSERT INTO `admin_role_permission` VALUES (65, 254);
INSERT INTO `admin_role_permission` VALUES (65, 255);
INSERT INTO `admin_role_permission` VALUES (65, 256);
INSERT INTO `admin_role_permission` VALUES (65, 257);
INSERT INTO `admin_role_permission` VALUES (65, 258);
INSERT INTO `admin_role_permission` VALUES (65, 259);
INSERT INTO `admin_role_permission` VALUES (65, 262);
INSERT INTO `admin_role_permission` VALUES (65, 263);
INSERT INTO `admin_role_permission` VALUES (65, 264);

-- ----------------------------
-- Table structure for announcement
-- ----------------------------
DROP TABLE IF EXISTS `announcement`;
CREATE TABLE `announcement`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `img_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `is_show` bit(1) NULL DEFAULT b'1',
  `is_top` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT 1,
  `title` varchar(600) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `lang` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `announcement_classification` int(11) NOT NULL,
  `admin_id` int(11) NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT NULL,
  `username` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_date` datetime(0) NULL DEFAULT NULL,
  `update_by` int(11) NULL DEFAULT NULL,
  `update_date` datetime(0) NULL DEFAULT NULL,
  `create_by` int(11) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1135 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of announcement
-- ----------------------------
INSERT INTO `announcement` VALUES (1115, '<p style=\"text-indent: 2em;\"><u>一、如何下载RCEcoin App？</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>方法一：官网扫码下载RCEcoin App</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>点击RCEcoin官网右上角下载图标，用手机浏览器扫描出现的二维码，点击【本地下载】—【普通下载】或者【下载】，然后根据提示完成下载、安装。</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>方法二：通过链接下载RCEcoin App</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>你也可以任意选择以下链接复制到浏览器中打开，然后完成下载、安装。</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>http://www.RCEcoin.com</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>注：</u></p><p style=\"text-indent: 2em;\"><u>• 如果遇到下载链接打不开，可以更换一下浏览器和切换网络后尝试。</u></p><p style=\"text-indent: 2em;\"><u>• 如果官方链接出现无法使用的情况，可以联系官方客服获取新的下载链接。</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>二、下载后无法安装怎么办？</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>一些安卓手机在完成App 安装包下载之后，可能会出现 “安全风险”、“病毒风险” 等提示而无法完成安装，您可以参照以下方法完成安装。</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>1、华为手机安卓版</u></p><p style=\"text-indent: 2em;\"><u>点允许继续安装，不要移入管控，按照提示步骤完成安装。</u></p><p style=\"text-indent: 2em;\"><u>2、小米手机</u></p><p style=\"text-indent: 2em;\"><u>在安装页面，点击右上角设置—开启【安全守护】，然后完成安装。</u></p><p style=\"text-indent: 2em;\"><u>3、OPPO 手机</u></p><p style=\"text-indent: 2em;\"><u>在 OPPO 手机管家【支付保护】，关闭所有软件的保护，然后完成安装</u></p><p style=\"text-indent: 2em;\"><u>4、电信网络</u></p><p style=\"text-indent: 2em;\"><u>电信网络下，您可以打开飞行模式，用 WiFi 完成下载安装RCEcoin App。</u></p><p style=\"text-indent: 2em;\"><br></p><p style=\"text-indent: 2em;\"><u>5、其他方法</u></p><p style=\"text-indent: 2em;\"><u>其他品牌 / 类型的安卓手机，可以尝试以下方法安装RCEcoin App。</u></p><p style=\"text-indent: 2em;\"><u>• 关闭网络、蓝牙，使用夸克浏览器或手机自带的浏览器下载安装，在设置那里把病毒改成 360 等；</u></p><p style=\"text-indent: 2em;\"><u>• 设置—【应用和通知】—【权限管理】—【安全和隐私】—【应用锁】—【信任此应用】—再登录，就不再出现 “风险” 提示。</u></p><p style=\"text-indent: 2em;\"><u>• 下载好了RCEcoin App 安装包，把数据流量都关掉再安装。</u></p>', '2025-03-30 22:14:38', NULL, b'1', NULL, 1, 'Android版APP下载安装&教程', 'zh', 2, NULL, NULL, NULL, '2025-03-03 08:58:03', 1, '2025-03-30 22:14:38', 1);
INSERT INTO `announcement` VALUES (1117, '<p>Rhino Comprehensive Exchange安全稳定运营数字资产交易所两年有余，管理资产规模超过20亿美金，服务上百万用户，专业分布式架构和防DDOS攻击系统， 90%以上数字资产存储多重签名冷钱包，作为全球领先的数字金融服务商，Rhino Comprehensive Exchange一直秉承为用户提供安全可信赖的服务理念，以“诚信+务实”作为团队的行为准则，高效的风控校验系统和人机多项风控，大幅提高系统的安全性、稳定性与扩展性，最大限度保护用户的资产安全。</p>', '2025-03-30 22:06:18', '', b'1', NULL, 1, '资产存放在RCE是否安全', 'zh', 1, NULL, NULL, NULL, '2025-03-30 19:07:26', 1, '2025-03-30 22:06:18', 1);
INSERT INTO `announcement` VALUES (1118, '<p>检查电脑是否中了病毒或者木马的步骤：</p><p><br></p><p>1.浏览器隐身窗口模式登录Rhino Comprehensive Exchange，为检查充值/提现地址是否正确做准备。</p><p><br></p><p>Chrome(Ctrl+Shift+N)打开新的隐身窗</p><p>2.将一个正确的提现地址记录在记事本，然后试着将该地址粘贴到地址栏，检查地址栏显示的地址和记事本上的地址是否相同。</p><p><br></p><p>3.下载Rhino Comprehensive ExchangeAPP,对比APP的充值/提现地址是否与Web端的地址是否一致。如果经检查发现地址不同，则说明您的电脑很可能是中了病毒或者木马。</p><p><br></p><p>有如下建议：</p><p><br></p><p>安装杀毒软件，定期查杀木马病毒；</p><p>更新系统补丁；</p><p>不要点击来路不明的文件；</p><p>绑定谷歌身份验证器，具体方法点击这里；</p><p>请使用专业的密码管理工具比如1 password；</p><p>遇到账号异常情况请及时反馈到客服，客服会针对您的问题给予相应的解决办法；</p><p>浏览器尽量使用Chrome(谷歌浏览器)，并升级到最高版本；</p><p>卸载插件或者未知的第三方软件；</p><p>极端情况下，可能要格式化硬盘重装操作系统；</p><p>寻求计算机安全专家的支持服务。</p>', '2025-03-30 22:07:46', '', b'1', NULL, 1, '防病毒木马指南', 'zh', 1, NULL, NULL, NULL, '2025-03-30 22:07:46', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1119, '<p>密码</p><p>密码最好设置得复杂且唯一，长度至少8位，密码建议包含大写小写字母、数字或特殊符号，且无明显规律，最好不要包含您的姓名、邮箱名、您的生日、手机等易被他人获取的信息，例如：lihong、123456、qwerty 、rebii123、abc123等都是不建议使用的密码，例如：W@ng32#4ef 或 iehie8#We12 或 Uith!3Le4.Oa 等都是建议使用的密码格式，您也可以通过周期性地更换密码（每三个月更换一次）来增强账户的安全性，每次更换的密码最好完全不一样，建议您使用密码管理器1 Password或者Last Pass来记录和管理密码。</p><p><br></p><p>另外，绝对不要向他人泄露您的密码，Rhino Comprehensive Exchange平台客服也绝对不会向您索要密码。</p><p><br></p><p>双重身份验证</p><p><br></p><p>建议您绑定谷歌身份验证器，谷歌身份验证器，即Google Authenticator，是谷歌推出的一款动态口令工具，您需要用手机，扫描Rhino Comprehensive Exchange提供的条形码或者输入密钥。添加完成后身份验证器上每过十几秒就会生成一个有效的6位的验证码，绑定成功后，每次登录Rhino Comprehensive Exchange都需要输入谷歌身份验证器上显示的6位验证码。</p><p><br></p><p>点击这里查看谷歌身份验证器的设置和使用方法。</p><p><br></p><p>注意钓鱼</p><p><br></p><p>留心伪冒成Rhino Comprehensive Exchange发来的邮件，尽量不要点击邮件里面链接或者附件，登录Rhino Comprehensive Exchange账户前务必确认链接是Rhino Comprehensive Exchange官方网址：rce.com绝对不会向您索要您的密码、短信或邮箱验证码，以及谷歌验证码。</p>', '2025-03-30 22:09:55', '', b'1', NULL, 1, '如何加强账户安全？', 'zh', 1, NULL, NULL, NULL, '2025-03-30 22:09:55', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1120, '<p>不同银行/支付机构有他们的风控系统，有时会提供信息供您参考，请您按照提示仔细判断。</p>', '2025-03-30 22:10:36', '', b'1', NULL, 1, '转账时，提示对方账户有风险', 'zh', 1, NULL, NULL, NULL, '2025-03-30 22:10:36', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1121, '<p>如未在支付历史记录中找到好友转入的资金，通过以下步骤，即可追踪资金。</p><p>请注意，Rhino Comprehensive Exchange支付资金会入账到个人现货钱包。请先查看现货钱包，确认是否已入账。</p><p><br></p><p>1.要求付款方提供付款详情截图</p><p>付款方点击[支付] - [转账记录]-[付款记录]，即可找到交易详情。</p><p><br></p><p>2.查看付款详情</p><p><br></p><p>如付款详情里的支付状态为“成功”，而个人资金钱包中仍找不到该笔资金，请核实收款方地址是否与个人提供的信息相符。</p><p><br></p><p>免责声明：</p><p>使用Rhino Comprehensive Exchange支付及其相关服务的风险由您自行承担。我们仅承担处理加密货币交易责任。除非法律另有规定，否则所有款项一经完成即为最终付款。Rhino Comprehensive Exchange平台既无权利，也无义务解决支付完成后的任何纠纷。除非法律或Rhino Comprehensive Exchange支付使用条款另有要求，否则Rhino Comprehensive Exchange或商户不会对您因付款或使用Rhino Comprehensive Exchange支付而造成的损失负责。</p>', '2025-03-30 22:11:55', '', b'1', NULL, 1, '为什么我尚未收到来自RCE支付的数字货币', 'zh', 1, NULL, NULL, NULL, '2025-03-30 22:11:55', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1122, '<p>（一）修改登录密码</p><p>1.网页端：</p><p>①进入RCEcoin网页，右上角点击登录，再选择“忘记密码”。</p><p>②输入需要找回密码的账户，点击下一步进行验证；</p><p>③获取验证码并填写，点击确定；</p><p>④填写新密码、确认密码，点击提交；</p><p>⑤提示修改成功；</p><p>⑥登录账户状态下 — 选择账户安全，找到登陆密码，点击修改；</p><p>⑦需输入旧密码，以及需要设置的新密码和确认新密码，点击确认修改即可；</p><p>（二）修改资金密码</p><p>注意：如果忘记当前资金密码需要重置资金密码时必须要在网页端操作。</p><p>1.网页端：</p><p>①网页端修改资金密码：登录账户—选择账号中心-密码管理；</p><p>②需输入旧密码，以及需要设置的新密码和确认新密码，点击确认修改即可；</p><p>2.手机APP版（记住原资金密码情况下）</p><p>①手机版修改资金密码：登录账户—点击个人头像</p><p>②点击“安全中心”，选择资金密码；</p><p>③按步骤输入修改信息，修改好点击确定即可；</p>', '2025-03-30 22:15:41', '', b'1', NULL, 1, '如何修改登录密码/资金密码', 'zh', 2, NULL, NULL, NULL, '2025-03-30 22:15:41', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1123, '<p>&lt;h3&gt;搜索功能说明&lt;/h3&gt;&lt;p&gt;1. 点击顶部搜索框&lt;/p&gt;&lt;p&gt;2. 输入关键词&lt;/p&gt;&lt;p&gt;3. 查看搜索结果&lt;/p&gt;</p>', '2025-03-30 22:16:36', '', b'1', NULL, 1, '如何使用搜索功能?', 'zh', 2, NULL, NULL, NULL, '2025-03-30 22:16:36', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1124, '<p>在广告列表中选择商家的广告时，请注意商家支持的支付方式与您的收款方式是否匹配，否则交易可能无法正常进行。</p>', '2025-03-30 22:17:15', '', b'1', NULL, 1, '如何选择和我匹配的支付方式', 'zh', 5, NULL, NULL, NULL, '2025-03-30 22:17:15', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1125, '<p>1.在现货＆杠杆交易中，买入收取的手续费是标的币，卖出收取的手续费是计价币。现货&杠杆的手续费=数量*费率去计算的，费率主要取决于订单的类型，以及交易者是挂单方（Maker） 还是吃单方（Taker）。</p><p><br></p><p>2.现货＆杠杆交易产生的手续费会清晰的显示在委托详情里，同时在成交明细可以查看该笔订单是Maker方还是Taker方，以及详细的手续费收取情况。</p><p><br></p><p>合约交易</p><p><br></p><p>1.在合约交易中，U本位合约手续费收取的是计价币，币本位合约收取的是标的币。同样的根据交易者的订单类型，以及交易者是挂单方（Maker） 还是吃单方（Taker）和该交易者对应的VIP等级去计算手续费。</p><p><br></p><p>2.合约手续费的计算根据公式：手续费=合约订单价值*手续费率，合约订单价值=合约数量（张）*面值*价格。</p><p><br></p><p>3.同时用户可以通过福利中心或者活动去获取合约手续费抵扣券。抵扣卷分为两种，一种是按比例抵扣，一种是按额度抵扣。按比例抵扣则实收手续费=（合约订单价值*手续费率）*（1-手续费抵扣比例）；按额度抵扣，则实收手续费=合约订单价值*手续费率-抵扣手续费面额。</p><p><br></p><p>4.合约交易产生的手续费会显示在委托详情里，在成交明细中则可以查看该笔订单是Maker方还是Taker方，以及详细的手续费收取&抵扣情况。</p>', '2025-03-30 22:18:15', '', b'1', NULL, 1, 'RCE手续费率介绍', 'zh', 10, NULL, NULL, NULL, '2025-03-30 22:18:15', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1126, '<p>提币：是指把您在Rhino Comprehensive Exchange平台上持有的数字货币从其所在地址拿出来，放到别的地址。您可以将数字货币提现到其他钱包或交易所（提币需提供提币地址）。</p><p><br></p><p>访问Rhino Comprehensive Exchange官网：http://wwwrceexchange.co</p><p><br></p><p>1.登录成功后，鼠标移到“资产”图标处。</p><p>2.点击“提币地址”进入提币界面，提币地址右上角有一个“地址管理”可进行填写您的提币地址进行填写。</p><p>注：地址备注可填写，便于自己查询记录。</p><p><br></p><p>温馨提示</p><p><br></p><p>请勿向上述地址提币任何非BTC资产，否则资产将不可找回。</p><p>您提币至上述地址后，需要整个网络节点的确认，为快速到账，您可以向网络支付少量手续费。到账时间一般为10分钟-60分钟。</p><p>最小提币金额：0.0001，小于最小金额的提币将不会上账（具体币种最小提现以提现资产提示为准）。</p><p>您的提币地址不会经常改变，可以重复提币；如有更改，我们会尽量通过网站公告或邮件通知您。</p><p>请务必确认电脑及浏览器安全，防止信息被篡改或泄露。</p>', '2025-03-30 22:19:45', '', b'1', NULL, 1, '如何提币', 'zh', 5, NULL, NULL, NULL, '2025-03-30 22:19:45', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1127, '<p>您可以通过以下方式联系客服：</p><p>邮箱：<a href=\"https://rceexchange.co\" target=\"_blank\">rceexchange</a>@gmail.com. </p><p>电报:@WYX9991</p><p>官方群:<a href=\"https://t.me/Rusk_AMemecoin\" target=\"_blank\">https://t.me/Rusk_AMemecoin</a> </p><p><br></p>', '2025-03-30 22:24:14', '', b'1', NULL, 1, '如何联系客服?', 'zh', 1, NULL, NULL, NULL, '2025-03-30 22:24:14', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1128, '<p>一、法币交易买入资产：</p><p><br></p><p>1.注册账户</p><p><br></p><p>如您已有账号，点击“登录”, 可跳至第3开始参考。</p><p>如您没有账号，点击“注册”。</p><p>2.在注册页面，请依次填写昵称、账号，然后设置登录密码，再点“下一步”。</p><p>3.点击右上角“登录”， 输入注册账号、登录密码，点击“确认”后验证登陆。</p><p>4.点击“买币”，进入法币交易市场。</p><p>5.选择你想要的币种（以购买USDT为例），考虑价格、支付方式选择广告，点击“购买”。</p><p>6.输入想购买的数量/金额，选择适合自己的交易方式，点击“立即购买”。</p><p>7.在订单详情页，确认付款金额（总价）。</p><p>在有效时限内，支付当前所选交易方式，付款后请点击“我已完成转账” 确认使用的付款方式，点击“确认已付款”。8.卖方放币后，交易成功。您可以点击“查看资产”，查看OTC账户刚购买的数字资产，并将数字资产划转至币币交易账户。</p><p>8.卖方放币后，交易成功。您可以点击“查看资产”，查看OTC账户刚购买的数字资产，并将数字资产划转至币币交易账户。</p><p>注:</p><p><br></p><p>①．点击“已支付”15分钟后，如果您还没有收到币，可以联系平台客服进行申诉。</p><p>②．法币交易目前只提供GAVC、USDT资产的买卖，如您需要交易其他数字资产，请去币币交易区进行交易。</p><p><br></p><p>二、法币交易卖出资产：</p><p><br></p><p>1.登录账户，点击“法币交易”进入法币交易市场。选择你想要出售的币种（以出售USDT为例），考虑价格、支付方式选择广告，点击“出售USDT”。</p><p>2.输入想出售的数量/金额，选择适合自己的交易方式，点击“下单”。</p><p>3.在订单详情页，确认收款金额（总价）。</p><p><br></p><p>在20分钟时限内，等待商家付款，确认收款后点击“确认收款并放放行”给商家。</p><p>4.法币订单状态显示已完成。</p>', '2025-03-30 22:25:24', '', b'1', NULL, 1, '如何在法币交易市场，快速购买出售数字资产？', 'zh', 6, NULL, NULL, NULL, '2025-03-30 22:25:24', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1129, '<ol><li>Rhino Comprehensive Exchange（“RCE”、“我们”或“我们”）致力于保护客户的隐私，我们以最严肃的态度承担我们的数据保护责任。<br><br>本隐私声明描述了RCE如何通过本隐私声明中引用的RCE网站和应用程序收集和处理您的个人数据。RCE是指由RCE网站（域名包括但不限于https://www.RCEcoin.com/）、移动应用程序、客户端、小程序和其他为提供RCEcoin服务而开发的应用程序组成的生态系统，并包括独立运营的平台、生态系统内的网站和客户端。<br>本隐私声明适用于我们在RCEcoin平台、网站和部门进行的所有个人数据处理活动。<br>如果您是我们服务的客户或用户，本隐私声明与任何业务条款和其他合同文件一起适用，包括但不限于我们可能与您达成的任何协议。<br>如果您不是我们服务的相关利益相关者、客户或用户，但正在使用我们的网站，则本隐私声明也与我们的 Cookie 声明一起适用于您。<br>因此，本声明应与我们的 Cookie 声明一起阅读，后者提供了有关我们在网站上使用 Cookie 的更多详细信息。<br>1.Rhino Comprehensive Exchange与您的关系<br>RCEcoin 充当您个人数据的控制者，并决定如何及为何使用相关之个人数据，Rhino Comprehensive Exchange实体为您个人数据的主要控制者。 本隐私政策不适用于我们作为其他控制者（包括我们的客户）的数据处理者或服务提供商的情况。<br>2.Rhino Comprehensive Exchange收集和处理哪些个人数据？<br>个人数据是可识别个人身份或与可识别个人相关的数据。这包括您向我们提供的信息、自动收集的有关您的信息以及我们从第三方获得的信息。<br>您向我们提供的信息。要开设帐户并访问我们的服务，我们会要求您向我们提供一些有关您自己的信息。这些信息要么是法律要求的（例如，为了验证您的身份并遵守“了解您的客户”义务），要么是提供所请求的服务所必需的（例如，您需要提供您的电子邮件地址才能开设您的帐户），或与某些特定目的相关，如下文更详细描述。在某些情况下，如果我们添加服务和功能，您可能会被要求向我们提供其他信息。<br><br>未能提供所需数据意味着Rhino Comprehensive Exchange将无法为您提供我们的服务。<br></li></ol>', '2025-03-30 22:28:45', '', b'1', NULL, 1, '隐私政策', 'zh', 13, NULL, NULL, NULL, '2025-03-30 22:28:45', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1130, '<p><span style=\"color: rgb(38, 38, 38); background-color: rgb(255, 255, 255);\">本条款构成您（</span><span style=\"color: rgb(38, 38, 38); background-color: rgb(255, 255, 255);\"><strong>“您”、“您的</strong></span><span style=\"color: rgb(38, 38, 38); background-color: rgb(255, 255, 255);\">”）与Rhino Comprehensive Exchange（</span><span style=\"color: rgb(38, 38, 38); background-color: rgb(255, 255, 255);\"><strong>“RCE”、“我们”、“我们的”</strong></span><span style=\"color: rgb(38, 38, 38); background-color: rgb(255, 255, 255);\">）之间具有法律约束力的协议。您在使用平台提供、通过平台提供或以其他方式向您提供的Rhino Comprehensive Exchange服务时适用本条款。Rhino Comprehensive Exchange服务可能由Rhino Comprehensive Exchange提供，也可能按照本条款、任何产品条款或任何附加条款的规定由任何Xhbcoin联盟伙伴提供。<br>您注册Rhino Comprehensive Exchange账户、访问RCE平台和/或使用Xhbcoin服务即表明，您同意您已经阅读、理解并接受本条款及其中提及的任何附加文件或条款。您承认并同意您将受本条款不时更新及修订后版本约束并遵守其规定。<br>如果您未完全理解并接受本条款，请勿注册Rhino Comprehensive Exchange账户，也不要访问或使用平台或任何Rhino Comprehensive Exchange服务。</span></p><p><span style=\"color: rgb(38, 38, 38); background-color: rgb(255, 255, 255);\"><strong>风险提示<br><br>数字资产的价值和任何其他资产一样可能会大幅波动，购买、出售、持有或投资数字资产存在遭受重大经济损失的风险。因此，请基于自身财务状况考虑是否适合交易或持有数字资产。<br>关于使用Rhino Comprehensive Exchange服务的相关风险，欲知更多请参见《风险提示》（可能不时更新）。请仔细阅读《风险提示》，但《风险提示》并未详尽列出可能出现的所有风险，也未说明该等风险对您个人的影响。<br>决定使用Rhino Comprehensive Exchange服务前，请务必充分了解可能遇到的风险。</strong></span></p><p><br></p><p style=\"text-align: start; line-height: 1.5;\">Rhino Comprehensive Exchange不是您的经纪商、中间机构、代理商或顾问，并且Rhino Comprehensive Exchange与您使用Rhino Comprehensive Exchange服务开展的任何交易或其他活动之间不存在信托关系，也不负任何义务。Rhino Comprehensive Exchange不提供任何类型的投资或咨询建议。Rhino Comprehensive Exchange向您提供的任何通信或信息，均不旨在提供任何建议且不应理解为提供任何建议。<br></p><p style=\"text-align: left; line-height: 1.5;\">您应自行根据个人投资目标、财务状况和风险承受能力，判断任何投资、投资策略或相关交易是否合适，并自行承担任何相关损失或责任。Rhino Comprehensive Exchange未建议您购买、赚取、出售或持有任何数字资产。您决定购买、出售或持有任何数字资产前，应进行尽职调查并咨询财务顾问。Rhino Comprehensive Exchange对您根据我们提供的信息而做出的购买、赚取、出售或持有数字资产的决定，包括您因该等决定而遭受的任何损失，不承担任何责任。</p>', '2025-03-30 22:32:52', '', b'1', NULL, 1, '用户协议', 'zh', 13, NULL, NULL, NULL, '2025-03-30 22:32:52', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1131, '<p>资产中单币种平均成本及今日盈亏是指，资产-现货资产中，单币种下的平均成本及今日盈亏数据，目前是以功能上线后，当前的市场价格作为指标进行换算。</p><p><br></p><p>平均成本是如何计算的？</p><p>现货账户中该币种增加时(现货买入/链上充值/ 三方充值)的市场价格，</p><p><br></p><p>计算方法:（市场价格*增加数量+手续费)/买入总量，</p><p>计算频率：随着所包含产品线的币种数量增加而重新计算</p><p>上线后，上线前资产币种数据以币种的当前价格进行平均成本计算</p><p><br></p><p><br></p><p>今日盈亏是如何计算的？</p><p>今日盈亏=当前币种资产-0点的币种资产-当天的币种净充值和币种净划入。</p><p>计算频次：随着所包含产品线的币种数量增加而重新计算，同时根据交易市场的币种价格实时变动，在计算过程中与总资产今日盈亏数额会有小幅偏差</p><p>上线后，上线前资产币种数据，会以规则使用当前币种资产-0点的币种资产-当天的币种净充值和币种净划入后，根据币种的当前价格实时变动</p><p><br></p><p>如何查看平均成本及今日盈亏？</p><p>1.登陆您的账户，进入资金页面，在现货账户内，币种列表查看，点击后今日币种详情也可查看。</p><p>2.在币种详情中查看规则，点击平均成本或今日盈亏即可查看</p><p><br></p><p>3.如需更改计算的法币类型，请进入设置中更改法币类型。</p><p>如何查看单币种的今日盈亏分析？</p><p>进入单币种详情，通过今日盈亏数据，点击可进入查看单币种今日盈亏分析数据</p><p>请注意：我们所提供的平均成本数据仅供参考。 无法保证绝对准确。 如果您需要精确的损益信息，我们建议您使用历史订单计算。 感谢您的理解。</p>', '2025-03-30 22:37:20', '', b'1', NULL, 1, '如何查看资产现货单币种平均成本及今日盈亏？', 'zh', 6, NULL, NULL, NULL, '2025-03-30 22:37:20', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1132, '<p>Rhino Comprehensive Exchange提供不同的订单委托类型，供您在现货交易中使用。通过它们，您可以设置交易策略并实现高效交易。让我们一起了解现货交易中常见的委托类型。</p><p>什么是市价单？</p><p>市价单使您可以立即以当前最佳市价下达资产的买入或卖出订单。</p><p>您可以选择【数量】或【成交额】，下达买入或卖出市价单。例如，若您想买入一定数量的BTC，则可以直接输入数量。但若您想以一定金额买入BTC，例如10,000 USDT，您可以使用【成交额】下达买入订单。</p><p><br></p><p>什么是限价单？</p><p><br></p><p>限价单是按特定限价在订单簿中挂出的订单。它不会像市价单那样立即执行。相反，只有当市场价格达到您的限价（或更理想）时，限价单才会被执行。因此，您可以使用限价单以较低的价格买入资产，或以高于市场现价的价格卖出。</p><p><br></p><p>例如，您以60,000美元的价格下达1BTC的买入限价单，当前BTC价格为50,000。您的限价单将立即以50,000美元的价格成交，因其比您设置的价格（60,000美元）更理想。</p><p>同样，若您以40,000美元的价格下达1BTC的卖出限价单，且当前BTC价格为50,000美元。订单将立即以50,000美元的价格成交，因其比40,000美元更理想。</p><p>什么是高级限价？</p><p>高级限价委托相对于普通限价委托增加了可选择的三种生效机制：“只做Maker（Post only）”、“全部成交或立即取消（Fill Or Kill）”、“立即成交并取消剩余（Immediate Or Cancel）”，而普通限价单的生效机制默认是“一直有效（Good till Canceled）”。</p><p>只做Maker（Post only）</p><p>默认是“只做Maker（Post only）”，不会立刻在市场成交，保证用户始终为Maker，如果委托会立即与市场中的已有委托成交，那么该委托会被取消。</p><p>全部成交或立即取消（Fill Or Kill）</p><p>如果用户将委托单设置为“全部成交或立即取消（Fill Or Kill）”，该委托只会立即全部成交，否则将被取消。</p><p>立即成交并取消剩余（Immediate Or Cancel）</p><p>如果用户将委托单设置为“立即成交并取消剩余（Immediate Or Cancel）”，该委托的任何未被立即成交的部分将被立即取消。</p><p>场景 1</p><p>用户希望享受Maker手续费，可以选择高级限价委托，生效机制设置为“只做Maker（Post only）”。如果用户买入价格为60,000 USDT，此时不会和委托队列中的委托成交，用户是Maker，则下单成功。如果用户买入价格为60,630 USDT，会立即与委托队列中的卖1成交，用户是Taker，则该委托会被立即取消。</p><p>场景 2</p><p>如果用户选择生效机制为“全部成交或立即取消（Fill or Kill）”，买入价格为60,628.7 USDT，买入数量为3 BTC。此时卖单总数量为2.584 BTC（1.375+ 1.209），买单与所有符合条件的卖单成交后还有0.416 BTC（3 - 2.584）未成交，则该委托会全部取消；如果用户买入数量小于等于2.584 BTC，则该委托会全部成交。</p><p>场景 3</p><p>如果用户选择生效机制为“立即成交并取消剩余（Immediate or Cancel）”，买入价格为60,628.7 USDT，买入数量为3 BTC。此时卖单总数量为2.584 BTC（1.375+ 1.209），买单与所有符合条件的卖单成交后还有0.416 BTC（3 - 2.584）未成交，则该委托会成交2.584 BTC，剩余0.416 BTC未成交会立即取消。</p><p>什么是计划委托？</p><p>计划委托，指的是预先设置触发条件及其委托价格和数量，当市场最新成交价格达到触发条件时，系统将按提前设置好的委托价和数量进行下单。</p><p>【功能特点】</p><p>计划委托支持“限价单”和“最优N档单”2种。计划委托订单触发前，不会冻结对应的资产；计划委托订单触发后（按照提前设置好的价格和数量下单买入或卖出时），则会冻结订单对应的资产。计划委托不一定触发。受价格限制、账户余额、交易对下架、网络异常或系统升级等因素影响，计划委托有可能触发失败。计划委托触发后不一定成交。受到市场行情影响。当市场行情波动较大，价格急剧上涨或下跌时，计划委托触发后的限价单或市价不一定会成交。计划委托触发成功的限价单同普通限价单，按用户提前设置的委托价进行下单。该订单无法保证成交，完全取决于当时的市场行情。计划委托触发成功的市价单同普通市价单，按用户提前设置的买入或卖出数量，以当前的市场价格买入或卖出。该订单无法保证成交，完全取决于当时的市场行情。</p><p>什么是跟踪委托单？</p><p>跟踪委托单与计划委托单十分相似，但跟踪委托单的触发价格在市场走势有利时，会保持仓位状态；反之则将平仓。借助现货跟踪委托单，您能够以偏离市场价格的特定百分比下达预设订单。当价格变化有利时，跟踪委托单会保持未平仓交易状态，且只要价格朝着有利方向变化，即可继续盈利以锁定利润。跟踪委托单不会朝反方向移动。当价格以指定百分比朝相反方向变化时，跟踪委托单将触发并下限价市价单。当交易没有朝着有利方向发展时，跟踪委托单可帮助您最大限度地减少损失、保护收益。</p>', '2025-03-30 22:40:45', '', b'1', NULL, 1, '现货交易委托类型', 'zh', 6, NULL, NULL, NULL, '2025-03-30 22:40:45', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1133, '<p><strong>ICO代币的底层基础是区块链，在项目创建代币的时候可以选择已有的成熟区块链协议标准，或者重新开发一套底层协议。</strong></p><p><br></p><p><strong>以“以太坊协议”举例，市场上大部分的代币是采用以太坊提供的“ERC-20”协议开发的，建立在以太坊的公有链之上。</strong></p><p><br></p><p><strong>“ERC-20”协议提供了一套统一的代码标准，包括底层账户间充提划转等底层技术代码，这使得采用“ERC-20”标准开发的代币都能立即兼容以太坊公链，使得不同应用（ICO代币的应用场景）之间的沟通更加高效。</strong></p><p><br></p><p><br></p><p><strong>基于这种特性，使用同一种底层协议的代币可以使用统一的充币地址。</strong></p><p><br></p><p><strong>使用统一充币地址可以方便账户中不同币种的统一管理。</strong></p><p><br></p><p><strong>举个例子：公有链就像是手机操作系统，比如IOS（比特币协议）或者是安卓（ETH-ERC20协议）。</strong></p><p><br></p><p><strong>这个操作系统里可以建很多的应用（微信，淘宝，支付宝等）（就像是不同的ICO代币），所有的应用都可以绑定一张银行卡，这样程序会拥有统一的账户；当然也可以在不同的应用下绑定你名下不同的银行卡。</strong></p><p><br></p><p><br></p><p><strong>您可以通过下面的网址，了解每个币种所使用的区块链协议。</strong></p><p><br></p><p><strong>token使用协议平台查询：https://coinmarketcap.com/tokens/</strong></p><p><br></p><p><strong>【platform】下的信息，代表该币种所使用的平台，每个不同的平台对应不同平台的协议标准。</strong></p>', '2025-03-30 22:42:30', '', b'1', NULL, 1, '为什么有些币种充币地址相同？', 'zh', 5, NULL, NULL, NULL, '2025-03-30 22:42:30', NULL, NULL, 1);
INSERT INTO `announcement` VALUES (1134, '<p>由于杠杆交易通过杠杆放大了您的利益和收益，Rhino Comprehensive Exchange通过风险率来评估您杠杆账户的风险。</p><p><br></p><p>1. 全仓风险率</p><p><br></p><p>1.1 参与杠杆借贷的用户以其Rhino Comprehensive Exchange全仓账户中的净资产作为可抵押资产，其它账户中的数字资产不计入全仓杠杆交易中的可抵押资产。</p><p><br></p><p>1.2 全仓杠杆账户的风险率=资产总值/（借款总值+未还总利息）</p><p>其中，资产总值=该全仓账户内全部资产的总价值；</p><p>借款总值=该全仓账户中全部已借入但未进行归还的全部借款数字资产的总价值；</p><p>未还总利息=每笔借贷数字资产*截止计算时的借贷时长*小时利率-已归还利息。</p><p>1.3 风险率与操作</p><p>三倍杠杆</p><p>当风险率&gt;2时，用户可进行交易、借贷，账户中超出2倍负债估值的部分可划转至其它账户；</p><p>当1.5&lt;风险率≤2，用户可进行交易和借贷，但不能将资产划转至其它账户；</p><p>当1.3&lt;风险率≤1.5，用户只能进行交易，不能借贷和将资产划转至其它账户；</p><p>当1.1&lt;风险率≤1.3，将触发追加保证金通知，系统会给用户发送邮件、短信和站内信推送，并建议用户追加保证金以避免强平的风险。首次通知后，每24小时推送通知。</p><p>当杠杆账户风险率≤1.1时，系统会执行强制平仓流程，将强制交易卖出杠杆账户资产来进行还款。同时会通过发送邮件、短信和站内信推送告知用户。</p><p>2. 逐仓风险率</p><p>2.1 参与杠杆借贷的用户以其Rhino Comprehensive Exchange逐仓账户中的净资产作为可抵押资产，其它账户中的数字资产不计入逐仓杠杆交易中的可抵押资产。</p><p>2.2 逐仓杠杆账户的风险率=该逐仓账户下资产总值/（借款总值+未还总利息）</p><p>借款总值=该逐仓账户中全部已借入但未进行归还的全部借款数字资产的总价值；\\</p><p>未还总利息=每笔借贷数字资产*截止计算时的借贷时长*小时利率-已归还利息。</p><p>2.3 风险率与操作</p><p>逐仓杠杆共有3x 、5x和 10x ，当借款达到对应档位的区间时，则该账户目前处于该档位，初始保证金率为账户在当前杠杆档位时全额借款后的初始保证金，</p><p>补充保证金警示线：当风险率小于等于该警示线值时，则通过发送邮件、短信和站内信推送告知用户；</p><p>强平线：当风险率小于等于</p><p>该强平线时，强制执行强平抛售资产，以先利息后借款的顺序偿还借款至下一等级，如风险率依旧小于等于下一等级强平线，则继续执行强平操作，直至风险率大于强平线。</p><p>3. 强平清算费用</p><p>杠杆用户发生资产强平时，Rhino Comprehensive Exchange会收取一定比例的清算费用作为杠杆保险基金会，当用户发生穿仓时作为穿仓补偿金将用户借款还清。</p><p>注：强平档位对应清算费率=（强平时用户所在档位强平风险率-1）*8% （收取上限不超过强平后用户剩余资产）</p><p>例：用户5倍杠杆BTC/USDT档位3发生强平减仓至档位2，则强平清算费率=（1.165-1）*8%=1.32%。</p>', '2025-03-30 22:46:36', '', b'1', NULL, 1, 'RCE杠杆风险率及强平规则', 'zh', 6, NULL, NULL, NULL, '2025-03-30 22:46:36', NULL, NULL, 1);

-- ----------------------------
-- Table structure for app_config
-- ----------------------------
DROP TABLE IF EXISTS `app_config`;
CREATE TABLE `app_config`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_date` datetime(0) NULL DEFAULT NULL,
  `create_by` int(11) NULL DEFAULT 0,
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 101 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of app_config
-- ----------------------------
INSERT INTO `app_config` VALUES (1, 'online_cs', 'https://yxymk.com', '2023-01-20 22:46:48', 1, '在线客服', '在设置值里面填写在线客服网址');
INSERT INTO `app_config` VALUES (2, 'wh_fee_rate', '0.01', '2023-01-20 22:49:07', 1, '违红金费率', '按100%比来设置');
INSERT INTO `app_config` VALUES (3, 'withdraw_fee', '0.01', '2023-01-09 22:54:04', 1, '提币手续费', '平台提币手续费');
INSERT INTO `app_config` VALUES (4, 'google_auth_code', '1', '2023-01-20 22:50:50', 1, '谷歌后台登录验证', '谷歌验证开关 (0=关闭，1=开启)');
INSERT INTO `app_config` VALUES (5, 'option_tran_fee', '0.01', '2023-01-20 22:52:21', 1, '秒合约交易手续费', '秒合约交易手续费');
INSERT INTO `app_config` VALUES (6, 'withdraw_min', '10', '2023-01-20 22:53:06', 1, 'USDT提币最少数量', '单位:USDT或者等价的USDT');
INSERT INTO `app_config` VALUES (7, 'profit_fen', '0.1', '2025-01-20 22:54:40', 1, '合约跟单利润分成比例', '合约跟单利润分成比例');
INSERT INTO `app_config` VALUES (8, 'open_swap_order_fee', '0.02', '2023-01-20 22:55:54', 1, '合约开仓手续费', '合约开仓手续费');
INSERT INTO `app_config` VALUES (9, 'c2c_merchant_margin', '5000', '2025-02-08 22:56:52', 1, '申请C2C商家保证金', '申请C2C商家保证金(USDT)');
INSERT INTO `app_config` VALUES (10, 'platform_can_login', '1', '2023-01-20 22:58:15', 1, '平台登录', '登录(0=禁止登录 1=开启登录)');
INSERT INTO `app_config` VALUES (11, 'mn_initial_money', '1000', '2023-01-20 22:59:53', 1, '模式账户初始金额', '设置模拟账户初始金额');
INSERT INTO `app_config` VALUES (12, 'mining_reward_agent', '1', '2023-01-20 23:01:03', 1, '挖矿代理分佣', '(0=关闭，1=开启)');
INSERT INTO `app_config` VALUES (13, 'option_reward_agent', '1', '2023-01-20 23:01:26', 1, '期权代理分佣', '(0=关闭，1=开启)');
INSERT INTO `app_config` VALUES (14, 'close_swap_order_fee', '0.01', '2024-08-15 16:22:51', 1, '合约平仓手续费', '合约平仓手续费');
INSERT INTO `app_config` VALUES (15, 'copy_trade_min_amount', '200', '2024-11-16 22:30:52', 1, '用户跟单最低投资金额(USDT)', NULL);
INSERT INTO `app_config` VALUES (16, 'apply_trade_balance', '500', '2025-01-29 19:37:26', 0, '申请交易员资金资产余额必须达到这个金额', '申请交易员资金资产余额必须达到这个金额');
INSERT INTO `app_config` VALUES (61, 'withdraw_min', '0.1', '2025-01-20 22:53:06', 1, 'ETH提币最少数量', '单位:ETH');
INSERT INTO `app_config` VALUES (71, 'withdraw_min', '0.01', '2025-01-20 22:53:06', 1, 'BTC提币最少数量', '单位:BTC');
INSERT INTO `app_config` VALUES (72, 'spot_open_fee', '0.01', '2025-03-20 09:52:13', 1, '现货开仓手续费', '现货开仓手续费');
INSERT INTO `app_config` VALUES (100, 'app_version', '103', '2025-04-20 18:00:36', 1, 'APP当前版本', 'APP当前版本');

-- ----------------------------
-- Table structure for bankcard
-- ----------------------------
DROP TABLE IF EXISTS `bankcard`;
CREATE TABLE `bankcard`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL DEFAULT 0,
  `bank_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `bank_account` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `real_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `alipay_account` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `alipay_collect` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `wechat_nickname` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `wechat_account` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `wechat_collect` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `whatsapp` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `create_time` int(11) NULL DEFAULT 0,
  `line_account` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '????',
  `swift` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `legal` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '法币名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bankcard
-- ----------------------------
INSERT INTO `bankcard` VALUES (1, 7, '深圳银行', '6225258882222', '黄鼠狼', '123645', NULL, '黄忠', '145588', NULL, NULL, 0, '', NULL, '广东深圳', NULL, NULL);
INSERT INTO `bankcard` VALUES (2, 17, '汇丰银行', '817271717111', '李世民', '1300000000', NULL, 'wx195001891', 'wx195001891', NULL, NULL, 0, '', NULL, '中国香港', NULL, NULL);
INSERT INTO `bankcard` VALUES (3, 33, '招商银行', '62222291911', '余则成', '18888888', NULL, 'test', '18888888', NULL, NULL, 0, '', NULL, '广东深圳', NULL, NULL);

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner`  (
  `serial_number` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `author` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `end_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `link_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sort` int(11) NOT NULL,
  `start_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `status` int(11) NOT NULL,
  `sys_advertise_location` int(11) NOT NULL,
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lang` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`serial_number`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of banner
-- ----------------------------
INSERT INTO `banner` VALUES ('48C18549F54F4BB18B6282E6D3633043', NULL, NULL, '2023-01-12 04:02:56', '2021-03-31 00:00:00', '', '1', '', 1, '2021-03-09 00:00:00', 0, 0, 'https://api.myshop2025.shop/banner/a.png', 'zh');
INSERT INTO `banner` VALUES ('51F2776A27094148A07FD01E3B5207F1', NULL, NULL, '2023-01-07 03:34:00', '2023-05-05 00:00:00', 'http://m.baidu.com', '2023Dapp上线测试了', '12223', 3, '2023-01-06 00:00:00', 0, 0, 'https://api.myshop2025.shop/banner/b.png', 'zh');
INSERT INTO `banner` VALUES ('6133E970447B40688F9F304B13B3DF4C', NULL, NULL, '2023-01-12 04:03:00', '2021-03-31 00:00:00', '1', '1', '1', 2, '2021-03-09 00:00:00', 0, 0, 'https://api.myshop2025.shop/banner/c.png', 'zh');

-- ----------------------------
-- Table structure for c2c_advertisement
-- ----------------------------
DROP TABLE IF EXISTS `c2c_advertisement`;
CREATE TABLE `c2c_advertisement`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `merchant_id` int(11) NOT NULL DEFAULT 0 COMMENT '商家表ID',
  `currency_id` int(11) NOT NULL DEFAULT 0 COMMENT '币种ID',
  `type` enum('buy','sell') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sell',
  `price` decimal(20, 2) NOT NULL COMMENT '价格',
  `total_amount` decimal(20, 2) NOT NULL COMMENT '出售总数量',
  `surplus_amount` decimal(20, 2) NOT NULL COMMENT '剩余数量',
  `max_amount` decimal(20, 2) NULL DEFAULT NULL COMMENT '最大购买数量',
  `min_amount` decimal(20, 2) NOT NULL COMMENT '最少购买数量',
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '发布日期',
  `merchant_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商户名称',
  `currency_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '币种名称',
  `payment_currency` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT 'CNY   USD   EUR等',
  `deal_time` int(10) NULL DEFAULT NULL COMMENT '付款窗口期:一般20分钟',
  `uid` int(11) NULL DEFAULT NULL COMMENT '商家用户表ID',
  `direction` int(2) NULL DEFAULT 1 COMMENT '1:出售   2:购买',
  `pay_alipay` smallint(1) NULL DEFAULT 0,
  `pay_wechat` smallint(1) NULL DEFAULT 0,
  `pay_bank` smallint(1) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `legal_deal_send_seller_id_index`(`merchant_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = 'c2c信息发布表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of c2c_advertisement
-- ----------------------------
INSERT INTO `c2c_advertisement` VALUES (1, 1, 23, 'sell', 8.00, 25555.00, 25555.00, 5000.00, 10.00, '2025-04-20 17:04:48', '香港玩家', 'USDT', 'CNY', 20, 7, 2, 0, 0, 1);
INSERT INTO `c2c_advertisement` VALUES (2, 1, 23, 'sell', 7.28, 50000.00, 50000.00, 5000.00, 5.00, '2025-04-20 17:08:59', '香港玩家', 'USDT', 'CNY', 20, 7, 1, 0, 0, 1);

-- ----------------------------
-- Table structure for c2c_appeal
-- ----------------------------
DROP TABLE IF EXISTS `c2c_appeal`;
CREATE TABLE `c2c_appeal`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `content` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uid` int(11) NULL DEFAULT NULL,
  `account` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_date` date NULL DEFAULT NULL,
  `order_id` int(11) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of c2c_appeal
-- ----------------------------

-- ----------------------------
-- Table structure for c2c_currency
-- ----------------------------
DROP TABLE IF EXISTS `c2c_currency`;
CREATE TABLE `c2c_currency`  (
  `id` int(11) NOT NULL,
  `currency` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `status` smallint(6) NULL DEFAULT 1,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of c2c_currency
-- ----------------------------

-- ----------------------------
-- Table structure for c2c_merchant
-- ----------------------------
DROP TABLE IF EXISTS `c2c_merchant`;
CREATE TABLE `c2c_merchant`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商家名称',
  `logo` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商家头像',
  `status` int(11) NULL DEFAULT 0 COMMENT '状态',
  `all_trade_amount` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '总成交量',
  `all_trade_rate` decimal(8, 2) NULL DEFAULT NULL COMMENT '成交率',
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '申请时间',
  `bond` decimal(10, 2) NULL DEFAULT NULL COMMENT '保证金',
  `uid` int(11) NULL DEFAULT 0,
  `mobile` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bank_name` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `true_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商家姓名',
  `ali_account` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `wechat_account` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `account` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商家在用户表账号',
  `join_date` datetime(0) NULL DEFAULT NULL,
  `block_date` datetime(0) NULL DEFAULT NULL,
  `bank_account` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of c2c_merchant
-- ----------------------------
INSERT INTO `c2c_merchant` VALUES (1, '香港玩家', 'https://rceexchange.co/upload/2025-04-20/1745138951424.jpg', 1, NULL, NULL, '2025-04-20 16:49:59', 5000.00, 7, '1388888888', '汇丰银行', '黄鼠狼', '488699', '123', 'test', '2025-04-20 16:52:11', NULL, '62587444');

-- ----------------------------
-- Table structure for c2c_msg
-- ----------------------------
DROP TABLE IF EXISTS `c2c_msg`;
CREATE TABLE `c2c_msg`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `from_uid` int(11) NULL DEFAULT NULL,
  `to_uid` int(11) NULL DEFAULT NULL,
  `content` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of c2c_msg
-- ----------------------------

-- ----------------------------
-- Table structure for c2c_order
-- ----------------------------
DROP TABLE IF EXISTS `c2c_order`;
CREATE TABLE `c2c_order`  (
  `id` int(1) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `merchant_id` int(11) NULL DEFAULT NULL COMMENT '商家id',
  `create_date` timestamp(0) NULL DEFAULT NULL COMMENT '日期',
  `amount` decimal(10, 2) NULL DEFAULT NULL COMMENT '交易量',
  `legal_currency` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '法币',
  `status` int(5) NULL DEFAULT 0 COMMENT '0:刚下单 1:已经付款   7:已经取消  8:已经确认收款',
  `advertisement_id` int(11) NULL DEFAULT 0 COMMENT '广告id',
  `direction` int(3) NULL DEFAULT 2,
  `price` decimal(10, 2) NULL DEFAULT NULL,
  `cny` decimal(10, 2) NULL DEFAULT NULL,
  `pay_time` datetime(0) NULL DEFAULT NULL,
  `confirm_receive_time` datetime(0) NULL DEFAULT NULL,
  `currency_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `merchant_uid` int(11) NULL DEFAULT 0,
  `order_no` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单号',
  `pay_bank` smallint(1) NULL DEFAULT 0,
  `pay_alipay` smallint(1) NULL DEFAULT 0,
  `pay_wechat` smallint(1) NULL DEFAULT 0,
  `account` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户账号',
  `merchant` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商家名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of c2c_order
-- ----------------------------
INSERT INTO `c2c_order` VALUES (1, 16, 1, '2025-04-29 01:42:17', 0.00, 'CNY', 0, 0, 1, 7.28, 0.00, NULL, NULL, 'USDT', 7, 'C174586213727775', 1, 0, 0, NULL, '香港玩家');

-- ----------------------------
-- Table structure for coin
-- ----------------------------
DROP TABLE IF EXISTS `coin`;
CREATE TABLE `coin`  (
  `id` int(11) NULL DEFAULT NULL,
  `unit` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `logo` varchar(150) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `name_cn` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `can_auto_withdraw` int(11) NULL DEFAULT NULL,
  `can_recharge` int(11) NULL DEFAULT NULL,
  `can_transfer` int(11) NULL DEFAULT NULL,
  `can_withdraw` int(11) NULL DEFAULT NULL,
  `cny_rate` double NOT NULL,
  `enable_rpc` int(11) NULL DEFAULT NULL,
  `is_platform_coin` int(11) NULL DEFAULT NULL,
  `max_tx_fee` double NOT NULL,
  `max_withdraw_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '最大提币数量',
  `min_tx_fee` double NOT NULL,
  `min_withdraw_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '最小提币数量',
  `sort` int(11) NOT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `usd_rate` double NOT NULL,
  `withdraw_threshold` decimal(18, 8) NULL DEFAULT NULL COMMENT '提现阈值',
  `has_legal` bit(1) NOT NULL DEFAULT b'0',
  `cold_wallet_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `miner_fee` decimal(18, 8) NULL DEFAULT NULL COMMENT '矿工费',
  `withdraw_scale` int(11) NULL DEFAULT 4 COMMENT '提币精度',
  `information` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `infolink` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `account_type` int(11) NULL DEFAULT 0 COMMENT '币种账户类型',
  `deposit_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `min_recharge_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '最小充值数量',
  `category` int(11) NULL DEFAULT 0,
  `price` decimal(20, 2) NULL DEFAULT NULL,
  `changes` decimal(4, 2) NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`name`) USING BTREE,
  INDEX `unit`(`unit`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of coin
-- ----------------------------
INSERT INTO `coin` VALUES (68, 'APT', '/coin/apt.png', 'APT', 0, 1, 1, 1, 0, 0, 0, 5, 100000.00000000, 0.15, 30.00000000, 8, 0, 0, 1.00000000, b'0', NULL, NULL, 0, 'Ripple(瑞波)是世界上第一个开放的支付网络，通过这个支付网络可以转账任意一种货币，简便易行快捷，交易确认在几秒以内完成，交易费用几乎是零，没有所谓的跨行异地以及跨国支付费用。Ripple开放式支付系统是一个虚拟货币网络、未来的电子支付平台。', 'https://www.51mex.io/helpdetail?cate=3&id=12&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 1, NULL, 1.00000000, 0, NULL, NULL, 'APT');
INSERT INTO `coin` VALUES (88, 'ATOM', '/coin/atom.png', 'ATOM', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'ATOM');
INSERT INTO `coin` VALUES (32, 'BTC', '/coin/new_icon_btc_64.png', '比特权', 0, 0, 1, 0, 0, 0, 0, 10, 100000.00000000, 0.1, 10.00000000, 20, 0, 0, 0.00000000, b'0', NULL, NULL, 0, '', '', 0, '', 1.00000000, 0, NULL, NULL, 'BItball');
INSERT INTO `coin` VALUES (33, 'EOS', '/coin/new_icon_eos_64.png', '比特币', 0, 1, 1, 1, 0, 1, 0, 0.01, 5.00000000, 0.001, 0.00200000, 3, 1, 0, 0.10000000, b'0', '', 0.00002000, 4, '比特币（BitCoin）的概念最初由中本聪在2008年提出，根据中本聪的思路设计发布的开源软件以及建构其上的P2P网络。比特币是一种P2P形式的数字货币。点对点的传输意味着一个去中心化的支付系统。', 'https://www.51mex.io/helpdetail?cate=3&id=10&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, '', 0.10000000, 0, NULL, NULL, 'Bitcoin');
INSERT INTO `coin` VALUES (35, 'ETH', '/coin/new_icon_eth_64.png', 'ETH', 0, 1, 1, 1, 0, 1, 0, 0.01, 1000.00000000, 0.001, 0.10000000, 5, 0, 0, 0.01000000, b'0', NULL, NULL, 0, '比特币现金（BitcoinCash）与比特币相同，是一种基于去中心化，采用点对点网络与共识主动性，开放源代码，以区块链作为底层技术的加密货货币。', 'https://www.51mex.io/helpdetail?cate=3&id=14&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, NULL, 0.01000000, 0, NULL, NULL, 'BitcoinCash');
INSERT INTO `coin` VALUES (36, 'XRP', '/coin/new_icon_xrp_64.png', 'XRP', 0, 1, 1, 1, 0, 1, 0, 0.0008, 1000.00000000, 0.0005, 0.20000000, 6, 0, 0, 0.00010000, b'0', NULL, NULL, 0, 'BSV（Bitcoin Satoshi Vision）是遵循中本聪白皮书原始设计和协议稳定的比特币，实现原定的大规模链上扩容愿景，旨在成为全球通用的点对点电子现金与价值数据传输网络。', 'https://www.51mex.io/helpdetail?cate=3&id=42&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, NULL, 0.01000000, 0, NULL, NULL, 'BitcoinSV');
INSERT INTO `coin` VALUES (75, 'BLZ', '/coin/blz.png', 'BLZ', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'BLZ');
INSERT INTO `coin` VALUES (67, 'BNB', '/coin/1839.png', 'BNB', 0, 1, 1, 1, 0, 1, 0, 0.005, 1000.00000000, 0.001, 0.20000000, 10, 0, 0, 0.00001000, b'0', NULL, NULL, 0, '莱特币 (Litecoin, LTC) 是受比特币(BitCoin, BTC) 的启发而推出的改进版数字货币，由一名曾任职于谷歌的程序员设计并编程实现 , 2011年11月9日发布运行。莱特币与比特币在技术上具有相同的实现原理，但莱特币的创造和转让基于一种开源的加密协议，不受到任何中央机构的管理。', 'https://www.51mex.io/helpdetail?cate=3&id=13&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, NULL, 0.00010000, 0, NULL, NULL, 'BNB');
INSERT INTO `coin` VALUES (37, 'BCH', '/coin/bch-64x64.png', 'BCH', 0, 1, 1, 1, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', '', NULL, 0, 'CBT', 'CBT', 1, 'safafsafdsaeqwefwqfadfasfsaf', NULL, 0, NULL, NULL, 'CBT');
INSERT INTO `coin` VALUES (90, 'CVC', '/coin/CVC.png', 'CVC', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'CVC');
INSERT INTO `coin` VALUES (53, 'DAM', '/coin/dam.png', 'DAM', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, 'LTC', '', 0, '', 5.00000000, 0, NULL, NULL, 'DAM');
INSERT INTO `coin` VALUES (50, 'DASH', '/upload/20221024/67ea62ff416f467e4022b4e87f3fd590.png', 'DASH', 0, 1, 1, 1, 0, 1, 0, 0.0008, 1000.00000000, 0.0005, 0.20000000, 6, 0, 0, 0.00010000, b'0', NULL, NULL, 0, 'BSV（Bitcoin Satoshi Vision）是遵循中本聪白皮书原始设计和协议稳定的比特币，实现原定的大规模链上扩容愿景，旨在成为全球通用的点对点电子现金与价值数据传输网络。', 'https://www.51mex.io/helpdetail?cate=3&id=42&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, NULL, 0.01000000, 0, NULL, NULL, 'DASH');
INSERT INTO `coin` VALUES (38, 'DOGE', '/coin/new_icon_doge_64.png', 'LTC', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, 'LTC', '', 0, '', 5.00000000, 0, NULL, NULL, 'DOGE');
INSERT INTO `coin` VALUES (39, 'ETC', '/coin/new_icon_etc_64.png', 'ETC', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'DTB');
INSERT INTO `coin` VALUES (40, 'FIL', '/coin/new_icon_fil_64.png', 'FIL', 0, 1, 1, 1, 0, 0, 0, 1, 10000.00000000, 0.1, 20.00000000, 7, 0, 0, 0.00100000, b'0', NULL, NULL, 0, 'EOS是区块链奇才BM（Daniel Larimer）领导开发的类似操作系统的区块链架构平台，旨在实现分布式应用的性能扩展。EOS 提供帐户，身份验证，数据库，异步通信以及在数以百计的CPU或群集上的程序调度。', 'https://www.51mex.io/helpdetail?cate=3&id=15&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 1, NULL, 0.10000000, 0, NULL, NULL, 'EOS');
INSERT INTO `coin` VALUES (42, 'SHIB', '/coin/shib.png', 'SHIB', 0, 1, 1, 1, 0, 1, 0, 0.2, 1000.00000000, 0.01, 0.10000000, 4, 0, 0, 0.01000000, b'0', NULL, NULL, 0, 'Ethereum（以太坊）是一个平台和一种编程语言，使开发人员能够建立和发布下一代分布式应用。 Ethereum可以用来编程，分散，担保和交易任何事物：投票，域名，金融交易所，众筹，公司管理， 合同和大部分的协议，知识产权，还有得益于硬件集成的智能资产。', 'https://www.51mex.io/helpdetail?cate=3&id=11&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, NULL, 0.01000000, 0, NULL, NULL, 'Ethereum');
INSERT INTO `coin` VALUES (44, 'MASS', '/coin/mass.png', 'MASS', 0, 1, 1, 1, 0, 0, 0, 10, 10000.00000000, 4, 10.00000000, 2, 0, 0, 1.00000000, b'0', '', NULL, 0, '', '', 0, '', 1.00000000, 0, NULL, NULL, 'EUSDT');
INSERT INTO `coin` VALUES (80, 'ICP', '/coin/icp.png', 'ICP', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'ICP');
INSERT INTO `coin` VALUES (87, 'IMX', '/coin/imx.png', 'IMX', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'IMX');
INSERT INTO `coin` VALUES (77, 'IOTA', '/coin/IOTA.png', 'IOTA', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'IOTA');
INSERT INTO `coin` VALUES (65, 'LDO', '/coin/ldo.png', 'LDO', 0, 1, 1, 1, 0, 1, 0, 0.2, 1000.00000000, 0.01, 0.10000000, 4, 0, 0, 0.01000000, b'0', NULL, NULL, 0, 'Ethereum（以太坊）是一个平台和一种编程语言，使开发人员能够建立和发布下一代分布式应用。 Ethereum可以用来编程，分散，担保和交易任何事物：投票，域名，金融交易所，众筹，公司管理， 合同和大部分的协议，知识产权，还有得益于硬件集成的智能资产。', 'https://www.51mex.io/helpdetail?cate=3&id=11&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, NULL, 0.01000000, 0, NULL, NULL, 'LDO');
INSERT INTO `coin` VALUES (72, 'LET', '/coin/let.png', 'LET', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'LET');
INSERT INTO `coin` VALUES (43, 'SUN', '/coin/sun.png', 'SUN', 0, 1, 1, 1, 0, 1, 0, 0.005, 1000.00000000, 0.001, 0.20000000, 10, 0, 0, 0.00001000, b'0', NULL, NULL, 0, '莱特币 (Litecoin, LTC) 是受比特币(BitCoin, BTC) 的启发而推出的改进版数字货币，由一名曾任职于谷歌的程序员设计并编程实现 , 2011年11月9日发布运行。莱特币与比特币在技术上具有相同的实现原理，但莱特币的创造和转让基于一种开源的加密协议，不受到任何中央机构的管理。', 'https://www.51mex.io/helpdetail?cate=3&id=13&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, NULL, 0.00010000, 0, NULL, NULL, 'Litecoin');
INSERT INTO `coin` VALUES (48, 'MASK', '/coin/mask.png', 'MASK', 0, 1, 1, 1, 0, 1, 0, 0.01, 5.00000000, 0.001, 0.00200000, 3, 1, 0, 0.10000000, b'0', '', 0.00002000, 4, '比特币（BitCoin）的概念最初由中本聪在2008年提出，根据中本聪的思路设计发布的开源软件以及建构其上的P2P网络。比特币是一种P2P形式的数字货币。点对点的传输意味着一个去中心化的支付系统。', 'https://www.51mex.io/helpdetail?cate=3&id=10&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, '', 0.10000000, 0, NULL, NULL, 'MASK');
INSERT INTO `coin` VALUES (79, 'ORDI', '/coin/aud.png', 'MATIC', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'MATIC');
INSERT INTO `coin` VALUES (85, 'NEAR', '/coin/near.png', 'NEAR', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'NEAR');
INSERT INTO `coin` VALUES (84, 'NZD', NULL, 'NZD', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'NZD');
INSERT INTO `coin` VALUES (45, 'DOT', '/coin/new_icon_dot_64.png', 'DOT', 0, 1, 1, 1, 0, 0, 0, 5, 100000.00000000, 0.15, 30.00000000, 8, 0, 0, 1.00000000, b'0', NULL, NULL, 0, 'Ripple(瑞波)是世界上第一个开放的支付网络，通过这个支付网络可以转账任意一种货币，简便易行快捷，交易确认在几秒以内完成，交易费用几乎是零，没有所谓的跨行异地以及跨国支付费用。Ripple开放式支付系统是一个虚拟货币网络、未来的电子支付平台。', 'https://www.51mex.io/helpdetail?cate=3&id=12&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 1, NULL, 1.00000000, 0, NULL, NULL, 'Ripple');
INSERT INTO `coin` VALUES (52, 'SIC', '/coin/sic.png', 'SIC', 0, 1, 1, 1, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', '', NULL, 0, 'SIC', 'SIC', 1, 'safafsafdsaeqwefwqfadfasfsaf', NULL, 0, NULL, NULL, 'SIC');
INSERT INTO `coin` VALUES (66, 'SOL', '/coin/new_icon_sol_64.png', 'SOL', 0, 1, 1, 1, 0, 0, 0, 10, 10000.00000000, 4, 10.00000000, 2, 0, 0, 1.00000000, b'0', '', NULL, 0, '', '', 0, '', 1.00000000, 0, NULL, NULL, 'SOL');
INSERT INTO `coin` VALUES (46, 'ADA', '/coin/new_icon_ada_64.png', 'ADA', 0, 0, 1, 0, 0, 0, 0, 0.05, 100.00000000, 0.01, 1.00000000, 0, 0, 0, NULL, b'0', NULL, NULL, 0, 'TEST', '', 1, '1111', 100.00000000, 0, NULL, NULL, 'TEST');
INSERT INTO `coin` VALUES (59, 'TRX', '/upload/20230409/aa63411665bfc39e4e57f124364a65d0.png', 'TRX', 0, 1, 1, 1, 0, 0, 0, 1, 10000.00000000, 0.1, 20.00000000, 7, 0, 0, 0.00100000, b'0', NULL, NULL, 0, 'EOS是区块链奇才BM（Daniel Larimer）领导开发的类似操作系统的区块链架构平台，旨在实现分布式应用的性能扩展。EOS 提供帐户，身份验证，数据库，异步通信以及在数以百计的CPU或群集上的程序调度。', 'https://www.51mex.io/helpdetail?cate=3&id=15&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 1, NULL, 0.10000000, 0, NULL, NULL, 'TRX');
INSERT INTO `coin` VALUES (57, 'USDC', '/coin/usdc.png', 'USDC', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'USDC');
INSERT INTO `coin` VALUES (23, 'USDT', '', 'USDT', 0, 1, 1, 1, 6.71, 1, 0, 10, 100000.00000000, 4, 10.00000000, 1, 0, 1, 1.00000000, b'0', '0xeEAc71040c749a3D632A8Fd7f966a1e98FA23323', NULL, 0, '', '', 0, '', 1.00000000, 0, NULL, NULL, 'USDT');
INSERT INTO `coin` VALUES (76, 'WTC', '/coin/wtc.png', 'WTC', 0, 0, 1, 0, 0, 0, 0, 0, NULL, 0, NULL, 0, 0, 0, NULL, b'0', NULL, NULL, 0, '', '', 1, '', 10.00000000, 0, NULL, NULL, 'WTC');
INSERT INTO `coin` VALUES (70, 'XLM', '/coin/xlm.png', 'XLM', 0, 1, 1, 1, 6.71, 1, 0, 10, 100000.00000000, 4, 10.00000000, 1, 0, 1, 1.00000000, b'0', '0xeEAc71040c749a3D632A8Fd7f966a1e98FA23323', NULL, 0, '', '', 0, '', 1.00000000, 0, NULL, NULL, 'XLM');
INSERT INTO `coin` VALUES (69, 'XMR', '/coin/xmr.png', 'XMR', 0, 0, 1, 0, 0, 0, 0, 0.05, 100.00000000, 0.01, 1.00000000, 0, 0, 0, NULL, b'0', NULL, NULL, 0, 'XMR', '', 1, '1111', 100.00000000, 0, NULL, NULL, 'XMR');
INSERT INTO `coin` VALUES (49, 'XRT', '/coin/xrt.png', 'XRT', 0, 1, 1, 1, 0, 1, 0, 0.01, 1000.00000000, 0.001, 0.10000000, 5, 0, 0, 0.01000000, b'0', NULL, NULL, 0, '比特币现金（BitcoinCash）与比特币相同，是一种基于去中心化，采用点对点网络与共识主动性，开放源代码，以区块链作为底层技术的加密货货币。', 'https://www.51mex.io/helpdetail?cate=3&id=14&cateTitle=%E5%B8%81%E7%A7%8D%E8%B5%84%E6%96%99', 0, NULL, 0.01000000, 0, NULL, NULL, 'XRT');
INSERT INTO `coin` VALUES (71, 'YFI', '/coin/YFI.png', 'YFI', 0, 0, 1, 0, 0, 0, 0, 10, 100000.00000000, 0.1, 10.00000000, 20, 0, 0, 0.00000000, b'0', NULL, NULL, 0, '', '', 0, '', 1.00000000, 0, NULL, NULL, 'YFI');

-- ----------------------------
-- Table structure for collect_symbol
-- ----------------------------
DROP TABLE IF EXISTS `collect_symbol`;
CREATE TABLE `collect_symbol`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `member_id` bigint(20) NULL DEFAULT NULL,
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `currency_id` int(11) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of collect_symbol
-- ----------------------------
INSERT INTO `collect_symbol` VALUES (1, '2025-04-18 23:38:55', 3, 'RUSK/USDT', 0);
INSERT INTO `collect_symbol` VALUES (2, '2025-04-24 16:35:04', 15, 'RUSK/USDT', 0);
INSERT INTO `collect_symbol` VALUES (4, '2025-04-26 15:24:18', 16, 'RUSK/USDT', 0);

-- ----------------------------
-- Table structure for contract_coin
-- ----------------------------
DROP TABLE IF EXISTS `contract_coin`;
CREATE TABLE `contract_coin`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `base_coin_scale` int(11) NOT NULL,
  `base_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `close_fee` decimal(18, 8) NULL DEFAULT 0.00010000 COMMENT '平仓手续费',
  `coin_scale` int(11) NOT NULL,
  `coin_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `enable` int(11) NULL DEFAULT 1 COMMENT '状态',
  `enable_market_buy` int(11) NULL DEFAULT 1 COMMENT '是否启用市价开仓做多',
  `enable_market_sell` int(11) NULL DEFAULT 1 COMMENT '是否启用市价开仓做空',
  `enable_open_buy` int(11) NULL DEFAULT 1 COMMENT '是否允许开仓做多',
  `enable_open_sell` int(11) NULL DEFAULT 1 COMMENT '是否允许开仓做空',
  `enable_trigger_entrust` int(11) NULL DEFAULT 1 COMMENT '是否启用开仓计划委托',
  `exchangeable` int(11) NULL DEFAULT 1 COMMENT '是否可交易',
  `fee_percent` decimal(18, 8) NULL DEFAULT 0.00100000 COMMENT '隔夜费率',
  `interval_hour` int(11) NULL DEFAULT 1 COMMENT '点差类型',
  `leverage` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `leverage_type` int(11) NULL DEFAULT 1 COMMENT '点差类型',
  `maintenance_margin_rate` decimal(18, 8) NULL DEFAULT 0.00500000 COMMENT '维持保证金率',
  `maker_fee` decimal(18, 8) NULL DEFAULT 0.00010000 COMMENT '平多手续费',
  `max_share` decimal(18, 8) NULL DEFAULT 1000.00000000 COMMENT '最大手数',
  `min_share` decimal(18, 8) NULL DEFAULT 1.00000000 COMMENT '最小手数',
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `open_fee` decimal(18, 8) NULL DEFAULT 0.00010000 COMMENT '开仓手续费',
  `share_number` decimal(18, 8) NULL DEFAULT NULL COMMENT '单位手数',
  `sort` int(11) NOT NULL,
  `spread` decimal(18, 8) NULL DEFAULT NULL COMMENT '点差',
  `spread_type` int(11) NULL DEFAULT 1 COMMENT '点差类型',
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `taker_fee` decimal(18, 8) NULL DEFAULT 0.00010000 COMMENT '平空手续费',
  `total_close_fee` decimal(26, 8) NULL DEFAULT NULL COMMENT '合约总平仓手续费',
  `total_loss` decimal(26, 8) NULL DEFAULT NULL COMMENT '合约平台亏损',
  `total_open_fee` decimal(26, 8) NULL DEFAULT NULL COMMENT '合约总开仓手续费',
  `total_profit` decimal(26, 8) NULL DEFAULT NULL COMMENT '合约平台盈利',
  `type` int(11) NULL DEFAULT 0 COMMENT '合约类型',
  `visible` int(11) NULL DEFAULT 1 COMMENT '前台可见状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1006 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of contract_coin
-- ----------------------------
INSERT INTO `contract_coin` VALUES (1, 4, 'USDT', 0.00010000, 4, 'BTC', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 8, '100', 2, 0.00500000, 0.00010000, 99999999.00000000, 1.00000000, 'BTC/USDT', 0.00010000, 0.00100000, 1, 0.00000000, 0, 'BTC/USDT', 0.00010000, 18272.27000460, 651473.01269973, 18372.68107517, 2987213.02211700, 0, 1);
INSERT INTO `contract_coin` VALUES (2, 4, 'USDT', 0.00010000, 4, 'ETH', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 8, '100', 2, 0.00500000, 0.00010000, 1000.00000000, 1.00000000, 'ETH/USDT', 0.00010000, 100.00000000, 1, 0.00000000, 0, 'ETH/USDT', 0.00010000, 0.00000000, 0.00000000, 0.02000000, 0.00000000, 0, 1);
INSERT INTO `contract_coin` VALUES (3, 4, 'USDT', 0.00010000, 4, 'LTC', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 8, '100', 2, 0.00500000, 0.00010000, 1000.00000000, 1.00000000, 'LTC/USDT', 0.00010000, 100.00000000, 1, 0.00000000, 0, 'LTC/USDT', 0.00010000, 0.00000000, 0.00000000, 0.01000000, 0.00000000, 0, 1);
INSERT INTO `contract_coin` VALUES (5, 2, 'USDT', 0.00010000, 2, 'FIL', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 1, '100', 2, 0.00500000, 0.00010000, 1000.00000000, 1.00000000, 'FIL/USDT', 0.00010000, 100.00000000, 1, 0.00000000, 0, 'FIL/USDT', 0.00010000, 0.00000000, 0.00000000, 0.00000000, 0.00000000, 0, 1);
INSERT INTO `contract_coin` VALUES (6, 2, 'USDT', 0.00010000, 2, 'TRUMP', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 1, '100', 2, 0.00500000, 0.00010000, 1000.00000000, 1.00000000, 'TRUMP/USDT', 0.00010000, 100.00000000, 1, 0.00000000, 0, 'TRUMP/USDT', 0.00010000, 0.00000000, 0.00000000, 0.00000000, 0.00000000, 0, 1);
INSERT INTO `contract_coin` VALUES (888, 4, 'USDT', 0.00010000, 4, 'USDT', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 8, '100', 2, 0.00500000, 0.00010000, 99999999.00000000, 1.00000000, 'USDT', 0.00010000, 0.00100000, 1, 0.00000000, 0, 'USDT/USDT', 0.00010000, 18272.27000010, 651473.01269973, 18372.39001170, 2987213.02211700, 0, 1);
INSERT INTO `contract_coin` VALUES (1001, 4, 'USDT', 0.00010000, 4, 'LSH', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 8, '100', 2, 0.00500000, 0.00010000, 99999999.00000000, 1.00000000, 'LSH', 0.00010000, 0.00100000, 1, 0.00000000, 0, 'LSH/USDT', 0.00010000, 18272.27000460, 651473.01269973, 18372.68107517, 2987213.02211700, 0, 0);
INSERT INTO `contract_coin` VALUES (1002, 4, 'USDT', 0.00010000, 4, 'TRX', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 8, '100', 2, 0.00500000, 0.00010000, 1000.00000000, 1.00000000, 'TRX', 0.00010000, 100.00000000, 1, 0.00000000, 0, 'TRX/USDT', 0.00010000, 0.00000000, 0.00000000, 0.02000000, 0.00000000, 0, 1);
INSERT INTO `contract_coin` VALUES (1003, 4, 'USDT', 0.00010000, 4, 'BNB', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 8, '100', 2, 0.00500000, 0.00010000, 1000.00000000, 1.00000000, 'BNB/USDT', 0.00010000, 0.01000000, 1, 0.00000000, 0, 'BNB/USDT', 0.00010000, 0.00000000, 0.00000000, 0.01000000, 0.00000000, 0, 1);
INSERT INTO `contract_coin` VALUES (1004, 2, 'USDT', 0.00000000, 2, 'ORDI', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 1, '100', 2, 0.00500000, 0.00010000, 1000.00000000, 1.00000000, 'ORDI/USDT', 0.01000000, 10.00000000, 1, 0.00000000, 0, 'ORDI/USDT', 0.00010000, 0.00000000, 0.00000000, 0.00000000, 0.00000000, 0, 1);
INSERT INTO `contract_coin` VALUES (1005, 4, 'USDT', 0.00010000, 4, 'UNI', 1, 1, 1, 1, 1, 1, 1, 0.02000000, 8, '100', 2, 0.00500000, 0.00010000, 99999999.00000000, 1.00000000, 'UNI/USDT', 0.00010000, 0.00100000, 1, 0.00000000, 0, 'UNI/USDT', 0.00010000, 18272.27000010, 651473.01269973, 18372.39001170, 2987213.02211700, 0, 1);

-- ----------------------------
-- Table structure for contract_option_order
-- ----------------------------
DROP TABLE IF EXISTS `contract_option_order`;
CREATE TABLE `contract_option_order`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `base_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bet_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '投注金额',
  `coin_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_time` bigint(20) NULL DEFAULT NULL,
  `direction` int(11) NULL DEFAULT 1 COMMENT '方向',
  `fee` decimal(18, 8) NULL DEFAULT NULL COMMENT '手续费',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `option_id` bigint(20) NULL DEFAULT NULL,
  `option_no` int(11) NULL DEFAULT 0 COMMENT '合约序号',
  `result` int(11) NULL DEFAULT 1 COMMENT '参与结果',
  `reward_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '胜利奖金',
  `status` int(11) NULL DEFAULT 1 COMMENT '订单状态',
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `win_fee` decimal(18, 8) NULL DEFAULT NULL COMMENT '抽水',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of contract_option_order
-- ----------------------------

-- ----------------------------
-- Table structure for contract_order_entrust
-- ----------------------------
DROP TABLE IF EXISTS `contract_order_entrust`;
CREATE TABLE `contract_order_entrust`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `base_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `close_fee` decimal(18, 2) NULL DEFAULT NULL COMMENT '开仓手续费',
  `coin_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `contract_id` bigint(20) NULL DEFAULT NULL,
  `contract_order_entrust_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_time` bigint(20) NULL DEFAULT NULL,
  `current_price` decimal(18, 6) NULL DEFAULT NULL COMMENT '当前价',
  `direction` int(11) NULL DEFAULT 1 COMMENT '方向',
  `entrust_price` decimal(19, 2) NULL DEFAULT NULL,
  `entrust_type` int(11) NULL DEFAULT 0 COMMENT '委托订单类型',
  `is_blast` int(11) NULL DEFAULT 0 COMMENT '是否是计划委托的委托单',
  `is_from_spot` int(11) NULL DEFAULT 0 COMMENT '是否是计划委托的委托单',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `open_fee` decimal(18, 2) NULL DEFAULT NULL COMMENT '开仓手续费',
  `patterns` int(11) NULL DEFAULT 1 COMMENT '仓位模式',
  `principal_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '本金数量',
  `principal_unit` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `profit_and_loss` decimal(18, 2) NULL DEFAULT NULL COMMENT '盈亏',
  `share_number` decimal(18, 8) NULL DEFAULT NULL COMMENT '合约面值',
  `status` int(11) NULL DEFAULT NULL,
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `traded_price` decimal(19, 2) NULL DEFAULT NULL,
  `traded_volume` decimal(18, 6) NULL DEFAULT NULL COMMENT '委托数量',
  `trigger_price` decimal(19, 2) NULL DEFAULT NULL,
  `triggering_time` bigint(20) NULL DEFAULT NULL,
  `type` int(11) NULL DEFAULT NULL COMMENT '0：市价 1：限价 2：计划委托',
  `volume` decimal(18, 8) NULL DEFAULT NULL COMMENT '委托数量',
  `is_agree` int(11) NULL DEFAULT 0 COMMENT '是否同意协议',
  `is_reward` int(11) NULL DEFAULT 0 COMMENT '是否已返佣',
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `leverage` int(5) NULL DEFAULT 1 COMMENT '杠杆倍数  ',
  `category` int(5) NULL DEFAULT 0 COMMENT '0:虚拟币 1：股票 2：外汇 3：其他待定',
  `target_profit_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '止盈价',
  `stop_loss_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '止损价',
  `open_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '开仓价',
  `close_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '平仓价',
  `overnight_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '过夜费',
  `close_status` int(1) NULL DEFAULT 0 COMMENT '1：已经平仓   0：没有平仓',
  `orignal_symbol` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '原始平台币',
  `trader_uid` int(11) NULL DEFAULT 0 COMMENT '跟单交易员uid',
  `trader_order_type` int(5) NULL DEFAULT 0 COMMENT '0:普通订单  1：交易员订单   2：其他跟随的订单',
  `account` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `copy_id` int(11) NULL DEFAULT 0 COMMENT '跟随哪个订单Id',
  `blast_date` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of contract_order_entrust
-- ----------------------------
INSERT INTO `contract_order_entrust` VALUES (1, NULL, NULL, 'BTC', 1, 'S174725055540268', 1747250555407, 103587.310000, 0, 0.00, 0, 1, 0, 17, 0.40, 1, 20.00000000, 'USDT', 0.00, NULL, 4, 'BTC', 0.00, 0.000000, 0.00, 0, 0, 2000.00000000, 0, 0, '2025-05-15 03:22:35', 100, 0, 0.00, NULL, 103587.31, NULL, 0.00, 1, '', 0, 0, '472504519@qq.com', 0, '2025-05-15 09:53:12');
INSERT INTO `contract_order_entrust` VALUES (2, NULL, NULL, 'BTC', 1, 'S175025056382074', 1750250563823, 104519.050000, 0, 0.00, 0, 0, 0, 33, 0.00, 1, 0.13000000, 'USDT', 0.00, NULL, 4, 'BTC', 0.00, 40.000000, 0.00, 0, 0, 40.00000000, 0, 0, '2025-06-18 20:42:43', 303, 0, 0.00, NULL, 104519.05, NULL, 0.00, 1, '', 0, 0, 'abc202201tatq@gmail.com', 0, NULL);

-- ----------------------------
-- Table structure for copy_trader
-- ----------------------------
DROP TABLE IF EXISTS `copy_trader`;
CREATE TABLE `copy_trader`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `status` int(2) NULL DEFAULT 0,
  `uid` int(11) NULL DEFAULT NULL,
  `create_date` datetime(0) NULL DEFAULT NULL,
  `nickname` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `earning_rate` decimal(4, 2) NULL DEFAULT NULL,
  `win_rate` decimal(4, 2) NULL DEFAULT NULL,
  `followers_count` int(10) NULL DEFAULT 0,
  `join_time` bigint(20) NULL DEFAULT 0,
  `coins` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `follower_lever` int(4) NULL DEFAULT 1,
  `tran_count` int(10) NULL DEFAULT 0,
  `trader_category` smallint(1) NULL DEFAULT 0,
  `remarks` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `avatar` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `introduction` varchar(400) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `pledge` decimal(10, 2) NULL DEFAULT NULL,
  `account` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账号：一般就是email',
  `block_date` datetime(0) NULL DEFAULT NULL,
  `join_date` datetime(0) NULL DEFAULT NULL,
  `income` decimal(10, 2) NULL DEFAULT NULL,
  `total_rate` decimal(6, 2) NOT NULL COMMENT '累计收益率',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of copy_trader
-- ----------------------------

-- ----------------------------
-- Table structure for copy_trader_member
-- ----------------------------
DROP TABLE IF EXISTS `copy_trader_member`;
CREATE TABLE `copy_trader_member`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` int(11) NULL DEFAULT 0 COMMENT '用户id',
  `trader_id` int(11) NULL DEFAULT NULL COMMENT '交易员表id',
  `trader_uid` int(11) NULL DEFAULT 0 COMMENT '交易员对应的uid',
  `create_date` datetime(0) NULL DEFAULT NULL COMMENT '申请跟单时间',
  `follower_category` int(3) NULL DEFAULT 0 COMMENT '0：固定金额   1：固定比例',
  `all_invest_amount` decimal(10, 2) NULL DEFAULT NULL COMMENT '投资金额',
  `amount_per_order` decimal(10, 2) NULL DEFAULT NULL COMMENT '每单投资金额',
  `sl` decimal(10, 2) NULL DEFAULT NULL,
  `tp` decimal(10, 2) NULL DEFAULT NULL,
  `account` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户账号',
  `category` int(3) NULL DEFAULT 0 COMMENT '0:虚拟币 1：外汇 2：股票 3：其他待定',
  `status` smallint(3) NULL DEFAULT 1 COMMENT '1：正常     7:取消',
  `balance` decimal(10, 2) NULL DEFAULT NULL COMMENT '默认all_invest_amount  每次跟单减去跟单金额',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of copy_trader_member
-- ----------------------------
INSERT INTO `copy_trader_member` VALUES (4, 600856, 3, 600840, '2025-02-02 21:28:07', 0, 200.00, 10.00, 0.00, 0.00, NULL, 0, 1, NULL);

-- ----------------------------
-- Table structure for currency
-- ----------------------------
DROP TABLE IF EXISTS `currency`;
CREATE TABLE `currency`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `clone_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '克隆名称',
  `qrcode` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商家二维码',
  `address` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '商家地址',
  `get_address` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sort` int(11) NOT NULL DEFAULT 0,
  `logo` varchar(3000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `make_wallet` int(11) NULL DEFAULT NULL,
  `create_time` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `can_auto_withdraw` int(2) NULL DEFAULT 0 COMMENT '区块高度',
  `can_withdraw` tinyint(4) NULL DEFAULT 0 COMMENT '是否提现 1是 0 否',
  `can_recharge` tinyint(4) NULL DEFAULT 0 COMMENT '是否充值 1是 0 否',
  `can_transfer` tinyint(4) NULL DEFAULT 0 COMMENT '是否划转',
  `min_recharge_number` tinyint(4) NULL DEFAULT 0 COMMENT '最小充币数量',
  `decimal_scale` decimal(20, 4) NULL DEFAULT NULL,
  `min_tx_fee` decimal(23, 4) NULL DEFAULT NULL COMMENT '最小提币数量',
  `max_tx_fee` decimal(22, 4) NULL DEFAULT NULL COMMENT '最大提币数量',
  `cny_rate` decimal(10, 4) NULL DEFAULT NULL COMMENT '费率',
  `is_lever` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否杠杆币 0否 1是',
  `is_legal` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否法币 0否 1是',
  `is_match` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否撮合交易 0否 1是',
  `show_legal` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否显示法币商家 0否 1是',
  `chain_fee` tinyint(4) NULL DEFAULT 0 COMMENT '链上手续费',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '基于哪个区块链',
  `black_limt` int(11) NOT NULL DEFAULT 0 COMMENT '币种黑名单限制数量',
  `infolink` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `is_mining` tinyint(4) NULL DEFAULT 0 COMMENT '是否交易挖矿',
  `enable_rpc` int(11) NULL DEFAULT 0,
  `liberate_rate` decimal(20, 4) NULL DEFAULT NULL COMMENT '每次释放交易百分比',
  `day_liberate_rate` decimal(20, 4) NULL DEFAULT NULL COMMENT '每天最多释放总金额百分比',
  `deposit_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `total_account` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `is_micro` tinyint(4) NULL DEFAULT 0 COMMENT '是否秒合约币 0否 1是',
  `open_microtrade` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `price` decimal(20, 6) NULL DEFAULT NULL,
  `parent_id` int(11) NULL DEFAULT NULL,
  `insurancable` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否可买保险',
  `micro_trade_fee` decimal(10, 2) NULL DEFAULT NULL COMMENT '微交易手续费%',
  `micro_min` decimal(20, 8) NULL DEFAULT NULL COMMENT '最小下单数量',
  `micro_max` decimal(20, 8) NULL DEFAULT NULL COMMENT '最大下单数量',
  `micro_holdtrade_max` int(11) NOT NULL DEFAULT 0 COMMENT '最大持仓笔数',
  `account_type` int(11) NULL DEFAULT 0 COMMENT '显示划转',
  `isnew` smallint(1) NULL DEFAULT 0,
  `is_earn` smallint(1) NULL DEFAULT 0,
  `display_home` int(2) NULL DEFAULT NULL COMMENT '1：显示在首页  0：不显示在首页',
  `spread` decimal(18, 8) NULL DEFAULT 1.00000000,
  `spread_type` int(2) NULL DEFAULT NULL,
  `withdraw_scale` int(5) NULL DEFAULT 2,
  `category` int(3) NULL DEFAULT 0,
  `min_recharge_amount` decimal(18, 8) NULL DEFAULT NULL,
  `changes` decimal(10, 2) NULL DEFAULT NULL,
  `is_platform_coin` smallint(1) NULL DEFAULT 0,
  `max_withdraw_amount` decimal(10, 2) NULL DEFAULT NULL,
  `min_withdraw_amount` decimal(10, 2) NULL DEFAULT NULL,
  `is_display` smallint(1) NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 980 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of currency
-- ----------------------------
INSERT INTO `currency` VALUES (1, 'AGLD', NULL, NULL, NULL, '', 10, '', NULL, 0, 0, 0, 0, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, 1, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (23, 'USDT', 'USDT', NULL, NULL, '', 10000, '/coin/icon-USDT.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 9999999999.0000, 0.1000, 1, 1, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '31', '', 1, NULL, 1.000000, 0, 0, 0.00, 1.00000000, 10000000000.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (32, 'BTC', '', NULL, NULL, '', 1, '/coin/btc.png', 0, 1576243111, 1, 0, 1, 1, 1, 1, 18.0000, 0.0001, 0.0000, 1.0000, 1, 1, 1, 0, 0, 'btc', 0, NULL, 0, 0, 0.0000, 0.0000, '', NULL, 1, NULL, 19491.220000, 0, 0, 0.00, 0.00000000, 1000000.00000000, 10, 1, 0, 1, 1, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (33, 'EOS', '', NULL, NULL, '', 12, '/coin/new_icon_eos_64.png', 0, 1576243372, 1, 0, 1, 1, 0, 0, 18.0000, 100.0000, 0.0000, 1.0000, 0, 0, 1, 0, 0, 'btc', 0, NULL, 0, 0, 0.0000, 0.0000, '', NULL, 1, NULL, 0.000000, 0, 1, 0.00, 0.00000000, 1000000.00000000, 10, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (35, 'ETH', '', NULL, NULL, '', 2, '/coin/new_icon_eth_64.png', 0, 1577417066, 1, 0, 1, 1, 1, 1, 18.0000, 0.0100, 0.0000, 1.0000, 1, 1, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '', NULL, 1, NULL, 0.000000, 0, 1, 0.00, 0.00000000, 1000000.00000000, 10, 1, 0, 1, 1, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (36, 'LINK', '', NULL, NULL, '', 14, '/coin/new_icon_xrp_64.png', 0, 1577417237, 1, 0, 1, 1, 0, 0, 18.0000, 2.0000, 0.0000, 2.0000, 0, 0, 1, 0, 0, 'btc', 0, NULL, 0, 0, 0.0000, 0.0000, '', NULL, 1, NULL, 0.399700, 0, 1, 1.00, 0.00000000, 1000000.00000000, 10, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (37, 'BCH', '', NULL, NULL, '', 10, '/coin/bch-64x64.png', 0, 1577417377, 1, 0, 1, 1, 0, 0, 18.0000, 3.0000, 0.0000, 2.0000, 0, 0, 1, 0, 0, 'btc', 0, NULL, 0, 0, 0.0000, 0.0000, '', NULL, 1, NULL, 113.040000, 0, 1, 1.00, 1.00000000, 1000000.00000000, 10, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (38, 'LTC', '', NULL, NULL, '', 4, '/coin/ltc.png', 0, 1577417599, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 0.0000, 1.0000, 0, 0, 1, 0, 0, 'btc', 0, NULL, 0, 0, 0.0000, 0.0000, '', NULL, 1, NULL, 0.000000, 0, 1, 0.00, 0.00000000, 1000000.00000000, 10, 0, 0, 1, 1, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (39, 'ETC', '', NULL, NULL, '', 11, '/coin/new_icon_etc_64.png', 0, 1601717374, 1, 0, 1, 1, 0, 0, 18.0000, 5.0000, 10000.0000, 2.0000, 0, 0, 1, 0, 0, 'eth', 0, NULL, 0, 0, 0.0000, 0.0000, '', NULL, 1, NULL, 20.068900, 0, 1, 0.00, 0.00000000, 1000000.00000000, 10, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (40, 'FIL', '', NULL, NULL, '', 7, '/coin/new_icon_fil_64.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 10000.0000, 2.0000, 1, 0, 1, 0, 1, 'eostoken', 0, NULL, 0, 0, 0.0000, 0.0000, '123123123', '', 1, NULL, 0.000000, 0, 0, 0.00, 1.00000000, 10000.00000000, 1000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (42, 'SHIB', '', NULL, NULL, '', 12, '/coin/shib.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 10000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '5', '', 1, NULL, 0.000000, 0, 0, 0.00, 0.00000000, 100000000.00000000, 10, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (43, 'SUN', '', NULL, NULL, '', 16, '/coin/sun.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 1000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '8', '', 1, NULL, 0.000000, 0, 0, 0.00, 0.00000000, 10000000.00000000, 1000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (44, 'MASS', '', NULL, NULL, '', 18, '/coin/mass.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 1000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '9', '', 1, NULL, 0.000000, 0, 0, 0.00, 1.00000000, 100000000.00000000, 1000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (45, 'DOT', '', NULL, NULL, '', 8, '/coin/new_icon_dot_64.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 100000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '15', '', 1, NULL, 0.000000, 0, 0, 0.00, 1.00000000, 10000000.00000000, 1000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (46, 'ADA', '', NULL, NULL, '', 5, '/coin/new_icon_ada_64.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 1000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '18', '', 1, NULL, 0.000000, 0, 0, 0.00, 1.00000000, 10000000.00000000, 10000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (47, 'DOGE', '', NULL, NULL, '', 8, '/coin/new_icon_doge_64.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 10000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '19', '', 1, NULL, 0.000000, 0, 0, 0.00, 1.00000000, 10000000.00000000, 10000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (48, 'MASK', '', NULL, NULL, '', 1877, '/coin/mask.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 100000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '20', '', 1, NULL, 0.000000, 0, 0, 0.00, 1.00000000, 100000000.00000000, 10000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (49, 'XRT', '', NULL, NULL, '', 2112, '/coin/xrt.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 1000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '22', '', 1, NULL, 0.000000, 0, 0, 0.00, 1.00000000, 10000000.00000000, 1000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (50, 'DASH', '', NULL, NULL, '', 19, '/coin/dash.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 100000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '24', '', 1, NULL, 0.000000, 0, 0, 0.00, 1.00000000, 100000000.00000000, 1000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (52, 'SIC', '', NULL, NULL, '', 2432, '/coin/sic.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 1000000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '28', '', 1, NULL, 0.000000, 0, 0, 0.00, 1.00000000, 100000000.00000000, 100000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (53, 'DAM', '', NULL, NULL, '', 290, '/coin/dam.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 100000000.0000, 0.1000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '29', '', 1, NULL, 0.000000, 0, 0, 0.00, 0.00000000, 100000000.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (57, 'USDC', '', NULL, NULL, '', 20, '/coin/usdc.png', 0, 0, 1, 0, 0, 0, 1, 0, 18.0000, 1.0000, 100.0000, 0.1000, 1, 1, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 1.000000, 0, 0, 0.00, 1.00000000, 10.00000000, 10000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (59, 'TRX', '', NULL, NULL, '', 3, '/coin/trx.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 100000.0000, 1.0000, 0, 1, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 0.055200, 0, 0, 0.00, 1.00000000, 1000000.00000000, 1, 0, 0, 1, 1, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (65, 'LDO', '', NULL, NULL, '', 31, '/coin/ldo.png', 0, 0, 1, 0, 0, 0, 0, 0, 19.0000, 5.0000, 40000000.0000, 2.0000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '0xBBbbCA6A901c926F240b89EacB641d8Aec7AEafD', '', 1, NULL, 0.247300, 0, 1, 0.00, 0.00000000, 40000000.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (66, 'SOL', '', NULL, NULL, '', 9, '/coin/new_icon_sol_64.png', 0, 0, 1, 0, 1, 1, 0, 0, 4.0000, 0.1000, 10000000.0000, 2.0000, 1, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 14.640000, 0, 1, 0.00, 0.00000000, 10000000.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (67, 'BNB', '', NULL, NULL, '', 4, '/coin/1839.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 10000000.0000, 1.0000, 1, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '6', '', 1, NULL, 0.000000, 0, 0, 0.00, 0.00000000, 1000000.00000000, 1000000, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (68, 'APT', '', NULL, NULL, '', 13, '/coin/apt.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 0.1000, 100000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 40.176900, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (69, 'XMR', '', NULL, NULL, '', 23, '/coin/xmr.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 0.0100, 1000000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 122.600000, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (70, 'XLM', '', NULL, NULL, '', 32, '/coin/xlm.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 10.0000, 10000000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 0.089200, 0, 0, 0.00, 0.00000000, 10000000.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (71, 'YFI', '', NULL, NULL, '', 35, '/coin/YFI.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 0.0010, 10000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 6457.590000, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (72, 'LET', '', NULL, NULL, '', 200, '/coin/let.png', 0, 0, 1, 0, 0, 0, 0, 0, 6.0000, 10000.0000, 100000000000.0000, 1.0000, 0, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '0xfa3118b34522580c35ae27f6cf52da1dbb756288', '', 1, NULL, 0.000690, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (73, 'AVAX', '', NULL, NULL, '', 33, '/coin/avax.png', 0, 0, 1, 0, 1, 1, 0, 0, 18.0000, 2000.0000, 10000000000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 0.001100, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (75, 'BLZ', '', NULL, NULL, '', 22, '/coin/blz.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 20.0000, 200000000.0000, 2.0000, 0, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '0x5732046A883704404F284Ce41FfADd5b007FD668', '', 1, NULL, 0.061700, 0, 1, 0.00, 0.00000000, 10000000.00000000, 10, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (76, 'WTC', '', NULL, NULL, '', 250, '/coin/wtc.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 10.0000, 100000000.0000, 2.0000, 0, 0, 1, 0, 0, 'erc20', 0, NULL, 0, 0, 0.0000, 0.0000, '0xb7cB1C96dB6B22b0D3d9536E0108d062BD488F74', '', 1, NULL, 0.218500, 0, 1, 0.00, 0.00000000, 10000000.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (77, 'IOTA', '', NULL, NULL, '', 15, '/coin/IOTA.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 10.0000, 100000000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 0.216300, 0, 1, 0.00, 0.00000000, 100000000.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (79, 'ORDI', '', NULL, NULL, '', 27, '/coin/ordi.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 1000000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 0.675300, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 0, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (80, 'ICP', '', NULL, NULL, '', 28, '/coin/icp.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 10000000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 1.058460, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (81, 'VND', '', NULL, NULL, '', 302, '/coin/EUR.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 10000000.0000, 2.0000, 0, 1, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 1.041600, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (82, 'THB', '', NULL, NULL, '', 303, '/coin/GBP.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 10000000.0000, 2.0000, 0, 1, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 0, NULL, 1.209200, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (84, 'IDR', '', NULL, NULL, '', 305, '/coin/NZD.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 10.0000, 10000000.0000, 2.0000, 0, 1, 0, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 0, NULL, 0.625000, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (85, 'NEAR', '', NULL, NULL, '', 29, '/coin/near.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 2.0000, 10000000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 0.726900, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (87, 'IMX', '', NULL, NULL, '', 34, '/coin/imx.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 20.0000, 100000000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 0.051730, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (88, 'ATOM', '', NULL, NULL, '', 30, '/coin/atom.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 20.0000, 100000000.0000, 2.0000, 0, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 0.053790, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (90, 'CVC', '', NULL, NULL, '', 26, '/coin/CVC.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 20.0000, 10000000.0000, 2.0000, 1, 0, 1, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 1, NULL, 0.099400, 0, 1, 0.00, 0.00000000, 100000000.00000000, 10, 0, 0, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (92, 'TUSD', '', NULL, NULL, '', 24, '/coin/tusd.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 0.0000, 1.0000, 1, 0, 1, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 1, NULL, 1.000000, 0, 0, 0.00, 1.00000000, 100000.00000000, 0, 0, 0, 0, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (93, 'HBAR', '', NULL, NULL, '', 25, '/coin/hbar.png', 0, 0, 1, 0, 0, 0, 0, 0, 18.0000, 1.0000, 0.0000, 1.0000, 1, 0, 1, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 1, NULL, 1.000000, 0, 1, 0.00, 0.00000000, NULL, 0, 0, 0, 0, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (94, 'HC', 'DENT', NULL, NULL, '', 8, '/coin/rusk.jpg', 1, 0, 1, 0, 1, 1, 0, 0, 18.0000, 1.0000, 1000000000.0000, 1.0000, 1, 1, 1, 0, 0, 'btc', 0, NULL, 0, 0, NULL, NULL, '', '', 1, NULL, 1.000000, 0, 0, 0.00, 0.00100000, 999999999999.00000000, 1000, 0, 1, 1, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (100, 'TRUMP', NULL, NULL, NULL, '', 6, '/coin/trump.png', 1, 0, 1, 0, 1, 1, 0, 0, 0.0000, 0.0000, 999999.0000, 0.0000, 0, 1, 0, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 0, NULL, 0.000000, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 0, 1, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (101, 'EUR', NULL, NULL, NULL, '', 0, '', 1, 0, 0, 0, 0, 0, 0, 0, 0.0000, 0.0000, 999999.0000, 0.0000, 0, 1, 0, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 0, NULL, 0.000000, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 0, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (102, 'GBP', NULL, NULL, NULL, '', 0, '', 1, 0, 1, 0, 0, 0, 0, 0, 0.0000, 0.0000, 999999.0000, 0.0000, 0, 1, 0, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 0, NULL, 0.000000, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 0, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (888, 'INR', NULL, NULL, NULL, '', 0, '', 1, 0, 1, 0, 0, 0, 0, 0, 0.0000, 0.0000, 999999.0000, 0.0000, 0, 1, 0, 0, 0, '', 0, NULL, 0, 0, 0.0000, 0.0000, '', '', 0, NULL, 0.000000, 0, 0, 0.00, 0.00000000, 0.00000000, 0, 0, 0, 0, 0, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (889, 'UNI', '', NULL, NULL, '', 3, '/coin/uni.png', -1, 0, 1, 0, 1, 1, 0, 0, 18.0000, 10.0000, 100000.0000, 0.1000, 1, 1, 1, 0, 0, 'erc20', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, 1000000.000000, 0, 0, 0.00, NULL, NULL, 0, 0, 0, 0, 1, 0.00000000, 1, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (902, 'PEPE', NULL, NULL, NULL, '', 200, '/coin/pepe.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (903, 'CREAM', NULL, NULL, NULL, '', 3, '', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (904, 'NIL', NULL, NULL, NULL, '', 37, '/coin/nil.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (905, 'ALCX', NULL, NULL, NULL, '', 39, '', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (906, '1000SATS', NULL, NULL, NULL, '', 39, '', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (907, 'DCR', NULL, NULL, NULL, '', 40, '', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (908, 'FUN', NULL, NULL, NULL, '', 41, '', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (909, 'DATA', NULL, NULL, NULL, '', 42, '', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (911, 'AAVE', NULL, NULL, NULL, '', 44, '/coin/aave.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (912, 'WLD', NULL, NULL, NULL, '', 45, '/coin/wld.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (913, 'TAO', NULL, NULL, NULL, '', 46, '/coin/tao.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (914, 'FDUSD', NULL, NULL, NULL, '', 47, '/coin/fdusd.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (915, 'POL', NULL, NULL, NULL, '', 48, '/coin/pol.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (916, 'VET', NULL, NULL, NULL, '', 49, '/coin/vet.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (917, 'ENA', NULL, NULL, NULL, '', 50, '/coin/ena.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (918, 'TIA', NULL, NULL, NULL, '', 51, '/coin/tia.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (919, 'RENDER', NULL, NULL, NULL, '', 52, '/coin/render.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (920, 'OP', NULL, NULL, NULL, '', 53, '/coin/op.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (921, 'ARB', NULL, NULL, NULL, '', 54, '/coin/arb.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (922, 'ATMO', NULL, NULL, NULL, '', 55, '', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (923, 'ALGO', NULL, NULL, NULL, '', 56, '/coin/algo.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (924, 'S', NULL, NULL, NULL, '', 57, '/coin/s.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (925, 'DEXE', NULL, NULL, NULL, '', 58, '/coin/dexe.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (926, 'ENS', NULL, NULL, NULL, '', 59, '/coin/ens.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (927, 'JUP', NULL, NULL, NULL, '', 60, '/coin/jup.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (928, 'FET', NULL, NULL, NULL, '', 61, '/coin/fet.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (929, 'BOINK', NULL, NULL, NULL, '', 62, '', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (930, 'BONK', NULL, NULL, NULL, '', 62, '/coin/bonk.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (931, 'MKR', NULL, NULL, NULL, '', 101, '/coin/mkr.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (932, 'CRV', NULL, NULL, NULL, '', 102, '/coin/crv.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (933, 'MOVE', NULL, NULL, NULL, '', 103, '/coin/move.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (934, 'BNSOL', NULL, NULL, NULL, '', 104, '/coin/bnsol.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (935, 'RAY', NULL, NULL, NULL, '', 105, '/coin/ray.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (936, 'STX', NULL, NULL, NULL, '', 106, '/coin/stx.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (937, 'INJ', NULL, NULL, NULL, '', 107, '/coin/inj.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (938, 'SEI', NULL, NULL, NULL, '', 108, '/coin/sei.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (939, 'THETA', NULL, NULL, NULL, '', 109, '/coin/theta.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (940, 'FORM', NULL, NULL, NULL, '', 110, '/coin/form.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (941, 'QNT', NULL, NULL, NULL, '', 111, '/coin/qnt.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (942, 'GALA', NULL, NULL, NULL, '', 112, '/coin/gala.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (943, 'SAND', NULL, NULL, NULL, '', 113, '/coin/sand.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (944, 'GRT', NULL, NULL, NULL, '', 114, '/coin/grt.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (945, 'AXS', NULL, NULL, NULL, '', 115, '/coin/axs.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (946, 'BERA', NULL, NULL, NULL, '', 116, '/coin/bera.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (947, 'NEO', NULL, NULL, NULL, '', 117, '/coin/neo.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (948, 'CAKE', NULL, NULL, NULL, '', 118, '/coin/cake.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (949, 'XTZ', NULL, NULL, NULL, '', 119, '/coin/xtz.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (950, 'NEXO', NULL, NULL, NULL, '', 120, '/coin/nexo.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (951, 'PYTH', NULL, NULL, NULL, '', 121, '/coin/pyth.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (952, 'PENDLE', NULL, NULL, NULL, '', 122, '/coin/pendle.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (953, 'JTO', NULL, NULL, NULL, '', 123, '/coin/jto.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (954, 'ZRO', NULL, NULL, NULL, '', 124, '/coin/zro.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (955, 'BTTC', NULL, NULL, NULL, '', 125, '/coin/bttc.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (956, 'FLOKI', NULL, NULL, NULL, '', 126, '/coin/floki.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (957, 'PAXG', NULL, NULL, NULL, '', 127, '/coin/paxg.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (958, 'KAIA', NULL, NULL, NULL, '', 128, '/coin/kaia.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (959, 'JASMY', NULL, NULL, NULL, '', 129, '/coin/jasmy.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (960, 'DYDX', NULL, NULL, NULL, '', 130, '/coin/dydx.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (961, 'WIF', NULL, NULL, NULL, '', 131, '/coin/wif.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (962, 'EGLD', NULL, NULL, NULL, '', 132, '/coin/egld.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (963, 'ZEC', NULL, NULL, NULL, '', 133, '/coin/zec.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (964, 'MANA', NULL, NULL, NULL, '', 133, '/coin/mana.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (965, 'FLOW', NULL, NULL, NULL, '', 135, '/coin/flow.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (966, 'KAVA', NULL, NULL, NULL, '', 136, '/coin/kava.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (967, 'NONIN', NULL, NULL, NULL, '', 137, '', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (968, 'STRK', NULL, NULL, NULL, '', 139, '/coin/strk.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (969, 'AR', NULL, NULL, NULL, '', 140, '/coin/ar.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);
INSERT INTO `currency` VALUES (970, 'APE', NULL, NULL, NULL, '', 141, '/coin/ape.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (971, 'CFX', NULL, NULL, NULL, '', 142, '/coin/cfx.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (972, 'XEC', NULL, NULL, NULL, '', 143, '/coin/xec.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (973, 'PENGU', NULL, NULL, NULL, '', 144, '/coin/pengu.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (974, 'RUNE', NULL, NULL, NULL, '', 145, '/coin/rune.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (975, 'BEAMX', NULL, NULL, NULL, '', 146, '/coin/beamx.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (976, 'CHZ', NULL, NULL, NULL, '', 147, '/coin/chz.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (977, 'RSR', NULL, NULL, NULL, '', 148, '/coin/rsr.png', NULL, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (978, 'DENT', NULL, NULL, NULL, '', 6, '', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, 0, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 0);
INSERT INTO `currency` VALUES (979, 'XRP', NULL, NULL, NULL, '', 200, '/coin/xrp.png', NULL, 0, 0, 0, 1, 1, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, '', 0, NULL, 0, 0, NULL, NULL, '', '', 0, NULL, NULL, NULL, 0, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 1.00000000, NULL, 2, 0, NULL, NULL, 0, NULL, NULL, 1);

-- ----------------------------
-- Table structure for deposit_coin
-- ----------------------------
DROP TABLE IF EXISTS `deposit_coin`;
CREATE TABLE `deposit_coin`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NULL DEFAULT NULL,
  `phone` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '????',
  `money` decimal(20, 5) NULL DEFAULT NULL COMMENT '????',
  `state` int(1) NULL DEFAULT 1 COMMENT '?? 1??? 2.??? 3.???',
  `voucher` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '??',
  `currency` int(11) NULL DEFAULT NULL COMMENT '??',
  `twd` decimal(20, 5) NULL DEFAULT NULL COMMENT '????',
  `created_at` datetime(0) NULL DEFAULT NULL,
  `updated_at` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `dianhui` smallint(1) NULL DEFAULT 0,
  `cashtype` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `truename` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `usdt_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `status` int(2) NULL DEFAULT 0,
  `order_no` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lang` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `audit_user` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '审核人',
  `hash6` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `beforeval` decimal(10, 2) NULL DEFAULT NULL COMMENT '账变前',
  `afterval` decimal(10, 2) NULL DEFAULT NULL COMMENT '账变后',
  `memo` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of deposit_coin
-- ----------------------------
INSERT INTO `deposit_coin` VALUES (1, 7, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 100000.00000, 1, 'https://rceexchange.co/upload/2025-04-20/1745112338668.jpg', 2, NULL, '2025-04-20 10:25:42', '2025-04-20 09:26', 0, 'TRC20', 'abc202201tatq@gmail.com', 'USDT', 1, 'R174511234192219', 'hk', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (2, 17, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 2.00000, 1, 'https://ucoin.pro/upload/2025-04-23/1745416048863.png', 2, NULL, '2025-04-23 22:47:34', '2025-05-03 19:01', 0, 'TRC20', '472504519@qq.com', 'USDT', 1, 'R174541605449578', 'zh', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (3, 16, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 2000000.00000, 1, 'https://rceexchange.co/upload/2025-04-25/1745591999935.jpg', 2, NULL, '2025-04-25 23:40:03', NULL, 0, 'TRC20', '3550642647@qq.com', 'USDT', 0, 'R174559200258673', 'zh', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `deposit_coin` VALUES (4, 16, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 2000000.00000, 1, 'https://rceexchange.co/upload/2025-04-25/1745591999935.jpg', 2, NULL, '2025-04-25 23:40:04', NULL, 0, 'TRC20', '3550642647@qq.com', 'USDT', 0, 'R174559200359212', 'zh', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `deposit_coin` VALUES (5, 19, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 1000.00000, 1, 'https://rceexchange.co/upload/2025-04-26/1745596683800.jpg', 2, NULL, '2025-04-26 00:58:06', '2025-04-25 23:59', 0, 'TRC20', '707794473@qq.com', 'USDT', 1, 'R174559668636986', 'zh', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (6, 19, NULL, '0x0933ba1BF737312dbaaC140075b81f29287870Df', 200000.00000, 1, 'https://rceexchange.co/upload/2025-04-26/1745596791071.jpg', 14, NULL, '2025-04-26 00:59:52', '2025-04-26 00:00', 0, 'BSC', '707794473@qq.com', 'RUSK', 1, 'R174559679196129', 'zh', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (7, 15, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 1000.00000, 1, 'https://rceexchange.co/upload/2025-04-26/1745596808563.jpg', 2, NULL, '2025-04-26 01:00:09', '2025-04-26 00:01', 0, 'TRC20', '1187466646@qq.com', 'USDT', 1, 'R174559680923045', 'zh', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (8, 17, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 10000.00000, 1, 'https://wivvuw.juyouwo.com/upload/2025-05-09/1746721666421.png', 2, NULL, '2025-05-09 01:27:51', '2025-05-09 00:28', 0, 'TRC20', '472504519@qq.com', 'USDT', 1, 'R174672167142278', 'zh', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (9, 24, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 10000.00000, 1, 'https://wivvuw.juyouwo.com/upload/2025-05-21/1747803911451.jpg', 2, NULL, '2025-05-21 14:05:13', '2025-05-21 13:06', 0, 'TRC20', 'assos@126.com', 'USDT', 1, 'R174780391314218', 'zh', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (10, 24, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 5500000.00000, 1, 'https://wivvuw.juyouwo.com/upload/2025-05-21/1747804037391.jpg', 2, NULL, '2025-05-21 14:07:28', '2025-05-21 13:10', 0, 'TRC20', 'assos@126.com', 'USDT', 1, 'R174780404764869', 'zh', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (11, 24, NULL, '0x0933ba1BF737312dbaaC140075b81f29287870Df', 15500000.00000, 1, 'https://wivvuw.juyouwo.com/upload/2025-05-21/1747804113500.jpg', 14, NULL, '2025-05-21 14:09:48', '2025-05-28 18:23', 0, 'BSC', 'assos@126.com', 'HC', -1, 'R174780418823344', 'zh', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (12, 24, NULL, '0x017aA6D6785979099D9b8D0263a4D192D7DE2baa', 1000000.00000, 1, 'https://wivvuw.juyouwo.com/upload/2025-05-21/1747804362522.jpg', 3, NULL, '2025-05-21 14:12:50', '2025-05-21 13:13', 0, 'ERC20', 'assos@126.com', 'ETH', 1, 'R174780437037549', 'zh', NULL, NULL, NULL, NULL, '');
INSERT INTO `deposit_coin` VALUES (13, 33, NULL, 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', 2000.00000, 1, 'https://wivvuw.juyouwo.com/upload/2025-05-24/1748075163479.jpg', 2, NULL, '2025-05-24 17:26:06', '2025-05-24 16:27', 0, 'TRC20', 'abc202201tatq@gmail.com', 'USDT', 1, 'R174807516590036', 'zh', NULL, NULL, NULL, NULL, '');

-- ----------------------------
-- Table structure for deposit_legal
-- ----------------------------
DROP TABLE IF EXISTS `deposit_legal`;
CREATE TABLE `deposit_legal`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `coin` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bankcode` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bankaddress` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `swift` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `truename` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收款人',
  `bankaccount` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `memo` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uid` int(10) NULL DEFAULT NULL,
  `account` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户账号(email)',
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `amount` decimal(10, 2) NULL DEFAULT NULL,
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '汇款截屏',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of deposit_legal
-- ----------------------------

-- ----------------------------
-- Table structure for exchange_coin
-- ----------------------------
DROP TABLE IF EXISTS `exchange_coin`;
CREATE TABLE `exchange_coin`  (
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `base_coin_scale` int(11) NULL DEFAULT NULL,
  `base_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `coin_scale` int(11) NULL DEFAULT NULL,
  `coin_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `enable` int(11) NOT NULL,
  `fee` decimal(8, 4) NULL DEFAULT NULL COMMENT '交易手续费',
  `sort` int(11) NOT NULL,
  `enable_market_buy` int(11) NULL DEFAULT 1 COMMENT '是否启用市价买',
  `enable_market_sell` int(11) NULL DEFAULT 1 COMMENT '是否启用市价卖',
  `min_sell_price` decimal(18, 8) NULL DEFAULT NULL COMMENT '最低挂单卖价',
  `flag` int(11) NULL DEFAULT 0 COMMENT '默认为0，1表示推荐',
  `max_trading_order` int(11) NULL DEFAULT 0 COMMENT '最大允许同时交易的订单数，0表示不限制',
  `max_trading_time` int(11) NULL DEFAULT 0 COMMENT '委托超时自动下架时间，单位为秒，0表示不过期',
  `instrument` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易类型，B2C2特有',
  `min_turnover` decimal(18, 8) NULL DEFAULT NULL COMMENT '最小挂单成交额',
  `max_volume` decimal(18, 8) NULL DEFAULT NULL COMMENT '最大下单量',
  `min_volume` decimal(18, 8) NULL DEFAULT NULL COMMENT '最小下单量',
  `zone` int(11) NULL DEFAULT 0,
  `clear_time` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '清盘时间',
  `end_time` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '结束时间',
  `publish_price` decimal(18, 8) NULL DEFAULT NULL COMMENT ' 分摊发行价格',
  `publish_type` int(11) NULL DEFAULT 1 COMMENT '发行活动类型 1:无活动,2:抢购发行,3:分摊发行',
  `start_time` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '开始时间',
  `exchangeable` int(11) NULL DEFAULT 1 COMMENT ' 是否可交易',
  `publish_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT ' 活动发行数量',
  `visible` int(11) NULL DEFAULT 1 COMMENT ' 前台可见状态',
  `max_buy_price` decimal(18, 8) NULL DEFAULT NULL COMMENT '最高买单价',
  `robot_type` int(11) NULL DEFAULT 0 COMMENT '机器人类型',
  `enable_buy` int(11) NULL DEFAULT 1 COMMENT '是否允许买',
  `enable_sell` int(11) NULL DEFAULT 1 COMMENT '是否允许卖',
  `logo` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `price` decimal(20, 8) NULL DEFAULT NULL,
  `open` decimal(20, 8) NULL DEFAULT NULL,
  `chg` decimal(10, 4) NULL DEFAULT NULL,
  `close` decimal(20, 8) NULL DEFAULT NULL,
  `currency_id` int(11) NULL DEFAULT 0,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `change1` decimal(20, 8) NULL DEFAULT NULL,
  `volume1` decimal(20, 8) NULL DEFAULT NULL,
  `id` int(10) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 107 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exchange_coin
-- ----------------------------
INSERT INTO `exchange_coin` VALUES ('ADA/USDT', 8, 'USDT', 8, 'ADA', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 1);
INSERT INTO `exchange_coin` VALUES ('AAVE/USDT', 8, 'USDT', 8, 'AAVE', 1, 0.0010, 4, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-14 15:26:31', '2019-09-14 15:26:31', NULL, 1, '2019-09-14 15:26:31', 2, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 2);
INSERT INTO `exchange_coin` VALUES ('BSV/USDT', 8, 'USDT', 8, 'BSV', 2, 0.0010, 5, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-17 14:49:23', '2019-09-17 14:49:23', NULL, 1, '2019-09-17 14:49:23', 2, 0.00000000, 2, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 3);
INSERT INTO `exchange_coin` VALUES ('DASH/USDT', 8, 'USDT', 8, 'DASH', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 5);
INSERT INTO `exchange_coin` VALUES ('DOGE/USDT', 8, 'USDT', 8, 'DOGE', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00000000, 0, '2021-05-13 15:43:30', '2021-05-13 15:43:30', NULL, 1, '2021-05-13 15:43:30', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 6);
INSERT INTO `exchange_coin` VALUES ('EOS/USDT', 8, 'USDT', 8, 'EOS', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-18 15:14:25', '2019-09-18 15:14:25', NULL, 1, '2019-09-18 15:14:25', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.71870000, 0.71720000, 0.0021, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 7);
INSERT INTO `exchange_coin` VALUES ('ETH/USDT', 8, 'USDT', 8, 'ETH', 1, 0.0010, 2, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-11 13:45:01', '2019-09-11 13:45:01', NULL, 1, '2019-09-11 13:45:01', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, '/coin/new_icon_eth_64.png', 1831.88000000, 1835.60000000, 0.0000, NULL, 35, '2025-03-04 17:28:45', NULL, NULL, 8);
INSERT INTO `exchange_coin` VALUES ('LTC/USDT', 8, 'USDT', 8, 'LTC', 1, 0.0010, 6, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00010000, 0, '2019-09-16 14:37:10', '2019-09-16 14:37:10', NULL, 1, '2019-09-16 14:37:10', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 82.43000000, 82.86000000, 0.0000, NULL, 38, '2025-03-04 17:28:45', NULL, NULL, 9);
INSERT INTO `exchange_coin` VALUES ('ORDI/USDT', 8, 'USDT', 8, 'ORDI', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00000000, 0, '2021-05-14 12:21:16', '2021-05-14 12:21:16', NULL, 1, '2021-05-14 12:21:16', 1, 0.00000000, 1, 1000000000.00000000, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 10);
INSERT INTO `exchange_coin` VALUES ('TEST/USDT', 8, 'USDT', 8, 'USDT', 1, 0.0010, 1000, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00000000, 0, '2021-03-25 14:08:45', '2021-03-25 14:08:45', NULL, 1, '2021-03-25 14:08:45', 1, 0.00000000, 1, 1000000000.00000000, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 11);
INSERT INTO `exchange_coin` VALUES ('TRUMP/USDT', 8, 'USDT', 8, 'TRUMP', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 9999999999.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 12);
INSERT INTO `exchange_coin` VALUES ('TRX/USDT', 8, 'USDT', 8, 'TRX', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 13);
INSERT INTO `exchange_coin` VALUES ('UNI/USDT', 8, 'USDT', 8, 'UNI', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00000000, 0, '2021-05-24 19:49:17', '2021-05-24 19:49:17', NULL, 1, '2021-05-24 19:49:17', 1, 0.00000000, 1, 1000000000.00000000, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 14);
INSERT INTO `exchange_coin` VALUES ('USDC/USDT', 8, 'USDT', 8, 'USDC', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 15);
INSERT INTO `exchange_coin` VALUES ('NIL/USDT', 8, 'USDT', 8, 'NIL', 1, 0.0010, 6, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 1.00000000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 16);
INSERT INTO `exchange_coin` VALUES ('AVAX/USDT', 8, 'USDT', 8, 'AVAX', 1, 1.0000, 12, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 1.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-22 20:03:22', NULL, NULL, 17);
INSERT INTO `exchange_coin` VALUES ('BCH/USDT', 8, 'USDT', 6, 'BCH', 1, 0.0010, 920, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:13:39', NULL, NULL, 18);
INSERT INTO `exchange_coin` VALUES ('APT/USDT', 8, 'USDT', 8, 'APT', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:14:25', NULL, NULL, 19);
INSERT INTO `exchange_coin` VALUES ('WLD/USDT', 8, 'USDT', 8, 'WLD', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:15:19', NULL, NULL, 20);
INSERT INTO `exchange_coin` VALUES ('TAO/USDT', 8, 'USDT', 8, 'TAO', 1, 0.0010, 3, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:15:55', NULL, NULL, 21);
INSERT INTO `exchange_coin` VALUES ('FDUSD/USDT', 8, 'USDT', 8, 'FDUSD', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:16:49', NULL, NULL, 22);
INSERT INTO `exchange_coin` VALUES ('POL/USDT', 8, 'USDT', 8, 'POL', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:17:36', NULL, NULL, 23);
INSERT INTO `exchange_coin` VALUES ('VET/USDT', 8, 'USDT', 8, 'VET', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:19:10', NULL, NULL, 24);
INSERT INTO `exchange_coin` VALUES ('ENA/USDT', 8, 'USDT', 8, 'ENA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:19:54', NULL, NULL, 25);
INSERT INTO `exchange_coin` VALUES ('TIA/USDT', 8, 'USDT', 8, 'TIA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:20:35', NULL, NULL, 26);
INSERT INTO `exchange_coin` VALUES ('RENDER/USDT', 8, 'USDT', 8, 'RENDER', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:21:28', NULL, NULL, 27);
INSERT INTO `exchange_coin` VALUES ('OP/USDT', 8, 'USDT', 8, 'OP', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:22:11', NULL, NULL, 28);
INSERT INTO `exchange_coin` VALUES ('ARB/USDT', 8, 'USDT', 8, 'ARB', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:22:46', NULL, NULL, 29);
INSERT INTO `exchange_coin` VALUES ('ALGO/USDT', 8, 'USDT', 8, 'ALGO', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:24:25', NULL, NULL, 31);
INSERT INTO `exchange_coin` VALUES ('S/USDT', 8, 'USDT', 8, 'S', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:24:56', NULL, NULL, 32);
INSERT INTO `exchange_coin` VALUES ('DEXE/USDT', 8, 'USDT', 8, 'DEXE', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:29:44', NULL, NULL, 33);
INSERT INTO `exchange_coin` VALUES ('ENS/USDT', 8, 'USDT', 8, 'ENS', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:30:25', NULL, NULL, 34);
INSERT INTO `exchange_coin` VALUES ('JUP/USDT', 8, 'USDT', 8, 'JUP', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:31:10', NULL, NULL, 35);
INSERT INTO `exchange_coin` VALUES ('ICP/USDT', 8, 'USDT', 8, 'ICP', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:31:49', NULL, NULL, 36);
INSERT INTO `exchange_coin` VALUES ('FET/USDT', 8, 'USDT', 8, 'FET', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:32:27', NULL, NULL, 37);
INSERT INTO `exchange_coin` VALUES ('BONK/USDT', 8, 'USDT', 8, 'BONK', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 1000.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:33:58', NULL, NULL, 38);
INSERT INTO `exchange_coin` VALUES ('MKR/USDT', 8, 'USDT', 8, 'MKR', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:36:10', NULL, NULL, 39);
INSERT INTO `exchange_coin` VALUES ('IMX/USDT', 8, 'USDT', 8, 'IMX', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:37:03', NULL, NULL, 40);
INSERT INTO `exchange_coin` VALUES ('LINK/USDT', 8, 'USDT', 6, 'LINK', 1, 0.0010, 33, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:37:37', NULL, NULL, 41);
INSERT INTO `exchange_coin` VALUES ('MOVE/USDT', 8, 'USDT', 8, 'MOVE', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:38:18', NULL, NULL, 42);
INSERT INTO `exchange_coin` VALUES ('BNSOL/USDT', 8, 'USDT', 8, 'BNSOL', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:39:30', NULL, NULL, 43);
INSERT INTO `exchange_coin` VALUES ('RAY/USDT', 8, 'USDT', 8, 'RAY', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:40:34', NULL, NULL, 44);
INSERT INTO `exchange_coin` VALUES ('STX/USDT', 8, 'USDT', 8, 'STX', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:41:15', NULL, NULL, 45);
INSERT INTO `exchange_coin` VALUES ('INJ/USDT', 8, 'USDT', 8, 'INJ', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:42:00', NULL, NULL, 46);
INSERT INTO `exchange_coin` VALUES ('SEI/USDT', 8, 'USDT', 8, 'SEI', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:42:43', NULL, NULL, 47);
INSERT INTO `exchange_coin` VALUES ('THETAUSDT', 8, 'USDT', 8, 'THETA', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:43:33', NULL, NULL, 48);
INSERT INTO `exchange_coin` VALUES ('LDO/USDT', 8, 'USDT', 8, 'LDO', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:44:15', NULL, NULL, 49);
INSERT INTO `exchange_coin` VALUES ('FORM/USDT', 8, 'USDT', 8, 'FORM', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:44:56', NULL, NULL, 50);
INSERT INTO `exchange_coin` VALUES ('QNT/USDT', 8, 'USDT', 8, 'QNT', 1, 0.0010, 2, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:45:58', NULL, NULL, 51);
INSERT INTO `exchange_coin` VALUES ('GALA/USDT', 8, 'USDT', 8, 'GALA', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 100.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:46:46', NULL, NULL, 52);
INSERT INTO `exchange_coin` VALUES ('SAND/USDT', 8, 'USDT', 8, 'SAND', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:47:37', NULL, NULL, 53);
INSERT INTO `exchange_coin` VALUES ('GRT/USDT', 8, 'USDT', 8, 'GRT', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 20.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:48:32', NULL, NULL, 54);
INSERT INTO `exchange_coin` VALUES ('AXS/USDT', 8, 'USDT', 8, 'AXS', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:49:45', NULL, NULL, 55);
INSERT INTO `exchange_coin` VALUES ('BERA/USDT', 8, 'USDT', 8, 'BERA', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:50:28', NULL, NULL, 56);
INSERT INTO `exchange_coin` VALUES ('NEO/USDT', 8, 'USDT', 8, 'NEO', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:51:06', NULL, NULL, 57);
INSERT INTO `exchange_coin` VALUES ('CAKE/USDT', 8, 'USDT', 8, 'CAKE', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:51:44', NULL, NULL, 58);
INSERT INTO `exchange_coin` VALUES ('XTZ/USDT', 8, 'USDT', 8, 'XTZ', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:52:22', NULL, NULL, 59);
INSERT INTO `exchange_coin` VALUES ('NEXO/USDT', 8, 'USDT', 8, 'NEXO', 1, 0.0010, 3, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:53:02', NULL, NULL, 60);
INSERT INTO `exchange_coin` VALUES ('PYTH/USDT', 8, 'USDT', 8, 'PYTH', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:53:51', NULL, NULL, 61);
INSERT INTO `exchange_coin` VALUES ('PENDLE/USDT', 8, 'USDT', 8, 'PENDLE', 1, 0.0010, 4, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:54:46', NULL, NULL, 62);
INSERT INTO `exchange_coin` VALUES ('JTO/USDT', 8, 'USDT', 8, 'JTO', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:55:27', NULL, NULL, 63);
INSERT INTO `exchange_coin` VALUES ('IOTA/USDT', 8, 'USDT', 8, 'IOTA', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:56:10', NULL, NULL, 64);
INSERT INTO `exchange_coin` VALUES ('ZRO/USDT', 8, 'USDT', 8, 'ZRO', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:56:41', NULL, NULL, 65);
INSERT INTO `exchange_coin` VALUES ('BTTC/USDT', 8, 'USDT', 8, 'BTTC', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10000.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:57:39', NULL, NULL, 66);
INSERT INTO `exchange_coin` VALUES ('FLOKI/USDT', 8, 'USDT', 8, 'FLOKI', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10000.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:58:23', NULL, NULL, 67);
INSERT INTO `exchange_coin` VALUES ('PAXG/USDT', 8, 'USDT', 8, 'PAXG', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:59:08', NULL, NULL, 68);
INSERT INTO `exchange_coin` VALUES ('KAIA/USDT', 8, 'USDT', 8, 'KAIA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:59:53', NULL, NULL, 69);
INSERT INTO `exchange_coin` VALUES ('JASMY/USDT', 8, 'USDT', 8, 'JASMY', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:00:37', NULL, NULL, 70);
INSERT INTO `exchange_coin` VALUES ('DYDX/USDT', 8, 'USDT', 8, 'DYDX', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:01:15', NULL, NULL, 71);
INSERT INTO `exchange_coin` VALUES ('WIF/USDT', 8, 'USDT', 8, 'WIF', 1, 0.0010, 3, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:01:50', NULL, NULL, 72);
INSERT INTO `exchange_coin` VALUES ('EGLD/USDT', 8, 'USDT', 8, 'EGLD', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:02:32', NULL, NULL, 73);
INSERT INTO `exchange_coin` VALUES ('ZEC/USDT', 8, 'USDT', 8, 'ZEC', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:03:03', NULL, NULL, 74);
INSERT INTO `exchange_coin` VALUES ('MANA/USDT', 8, 'USDT', 8, 'MANA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:03:38', NULL, NULL, 75);
INSERT INTO `exchange_coin` VALUES ('FLOW/USDT', 8, 'USDT', 8, 'FLOW', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:07:40', NULL, NULL, 76);
INSERT INTO `exchange_coin` VALUES ('KAVA/USDT', 8, 'USDT', 8, 'KAVA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:10:27', NULL, NULL, 77);
INSERT INTO `exchange_coin` VALUES ('RONIN/USDT', 8, 'USDT', 8, 'RONIN', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:11:25', NULL, NULL, 78);
INSERT INTO `exchange_coin` VALUES ('TUSD/USDT', 8, 'USDT', 8, 'TUSD', 1, 0.0010, 3, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:12:09', NULL, NULL, 79);
INSERT INTO `exchange_coin` VALUES ('STRK/USDT', 8, 'USDT', 8, 'STRK', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:12:48', NULL, NULL, 80);
INSERT INTO `exchange_coin` VALUES ('AR/USDT', 8, 'USDT', 8, 'AR', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:13:14', NULL, NULL, 81);
INSERT INTO `exchange_coin` VALUES ('APE/USDT', 8, 'USDT', 8, 'APE', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:13:57', NULL, NULL, 82);
INSERT INTO `exchange_coin` VALUES ('CFX/USDT', 8, 'USDT', 8, 'CFX', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:14:42', NULL, NULL, 83);
INSERT INTO `exchange_coin` VALUES ('XEC/USDT', 8, 'USDT', 8, 'XEC', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 100.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:15:16', NULL, NULL, 84);
INSERT INTO `exchange_coin` VALUES ('PENGU/USDT', 8, 'USDT', 8, 'PENGU', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 20.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:15:58', NULL, NULL, 85);
INSERT INTO `exchange_coin` VALUES ('RUNE/USDT', 8, 'USDT', 8, 'RUNE', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:16:41', NULL, NULL, 86);
INSERT INTO `exchange_coin` VALUES ('BEAMX/USDT', 8, 'USDT', 8, 'BEAMX', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 20.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:17:22', NULL, NULL, 87);
INSERT INTO `exchange_coin` VALUES ('CHZ/USDT', 8, 'USDT', 8, 'CHZ', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:17:53', NULL, NULL, 88);
INSERT INTO `exchange_coin` VALUES ('RSR/USDT', 8, 'USDT', 8, 'RSR', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:18:29', NULL, NULL, 89);
INSERT INTO `exchange_coin` VALUES ('COMP/USDT', 8, 'USDT', 8, 'COMP', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:19:11', NULL, NULL, 90);
INSERT INTO `exchange_coin` VALUES ('AXL/USDT', 8, 'USDT', 8, 'AXL', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:19:42', NULL, NULL, 91);
INSERT INTO `exchange_coin` VALUES ('FTT/USDT', 8, 'USDT', 8, 'FTT', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:20:11', NULL, NULL, 92);
INSERT INTO `exchange_coin` VALUES ('TWT/USDT', 8, 'USDT', 8, 'TWT', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:20:38', NULL, NULL, 93);
INSERT INTO `exchange_coin` VALUES ('LAYER/USDT', 8, 'USDT', 8, 'LAYER', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:21:18', NULL, NULL, 94);
INSERT INTO `exchange_coin` VALUES ('1000CHEEMS/USDT', 8, 'USDT', 8, '1000CHEEMS', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:22:11', NULL, NULL, 95);
INSERT INTO `exchange_coin` VALUES ('BTC/USDT', 8, 'USDT', 8, 'BTC', 1, 0.0010, 1, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 1500000.00000000, 0.00010000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 21:50:13', NULL, NULL, 96);
INSERT INTO `exchange_coin` VALUES ('PEPE/USDT', 8, 'USDT', 8, 'PEPE', 1, 0.0010, 6, 1, 1, 0.10000000, 0, 0, 0, NULL, 1.00000000, 100000.00000000, 100.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-27 02:52:23', NULL, NULL, 97);
INSERT INTO `exchange_coin` VALUES ('FIL/USDT', 8, 'USDT', 4, 'FIL', 1, 0.0010, 5, 1, 1, 0.10000000, 0, 0, 0, NULL, 1.00000000, 10000000.00000000, 1.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-27 02:53:24', NULL, NULL, 98);
INSERT INTO `exchange_coin` VALUES ('HC/USDT', 8, 'USDT', 8, 'AGLD', 1, 1.0000, 10, 1, 1, 0.10000000, 0, 0, 0, NULL, 1.00000000, 9999999999.00000000, 1.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-30 02:45:42', NULL, NULL, 99);
INSERT INTO `exchange_coin` VALUES ('XRP/USDT', NULL, 'USDT', 6, 'XRP', 1, 0.0010, 30, 1, 1, NULL, 0, 0, 0, NULL, NULL, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-04-16 15:29:30', NULL, NULL, 100);
INSERT INTO `exchange_coin` VALUES ('SHIB/USDT', NULL, 'USDT', 8, 'SHIB', 1, 0.0010, 50, 1, 1, NULL, 0, 0, 0, NULL, NULL, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-04-16 15:30:17', NULL, NULL, 101);
INSERT INTO `exchange_coin` VALUES ('DOT/USDT', NULL, 'USDT', 6, 'DOT', 1, 0.0010, 30, 1, 1, NULL, 0, 0, 0, NULL, NULL, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-04-16 15:31:10', NULL, NULL, 102);
INSERT INTO `exchange_coin` VALUES ('BNB/USDT', NULL, 'USDT', 4, 'BNB', 1, 0.0010, 15, 1, 1, NULL, 0, 0, 0, NULL, NULL, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-04-16 15:31:56', NULL, NULL, 103);
INSERT INTO `exchange_coin` VALUES ('MASK/USDT', NULL, 'USDT', 8, 'MASK', 1, 0.0010, 56, 1, 1, NULL, 0, 0, 0, NULL, NULL, NULL, 1.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-04-16 15:32:40', NULL, NULL, 104);
INSERT INTO `exchange_coin` VALUES ('CRV/USDT', NULL, 'USDT', 6, 'CRV', 1, 0.0010, 30, 1, 1, NULL, 0, 0, 0, NULL, NULL, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-04-16 15:33:24', NULL, NULL, 105);
INSERT INTO `exchange_coin` VALUES ('ETC/USDT', NULL, 'USDT', 4, 'ETC', 1, 0.0010, 40, 1, 1, NULL, 0, 0, 0, NULL, NULL, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-04-16 15:34:03', NULL, NULL, 106);

-- ----------------------------
-- Table structure for exchange_coin_copy1
-- ----------------------------
DROP TABLE IF EXISTS `exchange_coin_copy1`;
CREATE TABLE `exchange_coin_copy1`  (
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `base_coin_scale` int(11) NULL DEFAULT NULL,
  `base_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `coin_scale` int(11) NULL DEFAULT NULL,
  `coin_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `enable` int(11) NOT NULL,
  `fee` decimal(8, 4) NULL DEFAULT NULL COMMENT '交易手续费',
  `sort` int(11) NOT NULL,
  `enable_market_buy` int(11) NULL DEFAULT 1 COMMENT '是否启用市价买',
  `enable_market_sell` int(11) NULL DEFAULT 1 COMMENT '是否启用市价卖',
  `min_sell_price` decimal(18, 8) NULL DEFAULT NULL COMMENT '最低挂单卖价',
  `flag` int(11) NULL DEFAULT 0 COMMENT '默认为0，1表示推荐',
  `max_trading_order` int(11) NULL DEFAULT 0 COMMENT '最大允许同时交易的订单数，0表示不限制',
  `max_trading_time` int(11) NULL DEFAULT 0 COMMENT '委托超时自动下架时间，单位为秒，0表示不过期',
  `instrument` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易类型，B2C2特有',
  `min_turnover` decimal(18, 8) NULL DEFAULT NULL COMMENT '最小挂单成交额',
  `max_volume` decimal(18, 8) NULL DEFAULT NULL COMMENT '最大下单量',
  `min_volume` decimal(18, 8) NULL DEFAULT NULL COMMENT '最小下单量',
  `zone` int(11) NULL DEFAULT 0,
  `clear_time` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '清盘时间',
  `end_time` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '结束时间',
  `publish_price` decimal(18, 8) NULL DEFAULT NULL COMMENT ' 分摊发行价格',
  `publish_type` int(11) NULL DEFAULT 1 COMMENT '发行活动类型 1:无活动,2:抢购发行,3:分摊发行',
  `start_time` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '开始时间',
  `exchangeable` int(11) NULL DEFAULT 1 COMMENT ' 是否可交易',
  `publish_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT ' 活动发行数量',
  `visible` int(11) NULL DEFAULT 1 COMMENT ' 前台可见状态',
  `max_buy_price` decimal(18, 8) NULL DEFAULT NULL COMMENT '最高买单价',
  `robot_type` int(11) NULL DEFAULT 0 COMMENT '机器人类型',
  `enable_buy` int(11) NULL DEFAULT 1 COMMENT '是否允许买',
  `enable_sell` int(11) NULL DEFAULT 1 COMMENT '是否允许卖',
  `logo` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `price` decimal(20, 8) NULL DEFAULT NULL,
  `open` decimal(20, 8) NULL DEFAULT NULL,
  `chg` decimal(10, 4) NULL DEFAULT NULL,
  `close` decimal(20, 8) NULL DEFAULT NULL,
  `currency_id` int(11) NULL DEFAULT 0,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `change1` decimal(20, 8) NULL DEFAULT NULL,
  `volume1` decimal(20, 8) NULL DEFAULT NULL,
  `id` int(10) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exchange_coin_copy1
-- ----------------------------
INSERT INTO `exchange_coin_copy1` VALUES ('ADA/USDT', 8, 'USDT', 8, 'ADA', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 1);
INSERT INTO `exchange_coin_copy1` VALUES ('AAVE/USDT', 8, 'USDT', 8, 'AAVE', 1, 0.0010, 4, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-14 15:26:31', '2019-09-14 15:26:31', NULL, 1, '2019-09-14 15:26:31', 2, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 2);
INSERT INTO `exchange_coin_copy1` VALUES ('BSV/USDT', 8, 'USDT', 8, 'BSV', 2, 0.0010, 5, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-17 14:49:23', '2019-09-17 14:49:23', NULL, 1, '2019-09-17 14:49:23', 2, 0.00000000, 2, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 3);
INSERT INTO `exchange_coin_copy1` VALUES ('AROR/USDT', 8, 'USDT', 8, 'AROR', 1, 0.0010, 5, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 50.00000000, 0, '2019-09-08 11:22:19', '2019-09-08 11:22:19', NULL, 1, '2019-09-08 11:22:19', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, '/coin/new_icon_btc_64.png', 29061.99000000, 29193.00000000, 0.0000, NULL, 32, '2025-03-04 17:28:45', NULL, NULL, 4);
INSERT INTO `exchange_coin_copy1` VALUES ('DASH/USDT', 8, 'USDT', 8, 'DASH', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 5);
INSERT INTO `exchange_coin_copy1` VALUES ('DOGE/USDT', 8, 'USDT', 8, 'DOGE', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00000000, 0, '2021-05-13 15:43:30', '2021-05-13 15:43:30', NULL, 1, '2021-05-13 15:43:30', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 6);
INSERT INTO `exchange_coin_copy1` VALUES ('EOS/USDT', 8, 'USDT', 8, 'EOS', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-18 15:14:25', '2019-09-18 15:14:25', NULL, 1, '2019-09-18 15:14:25', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.71870000, 0.71720000, 0.0021, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 7);
INSERT INTO `exchange_coin_copy1` VALUES ('ETH/USDT', 8, 'USDT', 8, 'ETH', 1, 0.0010, 2, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-11 13:45:01', '2019-09-11 13:45:01', NULL, 1, '2019-09-11 13:45:01', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, '/coin/new_icon_eth_64.png', 1831.88000000, 1835.60000000, 0.0000, NULL, 35, '2025-03-04 17:28:45', NULL, NULL, 8);
INSERT INTO `exchange_coin_copy1` VALUES ('LTC/USDT', 8, 'USDT', 8, 'LTC', 1, 0.0010, 6, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00010000, 0, '2019-09-16 14:37:10', '2019-09-16 14:37:10', NULL, 1, '2019-09-16 14:37:10', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 82.43000000, 82.86000000, 0.0000, NULL, 38, '2025-03-04 17:28:45', NULL, NULL, 9);
INSERT INTO `exchange_coin_copy1` VALUES ('ORDI/USDT', 8, 'USDT', 8, 'ORDI', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00000000, 0, '2021-05-14 12:21:16', '2021-05-14 12:21:16', NULL, 1, '2021-05-14 12:21:16', 1, 0.00000000, 1, 1000000000.00000000, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 10);
INSERT INTO `exchange_coin_copy1` VALUES ('TEST/USDT', 8, 'USDT', 8, 'USDT', 1, 0.0010, 1, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00000000, 0, '2021-03-25 14:08:45', '2021-03-25 14:08:45', NULL, 1, '2021-03-25 14:08:45', 1, 0.00000000, 1, 1000000000.00000000, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 11);
INSERT INTO `exchange_coin_copy1` VALUES ('TRUMP/USDT', 8, 'USDT', 8, 'TRUMP', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 12);
INSERT INTO `exchange_coin_copy1` VALUES ('TRX/USDT', 8, 'USDT', 8, 'TRX', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 13);
INSERT INTO `exchange_coin_copy1` VALUES ('UNI/USDT', 8, 'USDT', 8, 'UNI', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 0.00000000, 0.00000000, 0, '2021-05-24 19:49:17', '2021-05-24 19:49:17', NULL, 1, '2021-05-24 19:49:17', 1, 0.00000000, 1, 1000000000.00000000, 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 14);
INSERT INTO `exchange_coin_copy1` VALUES ('USDC/USDT', 8, 'USDT', 8, 'USDC', 1, 0.0010, 3, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 0.00100000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 15);
INSERT INTO `exchange_coin_copy1` VALUES ('NIL/USDT', 8, 'USDT', 8, 'NIL', 1, 0.0010, 6, 1, 1, 0.00001000, 1, 0, 0, NULL, 0.00001000, 0.00000000, 1.00000000, 0, '2019-09-12 19:12:07', '2019-09-12 19:12:07', NULL, 1, '2019-09-12 19:12:07', 1, 0.00000000, 1, 1000000000.00000000, 0, 1, 1, NULL, 0.62455000, 0.65774000, -0.0505, NULL, NULL, '2025-03-04 17:28:45', NULL, NULL, 16);
INSERT INTO `exchange_coin_copy1` VALUES ('AVAX/USDT', 8, 'USDT', 8, 'AVAX', 1, 1.0000, 12, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 1.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-22 20:03:22', NULL, NULL, 17);
INSERT INTO `exchange_coin_copy1` VALUES ('ETC/USDT', 8, 'USDT', 8, 'ETC', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:13:39', NULL, NULL, 18);
INSERT INTO `exchange_coin_copy1` VALUES ('APT/USDT', 8, 'USDT', 8, 'APT', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:14:25', NULL, NULL, 19);
INSERT INTO `exchange_coin_copy1` VALUES ('WLD/USDT', 8, 'USDT', 8, 'WLD', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:15:19', NULL, NULL, 20);
INSERT INTO `exchange_coin_copy1` VALUES ('TAO/USDT', 8, 'USDT', 8, 'TAO', 1, 0.0010, 3, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:15:55', NULL, NULL, 21);
INSERT INTO `exchange_coin_copy1` VALUES ('FDUSD/USDT', 8, 'USDT', 8, 'FDUSD', 1, 0.0010, 1, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:16:49', NULL, NULL, 22);
INSERT INTO `exchange_coin_copy1` VALUES ('POL/USDT', 8, 'USDT', 8, 'POL', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:17:36', NULL, NULL, 23);
INSERT INTO `exchange_coin_copy1` VALUES ('VET/USDT', 8, 'USDT', 8, 'VET', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:19:10', NULL, NULL, 24);
INSERT INTO `exchange_coin_copy1` VALUES ('ENA/USDT', 8, 'USDT', 8, 'ENA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:19:54', NULL, NULL, 25);
INSERT INTO `exchange_coin_copy1` VALUES ('TIA/USDT', 8, 'USDT', 8, 'TIA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:20:35', NULL, NULL, 26);
INSERT INTO `exchange_coin_copy1` VALUES ('RENDER/USDT', 8, 'USDT', 8, 'RENDER', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:21:28', NULL, NULL, 27);
INSERT INTO `exchange_coin_copy1` VALUES ('OP/USDT', 8, 'USDT', 8, 'OP', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:22:11', NULL, NULL, 28);
INSERT INTO `exchange_coin_copy1` VALUES ('ARB/USDT', 8, 'USDT', 8, 'ARB', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:22:46', NULL, NULL, 29);
INSERT INTO `exchange_coin_copy1` VALUES ('ATMO/USDT', 8, 'USDT', 8, 'ATMO', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:23:29', NULL, NULL, 30);
INSERT INTO `exchange_coin_copy1` VALUES ('ALGO/USDT', 8, 'USDT', 8, 'ALGO', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:24:25', NULL, NULL, 31);
INSERT INTO `exchange_coin_copy1` VALUES ('S/USDT', 8, 'USDT', 8, 'S', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:24:56', NULL, NULL, 32);
INSERT INTO `exchange_coin_copy1` VALUES ('DEXE/USDT', 8, 'USDT', 8, 'DEXE', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:29:44', NULL, NULL, 33);
INSERT INTO `exchange_coin_copy1` VALUES ('ENS/USDT', 8, 'USDT', 8, 'ENS', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:30:25', NULL, NULL, 34);
INSERT INTO `exchange_coin_copy1` VALUES ('JUP/USDT', 8, 'USDT', 8, 'JUP', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:31:10', NULL, NULL, 35);
INSERT INTO `exchange_coin_copy1` VALUES ('ICP/USDT', 8, 'USDT', 8, 'ICP', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:31:49', NULL, NULL, 36);
INSERT INTO `exchange_coin_copy1` VALUES ('FET/USDT', 8, 'USDT', 8, 'FET', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:32:27', NULL, NULL, 37);
INSERT INTO `exchange_coin_copy1` VALUES ('BONK/USDT', 8, 'USDT', 8, 'BONK', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 1000.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:33:58', NULL, NULL, 38);
INSERT INTO `exchange_coin_copy1` VALUES ('MKR/USDT', 8, 'USDT', 8, 'MKR', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:36:10', NULL, NULL, 39);
INSERT INTO `exchange_coin_copy1` VALUES ('IMX/USDT', 8, 'USDT', 8, 'IMX', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:37:03', NULL, NULL, 40);
INSERT INTO `exchange_coin_copy1` VALUES ('CRV/USDT', 8, 'USDT', 8, 'CRV', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:37:37', NULL, NULL, 41);
INSERT INTO `exchange_coin_copy1` VALUES ('MOVE/USDT', 8, 'USDT', 8, 'MOVE', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:38:18', NULL, NULL, 42);
INSERT INTO `exchange_coin_copy1` VALUES ('BNSOL/USDT', 8, 'USDT', 8, 'BNSOL', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:39:30', NULL, NULL, 43);
INSERT INTO `exchange_coin_copy1` VALUES ('RAY/USDT', 8, 'USDT', 8, 'RAY', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:40:34', NULL, NULL, 44);
INSERT INTO `exchange_coin_copy1` VALUES ('STX/USDT', 8, 'USDT', 8, 'STX', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:41:15', NULL, NULL, 45);
INSERT INTO `exchange_coin_copy1` VALUES ('INJ/USDT', 8, 'USDT', 8, 'INJ', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:42:00', NULL, NULL, 46);
INSERT INTO `exchange_coin_copy1` VALUES ('SEI/USDT', 8, 'USDT', 8, 'SEI', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:42:43', NULL, NULL, 47);
INSERT INTO `exchange_coin_copy1` VALUES ('THETAUSDT', 8, 'USDT', 8, 'THETA', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:43:33', NULL, NULL, 48);
INSERT INTO `exchange_coin_copy1` VALUES ('LDO/USDT', 8, 'USDT', 8, 'LDO', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:44:15', NULL, NULL, 49);
INSERT INTO `exchange_coin_copy1` VALUES ('FORM/USDT', 8, 'USDT', 8, 'FORM', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:44:56', NULL, NULL, 50);
INSERT INTO `exchange_coin_copy1` VALUES ('QNT/USDT', 8, 'USDT', 8, 'QNT', 1, 0.0010, 2, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:45:58', NULL, NULL, 51);
INSERT INTO `exchange_coin_copy1` VALUES ('GALA/USDT', 8, 'USDT', 8, 'GALA', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 100.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:46:46', NULL, NULL, 52);
INSERT INTO `exchange_coin_copy1` VALUES ('SAND/USDT', 8, 'USDT', 8, 'SAND', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.10000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:47:37', NULL, NULL, 53);
INSERT INTO `exchange_coin_copy1` VALUES ('GRT/USDT', 8, 'USDT', 8, 'GRT', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 20.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:48:32', NULL, NULL, 54);
INSERT INTO `exchange_coin_copy1` VALUES ('AXS/USDT', 8, 'USDT', 8, 'AXS', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:49:45', NULL, NULL, 55);
INSERT INTO `exchange_coin_copy1` VALUES ('BERA/USDT', 8, 'USDT', 8, 'BERA', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:50:28', NULL, NULL, 56);
INSERT INTO `exchange_coin_copy1` VALUES ('NEO/USDT', 8, 'USDT', 8, 'NEO', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:51:06', NULL, NULL, 57);
INSERT INTO `exchange_coin_copy1` VALUES ('CAKE/USDT', 8, 'USDT', 8, 'CAKE', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:51:44', NULL, NULL, 58);
INSERT INTO `exchange_coin_copy1` VALUES ('XTZ/USDT', 8, 'USDT', 8, 'XTZ', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:52:22', NULL, NULL, 59);
INSERT INTO `exchange_coin_copy1` VALUES ('NEXO/USDT', 8, 'USDT', 8, 'NEXO', 1, 0.0010, 3, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:53:02', NULL, NULL, 60);
INSERT INTO `exchange_coin_copy1` VALUES ('PYTH/USDT', 8, 'USDT', 8, 'PYTH', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:53:51', NULL, NULL, 61);
INSERT INTO `exchange_coin_copy1` VALUES ('PENDLE/USDT', 8, 'USDT', 8, 'PENDLE', 1, 0.0010, 4, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:54:46', NULL, NULL, 62);
INSERT INTO `exchange_coin_copy1` VALUES ('JTO/USDT', 8, 'USDT', 8, 'JTO', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:55:27', NULL, NULL, 63);
INSERT INTO `exchange_coin_copy1` VALUES ('IOTA/USDT', 8, 'USDT', 8, 'IOTA', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:56:10', NULL, NULL, 64);
INSERT INTO `exchange_coin_copy1` VALUES ('ZRO/USDT', 8, 'USDT', 8, 'ZRO', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:56:41', NULL, NULL, 65);
INSERT INTO `exchange_coin_copy1` VALUES ('BTTC/USDT', 8, 'USDT', 8, 'BTTC', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10000.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:57:39', NULL, NULL, 66);
INSERT INTO `exchange_coin_copy1` VALUES ('FLOKI/USDT', 8, 'USDT', 8, 'FLOKI', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10000.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:58:23', NULL, NULL, 67);
INSERT INTO `exchange_coin_copy1` VALUES ('PAXG/USDT', 8, 'USDT', 8, 'PAXG', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:59:08', NULL, NULL, 68);
INSERT INTO `exchange_coin_copy1` VALUES ('KAIA/USDT', 8, 'USDT', 8, 'KAIA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 17:59:53', NULL, NULL, 69);
INSERT INTO `exchange_coin_copy1` VALUES ('JASMY/USDT', 8, 'USDT', 8, 'JASMY', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:00:37', NULL, NULL, 70);
INSERT INTO `exchange_coin_copy1` VALUES ('DYDX/USDT', 8, 'USDT', 8, 'DYDX', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:01:15', NULL, NULL, 71);
INSERT INTO `exchange_coin_copy1` VALUES ('WIF/USDT', 8, 'USDT', 8, 'WIF', 1, 0.0010, 3, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:01:50', NULL, NULL, 72);
INSERT INTO `exchange_coin_copy1` VALUES ('EGLD/USDT', 8, 'USDT', 8, 'EGLD', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:02:32', NULL, NULL, 73);
INSERT INTO `exchange_coin_copy1` VALUES ('ZEC/USDT', 8, 'USDT', 8, 'ZEC', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:03:03', NULL, NULL, 74);
INSERT INTO `exchange_coin_copy1` VALUES ('MANA/USDT', 8, 'USDT', 8, 'MANA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:03:38', NULL, NULL, 75);
INSERT INTO `exchange_coin_copy1` VALUES ('FLOW/USDT', 8, 'USDT', 8, 'FLOW', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:07:40', NULL, NULL, 76);
INSERT INTO `exchange_coin_copy1` VALUES ('KAVA/USDT', 8, 'USDT', 8, 'KAVA', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:10:27', NULL, NULL, 77);
INSERT INTO `exchange_coin_copy1` VALUES ('RONIN/USDT', 8, 'USDT', 8, 'RONIN', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:11:25', NULL, NULL, 78);
INSERT INTO `exchange_coin_copy1` VALUES ('TUSD/USDT', 8, 'USDT', 8, 'TUSD', 1, 0.0010, 3, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:12:09', NULL, NULL, 79);
INSERT INTO `exchange_coin_copy1` VALUES ('STRK/USDT', 8, 'USDT', 8, 'STRK', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:12:48', NULL, NULL, 80);
INSERT INTO `exchange_coin_copy1` VALUES ('AR/USDT', 8, 'USDT', 8, 'AR', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:13:14', NULL, NULL, 81);
INSERT INTO `exchange_coin_copy1` VALUES ('APE/USDT', 8, 'USDT', 8, 'APE', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:13:57', NULL, NULL, 82);
INSERT INTO `exchange_coin_copy1` VALUES ('CFX/USDT', 8, 'USDT', 8, 'CFX', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:14:42', NULL, NULL, 83);
INSERT INTO `exchange_coin_copy1` VALUES ('XEC/USDT', 8, 'USDT', 8, 'XEC', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 100.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:15:16', NULL, NULL, 84);
INSERT INTO `exchange_coin_copy1` VALUES ('PENGU/USDT', 8, 'USDT', 8, 'PENGU', 1, 0.0010, 5, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 20.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:15:58', NULL, NULL, 85);
INSERT INTO `exchange_coin_copy1` VALUES ('RUNE/USDT', 8, 'USDT', 8, 'RUNE', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:16:41', NULL, NULL, 86);
INSERT INTO `exchange_coin_copy1` VALUES ('BEAMX/USDT', 8, 'USDT', 8, 'BEAMX', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 20.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:17:22', NULL, NULL, 87);
INSERT INTO `exchange_coin_copy1` VALUES ('CHZ/USDT', 8, 'USDT', 8, 'CHZ', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.01000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:17:53', NULL, NULL, 88);
INSERT INTO `exchange_coin_copy1` VALUES ('RSR/USDT', 8, 'USDT', 8, 'RSR', 1, 0.0010, 7, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:18:29', NULL, NULL, 89);
INSERT INTO `exchange_coin_copy1` VALUES ('COMP/USDT', 8, 'USDT', 8, 'COMP', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:19:11', NULL, NULL, 90);
INSERT INTO `exchange_coin_copy1` VALUES ('AXL/USDT', 8, 'USDT', 8, 'AXL', 1, 0.0010, 6, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:19:42', NULL, NULL, 91);
INSERT INTO `exchange_coin_copy1` VALUES ('FTT/USDT', 8, 'USDT', 8, 'FTT', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:20:11', NULL, NULL, 92);
INSERT INTO `exchange_coin_copy1` VALUES ('TWT/USDT', 8, 'USDT', 8, 'TWT', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:20:38', NULL, NULL, 93);
INSERT INTO `exchange_coin_copy1` VALUES ('LAYER/USDT', 8, 'USDT', 8, 'LAYER', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 0.00100000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:21:18', NULL, NULL, 94);
INSERT INTO `exchange_coin_copy1` VALUES ('1000CHEEMS/USDT', 8, 'USDT', 8, '1000CHEEMS', 1, 0.0010, 8, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, NULL, 10.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 18:22:11', NULL, NULL, 95);
INSERT INTO `exchange_coin_copy1` VALUES ('BTC/USDT', 8, 'USDT', 8, 'BTC', 1, 0.0010, 1, 1, 1, 0.00001000, 0, 0, 0, NULL, 0.00001000, 1500000.00000000, 0.00010000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, 1000000000.00000000, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-25 21:50:13', NULL, NULL, 96);
INSERT INTO `exchange_coin_copy1` VALUES ('PEPE/USDT', 8, 'USDT', 8, 'PEPE', 1, 0.0010, 6, 1, 1, 0.10000000, 0, 0, 0, NULL, 1.00000000, 100000.00000000, 100.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-27 02:52:23', NULL, NULL, 97);
INSERT INTO `exchange_coin_copy1` VALUES ('FIL/USDT', 8, 'USDT', 4, 'FIL', 1, 0.0010, 5, 1, 1, 0.10000000, 0, 0, 0, NULL, 1.00000000, 10000000.00000000, 1.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-27 02:53:24', NULL, NULL, 98);
INSERT INTO `exchange_coin_copy1` VALUES ('RUSK/USDT', 8, 'USDT', 8, 'RUSK', 1, 1.0000, 10, 1, 1, 0.10000000, 0, 0, 0, NULL, 1.00000000, 100000.00000000, 1.00000000, 0, '1', '1', NULL, 1, '1', 1, NULL, 1, NULL, 0, 1, 1, NULL, NULL, NULL, NULL, NULL, 0, '2025-03-30 02:45:42', NULL, NULL, 99);

-- ----------------------------
-- Table structure for exchange_favor_symbol
-- ----------------------------
DROP TABLE IF EXISTS `exchange_favor_symbol`;
CREATE TABLE `exchange_favor_symbol`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `add_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `member_id` bigint(20) NULL DEFAULT NULL,
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `currency_id` int(11) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exchange_favor_symbol
-- ----------------------------

-- ----------------------------
-- Table structure for exchange_order
-- ----------------------------
DROP TABLE IF EXISTS `exchange_order`;
CREATE TABLE `exchange_order`  (
  `order_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `amount` decimal(18, 8) NULL DEFAULT NULL,
  `base_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `canceled_time` bigint(20) NULL DEFAULT NULL,
  `coin_symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `completed_time` bigint(20) NULL DEFAULT NULL,
  `direction` int(11) NULL DEFAULT NULL,
  `member_id` bigint(20) NULL DEFAULT NULL,
  `price` decimal(18, 8) NULL DEFAULT NULL,
  `status` int(2) NULL DEFAULT NULL,
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `time` bigint(20) NULL DEFAULT NULL,
  `traded_amount` decimal(26, 16) NULL DEFAULT NULL,
  `turnover` decimal(26, 16) NULL DEFAULT NULL,
  `type` int(11) NULL DEFAULT NULL,
  `use_discount` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `order_resource` int(11) NULL DEFAULT NULL,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `account` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uamount` decimal(10, 2) NULL DEFAULT NULL COMMENT '买入时的USDT冻结金额',
  `coinamount` decimal(12, 6) NULL DEFAULT NULL COMMENT '卖出时BTC ETH等冻结金额',
  `open_price` decimal(18, 8) NULL DEFAULT NULL,
  `amount2` decimal(18, 8) NULL DEFAULT NULL COMMENT '原始数量',
  PRIMARY KEY (`order_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exchange_order
-- ----------------------------
INSERT INTO `exchange_order` VALUES ('E174559688575770', 10000.00000000, 'USDT', NULL, 'RUSK', NULL, 0, 19, 0.00082000, 1, 'RUSK/USDT', 1745596885756, 0.0000000000000000, NULL, 0, '0', NULL, '2025-04-26 00:01:25', '707794473@qq.com', NULL, NULL, NULL, 10000.00000000);
INSERT INTO `exchange_order` VALUES ('E174559694709044', 100.00000000, 'USDT', NULL, 'RUSK', NULL, 0, 19, 0.00081700, 1, 'RUSK/USDT', 1745596947090, 0.0000000000000000, NULL, 0, '0', NULL, '2025-04-26 00:02:27', '707794473@qq.com', NULL, NULL, NULL, 100.00000000);
INSERT INTO `exchange_order` VALUES ('E174559695633058', 90.72000000, 'USDT', NULL, 'RUSK', NULL, 0, 19, 0.00081700, 1, 'RUSK/USDT', 1745596956330, 0.0000000000000000, NULL, 0, '0', NULL, '2025-04-26 00:02:36', '707794473@qq.com', NULL, NULL, NULL, 90.72000000);
INSERT INTO `exchange_order` VALUES ('E174559697112246', 143439.00000000, 'USDT', NULL, 'RUSK', NULL, 1, 19, 0.00081700, 1, 'RUSK/USDT', 1745596971122, 0.0000000000000000, NULL, 0, '0', NULL, '2025-04-26 00:02:51', '707794473@qq.com', NULL, NULL, NULL, 143439.00000000);
INSERT INTO `exchange_order` VALUES ('E174559700080028', 8566.00000000, 'USDT', NULL, 'RUSK', NULL, 1, 19, 0.00081600, 1, 'RUSK/USDT', 1745597000800, 0.0000000000000000, NULL, 0, '0', NULL, '2025-04-26 00:03:20', '707794473@qq.com', NULL, NULL, NULL, 8566.00000000);
INSERT INTO `exchange_order` VALUES ('E174564604636178', 23.00000000, 'USDT', NULL, 'RUSK', NULL, 0, 19, 0.00082200, 1, 'RUSK/USDT', 1745646046361, 0.0000000000000000, NULL, 0, '0', NULL, '2025-04-26 13:40:46', '707794473@qq.com', NULL, NULL, NULL, 23.00000000);
INSERT INTO `exchange_order` VALUES ('E174565085721874', 1000.00000000, 'USDT', NULL, 'RUSK', NULL, 0, 15, 0.00083200, 1, 'RUSK/USDT', 1745650857218, 0.0000000000000000, NULL, 0, '0', NULL, '2025-04-26 15:00:57', '1187466646@qq.com', NULL, NULL, NULL, 1000.00000000);
INSERT INTO `exchange_order` VALUES ('E174565117603124', 2.00000000, 'USDT', NULL, 'RUSK', NULL, 0, 15, 0.00083000, 1, 'RUSK/USDT', 1745651176031, 0.0000000000000000, NULL, 0, '0', NULL, '2025-04-26 15:06:16', '1187466646@qq.com', NULL, NULL, NULL, 2.00000000);
INSERT INTO `exchange_order` VALUES ('E174905948661012', 60000.00000000, 'USDT', NULL, 'TRUMP', NULL, 0, 24, 10.91000000, 1, 'TRUMP/USDT', 1749059486610, 0.0000000000000000, NULL, 0, '0', NULL, '2025-06-05 01:51:26', 'assos@126.com', NULL, NULL, NULL, 60000.00000000);

-- ----------------------------
-- Table structure for feedback
-- ----------------------------
DROP TABLE IF EXISTS `feedback`;
CREATE TABLE `feedback`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `member_id` bigint(20) NOT NULL,
  `title` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `contact` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `img_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FKmonjtjt92g6gruqyfumtmg8m8`(`member_id`) USING BTREE,
  CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of feedback
-- ----------------------------

-- ----------------------------
-- Table structure for follow
-- ----------------------------
DROP TABLE IF EXISTS `follow`;
CREATE TABLE `follow`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `number` decimal(10, 2) NOT NULL COMMENT '??????',
  `type` tinyint(4) NULL DEFAULT 1 COMMENT '?????1?????? 2??????',
  `income_amount` decimal(10, 2) NOT NULL COMMENT '累计盈亏',
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '?????1??? 2????',
  `created_at` datetime(0) NULL DEFAULT NULL,
  `updated_at` datetime(0) NULL DEFAULT NULL,
  `single_opening_amount` decimal(10, 2) NOT NULL COMMENT '??????\n',
  `total_investment_amount` decimal(10, 2) NULL DEFAULT NULL COMMENT '?????',
  `daily_investment_limit` decimal(10, 2) NULL DEFAULT NULL COMMENT '??????(??)',
  `lever_type` int(3) NULL DEFAULT 1,
  `lever_num` decimal(4, 2) NULL DEFAULT NULL COMMENT '????',
  `balance` decimal(10, 2) NULL DEFAULT NULL COMMENT '?????????',
  `gains_losses` decimal(10, 2) NULL DEFAULT NULL,
  `pre_deducted_profit` decimal(10, 2) NULL DEFAULT NULL,
  `dividend_settled` decimal(10, 2) NULL DEFAULT NULL,
  `followers_number` int(10) NULL DEFAULT 0 COMMENT '跟随人数',
  `tran_number` int(10) NULL DEFAULT 0 COMMENT '累计交易笔数',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uni_userid_followuserid`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '?????' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of follow
-- ----------------------------

-- ----------------------------
-- Table structure for ieo
-- ----------------------------
DROP TABLE IF EXISTS `ieo`;
CREATE TABLE `ieo`  (
  `project_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `all_count` decimal(24, 8) NULL DEFAULT NULL,
  `price` decimal(24, 8) NULL DEFAULT NULL,
  `buy_limit` int(11) NULL DEFAULT NULL,
  `min` decimal(24, 8) NULL DEFAULT NULL,
  `max` decimal(24, 8) NULL DEFAULT NULL,
  `start_time` datetime(0) NULL DEFAULT NULL,
  `end_time` datetime(0) NULL DEFAULT NULL,
  `zq_min` int(11) NULL DEFAULT NULL,
  `zq_max` int(11) NULL DEFAULT NULL,
  `zq_bili` decimal(4, 2) NULL DEFAULT NULL,
  `create_time` datetime(0) NOT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `full` smallint(6) NULL DEFAULT 0,
  `coin` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `has_jiesuan` smallint(6) NULL DEFAULT 0,
  `user_balance` decimal(16, 2) NULL DEFAULT NULL,
  `already_sold_cnt` int(11) NULL DEFAULT 0,
  `day` int(255) NULL DEFAULT NULL,
  `time_status` int(11) NULL DEFAULT 0,
  `surplus2` decimal(10, 2) NULL DEFAULT NULL,
  `percentage2` decimal(4, 2) NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ieo
-- ----------------------------
INSERT INTO `ieo` VALUES ('1', 20.00000000, 1.00000000, 1, 1.00000000, 3.00000000, '2025-01-03 00:00:00', '2025-12-17 00:00:00', 60, 80, 10.00, '2025-03-07 23:18:47', 1, 0, 'PMBM', 1, NULL, 7, 30, 0, NULL, NULL, NULL);
INSERT INTO `ieo` VALUES ('XGFC申购', 2000.00000000, 10.00000000, 2, 10.00000000, 20.00000000, '2025-03-03 00:00:00', '2025-09-15 00:00:00', 50, 80, 20.00, '2025-03-07 23:18:47', 2, 0, 'XGFC', 1, NULL, 240, 30, 0, NULL, NULL, NULL);
INSERT INTO `ieo` VALUES ('test', 100.00000000, 2.00000000, 1, 1.00000000, 10.00000000, '2025-01-03 00:00:00', '2025-09-16 00:00:00', 30, 40, 10.00, '2025-03-07 23:18:47', 3, 0, 'LSH', 1, NULL, 0, 30, 0, NULL, NULL, NULL);
INSERT INTO `ieo` VALUES ('2025春节申购', 100.00000000, 2.00000000, 2, 1.00000000, 10.00000000, '2025-02-08 00:00:00', '2025-09-09 00:00:00', 60, 70, 50.00, '2025-03-07 23:18:47', 4, 0, 'LZBF', 1, NULL, 0, 30, 0, NULL, NULL, '2025年币圈最牛新币发行\r\n测试内容------------只供测试');
INSERT INTO `ieo` VALUES ('test090802', 100.00000000, 5.00000000, 1, 1.00000000, 10.00000000, '2025-01-08 00:00:00', '2025-09-09 00:00:00', 60, 70, 70.00, '2025-03-07 23:18:47', 5, 0, 'LZBF', 1, NULL, 0, 30, 0, NULL, NULL, NULL);
INSERT INTO `ieo` VALUES ('test090803', 50.00000000, 6.00000000, 1, 1.00000000, 5.00000000, '2025-01-08 15:15:01', '2025-09-08 15:30:00', 60, 70, 50.00, '2025-03-07 23:18:47', 6, 0, 'LSH', 1, NULL, 0, 30, 0, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for ieo_order
-- ----------------------------
DROP TABLE IF EXISTS `ieo_order`;
CREATE TABLE `ieo_order`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `member_id` int(11) NULL DEFAULT NULL,
  `buy_count` decimal(24, 8) NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `shengou_id` int(11) NULL DEFAULT NULL,
  `price` decimal(24, 8) NULL DEFAULT NULL,
  `qz` decimal(10, 2) NULL DEFAULT NULL,
  `locked_amount` varchar(24) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `coin` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of ieo_order
-- ----------------------------

-- ----------------------------
-- Table structure for legal_wallet
-- ----------------------------
DROP TABLE IF EXISTS `legal_wallet`;
CREATE TABLE `legal_wallet`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `coin` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bankcode` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bankaddress` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `swift` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `truename` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收款人',
  `bankaccount` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `memo` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of legal_wallet
-- ----------------------------
INSERT INTO `legal_wallet` VALUES (1, 'USD', '11', '22', '33', '灰太狼', '55', '66');
INSERT INTO `legal_wallet` VALUES (2, 'EUR', '222', '3301', '4', '陈收款', '230', '4441');
INSERT INTO `legal_wallet` VALUES (3, 'INR', '272', '102182', '7y', '刘备', '1ii', '192');

-- ----------------------------
-- Table structure for loan_order
-- ----------------------------
DROP TABLE IF EXISTS `loan_order`;
CREATE TABLE `loan_order`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `day` int(5) NULL DEFAULT 0,
  `amount` decimal(10, 2) NULL DEFAULT NULL,
  `createdate` timestamp(0) NULL DEFAULT NULL,
  `auditdate` datetime(0) NULL DEFAULT NULL,
  `account` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `uid` int(10) NULL DEFAULT NULL,
  `status` int(3) NULL DEFAULT 0,
  `totalinterest` decimal(10, 2) NULL DEFAULT NULL,
  `interestrate` decimal(10, 6) NULL DEFAULT NULL,
  `repaymentrequired` decimal(10, 2) NULL DEFAULT NULL COMMENT '需还款',
  `allowtime` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `repaymentdate` varchar(0) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of loan_order
-- ----------------------------

-- ----------------------------
-- Table structure for loan_product
-- ----------------------------
DROP TABLE IF EXISTS `loan_product`;
CREATE TABLE `loan_product`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `day` int(4) NULL DEFAULT 0,
  `freeday` int(4) NULL DEFAULT NULL,
  `interestrate` decimal(10, 6) NULL DEFAULT NULL,
  `penaltyrate` decimal(10, 6) NULL DEFAULT NULL,
  `minamount` decimal(10, 2) NULL DEFAULT NULL,
  `maxamount` decimal(10, 2) NULL DEFAULT NULL,
  `createdate` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `isdel` smallint(1) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of loan_product
-- ----------------------------
INSERT INTO `loan_product` VALUES (1, 30, 7, 0.020000, 0.020000, 100.00, 1000.00, '2025-03-09 17:28:51', 0);
INSERT INTO `loan_product` VALUES (2, 14, 4, 0.010000, 0.020000, 200.00, 2000.00, '2025-03-09 17:29:26', 0);

-- ----------------------------
-- Table structure for lock_mining
-- ----------------------------
DROP TABLE IF EXISTS `lock_mining`;
CREATE TABLE `lock_mining`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `from_coin_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '????',
  `to_coin_name` int(11) NULL DEFAULT NULL COMMENT '????',
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `money` decimal(20, 8) NULL DEFAULT NULL,
  `rate` decimal(10, 2) NULL DEFAULT NULL COMMENT '?????(%)',
  `day` int(11) NULL DEFAULT 1,
  `status` tinyint(3) NULL DEFAULT 1 COMMENT '0??1??',
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '??',
  `created_at` int(11) NULL DEFAULT NULL,
  `updated_at` int(11) NULL DEFAULT NULL,
  `number` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `min_money` decimal(20, 0) NULL DEFAULT NULL COMMENT '??????',
  `max_money` decimal(20, 0) NULL DEFAULT NULL COMMENT '??????',
  `rate_max` decimal(10, 2) NULL DEFAULT NULL COMMENT '?????(%)',
  `adance_redeem_falsify` decimal(10, 2) NULL DEFAULT NULL COMMENT '????????',
  `adance_redeem_credit` decimal(10, 2) NULL DEFAULT NULL COMMENT '???????',
  `entitle` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `hktitle` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `update_by` int(11) NULL DEFAULT NULL,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `tran_type` int(2) NULL DEFAULT NULL,
  `create_by` int(10) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lock_mining
-- ----------------------------
INSERT INTO `lock_mining` VALUES (1, 'USDT', 23, 'USDT mining', NULL, 0.30, 7, NULL, '基础产品', NULL, NULL, NULL, 200, 499, NULL, NULL, NULL, 'USDT mining', 'USDT mining', 1, NULL, '2025-03-03 02:50:00', 1, NULL);
INSERT INTO `lock_mining` VALUES (2, 'USDT', 23, 'USDT mining', NULL, 0.29, 12, 1, NULL, 1622099773, 1694435122, NULL, 500, 1999, 0.42, 0.60, -10.00, 'USDT mining', 'USDT mining', 1, '2024-02-08 09:18:37', '2025-04-16 15:03:27', 1, NULL);
INSERT INTO `lock_mining` VALUES (3, 'USDT', 23, 'USDT mining', NULL, 0.38, 30, 1, NULL, 1622099773, 1694435265, NULL, 2000, 9999, 0.53, 0.60, -10.00, 'USDT mining', 'USDT mining', 1, '2024-02-08 09:18:37', '2025-04-16 15:03:17', 1, NULL);
INSERT INTO `lock_mining` VALUES (4, 'USDT', 23, 'USDT mining', NULL, 0.55, 60, 1, NULL, 1622099773, 1694435297, NULL, 10000, 99999, 0.72, 0.70, -10.00, 'USDT mining', 'USDT mining', 1, '2024-02-08 09:18:37', '2025-04-16 15:02:47', 1, NULL);
INSERT INTO `lock_mining` VALUES (10, 'USDT', 23, 'USDT mining', NULL, 2.20, 90, 0, '高端理财产品', 1635338203, 1694435299, NULL, 100000, 999999, 2.20, 0.60, 0.00, NULL, NULL, 1, '2024-02-08 09:18:37', '2025-03-03 02:50:12', 1, NULL);

-- ----------------------------
-- Table structure for lock_mining_order
-- ----------------------------
DROP TABLE IF EXISTS `lock_mining_order`;
CREATE TABLE `lock_mining_order`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `member_id` int(11) NULL DEFAULT NULL,
  `product_id` int(11) NULL DEFAULT NULL,
  `from_coin_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '????',
  `to_coin_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '????',
  `day` int(11) NULL DEFAULT NULL COMMENT '??',
  `rate` decimal(10, 2) NULL DEFAULT NULL,
  `money` decimal(10, 0) NULL DEFAULT NULL COMMENT '????',
  `profit` decimal(20, 8) NULL DEFAULT NULL COMMENT '累加利息总额',
  `status` tinyint(3) NULL DEFAULT 0 COMMENT '0???1???',
  `updated_at` bigint(20) NULL DEFAULT NULL COMMENT '????',
  `created_at` bigint(20) NULL DEFAULT NULL COMMENT '????',
  `complete_at` bigint(20) NULL DEFAULT NULL COMMENT '????',
  `level` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `parent_id` int(11) NULL DEFAULT 0 COMMENT '上级用户',
  `parent_account` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `hash` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `tran_type` int(2) NULL DEFAULT 0,
  `complete_date` datetime(0) NULL DEFAULT NULL,
  `is_reward` smallint(1) NULL DEFAULT 0,
  `settlement` smallint(1) NULL DEFAULT 0,
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `member_account` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '钱包地址',
  `interest` decimal(10, 2) NULL DEFAULT NULL COMMENT '已经获得的利息',
  `adance_redeem_falsify` decimal(10, 2) NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of lock_mining_order
-- ----------------------------

-- ----------------------------
-- Table structure for member_application
-- ----------------------------
DROP TABLE IF EXISTS `member_application`;
CREATE TABLE `member_application`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `audit_status` int(11) NOT NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `id_card` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `identity_card_img_front` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `identity_card_img_in_hand` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `identity_card_img_reverse` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `real_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `reject_reason` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT NULL,
  `member_id` bigint(20) NOT NULL,
  `account` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_application
-- ----------------------------
INSERT INTO `member_application` VALUES (1, 2, '2025-05-09 00:51:52', '4102928181811', 'https://wwew.imxlc.com/upload/2025-05-09/1746723097589.png', 'https://test.com/', 'https://wwew.imxlc.com/upload/2025-05-09/1746723102461.jpg', '李世民', NULL, NULL, 17, '472504519@qq.com');

-- ----------------------------
-- Table structure for member_contract_wallet
-- ----------------------------
DROP TABLE IF EXISTS `member_contract_wallet`;
CREATE TABLE `member_contract_wallet`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `coin_balance` decimal(18, 8) NULL DEFAULT NULL COMMENT '币种余额',
  `coin_buy_leverage` decimal(18, 8) NULL DEFAULT NULL COMMENT '做多杠杆倍数',
  `coin_buy_position` decimal(18, 8) NULL DEFAULT NULL COMMENT '开多仓位',
  `coin_buy_price` decimal(18, 8) NULL DEFAULT NULL COMMENT '多仓均价',
  `coin_buy_principal_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '多仓保证金',
  `coin_frozen_balance` decimal(18, 8) NULL DEFAULT NULL COMMENT '冻结余额',
  `coin_frozen_buy_position` decimal(18, 8) NULL DEFAULT NULL COMMENT '开多仓位',
  `coin_frozen_sell_position` decimal(18, 8) NULL DEFAULT NULL COMMENT '开空仓位',
  `coin_pattern` int(11) NULL DEFAULT 1 COMMENT '币本位仓位模式',
  `coin_sell_leverage` decimal(18, 8) NULL DEFAULT NULL COMMENT '做空杠杆倍数',
  `coin_sell_position` decimal(18, 8) NULL DEFAULT NULL COMMENT '开空仓位',
  `coin_sell_price` decimal(18, 8) NULL DEFAULT NULL COMMENT '空仓均价',
  `coin_sell_principal_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '空仓保证金',
  `coin_share_number` decimal(18, 8) NULL DEFAULT NULL COMMENT '开空仓位',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `usdt_balance` decimal(18, 8) NULL DEFAULT NULL COMMENT 'USDT余额',
  `usdt_buy_leverage` decimal(18, 8) NULL DEFAULT NULL COMMENT '做多杠杆倍数',
  `usdt_buy_position` decimal(18, 8) NULL DEFAULT NULL COMMENT '开多仓位',
  `usdt_buy_price` decimal(18, 8) NULL DEFAULT NULL COMMENT '多仓均价',
  `usdt_buy_principal_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '多仓保证金',
  `usdt_frozen_balance` decimal(18, 8) NULL DEFAULT NULL COMMENT '冻结余额',
  `usdt_frozen_buy_position` decimal(18, 8) NULL DEFAULT NULL COMMENT '开多仓位',
  `usdt_frozen_sell_position` decimal(18, 8) NULL DEFAULT NULL COMMENT '开空仓位',
  `usdt_loss` decimal(18, 8) NULL DEFAULT NULL COMMENT 'USDT亏损',
  `usdt_pattern` int(11) NULL DEFAULT 1 COMMENT '金本位仓位模式',
  `usdt_profit` decimal(18, 8) NULL DEFAULT NULL COMMENT 'USDT盈利',
  `usdt_sell_leverage` decimal(18, 8) NULL DEFAULT NULL COMMENT '做空杠杆倍数',
  `usdt_sell_position` decimal(18, 8) NULL DEFAULT NULL COMMENT '开空仓位',
  `usdt_sell_price` decimal(18, 8) NULL DEFAULT NULL COMMENT '空仓均价',
  `usdt_sell_principal_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '空仓保证金',
  `usdt_share_number` decimal(18, 8) NULL DEFAULT NULL COMMENT '开空仓位',
  `contract_id` bigint(20) NULL DEFAULT NULL,
  `coinname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '币种名称',
  `ubalance` decimal(16, 6) NULL DEFAULT NULL,
  `account` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `UKe17oj0my6ih9ejhlw6m84l1cd`(`member_id`, `contract_id`) USING BTREE,
  INDEX `FKni1vfmlpo78vdm4tvr5woqvpo`(`contract_id`) USING BTREE,
  CONSTRAINT `member_contract_wallet_ibfk_1` FOREIGN KEY (`contract_id`) REFERENCES `contract_coin` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_contract_wallet
-- ----------------------------
INSERT INTO `member_contract_wallet` VALUES (3, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (4, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 15, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (5, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 16, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (6, 2495.81040000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 17, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (7, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 18, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (8, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 19, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (9, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (10, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 21, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (11, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 22, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (12, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 23, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (13, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (14, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 25, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (15, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 26, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (16, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 27, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (17, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 28, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (18, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 29, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (19, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (20, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 31, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (21, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 32, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (22, 500.12149085, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 33, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (23, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 34, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (24, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 35, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (25, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 36, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (26, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 37, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);
INSERT INTO `member_contract_wallet` VALUES (27, 0.00000000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, 38, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'USDT', NULL, NULL);

-- ----------------------------
-- Table structure for member_wallet
-- ----------------------------
DROP TABLE IF EXISTS `member_wallet`;
CREATE TABLE `member_wallet`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `account` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `balance` decimal(26, 6) NULL DEFAULT NULL COMMENT '可用余额',
  `frozen_balance` decimal(26, 6) NULL DEFAULT NULL COMMENT '冻结余额',
  `is_lock` int(11) NULL DEFAULT 0 COMMENT '钱包不是锁定',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `to_released` decimal(18, 8) NULL DEFAULT NULL COMMENT '待释放总量',
  `version` int(11) NULL DEFAULT NULL,
  `coin_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `coinname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `ubalance` decimal(16, 6) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1412 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_wallet
-- ----------------------------
INSERT INTO `member_wallet` VALUES (473, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (474, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (475, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (476, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (477, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (478, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (479, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (480, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (481, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (482, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (483, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (484, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (485, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (486, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (487, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (488, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (489, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (490, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (491, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (492, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (493, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (494, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (495, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (496, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (497, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (498, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (499, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (500, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (501, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (502, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (503, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (504, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (505, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (506, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (507, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (508, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (509, NULL, 0.000000, 0.000000, 0, 14, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (510, NULL, 997.139680, 0.000000, 0, 15, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (511, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (512, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (513, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (514, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (515, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (516, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (517, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (518, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (519, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (520, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (521, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (522, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (523, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (524, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (525, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (526, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (527, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (528, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (529, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (530, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (531, NULL, 3409.638554, 0.000000, 0, 15, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (532, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (533, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (534, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (535, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (536, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (537, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (538, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (539, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (540, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (541, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (542, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (543, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (544, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (545, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (546, NULL, 0.000000, 0.000000, 0, 15, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (547, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (548, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (549, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (550, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (551, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (552, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (553, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (554, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (555, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (556, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (557, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (558, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (559, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (560, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (561, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (562, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (563, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (564, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (565, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (566, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (567, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (568, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (569, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (570, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (571, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (572, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (573, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (574, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (575, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (576, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (577, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (578, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (579, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (580, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (581, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (582, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (583, NULL, 0.000000, 0.000000, 0, 16, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (584, NULL, 1000.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (585, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (586, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (587, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (588, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (589, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (590, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (591, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (592, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (593, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (594, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (595, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (596, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (597, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (598, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (599, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (600, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (601, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (602, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (603, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (604, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (605, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (606, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (607, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (608, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (609, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (610, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (611, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (612, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (613, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (614, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (615, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (616, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (617, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (618, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (619, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (620, NULL, 0.000000, 0.000000, 0, 17, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (621, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (622, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (623, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (624, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (625, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (626, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (627, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (628, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (629, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (630, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (631, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (632, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (633, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (634, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (635, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (636, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (637, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (638, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (639, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (640, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (641, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (642, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (643, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (644, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (645, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (646, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (647, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (648, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (649, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (650, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (651, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (652, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (653, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (654, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (655, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (656, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (657, NULL, 0.000000, 0.000000, 0, 18, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (658, NULL, 900.040319, 0.000000, 0, 19, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (659, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (660, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (661, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (662, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (663, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (664, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (665, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (666, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (667, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (668, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (669, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (670, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (671, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (672, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (673, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (674, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (675, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (676, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (677, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (678, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (679, NULL, 117894.897765, 0.000000, 0, 19, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (680, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (681, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (682, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (683, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (684, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (685, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (686, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (687, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (688, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (689, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (690, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (691, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (692, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (693, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (694, NULL, 0.000000, 0.000000, 0, 19, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (695, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (696, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (697, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (698, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (699, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (700, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (701, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (702, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (703, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (704, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (705, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (706, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (707, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (708, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (709, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (710, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (711, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (712, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (713, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (714, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (715, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (716, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (717, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (718, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (719, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (720, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (721, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (722, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (723, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (724, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (725, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (726, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (727, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (728, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (729, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (730, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (731, NULL, 0.000000, 0.000000, 0, 20, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (732, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (733, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (734, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (735, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (736, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (737, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (738, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (739, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (740, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (741, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (742, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (743, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (744, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (745, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (746, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (747, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (748, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (749, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (750, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (751, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (752, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (753, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (754, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (755, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (756, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (757, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (758, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (759, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (760, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (761, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (762, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (763, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (764, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (765, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (766, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (767, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (768, NULL, 0.000000, 0.000000, 0, 21, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (769, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (770, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (771, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (772, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (773, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (774, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (775, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (776, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (777, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (778, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (779, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (780, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (781, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (782, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (783, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (784, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (785, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (786, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (787, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (788, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (789, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (790, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (791, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (792, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (793, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (794, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (795, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (796, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (797, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (798, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (799, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (800, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (801, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (802, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (803, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (804, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (805, NULL, 0.000000, 0.000000, 0, 22, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (806, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (807, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (808, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (809, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (810, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (811, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (812, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (813, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (814, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (815, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (816, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (817, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (818, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (819, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (820, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (821, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (822, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (823, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (824, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (825, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (826, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (827, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (828, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (829, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (830, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (831, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (832, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (833, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (834, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (835, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (836, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (837, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (838, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (839, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (840, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (841, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (842, NULL, 0.000000, 0.000000, 0, 23, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (843, NULL, 239400.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (844, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (845, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (846, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (847, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (848, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (849, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (850, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (851, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (852, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (853, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (854, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (855, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (856, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (857, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (858, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (859, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (860, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (861, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (862, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (863, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (864, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (865, NULL, 5499.541705, 0.000000, 0, 24, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (866, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (867, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (868, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (869, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (870, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (871, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (872, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (873, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (874, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (875, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (876, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (877, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (878, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (879, NULL, 0.000000, 0.000000, 0, 24, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (880, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (881, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (882, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (883, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (884, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (885, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (886, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (887, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (888, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (889, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (890, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (891, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (892, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (893, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (894, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (895, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (896, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (897, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (898, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (899, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (900, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (901, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (902, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (903, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (904, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (905, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (906, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (907, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (908, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (909, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (910, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (911, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (912, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (913, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (914, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (915, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (916, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (917, NULL, 0.000000, 0.000000, 0, 25, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (918, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (919, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (920, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (921, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (922, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (923, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (924, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (925, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (926, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (927, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (928, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (929, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (930, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (931, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (932, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (933, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (934, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (935, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (936, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (937, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (938, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (939, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (940, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (941, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (942, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (943, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (944, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (945, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (946, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (947, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (948, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (949, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (950, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (951, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (952, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (953, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (954, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (955, NULL, 0.000000, 0.000000, 0, 26, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (956, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (957, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (958, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (959, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (960, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (961, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (962, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (963, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (964, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (965, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (966, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (967, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (968, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (969, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (970, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (971, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (972, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (973, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (974, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (975, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (976, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (977, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (978, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet` VALUES (979, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (980, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (981, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (982, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (983, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (984, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (985, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (986, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (987, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (988, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (989, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (990, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (991, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (992, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (993, NULL, 0.000000, 0.000000, 0, 27, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (994, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (995, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (996, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (997, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (998, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (999, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1000, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1001, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1002, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1003, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1004, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1005, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1006, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1007, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1008, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1009, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1010, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1011, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1012, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1013, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1014, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1015, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1016, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1017, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1018, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1019, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1020, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1021, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1022, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1023, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1024, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1025, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1026, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1027, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1028, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1029, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1030, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1031, NULL, 0.000000, 0.000000, 0, 28, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1032, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1033, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1034, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1035, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1036, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1037, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1038, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1039, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1040, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1041, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1042, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1043, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1044, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1045, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1046, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1047, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1048, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1049, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1050, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1051, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1052, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1053, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1054, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1055, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1056, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1057, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1058, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1059, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1060, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1061, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1062, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1063, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1064, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1065, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1066, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1067, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1068, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1069, NULL, 0.000000, 0.000000, 0, 29, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1070, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1071, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1072, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1073, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1074, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1075, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1076, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1077, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1078, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1079, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1080, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1081, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1082, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1083, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1084, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1085, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1086, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1087, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1088, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1089, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1090, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1091, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1092, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1093, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1094, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1095, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1096, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1097, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1098, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1099, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1100, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1101, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1102, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1103, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1104, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1105, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1106, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1107, NULL, 0.000000, 0.000000, 0, 30, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1108, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1109, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1110, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1111, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1112, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1113, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1114, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1115, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1116, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1117, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1118, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1119, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1120, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1121, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1122, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1123, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1124, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1125, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1126, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1127, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1128, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1129, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1130, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1131, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1132, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1133, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1134, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1135, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1136, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1137, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1138, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1139, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1140, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1141, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1142, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1143, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1144, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1145, NULL, 0.000000, 0.000000, 0, 31, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1146, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1147, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1148, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1149, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1150, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1151, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1152, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1153, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1154, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1155, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1156, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1157, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1158, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1159, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1160, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1161, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1162, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1163, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1164, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1165, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1166, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1167, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1168, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1169, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1170, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1171, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1172, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1173, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1174, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1175, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1176, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1177, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1178, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1179, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1180, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1181, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1182, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1183, NULL, 0.000000, 0.000000, 0, 32, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1184, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1185, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1186, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1187, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1188, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1189, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1190, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1191, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1192, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1193, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1194, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1195, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1196, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1197, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1198, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1199, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1200, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1201, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1202, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1203, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1204, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1205, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1206, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1207, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1208, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1209, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1210, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1211, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1212, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1213, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1214, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1215, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1216, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1217, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1218, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1219, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1220, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1221, NULL, 0.000000, 0.000000, 0, 33, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1222, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1223, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1224, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1225, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1226, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1227, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1228, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1229, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1230, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1231, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1232, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1233, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1234, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1235, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1236, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1237, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1238, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1239, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1240, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1241, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1242, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1243, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1244, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1245, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1246, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1247, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1248, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1249, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1250, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1251, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1252, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1253, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1254, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1255, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1256, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1257, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1258, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1259, NULL, 0.000000, 0.000000, 0, 34, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1260, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1261, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1262, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1263, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1264, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1265, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1266, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1267, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1268, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1269, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1270, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1271, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1272, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1273, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1274, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1275, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1276, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1277, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1278, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1279, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1280, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1281, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1282, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1283, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1284, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1285, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1286, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1287, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1288, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1289, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1290, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1291, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1292, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1293, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1294, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1295, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1296, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1297, NULL, 0.000000, 0.000000, 0, 35, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1298, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1299, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1300, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1301, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1302, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1303, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1304, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1305, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1306, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1307, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1308, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1309, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1310, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1311, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1312, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1313, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1314, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1315, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1316, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1317, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1318, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1319, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1320, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1321, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1322, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1323, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1324, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1325, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1326, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1327, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1328, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1329, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1330, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1331, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1332, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1333, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1334, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1335, NULL, 0.000000, 0.000000, 0, 36, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1336, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1337, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1338, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1339, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1340, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1341, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1342, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1343, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1344, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1345, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1346, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1347, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1348, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1349, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1350, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1351, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1352, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1353, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1354, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1355, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1356, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1357, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1358, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1359, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1360, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1361, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1362, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1363, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1364, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1365, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1366, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1367, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1368, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1369, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1370, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1371, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1372, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1373, NULL, 0.000000, 0.000000, 0, 37, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet` VALUES (1374, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet` VALUES (1375, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet` VALUES (1376, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet` VALUES (1377, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet` VALUES (1378, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet` VALUES (1379, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet` VALUES (1380, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet` VALUES (1381, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet` VALUES (1382, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet` VALUES (1383, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet` VALUES (1384, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet` VALUES (1385, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet` VALUES (1386, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet` VALUES (1387, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet` VALUES (1388, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet` VALUES (1389, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet` VALUES (1390, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet` VALUES (1391, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet` VALUES (1392, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet` VALUES (1393, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet` VALUES (1394, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'ICP', NULL);
INSERT INTO `member_wallet` VALUES (1395, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'IMX', NULL);
INSERT INTO `member_wallet` VALUES (1396, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet` VALUES (1397, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet` VALUES (1398, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet` VALUES (1399, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet` VALUES (1400, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet` VALUES (1401, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet` VALUES (1402, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'TIA', NULL);
INSERT INTO `member_wallet` VALUES (1403, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'MKR', NULL);
INSERT INTO `member_wallet` VALUES (1404, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet` VALUES (1405, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'SEI', NULL);
INSERT INTO `member_wallet` VALUES (1406, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet` VALUES (1407, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet` VALUES (1408, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'KAIA', NULL);
INSERT INTO `member_wallet` VALUES (1409, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet` VALUES (1410, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet` VALUES (1411, NULL, 0.000000, 0.000000, 0, 38, NULL, NULL, NULL, 'XRP', NULL);

-- ----------------------------
-- Table structure for member_wallet_derivatives
-- ----------------------------
DROP TABLE IF EXISTS `member_wallet_derivatives`;
CREATE TABLE `member_wallet_derivatives`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `account` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `balance` decimal(26, 16) NULL DEFAULT NULL COMMENT '可用余额',
  `frozen_balance` decimal(26, 16) NULL DEFAULT NULL COMMENT '冻结余额',
  `is_lock` int(11) NULL DEFAULT 0 COMMENT '钱包不是锁定',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `to_released` decimal(18, 8) NULL DEFAULT NULL COMMENT '待释放总量',
  `version` int(11) NULL DEFAULT NULL,
  `coin_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shouyi` decimal(10, 2) NULL DEFAULT NULL,
  `coinname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '币种名称：BTC  ETH...',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fl00091`(`coin_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_wallet_derivatives
-- ----------------------------

-- ----------------------------
-- Table structure for member_wallet_financial
-- ----------------------------
DROP TABLE IF EXISTS `member_wallet_financial`;
CREATE TABLE `member_wallet_financial`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `account` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `balance` decimal(10, 2) NULL DEFAULT NULL COMMENT '可用余额',
  `frozen_balance` decimal(26, 16) NULL DEFAULT NULL COMMENT '冻结余额',
  `is_lock` int(11) NULL DEFAULT 0 COMMENT '钱包不是锁定',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `to_released` decimal(18, 8) NULL DEFAULT NULL COMMENT '待释放总量',
  `version` int(11) NULL DEFAULT NULL,
  `coin_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shouyi` decimal(10, 2) NULL DEFAULT NULL,
  `coinname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '币种名称：BTC  ETH...',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fl00091`(`coin_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_wallet_financial
-- ----------------------------
INSERT INTO `member_wallet_financial` VALUES (3, NULL, 0.00, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (4, NULL, 0.00, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (5, NULL, 0.00, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (6, NULL, 2000.00, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (7, NULL, 0.00, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (8, NULL, 0.00, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (9, NULL, 0.00, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (10, NULL, 0.00, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (11, NULL, 0.00, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (12, NULL, 0.00, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (13, NULL, 0.00, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (14, NULL, 0.00, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (15, NULL, 0.00, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (16, NULL, 0.00, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (17, NULL, 0.00, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (18, NULL, 0.00, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (19, NULL, 0.00, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (20, NULL, 0.00, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (21, NULL, 0.00, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (22, NULL, 0.00, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (23, NULL, 0.00, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (24, NULL, 0.00, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (25, NULL, 0.00, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (26, NULL, 0.00, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_financial` VALUES (27, NULL, 0.00, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'USDT');

-- ----------------------------
-- Table structure for member_wallet_fund
-- ----------------------------
DROP TABLE IF EXISTS `member_wallet_fund`;
CREATE TABLE `member_wallet_fund`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `account` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `balance` decimal(26, 16) NULL DEFAULT NULL COMMENT '可用余额',
  `frozen_balance` decimal(26, 16) NULL DEFAULT NULL COMMENT '冻结余额',
  `is_lock` int(11) NULL DEFAULT 0 COMMENT '钱包不是锁定',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `to_released` decimal(18, 8) NULL DEFAULT NULL COMMENT '待释放总量',
  `version` int(11) NULL DEFAULT NULL,
  `coin_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shouyi` decimal(10, 2) NULL DEFAULT NULL,
  `coinname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '币种名称：BTC  ETH...',
  `ubalance` decimal(20, 6) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fl00091`(`coin_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1046 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_wallet_fund
-- ----------------------------
INSERT INTO `member_wallet_fund` VALUES (257, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (258, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (259, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (260, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (261, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (262, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (263, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (264, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (265, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (266, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (267, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (268, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (269, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (270, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (271, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (272, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (273, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (274, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (275, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (276, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (277, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (278, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (279, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (280, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (281, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (282, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (283, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (284, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (285, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (286, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (287, NULL, 0.0000000000000000, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (288, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (289, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (290, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (291, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (292, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (293, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (294, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (295, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (296, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (297, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (298, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (299, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (300, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (301, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (302, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (303, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (304, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (305, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (306, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (307, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (308, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (309, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (310, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (311, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (312, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (313, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (314, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (315, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (316, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (317, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (318, NULL, 0.0000000000000000, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (319, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (320, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (321, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (322, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (323, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (324, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (325, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (326, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (327, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (328, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (329, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (330, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (331, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (332, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (333, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (334, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (335, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (336, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (337, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (338, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (339, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (340, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (341, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (342, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (343, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (344, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (345, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (346, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (347, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (348, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (349, NULL, 0.0000000000000000, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (350, NULL, 30041.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (351, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (352, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (353, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (354, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (355, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (356, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (357, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (358, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (359, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (360, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (361, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (362, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (363, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (364, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (365, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (366, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (367, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (368, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (369, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (370, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (371, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (372, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (373, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (374, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (375, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (376, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (377, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (378, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (379, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (380, NULL, 0.0000000000000000, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (381, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (382, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (383, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (384, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (385, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (386, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (387, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (388, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (389, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (390, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (391, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (392, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (393, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (394, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (395, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (396, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (397, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (398, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (399, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (400, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (401, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (402, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (403, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (404, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (405, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (406, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (407, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (408, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (409, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (410, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (411, NULL, 0.0000000000000000, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (412, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (413, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (414, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (415, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (416, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (417, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (418, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (419, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (420, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (421, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (422, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (423, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (424, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (425, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (426, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (427, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (428, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (429, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (430, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (431, NULL, 200000.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (432, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (433, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (434, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (435, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (436, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (437, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (438, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (439, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (440, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (441, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (442, NULL, 0.0000000000000000, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (443, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (444, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (445, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (446, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (447, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (448, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (449, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (450, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (451, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (452, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (453, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (454, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (455, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (456, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (457, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (458, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (459, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (460, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (461, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (462, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (463, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (464, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (465, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (466, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (467, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (468, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (469, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (470, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (471, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (472, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (473, NULL, 0.0000000000000000, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (474, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (475, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (476, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (477, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (478, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (479, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (480, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (481, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (482, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (483, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (484, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (485, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (486, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (487, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (488, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (489, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (490, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (491, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (492, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (493, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (494, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (495, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (496, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (497, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (498, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (499, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (500, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (501, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (502, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (503, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (504, NULL, 0.0000000000000000, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (505, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (506, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (507, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (508, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (509, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (510, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (511, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (512, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (513, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (514, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (515, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (516, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (517, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (518, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (519, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (520, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (521, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (522, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (523, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (524, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (525, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (526, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (527, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (528, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (529, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (530, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (531, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (532, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (533, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (534, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (535, NULL, 0.0000000000000000, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (536, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (537, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (538, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (539, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (540, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (541, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (542, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (543, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (544, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (545, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (546, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (547, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (548, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (549, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (550, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (551, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (552, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (553, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (554, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (555, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (556, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (557, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (558, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (559, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (560, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (561, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (562, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (563, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (564, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (565, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (566, NULL, 0.0000000000000000, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (567, NULL, 5210000.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (568, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (569, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (570, NULL, 1000000.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (571, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (572, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (573, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (574, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (575, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (576, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (577, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (578, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (579, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (580, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (581, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (582, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (583, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (584, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (585, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (586, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (587, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (588, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (589, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (590, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (591, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (592, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (593, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (594, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (595, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (596, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (597, NULL, 0.0000000000000000, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (598, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (599, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (600, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (601, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (602, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (603, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (604, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (605, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (606, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (607, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (608, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (609, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (610, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (611, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (612, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (613, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (614, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (615, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (616, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (617, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (618, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (619, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (620, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (621, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (622, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (623, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (624, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (625, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (626, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (627, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (628, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (629, NULL, 0.0000000000000000, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (630, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (631, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (632, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (633, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (634, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (635, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (636, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (637, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (638, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (639, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (640, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (641, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (642, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (643, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (644, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (645, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (646, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (647, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (648, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (649, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (650, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (651, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (652, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (653, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (654, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (655, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (656, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (657, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (658, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (659, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (660, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (661, NULL, 0.0000000000000000, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (662, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (663, NULL, 1.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (664, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (665, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (666, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (667, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (668, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (669, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (670, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (671, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (672, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (673, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (674, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (675, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (676, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (677, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (678, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (679, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (680, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (681, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (682, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'RUSK', NULL);
INSERT INTO `member_wallet_fund` VALUES (683, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (684, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (685, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (686, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (687, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (688, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (689, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (690, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (691, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (692, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (693, NULL, 0.0000000000000000, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (694, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (695, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (696, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (697, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (698, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (699, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (700, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (701, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (702, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (703, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (704, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (705, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (706, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (707, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (708, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (709, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (710, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (711, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (712, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (713, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (714, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (715, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (716, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (717, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (718, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (719, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (720, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (721, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (722, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (723, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (724, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (725, NULL, 0.0000000000000000, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (726, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (727, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (728, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (729, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (730, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (731, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (732, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (733, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (734, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (735, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (736, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (737, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (738, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (739, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (740, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (741, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (742, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (743, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (744, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (745, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (746, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (747, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (748, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (749, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (750, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (751, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (752, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (753, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (754, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (755, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (756, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (757, NULL, 0.0000000000000000, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (758, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (759, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (760, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (761, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (762, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (763, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (764, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (765, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (766, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (767, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (768, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (769, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (770, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (771, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (772, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (773, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (774, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (775, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (776, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (777, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (778, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (779, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (780, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (781, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (782, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (783, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (784, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (785, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (786, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (787, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (788, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (789, NULL, 0.0000000000000000, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (790, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (791, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (792, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (793, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (794, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (795, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (796, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (797, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (798, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (799, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (800, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (801, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (802, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (803, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (804, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (805, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (806, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (807, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (808, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (809, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (810, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (811, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (812, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (813, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (814, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (815, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (816, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (817, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (818, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (819, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (820, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (821, NULL, 0.0000000000000000, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (822, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (823, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (824, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (825, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (826, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (827, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (828, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (829, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (830, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (831, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (832, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (833, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (834, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (835, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (836, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (837, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (838, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (839, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (840, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (841, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (842, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (843, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (844, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (845, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (846, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (847, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (848, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (849, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (850, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (851, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (852, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (853, NULL, 0.0000000000000000, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (854, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (855, NULL, 900.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (856, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (857, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (858, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (859, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (860, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (861, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (862, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (863, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (864, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (865, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (866, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (867, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (868, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (869, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (870, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (871, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (872, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (873, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (874, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (875, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (876, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (877, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (878, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (879, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (880, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (881, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (882, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (883, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (884, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (885, NULL, 0.0000000000000000, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (886, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (887, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (888, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (889, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (890, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (891, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (892, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (893, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (894, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (895, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (896, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (897, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (898, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (899, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (900, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (901, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (902, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (903, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (904, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (905, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (906, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (907, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (908, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (909, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (910, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (911, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (912, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (913, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (914, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (915, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (916, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (917, NULL, 0.0000000000000000, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (918, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (919, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (920, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (921, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (922, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (923, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (924, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (925, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (926, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (927, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (928, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (929, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (930, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (931, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (932, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (933, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (934, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (935, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (936, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (937, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (938, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (939, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (940, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (941, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (942, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (943, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (944, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (945, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (946, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (947, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (948, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (949, NULL, 0.0000000000000000, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (950, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (951, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (952, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (953, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (954, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (955, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (956, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (957, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (958, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (959, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (960, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (961, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (962, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (963, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (964, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (965, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (966, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (967, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (968, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (969, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (970, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (971, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (972, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (973, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (974, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (975, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (976, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (977, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (978, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (979, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (980, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (981, NULL, 0.0000000000000000, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (982, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (983, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (984, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (985, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (986, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (987, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (988, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (989, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (990, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (991, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (992, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (993, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (994, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (995, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (996, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (997, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (998, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (999, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (1000, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (1001, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (1002, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (1003, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (1004, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (1005, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (1006, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (1007, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (1008, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (1009, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (1010, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (1011, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (1012, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (1013, NULL, 0.0000000000000000, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'XRP', NULL);
INSERT INTO `member_wallet_fund` VALUES (1014, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'AGLD', NULL);
INSERT INTO `member_wallet_fund` VALUES (1015, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'USDT', NULL);
INSERT INTO `member_wallet_fund` VALUES (1016, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'BTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (1017, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'EOS', NULL);
INSERT INTO `member_wallet_fund` VALUES (1018, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'ETH', NULL);
INSERT INTO `member_wallet_fund` VALUES (1019, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'LINK', NULL);
INSERT INTO `member_wallet_fund` VALUES (1020, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'BCH', NULL);
INSERT INTO `member_wallet_fund` VALUES (1021, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'LTC', NULL);
INSERT INTO `member_wallet_fund` VALUES (1022, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'ETC', NULL);
INSERT INTO `member_wallet_fund` VALUES (1023, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'FIL', NULL);
INSERT INTO `member_wallet_fund` VALUES (1024, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'SHIB', NULL);
INSERT INTO `member_wallet_fund` VALUES (1025, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'DOT', NULL);
INSERT INTO `member_wallet_fund` VALUES (1026, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'ADA', NULL);
INSERT INTO `member_wallet_fund` VALUES (1027, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'DOGE', NULL);
INSERT INTO `member_wallet_fund` VALUES (1028, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'MASK', NULL);
INSERT INTO `member_wallet_fund` VALUES (1029, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'DASH', NULL);
INSERT INTO `member_wallet_fund` VALUES (1030, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'TRX', NULL);
INSERT INTO `member_wallet_fund` VALUES (1031, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'SOL', NULL);
INSERT INTO `member_wallet_fund` VALUES (1032, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'BNB', NULL);
INSERT INTO `member_wallet_fund` VALUES (1033, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'AVAX', NULL);
INSERT INTO `member_wallet_fund` VALUES (1034, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'HC', NULL);
INSERT INTO `member_wallet_fund` VALUES (1035, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'TRUMP', NULL);
INSERT INTO `member_wallet_fund` VALUES (1036, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'UNI', NULL);
INSERT INTO `member_wallet_fund` VALUES (1037, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'PEPE', NULL);
INSERT INTO `member_wallet_fund` VALUES (1038, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'AAVE', NULL);
INSERT INTO `member_wallet_fund` VALUES (1039, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'POL', NULL);
INSERT INTO `member_wallet_fund` VALUES (1040, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'CRV', NULL);
INSERT INTO `member_wallet_fund` VALUES (1041, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'CAKE', NULL);
INSERT INTO `member_wallet_fund` VALUES (1042, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'PENDLE', NULL);
INSERT INTO `member_wallet_fund` VALUES (1043, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'WIF', NULL);
INSERT INTO `member_wallet_fund` VALUES (1044, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'AR', NULL);
INSERT INTO `member_wallet_fund` VALUES (1045, NULL, 0.0000000000000000, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'XRP', NULL);

-- ----------------------------
-- Table structure for member_wallet_option
-- ----------------------------
DROP TABLE IF EXISTS `member_wallet_option`;
CREATE TABLE `member_wallet_option`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `account` varchar(80) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `balance` decimal(10, 2) NULL DEFAULT NULL COMMENT '可用余额',
  `frozen_balance` decimal(26, 16) NULL DEFAULT NULL COMMENT '冻结余额',
  `is_lock` int(11) NULL DEFAULT 0 COMMENT '钱包不是锁定',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `to_released` decimal(18, 8) NULL DEFAULT NULL COMMENT '待释放总量',
  `version` int(11) NULL DEFAULT NULL,
  `coin_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `shouyi` decimal(10, 2) NULL DEFAULT NULL,
  `coinname` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '币种名称：BTC  ETH...',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fl00091`(`coin_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of member_wallet_option
-- ----------------------------
INSERT INTO `member_wallet_option` VALUES (3, NULL, 0.00, 0.0000000000000000, 0, 14, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (4, NULL, 0.00, 0.0000000000000000, 0, 15, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (5, NULL, 0.00, 0.0000000000000000, 0, 16, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (6, NULL, 848.00, 0.0000000000000000, 0, 17, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (7, NULL, 0.00, 0.0000000000000000, 0, 18, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (8, NULL, 0.00, 0.0000000000000000, 0, 19, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (9, NULL, 0.00, 0.0000000000000000, 0, 20, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (10, NULL, 0.00, 0.0000000000000000, 0, 21, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (11, NULL, 0.00, 0.0000000000000000, 0, 22, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (12, NULL, 0.00, 0.0000000000000000, 0, 23, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (13, NULL, 0.00, 0.0000000000000000, 0, 24, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (14, NULL, 0.00, 0.0000000000000000, 0, 25, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (15, NULL, 0.00, 0.0000000000000000, 0, 26, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (16, NULL, 0.00, 0.0000000000000000, 0, 27, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (17, NULL, 0.00, 0.0000000000000000, 0, 28, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (18, NULL, 0.00, 0.0000000000000000, 0, 29, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (19, NULL, 0.00, 0.0000000000000000, 0, 30, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (20, NULL, 0.00, 0.0000000000000000, 0, 31, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (21, NULL, 0.00, 0.0000000000000000, 0, 32, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (22, NULL, 508.00, 0.0000000000000000, 0, 33, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (23, NULL, 0.00, 0.0000000000000000, 0, 34, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (24, NULL, 0.00, 0.0000000000000000, 0, 35, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (25, NULL, 0.00, 0.0000000000000000, 0, 36, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (26, NULL, 0.00, 0.0000000000000000, 0, 37, NULL, NULL, NULL, NULL, 'USDT');
INSERT INTO `member_wallet_option` VALUES (27, NULL, 0.00, 0.0000000000000000, 0, 38, NULL, NULL, NULL, NULL, 'USDT');

-- ----------------------------
-- Table structure for messages
-- ----------------------------
DROP TABLE IF EXISTS `messages`;
CREATE TABLE `messages`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sender_id` int(11) NULL DEFAULT NULL,
  `receiver_id` int(11) NULL DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `send_time` datetime(0) NOT NULL,
  `is_read` tinyint(1) NULL DEFAULT 0,
  `email` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of messages
-- ----------------------------

-- ----------------------------
-- Table structure for micro_seconds
-- ----------------------------
DROP TABLE IF EXISTS `micro_seconds`;
CREATE TABLE `micro_seconds`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `seconds` int(11) UNSIGNED NOT NULL COMMENT '??',
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '??:0.??,1.??',
  `profit_ratio` decimal(10, 2) NOT NULL COMMENT '???',
  `min_amount` decimal(20, 2) NULL DEFAULT NULL COMMENT '????',
  `loss_ratio` decimal(10, 2) NULL DEFAULT NULL COMMENT '???',
  `created_at` timestamp(0) NULL DEFAULT NULL,
  `updated_at` timestamp(0) NULL DEFAULT NULL,
  `max_amount` decimal(20, 2) NULL DEFAULT NULL,
  `fee` decimal(5, 2) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of micro_seconds
-- ----------------------------
INSERT INTO `micro_seconds` VALUES (1, 30, 1, 8.00, 100.00, 92.00, NULL, '2025-04-22 04:20:16', 4999.00, NULL);
INSERT INTO `micro_seconds` VALUES (2, 60, 1, 20.00, 100.00, 100.00, '2019-04-01 00:00:00', '2024-06-22 01:27:49', 9999999.00, NULL);
INSERT INTO `micro_seconds` VALUES (3, 120, 1, 25.00, 100.00, 100.00, '2021-08-23 19:08:28', '2025-04-06 18:14:33', 9999999.00, NULL);
INSERT INTO `micro_seconds` VALUES (4, 180, 1, 30.00, 100.00, 100.00, '2021-08-23 19:08:17', '2025-04-06 18:14:58', 9999999.00, NULL);
INSERT INTO `micro_seconds` VALUES (5, 360, 1, 40.00, 100.00, 100.00, NULL, '2025-04-06 18:14:51', 9999999.00, NULL);

-- ----------------------------
-- Table structure for platform_wallet
-- ----------------------------
DROP TABLE IF EXISTS `platform_wallet`;
CREATE TABLE `platform_wallet`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `token_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ERC20地址',
  `chain_type` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `chain_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `contract_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `qrcode` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_date` datetime(0) NULL DEFAULT NULL,
  `create_by` int(11) NULL DEFAULT NULL,
  `remark` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT 0,
  `precision_val` int(3) NULL DEFAULT 0,
  `min_val` decimal(16, 6) NULL DEFAULT NULL,
  `token_address2` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `token_address3` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `token_address4` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `chain_name2` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `chain_name1` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `chain_name3` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `chain_name4` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `token_address1` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of platform_wallet
-- ----------------------------
INSERT INTO `platform_wallet` VALUES (2, 'USDT', 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', NULL, 'TRC20', NULL, NULL, NULL, '2025-04-16 13:32:36', 1, '', 1, 0, 10.000000, '0x0933ba1BF737312dbaaC140075b81f29287870Df', '', '', 'BSC', 'ERC20', '', '', '0x017aA6D6785979099D9b8D0263a4D192D7DE2baa');
INSERT INTO `platform_wallet` VALUES (3, 'ETH', '0x017aA6D6785979099D9b8D0263a4D192D7DE2baa', NULL, 'ERC20', NULL, NULL, NULL, '2025-04-16 13:33:21', 1, '以太坊收款地址', 1, 0, 0.010000, '', '', '', '', 'BEP20', '', '', '0x0933ba1BF737312dbaaC140075b81f29287870Df');
INSERT INTO `platform_wallet` VALUES (4, 'BTC', 'bc1pxses3jsru4z3d8uuwctppg8msla3l96p74m7mu8vhkfpf4f96qesmrn0m8', NULL, 'BTC', NULL, NULL, NULL, '2025-04-16 13:34:09', 1, '比特币收款地址', 1, 0, 0.001000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (6, 'LTC', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 13:34:32', 1, '', 1, 0, 0.010000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (7, 'TRX', 'TSGiemFKeFk5XUTgFXaUD43wBc6E8B6bWb', NULL, 'TRC20', NULL, NULL, NULL, '2025-04-16 13:35:09', 1, '', 1, 0, 1.000000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (8, 'ETC', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-03-29 03:08:27', 1, '', 1, 0, 0.010000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (9, 'BCH', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-03-27 02:56:23', 1, '', 1, 0, 0.010000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `platform_wallet` VALUES (10, 'CRV', '81Mo4u2LCF9S4rap4h7tfG66bM99Lq72rTZW47NhivuM', NULL, 'PLO-1', NULL, NULL, NULL, '2025-04-16 13:41:53', 1, '', 1, 0, 1.000000, '', '', '', '', 'ERC20', '', '', '0x017aA6D6785979099D9b8D0263a4D192D7DE2baa');
INSERT INTO `platform_wallet` VALUES (11, 'MASK', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-03-27 03:15:32', 1, '', 1, 0, 0.100000, '0xd2FD58DbB64464c2bb14D0C86Bf90fA689Cd7617', '', '', 'polygon', 'Ethereum', '', '', '0x017aA6D6785979099D9b8D0263a4D192D7DE2baa');
INSERT INTO `platform_wallet` VALUES (13, 'DASH', 'XdvWT9r84hcDAPMFSWefGrw2Er34XEQ4av', NULL, 'Dash', NULL, NULL, NULL, '2025-03-29 03:08:12', 1, '', 1, 0, 0.100000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (14, 'HC', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BSC', NULL, NULL, NULL, '2025-04-16 15:05:50', 1, '平台币', 1, 0, 1.000000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (15, 'BNB', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:36:37', 1, '', 1, 0, 0.010000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (16, 'LTC', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:40:46', 1, '', 1, 0, 0.010000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (17, 'SOL', '81Mo4u2LCF9S4rap4h7tfG66bM99Lq72rTZW47NhivuM', NULL, 'SOL-1', NULL, NULL, NULL, '2025-04-16 14:42:03', 1, '', 1, 0, 0.010000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (18, 'DOT', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:43:47', 1, '', 1, 0, 0.100000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (19, 'UNI', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:45:19', 1, '', 1, 0, 0.010000, '', '', '', '', 'ERC20', '', '', '0x017aA6D6785979099D9b8D0263a4D192D7DE2baa');
INSERT INTO `platform_wallet` VALUES (20, 'FIL', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:46:17', 1, '', 1, 0, 0.100000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (21, 'POL', '0xd2FD58DbB64464c2bb14D0C86Bf90fA689Cd7617', NULL, 'POL-1', NULL, NULL, NULL, '2025-04-16 14:46:53', 1, '', 1, 0, 0.100000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (22, 'DOGE', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:48:17', 1, '', 1, 0, 0.100000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (23, 'EOS', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:49:06', 1, '', 1, 0, 1.000000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (24, 'SHIB', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:56:10', 1, '', 1, 0, 20.000000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (25, 'LINK', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:51:26', 1, '', 1, 0, 0.100000, '81Mo4u2LCF9S4rap4h7tfG66bM99Lq72rTZW47NhivuM', '', '', 'SOL-1', 'TRC20', '', '', '0x017aA6D6785979099D9b8D0263a4D192D7DE2baa');
INSERT INTO `platform_wallet` VALUES (26, 'XRP', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:52:17', 1, '', 1, 0, 0.100000, '', '', '', '', '', '', '', '');
INSERT INTO `platform_wallet` VALUES (27, 'ADA', '0x0933ba1BF737312dbaaC140075b81f29287870Df', NULL, 'BEP20', NULL, NULL, NULL, '2025-04-16 14:52:46', 1, '', 1, 0, 0.100000, '', '', '', '', '', '', '', '');

-- ----------------------------
-- Table structure for product_info
-- ----------------------------
DROP TABLE IF EXISTS `product_info`;
CREATE TABLE `product_info`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_title` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品名称',
  `product_title_title` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '副标题',
  `product_type_id` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品类型id',
  `product_type` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品分类',
  `mix` decimal(11, 3) NULL DEFAULT NULL COMMENT '风控波动最小值',
  `max` decimal(11, 3) NULL DEFAULT NULL COMMENT '风控波动最大值',
  `from` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '币种（from）',
  `to` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '币种（to)',
  `rand` decimal(11, 3) UNSIGNED NULL DEFAULT 10.000 COMMENT '随机波动范围',
  `product_code` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品代码',
  `abbr` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '产品缩写',
  `color_code` int(11) UNSIGNED NULL DEFAULT 1 COMMENT '颜色代码',
  `times` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '时间玩法 英文逗号分隔',
  `minimum` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '最低投注金额 英文逗号间隔',
  `maximum` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '最高投注金额 英文逗号分隔',
  `ratio` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '盈亏比例 英文逗号分隔 百分比',
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `isshow` int(1) UNSIGNED NULL DEFAULT 1 COMMENT '是否显示 0 不显示 1 显示',
  `cn_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '中文简介',
  `en_description` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '英文简介',
  `publishtime` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '发布时间',
  `publishnum` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '发布数量',
  `monday` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '周一',
  `tuesday` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '周二',
  `wednesday` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '周三',
  `thursday` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '周四',
  `friday` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '周五',
  `saturday` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '周六',
  `sunday` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '周日',
  `forex` smallint(1) NULL DEFAULT 1,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 28 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '产品列表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of product_info
-- ----------------------------
INSERT INTO `product_info` VALUES (9, 'CNY/USD', 'USDCNY', '2', 'Foreign exchange', 0.001, 0.005, 'USDCNY', 'USDCNY', 0.005, 'USDCNY', 'USDCNY', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/人民币', 'USDCNY', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (10, 'GBP/USD', 'USDGBP', '2', 'Foreign exchange', 0.001, 0.005, 'USDGBP', 'USDGBP', 0.005, 'USDGBP', 'USDGBP', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/英镑', 'USDGBP', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (11, 'EUR/USD', 'USDEUR', '2', 'Foreign exchange', 0.001, 0.005, 'USDEUR', 'USDEUR', 0.005, 'USDEUR', 'USDEUR', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/欧元', 'USDEUR', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (12, 'JPY/USD', 'USDJPY', '2', 'Foreign exchange', 0.001, 0.005, 'USDJPY', 'USDJPY', 0.005, 'USDJPY', 'USDJPY', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/日元', 'USDJPY', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (13, 'KRW/USD', 'USDKRW', '2', 'Foreign exchange', 0.001, 0.005, 'USDKRW', 'USDKRW', 0.005, 'USDKRW', 'USDKRW', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/韩元', 'USDKRW', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (14, 'AUD/USD', 'USDAUD', '2', 'Foreign exchange', 0.001, 0.005, 'USDAUD', 'USDAUD', 0.005, 'USDAUD', 'USDAUD', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/澳元', 'USDAUD', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (15, 'CAD/USD', 'USDCAD', '2', 'Foreign exchange', 0.001, 0.005, 'USDCAD', 'USDCAD', 0.005, 'USDCAD', 'USDCAD', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/加元', 'USDCAD', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (16, 'THB/USD', 'USDTHB', '2', 'Foreign exchange', 0.001, 0.005, 'USDTHB', 'USDTHB', 0.005, 'USDTHB', 'USDTHB', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/泰铢', 'USDTHB', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (17, 'SGD/USD', 'USDSGD', '2', 'Foreign exchange', 0.001, 0.005, 'USDSGD', 'USDSGD', 0.005, 'USDSGD', 'USDSGD', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, ' 美元/新元', 'USDSGD', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (18, 'TWD/USD', 'USDTWD', '2', 'Foreign exchange', 0.001, 0.005, 'USDTWD', 'USDTWD', 0.005, 'USDTWD', 'USDTWD', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/台币', 'USDTWD', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (19, 'HKD/USD', 'USDHKD', '2', 'Foreign exchange', 0.001, 0.005, 'USDHKD', 'USDHKD', 0.005, 'USDHKD', 'USDHKD', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美元/港元', 'USDHKD', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (20, 'LUNA/USDT', 'LUNA/USDT', '1', 'USDT', 0.001, 0.005, 'LUNA', 'USDT', 0.005, 'LUNA-USDT', 'LUNA/USDT', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, 'LUNA/USDT', 'LUNA/USDT', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (22, 'LINK/USDT', 'LINK/USDT', '1', 'USDT', 0.001, 0.003, 'LINK', 'USDT', 0.005, 'LINK-USDT', 'LINK/USDT', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, 'LINK/USDT', 'LINK/USDT', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (23, 'AU', 'XAUUSD', '2', 'Foreign exchange', 0.001, 0.005, 'XAUUSD', 'XAUUSD', 0.005, 'XAUUSD', 'XAUUSD', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '现货黄金(伦敦金)', 'XAUUSD', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (24, 'AG', 'XAGUSD', '2', 'Foreign exchange', 0.001, 0.005, 'XAGUSD', 'XAGUSD', 0.005, 'XAGUSD', 'XAGUSD', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '现货白银(伦敦金)', 'XAGUSD', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (25, 'USOIL', 'USOIL', '2', 'Foreign exchange', 0.001, 0.005, 'USOIL', 'USOIL', 0.005, 'USOUSD', 'USOIL', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美国原油', 'USOIL', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);
INSERT INTO `product_info` VALUES (27, 'NGAS', 'NATGAS', '2', 'Foreign exchange', 0.001, 0.005, 'XNGUSD', 'XNGUSD', 0.005, 'XNGUSD', 'XNGUSD', 1, '1,2,3,5,7', '10,100,500,1000,1500', '5000,10000,50000,200000,500000', '75,80,85,95,100', NULL, 1, '美国天然气', 'XNGUSD', '2011-11-09', '1000000000', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', '00:00:00,23:59:59', 1);

-- ----------------------------
-- Table structure for second_orders
-- ----------------------------
DROP TABLE IF EXISTS `second_orders`;
CREATE TABLE `second_orders`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  `member_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户ID',
  `symbol` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '交易币种',
  `coin_id` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '0' COMMENT '币种名称',
  `type` tinyint(4) NOT NULL DEFAULT 0,
  `is_insurance` tinyint(4) NULL DEFAULT 0 COMMENT '????:0.?,1.???2???',
  `seconds` int(11) UNSIGNED NOT NULL DEFAULT 0 COMMENT '??',
  `amount` decimal(20, 8) UNSIGNED NOT NULL COMMENT '????',
  `open_price` decimal(20, 8) UNSIGNED NOT NULL COMMENT '???',
  `end_price` decimal(20, 8) UNSIGNED NOT NULL COMMENT '???',
  `fee` decimal(20, 8) UNSIGNED NOT NULL COMMENT '???',
  `profit_ratio` decimal(20, 2) UNSIGNED NOT NULL COMMENT '???',
  `loss_ratio` decimal(20, 2) NULL DEFAULT NULL,
  `fact_profits` decimal(20, 8) NOT NULL COMMENT '实际盈亏金额',
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '??:1.???,2.???,3.???',
  `pre_profit_result` tinyint(4) NULL DEFAULT 0 COMMENT '??????:-1.??,0.???,1.??',
  `profit_result` tinyint(4) NULL DEFAULT 0 COMMENT '????:-1.??,0.?,1.??',
  `created_at` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0) COMMENT '????',
  `updated_at` timestamp(0) NULL DEFAULT NULL COMMENT '????',
  `handled_at` timestamp(0) NULL DEFAULT NULL COMMENT '????',
  `complete_at` timestamp(0) NULL DEFAULT NULL COMMENT '????',
  `return_at` timestamp(0) NULL DEFAULT NULL COMMENT '????????',
  `agent_path` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '1' COMMENT '?????',
  `u` decimal(20, 2) NULL DEFAULT NULL,
  `lang` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `category` int(4) NULL DEFAULT 0 COMMENT '0:虚拟币 1：股票 2：外汇 3：其他待定',
  `account` varchar(120) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '会员地址',
  `updatetime` bigint(20) NULL DEFAULT 0 COMMENT '结算时间',
  `orignal_symbol` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`member_id`) USING BTREE,
  INDEX `match_id`(`symbol`) USING BTREE,
  INDEX `currency_id`(`coin_id`) USING BTREE,
  INDEX `type`(`type`) USING BTREE,
  INDEX `status`(`status`) USING BTREE,
  INDEX `seconds`(`seconds`) USING BTREE,
  INDEX `profit_result`(`profit_result`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of second_orders
-- ----------------------------
INSERT INTO `second_orders` VALUES (1, 17, 'BTC', '0', 1, 0, 30, 0.00000000, 100768.86000000, 100776.52000000, 2.00000000, 8.00, 92.00, 16.00000000, 1, 0, 1, '2025-05-09 00:32:33', NULL, NULL, '2025-05-09 00:32:33', NULL, '1', 200.00, NULL, 0, '472504519@qq.com', 1746721983114, '');
INSERT INTO `second_orders` VALUES (2, 17, 'BTC', '0', 1, 0, 30, 0.00000000, 103619.05000000, 103597.88000000, 1.00000000, 8.00, 92.00, 92.00000000, 1, 0, -1, '2025-05-15 03:25:02', NULL, NULL, '2025-05-15 03:25:02', NULL, '1', 100.00, NULL, 0, '472504519@qq.com', 1747250732112, '');
INSERT INTO `second_orders` VALUES (3, 17, 'BTC', '0', 1, 0, 30, 0.00000000, 103775.21000000, 103791.24000000, 1.00000000, 8.00, 92.00, 8.00000000, 1, 0, 1, '2025-05-16 18:02:49', NULL, NULL, '2025-05-16 18:02:49', NULL, '1', 100.00, NULL, 0, '472504519@qq.com', 1747389799512, '');
INSERT INTO `second_orders` VALUES (4, 17, 'BTC', '0', 1, 0, 30, 0.00000000, 103805.13000000, 103771.72000000, 1.00000000, 8.00, 92.00, 92.00000000, 1, 0, -1, '2025-05-16 18:03:27', NULL, NULL, '2025-05-16 18:03:27', NULL, '1', 100.00, NULL, 0, '472504519@qq.com', 1747389837512, '');
INSERT INTO `second_orders` VALUES (5, 17, 'BTC', '0', 1, 0, 30, 0.00000000, 103730.15000000, 103768.02000000, 1.00000000, 8.00, 92.00, 8.00000000, 1, 0, 1, '2025-05-16 18:05:00', NULL, NULL, '2025-05-16 18:05:00', NULL, '1', 100.00, NULL, 0, '472504519@qq.com', 1747389930507, '');
INSERT INTO `second_orders` VALUES (6, 33, 'BTC', '0', 1, 0, 30, 0.00000000, 107270.63000000, 107257.23000000, 1.00000000, 8.00, 92.00, 92.00000000, 1, 0, -1, '2025-06-29 03:41:45', NULL, NULL, '2025-06-29 03:41:45', NULL, '1', 100.00, NULL, 0, 'abc202201tatq@gmail.com', 1751139735082, '');

-- ----------------------------
-- Table structure for stock
-- ----------------------------
DROP TABLE IF EXISTS `stock`;
CREATE TABLE `stock`  (
  `id` int(11) NOT NULL,
  `code` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT ' 产品代码',
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `Close` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `volume` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `recommend` int(11) NULL DEFAULT 0,
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '各种货币的图片',
  `point_low` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.00000' COMMENT '波动最小值',
  `point_top` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.00000' COMMENT '波动最大值',
  `rands` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.00000' COMMENT '随机波动范围',
  `protime_1` decimal(5, 2) NOT NULL,
  `protime_2` decimal(5, 2) NOT NULL,
  `protime_3` decimal(5, 2) NOT NULL,
  `protime_4` decimal(5, 2) NOT NULL,
  `proscale_1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale_2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale_3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale_4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate_1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate_2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate_3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate_4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime_1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '开启交易时间',
  `opentime_2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime_3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime_4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime_5` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime_6` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime_7` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '备注',
  `Price` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `Open` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `High` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `Low` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `Diff` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `DiffRate` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `UpdateTime` int(11) NOT NULL DEFAULT 0,
  `is_deal` int(11) NOT NULL DEFAULT 0 COMMENT '是否开启',
  `isopen` int(11) NULL DEFAULT 1,
  `sort` int(11) NOT NULL DEFAULT 0,
  `time` int(11) NULL DEFAULT NULL COMMENT '添加时间',
  `isdelete` int(11) NULL DEFAULT 0,
  `iskq` int(11) NULL DEFAULT 0 COMMENT '1：开启，0关闭',
  `showps` int(11) NULL DEFAULT 0 COMMENT '前台显示盈亏比',
  `showps2` int(11) NULL DEFAULT 0,
  `upps` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `downps` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `category` int(11) NULL DEFAULT 0,
  `chg` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `clone_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `is_forex` smallint(6) NULL DEFAULT 0,
  `open_close_ymd` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stock
-- ----------------------------
INSERT INTO `stock` VALUES (45, 'AAPL.US', 'Apple Inc', '1992.800', NULL, 1, '/upload/ab5161eecf4b7f3d/1b3cdc9c0ab53c1d.png', '0.001', '0.05', '0.008', 0.50, 1.00, 2.00, 3.00, '3', '5.5', '7.3', '8.3', '5', '9', '9', '9', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '<p>XAUUSD</p>\r\n', '2000.810', '1991.200', '2004.500', '1990.900', '8.01', '0.0040194700923324', 1700843098, 0, 1, 2, NULL, 0, 1, 0, 0, '', '', 0, NULL, NULL, 0, NULL);
INSERT INTO `stock` VALUES (46, 'PG.US', 'Procter & Gamble', '12.170', NULL, 0, '/upload/d746e761c46ba830/86be8371ebb878c7.png', '0', '0', '0', 4.00, 4.00, 4.00, 4.00, '3.75', '3.75', '3.75', '3.75', '3.75', '3.75', '3.75', '3.75', '', '', '', '', '', '', '', '<p>万科A</p>\r\n', '12.120', '12.190', '12.300', '12.080', '-0.050000000000001', '-0.0041084634346755', 1700843099, 0, 1, 46, NULL, 0, 1, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL);
INSERT INTO `stock` VALUES (47, '\r\nGOOG.US', 'Alphabet', '8.760', NULL, 0, '/upload/c251d22b22a1cd90/2acf71e85715d7e1.png', '0', '0', '0', 4.00, 4.00, 4.00, 4.00, '3.75', '3.75', '3.75', '3.75', '3.75', '3.75', '3.75', '3.75', '', '', '', '', '', '', '', '<pre>\r\n龙头股份</pre>\r\n', '8.000', '8.600', '8.600', '7.900', '-0.76', '-0.08675799086758', 1700843095, 0, 1, 46, NULL, 0, 1, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL);
INSERT INTO `stock` VALUES (76, 'MSFT.US', 'Microsoft', '16049.250', NULL, 0, '/upload/6f868f59f303bc05/10a85b2f4b3299f8.png', '0.001', '0.005', '0.003', 1.00, 3.00, 10.00, 20.00, '2', '2', '2', '2', '2', '2', '2', '2', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '<p>台灣加權指數</p>\r\n', '16008.075', '16036.750', '16086.500', '15981.750', '-41.174999999999', '-0.0025655404458152', 1700843095, 0, 1, 35, NULL, 0, 1, 0, 0, '', '', 0, NULL, NULL, 0, NULL);
INSERT INTO `stock` VALUES (53, 'NVDA.US', 'NVIDIA Corp', '77.100', NULL, 1, '/upload/7b53036edf38ac97/93b95aea6719dc7c.png', '0.01', '0.05', '0.008', 3.00, 5.00, 10.00, 20.00, '2.5', '5.5', '7.5', '9.5', '2.5', '7.5', '8.5', '9.5', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '<p>原油</p>\r\n', '76.802', '76.790', '77.090', '75.310', '-0.29799999999999', '-0.003865110246433', 1700843095, 0, 1, 3, NULL, 0, 1, 0, 0, '', '', 0, NULL, NULL, 0, NULL);
INSERT INTO `stock` VALUES (51, 'TM.US', 'Toyota Motor', '1786.000', NULL, 0, '/upload/5f5f2dbbe73464ef/ac4b5485b82f5795.png', '0.01', '0.03', '0.02', 1.00, 3.00, 10.00, 20.00, '2.5', '2.5', '2.5', '2.5', '2.5', '2.5', '2.5', '2.5', '', '', '', '', '', '', '', '<p>贵州茅台</p>\r\n', '1777.000', '1789.000', '1789.000', '1775.000', '-9', '-0.0050391937290034', 1700843095, 0, 1, 46, NULL, 0, 1, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL);
INSERT INTO `stock` VALUES (52, 'AMZN.US', 'Amazon.com', '11.990', NULL, 0, '/upload/a304b18b755bc445/4662548278ded768.png', '0.01', '0.03', '0.02', 1.00, 3.00, 10.00, 20.00, '2.5', '2.5', '2.5', '2.5', '2.5', '2.5', '2.5', '2.5', '9:30~11:30|13:00~15:00', '9:30~11:30|13:00~15:00', '9:30~11:30|13:00~15:00', '9:30~11:30|13:00~15:00', '9:30~11:30|13:00~15:00', '', '', '<p>紫金矿业</p>\r\n', '11.850', '11.970', '11.990', '11.840', '-0.14', '-0.011676396997498', 1700843095, 0, 1, 46, NULL, 0, 1, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL);
INSERT INTO `stock` VALUES (74, 'TSLA.US', 'Tesla Inc', '35318.000', NULL, 0, '/upload/41c9367b8bdd7e1a/1ec1a9a1c27ae1d5.png', '0.001', '0.005', '0.005', 1.00, 3.00, 10.00, 20.00, '2', '2', '2', '2', '2', '2', '2', '2', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '00:00:00~11:59:59|12:00:00~23:59:59', '', '35415.700', '35312.000', '35440.000', '35281.000', '97.699999999997', '0.0027662948071804', 1700843094, 0, 1, 35, NULL, 0, 1, 0, 0, '', '', 0, NULL, NULL, 0, NULL);

-- ----------------------------
-- Table structure for sys_advertise
-- ----------------------------
DROP TABLE IF EXISTS `sys_advertise`;
CREATE TABLE `sys_advertise`  (
  `serial_number` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `author` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `end_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `link_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sort` int(11) NULL DEFAULT NULL,
  `start_time` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT NULL,
  `location` int(11) NULL DEFAULT NULL,
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lang` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `id` int(10) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_advertise
-- ----------------------------

-- ----------------------------
-- Table structure for system_config
-- ----------------------------
DROP TABLE IF EXISTS `system_config`;
CREATE TABLE `system_config`  (
  `id` int(11) NOT NULL,
  `logo` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `title` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of system_config
-- ----------------------------
INSERT INTO `system_config` VALUES (1, 'https://rceexchange.co/upload/2025-05-06/1746520872645.jpg', '优选源码yxymk.com');

-- ----------------------------
-- Table structure for t_admin
-- ----------------------------
DROP TABLE IF EXISTS `t_admin`;
CREATE TABLE `t_admin`  (
  `username` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `id` int(11) NOT NULL,
  `pwd` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `google` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_admin
-- ----------------------------

-- ----------------------------
-- Table structure for t_admin_login_log
-- ----------------------------
DROP TABLE IF EXISTS `t_admin_login_log`;
CREATE TABLE `t_admin_login_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `uid` int(11) NULL DEFAULT NULL,
  `ip` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 91 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_admin_login_log
-- ----------------------------
INSERT INTO `t_admin_login_log` VALUES (1, '2024-11-11 12:34:20', 1, '103.40.79.150');
INSERT INTO `t_admin_login_log` VALUES (2, '2024-11-11 12:46:29', 1, '65.181.16.50');
INSERT INTO `t_admin_login_log` VALUES (3, '2024-11-11 13:36:27', 1, '139.162.21.85');
INSERT INTO `t_admin_login_log` VALUES (4, '2024-11-11 13:52:35', 1, '43.252.80.149');
INSERT INTO `t_admin_login_log` VALUES (5, '2024-11-12 00:42:12', 1, '43.252.80.240');
INSERT INTO `t_admin_login_log` VALUES (6, '2024-11-12 16:37:13', 1, '101.44.82.92');
INSERT INTO `t_admin_login_log` VALUES (7, '2024-11-17 19:15:37', 1, '43.249.50.156');
INSERT INTO `t_admin_login_log` VALUES (8, '2024-11-18 00:44:17', 1, '43.230.11.242');
INSERT INTO `t_admin_login_log` VALUES (9, '2024-11-18 22:55:51', 1, '45.158.180.181');
INSERT INTO `t_admin_login_log` VALUES (10, '2024-11-20 18:23:30', 1, '101.44.82.70');
INSERT INTO `t_admin_login_log` VALUES (11, '2025-01-18 17:09:38', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (12, '2025-01-19 12:00:18', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (13, '2025-01-29 20:17:05', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (14, '2025-01-29 20:25:43', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (15, '2025-01-31 21:38:36', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (16, '2025-02-03 16:25:25', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (17, '2025-02-08 23:32:08', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (18, '2025-02-18 16:22:59', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (19, '2025-02-25 19:46:48', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (20, '2025-03-03 07:20:36', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (21, '2025-03-03 20:41:03', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (22, '2025-03-04 23:22:14', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (23, '2025-03-04 23:22:48', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (24, '2025-03-05 01:23:16', 1, '8.212.61.162');
INSERT INTO `t_admin_login_log` VALUES (25, '2025-03-05 15:24:01', 1, '103.172.41.236');
INSERT INTO `t_admin_login_log` VALUES (26, '2025-03-20 17:04:08', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (27, '2025-03-21 18:24:24', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (28, '2025-03-22 00:23:39', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (29, '2025-03-22 15:37:43', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (30, '2025-03-22 16:39:02', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (31, '2025-03-24 22:52:59', 1, '127.0.0.1');
INSERT INTO `t_admin_login_log` VALUES (32, '2025-03-26 20:24:51', 1, '103.43.162.163');
INSERT INTO `t_admin_login_log` VALUES (33, '2025-03-26 21:09:52', 1, '210.132.205.182');
INSERT INTO `t_admin_login_log` VALUES (34, '2025-03-26 21:35:58', 1, '46.232.121.101');
INSERT INTO `t_admin_login_log` VALUES (35, '2025-03-26 22:14:55', 1, '185.36.194.36');
INSERT INTO `t_admin_login_log` VALUES (36, '2025-03-26 22:37:02', 1, '43.252.208.133');
INSERT INTO `t_admin_login_log` VALUES (37, '2025-03-27 00:58:40', 1, '106.61.89.50');
INSERT INTO `t_admin_login_log` VALUES (38, '2025-03-27 02:51:24', 1, '103.43.162.150');
INSERT INTO `t_admin_login_log` VALUES (39, '2025-03-27 11:39:59', 1, '103.40.79.152');
INSERT INTO `t_admin_login_log` VALUES (40, '2025-03-27 12:18:53', 1, '106.61.89.50');
INSERT INTO `t_admin_login_log` VALUES (41, '2025-03-29 01:21:29', 1, '152.32.185.63');
INSERT INTO `t_admin_login_log` VALUES (42, '2025-03-29 01:25:35', 1, '152.32.172.215');
INSERT INTO `t_admin_login_log` VALUES (43, '2025-03-30 14:08:10', 1, '103.97.2.18');
INSERT INTO `t_admin_login_log` VALUES (44, '2025-03-30 19:01:10', 1, '61.166.195.69');
INSERT INTO `t_admin_login_log` VALUES (45, '2025-03-30 21:23:26', 1, '103.43.162.160');
INSERT INTO `t_admin_login_log` VALUES (46, '2025-03-31 15:30:01', 1, '101.44.82.230');
INSERT INTO `t_admin_login_log` VALUES (47, '2025-04-02 22:40:07', 1, '205.198.121.187');
INSERT INTO `t_admin_login_log` VALUES (48, '2025-04-03 00:31:44', 1, '61.166.195.69');
INSERT INTO `t_admin_login_log` VALUES (49, '2025-04-03 03:58:57', 1, '61.166.195.69');
INSERT INTO `t_admin_login_log` VALUES (50, '2025-04-03 04:05:33', 1, '103.97.2.32');
INSERT INTO `t_admin_login_log` VALUES (51, '2025-04-03 23:33:10', 1, '185.36.195.59');
INSERT INTO `t_admin_login_log` VALUES (52, '2025-04-06 16:10:55', 1, '222.221.187.89');
INSERT INTO `t_admin_login_log` VALUES (53, '2025-04-08 01:58:50', 1, '103.40.79.32');
INSERT INTO `t_admin_login_log` VALUES (54, '2025-04-08 04:07:42', 1, '103.97.2.202');
INSERT INTO `t_admin_login_log` VALUES (55, '2025-04-08 14:35:11', 1, '43.249.50.226');
INSERT INTO `t_admin_login_log` VALUES (56, '2025-04-09 11:02:57', 1, '222.221.187.89');
INSERT INTO `t_admin_login_log` VALUES (57, '2025-04-10 15:06:08', 1, '222.221.187.89');
INSERT INTO `t_admin_login_log` VALUES (58, '2025-04-11 14:24:49', 1, '202.43.234.103');
INSERT INTO `t_admin_login_log` VALUES (59, '2025-04-13 21:03:14', 1, '61.166.195.121');
INSERT INTO `t_admin_login_log` VALUES (60, '2025-04-16 13:28:56', 1, '61.166.195.121');
INSERT INTO `t_admin_login_log` VALUES (61, '2025-04-16 13:47:17', 1, '61.166.195.121');
INSERT INTO `t_admin_login_log` VALUES (62, '2025-04-16 15:05:21', 1, '61.166.195.121');
INSERT INTO `t_admin_login_log` VALUES (63, '2025-04-16 17:00:18', 1, '61.166.195.121');
INSERT INTO `t_admin_login_log` VALUES (64, '2025-04-17 09:33:33', 1, '61.166.195.121');
INSERT INTO `t_admin_login_log` VALUES (65, '2025-04-17 23:06:18', 1, '205.198.121.36');
INSERT INTO `t_admin_login_log` VALUES (66, '2025-04-18 12:07:16', 1, '103.147.45.129');
INSERT INTO `t_admin_login_log` VALUES (67, '2025-04-18 12:19:02', 1, '103.147.45.129');
INSERT INTO `t_admin_login_log` VALUES (68, '2025-04-20 09:25:59', 1, '165.154.21.118');
INSERT INTO `t_admin_login_log` VALUES (69, '2025-04-22 22:13:12', 1, '163.125.248.139');
INSERT INTO `t_admin_login_log` VALUES (70, '2025-04-25 23:58:38', 1, '223.160.200.37');
INSERT INTO `t_admin_login_log` VALUES (71, '2025-04-26 00:06:06', 1, '223.160.200.37');
INSERT INTO `t_admin_login_log` VALUES (72, '2025-05-03 19:00:49', 1, '103.14.33.53');
INSERT INTO `t_admin_login_log` VALUES (73, '2025-05-04 19:30:09', 1, '103.97.2.106');
INSERT INTO `t_admin_login_log` VALUES (74, '2025-05-04 19:45:42', 1, '103.167.134.116');
INSERT INTO `t_admin_login_log` VALUES (75, '2025-05-05 14:30:47', 1, '223.73.143.148');
INSERT INTO `t_admin_login_log` VALUES (76, '2025-05-06 20:48:22', 1, '101.44.82.71');
INSERT INTO `t_admin_login_log` VALUES (77, '2025-05-15 05:02:48', 1, '43.252.208.34');
INSERT INTO `t_admin_login_log` VALUES (78, '2025-05-15 06:43:14', 1, '45.201.141.94');
INSERT INTO `t_admin_login_log` VALUES (79, '2025-05-15 12:41:17', 1, '139.135.127.95');
INSERT INTO `t_admin_login_log` VALUES (80, '2025-05-21 01:47:31', 1, '101.44.81.189');
INSERT INTO `t_admin_login_log` VALUES (81, '2025-05-21 01:48:38', 1, '101.44.81.189');
INSERT INTO `t_admin_login_log` VALUES (82, '2025-05-21 12:53:18', 1, '222.129.134.75');
INSERT INTO `t_admin_login_log` VALUES (83, '2025-05-28 18:17:29', 1, '23.172.200.5');
INSERT INTO `t_admin_login_log` VALUES (84, '2025-05-29 14:12:04', 1, '171.25.193.78');
INSERT INTO `t_admin_login_log` VALUES (85, '2025-05-29 14:46:12', 1, '222.129.134.75');
INSERT INTO `t_admin_login_log` VALUES (86, '2025-06-12 12:59:39', 1, '203.186.9.253');
INSERT INTO `t_admin_login_log` VALUES (87, '2025-06-12 17:04:41', 1, '103.40.79.20');
INSERT INTO `t_admin_login_log` VALUES (88, '2025-06-14 15:58:08', 1, '103.97.2.79');
INSERT INTO `t_admin_login_log` VALUES (89, '2025-06-18 20:41:59', 1, '183.87.122.41');
INSERT INTO `t_admin_login_log` VALUES (90, '2025-06-29 03:23:57', 1, '103.97.2.77');

-- ----------------------------
-- Table structure for t_chat
-- ----------------------------
DROP TABLE IF EXISTS `t_chat`;
CREATE TABLE `t_chat`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `me` int(11) NULL DEFAULT NULL,
  `other` int(11) NULL DEFAULT NULL,
  `other_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_date` datetime(0) NULL DEFAULT NULL,
  `update_date` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_chat
-- ----------------------------

-- ----------------------------
-- Table structure for t_config
-- ----------------------------
DROP TABLE IF EXISTS `t_config`;
CREATE TABLE `t_config`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `key` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `value` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_config
-- ----------------------------

-- ----------------------------
-- Table structure for t_forex
-- ----------------------------
DROP TABLE IF EXISTS `t_forex`;
CREATE TABLE `t_forex`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT ' 产品代码',
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `Close` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `volume` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `recommend` int(11) NULL DEFAULT 0,
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '各种货币的图片',
  `point_low` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.00000' COMMENT '波动最小值',
  `point_top` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.00000' COMMENT '波动最大值',
  `rands` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.00000' COMMENT '随机波动范围',
  `protime1` decimal(5, 2) NOT NULL,
  `protime2` decimal(5, 2) NOT NULL,
  `protime3` decimal(5, 2) NOT NULL,
  `protime4` decimal(5, 2) NOT NULL,
  `proscale5` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '开启交易时间',
  `opentime2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime5` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime6` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime7` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '备注',
  `price` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `Open` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `High` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `Low` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `Diff` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `DiffRate` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `update_time` int(11) NOT NULL DEFAULT 0,
  `is_deal` int(11) NOT NULL DEFAULT 0 COMMENT '是否开启',
  `isopen` int(11) NULL DEFAULT 1,
  `sort` int(11) NOT NULL DEFAULT 0,
  `time` int(11) NULL DEFAULT NULL COMMENT '添加时间',
  `isdelete` int(11) NULL DEFAULT 0,
  `iskq` int(11) NULL DEFAULT 0 COMMENT '1：开启，0关闭',
  `showps` int(11) NULL DEFAULT 0 COMMENT '前台显示盈亏比',
  `showps2` int(11) NULL DEFAULT 0,
  `upps` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `downps` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `category` int(11) NULL DEFAULT 0,
  `chg` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `clone_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `is_forex` smallint(6) NULL DEFAULT 0,
  `open_close_ymd` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `diff_rate` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `spread` int(4) NULL DEFAULT 0,
  `digits` int(4) NULL DEFAULT 3,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 4103 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_forex
-- ----------------------------
INSERT INTO `t_forex` VALUES (39, 'AUDUSD', NULL, '1.27354', NULL, 0, '/coin_forex/audusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1.27591', '1.27253', NULL, NULL, 0, 0, 1, 0, 1710536396, 0, 0, 0, 0, NULL, NULL, 1, '-0.00158', NULL, 1, NULL, NULL, NULL, 8, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (835, 'GBPUSD', NULL, '0.90771', NULL, 0, '/coin_forex/hkdcny.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.90782', '0.90670', NULL, NULL, 0, 0, 0, 0, 1710536321, 0, 0, 0, 0, NULL, NULL, 1, '+0.00035', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (20, 'NZDUSD', NULL, '149.07', NULL, 0, '/coin_forex/usdjpy.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '149.185', '148.03', NULL, NULL, 0, 0, 0, 0, 1710536395, 0, 0, 0, 0, NULL, NULL, 1, '+0.727', NULL, 1, NULL, NULL, NULL, 9, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (1, 'USDCHF', NULL, '1.08882', NULL, 0, '/coin_forex/eurusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1.09005', '1.08735', NULL, NULL, 0, 0, 0, 0, 1710536395, 0, 0, 0, 0, NULL, NULL, 1, '+0.00068', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (19, 'USDCAD', NULL, '0.88385', NULL, 0, '/coin_forex/usdchf.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.88532', '0.88194', NULL, NULL, 0, 0, 1, 0, 1710536395, 0, 0, 0, 0, NULL, NULL, 1, '+0.00033', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (23, 'USDJPY', NULL, '7.82208', NULL, 0, '/coin_forex/usdgkd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '7.82467', '7.82074', NULL, NULL, 0, 0, 0, 0, 1710536341, 0, 0, 0, 0, NULL, NULL, 1, '-0.00079', NULL, 1, NULL, NULL, NULL, 0, 3, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (13, 'AUDJPY', NULL, '0.65615', NULL, 0, '/coin_forex/audusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.65852', '0.65525', NULL, NULL, 0, 0, 1, 0, 1710536395, 0, 0, 0, 0, NULL, NULL, 1, '-0.00169', NULL, 1, NULL, NULL, NULL, 10, 3, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (410, 'GOLD', NULL, '0.73851', NULL, 0, '/coin_forex/cadusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.74020', '0.73794', NULL, NULL, 0, 0, 1, 0, 1710536312, 0, 0, 0, 0, NULL, NULL, 1, '-0.00055', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (411, 'CADJPY', NULL, NULL, NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 1, NULL, NULL, NULL, 0, 3, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (412, 'EURAUD', NULL, NULL, NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (415, 'EURCHF', NULL, '0', NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (416, 'EURCAD', NULL, '0', NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (1410, 'USOIL', NULL, '0.73851', NULL, 0, '/coin_forex/cadusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.74020', '0.73794', NULL, NULL, 0, 0, 1, 0, 1710536312, 0, 0, 0, 0, NULL, NULL, 1, '-0.00055', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex` VALUES (4102, 'NGAS', NULL, '0.73851', NULL, 0, '/coin_forex/cadusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.74020', '0.73794', NULL, NULL, 0, 0, 1, 0, 1710536312, 0, 0, 0, 0, NULL, NULL, 1, '-0.00055', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');

-- ----------------------------
-- Table structure for t_forex_copy1
-- ----------------------------
DROP TABLE IF EXISTS `t_forex_copy1`;
CREATE TABLE `t_forex_copy1`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT ' 产品代码',
  `title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `Close` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `volume` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `recommend` int(11) NULL DEFAULT 0,
  `img` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '各种货币的图片',
  `point_low` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.00000' COMMENT '波动最小值',
  `point_top` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.00000' COMMENT '波动最大值',
  `rands` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0.00000' COMMENT '随机波动范围',
  `protime1` decimal(5, 2) NOT NULL,
  `protime2` decimal(5, 2) NOT NULL,
  `protime3` decimal(5, 2) NOT NULL,
  `protime4` decimal(5, 2) NOT NULL,
  `proscale5` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `lossrate4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '开启交易时间',
  `opentime2` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime3` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime4` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime5` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime6` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `opentime7` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '备注',
  `price` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `Open` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `High` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `Low` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `Diff` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `DiffRate` varchar(25) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `update_time` int(11) NOT NULL DEFAULT 0,
  `is_deal` int(11) NOT NULL DEFAULT 0 COMMENT '是否开启',
  `isopen` int(11) NULL DEFAULT 1,
  `sort` int(11) NOT NULL DEFAULT 0,
  `time` int(11) NULL DEFAULT NULL COMMENT '添加时间',
  `isdelete` int(11) NULL DEFAULT 0,
  `iskq` int(11) NULL DEFAULT 0 COMMENT '1：开启，0关闭',
  `showps` int(11) NULL DEFAULT 0 COMMENT '前台显示盈亏比',
  `showps2` int(11) NULL DEFAULT 0,
  `upps` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `downps` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `category` int(11) NULL DEFAULT 0,
  `chg` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `clone_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `is_forex` smallint(6) NULL DEFAULT 0,
  `open_close_ymd` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `proscale1` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `diff_rate` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `spread` int(4) NULL DEFAULT 0,
  `digits` int(4) NULL DEFAULT 3,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 836 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_forex_copy1
-- ----------------------------
INSERT INTO `t_forex_copy1` VALUES (39, 'AUDUSD', NULL, '1.27354', NULL, 0, '/coin_forex/gbpusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1.27591', '1.27253', NULL, NULL, 0, 0, 1, 0, 1710536396, 0, 0, 0, 0, NULL, NULL, 1, '-0.00158', NULL, 1, NULL, NULL, NULL, 8, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (835, 'GBPUSD', NULL, '0.90771', NULL, 0, '/coin_forex/hkdcny.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.90782', '0.90670', NULL, NULL, 0, 0, 0, 0, 1710536321, 0, 0, 0, 0, NULL, NULL, 1, '+0.00035', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (20, 'NZDUSD', NULL, '149.07', NULL, 0, '/coin_forex/usdjpy.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '149.185', '148.03', NULL, NULL, 0, 0, 0, 0, 1710536395, 0, 0, 0, 0, NULL, NULL, 1, '+0.727', NULL, 1, NULL, NULL, NULL, 9, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (1, 'USDCHF', NULL, '1.08882', NULL, 0, '/coin_forex/eurusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1.09005', '1.08735', NULL, NULL, 0, 0, 0, 0, 1710536395, 0, 0, 0, 0, NULL, NULL, 1, '+0.00068', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (19, 'USDCAD', NULL, '0.88385', NULL, 0, '/coin_forex/usdchf.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.88532', '0.88194', NULL, NULL, 0, 0, 1, 0, 1710536395, 0, 0, 0, 0, NULL, NULL, 1, '+0.00033', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (23, 'USDJPY', NULL, '7.82208', NULL, 0, '/coin_forex/usdgkd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '7.82467', '7.82074', NULL, NULL, 0, 0, 0, 0, 1710536341, 0, 0, 0, 0, NULL, NULL, 1, '-0.00079', NULL, 1, NULL, NULL, NULL, 0, 3, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (13, 'AUDJPY', NULL, '0.65615', NULL, 0, '/coin_forex/audusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.65852', '0.65525', NULL, NULL, 0, 0, 1, 0, 1710536395, 0, 0, 0, 0, NULL, NULL, 1, '-0.00169', NULL, 1, NULL, NULL, NULL, 10, 3, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (410, 'GOLD', NULL, '0.73851', NULL, 0, '/coin_forex/cadusd.png', '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0.74020', '0.73794', NULL, NULL, 0, 0, 1, 0, 1710536312, 0, 0, 0, 0, NULL, NULL, 1, '-0.00055', NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (411, 'CADJPY', NULL, NULL, NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 1, NULL, NULL, NULL, 0, 3, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (412, 'EURAUD', NULL, NULL, NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 1, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (413, 'UKOIL', NULL, '0', NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 1, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, 3, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (414, 'UKOIL', NULL, '0', NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, 3, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (415, 'EURCHF', NULL, '0', NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');
INSERT INTO `t_forex_copy1` VALUES (416, 'EURCAD', NULL, '0', NULL, 0, NULL, '0.00000', '0.00000', '0.00000', 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 0, 0, NULL, 0, 0, 0, 0, NULL, NULL, 0, NULL, NULL, 0, NULL, NULL, NULL, 0, 5, '2024-11-10 19:04:48');

-- ----------------------------
-- Table structure for t_member
-- ----------------------------
DROP TABLE IF EXISTS `t_member`;
CREATE TABLE `t_member`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `qr_code_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `appeal_success_times` int(11) NULL DEFAULT NULL,
  `appeal_times` int(11) NULL DEFAULT NULL,
  `application_time` datetime(0) NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `bank` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `branch` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `card_no` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `certified_business_apply_time` datetime(0) NULL DEFAULT NULL,
  `certified_business_check_time` datetime(0) NULL DEFAULT NULL,
  `certified_business_status` int(11) NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `first_level` int(11) NULL DEFAULT NULL,
  `google_date` datetime(0) NULL DEFAULT NULL,
  `google_key` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `google_state` int(11) NULL DEFAULT NULL,
  `id_number` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `inviter_id` bigint(20) NULL DEFAULT NULL,
  `jy_password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '支付密码',
  `last_login_time` datetime(0) NULL DEFAULT NULL,
  `city` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `district` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `province` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `login_count` int(11) NULL DEFAULT NULL,
  `margin` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `member_level` int(11) NULL DEFAULT NULL,
  `mobile_phone` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `promotion_code` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `publish_advertise` int(11) NULL DEFAULT NULL,
  `real_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `real_name_status` int(11) NULL DEFAULT NULL,
  `registration_time` datetime(0) NULL DEFAULT NULL,
  `salt` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `second_level` int(11) NULL DEFAULT NULL,
  `sign_in_ability` bit(1) NULL DEFAULT b'1',
  `status` int(11) NULL DEFAULT NULL,
  `super_partner` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `third_level` int(11) NULL DEFAULT NULL,
  `token` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `token_expire_time` datetime(0) NULL DEFAULT NULL,
  `transaction_status` int(11) NULL DEFAULT NULL,
  `transactions` int(11) NULL DEFAULT NULL,
  `username` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `qr_we_code_url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `local` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `jifen` int(11) NULL DEFAULT 0,
  `qd7` smallint(6) NULL DEFAULT 0,
  `qd30` smallint(6) NULL DEFAULT 0,
  `level` int(11) NULL DEFAULT NULL,
  `is_trader` int(11) NULL DEFAULT 0,
  `ip` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `memo` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `balance` decimal(10, 2) NULL DEFAULT NULL,
  `wechat` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `address` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `today_profit` decimal(10, 2) NULL DEFAULT NULL COMMENT '今日收益,0点后自动清0',
  `control_val` int(5) NULL DEFAULT 0,
  `leverage` int(5) NULL DEFAULT 100 COMMENT '用户杠杆',
  `family_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `given_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `country` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `account_type` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `postalcode` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `income` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收入来源',
  `job` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `netassets` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `tran_type` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `currency` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '货币',
  `reference` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `id_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `file_a` varchar(120) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `file_b` varchar(120) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `file_c` varchar(120) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `file_d` varchar(120) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `sex` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `idcard_no` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `birthday` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `c2c_merchant` smallint(1) NULL DEFAULT 0,
  `future_trader` int(2) NULL DEFAULT 0 COMMENT '1:合约交易员达人',
  `forex_trader` int(2) NULL DEFAULT 0 COMMENT '1:外汇黄金交易员达人',
  `nickname` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '昵称',
  `total_profit_loss` decimal(10, 2) NULL DEFAULT NULL COMMENT '累计盈亏',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `UK_gc3jmn7c2abyo3wf6syln5t2i`(`username`) USING BTREE,
  UNIQUE INDEX `UK_mbmcqelty0fbrvxp1q58dn57t`(`email`) USING BTREE,
  UNIQUE INDEX `UK_10ixebfiyeqolglpuye0qb49u`(`mobile_phone`) USING BTREE,
  INDEX `FKbt72vgf5myy3uhygc90xna65j`(`local`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 39 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_member
-- ----------------------------
INSERT INTO `t_member` VALUES (14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'wang17794307850@163.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-23 11:15:45', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DC483E80A7A0BD9EF71D8CF973673924', 'fwVkTDg', NULL, NULL, NULL, '2025-04-22 18:09:10', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '156.146.53.78', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (15, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1187466646@qq.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-24 15:58:52', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '13F14E0B7127519A5515B65EB39B5AD5', 'fwVkTDg', NULL, NULL, NULL, '2025-04-22 18:14:28', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '64.235.61.100', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (16, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '3550642647@qq.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-30 11:58:17', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '08158FF02E3BC20480CED89FDF278BF5', 'fwVkTDg', NULL, NULL, NULL, '2025-04-22 18:17:40', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '223.104.85.239', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (17, NULL, NULL, NULL, '2025-05-09 00:52:08', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '472504519@qq.com', NULL, NULL, NULL, NULL, '4102928181811', NULL, NULL, '2025-06-12 01:44:26', NULL, NULL, NULL, NULL, NULL, 1, NULL, '96E79218965EB72C92A549DD5A330112', 'fwVkTDg', NULL, '李世民', 1, '2025-04-22 21:37:22', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '154.222.6.177', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (18, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'baiyiguoxue@qq.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-23 11:58:03', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '21BB84FEC965FB0B09D97099DC8FCB62', 'fwVkTDg', NULL, NULL, NULL, '2025-04-23 00:06:59', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '156.146.53.85', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (19, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '707794473@qq.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-28 17:30:34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DC483E80A7A0BD9EF71D8CF973673924', 'fwVkTDg', NULL, NULL, NULL, '2025-04-23 12:00:51', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '84.17.34.104', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (20, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '290350201@qq.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-09 10:23:27', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '21BB84FEC965FB0B09D97099DC8FCB62', 'fwVkTDg', NULL, NULL, NULL, '2025-04-23 19:33:05', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '106.61.66.118', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (21, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'yingeng16@126.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-23 19:44:05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '58F6065375361B590303B5E0E4381265', 'fwVkTDg', NULL, NULL, NULL, '2025-04-23 19:43:34', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '153.122.172.144', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (22, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1074567525@qq.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-24 16:13:48', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '0AF7E2B5DE36B7D56AB3A0B4352153FE', 'fwVkTDg', NULL, NULL, NULL, '2025-04-24 16:13:27', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '178.236.37.216', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (23, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '19323993683@163.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-29 13:01:03', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '22511CA23DF6E9F1C43033E749719F2B', 'fwVkTDg', NULL, NULL, NULL, '2025-04-29 13:00:41', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '192.124.176.83', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (24, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'assos@126.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-15 00:48:08', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '55511808BAF7F301B5270D7334A4CEC0', 'fwVkTDg', NULL, NULL, NULL, '2025-04-29 23:48:36', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '223.104.43.0', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (25, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '570511887@qq.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-09 01:45:15', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'E1302635FD83A799803E9A300A18A0B4', 'fwVkTDg', NULL, NULL, NULL, '2025-05-09 01:44:46', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '38.123.137.203', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (26, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'abcd3@tecnnolu.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-15 01:14:25', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '55511808BAF7F301B5270D7334A4CEC0', 'fwVkTDg', NULL, NULL, NULL, '2025-05-10 19:58:29', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '14.116.141.140', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (27, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ceshi202411@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-10 23:07:37', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'E10ADC3949BA59ABBE56E057F20F883E', 'fwVkTDg', NULL, NULL, NULL, '2025-05-10 23:04:43', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '98.96.211.124', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (28, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '15827462216@163.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-16 19:30:15', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'E86FDC2283AFF4717103F2D44D0610F7', 'fwVkTDg', NULL, NULL, NULL, '2025-05-16 19:26:34', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '38.54.106.62', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (29, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'xinxinx560@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-31 18:08:20', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '70032580AC7F76FBEAD8B82C0BB54A17', 'fwVkTDg', NULL, NULL, NULL, '2025-05-16 20:00:36', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '103.170.26.21', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'cristy@csgroupltd.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-22 15:51:21', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '90088B8E5E82480FBC4D68758F3E587F', 'fwVkTDg', NULL, NULL, NULL, '2025-05-22 15:40:45', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '114.246.238.15', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (31, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '48046993@qq.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-22 16:06:07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '18DF26A0B89A5BB04D6174E3EE775D33', 'fwVkTDg', NULL, NULL, NULL, '2025-05-22 16:05:54', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '36.112.207.155', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (32, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'k7sbc@dcpa.net', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-22 19:45:48', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '62B934609A568E7F6672FA1CF28A3363', 'fwVkTDg', NULL, NULL, NULL, '2025-05-22 19:45:33', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '94.130.27.233', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (33, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'abc202201tatq@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-29 04:13:45', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '96E79218965EB72C92A549DD5A330112', 'fwVkTDg', NULL, NULL, NULL, '2025-05-24 17:24:56', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '35.185.189.85', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (34, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vobeji1807@eduhed.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-02 23:38:36', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '9F95C68E7CEFF25F65962A24E21B85C1', 'fwVkTDg', NULL, NULL, NULL, '2025-06-02 23:38:19', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '38.207.136.185', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (35, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'liyou0218@126.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-09 22:31:18', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '910B92DF4BD6EBE00F74F7D48148C55C', 'fwVkTDg', NULL, NULL, NULL, '2025-06-09 22:30:59', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '114.246.34.198', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (36, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '15777907757@163.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-24 05:35:31', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ADA6F2B5B7BA3F1531E4C1E291CBE7B0', 'fwVkTDg', NULL, NULL, NULL, '2025-06-24 05:35:13', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '38.150.67.234', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (37, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'havenredcross@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-26 02:04:30', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'B16D4ED836A4AF603DB1E5E4A0432A7B', 'fwVkTDg', NULL, NULL, NULL, '2025-06-25 17:32:26', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '202.43.234.74', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);
INSERT INTO `t_member` VALUES (38, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '87041999@qq.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-06-25 22:47:48', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '42E079C95B2D21596D6F956FC19B9D99', 'fwVkTDg', NULL, NULL, NULL, '2025-06-25 22:47:30', NULL, NULL, b'1', NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, 0, 0, 0, NULL, 0, '221.215.196.255', NULL, NULL, NULL, '', NULL, 0, 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'null-nullnull', 0, 0, 0, NULL, 0.00);

-- ----------------------------
-- Table structure for t_member_login_log
-- ----------------------------
DROP TABLE IF EXISTS `t_member_login_log`;
CREATE TABLE `t_member_login_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `uid` int(11) NULL DEFAULT NULL,
  `ip` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `account` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 278 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_member_login_log
-- ----------------------------
INSERT INTO `t_member_login_log` VALUES (1, '2025-04-18 23:17:37', 1, '43.252.208.40', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (2, '2025-04-18 23:18:51', 1, '43.252.208.40', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (3, '2025-04-18 23:20:57', 1, '43.252.208.43', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (4, '2025-04-18 23:34:18', 1, '205.198.121.16', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (5, '2025-04-18 23:34:58', 2, '172.104.173.17', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (6, '2025-04-18 23:36:12', 3, '103.167.134.100', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (7, '2025-04-19 09:20:04', 3, '38.60.161.37', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (8, '2025-04-19 09:20:06', 3, '38.60.161.37', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (9, '2025-04-19 09:22:26', 3, '103.43.162.136', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (10, '2025-04-19 09:27:16', 3, '103.223.122.183', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (11, '2025-04-19 09:29:40', 3, '103.223.122.148', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (12, '2025-04-19 09:32:26', 1, '103.147.45.230', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (13, '2025-04-19 09:36:24', 3, '103.97.2.8', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (14, '2025-04-19 09:37:43', 3, '103.97.2.10', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (15, '2025-04-19 17:10:45', 1, '205.198.121.75', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (16, '2025-04-19 18:01:21', 1, '101.44.81.117', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (17, '2025-04-19 18:08:26', 1, '205.198.122.73', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (18, '2025-04-19 18:08:26', 1, '205.198.122.73', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (19, '2025-04-19 21:18:04', 1, '101.44.81.117', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (20, '2025-04-19 21:36:08', 6, '103.43.162.130', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (21, '2025-04-19 21:38:15', 4, '156.146.53.78', '690265232@qq.com');
INSERT INTO `t_member_login_log` VALUES (22, '2025-04-19 21:47:10', 1, '103.43.162.132', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (23, '2025-04-19 22:02:39', 1, '101.44.81.117', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (24, '2025-04-19 22:03:58', 6, '101.44.81.117', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (25, '2025-04-19 22:33:51', 4, '156.146.53.78', '690265232@qq.com');
INSERT INTO `t_member_login_log` VALUES (26, '2025-04-19 22:42:09', 6, '38.98.190.107', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (27, '2025-04-19 22:42:09', 6, '38.98.190.107', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (28, '2025-04-19 22:42:11', 6, '38.98.190.107', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (29, '2025-04-19 22:42:13', 6, '38.98.190.107', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (30, '2025-04-19 23:45:45', 6, '103.231.84.54', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (31, '2025-04-20 00:09:56', 6, '172.104.173.17', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (32, '2025-04-20 00:11:29', 6, '103.231.84.52', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (33, '2025-04-20 00:12:43', 6, '172.104.173.17', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (34, '2025-04-20 09:24:43', 7, '101.36.120.10', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (35, '2025-04-20 13:14:42', 7, '205.198.121.100', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (36, '2025-04-20 13:14:45', 7, '205.198.121.100', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (37, '2025-04-20 16:13:42', 7, '103.40.79.36', 'test');
INSERT INTO `t_member_login_log` VALUES (38, '2025-04-20 16:25:23', 7, '103.40.79.38', 'test');
INSERT INTO `t_member_login_log` VALUES (39, '2025-04-20 16:27:27', 7, '103.40.79.37', 'test');
INSERT INTO `t_member_login_log` VALUES (40, '2025-04-20 16:28:58', 7, '165.154.21.170', 'test');
INSERT INTO `t_member_login_log` VALUES (41, '2025-04-21 12:47:28', 8, '103.40.79.19', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (42, '2025-04-21 13:16:09', 6, '103.40.79.19', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (43, '2025-04-21 16:30:48', 6, '43.228.226.2', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (44, '2025-04-21 22:24:23', 6, '101.44.81.251', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (45, '2025-04-21 22:38:48', 8, '154.3.36.81', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (46, '2025-04-22 03:10:56', 7, '103.147.45.189', 'test');
INSERT INTO `t_member_login_log` VALUES (47, '2025-04-22 03:17:51', 7, '205.198.121.171', 'test');
INSERT INTO `t_member_login_log` VALUES (48, '2025-04-22 03:26:23', 7, '103.147.45.190', 'test');
INSERT INTO `t_member_login_log` VALUES (49, '2025-04-22 03:55:14', 6, '156.146.53.85', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (50, '2025-04-22 03:58:50', 6, '156.146.53.85', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (51, '2025-04-22 04:14:46', 6, '156.146.53.85', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (52, '2025-04-22 11:40:51', 6, '103.97.2.166', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (53, '2025-04-22 11:40:52', 6, '103.97.2.166', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (54, '2025-04-22 13:19:37', 6, '156.146.53.85', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (55, '2025-04-22 13:21:31', 6, '156.146.53.85', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (56, '2025-04-22 13:23:35', 6, '64.235.61.100', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (57, '2025-04-22 13:26:51', 6, '64.235.61.100', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (58, '2025-04-22 13:31:03', 6, '103.97.2.92', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (59, '2025-04-22 13:32:40', 9, '103.97.2.93', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (60, '2025-04-22 13:34:27', 6, '64.235.61.100', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (61, '2025-04-22 13:39:04', 6, '156.146.53.85', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (62, '2025-04-22 16:23:30', 10, '64.235.61.100', '1316625545@qq.com');
INSERT INTO `t_member_login_log` VALUES (63, '2025-04-22 16:26:30', 11, '64.235.61.100', '3281187195@qq.com');
INSERT INTO `t_member_login_log` VALUES (64, '2025-04-22 16:38:13', 12, '64.235.61.100', 'a1316625545@gmail.com');
INSERT INTO `t_member_login_log` VALUES (65, '2025-04-22 16:42:12', 12, '156.146.53.85', 'a1316625545@gmail.com');
INSERT INTO `t_member_login_log` VALUES (66, '2025-04-22 16:42:13', 12, '156.146.53.85', 'a1316625545@gmail.com');
INSERT INTO `t_member_login_log` VALUES (67, '2025-04-22 16:44:10', 13, '156.146.53.85', 'wang17794307850@163.com');
INSERT INTO `t_member_login_log` VALUES (68, '2025-04-22 16:58:39', 10, '64.235.61.100', '1316625545@qq.com');
INSERT INTO `t_member_login_log` VALUES (69, '2025-04-22 16:58:40', 10, '64.235.61.100', '1316625545@qq.com');
INSERT INTO `t_member_login_log` VALUES (70, '2025-04-22 17:06:49', 6, '156.146.53.78', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (71, '2025-04-22 17:06:50', 6, '156.146.53.78', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (72, '2025-04-22 17:09:24', 14, '156.146.53.78', 'wang17794307850@163.com');
INSERT INTO `t_member_login_log` VALUES (73, '2025-04-22 17:09:27', 14, '156.146.53.78', 'wang17794307850@163.com');
INSERT INTO `t_member_login_log` VALUES (74, '2025-04-22 17:14:41', 15, '64.235.61.100', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (75, '2025-04-22 17:14:43', 15, '64.235.61.100', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (76, '2025-04-22 17:14:45', 15, '64.235.61.100', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (77, '2025-04-22 17:18:16', 16, '160.30.128.134', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (78, '2025-04-22 17:25:29', 15, '64.235.61.100', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (79, '2025-04-22 17:28:16', 15, '54.254.214.83', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (80, '2025-04-22 17:31:13', 16, '54.254.214.83', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (81, '2025-04-22 17:33:34', 15, '64.235.61.100', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (82, '2025-04-22 17:33:34', 15, '64.235.61.100', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (83, '2025-04-22 17:37:35', 16, '54.254.214.83', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (84, '2025-04-22 20:37:31', 17, '103.43.162.155', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (85, '2025-04-22 20:39:42', 17, '160.30.128.168', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (86, '2025-04-22 23:01:43', 17, '43.230.11.153', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (87, '2025-04-22 23:01:49', 17, '43.230.11.153', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (88, '2025-04-22 23:02:31', 17, '43.230.11.153', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (89, '2025-04-22 23:03:48', 17, '43.230.11.153', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (90, '2025-04-22 23:04:17', 17, '43.230.11.153', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (91, '2025-04-22 23:07:50', 18, '43.252.208.78', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (92, '2025-04-23 09:06:35', 14, '156.146.53.78', 'wang17794307850@163.com');
INSERT INTO `t_member_login_log` VALUES (93, '2025-04-23 09:12:25', 18, '156.146.53.78', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (94, '2025-04-23 09:13:55', 14, '156.146.53.78', 'wang17794307850@163.com');
INSERT INTO `t_member_login_log` VALUES (95, '2025-04-23 09:14:57', 18, '156.146.53.78', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (96, '2025-04-23 10:15:44', 14, '156.146.53.78', 'wang17794307850@163.com');
INSERT INTO `t_member_login_log` VALUES (97, '2025-04-23 10:28:17', 16, '160.30.121.19', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (98, '2025-04-23 10:58:03', 18, '156.146.53.85', 'baiyiguoxue@qq.com');
INSERT INTO `t_member_login_log` VALUES (99, '2025-04-23 11:01:13', 19, '156.146.53.85', '707794473@qq.com');
INSERT INTO `t_member_login_log` VALUES (100, '2025-04-23 11:37:44', 17, '103.97.2.41', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (101, '2025-04-23 14:50:14', 17, '34.173.122.149', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (102, '2025-04-23 15:18:49', 17, '103.231.84.152', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (103, '2025-04-23 15:18:50', 17, '103.231.84.152', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (104, '2025-04-23 18:33:18', 20, '103.231.84.69', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (105, '2025-04-23 18:44:05', 21, '153.122.172.144', 'yingeng16@126.com');
INSERT INTO `t_member_login_log` VALUES (106, '2025-04-23 23:23:45', 16, '43.252.208.78', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (107, '2025-04-23 23:23:46', 16, '43.252.208.78', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (108, '2025-04-23 23:23:59', 15, '64.235.61.100', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (109, '2025-04-23 23:26:23', 16, '160.30.128.203', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (110, '2025-04-23 23:27:49', 16, '160.30.128.203', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (111, '2025-04-24 13:29:51', 16, '103.97.2.76', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (112, '2025-04-24 14:58:52', 15, '64.235.61.100', '1187466646@qq.com');
INSERT INTO `t_member_login_log` VALUES (113, '2025-04-24 15:13:48', 22, '178.236.37.216', '1074567525@qq.com');
INSERT INTO `t_member_login_log` VALUES (114, '2025-04-24 17:17:26', 17, '103.147.45.101', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (115, '2025-04-24 17:41:18', 17, '154.84.135.4', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (116, '2025-04-25 15:59:46', 16, '43.230.11.198', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (117, '2025-04-25 15:59:48', 16, '43.230.11.195', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (118, '2025-04-25 16:01:12', 16, '101.44.80.213', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (119, '2025-04-25 23:18:05', 19, '156.146.53.78', '707794473@qq.com');
INSERT INTO `t_member_login_log` VALUES (120, '2025-04-25 23:24:49', 19, '84.17.34.104', '707794473@qq.com');
INSERT INTO `t_member_login_log` VALUES (121, '2025-04-25 23:28:27', 19, '84.17.34.104', '707794473@qq.com');
INSERT INTO `t_member_login_log` VALUES (122, '2025-04-25 23:28:30', 19, '84.17.34.104', '707794473@qq.com');
INSERT INTO `t_member_login_log` VALUES (123, '2025-04-25 23:28:31', 19, '84.17.34.104', '707794473@qq.com');
INSERT INTO `t_member_login_log` VALUES (124, '2025-04-27 21:28:00', 16, '103.231.84.99', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (125, '2025-04-28 14:05:59', 16, '18.140.146.42', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (126, '2025-04-28 14:06:00', 16, '18.140.146.42', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (127, '2025-04-28 16:27:45', 20, '101.44.82.162', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (128, '2025-04-28 16:28:26', 19, '84.17.34.104', '707794473@qq.com');
INSERT INTO `t_member_login_log` VALUES (129, '2025-04-28 16:30:32', 19, '84.17.34.104', '707794473@qq.com');
INSERT INTO `t_member_login_log` VALUES (130, '2025-04-28 16:30:34', 19, '84.17.34.104', '707794473@qq.com');
INSERT INTO `t_member_login_log` VALUES (131, '2025-04-28 16:57:57', 17, '126.1.166.8', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (132, '2025-04-28 17:57:51', 17, '103.97.2.173', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (133, '2025-04-28 17:57:52', 17, '103.97.2.173', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (134, '2025-04-28 18:01:39', 17, '101.44.80.213', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (135, '2025-04-28 18:01:42', 17, '101.44.80.213', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (136, '2025-04-29 12:01:03', 23, '192.124.176.83', '19323993683@163.com');
INSERT INTO `t_member_login_log` VALUES (137, '2025-04-29 20:29:19', 17, '101.44.80.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (138, '2025-04-29 21:14:59', 17, '114.230.5.178', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (139, '2025-04-29 22:49:12', 24, '223.104.71.6', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (140, '2025-04-29 22:50:27', 24, '223.104.71.6', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (141, '2025-04-30 10:58:17', 16, '223.104.85.239', '3550642647@qq.com');
INSERT INTO `t_member_login_log` VALUES (142, '2025-04-30 12:54:05', 17, '123.58.209.243', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (143, '2025-04-30 12:54:08', 17, '123.58.209.243', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (144, '2025-04-30 12:54:12', 17, '123.58.209.243', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (145, '2025-04-30 16:57:06', 17, '103.167.134.118', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (146, '2025-05-01 00:30:19', 17, '180.119.190.72', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (147, '2025-05-01 00:30:21', 17, '180.119.190.72', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (148, '2025-05-01 00:30:22', 17, '180.119.190.72', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (149, '2025-05-01 00:30:36', 17, '43.230.11.134', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (150, '2025-05-01 00:30:36', 17, '43.230.11.133', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (151, '2025-05-01 20:18:54', 17, '103.223.122.215', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (152, '2025-05-03 07:35:50', 17, '103.43.162.159', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (153, '2025-05-03 07:35:52', 17, '103.43.162.159', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (154, '2025-05-04 16:09:51', 17, '101.44.80.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (155, '2025-05-04 16:09:51', 17, '101.44.80.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (156, '2025-05-04 16:28:17', 17, '101.44.80.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (157, '2025-05-04 18:52:07', 17, '103.147.45.102', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (158, '2025-05-04 19:52:07', 17, '103.167.134.115', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (159, '2025-05-04 20:17:09', 20, '101.44.81.255', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (160, '2025-05-04 22:23:59', 17, '160.30.128.213', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (161, '2025-05-05 03:04:47', 17, '185.36.195.84', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (162, '2025-05-05 03:17:00', 17, '43.228.226.5', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (163, '2025-05-05 11:43:59', 20, '185.36.195.175', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (164, '2025-05-06 20:30:05', 17, '154.84.135.4', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (165, '2025-05-06 20:36:09', 17, '154.84.135.6', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (166, '2025-05-06 20:45:54', 17, '89.185.27.18', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (167, '2025-05-07 02:52:11', 17, '129.224.203.177', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (168, '2025-05-07 02:53:32', 17, '129.224.203.177', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (169, '2025-05-07 02:57:32', 17, '129.224.203.177', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (170, '2025-05-07 20:16:49', 17, '156.59.175.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (171, '2025-05-07 20:16:53', 17, '156.59.175.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (172, '2025-05-07 20:16:54', 17, '156.59.175.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (173, '2025-05-07 20:16:55', 17, '156.59.175.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (174, '2025-05-07 20:16:59', 17, '156.59.175.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (175, '2025-05-07 20:17:35', 17, '36.44.223.178', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (176, '2025-05-08 16:57:30', 20, '220.197.226.38', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (177, '2025-05-09 00:05:32', 17, '202.43.234.114', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (178, '2025-05-09 00:40:27', 17, '202.43.234.115', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (179, '2025-05-09 00:45:15', 25, '38.123.137.203', '570511887@qq.com');
INSERT INTO `t_member_login_log` VALUES (180, '2025-05-10 18:43:25', 24, '120.239.20.228', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (181, '2025-05-10 18:54:37', 20, '101.44.82.95', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (182, '2025-05-10 19:00:21', 26, '160.22.143.5', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (183, '2025-05-10 19:00:21', 26, '160.22.143.5', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (184, '2025-05-10 19:00:22', 26, '160.22.143.5', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (185, '2025-05-10 22:04:55', 27, '98.96.211.124', 'ceshi202411@gmail.com');
INSERT INTO `t_member_login_log` VALUES (186, '2025-05-10 22:07:37', 27, '98.96.211.124', 'ceshi202411@gmail.com');
INSERT INTO `t_member_login_log` VALUES (187, '2025-05-11 16:44:24', 17, '47.242.42.70', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (188, '2025-05-11 17:59:13', 17, '103.40.79.10', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (189, '2025-05-12 08:36:09', 20, '43.228.226.5', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (190, '2025-05-12 08:38:16', 20, '43.228.226.5', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (191, '2025-05-12 10:23:21', 17, '101.44.80.11', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (192, '2025-05-14 02:09:29', 17, '188.253.120.198', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (193, '2025-05-14 02:16:23', 17, '103.129.54.26', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (194, '2025-05-14 04:25:20', 17, '160.30.128.162', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (195, '2025-05-14 04:33:22', 17, '103.147.45.174', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (196, '2025-05-14 14:20:12', 20, '101.44.81.202', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (197, '2025-05-14 15:52:16', 24, '183.241.164.164', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (198, '2025-05-14 16:00:11', 24, '183.241.164.164', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (199, '2025-05-15 03:00:22', 17, '36.37.194.188', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (200, '2025-05-15 03:07:10', 17, '165.154.21.191', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (201, '2025-05-15 03:19:55', 17, '45.201.141.193', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (202, '2025-05-15 07:05:29', 17, '139.135.127.95', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (203, '2025-05-15 14:48:38', 17, '47.242.42.70', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (204, '2025-05-15 14:58:34', 17, '36.37.205.88', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (205, '2025-05-16 02:27:26', 26, '120.239.20.236', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (206, '2025-05-16 18:02:14', 17, '124.120.193.235', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (207, '2025-05-16 18:03:35', 17, '103.40.79.39', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (208, '2025-05-16 18:04:29', 17, '103.40.79.36', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (209, '2025-05-16 18:27:33', 28, '61.242.135.147', '15827462216@163.com');
INSERT INTO `t_member_login_log` VALUES (210, '2025-05-16 18:30:13', 28, '38.54.106.62', '15827462216@163.com');
INSERT INTO `t_member_login_log` VALUES (211, '2025-05-16 18:30:15', 28, '38.54.106.62', '15827462216@163.com');
INSERT INTO `t_member_login_log` VALUES (212, '2025-05-16 19:01:53', 29, '103.232.212.91', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (213, '2025-05-16 19:01:53', 29, '103.232.212.91', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (214, '2025-05-16 19:18:17', 29, '103.232.212.91', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (215, '2025-05-17 18:11:09', 24, '183.241.164.164', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (216, '2025-05-17 18:12:55', 24, '183.241.164.164', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (217, '2025-05-17 18:26:13', 24, '183.241.164.164', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (218, '2025-05-17 22:51:36', 20, '91.103.122.114', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (219, '2025-05-18 00:06:08', 20, '154.84.135.34', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (220, '2025-05-18 17:42:10', 17, '205.198.121.154', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (221, '2025-05-19 12:51:28', 29, '113.143.208.48', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (222, '2025-05-22 14:41:41', 30, '114.246.238.15', 'cristy@csgroupltd.com');
INSERT INTO `t_member_login_log` VALUES (223, '2025-05-22 14:51:20', 30, '114.246.238.15', 'cristy@csgroupltd.com');
INSERT INTO `t_member_login_log` VALUES (224, '2025-05-22 14:51:21', 30, '114.246.238.15', 'cristy@csgroupltd.com');
INSERT INTO `t_member_login_log` VALUES (225, '2025-05-22 15:06:07', 31, '36.112.207.155', '48046993@qq.com');
INSERT INTO `t_member_login_log` VALUES (226, '2025-05-22 18:45:48', 32, '94.130.27.233', 'k7sbc@dcpa.net');
INSERT INTO `t_member_login_log` VALUES (227, '2025-05-22 19:06:15', 17, '157.254.20.103', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (228, '2025-05-22 20:37:20', 17, '39.109.104.164', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (229, '2025-05-23 11:45:27', 29, '104.251.123.179', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (230, '2025-05-23 11:47:28', 29, '112.123.19.109', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (231, '2025-05-24 16:25:17', 33, '103.129.54.69', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (232, '2025-05-24 16:43:01', 33, '103.129.54.67', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (233, '2025-05-24 16:43:03', 33, '120.89.46.57', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (234, '2025-05-24 16:44:13', 33, '154.84.135.197', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (235, '2025-05-24 17:13:53', 33, '39.144.143.197', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (236, '2025-05-25 17:30:56', 17, '89.213.179.139', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (237, '2025-05-26 15:47:47', 29, '120.220.4.71', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (238, '2025-05-27 16:14:07', 29, '104.251.123.179', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (239, '2025-05-27 17:47:43', 29, '104.251.123.179', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (240, '2025-05-28 01:57:16', 33, '101.36.109.199', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (241, '2025-05-28 01:58:53', 33, '129.224.202.139', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (242, '2025-05-28 02:14:24', 33, '129.224.202.139', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (243, '2025-05-28 08:45:12', 29, '103.232.212.83', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (244, '2025-05-29 14:47:01', 26, '222.129.134.75', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (245, '2025-05-29 15:10:24', 26, '27.40.76.44', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (246, '2025-05-29 23:49:08', 29, '123.139.60.103', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (247, '2025-05-31 17:08:18', 29, '103.170.26.21', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (248, '2025-05-31 17:08:20', 29, '103.170.26.21', 'xinxinx560@gmail.com');
INSERT INTO `t_member_login_log` VALUES (249, '2025-06-02 22:38:36', 34, '38.207.136.185', 'vobeji1807@eduhed.com');
INSERT INTO `t_member_login_log` VALUES (250, '2025-06-05 00:31:02', 24, '223.104.40.1', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (251, '2025-06-05 00:36:08', 26, '221.216.117.13', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (252, '2025-06-05 00:48:19', 26, '120.239.20.229', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (253, '2025-06-05 00:48:21', 26, '120.239.20.229', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (254, '2025-06-05 00:48:25', 26, '120.239.20.229', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (255, '2025-06-07 01:12:16', 17, '103.129.76.12', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (256, '2025-06-07 01:12:41', 17, '129.224.203.222', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (257, '2025-06-08 20:44:48', 33, '52.78.3.167', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (258, '2025-06-09 09:23:27', 20, '106.61.66.118', '290350201@qq.com');
INSERT INTO `t_member_login_log` VALUES (259, '2025-06-09 19:15:44', 33, '154.84.135.198', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (260, '2025-06-09 21:31:18', 35, '114.246.34.198', 'liyou0218@126.com');
INSERT INTO `t_member_login_log` VALUES (261, '2025-06-12 00:44:26', 17, '154.222.6.177', '472504519@qq.com');
INSERT INTO `t_member_login_log` VALUES (262, '2025-06-14 23:40:43', 24, '223.104.43.0', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (263, '2025-06-14 23:48:08', 24, '223.104.43.0', 'assos@126.com');
INSERT INTO `t_member_login_log` VALUES (264, '2025-06-15 00:14:25', 26, '14.116.141.140', 'abcd3@tecnnolu.com');
INSERT INTO `t_member_login_log` VALUES (265, '2025-06-15 09:16:29', 33, '45.149.92.65', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (266, '2025-06-17 17:56:26', 33, '103.97.2.81', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (267, '2025-06-17 20:04:39', 33, '102.212.4.25', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (268, '2025-06-18 20:37:25', 33, '154.193.35.34', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (269, '2025-06-18 20:39:37', 33, '103.129.54.186', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (270, '2025-06-18 21:43:22', 33, '112.45.75.20', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (271, '2025-06-19 11:34:54', 33, '43.230.11.116', 'abc202201tatq@gmail.com');
INSERT INTO `t_member_login_log` VALUES (272, '2025-06-24 04:35:31', 36, '38.150.67.234', '15777907757@163.com');
INSERT INTO `t_member_login_log` VALUES (273, '2025-06-25 16:32:41', 37, '222.67.40.223', 'havenredcross@gmail.com');
INSERT INTO `t_member_login_log` VALUES (274, '2025-06-25 21:47:48', 38, '221.215.196.255', '87041999@qq.com');
INSERT INTO `t_member_login_log` VALUES (275, '2025-06-25 23:20:57', 37, '212.50.251.201', 'havenredcross@gmail.com');
INSERT INTO `t_member_login_log` VALUES (276, '2025-06-26 01:04:30', 37, '202.43.234.74', 'havenredcross@gmail.com');
INSERT INTO `t_member_login_log` VALUES (277, '2025-06-29 03:13:45', 33, '35.185.189.85', 'abc202201tatq@gmail.com');

-- ----------------------------
-- Table structure for t_order
-- ----------------------------
DROP TABLE IF EXISTS `t_order`;
CREATE TABLE `t_order`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `close_fee` decimal(18, 2) NULL DEFAULT NULL COMMENT '开仓手续费',
  `symbol_id` bigint(20) NULL DEFAULT NULL,
  `create_time` bigint(20) NULL DEFAULT NULL,
  `current_price` decimal(18, 6) NULL DEFAULT NULL COMMENT '当前价',
  `direction` int(11) NULL DEFAULT 1 COMMENT '方向',
  `entrust_price` decimal(19, 2) NULL DEFAULT NULL,
  `entrust_type` int(11) NULL DEFAULT 0 COMMENT '委托订单类型',
  `is_blast` int(11) NULL DEFAULT 0 COMMENT '是否是计划委托的委托单',
  `is_from_spot` int(11) NULL DEFAULT 0 COMMENT '是否是计划委托的委托单',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `open_fee` decimal(18, 2) NULL DEFAULT NULL COMMENT '开仓手续费',
  `patterns` int(11) NULL DEFAULT 1 COMMENT '仓位模式',
  `principal_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '本金数量',
  `principal_unit` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `profit_and_loss` decimal(18, 2) NULL DEFAULT NULL COMMENT '盈亏',
  `share_number` decimal(18, 8) NULL DEFAULT NULL COMMENT '合约面值',
  `status` int(11) NULL DEFAULT NULL,
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `traded_price` decimal(19, 2) NULL DEFAULT NULL,
  `traded_volume` decimal(18, 6) NULL DEFAULT NULL COMMENT '委托数量',
  `trigger_price` decimal(19, 2) NULL DEFAULT NULL,
  `triggering_time` bigint(20) NULL DEFAULT NULL,
  `type` int(11) NULL DEFAULT NULL,
  `volume` decimal(18, 8) NULL DEFAULT NULL COMMENT '委托数量',
  `is_agree` int(11) NULL DEFAULT 0 COMMENT '是否同意协议',
  `is_reward` int(11) NULL DEFAULT 0 COMMENT '是否已返佣',
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `leverage` int(5) NULL DEFAULT 1 COMMENT '杠杆倍数  ',
  `category` int(5) NULL DEFAULT 0 COMMENT '0:虚拟币 1：股票 2：外汇 3：其他待定',
  `target_profit_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '止盈价',
  `stop_loss_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '止损价',
  `open_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '开仓价',
  `close_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '平仓价',
  `overnight_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '过夜费',
  `close_status` int(1) NULL DEFAULT 0 COMMENT '1：已经平仓   0：没有平仓',
  `orignal_symbol` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '原始平台币',
  `login` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账户',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_order
-- ----------------------------

-- ----------------------------
-- Table structure for t_position
-- ----------------------------
DROP TABLE IF EXISTS `t_position`;
CREATE TABLE `t_position`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `close_fee` decimal(18, 2) NULL DEFAULT NULL COMMENT '开仓手续费',
  `symbol_id` bigint(20) NULL DEFAULT NULL,
  `create_time` bigint(20) NULL DEFAULT NULL,
  `current_price` decimal(18, 6) NULL DEFAULT NULL COMMENT '当前价',
  `direction` int(11) NULL DEFAULT 1 COMMENT '方向',
  `entrust_price` decimal(19, 2) NULL DEFAULT NULL,
  `entrust_type` int(11) NULL DEFAULT 0 COMMENT '委托订单类型',
  `is_blast` int(11) NULL DEFAULT 0 COMMENT '是否是计划委托的委托单',
  `is_from_spot` int(11) NULL DEFAULT 0 COMMENT '是否是计划委托的委托单',
  `member_id` bigint(20) NULL DEFAULT NULL,
  `open_fee` decimal(18, 2) NULL DEFAULT NULL COMMENT '开仓手续费',
  `patterns` int(11) NULL DEFAULT 1 COMMENT '仓位模式',
  `principal_amount` decimal(18, 8) NULL DEFAULT NULL COMMENT '本金数量',
  `principal_unit` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `profit_and_loss` decimal(18, 2) NULL DEFAULT NULL COMMENT '盈亏',
  `share_number` decimal(18, 8) NULL DEFAULT NULL COMMENT '合约面值',
  `status` int(11) NULL DEFAULT NULL,
  `symbol` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `traded_price` decimal(19, 2) NULL DEFAULT NULL,
  `traded_volume` decimal(18, 6) NULL DEFAULT NULL COMMENT '委托数量',
  `trigger_price` decimal(19, 2) NULL DEFAULT NULL,
  `triggering_time` bigint(20) NULL DEFAULT NULL,
  `type` int(11) NULL DEFAULT NULL,
  `volume` decimal(18, 8) NULL DEFAULT NULL COMMENT '委托数量',
  `is_agree` int(11) NULL DEFAULT 0 COMMENT '是否同意协议',
  `is_reward` int(11) NULL DEFAULT 0 COMMENT '是否已返佣',
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `leverage` int(5) NULL DEFAULT 1 COMMENT '杠杆倍数  ',
  `category` int(5) NULL DEFAULT 0 COMMENT '0:虚拟币 1：股票 2：外汇 3：其他待定',
  `target_profit_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '止盈价',
  `stop_loss_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '止损价',
  `open_price` decimal(10, 5) NULL DEFAULT NULL COMMENT '开仓价',
  `close_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '平仓价',
  `overnight_money` decimal(10, 2) NULL DEFAULT NULL COMMENT '过夜费',
  `close_status` int(1) NULL DEFAULT 0 COMMENT '1：已经平仓   0：没有平仓',
  `orignal_symbol` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '原始平台币',
  `login` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '账户',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `update_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `digits` int(4) NULL DEFAULT 5,
  `trader_order_type` int(255) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of t_position
-- ----------------------------
INSERT INTO `t_position` VALUES (1, NULL, NULL, NULL, 3415.480000, 1, NULL, 0, 0, 0, 17, 68.31, 1, 3415.48000000, NULL, NULL, NULL, 1, 'GOLD', NULL, NULL, NULL, NULL, NULL, 1.00000000, 0, 0, '2025-05-15 03:24:00', 100, 0, 0.00, 0.00, 3415.48000, 3415.48, NULL, 0, NULL, '472504519@qq.com', 'Open New Trade', '2025-05-15 03:24:00', 5, 0);

-- ----------------------------
-- Table structure for user_log
-- ----------------------------
DROP TABLE IF EXISTS `user_log`;
CREATE TABLE `user_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `u` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `ip` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_date` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `uid` int(11) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user_log
-- ----------------------------

-- ----------------------------
-- Table structure for wallet_address
-- ----------------------------
DROP TABLE IF EXISTS `wallet_address`;
CREATE TABLE `wallet_address`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `coin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `uid` int(11) NULL DEFAULT NULL,
  `upload_pic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `updated_at` datetime(0) NULL DEFAULT NULL,
  `created_at` datetime(0) NULL DEFAULT NULL,
  `lianType` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `notes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `lian_type` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wallet_address
-- ----------------------------
INSERT INTO `wallet_address` VALUES (1, 'USDT(TRC20)', '0x111111', '2025-04-23 22:49:22', 17, 'https://ucoin.pro//upload/2025-04-23/1745419756921.png', NULL, '2025-04-23 22:49:22', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for wallet_log
-- ----------------------------
DROP TABLE IF EXISTS `wallet_log`;
CREATE TABLE `wallet_log`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NULL DEFAULT 0,
  `order_id` int(11) NULL DEFAULT 0,
  `before_balance` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `change_val` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `after_balance` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `memo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `create_time` datetime(0) NULL DEFAULT '0000-00-00 00:00:00',
  `en_memo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `order_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `account` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '账号  可能是email  登录钱包地址',
  `business_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '业务类型',
  `coin` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'USD',
  `catid` int(11) NULL DEFAULT NULL COMMENT '1:资金  2：现货  3：合约  4：秒合约 5：理财',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE,
  INDEX `account_log_id`(`order_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 49 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of wallet_log
-- ----------------------------
INSERT INTO `wallet_log` VALUES (1, 7, 0, '0E-16', '100000.00000', '100000.0000000000000000', '充币', '2025-04-20 09:26:13', 'Deposit coins', 'R174511237298923', NULL, 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (2, 19, 0, '0E-16', '1000.00000', '1000.0000000000000000', '充币', '2025-04-25 23:59:29', 'Deposit coins', 'R174559676854135', NULL, 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (3, 19, 0, '0E-16', '200000.00000', '200000.0000000000000000', '充币', '2025-04-26 00:00:04', 'Deposit coins', 'R174559680425559', NULL, 'deposit', 'RUSK', NULL);
INSERT INTO `wallet_log` VALUES (4, 19, 0, '1000.0000000000000000', '-1000', NULL, '0E-16', '2025-04-26 00:00:49', 'Conversion of capital assets to spot assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (5, 19, 0, '0.000000', '1000', '1000.000000', '资金资产转现货资产', '2025-04-26 00:00:49', 'Conversion of capital assets to spot assets', NULL, NULL, NULL, 'USD', 2);
INSERT INTO `wallet_log` VALUES (6, 15, 0, '0E-16', '1000.00000', '1000.0000000000000000', '充币', '2025-04-26 00:01:04', 'Deposit coins', 'R174559686398616', NULL, 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (7, 15, 0, '1000.0000000000000000', '-1000', NULL, '0E-16', '2025-04-26 15:00:33', 'Conversion of capital assets to spot assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (8, 15, 0, '0.000000', '1000', '1000.000000', '资金资产转现货资产', '2025-04-26 15:00:34', 'Conversion of capital assets to spot assets', NULL, NULL, NULL, 'USD', 2);
INSERT INTO `wallet_log` VALUES (9, 17, 0, '0E-16', '2.00000', '2.0000000000000000', '充币', '2025-05-03 19:01:24', 'Deposit coins', 'R174627008398324', NULL, 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (10, 17, 0, '2.0000000000000000', '10000.00000', '10002.0000000000000000', '充币', '2025-05-09 00:28:25', 'Deposit coins', 'R174672170503030', NULL, 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (11, 17, 0, '10002.0000000000000000', '-2000', NULL, '8002.0000000000000000', '2025-05-09 00:28:54', 'Transfer of capital assets to contract assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (12, 17, 0, '0E-8', '2000', '2000.00000000', '资金资产转合约资产', '2025-05-09 00:28:54', 'Transfer of capital assets to contract assets', NULL, NULL, NULL, 'USD', 3);
INSERT INTO `wallet_log` VALUES (13, 17, 0, '8002.0000000000000000', '-1000', NULL, '7002.0000000000000000', '2025-05-09 00:29:28', 'Conversion of capital assets to spot assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (14, 17, 0, '0.000000', '1000', '1000.000000', '资金资产转现货资产', '2025-05-09 00:29:28', 'Conversion of capital assets to spot assets', NULL, NULL, NULL, 'USD', 2);
INSERT INTO `wallet_log` VALUES (15, 17, 0, '7002.0000000000000000', '-1000', NULL, '6002.0000000000000000', '2025-05-09 00:30:01', 'Transfer of capital assets to contract assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (16, 17, 0, '0.00', '1000', '1000.00', '资金资产转秒合约资产', '2025-05-09 00:30:01', 'Conversion of capital assets into option assets', NULL, NULL, NULL, 'USD', 4);
INSERT INTO `wallet_log` VALUES (17, 17, 0, '6002.0000000000000000', '-2000', NULL, '4002.0000000000000000', '2025-05-09 00:30:27', 'Transfer of capital assets to contract assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (18, 17, 0, '0.00', '2000', '2000.00', '资金资产转秒合约资产', '2025-05-09 00:30:27', 'Conversion of capital assets into option assets', NULL, NULL, NULL, 'USD', 5);
INSERT INTO `wallet_log` VALUES (19, 17, 0, NULL, '0.4000', NULL, '', '2025-05-15 03:22:35', '', NULL, NULL, 'SWAP_OPEN_FEE', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (20, 17, 0, '4002.0000000000000000', '-4000', NULL, '2.0000000000000000', '2025-05-15 03:23:31', 'Transfer of capital assets to contract assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (21, 17, 0, '1979.60000000', '4000', '5979.60000000', '资金资产转合约资产', '2025-05-15 03:23:31', 'Transfer of capital assets to contract assets', NULL, NULL, NULL, 'USD', 3);
INSERT INTO `wallet_log` VALUES (22, 17, 0, '2.0000000000000000', '5000', '5002.0000000000000000', '后台充币', '2025-05-15 05:06:02', 'Deposit coins', NULL, '472504519@qq.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (23, 17, 0, '0', '5000', '5000', '', '2025-05-15 05:06:38', '', NULL, '472504519@qq.com', 'admin deposit', 'USD', NULL);
INSERT INTO `wallet_log` VALUES (24, 17, 0, '0', '20000', '20000', '', '2025-05-15 05:07:30', '', NULL, '472504519@qq.com', 'admin deposit', 'USD', NULL);
INSERT INTO `wallet_log` VALUES (25, 17, 0, '30002.0000000000000000', '1', '30003.0000000000000000', '后台充币', '2025-05-15 05:08:09', 'Deposit coins', NULL, '472504519@qq.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (26, 17, 0, '30003.0000000000000000', '3', '30006.0000000000000000', '后台充币', '2025-05-15 05:12:46', 'Deposit coins', NULL, '472504519@qq.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (27, 17, 0, '30006.0000000000000000', '23', '30029.0000000000000000', '后台充币', '2025-05-15 05:31:01', 'Deposit coins', NULL, '472504519@qq.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (28, 27, 0, '0E-16', '1', '1.0000000000000000', '后台充币', '2025-05-15 05:31:31', 'Deposit coins', NULL, 'ceshi202411@gmail.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (29, 17, 0, '0', '1', '1', '', '2025-05-15 05:34:05', '', NULL, '472504519@qq.com', 'admin deposit', 'USD', NULL);
INSERT INTO `wallet_log` VALUES (30, 17, 0, '0', '1', '1', '', '2025-05-15 05:34:39', '', NULL, '472504519@qq.com', 'admin deposit', 'USD', NULL);
INSERT INTO `wallet_log` VALUES (31, 17, 0, '30031.0000000000000000', '1', '30032.0000000000000000', '后台充币', '2025-05-15 05:35:06', 'Deposit coins', NULL, '472504519@qq.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (32, 17, 0, '30032.0000000000000000', '4', '30036.0000000000000000', '后台充币', '2025-05-15 05:46:40', 'Deposit coins', NULL, '472504519@qq.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (33, 17, 0, '30036.0000000000000000', '1', '30037.0000000000000000', '后台充币', '2025-05-15 05:49:46', 'Deposit coins', NULL, '472504519@qq.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (34, 17, 0, '30037.0000000000000000', '1', '30038.0000000000000000', '后台充币', '2025-05-15 05:49:56', 'Deposit coins', NULL, '472504519@qq.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (35, 17, 0, '30038.0000000000000000', '3', '30041.0000000000000000', '后台充币', '2025-05-15 05:57:43', 'Deposit coins', NULL, '472504519@qq.com', 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (36, 24, 0, '0E-16', '10000.00000', '10000.0000000000000000', '充币', '2025-05-21 13:06:46', 'Deposit coins', 'R174780400592346', NULL, 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (37, 24, 0, '10000.0000000000000000', '5500000.00000', '5510000.0000000000000000', '充币', '2025-05-21 13:10:16', 'Deposit coins', 'R174780421578775', NULL, 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (38, 24, 0, '0E-16', '1000000.00000', '1000000.0000000000000000', '充币', '2025-05-21 13:13:05', 'Deposit coins', 'R174780438459827', NULL, 'deposit', 'ETH', NULL);
INSERT INTO `wallet_log` VALUES (39, 33, 0, '0E-16', '2000.00000', '2000.0000000000000000', '充币', '2025-05-24 16:27:05', 'Deposit coins', 'R174807522522972', NULL, 'deposit', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (40, 33, 0, '2000.0000000000000000', '-500', NULL, '1500.0000000000000000', '2025-05-24 16:27:38', 'Transfer of capital assets to contract assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (41, 33, 0, '0E-8', '500', '500.00000000', '资金资产转合约资产', '2025-05-24 16:27:38', 'Transfer of capital assets to contract assets', NULL, NULL, NULL, 'USD', 3);
INSERT INTO `wallet_log` VALUES (42, 33, 0, '1500.0000000000000000', '-600', NULL, '900.0000000000000000', '2025-05-24 16:27:58', 'Transfer of capital assets to contract assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (43, 33, 0, '0.00', '600', '600.00', '资金资产转秒合约资产', '2025-05-24 16:27:58', 'Conversion of capital assets into option assets', NULL, NULL, NULL, 'USD', 4);
INSERT INTO `wallet_log` VALUES (44, 24, 0, '5510000.0000000000000000', '-300000', NULL, '5210000.0000000000000000', '2025-06-05 01:49:59', 'Conversion of capital assets to spot assets', NULL, NULL, NULL, 'USD', 1);
INSERT INTO `wallet_log` VALUES (45, 24, 0, '0.000000', '300000', '300000.000000', '资金资产转现货资产', '2025-06-05 01:49:59', 'Conversion of capital assets to spot assets', NULL, NULL, NULL, 'USD', 2);
INSERT INTO `wallet_log` VALUES (46, 33, 0, NULL, '0.0026', NULL, '', '2025-06-18 20:42:44', '', NULL, NULL, 'SWAP_OPEN_FEE', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (47, 33, 0, NULL, '0E-16', NULL, '', '2025-06-18 20:43:00', '', NULL, NULL, 'CONTRACT_LOSS', 'USDT', NULL);
INSERT INTO `wallet_log` VALUES (48, 33, 0, NULL, '-0.0033091539000000', NULL, '', '2025-06-18 20:43:15', '', NULL, NULL, 'CONTRACT_LOSS', 'USDT', NULL);

-- ----------------------------
-- Table structure for withdraw_legal
-- ----------------------------
DROP TABLE IF EXISTS `withdraw_legal`;
CREATE TABLE `withdraw_legal`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `legal` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `minamount` decimal(10, 2) NULL DEFAULT NULL,
  `maxamount` decimal(10, 2) NULL DEFAULT NULL,
  `ratio` decimal(10, 4) NULL DEFAULT NULL,
  `usdratio` decimal(14, 6) NULL DEFAULT NULL,
  `status` smallint(1) NULL DEFAULT 1,
  `createdate` timestamp(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `updatedate` datetime(0) NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of withdraw_legal
-- ----------------------------

-- ----------------------------
-- Table structure for withdraw_record
-- ----------------------------
DROP TABLE IF EXISTS `withdraw_record`;
CREATE TABLE `withdraw_record`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `arrived_amount` decimal(20, 10) NULL DEFAULT NULL COMMENT '预计到账数量',
  `can_auto_withdraw` int(11) NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `deal_time` datetime(0) NULL DEFAULT NULL,
  `fee` decimal(18, 10) NULL DEFAULT NULL COMMENT '手续费',
  `is_auto` int(11) NULL DEFAULT NULL,
  `member_id` bigint(50) NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `status` int(11) NULL DEFAULT 0,
  `total_amount` decimal(20, 10) NULL DEFAULT NULL COMMENT '申请总数量',
  `transaction_number` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `admin_id` bigint(20) NULL DEFAULT NULL,
  `coin_id` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0',
  `member_wallet` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `chain_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `coin_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `agent_id` int(11) NULL DEFAULT NULL,
  `order_no` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单编号',
  `audit_username` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '审核人',
  `audit_by` int(10) NULL DEFAULT NULL,
  `before_balance` decimal(30, 10) NULL DEFAULT NULL,
  `after_balance` decimal(30, 10) NULL DEFAULT NULL,
  `currency` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `account` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK2lmq6bcbk4nl3hmqcxbnx2kuc`(`admin_id`) USING BTREE,
  CONSTRAINT `withdraw_record_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `admin` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of withdraw_record
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
