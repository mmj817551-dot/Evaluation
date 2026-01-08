/*
 Navicat Premium Dump SQL

 Source Server         : app_eva_data_localhost
 Source Server Type    : MySQL
 Source Server Version : 80037 (8.0.37)
 Source Host           : localhost:3306
 Source Schema         : applicability_evaluation_data

 Target Server Type    : MySQL
 Target Server Version : 80037 (8.0.37)
 File Encoding         : 65001

 Date: 10/06/2025 22:32:39
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for available_attributes
-- ----------------------------
DROP TABLE IF EXISTS `available_attributes`;
CREATE TABLE `available_attributes`  (
  `Fuel_id` bigint NOT NULL COMMENT 'FK',
  `Section_id` bigint NOT NULL COMMENT 'FK',
  `Availability` int NOT NULL DEFAULT 1 COMMENT '可供性',
  `Available_id` bigint NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`Available_id`) USING BTREE,
  UNIQUE INDEX `可供性_un`(`Fuel_id` ASC, `Section_id` ASC) USING BTREE,
  INDEX `available_attributes_FK_1`(`Section_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '可供性表格' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of available_attributes
-- ----------------------------
INSERT INTO `available_attributes` VALUES (6, 1, 456, 1);
INSERT INTO `available_attributes` VALUES (8, 9, 998, 2);
INSERT INTO `available_attributes` VALUES (2, 2, 846, 3);
INSERT INTO `available_attributes` VALUES (3, 4, 209, 4);
INSERT INTO `available_attributes` VALUES (8, 1, 440, 5);
INSERT INTO `available_attributes` VALUES (9, 6, 531, 6);
INSERT INTO `available_attributes` VALUES (2, 10, 704, 7);
INSERT INTO `available_attributes` VALUES (9, 11, 912, 8);
INSERT INTO `available_attributes` VALUES (6, 11, 144, 9);
INSERT INTO `available_attributes` VALUES (7, 2, 814, 10);
INSERT INTO `available_attributes` VALUES (9, 7, 951, 11);

-- ----------------------------
-- Table structure for emission_level
-- ----------------------------
DROP TABLE IF EXISTS `emission_level`;
CREATE TABLE `emission_level`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `Level_id` bigint NOT NULL COMMENT 'pk',
  `level` varchar(15) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '等级',
  `request` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '要求',
  `ImplementationData` date NOT NULL COMMENT '实施日期',
  `ApplicableWaterArea_id` bigint NOT NULL COMMENT 'FK-适用水域',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `排放等级表_un`(`Level_id` ASC) USING BTREE,
  INDEX `emission_level_FK`(`ApplicableWaterArea_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '排放等级表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of emission_level
-- ----------------------------
INSERT INTO `emission_level` VALUES (1, 1, 'yrkl5lr83I', 'PgiIUZdqp6', '2015-02-23', 4);
INSERT INTO `emission_level` VALUES (2, 2, 'ZzeNYJD7xw', 'qcqVoqLNkr', '2007-08-28', 2);
INSERT INTO `emission_level` VALUES (3, 3, 'ugjcINrxAt', 'oCgNbSBiTU', '2001-05-27', 3);
INSERT INTO `emission_level` VALUES (4, 4, 'AQ7tdgezBR', 'u7VtSooixc', '2021-10-30', 3);
INSERT INTO `emission_level` VALUES (5, 5, '6gxWt1v4cM', 'fWlOJb9Loy', '2016-12-31', 8);
INSERT INTO `emission_level` VALUES (6, 6, 'g55uCL3Ze1', 'XFbLYhXoyx', '2008-08-21', 10);
INSERT INTO `emission_level` VALUES (7, 7, 'tN9YSk3aQQ', 'j0qFRwVt1i', '2001-01-20', 4);
INSERT INTO `emission_level` VALUES (8, 8, 'SUK1AgZHND', 'eTDCJ4YHR6', '2011-01-23', 11);
INSERT INTO `emission_level` VALUES (9, 9, 'Ng9jrxpClZ', 'IlWryCNn4J', '2002-02-20', 9);
INSERT INTO `emission_level` VALUES (10, 10, 'p776RNw2jP', 'HhF2EpaYQP', '2015-01-25', 3);
INSERT INTO `emission_level` VALUES (11, 11, '3mBJ4cqrxs', 'BzowdOCgZJ', '2016-07-12', 1);


-- ----------------------------
-- Table structure for engine_parameter
-- ----------------------------
DROP TABLE IF EXISTS `engine_parameter`;
CREATE TABLE `engine_parameter`  (
  `Engine_id` bigint NOT NULL AUTO_INCREMENT COMMENT 'pk',
  `Engine_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `EnginePrice` decimal(11, 2) NOT NULL COMMENT '发动机价格-单位：元',
  `RatedPower` decimal(6, 1) NOT NULL COMMENT '额定功率-单位：kW',
  `MinimumFuelConsumption` decimal(5, 1) NOT NULL COMMENT '最低油耗-单位：g/kW*h',
  `DiscountRate` decimal(6, 3) NOT NULL COMMENT '折价率-单位：元/t',
  `FuelPrice` decimal(5, 1) NOT NULL COMMENT '燃料价格-单位：次/h',
  `FailureRate` decimal(8, 5) NOT NULL COMMENT '故障率',
  `FuelFlashPoint` decimal(5, 1) NOT NULL COMMENT '燃料闪点-单位：℃',
  `length` int NOT NULL COMMENT '长度-单位：mm',
  `width` int NOT NULL COMMENT '宽度-单位：mm',
  `height` int NOT NULL COMMENT '高度-单位：mm',
  `weight` decimal(7, 1) NOT NULL COMMENT '重量-单位：kg',
  PRIMARY KEY (`Engine_id`) USING BTREE,
  UNIQUE INDEX `发动机参数_un`(`Engine_id` ASC, `Engine_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '发动机参数表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of engine_parameter
-- ----------------------------
INSERT INTO `engine_parameter` VALUES (1, 'Wendy Harris', 862.57, 610.3, 922.4, 885.986, 813.7, 374.21546, 944.4, 55, 568, 984, 208.8);
INSERT INTO `engine_parameter` VALUES (2, 'Wang Shihan', 536.89, 628.4, 382.9, 698.875, 201.6, 705.51384, 575.3, 143, 114, 870, 383.7);
INSERT INTO `engine_parameter` VALUES (3, 'Fujiwara Kaito', 435.60, 169.4, 708.6, 214.433, 55.3, 909.68840, 682.6, 700, 720, 134, 564.5);
INSERT INTO `engine_parameter` VALUES (4, 'Man Ka Fai', 442.54, 920.4, 945.2, 293.526, 193.3, 681.34811, 16.8, 170, 860, 195, 31.2);
INSERT INTO `engine_parameter` VALUES (5, 'Marjorie Ramos', 496.69, 163.1, 801.2, 161.459, 7.4, 219.61573, 135.9, 833, 852, 923, 882.5);
INSERT INTO `engine_parameter` VALUES (6, 'Nakajima Hina', 757.20, 150.3, 357.7, 11.719, 788.3, 698.77207, 214.7, 811, 807, 97, 838.0);
INSERT INTO `engine_parameter` VALUES (7, 'Yin Kar Yan', 536.69, 668.2, 637.7, 862.102, 834.7, 369.95910, 435.3, 309, 410, 110, 853.7);
INSERT INTO `engine_parameter` VALUES (8, 'Bobby Ellis', 158.66, 484.5, 482.4, 890.339, 789.6, 19.43548, 888.4, 467, 94, 270, 400.2);
INSERT INTO `engine_parameter` VALUES (9, 'Deng Anqi', 169.79, 232.1, 348.2, 466.885, 269.4, 421.87481, 533.5, 126, 693, 970, 869.2);
INSERT INTO `engine_parameter` VALUES (10, 'Arimura Mai', 143.81, 102.2, 263.3, 674.774, 683.3, 879.70966, 217.0, 284, 637, 8, 435.3);
INSERT INTO `engine_parameter` VALUES (11, 'Yan Lu', 470.97, 55.0, 626.7, 225.517, 842.7, 975.67052, 121.4, 35, 476, 33, 267.1);

-- ----------------------------
-- Table structure for engine_unit
-- ----------------------------
DROP TABLE IF EXISTS `engine_unit`;
CREATE TABLE `engine_unit`  (
  `Device_id` bigint NOT NULL AUTO_INCREMENT COMMENT 'pk',
  `Device_series` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL,
  `Device_name` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `Fuel_1` bigint NULL DEFAULT NULL COMMENT 'FK',
  `Fuel_2` bigint NULL DEFAULT NULL COMMENT 'FK',
  `Fuel_3` bigint NULL DEFAULT NULL COMMENT 'FK',
  `Fuel_4` bigint NULL DEFAULT NULL COMMENT 'FK',
  `supplier` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '供应商',
  `uses` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '用途：主机/辅机',
  `EmissionStandard` int NOT NULL COMMENT '排放标准 FK',
  `ApplicationScope` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '应用范围：远洋/近海/沿海/遮蔽/内河(多值属性)',
  `ApplicationScenario` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '应用场景：用于哪种船只(多值属性)',
  `StartingMethod` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '启动方式：气启动/电启动/电气双启动',
  `CompressionRatio` decimal(5, 2) NOT NULL COMMENT '压缩比',
  `size` date NOT NULL COMMENT '尺寸：mm',
  `weight` decimal(5, 2) NOT NULL COMMENT '重量-单位：kg',
  `MInimumFuelConsumptionRate` decimal(5, 2) NOT NULL COMMENT '最低燃油消耗率：g/(kW*h)',
  `OilConsumptionRate` decimal(6, 3) NOT NULL COMMENT '机油消耗率-单位：g/(kW*h)',
  `SingleCylinderDisplacement` decimal(5, 2) NOT NULL COMMENT '单缸排量：L',
  `NumberOfCylinders` int NOT NULL COMMENT '气缸数',
  `NumberOfValvesPerCylinder` int NULL DEFAULT NULL COMMENT '单缸气门数',
  `CoolingMethod` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '冷却方式',
  `LubricationMethod` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT ' 润滑方式',
  `ContinuousSpeed` decimal(4, 1) NULL DEFAULT NULL COMMENT '持续转速-单位：r/min',
  `ContinuousPower` decimal(4, 1) NULL DEFAULT NULL COMMENT '持续功率-单位：kW',
  `RatedPower` decimal(4, 1) NOT NULL COMMENT '额定功率-单位：kW',
  `RatedPowerLevel` varchar(5) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '额定功率等级：大/中/小',
  `Rated_rpm` decimal(5, 1) NOT NULL COMMENT '额定转速-单位：r/min',
  `OverhaulPeriod` int NOT NULL COMMENT 'h',
  PRIMARY KEY (`Device_id`) USING BTREE,
  UNIQUE INDEX `engine_unit_un`(`Device_id` ASC) USING BTREE,
  INDEX `engine_unit_FK`(`Fuel_1` ASC) USING BTREE,
  INDEX `engine_unit_FK_1`(`Fuel_2` ASC) USING BTREE,
  INDEX `engine_unit_FK_2`(`Fuel_3` ASC) USING BTREE,
  INDEX `engine_unit_FK_3`(`Fuel_4` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '发动机实体技术参数表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of engine_unit
-- ----------------------------
INSERT INTO `engine_unit` VALUES (1, 'uzmI4aymDH', 'Crystal Mitchell', 11, 11, 11, 11, 'rSqGLiCe2F', 'pqgbPHd6wc', 428, 'CizgsaHLvt', 'skj6Wzy9Mt', 'J6Y1MEOC9X', 196.56, '2006-10-16', 455.40, 199.51, 342.842, 643.01, 662, 37, 'DiVPInPvg8', 'QCk96RcbxG', 397.0, 35.2, 868.6, 'ltaJX', 37.3, 884);
INSERT INTO `engine_unit` VALUES (2, 'Ku04aOio6Y', 'Ueno Hikaru', 2, 2, 2, 2, 'POJlMy5fTy', 'EoP3xPXjIb', 168, 'kqwaD5t3tJ', 'UcgEi2HBpI', '4fy2YiC4Ur', 844.76, '2020-05-26', 469.28, 52.98, 252.053, 883.81, 641, 106, '4Lu8nV15dI', '301uJzXjjN', 363.0, 455.8, 202.8, 'J6SeF', 962.6, 295);
INSERT INTO `engine_unit` VALUES (3, 'E4IBaR8qFN', 'Qian Yunxi', 2, 2, 2, 2, 'AWA0b4kJb6', 'aauKyxeLfm', 779, '9TXuI2UDKx', 'T2iNORK9Tx', 'aRLvdj2kwC', 721.12, '2007-03-31', 528.67, 694.94, 932.129, 558.17, 330, 551, 'XQMf3gWsZ8', 'lJgVQALZd2', 739.5, 247.4, 453.4, 'llo6A', 212.8, 912);
INSERT INTO `engine_unit` VALUES (4, 'WQGBp18xRO', 'Jose Robinson', 8, 8, 8, 8, 'uho2zjYD8y', 'RGzQn2p3Rr', 764, 'bMNqrcPVwR', 'TOxo5WRccN', 'jS1umkN9ze', 158.89, '2022-03-22', 973.70, 809.57, 279.148, 942.63, 118, 168, 'HFcCZxK3Zg', 'FIfjCfYwWC', 915.1, 551.2, 981.4, 'uuBnp', 526.9, 144);
INSERT INTO `engine_unit` VALUES (5, 'CrQUoIVeYb', 'Ikeda Airi', 11, 11, 11, 11, 'teAgzxgnaG', '221ZcgDv8o', 131, 'rUQXf1Yhcq', 'EeF9nXYtQA', 'RNDC5clypv', 893.74, '2010-11-15', 862.14, 229.75, 864.054, 290.35, 270, 881, 'xvdUzlXbkX', 'zZhWlMPfy2', 25.5, 807.1, 461.9, 'HpYe0', 192.3, 784);
INSERT INTO `engine_unit` VALUES (6, 'gFUPaVxSAR', 'Sharon Rodriguez', 3, 3, 3, 3, 'sFRe0w1rFk', 'hX9eLhElVB', 579, 'gxA4MVI4me', '4iyqLH5nvY', 'EBpfMu3eCm', 536.76, '2012-09-01', 652.99, 115.48, 542.601, 461.19, 693, 537, 'O6NS1HAlZi', 'v2zlcaR3GT', 364.6, 691.0, 965.0, 'yAk0r', 854.6, 793);
INSERT INTO `engine_unit` VALUES (7, 'Ni06ncQsni', 'Sato Sara', 1, 1, 1, 1, 'QhLe7muKFC', 'kfGQSYZRG1', 892, 'TkcZQgUDtb', 'wTNbtivqZF', 'n0muiJLQ0p', 117.54, '2001-10-03', 763.96, 690.38, 778.234, 481.20, 843, 136, 'MwvksuB4Sb', 'ek5kKOgYF9', 556.3, 314.8, 581.8, '4XiyN', 215.9, 87);
INSERT INTO `engine_unit` VALUES (8, 's8Nxub6GnX', 'Zhang Anqi', 5, 5, 5, 5, 'PzqFGEihzU', 'iR9I2r3RsN', 294, 'oPZpJ3TwmB', '8Xz0B6P0Mc', 'bit3RmS1ZD', 489.07, '2004-08-07', 857.54, 489.23, 872.191, 143.39, 470, 387, 'yCbTBX7aXe', 'nMVlEUStx7', 706.0, 953.0, 162.7, 'tfqdI', 206.5, 827);
INSERT INTO `engine_unit` VALUES (9, 'ZdgAqzPrit', 'He Lu', 9, 9, 9, 9, 'nqLoeTRRAD', 'ynkP7iSglQ', 604, 'A1uEf4pscQ', 'aZsqEdGq84', '4kyIQlz4Pp', 415.52, '2008-08-26', 115.65, 12.83, 670.213, 11.44, 680, 148, 'i6M7G1EnVF', '0yVNMCPXoK', 965.7, 664.0, 801.7, 'B1ALo', 368.7, 112);
INSERT INTO `engine_unit` VALUES (10, 'v4I7MILRls', 'Miyamoto Hikari', 11, 11, 11, 11, 'NwTqZct5PY', 'xyqJ78gzG2', 455, 'lXQ23S1oh1', 'qlazivFuML', '9aBOj6pCti', 835.77, '2023-03-11', 553.86, 554.84, 106.250, 898.16, 626, 107, 'N16Lw7aPYA', 'WzeHa980b8', 114.0, 407.0, 980.9, 'PjhD8', 927.4, 479);
INSERT INTO `engine_unit` VALUES (11, 'ZP9FOSup4G', 'Inoue Sara', 1, 1, 1, 1, 'v6oujGnbaV', 'Pli4rHPpMn', 902, 'BfCFcZJkgr', 'i0iRl5tmuC', 'Rm6AceJjf6', 795.27, '2012-05-28', 821.13, 571.22, 407.193, 85.86, 124, 343, 'KAHAYr9LYg', 'D2948158iu', 581.2, 303.3, 201.7, '0yGcD', 268.2, 117);

-- ----------------------------
-- Table structure for evaluation_result
-- ----------------------------
DROP TABLE IF EXISTS `evaluation_result`;
CREATE TABLE `evaluation_result`  (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `economic_value` double NOT NULL COMMENT '经济性指标',
  `emission_value` double NOT NULL COMMENT '排放性指标',
  `safety_value` double NOT NULL COMMENT '安全性指标',
  `fuel_availability_value` double NOT NULL COMMENT '燃料可供性指标',
  `technology_maturity_value` double NOT NULL COMMENT '技术成熟度指标',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '指标计算结果表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of evaluation_result
-- ----------------------------

-- ----------------------------
-- Table structure for fuel
-- ----------------------------
DROP TABLE IF EXISTS `fuel`;
CREATE TABLE `fuel`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `fuel_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '燃料种类',
  `fuel_price` decimal(10, 2) NULL DEFAULT NULL COMMENT '燃料价格',
  `newShipRatio` double NULL DEFAULT NULL COMMENT '新造船舶占比权重',
  `annualGrowthRate` double NULL DEFAULT NULL COMMENT '年增长率权重',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '燃料表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of fuel
-- ----------------------------
INSERT INTO `fuel` VALUES (1, '柴油', 5600.00, 0.3, 0.02);
INSERT INTO `fuel` VALUES (2, 'LNG', 4200.00, 0.2, 0.05);
INSERT INTO `fuel` VALUES (3, '甲醇', 4800.00, 0.15, 0.07);
INSERT INTO `fuel` VALUES (4, '氨', 6000.00, 0.1, 0.1);
INSERT INTO `fuel` VALUES (5, '氢', 8400.00, 0.05, 0.15);
INSERT INTO `fuel` VALUES (6, '电力柴油混动', 6400.00, 0.05, 0.12);
INSERT INTO `fuel` VALUES (7, '液化天然气柴油混动', 5000.00, 0.05, 0.08);
INSERT INTO `fuel` VALUES (8, '氢燃料电池电力混动', 9600.00, 0.03, 0.2);
INSERT INTO `fuel` VALUES (9, '磷酸铁锂电池', 12000.00, 0.03, 0.18);
INSERT INTO `fuel` VALUES (10, '低硫油', 5800.00, 0.1, 0.03);
INSERT INTO `fuel` VALUES (11, '高硫油', 5200.00, 0.05, 0.01);
INSERT INTO `fuel` VALUES (12, '绿色甲醇', 6400.00, 0.05, 0.01);
INSERT INTO `fuel` VALUES (13, '灰色甲醇', 4400.00, 0.1, 0.05);
INSERT INTO `fuel` VALUES (14, '蓝氢', 7200.00, 0.05, 0.12);
INSERT INTO `fuel` VALUES (15, '生物柴油', 7600.00, 0.05, 0.08);
INSERT INTO `fuel` VALUES (16, '三元锂电池', 14000.00, 0.03, 0.15);
INSERT INTO `fuel` VALUES (17, '钛酸锂电池', 13000.00, 0.03, 0.1);
INSERT INTO `fuel` VALUES (18, 'lng和柴油', 4800.00, 0.05, 0.07);
INSERT INTO `fuel` VALUES (19, '柴油和lng和电力', 5200.00, 0.05, 0.09);
INSERT INTO `fuel` VALUES (20, '生物甲醇', 6800.00, 0.05, 0.1);
INSERT INTO `fuel` VALUES (21, '氨和柴油', 5600.00, 0.05, 0.08);
INSERT INTO `fuel` VALUES (22, '锰酸锂电池', 12500.00, 0.03, 0.08);

-- ----------------------------
-- Table structure for fuel_depot
-- ----------------------------
DROP TABLE IF EXISTS `fuel_depot`;
CREATE TABLE `fuel_depot`  (
  `SiteID` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '站点-PK',
  `SiteParameter` varchar(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '站点参数：(x,y,z,f)，x,y表示经纬度；z表示所在水域编号；f表示可加燃油的种类',
  PRIMARY KEY (`SiteID`) USING BTREE,
  UNIQUE INDEX `燃料补给站_un`(`SiteID` ASC) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '燃料补给站表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of fuel_depot
-- ----------------------------
INSERT INTO `fuel_depot` VALUES ('1', 'MPe072Y0BB');
INSERT INTO `fuel_depot` VALUES ('10', 'o55BoB0Ua1');
INSERT INTO `fuel_depot` VALUES ('11', 'ljN6aOidhB');
INSERT INTO `fuel_depot` VALUES ('2', 'uRzSygQN42');
INSERT INTO `fuel_depot` VALUES ('3', '4pp8hu4Gzs');
INSERT INTO `fuel_depot` VALUES ('4', 'gJ8x6evtnD');
INSERT INTO `fuel_depot` VALUES ('5', 'H5x8n5PudI');
INSERT INTO `fuel_depot` VALUES ('6', 'B77O5vJhVH');
INSERT INTO `fuel_depot` VALUES ('7', 'V8hxFqM82l');
INSERT INTO `fuel_depot` VALUES ('8', 'riUFRtLLne');
INSERT INTO `fuel_depot` VALUES ('9', 'Br63A8AiNi');

-- ----------------------------
-- Table structure for gearbox
-- ----------------------------
DROP TABLE IF EXISTS `gearbox`;
CREATE TABLE `gearbox`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `齿轮箱型号` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `齿轮箱价格` decimal(10, 2) NOT NULL,
  `齿轮箱传动比` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `齿轮箱扭矩容量` decimal(10, 2) NOT NULL,
  `齿轮箱材质` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `齿轮箱噪声等级` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `齿轮箱耐久性` int NOT NULL,
  `齿轮箱重量` decimal(10, 2) NOT NULL,
  `维护周期` int NOT NULL,
  `振动等级` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `工作温度范围` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `适用水域` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '齿轮箱表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gearbox
-- ----------------------------
INSERT INTO `gearbox` VALUES (1, 'GBX-001', 8045.00, '2.5:1', 5000.00, '合金钢', '低', 20000, 150.00, 3000, '中', '-10°C~50°C', '内河');
INSERT INTO `gearbox` VALUES (2, 'GBX-002', 7230.00, '3.0:1', 6000.00, '碳钢', '中', 15000, 130.00, 2500, '高', '-20°C~60°C', '沿海');
INSERT INTO `gearbox` VALUES (3, 'GBX-003', 9763.00, '1.8:1', 7000.00, '不锈钢', '低', 25000, 180.00, 3500, '低', '-15°C~55°C', '远洋');
INSERT INTO `gearbox` VALUES (4, 'GBX-004', 8500.00, '2.5:1', 6000.00, '碳钢', '低', 25000, 160.00, 3000, '中', '-10°C~50°C', '内河');
INSERT INTO `gearbox` VALUES (5, 'GBX-005', 8100.00, '2.5:1', 7000.00, '合金钢', '低', 25000, 170.00, 2000, '中', '-10°C~50°C', '内河');
INSERT INTO `gearbox` VALUES (6, 'GBX-006', 8400.00, '2.5:1', 8000.00, '不锈钢', '低', 25000, 180.00, 3500, '中', '-10°C~50°C', '内河');

-- ----------------------------
-- Table structure for gearbox_data_table
-- ----------------------------
DROP TABLE IF EXISTS `gearbox_data_table`;
CREATE TABLE `gearbox_data_table`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `model` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '齿轮箱型号',
  `price` double NULL DEFAULT NULL COMMENT '齿轮箱价格(美元)',
  `gearRatio` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '齿轮箱传动比',
  `torqueCapacity` double NULL DEFAULT NULL COMMENT '齿轮箱扭矩容量(Nm)',
  `material` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '齿轮箱材质',
  `noiseLevel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '齿轮箱噪声等级',
  `durability` double NULL DEFAULT NULL COMMENT '齿轮箱耐久性(h)',
  `weight` double NULL DEFAULT NULL COMMENT '齿轮箱重量(kg)',
  `maintenancePeriod` double NULL DEFAULT NULL COMMENT '维护周期(年)',
  `vibrationLevel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '振动等级',
  `temperatureRange` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工作温度范围',
  `applicableWaterArea` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用水域',
  `maintenancePrice` double NULL DEFAULT NULL COMMENT '维护成本(美元)',
  `applicablePowerSystem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用动力系统',
  `inputPower` double NULL DEFAULT NULL COMMENT '输入功率(kW)',
  `outPower` double NULL DEFAULT NULL COMMENT '输出功率(kW)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 53 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '齿轮箱数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gearbox_data_table
-- ----------------------------
INSERT INTO `gearbox_data_table` VALUES (1, 'Reintjes WAF 510', 12500, '5.1:1', 1200, '高强度合金钢', '中', 10000, 450, 1, 'ISO 10816-1 Class 2', '-20°C to 80°C', '内河, 沿海', 500, '低碳/零碳内燃机, 混合动力系统', 200, 39.2);
INSERT INTO `gearbox_data_table` VALUES (2, 'ZF 2050 CP', 15000, '3.8:1', 1800, '铝合金外壳,高强度合金钢齿轮', '低', 12000, 500, 1.5, 'ISO 10816-1 Class 1', '-30°C to 70°C', '沿海, 远洋', 600, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 300, 78.9);
INSERT INTO `gearbox_data_table` VALUES (3, 'Renk TWD 116', 18000, '4.5:1', 2000, '高强度合金钢', '低', 15000, 600, 2, 'ISO 10816-1 Class 1', '-25°C to 85°C', '内河, 沿海, 远洋', 700, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 400, 88.9);
INSERT INTO `gearbox_data_table` VALUES (4, 'Flender W350', 14000, '4.0:1', 1500, '高强度合金钢', '中', 11000, 480, 1.25, 'ISO 10816-1 Class 2', '-20°C to 80°C', '内河, 沿海', 550, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 250, 62.5);
INSERT INTO `gearbox_data_table` VALUES (5, 'Brevini P3000', 13500, '4.2:1', 1600, '高强度合金钢', '中', 10500, 520, 1, 'ISO 10816-1 Class 2', '-25°C to 80°C', '内河, 沿海', 520, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 350, 83.3);
INSERT INTO `gearbox_data_table` VALUES (6, 'Reintjes WAF 610', 13000, '6.1:1', 1400, '高强度合金钢', '低', 11000, 470, 1.25, 'ISO 10816-1 Class 1', '-20°C to 80°C', '内河, 沿海', 500, '低碳/零碳内燃机, 混合动力系统', 220, 36.1);
INSERT INTO `gearbox_data_table` VALUES (7, 'ZF 3000 CP', 16500, '4.0:1', 2200, '铝合金外壳,高强度合金钢齿轮', '低', 13000, 550, 1.5, 'ISO 10816-1 Class 1', '-30°C to 70°C', '沿海, 远洋', 650, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 350, 87.5);
INSERT INTO `gearbox_data_table` VALUES (8, 'Renk TWD 120', 19000, '4.5:1', 2500, '高强度合金钢', '低', 16000, 650, 2, 'ISO 10816-1 Class 1', '-25°C to 85°C', '内河, 沿海, 远洋', 750, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 500, 111.1);
INSERT INTO `gearbox_data_table` VALUES (9, 'Flender W400', 14500, '4.0:1', 1600, '高强度合金钢', '中', 12000, 500, 1.5, 'ISO 10816-1 Class 2', '-20°C to 80°C', '内河, 沿海', 550, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 270, 67.5);
INSERT INTO `gearbox_data_table` VALUES (10, 'Brevini P4000', 14000, '4.2:1', 1800, '高强度合金钢', '中', 11500, 550, 1.25, 'ISO 10816-1 Class 2', '-25°C to 80°C', '内河, 沿海', 530, '低碳/零碳内燃机,  混合动力系统, 动力电池系统', 400, 95.2);
INSERT INTO `gearbox_data_table` VALUES (11, 'Reintjes WAF 710', 13500, '7.1:1', 1500, '高强度合金钢', '低', 12000, 480, 1.25, 'ISO 10816-1 Class 1', '-20°C to 80°C', '内河, 沿海', 500, '低碳/零碳内燃机, 混合动力系统', 210, 29.6);
INSERT INTO `gearbox_data_table` VALUES (12, 'ZF 4000 CP', 17000, '4.0:1', 2400, '铝合金外壳,高强度合金钢齿轮', '低', 14000, 580, 1.5, 'ISO 10816-1 Class 1', '-30°C to 70°C', '沿海, 远洋', 650, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 400, 100);
INSERT INTO `gearbox_data_table` VALUES (13, 'Renk TWD 130', 20000, '4.5:1', 2800, '高强度合金钢', '低', 17000, 700, 2, 'ISO 10816-1 Class 1', '-25°C to 85°C', '内河, 沿海, 远洋', 800, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 600, 133.3);
INSERT INTO `gearbox_data_table` VALUES (14, 'Flender W450', 15000, '4.5:1', 1700, '高强度合金钢', '中', 13000, 520, 1.5, 'ISO 10816-1 Class 2', '-20°C to 80°C', '内河, 沿海', 550, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 300, 66.7);
INSERT INTO `gearbox_data_table` VALUES (15, 'Brevini P5000', 15500, '4.2:1', 2000, '高强度合金钢', '中', 12500, 580, 1.25, 'ISO 10816-1 Class 2', '-25°C to 80°C', '内河, 沿海', 540, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 450, 107.1);
INSERT INTO `gearbox_data_table` VALUES (16, 'Reintjes WAF 810', 14000, '8.1:1', 1600, '高强度合金钢', '低', 12500, 510, 1.25, 'ISO 10816-1 Class 1', '-20°C to 80°C', '内河, 沿海', 520, '低碳/零碳内燃机, 混合动力系统', 240, 29.6);
INSERT INTO `gearbox_data_table` VALUES (17, 'ZF 5000 CP', 18000, '4.0:1', 2600, '铝合金外壳,高强度合金钢齿轮', '低', 15000, 600, 1.5, 'ISO 10816-1 Class 1', '-30°C to 70°C', '沿海, 远洋', 700, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 450, 112.5);
INSERT INTO `gearbox_data_table` VALUES (18, 'Reintjes WAF 910', 14500, '9.1:1', 1700, '高强度合金钢', '低', 14000, 520, 1.25, 'ISO 10816-1 Class 1', '-20°C to 80°C', '内河, 沿海', 500, '低碳/零碳内燃机, 混合动力系统', 260, 28.6);
INSERT INTO `gearbox_data_table` VALUES (19, 'ZF 6000 CP', 19000, '4.0:1', 2800, '铝合金外壳,高强度合金钢齿轮', '低', 16000, 620, 1.5, 'ISO 10816-1 Class 1', '-30°C to 70°C', '沿海, 远洋', 750, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 500, 125);
INSERT INTO `gearbox_data_table` VALUES (20, 'Renk TWD 150', 22000, '4.5:1', 3200, '高强度合金钢', '低', 19000, 800, 2, 'ISO 10816-1 Class 1', '-25°C to 85°C', '内河, 沿海, 远洋', 900, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 700, 155.6);
INSERT INTO `gearbox_data_table` VALUES (21, 'Flender W550', 16000, '5.5:1', 1900, '高强度合金钢', '中', 15000, 580, 1.5, 'ISO 10816-1 Class 2', '-20°C to 80°C', '内河, 沿海', 550, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 380, 69.1);
INSERT INTO `gearbox_data_table` VALUES (22, 'Brevini P7000', 16500, '4.2:1', 2400, '高强度合金钢', '中', 14500, 650, 1.25, 'ISO 10816-1 Class 2', '-25°C to 80°C', '内河, 沿海', 570, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 550, 130.9);
INSERT INTO `gearbox_data_table` VALUES (23, 'Reintjes WAF 1010', 15000, '10.1:1', 1800, '高强度合金钢', '低', 15000, 540, 1.25, 'ISO 10816-1 Class 1', '-20°C to 80°C', '内河, 沿海', 500, '低碳/零碳内燃机, 混合动力系统', 280, 27.7);
INSERT INTO `gearbox_data_table` VALUES (24, 'ZF 7000 CP', 20000, '4.0:1', 3000, '铝合金外壳,高强度合金钢齿轮', '低', 17000, 650, 1.5, 'ISO 10816-1 Class 1', '-30°C to 70°C', '沿海, 远洋', 800, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 550, 137.5);
INSERT INTO `gearbox_data_table` VALUES (25, 'Renk TWD 160', 23000, '4.5:1', 3400, '高强度合金钢', '低', 20000, 850, 2, 'ISO 10816-1 Class 1', '-25°C to 85°C', '内河, 沿海, 远洋', 950, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 750, 166.7);
INSERT INTO `gearbox_data_table` VALUES (26, 'Flender W600', 16500, '6.0:1', 2000, '高强度合金钢', '中', 16000, 600, 1.5, 'ISO 10816-1 Class 2', '-20°C to 80°C', '内河, 沿海', 550, '低碳/零碳内燃机,  混合动力系统, 燃料电池系统', 400, 66.7);
INSERT INTO `gearbox_data_table` VALUES (27, 'Brevini P8000', 17000, '4.2:1', 2600, '高强度合金钢', '中', 15500, 700, 1.25, 'ISO 10816-1 Class 2', '-25°C to 80°C', '内河, 沿海', 580, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 600, 142.9);
INSERT INTO `gearbox_data_table` VALUES (28, 'Reintjes WAF 1110', 15500, '11.1:1', 1900, '高强度合金钢', '低', 16000, 560, 1.25, 'ISO 10816-1 Class 1', '-20°C to 80°C', '内河, 沿海', 500, '低碳/零碳内燃机, 混合动力系统', 300, 27);
INSERT INTO `gearbox_data_table` VALUES (29, 'ZF 8000 CP', 21000, '4.0:1', 3200, '铝合金外壳,高强度合金钢齿轮', '低', 18000, 680, 1.5, 'ISO 10816-1 Class 1', '-30°C to 70°C', '沿海, 远洋', 850, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 600, 150);
INSERT INTO `gearbox_data_table` VALUES (30, 'Renk TWD 170', 24000, '4.5:1', 3600, '高强度合金钢', '低', 21000, 900, 2, 'ISO 10816-1 Class 1', '-25°C to 85°C', '内河, 沿海, 远洋', 1000, '低碳/零碳内燃机,  混合动力系统, 动力电池系统', 800, 177.8);

-- ----------------------------
-- Table structure for grank_shaft_data_table
-- ----------------------------
DROP TABLE IF EXISTS `grank_shaft_data_table`;
CREATE TABLE `grank_shaft_data_table`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `model` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '曲轴型号',
  `price` double NULL DEFAULT NULL COMMENT '轴价格(美元)',
  `length` double NULL DEFAULT NULL COMMENT '轴长度(mm)',
  `diameter` double NULL DEFAULT NULL COMMENT '轴直径(mm)',
  `material` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '轴材质',
  `maxTorque` double NULL DEFAULT NULL COMMENT '轴最大扭矩(Nm)',
  `fatigueLife` double NULL DEFAULT NULL COMMENT '轴疲劳寿命(h)',
  `weight` double NULL DEFAULT NULL COMMENT '轴重量(kg)',
  `antiCorrosion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '轴防腐处理',
  `maintenancePeriod` double NULL DEFAULT NULL COMMENT '维护周期(年)',
  `vibrationLevel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '振动等级',
  `temperatureRange` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工作温度范围',
  `applicableWaterArea` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用水域',
  `maintenancePrice` double NULL DEFAULT NULL COMMENT '维护成本(美元/年)',
  `applicableShipType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用船型',
  `mainEnginePower` double NULL DEFAULT NULL COMMENT '主机功率(kW)',
  `speed` double NULL DEFAULT NULL COMMENT '转速(rpm)',
  `manufacturer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '制造商',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '曲轴数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of grank_shaft_data_table
-- ----------------------------
INSERT INTO `grank_shaft_data_table` VALUES (1, 'MAN B&W ME-GI 7G80ME-C9.5', 500000, 12000, 500, '42CrMo4', 1200000, 30000, 20000, '镀铬', 5, 'ISO 10816-3', '-20°C to 120°C', '远洋', 5000, '液货船、干散货船', 34000, 102, 'MAN Energy Solutions');
INSERT INTO `grank_shaft_data_table` VALUES (2, 'MAN B&W ME-GI 6G60ME-C9.5', 300000, 8000, 400, '34CrNiMo6', 800000, 25000, 15000, '氮化', 4, 'ISO 10816-3', '-20°C to 120°C', '远洋', 3000, '集装箱船', 18000, 102, 'MAN Energy Solutions');
INSERT INTO `grank_shaft_data_table` VALUES (3, 'Wärtsilä 31DF', 200000, 6000, 300, '42CrMo4', 500000, 20000, 10000, '镀铬', 3, 'ISO 10816-3', '-20°C to 120°C', '内河、沿海', 2000, '客船、液货船、干散货船、集装箱船、滚装船、渔船、特种作业船', 7500, 750, 'Wärtsilä');
INSERT INTO `grank_shaft_data_table` VALUES (4, 'Wärtsilä 50DF', 350000, 8000, 400, '34CrNiMo6', 800000, 25000, 15000, '氮化', 4, 'ISO 10816-3', '-20°C to 120°C', '远洋', 3500, '液货船', 12500, 500, 'Wärtsilä');
INSERT INTO `grank_shaft_data_table` VALUES (5, 'Cat 3516E', 250000, 7000, 350, '42CrMo4', 600000, 22000, 12000, '镀铬', 3, 'ISO 10816-3', '-20°C to 120°C', '内河、沿海', 2500, '客船、液货船、干散货船、集装箱船、滚装船、渔船、特种作业船', 10000, 1800, 'Caterpillar');
INSERT INTO `grank_shaft_data_table` VALUES (6, 'Cat 3512E', 200000, 6000, 300, '34CrNiMo6', 500000, 20000, 10000, '氮化', 3, 'ISO 10816-3', '-20°C to 120°C', '内河、沿海', 2000, '渔船、特种作业船', 7500, 1800, 'Caterpillar');
INSERT INTO `grank_shaft_data_table` VALUES (7, 'X72', 450000, 10000, 450, '42CrMo4', 1000000, 30000, 18000, '镀铬', 5, 'ISO 10816-3', '-20°C to 120°C', '远洋', 4500, '液货船、干散货船', 25000, 102, 'WinGD');
INSERT INTO `grank_shaft_data_table` VALUES (8, 'X52', 300000, 8000, 400, '34CrNiMo6', 800000, 25000, 15000, '氮化', 4, 'ISO 10816-3', '-20°C to 120°C', '远洋', 3000, '集装箱船', 18000, 102, 'WinGD');
INSERT INTO `grank_shaft_data_table` VALUES (9, 'MAN B&W ME-GI 5G50ME-C9.5', 250000, 7000, 350, '42CrMo4', 600000, 22000, 12000, '镀铬', 3, 'ISO 10816-3', '-20°C to 120°C', '远洋', 2500, '液货船', 12500, 102, 'MAN Energy Solutions');

-- ----------------------------
-- Table structure for harbour
-- ----------------------------
DROP TABLE IF EXISTS `harbour`;
CREATE TABLE `harbour`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '港口id',
  `HarbourName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '港口名称',
  `HarbourCode` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '港口代码',
  `Country` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '所属国家',
  `longitude` decimal(10, 7) NOT NULL COMMENT 'longitude',
  `MagneticVariation` decimal(10, 2) NOT NULL COMMENT '磁差',
  `EntryAndExitPoint` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '出入境点',
  `PubliclyAnnounced` tinyint(1) NOT NULL DEFAULT 1 COMMENT '对外公布',
  `latitude` decimal(10, 7) NOT NULL COMMENT '纬度',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `港口表_un`(`id` ASC, `HarbourCode` ASC, `Country` ASC, `longitude` ASC, `MagneticVariation` ASC, `latitude` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '港口表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of harbour
-- ----------------------------
INSERT INTO `harbour` VALUES (1, 'Matsui Itsuki', '0smDFD4WAo', 'Russian Federation', 362.7544628, 63.71, 'LkOYyJkykJ', 0, 991.0701730);
INSERT INTO `harbour` VALUES (2, 'Sandra Marshall', 'N6FPDgyPiF', 'Eswatini', 46.1672704, 440.44, 'GSs70yBlgM', 1, 182.9085530);
INSERT INTO `harbour` VALUES (3, 'Chu Wai San', 'oABuJndflC', 'Maldives', 514.3244184, 124.77, 'EyIA1CMcEJ', 0, 572.1127236);
INSERT INTO `harbour` VALUES (4, 'Sato Rena', 'i4sZUFGCu0', 'St. Kitts and Nevis', 817.4052621, 705.76, '3dqz7yPDK4', 0, 264.5299682);
INSERT INTO `harbour` VALUES (5, 'Zeng Zitao', 'OJoCXpDKe4', 'Mauritania', 670.1287254, 938.85, 'Nk3mxEuSos', 1, 407.6101742);
INSERT INTO `harbour` VALUES (6, 'Lok Chi Yuen', 'wcKpDhWmtx', 'Venezuela (Bolivarian Republic of)', 163.3471278, 821.77, 'NwLC83dSFk', 0, 612.9551285);
INSERT INTO `harbour` VALUES (7, 'Zhou Zhiyuan', 'bE78v5Na6v', 'Benin', 607.6658008, 703.69, 'MWxVDEKDBn', 0, 384.2701927);
INSERT INTO `harbour` VALUES (8, 'Cheng Xiaoming', 'bmBnTYEddp', 'Armenia', 799.2569901, 117.33, 'E9LJ4Z5gDy', 1, 830.5631219);
INSERT INTO `harbour` VALUES (9, 'Willie Cruz', 'g6fpqJslO3', 'Romania', 380.1371426, 491.78, 'go4dzFkOX6', 1, 574.4431484);
INSERT INTO `harbour` VALUES (10, 'Zhu Xiuying', 'tUsTuuNnS2', 'Trinidad and Tobago', 901.3698275, 137.99, 'TmDYHZJN8h', 1, 358.6788097);
INSERT INTO `harbour` VALUES (11, 'Randall Patterson', 'xB3YBSYRaf', 'Brazil', 172.3627399, 722.41, 'e8dL6mWrOX', 1, 16.4383235);

-- ----------------------------
-- Table structure for hydrology
-- ----------------------------
DROP TABLE IF EXISTS `hydrology`;
CREATE TABLE `hydrology`  (
  `Hydrology_id` bigint NOT NULL AUTO_INCREMENT,
  `HydrologyName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '水域名称',
  `LocationOfMonitoringStation` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '监测站位置',
  `RecordingTime` datetime NOT NULL COMMENT '记录时间',
  `WaveHeight` decimal(10, 1) NOT NULL COMMENT '波浪高度',
  `WavePeriod` decimal(10, 1) NOT NULL COMMENT '波浪周期',
  `AnnualAverageSignificantWaveHeight` decimal(10, 1) NOT NULL COMMENT '年平均有义波高（三分之一波高）',
  `AnnualAverageSignificantWavePeriod` decimal(10, 1) NOT NULL COMMENT '年平均有义波周期',
  `AnnualMaximumSignificantWaveHeight` decimal(10, 1) NOT NULL COMMENT '年最大有义波高',
  `AnnualMaximumSignificantWavePeriod` decimal(10, 1) NOT NULL COMMENT '年最大有义波周期',
  `WaterDepth` decimal(10, 1) NOT NULL COMMENT '水深',
  `FlowVelocity` decimal(10, 1) NOT NULL COMMENT '流速V',
  `WaterSurfaceSlopeOrGradient` decimal(10, 1) NOT NULL COMMENT '比降J，又称水力坡降',
  `WaterArea_id` bigint NOT NULL,
  PRIMARY KEY (`Hydrology_id`) USING BTREE,
  UNIQUE INDEX `水文表_un`(`Hydrology_id` ASC, `HydrologyName` ASC) USING BTREE,
  INDEX `hydrology_FK`(`WaterArea_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '水文表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of hydrology
-- ----------------------------
INSERT INTO `hydrology` VALUES (1, 'Rose Freeman', 'JoPdHv2BfY', '2021-09-15 03:32:58', 130.8, 441.8, 804.3, 804.6, 364.8, 108.4, 123.6, 3.5, 87.4, 5);
INSERT INTO `hydrology` VALUES (2, 'Kong Ling Ling', 'h7fsBcT0LP', '2002-05-14 13:25:46', 772.2, 174.2, 381.8, 30.9, 386.1, 287.9, 647.2, 655.8, 745.3, 6);
INSERT INTO `hydrology` VALUES (3, 'Li Lu', 'bEV7ANPiHg', '2009-07-15 19:24:53', 790.8, 971.2, 212.0, 976.4, 169.0, 437.2, 857.3, 569.9, 405.8, 3);
INSERT INTO `hydrology` VALUES (4, 'Wada Mai', 'ZfVwUeCmdo', '2017-01-24 07:06:35', 163.4, 114.5, 696.4, 740.0, 571.8, 332.7, 534.4, 915.1, 689.2, 11);
INSERT INTO `hydrology` VALUES (5, 'Zheng Jialun', 'KIAZqm1oTf', '2017-09-30 09:13:05', 932.8, 140.4, 271.3, 238.4, 830.3, 335.8, 16.3, 904.3, 189.6, 1);
INSERT INTO `hydrology` VALUES (6, 'Karen Jordan', 'JeZNfcqPYJ', '2017-01-15 14:33:42', 229.1, 963.7, 720.9, 229.7, 232.7, 344.7, 701.0, 468.9, 80.0, 5);
INSERT INTO `hydrology` VALUES (7, 'Tin Hui Mei', 'kUN9i6RpeG', '2015-05-02 03:17:19', 513.2, 720.7, 760.4, 64.4, 547.8, 128.3, 829.9, 444.9, 295.9, 8);
INSERT INTO `hydrology` VALUES (8, 'Tang Sum Wing', 'xwbfxgYV08', '2005-03-04 08:41:33', 56.9, 425.7, 11.9, 988.2, 802.1, 361.0, 316.6, 557.9, 803.2, 3);
INSERT INTO `hydrology` VALUES (9, 'Yuen Wing Suen', 'VxCcwrYWsV', '2015-05-25 04:01:57', 816.5, 821.7, 772.0, 896.7, 185.8, 278.9, 445.1, 792.5, 178.5, 11);
INSERT INTO `hydrology` VALUES (10, 'Sano Mai', 'WUHQOtZddC', '2006-01-31 04:20:35', 582.5, 575.4, 438.6, 808.8, 585.3, 156.2, 977.2, 227.6, 539.5, 10);
INSERT INTO `hydrology` VALUES (11, 'Yam Kwok Ming', 'rkfMPVDXZ1', '2006-01-14 00:56:04', 982.4, 603.8, 594.5, 788.5, 665.0, 515.2, 881.8, 303.3, 252.6, 9);

-- ----------------------------
-- Table structure for inland_river_segment
-- ----------------------------
DROP TABLE IF EXISTS `inland_river_segment`;
CREATE TABLE `inland_river_segment`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `segmentName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '航段名',
  `segmentPorts` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '航段港口',
  `segmentLength` int NULL DEFAULT NULL COMMENT '航段长度（km）',
  `segmentComplexity` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '航段复杂度',
  `coastalEmissionLevel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '沿岸区域排放等级',
  `averageDepth` double NULL DEFAULT NULL COMMENT '平均水深（m）',
  `maxDepth` double NULL DEFAULT NULL COMMENT '最大水深（m）',
  `minDepth` double NULL DEFAULT NULL COMMENT '最小水深（m）',
  `averageWidth` double NULL DEFAULT NULL COMMENT '平均宽度（m）',
  `maxWidth` double NULL DEFAULT NULL COMMENT '最大宽度（m）',
  `minWidth` double NULL DEFAULT NULL COMMENT '最小宽度（m）',
  `applicableShipTonnage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用船型吨位（大、中、小）',
  `belongingWaterSystem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '所属水系',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 77 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '内河航段表\r\n' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of inland_river_segment
-- ----------------------------
INSERT INTO `inland_river_segment` VALUES (1, '三门峡-郑州段', '三门峡、洛阳、郑州', 250, '中', '中等', 2.3, 4, 1, 200, 350, 150, '中、小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (2, '东江', '河源、惠州、东莞', 300, '中', '中等', 6, 12, 4, 300, 500, 200, '中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (3, '中卫-银川段', '中卫、吴忠、银川', 150, '中', '中等', 2.2, 3.8, 1.2, 220, 350, 180, '中、小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (4, '乌江段', '遵义、思南、涪陵', 150, '高', '宽松', 4, 8, 2, 200, 350, 150, '中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (5, '佳木斯-哈尔滨段', '佳木斯、依兰、哈尔滨', 400, '高', '严格', 2.5, 4, 1, 300, 450, 150, '中、小', '黑龙江水系');
INSERT INTO `inland_river_segment` VALUES (6, '兰州-白银段', '兰州、皋兰、白银', 120, '中', '严格', 2.5, 4, 1.5, 200, 300, 150, '中、小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (7, '包头-呼和浩特段', '包头、土默特右旗、呼和浩特', 150, '低', '严格', 2, 3.5, 1, 180, 300, 150, '小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (8, '北京段', '北京、通州', 50, '中', '严格', 3, 6, 2, 50, 80, 30, '小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (9, '北江', '韶关、清远、佛山', 250, '中', '中等', 5, 10, 3, 250, 400, 150, '中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (10, '南平-福州段', '南平、延平、福州', 200, '中', '严格', 3, 5, 1.5, 150, 250, 100, '中、小', '闽江水系');
INSERT INTO `inland_river_segment` VALUES (11, '厦门-漳州段', '厦门、龙海、漳州', 100, '低', '中等', 3, 4.5, 1.5, 160, 240, 100, '中、小', '闽江水系');
INSERT INTO `inland_river_segment` VALUES (12, '同江-佳木斯段', '同江、富锦、佳木斯', 300, '中', '中等', 3, 4.5, 1.5, 350, 500, 200, '中、小', '黑龙江水系');
INSERT INTO `inland_river_segment` VALUES (13, '呼和浩特-三门峡段', '呼和浩特、托克托、三门峡', 400, '高', '宽松', 1.5, 2.8, 0.5, 120, 180, 80, '小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (14, '呼玛-黑河段', '呼玛、逊克、黑河', 300, '中', '中等', 2.5, 4, 1, 300, 500, 200, '中、小', '黑龙江水系');
INSERT INTO `inland_river_segment` VALUES (15, '哈尔滨-齐齐哈尔段', '哈尔滨、大庆、齐齐哈尔', 300, '中', '中等', 2, 3.5, 0.8, 250, 400, 120, '小', '黑龙江水系');
INSERT INTO `inland_river_segment` VALUES (16, '嘉陵江段', '广元、南充、合川、重庆', 200, '高', '宽松', 4, 10, 2, 200, 400, 100, '中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (17, '天津段', '天津、杨柳青', 100, '中', '严格', 4, 8, 2, 60, 100, 40, '小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (18, '宁德-福鼎段', '宁德、霞浦、福鼎', 120, '低', '中等', 3, 4.5, 1.5, 160, 240, 100, '中、小', '闽江水系');
INSERT INTO `inland_river_segment` VALUES (19, '山东段', '德州、聊城、济宁', 300, '中', '中等', 6, 12, 4, 100, 150, 60, '中、小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (20, '岷江段', '都江堰、乐山、宜宾', 250, '高', '宽松', 5, 10, 3, 250, 400, 150, '中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (21, '巴彦淖尔-包头段', '巴彦淖尔、临河、包头', 200, '中', '中等', 2.5, 4.5, 1.5, 250, 400, 200, '中、小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (22, '布拉戈维申斯克-同江段', '布拉戈维申斯克、同江', 400, '中', '中等', 3.5, 5.5, 2, 400, 600, 250, '中、小', '黑龙江水系');
INSERT INTO `inland_river_segment` VALUES (23, '柳江', '柳州、来宾、桂平', 200, '高', '宽松', 4, 8, 2, 200, 350, 150, '中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (24, '桂江', '桂林、平乐、梧州', 150, '高', '宽松', 5, 10, 3, 250, 400, 150, '中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (25, '汉江段', '汉中、襄阳、武汉', 300, '中', '中等', 6, 12, 4, 300, 500, 200, '中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (26, '江南运河段', '苏州、无锡、常州', 150, '低', '严格', 6, 12, 4, 90, 140, 60, '大、中、小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (27, '江苏段', '徐州、淮安、扬州', 400, '低', '严格', 8, 15, 5, 120, 200, 80, '大、中、小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (28, '沂河', '临沂、郯城', 150, '中', '中等', 5, 10, 3, 70, 110, 50, '中、小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (29, '沭河', '日照、莒县', 130, '中', '中等', 4, 8, 2, 60, 100, 40, '小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (30, '河北段', '沧州、衡水', 150, '低', '中等', 5, 10, 3, 80, 120, 50, '中、小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (31, '泗河', '宿迁、泗阳', 100, '中', '中等', 4, 8, 2, 60, 100, 40, '小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (32, '洞庭湖湖区', '岳阳、常德、益阳', 100, '低', '严格', 5, 10, 3, 500, 800, 300, '大、中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (33, '洪泽湖湖区', '淮安、洪泽、盱眙', 150, '低', '严格', 6, 12, 4, 90, 140, 60, '大、中、小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (34, '济南-东营段', '济南、滨州、东营', 150, '低', '中等', 1.8, 3, 0.8, 150, 250, 100, '小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (35, '浙东运河段', '杭州、绍兴、宁波', 200, '低', '严格', 8, 15, 5, 120, 200, 80, '大、中、小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (36, '浙江段', '杭州、嘉兴、湖州', 200, '低', '严格', 7, 14, 4, 100, 150, 70, '大、中、小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (37, '涡河', '亳州、蒙城、怀远', 200, '中', '中等', 5, 10, 3, 70, 110, 50, '小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (38, '淠河', '六安、霍邱', 120, '高', '宽松', 3, 6, 2, 50, 80, 30, '小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (39, '淮扬运河段', '淮安、扬州', 100, '中', '中等', 5, 10, 3, 80, 120, 50, '中、小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (40, '淮河上游', '信阳、潢川、固始', 200, '高', '宽松', 3, 6, 2, 50, 80, 30, '小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (41, '淮河下游', '滁州、扬州、淮安', 250, '低', '严格', 7, 14, 4, 100, 150, 60, '大、中、小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (42, '淮河中游', '阜阳、淮南、蚌埠', 300, '中', '中等', 5, 10, 3, 80, 120, 50, '中、小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (43, '温州-福州段', '温州、宁德、福州', 250, '中', '中等', 3, 4.5, 1.5, 170, 260, 110, '中、小', '闽江水系');
INSERT INTO `inland_river_segment` VALUES (44, '湘江段', '永州、衡阳、长沙、岳阳', 350, '中', '中等', 7, 14, 4, 400, 600, 300, '中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (45, '漠河-呼玛段', '漠河、塔河、呼玛', 400, '低', '宽松', 2, 3, 0.8, 250, 400, 150, '小', '黑龙江水系');
INSERT INTO `inland_river_segment` VALUES (46, '潭江', '开平、台山、新会', 120, '中', '中等', 5, 10, 3, 300, 500, 200, '中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (47, '珠江口', '珠海、澳门、香港', 80, '低', '严格', 12, 25, 8, 1000, 1500, 800, '大、中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (48, '珠江干流', '广州、东莞、深圳', 150, '低', '严格', 10, 20, 6, 800, 1200, 500, '大、中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (49, '白银-中卫段', '白银、靖远、中卫', 180, '低', '中等', 2, 3.5, 1, 180, 250, 120, '小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (50, '福州-厦门段', '福州、莆田、厦门', 300, '高', '严格', 2.5, 4, 1, 150, 230, 90, '中、小', '闽江水系');
INSERT INTO `inland_river_segment` VALUES (51, '福州-马尾段', '福州、马尾', 50, '低', '严格', 4, 6, 2, 200, 300, 150, '大、中、小', '闽江水系');
INSERT INTO `inland_river_segment` VALUES (52, '福鼎-温州段', '福鼎、苍南、温州', 100, '高', '宽松', 2.5, 4, 1, 140, 220, 80, '小', '闽江水系');
INSERT INTO `inland_river_segment` VALUES (53, '苏北运河段', '徐州、宿迁', 180, '中', '中等', 7, 14, 4, 100, 150, 70, '中、小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (54, '西江上游', '南宁、贵港、梧州', 400, '高', '中等', 4, 10, 2, 200, 400, 100, '中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (55, '西江下游', '佛山、江门、珠海', 200, '低', '严格', 8, 15, 5, 500, 800, 300, '大、中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (56, '西江中游', '梧州、肇庆、佛山', 300, '中', '严格', 6, 12, 4, 300, 500, 200, '大、中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (57, '贺江', '贺州、封开、梧州', 100, '中', '宽松', 4, 8, 2, 200, 350, 150, '中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (58, '赣江段', '赣州、吉安、南昌、九江', 400, '中', '中等', 6, 12, 4, 350, 550, 250, '中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (59, '郑州-济南段', '郑州、开封、济南', 300, '中', '严格', 2, 3.5, 1.2, 220, 400, 180, '中、小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (60, '鄱阳湖湖区', '九江、南昌、上饶', 120, '低', '严格', 6, 12, 4, 600, 900, 400, '大、中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (61, '银川-巴彦淖尔段', '银川、石嘴山、乌海、巴彦淖尔', 300, '高', '宽松', 1.8, 3, 0.8, 150, 200, 100, '小', '黄河水系');
INSERT INTO `inland_river_segment` VALUES (62, '长江上游', '宜宾、泸州、重庆', 450, '高', '中等', 5, 12, 3, 300, 500, 200, '中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (63, '长江下游', '九江、安庆、南京、上海', 400, '低', '严格', 10, 20, 6, 800, 1200, 500, '大、中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (64, '长江中游', '宜昌、荆州、武汉', 600, '中', '严格', 8, 15, 5, 500, 800, 300, '大、中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (65, '长江口段', '南通、上海', 80, '低', '严格', 12, 25, 8, 1000, 1500, 800, '大、中、小', '长江水系');
INSERT INTO `inland_river_segment` VALUES (66, '韩江', '梅州、潮州、汕头', 300, '中', '中等', 6, 12, 4, 350, 550, 250, '中、小', '珠江水系');
INSERT INTO `inland_river_segment` VALUES (67, '颍河', '周口、阜阳', 180, '中', '中等', 4, 8, 2, 60, 100, 40, '小', '淮河水系');
INSERT INTO `inland_river_segment` VALUES (68, '马尾-宁德段', '马尾、连江、宁德', 150, '中', '中等', 3.5, 5.5, 2, 180, 280, 120, '中、小', '闽江水系');
INSERT INTO `inland_river_segment` VALUES (69, '鲁南运河段', '济宁、枣庄', 120, '中', '中等', 6, 12, 4, 90, 140, 60, '中、小', '京杭大运河');
INSERT INTO `inland_river_segment` VALUES (70, '黑河-布拉戈维申斯克段', '黑河、布拉戈维申斯克', 80, '低', '严格', 4, 6, 2.5, 500, 800, 300, '大、中、小', '黑龙江水系');
INSERT INTO `inland_river_segment` VALUES (71, '齐齐哈尔-漠河段', '齐齐哈尔、加格达奇、漠河', 600, '高', '宽松', 1.5, 2.5, 0.5, 200, 300, 100, '小', '黑龙江水系');
INSERT INTO `inland_river_segment` VALUES (72, '大连-天津', '大连港 → 天津港', 360, '中', 'ECA 0.5%硫', 15, 25, 10, 3500, 5000, 2000, '大、中、小', '环渤海水系');
INSERT INTO `inland_river_segment` VALUES (73, '天津-青岛', '天津港 → 青岛港', 550, '低', 'ECA 0.5%硫', 18, 30, 12, 4000, 6000, 2500, '大、中、小', '环渤海水系');
INSERT INTO `inland_river_segment` VALUES (74, '秦皇岛-烟台', '秦皇岛港 → 烟台港', 480, '中', 'ECA 0.5%硫', 14, 22, 8, 3000, 4500, 1800, '中、小', '环渤海水系');
INSERT INTO `inland_river_segment` VALUES (75, '唐山-青岛', '唐山港（京唐港区）→ 青岛港', 520, '高', 'ECA 0.5%硫', 16, 28, 9, 3200, 4800, 2000, '大、中、小', '环渤海水系');
INSERT INTO `inland_river_segment` VALUES (76, '烟台-大连', '烟台港 → 大连港', 170, '中', 'ECA 0.5%硫', 20, 35, 15, 4500, 7000, 3000, '中、小', '环渤海水系');

-- ----------------------------
-- Table structure for intermediate_shaft_data_table
-- ----------------------------
DROP TABLE IF EXISTS `intermediate_shaft_data_table`;
CREATE TABLE `intermediate_shaft_data_table`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `model` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '中间轴型号',
  `diameter` double NULL DEFAULT NULL COMMENT '直径 (mm)',
  `length` double NULL DEFAULT NULL COMMENT '长度 (mm)',
  `material` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '材质',
  `maxTorque` double NULL DEFAULT NULL COMMENT '扭矩容量 (Nm)',
  `speed` double NULL DEFAULT NULL COMMENT '转速 (rpm)',
  `journalDiameter` double NULL DEFAULT NULL COMMENT '轴颈直径 (mm)',
  `flangeSpecification` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '法兰规格',
  `keySlotAndKey` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '键槽和键 (mm)',
  `surfaceRoughness` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表面粗糙度 (μm)',
  `runout` double NULL DEFAULT NULL COMMENT '跳动量 (mm)',
  `cylindricity` double NULL DEFAULT NULL COMMENT '圆柱度 (mm)',
  `roundness` double NULL DEFAULT NULL COMMENT '圆度 (mm)',
  `durability` double NULL DEFAULT NULL COMMENT '耐久性 (h)',
  `noiseLevel` double NULL DEFAULT NULL COMMENT '噪声等级 (dB)',
  `vibrationLevel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '振动等级',
  `temperatureRange` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工作温度范围',
  `maintenancePeriod` double NULL DEFAULT NULL COMMENT '维护周期 (年)',
  `applicableWaterArea` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用水域',
  `maintenancePrice` double NULL DEFAULT NULL COMMENT '维护成本 (USD/year)',
  `applicablePowerSystem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用动力系统',
  `inputPower` double NULL DEFAULT NULL COMMENT '输入功率 (kW)',
  `outputPower` double NULL DEFAULT NULL COMMENT '输出功率 (kW)',
  `transmissionRatio` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '传动比',
  `weight` double NULL DEFAULT NULL COMMENT '重量 (kg)',
  `lubricationMethod` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '润滑方式',
  `connectionMethod` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '连接方式',
  `protectiveMeasures` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '防护措施',
  `certificationAndStandards` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '认证和标准',
  `price` double NULL DEFAULT NULL COMMENT '价格 (USD)',
  `manufacturer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '制造商',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '中间轴数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of intermediate_shaft_data_table
-- ----------------------------
INSERT INTO `intermediate_shaft_data_table` VALUES (1, 'Reintjes Intermediate Shaft 510', 150, 2000, '高强度合金钢', 1200, 1500, 140, 'DIN 2211, 8个M16螺栓孔', '14 x 7', 'Ra 0.8', 0.05, 0.02, 0.02, 10000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海', 500, '低碳/零碳内燃机, 混合动力系统', 300, 200, '1.5:1', 500, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 12000, 'Reintjes');
INSERT INTO `intermediate_shaft_data_table` VALUES (2, 'ZF Intermediate Shaft 2050 CP', 160, 2200, '不锈钢', 1500, 1600, 150, 'DIN 2211, 10个M18螺栓孔', '16 x 8', 'Ra 0.8', 0.05, 0.02, 0.02, 12000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '沿海, 远洋', 600, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 350, 233, '1.5:1', 550, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 14000, 'ZF');
INSERT INTO `intermediate_shaft_data_table` VALUES (3, 'Renk Intermediate Shaft TWD 116', 170, 2400, '高强度合金钢', 1800, 1700, 160, 'DIN 2211, 12个M20螺栓孔', '18 x 10', 'Ra 0.8', 0.05, 0.02, 0.02, 14000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海, 远洋', 700, '低碳/零碳内燃机,  混合动力系统, 动力电池系统', 400, 267, '1.5:1', 600, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 16000, 'Renk');
INSERT INTO `intermediate_shaft_data_table` VALUES (4, 'Flender Intermediate Shaft W550', 180, 2600, '高强度合金钢', 2000, 1800, 170, 'DIN 2211, 14个M22螺栓孔', '20 x 12', 'Ra 0.8', 0.05, 0.02, 0.02, 16000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海', 800, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 450, 300, '1.5:1', 650, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 18000, 'Flender');
INSERT INTO `intermediate_shaft_data_table` VALUES (5, 'Brevini Intermediate Shaft P7000', 190, 2800, '高强度合金钢', 2200, 1900, 180, 'DIN 2211, 16个M24螺栓孔', '22 x 14', 'Ra 0.8', 0.05, 0.02, 0.02, 18000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海', 900, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 500, 333, '1.5:1', 700, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 20000, 'Brevini');
INSERT INTO `intermediate_shaft_data_table` VALUES (6, 'Reintjes Intermediate Shaft 610', 200, 3000, '高强度合金钢', 2400, 2000, 190, 'DIN 2211, 18个M26螺栓孔', '24 x 16', 'Ra 0.8', 0.05, 0.02, 0.02, 20000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海', 1000, '低碳/零碳内燃机, 混合动力系统', 550, 367, '1.5:1', 750, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 22000, 'Reintjes');
INSERT INTO `intermediate_shaft_data_table` VALUES (7, 'ZF Intermediate Shaft 3050 CP', 210, 3200, '不锈钢', 2600, 2100, 200, 'DIN 2211, 20个M28螺栓孔', '26 x 18', 'Ra 0.8', 0.05, 0.02, 0.02, 22000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '沿海, 远洋', 1100, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 600, 400, '1.5:1', 800, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 24000, 'ZF');
INSERT INTO `intermediate_shaft_data_table` VALUES (8, 'Renk Intermediate Shaft TWD 126', 220, 3400, '高强度合金钢', 2800, 2200, 210, 'DIN 2211, 22个M30螺栓孔', '28 x 20', 'Ra 0.8', 0.05, 0.02, 0.02, 24000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海, 远洋', 1200, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 650, 433, '1.5:1', 850, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 26000, 'Renk');
INSERT INTO `intermediate_shaft_data_table` VALUES (9, 'Flender Intermediate Shaft W600', 230, 3600, '高强度合金钢', 3000, 2300, 220, 'DIN 2211, 24个M32螺栓孔', '32 x 22', 'Ra 0.8', 0.05, 0.02, 0.02, 26000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海', 1300, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 700, 467, '1.5:1', 900, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 28000, 'Flender');
INSERT INTO `intermediate_shaft_data_table` VALUES (10, 'Brevini Intermediate Shaft P8000', 240, 3800, '高强度合金钢', 3200, 2400, 230, 'DIN 2211, 26个M36螺栓孔', '36 x 24', 'Ra 0.8', 0.05, 0.02, 0.02, 28000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海', 1400, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 750, 500, '1.5:1', 1000, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 30000, 'Brevini');
INSERT INTO `intermediate_shaft_data_table` VALUES (11, 'Reintjes Intermediate Shaft 810', 300, 5000, '高强度合金钢', 4400, 3000, 290, 'DIN 2211, 38个M46螺栓孔', '44 x 36', 'Ra 0.8', 0.05, 0.02, 0.02, 40000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海', 2000, '低碳/零碳内燃机, 混合动力系统', 1050, 700, '1.5:1', 1250, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 42000, 'Reintjes');
INSERT INTO `intermediate_shaft_data_table` VALUES (12, 'ZF Intermediate Shaft 5050 CP', 310, 5200, '不锈钢', 4600, 3100, 300, 'DIN 2211, 40个M48螺栓孔', '46 x 38', 'Ra 0.8', 0.05, 0.02, 0.02, 42000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '沿海, 远洋', 2100, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 1100, 733, '1.5:1', 1300, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 44000, 'ZF');
INSERT INTO `intermediate_shaft_data_table` VALUES (13, 'Renk Intermediate Shaft TWD 146', 320, 5400, '高强度合金钢', 4800, 3200, 310, 'DIN 2211, 42个M50螺栓孔', '48 x 40', 'Ra 0.8', 0.05, 0.02, 0.02, 44000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海, 远洋', 2200, '低碳/零碳内燃机, 混合动力系统, 动力电池系统', 1150, 767, '1.5:1', 1350, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 46000, 'Renk');
INSERT INTO `intermediate_shaft_data_table` VALUES (14, 'Flender Intermediate Shaft W850', 330, 5600, '高强度合金钢', 5000, 3300, 320, 'DIN 2211, 44个M52螺栓孔', '50 x 42', 'Ra 0.8', 0.05, 0.02, 0.02, 46000, 75, 'ISO 10816-1 Class 1', '-20°C to 80°C', 1.5, '内河, 沿海', 2300, '低碳/零碳内燃机, 混合动力系统, 燃料电池系统', 1200, 800, '1.5:1', 1400, '油浴润滑', '法兰连接', '防腐涂层', 'ABS, BV, DNV', 48000, 'Flender');

-- ----------------------------
-- Table structure for main_engine
-- ----------------------------
DROP TABLE IF EXISTS `main_engine`;
CREATE TABLE `main_engine`  (
  `Host_id` bigint NOT NULL AUTO_INCREMENT,
  `Host_type` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '主机类型',
  `producer` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '生产商',
  `MCR` decimal(15, 2) NOT NULL COMMENT '最大持续功率（MCR），又称额定功率kW',
  `UnitFuelConsumptionAt75MCR` decimal(10, 1) NOT NULL COMMENT '75%MCR下的单位燃油消耗量-单位：g/n mile',
  `NumberOfUnits` int NOT NULL COMMENT '台数',
  `FuelType` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '燃料类型',
  PRIMARY KEY (`Host_id`) USING BTREE,
  UNIQUE INDEX `主机表_un`(`Host_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '船舶主机表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of main_engine
-- ----------------------------
INSERT INTO `main_engine` VALUES (1, '内燃机', '暂无', 0.00, 0.0, 0, '氢、甲烷、天然气等');
INSERT INTO `main_engine` VALUES (2, '燃料电池', '暂无', 0.00, 0.0, 0, '氢');
INSERT INTO `main_engine` VALUES (3, '动力电池组', '暂无', 0.00, 0.0, 0, '电能');
INSERT INTO `main_engine` VALUES (4, 'auth.huru.org', 'ZhexNsa7mj', 3.59, 20.3, 459, 'EzpvGPJJvY');
INSERT INTO `main_engine` VALUES (5, 'image.sakai6.us', 'IAwsDhWf4k', 568.33, 293.0, 302, 'M8qIGri9fI');
INSERT INTO `main_engine` VALUES (6, 'video.crygriffin9.info', 'OyUTr0SQKT', 714.76, 915.9, 226, '2EPXaibkQY');
INSERT INTO `main_engine` VALUES (7, 'image.meng10.xyz', 'kt5IZ01yum', 178.24, 602.8, 545, 'He8v0pbCDp');
INSERT INTO `main_engine` VALUES (8, 'www.ishii1964.jp', 'EICTTu0bxN', 683.98, 508.6, 290, 'co0xasU97n');
INSERT INTO `main_engine` VALUES (9, 'image.jrami.co.jp', 'LEwoCdRIYU', 22.89, 64.8, 773, 'aEDwBr00Te');
INSERT INTO `main_engine` VALUES (10, 'drive.jimp73.org', 'hGR44ENaPe', 602.09, 126.0, 205, '1MnWqeHZgq');
INSERT INTO `main_engine` VALUES (11, 'auth.kem.biz', 'z5bBiuBIM9', 270.88, 29.8, 462, 'ftAmLKWGih');

-- ----------------------------
-- Table structure for main_parameters_ofship
-- ----------------------------
DROP TABLE IF EXISTS `main_parameters_ofship`;
CREATE TABLE `main_parameters_ofship`  (
  `Ship_id` bigint NOT NULL AUTO_INCREMENT COMMENT 'pk',
  `ShipType` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '船类',
  `ShipName` varchar(20) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '船名',
  `OverallLength` decimal(10, 2) NOT NULL COMMENT '总长-单位：m',
  `LengthBetweenPerpendiculars` decimal(10, 2) NOT NULL COMMENT '垂线间长-单位：m',
  `MoldedBreadth` decimal(10, 2) NOT NULL COMMENT '型宽-单位：m',
  `MoldedDepth` decimal(10, 2) NOT NULL COMMENT '型深-单位：m',
  `DesignedDraught` decimal(10, 2) NOT NULL COMMENT '设计吃水-单位：m',
  `ScantlingDraught` decimal(10, 2) NOT NULL COMMENT '结构吃水-单位：m',
  `GrossTonnage` decimal(10, 2) NOT NULL COMMENT '总吨位GT',
  `DesignDraughtCapacity` decimal(10, 2) NOT NULL COMMENT '设计吃水载重量-单位：t',
  `ScantlingDraughtCapacity` decimal(10, 2) NOT NULL COMMENT '结构吃水载重量DW-单位：t',
  `ServiceVelocity` decimal(10, 2) NOT NULL COMMENT '服务航速-单位：kn',
  `DailyFuelConsumptionUnderCSR_WorkingConditions` decimal(10, 2) NOT NULL COMMENT 'CSR工况下日燃油耗量-单位：t/d',
  `CargoTankVolume` decimal(10, 2) NOT NULL COMMENT '货舱容积-单位：m³',
  `RpmAtMcrOfMainEngine` int NOT NULL COMMENT 'r/min',
  `CSR` decimal(10, 2) NOT NULL COMMENT '主机持续服务功率-单位：kW',
  `MaximumContinuousPowerOfMainEngine` decimal(10, 2) NOT NULL COMMENT 'kW',
  `DateOfCommencement` datetime NOT NULL COMMENT '开工年月',
  `Endurance` decimal(10, 2) NOT NULL COMMENT '续航力-单位：n mlie',
  `CompletionDate` datetime NOT NULL COMMENT '完工年月',
  `ShipNumberOrDataSourceOfConstructionPlant` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '建造厂船号或资料来源',
  `PlaceOfProduction` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '产地',
  PRIMARY KEY (`Ship_id`) USING BTREE,
  UNIQUE INDEX `船舶主要参数表_un`(`Ship_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '船舶主要参数表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of main_parameters_ofship
-- ----------------------------
INSERT INTO `main_parameters_ofship` VALUES (1, 'lRHWDu1xfn', 'Kudo Sara', 431.26, 142.35, 564.31, 569.30, 821.55, 525.12, 162.60, 457.29, 484.84, 665.03, 591.87, 552.54, 222, 880.41, 850.41, '2019-10-23 09:51:14', 796.09, '2014-01-13 13:42:27', 'hOSKKBabtH', 'Apple');
INSERT INTO `main_parameters_ofship` VALUES (2, '4TKmj0Bacz', 'Nicole Vasquez', 564.35, 408.46, 289.21, 942.37, 668.73, 514.85, 395.25, 395.22, 3.53, 246.09, 105.54, 991.34, 740, 829.70, 880.63, '2001-08-10 20:45:40', 835.00, '2000-12-28 14:57:54', 'zh1h2UhRVK', 'iMango');
INSERT INTO `main_parameters_ofship` VALUES (3, 'HwuwTGS77z', 'Hazel Warren', 861.69, 607.48, 554.76, 630.89, 8.20, 125.29, 387.16, 895.17, 47.39, 516.77, 160.54, 723.87, 720, 504.89, 257.42, '2007-12-18 09:57:56', 64.83, '2003-07-25 15:17:57', 'GfvfbalAM4', 'Kiwi air');
INSERT INTO `main_parameters_ofship` VALUES (4, '1Xg6VZX2ab', 'Yung Ming', 64.47, 305.28, 6.91, 200.85, 987.48, 162.81, 536.26, 374.12, 315.20, 433.68, 78.53, 568.43, 660, 146.93, 234.76, '2021-03-07 17:57:32', 25.29, '2004-07-13 10:30:10', 'MPLaHUsnY4', 'Grawe se');
INSERT INTO `main_parameters_ofship` VALUES (5, 'zVfKpBLZpN', 'Kathy Rogers', 116.55, 533.38, 118.51, 206.36, 45.22, 23.54, 468.59, 295.11, 422.38, 655.51, 58.53, 212.27, 747, 110.42, 957.24, '2021-07-14 07:37:06', 304.86, '2002-03-10 16:10:14', 'sfMd5UjUZA', 'iwambutan');
INSERT INTO `main_parameters_ofship` VALUES (6, 'A8Jb55hS8l', 'Lei Ziyi', 501.15, 211.67, 448.24, 677.40, 401.63, 420.52, 462.78, 70.59, 279.96, 471.02, 947.85, 676.93, 819, 154.36, 140.17, '2010-11-20 14:17:09', 503.00, '2022-11-06 10:29:50', 'lm5mczD1sV', 'Rambutan');
INSERT INTO `main_parameters_ofship` VALUES (7, 'imKcYsvcng', 'Imai Kasumi', 578.06, 795.11, 140.06, 257.85, 621.98, 971.02, 951.46, 728.81, 103.64, 243.08, 23.31, 189.17, 324, 96.14, 76.07, '2008-08-18 04:57:00', 542.72, '2008-03-28 18:22:56', 'OywS7nU5Wq', 'Apple');
INSERT INTO `main_parameters_ofship` VALUES (8, 'IC1rUcA7qS', 'Kobayashi Ryota', 591.82, 271.99, 179.23, 18.33, 931.63, 606.34, 519.96, 125.64, 449.19, 694.96, 838.40, 991.67, 219, 584.57, 680.23, '2006-03-04 18:09:36', 269.90, '2004-01-14 20:28:54', 'y502a2O9So', 'iherry');
INSERT INTO `main_parameters_ofship` VALUES (9, 'yH46UjqYvY', 'Hao Jialun', 981.76, 589.53, 77.80, 557.67, 571.55, 204.57, 932.77, 452.74, 934.61, 638.78, 434.45, 241.10, 731, 850.69, 659.73, '2012-11-08 22:08:56', 176.79, '2019-03-26 09:56:37', '4M2IgGwk31', 'Raspberry');
INSERT INTO `main_parameters_ofship` VALUES (10, 'UMTOFyoeJ9', 'Tong Wing Fat', 204.87, 128.34, 645.89, 564.05, 244.94, 102.62, 782.68, 135.16, 886.47, 847.87, 754.82, 138.74, 312, 470.45, 129.35, '2008-12-01 15:18:03', 166.93, '2016-03-21 03:29:27', 'liyBflOZyG', 'Pxuots');
INSERT INTO `main_parameters_ofship` VALUES (11, 'gm0R4Hie3F', 'Tam Suk Yee', 305.72, 754.48, 936.23, 317.01, 748.15, 857.53, 475.16, 25.38, 234.18, 709.60, 154.31, 406.13, 970, 909.18, 504.62, '2010-07-24 03:05:38', 423.16, '2021-12-11 01:22:06', 'wYw49UaNTZ', 'Rambatan');

-- ----------------------------
-- Table structure for marine_auxiliary
-- ----------------------------
DROP TABLE IF EXISTS `marine_auxiliary`;
CREATE TABLE `marine_auxiliary`  (
  `Auxiliary_id` bigint NOT NULL AUTO_INCREMENT,
  `AuxiliaryType` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '辅机型号',
  `Producer` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '生产商',
  `MCR` decimal(15, 2) NOT NULL COMMENT '最大持续功率',
  `UnitFuelConsumptionAt50MCR` decimal(10, 1) NOT NULL COMMENT '50%MCR下的单位燃油消耗量',
  `NumberOfUnits` int NOT NULL COMMENT '台数',
  `Fuel_Type` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT 'Fuel_Type',
  PRIMARY KEY (`Auxiliary_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '船舶辅机表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of marine_auxiliary
-- ----------------------------
INSERT INTO `marine_auxiliary` VALUES (1, 'kq8TejE8XN', 'dwQNW0B1so', 681.05, 8.4, 4, 'JbLwy73Ox6');
INSERT INTO `marine_auxiliary` VALUES (2, 'U3Y1DoQVem', 'RuxUBkm1ZV', 121.23, 560.1, 4, 'Bc53BmJVxK');
INSERT INTO `marine_auxiliary` VALUES (3, 'TMGxTz7iWg', 'S14TaN2Lbs', 193.82, 964.0, 483, 'GUQf5j85QL');
INSERT INTO `marine_auxiliary` VALUES (4, 'ZRfnXPZnnR', 'Ajd6MTCG4x', 565.09, 624.2, 686, 'jFx6x1zYEN');
INSERT INTO `marine_auxiliary` VALUES (5, 'L9WtIcyiMU', 'FpIXsoHkJS', 46.75, 322.2, 154, 'zQJgJrfcZR');
INSERT INTO `marine_auxiliary` VALUES (6, 'mDTkAE0yIL', 'Ut8vlOaLQN', 432.56, 52.3, 25, 'O7gOhRPJXg');
INSERT INTO `marine_auxiliary` VALUES (7, '0rZUNM1hUJ', 'tSx5Ox6oxB', 608.78, 322.8, 64, '05x56z92PA');
INSERT INTO `marine_auxiliary` VALUES (8, 'CAUwsMtT4M', 'rvvazAeTVf', 72.43, 972.8, 168, 'Ce1Nc39e1R');
INSERT INTO `marine_auxiliary` VALUES (9, 'RLNLULlVRb', 'dCXQh1k66s', 611.90, 152.4, 234, 'tNgQwOR3sc');
INSERT INTO `marine_auxiliary` VALUES (10, 'siwvyOzApP', '9cxd5LAKyj', 611.74, 436.9, 380, 'bPMlnLdDEc');
INSERT INTO `marine_auxiliary` VALUES (11, 'sbSzFN8qhy', 'qpFc49qBdC', 299.46, 47.6, 794, '3xG5ScYgbI');

-- ----------------------------
-- Table structure for nautical_leg
-- ----------------------------
DROP TABLE IF EXISTS `nautical_leg`;
CREATE TABLE `nautical_leg`  (
  `Section_id` bigint NOT NULL AUTO_INCREMENT,
  `StartPosition` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '起始位置',
  `TerminationPosition` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '终止位置',
  `TrueHeading1` decimal(10, 2) NOT NULL COMMENT '真航向',
  `TrueHeading2` decimal(10, 2) NOT NULL COMMENT '真航向2',
  `MagneticHeading1` decimal(10, 2) NOT NULL COMMENT '磁航向1',
  `MagneticHeading2` decimal(10, 2) NOT NULL COMMENT '磁航向2',
  `TransitionPoint` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '转换点',
  `LEG_DIST` decimal(15, 1) NOT NULL COMMENT '航段距离',
  `ControlIntervalStandard` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '管制间隔标准',
  `PassedWaterArea` mediumtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '所经水域',
  PRIMARY KEY (`Section_id`) USING BTREE,
  UNIQUE INDEX `航段表_un`(`Section_id` ASC, `TerminationPosition` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '航段表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of nautical_leg
-- ----------------------------
INSERT INTO `nautical_leg` VALUES (1, '8eA74VhLrM', '25C7TGJgpJ', 534.93, 478.10, 990.00, 418.67, '02lazxh8c1', 944.8, 'um59KAniqo', 'I will greet this day with love in my heart. Difficult circumstances serve as a textbook of life for people. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Flexible settings enable you to set up a custom key for comparison and synchronization. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. Navicat Monitor can be installed on any local computer or virtual machine and does not require any software installation on the servers being monitored. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. You must be the change you wish to see in the world. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. Genius is an infinite capacity for taking pains. If the plan doesn’t work, change the plan, but never the goal. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. If opportunity doesn’t knock, build a door. A comfort zone is a beautiful place, but nothing ever grows there. A man is not old until regrets take the place of dreams. I may not have gone where I intended to go, but I think I have ended up where I needed to be. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way.');
INSERT INTO `nautical_leg` VALUES (2, '4hTCOiPZPO', 'XASLD8xvDE', 74.06, 438.19, 885.09, 359.87, '8HzTPNywYW', 771.9, '5afZU6773P', 'SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Typically, it is employed as an encrypted version of Telnet. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. Typically, it is employed as an encrypted version of Telnet. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. The past has no power over the present moment. How we spend our days is, of course, how we spend our lives. A query is used to extract data from the database in a readable format according to the user\'s request. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. Typically, it is employed as an encrypted version of Telnet. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. Genius is an infinite capacity for taking pains. I destroy my enemies when I make them my friends. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. If the plan doesn’t work, change the plan, but never the goal. I destroy my enemies when I make them my friends. If the plan doesn’t work, change the plan, but never the goal. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. The past has no power over the present moment. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. A comfort zone is a beautiful place, but nothing ever grows there. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. To connect to a database or schema, simply double-click it in the pane. Creativity is intelligence having fun. A query is used to extract data from the database in a readable format according to the user\'s request. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. If the plan doesn’t work, change the plan, but never the goal. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. If you wait, all that happens is you get older. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. Actually it is just in an idea when feel oneself can achieve and cannot achieve. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. What you get by achieving your goals is not as important as what you become by achieving your goals. I destroy my enemies when I make them my friends.');
INSERT INTO `nautical_leg` VALUES (3, 'eip27g0on0', 'I7MTn4fGxB', 150.82, 521.42, 615.87, 149.04, '8rDZzyc7EA', 932.9, 'MpTXHWKUL8', 'Navicat 15 has added support for the system-wide dark mode. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. Anyone who has never made a mistake has never tried anything new. All journeys have secret destinations of which the traveler is unaware. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. A query is used to extract data from the database in a readable format according to the user\'s request. Anyone who has never made a mistake has never tried anything new. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Genius is an infinite capacity for taking pains. Creativity is intelligence having fun. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. There is no way to happiness. Happiness is the way. What you get by achieving your goals is not as important as what you become by achieving your goals. If the Show objects under schema in navigation pane option is checked at the Preferences window, all database objects are also displayed in the pane. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. In the middle of winter I at last discovered that there was in me an invincible summer. I destroy my enemies when I make them my friends. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. If the Show objects under schema in navigation pane option is checked at the Preferences window, all database objects are also displayed in the pane. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. There is no way to happiness. Happiness is the way. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. Genius is an infinite capacity for taking pains. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. Typically, it is employed as an encrypted version of Telnet. Flexible settings enable you to set up a custom key for comparison and synchronization. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network.');
INSERT INTO `nautical_leg` VALUES (4, 'WROdjagwNy', 'aA54zV16Xb', 829.16, 605.71, 692.12, 256.45, 'hhwUZEFaos', 699.2, 'aVQiCwgWtw', 'I may not have gone where I intended to go, but I think I have ended up where I needed to be. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. You cannot save people, you can just love them. A man’s best friends are his ten fingers. What you get by achieving your goals is not as important as what you become by achieving your goals. Creativity is intelligence having fun. If the plan doesn’t work, change the plan, but never the goal. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. What you get by achieving your goals is not as important as what you become by achieving your goals. In the middle of winter I at last discovered that there was in me an invincible summer. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. The On Startup feature allows you to control what tabs appear when you launch Navicat. I may not have gone where I intended to go, but I think I have ended up where I needed to be. How we spend our days is, of course, how we spend our lives. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. If you wait, all that happens is you get older. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. Typically, it is employed as an encrypted version of Telnet. Navicat 15 has added support for the system-wide dark mode. Navicat 15 has added support for the system-wide dark mode. There is no way to happiness. Happiness is the way. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. Anyone who has never made a mistake has never tried anything new. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. I may not have gone where I intended to go, but I think I have ended up where I needed to be. To connect to a database or schema, simply double-click it in the pane. I may not have gone where I intended to go, but I think I have ended up where I needed to be. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. A man is not old until regrets take the place of dreams. I may not have gone where I intended to go, but I think I have ended up where I needed to be. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. If it scares you, it might be a good thing to try. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. Genius is an infinite capacity for taking pains. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Navicat Monitor can be installed on any local computer or virtual machine and does not require any software installation on the servers being monitored. To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. You cannot save people, you can just love them. It wasn’t raining when Noah built the ark. If opportunity doesn’t knock, build a door. Navicat Monitor can be installed on any local computer or virtual machine and does not require any software installation on the servers being monitored. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. All journeys have secret destinations of which the traveler is unaware. After logged in the Navicat Cloud feature, the Navigation pane will be divided into Navicat Cloud and My Connections sections. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. You must be the change you wish to see in the world. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections.');
INSERT INTO `nautical_leg` VALUES (5, 'gcedB3cS2o', 'maph5kyaNu', 484.18, 657.65, 146.81, 515.90, 'w5RPqYQbKd', 670.1, '73Jv5yWNgP', 'Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. A man’s best friends are his ten fingers. The first step is as good as half over. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. I may not have gone where I intended to go, but I think I have ended up where I needed to be. The past has no power over the present moment. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. I destroy my enemies when I make them my friends. I destroy my enemies when I make them my friends. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. Sometimes you win, sometimes you learn. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. If opportunity doesn’t knock, build a door. Optimism is the one quality more associated with success and happiness than any other. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. Actually it is just in an idea when feel oneself can achieve and cannot achieve. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. All journeys have secret destinations of which the traveler is unaware. A comfort zone is a beautiful place, but nothing ever grows there. A query is used to extract data from the database in a readable format according to the user\'s request. You cannot save people, you can just love them. Remember that failure is an event, not a person. It wasn’t raining when Noah built the ark. A comfort zone is a beautiful place, but nothing ever grows there. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. Creativity is intelligence having fun. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. You will succeed because most people are lazy. I may not have gone where I intended to go, but I think I have ended up where I needed to be. If opportunity doesn’t knock, build a door. What you get by achieving your goals is not as important as what you become by achieving your goals. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. Difficult circumstances serve as a textbook of life for people. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. Champions keep playing until they get it right. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. You must be the change you wish to see in the world. You will succeed because most people are lazy. The past has no power over the present moment. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. If it scares you, it might be a good thing to try. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Success consists of going from failure to failure without loss of enthusiasm. A man’s best friends are his ten fingers. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. Flexible settings enable you to set up a custom key for comparison and synchronization. If opportunity doesn’t knock, build a door. If it scares you, it might be a good thing to try. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. How we spend our days is, of course, how we spend our lives. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. All the Navicat Cloud objects are located under different projects. You can share the project to other Navicat Cloud accounts for collaboration. Creativity is intelligence having fun. Genius is an infinite capacity for taking pains. Optimism is the one quality more associated with success and happiness than any other. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. Typically, it is employed as an encrypted version of Telnet. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. How we spend our days is, of course, how we spend our lives. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. I may not have gone where I intended to go, but I think I have ended up where I needed to be. If the plan doesn’t work, change the plan, but never the goal. The first step is as good as half over. Flexible settings enable you to set up a custom key for comparison and synchronization. It wasn’t raining when Noah built the ark. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible.');
INSERT INTO `nautical_leg` VALUES (6, 'zCG7o9JjJM', 'Oxn3DJZrAr', 808.39, 9.34, 772.46, 406.86, 'oGi1upGoM1', 873.5, 'y54R4ZpUSY', 'Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. Typically, it is employed as an encrypted version of Telnet. If opportunity doesn’t knock, build a door. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. All journeys have secret destinations of which the traveler is unaware. What you get by achieving your goals is not as important as what you become by achieving your goals. To connect to a database or schema, simply double-click it in the pane. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. After logged in the Navicat Cloud feature, the Navigation pane will be divided into Navicat Cloud and My Connections sections. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. A man is not old until regrets take the place of dreams. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. A query is used to extract data from the database in a readable format according to the user\'s request. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. A man is not old until regrets take the place of dreams. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. Navicat 15 has added support for the system-wide dark mode. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. After logged in the Navicat Cloud feature, the Navigation pane will be divided into Navicat Cloud and My Connections sections. You cannot save people, you can just love them. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. All journeys have secret destinations of which the traveler is unaware. Navicat provides powerful tools for working with queries: Query Editor for editing the query text directly, and Query Builder, Find Builder or Aggregate Builder for building queries visually. The first step is as good as half over. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. A query is used to extract data from the database in a readable format according to the user\'s request. To connect to a database or schema, simply double-click it in the pane. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. Remember that failure is an event, not a person. If opportunity doesn’t knock, build a door. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. Navicat 15 has added support for the system-wide dark mode. To connect to a database or schema, simply double-click it in the pane. To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. The On Startup feature allows you to control what tabs appear when you launch Navicat. A comfort zone is a beautiful place, but nothing ever grows there. If opportunity doesn’t knock, build a door. Success consists of going from failure to failure without loss of enthusiasm. A man is not old until regrets take the place of dreams. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. Champions keep playing until they get it right. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. A man is not old until regrets take the place of dreams. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. I destroy my enemies when I make them my friends. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. Champions keep playing until they get it right. If opportunity doesn’t knock, build a door. If you wait, all that happens is you get older. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. Flexible settings enable you to set up a custom key for comparison and synchronization. You cannot save people, you can just love them. Typically, it is employed as an encrypted version of Telnet. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does.');
INSERT INTO `nautical_leg` VALUES (7, 'pvkinJhj1p', 'kWiqqddIDx', 296.93, 715.12, 472.92, 105.85, 'P9XoGOXOyt', 607.2, 'X6nReGptic', 'Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. Success consists of going from failure to failure without loss of enthusiasm. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Creativity is intelligence having fun. Anyone who has ever made anything of importance was disciplined. Actually it is just in an idea when feel oneself can achieve and cannot achieve. Navicat provides powerful tools for working with queries: Query Editor for editing the query text directly, and Query Builder, Find Builder or Aggregate Builder for building queries visually. It wasn’t raining when Noah built the ark. If you wait, all that happens is you get older. Actually it is just in an idea when feel oneself can achieve and cannot achieve. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. The Synchronize to Database function will give you a full picture of all database differences. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. Genius is an infinite capacity for taking pains. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. I will greet this day with love in my heart. Difficult circumstances serve as a textbook of life for people. The On Startup feature allows you to control what tabs appear when you launch Navicat. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. You cannot save people, you can just love them. Difficult circumstances serve as a textbook of life for people. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. Typically, it is employed as an encrypted version of Telnet. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. I may not have gone where I intended to go, but I think I have ended up where I needed to be. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. Optimism is the one quality more associated with success and happiness than any other. A man is not old until regrets take the place of dreams. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. It wasn’t raining when Noah built the ark. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server.');
INSERT INTO `nautical_leg` VALUES (8, 'd7K5VaQaPd', 'v3avGaUZ7l', 679.26, 110.69, 861.86, 81.12, 'DPUsQ7zx6x', 386.1, 'hIaJ6Id6ef', 'A query is used to extract data from the database in a readable format according to the user\'s request. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. How we spend our days is, of course, how we spend our lives. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. Anyone who has never made a mistake has never tried anything new. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. Champions keep playing until they get it right. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. I destroy my enemies when I make them my friends. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. Flexible settings enable you to set up a custom key for comparison and synchronization. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. I destroy my enemies when I make them my friends. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. Remember that failure is an event, not a person. The reason why a great man is great is that he resolves to be a great man. Genius is an infinite capacity for taking pains. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. How we spend our days is, of course, how we spend our lives. Creativity is intelligence having fun. I will greet this day with love in my heart. Navicat 15 has added support for the system-wide dark mode. The reason why a great man is great is that he resolves to be a great man. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. A query is used to extract data from the database in a readable format according to the user\'s request. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. Sometimes you win, sometimes you learn. You must be the change you wish to see in the world. Sometimes you win, sometimes you learn. You will succeed because most people are lazy. If your Internet Service Provider (ISP) does not provide direct access to its server, Secure Tunneling Protocol (SSH) / HTTP is another solution. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. It wasn’t raining when Noah built the ark. I will greet this day with love in my heart. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. All journeys have secret destinations of which the traveler is unaware. The reason why a great man is great is that he resolves to be a great man. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Anyone who has never made a mistake has never tried anything new. Difficult circumstances serve as a textbook of life for people. Navicat 15 has added support for the system-wide dark mode. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. There is no way to happiness. Happiness is the way. Flexible settings enable you to set up a custom key for comparison and synchronization. All journeys have secret destinations of which the traveler is unaware. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. I destroy my enemies when I make them my friends. Navicat 15 has added support for the system-wide dark mode. You will succeed because most people are lazy. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. It wasn’t raining when Noah built the ark. If your Internet Service Provider (ISP) does not provide direct access to its server, Secure Tunneling Protocol (SSH) / HTTP is another solution. The past has no power over the present moment. It wasn’t raining when Noah built the ark. I may not have gone where I intended to go, but I think I have ended up where I needed to be. In the middle of winter I at last discovered that there was in me an invincible summer. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. The past has no power over the present moment. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Typically, it is employed as an encrypted version of Telnet. Optimism is the one quality more associated with success and happiness than any other. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. I destroy my enemies when I make them my friends. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. If the plan doesn’t work, change the plan, but never the goal. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. A query is used to extract data from the database in a readable format according to the user\'s request. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target.');
INSERT INTO `nautical_leg` VALUES (9, 'UazaFL5z8j', '1Tee6ECrze', 915.51, 356.89, 360.77, 509.98, 'QDQinv4IOW', 593.4, 'AzDc91mHlD', 'Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. You cannot save people, you can just love them. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. The past has no power over the present moment. If the plan doesn’t work, change the plan, but never the goal. I will greet this day with love in my heart. Anyone who has ever made anything of importance was disciplined. If the plan doesn’t work, change the plan, but never the goal. Genius is an infinite capacity for taking pains. I will greet this day with love in my heart. I will greet this day with love in my heart. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. If it scares you, it might be a good thing to try. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Success consists of going from failure to failure without loss of enthusiasm. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Actually it is just in an idea when feel oneself can achieve and cannot achieve. A query is used to extract data from the database in a readable format according to the user\'s request. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. It wasn’t raining when Noah built the ark. I destroy my enemies when I make them my friends. What you get by achieving your goals is not as important as what you become by achieving your goals. If opportunity doesn’t knock, build a door. Flexible settings enable you to set up a custom key for comparison and synchronization. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. All journeys have secret destinations of which the traveler is unaware. All journeys have secret destinations of which the traveler is unaware. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. To successfully establish a new connection to local/remote server - no matter via SSL or SSH, set the database login information in the General tab. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. Navicat provides powerful tools for working with queries: Query Editor for editing the query text directly, and Query Builder, Find Builder or Aggregate Builder for building queries visually. If you wait, all that happens is you get older. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. I will greet this day with love in my heart. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. Sometimes you win, sometimes you learn. Creativity is intelligence having fun. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. The first step is as good as half over. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. Success consists of going from failure to failure without loss of enthusiasm. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. Remember that failure is an event, not a person. A man is not old until regrets take the place of dreams. After logged in the Navicat Cloud feature, the Navigation pane will be divided into Navicat Cloud and My Connections sections. You will succeed because most people are lazy. You will succeed because most people are lazy. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. Difficult circumstances serve as a textbook of life for people. A man is not old until regrets take the place of dreams. If the plan doesn’t work, change the plan, but never the goal. Optimism is the one quality more associated with success and happiness than any other. To successfully establish a new connection to local/remote server - no matter via SSL or SSH, set the database login information in the General tab. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. In the middle of winter I at last discovered that there was in me an invincible summer. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. If it scares you, it might be a good thing to try. Creativity is intelligence having fun. The On Startup feature allows you to control what tabs appear when you launch Navicat. The first step is as good as half over. Anyone who has never made a mistake has never tried anything new. If it scares you, it might be a good thing to try. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. I destroy my enemies when I make them my friends. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy.');
INSERT INTO `nautical_leg` VALUES (10, 'BYoTWRvrO0', 'TMzTMdDbMQ', 532.91, 550.90, 7.50, 468.00, 'zfvcpcIlZZ', 433.9, 'KJ5uRGNlGw', 'I destroy my enemies when I make them my friends. A man is not old until regrets take the place of dreams. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. You will succeed because most people are lazy. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. After logged in the Navicat Cloud feature, the Navigation pane will be divided into Navicat Cloud and My Connections sections. The Synchronize to Database function will give you a full picture of all database differences. Genius is an infinite capacity for taking pains. Flexible settings enable you to set up a custom key for comparison and synchronization. In the middle of winter I at last discovered that there was in me an invincible summer. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. Flexible settings enable you to set up a custom key for comparison and synchronization. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. You cannot save people, you can just love them. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. How we spend our days is, of course, how we spend our lives. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. The reason why a great man is great is that he resolves to be a great man. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. Difficult circumstances serve as a textbook of life for people. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. The On Startup feature allows you to control what tabs appear when you launch Navicat. The first step is as good as half over. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. Anyone who has never made a mistake has never tried anything new. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. In the middle of winter I at last discovered that there was in me an invincible summer. I will greet this day with love in my heart. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. In the middle of winter I at last discovered that there was in me an invincible summer. Anyone who has ever made anything of importance was disciplined. Creativity is intelligence having fun. Success consists of going from failure to failure without loss of enthusiasm. Anyone who has never made a mistake has never tried anything new. Typically, it is employed as an encrypted version of Telnet. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. Anyone who has never made a mistake has never tried anything new. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. Navicat 15 has added support for the system-wide dark mode. Typically, it is employed as an encrypted version of Telnet. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. To connect to a database or schema, simply double-click it in the pane. All the Navicat Cloud objects are located under different projects. You can share the project to other Navicat Cloud accounts for collaboration. Champions keep playing until they get it right. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. Success consists of going from failure to failure without loss of enthusiasm. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. Actually it is just in an idea when feel oneself can achieve and cannot achieve. Remember that failure is an event, not a person. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. The first step is as good as half over. The On Startup feature allows you to control what tabs appear when you launch Navicat. I may not have gone where I intended to go, but I think I have ended up where I needed to be. All journeys have secret destinations of which the traveler is unaware. Genius is an infinite capacity for taking pains. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. All journeys have secret destinations of which the traveler is unaware. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. You will succeed because most people are lazy. All journeys have secret destinations of which the traveler is unaware. What you get by achieving your goals is not as important as what you become by achieving your goals. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. All the Navicat Cloud objects are located under different projects. You can share the project to other Navicat Cloud accounts for collaboration. If you wait, all that happens is you get older. If you wait, all that happens is you get older. If the Show objects under schema in navigation pane option is checked at the Preferences window, all database objects are also displayed in the pane. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Navicat Data Modeler enables you to build high-quality conceptual, logical              ');
INSERT INTO `nautical_leg` VALUES (11, 'Uqr0lHWtx3', '2kN6kixj2n', 455.64, 863.43, 975.13, 109.24, 'a16kAufSho', 508.5, '2eBsZCyXn5', 'Always keep your eyes open. Keep watching. Because whatever you see can inspire you. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. I will greet this day with love in my heart. Creativity is intelligence having fun. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. It wasn’t raining when Noah built the ark. The past has no power over the present moment. A comfort zone is a beautiful place, but nothing ever grows there. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. Creativity is intelligence having fun. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. A comfort zone is a beautiful place, but nothing ever grows there. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. After logged in the Navicat Cloud feature, the Navigation pane will be divided into Navicat Cloud and My Connections sections. I will greet this day with love in my heart. The Synchronize to Database function will give you a full picture of all database differences. If you wait, all that happens is you get older. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. A comfort zone is a beautiful place, but nothing ever grows there. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. Success consists of going from failure to failure without loss of enthusiasm. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. If the plan doesn’t work, change the plan, but never the goal. To connect to a database or schema, simply double-click it in the pane. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. There is no way to happiness. Happiness is the way. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. The past has no power over the present moment. I will greet this day with love in my heart. Sometimes you win, sometimes you learn. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Creativity is intelligence having fun. All journeys have secret destinations of which the traveler is unaware. It wasn’t raining when Noah built the ark. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. A man’s best friends are his ten fingers. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. To connect to a database or schema, simply double-click it in the pane. You will succeed because most people are lazy. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences.');

-- ----------------------------
-- Table structure for nautical_leg2harbour
-- ----------------------------
DROP TABLE IF EXISTS `nautical_leg2harbour`;
CREATE TABLE `nautical_leg2harbour`  (
  `Section_Harbour_id` bigint NOT NULL AUTO_INCREMENT,
  `Section_id` bigint NOT NULL,
  `Harbour_id` bigint NOT NULL,
  PRIMARY KEY (`Section_Harbour_id`) USING BTREE,
  UNIQUE INDEX `航段港口关系表_un`(`Section_Harbour_id` ASC) USING BTREE,
  INDEX `nautical_leg2harbour_FK`(`Harbour_id` ASC) USING BTREE,
  INDEX `nautical_leg2harbour_FK_1`(`Section_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '航段港口关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of nautical_leg2harbour
-- ----------------------------
INSERT INTO `nautical_leg2harbour` VALUES (1, 2, 6);
INSERT INTO `nautical_leg2harbour` VALUES (2, 8, 11);
INSERT INTO `nautical_leg2harbour` VALUES (3, 8, 10);
INSERT INTO `nautical_leg2harbour` VALUES (4, 11, 4);
INSERT INTO `nautical_leg2harbour` VALUES (5, 7, 2);
INSERT INTO `nautical_leg2harbour` VALUES (6, 5, 7);
INSERT INTO `nautical_leg2harbour` VALUES (7, 4, 5);
INSERT INTO `nautical_leg2harbour` VALUES (8, 5, 5);
INSERT INTO `nautical_leg2harbour` VALUES (9, 2, 8);
INSERT INTO `nautical_leg2harbour` VALUES (10, 2, 11);
INSERT INTO `nautical_leg2harbour` VALUES (11, 1, 8);

-- ----------------------------
-- Table structure for nsga2_result
-- ----------------------------
DROP TABLE IF EXISTS `nsga2_result`;
CREATE TABLE `nsga2_result`  (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `economic_value` double NOT NULL COMMENT '经济性指标',
  `emission_value` double NOT NULL COMMENT '排放性指标',
  `safety_value` double NOT NULL COMMENT '安全性指标',
  `fuel_availability_value` double NOT NULL COMMENT '燃料可供性指标',
  `technology_maturity_value` double NOT NULL COMMENT '技术成熟度指标',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '适用性评估结果表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of nsga2_result
-- ----------------------------
INSERT INTO `nsga2_result` VALUES ('PU123', 68962989.06229661, 0.21056447895862854, 100, 12.528586749378098, 100);
INSERT INTO `nsga2_result` VALUES ('PU147', 62996867.74515621, 0.5353852908713566, 100, 34.17009493911978, 100);
INSERT INTO `nsga2_result` VALUES ('PU148', 63863423.93585027, 0.7895152562875435, 100, 33.440312385910126, 100);
INSERT INTO `nsga2_result` VALUES ('PU149', 65320208.82185721, 1.0278658604527648, 100, 29.53754483190723, 100);
INSERT INTO `nsga2_result` VALUES ('PU162', 65462003.54161876, 0.5702379365682005, 100, 24.326178685366415, 100);
INSERT INTO `nsga2_result` VALUES ('PU70', 88347750.05550976, 1.3674198570003009, 100, 0, 100);
INSERT INTO `nsga2_result` VALUES ('PU8', 98484225.37907448, 1.350997145817136, 100, 4.346686114258713, 100);
INSERT INTO `nsga2_result` VALUES ('PU83', 96286843.56158903, 0.6628645766497123, 100, 10.64985179880588, 100);
INSERT INTO `nsga2_result` VALUES ('PU84', 69826508.77186951, 0.9528456453046258, 100, 9.557009857008442, 100);
INSERT INTO `nsga2_result` VALUES ('PU86', 69452149.88032962, 1.4007780452899148, 100, 8.846174011199837, 100);
INSERT INTO `nsga2_result` VALUES ('PU88', 67967862.84600265, 0.901597330769186, 100, 10.267443247226762, 100);

-- ----------------------------
-- Table structure for parameters
-- ----------------------------
DROP TABLE IF EXISTS `parameters`;
CREATE TABLE `parameters`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '唯一标识记录的ID',
  `水域` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '水域 (内河船、沿海船、远洋船)',
  `船型` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '船型',
  `船型吨位` double NOT NULL COMMENT '船型吨位',
  `载重吨位` double NOT NULL COMMENT '载重吨位',
  `ECARegion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'ECA排放控制区 (例如: 欧盟ECA区, 北美ECA区，波罗的海，北海，加勒比海)',
  `水系` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '不同水域对应不同水系',
  `航段` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '不同水系存在不同航段',
  `最低航速要求` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '最低航速要求',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户参数表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of parameters
-- ----------------------------
INSERT INTO `parameters` VALUES (1, '内河', '散货船', 7000, 5000, '国内', '长江水系', '长江下游', '低速');

-- ----------------------------
-- Table structure for paretofront
-- ----------------------------
DROP TABLE IF EXISTS `paretofront`;
CREATE TABLE `paretofront`  (
  `id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `economic_value` double NOT NULL COMMENT '经济性指标',
  `emission_value` double NOT NULL COMMENT '排放性指标',
  `safety_value` double NOT NULL COMMENT '安全性指标',
  `fuel_availability_value` double NOT NULL COMMENT '燃料可供性指标',
  `technology_maturity_value` double NOT NULL COMMENT '技术成熟度指标',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '遍历法评估结果表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of paretofront
-- ----------------------------
INSERT INTO `paretofront` VALUES ('PU123', 68962989.06229661, 0.21056447895862854, 100, 12.528586749378098, 100);
INSERT INTO `paretofront` VALUES ('PU147', 62996867.74515621, 0.5353852908713566, 100, 34.17009493911978, 100);
INSERT INTO `paretofront` VALUES ('PU148', 63863423.93585027, 0.7895152562875435, 100, 33.440312385910126, 100);
INSERT INTO `paretofront` VALUES ('PU149', 65320208.82185721, 1.0278658604527648, 100, 29.53754483190723, 100);
INSERT INTO `paretofront` VALUES ('PU162', 65462003.54161876, 0.5702379365682005, 100, 24.326178685366415, 100);
INSERT INTO `paretofront` VALUES ('PU8', 98484225.37907448, 1.350997145817136, 100, 4.346686114258713, 100);
INSERT INTO `paretofront` VALUES ('PU83', 96286843.56158903, 0.6628645766497123, 100, 10.64985179880588, 100);
INSERT INTO `paretofront` VALUES ('PU84', 69826508.77186951, 0.9528456453046258, 100, 9.557009857008442, 100);
INSERT INTO `paretofront` VALUES ('PU86', 69452149.88032962, 1.4007780452899148, 100, 8.846174011199837, 100);
INSERT INTO `paretofront` VALUES ('PU87', 87679880.61539736, 0.3959592345170659, 100, 11.229719445650472, 100);
INSERT INTO `paretofront` VALUES ('PU88', 67967862.84600265, 0.901597330769186, 100, 10.267443247226762, 100);
INSERT INTO `paretofront` VALUES ('PU90', 69132650.97260772, 0.6610839104211422, 100, 12.527011864872389, 100);

-- ----------------------------
-- Table structure for power_level
-- ----------------------------
DROP TABLE IF EXISTS `power_level`;
CREATE TABLE `power_level`  (
  `ShipType_id` bigint NOT NULL AUTO_INCREMENT,
  `MainEnginePower` decimal(15, 1) NOT NULL COMMENT '主机功率-单位：kW',
  `AuxiliaryPower` decimal(15, 1) NULL DEFAULT NULL COMMENT '辅机功率-单位：kW',
  `InnovativeEnergyEfficiencyTechnologyTransformsPower` decimal(15, 1) NULL DEFAULT NULL COMMENT '创新能效技术转化功率-单位：kW',
  `TotalPropulsionPower` decimal(15, 1) NOT NULL COMMENT '总推进功率-单位：kW',
  PRIMARY KEY (`ShipType_id`) USING BTREE,
  UNIQUE INDEX `功率等级表_un`(`ShipType_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '船舶功率等级表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of power_level
-- ----------------------------
INSERT INTO `power_level` VALUES (1, 574.4, 293.0, 511.0, 435.1);
INSERT INTO `power_level` VALUES (2, 497.3, 675.8, 581.0, 13.5);
INSERT INTO `power_level` VALUES (3, 794.6, 176.7, 8.1, 154.4);
INSERT INTO `power_level` VALUES (4, 491.6, 299.6, 582.7, 515.2);
INSERT INTO `power_level` VALUES (5, 236.2, 881.9, 791.6, 817.6);
INSERT INTO `power_level` VALUES (6, 457.1, 115.5, 750.0, 529.2);
INSERT INTO `power_level` VALUES (7, 463.0, 466.9, 327.3, 50.9);
INSERT INTO `power_level` VALUES (8, 624.7, 157.4, 201.4, 925.5);
INSERT INTO `power_level` VALUES (9, 115.8, 170.5, 577.3, 545.5);
INSERT INTO `power_level` VALUES (10, 981.4, 962.1, 269.4, 66.8);
INSERT INTO `power_level` VALUES (11, 578.0, 697.2, 438.0, 347.5);
INSERT INTO `power_level` VALUES (12, 1.0, 1.0, 1.0, 1.0);
INSERT INTO `power_level` VALUES (13, 2.0, 4.0, 4.0, 5.0);

-- ----------------------------
-- Table structure for power_plant_table
-- ----------------------------
DROP TABLE IF EXISTS `power_plant_table`;
CREATE TABLE `power_plant_table`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '序号',
  `model` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '动力单元型号',
  `powerType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '动力类别',
  `price` double NULL DEFAULT NULL COMMENT '动力单元价格（美元）',
  `fuelType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '燃料类型',
  `ratedPower` double NULL DEFAULT NULL COMMENT '额定功率 (kW)',
  `minConsumption` double NULL DEFAULT NULL COMMENT '最低消耗（g/kWh）',
  `discountRate` double NULL DEFAULT NULL COMMENT '折价率',
  `fuelPrice` double NULL DEFAULT NULL COMMENT '燃料价格(美元)',
  `mtbf` double NULL DEFAULT NULL COMMENT '平均无故障时间(h)',
  `length` double NULL DEFAULT NULL COMMENT '长(m)',
  `width` double NULL DEFAULT NULL COMMENT '宽(m)',
  `height` double NULL DEFAULT NULL COMMENT '高(m)',
  `weight` double NULL DEFAULT NULL COMMENT '质量(t)',
  `overhaulPeriod` double NULL DEFAULT NULL COMMENT '大修期（h）',
  `majorOverhaulPrice` double NULL DEFAULT NULL COMMENT '大修价格（美元）',
  `minorOverhaulPrice` double NULL DEFAULT NULL COMMENT '小修价格（美元）',
  `maturity` double NULL DEFAULT NULL COMMENT '成熟度',
  `carbonConversionFactor` double NULL DEFAULT NULL COMMENT '碳转换系数',
  `serviceLife` double NULL DEFAULT NULL COMMENT '使用年限（年）',
  `applicableWaterArea` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用水域',
  `fuelQuantity` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '燃料数量',
  `applicableShipType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用船型',
  `applicableShipTonnage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用船型吨位',
  `numEngines` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '主机数量',
  `powerSystem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '动力系统',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 165 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '动力单元大模型检索数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of power_plant_table
-- ----------------------------
INSERT INTO `power_plant_table` VALUES (1, 'MAN-B&W-ME-GI-9S90ME-C10.5', 'LNG内燃机动力系统', 16500000, 'LNG和柴油', 58740, 165, 0.04, 300, 10000, 21.5, 10.2, 10.2, 1750, 10000, 1500000, 200000, 0.9, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (2, 'MAN-B&W-ME-LGI-5S50ME-C10.5', 'LNG内燃机动力系统', 7500000, 'LNG和柴油', 10000, 160, 0.04, 300, 10000, 11, 5, 5, 700, 10000, 750000, 100000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (3, 'MAN-B&W-ME-GI-6S50ME-C9.5', 'LNG内燃机动力系统', 8000000, 'LNG和柴油', 12000, 160, 0.04, 300, 10000, 12, 6, 6, 800, 10000, 800000, 100000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (4, 'Wärtsilä-200DF', 'LNG内燃机动力系统', 1500000, 'LNG和柴油', 2000, 160, 0.04, 300, 12000, 6, 3, 3, 20, 12000, 150000, 30000, 0.9, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (5, 'WinGD-X-DF-X72DF', 'LNG内燃机动力系统', 12000000, 'LNG和柴油', 36000, 155, 0.04, 300, 10000, 18, 8, 8, 1200, 10000, 1200000, 150000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (6, 'Scania-DI13-136M-A4', '生物柴油内燃机动力系统', 50000, '生物柴油', 200, 260, 0.96, 800, 200000, 2.5, 1.5, 1.2, 2, 10000, 10000, 1000, 0.88, 0.21, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (7, 'Wärtsilä-31DF', 'LNG内燃机动力系统', 1250000, 'LNG和柴油', 1500, 160, 0.04, 300, 12000, 5, 2.5, 2.5, 10, 12000, 100000, 20000, 0.95, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (8, 'Caterpillar-C1800-L-Gas', 'LNG内燃机动力系统', 3000000, 'LNG', 3500, 165, 0.04, 300, 10000, 7, 3.5, 3.5, 30, 10000, 300000, 50000, 0.9, 0.03, 25, '内河、沿海', '单燃料', '渡轮、拖船、内河船舶', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (9, 'Caterpillar-3516C-L-Gas', 'LNG内燃机动力系统', 1500000, 'LNG和柴油', 1500, 165, 0.04, 300, 10000, 5.5, 2.5, 2.5, 15, 10000, 120000, 25000, 0.9, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (10, 'John-Deere-6135H', '生物柴油内燃机动力系统', 45000, '生物柴油', 180, 270, 0.97, 800, 220000, 2.4, 1.4, 1.1, 1.8, 10000, 9000, 900, 0.85, 0.22, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (11, 'Rolls-Royce-Bergen-B35:40G', 'LNG内燃机动力系统', 1750000, 'LNG和柴油', 1500, 160, 0.04, 300, 10000, 6, 2.5, 2.5, 15, 10000, 150000, 30000, 0.85, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (12, 'MAN-B&W-ME-GI-6S60ME-C10.5', 'LNG内燃机动力系统', 9000000, 'LNG和柴油', 12000, 160, 0.04, 300, 10000, 12, 6, 6, 900, 10000, 900000, 120000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (13, 'Wärtsilä-20DF', 'LNG内燃机动力系统', 500000, 'LNG和柴油', 700, 160, 0.04, 300, 12000, 4, 2, 2, 5, 12000, 50000, 10000, 0.95, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (14, 'MTU-16V-2000-M64', '生物柴油内燃机动力系统', 70000, '生物柴油', 260, 220, 0.92, 800, 320000, 3.1, 1.9, 1.6, 2.7, 16000, 14000, 1400, 0.93, 0.16, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '双主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (15, 'Wärtsilä-46DF', 'LNG内燃机动力系统', 2000000, 'LNG和柴油', 12000, 160, 0.04, 300, 10000, 8, 4, 4, 30, 10000, 200000, 30000, 0.9, 0.03, 25, '远洋、沿海', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (16, 'MAN-B&W-ME-LGI-6S60ME-C10.5', 'LNG内燃机动力系统', 9500000, 'LNG和柴油', 12000, 160, 0.04, 300, 10000, 12, 6, 6, 900, 10000, 950000, 120000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (17, 'Wärtsilä-32DF', 'LNG内燃机动力系统', 800000, 'LNG和柴油', 1200, 160, 0.04, 300, 12000, 5, 2.5, 2.5, 10, 12000, 80000, 15000, 0.95, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (18, 'Volvo-Penta-D13', '生物柴油内燃机动力系统', 52000, '生物柴油', 210, 245, 0.95, 800, 280000, 2.6, 1.6, 1.3, 2.2, 12000, 11500, 1150, 0.91, 0.19, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (19, 'Caterpillar-C32-L-Gas', 'LNG内燃机动力系统', 1000000, 'LNG和柴油', 1000, 165, 0.04, 300, 10000, 4.5, 2, 2, 10, 10000, 100000, 20000, 0.9, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (20, 'Perkins-1206E-E70TA', '生物柴油内燃机动力系统', 48000, '生物柴油', 200, 255, 0.96, 800, 230000, 2.5, 1.5, 1.2, 2.1, 11000, 10500, 1050, 0.89, 0.2, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (21, 'Rolls-Royce-Bergen-B32:40G', 'LNG内燃机动力系统', 1500000, 'LNG和柴油', 1200, 160, 0.04, 300, 10000, 6, 2.5, 2.5, 15, 10000, 150000, 30000, 0.85, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (22, 'Wärtsilä-31DF', '生物甲醇内燃机动力系统', 70000, '生物甲醇', 250, 270, 0.9, 600, 330000, 2.8, 1.8, 1.5, 2.5, 18000, 15000, 1500, 0.7, 0.15, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (23, 'Caterpillar-3512C-L-Gas', 'LNG内燃机动力系统', 1200000, 'LNG和柴油', 1200, 165, 0.04, 300, 10000, 5, 2.5, 2.5, 12, 10000, 120000, 20000, 0.9, 0.03, 25, '内河、沿海', '单燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (24, 'MTU-16V-2000-M96L', '生物甲醇内燃机动力系统', 75000, '生物甲醇', 260, 280, 0.88, 600, 500000, 3, 2, 1.6, 2.8, 20000, 18000, 1800, 0.6, 0.14, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (25, 'MAN-B&W-ME-LGI-6S50ME-C9.5', 'LNG内燃机动力系统', 8500000, 'LNG和柴油', 12000, 160, 0.04, 300, 10000, 12, 6, 6, 800, 10000, 800000, 100000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (26, 'MAN-20V32/44DF', '生物甲醇内燃机动力系统', 80000, '生物甲醇', 300, 260, 0.85, 600, 400000, 3.2, 2.1, 1.7, 3, 22000, 20000, 2000, 0.55, 0.13, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (27, 'Wärtsilä-50DF', 'LNG内燃机动力系统', 1800000, 'LNG和柴油', 2500, 160, 0.04, 300, 10000, 6, 3, 3, 20, 10000, 180000, 30000, 0.9, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (28, 'Caterpillar-C32 ACERT', '生物甲醇内燃机动力系统', 65000, '生物甲醇', 240, 275, 0.92, 600, 350000, 2.9, 1.9, 1.6, 2.7, 18000, 16000, 1600, 0.75, 0.16, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (29, 'MAN-D2862-LE424', '生物柴油内燃机动力系统', 55000, '生物柴油', 220, 250, 0.95, 800, 250000, 2.6, 1.6, 1.3, 2.1, 12000, 11000, 1100, 0.9, 0.2, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (30, 'Cummins-QSK95', '生物甲醇内燃机动力系统', 85000, '生物甲醇', 320, 250, 0.87, 600, 450000, 3.3, 2.2, 1.8, 3.2, 24000, 22000, 2200, 0.5, 0.12, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (31, 'MAN-B&W-ME-GI-7S60ME-C10.5', 'LNG内燃机动力系统', 6000000, 'LNG和柴油', 8000, 160, 0.04, 300, 10000, 10, 5, 5, 600, 10000, 600000, 80000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (32, 'MAN-B&W-ME-LGAI-9S90ME-C10.5', '氨内燃机动力系统', 20000000, '氨和柴油', 58740, 160, 0.04, 350, 10000, 21.5, 10.2, 10.2, 1750, 10000, 2000000, 300000, 0.8, 0.02, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (33, 'Caterpillar-C18', '生物柴油内燃机动力系统', 60000, '生物柴油', 240, 240, 0.94, 800, 300000, 2.7, 1.7, 1.4, 2.3, 15000, 12000, 1200, 0.95, 0.18, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (34, 'Wärtsilä-31DF-A', '氨内燃机动力系统', 1500000, '氨和柴油', 1500, 160, 0.04, 350, 12000, 5, 2.5, 2.5, 10, 12000, 150000, 20000, 0.85, 0.02, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (35, 'MAN-B&W-ME-LGI-7S60ME-C10.5', 'LNG内燃机动力系统', 6500000, 'LNG和柴油', 8000, 160, 0.04, 300, 10000, 10, 5, 5, 600, 10000, 650000, 80000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (36, 'Cummins-QSK60', '生物柴油内燃机动力系统', 75000, '生物柴油', 280, 230, 0.93, 800, 350000, 3, 1.8, 1.5, 2.6, 18000, 15000, 1500, 0.92, 0.17, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (37, 'Caterpillar-3516C-L-Ammonia', '氨内燃机动力系统', 2000000, '氨和柴油', 1500, 165, 0.04, 350, 10000, 5.5, 2.5, 2.5, 15, 10000, 200000, 25000, 0.8, 0.02, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (38, 'Rolls-Royce-Bergen-B35:40G-A', '氨内燃机动力系统', 2500000, '氨和柴油', 1500, 160, 0.04, 350, 10000, 6, 2.5, 2.5, 15, 10000, 250000, 30000, 0.8, 0.02, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (39, 'Wärtsilä-34DF', 'LNG内燃机动力系统', 1000000, 'LNG和柴油', 1800, 160, 0.04, 300, 12000, 6, 2.5, 2.5, 12, 12000, 100000, 20000, 0.9, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (40, 'MAN-B&W-ME-LGAI-6S50ME-C9.5', '氨内燃机动力系统', 10000000, '氨和柴油', 12000, 160, 0.04, 350, 10000, 12, 6, 6, 800, 10000, 1000000, 120000, 0.8, 0.02, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (41, 'Caterpillar-C175-16-L-Gas', 'LNG内燃机动力系统', 2500000, 'LNG', 3000, 165, 0.04, 300, 10000, 6, 3, 3, 25, 10000, 250000, 40000, 0.9, 0.03, 25, '内河、沿海', '单燃料', '渡轮、拖船、内河船舶', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (42, 'Rolls-Royce-Bergen-B33:45G', 'LNG内燃机动力系统', 1800000, 'LNG和柴油', 2000, 160, 0.04, 300, 10000, 6, 3, 3, 20, 10000, 180000, 30000, 0.85, 0.03, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (43, 'Wärtsilä-46DF-A', '氨内燃机动力系统', 3000000, '氨和柴油', 12000, 160, 0.04, 350, 10000, 8, 4, 4, 30, 10000, 300000, 40000, 0.85, 0.02, 25, '远洋、沿海', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (44, 'Caterpillar-C175-16-L-Ammonia', '氨内燃机动力系统', 3500000, '氨和柴油', 3000, 165, 0.04, 350, 10000, 6, 3, 3, 25, 10000, 350000, 50000, 0.8, 0.02, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (45, 'MAN-B&W-ME-GI-4S35ME-C9.5', 'LNG内燃机动力系统', 4000000, 'LNG和柴油', 4000, 160, 0.04, 300, 10000, 8, 4, 4, 400, 10000, 400000, 60000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (46, 'Rolls-Royce-Bergen-B33:45G-A', '氨内燃机动力系统', 2800000, '氨和柴油', 2000, 160, 0.04, 350, 10000, 6, 3, 3, 20, 10000, 280000, 40000, 0.8, 0.02, 25, '内河、沿海', '双燃料', '渡轮、拖船、内河船舶', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (47, 'MAN-B&W-ME-LGI-4S35ME-C9.5', 'LNG内燃机动力系统', 4500000, 'LNG和柴油', 4000, 160, 0.04, 300, 10000, 8, 4, 4, 400, 10000, 450000, 60000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (48, 'MAN-B&W-ME-GI-5S50ME-C10.5', 'LNG内燃机动力系统', 7000000, 'LNG和柴油', 10000, 160, 0.04, 300, 10000, 11, 5, 5, 700, 10000, 700000, 100000, 0.85, 0.03, 25, '远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (49, 'MAN-Hydrogen-Engine', '氢内燃机动力系统', 100000, '氢气', 300, 200, 0.9, 1200, 400000, 3.5, 2, 1.8, 3, 20000, 20000, 2000, 0.7, 0.05, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (50, 'Caterpillar-Hydrogen-Engine', '氢内燃机动力系统', 110000, '氢气', 350, 190, 0.88, 1200, 450000, 3.6, 2.1, 1.9, 3.2, 22000, 22000, 2200, 0.65, 0.04, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (51, 'Cummins-Hydrogen-Engine', '氢内燃机动力系统', 95000, '氢气', 280, 210, 0.92, 1200, 380000, 3.4, 1.9, 1.7, 2.8, 18000, 18000, 1800, 0.75, 0.06, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (52, 'MTU-Hydrogen-Engine', '氢内燃机动力系统', 120000, '氢气', 400, 180, 0.85, 1200, 500000, 3.7, 2.2, 2, 3.5, 25000, 25000, 2500, 0.6, 0.03, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (53, 'Scania-Hydrogen-Engine', '氢内燃机动力系统', 90000, '氢气', 250, 220, 0.93, 1200, 360000, 3.3, 1.8, 1.6, 2.7, 16000, 16000, 1600, 0.8, 0.07, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (54, 'Doosan-Fuel-Cell-Engine', '氢内燃机动力系统', 115000, '氢气', 320, 195, 0.87, 1200, 420000, 3.5, 2, 1.7, 3.1, 21000, 21000, 2100, 0.68, 0.04, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (55, 'Ballard-Hydrogen-Engine', '氢内燃机动力系统', 105000, '氢气', 270, 205, 0.91, 1200, 390000, 3.4, 1.9, 1.6, 2.9, 19000, 19000, 1900, 0.72, 0.05, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (56, 'Bosch-Hydrogen-Engine', '氢内燃机动力系统', 102000, '氢气', 265, 200, 0.9, 1200, 410000, 3.5, 1.9, 1.7, 2.8, 18000, 18000, 1800, 0.71, 0.05, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `power_plant_table` VALUES (57, 'Ballard FCmove-HD', '氢燃料电池系统', 200000, '氢气', 120, 500, 0.95, 5000, 5000, 2.5, 1.5, 1.2, 2, 10000, 30000, 5000, 0.7, 0.1, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (58, 'Toyota Mirai Fuel Cell Stack', '氢燃料电池系统', 150000, '氢气', 114, 550, 0.9, 5000, 4000, 2.2, 1.4, 1.1, 1.8, 8000, 25000, 4000, 0.65, 0.12, 8, '内河、沿海', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (59, 'Hydrogenics HyPM HD', '氢燃料电池系统', 180000, '氢气', 150, 450, 0.92, 5000, 6000, 2.6, 1.6, 1.3, 2.2, 12000, 35000, 6000, 0.75, 0.09, 12, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (60, 'Plug Power GenDrive', '氢燃料电池系统', 120000, '氢气', 80, 520, 0.9, 5000, 4500, 2, 1.4, 1.1, 1.7, 9000, 28000, 4500, 0.68, 0.11, 9, '内河、沿海', '单燃料', '客船、货船、液货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (61, 'Bosch PEM Fuel Cell', '氢燃料电池系统', 160000, '氢气', 130, 480, 0.91, 5000, 5500, 2.4, 1.5, 1.2, 2, 10000, 32000, 5500, 0.72, 0.1, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (62, 'Cummins HyPM HD', '氢燃料电池系统', 190000, '氢气', 140, 470, 0.92, 5000, 5800, 2.5, 1.5, 1.2, 2.1, 11000, 34000, 6000, 0.74, 0.1, 11, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (63, 'Nedstack PEM Fuel Cell', '氢燃料电池系统', 170000, '氢气', 125, 490, 0.91, 5000, 5200, 2.3, 1.5, 1.2, 2, 10000, 31000, 5000, 0.73, 0.11, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (64, 'Bloom Energy Server', '甲醇燃料电池系统', 150000, '甲醇', 100, 600, 0.9, 1000, 4000, 2, 1.5, 1, 1.8, 8000, 25000, 4000, 0.65, 0.2, 8, '内河、沿海', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (65, 'SFC Energy EFOY Pro', '甲醇燃料电池系统', 100000, '甲醇', 60, 650, 0.85, 1000, 3000, 1.8, 1.2, 1, 1.5, 6000, 20000, 3000, 0.6, 0.15, 6, '内河、沿海', '单燃料', '客船、货船、液货船', '小型船舶、中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (66, 'Hydrogenious LOHC Technologies', '氨燃料电池系统', 250000, '氨', 150, 450, 0.92, 800, 6000, 2.6, 1.6, 1.3, 2.2, 12000, 35000, 6000, 0.75, 0.15, 12, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (67, 'Doosan Fuel Cell', '氨燃料电池系统', 220000, '氨', 120, 500, 0.9, 800, 5500, 2.4, 1.5, 1.2, 2, 10000, 30000, 5000, 0.7, 0.13, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (68, 'Wärtsilä LNG Fuel Cell System', 'LNG燃料电池系统', 280000, 'LNG', 150, 300, 0.93, 300, 6500, 2.7, 1.7, 1.4, 2.5, 12000, 35000, 6000, 0.75, 0.18, 12, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (69, 'Hyundai LNG Fuel Cell System', 'LNG燃料电池系统', 260000, 'LNG', 130, 350, 0.91, 300, 6000, 2.5, 1.6, 1.3, 2.3, 11000, 32000, 5500, 0.7, 0.16, 11, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (70, 'Hydrogenics HyPM XR', '氢燃料电池系统', 175000, '氢气', 100, 480, 0.91, 5000, 5000, 2.4, 1.5, 1.2, 2, 10000, 30000, 5000, 0.72, 0.1, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (71, 'Hydrogenics HyPM XE', '氢燃料电池系统', 140000, '氢气', 80, 520, 0.9, 5000, 4500, 2.2, 1.4, 1.1, 1.8, 9000, 27000, 4500, 0.68, 0.11, 9, '内河、沿海', '单燃料', '客船、货船、液货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (72, 'Hydrogenics HyPM XS', '氢燃料电池系统', 125000, '氢气', 60, 550, 0.88, 5000, 4000, 2, 1.3, 1, 1.6, 8000, 25000, 4000, 0.65, 0.12, 8, '内河、沿海', '单燃料', '客船、货船、液货船', '小型船舶、中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (73, 'Hydrogenics HyPM XP', '氢燃料电池系统', 165000, '氢气', 120, 470, 0.92, 5000, 5500, 2.5, 1.5, 1.2, 2.1, 10000, 32000, 5500, 0.73, 0.1, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (74, 'Hydrogenics HyPM XD', '氢燃料电池系统', 185000, '氢气', 140, 460, 0.93, 5000, 6000, 2.6, 1.6, 1.3, 2.2, 11000, 34000, 6000, 0.74, 0.09, 11, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (75, 'MTU Onsite Energy Fuel Cell System', '甲醇燃料电池系统', 160000, '甲醇', 120, 580, 0.91, 1000, 4500, 2.3, 1.5, 1.2, 1.9, 9000, 28000, 4500, 0.68, 0.18, 9, '内河、沿海', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (76, 'FuelCell Energy DFC1500M', '甲醇燃料电池系统', 190000, '甲醇', 150, 550, 0.92, 1000, 5000, 2.5, 1.6, 1.3, 2.1, 10000, 32000, 5500, 0.72, 0.16, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (77, 'Hydrogenious LOHC Technologies 2.0', '氨燃料电池系统', 260000, '氨', 160, 440, 0.93, 800, 6500, 2.7, 1.7, 1.4, 2.4, 12000, 35000, 6000, 0.75, 0.14, 12, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (78, 'Doosan Fuel Cell 2.0', '氨燃料电池系统', 230000, '氨', 130, 490, 0.91, 800, 5800, 2.5, 1.6, 1.3, 2.2, 11000, 32000, 5500, 0.73, 0.13, 11, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (79, 'Wärtsilä LNG Fuel Cell System 2.0', 'LNG燃料电池系统', 300000, 'LNG', 160, 280, 0.94, 300, 7000, 2.8, 1.8, 1.5, 2.6, 13000, 36000, 6500, 0.76, 0.17, 13, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (80, 'Hyundai LNG Fuel Cell System 2.0', 'LNG燃料电池系统', 270000, 'LNG', 140, 330, 0.92, 300, 6500, 2.6, 1.7, 1.4, 2.4, 12000, 34000, 6000, 0.74, 0.15, 12, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (81, 'Proton Motor FuelCell PM120', '氢燃料电池系统', 155000, '氢气', 120, 510, 0.9, 5000, 4800, 2.3, 1.5, 1.2, 2, 9000, 28000, 5000, 0.69, 0.11, 9, '内河、沿海', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (82, 'Hyzon Motors H2 Fuel Cell System', '氢燃料电池系统', 185000, '氢气', 150, 460, 0.92, 5000, 5500, 2.5, 1.6, 1.3, 2.2, 10000, 32000, 5500, 0.73, 0.1, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (83, 'PowerCell S3', '氢燃料电池系统', 140000, '氢气', 80, 530, 0.9, 5000, 4500, 2.2, 1.4, 1.1, 1.8, 9000, 27000, 4500, 0.68, 0.11, 9, '内河、沿海', '单燃料', '客船、货船、液货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (84, 'Blue World Technologies M120', '甲醇燃料电池系统', 170000, '甲醇', 120, 580, 0.91, 1000, 4500, 2.3, 1.5, 1.2, 1.9, 9000, 28000, 4500, 0.68, 0.18, 9, '内河、沿海', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (85, 'Siemens Energy Ammonia Fuel Cell System', '氨燃料电池系统', 270000, '氨', 160, 440, 0.93, 800, 6500, 2.7, 1.7, 1.4, 2.4, 12000, 35000, 6000, 0.75, 0.14, 12, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (86, 'MAN Energy Solutions LNG Fuel Cell System', 'LNG燃料电池系统', 290000, 'LNG', 160, 280, 0.94, 300, 7000, 2.8, 1.8, 1.5, 2.6, 13000, 36000, 6500, 0.76, 0.17, 13, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (87, 'Hydrogenics HyPM HPD', '氢燃料电池系统', 130000, '氢气', 90, 520, 0.9, 5000, 4500, 2.1, 1.4, 1.1, 1.8, 9000, 27000, 4500, 0.68, 0.11, 9, '内河、沿海', '单燃料', '客船、货船、液货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (88, 'Proton Motor FuelCell PM100', '氢燃料电池系统', 120000, '氢气', 100, 500, 0.9, 5000, 4800, 2.2, 1.5, 1.2, 2, 9000, 28000, 5000, 0.69, 0.11, 9, '内河、沿海', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (89, 'Hydrogenics HyPM HR', '氢燃料电池系统', 140000, '氢气', 110, 480, 0.91, 5000, 5000, 2.3, 1.5, 1.2, 2.1, 10000, 30000, 5500, 0.72, 0.1, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (90, 'Blue World Technologies M100', '甲醇燃料电池系统', 150000, '甲醇', 100, 600, 0.9, 1000, 4500, 2.2, 1.5, 1.2, 1.9, 9000, 28000, 4500, 0.68, 0.18, 9, '内河、沿海', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (91, 'MTU Onsite Energy Fuel Cell System 2.0', '甲醇燃料电池系统', 170000, '甲醇', 120, 580, 0.91, 1000, 4800, 2.3, 1.5, 1.2, 1.9, 9000, 28000, 4500, 0.69, 0.17, 9, '内河、沿海', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (92, 'Doosan Fuel Cell 3.0', '氨燃料电池系统', 240000, '氨', 130, 490, 0.91, 800, 5800, 2.5, 1.6, 1.3, 2.2, 11000, 32000, 5500, 0.73, 0.13, 11, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (93, 'Hyundai LNG Fuel Cell System 3.0', 'LNG燃料电池系统', 280000, 'LNG', 150, 300, 0.93, 300, 6500, 2.7, 1.7, 1.4, 2.5, 12000, 35000, 6000, 0.75, 0.18, 12, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (94, 'Ballard FCmove-HD Plus', '氢燃料电池系统', 210000, '氢气', 130, 470, 0.92, 5000, 5500, 2.5, 1.5, 1.2, 2.1, 10000, 32000, 5500, 0.73, 0.1, 10, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (95, 'Hydrogenics HyPM HD+', '氢燃料电池系统', 195000, '氢气', 140, 460, 0.92, 5000, 5800, 2.6, 1.6, 1.3, 2.2, 11000, 34000, 6000, 0.74, 0.09, 11, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (96, 'SFC Energy EFOY Pro 4000', '甲醇燃料电池系统', 110000, '甲醇', 60, 650, 0.85, 1000, 3500, 2, 1.2, 1, 1.5, 7000, 22000, 3500, 0.6, 0.15, 7, '内河、沿海', '单燃料', '客船、货船、液货船', '小型船舶、中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (97, 'MTU Onsite Energy Fuel Cell System 3.0', '甲醇燃料电池系统', 180000, '甲醇', 130, 580, 0.91, 1000, 5000, 2.4, 1.5, 1.2, 1.9, 10000, 28000, 4500, 0.7, 0.17, 10, '内河、沿海', '单燃料', '客船、货船、液货船、干散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (98, 'Hydrogenious LOHC Technologies 3.0', '氨燃料电池系统', 270000, '氨', 170, 430, 0.93, 800, 6500, 2.7, 1.7, 1.4, 2.4, 12000, 35000, 6000, 0.75, 0.14, 12, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (99, 'Wärtsilä LNG Fuel Cell System 3.0', 'LNG燃料电池系统', 310000, 'LNG', 170, 280, 0.94, 300, 7000, 2.8, 1.8, 1.5, 2.6, 13000, 36000, 6500, 0.76, 0.17, 13, '内河、沿海、远洋', '单燃料', '客船、货船、液货船、干散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `power_plant_table` VALUES (100, 'CATL LFP-100', '磷酸铁锂动力电池系统', 100000, '磷酸铁锂电池', 100, 200, 0.9, 0.15, 400000, 2.5, 1.8, 1.5, 2, 20000, 20000, 2000, 0.8, 0.1, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (101, 'LG Chem NCM-120', '三元锂动力电池系统', 120000, '三元锂电池', 120, 180, 0.88, 0.2, 450000, 2.6, 1.9, 1.6, 2.2, 22000, 22000, 2200, 0.7, 0.08, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (102, 'Panasonic NCA-150', '三元锂动力电池系统', 130000, '三元锂电池', 150, 170, 0.85, 0.22, 500000, 2.7, 2, 1.7, 2.3, 25000, 25000, 2500, 0.65, 0.07, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (103, 'BYD LFP-110', '磷酸铁锂动力电池系统', 110000, '磷酸铁锂电池', 110, 190, 0.91, 0.16, 420000, 2.5, 1.8, 1.5, 2.1, 21000, 21000, 2100, 0.72, 0.11, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (104, 'Samsung SDI NCM-130', '三元锂动力电池系统', 135000, '三元锂电池', 130, 185, 0.87, 0.21, 470000, 2.6, 1.9, 1.6, 2.2, 23000, 23000, 2300, 0.68, 0.09, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (105, 'AESC LMO-140', '锰酸锂动力电池系统', 140000, '锰酸锂电池', 140, 210, 0.86, 0.18, 480000, 2.7, 2, 1.7, 2.3, 24000, 24000, 2400, 0.64, 0.12, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (106, 'Guoxuan High-Power LFP-150', '磷酸铁锂动力电池系统', 150000, '磷酸铁锂电池', 150, 205, 0.88, 0.17, 500000, 2.8, 2.1, 1.8, 2.4, 25000, 25000, 2500, 0.63, 0.11, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (107, 'EnerDel NMC-160', '三元锂动力电池系统', 160000, '三元锂电池', 160, 195, 0.85, 0.23, 520000, 2.9, 2.2, 1.9, 2.5, 26000, 26000, 2600, 0.6, 0.1, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (108, 'Contemporary Amperex Technology NCM-170', '三元锂动力电池系统', 170000, '三元锂电池', 170, 190, 0.84, 0.24, 550000, 3, 2.3, 2, 2.6, 28000, 28000, 2800, 0.58, 0.09, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (109, 'Toshiba SCiB-180', '钛酸锂动力电池系统', 180000, '钛酸锂电池', 180, 220, 0.83, 0.25, 580000, 3.1, 2.4, 2.1, 2.7, 30000, 30000, 3000, 0.55, 0.12, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (110, 'LG Chem LFP-190', '磷酸铁锂动力电池系统', 190000, '磷酸铁锂电池', 190, 215, 0.82, 0.26, 600000, 3.2, 2.5, 2.2, 2.8, 32000, 32000, 3200, 0.52, 0.13, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (111, 'AESC LFP-200', '磷酸铁锂动力电池系统', 200000, '磷酸铁锂电池', 200, 230, 0.8, 0.27, 650000, 3.3, 2.6, 2.3, 2.9, 34000, 34000, 3400, 0.5, 0.14, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (112, 'CATL LFP-110', '磷酸铁锂动力电池系统', 110000, '磷酸铁锂电池', 110, 205, 0.91, 0.16, 420000, 2.5, 1.8, 1.5, 2.1, 21000, 21000, 2100, 0.72, 0.11, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (113, 'LG Chem NCM-130', '三元锂动力电池系统', 130000, '三元锂电池', 130, 185, 0.87, 0.21, 470000, 2.6, 1.9, 1.6, 2.2, 23000, 23000, 2300, 0.68, 0.09, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (114, 'Panasonic NCA-140', '三元锂动力电池系统', 140000, '三元锂电池', 140, 180, 0.86, 0.22, 500000, 2.7, 2, 1.7, 2.3, 25000, 25000, 2500, 0.64, 0.08, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (115, 'BYD LFP-150', '磷酸铁锂动力电池系统', 150000, '磷酸铁锂电池', 150, 195, 0.88, 0.17, 500000, 2.8, 2.1, 1.8, 2.4, 25000, 25000, 2500, 0.63, 0.11, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (116, 'Samsung SDI NCM-160', '三元锂动力电池系统', 160000, '三元锂电池', 160, 190, 0.85, 0.23, 520000, 2.9, 2.2, 1.9, 2.5, 26000, 26000, 2600, 0.6, 0.1, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (117, 'AESC LMO-170', '锰酸锂动力电池系统', 170000, '锰酸锂电池', 170, 210, 0.84, 0.18, 550000, 3, 2.3, 2, 2.6, 28000, 28000, 2800, 0.58, 0.12, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (118, 'Guoxuan High-Power LFP-180', '磷酸铁锂动力电池系统', 180000, '磷酸铁锂电池', 180, 205, 0.83, 0.17, 580000, 3.1, 2.4, 2.1, 2.7, 30000, 30000, 3000, 0.55, 0.13, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (119, 'EnerDel NMC-190', '三元锂动力电池系统', 190000, '三元锂电池', 190, 200, 0.82, 0.25, 600000, 3.2, 2.5, 2.2, 2.8, 32000, 32000, 3200, 0.52, 0.14, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (120, 'Contemporary Amperex Technology (CATL) NCM-200', '三元锂动力电池系统', 200000, '三元锂电池', 200, 195, 0.81, 0.26, 620000, 3.3, 2.6, 2.3, 2.9, 34000, 34000, 3400, 0.5, 0.15, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (121, 'Toshiba SCiB-210', '钛酸锂动力电池系统', 210000, '钛酸锂电池', 210, 220, 0.8, 0.27, 650000, 3.4, 2.7, 2.4, 3, 36000, 36000, 3600, 0.48, 0.16, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (122, 'LG Chem LFP-220', '磷酸铁锂动力电池系统', 220000, '磷酸铁锂电池', 220, 215, 0.79, 0.28, 680000, 3.5, 2.8, 2.5, 3.1, 38000, 38000, 3800, 0.46, 0.17, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (123, 'Panasonic NCA-230', '三元锂动力电池系统', 230000, '三元锂电池', 230, 210, 0.78, 0.29, 700000, 3.6, 2.9, 2.6, 3.2, 40000, 40000, 4000, 0.44, 0.18, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (124, 'BYD LFP-240', '磷酸铁锂动力电池系统', 240000, '磷酸铁锂电池', 240, 205, 0.77, 0.3, 720000, 3.7, 3, 2.7, 3.3, 42000, 42000, 4200, 0.42, 0.19, 15, '内河、沿海', '单燃料', '货船、液货船、干散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `power_plant_table` VALUES (125, 'ABB Azipod D', '柴油-电动混合动力系统', 350000, '柴油', 1500, 220, 0.95, 800, 8000, 3.5, 2.5, 2, 5, 15000, 45000, 8000, 0.9, 0.25, 15, '内河、沿海、远洋', '单燃料', '邮轮、渡轮、油轮、散货船', '中型船舶、大型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (126, 'Wärtsilä HY', '柴油-电动混合动力系统', 280000, '柴油', 1000, 210, 0.94, 800, 7500, 3, 2, 1.8, 4.5, 14000, 40000, 7000, 0.88, 0.24, 14, '内河、沿海', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (127, 'MAN Energy Solutions ME-GI', 'LNG-电动混合动力系统', 450000, 'LNG和柴油', 1500, 180, 0.96, 300, 9000, 4, 2.5, 2.2, 6, 16000, 50000, 8500, 0.92, 0.2, 16, '内河、沿海、远洋', '双燃料', '集装箱船、油轮、散货船', '中型船舶、大型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (128, 'Wärtsilä LNG Hybrid', 'LNG-电动混合动力系统', 400000, 'LNG和柴油', 1200, 190, 0.95, 300, 8500, 3.5, 2.2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (129, 'Ballard Power Systems FCwave™', '燃料电池-电动混合动力系统', 250000, '氢气', 120, 500, 0.92, 1200, 5000, 2.5, 1.5, 1.2, 2, 10000, 30000, 5000, 0.72, 0.1, 10, '内河、沿海', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (130, 'Hyundai Heavy Industries H2X', '燃料电池-电动混合动力系统', 270000, '氢气', 150, 480, 0.93, 1200, 5500, 2.6, 1.6, 1.3, 2.2, 11000, 32000, 5500, 0.75, 0.09, 11, '内河、沿海、远洋', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (131, 'Siemens BlueDrive PlusC', '柴油-电动混合动力系统', 320000, '柴油', 1200, 215, 0.94, 800, 7800, 3.2, 2.2, 1.9, 4.8, 14500, 42000, 7500, 0.89, 0.24, 14, '内河、沿海', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (132, 'Schottel Rudderpropeller SRP 500 ECO-PRO', '柴油-电动混合动力系统', 290000, '柴油', 1000, 210, 0.93, 800, 7600, 3, 2, 1.8, 4.5, 14000, 40000, 7000, 0.88, 0.24, 14, '内河、沿海', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (133, 'Rolls-Royce Bergen C-Series Dual-Fuel', 'LNG-电动混合动力系统', 420000, 'LNG和柴油', 1200, 190, 0.95, 300, 8600, 3.6, 2.3, 2.1, 5.4, 15000, 46000, 8000, 0.91, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (134, 'Caterpillar 3512 Dual Fuel', 'LNG-电动混合动力系统', 400000, 'LNG和柴油', 1000, 200, 0.94, 300, 8200, 3.5, 2.2, 2, 5.2, 14500, 44000, 7500, 0.9, 0.22, 14, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (135, 'Cummins HyPM HDX', '燃料电池-电动混合动力系统', 260000, '氢气', 100, 520, 0.92, 1200, 4800, 2.4, 1.5, 1.2, 2.1, 10000, 31000, 5200, 0.73, 0.1, 10, '内河、沿海', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (136, 'Bosch PEM Fuel Cell System', '燃料电池-电动混合动力系统', 280000, '氢气', 120, 500, 0.93, 1200, 5200, 2.5, 1.6, 1.3, 2.3, 11000, 33000, 5500, 0.74, 0.1, 11, '内河、沿海', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (137, 'Caterpillar CAT 3512E Hybrid', '柴油-电动混合动力系统', 300000, '柴油', 1200, 210, 0.94, 800, 7600, 3, 2.2, 1.8, 4.5, 14000, 40000, 7000, 0.88, 0.24, 14, '内河、沿海', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (138, 'MTU Series 4000 Hybrid', '柴油-电动混合动力系统', 330000, '柴油', 1300, 215, 0.95, 800, 7800, 3.2, 2.3, 1.9, 4.8, 14500, 42000, 7500, 0.89, 0.24, 14, '内河、沿海', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (139, 'Wärtsilä 31DF', 'LNG-电动混合动力系统', 430000, 'LNG和柴油', 1200, 190, 0.95, 300, 8500, 3.5, 2.2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (140, 'MAN 21DF', 'LNG-电动混合动力系统', 410000, 'LNG和柴油', 1000, 200, 0.94, 300, 8200, 3.5, 2.2, 2, 5.2, 14500, 44000, 7500, 0.9, 0.22, 14, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (141, 'Bloom Energy Server', '燃料电池-电动混合动力系统', 270000, '氢气', 120, 500, 0.93, 1200, 5200, 2.5, 1.6, 1.3, 2.3, 11000, 33000, 5500, 0.74, 0.1, 11, '内河、沿海', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (142, 'Plug Power ProGen', '燃料电池-电动混合动力系统', 260000, '氢气', 100, 520, 0.92, 1200, 4800, 2.4, 1.5, 1.2, 2.1, 10000, 31000, 5200, 0.73, 0.1, 10, '内河、沿海', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (143, 'Cummins QSK95 Hybrid', '柴油-电动混合动力系统', 310000, '柴油', 1400, 210, 0.94, 800, 7700, 3.1, 2.2, 1.9, 4.6, 14500, 41000, 7200, 0.89, 0.24, 14, '内河、沿海', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (144, 'John Deere PowerTech 13.5L Hybrid', '柴油-电动混合动力系统', 300000, '柴油', 1200, 215, 0.93, 800, 7600, 3, 2.1, 1.8, 4.5, 14000, 40000, 7000, 0.88, 0.24, 14, '内河、沿海', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (145, 'Wärtsilä 34DF', 'LNG-电动混合动力系统', 420000, 'LNG和柴油', 1200, 190, 0.95, 300, 8500, 3.5, 2.2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (146, 'MAN 20V32/44DF', 'LNG-电动混合动力系统', 450000, 'LNG和柴油', 1500, 180, 0.96, 300, 9000, 4, 2.5, 2.2, 6, 16000, 50000, 8500, 0.92, 0.2, 16, '内河、沿海、远洋', '双燃料', '集装箱船、油轮、散货船', '大型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (147, 'Proton Motor Fuel Cell PM 120', '燃料电池-电动混合动力系统', 260000, '氢气', 120, 500, 0.92, 1200, 5000, 2.5, 1.5, 1.2, 2, 10000, 30000, 5000, 0.72, 0.1, 10, '内河、沿海', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (148, 'Toyota Mirai Fuel Cell Stack', '燃料电池-电动混合动力系统', 270000, '氢气', 150, 480, 0.93, 1200, 5500, 2.6, 1.6, 1.3, 2.2, 11000, 32000, 5500, 0.75, 0.09, 11, '内河、沿海、远洋', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (149, 'Kobelco S6D20A Hybrid', '柴油-电动混合动力系统', 290000, '柴油', 1100, 210, 0.93, 800, 7500, 3, 2.1, 1.8, 4.5, 14000, 40000, 7000, 0.88, 0.24, 14, '内河、沿海', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (150, 'FPT Industrial N67 Hybrid', '柴油-电动混合动力系统', 280000, '柴油', 1000, 215, 0.92, 800, 7400, 2.9, 2, 1.7, 4.4, 13500, 38000, 6800, 0.87, 0.24, 13, '内河、沿海', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (151, 'Wärtsilä 20DF', 'LNG-电动混合动力系统', 410000, 'LNG和柴油', 1000, 195, 0.94, 300, 8200, 3.4, 2.1, 1.9, 5.2, 14500, 44000, 7500, 0.9, 0.21, 14, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (152, 'MAN 175D', 'LNG-电动混合动力系统', 400000, 'LNG和柴油', 1200, 190, 0.95, 300, 8400, 3.5, 2.2, 2, 5.3, 15000, 45000, 8000, 0.91, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (153, 'Ballard FCmove™-HD', '燃料电池-电动混合动力系统', 250000, '氢气', 120, 500, 0.92, 1200, 5000, 2.5, 1.5, 1.2, 2, 10000, 30000, 5000, 0.72, 0.1, 10, '内河、沿海', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (154, 'Hyundai Fuel Cell System', '燃料电池-电动混合动力系统', 270000, '氢气', 150, 480, 0.93, 1200, 5500, 2.6, 1.6, 1.3, 2.2, 11000, 32000, 5500, 0.75, 0.09, 11, '内河、沿海、远洋', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (155, 'Wärtsilä-34DF-Hybrid', '柴油-LNG-电动混合动力系统', 450000, '柴油和LNG和电力', 1200, 190, 0.95, 300, 8500, 3.5, 2.2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (156, 'Wärtsilä-35DF-Hybrid', '柴油-LNG-电动混合动力系统', 450001, '柴油和LNG和电力', 1200, 190, 0.95, 800, 8500, 3.5, 2.2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (157, 'MAN-175D-Hybrid', '柴油-LNG-电动混合动力系统', 460000, '柴油和LNG和电力', 1300, 185, 0.96, 300, 8600, 3.6, 2.3, 2.1, 5.6, 15500, 47000, 8500, 0.91, 0.2, 16, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (158, 'Caterpillar-3512DF-Hybrid', '柴油-LNG-电动混合动力系统', 430000, '柴油和LNG和电力', 1200, 195, 0.95, 300, 8400, 3.5, 2.2, 2, 5.4, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (159, 'Cummins-QSK60DF-Hybrid', '柴油-LNG-电动混合动力系统', 440000, '柴油和LNG和电力', 1300, 190, 0.95, 300, 8500, 3.6, 2.3, 2.1, 5.5, 15500, 46000, 8200, 0.91, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (160, 'Rolls-Royce-Bergen-B35:40-Hybrid', '柴油-LNG-电动混合动力系统', 470000, '柴油和LNG和电力', 1400, 180, 0.96, 300, 8700, 3.7, 2.4, 2.2, 5.8, 16000, 48000, 8500, 0.92, 0.2, 16, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (161, 'MTU-4000-M65L-Hybrid', '柴油-LNG-电动混合动力系统', 460000, '柴油和LNG和电力', 1300, 185, 0.95, 300, 8600, 3.6, 2.3, 2.1, 5.6, 15500, 47000, 8200, 0.91, 0.21, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (162, 'MAN-12V28/33DF-Hybrid', '柴油-LNG-电动混合动力系统', 480000, '柴油和LNG和电力', 1500, 175, 0.97, 300, 8800, 3.8, 2.5, 2.3, 6, 16500, 50000, 8500, 0.93, 0.19, 16, '内河、沿海、远洋', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (163, 'Caterpillar-3516DF-Hybrid', '柴油-LNG-电动混合动力系统', 450000, '柴油和LNG和电力', 1400, 180, 0.95, 300, 8500, 3.7, 2.4, 2.2, 5.8, 15500, 47000, 8300, 0.92, 0.2, 15, '内河、沿海', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `power_plant_table` VALUES (164, 'Cummins-QSK95DF-Hybrid', '柴油-LNG-电动混合动力系统', 470000, '柴油和LNG和电力', 1600, 175, 0.96, 300, 8700, 3.8, 2.5, 2.3, 6, 16000, 48000, 8500, 0.92, 0.19, 16, '内河、沿海、远洋', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');

-- ----------------------------
-- Table structure for power_system
-- ----------------------------
DROP TABLE IF EXISTS `power_system`;
CREATE TABLE `power_system`  (
  `Sys_id` bigint NOT NULL AUTO_INCREMENT COMMENT 'PK',
  `MainEngine` bigint NOT NULL COMMENT '主机-FK',
  `AuxiliaryUnit1` bigint NOT NULL COMMENT '副机1-FK',
  `AuxiliaryUnit2` bigint NULL DEFAULT NULL COMMENT '副机2-FK',
  `AuxiliaryUnit3` bigint NULL DEFAULT NULL COMMENT '副机3-FK',
  `AuxiliaryUnit4` bigint NULL DEFAULT NULL COMMENT '副机4-FK',
  `AuxiliaryUnit5` bigint NULL DEFAULT NULL COMMENT '副机5-FK',
  `AuxiliaryUnit6` bigint NULL DEFAULT NULL COMMENT '副机6-FK',
  `Shafting` bigint NOT NULL COMMENT '轴系-FK',
  `ApplicableWaterArea` bigint NOT NULL COMMENT '适用水域-FK',
  `InnovativeEnergyEfficiencyPower` decimal(7, 2) NOT NULL COMMENT '创新能效功率-单位：KW',
  `CarbonIntensity` int NOT NULL COMMENT '碳强度-FK',
  `OverallPower` decimal(6, 2) NOT NULL COMMENT '总功率-单位：KW',
  `DynamicType` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '动力形式：柴电/混合/混合/透平',
  `PowerSystemType` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '动力系统类型',
  PRIMARY KEY (`Sys_id`) USING BTREE,
  UNIQUE INDEX `PowerSystem_un`(`Sys_id` ASC) USING BTREE,
  INDEX `power_system_FK`(`MainEngine` ASC) USING BTREE,
  INDEX `power_system_FK_1`(`AuxiliaryUnit1` ASC) USING BTREE,
  INDEX `power_system_FK_2`(`AuxiliaryUnit2` ASC) USING BTREE,
  INDEX `power_system_FK_3`(`AuxiliaryUnit3` ASC) USING BTREE,
  INDEX `power_system_FK_4`(`AuxiliaryUnit4` ASC) USING BTREE,
  INDEX `power_system_FK_5`(`AuxiliaryUnit5` ASC) USING BTREE,
  INDEX `power_system_FK_6`(`AuxiliaryUnit6` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '动力系统表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of power_system
-- ----------------------------
INSERT INTO `power_system` VALUES (1, 11, 11, 11, 11, 11, 11, 11, 555, 255, 744.76, 397, 396.34, 'JMuDzHLHAV', '3K3K27uwYd');
INSERT INTO `power_system` VALUES (2, 3, 7, 7, 7, 7, 7, 7, 589, 394, 72.50, 754, 511.51, 'POoCWrVQ0s', 'Lqpoqwdzwp');
INSERT INTO `power_system` VALUES (3, 3, 5, 5, 5, 5, 5, 5, 665, 144, 638.11, 490, 884.83, '8ih9KoiS5a', 'UtByugsZEO');
INSERT INTO `power_system` VALUES (4, 8, 8, 8, 8, 8, 8, 8, 108, 314, 524.16, 579, 57.73, '8JwtmoQDkA', 'iGfDM5IZza');
INSERT INTO `power_system` VALUES (5, 7, 2, 2, 2, 2, 2, 2, 607, 757, 824.66, 85, 296.27, 'SHMb9MCK2r', 'UgasANAThl');
INSERT INTO `power_system` VALUES (6, 10, 3, 3, 3, 3, 3, 3, 959, 576, 143.67, 619, 325.85, 'apSFTDDE6Q', 'OXcjLfRB6A');
INSERT INTO `power_system` VALUES (7, 11, 2, 2, 2, 2, 2, 2, 533, 619, 27.04, 90, 526.97, 'OIY9fxX1eQ', 'L4vqFSGjIU');
INSERT INTO `power_system` VALUES (8, 2, 2, 2, 2, 2, 2, 2, 35, 815, 284.80, 909, 179.13, 'SIkPrFXiXx', 'AHYf1RkwTY');
INSERT INTO `power_system` VALUES (9, 6, 1, 1, 1, 1, 1, 1, 11, 931, 716.13, 905, 978.81, '3Jf6LNnPux', 'CZDiu89Xc4');
INSERT INTO `power_system` VALUES (10, 7, 11, 11, 11, 11, 11, 11, 185, 41, 861.97, 644, 701.26, 'yASk0mFa6y', 'SBGF4UEQGg');
INSERT INTO `power_system` VALUES (11, 3, 1, 1, 1, 1, 1, 1, 697, 393, 762.57, 518, 614.82, 'WXmdTekE7f', 'O2NNnkiaVb');

-- ----------------------------
-- Table structure for power_system_fault
-- ----------------------------
DROP TABLE IF EXISTS `power_system_fault`;
CREATE TABLE `power_system_fault`  (
  `PS_fault_ID` bigint NOT NULL AUTO_INCREMENT,
  `FaultInformation` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '故障信息',
  `Importance` int NOT NULL COMMENT '重要性',
  `PS_Module_ID` bigint NOT NULL,
  PRIMARY KEY (`PS_fault_ID`) USING BTREE,
  INDEX `power_system_fault_FK`(`PS_Module_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 366 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '动力系统故障表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of power_system_fault
-- ----------------------------
INSERT INTO `power_system_fault` VALUES (1, '发动机进口燃油压力降低', 0, 1);
INSERT INTO `power_system_fault` VALUES (2, '发动机进口燃油粘度变化', 0, 1);
INSERT INTO `power_system_fault` VALUES (3, '雾化燃烧不良', 0, 1);
INSERT INTO `power_system_fault` VALUES (4, '燃烧提前', 0, 1);
INSERT INTO `power_system_fault` VALUES (5, '燃烧延迟', 0, 1);
INSERT INTO `power_system_fault` VALUES (6, '喷油量减少', 0, 1);
INSERT INTO `power_system_fault` VALUES (7, '喷油过早', 0, 1);
INSERT INTO `power_system_fault` VALUES (8, '喷油过晚', 0, 1);
INSERT INTO `power_system_fault` VALUES (9, '喷孔堵塞', 0, 1);
INSERT INTO `power_system_fault` VALUES (10, '喷孔磨损', 0, 1);
INSERT INTO `power_system_fault` VALUES (11, '发动机进口滑油温度升高', 0, 2);
INSERT INTO `power_system_fault` VALUES (12, '发动机进口滑油压力下降', 0, 2);
INSERT INTO `power_system_fault` VALUES (13, '发动机进口滑油压力升高', 0, 2);
INSERT INTO `power_system_fault` VALUES (14, '发动机进口水温上升', 0, 3);
INSERT INTO `power_system_fault` VALUES (15, '喷油器冷却淡水系统压力降低', 0, 3);
INSERT INTO `power_system_fault` VALUES (16, '喷油器冷却淡水系统水耗量高于正常耗量', 0, 3);
INSERT INTO `power_system_fault` VALUES (17, '喷油器冷却淡水系统水箱水位升高', 0, 3);
INSERT INTO `power_system_fault` VALUES (18, '发动机出口高温淡水温度升高', 0, 3);
INSERT INTO `power_system_fault` VALUES (19, '发动机出口高温淡水温度降低', 0, 3);
INSERT INTO `power_system_fault` VALUES (20, '发动机进口高温淡水压力降低', 0, 3);
INSERT INTO `power_system_fault` VALUES (21, '高低温淡水系统水耗量高于正常耗量', 0, 3);
INSERT INTO `power_system_fault` VALUES (22, '海水冷却器低温淡水出口温度升高', 0, 3);
INSERT INTO `power_system_fault` VALUES (23, '海水冷却器低温淡水出口温度降低', 0, 3);
INSERT INTO `power_system_fault` VALUES (24, '滑油冷却器低温淡水出口温度升高', 0, 3);
INSERT INTO `power_system_fault` VALUES (25, '滑油冷却器低温淡水出口温度降低', 0, 3);
INSERT INTO `power_system_fault` VALUES (26, '空气冷却器低温淡水出口温度升高', 0, 3);
INSERT INTO `power_system_fault` VALUES (27, '空气冷却器低温淡水出口温度降低', 0, 3);
INSERT INTO `power_system_fault` VALUES (28, '低温淡水冷却器或滑油冷却器出口处海水温度升高', 0, 3);
INSERT INTO `power_system_fault` VALUES (29, '低温淡水冷却器或滑油冷却器出口处海水温度降低', 0, 3);
INSERT INTO `power_system_fault` VALUES (30, '海水压力降低', 0, 3);
INSERT INTO `power_system_fault` VALUES (31, '负荷相同情况下发动机进口空气压力高于正常值', 0, 4);
INSERT INTO `power_system_fault` VALUES (32, '负荷相同情况下发动机进口空气压力低于正常值', 0, 4);
INSERT INTO `power_system_fault` VALUES (33, '发动机进口空气温度高于正常值', 0, 4);
INSERT INTO `power_system_fault` VALUES (34, '某气缸排气温度不正常升高', 0, 4);
INSERT INTO `power_system_fault` VALUES (35, '所有气缸排气温度升高', 0, 4);
INSERT INTO `power_system_fault` VALUES (36, '某气缸排气温度持续下降', 0, 4);
INSERT INTO `power_system_fault` VALUES (37, '某气缸排气温度急剧下降', 0, 4);
INSERT INTO `power_system_fault` VALUES (38, '所有气缸排气温度下降', 0, 4);
INSERT INTO `power_system_fault` VALUES (39, '发动机不过载时排气消音器出口处冒黑烟', 0, 4);
INSERT INTO `power_system_fault` VALUES (40, '排气消音器出口处冒黑烟', 0, 4);
INSERT INTO `power_system_fault` VALUES (41, '中冷器效率降低', 0, 4);
INSERT INTO `power_system_fault` VALUES (42, '压气机效率降低', 0, 4);
INSERT INTO `power_system_fault` VALUES (43, '增压器效率低下', 0, 4);
INSERT INTO `power_system_fault` VALUES (44, '涡轮增压器漏油', 0, 4);
INSERT INTO `power_system_fault` VALUES (45, '涡轮增压器浪涌', 0, 4);
INSERT INTO `power_system_fault` VALUES (46, '涡轮增压器高温', 0, 4);
INSERT INTO `power_system_fault` VALUES (47, '涡轮增压器异常震动', 0, 4);
INSERT INTO `power_system_fault` VALUES (48, '涡轮增压器高压', 0, 4);
INSERT INTO `power_system_fault` VALUES (49, '涡轮增压器压力不足', 0, 4);
INSERT INTO `power_system_fault` VALUES (50, 'A、B排增压器转速测量值有差异', 0, 4);
INSERT INTO `power_system_fault` VALUES (51, '机侧屏上显示“STC”故障', 0, 4);
INSERT INTO `power_system_fault` VALUES (52, '单个轴承温度缓慢上升或下降', 0, 5);
INSERT INTO `power_system_fault` VALUES (53, '所有主轴承温度升高', 0, 5);
INSERT INTO `power_system_fault` VALUES (54, '单个主轴承温度急剧上升且安全装置自动停车', 0, 5);
INSERT INTO `power_system_fault` VALUES (55, '负荷不变时曲柄箱内压力逐渐升高', 0, 5);
INSERT INTO `power_system_fault` VALUES (56, '曲柄箱内压力迅速升高', 0, 5);
INSERT INTO `power_system_fault` VALUES (57, '汽缸盖漏水', 0, 5);
INSERT INTO `power_system_fault` VALUES (58, '汽缸盖进气阀泄露', 0, 5);
INSERT INTO `power_system_fault` VALUES (59, '汽缸盖进气阀提前关闭', 0, 5);
INSERT INTO `power_system_fault` VALUES (60, '单个轴承温度缓慢上升或下降', 0, 5);
INSERT INTO `power_system_fault` VALUES (61, '电极水淹', 0, 6);
INSERT INTO `power_system_fault` VALUES (62, '双极板导电性变差', 0, 6);
INSERT INTO `power_system_fault` VALUES (63, '过载严重', 0, 6);
INSERT INTO `power_system_fault` VALUES (64, '供电电路故障', 0, 6);
INSERT INTO `power_system_fault` VALUES (65, '膜水淹', 0, 6);
INSERT INTO `power_system_fault` VALUES (66, '长期置放电堆渗水', 0, 6);
INSERT INTO `power_system_fault` VALUES (67, '催化剂性能衰减', 0, 6);
INSERT INTO `power_system_fault` VALUES (68, '总电流传感器故障', 0, 6);
INSERT INTO `power_system_fault` VALUES (69, '总电压传感器故障', 0, 6);
INSERT INTO `power_system_fault` VALUES (70, '出堆温度传感器故障', 0, 6);
INSERT INTO `power_system_fault` VALUES (71, '出堆温度传感器输出端接线松动', 0, 6);
INSERT INTO `power_system_fault` VALUES (72, '总电压传感器供电端，输出端接线松动', 0, 6);
INSERT INTO `power_system_fault` VALUES (73, '总电流传感器供电端，输出端接线松动', 0, 6);
INSERT INTO `power_system_fault` VALUES (74, '氢源不足', 0, 8);
INSERT INTO `power_system_fault` VALUES (75, '氢气阀机械故障', 0, 8);
INSERT INTO `power_system_fault` VALUES (76, '进堆氢气管道泄露', 0, 8);
INSERT INTO `power_system_fault` VALUES (77, '氢气阀控制电路故障', 0, 8);
INSERT INTO `power_system_fault` VALUES (78, '氢气循环泵机械故障', 0, 8);
INSERT INTO `power_system_fault` VALUES (79, '氢气循环泵控制器故障', 0, 8);
INSERT INTO `power_system_fault` VALUES (80, '氢气高压压力传感器故障', 0, 8);
INSERT INTO `power_system_fault` VALUES (81, '氢气高压压力传感器接线不可靠', 0, 8);
INSERT INTO `power_system_fault` VALUES (82, '氢气阀破裂', 0, 8);
INSERT INTO `power_system_fault` VALUES (83, '氢气循环泵管道破裂', 0, 8);
INSERT INTO `power_system_fault` VALUES (84, '氢气阀接口处漏气', 0, 8);
INSERT INTO `power_system_fault` VALUES (85, '氢气循环泵控制电路故障', 0, 8);
INSERT INTO `power_system_fault` VALUES (86, '尾气阀常开', 0, 8);
INSERT INTO `power_system_fault` VALUES (87, '气水分离器漏水', 0, 8);
INSERT INTO `power_system_fault` VALUES (88, '减压阀破裂', 0, 8);
INSERT INTO `power_system_fault` VALUES (89, '进堆空气管道堵塞', 0, 9);
INSERT INTO `power_system_fault` VALUES (90, '空气过滤器过滤效果差', 0, 9);
INSERT INTO `power_system_fault` VALUES (91, '空气过滤器堵塞', 0, 9);
INSERT INTO `power_system_fault` VALUES (92, '进堆空气管道漏气', 0, 9);
INSERT INTO `power_system_fault` VALUES (93, '循环水位传感器故障', 0, 10);
INSERT INTO `power_system_fault` VALUES (94, '循环水位传感器接线不可靠', 0, 10);
INSERT INTO `power_system_fault` VALUES (95, '循环水电导率偏高', 0, 10);
INSERT INTO `power_system_fault` VALUES (96, '循环水泵机械故障', 0, 10);
INSERT INTO `power_system_fault` VALUES (97, '循环水泵控制电路故障', 0, 10);
INSERT INTO `power_system_fault` VALUES (98, '循环水泵控制端接线松动', 0, 10);
INSERT INTO `power_system_fault` VALUES (99, '循环水泵供电开关故障', 0, 10);
INSERT INTO `power_system_fault` VALUES (100, '循环水管道泄漏', 0, 10);
INSERT INTO `power_system_fault` VALUES (101, '冷却风扇机械故障', 0, 10);
INSERT INTO `power_system_fault` VALUES (102, '冷却风扇控制电路故障', 0, 10);
INSERT INTO `power_system_fault` VALUES (103, '水箱漏水', 0, 10);
INSERT INTO `power_system_fault` VALUES (104, '烩轮电机故障', 0, 10);
INSERT INTO `power_system_fault` VALUES (105, '烩轮微孔陶瓷材料破损', 0, 10);
INSERT INTO `power_system_fault` VALUES (106, '烩轮转速偏低', 0, 10);
INSERT INTO `power_system_fault` VALUES (107, '电机绝缘电阻过低', 0, 11);
INSERT INTO `power_system_fault` VALUES (108, '定子匝间短路', 0, 11);
INSERT INTO `power_system_fault` VALUES (109, '定子铁心短路', 0, 11);
INSERT INTO `power_system_fault` VALUES (110, '定子绕组三相不平衡', 0, 11);
INSERT INTO `power_system_fault` VALUES (111, '电机缺相运行', 0, 11);
INSERT INTO `power_system_fault` VALUES (112, '电机过载，甚至过流', 0, 11);
INSERT INTO `power_system_fault` VALUES (113, '电机温度过高', 0, 11);
INSERT INTO `power_system_fault` VALUES (116, '主回路高压直流母线过压', 0, 12);
INSERT INTO `power_system_fault` VALUES (117, '主回路高压直流母线欠压', 0, 12);
INSERT INTO `power_system_fault` VALUES (118, '主回路高压直流母线过流', 0, 12);
INSERT INTO `power_system_fault` VALUES (119, '主回路逆变器温度过高', 0, 12);
INSERT INTO `power_system_fault` VALUES (120, '高压线路系统预充电失败', 0, 12);
INSERT INTO `power_system_fault` VALUES (121, '高压线路系统高压互锁异常', 0, 12);
INSERT INTO `power_system_fault` VALUES (122, '高压线路系统碰撞开关异常', 0, 12);
INSERT INTO `power_system_fault` VALUES (123, '高压线路系统主接触器粘连故障', 0, 12);
INSERT INTO `power_system_fault` VALUES (124, '锂电池单体电压过高', 0, 13);
INSERT INTO `power_system_fault` VALUES (125, '锂电池单体电压过低', 0, 13);
INSERT INTO `power_system_fault` VALUES (126, '锂电池单体温度过高', 0, 13);
INSERT INTO `power_system_fault` VALUES (127, '锂电池单体温度过低', 0, 13);
INSERT INTO `power_system_fault` VALUES (128, '锂电池充电电流过大', 0, 13);
INSERT INTO `power_system_fault` VALUES (129, '锂电池放电电流过大', 0, 13);
INSERT INTO `power_system_fault` VALUES (130, '无曲轴信号故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (131, '曲轴信号异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (132, '无凸轮信号故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (133, '凸轮信号异常故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (134, '无凸轮同步信号故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (135, '凸轮信号相位差超下限', 0, 5);
INSERT INTO `power_system_fault` VALUES (136, '凸轮信号相位差超上限', 0, 5);
INSERT INTO `power_system_fault` VALUES (137, '凸轮轴机械驱动链故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (138, 'PCV阀1两端短路', 0, 5);
INSERT INTO `power_system_fault` VALUES (139, 'PCV阀1开路', 0, 5);
INSERT INTO `power_system_fault` VALUES (140, 'PCV阀1对地短路', 0, 5);
INSERT INTO `power_system_fault` VALUES (141, 'PCV阀1对电源短路', 0, 5);
INSERT INTO `power_system_fault` VALUES (142, 'PCV阀2两端短路', 0, 5);
INSERT INTO `power_system_fault` VALUES (143, 'PCV阀2开路', 0, 5);
INSERT INTO `power_system_fault` VALUES (144, 'PCV阀2对地短路', 0, 5);
INSERT INTO `power_system_fault` VALUES (145, 'PCV阀2对电源短路', 0, 5);
INSERT INTO `power_system_fault` VALUES (146, '废气旁通阀硬件驱动电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (147, '外部传感器5V电源1异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (148, '外部传感器5V电源2异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (149, '外部传感器5V电源3异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (150, '内部12V电源异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (151, '蓄电池电压超上限', 0, 5);
INSERT INTO `power_system_fault` VALUES (152, '蓄电池电压超下限', 0, 5);
INSERT INTO `power_system_fault` VALUES (153, 'ECU内温传感器对电源短路', 0, 5);
INSERT INTO `power_system_fault` VALUES (154, 'ECU内温传感器对地短路', 0, 5);
INSERT INTO `power_system_fault` VALUES (155, 'ECU内温传感器异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (156, '大气压力传感器对电源短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (157, '大气压力传感器对地短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (158, '主油门参考电源超上限', 0, 5);
INSERT INTO `power_system_fault` VALUES (159, '主油门参考电源超下限', 0, 5);
INSERT INTO `power_system_fault` VALUES (160, '主油门A信号超上限', 0, 5);
INSERT INTO `power_system_fault` VALUES (161, '主油门A信号超下限', 0, 5);
INSERT INTO `power_system_fault` VALUES (162, '主油门B信号超上限', 0, 5);
INSERT INTO `power_system_fault` VALUES (163, '主油门B信号超下限', 0, 5);
INSERT INTO `power_system_fault` VALUES (164, '主油门AB信号合理性故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (165, '远程油门参考电源超上限', 0, 5);
INSERT INTO `power_system_fault` VALUES (166, '远程油门参考电源超下限', 0, 5);
INSERT INTO `power_system_fault` VALUES (167, '远程油门A信号超上限', 0, 5);
INSERT INTO `power_system_fault` VALUES (168, '远程油门A信号超下限', 0, 5);
INSERT INTO `power_system_fault` VALUES (169, '远程油门B信号超上限', 0, 5);
INSERT INTO `power_system_fault` VALUES (170, '远程油门B信号超下限', 0, 5);
INSERT INTO `power_system_fault` VALUES (171, '远程油门AB信号合理性故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (172, '中冷后温传感器对电源短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (173, '中冷后温传感器对地短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (174, '中冷后温传感器温度异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (175, '增压压力传感器对电源短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (176, '增压压力传感器对地短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (177, '增压压力传感器信号异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (178, '水温传感器对电源短路', 0, 3);
INSERT INTO `power_system_fault` VALUES (179, '水温传感器对地短路', 0, 3);
INSERT INTO `power_system_fault` VALUES (180, '水温传感器信号异常', 0, 3);
INSERT INTO `power_system_fault` VALUES (181, '燃油温传感器对电源短路', 0, 1);
INSERT INTO `power_system_fault` VALUES (182, '燃油温传感器对地短路', 0, 1);
INSERT INTO `power_system_fault` VALUES (183, '燃油温传感器信号异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (184, '机油压力传感器对电源短路', 0, 2);
INSERT INTO `power_system_fault` VALUES (185, '机油压力传感器对地短路', 0, 2);
INSERT INTO `power_system_fault` VALUES (186, '机油压力传感器压力太高', 0, 2);
INSERT INTO `power_system_fault` VALUES (187, '机油压力传感器压力太高', 0, 2);
INSERT INTO `power_system_fault` VALUES (188, '轨压传感器对电源短路', 0, 1);
INSERT INTO `power_system_fault` VALUES (189, '轨压传感器对地短路', 0, 1);
INSERT INTO `power_system_fault` VALUES (190, '轨压传感器电压零点漂移', 0, 1);
INSERT INTO `power_system_fault` VALUES (191, 'EGR阀驱动电路电压异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (192, 'EGR阀驱动电路温度过高', 0, 4);
INSERT INTO `power_system_fault` VALUES (193, 'EGR阀驱动开路', 0, 4);
INSERT INTO `power_system_fault` VALUES (194, 'EGR阀驱动对地短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (195, 'EGR阀驱动对电源短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (196, 'EGR位置传感器对电源短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (197, 'EGR位置传感器对地短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (198, 'EGR阀卡死在全开位置', 0, 4);
INSERT INTO `power_system_fault` VALUES (199, 'EGR阀卡死在全关位置', 0, 4);
INSERT INTO `power_system_fault` VALUES (200, 'EGR控制正偏差超出上限故障', 0, 4);
INSERT INTO `power_system_fault` VALUES (201, 'EGR控制负偏差超出下限故障', 0, 4);
INSERT INTO `power_system_fault` VALUES (202, 'EGR控制开度实际值小于设定值', 0, 4);
INSERT INTO `power_system_fault` VALUES (203, 'EGR控制开度实际值大于设定值', 0, 4);
INSERT INTO `power_system_fault` VALUES (204, 'EGR控制负偏差超出下限故障', 0, 4);
INSERT INTO `power_system_fault` VALUES (205, 'EGR控制负偏差超出下限故障', 0, 4);
INSERT INTO `power_system_fault` VALUES (206, 'EGR控制负偏差超出下限故障', 0, 4);
INSERT INTO `power_system_fault` VALUES (207, '压差传感器对电源短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (208, '压差传感器对地短路', 0, 4);
INSERT INTO `power_system_fault` VALUES (209, 'POC系统堵塞', 0, 5);
INSERT INTO `power_system_fault` VALUES (210, 'POC系统移除', 0, 5);
INSERT INTO `power_system_fault` VALUES (211, 'MAF质量传感器硬件信号故障', 0, 4);
INSERT INTO `power_system_fault` VALUES (212, 'MAF质量传感器信号周期异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (213, 'MAF质量传感器质量流量异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (214, 'MAF进气温度传感器硬件信号故障', 0, 4);
INSERT INTO `power_system_fault` VALUES (215, 'MAF进气温度信号信号占空比异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (216, 'MAF进气温度信号异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (217, '轨压控制正偏差超上限', 0, 1);
INSERT INTO `power_system_fault` VALUES (218, '轨压控制负偏差超下限', 0, 1);
INSERT INTO `power_system_fault` VALUES (219, '轨压波动超限值', 0, 1);
INSERT INTO `power_system_fault` VALUES (220, '轨压超最低限值', 0, 1);
INSERT INTO `power_system_fault` VALUES (221, '轨压超最大限值', 0, 1);
INSERT INTO `power_system_fault` VALUES (222, '上电开关电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (223, '离合器开关故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (224, '刹车开关A开关故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (225, '刹车开关B开关故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (226, '刹车开关AB相关性故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (227, '档位开关异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (228, '主继电器不能断电故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (229, '排气制动控制继电器硬件电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (230, '预热加热继电器硬件电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (231, '预热喷射继电器硬件电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (232, '空调控制继电器硬件电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (233, '起动控制继电器硬件电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (234, '故障指示灯硬件电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (235, '服务指示灯硬件电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (236, 'Nox排放超过5g/Kw.h', 0, 4);
INSERT INTO `power_system_fault` VALUES (237, 'Nox排放超过7g/Kw.h', 0, 4);
INSERT INTO `power_system_fault` VALUES (238, '无船速信号', 0, 5);
INSERT INTO `power_system_fault` VALUES (239, '船速信号异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (240, '预热指示灯硬件电路故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (241, '高水温指示灯硬件电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (242, '风扇转速信号丢失', 0, 5);
INSERT INTO `power_system_fault` VALUES (243, '缸内制动硬件电路故障', 0, 5);
INSERT INTO `power_system_fault` VALUES (244, '高温水报警', 0, 5);
INSERT INTO `power_system_fault` VALUES (245, '油水分离报警', 0, 5);
INSERT INTO `power_system_fault` VALUES (246, '断油继电器电路异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (247, '总管排温1传感器信号断线', 0, 4);
INSERT INTO `power_system_fault` VALUES (248, '总管排温1传感器信号异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (249, '总管排温2传感器信号断线', 0, 4);
INSERT INTO `power_system_fault` VALUES (250, '总管排温2传感器信号异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (251, '燃油压力传感器信号断线', 0, 1);
INSERT INTO `power_system_fault` VALUES (252, '燃油压力传感器信号异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (253, '机油温度传感器信号断线', 0, 2);
INSERT INTO `power_system_fault` VALUES (254, '机油温度传感器信号异常', 0, 2);
INSERT INTO `power_system_fault` VALUES (255, '发动机转速超限值', 0, 5);
INSERT INTO `power_system_fault` VALUES (256, '发动机转速波动异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (257, '发动机转速降低异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (258, '发动机扭矩超限值', 0, 5);
INSERT INTO `power_system_fault` VALUES (259, '发动机扭矩波动异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (260, '发动机需求扭矩异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (261, '发动机振动超限值', 0, 5);
INSERT INTO `power_system_fault` VALUES (262, '发动机燃烧声音异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (263, '发动机异常振动', 0, 5);
INSERT INTO `power_system_fault` VALUES (264, 'PID输出扭矩异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (265, '目标怠速异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (266, '目标转速异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (267, '摩擦扭矩异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (268, '发动机需求油量异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (269, '蓄电池电压异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (270, '提前角异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (271, '燃油温度异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (272, '出水温异常', 0, 3);
INSERT INTO `power_system_fault` VALUES (273, '中冷后进气温度异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (274, '喷油脉宽异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (275, '凸轮同步沿监控的曲轴转角异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (276, '滤后机油压力异常', 0, 2);
INSERT INTO `power_system_fault` VALUES (277, '滤前机油压力异常', 0, 2);
INSERT INTO `power_system_fault` VALUES (278, '中冷后压异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (279, '燃油滤后压力异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (280, '高温进水温异常', 0, 3);
INSERT INTO `power_system_fault` VALUES (281, '中冷气进水温异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (282, '增压机油压力异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (283, '淡水进机压力异常', 0, 3);
INSERT INTO `power_system_fault` VALUES (284, '海水进机压力异常', 0, 3);
INSERT INTO `power_system_fault` VALUES (285, '机油温异常', 0, 2);
INSERT INTO `power_system_fault` VALUES (286, '扭矩限制状态异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (287, '最大扭矩限制异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (288, '最大油量限制异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (289, '扭矩限制异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (290, '钥匙开关状态异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (291, '紧急停机开关异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (292, '转速递增开关异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (293, '转速递减开关异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (294, '起动开关状态异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (295, '停机开关状态异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (296, '出水温传感器输入电压异常', 0, 3);
INSERT INTO `power_system_fault` VALUES (297, '中冷后进气温传感器输入电压异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (298, '机油温传感器输入电压异常', 0, 2);
INSERT INTO `power_system_fault` VALUES (299, '滤后机油压力传感器输入电压异常', 0, 2);
INSERT INTO `power_system_fault` VALUES (300, '滤前机油压力传感器输入电压异常', 0, 2);
INSERT INTO `power_system_fault` VALUES (301, '中冷后气压传感器输入电压异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (302, '中冷器进水温传感器输入电压异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (303, '燃油温传感器输入电压异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (304, '燃油压力传感器输入电压异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (305, '增压器机油压传感器输入电压异常', 0, 4);
INSERT INTO `power_system_fault` VALUES (306, '高温进水温传感器输入电压异常', 0, 3);
INSERT INTO `power_system_fault` VALUES (307, '淡水压力传感器输入电压异常', 0, 3);
INSERT INTO `power_system_fault` VALUES (308, '海水压力传感器输入电压异常', 0, 3);
INSERT INTO `power_system_fault` VALUES (309, '冒烟限制油量异常', 0, 5);
INSERT INTO `power_system_fault` VALUES (310, '喷油器不喷油', 0, 1);
INSERT INTO `power_system_fault` VALUES (311, '喷油器电磁阀通电异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (312, '喷油器喷油量波动异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (313, '喷油器持续喷油异常', 0, 1);
INSERT INTO `power_system_fault` VALUES (314, '喷油阀第n缸两端开路', 0, 1);
INSERT INTO `power_system_fault` VALUES (315, '喷油阀第n缸两端短路', 0, 1);
INSERT INTO `power_system_fault` VALUES (316, '喷油阀第n缸对地短路', 0, 1);
INSERT INTO `power_system_fault` VALUES (317, '喷油阀第n缸对电源短路', 0, 1);
INSERT INTO `power_system_fault` VALUES (318, '喷油阀第n缸阻抗超限', 0, 1);
INSERT INTO `power_system_fault` VALUES (319, '第n缸缸压传感器信号断线', 0, 1);
INSERT INTO `power_system_fault` VALUES (320, '涡轮增压器转速超限', 0, 4);
INSERT INTO `power_system_fault` VALUES (321, '涡轮增压器失速', 0, 4);
INSERT INTO `power_system_fault` VALUES (322, '排气总管温度超限', 0, 4);
INSERT INTO `power_system_fault` VALUES (323, '第n缸燃烧爆压超限', 0, 1);
INSERT INTO `power_system_fault` VALUES (324, '氧传感器信号断线', 0, 9);
INSERT INTO `power_system_fault` VALUES (325, '燃料储罐入口阀泄露', 0, 8);
INSERT INTO `power_system_fault` VALUES (326, '燃料储罐出口阀泄露', 0, 8);
INSERT INTO `power_system_fault` VALUES (327, '燃料储罐壁面泄露', 0, 8);
INSERT INTO `power_system_fault` VALUES (328, '燃料储罐温度超限', 0, 8);
INSERT INTO `power_system_fault` VALUES (329, '燃料储罐压力超限', 0, 8);
INSERT INTO `power_system_fault` VALUES (330, '燃料储罐压力传感器信号断线', 0, 8);
INSERT INTO `power_system_fault` VALUES (331, '燃料储罐温度传感器信号断线', 0, 8);
INSERT INTO `power_system_fault` VALUES (332, '燃料传输高压管道泄露', 0, 8);
INSERT INTO `power_system_fault` VALUES (333, '燃料传输低压管道泄露', 0, 8);
INSERT INTO `power_system_fault` VALUES (334, '燃料舱泄露报警装置信号异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (335, '燃料舱泄露报警装置信号异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (336, '燃料舱温度传感器信号断线', 0, 7);
INSERT INTO `power_system_fault` VALUES (337, '燃料舱压力传感器信号断线', 0, 7);
INSERT INTO `power_system_fault` VALUES (338, '燃料舱火灾报警器异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (339, '燃料舱自动灭火装置异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (340, '燃料舱视频监控信号断线', 0, 7);
INSERT INTO `power_system_fault` VALUES (341, '发动机舱视频监控信号断线', 0, 7);
INSERT INTO `power_system_fault` VALUES (342, '机舱电力总开关断开', 0, 7);
INSERT INTO `power_system_fault` VALUES (343, '机舱照明装置异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (344, '发动机舱燃料泄露', 0, 7);
INSERT INTO `power_system_fault` VALUES (345, '发动机舱排气管泄露', 0, 7);
INSERT INTO `power_system_fault` VALUES (346, '发动机舱温度调节装置异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (347, '发动机舱视频监控信号断线', 0, 7);
INSERT INTO `power_system_fault` VALUES (348, '发动机舱火灾报警装置异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (349, '发动机舱自动灭火装置异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (350, '控制室总机系统异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (351, '控制室总机信号输入异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (352, '控制室总机信号输出异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (353, '通信信号异常', 0, 7);
INSERT INTO `power_system_fault` VALUES (354, '启动电机短路', 0, 11);
INSERT INTO `power_system_fault` VALUES (355, '启动电机断路', 0, 11);
INSERT INTO `power_system_fault` VALUES (356, '驱动电机短路', 0, 11);
INSERT INTO `power_system_fault` VALUES (357, '驱动电机断路', 0, 11);
INSERT INTO `power_system_fault` VALUES (358, '动力电池充电异常', 0, 13);
INSERT INTO `power_system_fault` VALUES (359, '动力电池放电异常', 0, 13);
INSERT INTO `power_system_fault` VALUES (360, '动力电池电压输出电流波动异常', 0, 13);
INSERT INTO `power_system_fault` VALUES (361, '动力电池短路', 0, 13);
INSERT INTO `power_system_fault` VALUES (362, '动力电池断路', 0, 13);
INSERT INTO `power_system_fault` VALUES (363, '动力电池断路', 0, 13);
INSERT INTO `power_system_fault` VALUES (364, '发电机短路', 0, 13);
INSERT INTO `power_system_fault` VALUES (365, '发动机启动异常', 0, 13);

-- ----------------------------
-- Table structure for power_system_fault2parameter
-- ----------------------------
DROP TABLE IF EXISTS `power_system_fault2parameter`;
CREATE TABLE `power_system_fault2parameter`  (
  `PS_F2P_ID` bigint NOT NULL AUTO_INCREMENT,
  `PSF_ID` bigint NOT NULL,
  `PSP_ID` bigint NOT NULL,
  PRIMARY KEY (`PS_F2P_ID`) USING BTREE,
  INDEX `power_system_fault2parameter_FK`(`PSF_ID` ASC) USING BTREE,
  INDEX `power_system_fault2parameter_FK_1`(`PSP_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '动力系统故障与参数关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of power_system_fault2parameter
-- ----------------------------
INSERT INTO `power_system_fault2parameter` VALUES (1, 5, 5);
INSERT INTO `power_system_fault2parameter` VALUES (2, 11, 2);
INSERT INTO `power_system_fault2parameter` VALUES (3, 7, 3);
INSERT INTO `power_system_fault2parameter` VALUES (4, 1, 11);
INSERT INTO `power_system_fault2parameter` VALUES (5, 6, 9);
INSERT INTO `power_system_fault2parameter` VALUES (6, 6, 1);
INSERT INTO `power_system_fault2parameter` VALUES (7, 6, 1);
INSERT INTO `power_system_fault2parameter` VALUES (8, 2, 1);
INSERT INTO `power_system_fault2parameter` VALUES (9, 2, 8);
INSERT INTO `power_system_fault2parameter` VALUES (10, 4, 1);
INSERT INTO `power_system_fault2parameter` VALUES (11, 1, 10);

-- ----------------------------
-- Table structure for power_system_module
-- ----------------------------
DROP TABLE IF EXISTS `power_system_module`;
CREATE TABLE `power_system_module`  (
  `PS_Module_ID` bigint NOT NULL AUTO_INCREMENT,
  `PSM_Name` varchar(25) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '模块名字',
  `Uses` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '用途',
  `Host_id` bigint NOT NULL COMMENT 'power_system_fk',
  PRIMARY KEY (`PS_Module_ID`) USING BTREE,
  INDEX `power_system_module_FK`(`Host_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '船舶动力系统模块' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of power_system_module
-- ----------------------------
INSERT INTO `power_system_module` VALUES (1, '燃油系统', '无', 1);
INSERT INTO `power_system_module` VALUES (2, '润滑油系统', '无', 1);
INSERT INTO `power_system_module` VALUES (3, '冷却系统', '无', 1);
INSERT INTO `power_system_module` VALUES (4, '进排气系统', '无', 1);
INSERT INTO `power_system_module` VALUES (5, '主机', '无', 1);
INSERT INTO `power_system_module` VALUES (6, '氢燃料电池堆', '无', 2);
INSERT INTO `power_system_module` VALUES (7, '安全和监控装置', '无', 2);
INSERT INTO `power_system_module` VALUES (8, '氢气供给系统', '无', 2);
INSERT INTO `power_system_module` VALUES (9, '空气供给系统', '无', 2);
INSERT INTO `power_system_module` VALUES (10, '水热管理系统', '无', 2);
INSERT INTO `power_system_module` VALUES (11, '驱动电机', '无', 3);
INSERT INTO `power_system_module` VALUES (12, '控制器和线路', '无', 3);
INSERT INTO `power_system_module` VALUES (13, '动力电池组', '无', 3);

-- ----------------------------
-- Table structure for power_system_parameter
-- ----------------------------
DROP TABLE IF EXISTS `power_system_parameter`;
CREATE TABLE `power_system_parameter`  (
  `PS_parameter_ID` bigint NOT NULL AUTO_INCREMENT,
  `PSP_Name` varchar(25) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `CommonParameters` tinyint(1) NULL DEFAULT NULL COMMENT '共性参数',
  `Importance` int NOT NULL COMMENT '重要性',
  `Measurability` int NULL DEFAULT NULL COMMENT '可测量性，0代表不可测，1代表可测',
  `Unit` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '单位',
  `MeasurementSensorType` varchar(25) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NULL DEFAULT NULL COMMENT '测量传感器型号',
  `PS_Module_ID` bigint NOT NULL,
  `Value` decimal(10, 3) NOT NULL COMMENT '参数数值',
  PRIMARY KEY (`PS_parameter_ID`) USING BTREE,
  INDEX `power_system_parameter_FK`(`PS_Module_ID` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 162 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '动力系统参数表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of power_system_parameter
-- ----------------------------
INSERT INTO `power_system_parameter` VALUES (1, '进口燃油温度', 0, 0, 1, '°C', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (2, '出口燃油温度', 0, 0, 1, '°C', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (3, '出口润滑油温度', 0, 0, 1, 'bar', '暂无', 2, 0.000);
INSERT INTO `power_system_parameter` VALUES (4, '润滑油压力', 0, 0, 1, 'bar', '暂无', 2, 0.000);
INSERT INTO `power_system_parameter` VALUES (5, '冷却器进气压力', 0, 0, 1, 'bar', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (6, '冷却器进气温度', 0, 0, 1, '°C', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (7, '冷却器海水温度', 0, 0, 1, '°C', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (8, '冷却器压力损失', 0, 0, 0, 'bar', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (9, '增压器出口气体温度', 0, 0, 1, '°C', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (10, '增压器出口气体压力', 0, 0, 1, 'bar', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (11, '增压器出口气体流速', 0, 0, 1, 'rpm', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (12, '涡轮增压器转速', 0, 0, 1, 'rpm', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (13, '中冷器温度', 0, 0, 1, '°C', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (14, '中冷器压力', 0, 0, 1, 'bar', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (15, '中冷器温差', 0, 0, 1, '°C', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (16, '中冷器出口温度', 0, 0, 1, '°C', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (17, '中冷器出口压力', 0, 0, 1, 'bar', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (18, '中冷器出口流速', 0, 0, 1, 'rpm', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (19, '排气总管气体压力', 0, 0, 1, 'bar', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (20, '排气总管气体温度', 0, 0, 1, '°C', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (21, '排气总管气体流速', 0, 0, 1, 'rpm', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (22, '废气中干燥的O2浓度%', 0, 0, 1, '无', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (23, '废气中干燥的CO2浓度%', 0, 0, 1, '无', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (24, '废气中干燥的CO浓度%', 0, 0, 1, '无', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (25, '废气中干燥的NO2浓度%', 0, 0, 1, '无', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (26, '废气中干燥的NO浓度%', 0, 0, 1, '无', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (27, '进气歧管进气压力', 0, 0, 1, 'bar', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (28, '进气歧管进气温度', 0, 0, 1, '°C', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (29, '排气歧管排气压力', 0, 0, 1, 'bar', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (30, '排气歧管排气温度', 0, 0, 1, '°C', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (31, '主机输出功率', 0, 0, 1, 'kW', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (32, '主机转速', 0, 0, 1, 'rpm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (33, '主机平均指示压力', 0, 0, 1, 'bar', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (34, '主机输出扭矩', 0, 0, 1, 'kNm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (35, '主机最高爆发压力', 0, 0, 1, 'bar', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (36, '主机爆发压力相位', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (37, '主机膨胀压力', 0, 0, 1, 'bar', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (38, '主机压缩压力', 0, 0, 1, 'bar', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (39, '主机峰值扭矩', 0, 0, 1, 'kNm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (40, '主机峰值功率', 0, 0, 0, 'kW', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (41, '主机喷射压力', 0, 0, 1, 'bar', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (42, '主机燃烧终点', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (43, '主机有效扭矩', 0, 0, 0, 'kNm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (44, '主机有效功率', 0, 0, 0, 'kW', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (45, '主机配气机构进气阀门关闭曲柄角', 0, 0, 1, 'rad', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (46, '主机配气机构排气平均温度', 0, 0, 1, '°C', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (47, '主机配气机构进气平均温度', 0, 0, 1, 'bar', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (48, '主机气缸壁表面积', 0, 0, 1, 'm^2', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (49, '主机气缸壁表温度', 0, 0, 1, '°C', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (50, '主机气缸壁质量', 0, 0, 1, 'kg', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (51, '主机气缸壁内气体比热', 0, 0, 0, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (52, '主机气缸壁厚度', 0, 0, 1, 'mm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (53, '气缸壁内温度', 0, 0, 1, '°C', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (54, '气缸壁外温度', 0, 0, 1, '°C', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (55, '比热比', 0, 0, 0, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (56, '气缸壁内相对湿度', 0, 0, 1, '%', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (57, '气缸套振动信号', 0, 0, 1, '无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (58, '气缸套平均指示压强', 0, 0, 1, 'kPa', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (59, '气缸套爆发压强', 0, 0, 1, 'kPa', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (60, '气缸套压力升高率', 0, 0, 0, '%', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (61, '气缸最高温度', 0, 0, 1, '°C', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (62, '50°燃烧曲柄角', 0, 0, 1, 'rad', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (63, '燃料电池堆额定功率', 0, 0, 1, 'kW', '暂无', 6, 0.000);
INSERT INTO `power_system_parameter` VALUES (64, '燃料电池堆工作温度', 0, 0, 1, '°C', '暂无', 6, 0.000);
INSERT INTO `power_system_parameter` VALUES (65, '燃料电池堆工作电压', 0, 0, 1, 'V', '暂无', 6, 0.000);
INSERT INTO `power_system_parameter` VALUES (66, '燃料电池堆质量比功率', 0, 0, 1, 'W/kg', '暂无', 6, 0.000);
INSERT INTO `power_system_parameter` VALUES (67, '燃料电池堆电池体积比功率', 0, 0, 1, 'kW/L', '暂无', 6, 0.000);
INSERT INTO `power_system_parameter` VALUES (68, '燃料电池堆设计寿命', 0, 0, 1, '年', '暂无', 6, 0.000);
INSERT INTO `power_system_parameter` VALUES (69, '燃料电池堆冷启动', 0, 0, 1, '无', '暂无', 6, 0.000);
INSERT INTO `power_system_parameter` VALUES (70, '燃料电池堆防水防尘等级', 0, 0, 1, 'IP', '暂无', 6, 0.000);
INSERT INTO `power_system_parameter` VALUES (71, '燃料电池堆系统最高效率', 0, 0, 0, '%', '暂无', 6, 0.000);
INSERT INTO `power_system_parameter` VALUES (72, '燃料电池氢气供给系统流量', 0, 0, 1, 'kg/s', '暂无', 8, 0.000);
INSERT INTO `power_system_parameter` VALUES (73, '燃料电池氢气供给系统压力', 0, 0, 1, 'bar', '暂无', 8, 0.000);
INSERT INTO `power_system_parameter` VALUES (74, '燃料电池氢气供给系统温度', 0, 0, 1, '°C', '暂无', 8, 0.000);
INSERT INTO `power_system_parameter` VALUES (75, '燃料电池氢气供给系统相对湿度', 0, 0, 1, '%', '暂无', 8, 0.000);
INSERT INTO `power_system_parameter` VALUES (76, '燃料电池氢气供给系统氢气利用率', 0, 0, 0, '%', '暂无', 8, 0.000);
INSERT INTO `power_system_parameter` VALUES (77, '燃料电池空气供给系统流量', 0, 0, 1, 'kg/s', '暂无', 9, 0.000);
INSERT INTO `power_system_parameter` VALUES (78, '燃料电池空气供给系统压力', 0, 0, 1, 'bar', '暂无', 9, 0.000);
INSERT INTO `power_system_parameter` VALUES (79, '燃料电池空气供给系统温度', 0, 0, 1, '°C', '暂无', 9, 0.000);
INSERT INTO `power_system_parameter` VALUES (80, '燃料电池空气供给系统相对湿度', 0, 0, 1, '%', '暂无', 9, 0.000);
INSERT INTO `power_system_parameter` VALUES (81, '燃料电池水热管理系统水流量大小', 0, 0, 1, 'kg/s', '暂无', 10, 0.000);
INSERT INTO `power_system_parameter` VALUES (82, '燃料电池水热管理系统温度', 0, 0, 1, '°C', '暂无', 10, 0.000);
INSERT INTO `power_system_parameter` VALUES (83, '燃料电池水热管理系统冷却液温度', 0, 0, 1, '°C', '暂无', 10, 0.000);
INSERT INTO `power_system_parameter` VALUES (84, '驱动电机峰值功率', 0, 0, 0, 'kW', '暂无', 11, 0.000);
INSERT INTO `power_system_parameter` VALUES (85, '驱动电机额定功率', 0, 0, 0, 'kW', '暂无', 11, 0.000);
INSERT INTO `power_system_parameter` VALUES (86, '驱动电机峰值扭矩', 0, 0, 0, 'kNm', '暂无', 11, 0.000);
INSERT INTO `power_system_parameter` VALUES (87, '驱动电机额定扭矩', 0, 0, 0, 'kNm', '暂无', 11, 0.000);
INSERT INTO `power_system_parameter` VALUES (88, '驱动电机峰值转速', 0, 0, 1, 'rpm', '暂无', 11, 0.000);
INSERT INTO `power_system_parameter` VALUES (89, '驱动电机工作温度', 0, 0, 1, '°C', '暂无', 11, 0.000);
INSERT INTO `power_system_parameter` VALUES (90, '动力电池组额定电压', 0, 0, 0, 'V', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (91, '动力电池组最高电压', 0, 0, 0, 'V', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (92, '动力电池组最低电压', 0, 0, 0, 'V', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (93, '动力电池组最大充电电流', 0, 0, 0, 'A', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (94, '动力电池组最小放电电流', 0, 0, 0, 'A', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (95, '动力电池组最高温度', 0, 0, 0, '°C', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (96, '动力电池组最低温度', 0, 0, 0, '°C', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (97, '动力电池组电池容量', 0, 0, 0, 'mAh（暂定）', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (98, '动力电池组工作电压', 0, 0, 1, 'V', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (99, '动力电池组工作温度', 0, 0, 1, '°C', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (100, '动力电池组实际充电电流', 0, 0, 1, 'A', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (101, '动力电池组实际放电电流', 0, 0, 1, 'A', '暂无', 13, 0.000);
INSERT INTO `power_system_parameter` VALUES (102, '主机状态', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (103, 'PID输出扭矩', 0, 0, 1, 'kNm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (104, '主机需求扭矩', 0, 0, 1, 'kNm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (105, '目标怠速', 0, 0, 1, 'rpm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (106, '主机摩擦扭矩', 0, 0, 1, 'kNm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (107, '主机需求油量', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (108, '蓄电池电压', 0, 0, 1, 'V', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (109, '提前角', 0, 0, 1, '°', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (110, '中冷后进气温度', 0, 0, 1, '°C', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (111, '凸轮信号', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (112, '曲轴信号', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (113, '同步信号', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (114, '凸轮同步沿监控的曲轴转角', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (115, '滤后机油压力', 0, 0, 1, 'bar', '暂无', 2, 0.000);
INSERT INTO `power_system_parameter` VALUES (116, '滤前机油压力', 0, 0, 1, 'bar', '暂无', 2, 0.000);
INSERT INTO `power_system_parameter` VALUES (117, '中冷后压', 0, 0, 1, 'bar', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (118, '燃油滤后压力', 0, 0, 0, 'bar', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (119, '增压机油压力', 0, 0, 1, 'rpm', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (120, '中冷气进水温', 0, 0, 1, 'bar', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (121, '高温进水温', 0, 0, 0, '°C', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (122, '淡水进机压力', 0, 0, 0, 'bar', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (123, '海水进机压力', 0, 0, 0, 'bar', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (124, '扭矩限制状态', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (125, '最大扭矩限制', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (126, '最大油量限制', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (127, '扭矩限制', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (128, '钥匙开关状态', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (129, '紧急停机开关', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (130, '转速递减开关', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (131, '转速递增开关', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (132, '起动开关状态', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (133, '停机开关状态', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (134, '中冷后进气温传感器输入电压', 0, 0, 1, 'V', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (135, '机油温传感器输入电压', 0, 0, 1, 'V', '暂无', 2, 0.000);
INSERT INTO `power_system_parameter` VALUES (136, '滤后机油压力传感器输入电压', 0, 0, 1, 'V', '暂无', 2, 0.000);
INSERT INTO `power_system_parameter` VALUES (137, '滤前机油压力传感器输入电压', 0, 0, 1, 'V', '暂无', 2, 0.000);
INSERT INTO `power_system_parameter` VALUES (138, '中冷后气压传感器输入电压', 0, 0, 1, 'V', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (139, '燃油压力传感器输入电压', 0, 0, 0, 'V', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (140, '燃油温传感器输入电压', 0, 0, 0, 'V', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (141, '中冷器进水温传感器输入电压', 0, 0, 1, 'V', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (142, '增压器机油压传感器输入电压', 0, 0, 1, 'V', '暂无', 4, 0.000);
INSERT INTO `power_system_parameter` VALUES (143, '高温进水温传感器输入电压', 0, 0, 0, 'V', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (144, '淡水压力传感器输入电压', 0, 0, 0, 'V', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (145, '海水压力传感器输入电压', 0, 0, 0, 'bar', '暂无', 3, 0.000);
INSERT INTO `power_system_parameter` VALUES (146, '冒烟限制油量', 0, 0, 1, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (147, '主机最高空车转速', 0, 0, 0, 'rpm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (148, '主机超速报警转速', 0, 0, 0, 'rpm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (149, '主机超速停机转速', 0, 0, 0, 'rpm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (150, '油量线性化', 0, 0, 0, '暂无', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (151, 'T4修正', 0, 0, 0, '暂无', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (152, '怠速PID-I', 0, 0, 0, 'rpm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (153, '怠速PID-P', 0, 0, 0, 'rpm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (154, '调速PID-I', 0, 0, 0, 'rpm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (155, '调速PID-P', 0, 0, 0, 'rpm', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (156, '启动扭矩', 0, 0, 0, 'kNm', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (157, '启动提前角', 0, 0, 0, '°', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (158, '扭矩转油量', 0, 0, 0, '暂无', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (159, '冒烟限制系数', 0, 0, 0, '暂无', '暂无', 5, 0.000);
INSERT INTO `power_system_parameter` VALUES (160, '油量转扭矩', 0, 0, 0, '暂无', '暂无', 1, 0.000);
INSERT INTO `power_system_parameter` VALUES (161, '目标转速', 0, 0, 1, 'rpm', '暂无', 5, 0.000);

-- ----------------------------
-- Table structure for powersystem2shaftmotor
-- ----------------------------
DROP TABLE IF EXISTS `powersystem2shaftmotor`;
CREATE TABLE `powersystem2shaftmotor`  (
  `PowerSystem2ShaftMotor_id` bigint NOT NULL AUTO_INCREMENT COMMENT 'pk',
  `Sys_id` bigint NOT NULL,
  `Model_id` bigint NOT NULL,
  PRIMARY KEY (`PowerSystem2ShaftMotor_id`) USING BTREE,
  UNIQUE INDEX `powerSystem_shaftMotor_un`(`PowerSystem2ShaftMotor_id` ASC) USING BTREE,
  INDEX `powersystem_shaftmotor_FK_1`(`Model_id` ASC) USING BTREE,
  INDEX `powersystem2shaftmotor_FK`(`Sys_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '动力系统与轴马达关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of powersystem2shaftmotor
-- ----------------------------
INSERT INTO `powersystem2shaftmotor` VALUES (1, 1, 5);
INSERT INTO `powersystem2shaftmotor` VALUES (2, 10, 11);
INSERT INTO `powersystem2shaftmotor` VALUES (3, 9, 11);
INSERT INTO `powersystem2shaftmotor` VALUES (4, 1, 11);
INSERT INTO `powersystem2shaftmotor` VALUES (5, 4, 11);
INSERT INTO `powersystem2shaftmotor` VALUES (6, 2, 1);
INSERT INTO `powersystem2shaftmotor` VALUES (7, 10, 4);
INSERT INTO `powersystem2shaftmotor` VALUES (8, 10, 1);
INSERT INTO `powersystem2shaftmotor` VALUES (9, 11, 9);
INSERT INTO `powersystem2shaftmotor` VALUES (10, 10, 8);
INSERT INTO `powersystem2shaftmotor` VALUES (11, 9, 11);

-- ----------------------------
-- Table structure for powerunit
-- ----------------------------
DROP TABLE IF EXISTS `powerunit`;
CREATE TABLE `powerunit`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `动力类别` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `动力单元型号` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `动力单元价格` double NULL DEFAULT NULL,
  `额定功率` double NULL DEFAULT NULL,
  `最低消耗` double NULL DEFAULT NULL,
  `折价率` double NULL DEFAULT NULL,
  `燃料价格` double NULL DEFAULT NULL,
  `故障率` double NULL DEFAULT NULL,
  `长` int NULL DEFAULT NULL,
  `宽` int NULL DEFAULT NULL,
  `高` int NULL DEFAULT NULL,
  `质量` double NULL DEFAULT NULL,
  `大修期` int NULL DEFAULT NULL,
  `大修价格` double NULL DEFAULT NULL,
  `小修价格` double NULL DEFAULT NULL,
  `成熟度` double NULL DEFAULT NULL,
  `碳转换系数` double NULL DEFAULT NULL,
  `使用年限` int NULL DEFAULT NULL,
  `适用水域` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `燃料类型` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `燃料数量` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `适用船型` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `适用船型吨位` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `主机数量` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `动力系统` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 216 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of powerunit
-- ----------------------------
INSERT INTO `powerunit` VALUES (1, 'LNG内燃机动力系统', 'MAN-B&W-ME-GI-9S90ME-C10.5', 16500000, 58740, 165, 0.04, 300, 10000, 22, 10, 10, 1750, 10000, 1500000, 200000, 0.9, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (2, 'LNG内燃机动力系统', 'MAN-B&W-ME-GI-6S50ME-C9.5', 8000000, 12000, 160, 0.04, 300, 10000, 12, 6, 6, 800, 10000, 800000, 100000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (3, 'LNG内燃机动力系统', 'WinGD-X-DF-X72DF', 12000000, 36000, 155, 0.04, 300, 10000, 18, 8, 8, 1200, 10000, 1200000, 150000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (4, 'LNG内燃机动力系统', 'Wärtsilä-31DF', 1250000, 1500, 160, 0.04, 300, 12000, 5, 3, 3, 10, 12000, 100000, 20000, 0.95, 0.03, 20, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (5, 'LNG内燃机动力系统', 'Caterpillar-3516C-L-Gas', 1500000, 1500, 165, 0.04, 300, 10000, 6, 3, 3, 15, 10000, 120000, 25000, 0.9, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (6, 'LNG内燃机动力系统', 'Caterpillar-3516C-L-Gas', 1500000, 1500, 165, 0.04, 300, 10000, 6, 3, 3, 15, 10000, 120000, 25000, 0.9, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (7, 'LNG内燃机动力系统', 'Rolls-Royce-Bergen-B35:40G', 1750000, 1500, 160, 0.04, 300, 10000, 6, 3, 3, 15, 10000, 150000, 30000, 0.85, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (8, 'LNG内燃机动力系统', 'Wärtsilä-20DF', 500000, 700, 160, 0.04, 300, 12000, 4, 2, 2, 5, 12000, 50000, 10000, 0.95, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (9, 'LNG内燃机动力系统', 'Wärtsilä-46DF', 2000000, 12000, 160, 0.04, 300, 10000, 8, 4, 4, 30, 10000, 200000, 30000, 0.9, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (10, 'LNG内燃机动力系统', 'Caterpillar-C32-L-Gas', 1000000, 1000, 165, 0.04, 300, 10000, 5, 2, 2, 10, 10000, 100000, 20000, 0.9, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (11, 'LNG内燃机动力系统', 'Rolls-Royce-Bergen-B32:40G', 1500000, 1200, 160, 0.04, 300, 10000, 6, 3, 3, 15, 10000, 150000, 30000, 0.85, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (12, 'LNG内燃机动力系统', 'MAN-B&W-ME-LGI-6S50ME-C9.5', 8500000, 12000, 160, 0.04, 300, 10000, 12, 6, 6, 800, 10000, 800000, 100000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (13, 'LNG内燃机动力系统', 'Wärtsilä-50DF', 1800000, 2500, 160, 0.04, 300, 10000, 6, 3, 3, 20, 10000, 180000, 30000, 0.9, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (14, 'LNG内燃机动力系统', 'MAN-B&W-ME-GI-7S60ME-C10.5', 6000000, 8000, 160, 0.04, 300, 10000, 10, 5, 5, 600, 10000, 600000, 80000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (15, 'LNG内燃机动力系统', 'MAN-B&W-ME-LGI-7S60ME-C10.5', 6500000, 8000, 160, 0.04, 300, 10000, 10, 5, 5, 600, 10000, 650000, 80000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (16, 'LNG内燃机动力系统', 'Wärtsilä-34DF', 1000000, 1800, 160, 0.04, 300, 12000, 6, 3, 3, 12, 12000, 100000, 20000, 0.9, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (17, 'LNG内燃机动力系统', 'Caterpillar-C175-16-L-Gas', 2500000, 3000, 165, 0.04, 300, 10000, 6, 3, 3, 25, 10000, 250000, 40000, 0.9, 0.03, 25, '内河', 'LNG', '单燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (18, 'LNG内燃机动力系统', 'Rolls-Royce-Bergen-B33:45G', 1800000, 2000, 160, 0.04, 300, 10000, 6, 3, 3, 20, 10000, 180000, 30000, 0.85, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (19, 'LNG内燃机动力系统', 'MAN-B&W-ME-GI-4S35ME-C9.5', 4000000, 4000, 160, 0.04, 300, 10000, 8, 4, 4, 400, 10000, 400000, 60000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (20, 'LNG内燃机动力系统', 'MAN-B&W-ME-LGI-4S35ME-C9.5', 4500000, 4000, 160, 0.04, 300, 10000, 8, 4, 4, 400, 10000, 450000, 60000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (21, 'LNG内燃机动力系统', 'MAN-B&W-ME-GI-5S50ME-C10.5', 7000000, 10000, 160, 0.04, 300, 10000, 11, 5, 5, 700, 10000, 700000, 100000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (22, 'LNG内燃机动力系统', 'MAN-B&W-ME-LGI-5S50ME-C10.5', 7500000, 10000, 160, 0.04, 300, 10000, 11, 5, 5, 700, 10000, 750000, 100000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (23, 'LNG内燃机动力系统', 'Wärtsilä-200DF', 1500000, 2000, 160, 0.04, 300, 12000, 6, 3, 3, 20, 12000, 150000, 30000, 0.9, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (24, 'LNG内燃机动力系统', 'Caterpillar-C1800-L-Gas', 3000000, 3500, 165, 0.04, 300, 10000, 7, 4, 4, 30, 10000, 300000, 50000, 0.9, 0.03, 25, '内河', 'LNG', '单燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (25, 'LNG内燃机动力系统', 'MAN-B&W-ME-GI-6S60ME-C10.5', 9000000, 12000, 160, 0.04, 300, 10000, 12, 6, 6, 900, 10000, 900000, 120000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (26, 'LNG内燃机动力系统', 'MAN-B&W-ME-LGI-6S60ME-C10.5', 9500000, 12000, 160, 0.04, 300, 10000, 12, 6, 6, 900, 10000, 950000, 120000, 0.85, 0.03, 25, '远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (27, 'LNG内燃机动力系统', 'Wärtsilä-32DF', 800000, 1200, 160, 0.04, 300, 12000, 5, 3, 3, 10, 12000, 80000, 15000, 0.95, 0.03, 25, '内河', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (28, 'LNG内燃机动力系统', 'Caterpillar-3512C-L-Gas', 1200000, 1200, 165, 0.04, 300, 10000, 5, 3, 3, 12, 10000, 120000, 20000, 0.9, 0.03, 25, '内河', 'LNG和柴油', '单燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (29, 'LNG内燃机动力系统', 'Wärtsilä-31DF', 1250000, 1500, 160, 0.04, 300, 12000, 5, 3, 3, 10, 12000, 100000, 20000, 0.95, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (30, 'LNG内燃机动力系统', 'Rolls-Royce-Bergen-B35:40G', 1750000, 1500, 160, 0.04, 300, 10000, 6, 3, 3, 15, 10000, 150000, 30000, 0.85, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (31, 'LNG内燃机动力系统', 'Wärtsilä-20DF', 500000, 720, 160, 0.04, 300, 12000, 4, 2, 2, 5, 12000, 50000, 10000, 0.95, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (32, 'LNG内燃机动力系统', 'Wärtsilä-46DF', 2000000, 12000, 160, 0.04, 300, 10000, 8, 4, 4, 30, 10000, 200000, 30000, 0.9, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (33, 'LNG内燃机动力系统', 'Caterpillar-C32-L-Gas', 1000000, 1000, 165, 0.04, 300, 10000, 5, 2, 2, 10, 10000, 100000, 20000, 0.9, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (34, 'LNG内燃机动力系统', 'Rolls-Royce-Bergen-B32:40G', 1500000, 1200, 160, 0.04, 300, 10000, 6, 3, 3, 15, 10000, 150000, 30000, 0.85, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (35, 'LNG内燃机动力系统', 'Wärtsilä-50DF', 1800000, 2500, 160, 0.04, 300, 10000, 6, 3, 3, 20, 10000, 180000, 30000, 0.9, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (36, 'LNG内燃机动力系统', 'Wärtsilä-34DF', 1000000, 1800, 160, 0.04, 300, 12000, 6, 3, 3, 12, 12000, 100000, 20000, 0.9, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船、散货船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (37, 'LNG内燃机动力系统', 'Caterpillar-C175-16-L-Gas', 2500000, 3000, 165, 0.04, 300, 10000, 6, 3, 3, 25, 10000, 250000, 40000, 0.9, 0.03, 25, '沿海', 'LNG', '单燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (38, 'LNG内燃机动力系统', 'Rolls-Royce-Bergen-B33:45G', 1800000, 2000, 160, 0.04, 300, 10000, 6, 3, 3, 20, 10000, 180000, 30000, 0.85, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (39, 'LNG内燃机动力系统', 'Wärtsilä-200DF', 1500000, 2000, 160, 0.04, 300, 12000, 6, 3, 3, 20, 12000, 150000, 30000, 0.9, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (40, 'LNG内燃机动力系统', 'Caterpillar-C1800-L-Gas', 3000000, 3500, 165, 0.04, 300, 10000, 7, 4, 4, 30, 10000, 300000, 50000, 0.9, 0.03, 25, '沿海', 'LNG', '单燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (41, 'LNG内燃机动力系统', 'Wärtsilä-32DF', 800000, 1200, 160, 0.04, 300, 12000, 5, 3, 3, 10, 12000, 80000, 15000, 0.95, 0.03, 25, '沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、客船、液散货船、集装箱船、滚装船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (42, 'LNG内燃机动力系统', 'Caterpillar-3512C-L-Gas', 1200000, 1200, 165, 0.04, 300, 10000, 5, 3, 3, 12, 10000, 120000, 20000, 0.9, 0.03, 25, '沿海', 'LNG和柴油', '单燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (43, '生物柴油内燃机动力系统', 'MAN-D2862-LE424', 55000, 220, 250, 0.95, 800, 250000, 3, 2, 1, 2.1, 12000, 11000, 1100, 0.9, 0.2, 15, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (44, '生物柴油内燃机动力系统', 'Caterpillar-C18', 60000, 240, 240, 0.94, 800, 300000, 3, 2, 1, 2.3, 15000, 12000, 1200, 0.95, 0.18, 15, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (45, '生物柴油内燃机动力系统', 'Cummins-QSK60', 75000, 280, 230, 0.93, 800, 350000, 3, 2, 2, 2.6, 18000, 15000, 1500, 0.92, 0.17, 15, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (46, '生物柴油内燃机动力系统', 'Scania-DI13-136M-A4', 50000, 200, 260, 0.96, 800, 200000, 3, 2, 1, 2, 10000, 10000, 1000, 0.88, 0.21, 15, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (47, '生物柴油内燃机动力系统', 'John-Deere-6135H', 45000, 180, 270, 0.97, 800, 220000, 2, 1, 1, 1.8, 10000, 9000, 900, 0.85, 0.22, 15, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (48, '生物柴油内燃机动力系统', 'MTU-16V-2000-M64', 70000, 260, 220, 0.92, 800, 320000, 3, 2, 2, 2.7, 16000, 14000, 1400, 0.93, 0.16, 15, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '双主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (49, '生物柴油内燃机动力系统', 'Volvo-Penta-D13', 52000, 210, 245, 0.95, 800, 280000, 3, 2, 1, 2.2, 12000, 11500, 1150, 0.91, 0.19, 15, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (50, '生物柴油内燃机动力系统', 'Perkins-1206E-E70TA', 48000, 200, 255, 0.96, 800, 230000, 3, 2, 1, 2.1, 11000, 10500, 1050, 0.89, 0.2, 15, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (51, '生物柴油内燃机动力系统', 'MAN-D2862-LE424', 55000, 220, 250, 0.95, 800, 250000, 3, 2, 1, 2.1, 12000, 11000, 1100, 0.9, 0.2, 20, '沿海', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (52, '生物柴油内燃机动力系统', 'Caterpillar-C18', 60000, 240, 240, 0.94, 800, 300000, 3, 2, 1, 2.3, 15000, 12000, 1200, 0.95, 0.18, 20, '沿海', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (53, '生物柴油内燃机动力系统', 'Cummins-QSK60', 75000, 280, 230, 0.93, 800, 350000, 3, 2, 2, 2.6, 18000, 15000, 1500, 0.92, 0.17, 20, '沿海', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (54, '生物柴油内燃机动力系统', 'Scania-DI13-136M-A4', 50000, 200, 260, 0.96, 800, 200000, 3, 2, 1, 2, 10000, 10000, 1000, 0.88, 0.21, 20, '沿海', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (55, '生物柴油内燃机动力系统', 'John-Deere-6135H', 45000, 180, 270, 0.97, 800, 220000, 2, 1, 1, 1.8, 10000, 9000, 900, 0.85, 0.22, 20, '沿海', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (56, '生物柴油内燃机动力系统', 'MTU-16V-2000-M64', 70000, 260, 220, 0.92, 800, 320000, 3, 2, 2, 2.7, 16000, 14000, 1400, 0.93, 0.16, 20, '沿海', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '双主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (57, '生物柴油内燃机动力系统', 'Volvo-Penta-D13', 52000, 210, 245, 0.95, 800, 280000, 3, 2, 1, 2.2, 12000, 11500, 1150, 0.91, 0.19, 20, '沿海', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (58, '生物柴油内燃机动力系统', 'Perkins-1206E-E70TA', 48000, 200, 255, 0.96, 800, 230000, 3, 2, 1, 2.1, 11000, 10500, 1050, 0.89, 0.2, 20, '沿海', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (59, '生物甲醇内燃机动力系统', 'Wärtsilä-31DF', 70000, 250, 270, 0.9, 600, 330000, 3, 2, 2, 2.5, 18000, 15000, 1500, 0.7, 0.15, 15, '内河', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (60, '生物甲醇内燃机动力系统', 'MTU-16V-2000-M96L', 75000, 260, 280, 0.88, 600, 500000, 3, 2, 2, 2.8, 20000, 18000, 1800, 0.6, 0.14, 15, '内河', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (61, '生物甲醇内燃机动力系统', 'MAN-20V32/44DF', 80000, 300, 260, 0.85, 600, 400000, 3, 2, 2, 3, 22000, 20000, 2000, 0.55, 0.13, 15, '内河', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (62, '生物甲醇内燃机动力系统', 'Caterpillar-C32 ACERT', 65000, 240, 275, 0.92, 600, 350000, 3, 2, 2, 2.7, 18000, 16000, 1600, 0.75, 0.16, 15, '内河', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (63, '生物甲醇内燃机动力系统', 'Cummins-QSK95', 85000, 320, 250, 0.87, 600, 450000, 3, 2, 2, 3.2, 24000, 22000, 2200, 0.5, 0.12, 15, '内河', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (64, '生物甲醇内燃机动力系统', 'Wärtsilä-31DF', 70000, 250, 270, 0.9, 600, 330000, 3, 2, 2, 2.5, 18000, 15000, 1500, 0.7, 0.15, 20, '沿海', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (65, '生物甲醇内燃机动力系统', 'MTU-16V-2000-M96L', 75000, 260, 280, 0.88, 600, 500000, 3, 2, 2, 2.8, 20000, 18000, 1800, 0.6, 0.14, 20, '沿海', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (66, '生物甲醇内燃机动力系统', 'MAN-20V32/44DF', 80000, 300, 260, 0.85, 600, 400000, 3, 2, 2, 3, 22000, 20000, 2000, 0.55, 0.13, 20, '沿海', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (67, '生物甲醇内燃机动力系统', 'Caterpillar-C32 ACERT', 65000, 240, 275, 0.92, 600, 350000, 3, 2, 2, 2.7, 18000, 16000, 1600, 0.75, 0.16, 20, '沿海', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (68, '生物甲醇内燃机动力系统', 'Cummins-QSK95', 85000, 320, 250, 0.87, 600, 450000, 3, 2, 2, 3.2, 24000, 22000, 2200, 0.5, 0.12, 20, '沿海', '生物甲醇', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (69, '氨内燃机动力系统', 'MAN-B&W-ME-LGAI-9S90ME-C10.5', 20000000, 58740, 160, 0.04, 350, 10000, 22, 10, 10, 1750, 10000, 2000000, 300000, 0.8, 0.02, 25, '远洋', '氨和柴油', '双燃料', '集装箱船、油轮、散货船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (70, '氨内燃机动力系统', 'Wärtsilä-31DF-A', 1500000, 1500, 160, 0.04, 350, 12000, 5, 3, 3, 10, 12000, 150000, 20000, 0.85, 0.02, 25, '内河', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (71, '氨内燃机动力系统', 'Caterpillar-3516C-L-Ammonia', 2000000, 1500, 165, 0.04, 350, 10000, 6, 3, 3, 15, 10000, 200000, 25000, 0.8, 0.02, 25, '内河', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、集装箱船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (72, '氨内燃机动力系统', 'Rolls-Royce-Bergen-B35:40G-A', 2500000, 1500, 160, 0.04, 350, 10000, 6, 3, 3, 15, 10000, 250000, 30000, 0.8, 0.02, 25, '内河', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、集装箱船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (73, '氨内燃机动力系统', 'MAN-B&W-ME-LGAI-6S50ME-C9.5', 10000000, 12000, 160, 0.04, 350, 10000, 12, 6, 6, 800, 10000, 1000000, 120000, 0.8, 0.02, 25, '远洋', '氨和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (74, '氨内燃机动力系统', 'Wärtsilä-46DF-A', 3000000, 12000, 160, 0.04, 350, 10000, 8, 4, 4, 30, 10000, 300000, 40000, 0.85, 0.02, 25, '远洋', '氨和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (75, '氨内燃机动力系统', 'Caterpillar-C175-16-L-Ammonia', 3500000, 3000, 165, 0.04, 350, 10000, 6, 3, 3, 25, 10000, 350000, 50000, 0.8, 0.02, 25, '内河', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、集装箱船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (76, '氨内燃机动力系统', 'Rolls-Royce-Bergen-B33:45G-A', 2800000, 2000, 160, 0.04, 350, 10000, 6, 3, 3, 20, 10000, 280000, 40000, 0.8, 0.02, 25, '内河', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、集装箱船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (77, '氨内燃机动力系统', 'Wärtsilä-31DF-A', 1500000, 1500, 160, 0.04, 350, 12000, 5, 3, 3, 10, 12000, 150000, 20000, 0.85, 0.02, 25, '沿海', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、集装箱船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (78, '氨内燃机动力系统', 'Caterpillar-3516C-L-Ammonia', 2000000, 1500, 165, 0.04, 350, 10000, 6, 3, 3, 15, 10000, 200000, 25000, 0.8, 0.02, 25, '沿海', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、集装箱船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (79, '氨内燃机动力系统', 'Rolls-Royce-Bergen-B35:40G-A', 2500000, 1500, 160, 0.04, 350, 10000, 6, 3, 3, 15, 10000, 250000, 30000, 0.8, 0.02, 25, '沿海', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、集装箱船、渔船', '小型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (80, '氨内燃机动力系统', 'Wärtsilä-46DF-A', 3000000, 12000, 160, 0.04, 350, 10000, 8, 4, 4, 30, 10000, 300000, 40000, 0.85, 0.02, 25, '沿海', '氨和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (81, '氨内燃机动力系统', 'Caterpillar-C175-16-L-Ammonia', 3500000, 3000, 165, 0.04, 350, 10000, 6, 3, 3, 25, 10000, 350000, 50000, 0.8, 0.02, 25, '沿海', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、集装箱船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (82, '氨内燃机动力系统', 'Rolls-Royce-Bergen-B33:45G-A', 2800000, 2000, 160, 0.04, 350, 10000, 6, 3, 3, 20, 10000, 280000, 40000, 0.8, 0.02, 25, '沿海', '氨和柴油', '双燃料', '渡轮、拖船、客船、液散货船、滚装船、集装箱船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (83, 'LNG内燃机动力系统', 'MAN-Hydrogen-Engine', 100000, 300, 200, 0.9, 1200, 400000, 4, 2, 2, 3, 20000, 20000, 2000, 0.7, 0.05, 25, '内河', 'LNG', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (84, '氢内燃机动力系统', 'Caterpillar-Hydrogen-Engine', 110000, 350, 190, 0.88, 1200, 450000, 4, 2, 2, 3.2, 22000, 22000, 2200, 0.65, 0.04, 15, '内河', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (85, '氢内燃机动力系统', 'Cummins-Hydrogen-Engine', 95000, 280, 210, 0.92, 1200, 380000, 3, 2, 2, 2.8, 18000, 18000, 1800, 0.75, 0.06, 15, '内河', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (86, '氢内燃机动力系统', 'MTU-Hydrogen-Engine', 120000, 400, 180, 0.85, 1200, 500000, 4, 2, 2, 3.5, 25000, 25000, 2500, 0.6, 0.03, 15, '内河', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (87, '生物柴油内燃机动力系统', 'Scania-DI13-136M-A3', 90000, 250, 220, 0.93, 1200, 360000, 3, 2, 2, 2.7, 16000, 16000, 1600, 0.8, 0.07, 25, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (88, '氢内燃机动力系统', 'Doosan-Fuel-Cell-Engine', 115000, 320, 195, 0.87, 1200, 420000, 4, 2, 2, 3.1, 21000, 21000, 2100, 0.68, 0.04, 15, '内河', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (89, '氢内燃机动力系统', 'Ballard-Hydrogen-Engine', 105000, 270, 205, 0.91, 1200, 390000, 3, 2, 2, 2.9, 19000, 19000, 1900, 0.72, 0.05, 15, '内河', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (90, '氢内燃机动力系统', 'Bosch-Hydrogen-Engine', 102000, 265, 200, 0.9, 1200, 410000, 4, 2, 2, 2.8, 18000, 18000, 1800, 0.71, 0.05, 15, '内河', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (91, '氢内燃机动力系统', 'MAN-Hydrogen-Engine', 100000, 300, 200, 0.9, 1200, 400000, 4, 2, 2, 3, 20000, 20000, 2000, 0.7, 0.05, 20, '沿海', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (92, '氢内燃机动力系统', 'Caterpillar-Hydrogen-Engine', 110000, 350, 190, 0.88, 1200, 450000, 4, 2, 2, 3.2, 22000, 22000, 2200, 0.65, 0.04, 15, '沿海', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (93, '氢内燃机动力系统', 'Cummins-Hydrogen-Engine', 95000, 280, 210, 0.92, 1200, 380000, 3, 2, 2, 2.8, 18000, 18000, 1800, 0.75, 0.06, 20, '沿海', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (94, '氢内燃机动力系统', 'MTU-Hydrogen-Engine', 120000, 500, 180, 0.85, 1200, 500000, 4, 2, 2, 3.5, 25000, 25000, 2500, 0.6, 0.03, 15, '沿海', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (95, '氢内燃机动力系统', 'Scania-Hydrogen-Engine', 90000, 250, 220, 0.93, 1200, 360000, 3, 2, 2, 2.7, 16000, 16000, 1600, 0.8, 0.07, 20, '沿海', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (96, '氢内燃机动力系统', 'Doosan-Fuel-Cell-Engine', 110000, 320, 195, 0.87, 1200, 420000, 4, 2, 2, 3.1, 21000, 21000, 2100, 0.68, 0.04, 20, '沿海', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (97, '氢内燃机动力系统', 'Ballard-Hydrogen-Engine', 105000, 270, 205, 0.91, 1200, 390000, 3, 2, 2, 2.9, 19000, 19000, 1900, 0.72, 0.05, 20, '沿海', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (98, '氢内燃机动力系统', 'Bosch-Hydrogen-Engine', 102000, 265, 200, 0.9, 1200, 410000, 4, 2, 2, 2.8, 18000, 18000, 1800, 0.71, 0.05, 20, '沿海', '氢', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (99, '氢燃料电池系统', 'Ballard FCmove-HD', 200000, 120, 500, 0.95, 5000, 5000, 3, 2, 1, 2, 10000, 30000, 5000, 0.7, 0.1, 20, '内河', '生物柴油', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (100, '氢燃料电池系统', 'Ballard FCmove-HD', 200000, 120, 500, 0.95, 5000, 5000, 3, 2, 1, 2, 10000, 30000, 5000, 0.7, 0.1, 20, '沿海', '氢', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (101, '氢燃料电池系统', 'Ballard FCmove-HD', 200000, 120, 500, 0.95, 5000, 5000, 3, 2, 1, 2, 10000, 30000, 5000, 0.7, 0.1, 10, '远洋', '氢', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (102, '生物柴油内燃机动力系统', 'Scania-DI13-136M-A4', 50000, 200, 260, 0.96, 800, 200000, 3, 2, 1, 2, 10000, 10000, 1000, 0.88, 0.21, 15, '内河', '生物柴油', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '低碳/零碳内燃机');
INSERT INTO `powerunit` VALUES (103, '氢燃料电池系统', 'Hydrogenics HyPM HD', 180000, 150, 450, 0.92, 5000, 6000, 3, 2, 1, 2.2, 12000, 35000, 6000, 0.75, 0.09, 12, '内河', '氢', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (104, '氢燃料电池系统', 'Plug Power GenDrive', 120000, 80, 520, 0.9, 5000, 4500, 2, 1, 1, 1.7, 9000, 28000, 4500, 0.68, 0.11, 15, '内河、沿海', '氢', '单燃料', '客船、散货船、液散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (105, '氢燃料电池系统', 'Bosch PEM Fuel Cell', 160000, 130, 480, 0.91, 5000, 5500, 2, 2, 1, 2, 10000, 32000, 5500, 0.72, 0.1, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (106, '氢燃料电池系统', 'Cummins HyPM HD', 190000, 140, 470, 0.92, 5000, 5800, 3, 2, 1, 2.1, 11000, 34000, 6000, 0.74, 0.1, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (107, '氢燃料电池系统', 'Nedstack PEM Fuel Cell', 170000, 125, 490, 0.91, 5000, 5200, 2, 2, 1, 2, 10000, 31000, 5000, 0.73, 0.11, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (108, '甲醇燃料电池系统', 'Bloom Energy Server', 150000, 100, 600, 0.9, 1000, 4000, 2, 2, 1, 1.8, 8000, 25000, 4000, 0.65, 0.2, 15, '内河、沿海', '甲醇', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (109, '甲醇燃料电池系统', 'SFC Energy EFOY Pro', 100000, 60, 650, 0.85, 1000, 3000, 2, 1, 1, 1.5, 6000, 20000, 3000, 0.6, 0.15, 15, '内河、沿海', '甲醇', '单燃料', '客船、散货船、液散货船', '小型船舶、中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (110, '氨燃料电池系统', 'Hydrogenious LOHC Technologies', 250000, 150, 450, 0.92, 800, 6000, 3, 2, 1, 2.2, 12000, 35000, 6000, 0.75, 0.15, 15, '内河、沿海、远洋', '氨', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (111, '氨燃料电池系统', 'Doosan Fuel Cell', 220000, 120, 500, 0.9, 800, 5500, 2, 2, 1, 2, 10000, 30000, 5000, 0.7, 0.13, 15, '内河、沿海、远洋', '氨', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (112, 'LNG燃料电池系统', 'Wärtsilä LNG Fuel Cell System', 280000, 150, 300, 0.93, 300, 6500, 3, 2, 1, 2.5, 12000, 35000, 6000, 0.75, 0.18, 15, '内河、沿海、远洋', 'LNG', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (113, 'LNG燃料电池系统', 'Hyundai LNG Fuel Cell System', 260000, 130, 350, 0.91, 300, 6000, 3, 2, 1, 2.3, 11000, 32000, 5500, 0.7, 0.16, 15, '内河、沿海、远洋', 'LNG', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (114, '氢燃料电池系统', 'Hydrogenics HyPM XR', 175000, 100, 480, 0.91, 5000, 5000, 2, 2, 1, 2, 10000, 30000, 5000, 0.72, 0.1, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (115, '氢燃料电池系统', 'Hydrogenics HyPM XE', 140000, 80, 520, 0.9, 5000, 4500, 2, 1, 1, 1.8, 9000, 27000, 4500, 0.68, 0.11, 15, '内河、沿海', '氢', '单燃料', '客船、散货船、液散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (116, '氢燃料电池系统', 'Hydrogenics HyPM XS', 125000, 60, 550, 0.88, 5000, 4000, 2, 1, 1, 1.6, 8000, 25000, 4000, 0.65, 0.12, 15, '内河、沿海', '氢', '单燃料', '客船、散货船、液散货船', '小型船舶、中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (117, '氢燃料电池系统', 'Hydrogenics HyPM XP', 165000, 120, 470, 0.92, 5000, 5500, 3, 2, 1, 2.1, 10000, 32000, 5500, 0.73, 0.1, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (118, '氢燃料电池系统', 'Hydrogenics HyPM XD', 185000, 140, 460, 0.93, 5000, 6000, 3, 2, 1, 2.2, 11000, 34000, 6000, 0.74, 0.09, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (119, '甲醇燃料电池系统', 'MTU Onsite Energy Fuel Cell System', 160000, 120, 580, 0.91, 1000, 4500, 2, 2, 1, 1.9, 9000, 28000, 4500, 0.68, 0.18, 15, '内河、沿海', '甲醇', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (120, '甲醇燃料电池系统', 'FuelCell Energy DFC1500M', 190000, 150, 550, 0.92, 1000, 5000, 3, 2, 1, 2.1, 10000, 32000, 5500, 0.72, 0.16, 15, '内河、沿海、远洋', '甲醇', '单燃料', '客船、散货船、液散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (121, '氨燃料电池系统', 'Hydrogenious LOHC Technologies 2.0', 260000, 160, 440, 0.93, 800, 6500, 3, 2, 1, 2.4, 12000, 35000, 6000, 0.75, 0.14, 15, '内河、沿海、远洋', '氨', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (122, '氨燃料电池系统', 'Doosan Fuel Cell 2.0', 230000, 130, 490, 0.91, 800, 5800, 3, 2, 1, 2.2, 11000, 32000, 5500, 0.73, 0.13, 15, '内河、沿海、远洋', '氨', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (123, 'LNG燃料电池系统', 'Wärtsilä LNG Fuel Cell System 2.0', 300000, 160, 280, 0.94, 300, 7000, 3, 2, 2, 2.6, 13000, 36000, 6500, 0.76, 0.17, 15, '内河、沿海、远洋', 'LNG', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (124, 'LNG燃料电池系统', 'Hyundai LNG Fuel Cell System 2.0', 270000, 140, 330, 0.92, 300, 6500, 3, 2, 1, 2.4, 12000, 34000, 6000, 0.74, 0.15, 15, '内河、沿海、远洋', 'LNG', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (125, '氢燃料电池系统', 'Proton Motor FuelCell PM120', 155000, 120, 510, 0.9, 5000, 4800, 2, 2, 1, 2, 9000, 28000, 5000, 0.69, 0.11, 15, '内河、沿海', '氢', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (126, '氢燃料电池系统', 'Hyzon Motors H2 Fuel Cell System', 185000, 150, 460, 0.92, 5000, 5500, 3, 2, 1, 2.2, 10000, 32000, 5500, 0.73, 0.1, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (127, '氢燃料电池系统', 'PowerCell S3', 140000, 80, 530, 0.9, 5000, 4500, 2, 1, 1, 1.8, 9000, 27000, 4500, 0.68, 0.11, 15, '内河、沿海', '氢', '单燃料', '客船、散货船、液散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (128, '甲醇燃料电池系统', 'Blue World Technologies M120', 170000, 120, 580, 0.91, 1000, 4500, 2, 2, 1, 1.9, 9000, 28000, 4500, 0.68, 0.18, 15, '内河、沿海', '甲醇', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (129, '氨燃料电池系统', 'Siemens Energy Ammonia Fuel Cell System', 270000, 160, 440, 0.93, 800, 6500, 3, 2, 1, 2.4, 12000, 35000, 6000, 0.75, 0.14, 15, '内河、沿海、远洋', '氨', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (130, 'LNG燃料电池系统', 'MAN Energy Solutions LNG Fuel Cell System', 290000, 160, 280, 0.94, 300, 7000, 3, 2, 2, 2.6, 13000, 36000, 6500, 0.76, 0.17, 15, '内河、沿海、远洋', 'LNG', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (131, '氢燃料电池系统', 'Hydrogenics HyPM HPD', 130000, 90, 520, 0.9, 5000, 4500, 2, 1, 1, 1.8, 9000, 27000, 4500, 0.68, 0.11, 15, '内河、沿海', '氢', '单燃料', '客船、散货船、液散货船', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (132, '氢燃料电池系统', 'Proton Motor FuelCell PM100', 120000, 100, 500, 0.9, 5000, 4800, 2, 2, 1, 2, 9000, 28000, 5000, 0.69, 0.11, 15, '内河、沿海', '氢', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (133, '氢燃料电池系统', 'Hydrogenics HyPM HR', 140000, 110, 480, 0.91, 5000, 5000, 2, 2, 1, 2.1, 10000, 30000, 5500, 0.72, 0.1, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (134, '甲醇燃料电池系统', 'Blue World Technologies M100', 150000, 100, 600, 0.9, 1000, 4500, 2, 2, 1, 1.9, 9000, 28000, 4500, 0.68, 0.18, 15, '内河、沿海', '甲醇', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (135, '甲醇燃料电池系统', 'MTU Onsite Energy Fuel Cell System 2.0', 170000, 120, 580, 0.91, 1000, 4800, 2, 2, 1, 1.9, 9000, 28000, 4500, 0.69, 0.17, 15, '内河、沿海', '甲醇', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (136, '氨燃料电池系统', 'Doosan Fuel Cell 3.0', 240000, 130, 490, 0.91, 800, 5800, 3, 2, 1, 2.2, 11000, 32000, 5500, 0.73, 0.13, 15, '内河、沿海、远洋', '氨', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (137, 'LNG燃料电池系统', 'Hyundai LNG Fuel Cell System 3.0', 280000, 150, 300, 0.93, 300, 6500, 3, 2, 1, 2.5, 12000, 35000, 6000, 0.75, 0.18, 15, '内河、沿海、远洋', 'LNG', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (138, '氢燃料电池系统', 'Ballard FCmove-HD Plus', 210000, 130, 470, 0.92, 5000, 5500, 3, 2, 1, 2.1, 10000, 32000, 5500, 0.73, 0.1, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船、集装箱船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (139, '氢燃料电池系统', 'Hydrogenics HyPM HD+', 195000, 140, 460, 0.92, 5000, 5800, 3, 2, 1, 2.2, 11000, 34000, 6000, 0.74, 0.09, 15, '内河、沿海、远洋', '氢', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (140, '甲醇燃料电池系统', 'SFC Energy EFOY Pro 4000', 110000, 60, 650, 0.85, 1000, 3500, 2, 1, 1, 1.5, 7000, 22000, 3500, 0.6, 0.15, 15, '内河、沿海', '甲醇', '单燃料', '客船、散货船、液散货船', '小型船舶、中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (141, '甲醇燃料电池系统', 'MTU Onsite Energy Fuel Cell System 3.0', 180000, 130, 580, 0.91, 1000, 5000, 2, 2, 1, 1.9, 10000, 28000, 4500, 0.7, 0.17, 15, '内河、沿海', '甲醇', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (142, '氨燃料电池系统', 'Hydrogenious LOHC Technologies 3.0', 270000, 170, 430, 0.93, 800, 6500, 3, 2, 1, 2.4, 12000, 35000, 6000, 0.75, 0.14, 15, '内河、沿海、远洋', '氨', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (143, 'LNG燃料电池系统', 'Wärtsilä LNG Fuel Cell System 3.0', 310000, 170, 280, 0.94, 300, 7000, 3, 2, 2, 2.6, 13000, 36000, 6500, 0.76, 0.17, 15, '内河、沿海、远洋', 'LNG', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (144, '氢燃料电池系统', 'Toyota Mirai Fuel Cell Stack', 150000, 114, 550, 0.9, 5000, 4000, 2, 1, 1, 1.8, 8000, 25000, 4000, 0.65, 0.12, 15, '沿海', '氢', '单燃料', '客船、散货船、液散货船、', '中型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (145, '氢燃料电池系统', 'Hydrogenics HyPM HD', 180000, 150, 450, 0.92, 5000, 6000, 3, 2, 1, 2.2, 12000, 35000, 6000, 0.75, 0.09, 15, '沿海', '氢', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (146, '氢燃料电池系统', 'Hydrogenics HyPM HD', 180000, 150, 450, 0.92, 5000, 6000, 3, 2, 1, 2.2, 12000, 35000, 6000, 0.75, 0.09, 12, '远洋', '氢', '单燃料', '客船、散货船、液散货船、集装箱船、滚装船', '中型船舶、大型船舶', '单主机', '燃料电池系统');
INSERT INTO `powerunit` VALUES (147, '磷酸铁锂动力电池系统', 'CATL LFP-100', 130000, 100, 200, 0.9, 0.15, 400000, 3, 2, 2, 2, 20000, 20000, 2000, 0.8, 0.1, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (148, '三元锂动力电池系统', 'LG Chem NCM-120', 140000, 120, 180, 0.88, 0.2, 450000, 3, 2, 2, 2.2, 22000, 22000, 2200, 0.7, 0.08, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (149, '三元锂动力电池系统', 'Panasonic NCA-150', 150000, 150, 170, 0.85, 0.22, 500000, 3, 2, 2, 2.3, 25000, 25000, 2500, 0.65, 0.07, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (150, '磷酸铁锂动力电池系统', 'BYD LFP-110', 110000, 110, 190, 0.91, 0.16, 420000, 3, 2, 2, 2.1, 21000, 21000, 2100, 0.72, 0.11, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (151, '三元锂动力电池系统', 'Samsung SDI NCM-130', 135000, 130, 185, 0.87, 0.21, 470000, 3, 2, 2, 2.2, 23000, 23000, 2300, 0.68, 0.09, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (152, '锰酸锂动力电池系统', 'AESC LMO-140', 140000, 140, 210, 0.86, 0.18, 480000, 3, 2, 2, 2.3, 24000, 24000, 2400, 0.64, 0.12, 15, '内河、沿海', '锰酸锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (153, '磷酸铁锂动力电池系统', 'Guoxuan High-Power LFP-150', 150000, 150, 205, 0.88, 0.17, 500000, 3, 2, 2, 2.4, 25000, 25000, 2500, 0.63, 0.11, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (154, '三元锂动力电池系统', 'EnerDel NMC-160', 160000, 160, 195, 0.85, 0.23, 520000, 3, 2, 2, 2.5, 26000, 26000, 2600, 0.6, 0.1, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (155, '三元锂动力电池系统', 'Contemporary Amperex Technology NCM-170', 170000, 170, 190, 0.84, 0.24, 550000, 3, 2, 2, 2.6, 28000, 28000, 2800, 0.58, 0.09, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (156, '钛酸锂动力电池系统', 'Toshiba SCiB-180', 180000, 180, 220, 0.83, 0.25, 580000, 3, 2, 2, 2.7, 30000, 30000, 3000, 0.55, 0.12, 15, '内河、沿海', '钛酸锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (157, '磷酸铁锂动力电池系统', 'LG Chem LFP-190', 190000, 190, 215, 0.82, 0.26, 600000, 3, 3, 2, 2.8, 32000, 32000, 3200, 0.52, 0.13, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (158, '磷酸铁锂动力电池系统', 'AESC LFP-200', 200000, 200, 230, 0.8, 0.27, 650000, 3, 3, 2, 2.9, 34000, 34000, 3400, 0.5, 0.14, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (159, '磷酸铁锂动力电池系统', 'CATL LFP-110', 110000, 110, 205, 0.91, 0.16, 420000, 3, 2, 2, 2.1, 21000, 21000, 2100, 0.72, 0.11, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (160, '三元锂动力电池系统', 'LG Chem NCM-130', 130000, 130, 185, 0.87, 0.21, 470000, 3, 2, 2, 2.2, 23000, 23000, 2300, 0.68, 0.09, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '中型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (161, '三元锂动力电池系统', 'Panasonic NCA-140', 140000, 140, 180, 0.86, 0.22, 500000, 3, 2, 2, 2.3, 25000, 25000, 2500, 0.64, 0.08, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (162, '磷酸铁锂动力电池系统', 'BYD LFP-150', 150000, 150, 195, 0.88, 0.17, 500000, 3, 2, 2, 2.4, 25000, 25000, 2500, 0.63, 0.11, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (163, '三元锂动力电池系统', 'Samsung SDI NCM-160', 160000, 160, 190, 0.85, 0.23, 520000, 3, 2, 2, 2.5, 26000, 26000, 2600, 0.6, 0.1, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (164, '锰酸锂动力电池系统', 'AESC LMO-170', 170000, 170, 210, 0.84, 0.18, 550000, 3, 2, 2, 2.6, 28000, 28000, 2800, 0.58, 0.12, 15, '内河、沿海', '锰酸锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (165, '磷酸铁锂动力电池系统', 'Guoxuan High-Power LFP-180', 180000, 180, 205, 0.83, 0.17, 580000, 3, 2, 2, 2.7, 30000, 30000, 3000, 0.55, 0.13, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (166, '三元锂动力电池系统', 'EnerDel NMC-190', 190000, 190, 200, 0.82, 0.25, 600000, 3, 3, 2, 2.8, 32000, 32000, 3200, 0.52, 0.14, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (167, '三元锂动力电池系统', 'Contemporary Amperex Technology (CATL) NCM-200', 200000, 200, 195, 0.81, 0.26, 620000, 3, 3, 2, 2.9, 34000, 34000, 3400, 0.5, 0.15, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (168, '钛酸锂动力电池系统', 'Toshiba SCiB-210', 210000, 210, 220, 0.8, 0.27, 650000, 3, 3, 2, 3, 36000, 36000, 3600, 0.48, 0.16, 15, '内河、沿海', '钛酸锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (169, '磷酸铁锂动力电池系统', 'LG Chem LFP-220', 220000, 220, 215, 0.79, 0.28, 680000, 4, 3, 3, 3.1, 38000, 38000, 3800, 0.46, 0.17, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (170, '三元锂动力电池系统', 'Panasonic NCA-230', 230000, 230, 210, 0.78, 0.29, 700000, 4, 3, 3, 3.2, 40000, 40000, 4000, 0.44, 0.18, 15, '内河、沿海', '三元锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (171, '磷酸铁锂动力电池系统', 'BYD LFP-240', 240000, 240, 205, 0.77, 0.3, 720000, 4, 3, 3, 3.3, 42000, 42000, 4200, 0.42, 0.19, 15, '内河、沿海', '磷酸铁锂电池', '单燃料', '散货船、液散货船、集装箱船、滚装船、渔船', '大型船舶', '单主机', '动力电池系统');
INSERT INTO `powerunit` VALUES (172, '柴油-电动混合动力系统', 'ABB Azipod D', 350000, 1500, 220, 0.95, 800, 8000, 4, 3, 2, 5, 15000, 45000, 8000, 0.9, 0.25, 15, '内河、沿海、远洋', '柴油', '单燃料', '邮轮、渡轮、油轮、散货船', '中型船舶、大型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (173, '柴油-电动混合动力系统', 'Wärtsilä HY', 280000, 1000, 210, 0.94, 800, 7500, 3, 2, 2, 4.5, 14000, 40000, 7000, 0.88, 0.24, 15, '内河、沿海', '柴油', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (174, 'LNG-电动混合动力系统', 'MAN Energy Solutions ME-GI', 450000, 1500, 180, 0.96, 300, 9000, 4, 3, 2, 6, 16000, 50000, 8500, 0.92, 0.2, 15, '内河、沿海、远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '中型船舶、大型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (175, 'LNG-电动混合动力系统', 'Wärtsilä LNG Hybrid', 400000, 1200, 190, 0.95, 300, 8500, 4, 2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', 'LNG和柴油', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (176, '燃料电池-电动混合动力系统', 'Ballard Power Systems FCwave™', 250000, 120, 500, 0.92, 1200, 5000, 3, 2, 1, 2, 10000, 30000, 5000, 0.72, 0.1, 15, '内河、沿海', '氢', '单燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (177, '燃料电池-电动混合动力系统', 'Hyundai Heavy Industries H2X', 270000, 150, 480, 0.93, 1200, 5500, 3, 2, 1, 2.2, 11000, 32000, 5500, 0.75, 0.09, 15, '内河、沿海、远洋', '氢', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (178, '柴油-电动混合动力系统', 'Siemens BlueDrive PlusC', 320000, 1200, 215, 0.94, 800, 7800, 3, 2, 2, 4.8, 14500, 42000, 7500, 0.89, 0.24, 15, '内河、沿海', '柴油', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (179, '柴油-电动混合动力系统', 'Schottel Rudderpropeller SRP 500 ECO-PRO', 290000, 1000, 210, 0.93, 800, 7600, 3, 2, 2, 4.5, 14000, 40000, 7000, 0.88, 0.24, 15, '内河、沿海', '柴油', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (180, 'LNG-电动混合动力系统', 'Rolls-Royce Bergen C-Series Dual-Fuel', 420000, 1200, 190, 0.95, 300, 8600, 4, 2, 2, 5.4, 15000, 46000, 8000, 0.91, 0.21, 15, '内河、沿海', 'LNG和柴油', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (181, 'LNG-电动混合动力系统', 'Caterpillar 3512 Dual Fuel', 400000, 1000, 200, 0.94, 300, 8200, 4, 2, 2, 5.2, 14500, 44000, 7500, 0.9, 0.22, 15, '内河、沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (182, '燃料电池-电动混合动力系统', 'Cummins HyPM HDX', 260000, 100, 520, 0.92, 1200, 4800, 2, 2, 1, 2.1, 10000, 31000, 5200, 0.73, 0.1, 15, '内河、沿海', '氢', '单燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (183, '燃料电池-电动混合动力系统', 'Bosch PEM Fuel Cell System', 280000, 120, 500, 0.93, 1200, 5200, 3, 2, 1, 2.3, 11000, 33000, 5500, 0.74, 0.1, 15, '内河、沿海', '氢', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (184, '柴油-电动混合动力系统', 'Caterpillar CAT 3512E Hybrid', 300000, 1200, 210, 0.94, 800, 7600, 3, 2, 2, 4.5, 14000, 40000, 7000, 0.88, 0.24, 15, '内河、沿海', '柴油', '单燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (185, '柴油-电动混合动力系统', 'MTU Series 4000 Hybrid', 330000, 1300, 215, 0.95, 800, 7800, 3, 2, 2, 4.8, 14500, 42000, 7500, 0.89, 0.24, 15, '内河、沿海', '柴油', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (186, 'LNG-电动混合动力系统', 'Wärtsilä 31DF', 430000, 1200, 190, 0.95, 300, 8500, 4, 2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', 'LNG和柴油', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (187, 'LNG-电动混合动力系统', 'MAN 21DF', 410000, 1000, 200, 0.94, 300, 8200, 4, 2, 2, 5.2, 14500, 44000, 7500, 0.9, 0.22, 15, '内河、沿海', 'LNG和柴油', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (188, '燃料电池-电动混合动力系统', 'Bloom Energy Server', 270000, 120, 500, 0.93, 1200, 5200, 3, 2, 1, 2.3, 11000, 33000, 5500, 0.74, 0.1, 15, '内河、沿海', '氢', '单燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (189, '燃料电池-电动混合动力系统', 'Plug Power ProGen', 260000, 100, 520, 0.92, 1200, 4800, 2, 2, 1, 2.1, 10000, 31000, 5200, 0.73, 0.1, 15, '内河、沿海', '氢', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (190, '柴油-电动混合动力系统', 'Cummins QSK95 Hybrid', 310000, 1400, 210, 0.94, 800, 7700, 3, 2, 2, 4.6, 14500, 41000, 7200, 0.89, 0.24, 15, '内河、沿海', '柴油', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (191, '柴油-电动混合动力系统', 'John Deere PowerTech 13.5L Hybrid', 300000, 1200, 215, 0.93, 800, 7600, 3, 2, 2, 4.5, 14000, 40000, 7000, 0.88, 0.24, 15, '内河、沿海', '柴油', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (192, 'LNG-电动混合动力系统', 'Wärtsilä 34DF', 420000, 1200, 190, 0.95, 300, 8500, 4, 2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (193, 'LNG-电动混合动力系统', 'MAN 20V32/44DF', 450000, 1500, 180, 0.96, 300, 9000, 4, 3, 2, 6, 16000, 50000, 8500, 0.92, 0.2, 15, '内河、沿海、远洋', 'LNG和柴油', '双燃料', '集装箱船、油轮、散货船', '大型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (194, '燃料电池-电动混合动力系统', 'Proton Motor Fuel Cell PM 120', 260000, 120, 500, 0.92, 1200, 5000, 3, 2, 1, 2, 10000, 30000, 5000, 0.72, 0.1, 15, '内河、沿海', '氢', '单燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (195, '燃料电池-电动混合动力系统', 'Toyota Mirai Fuel Cell Stack', 270000, 150, 480, 0.93, 1200, 5500, 3, 2, 1, 2.2, 11000, 32000, 5500, 0.75, 0.09, 15, '内河、沿海、远洋', '氢', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (196, '柴油-电动混合动力系统', 'Kobelco S6D20A Hybrid', 290000, 1100, 210, 0.93, 800, 7500, 3, 2, 2, 4.5, 14000, 40000, 7000, 0.88, 0.24, 15, '内河、沿海', '柴油', '单燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (197, '柴油-电动混合动力系统', 'FPT Industrial N67 Hybrid', 280000, 1000, 215, 0.92, 800, 7400, 3, 2, 2, 4.4, 13500, 38000, 6800, 0.87, 0.24, 15, '内河、沿海', '柴油', '单燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (198, 'LNG-电动混合动力系统', 'Wärtsilä 20DF', 410000, 1000, 195, 0.94, 300, 8200, 3, 2, 2, 5.2, 14500, 44000, 7500, 0.9, 0.21, 15, '内河、沿海', 'LNG和柴油', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (199, 'LNG-电动混合动力系统', 'MAN 175D', 400000, 1200, 190, 0.95, 300, 8400, 4, 2, 2, 5.3, 15000, 45000, 8000, 0.91, 0.21, 15, '内河、沿海', 'LNG和柴油', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (200, '燃料电池-电动混合动力系统', 'Ballard FCmove™-HD', 250000, 120, 500, 0.92, 1200, 5000, 3, 2, 1, 2, 10000, 30000, 5000, 0.72, 0.1, 15, '内河、沿海', '氢', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (201, '燃料电池-电动混合动力系统', 'Hyundai Fuel Cell System', 270000, 150, 480, 0.93, 1200, 5500, 3, 2, 1, 2.2, 11000, 32000, 5500, 0.75, 0.09, 15, '内河、沿海、远洋', '氢', '单燃料', '渡轮、客船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (202, '柴油-LNG-电动混合动力系统', 'Wärtsilä-34DF-Hybrid', 450000, 1200, 190, 0.95, 300, 8500, 4, 2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', '柴油和LNG和电力', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (203, '柴油-LNG-电动混合动力系统', 'Wärtsilä-35DF-Hybrid', 450001, 1200, 190, 0.95, 800, 8500, 4, 2, 2, 5.5, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', '柴油和LNG和电力', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (204, '柴油-LNG-电动混合动力系统', 'MAN-175D-Hybrid', 460000, 1300, 185, 0.96, 300, 8600, 4, 2, 2, 5.6, 15500, 47000, 8500, 0.91, 0.2, 15, '内河、沿海', '柴油和LNG和电力', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (205, '柴油-LNG-电动混合动力系统', 'Caterpillar-3512DF-Hybrid', 430000, 1200, 195, 0.95, 300, 8400, 4, 2, 2, 5.4, 15000, 45000, 8000, 0.9, 0.21, 15, '内河、沿海', '柴油和LNG和电力', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (206, '柴油-LNG-电动混合动力系统', 'Cummins-QSK60DF-Hybrid', 440000, 1300, 190, 0.95, 300, 8500, 4, 2, 2, 5.5, 15500, 46000, 8200, 0.91, 0.21, 15, '内河、沿海', '柴油和LNG和电力', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (207, '柴油-LNG-电动混合动力系统', 'Rolls-Royce-Bergen-B35:40-Hybrid', 470000, 1400, 180, 0.96, 300, 8700, 4, 2, 2, 5.8, 16000, 48000, 8500, 0.92, 0.2, 15, '内河、沿海', '柴油和LNG和电力', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (208, '柴油-LNG-电动混合动力系统', 'MTU-4000-M65L-Hybrid', 460000, 1300, 185, 0.95, 300, 8600, 4, 2, 2, 5.6, 15500, 47000, 8200, 0.91, 0.21, 15, '内河、沿海', '柴油和LNG和电力', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (209, '柴油-LNG-电动混合动力系统', 'MAN-12V28/33DF-Hybrid', 480000, 1500, 175, 0.97, 300, 8800, 4, 3, 2, 6, 16500, 50000, 8500, 0.93, 0.19, 20, '内河、沿海、远洋', '柴油和LNG和电力', '双燃料', '渡轮、拖船、工作船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (210, '柴油-LNG-电动混合动力系统', 'Caterpillar-3516DF-Hybrid', 450000, 1400, 180, 0.95, 300, 8500, 4, 2, 2, 5.8, 15500, 47000, 8300, 0.92, 0.2, 20, '内河、沿海', '柴油和LNG和电力', '双燃料', '渡轮、客船、液散货船、滚装船、集装箱船、渔船、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');
INSERT INTO `powerunit` VALUES (211, '柴油-LNG-电动混合动力系统', 'Cummins-QSK95DF-Hybrid', 470000, 1600, 175, 0.96, 300, 8700, 4, 3, 2, 6, 16000, 48000, 8500, 0.92, 0.19, 20, '内河、沿海、远洋', '柴油和LNG和电力', '双燃料', '渡轮、拖船、工作船、散货船', '中型船舶', '单主机', '混合动力系统');

-- ----------------------------
-- Table structure for promotion_form
-- ----------------------------
DROP TABLE IF EXISTS `promotion_form`;
CREATE TABLE `promotion_form`  (
  `Ship_id` bigint NOT NULL AUTO_INCREMENT,
  `Engine_id` bigint NOT NULL,
  `PropulsionType` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '推进机类型：齿轮/轴带等',
  PRIMARY KEY (`Ship_id`) USING BTREE,
  UNIQUE INDEX `推进形式表_un`(`Ship_id` ASC) USING BTREE,
  INDEX `promotion_form_FK`(`Engine_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '推进形式表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of promotion_form
-- ----------------------------
INSERT INTO `promotion_form` VALUES (1, 4, 'ikZ6rLsslw');
INSERT INTO `promotion_form` VALUES (2, 11, 'nR7Hh4X0No');
INSERT INTO `promotion_form` VALUES (3, 5, 'h1QS5ilTMT');
INSERT INTO `promotion_form` VALUES (4, 2, 'uLE5ol0SGK');
INSERT INTO `promotion_form` VALUES (5, 5, 'Ao8ltNx5T7');
INSERT INTO `promotion_form` VALUES (6, 3, 'IdFxs7pYnk');
INSERT INTO `promotion_form` VALUES (7, 5, '5UeJCC5sOJ');
INSERT INTO `promotion_form` VALUES (8, 9, 'uWQD8gsDph');
INSERT INTO `promotion_form` VALUES (9, 10, 'MpHpKVk717');
INSERT INTO `promotion_form` VALUES (10, 3, 'wYRlHEvGwq');
INSERT INTO `promotion_form` VALUES (11, 10, '1WfDDIMUxH');

-- ----------------------------
-- Table structure for propeller
-- ----------------------------
DROP TABLE IF EXISTS `propeller`;
CREATE TABLE `propeller`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键',
  `螺旋桨型号` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '螺旋桨型号',
  `螺旋桨价格` decimal(10, 2) NOT NULL COMMENT '螺旋桨价格 (元)',
  `螺旋桨推进类型` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '螺旋桨推进类型',
  `螺旋桨材质` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '螺旋桨材质',
  `螺旋桨直径` decimal(10, 2) NOT NULL COMMENT '螺旋桨直径 (mm)',
  `螺旋桨叶片数` int NOT NULL COMMENT '螺旋桨叶片数',
  `螺旋桨叶片角度` decimal(5, 2) NOT NULL COMMENT '螺旋桨叶片角度 (度)',
  `螺旋桨推力` decimal(10, 2) NOT NULL COMMENT '螺旋桨推力 (kN)',
  `螺旋桨效率` decimal(4, 2) NOT NULL COMMENT '螺旋桨效率',
  `螺旋桨重量` decimal(10, 2) NOT NULL COMMENT '螺旋桨重量 (kg)',
  `螺旋桨防腐处理` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '螺旋桨防腐处理 (是/否)',
  `维护周期` int NOT NULL COMMENT '维护周期 (h)',
  `振动等级` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '振动等级 (高/中/低)',
  `工作温度范围` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '工作温度范围 (℃)',
  `适用水域` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '适用水域 (内河/沿海/远洋)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '螺旋桨表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of propeller
-- ----------------------------
INSERT INTO `propeller` VALUES (1, 'PX-001', 80000.00, '固定螺距螺旋桨', '铝合金', 2000.00, 4, 25.00, 100.00, 0.85, 500.00, '是', 4000, '中', '-10°C~50°C', '内河');
INSERT INTO `propeller` VALUES (2, 'PX-002', 300000.00, '可调螺距螺旋桨', '不锈钢', 3500.00, 5, 30.00, 300.00, 0.90, 1500.00, '是', 6000, '低', '-20°C~60°C', '沿海');
INSERT INTO `propeller` VALUES (3, 'PX-003', 1000000.00, '方位推进器', '碳纤维', 5000.00, 4, 35.00, 500.00, 0.92, 2000.00, '否', 8000, '高', '-30°C~70°C', '远洋');
INSERT INTO `propeller` VALUES (4, 'PX-004', 250000.00, '导管螺旋桨', '铸铁', 3000.00, 3, 20.00, 200.00, 0.88, 1200.00, '是', 5000, '中', '-15°C~55°C', '内河');
INSERT INTO `propeller` VALUES (5, 'PX-005', 80000.00, '固定螺距螺旋桨', '铝合金', 2000.00, 4, 25.00, 100.00, 0.85, 500.00, '是', 4000, '中', '-10°C~50°C', '内河');
INSERT INTO `propeller` VALUES (6, 'PX-006', 90000.00, '固定螺距螺旋桨', '不锈钢', 3500.00, 5, 30.00, 300.00, 0.90, 1500.00, '是', 6000, '低', '-20°C~60°C', '内河');

-- ----------------------------
-- Table structure for propeller_data_table
-- ----------------------------
DROP TABLE IF EXISTS `propeller_data_table`;
CREATE TABLE `propeller_data_table`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `model` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '螺旋桨型号',
  `price` double NULL DEFAULT NULL COMMENT '螺旋桨价格(美元)',
  `propulsionType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '螺旋桨推进类型',
  `material` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '螺旋桨材质',
  `diameter` double NULL DEFAULT NULL COMMENT '螺旋桨直径(mm)',
  `bladeCount` int NULL DEFAULT NULL COMMENT '螺旋桨叶片数',
  `bladeAngle` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '螺旋桨叶片角度',
  `thrust` int NULL DEFAULT NULL COMMENT '螺旋桨推力(N)',
  `efficiency` double NULL DEFAULT NULL COMMENT '螺旋桨效率',
  `weight` double NULL DEFAULT NULL COMMENT '螺旋桨重量',
  `antiCorrosion` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '螺旋桨防腐处理',
  `maintenancePeriod` int NULL DEFAULT NULL COMMENT '维护周期(年)',
  `vibrationLevel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '振动等级',
  `temperatureRange` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工作温度范围',
  `applicableWaterArea` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用水域',
  `maintenancePrice` double NULL DEFAULT NULL COMMENT '维护成本( 美元)',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 43 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '螺旋桨数据表\r\n' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of propeller_data_table
-- ----------------------------
INSERT INTO `propeller_data_table` VALUES (1, 'Kamewa FPP 1000', 15000, '定距桨', '镍铝青铜', 1000, 4, '固定', 70000, 0.82, 1000, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '沿海、远洋', 7000);
INSERT INTO `propeller_data_table` VALUES (2, 'Brunton 12x12', 1200, '定距桨', '铝合金', 305, 3, '固定', 10000, 0.75, 5, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 500);
INSERT INTO `propeller_data_table` VALUES (3, 'Rolls-Royce Kamewa 63 E3', 30000, '可调距桨', '镍铝青铜', 1600, 4, '可调', 130000, 0.87, 1800, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '沿海、远洋', 11500);
INSERT INTO `propeller_data_table` VALUES (4, 'Schottel SRP 500', 25000, '可调距桨', '不锈钢', 1400, 3, '可调', 110000, 0.85, 1400, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 10000);
INSERT INTO `propeller_data_table` VALUES (5, 'Wärtsilä CRP 2000', 100000, '对转螺旋桨', '镍铝青铜', 2000, 10, '可调', 200000, 0.9, 2500, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '沿海、远洋', 15000);
INSERT INTO `propeller_data_table` VALUES (6, 'Rolls-Royce Kamewa CRP 1800', 90000, '对转螺旋桨', '镍铝青铜', 1800, 8, '可调', 180000, 0.88, 2300, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '沿海、远洋', 14000);
INSERT INTO `propeller_data_table` VALUES (7, 'Schottel SRP 450', 25000, '导管螺旋桨', '不锈钢', 1500, 3, '可调', 120000, 0.86, 1500, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 10000);
INSERT INTO `propeller_data_table` VALUES (8, 'Kamewa Ducted 1200', 20000, '导管螺旋桨', '镍铝青铜', 1200, 4, '可调', 100000, 0.84, 1200, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 9000);
INSERT INTO `propeller_data_table` VALUES (9, 'Torqeedo Deep Blue', 20000, '电动螺旋桨', '复合材料', 800, 3, '固定', 60000, 0.83, 800, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 7500);
INSERT INTO `propeller_data_table` VALUES (10, 'Elco Electric Propeller', 15000, '电动螺旋桨', '不锈钢', 600, 3, '固定', 40000, 0.81, 600, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 6000);
INSERT INTO `propeller_data_table` VALUES (11, 'Mercury 14x17H', 1500, '定距桨', '不锈钢', 355, 3, '固定', 12000, 0.77, 6, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 600);
INSERT INTO `propeller_data_table` VALUES (12, 'Volvo Penta AQ22', 2000, '定距桨', '镍铝青铜', 508, 3, '固定', 20000, 0.79, 10, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 800);
INSERT INTO `propeller_data_table` VALUES (13, 'Yamaha 19x12', 1800, '定距桨', '不锈钢', 483, 3, '固定', 18000, 0.78, 8, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 700);
INSERT INTO `propeller_data_table` VALUES (14, 'Wärtsilä LIPS 2800', 210000, '可调距桨', '镍铝青铜', 1900, 5, '可调', 190000, 0.89, 2300, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '沿海、远洋', 12500);
INSERT INTO `propeller_data_table` VALUES (15, 'Rolls-Royce Kamewa 55 E3', 170000, '可调距桨', '镍铝青铜', 1500, 4, '可调', 120000, 0.86, 1700, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '沿海、远洋', 11000);
INSERT INTO `propeller_data_table` VALUES (16, 'Schottel SRP 250', 160000, '可调距桨', '不锈钢', 1100, 3, '可调', 80000, 0.82, 1100, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 9500);
INSERT INTO `propeller_data_table` VALUES (17, 'Wärtsilä CRP 1600', 85000, '对转螺旋桨', '镍铝青铜', 1600, 8, '可调', 160000, 0.87, 2100, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '沿海、远洋', 13000);
INSERT INTO `propeller_data_table` VALUES (18, 'Rolls-Royce Kamewa CRP 1400', 80000, '对转螺旋桨', '镍铝青铜', 1400, 8, '可调', 140000, 0.86, 1900, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '沿海、远洋', 12000);
INSERT INTO `propeller_data_table` VALUES (19, 'Wärtsilä CRP 1200', 75000, '对转螺旋桨', '镍铝青铜', 1200, 8, '可调', 120000, 0.85, 1700, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '沿海、远洋', 11000);
INSERT INTO `propeller_data_table` VALUES (20, 'Schottel SRP 400', 22000, '导管螺旋桨', '不锈钢', 1000, 3, '可调', 80000, 0.83, 1000, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 8000);
INSERT INTO `propeller_data_table` VALUES (21, 'Kamewa Ducted 1000', 18000, '导管螺旋桨', '镍铝青铜', 1000, 4, '可调', 70000, 0.82, 1000, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 7500);
INSERT INTO `propeller_data_table` VALUES (22, 'Schottel SRP 300', 15000, '导管螺旋桨', '不锈钢', 800, 3, '可调', 50000, 0.81, 800, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 7000);
INSERT INTO `propeller_data_table` VALUES (23, 'Torqeedo Cruise 4.0', 12000, '电动螺旋桨', '复合材料', 450, 3, '固定', 30000, 0.79, 450, '阳极保护', 1, 'ISO 10816-1 标准', '-20°C 至 50°C', '内河、沿海', 5500);
INSERT INTO `propeller_data_table` VALUES (24, 'Brunton 10x10', 1000, '定距桨', '铝合金', 254, 3, '固定', 8000, 0.74, 4, '阳极保护', 1, 'ISO 10816-2 标准', '-20°C 至 50°C', '内河、沿海', 400);
INSERT INTO `propeller_data_table` VALUES (25, 'Mercury 12x14H', 1400, '定距桨', '不锈钢', 305, 3, '固定', 11000, 0.76, 5, '阳极保护', 1, 'ISO 10816-3 标准', '-20°C 至 50°C', '内河、沿海', 500);
INSERT INTO `propeller_data_table` VALUES (26, 'Volvo Penta AQ18', 1800, '定距桨', '镍铝青铜', 457, 3, '固定', 18000, 0.78, 8, '阳极保护', 1, 'ISO 10816-4 标准', '-20°C 至 50°C', '内河、沿海', 600);
INSERT INTO `propeller_data_table` VALUES (27, 'Yamaha 17x14', 1600, '定距桨', '不锈钢', 432, 3, '固定', 16000, 0.77, 7, '阳极保护', 1, 'ISO 10816-5 标准', '-20°C 至 50°C', '内河、沿海', 550);
INSERT INTO `propeller_data_table` VALUES (28, 'Schottel SRP 200', 15000, '可调距桨', '不锈钢', 800, 3, '可调', 50000, 0.82, 800, '阳极保护', 1, 'ISO 10816-6 标准', '-20°C 至 50°C', '内河、沿海', 7000);
INSERT INTO `propeller_data_table` VALUES (29, 'Wärtsilä LIPS 1000', 140000, '可调距桨', '镍铝青铜', 1200, 5, '可调', 100000, 0.83, 1600, '阳极保护', 1, 'ISO 10816-7 标准', '-20°C 至 50°C', '沿海、远洋', 9000);
INSERT INTO `propeller_data_table` VALUES (30, 'Rolls-Royce Kamewa 45 E3', 130000, '可调距桨', '镍铝青铜', 1100, 4, '可调', 90000, 0.85, 1500, '阳极保护', 1, 'ISO 10816-8 标准', '-20°C 至 50°C', '沿海、远洋', 8500);

-- ----------------------------
-- Table structure for redufactor
-- ----------------------------
DROP TABLE IF EXISTS `redufactor`;
CREATE TABLE `redufactor`  (
  `Year` int NOT NULL AUTO_INCREMENT COMMENT '年份-pk',
  `ReduFactor` decimal(4, 3) NOT NULL COMMENT '折减系数',
  PRIMARY KEY (`Year`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '碳强度折减系数表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of redufactor
-- ----------------------------
INSERT INTO `redufactor` VALUES (1, 4.564);
INSERT INTO `redufactor` VALUES (2, 2.598);
INSERT INTO `redufactor` VALUES (3, 4.347);
INSERT INTO `redufactor` VALUES (4, 0.468);
INSERT INTO `redufactor` VALUES (5, 0.461);
INSERT INTO `redufactor` VALUES (6, 2.051);
INSERT INTO `redufactor` VALUES (7, 1.847);
INSERT INTO `redufactor` VALUES (8, 7.852);
INSERT INTO `redufactor` VALUES (9, 6.761);
INSERT INTO `redufactor` VALUES (10, 8.985);
INSERT INTO `redufactor` VALUES (11, 2.247);

-- ----------------------------
-- Table structure for route
-- ----------------------------
DROP TABLE IF EXISTS `route`;
CREATE TABLE `route`  (
  `Route_id` bigint NOT NULL AUTO_INCREMENT,
  `RouteCode` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '航线代码',
  `HarbourOfOrigin` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '始发港口',
  `HarbourOfArrival` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '到达港口',
  `Arrival` tinyint(1) NOT NULL DEFAULT 1 COMMENT '进港',
  `Departure` tinyint(1) NOT NULL DEFAULT 1 COMMENT '离港',
  `TotalDistance` decimal(10, 1) NOT NULL COMMENT '总距离',
  `NumberOfNauticalLeg` int NOT NULL COMMENT '航段数',
  `HeadingDirection` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '航向走向',
  `NavigationOfNauticalLeg` mediumtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '航行航段',
  PRIMARY KEY (`Route_id`) USING BTREE,
  UNIQUE INDEX `航线表_un`(`Route_id` ASC, `RouteCode` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '航线表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of route
-- ----------------------------
INSERT INTO `route` VALUES (1, 'uUQ3yYuSrh', 'jZOxvcnTCI', 'c55ar4FvGB', 0, 1, 717.9, 937, 'CZl8NJxVRM', 'Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. Sometimes you win, sometimes you learn. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. Difficult circumstances serve as a textbook of life for people. If your Internet Service Provider (ISP) does not provide direct access to its server, Secure Tunneling Protocol (SSH) / HTTP is another solution. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. A query is used to extract data from the database in a readable format according to the user\'s request. You must be the change you wish to see in the world. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. In the middle of winter I at last discovered that there was in me an invincible summer. Anyone who has ever made anything of importance was disciplined. The past has no power over the present moment. In the middle of winter I at last discovered that there was in me an invincible summer. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. Navicat provides powerful tools for working with queries: Query Editor for editing the query text directly, and Query Builder, Find Builder or Aggregate Builder for building queries visually. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. There is no way to happiness. Happiness is the way. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Difficult circumstances serve as a textbook of life for people. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. Champions keep playing until they get it right. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. I will greet this day with love in my heart. The Synchronize to Database function will give you a full picture of all database differences. I destroy my enemies when I make them my friends. Success consists of going from failure to failure without loss of enthusiasm. How we spend our days is, of course, how we spend our lives. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. The Synchronize to Database function will give you a full picture of all database differences. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Navicat 15 has added support for the system-wide dark mode. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. You cannot save people, you can just love them. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. Typically, it is employed as an encrypted version of Telnet. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. The Synchronize to Database function will give you a full picture of all database differences. The Synchronize to Database function will give you a full picture of all database differences. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. The past has no power over the present moment. The Synchronize to Database function will give you a full picture of all database differences. Success consists of going from failure to failure without loss of enthusiasm. Anyone who has never made a mistake has never tried anything new. Champions keep playing until they get it right. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. Difficult circumstances serve as a textbook of life for people. Champions keep playing until they get it right. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. All journeys have secret destinations of which the traveler is unaware. Navicat 15 has added support for the system-wide dark mode. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. I will greet this day with love in my heart. Typically, it is employed as an encrypted version of Telnet. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. Remember that failure is an event, not a person. The first step is as good as half over. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. To successfully establish a new connection to local/remote server - no matter via SSL or SSH, set the database login information in the General tab. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. You must be the change you wish to see in the world. The Synchronize to Database function will give you a full picture of all database differences. Typically, it is employed as an encrypted version of Telnet. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily.');
INSERT INTO `route` VALUES (2, 'XGcDIKDJHZ', 'Ls0YUkyzzq', 'xpEOhtBHtC', 1, 1, 124.0, 985, 'ALb39hmrAh', 'A man is not old until regrets take the place of dreams. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. Sometimes you win, sometimes you learn. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. A man’s best friends are his ten fingers. To successfully establish a new connection to local/remote server - no matter via SSL or SSH, set the database login information in the General tab. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. A query is used to extract data from the database in a readable format according to the user\'s request. The past has no power over the present moment. HTTP Tunneling is a method for connecting to a server that uses the same protocol (http://) and the same port (port 80) as a web server does. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. Genius is an infinite capacity for taking pains. The first step is as good as half over. I destroy my enemies when I make them my friends. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. Creativity is intelligence having fun. I destroy my enemies when I make them my friends. All journeys have secret destinations of which the traveler is unaware. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. Sometimes you win, sometimes you learn. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy.');
INSERT INTO `route` VALUES (3, 'sdluFBxUR9', 'Yj3yoPu9WL', 'A5cfDUANqT', 1, 1, 416.3, 611, 'uzV4uFyALA', 'Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security.');
INSERT INTO `route` VALUES (4, 'EgOpG2DKFk', 'aO2kd1dZtm', 'RLJ0BFzgVH', 0, 1, 685.0, 587, 'vlM2hrjSnG', 'Difficult circumstances serve as a textbook of life for people. You must be the change you wish to see in the world. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. The Synchronize to Database function will give you a full picture of all database differences. To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. I will greet this day with love in my heart. Remember that failure is an event, not a person. How we spend our days is, of course, how we spend our lives. Flexible settings enable you to set up a custom key for comparison and synchronization. Genius is an infinite capacity for taking pains. A man is not old until regrets take the place of dreams. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. If opportunity doesn’t knock, build a door. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. You will succeed because most people are lazy. If the plan doesn’t work, change the plan, but never the goal. Anyone who has ever made anything of importance was disciplined. You will succeed because most people are lazy. Flexible settings enable you to set up a custom key for comparison and synchronization. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. Creativity is intelligence having fun. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. What you get by achieving your goals is not as important as what you become by achieving your goals. A man is not old until regrets take the place of dreams. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. Anyone who has ever made anything of importance was disciplined. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. You must be the change you wish to see in the world. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. I may not have gone where I intended to go, but I think I have ended up where I needed to be. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. Navicat provides powerful tools for working with queries: Query Editor for editing the query text directly, and Query Builder, Find Builder or Aggregate Builder for building queries visually. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. Genius is an infinite capacity for taking pains. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. There is no way to happiness. Happiness is the way. If the Show objects under schema in navigation pane option is checked at the Preferences window, all database objects are also displayed in the pane. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. The Synchronize to Database function will give you a full picture of all database differences. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. I destroy my enemies when I make them my friends. A comfort zone is a beautiful place, but nothing ever grows there. What you get by achieving your goals is not as important as what you become by achieving your goals. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. The reason why a great man is great is that he resolves to be a great man. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. If opportunity doesn’t knock, build a door. Genius is an infinite capacity for taking pains. Success consists of going from failure to failure without loss of enthusiasm. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. The reason why a great man is great is that he resolves to be a great man. Navicat 15 has added support for the system-wide dark mode. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. Navicat provides powerful tools for working with queries: Query Editor for editing the query text directly, and Query Builder, Find Builder or Aggregate Builder for building queries visually. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. Champions keep playing until they get it right. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy.');
INSERT INTO `route` VALUES (5, 'nhr8row7LG', '0dk3X0QM83', 'hOupdFxg8H', 0, 1, 235.1, 854, 'NKnZz3wmfG', 'To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. I will greet this day with love in my heart. If you wait, all that happens is you get older. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. A query is used to extract data from the database in a readable format according to the user\'s request. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. Flexible settings enable you to set up a custom key for comparison and synchronization. The reason why a great man is great is that he resolves to be a great man. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. In the middle of winter I at last discovered that there was in me an invincible summer. Optimism is the one quality more associated with success and happiness than any other. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. To connect to a database or schema, simply double-click it in the pane. Anyone who has ever made anything of importance was disciplined. Difficult circumstances serve as a textbook of life for people. You must be the change you wish to see in the world. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. What you get by achieving your goals is not as important as what you become by achieving your goals. You must be the change you wish to see in the world. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. You must be the change you wish to see in the world. I destroy my enemies when I make them my friends. Difficult circumstances serve as a textbook of life for people. If the plan doesn’t work, change the plan, but never the goal. To connect to a database or schema, simply double-click it in the pane. Genius is an infinite capacity for taking pains. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. Navicat is a multi-connections Database Administration tool allowing you to connect to MySQL, Oracle, PostgreSQL, SQLite, SQL Server, MariaDB and/or MongoDB databases, making database administration to multiple kinds of database so easy. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane.');
INSERT INTO `route` VALUES (6, 'GhJ7ieUUKK', 'qo3NbKWDXP', '2AZN9RJnQj', 0, 1, 767.3, 348, 'VpwdjIKaJe', 'In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. The On Startup feature allows you to control what tabs appear when you launch Navicat. If you wait, all that happens is you get older. Difficult circumstances serve as a textbook of life for people. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. Optimism is the one quality more associated with success and happiness than any other. How we spend our days is, of course, how we spend our lives. To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. Navicat Monitor can be installed on any local computer or virtual machine and does not require any software installation on the servers being monitored. I destroy my enemies when I make them my friends. Anyone who has ever made anything of importance was disciplined. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. Typically, it is employed as an encrypted version of Telnet. Anyone who has never made a mistake has never tried anything new. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. The On Startup feature allows you to control what tabs appear when you launch Navicat. It wasn’t raining when Noah built the ark. If it scares you, it might be a good thing to try. Genius is an infinite capacity for taking pains. A man’s best friends are his ten fingers. A man is not old until regrets take the place of dreams. If the Show objects under schema in navigation pane option is checked at the Preferences window, all database objects are also displayed in the pane. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. If it scares you, it might be a good thing to try. To connect to a database or schema, simply double-click it in the pane. Actually it is just in an idea when feel oneself can achieve and cannot achieve. A query is used to extract data from the database in a readable format according to the user\'s request. Creativity is intelligence having fun. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. Navicat 15 has added support for the system-wide dark mode. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. Success consists of going from failure to failure without loss of enthusiasm. The reason why a great man is great is that he resolves to be a great man. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. The first step is as good as half over. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. You cannot save people, you can just love them. I will greet this day with love in my heart. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. You cannot save people, you can just love them. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. Genius is an infinite capacity for taking pains. Navicat provides powerful tools for working with queries: Query Editor for editing the query text directly, and Query Builder, Find Builder or Aggregate Builder for building queries visually. Anyone who has never made a mistake has never tried anything new. I may not have gone where I intended to go, but I think I have ended up where I needed to be. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections.');
INSERT INTO `route` VALUES (7, 'kVhJXLbOY1', '2dWKaVRXU0', '1d9iUJxCHU', 0, 0, 548.1, 772, '9ShDjdGJOh', 'Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. Typically, it is employed as an encrypted version of Telnet. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. I destroy my enemies when I make them my friends. How we spend our days is, of course, how we spend our lives. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. Genius is an infinite capacity for taking pains. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. Creativity is intelligence having fun. Flexible settings enable you to set up a custom key for comparison and synchronization. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. Navicat provides powerful tools for working with queries: Query Editor for editing the query text directly, and Query Builder, Find Builder or Aggregate Builder for building queries visually. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. To connect to a database or schema, simply double-click it in the pane. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. Navicat 15 has added support for the system-wide dark mode. The reason why a great man is great is that he resolves to be a great man. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. Actually it is just in an idea when feel oneself can achieve and cannot achieve. If the Show objects under schema in navigation pane option is checked at the Preferences window, all database objects are also displayed in the pane. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. What you get by achieving your goals is not as important as what you become by achieving your goals. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet.');
INSERT INTO `route` VALUES (8, 'tnsFhsKyI4', 'nsfLtAs0lv', '4Fy2xTNjuW', 0, 0, 48.5, 767, 'TqFYEQC5Tr', 'Sometimes you win, sometimes you learn. You will succeed because most people are lazy. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. Navicat 15 has added support for the system-wide dark mode. Navicat allows you to transfer data from one database and/or schema to another with detailed analytical process. Success consists of going from failure to failure without loss of enthusiasm. There is no way to happiness. Happiness is the way. If you wait, all that happens is you get older. All the Navicat Cloud objects are located under different projects. You can share the project to other Navicat Cloud accounts for collaboration. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. I may not have gone where I intended to go, but I think I have ended up where I needed to be. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. Navicat Monitor can be installed on any local computer or virtual machine and does not require any software installation on the servers being monitored. Genius is an infinite capacity for taking pains. How we spend our days is, of course, how we spend our lives. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. I may not have gone where I intended to go, but I think I have ended up where I needed to be. If it scares you, it might be a good thing to try. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. How we spend our days is, of course, how we spend our lives. You must be the change you wish to see in the world. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. Optimism is the one quality more associated with success and happiness than any other. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. You cannot save people, you can just love them. To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Actually it is just in an idea when feel oneself can achieve and cannot achieve.');
INSERT INTO `route` VALUES (9, 'YknnnM6Bhv', 'r1VeqMgagb', 'zI1SawjJHB', 1, 1, 313.8, 452, '5r2wYpu582', 'If the plan doesn’t work, change the plan, but never the goal. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. All journeys have secret destinations of which the traveler is unaware. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. To connect to a database or schema, simply double-click it in the pane. The past has no power over the present moment. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. The Synchronize to Database function will give you a full picture of all database differences. You must be the change you wish to see in the world. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. All journeys have secret destinations of which the traveler is unaware. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. Genius is an infinite capacity for taking pains. The first step is as good as half over. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. If opportunity doesn’t knock, build a door. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. To connect to a database or schema, simply double-click it in the pane. In the middle of winter I at last discovered that there was in me an invincible summer. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. To connect to a database or schema, simply double-click it in the pane. How we spend our days is, of course, how we spend our lives. Creativity is intelligence having fun. How we spend our days is, of course, how we spend our lives. What you get by achieving your goals is not as important as what you become by achieving your goals. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. The Navigation pane employs tree structure which allows you to take action upon the database and their objects through their pop-up menus quickly and easily. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. To successfully establish a new connection to local/remote server - no matter via SSL or SSH, set the database login information in the General tab. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. Champions keep playing until they get it right. Anyone who has ever made anything of importance was disciplined. The first step is as good as half over. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. The first step is as good as half over. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. All journeys have secret destinations of which the traveler is unaware. Sometimes you win, sometimes you learn. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. Success consists of going from failure to failure without loss of enthusiasm. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. It can also manage cloud databases such as Amazon Redshift, Amazon RDS, Alibaba Cloud. Features in Navicat are sophisticated enough to provide professional developers for all their specific needs, yet easy to learn for users who are new to database server. If the Show objects under schema in navigation pane option is checked at the Preferences window, all database objects are also displayed in the pane. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. If the Show objects under schema in navigation pane option is checked at the Preferences window, all database objects are also displayed in the pane. A man is not old until regrets take the place of dreams. To open a query using an external editor, control-click it and select Open with External Editor. You can set the file path of an external editor in Preferences. You cannot save people, you can just love them. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. Navicat 15 has added support for the system-wide dark mode. The Main Window consists of several toolbars and panes for you to work on connections, database objects and advanced tools. The Synchronize to Database function will give you a full picture of all database differences. Typically, it is employed as an encrypted version of Telnet. Genius is an infinite capacity for taking pains. The On Startup feature allows you to control what tabs appear when you launch Navicat. How we spend our days is, of course, how we spend our lives. Actually it is just in an idea when feel oneself can achieve and cannot achieve. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. You must be the change you wish to see in the world. I destroy my enemies when I make them my friends. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. You cannot save people, you can just love them. What you get by achieving your goals is not as important as what you become by achieving your goals. You must be the change you wish to see in the world. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. If it scares you, it might be a good thing to try. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. In the middle of winter I at last discovered that there was in me an invincible summer. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. The past has no power over the present moment. The Information Pane shows the detailed object information, project activities, the DDL of database objects, object dependencies, membership of users/roles and preview. Remember that failure is an event, not a person. The first step is as good as half over. The On Startup feature allows you to control what tabs appear when you launch Navicat. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. Actually it is just in an idea when feel oneself can achieve and cannot achieve. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms.');
INSERT INTO `route` VALUES (10, 'yAmslYy6Ke', 'wp9oOTd6sV', 'F5pGNvYv4X', 0, 1, 521.5, 985, '9uaP2Qd9bH', 'I may not have gone where I intended to go, but I think I have ended up where I needed to be. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. How we spend our days is, of course, how we spend our lives. Remember that failure is an event, not a person. Optimism is the one quality more associated with success and happiness than any other. Navicat Monitor can be installed on any local computer or virtual machine and does not require any software installation on the servers being monitored. If the Show objects under schema in navigation pane option is checked at the Preferences window, all database objects are also displayed in the pane. I will greet this day with love in my heart. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. After logged in the Navicat Cloud feature, the Navigation pane will be divided into Navicat Cloud and My Connections sections. If your Internet Service Provider (ISP) does not provide direct access to its server, Secure Tunneling Protocol (SSH) / HTTP is another solution. I destroy my enemies when I make them my friends. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. In the middle of winter I at last discovered that there was in me an invincible summer. If it scares you, it might be a good thing to try. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. If you wait, all that happens is you get older. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. Navicat 15 has added support for the system-wide dark mode. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. Difficult circumstances serve as a textbook of life for people. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. All journeys have secret destinations of which the traveler is unaware. Instead of wondering when your next vacation is, maybe you should set up a life you don’t need to escape from. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. If your Internet Service Provider (ISP) does not provide direct access to its server, Secure Tunneling Protocol (SSH) / HTTP is another solution. Import Wizard allows you to import data to tables/collections from CSV, TXT, XML, DBF and more. Secure Sockets Layer(SSL) is a protocol for transmitting private documents via the Internet. How we spend our days is, of course, how we spend our lives. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. If your Internet Service Provider (ISP) does not provide direct access to its server, Secure Tunneling Protocol (SSH) / HTTP is another solution. If your Internet Service Provider (ISP) does not provide direct access to its server, Secure Tunneling Protocol (SSH) / HTTP is another solution. Typically, it is employed as an encrypted version of Telnet. A query is used to extract data from the database in a readable format according to the user\'s request. You must be the change you wish to see in the world. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. It wasn’t raining when Noah built the ark. In the middle of winter I at last discovered that there was in me an invincible summer. All journeys have secret destinations of which the traveler is unaware. A man’s best friends are his ten fingers. You cannot save people, you can just love them. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. After logged in the Navicat Cloud feature, the Navigation pane will be divided into Navicat Cloud and My Connections sections. If it scares you, it might be a good thing to try. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. I destroy my enemies when I make them my friends. Navicat 15 has added support for the system-wide dark mode. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. Creativity is intelligence having fun. The Synchronize to Database function will give you a full picture of all database differences. Navicat Cloud could not connect and access your databases. By which it means, it could only store your connection settings, queries, model files, and virtual group; your database passwords and data (e.g. tables, views, etc) will not be stored to Navicat Cloud. The past has no power over the present moment. All the Navicat Cloud objects are located under different projects. You can share the project to other Navicat Cloud accounts for collaboration. You can select any connections, objects or projects, and then select the corresponding buttons on the Information Pane. To connect to a database or schema, simply double-click it in the pane. If opportunity doesn’t knock, build a door. SQL Editor allows you to create and edit SQL text, prepare and execute selected queries. I may not have gone where I intended to go, but I think I have ended up where I needed to be. Navicat provides a wide range advanced features, such as compelling code editing capabilities, smart code-completion, SQL formatting, and more. A query is used to extract data from the database in a readable format according to the user\'s request. It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. I will greet this day with love in my heart.');
INSERT INTO `route` VALUES (11, 'eeZbzx8fSF', 'jChN5IiHlA', 'pNyrHH35XZ', 1, 1, 288.9, 593, 'D5M45YUKqk', 'It is used while your ISPs do not allow direct connections, but allows establishing HTTP connections. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. Navicat authorizes you to make connection to remote servers running on different platforms (i.e. Windows, macOS, Linux and UNIX), and supports PAM and GSSAPI authentication. Genius is an infinite capacity for taking pains. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. The repository database can be an existing MySQL, MariaDB, PostgreSQL, SQL Server, or Amazon RDS instance. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. What you get by achieving your goals is not as important as what you become by achieving your goals. Navicat Data Modeler is a powerful and cost-effective database design tool which helps you build high-quality conceptual, logical and physical data models. The reason why a great man is great is that he resolves to be a great man. How we spend our days is, of course, how we spend our lives. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. A man’s best friends are his ten fingers. Flexible settings enable you to set up a custom key for comparison and synchronization. In the middle of winter I at last discovered that there was in me an invincible summer. You must be the change you wish to see in the world. In other words, Navicat provides the ability for data in different databases and/or schemas to be kept up-to-date so that each repository contains the same information. It collects process metrics such as CPU load, RAM usage, and a variety of other resources over SSH/SNMP. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. Navicat Data Modeler enables you to build high-quality conceptual, logical and physical data models for a wide variety of audiences. To successfully establish a new connection to local/remote server - no matter via SSL, SSH or HTTP, set the database login information in the General tab. Genius is an infinite capacity for taking pains. The first step is as good as half over. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. To start working with your server in Navicat, you should first establish a connection or several connections using the Connection window. I may not have gone where I intended to go, but I think I have ended up where I needed to be. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. The past has no power over the present moment. Navicat Monitor is a safe, simple and agentless remote server monitoring tool that is packed with powerful features to make your monitoring effective as possible. The On Startup feature allows you to control what tabs appear when you launch Navicat. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. Genius is an infinite capacity for taking pains. I will greet this day with love in my heart. The reason why a great man is great is that he resolves to be a great man. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. The past has no power over the present moment. In the Objects tab, you can use the List List, Detail Detail and ER Diagram ER Diagram buttons to change the object view. Always keep your eyes open. Keep watching. Because whatever you see can inspire you. How we spend our days is, of course, how we spend our lives. In the middle of winter I at last discovered that there was in me an invincible summer. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. How we spend our days is, of course, how we spend our lives. To clear or reload various internal caches, flush tables, or acquire locks, control-click your connection in the Navigation pane and select Flush and choose the flush option. You must have the reload privilege to use this feature. If you wait, all that happens is you get older. Success consists of going from failure to failure without loss of enthusiasm. It wasn’t raining when Noah built the ark. Champions keep playing until they get it right. All the Navicat Cloud objects are located under different projects. You can share the project to other Navicat Cloud accounts for collaboration. A man is not old until regrets take the place of dreams. After comparing data, the window shows the number of records that will be inserted, updated or deleted in the target. Navicat Cloud provides a cloud service for synchronizing connections, queries, model files and virtual group information from Navicat, other Navicat family members, different machines and different platforms. Flexible settings enable you to set up a custom key for comparison and synchronization. Such sessions are also susceptible to session hijacking, where a malicious user takes over your session once you have authenticated. Secure SHell (SSH) is a program to log in into another computer over a network, execute commands on a remote server, and move files from one machine to another. Navicat Monitor requires a repository to store alerts and metrics for historical analysis. Anyone who has ever made anything of importance was disciplined. Flexible settings enable you to set up a custom key for comparison and synchronization. Export Wizard allows you to export data from tables, collections, views, or query results to any available formats. SSH serves to prevent such vulnerabilities and allows you to access a remote server\'s shell without compromising security. In a Telnet session, all communications, including username and password, are transmitted in plain-text, allowing anyone to listen-in on your session and steal passwords and other information. Success consists of going from failure to failure without loss of enthusiasm. A comfort zone is a beautiful place, but nothing ever grows there. Sometimes you win, sometimes you learn. It provides strong authentication and secure encrypted communications between two hosts, known as SSH Port Forwarding (Tunneling), over an insecure network. To get a secure connection, the first thing you need to do is to install OpenSSL Library and download Database Source. Monitored servers include MySQL, MariaDB and SQL Server, and compatible with cloud databases like Amazon RDS, Amazon Aurora, Oracle Cloud, Google Cloud and Microsoft Azure. The past has no power over the present moment. In the middle of winter I at last discovered that there was in me an invincible summer. With its well-designed Graphical User Interface(GUI), Navicat lets you quickly and easily create, organize, access and share information in a secure and easy way.');

-- ----------------------------
-- Table structure for route2nautical_leg
-- ----------------------------
DROP TABLE IF EXISTS `route2nautical_leg`;
CREATE TABLE `route2nautical_leg`  (
  `Route_Section_id` bigint NOT NULL AUTO_INCREMENT,
  `Section_id` bigint NOT NULL,
  `Route_id` bigint NOT NULL,
  PRIMARY KEY (`Route_Section_id`) USING BTREE,
  UNIQUE INDEX `航线航段关系表_un`(`Route_Section_id` ASC) USING BTREE,
  INDEX `route2nautical_leg_FK`(`Section_id` ASC) USING BTREE,
  INDEX `route2nautical_leg_FK_1`(`Route_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '航线航段关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of route2nautical_leg
-- ----------------------------
INSERT INTO `route2nautical_leg` VALUES (1, 11, 11);
INSERT INTO `route2nautical_leg` VALUES (2, 1, 3);
INSERT INTO `route2nautical_leg` VALUES (3, 4, 1);
INSERT INTO `route2nautical_leg` VALUES (4, 4, 3);
INSERT INTO `route2nautical_leg` VALUES (5, 3, 5);
INSERT INTO `route2nautical_leg` VALUES (6, 9, 9);
INSERT INTO `route2nautical_leg` VALUES (7, 2, 4);
INSERT INTO `route2nautical_leg` VALUES (8, 2, 8);
INSERT INTO `route2nautical_leg` VALUES (9, 2, 2);
INSERT INTO `route2nautical_leg` VALUES (10, 5, 6);
INSERT INTO `route2nautical_leg` VALUES (11, 11, 6);

-- ----------------------------
-- Table structure for shaft
-- ----------------------------
DROP TABLE IF EXISTS `shaft`;
CREATE TABLE `shaft`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `轴型号` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '轴型号',
  `轴价格` decimal(10, 2) NOT NULL COMMENT '轴价格',
  `轴长度` decimal(10, 2) NOT NULL COMMENT '轴长度(mm)',
  `轴直径` decimal(10, 2) NOT NULL COMMENT '轴直径(mm)',
  `轴材质` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '轴材质',
  `轴最大扭矩` decimal(10, 2) NOT NULL COMMENT '轴最大扭矩(Nm)',
  `轴疲劳寿命` int NOT NULL COMMENT '轴疲劳寿命(h)',
  `轴重量` decimal(10, 2) NOT NULL COMMENT '轴重量(kg)',
  `轴防腐处理` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '轴防腐处理',
  `维护周期` int NOT NULL COMMENT '维护周期(h)',
  `振动等级` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '振动等级',
  `工作温度范围` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '工作温度范围',
  `适用水域` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '适用水域',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '轴表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of shaft
-- ----------------------------
INSERT INTO `shaft` VALUES (1, 'PS-001', 13276.00, 2537.80, 102.34, '合金钢', 2543.78, 12000, 360.42, '是', 2000, '中', '-10°C~50°C', '内河');
INSERT INTO `shaft` VALUES (2, 'PS-002', 14481.80, 1776.50, 76.89, '不锈钢', 3987.11, 18000, 420.73, '否', 3500, '低', '-30°C~60°C', '沿海');
INSERT INTO `shaft` VALUES (3, 'PS-003', 11128.40, 1298.30, 110.23, '碳钢', 3176.32, 14000, 285.21, '是', 1500, '高', '-20°C~40°C', '远洋');
INSERT INTO `shaft` VALUES (4, 'PS-004', 18897.00, 2895.60, 89.56, '不锈钢', 4502.17, 5000, 199.68, '否', 3000, '中', '-10°C~50°C', '内河');
INSERT INTO `shaft` VALUES (5, 'PS-005', 10512.00, 1450.20, 120.75, '合金钢', 1456.49, 16000, 340.89, '是', 4000, '中', '-20°C~40°C', '沿海');
INSERT INTO `shaft` VALUES (6, 'PS-006', 11128.40, 1298.30, 110.23, '碳钢', 3176.32, 14000, 285.21, '是', 1500, '高', '-20°C~40°C', '内河');
INSERT INTO `shaft` VALUES (7, 'PS-007', 13276.00, 2537.80, 102.34, '合金钢', 2543.78, 12000, 360.42, '是', 2000, '中', '-10°C~50°C', '内河');

-- ----------------------------
-- Table structure for shaft_moto2power_system
-- ----------------------------
DROP TABLE IF EXISTS `shaft_moto2power_system`;
CREATE TABLE `shaft_moto2power_system`  (
  `SM2PS_id` bigint NOT NULL AUTO_INCREMENT,
  `Sys_id` bigint NULL DEFAULT NULL COMMENT '动力系统表主键',
  `ShaftMotor_id` bigint NULL DEFAULT NULL COMMENT '轴马达表主键',
  PRIMARY KEY (`SM2PS_id`) USING BTREE,
  INDEX `shaft_moto2power_system_FK_1`(`ShaftMotor_id` ASC) USING BTREE,
  INDEX `shaft_moto2power_system_FK`(`Sys_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '轴马达与动力系统参数表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of shaft_moto2power_system
-- ----------------------------
INSERT INTO `shaft_moto2power_system` VALUES (1, 1, 1);
INSERT INTO `shaft_moto2power_system` VALUES (2, 5, 3);
INSERT INTO `shaft_moto2power_system` VALUES (3, 5, 11);
INSERT INTO `shaft_moto2power_system` VALUES (4, 8, 2);
INSERT INTO `shaft_moto2power_system` VALUES (5, 4, 3);
INSERT INTO `shaft_moto2power_system` VALUES (6, 5, 10);
INSERT INTO `shaft_moto2power_system` VALUES (7, 7, 10);
INSERT INTO `shaft_moto2power_system` VALUES (8, 8, 9);
INSERT INTO `shaft_moto2power_system` VALUES (9, 7, 5);
INSERT INTO `shaft_moto2power_system` VALUES (10, 5, 11);
INSERT INTO `shaft_moto2power_system` VALUES (11, 6, 6);

-- ----------------------------
-- Table structure for shaft_motor
-- ----------------------------
DROP TABLE IF EXISTS `shaft_motor`;
CREATE TABLE `shaft_motor`  (
  `ShaftMotor_id` bigint NOT NULL AUTO_INCREMENT,
  `ShaftMotorType` bigint NOT NULL COMMENT '轴马达类型',
  `Manufacturer` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '制造厂',
  `Power` decimal(15, 2) NOT NULL COMMENT '功率',
  `ShaftMotorEfficiency` decimal(10, 2) NOT NULL COMMENT '轴马达效率',
  `NumberOfUnit` int NOT NULL COMMENT '台数',
  PRIMARY KEY (`ShaftMotor_id`) USING BTREE,
  UNIQUE INDEX `shaft_motor`(`ShaftMotorType` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '轴马达表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of shaft_motor
-- ----------------------------
INSERT INTO `shaft_motor` VALUES (1, 287, 'CB174id6p2', 932.18, 998.12, 834);
INSERT INTO `shaft_motor` VALUES (2, 631, 'EukwWStFkb', 612.41, 43.55, 488);
INSERT INTO `shaft_motor` VALUES (3, 105, 'fArcAGHFGX', 513.47, 88.23, 864);
INSERT INTO `shaft_motor` VALUES (4, 184, 't5rl7fwDUq', 712.72, 730.89, 937);
INSERT INTO `shaft_motor` VALUES (5, 510, 'lsKWzAKPWp', 824.23, 406.56, 795);
INSERT INTO `shaft_motor` VALUES (6, 346, 'gQXl8VapNW', 554.65, 231.91, 712);
INSERT INTO `shaft_motor` VALUES (7, 84, 'mhTMEwtJhq', 618.88, 220.56, 320);
INSERT INTO `shaft_motor` VALUES (8, 519, 'NZvI7srpva', 862.58, 412.20, 228);
INSERT INTO `shaft_motor` VALUES (9, 866, 'ceea1HkP6q', 23.95, 64.48, 895);
INSERT INTO `shaft_motor` VALUES (10, 573, 'HEC1NKGT7t', 402.44, 787.61, 364);
INSERT INTO `shaft_motor` VALUES (11, 558, '8J2XsAlNUZ', 747.32, 607.10, 267);

-- ----------------------------
-- Table structure for stern_shaft_data_table
-- ----------------------------
DROP TABLE IF EXISTS `stern_shaft_data_table`;
CREATE TABLE `stern_shaft_data_table`  (
  `id` int NOT NULL AUTO_INCREMENT,
  `tailShaftModel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '尾轴型号',
  `diameter` double NULL DEFAULT NULL COMMENT '直径 (mm)',
  `length` double NULL DEFAULT NULL COMMENT '长度 (mm)',
  `material` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '材料',
  `surfaceTreatment` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表面处理',
  `bearingType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '轴承类型',
  `bearingPosition` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '轴承位置',
  `lubricationMethod` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '润滑方式',
  `sealingMethod` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '密封方式',
  `connectionMethod` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '连接方式',
  `maxTorque` double NULL DEFAULT NULL COMMENT '最大扭矩 (Nm)',
  `maxSpeed` double NULL DEFAULT NULL COMMENT '最大转速 (rpm)',
  `allowableStress` double NULL DEFAULT NULL COMMENT '许用应力 (MPa)',
  `fatigueStrength` double NULL DEFAULT NULL COMMENT '疲劳强度 (MPa)',
  `corrosionResistance` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '抗腐蚀性能',
  `temperatureRange` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '温度范围 (°C)',
  `toleranceRequirement` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '公差要求 (mm)',
  `weight` double NULL DEFAULT NULL COMMENT '质量 (kg)',
  `manufacturer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生产厂家',
  `certificationStandard` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '认证标准',
  `price` double NULL DEFAULT NULL COMMENT '价格 (USD)',
  `maintenanceInterval` double NULL DEFAULT NULL COMMENT '维护周期 (年)',
  `maintenancePrice` double NULL DEFAULT NULL COMMENT '维护成本 (USD/year)',
  `applicableWaterArea` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用水域',
  `applicablePowerSystem` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '适用动力系统',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '尾轴数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stern_shaft_data_table
-- ----------------------------
INSERT INTO `stern_shaft_data_table` VALUES (1, 'Reintjes T510', 150, 2000, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 1200, 1500, 300, 200, '优秀', '-20°C to 80°C', '±0.05', 500, 'Reintjes', 'ABS, BV, DNV', 12000, 1.5, 500, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统');
INSERT INTO `stern_shaft_data_table` VALUES (2, 'ZF 2050 CP', 160, 2200, '不锈钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 1500, 1600, 320, 220, '优秀', '-20°C to 80°C', '±0.05', 550, 'ZF', 'ABS, BV, DNV', 14000, 1.5, 600, '沿海, 远洋', '低碳/零碳内燃机, 混合动力系统, 燃料电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (3, 'Renk TWD 116', 170, 2400, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 1800, 1700, 340, 240, '优秀', '-20°C to 80°C', '±0.05', 600, 'Renk', 'ABS, BV, DNV', 16000, 1.5, 700, '内河, 沿海, 远洋', '低碳/零碳内燃机,  混合动力系统, 动力电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (4, 'Flender W550', 180, 2600, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 2000, 1800, 360, 260, '优秀', '-20°C to 80°C', '±0.05', 650, 'Flender', 'ABS, BV, DNV', 18000, 1.5, 800, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统, 燃料电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (5, 'Brevini P7000', 190, 2800, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 2200, 1900, 380, 280, '优秀', '-20°C to 80°C', '±0.05', 700, 'Brevini', 'ABS, BV, DNV', 20000, 1.5, 900, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统, 动力电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (6, 'Reintjes T610', 200, 3000, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 2400, 2000, 400, 300, '优秀', '-20°C to 80°C', '±0.05', 750, 'Reintjes', 'ABS, BV, DNV', 22000, 1.5, 1000, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统');
INSERT INTO `stern_shaft_data_table` VALUES (7, 'ZF 3050 CP', 210, 3200, '不锈钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 2600, 2100, 420, 320, '优秀', '-20°C to 80°C', '±0.05', 800, 'ZF', 'ABS, BV, DNV', 24000, 1.5, 1100, '沿海, 远洋', '低碳/零碳内燃机, 混合动力系统, 燃料电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (8, 'Renk TWD 126', 220, 3400, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 2800, 2200, 440, 340, '优秀', '-20°C to 80°C', '±0.05', 850, 'Renk', 'ABS, BV, DNV', 26000, 1.5, 1200, '内河, 沿海, 远洋', '低碳/零碳内燃机, 混合动力系统, 动力电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (9, 'Flender W650', 230, 3600, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 3000, 2300, 460, 360, '优秀', '-20°C to 80°C', '±0.05', 900, 'Flender', 'ABS, BV, DNV', 28000, 1.5, 1300, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统, 燃料电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (10, 'Brevini P8000', 240, 3800, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 3200, 2400, 480, 380, '优秀', '-20°C to 80°C', '±0.05', 950, 'Brevini', 'ABS, BV, DNV', 30000, 1.5, 1400, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统, 动力电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (11, 'Reintjes T710', 250, 4000, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 3400, 2500, 500, 400, '优秀', '-20°C to 80°C', '±0.05', 1000, 'Reintjes', 'ABS, BV, DNV', 32000, 1.5, 1500, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统');
INSERT INTO `stern_shaft_data_table` VALUES (12, 'ZF 4050 CP', 260, 4200, '不锈钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 3600, 2600, 520, 420, '优秀', '-20°C to 80°C', '±0.05', 1050, 'ZF', 'ABS, BV, DNV', 34000, 1.5, 1600, '沿海, 远洋', '低碳/零碳内燃机, 混合动力系统, 燃料电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (13, 'Renk TWD 136', 270, 4400, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 3800, 2700, 540, 440, '优秀', '-20°C to 80°C', '±0.05', 1100, 'Renk', 'ABS, BV, DNV', 36000, 1.5, 1700, '内河, 沿海, 远洋', '低碳/零碳内燃机, 混合动力系统, 动力电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (14, 'Flender W750', 280, 4600, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 4000, 2800, 560, 460, '优秀', '-20°C to 80°C', '±0.05', 1150, 'Flender', 'ABS, BV, DNV', 38000, 1.5, 1800, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统, 燃料电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (15, 'Brevini P9000', 290, 4800, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 4200, 2900, 580, 480, '优秀', '-20°C to 80°C', '±0.05', 1200, 'Brevini', 'ABS, BV, DNV', 40000, 1.5, 1900, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统, 动力电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (16, 'Reintjes T810', 300, 5000, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 4400, 3000, 600, 500, '优秀', '-20°C to 80°C', '±0.05', 1250, 'Reintjes', 'ABS, BV, DNV', 42000, 1.5, 2000, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统');
INSERT INTO `stern_shaft_data_table` VALUES (17, 'ZF 5050 CP', 310, 5200, '不锈钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 4600, 3100, 620, 520, '优秀', '-20°C to 80°C', '±0.05', 1300, 'ZF', 'ABS, BV, DNV', 44000, 1.5, 2100, '沿海, 远洋', '低碳/零碳内燃机, 混合动力系统, 燃料电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (18, 'Renk TWD 146', 320, 5400, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 4800, 3200, 640, 540, '优秀', '-20°C to 80°C', '±0.05', 1350, 'Renk', 'ABS, BV, DNV', 46000, 1.5, 2200, '内河, 沿海, 远洋', '低碳/零碳内燃机, 混合动力系统, 动力电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (19, 'Flender W850', 330, 5600, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 5000, 3300, 660, 560, '优秀', '-20°C to 80°C', '±0.05', 1400, 'Flender', 'ABS, BV, DNV', 50000, 1.5, 2300, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统, 燃料电池系统');
INSERT INTO `stern_shaft_data_table` VALUES (20, 'Brevini P10000', 340, 5800, '高强度合金钢', '镀锌', '滚动轴承', '中部', '油浴润滑', '机械密封', '法兰连接', 5200, 3400, 680, 580, '优秀', '-20°C to 80°C', '±0.05', 1450, 'Brevini', 'ABS, BV, DNV', 52000, 1.5, 2400, '内河, 沿海', '低碳/零碳内燃机, 混合动力系统, 燃料电池系统');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `userAccount` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `userPassword` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `unionId` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '微信开放平台id',
  `mpOpenId` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '公众号openId',
  `userName` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `userAvatar` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户头像',
  `userProfile` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '用户简介',
  `userRole` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user' COMMENT '用户角色：user/admin/ban',
  `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updateTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `isDelete` tinyint NOT NULL DEFAULT 0 COMMENT '是否删除',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_unionId`(`unionId` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (3, 'testUser', 'password', NULL, NULL, 'Test User', NULL, NULL, 'user', '2024-11-15 15:02:19', '2024-11-15 15:02:19', 0);
INSERT INTO `user` VALUES (4, 'testUser', 'password', '', '', 'Test User', '', '', '', '2024-11-15 15:22:58', '2024-11-15 15:22:58', 0);
INSERT INTO `user` VALUES (5, 'zaq123', 'fafd3f91c2063fe151259b373fc42b29', NULL, NULL, NULL, NULL, NULL, 'user', '2024-11-15 16:23:17', '2024-11-15 16:23:17', 0);
INSERT INTO `user` VALUES (6, 'zaq123_222', 'fafd3f91c2063fe151259b373fc42b29', NULL, NULL, NULL, NULL, NULL, 'user', '2024-11-15 16:25:48', '2024-11-15 16:25:48', 0);
INSERT INTO `user` VALUES (7, 'zaq12345', 'fafd3f91c2063fe151259b373fc42b29', NULL, NULL, NULL, NULL, NULL, 'user', '2024-11-15 16:33:03', '2024-11-15 16:33:03', 0);
INSERT INTO `user` VALUES (8, 'zaq1234', 'fafd3f91c2063fe151259b373fc42b29', NULL, NULL, 'zaq789', 'string', 'string', 'admin', '2024-11-17 16:51:18', '2024-11-18 13:09:41', 0);
INSERT INTO `user` VALUES (9, 'zaq789', 'fafd3f91c2063fe151259b373fc42b29', NULL, NULL, 'zaq789', '4444', NULL, 'user', '2024-11-18 11:16:33', '2024-11-18 11:16:33', 0);
INSERT INTO `user` VALUES (11, 'zaq1111', 'fafd3f91c2063fe151259b373fc42b29', NULL, NULL, 'zxq2222', '4444', '6666', 'user', '2024-11-18 11:25:07', '2024-11-18 13:04:15', 0);
INSERT INTO `user` VALUES (12, 'ssss', 'fafd3f91c2063fe151259b373fc42b29', NULL, NULL, 'zxq1111', 'dddd', NULL, 'ffff', '2024-11-18 13:01:36', '2024-11-18 13:02:31', 1);

-- ----------------------------
-- Table structure for water_area
-- ----------------------------
DROP TABLE IF EXISTS `water_area`;
CREATE TABLE `water_area`  (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '水域id',
  `WaterAreaName` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '水域名称',
  `LevelOfNavigationArea` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL COMMENT '航区等级',
  `MinimumBendingRadiusOfNavigationArea` decimal(10, 1) NOT NULL COMMENT '航区最小弯曲半径',
  `AverageWaterDepth` decimal(10, 1) NOT NULL COMMENT '平均水深',
  `MaximumWaterDepth` decimal(10, 1) NOT NULL COMMENT '最大水深',
  `MinimumWaterDepth` decimal(10, 1) NOT NULL COMMENT '最小水深',
  `NumberOfIslands` int NOT NULL COMMENT '岛屿数量',
  `WaterLength` decimal(10, 1) NOT NULL COMMENT '水域长度',
  `AverageWidth` decimal(10, 1) NOT NULL COMMENT '平均宽度',
  `MaximumWidth` decimal(10, 1) NOT NULL COMMENT '最大宽度',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `水域表_un`(`id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '水域表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of water_area
-- ----------------------------
INSERT INTO `water_area` VALUES (1, 'Zeng Xiuying', 'tBvt41SnB1', 727.7, 877.8, 599.5, 291.8, 375, 830.4, 884.8, 840.2);
INSERT INTO `water_area` VALUES (2, 'Lu Jialun', 'XFbpi2y2So', 463.2, 847.0, 448.0, 90.5, 902, 579.7, 920.9, 936.5);
INSERT INTO `water_area` VALUES (3, 'William Harris', 'qiKE1I2Yxy', 705.5, 321.7, 249.9, 315.1, 96, 166.2, 746.4, 499.6);
INSERT INTO `water_area` VALUES (4, 'Nicole Washington', 'YJgMFku708', 121.5, 113.6, 348.1, 157.7, 796, 281.6, 750.6, 322.9);
INSERT INTO `water_area` VALUES (5, 'Yuen Wai Man', '1mXCUY0nXA', 957.3, 872.0, 980.7, 810.2, 901, 253.9, 742.9, 890.9);
INSERT INTO `water_area` VALUES (6, 'Tam Ka Fai', 'K54iQ8qeVx', 514.3, 730.1, 802.3, 966.8, 266, 592.6, 980.7, 987.4);
INSERT INTO `water_area` VALUES (7, 'Shen Zitao', 'P67GmGoXFM', 47.7, 123.9, 763.4, 576.3, 118, 1.7, 777.0, 996.5);
INSERT INTO `water_area` VALUES (8, 'Wada Aoshi', 'eQ1q6OCV1I', 94.1, 378.4, 343.0, 188.0, 120, 53.8, 922.0, 567.3);
INSERT INTO `water_area` VALUES (9, 'Ma Yunxi', 'n88KzHM4ru', 396.3, 510.8, 994.2, 698.4, 805, 877.4, 864.3, 320.7);
INSERT INTO `water_area` VALUES (10, 'Mori Kenta', 'UGl5drrfS8', 763.5, 310.4, 574.8, 453.6, 395, 608.1, 797.7, 271.0);
INSERT INTO `water_area` VALUES (11, 'Kudo Riku', '0Lu2coawtb', 70.3, 889.5, 940.5, 895.4, 742, 445.0, 349.3, 998.6);
INSERT INTO `water_area` VALUES (12, 'April Black', 'gI5vNec7S0', 204.0, 408.3, 108.0, 637.8, 708, 845.4, 502.8, 162.7);
INSERT INTO `water_area` VALUES (13, 'Takahashi Ikki', '2jvuvA67VZ', 732.8, 50.3, 63.8, 672.3, 575, 103.3, 572.8, 891.7);
INSERT INTO `water_area` VALUES (14, 'Elizabeth Henderson', '3HWMBxcOEP', 544.8, 187.1, 82.8, 134.6, 632, 244.5, 626.9, 313.9);
INSERT INTO `water_area` VALUES (15, 'Kondo Yamato', '29yGyfqb52', 782.8, 469.0, 409.7, 221.2, 433, 84.9, 751.2, 775.2);
INSERT INTO `water_area` VALUES (16, 'Takada Akina', 'Fs5TRUcCEY', 563.9, 317.1, 843.9, 102.7, 976, 253.5, 868.0, 543.7);
INSERT INTO `water_area` VALUES (17, 'Mario Hughes', '4BVdeDPLaq', 547.3, 548.6, 191.8, 915.5, 902, 10.9, 657.8, 440.4);
INSERT INTO `water_area` VALUES (18, 'Barbara Olson', 'n3cpqPyNNF', 575.8, 555.8, 529.5, 164.7, 956, 299.2, 361.2, 65.4);
INSERT INTO `water_area` VALUES (19, 'Kaneko Miu', 'ES4yLzkBNv', 424.1, 566.5, 685.0, 516.9, 229, 340.9, 426.6, 891.1);
INSERT INTO `water_area` VALUES (20, 'Cui Yunxi', 'Cn6vUtA8oD', 603.5, 662.7, 582.0, 763.1, 606, 555.8, 776.8, 913.4);
INSERT INTO `water_area` VALUES (21, 'Kinoshita Riku', 'J8CXTEJCTW', 971.0, 656.6, 560.7, 360.0, 633, 361.7, 611.7, 320.1);

-- ----------------------------
-- Table structure for water_area2nautical_leg
-- ----------------------------
DROP TABLE IF EXISTS `water_area2nautical_leg`;
CREATE TABLE `water_area2nautical_leg`  (
  `WaterArea_Section_id` bigint NOT NULL AUTO_INCREMENT,
  `Section_id` bigint NOT NULL,
  `WaterArea_id` bigint NOT NULL,
  PRIMARY KEY (`WaterArea_Section_id`) USING BTREE,
  UNIQUE INDEX `水域航段关系表_un`(`WaterArea_Section_id` ASC) USING BTREE,
  INDEX `water_area2nautical_leg_FK`(`Section_id` ASC) USING BTREE,
  INDEX `water_area2nautical_leg_FK_1`(`WaterArea_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '水域航段关系表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of water_area2nautical_leg
-- ----------------------------
INSERT INTO `water_area2nautical_leg` VALUES (1, 2, 11);
INSERT INTO `water_area2nautical_leg` VALUES (2, 5, 4);
INSERT INTO `water_area2nautical_leg` VALUES (3, 4, 6);
INSERT INTO `water_area2nautical_leg` VALUES (4, 2, 1);
INSERT INTO `water_area2nautical_leg` VALUES (5, 11, 11);
INSERT INTO `water_area2nautical_leg` VALUES (6, 5, 9);
INSERT INTO `water_area2nautical_leg` VALUES (7, 6, 2);
INSERT INTO `water_area2nautical_leg` VALUES (8, 11, 7);
INSERT INTO `water_area2nautical_leg` VALUES (9, 10, 7);
INSERT INTO `water_area2nautical_leg` VALUES (10, 8, 6);
INSERT INTO `water_area2nautical_leg` VALUES (11, 11, 3);

-- ----------------------------
-- Table structure for water_area_adaptation
-- ----------------------------
DROP TABLE IF EXISTS `water_area_adaptation`;
CREATE TABLE `water_area_adaptation`  (
  `Sys_id` bigint NOT NULL COMMENT 'FK',
  `WaterArea_id` bigint NOT NULL COMMENT 'FK',
  `Applicability` int NOT NULL DEFAULT 1 COMMENT '适用性',
  `WaterAreaAdaptation_id` bigint NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`WaterAreaAdaptation_id`) USING BTREE,
  INDEX `water_area_adaptation_FK_1`(`WaterArea_id` ASC) USING BTREE,
  INDEX `water_area_adaptation_FK`(`Sys_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb3 COLLATE = utf8mb3_general_ci COMMENT = '水域适配表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of water_area_adaptation
-- ----------------------------
INSERT INTO `water_area_adaptation` VALUES (1, 3, 252, 1);
INSERT INTO `water_area_adaptation` VALUES (11, 7, 848, 2);
INSERT INTO `water_area_adaptation` VALUES (3, 5, 854, 3);
INSERT INTO `water_area_adaptation` VALUES (11, 11, 341, 4);
INSERT INTO `water_area_adaptation` VALUES (7, 10, 920, 5);
INSERT INTO `water_area_adaptation` VALUES (9, 5, 166, 6);
INSERT INTO `water_area_adaptation` VALUES (1, 8, 382, 7);
INSERT INTO `water_area_adaptation` VALUES (1, 3, 88, 8);
INSERT INTO `water_area_adaptation` VALUES (2, 8, 650, 9);
INSERT INTO `water_area_adaptation` VALUES (11, 10, 485, 10);
INSERT INTO `water_area_adaptation` VALUES (2, 8, 533, 11);

SET FOREIGN_KEY_CHECKS = 1;
