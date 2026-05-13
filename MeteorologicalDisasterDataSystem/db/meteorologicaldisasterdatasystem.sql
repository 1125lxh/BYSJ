/*
Navicat MySQL Data Transfer

Source Server         : localhost_3306
Source Server Version : 50728
Source Host           : localhost:3306
Source Database       : meteorologicaldisasterdatasystem

Target Server Type    : MYSQL
Target Server Version : 50728
File Encoding         : 65001

Date: 2025-07-25 22:07:34
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for area_average_warning_duration
-- ----------------------------
DROP TABLE IF EXISTS `area_average_warning_duration`;
CREATE TABLE `area_average_warning_duration` (
  `area` text,
  `average_duration_hours` double DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of area_average_warning_duration
-- ----------------------------
INSERT INTO `area_average_warning_duration` VALUES ('我市全市陆域(不含深汕特别合作区)', '66.98', '1');
INSERT INTO `area_average_warning_duration` VALUES ('我市对全市陆域(含深汕特别合作区)', '25.05', '2');
INSERT INTO `area_average_warning_duration` VALUES ('我市深汕特别合作区', '24.69', '3');
INSERT INTO `area_average_warning_duration` VALUES ('坪山新', '24.08', '4');
INSERT INTO `area_average_warning_duration` VALUES ('我市深汕特别区', '24.01', '5');
INSERT INTO `area_average_warning_duration` VALUES ('坪山区和龙华区', '24', '6');
INSERT INTO `area_average_warning_duration` VALUES ('我市福田', '24', '7');
INSERT INTO `area_average_warning_duration` VALUES ('全市', '24', '8');
INSERT INTO `area_average_warning_duration` VALUES ('我市对深汕特别合作区', '24', '9');
INSERT INTO `area_average_warning_duration` VALUES ('宝安', '24', '10');
INSERT INTO `area_average_warning_duration` VALUES ('大鹏区', '24', '11');
INSERT INTO `area_average_warning_duration` VALUES ('深汕特别合作区', '23.99', '12');
INSERT INTO `area_average_warning_duration` VALUES ('我市全市陆域', '23.97', '13');
INSERT INTO `area_average_warning_duration` VALUES ('深汕特别区', '23.95', '14');
INSERT INTO `area_average_warning_duration` VALUES ('我市坪山区', '23.81', '15');
INSERT INTO `area_average_warning_duration` VALUES ('宝安区', '22.81', '16');
INSERT INTO `area_average_warning_duration` VALUES ('龙岗区', '22.75', '17');
INSERT INTO `area_average_warning_duration` VALUES ('我市龙华区', '21.8', '18');
INSERT INTO `area_average_warning_duration` VALUES ('我市福田区', '21.75', '19');
INSERT INTO `area_average_warning_duration` VALUES ('龙华新区', '21.64', '20');
INSERT INTO `area_average_warning_duration` VALUES ('坪山新区', '20.87', '21');
INSERT INTO `area_average_warning_duration` VALUES ('我市南山区', '20.34', '22');
INSERT INTO `area_average_warning_duration` VALUES ('我市盐田区', '19.84', '23');
INSERT INTO `area_average_warning_duration` VALUES ('光明区', '19.41', '24');
INSERT INTO `area_average_warning_duration` VALUES ('南山区', '19.36', '25');
INSERT INTO `area_average_warning_duration` VALUES ('我市龙华新区', '19.2', '26');
INSERT INTO `area_average_warning_duration` VALUES ('我市光明区', '19.18', '27');
INSERT INTO `area_average_warning_duration` VALUES ('大鹏新区', '19.1', '28');
INSERT INTO `area_average_warning_duration` VALUES ('我市大鹏新区', '18.85', '29');
INSERT INTO `area_average_warning_duration` VALUES ('罗湖区', '18.62', '30');
INSERT INTO `area_average_warning_duration` VALUES ('盐田区', '18.61', '31');
INSERT INTO `area_average_warning_duration` VALUES ('我市宝安区', '18.32', '32');
INSERT INTO `area_average_warning_duration` VALUES ('坪山区', '18.26', '33');
INSERT INTO `area_average_warning_duration` VALUES ('光明新区', '18.23', '34');
INSERT INTO `area_average_warning_duration` VALUES ('我市罗湖区', '18.03', '35');
INSERT INTO `area_average_warning_duration` VALUES ('龙华区', '17.44', '36');
INSERT INTO `area_average_warning_duration` VALUES ('我市龙岗区', '17.42', '37');
INSERT INTO `area_average_warning_duration` VALUES ('龙岗', '16', '38');
INSERT INTO `area_average_warning_duration` VALUES ('我市光明新区', '16', '39');
INSERT INTO `area_average_warning_duration` VALUES ('全市陆地', '15.36', '40');
INSERT INTO `area_average_warning_duration` VALUES ('福田区', '14.91', '41');
INSERT INTO `area_average_warning_duration` VALUES ('深汕合作区', '13.71', '42');
INSERT INTO `area_average_warning_duration` VALUES ('光明新区等8个区', '12', '43');
INSERT INTO `area_average_warning_duration` VALUES ('我市宝安', '12', '44');
INSERT INTO `area_average_warning_duration` VALUES ('我市深汕合作区', '12', '45');
INSERT INTO `area_average_warning_duration` VALUES ('我市龙岗', '12', '46');
INSERT INTO `area_average_warning_duration` VALUES ('全市大鹏新区', '0', '47');
INSERT INTO `area_average_warning_duration` VALUES ('现对我市龙岗区', '0', '48');
INSERT INTO `area_average_warning_duration` VALUES ('罗湖区陆地', '0', '49');

-- ----------------------------
-- Table structure for area_high_level_warning
-- ----------------------------
DROP TABLE IF EXISTS `area_high_level_warning`;
CREATE TABLE `area_high_level_warning` (
  `area` text,
  `high_level_warning_count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of area_high_level_warning
-- ----------------------------
INSERT INTO `area_high_level_warning` VALUES ('罗湖区', '20', '1');
INSERT INTO `area_high_level_warning` VALUES ('大鹏新区', '19', '2');
INSERT INTO `area_high_level_warning` VALUES ('坪山区', '17', '3');
INSERT INTO `area_high_level_warning` VALUES ('我市龙岗区', '15', '4');
INSERT INTO `area_high_level_warning` VALUES ('我市福田区', '14', '5');
INSERT INTO `area_high_level_warning` VALUES ('盐田区', '14', '6');
INSERT INTO `area_high_level_warning` VALUES ('我市大鹏新区', '12', '7');
INSERT INTO `area_high_level_warning` VALUES ('我市宝安区', '11', '8');
INSERT INTO `area_high_level_warning` VALUES ('全市陆地', '10', '9');
INSERT INTO `area_high_level_warning` VALUES ('南山区', '10', '10');
INSERT INTO `area_high_level_warning` VALUES ('我市南山区', '9', '11');
INSERT INTO `area_high_level_warning` VALUES ('龙华区', '8', '12');
INSERT INTO `area_high_level_warning` VALUES ('福田区', '6', '13');
INSERT INTO `area_high_level_warning` VALUES ('宝安区', '5', '14');
INSERT INTO `area_high_level_warning` VALUES ('深汕特别合作区', '4', '15');
INSERT INTO `area_high_level_warning` VALUES ('龙岗区', '4', '16');
INSERT INTO `area_high_level_warning` VALUES ('我市盐田区', '3', '17');
INSERT INTO `area_high_level_warning` VALUES ('光明新区', '3', '18');
INSERT INTO `area_high_level_warning` VALUES ('深汕特别区', '3', '19');
INSERT INTO `area_high_level_warning` VALUES ('我市全市陆域', '3', '20');
INSERT INTO `area_high_level_warning` VALUES ('我市深汕特别合作区', '2', '21');
INSERT INTO `area_high_level_warning` VALUES ('坪山新区', '2', '22');
INSERT INTO `area_high_level_warning` VALUES ('我市深汕合作区', '2', '23');
INSERT INTO `area_high_level_warning` VALUES ('光明区', '2', '24');
INSERT INTO `area_high_level_warning` VALUES ('我市坪山区', '2', '25');
INSERT INTO `area_high_level_warning` VALUES ('我市罗湖区', '1', '26');
INSERT INTO `area_high_level_warning` VALUES ('龙华新区', '1', '27');

-- ----------------------------
-- Table structure for area_warning_frequency
-- ----------------------------
DROP TABLE IF EXISTS `area_warning_frequency`;
CREATE TABLE `area_warning_frequency` (
  `area` text,
  `warning_count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of area_warning_frequency
-- ----------------------------
INSERT INTO `area_warning_frequency` VALUES ('大鹏新区', '157', '1');
INSERT INTO `area_warning_frequency` VALUES ('我市龙岗区', '128', '2');
INSERT INTO `area_warning_frequency` VALUES ('我市宝安区', '127', '3');
INSERT INTO `area_warning_frequency` VALUES ('罗湖区', '125', '4');
INSERT INTO `area_warning_frequency` VALUES ('盐田区', '89', '5');
INSERT INTO `area_warning_frequency` VALUES ('坪山区', '88', '6');
INSERT INTO `area_warning_frequency` VALUES ('南山区', '88', '7');
INSERT INTO `area_warning_frequency` VALUES ('福田区', '87', '8');
INSERT INTO `area_warning_frequency` VALUES ('龙岗区', '78', '9');
INSERT INTO `area_warning_frequency` VALUES ('全市陆地', '75', '10');
INSERT INTO `area_warning_frequency` VALUES ('我市福田区', '75', '11');
INSERT INTO `area_warning_frequency` VALUES ('光明新区', '58', '12');
INSERT INTO `area_warning_frequency` VALUES ('龙华区', '55', '13');
INSERT INTO `area_warning_frequency` VALUES ('我市南山区', '53', '14');
INSERT INTO `area_warning_frequency` VALUES ('我市盐田区', '52', '15');
INSERT INTO `area_warning_frequency` VALUES ('我市罗湖区', '48', '16');
INSERT INTO `area_warning_frequency` VALUES ('坪山新区', '46', '17');
INSERT INTO `area_warning_frequency` VALUES ('我市大鹏新区', '42', '18');
INSERT INTO `area_warning_frequency` VALUES ('宝安区', '41', '19');
INSERT INTO `area_warning_frequency` VALUES ('光明区', '37', '20');
INSERT INTO `area_warning_frequency` VALUES ('我市全市陆域', '31', '21');
INSERT INTO `area_warning_frequency` VALUES ('龙华新区', '30', '22');
INSERT INTO `area_warning_frequency` VALUES ('深汕特别区', '23', '23');
INSERT INTO `area_warning_frequency` VALUES ('深汕特别合作区', '15', '24');
INSERT INTO `area_warning_frequency` VALUES ('我市深汕特别合作区', '14', '25');
INSERT INTO `area_warning_frequency` VALUES ('我市坪山区', '14', '26');
INSERT INTO `area_warning_frequency` VALUES ('我市龙华区', '11', '27');
INSERT INTO `area_warning_frequency` VALUES ('我市光明区', '10', '28');
INSERT INTO `area_warning_frequency` VALUES ('我市深汕合作区', '8', '29');
INSERT INTO `area_warning_frequency` VALUES ('我市深汕特别区', '7', '30');
INSERT INTO `area_warning_frequency` VALUES ('深汕合作区', '7', '31');
INSERT INTO `area_warning_frequency` VALUES ('我市龙华新区', '5', '32');
INSERT INTO `area_warning_frequency` VALUES ('我市龙岗', '4', '33');
INSERT INTO `area_warning_frequency` VALUES ('龙岗', '3', '34');
INSERT INTO `area_warning_frequency` VALUES ('我市光明新区', '3', '35');
INSERT INTO `area_warning_frequency` VALUES ('光明新区等8个区', '2', '36');
INSERT INTO `area_warning_frequency` VALUES ('我市宝安', '2', '37');
INSERT INTO `area_warning_frequency` VALUES ('全市大鹏新区', '1', '38');
INSERT INTO `area_warning_frequency` VALUES ('坪山区和龙华区', '1', '39');
INSERT INTO `area_warning_frequency` VALUES ('现对我市龙岗区', '1', '40');
INSERT INTO `area_warning_frequency` VALUES ('我市福田', '1', '41');
INSERT INTO `area_warning_frequency` VALUES ('全市', '1', '42');
INSERT INTO `area_warning_frequency` VALUES ('罗湖区陆地', '1', '43');
INSERT INTO `area_warning_frequency` VALUES ('我市对全市陆域(含深汕特别合作区)', '1', '44');
INSERT INTO `area_warning_frequency` VALUES ('坪山新', '1', '45');
INSERT INTO `area_warning_frequency` VALUES ('我市对深汕特别合作区', '1', '46');
INSERT INTO `area_warning_frequency` VALUES ('我市全市陆域(不含深汕特别合作区)', '1', '47');
INSERT INTO `area_warning_frequency` VALUES ('宝安', '1', '48');
INSERT INTO `area_warning_frequency` VALUES ('大鹏区', '1', '49');

-- ----------------------------
-- Table structure for area_warning_level_composition
-- ----------------------------
DROP TABLE IF EXISTS `area_warning_level_composition`;
CREATE TABLE `area_warning_level_composition` (
  `area` text,
  `warning_level` text,
  `count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of area_warning_level_composition
-- ----------------------------
INSERT INTO `area_warning_level_composition` VALUES ('光明区', '黄色', '35', '1');
INSERT INTO `area_warning_level_composition` VALUES ('光明区', '橙色', '2', '2');
INSERT INTO `area_warning_level_composition` VALUES ('光明新区', '黄色', '53', '3');
INSERT INTO `area_warning_level_composition` VALUES ('光明新区', '橙色', '3', '4');
INSERT INTO `area_warning_level_composition` VALUES ('光明新区', '未知', '2', '5');
INSERT INTO `area_warning_level_composition` VALUES ('光明新区等8个区', '黄色', '2', '6');
INSERT INTO `area_warning_level_composition` VALUES ('全市', '黄色', '1', '7');
INSERT INTO `area_warning_level_composition` VALUES ('全市大鹏新区', '黄色', '1', '8');
INSERT INTO `area_warning_level_composition` VALUES ('全市陆地', '黄色', '64', '9');
INSERT INTO `area_warning_level_composition` VALUES ('全市陆地', '橙色', '8', '10');
INSERT INTO `area_warning_level_composition` VALUES ('全市陆地', '红色', '2', '11');
INSERT INTO `area_warning_level_composition` VALUES ('全市陆地', '未知', '1', '12');
INSERT INTO `area_warning_level_composition` VALUES ('南山区', '黄色', '77', '13');
INSERT INTO `area_warning_level_composition` VALUES ('南山区', '橙色', '10', '14');
INSERT INTO `area_warning_level_composition` VALUES ('南山区', '未知', '1', '15');
INSERT INTO `area_warning_level_composition` VALUES ('坪山区', '黄色', '71', '16');
INSERT INTO `area_warning_level_composition` VALUES ('坪山区', '橙色', '17', '17');
INSERT INTO `area_warning_level_composition` VALUES ('坪山区和龙华区', '黄色', '1', '18');
INSERT INTO `area_warning_level_composition` VALUES ('坪山新', '未知', '1', '19');
INSERT INTO `area_warning_level_composition` VALUES ('坪山新区', '黄色', '40', '20');
INSERT INTO `area_warning_level_composition` VALUES ('坪山新区', '未知', '4', '21');
INSERT INTO `area_warning_level_composition` VALUES ('坪山新区', '橙色', '2', '22');
INSERT INTO `area_warning_level_composition` VALUES ('大鹏区', '黄色', '1', '23');
INSERT INTO `area_warning_level_composition` VALUES ('大鹏新区', '黄色', '132', '24');
INSERT INTO `area_warning_level_composition` VALUES ('大鹏新区', '橙色', '19', '25');
INSERT INTO `area_warning_level_composition` VALUES ('大鹏新区', '未知', '6', '26');
INSERT INTO `area_warning_level_composition` VALUES ('宝安', '黄色', '1', '27');
INSERT INTO `area_warning_level_composition` VALUES ('宝安区', '黄色', '32', '28');
INSERT INTO `area_warning_level_composition` VALUES ('宝安区', '橙色', '5', '29');
INSERT INTO `area_warning_level_composition` VALUES ('宝安区', '未知', '4', '30');
INSERT INTO `area_warning_level_composition` VALUES ('我市光明区', '黄色', '10', '31');
INSERT INTO `area_warning_level_composition` VALUES ('我市光明新区', '黄色', '3', '32');
INSERT INTO `area_warning_level_composition` VALUES ('我市全市陆域', '黄色', '28', '33');
INSERT INTO `area_warning_level_composition` VALUES ('我市全市陆域', '橙色', '3', '34');
INSERT INTO `area_warning_level_composition` VALUES ('我市全市陆域(不含深汕特别合作区)', '黄色', '1', '35');
INSERT INTO `area_warning_level_composition` VALUES ('我市南山区', '黄色', '44', '36');
INSERT INTO `area_warning_level_composition` VALUES ('我市南山区', '橙色', '9', '37');
INSERT INTO `area_warning_level_composition` VALUES ('我市坪山区', '黄色', '12', '38');
INSERT INTO `area_warning_level_composition` VALUES ('我市坪山区', '橙色', '2', '39');
INSERT INTO `area_warning_level_composition` VALUES ('我市大鹏新区', '黄色', '30', '40');
INSERT INTO `area_warning_level_composition` VALUES ('我市大鹏新区', '橙色', '12', '41');
INSERT INTO `area_warning_level_composition` VALUES ('我市宝安', '黄色', '2', '42');
INSERT INTO `area_warning_level_composition` VALUES ('我市宝安区', '黄色', '116', '43');
INSERT INTO `area_warning_level_composition` VALUES ('我市宝安区', '橙色', '11', '44');
INSERT INTO `area_warning_level_composition` VALUES ('我市对全市陆域(含深汕特别合作区)', '黄色', '1', '45');
INSERT INTO `area_warning_level_composition` VALUES ('我市对深汕特别合作区', '黄色', '1', '46');
INSERT INTO `area_warning_level_composition` VALUES ('我市深汕合作区', '黄色', '6', '47');
INSERT INTO `area_warning_level_composition` VALUES ('我市深汕合作区', '橙色', '2', '48');
INSERT INTO `area_warning_level_composition` VALUES ('我市深汕特别区', '黄色', '7', '49');
INSERT INTO `area_warning_level_composition` VALUES ('我市深汕特别合作区', '黄色', '12', '50');
INSERT INTO `area_warning_level_composition` VALUES ('我市深汕特别合作区', '橙色', '2', '51');
INSERT INTO `area_warning_level_composition` VALUES ('我市盐田区', '黄色', '49', '52');
INSERT INTO `area_warning_level_composition` VALUES ('我市盐田区', '橙色', '3', '53');
INSERT INTO `area_warning_level_composition` VALUES ('我市福田', '黄色', '1', '54');
INSERT INTO `area_warning_level_composition` VALUES ('我市福田区', '黄色', '61', '55');
INSERT INTO `area_warning_level_composition` VALUES ('我市福田区', '橙色', '14', '56');
INSERT INTO `area_warning_level_composition` VALUES ('我市罗湖区', '黄色', '47', '57');
INSERT INTO `area_warning_level_composition` VALUES ('我市罗湖区', '橙色', '1', '58');
INSERT INTO `area_warning_level_composition` VALUES ('我市龙华区', '黄色', '11', '59');
INSERT INTO `area_warning_level_composition` VALUES ('我市龙华新区', '黄色', '5', '60');
INSERT INTO `area_warning_level_composition` VALUES ('我市龙岗', '黄色', '4', '61');
INSERT INTO `area_warning_level_composition` VALUES ('我市龙岗区', '黄色', '113', '62');
INSERT INTO `area_warning_level_composition` VALUES ('我市龙岗区', '橙色', '15', '63');
INSERT INTO `area_warning_level_composition` VALUES ('深汕合作区', '黄色', '7', '64');
INSERT INTO `area_warning_level_composition` VALUES ('深汕特别区', '黄色', '20', '65');
INSERT INTO `area_warning_level_composition` VALUES ('深汕特别区', '橙色', '3', '66');
INSERT INTO `area_warning_level_composition` VALUES ('深汕特别合作区', '黄色', '11', '67');
INSERT INTO `area_warning_level_composition` VALUES ('深汕特别合作区', '橙色', '4', '68');
INSERT INTO `area_warning_level_composition` VALUES ('现对我市龙岗区', '黄色', '1', '69');
INSERT INTO `area_warning_level_composition` VALUES ('盐田区', '黄色', '71', '70');
INSERT INTO `area_warning_level_composition` VALUES ('盐田区', '橙色', '14', '71');
INSERT INTO `area_warning_level_composition` VALUES ('盐田区', '未知', '4', '72');
INSERT INTO `area_warning_level_composition` VALUES ('福田区', '黄色', '79', '73');
INSERT INTO `area_warning_level_composition` VALUES ('福田区', '橙色', '6', '74');
INSERT INTO `area_warning_level_composition` VALUES ('福田区', '未知', '2', '75');
INSERT INTO `area_warning_level_composition` VALUES ('罗湖区', '黄色', '104', '76');
INSERT INTO `area_warning_level_composition` VALUES ('罗湖区', '橙色', '20', '77');
INSERT INTO `area_warning_level_composition` VALUES ('罗湖区', '未知', '1', '78');
INSERT INTO `area_warning_level_composition` VALUES ('罗湖区陆地', '黄色', '1', '79');
INSERT INTO `area_warning_level_composition` VALUES ('龙华区', '黄色', '47', '80');
INSERT INTO `area_warning_level_composition` VALUES ('龙华区', '橙色', '8', '81');
INSERT INTO `area_warning_level_composition` VALUES ('龙华新区', '黄色', '25', '82');
INSERT INTO `area_warning_level_composition` VALUES ('龙华新区', '未知', '4', '83');
INSERT INTO `area_warning_level_composition` VALUES ('龙华新区', '橙色', '1', '84');
INSERT INTO `area_warning_level_composition` VALUES ('龙岗', '黄色', '3', '85');
INSERT INTO `area_warning_level_composition` VALUES ('龙岗区', '黄色', '69', '86');
INSERT INTO `area_warning_level_composition` VALUES ('龙岗区', '未知', '5', '87');
INSERT INTO `area_warning_level_composition` VALUES ('龙岗区', '橙色', '4', '88');

-- ----------------------------
-- Table structure for average_duration_by_level
-- ----------------------------
DROP TABLE IF EXISTS `average_duration_by_level`;
CREATE TABLE `average_duration_by_level` (
  `warning_level` text,
  `average_duration_hours` double DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of average_duration_by_level
-- ----------------------------
INSERT INTO `average_duration_by_level` VALUES ('黄色', '24.32', '1');
INSERT INTO `average_duration_by_level` VALUES ('红色', '24', '2');
INSERT INTO `average_duration_by_level` VALUES ('橙色', '23.98', '3');
INSERT INTO `average_duration_by_level` VALUES ('未知', '18.25', '4');

-- ----------------------------
-- Table structure for config
-- ----------------------------
DROP TABLE IF EXISTS `config`;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';

-- ----------------------------
-- Records of config
-- ----------------------------
INSERT INTO `config` VALUES ('1', 'picture1', 'upload/picture1.jpg', null);
INSERT INTO `config` VALUES ('2', 'picture2', 'upload/picture2.jpg', null);
INSERT INTO `config` VALUES ('3', 'picture3', 'upload/picture3.jpg', null);

-- ----------------------------
-- Table structure for event_type_distribution
-- ----------------------------
DROP TABLE IF EXISTS `event_type_distribution`;
CREATE TABLE `event_type_distribution` (
  `event_type` text,
  `count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of event_type_distribution
-- ----------------------------
INSERT INTO `event_type_distribution` VALUES ('发布', '865', '1');
INSERT INTO `event_type_distribution` VALUES ('取消', '118', '2');

-- ----------------------------
-- Table structure for hotspot_area_evolution_yearly
-- ----------------------------
DROP TABLE IF EXISTS `hotspot_area_evolution_yearly`;
CREATE TABLE `hotspot_area_evolution_yearly` (
  `year` int(11) DEFAULT NULL,
  `area` text,
  `count` int(11) DEFAULT NULL,
  `rank` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of hotspot_area_evolution_yearly
-- ----------------------------
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2013', '罗湖区', '19', '1', '1');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2013', '大鹏新区', '17', '2', '2');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2013', '我市龙岗区', '16', '3', '3');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2014', '全市陆地', '11', '1', '4');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2014', '我市宝安区', '9', '2', '5');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2014', '光明新区', '7', '3', '6');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2015', '我市龙岗区', '20', '1', '7');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2015', '坪山新区', '17', '2', '8');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2015', '大鹏新区', '14', '3', '9');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2016', '我市宝安区', '29', '1', '10');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2016', '光明新区', '22', '2', '11');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2016', '南山区', '19', '3', '12');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2017', '坪山区', '25', '1', '13');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2017', '我市龙岗区', '25', '1', '14');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2017', '大鹏新区', '23', '3', '15');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2018', '全市陆地', '26', '1', '16');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2018', '福田区', '13', '2', '17');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2018', '我市龙岗区', '12', '3', '18');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2019', '我市宝安区', '14', '1', '19');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2019', '大鹏新区', '12', '2', '20');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2019', '福田区', '12', '2', '21');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2020', '我市宝安区', '12', '1', '22');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2020', '我市深汕合作区', '8', '2', '23');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2020', '我市盐田区', '8', '2', '24');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2020', '我市大鹏新区', '8', '2', '25');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2020', '我市龙岗区', '8', '2', '26');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2021', '我市福田区', '20', '1', '27');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2021', '我市南山区', '12', '2', '28');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2021', '大鹏新区', '11', '3', '29');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2021', '深汕特别区', '11', '3', '30');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2021', '我市龙岗区', '11', '3', '31');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2022', '大鹏新区', '17', '1', '32');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2022', '龙岗区', '16', '2', '33');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2022', '我市盐田区', '15', '3', '34');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2023', '我市福田区', '16', '1', '35');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2023', '我市全市陆域', '11', '2', '36');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2023', '宝安区', '10', '3', '37');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2024', '大鹏新区', '27', '1', '38');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2024', '坪山区', '19', '2', '39');
INSERT INTO `hotspot_area_evolution_yearly` VALUES ('2024', '龙岗区', '14', '3', '40');

-- ----------------------------
-- Table structure for hourly_warning_distribution
-- ----------------------------
DROP TABLE IF EXISTS `hourly_warning_distribution`;
CREATE TABLE `hourly_warning_distribution` (
  `hour` int(11) DEFAULT NULL,
  `warning_count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of hourly_warning_distribution
-- ----------------------------
INSERT INTO `hourly_warning_distribution` VALUES ('0', '22', '1');
INSERT INTO `hourly_warning_distribution` VALUES ('1', '18', '2');
INSERT INTO `hourly_warning_distribution` VALUES ('2', '4', '3');
INSERT INTO `hourly_warning_distribution` VALUES ('3', '17', '4');
INSERT INTO `hourly_warning_distribution` VALUES ('4', '19', '5');
INSERT INTO `hourly_warning_distribution` VALUES ('5', '30', '6');
INSERT INTO `hourly_warning_distribution` VALUES ('6', '19', '7');
INSERT INTO `hourly_warning_distribution` VALUES ('7', '36', '8');
INSERT INTO `hourly_warning_distribution` VALUES ('8', '75', '9');
INSERT INTO `hourly_warning_distribution` VALUES ('9', '71', '10');
INSERT INTO `hourly_warning_distribution` VALUES ('10', '53', '11');
INSERT INTO `hourly_warning_distribution` VALUES ('11', '68', '12');
INSERT INTO `hourly_warning_distribution` VALUES ('12', '32', '13');
INSERT INTO `hourly_warning_distribution` VALUES ('13', '55', '14');
INSERT INTO `hourly_warning_distribution` VALUES ('14', '57', '15');
INSERT INTO `hourly_warning_distribution` VALUES ('15', '35', '16');
INSERT INTO `hourly_warning_distribution` VALUES ('16', '48', '17');
INSERT INTO `hourly_warning_distribution` VALUES ('17', '61', '18');
INSERT INTO `hourly_warning_distribution` VALUES ('18', '53', '19');
INSERT INTO `hourly_warning_distribution` VALUES ('19', '24', '20');
INSERT INTO `hourly_warning_distribution` VALUES ('20', '9', '21');
INSERT INTO `hourly_warning_distribution` VALUES ('21', '29', '22');
INSERT INTO `hourly_warning_distribution` VALUES ('22', '14', '23');
INSERT INTO `hourly_warning_distribution` VALUES ('23', '16', '24');

-- ----------------------------
-- Table structure for level_month_correlation_heatmap
-- ----------------------------
DROP TABLE IF EXISTS `level_month_correlation_heatmap`;
CREATE TABLE `level_month_correlation_heatmap` (
  `month` int(11) DEFAULT NULL,
  `yellow_warning_count` int(11) DEFAULT NULL,
  `orange_warning_count` int(11) DEFAULT NULL,
  `red_warning_count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of level_month_correlation_heatmap
-- ----------------------------
INSERT INTO `level_month_correlation_heatmap` VALUES ('1', '6', '0', '0', '1');
INSERT INTO `level_month_correlation_heatmap` VALUES ('2', '0', '0', '0', '2');
INSERT INTO `level_month_correlation_heatmap` VALUES ('3', '9', '2', '0', '3');
INSERT INTO `level_month_correlation_heatmap` VALUES ('4', '22', '0', '0', '4');
INSERT INTO `level_month_correlation_heatmap` VALUES ('5', '122', '15', '0', '5');
INSERT INTO `level_month_correlation_heatmap` VALUES ('6', '136', '25', '0', '6');
INSERT INTO `level_month_correlation_heatmap` VALUES ('7', '73', '8', '0', '7');
INSERT INTO `level_month_correlation_heatmap` VALUES ('8', '154', '5', '0', '8');
INSERT INTO `level_month_correlation_heatmap` VALUES ('9', '71', '13', '2', '9');
INSERT INTO `level_month_correlation_heatmap` VALUES ('10', '59', '15', '0', '10');
INSERT INTO `level_month_correlation_heatmap` VALUES ('11', '3', '0', '0', '11');

-- ----------------------------
-- Table structure for meteorologicaldisaster
-- ----------------------------
DROP TABLE IF EXISTS `meteorologicaldisaster`;
CREATE TABLE `meteorologicaldisaster` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `release_time` text,
  `end_time` text,
  `status` int(11) DEFAULT NULL,
  `sms_content` text,
  `record_id` int(11) DEFAULT NULL,
  `warning_level` text,
  `affected_area` text,
  `event_type` text,
  `release_organization` text,
  `duration_hours` double DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=984 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of meteorologicaldisaster
-- ----------------------------
INSERT INTO `meteorologicaldisaster` VALUES ('1', '2025-07-16 21:27:42', '2024-10-30 17:00:00', '2024-10-31 17:00:00', '1', '【深圳市地质灾害气象风险预警2024年第63号】根据目前降雨情况，结合我市地质环境条件，现对大鹏新区（葵涌、南澳办事处）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年10月30日17时联合发布，有效期至 2024年10月31日17时。当前福田区(福保街道)、大鹏新区(大鹏办事处)地质灾害气象风险黄色预警生效中。', '35887', '黄色', '大鹏新区（葵涌、南澳办事处）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('2', '2025-07-16 21:27:42', '2024-10-30 16:00:00', '2024-10-31 16:00:00', '1', '【深圳市地质灾害气象风险预警2024年第62号】根据目前降雨情况，结合我市地质环境条件，现对大鹏新区（大鹏办事处）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年10月30日16时联合发布，有效期至 2024年10月31日16时。', '35886', '黄色', '大鹏新区（大鹏办事处）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('3', '2025-07-16 21:27:42', '2024-10-22 09:05:00', '2024-10-22 12:30:00', '1', '（演练信息）市水务局提醒：您已进入山洪灾害风险区，请密切关注天气变化，不要强行涉水，注意防范山洪灾害，保护自身安全。', '35876', '未知', '未知', '发布', '未知', '3.42');
INSERT INTO `meteorologicaldisaster` VALUES ('4', '2025-07-16 21:27:42', '2024-10-21 13:40:00', '2024-10-21 16:00:00', '1', '市水务局提醒：您已进入山洪灾害风险区，请密切关注天气变化，不要强行涉水，注意防范山洪灾害，保护自身安全（演练信息）。', '35875', '未知', '未知', '发布', '未知', '2.33');
INSERT INTO `meteorologicaldisaster` VALUES ('5', '2025-07-16 21:27:42', '2024-09-25 18:00:00', null, '0', '全市取消地质灾害预警', '35848', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('6', '2025-07-16 21:27:42', '2024-09-24 18:00:00', '2024-09-25 18:00:00', '1', '【深圳市地质灾害气象风险预警2024年第60号】根据目前降雨情况，结合我市地质环境条件，现对深汕特别合作区（小漠镇、鹅埠镇）、大鹏新区（南澳办事处）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月24日18时联合发布，有效期至 2024年09月25日18时。', '35847', '黄色', '深汕特别合作区（小漠镇、鹅埠镇）、大鹏新区（南澳办事处）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('7', '2025-07-16 21:27:42', '2024-09-22 18:00:00', null, '0', '全市取消地质灾害预警', '35835', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('8', '2025-07-16 21:27:42', '2024-09-21 18:00:00', '2024-09-22 18:00:00', '1', '【深圳市地质灾害气象风险预警2024年第59号】根据目前降雨情况，结合我市地质环境条件，现对光明区（凤凰街道）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月21日18时联合发布，有效期至 2024年09月22日18时。', '35832', '黄色', '光明区（凤凰街道）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('9', '2025-07-16 21:27:42', '2024-09-09 18:00:00', null, '0', '全市取消地质灾害预警', '35772', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('10', '2025-07-16 21:27:42', '2024-09-08 18:00:00', '2024-09-09 18:00:00', '1', '【深圳市地质灾害气象风险预警2024年第58号】根据目前降雨情况，结合我市地质环境条件，现对龙岗区（南湾、坂田、布吉、吉华街道）、罗湖区（黄贝、翠竹、东湖、莲塘、东晓街道）、盐田区（盐田街道）、光明区、龙华区、大鹏新区发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月08日18时联合发布，有效期至 2024年09月09日18时。', '35769', '黄色', '龙岗区（南湾、坂田、布吉、吉华街道）、罗湖区（黄贝、翠竹、东湖、莲塘、东晓街道）、盐田区（盐田街道）、光明区、龙华区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('11', '2025-07-16 21:27:42', '2024-09-08 18:00:00', '2024-09-09 18:00:00', '1', '【深圳市地质灾害气象风险预警2024年第58号】根据目前降雨情况，结合我市地质环境条件，现对龙岗区（南湾、坂田、布吉、吉华街道）、罗湖区（黄贝、翠竹、东湖、莲塘、东晓街道）、盐田区（盐田街道）、光明区、龙华区、大鹏新区发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月08日18时联合发布，有效期至 2024年09月09日18时。', '35768', '黄色', '龙岗区（南湾、坂田、布吉、吉华街道）、罗湖区（黄贝、翠竹、东湖、莲塘、东晓街道）、盐田区（盐田街道）、光明区、龙华区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('12', '2025-07-16 21:27:42', '2024-09-08 10:00:00', '2024-09-09 10:00:00', '1', '【深圳市地质灾害气象风险预警2024年第57号】根据目前降雨情况，结合我市地质环境条件，现对坪山区（坑梓街道）、大鹏新区发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月08日10时联合发布，有效期至 2024年09月09日10时。', '35761', '黄色', '坪山区（坑梓街道）、大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('13', '2025-07-16 21:27:42', '2024-09-08 09:00:00', null, '0', '全市取消地质灾害预警', '35760', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('14', '2025-07-16 21:27:42', '2024-09-07 09:00:00', '2024-09-08 09:00:00', '1', '【深圳市地质灾害气象风险预警2024年第56号】根据目前降雨情况，结合我市地质环境条件，现对大鹏新区、罗湖区（清水河、东湖、黄贝、东晓、莲塘街道）、盐田区（沙头角、盐田街道）、龙岗区（园山街道）、坪山区（马峦街道）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月07日09时联合发布，有效期至 2024年09月08日09时。', '35757', '黄色', '大鹏新区、罗湖区（清水河、东湖、黄贝、东晓、莲塘街道）、盐田区（沙头角、盐田街道）、龙岗区（园山街道）、坪山区（马峦街道）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('15', '2025-07-16 21:27:42', '2024-09-07 09:00:00', '2024-09-08 09:00:00', '1', '【深圳市地质灾害气象风险预警2024年第56号】根据目前降雨情况，结合我市地质环境条件，现对大鹏新区、罗湖区（清水河、东湖、黄贝、东晓、莲塘街道）、盐田区（沙头角、盐田街道）、龙岗区（园山街道）、坪山区（马峦街道）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月07日09时联合发布，有效期至 2024年09月08日09时。', '35753', '黄色', '大鹏新区、罗湖区（清水河、东湖、黄贝、东晓、莲塘街道）、盐田区（沙头角、盐田街道）、龙岗区（园山街道）、坪山区（马峦街道）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('16', '2025-07-16 21:27:42', '2024-09-07 09:00:00', '2024-09-08 09:00:00', '1', '【深圳市地质灾害气象风险预警2024年第56号】根据目前降雨情况，结合我市地质环境条件，现对大鹏新区、罗湖区（清水河、东湖、黄贝、东晓、莲塘街道）、盐田区（沙头角、盐田街道）、龙岗区（园山街道）、坪山区（马峦街道）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月07日09时联合发布，有效期至 2024年09月08日09时。', '35747', '黄色', '大鹏新区、罗湖区（清水河、东湖、黄贝、东晓、莲塘街道）、盐田区（沙头角、盐田街道）、龙岗区（园山街道）、坪山区（马峦街道）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('17', '2025-07-16 21:27:42', '2024-09-07 07:00:00', '2024-09-08 07:00:00', '1', '【深圳市地质灾害气象风险预警2024年第55号】根据目前降雨情况，结合我市地质环境条件，现对盐田区、罗湖区（黄贝、东晓、莲塘街道）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月07日06时联合发布，有效期至 2024年09月08日06时。', '35744', '黄色', '盐田区、罗湖区（黄贝、东晓、莲塘街道）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('18', '2025-07-16 21:27:42', '2024-09-06 18:16:00', '2024-09-07 18:00:00', '1', '【深圳市地质灾害气象风险预警2024年第54号】根据目前降雨情况，结合我市地质环境条件，现对龙岗区、坪山区、龙华区（观澜、观湖街道）、罗湖区（东湖街道）、大鹏新区、深汕特别合作区发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月06日18时联合发布，有效期至 2024年09月07日18时。', '35729', '黄色', '龙岗区、坪山区、龙华区（观澜、观湖街道）、罗湖区（东湖街道）、大鹏新区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.73');
INSERT INTO `meteorologicaldisaster` VALUES ('19', '2025-07-16 21:27:42', '2024-09-06 12:00:00', '2024-09-07 12:00:00', '1', '【深圳市地质灾害气象风险预警2024年第53号】根据目前降雨情况，结合我市地质环境条件，现对大鹏新区（南澳办事处）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月06日12时联合发布，有效期至 2024年09月07日12时。', '35721', '黄色', '大鹏新区（南澳办事处）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('20', '2025-07-16 21:27:42', '2024-09-05 15:00:00', '2024-09-06 15:00:00', '1', '【深圳市地质灾害气象风险预警2024年第54号】根据目前降雨情况，结合我市地质环境条件，现对罗湖区（莲塘、东湖街道）发布地质灾害气象风险橙色预警，对深汕特别合作区（小漠镇、赤石镇）、大鹏新区（南澳、大鹏办事处）、福田区（香蜜湖、梅林、华富街道）发布地质灾害气象风险黄色预警，上述地区可能发生地质灾害，请相关部门和单位做好防御工作。市规划和自然资源局与市气象局2024年09月05日15时联合发布，有效期至 2024年09月06日15时。目前我市大鹏新区,深汕特别合作区,福田区,罗湖区地质灾害气象风险橙色预警生效中。', '35710', '橙色', '罗湖区（莲塘、东湖街道）', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('21', '2025-07-16 21:27:42', '2024-08-21 19:16:00', null, '0', '全市取消地质灾害预警', '35622', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('22', '2025-07-16 21:27:42', '2024-08-20 19:18:03', '2024-08-21 19:16:00', '1', '【深圳市地质灾害气象风险预警2024年第52号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年08月20日19时16分联合发布，有效期至2024年08月21日19时16分。', '35613', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('23', '2025-07-16 21:27:42', '2024-08-19 08:30:00', null, '0', '全市取消地质灾害预警', '35599', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('24', '2025-07-16 21:27:42', '2024-08-18 08:57:58', '2024-08-19 08:30:00', '1', '【深圳市地质灾害气象风险预警2024年第51号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年08月18日08时30分联合发布，有效期至2024年08月19日08时30分。', '35583', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.53');
INSERT INTO `meteorologicaldisaster` VALUES ('25', '2025-07-16 21:27:42', '2024-08-17 11:57:00', null, '0', '全市取消地质灾害预警', '35567', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('26', '2025-07-16 21:27:42', '2024-08-16 12:00:36', '2024-08-17 11:57:00', '1', '【深圳市地质灾害气象风险预警2024年第50号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年08月16日11时57分联合发布，有效期至2024年08月17日11时57分。', '35552', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('27', '2025-07-16 21:27:42', '2024-08-16 12:00:36', '2024-08-17 11:57:00', '1', '【深圳市地质灾害气象风险预警2024年第50号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年08月16日11时57分联合发布，有效期至2024年08月17日11时57分。', '35551', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('28', '2025-07-16 21:27:42', '2024-08-16 12:00:36', '2024-08-17 11:57:00', '1', '【深圳市地质灾害气象风险预警2024年第50号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年08月16日11时57分联合发布，有效期至2024年08月17日11时57分。', '35550', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('29', '2025-07-16 21:27:42', '2024-08-15 13:12:08', '2024-08-16 13:09:00', '1', '【深圳市地质灾害气象风险预警2024年第49号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市宝安区、南山区、福田区、龙华区、坪山区、光明区、龙岗区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年08月15日13时09分联合发布，有效期至2024年08月16日13时09分。', '35549', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('30', '2025-07-16 21:27:42', '2024-08-15 13:12:08', '2024-08-16 13:09:00', '1', '【深圳市地质灾害气象风险预警2024年第49号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市宝安区、南山区、福田区、龙华区、坪山区、光明区、龙岗区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年08月15日13时09分联合发布，有效期至2024年08月16日13时09分。', '35543', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('31', '2025-07-16 21:27:42', '2024-08-15 12:38:26', '2024-08-16 12:36:00', '1', '【深圳市地质灾害气象风险预警2024年第48号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区、坪山区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市宝安区、南山区、福田区、龙华区、坪山区、光明区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年08月15日12时36分联合发布，有效期至2024年08月16日12时36分。', '35542', '黄色', '我市龙华区、坪山区、光明区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('32', '2025-07-16 21:27:42', '2024-08-15 11:54:59', '2024-08-16 11:52:00', '1', '【深圳市地质灾害气象风险预警2024年第47号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年08月15日11时52分联合发布，有效期至2024年08月16日11时52分。', '35539', '黄色', '我市福田区、南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('33', '2025-07-16 21:27:42', '2024-08-06 16:52:00', null, '0', '全市取消地质灾害预警', '35458', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('34', '2025-07-16 21:27:42', '2024-08-05 16:55:30', '2024-08-06 16:52:00', '1', '【深圳市地质灾害气象风险预警2024年第46号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年08月05日16时52分联合发布，有效期至2024年08月06日16时52分。', '35430', '黄色', '我市龙岗区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('35', '2025-07-16 21:27:42', '2024-07-31 13:01:00', null, '0', '全市取消地质灾害预警', '35412', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('36', '2025-07-16 21:27:42', '2024-07-30 13:03:38', '2024-07-31 13:01:00', '1', '【深圳市地质灾害气象风险预警2024年第45号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市罗湖区、盐田区、龙岗区、大鹏新区和深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年07月30日13时01分联合发布，有效期至2024年07月31日13时01分。', '35407', '黄色', '我市南山区、龙华区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('37', '2025-07-16 21:27:42', '2024-07-30 13:03:38', '2024-07-31 13:01:00', '1', '【深圳市地质灾害气象风险预警2024年第45号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市罗湖区、盐田区、龙岗区、大鹏新区和深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年07月30日13时01分联合发布，有效期至2024年07月31日13时01分。', '35404', '黄色', '我市南山区、龙华区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('38', '2025-07-16 21:27:42', '2024-07-30 09:03:14', '2024-07-31 08:59:00', '1', '【深圳市地质灾害气象风险预警2024年第44号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、盐田区、龙岗区、大鹏新区、深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年07月30日08时59分联合发布，有效期至2024年07月31日08时59分。', '35403', '黄色', '我市罗湖区、盐田区、龙岗区、大鹏新区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.93');
INSERT INTO `meteorologicaldisaster` VALUES ('39', '2025-07-16 21:27:42', '2024-07-30 08:48:00', null, '0', '全市取消地质灾害预警', '35402', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('40', '2025-07-16 21:27:42', '2024-07-28 14:22:02', '2024-07-29 14:29:00', '1', '【深圳市地质灾害气象风险预警2024年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、盐田区、宝安区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、龙岗区、龙华区、大鹏新区、深汕特别区地质灾害气象风险橙色预警，福田区、罗湖区、盐田区、宝安区、坪山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年07月28日14时29分联合发布，有效期至2024年07月29日14时29分。', '35392', '橙色', '我市福田区、罗湖区、盐田区、宝安区、坪山区', '发布', '市规划和自然资源局|市气象局', '24.12');
INSERT INTO `meteorologicaldisaster` VALUES ('41', '2025-07-16 21:27:42', '2024-07-29 08:45:30', '2024-07-30 08:48:00', '1', '【深圳市地质灾害气象风险预警2024年第43号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年07月29日08时48分联合发布，有效期至2024年07月30日08时48分。', '35391', '黄色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '24.04');
INSERT INTO `meteorologicaldisaster` VALUES ('42', '2025-07-16 21:27:42', '2024-07-28 14:22:02', '2024-07-29 14:29:00', '1', '【深圳市地质灾害气象风险预警2024年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、盐田区、宝安区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、龙岗区、龙华区、大鹏新区、深汕特别区地质灾害气象风险橙色预警，福田区、罗湖区、盐田区、宝安区、坪山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年07月28日14时29分联合发布，有效期至2024年07月29日14时29分。', '35387', '橙色', '我市福田区、罗湖区、盐田区、宝安区、坪山区', '发布', '市规划和自然资源局|市气象局', '24.12');
INSERT INTO `meteorologicaldisaster` VALUES ('43', '2025-07-16 21:27:42', '2024-07-28 14:22:02', '2024-07-29 14:29:00', '1', '【深圳市地质灾害气象风险预警2024年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、盐田区、宝安区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、龙岗区、龙华区、大鹏新区、深汕特别区地质灾害气象风险橙色预警，福田区、罗湖区、盐田区、宝安区、坪山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年07月28日14时29分联合发布，有效期至2024年07月29日14时29分。', '35386', '橙色', '我市福田区、罗湖区、盐田区、宝安区、坪山区', '发布', '市规划和自然资源局|市气象局', '24.12');
INSERT INTO `meteorologicaldisaster` VALUES ('44', '2025-07-16 21:27:42', '2024-07-28 08:50:15', '2024-07-29 08:48:00', '1', '【深圳市地质灾害气象风险预警2024年第41号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、龙岗区、龙华区、大鹏新区、深汕特别合作区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、龙岗区、龙华区、大鹏新区、深汕特别合作区地质灾害气象风险橙色预警，福田区、罗湖区、盐田区、宝安区、坪山区、光明区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年07月28日08时48分联合发布，有效期至2024年07月29日08时48分。', '35376', '橙色', '我市南山区、龙岗区、龙华区、大鹏新区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('45', '2025-07-16 21:27:42', '2024-07-27 14:32:20', '2024-07-28 14:29:00', '1', '【深圳市地质灾害气象风险预警2024年第40号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年07月27日14时29分联合发布，有效期至2024年07月28日14时29分。', '35356', '黄色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('46', '2025-07-16 21:27:42', '2024-07-27 13:46:52', '2024-07-28 13:43:00', '1', '【深圳市地质灾害气象风险预警2024年第39号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市宝安区、龙岗区、龙华区、坪山区、大鹏新区、深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年07月27日13时43分联合发布，有效期至2024年07月28日13时43分。', '35352', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('47', '2025-07-16 21:27:42', '2024-07-27 11:20:56', '2024-07-28 11:17:00', '1', '【深圳市地质灾害气象风险预警2024年第38号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市龙岗区、龙华区、坪山区、大鹏新区、深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年07月27日11时17分联合发布，有效期至2024年07月28日11时17分。', '35349', '黄色', '我市龙华区', '发布', '市规划和自然资源局|市气象局', '23.93');
INSERT INTO `meteorologicaldisaster` VALUES ('48', '2025-07-16 21:27:42', '2024-07-27 04:37:00', null, '0', '全市取消地质灾害预警', '35342', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('49', '2025-07-16 21:27:42', '2024-07-27 04:32:59', '2024-07-28 04:37:00', '1', '【深圳市地质灾害气象风险预警2024年第37号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山区、大鹏新区、深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年07月27日04时37分联合发布，有效期至2024年07月28日04时37分。', '35341', '黄色', '我市龙岗区、坪山区、大鹏新区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '24.07');
INSERT INTO `meteorologicaldisaster` VALUES ('50', '2025-07-16 21:27:42', '2024-07-26 04:40:13', '2024-07-27 04:37:00', '1', '【深圳市地质灾害气象风险预警2024年第36号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年07月26日04时37分联合发布，有效期至2024年07月27日04时37分。', '35318', '黄色', '我市全市陆域、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('51', '2025-07-16 21:27:42', '2024-07-26 03:45:49', '2024-07-27 03:43:00', '1', '【深圳市地质灾害气象风险预警2024年第35号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、光明区、深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市龙岗区、坪山区、大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年07月26日03时43分联合发布，有效期至2024年07月27日03时43分。', '35316', '黄色', '我市宝安区、龙华区、光明区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('52', '2025-07-16 21:27:42', '2024-07-26 00:22:27', '2024-07-26 23:40:00', '1', '【深圳市地质灾害气象风险预警2024年第34号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年07月25日23时40分联合发布，有效期至2024年07月26日23时40分。', '35306', '黄色', '我市龙岗区、坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.29');
INSERT INTO `meteorologicaldisaster` VALUES ('53', '2025-07-16 21:27:42', '2024-06-15 16:45:00', '2024-06-16 16:45:00', '1', '应急、气象、规资和水务等部门提醒：近期我市连续降雨，地质灾害、地陷、山洪风险高，请市民远离边坡、挡土墙等区域，确保安全。', '35173', '未知', '未知', '发布', '未知', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('54', '2025-07-16 21:27:42', '2024-04-28 08:55:00', '2024-04-29 08:55:00', '1', '应急、气象、自然资源等部门提醒：近期我市降水频密，当前地质灾害风险偏高，请市民注意远离边坡、挡土墙等危险区域，确保安全。', '35172', '未知', '未知', '发布', '未知', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('55', '2025-07-16 21:27:42', '2024-06-20 08:23:00', null, '0', '全市取消地质灾害预警', '35151', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('56', '2025-07-16 21:27:42', '2024-06-19 08:23:00', null, '0', '全市取消地质灾害预警', '35142', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('57', '2025-07-16 21:27:42', '2024-06-19 08:06:53', '2024-06-20 08:23:00', '1', '【深圳市地质灾害气象风险预警2024年第33号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年06月19日08时23分联合发布，有效期至2024年06月20日08时23分。', '35141', '黄色', '我市深汕特别区', '发布', '市规划和自然资源局|市气象局', '24.27');
INSERT INTO `meteorologicaldisaster` VALUES ('58', '2025-07-16 21:27:42', '2024-06-18 08:28:57', '2024-06-19 08:23:00', '1', '【深圳市地质灾害气象风险预警2024年第32号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年06月18日08时23分联合发布，有效期至2024年06月19日08时23分。', '35134', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.9');
INSERT INTO `meteorologicaldisaster` VALUES ('59', '2025-07-16 21:27:42', '2024-06-17 19:20:00', null, '0', '全市取消地质灾害预警', '35131', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('60', '2025-07-16 21:27:42', '2024-06-16 19:20:43', '2024-06-17 19:20:00', '1', '【深圳市地质灾害气象风险预警2024年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、南山区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市盐田区、大鹏新区、南山区、福田区、坪山区地质灾害气象风险黄色预警，深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2024年06月16日19时20分联合发布，有效期至2024年06月17日19时20分。', '35130', '橙色', '我市福田区、南山区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('61', '2025-07-16 21:27:42', '2024-06-16 19:20:43', '2024-06-17 19:20:00', '1', '【深圳市地质灾害气象风险预警2024年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、南山区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市盐田区、大鹏新区、南山区、福田区、坪山区地质灾害气象风险黄色预警，深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2024年06月16日19时20分联合发布，有效期至2024年06月17日19时20分。', '35129', '橙色', '我市福田区、南山区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('62', '2025-07-16 21:27:42', '2024-06-16 19:20:43', '2024-06-17 19:20:00', '1', '【深圳市地质灾害气象风险预警2024年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、南山区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市盐田区、大鹏新区、南山区、福田区、坪山区地质灾害气象风险黄色预警，深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2024年06月16日19时20分联合发布，有效期至2024年06月17日19时20分。', '35128', '橙色', '我市福田区、南山区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('63', '2025-07-16 21:27:42', '2024-06-16 17:03:33', '2024-06-17 16:56:00', '1', '【深圳市地质灾害气象风险预警2024年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市盐田区、大鹏新区、南山区、福田区、龙岗区、坪山区地质灾害气象风险黄色预警，深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2024年06月16日16时56分联合发布，有效期至2024年06月17日16时56分。', '35127', '橙色', '我市盐田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.87');
INSERT INTO `meteorologicaldisaster` VALUES ('64', '2025-07-16 21:27:42', '2024-06-16 17:03:33', '2024-06-17 16:56:00', '1', '【深圳市地质灾害气象风险预警2024年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市盐田区、大鹏新区、南山区、福田区、龙岗区、坪山区地质灾害气象风险黄色预警，深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2024年06月16日16时56分联合发布，有效期至2024年06月17日16时56分。', '35126', '橙色', '我市盐田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.87');
INSERT INTO `meteorologicaldisaster` VALUES ('65', '2025-07-16 21:27:42', '2024-06-16 17:03:33', '2024-06-17 16:56:00', '1', '【深圳市地质灾害气象风险预警2024年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市盐田区、大鹏新区、南山区、福田区、龙岗区、坪山区地质灾害气象风险黄色预警，深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2024年06月16日16时56分联合发布，有效期至2024年06月17日16时56分。', '35125', '橙色', '我市盐田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.87');
INSERT INTO `meteorologicaldisaster` VALUES ('66', '2025-07-16 21:27:42', '2024-06-16 16:00:31', '2024-06-17 15:47:00', '1', '【深圳市地质灾害气象风险预警2024年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、福田区、盐田区、龙岗区、坪山区、大鹏新区地质灾害气象风险黄色预警，深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2024年06月16日15时47分联合发布，有效期至2024年06月17日15时47分。', '35124', '橙色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.77');
INSERT INTO `meteorologicaldisaster` VALUES ('67', '2025-07-16 21:27:42', '2024-06-16 16:00:31', '2024-06-17 15:47:00', '1', '【深圳市地质灾害气象风险预警2024年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、福田区、盐田区、龙岗区、坪山区、大鹏新区地质灾害气象风险黄色预警，深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2024年06月16日15时47分联合发布，有效期至2024年06月17日15时47分。', '35123', '橙色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.77');
INSERT INTO `meteorologicaldisaster` VALUES ('68', '2025-07-16 21:27:42', '2024-06-15 19:27:03', '2024-06-16 19:19:00', '1', '【深圳市地质灾害气象风险预警2024年第28号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、南山区、龙岗区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、南山区、盐田区、龙岗区、坪山区、大鹏新区、深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年06月15日19时19分联合发布，有效期至2024年06月16日19时19分。', '35104', '黄色', '我市福田区、南山区、龙岗区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.87');
INSERT INTO `meteorologicaldisaster` VALUES ('69', '2025-07-16 21:27:42', '2024-06-15 17:47:44', '2024-06-16 17:47:44', '1', '【深圳市地质灾害气象风险预警2024年第27号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市大鹏新区、盐田区、深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局 2024年06月15日17时24分联合发布，有效期至 2024年06月16日17时24分。', '35097', '黄色', '我市盐田区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('70', '2025-07-16 21:27:42', '2024-06-15 16:28:19', '2024-06-16 16:28:19', '1', '【深圳市地质灾害气象风险预警2024年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局 2024年06月15日16时28分联合发布，有效期至 2024年06月16日16时28分。', '35093', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('71', '2025-07-16 21:27:42', '2024-06-15 10:21:00', null, '0', '全市取消地质灾害预警', '35082', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('72', '2025-07-16 21:27:42', '2024-06-14 10:37:30', '2024-06-15 10:21:00', '1', '【深圳市地质灾害气象风险预警2024年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、罗湖区、南山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年06月14日10时21分联合发布，有效期至2024年06月15日10时21分。', '35081', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.72');
INSERT INTO `meteorologicaldisaster` VALUES ('73', '2025-07-16 21:27:42', '2024-06-14 10:37:30', '2024-06-15 10:21:00', '1', '【深圳市地质灾害气象风险预警2024年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、罗湖区、南山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年06月14日10时21分联合发布，有效期至2024年06月15日10时21分。', '35080', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.72');
INSERT INTO `meteorologicaldisaster` VALUES ('74', '2025-07-16 21:27:42', '2024-06-14 10:37:30', '2024-06-15 10:21:00', '1', '【深圳市地质灾害气象风险预警2024年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、罗湖区、南山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年06月14日10时21分联合发布，有效期至2024年06月15日10时21分。', '35058', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.72');
INSERT INTO `meteorologicaldisaster` VALUES ('75', '2025-07-16 21:27:42', '2024-06-14 09:38:56', '2024-06-15 09:38:56', '1', '【深圳市地质灾害气象风险预警2024年第24号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、福田区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局 2024年06月14日09时38分联合发布，有效期至 2024年06月15日09时38分。目前我市南山区地质灾害气象风险黄色预警生效中。', '35055', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('76', '2025-07-16 21:27:42', '2024-06-14 09:18:16', '2024-06-15 09:18:16', '1', '【深圳市地质灾害气象风险预警2024年第23号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局 2024年06月14日09时18分联合发布，有效期至 2024年06月15日09时18分。', '35054', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('77', '2025-07-16 21:27:42', '2024-06-12 09:03:00', null, '0', '全市取消地质灾害预警', '35037', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('78', '2025-07-16 21:27:42', '2024-06-11 09:05:00', null, '0', '全市取消地质灾害预警', '35034', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('79', '2025-07-16 21:27:42', '2024-06-11 09:06:33', '2024-06-12 09:03:00', '1', '【深圳市地质灾害气象风险预警2024年第22号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年06月11日09时03分联合发布，有效期至2024年06月12日09时03分。', '35033', '黄色', '我市坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('80', '2025-07-16 21:27:42', '2024-06-10 08:56:45', '2024-06-11 09:05:00', '1', '【深圳市地质灾害气象风险预警2024年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年06月10日09时05分联合发布，有效期至2024年06月11日09时05分。', '35029', '黄色', '我市盐田区、坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '24.14');
INSERT INTO `meteorologicaldisaster` VALUES ('81', '2025-07-16 21:27:42', '2024-06-10 08:56:45', '2024-06-11 09:05:00', '1', '【深圳市地质灾害气象风险预警2024年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年06月10日09时05分联合发布，有效期至2024年06月11日09时05分。', '35028', '黄色', '我市盐田区、坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '24.14');
INSERT INTO `meteorologicaldisaster` VALUES ('82', '2025-07-16 21:27:42', '2024-06-09 09:41:17', '2024-06-10 09:05:00', '1', '【深圳市地质灾害气象风险预警2024年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年06月09日09时05分联合发布，有效期至2024年06月10日09时05分。', '35016', '黄色', '我市盐田区、龙岗区、坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.4');
INSERT INTO `meteorologicaldisaster` VALUES ('83', '2025-07-16 21:27:42', '2024-06-01 15:00:00', null, '0', '全市取消地质灾害预警', '34996', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('84', '2025-07-16 21:27:42', '2024-05-31 15:00:00', '2024-06-01 15:00:00', '1', '【深圳市地质灾害气象风险预警2024年第19号】根据目前降雨情况，结合我市地质环境条件，现对我市对深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局 2024年05月31日15时00分联合发布，有效期至 2024年06月01日15时00分。', '34985', '黄色', '我市对深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('85', '2025-07-16 21:27:42', '2024-05-29 02:13:00', null, '0', '全市取消地质灾害预警', '34976', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('86', '2025-07-16 21:27:42', '2024-05-28 02:14:14', '2024-05-29 02:13:00', '1', '【深圳市地质灾害气象风险预警2024年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年05月28日02时13分联合发布，有效期至2024年05月29日02时13分。', '34966', '黄色', '我市盐田区、龙岗区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('87', '2025-07-16 21:27:42', '2024-05-26 09:00:00', null, '0', '全市取消地质灾害预警', '34956', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('88', '2025-07-16 21:27:42', '2024-05-25 09:01:35', '2024-05-26 09:00:00', '1', '【深圳市地质灾害气象风险预警2024年第17号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市龙岗区、大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年05月25日09时00分联合发布，有效期至2024年05月26日09时00分。', '34955', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('89', '2025-07-16 21:27:42', '2024-05-25 09:01:35', '2024-05-26 09:00:00', '1', '【深圳市地质灾害气象风险预警2024年第17号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市龙岗区、大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年05月25日09时00分联合发布，有效期至2024年05月26日09时00分。', '34951', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('90', '2025-07-16 21:27:42', '2024-05-25 05:43:41', '2024-05-26 05:42:00', '1', '【深圳市地质灾害气象风险预警2024年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年05月25日05时42分联合发布，有效期至2024年05月26日05时42分。', '34948', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('91', '2025-07-16 21:27:42', '2024-05-24 17:16:00', null, '0', '全市取消地质灾害预警', '34940', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('92', '2025-07-16 21:27:42', '2024-05-23 17:17:54', '2024-05-24 17:16:00', '1', '【深圳市地质灾害气象风险预警2024年第15号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年05月23日17时16分联合发布，有效期至2024年05月24日17时16分。', '34928', '黄色', '我市福田区、罗湖区、龙岗区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('93', '2025-07-16 21:27:42', '2024-05-05 20:39:00', null, '0', '全市取消地质灾害预警', '34895', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('94', '2025-07-16 21:27:42', '2024-05-04 20:42:14', '2024-05-05 20:39:00', '1', '【深圳市地质灾害气象风险预警2024年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年05月04日20时39分联合发布，有效期至2024年05月05日20时39分。', '34885', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('95', '2025-07-16 21:27:42', '2024-05-04 18:35:56', '2024-05-05 18:34:00', '1', '【深圳市地质灾害气象风险预警2024年第13号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、南山区、宝安区、罗湖区、盐田区、龙岗区和大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年05月04日18时34分联合发布，有效期至2024年05月05日18时34分。', '34879', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('96', '2025-07-16 21:27:42', '2024-05-04 16:43:41', '2024-05-05 16:42:00', '1', '【深圳市地质灾害气象风险预警2024年第12号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、龙岗区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、南山区、宝安区、盐田区、龙岗区和大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年05月04日16时42分联合发布，有效期至2024年05月05日16时42分。', '34875', '黄色', '我市福田区、龙岗区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('97', '2025-07-16 21:27:42', '2024-05-04 15:08:56', '2024-05-05 15:05:00', '1', '【深圳市地质灾害气象风险预警2024年第11号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、宝安区和盐田区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年05月04日15时05分联合发布，有效期至2024年05月05日15时05分。', '34874', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '23.93');
INSERT INTO `meteorologicaldisaster` VALUES ('98', '2025-07-16 21:27:42', '2024-05-04 14:32:42', '2024-05-05 14:25:00', '1', '【深圳市地质灾害气象风险预警2024年第10号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年05月04日14时28分联合发布，有效期至2024年05月05日14时28分。', '34873', '黄色', '我市南山区、盐田区', '发布', '市规划和自然资源局|市气象局', '23.87');
INSERT INTO `meteorologicaldisaster` VALUES ('99', '2025-07-16 21:27:42', '2024-04-29 13:03:58', null, '0', '全市取消地质灾害预警', '34845', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('100', '2025-07-16 21:27:42', '2024-04-28 01:28:50', '2024-04-29 13:03:58', '1', '【深圳市地质灾害气象风险预警2024年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市大鹏新区、深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局 2024年04月28日13时26分联合发布，有效期至 2024年04月29日13时26分。', '34844', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '35.59');
INSERT INTO `meteorologicaldisaster` VALUES ('101', '2025-07-16 21:27:42', '2024-04-28 01:28:50', '2024-04-29 13:03:58', '1', '【深圳市地质灾害气象风险预警2024年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市大鹏新区、深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局 2024年04月28日13时26分联合发布，有效期至 2024年04月29日13时26分。', '34841', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '35.59');
INSERT INTO `meteorologicaldisaster` VALUES ('102', '2025-07-16 21:27:42', '2024-04-28 01:28:50', '2024-04-29 13:03:58', '1', '【深圳市地质灾害气象风险预警2024年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市大鹏新区、深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局 2024年04月28日13时26分联合发布，有效期至 2024年04月29日13时26分。', '34840', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '35.59');
INSERT INTO `meteorologicaldisaster` VALUES ('103', '2025-07-16 21:27:42', '2024-04-28 01:31:04', '2024-04-29 01:28:00', '1', '【深圳市地质灾害气象风险预警2024年第8号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市深汕特别合作区、大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年04月28日01时28分联合发布，有效期至2024年04月29日01时28分。', '34825', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('104', '2025-07-16 21:27:42', '2024-04-27 13:27:35', '2024-04-28 13:26:00', '1', '【深圳市地质灾害气象风险预警2024年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年04月27日13时26分联合发布，有效期至2024年04月28日13时26分。', '34812', '黄色', '我市深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('105', '2025-07-16 21:27:42', '2024-04-27 09:31:11', null, '0', '全市取消地质灾害预警', '34809', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('106', '2025-07-16 21:27:42', '2024-04-26 08:28:00', '2024-04-27 09:31:11', '1', '【深圳市地质灾害气象风险预警2024年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市对全市陆域(含深汕特别合作区) 发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局 2024年04月26日09时31分联合发布，有效期至 2024年04月27日09时31分。', '34796', '黄色', '我市对全市陆域(含深汕特别合作区)', '发布', '市规划和自然资源局|市气象局', '25.05');
INSERT INTO `meteorologicaldisaster` VALUES ('107', '2025-07-16 21:27:42', '2024-04-25 12:49:37', '2024-04-26 12:39:00', '1', '【深圳市地质灾害气象风险预警2024年第5号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区、龙岗区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年04月25日12时39分联合发布，有效期至2024年04月26日12时39分。', '34780', '黄色', '我市南山区、宝安区、龙岗区、龙华区', '发布', '市规划和自然资源局|市气象局', '23.82');
INSERT INTO `meteorologicaldisaster` VALUES ('108', '2025-07-16 21:27:42', '2024-04-24 11:32:00', null, '0', '全市取消地质灾害预警', '34763', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('109', '2025-07-16 21:27:42', '2024-04-23 11:34:45', '2024-04-24 11:32:00', '1', '【深圳市地质灾害气象风险预警2024年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年04月23日11时32分联合发布，有效期至2024年04月24日11时32分。', '34752', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('110', '2025-07-16 21:27:42', '2024-04-21 16:23:00', '2024-04-24 11:22:06', '1', '【深圳市地质灾害气象风险预警2024年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域(不含深汕特别合作区) 发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局 2024年04月23日11时22分联合发布，有效期至 2024年04月24日11时22分。', '34751', '黄色', '我市全市陆域(不含深汕特别合作区)', '发布', '市规划和自然资源局|市气象局', '66.98');
INSERT INTO `meteorologicaldisaster` VALUES ('111', '2025-07-16 21:27:42', '2024-04-23 08:37:13', '2024-04-24 08:35:00', '1', '【深圳市地质灾害气象风险预警2024年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年04月23日08时35分联合发布，有效期至2024年04月24日08时35分。', '34746', '黄色', '我市南山区、宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('112', '2025-07-16 21:27:42', '2024-04-22 14:11:00', null, '0', '全市取消地质灾害预警', '34741', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('113', '2025-07-16 21:27:42', '2024-04-21 14:28:48', '2024-04-22 14:11:00', '1', '【深圳市地质灾害气象风险预警2024年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、宝安区、光明区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年04月21日14时11分联合发布，有效期至2024年04月22日14时11分。', '34739', '黄色', '我市盐田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.7');
INSERT INTO `meteorologicaldisaster` VALUES ('114', '2025-07-16 21:27:42', '2024-04-21 14:28:48', '2024-04-22 14:11:00', '1', '【深圳市地质灾害气象风险预警2024年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、宝安区、光明区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2024年04月21日14时11分联合发布，有效期至2024年04月22日14时11分。', '34735', '黄色', '我市盐田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.7');
INSERT INTO `meteorologicaldisaster` VALUES ('115', '2025-07-16 21:27:42', '2024-04-21 12:48:00', '2024-04-22 14:11:30', '1', '【深圳市地质灾害气象风险预警2024年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、宝安区、光明区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局 2024年04月21日14时11分联合发布，有效期至 2024年04月22日14时11分。', '34732', '黄色', '我市盐田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '25.39');
INSERT INTO `meteorologicaldisaster` VALUES ('116', '2025-07-16 21:27:42', '2024-04-21 11:27:45', '2024-04-22 11:26:00', '1', '【深圳市地质灾害气象风险预警2024年第1号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2024年04月21日11时26分联合发布，有效期至2024年04月22日11时26分。', '34726', '黄色', '我市南山区、宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('117', '2025-07-16 21:27:42', '2023-10-09 08:37:26', '2023-10-10 08:35:00', '1', '【深圳市地质灾害气象风险预警2023年第40号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、南山区、盐田区以及大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年10月09日08时35分联合发布，有效期至2023年10月10日08时35分。', '29432', '黄色', '我市福田区、盐田区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('118', '2025-07-16 21:27:42', '2023-10-09 05:27:29', '2023-10-10 05:10:00', '1', '【深圳市地质灾害气象风险预警2023年第39号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年10月09日05时10分联合发布，有效期至2023年10月10日05时10分。', '29430', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '23.71');
INSERT INTO `meteorologicaldisaster` VALUES ('119', '2025-07-16 21:27:42', '2023-10-08 23:22:27', '2023-10-09 23:21:00', '1', '【深圳市地质灾害气象风险预警2023年第38号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年10月08日23时21分联合发布，有效期至2023年10月09日23时21分。', '29428', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('120', '2025-07-16 21:27:42', '2023-10-09 14:11:37', '2023-10-10 14:08:00', '1', '【深圳市地质灾害气象风险预警2023年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年10月09日14时08分联合发布，有效期至2023年10月10日14时08分。', '29447', '黄色', '我市全市陆域', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('121', '2025-07-16 21:27:42', '2023-10-09 14:11:37', '2023-10-10 14:08:00', '1', '【深圳市地质灾害气象风险预警2023年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年10月09日14时08分联合发布，有效期至2023年10月10日14时08分。', '29446', '黄色', '我市全市陆域', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('122', '2025-07-16 21:27:42', '2023-10-09 14:11:37', '2023-10-10 14:08:00', '1', '【深圳市地质灾害气象风险预警2023年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年10月09日14时08分联合发布，有效期至2023年10月10日14时08分。', '29445', '黄色', '我市全市陆域', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('123', '2025-07-16 21:27:42', '2023-10-09 14:11:37', '2023-10-10 14:08:00', '1', '【深圳市地质灾害气象风险预警2023年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年10月09日14时08分联合发布，有效期至2023年10月10日14时08分。', '29444', '黄色', '我市全市陆域', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('124', '2025-07-16 21:27:42', '2023-10-09 14:11:37', '2023-10-10 14:08:00', '1', '【深圳市地质灾害气象风险预警2023年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年10月09日14时08分联合发布，有效期至2023年10月10日14时08分。', '29441', '黄色', '我市全市陆域', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('125', '2025-07-16 21:27:42', '2023-10-09 10:48:11', '2023-10-10 10:43:00', '1', '【深圳市地质灾害气象风险预警2023年第41号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙岗区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市罗湖区、福田区、南山区、盐田区、龙岗区、坪山区和大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年10月09日10时43分联合发布，有效期至2023年10月10日10时43分。', '29438', '黄色', '我市罗湖区、龙岗区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.91');
INSERT INTO `meteorologicaldisaster` VALUES ('126', '2025-07-16 21:27:42', '2023-10-10 14:08:00', null, '0', '全市取消地质灾害预警', '29448', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('127', '2025-07-16 21:27:42', '2019-08-19 15:50:00', null, '0', '全市取消地质灾害预警', '8588', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('128', '2025-07-16 21:27:42', '2020-05-23 00:20:00', null, '0', '全市取消地质灾害预警', '8888', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('129', '2025-07-16 21:27:42', '2020-09-06 12:00:00', null, '0', '全市取消地质灾害预警', '9231', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('130', '2025-07-16 21:27:42', '2019-08-18 15:50:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第28号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年8月18日15时50分联合发布，有效期至2019年8月19日15时50分', '8582', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('131', '2025-07-16 21:27:42', '2020-06-09 08:55:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第13号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月9日8时55分联合发布，有效期至2020年6月10日8时55分', '8988', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('132', '2025-07-16 21:27:42', '2020-09-12 18:55:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第22号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年9月12日18时55分联合发布，有效期至2020年9月13日18时55分', '9300', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('133', '2025-07-16 21:27:42', '2020-05-22 00:20:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第1号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年5月22日0时20分联合发布，有效期至2020年5月23日0时20分', '8874', '黄色', '我市深汕合作区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('134', '2025-07-16 21:27:42', '2020-09-12 16:50:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年9月12日16时50分联合发布，有效期至2020年9月13日16时50分', '9297', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('135', '2025-07-16 21:27:42', '2020-08-19 07:00:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年8月19日7时0分联合发布，有效期至2020年8月20日7时0分', '9163', '黄色', '我市龙华区、盐田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('136', '2025-07-16 21:27:42', '2020-09-15 13:50:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第23号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区、罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年9月15日13时50分联合发布，有效期至2020年9月16日13时50分', '9323', '黄色', '我市宝安区、光明区、罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('137', '2025-07-16 21:27:42', '2020-09-13 18:55:00', null, '0', '全市取消地质灾害预警', '9312', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('138', '2025-07-16 21:27:42', '2020-06-11 01:10:00', null, '0', '全市取消地质灾害预警', '8997', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('139', '2025-07-16 21:27:42', '2020-09-16 14:25:00', null, '0', '全市取消地质灾害预警', '9335', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('140', '2025-07-16 21:27:42', '2020-09-15 14:25:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第24号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年9月15日14时25分联合发布，有效期至2020年9月16日14时25分', '9326', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('141', '2025-07-16 21:27:42', '2020-06-10 01:10:00', null, '1', '  【深圳市地质灾害气象风险分区预警2020年第15号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月10日1时05分联合发布，有效期至2020年6月11日1时05分', '8996', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('142', '2025-07-16 21:27:42', '2020-06-09 09:55:00', null, '1', '  【深圳市地质灾害气象风险分区预警2020年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月9日9时55分联合发布，有效期至2020年6月10日9时55分', '8990', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('143', '2025-07-16 21:27:42', '2020-08-19 11:40:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第19号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年8月19日11时40分联合发布，有效期至2020年8月20日11时40分', '9166', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('144', '2025-07-16 21:27:42', '2020-09-05 12:00:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年9月5日12时0分联合发布，有效期至2020年9月6日12时0分', '9224', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('145', '2025-07-16 21:27:42', '2020-08-20 11:40:00', null, '0', '全市取消地质灾害预警', '9172', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('146', '2025-07-16 21:27:42', '2020-06-07 05:45:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月7日5时45分联合发布，有效期至2020年6月8日5时45分', '8956', '黄色', '我市深汕合作区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('147', '2025-07-16 21:27:42', '2020-06-07 04:15:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月7日4时15分联合发布，有效期至2020年6月8日4时15分', '8954', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('148', '2025-07-16 21:27:42', '2019-08-27 01:30:00', null, '0', '全市取消地质灾害预警', '8618', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('149', '2025-07-16 21:27:42', '2020-06-08 11:15:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第10号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月8日11时15分联合发布，有效期至2020年6月9日11时15分', '8978', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('150', '2025-07-16 21:27:42', '2019-08-26 01:30:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、大鹏新区、深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年8月26日1时30分联合发布，有效期至2019年8月27日1时30分', '8613', '黄色', '我市南山区、大鹏新区、深汕合作区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('151', '2025-07-16 21:27:42', '2020-10-01 18:30:00', null, '0', '全市取消地质灾害预警', '9410', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('152', '2025-07-16 21:27:42', '2020-06-08 06:05:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月8日6时5分联合发布，有效期至2020年6月9日6时5分', '8971', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('153', '2025-07-16 21:27:42', '2020-06-08 00:10:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕合作区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月8日0时10分联合发布，有效期至2020年6月9日0时10分', '8967', '橙色', '我市深汕合作区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('154', '2025-07-16 21:27:42', '2020-08-05 22:50:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年8月5日22时50分联合发布，有效期至2020年8月6日22时50分', '9104', '黄色', '我市龙岗区、罗湖区、盐田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('155', '2025-07-16 21:27:42', '2020-08-05 22:35:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年8月5日22时35分联合发布，有效期至2020年8月6日22时35分', '9103', '黄色', '我市龙岗区、罗湖区、盐田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('156', '2025-07-16 21:27:42', '2020-06-07 08:35:00', null, '1', '【深圳市地质灾害气象风险预警2020年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月7日8时35分联合发布，有效期至2020年6月8日8时35分', '8959', '橙色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('157', '2025-07-16 21:27:42', '2020-06-07 09:45:00', null, '1', ' 【深圳市地质灾害气象风险预警2020年第5号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月7日9时45分联合发布，有效期至2020年6月8日9时45分', '8960', '黄色', '我市盐田区、坪山区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('158', '2025-07-16 21:27:42', '2020-08-06 22:50:00', null, '0', '全市取消地质灾害预警', '9110', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('159', '2025-07-16 21:27:42', '2020-06-09 01:05:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第12号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月9日1时5分联合发布，有效期至2020年6月10日1时5分', '8986', '黄色', '我市深汕合作区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('160', '2025-07-16 21:27:42', '2020-06-08 09:55:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月8日9时55分联合发布，有效期至2020年6月9日9时55分', '8976', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('161', '2025-07-16 21:27:42', '2020-06-08 08:30:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第8号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年6月8日8时30分联合发布，有效期至2020年6月9日8时30分', '8975', '橙色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('162', '2025-07-16 21:27:42', '2020-09-30 18:15:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华区、大鹏新区、坪山区、深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年9月30日18时15分联合发布，有效期至2020年10月1日18时15分', '9399', '黄色', '我市宝安区、龙岗区、龙华区、大鹏新区、坪山区、深汕合作区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('163', '2025-07-16 21:27:42', '2020-09-30 17:35:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年9月30日17时35分联合发布，有效期至2020年10月1日17时35分', '9398', '黄色', '我市宝安区、龙华区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('164', '2025-07-16 21:27:42', '2020-09-30 17:30:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年9月30日17时30分联合发布，有效期至2020年10月1日17时30分', '9396', '黄色', '我市宝安区、龙华区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('165', '2025-07-16 21:27:42', '2020-09-30 18:30:00', null, '1', '  【深圳市地质灾害气象风险预警2020年第27号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2020年9月30日18时30分联合发布，有效期至2020年10月1日18时30分', '9403', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('166', '2025-07-16 21:27:42', '2018-06-07 05:30:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第4号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月07日05时30分联合发布，有效期至2018年06月08日05时30分。', '7545', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('167', '2025-07-16 21:27:42', '2017-07-18 17:55:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第19号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区、福田区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月18日17时55分联合发布，有效期至2017年07月19日17时55分。', '7106', '黄色', '我市大鹏新区、福田区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('168', '2025-07-16 21:27:42', '2017-07-18 09:10:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月18日09时10分联合发布，有效期至2017年07月19日09时10分。', '7099', '橙色', '我市龙岗区、罗湖区、盐田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('169', '2025-07-16 21:27:42', '2018-06-06 13:40:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月06日13时40分联合发布，有效期至2018年06月07日13时40分。', '7539', '黄色', '我市龙岗区、罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('170', '2025-07-16 21:27:42', '2018-06-06 11:45:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月06日11时45分联合发布，有效期至2018年06月07日11时45分。', '7537', '黄色', '我市盐田区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('171', '2025-07-16 21:27:42', '2017-07-19 17:55:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第22号】根据目前降雨情况，结合我市地质环境条件，现对全市大鹏新区、坪山区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月19日17时55分联合发布，有效期至2017年07月20日17时55分。', '7117', '黄色', '全市大鹏新区、坪山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('172', '2025-07-16 21:27:42', '2017-07-19 10:25:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第21号】根据目前降雨情况，结合我市地质环境条件，现对盐田区、罗湖区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月19日9时10分联合发布，有效期至2017年07月20日9时10分。', '7115', '黄色', '盐田区、罗湖区、龙岗区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('173', '2025-07-16 21:27:42', '2017-07-18 21:40:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、南山区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月18日21时40分联合发布，有效期至2017年07月19日21时40分。', '7113', '黄色', '我市宝安区、龙华区、南山区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('174', '2025-07-16 21:27:42', '2017-07-18 21:40:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、南山区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月18日21时40分联合发布，有效期至2017年07月19日21时40分。', '7110', '黄色', '我市宝安区、龙华区、南山区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('175', '2025-07-16 21:27:42', '2018-06-08 05:35:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、盐田区、南山区、大鹏新区、福田区、光明新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月08日05时30分联合发布，有效期至2018年06月09日05时30分。', '7553', '黄色', '我市宝安区、盐田区、南山区、大鹏新区、福田区、光明新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('176', '2025-07-16 21:27:42', '2018-06-07 17:40:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第5号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、龙华区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月07日17时40分联合发布，有效期至2018年06月08日17时40分。', '7549', '橙色', '我市龙岗区、罗湖区、龙华区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('177', '2025-07-16 21:27:42', '2018-06-10 18:10:00', null, '0', '全市取消地质灾害预警', '7563', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('178', '2025-07-16 21:27:42', '2018-06-09 18:10:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第9号】根据目前降雨情况，结合我市地质环境条件，现对龙岗区、罗湖区陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月09日18时10分联合发布，有效期至2018年06月10日18时10分。', '7562', '黄色', '龙岗区、罗湖区陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('179', '2025-07-16 21:27:42', '2018-06-09 05:30:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第8号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、盐田区、南山区、大鹏新区、福田区、光明区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月09日05时30分联合发布，有效期至2018年06月10日05时30分。', '7560', '黄色', '我市宝安区、盐田区、南山区、大鹏新区、福田区、光明区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('180', '2025-07-16 21:27:42', '2018-06-08 05:35:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、盐田区、南山区、大鹏新区、福田区、光明新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月08日05时30分联合发布，有效期至2018年06月09日05时30分。', '7559', '黄色', '我市宝安区、盐田区、南山区、大鹏新区、福田区、光明新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('181', '2025-07-16 21:27:42', '2018-06-08 17:40:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月08日17时40分联合发布，有效期至2018年06月09日17时40分。', '7558', '黄色', '我市龙岗区、罗湖区、龙华区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('182', '2025-07-16 21:27:42', '2017-07-19 21:50:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第23号】根据目前降雨情况，结合我市地质环境条件，现对宝安区、龙华区、南山区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月19日21时40分联合发布，有效期至2017年07月20日21时40分。', '7118', '黄色', '宝安区、龙华区、南山区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('183', '2025-07-16 21:27:42', '2021-05-05 20:40:00', null, '0', '全市取消地质灾害预警', '9536', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('184', '2025-07-16 21:27:42', '2021-05-04 20:40:00', null, '1', '  【深圳市地质灾害气象风险预警2021年第1号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年5月4日20时40分联合发布，有效期至2021年5月5日20时40分', '9528', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('185', '2025-07-16 21:27:42', '2017-10-15 21:45:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年10月15日21时45分联合发布，有效期至2017年10月16日21时45分。', '7357', '黄色', '我市龙岗区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('186', '2025-07-16 21:27:42', '2017-07-04 11:25:00', null, '0', '全市取消地质灾害预警', '7064', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('187', '2025-07-16 21:27:42', '2017-07-03 11:25:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第15号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月03日11时25分联合发布，有效期至2017年07月04日11时25分。', '7060', '黄色', '我市龙岗区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('188', '2025-07-16 21:27:42', '2017-06-21 09:35:00', null, '0', '全市取消地质灾害预警', '7037', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('189', '2025-07-16 21:27:42', '2017-06-19 18:45:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第13号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、罗湖区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月19日18时30分联合发布，有效期至2017年06月20日18时30分。', '7028', '黄色', '我市宝安区、龙岗区、罗湖区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('190', '2025-07-16 21:27:42', '2017-06-20 09:35:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月20日09时35分联合发布，有效期至2017年06月21日09时35分。', '7032', '黄色', '我市福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('191', '2025-07-16 21:27:42', '2017-06-18 18:30:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第12号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月18日18时30分联合发布，有效期至2017年06月19日18时30分。', '7023', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('192', '2025-07-16 21:27:42', '2017-06-19 18:30:00', null, '0', '全市取消地质灾害预警', '7027', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('193', '2025-07-16 21:27:42', '2018-06-06 10:25:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第1号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年06月06日10时25分联合发布，有效期至2018年06月07日10时25分。', '7536', '黄色', '我市宝安区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('194', '2025-07-16 21:27:42', '2017-07-17 21:20:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第17号】根据目前降雨情况，结合我市地质环境条件，现对宝安区、龙岗区、福田区、南山区、罗湖区、盐田区、龙华区、光明新区等8个区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月17日21时20分联合发布，有效期至2017年07月18日21时20分。', '7091', '黄色', '宝安区、龙岗区、福田区、南山区、罗湖区、盐田区、龙华区、光明新区等8个区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('195', '2025-07-16 21:27:42', '2017-10-17 23:00:00', null, '0', '全市取消地质灾害预警', '7365', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('196', '2025-07-16 21:27:42', '2017-10-16 23:00:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第32号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年10月16日23时00分联合发布，有效期至2017年10月17日23时00分。', '7362', '黄色', '我市龙岗区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('197', '2025-07-16 21:27:42', '2017-06-17 18:25:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第11号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月17日18时25分联合发布，有效期至2017年06月18日18时25分。', '7020', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('198', '2025-07-16 21:27:42', '2017-09-05 15:00:00', null, '0', '全市取消地质灾害预警', '7299', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('199', '2025-07-16 21:27:42', '2017-07-17 16:40:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年07月17日16时40分联合发布，有效期至2017年07月18日16时40分。', '7089', '黄色', '我市大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('200', '2025-07-16 21:27:42', '2017-09-04 15:00:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年09月04日15时00分联合发布，有效期至2017年09月05日15时00分。', '7294', '黄色', '我市光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('201', '2025-07-16 21:27:42', '2017-09-04 09:50:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年09月04日09时50分联合发布，有效期至2017年09月05日09时50分。', '7289', '黄色', '我市宝安区、南山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('202', '2025-07-16 21:27:42', '2017-06-17 18:25:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第11号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月17日18时25分联合发布，有效期至2017年06月18日18时25分。', '7017', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('203', '2025-07-16 21:27:42', '2017-06-16 05:30:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙华区、盐田区、南山区、大鹏新区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月16日05时30分联合发布，有效期至2017年06月17日05时30分。', '6998', '黄色', '我市罗湖区、龙华区、盐田区、南山区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('204', '2025-07-16 21:27:42', '2017-06-15 11:15:00', null, '0', '全市取消地质灾害预警', '6993', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('205', '2025-07-16 21:27:42', '2017-06-14 11:15:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第5号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月14日11时15分联合发布，有效期至2017年06月15日11时15分。', '6990', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('206', '2025-07-16 21:27:42', '2019-05-20 22:50:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年5月20日22时50分联合发布，有效期至2019年5月21日22时50分', '8170', '黄色', '我市宝安区、龙华区、光明区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('207', '2025-07-16 21:27:42', '2017-06-17 17:25:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第10号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月17日17时25分联合发布，有效期至2017年06月18日17时25分。', '7016', '橙色', '我市龙岗区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('208', '2025-07-16 21:27:42', '2018-09-18 18:30:00', null, '0', '全市取消地质灾害预警', '7951', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('209', '2025-07-16 21:27:42', '2017-06-17 10:31:56', null, '1', '【深圳市地质灾害气象风险预警2017年第9号】根据目前降雨情况，结合我市地质环境条件，现对现对我市龙岗区、坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月17日10时25分联合发布，有效期至2017年06月18日10时25分。', '7014', '黄色', '现对我市龙岗区、坪山区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('210', '2025-07-16 21:27:42', '2017-06-17 10:25:00', null, '0', '全市取消地质灾害预警', '7013', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('211', '2025-07-16 21:27:42', '2017-09-04 06:10:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第28号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年09月04日06时10分联合发布，有效期至2017年09月05日06时10分。', '7284', '黄色', '我市龙岗区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('212', '2025-07-16 21:27:42', '2017-06-16 06:20:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月16日06时20分联合发布，有效期至2017年06月17日06时20分。', '6999', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('213', '2025-07-16 21:27:42', '2017-08-29 01:40:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第27号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年08月29日01时40分联合发布，有效期至2017年08月30日01时40分。', '7245', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('214', '2025-07-16 21:27:42', '2017-08-28 08:05:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、南山区、福田区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年08月28日08时10分联合发布，有效期至2017年08月29日08时10分。', '7242', '黄色', '我市宝安区、龙华区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('215', '2025-07-16 21:27:42', '2017-08-28 01:40:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年08月28日01时40分联合发布，有效期至2017年08月29日01时40分。', '7239', '橙色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('216', '2025-07-16 21:27:42', '2017-06-16 10:25:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第8号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月16日10时25分联合发布，有效期至2017年06月17日10时25分。', '7003', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('217', '2025-07-16 21:27:42', '2017-08-27 08:10:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第24号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年08月27日08时10分联合发布，有效期至2017年08月28日08时10分。', '7232', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('218', '2025-07-16 21:27:42', '2019-05-21 22:50:00', null, '0', '全市取消地质灾害预警', '8173', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('219', '2025-07-16 21:27:42', '2017-06-13 12:05:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，龙岗区、罗湖区、盐田区、大鹏新区、福田区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月13日12时05分联合发布，有效期至2017年06月14日12时05分。', '6980', '橙色', '我市南山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('220', '2025-07-16 21:27:42', '2017-06-13 11:10:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、福田区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月13日11时10分联合发布，有效期至2017年06月14日11时10分。', '6979', '橙色', '我市龙岗区、罗湖区、盐田区、福田区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('221', '2025-07-16 21:27:42', '2017-06-13 08:55:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月13日08时55分联合发布，有效期至2017年06月14日08时55分。', '6972', '橙色', '我市大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('222', '2025-07-16 21:27:42', '2017-06-13 07:50:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月13日07时50分联合发布，有效期至2017年06月14日07时50分。', '6970', '黄色', '我市南山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('223', '2025-07-16 21:27:42', '2017-06-13 03:50:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第1号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月13日03时50分联合发布，有效期至2017年06月14日03时50分。', '6969', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('224', '2025-07-16 21:27:42', '2017-08-30 01:40:00', null, '0', '全市取消地质灾害预警', '7256', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('225', '2025-07-16 21:27:42', '2017-06-13 12:05:00', null, '1', '  【深圳市地质灾害气象风险预警2017年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，龙岗区、罗湖区、盐田区、大鹏新区、福田区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2017年06月13日12时05分联合发布，有效期至2017年06月14日12时05分。', '6986', '橙色', '我市南山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('226', '2025-07-16 21:27:42', '2019-06-11 18:05:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第12号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年6月11日18时5分联合发布，有效期至2019年6月12日18时5分', '8283', '黄色', '我市罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('227', '2025-07-16 21:27:42', '2019-06-11 17:30:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第11号】根据目前降雨情况，结合我市地质环境条件，现对我市光明区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年6月11日17时30分联合发布，有效期至2019年6月12日17时30分', '8282', '黄色', '我市光明区、龙华区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('228', '2025-07-16 21:27:42', '2019-06-11 11:15:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年6月11日11时15分联合发布，有效期至2019年6月12日11时15分', '8275', '黄色', '我市龙岗区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('229', '2025-07-16 21:27:42', '2018-08-19 09:15:00', null, '0', '全市取消地质灾害预警', '7750', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('230', '2025-07-16 21:27:42', '2018-09-03 17:35:00', null, '0', '全市取消地质灾害预警', '7863', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('231', '2025-07-16 21:27:42', '2018-09-02 17:25:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第22号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月02日17时25分联合发布，有效期至2018年09月03日17时25分。', '7862', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('232', '2025-07-16 21:27:42', '2019-06-13 08:25:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年6月13日8时25分联合发布，有效期至2019年6月14日8时25分', '8309', '黄色', '我市光明区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('233', '2025-07-16 21:27:42', '2019-06-13 07:15:00', null, '1', '【深圳市地质灾害气象风险预警2019年第15号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年6月13日7时15分联合发布，有效期至2019年6月14日7时15分', '8306', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('234', '2025-07-16 21:27:42', '2019-06-13 05:05:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年6月13日5时5分联合发布，有效期至2019年6月14日5时5分', '8305', '黄色', '我市罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('235', '2025-07-16 21:27:42', '2019-08-01 09:25:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第24号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年8月1日9时25分联合发布，有效期至2019年8月2日9时25分', '8483', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('236', '2025-07-16 21:27:42', '2019-06-12 18:05:00', null, '0', '全市取消地质灾害预警', '8295', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('237', '2025-07-16 21:27:42', '2019-04-21 14:30:00', null, '0', '全市取消地质灾害预警', '8108', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('238', '2025-07-16 21:27:42', '2019-04-20 14:30:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年4月20日14时30分联合发布，有效期至2019年4月21日14时30分', '8104', '黄色', '我市龙岗区、罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('239', '2025-07-16 21:27:42', '2019-04-19 17:50:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第1号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、大鹏新区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年4月19日17时50分联合发布，有效期至2019年4月20日17时50分', '8098', '黄色', '我市宝安区、龙华区、大鹏新区、光明区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('240', '2025-07-16 21:27:42', '2019-08-03 09:30:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第26号】根据目前降雨情况，结合我市地质环境条件，现对罗湖区、福田区、深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年8月3日9时30分联合发布，有效期至2019年8月4日9时30分', '8493', '黄色', '罗湖区、福田区、深汕合作区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('241', '2025-07-16 21:27:42', '2019-08-02 09:30:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第25号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年8月2日9时30分联合发布，有效期至2019年8月3日9时30分', '8489', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('242', '2025-07-16 21:27:42', '2019-08-01 07:00:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第23号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年8月1日7时0分联合发布，有效期至2019年8月2日7时0分', '8482', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('243', '2025-07-16 21:27:42', '2019-06-14 16:25:00', null, '0', '全市取消地质灾害预警', '8322', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('244', '2025-07-16 21:27:42', '2019-06-13 16:25:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第17号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年6月13日16时25分联合发布，有效期至2019年6月14日16时25分', '8318', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('245', '2025-07-16 21:27:42', '2019-07-31 21:10:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第22号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年7月31日21时10分联合发布，有效期至2019年8月1日21时10分', '8480', '黄色', '我市盐田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('246', '2025-07-16 21:27:42', '2019-07-31 20:55:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年7月31日20时55分联合发布，有效期至2019年8月1日20时55分', '8479', '黄色', '我市罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('247', '2025-07-16 21:27:42', '2018-09-17 18:30:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第27号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月17日18时30分联合发布，有效期至2018年09月18日18时30分。', '7950', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('248', '2025-07-16 21:27:42', '2018-08-18 09:15:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第10号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月18日09时15分联合发布，有效期至2018年08月19日09时15分。', '7748', '黄色', '我市龙岗区、罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('249', '2025-07-16 21:27:42', '2018-09-16 18:30:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第26号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险红色预警，气象因素致上述地区发生地质灾害的风险很高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月16日18时30分联合发布，有效期至2018年09月17日18时30分。', '7938', '红色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('250', '2025-07-16 21:27:42', '2018-09-16 14:20:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第25号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月16日14时20分联合发布，有效期至2018年09月17日14时20分。', '7936', '橙色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('251', '2025-07-16 21:27:42', '2018-09-16 11:55:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第24号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月16日11时55分联合发布，有效期至2018年09月17日11时55分。', '7927', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('252', '2025-07-16 21:27:42', '2018-09-16 11:30:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第23号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月16日11时30分联合发布，有效期至2018年09月17日11时30分。', '7925', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('253', '2025-07-16 21:27:42', '2016-10-23 13:40:00', null, '0', '全市取消地质灾害预警', '6608', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('254', '2025-07-16 21:27:42', '2016-10-22 13:40:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第41号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年10月22日13时40分联合发布，有效期至2016年10月23日13时40分。', '6607', '黄色', '我市龙岗区、罗湖区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('255', '2025-07-16 21:27:42', '2016-10-22 13:20:00', null, '0', '全市取消地质灾害预警', '6606', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('256', '2025-07-16 21:27:42', '2018-09-01 17:25:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月01日17时25分联合发布，有效期至2018年09月02日17时25分。', '7856', '橙色', '我市大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('257', '2025-07-16 21:27:42', '2016-10-21 13:20:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第39号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年10月21日13时20分联合发布，有效期至2016年10月22日13时20分。', '6602', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('258', '2025-07-16 21:27:42', '2016-10-20 13:20:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第38号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年10月20日13时20分联合发布，有效期至2016年10月21日13时20分。', '6590', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('259', '2025-07-16 21:27:42', '2016-10-19 13:20:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第37号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年10月19日13时20分联合发布，有效期至2016年10月20日13时20分。', '6505', '橙色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('260', '2025-07-16 21:27:42', '2019-07-11 13:15:00', null, '0', '全市取消地质灾害预警', '8396', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('261', '2025-07-16 21:27:42', '2018-08-23 19:15:00', null, '0', '全市取消地质灾害预警', '7784', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('262', '2025-07-16 21:27:42', '2019-07-10 13:15:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年7月10日13时15分联合发布，有效期至2019年7月11日13时15分', '8391', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('263', '2025-07-16 21:27:42', '2019-07-10 10:50:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第19号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年7月10日10时50分联合发布，有效期至2019年7月11日10时50分', '8388', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('264', '2025-07-16 21:27:42', '2019-07-10 09:15:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年7月10日9时15分联合发布，有效期至2019年7月11日9时15分', '8386', '黄色', '我市龙岗区、坪山区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('265', '2025-07-16 21:27:42', '2019-05-24 15:35:00', null, '0', '全市取消地质灾害预警', '8186', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('266', '2025-07-16 21:27:42', '2019-05-23 15:35:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年5月23日15时35分联合发布，有效期至2019年5月24日15时35分', '8179', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('267', '2025-07-16 21:27:42', '2018-08-30 16:50:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第18号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月30日16时50分联合发布，有效期至2018年08月31日16时50分。', '7830', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('268', '2025-07-16 21:27:42', '2018-08-22 19:15:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第11号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月22日19时15分联合发布，有效期至2018年08月23日19时15分。', '7774', '黄色', '我市盐田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('269', '2025-07-16 21:27:42', '2019-05-28 11:05:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、盐田区、大鹏新区、福田区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年5月28日11时5分联合发布，有效期至2019年5月29日11时5分', '8214', '黄色', '我市宝安区、盐田区、大鹏新区、福田区、坪山区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('270', '2025-07-16 21:27:42', '2018-08-29 00:30:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月29日00时30分联合发布，有效期至2018年08月30日00时30分。', '7812', '黄色', '我市宝安区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('271', '2025-07-16 21:27:42', '2018-08-28 18:00:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第13号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月28日18时00分联合发布，有效期至2018年08月29日18时00分。', '7807', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('272', '2025-07-16 21:27:42', '2019-08-03 12:40:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第27号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年8月3日12时40分联合发布，有效期至2019年8月4日12时40分', '8497', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('273', '2025-07-16 21:27:42', '2019-05-28 06:35:00', null, '0', '全市取消地质灾害预警', '8208', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('274', '2025-07-16 21:27:42', '2018-08-28 16:15:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第12号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月28日16时15分联合发布，有效期至2018年08月29日16时15分。', '7806', '黄色', '我市盐田区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('275', '2025-07-16 21:27:42', '2019-08-04 12:40:00', null, '0', '全市取消地质灾害预警', '8498', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('276', '2025-07-16 21:27:42', '2019-05-27 06:35:00', null, '1', '  【深圳市地质灾害气象风险预警2019年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2019年5月27日6时35分联合发布，有效期至2019年5月28日6时35分', '8203', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('277', '2025-07-16 21:27:42', '2018-09-01 17:05:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第20号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月01日17时05分联合发布，有效期至2018年09月02日17时05分。', '7854', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('278', '2025-07-16 21:27:42', '2019-05-30 11:20:00', null, '0', '全市取消地质灾害预警', '8222', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('279', '2025-07-16 21:27:42', '2018-09-01 16:50:00', null, '0', '全市取消地质灾害预警', '7853', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('280', '2025-07-16 21:27:42', '2018-08-31 16:50:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第19号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月31日16时50分联合发布，有效期至2018年09月01日16时50分。', '7844', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('281', '2025-07-16 21:27:42', '2018-08-29 16:50:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第17号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月29日16时50分联合发布，有效期至2018年08月30日16时50分。', '7822', '橙色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('282', '2025-07-16 21:27:42', '2019-05-29 11:05:00', null, '0', '全市取消地质灾害预警', '8220', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('283', '2025-07-16 21:27:42', '2018-08-29 08:15:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第16号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月29日08时15分联合发布，有效期至2018年08月30日08时15分。', '7817', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('284', '2025-07-16 21:27:42', '2018-08-29 06:20:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第15号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年08月29日06时20分联合发布，有效期至2018年08月30日06时20分。', '7816', '黄色', '我市罗湖区、龙华区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('285', '2025-07-16 21:27:42', '2018-09-01 17:25:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月01日17时25分联合发布，有效期至2018年09月02日17时25分。', '7859', '橙色', '我市大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('286', '2025-07-16 21:27:42', '2018-09-02 17:25:00', null, '1', '  【深圳市地质灾害气象风险预警2018年第22号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2018年09月02日17时25分联合发布，有效期至2018年09月03日17时25分。', '7860', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('287', '2025-07-16 21:27:42', '2016-05-20 20:10:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日20时10分联合发布，有效期至5月21日20时10分。', '4997', '黄色', '我市宝安区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('288', '2025-07-16 21:27:42', '2016-05-03 16:30:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第5号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局5月3日16时30分联合发布，有效期至2016年5月4日16时30分。', '4883', '黄色', '我市龙岗区、罗湖区、盐田区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('289', '2025-07-16 21:27:42', '2015-10-05 11:00:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、龙华新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局10月5日11时0分联合发布，有效期至2015年10月6日11时0分。', '4599', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、龙华新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('290', '2025-07-16 21:27:42', '2016-10-18 17:35:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第35号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年10月18日17时35分联合发布，有效期至2016年10月19日17时35分。', '6496', '黄色', '我市龙岗', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('291', '2025-07-16 21:27:42', '2015-10-08 11:00:00', null, '0', '全市取消地质灾害预警', '4598', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('292', '2025-07-16 21:27:42', '2016-05-21 05:10:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、南山区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年5月21日5时10分联合发布，有效期至5月22日5时10分。', '5011', '黄色', '我市龙岗区、罗湖区、南山区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('293', '2025-07-16 21:27:42', '2016-05-21 04:50:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局5月21日4时50分联合发布，有效期至2016年5月22日4时50分。', '5008', '橙色', '我市福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('294', '2025-07-16 21:27:42', '2016-05-21 03:50:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年5月21日3时50分联合发布，有效期至5月22日3时50分。', '5005', '黄色', '我市南山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('295', '2025-07-16 21:27:42', '2016-05-21 02:40:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年5月21日2时40分联合发布，有效期至5月22日2时40分。', '5003', '橙色', '我市宝安区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('296', '2025-07-16 21:27:42', '2016-05-20 22:20:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日22时20分联合发布，有效期至5月21日22时20分。', '4999', '黄色', '我市罗湖区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('297', '2025-07-16 21:27:42', '2016-10-18 15:50:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第33号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年10月18日15时50分联合发布，有效期至2016年10月19日15时50分。', '6493', '黄色', '我市罗湖区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('298', '2025-07-16 21:27:42', '2016-05-10 10:20:00', null, '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、南山区、福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局5月10日10时20分联合发布，有效期至2016年5月11日10时20分。', '4900', '黄色', '我市宝安区、龙岗区、龙华新区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('299', '2025-07-16 21:27:42', '2016-05-10 07:15:00', null, '1', '  【深圳市地质灾害气象风险黄色预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局5月10日7时15分联合发布，有效期至2016年5月11日7时15分。', '4897', '黄色', '我市宝安区、南山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('300', '2025-07-16 21:27:42', '2016-05-04 16:30:00', null, '0', '全市取消地质灾害预警', '4888', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('301', '2025-07-16 21:27:42', '2016-08-03 11:30:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安、龙岗、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年08月03日11时30分联合发布，有效期至2016年08月04日11时30分。', '6137', '黄色', '我市宝安、龙岗、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('302', '2025-07-16 21:27:42', '2016-05-21 07:15:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、龙华新区、盐田区、光明新区、坪山新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年5月21日7时15分联合发布，有效期至5月22日7时15分。', '5014', '黄色', '我市龙岗区、龙华新区、盐田区、光明新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('303', '2025-07-16 21:27:42', '2016-05-21 05:35:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、罗湖区、南山区、大鹏新区、福田区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年5月21日5时35分联合发布，有效期至5月22日5时35分。', '5012', '橙色', '我市宝安区、罗湖区、南山区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('304', '2025-07-16 21:27:42', '2016-06-06 09:10:00', null, '1', '【深圳市地质灾害气象风险黄色预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年6月6日9时10分联合发布，有效期至6月7日9时10分。', '5136', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('305', '2025-07-16 21:27:42', '2016-05-29 16:00:00', null, '0', '全市取消地质灾害预警', '5123', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('306', '2025-07-16 21:27:42', '2016-05-28 16:00:00', null, '1', '【深圳市地质灾害气象风险黄色预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年5月28日16时0分联合发布，有效期至5月29日16时0分。', '5120', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('307', '2025-07-16 21:27:42', '2016-05-28 13:45:00', null, '1', '【深圳市地质灾害气象风险黄色预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年5月28日14时25分联合发布，有效期至5月28日14时25分。', '5117', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('308', '2025-07-16 21:27:42', '2016-05-22 05:35:00', null, '1', '【深圳市地质灾害气象风险黄色预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、罗湖区、南山区、大鹏新区、福田区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年5月22日5时35分联合发布，有效期至5月23日5时35分。', '5018', '黄色', '我市宝安区、罗湖区、南山区、大鹏新区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('309', '2025-07-16 21:27:42', '2016-05-11 10:20:00', null, '0', '全市取消地质灾害预警', '4903', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('310', '2025-07-16 21:27:42', '2016-07-10 00:30:00', null, '1', '【深圳市地质灾害气象风险黄色预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年7月10日0时30分联合发布，有效期至7月11日0时30分。', '5970', '黄色', '我市宝安区、南山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('311', '2025-07-16 21:27:42', '2016-05-24 05:35:00', null, '0', '全市取消地质灾害预警', '5022', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('312', '2025-07-16 21:27:42', '2016-08-10 06:40:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第28号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年08月10日06时40分联合发布，有效期至2016年08月11日06时40分。', '6162', '黄色', '我市福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('313', '2025-07-16 21:27:42', '2016-08-05 08:55:00', null, '0', '全市取消地质灾害预警', '6145', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('314', '2025-07-16 21:27:42', '2016-08-04 08:55:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第27号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年08月04日08时55分联合发布，有效期至2016年08月05日08时55分。', '6142', '黄色', '我市罗湖区、龙岗区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('315', '2025-07-16 21:27:42', '2016-08-03 08:25:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙华新区、南山区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年08月03日08时25分联合发布，有效期至2016年08月04日08时25分。', '6134', '黄色', '我市罗湖区、龙华新区、南山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('316', '2025-07-16 21:27:42', '2016-08-03 08:05:00', null, '0', '全市取消地质灾害预警', '6133', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('317', '2025-07-16 21:27:42', '2016-07-11 00:30:00', null, '0', '全市取消地质灾害预警', '5975', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('318', '2025-07-16 21:27:42', '2016-06-10 13:30:00', null, '0', '全市取消地质灾害预警', '5158', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('319', '2025-07-16 21:27:42', '2016-06-09 13:05:00', null, '1', '【深圳市地质灾害气象风险黄色预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年6月9日13时30分联合发布，有效期至6月10日13时30分。', '5152', '黄色', '我市宝安区、南山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('320', '2025-07-16 21:27:42', '2016-06-06 11:50:00', null, '1', '【深圳市地质灾害气象风险黄色预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作，市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年6月6日11时50分联合发布，有效期至6月7日11时50分。', '5137', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('321', '2025-07-16 21:27:42', '2016-10-18 16:35:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第34号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华新区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年10月18日16时35分联合发布，有效期至2016年10月19日16时35分。', '6495', '黄色', '我市龙华新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('322', '2025-07-16 21:27:42', '2016-08-28 23:00:00', null, '0', '全市取消地质灾害预警', '6218', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('323', '2025-07-16 21:27:42', '2016-08-27 23:00:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第32号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年08月27日23时00分联合发布，有效期至2016年08月28日23时00分。', '6214', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('324', '2025-07-16 21:27:42', '2016-08-10 10:05:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第31号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年08月10日10时05分联合发布，有效期至2016年08月11日10时05分。', '6166', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('325', '2025-07-16 21:27:42', '2016-08-10 08:15:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年08月10日08时15分联合发布，有效期至2016年08月11日08时15分。', '6165', '黄色', '我市盐田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('326', '2025-07-16 21:27:42', '2016-08-10 07:05:00', null, '1', '  【深圳市地质灾害气象风险预警2016年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗、罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局2016年08月10日07时05分联合发布，有效期至2016年08月11日07时05分。', '6163', '黄色', '我市龙岗、罗湖区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('327', '2025-07-16 21:27:42', '2016-08-11 10:05:00', null, '0', '全市取消地质灾害预警', '6172', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('328', '2025-07-16 21:27:42', '2016-01-28 22:40:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局1月28日22时40分联合发布，有效期至2016年1月29日22时40分。', '4679', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('329', '2025-07-16 21:27:42', '2015-10-06 11:00:00', null, '1', '【深圳市地质灾害气象风险预警（2015年21号）】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局10月6日11时0分联合发布，有效期至2015年10月7日11时0分。', '4596', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('330', '2025-07-16 21:27:42', '2015-10-07 11:00:00', null, '1', '【深圳市地质灾害气象风险预警（2015年22号）】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局10月7日11时0分联合发布，有效期至2015年10月8日11时0分。', '4595', '黄色', '我市龙岗区、罗湖区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('331', '2025-07-16 21:27:42', '2015-10-04 09:00:00', null, '1', '【深圳市地质灾害气象风险预警（2015年18号）】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、福田区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局10月4日9时0分联合发布，有效期至2015年10月5日9时0分。', '4594', '黄色', '我市龙岗区、大鹏新区、福田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('332', '2025-07-16 21:27:42', '2015-10-04 11:15:00', null, '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、南山区发布地质灾害气象风险三-级(黄色)预警，龙岗区、坪山新区、大鹏新区、福田区地质灾害气象风险三-级(黄色)预警持续生效中。气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局10月4日11时15分联合发布，有效期至2015年10月5日11时15分。', '4593', '黄色', '我市罗湖区、南山区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('333', '2025-07-16 21:27:42', '2015-10-05 11:05:00', null, '1', '【深圳市地质灾害气象风险预警2015年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、南山区、大鹏新区、福田区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局10月5日11时5分联合发布，有效期至2015年10月6日11时5分。', '4592', '黄色', '我市龙岗区、罗湖区、南山区、大鹏新区、福田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('334', '2025-07-16 21:27:42', '2016-01-29 07:20:00', null, '1', '【深圳市地质灾害气象风险预警2016年第4号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局1月29日7时20分联合发布，有效期至2016年1月30日7时20分。', '4703', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('335', '2025-07-16 21:27:42', '2015-10-05 11:10:00', null, '1', '【深圳市地质灾害气象风险预警2015年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、龙华新区、盐田区、大鹏新区、福田区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局10月5日11时10分联合发布，有效期至2015年10月6日11时10分。', '4597', '黄色', '我市龙岗区、罗湖区、龙华新区、盐田区、大鹏新区、福田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('336', '2025-07-16 21:27:42', '2023-09-11 23:11:00', null, '0', '全市取消地质灾害预警', '29338', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('337', '2025-07-16 21:27:42', '2023-09-10 23:15:08', '2023-09-11 23:11:00', '1', '【深圳市地质灾害气象风险预警2023年第37号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年09月10日23时11分联合发布，有效期至2023年09月11日23时11分。', '29336', '黄色', '我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区', '发布', '市规划和自然资源局|市气象局', '23.93');
INSERT INTO `meteorologicaldisaster` VALUES ('338', '2025-07-16 21:27:42', '2023-09-10 23:13:00', null, '0', '全市取消地质灾害预警', '29335', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('339', '2025-07-16 21:27:42', '2023-09-09 23:14:50', '2023-09-10 23:13:00', '1', '【深圳市地质灾害气象风险预警2023年第36号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年09月09日23时13分联合发布，有效期至2023年09月10日23时13分。', '29328', '黄色', '我市全市陆域、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('340', '2025-07-16 21:27:42', '2023-09-09 23:13:00', null, '0', '全市取消地质灾害预警', '29327', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('341', '2025-07-16 21:27:42', '2023-09-08 23:14:44', '2023-09-09 23:13:00', '1', '【深圳市地质灾害气象风险预警2023年第35号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别合作区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年09月08日23时13分联合发布，有效期至2023年09月09日23时13分。', '29323', '橙色', '我市全市陆域、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('342', '2025-07-16 21:27:42', '2023-09-08 23:13:00', null, '0', '全市取消地质灾害预警', '29322', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('343', '2025-07-16 21:27:42', '2023-09-07 23:15:29', '2023-09-08 23:13:00', '1', '【深圳市地质灾害气象风险预警2023年第34号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年09月07日23时13分联合发布，有效期至2023年09月08日23时13分。', '29321', '橙色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('344', '2025-07-16 21:27:42', '2023-09-07 23:15:29', '2023-09-08 23:13:00', '1', '【深圳市地质灾害气象风险预警2023年第34号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年09月07日23时13分联合发布，有效期至2023年09月08日23时13分。', '29314', '橙色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('345', '2025-07-16 21:27:42', '2023-09-07 21:10:56', '2023-09-08 21:08:00', '1', '【深圳市地质灾害气象风险预警2023年第33号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年09月07日21时08分联合发布，有效期至2023年09月08日21时08分。', '29306', '黄色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('346', '2025-07-16 21:27:42', '2023-09-07 20:34:32', '2023-09-08 20:32:00', '1', '【深圳市地质灾害气象风险预警2023年第32号】根据目前降雨情况，结合我市地质环境条件，现对我市光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市罗湖区、盐田区、龙岗区、光明区、深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年09月07日20时32分联合发布，有效期至2023年09月08日20时32分。', '29303', '黄色', '我市光明区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('347', '2025-07-16 21:27:42', '2023-09-07 19:05:23', '2023-09-08 19:02:00', '1', '【深圳市地质灾害气象风险预警2023年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、盐田区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市罗湖区、盐田区、龙岗区、深汕特别合作区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年09月07日19时02分联合发布，有效期至2023年09月08日19时02分。', '29294', '黄色', '我市罗湖区、盐田区、龙岗区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('348', '2025-07-16 21:27:42', '2023-09-07 03:16:09', '2023-09-08 03:11:00', '1', '【深圳市地质灾害气象风险预警2023年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年09月07日03时11分联合发布，有效期至2023年09月08日03时11分。', '29279', '黄色', '我市深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.91');
INSERT INTO `meteorologicaldisaster` VALUES ('349', '2025-07-16 21:27:42', '2023-09-04 00:40:00', null, '0', '全市取消地质灾害预警', '29085', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('350', '2025-07-16 21:27:42', '2023-09-03 00:28:05', '2023-09-04 00:40:00', '1', '【深圳市地质灾害气象风险预警2023年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区、深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市全市陆域（含深汕特别合作区）地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年09月03日00时40分联合发布，有效期至2023年09月04日00时40分。', '29082', '黄色', '我市大鹏新区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '24.2');
INSERT INTO `meteorologicaldisaster` VALUES ('351', '2025-07-16 21:27:42', '2023-09-03 00:28:05', '2023-09-04 00:40:00', '1', '【深圳市地质灾害气象风险预警2023年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区、深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市全市陆域（含深汕特别合作区）地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年09月03日00时40分联合发布，有效期至2023年09月04日00时40分。', '29081', '黄色', '我市大鹏新区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '24.2');
INSERT INTO `meteorologicaldisaster` VALUES ('352', '2025-07-16 21:27:42', '2023-09-02 14:25:31', '2023-09-03 14:30:00', '1', '【深圳市地质灾害气象风险预警2023年第28号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、龙华区、坪山区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、龙华区、坪山区、光明区地质灾害气象风险黄色预警，大鹏新区、深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2023年09月02日14时30分联合发布，有效期至2023年09月03日14时30分。', '29080', '橙色', '我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、龙华区、坪山区、光明区', '发布', '市规划和自然资源局|市气象局', '24.07');
INSERT INTO `meteorologicaldisaster` VALUES ('353', '2025-07-16 21:27:42', '2023-09-02 14:25:31', '2023-09-03 14:30:00', '1', '【深圳市地质灾害气象风险预警2023年第28号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、龙华区、坪山区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、龙华区、坪山区、光明区地质灾害气象风险黄色预警，大鹏新区、深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2023年09月02日14时30分联合发布，有效期至2023年09月03日14时30分。', '29079', '橙色', '我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、龙华区、坪山区、光明区', '发布', '市规划和自然资源局|市气象局', '24.07');
INSERT INTO `meteorologicaldisaster` VALUES ('354', '2025-07-16 21:27:42', '2023-09-02 00:42:44', '2023-09-03 00:40:00', '1', '【深圳市地质灾害气象风险预警2023年第27号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区、深汕特别合作区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。目前我市罗湖区、福田区、南山区、宝安区、光明区、龙华区、龙岗区、坪山区、盐田区地质灾害气象风险黄色预警，大鹏新区、深汕特别合作区地质灾害气象风险橙色预警生效中。市规划和自然资源局与市气象局2023年09月02日00时40分联合发布，有效期至2023年09月03日00时40分。', '29063', '橙色', '我市大鹏新区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('355', '2025-07-16 21:27:42', '2023-09-01 14:24:53', '2023-09-02 14:30:00', '1', '【深圳市地质灾害气象风险预警2023年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（含深汕特别区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年09月01日14时30分联合发布，有效期至2023年09月02日14时30分。', '29053', '黄色', '我市全市陆域（含深汕特别区）', '发布', '市规划和自然资源局|市气象局', '24.09');
INSERT INTO `meteorologicaldisaster` VALUES ('356', '2025-07-16 21:27:42', '2023-08-30 17:08:00', null, '0', '全市取消地质灾害预警', '29033', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('357', '2025-07-16 21:27:42', '2023-08-29 17:08:55', '2023-08-30 17:08:00', '1', '【深圳市地质灾害气象风险预警2023年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年08月29日17时08分联合发布，有效期至2023年08月30日17时08分。目前我市罗湖区、南山区、盐田区、宝安区、龙华区、光明区、坪山区地质灾害气象风险黄色预警生效中。', '29032', '黄色', '我市盐田区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('358', '2025-07-16 21:27:42', '2023-08-29 17:08:55', '2023-08-30 17:08:00', '1', '【深圳市地质灾害气象风险预警2023年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年08月29日17时08分联合发布，有效期至2023年08月30日17时08分。目前我市罗湖区、南山区、盐田区、宝安区、龙华区、光明区、坪山区地质灾害气象风险黄色预警生效中。', '29028', '黄色', '我市盐田区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('359', '2025-07-16 21:27:42', '2023-08-29 16:26:00', '2023-08-30 16:49:15', '1', '【深圳市地质灾害气象风险预警2023年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局 2023年08月29日16时49分联合发布有效期至 2023年08月30日16时49分。目前我市罗湖区、南山区、盐田区、宝安区、龙华区、光明区、坪山区地质灾害气象风险黄色预警生效中。', '29027', '黄色', '我市盐田区、坪山区', '发布', '市规划和自然资源局|市气象局', '24.39');
INSERT INTO `meteorologicaldisaster` VALUES ('360', '2025-07-16 21:27:42', '2023-08-29 15:46:00', '2023-08-30 16:03:41', '1', '【深圳市地质灾害气象风险预警2023年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局 2023年08月29日16时03分联合发布有效期至 2023年08月30日16时03分', '29022', '黄色', '我市光明区', '发布', '市规划和自然资源局|市气象局', '24.29');
INSERT INTO `meteorologicaldisaster` VALUES ('361', '2025-07-16 21:27:42', '2023-08-29 15:19:34', '2023-08-30 15:15:00', '1', '【深圳市地质灾害气象风险预警2023年第24号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、南山区、宝安区、龙华区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年08月29日15时15分联合发布，有效期至2023年08月30日15时15分。', '29021', '黄色', '我市罗湖区、南山区、宝安区、龙华区、光明区', '发布', '市规划和自然资源局|市气象局', '23.92');
INSERT INTO `meteorologicaldisaster` VALUES ('362', '2025-07-16 21:27:42', '2023-08-29 14:36:00', '2023-08-30 14:57:28', '1', '【深圳市地质灾害气象风险预警2023年第24号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局 2023年08月29日14时57分联合发布有效期至 2023年08月30日14时57分。', '29020', '黄色', '我市南山区、宝安区、龙华区', '发布', '市规划和自然资源局|市气象局', '24.36');
INSERT INTO `meteorologicaldisaster` VALUES ('363', '2025-07-16 21:27:42', '2023-08-20 13:14:00', null, '0', '全市取消地质灾害预警', '28975', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('364', '2025-07-16 21:27:42', '2023-08-19 13:15:35', '2023-08-20 13:14:00', '1', '【深圳市地质灾害气象风险预警2023年第23号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、罗湖区、南山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年08月19日13时14分联合发布，有效期至2023年08月20日13时14分。', '28972', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('365', '2025-07-16 21:27:42', '2023-08-19 13:15:35', '2023-08-20 13:14:00', '1', '【深圳市地质灾害气象风险预警2023年第23号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、罗湖区、南山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年08月19日13时14分联合发布，有效期至2023年08月20日13时14分。', '28965', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('366', '2025-07-16 21:27:42', '2023-08-19 12:31:05', '2023-08-20 12:30:00', '1', '【深圳市地质灾害气象风险预警2023年第22号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年08月19日12时30分联合发布，有效期至2023年08月20日12时30分。', '28961', '黄色', '我市福田区、罗湖区、南山区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('367', '2025-07-16 21:27:42', '2023-08-19 10:37:00', null, '0', '全市取消地质灾害预警', '28953', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('368', '2025-07-16 21:27:42', '2023-08-18 10:40:33', '2023-08-19 10:37:00', '1', '【深圳市地质灾害气象风险预警2023年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、宝安区、龙华区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年08月18日10时37分联合发布，有效期至2023年08月19日10时37分。', '28943', '黄色', '我市福田区、罗湖区、宝安区、龙华区、光明区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('369', '2025-07-16 21:27:42', '2023-08-11 10:56:00', null, '0', '全市取消地质灾害预警', '28897', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('370', '2025-07-16 21:27:42', '2023-08-10 10:59:21', '2023-08-11 10:56:00', '1', '【深圳市地质灾害气象风险预警2023年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、罗湖区以及光明区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年08月10日10时56分联合发布，有效期至2023年08月11日10时56分。', '28896', '黄色', '我市光明区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('371', '2025-07-16 21:27:42', '2023-08-10 10:59:21', '2023-08-11 10:56:00', '1', '【深圳市地质灾害气象风险预警2023年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市福田区、罗湖区以及光明区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年08月10日10时56分联合发布，有效期至2023年08月11日10时56分。', '28882', '黄色', '我市光明区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('372', '2025-07-16 21:27:42', '2023-08-10 10:23:39', '2023-08-11 10:19:00', '1', '【深圳市地质灾害气象风险预警2023年第19号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年08月10日10时19分联合发布，有效期至2023年08月11日10时19分。', '28878', '黄色', '我市福田区、罗湖区', '发布', '市规划和自然资源局|市气象局', '23.92');
INSERT INTO `meteorologicaldisaster` VALUES ('373', '2025-07-16 21:27:42', '2023-07-30 09:30:00', null, '0', '全市取消地质灾害预警', '28848', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('374', '2025-07-16 21:27:42', '2023-07-29 09:58:05', '2023-07-30 09:30:00', '1', '【深圳市地质灾害气象风险预警2023年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市宝安区、光明区、罗湖区、南山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年07月29日09时30分联合发布，有效期至2023年07月30日09时30分。', '28847', '黄色', '我市罗湖区、南山区', '发布', '市规划和自然资源局|市气象局', '23.53');
INSERT INTO `meteorologicaldisaster` VALUES ('375', '2025-07-16 21:27:42', '2023-07-29 09:58:05', '2023-07-30 09:30:00', '1', '【深圳市地质灾害气象风险预警2023年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市宝安区、光明区、罗湖区、南山区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年07月29日09时30分联合发布，有效期至2023年07月30日09时30分。', '28834', '黄色', '我市罗湖区、南山区', '发布', '市规划和自然资源局|市气象局', '23.53');
INSERT INTO `meteorologicaldisaster` VALUES ('376', '2025-07-16 21:27:42', '2023-07-29 09:06:18', '2023-07-30 08:30:00', '1', '【深圳市地质灾害气象风险预警2023年第17号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年07月29日08时30分联合发布，有效期至2023年07月30日08时30分。', '28831', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '23.4');
INSERT INTO `meteorologicaldisaster` VALUES ('377', '2025-07-16 21:27:42', '2023-07-20 06:55:00', null, '0', '全市取消地质灾害预警', '28799', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('378', '2025-07-16 21:27:42', '2023-07-19 06:57:06', '2023-07-20 06:55:00', '1', '【深圳市地质灾害气象风险预警2023年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年07月19日06时55分联合发布，有效期至2023年07月20日06时55分。', '28798', '黄色', '我市深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('379', '2025-07-16 21:27:42', '2023-07-18 18:06:00', null, '0', '全市取消地质灾害预警', '28797', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('380', '2025-07-16 21:27:42', '2023-07-17 18:08:44', '2023-07-18 18:06:00', '1', '【深圳市地质灾害气象风险预警2023年第15号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年07月17日18时06分联合发布，有效期至2023年07月18日18时06分。', '28791', '黄色', '我市深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('381', '2025-07-16 21:27:42', '2023-06-19 14:05:00', null, '0', '全市取消地质灾害预警', '28692', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('382', '2025-07-16 21:27:42', '2023-06-18 14:07:15', '2023-06-19 14:05:00', '1', '【深圳市地质灾害气象风险预警2023年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年06月18日14时05分联合发布，有效期至2023年06月19日14时05分。目前我市福田区、龙华区、坪山区地质灾害气象风险黄色预警生效中。', '28689', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('383', '2025-07-16 21:27:42', '2023-06-18 14:07:15', '2023-06-19 14:05:00', '1', '【深圳市地质灾害气象风险预警2023年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年06月18日14时05分联合发布，有效期至2023年06月19日14时05分。目前我市福田区、龙华区、坪山区地质灾害气象风险黄色预警生效中。', '28688', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('384', '2025-07-16 21:27:42', '2023-06-18 14:07:15', '2023-06-19 14:05:00', '1', '【深圳市地质灾害气象风险预警2023年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年06月18日14时05分联合发布，有效期至2023年06月19日14时05分。目前我市福田区、龙华区、坪山区地质灾害气象风险黄色预警生效中。', '28686', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('385', '2025-07-16 21:27:42', '2023-06-17 17:09:03', '2023-06-18 17:04:00', '1', '【深圳市地质灾害气象风险预警2023年第13号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年06月17日17时04分联合发布，有效期至2023年06月18日17时04分。目前我市南山区、宝安区、大鹏新区、福田区、龙华区、坪山区地质灾害气象风险黄色预警生效中。', '28675', '黄色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '23.92');
INSERT INTO `meteorologicaldisaster` VALUES ('386', '2025-07-16 21:27:42', '2023-06-17 17:09:03', '2023-06-18 17:04:00', '1', '【深圳市地质灾害气象风险预警2023年第13号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年06月17日17时04分联合发布，有效期至2023年06月18日17时04分。目前我市南山区、宝安区、大鹏新区、福田区、龙华区、坪山区地质灾害气象风险黄色预警生效中。', '28674', '黄色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '23.92');
INSERT INTO `meteorologicaldisaster` VALUES ('387', '2025-07-16 21:27:42', '2023-06-17 17:10:00', '2023-06-18 17:10:00', '1', '应急、气象、自然资源等部门提醒：我市连续多日出现暴雨，地质灾害风险较高，请市民远离边坡、挡土墙等危险区域，确保自身安全。', '28673', '未知', '未知', '发布', '未知', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('388', '2025-07-16 21:27:42', '2023-06-17 14:18:59', '2023-06-18 14:15:00', '1', '【深圳市地质灾害气象风险预警2023年第12号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、宝安区、大鹏新区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年06月17日14时15分联合发布，有效期至2023年06月18日14时15分。', '28668', '黄色', '我市福田区、龙华区', '发布', '市规划和自然资源局|市气象局', '23.93');
INSERT INTO `meteorologicaldisaster` VALUES ('389', '2025-07-16 21:27:42', '2023-06-17 13:26:10', '2023-06-18 13:21:00', '1', '【深圳市地质灾害气象风险预警2023年第11号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年06月17日13时21分联合发布，有效期至2023年06月18日13时21分。', '28665', '黄色', '我市南山区、宝安区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.91');
INSERT INTO `meteorologicaldisaster` VALUES ('390', '2025-07-16 21:27:42', '2023-06-17 07:13:00', null, '0', '全市取消地质灾害预警', '28660', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('391', '2025-07-16 21:27:42', '2023-06-16 07:14:19', '2023-06-17 07:13:00', '1', '【深圳市地质灾害气象风险预警2023年第10号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年06月16日07时13分联合发布，有效期至2023年06月17日07时13分。', '28559', '黄色', '我市宝安区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('392', '2025-07-16 21:27:42', '2023-06-16 00:28:00', null, '0', '全市取消地质灾害预警', '28351', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('393', '2025-07-16 21:27:42', '2023-06-15 00:29:10', '2023-06-16 00:28:00', '1', '【深圳市地质灾害气象风险预警2023年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、宝安区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年06月15日00时28分联合发布，有效期至2023年06月16日00时28分。', '28303', '黄色', '我市福田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('394', '2025-07-16 21:27:42', '2023-06-15 00:29:10', '2023-06-16 00:28:00', '1', '【深圳市地质灾害气象风险预警2023年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。目前我市南山区、宝安区地质灾害气象风险黄色预警生效中。市规划和自然资源局与市气象局2023年06月15日00时28分联合发布，有效期至2023年06月16日00时28分。', '27621', '黄色', '我市福田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('395', '2025-07-16 21:27:42', '2023-06-14 22:59:29', '2023-06-15 22:58:00', '1', '【深圳市地质灾害气象风险预警2023年第8号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年06月14日22时58分联合发布，有效期至2023年06月15日22时58分。', '27574', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('396', '2025-07-16 21:27:42', '2023-05-24 05:20:00', null, '0', '全市取消地质灾害预警', '27412', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('397', '2025-07-16 21:27:42', '2023-05-23 05:12:09', '2023-05-24 05:20:00', '1', '【深圳市地质灾害气象风险预警2023年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年05月23日05时20分联合发布，有效期至2023年05月24日05时20分。', '27411', '黄色', '我市福田区、罗湖区', '发布', '市规划和自然资源局|市气象局', '24.13');
INSERT INTO `meteorologicaldisaster` VALUES ('398', '2025-07-16 21:27:42', '2023-05-23 05:12:09', '2023-05-24 05:20:00', '1', '【深圳市地质灾害气象风险预警2023年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年05月23日05时20分联合发布，有效期至2023年05月24日05时20分。', '27410', '黄色', '我市福田区、罗湖区', '发布', '市规划和自然资源局|市气象局', '24.13');
INSERT INTO `meteorologicaldisaster` VALUES ('399', '2025-07-16 21:27:42', '2023-05-23 05:12:09', '2023-05-24 05:20:00', '1', '【深圳市地质灾害气象风险预警2023年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年05月23日05时20分联合发布，有效期至2023年05月24日05时20分。', '27406', '黄色', '我市福田区、罗湖区', '发布', '市规划和自然资源局|市气象局', '24.13');
INSERT INTO `meteorologicaldisaster` VALUES ('400', '2025-07-16 21:27:42', '2023-05-23 04:42:22', '2023-05-24 04:50:00', '1', '【深圳市地质灾害气象风险预警2023年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、龙岗区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年05月23日04时50分联合发布，有效期至2023年05月24日04时50分。', '27403', '黄色', '我市南山区、龙岗区、龙华区', '发布', '市规划和自然资源局|市气象局', '24.13');
INSERT INTO `meteorologicaldisaster` VALUES ('401', '2025-07-16 21:27:42', '2023-05-23 04:17:27', '2023-05-24 04:16:00', '1', '【深圳市地质灾害气象风险预警2023年第5号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年05月23日04时16分联合发布，有效期至2023年05月24日04时16分。', '27401', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('402', '2025-07-16 21:27:42', '2023-05-08 13:06:00', null, '0', '全市取消地质灾害预警', '25320', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('403', '2025-07-16 21:27:42', '2023-05-07 13:08:30', '2023-05-08 13:06:00', '1', '【深圳市地质灾害气象风险预警2023年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年05月07日13时06分联合发布，有效期至2023年05月08日13时06分。', '24594', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('404', '2025-07-16 21:27:42', '2023-03-27 08:47:00', null, '0', '全市取消地质灾害预警', '13104', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('405', '2025-07-16 21:27:42', '2023-03-26 08:48:24', '2023-03-27 08:47:00', '1', '【深圳市地质灾害气象风险预警2023年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年03月26日08时47分联合发布，有效期至2023年03月27日08时47分。', '13103', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('406', '2025-07-16 21:27:42', '2023-03-26 08:48:24', '2023-03-27 08:47:00', '1', '【深圳市地质灾害气象风险预警2023年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年03月26日08时47分联合发布，有效期至2023年03月27日08时47分。', '13100', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('407', '2025-07-16 21:27:42', '2023-03-26 08:48:24', '2023-03-27 08:47:00', '1', '【深圳市地质灾害气象风险预警2023年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年03月26日08时47分联合发布，有效期至2023年03月27日08时47分。', '13099', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('408', '2025-07-16 21:27:42', '2023-03-26 07:58:45', '2023-03-27 07:40:00', '1', '【深圳市地质灾害气象风险预警2023年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年03月26日07时40分联合发布，有效期至2023年03月27日07时40分。', '13098', '黄色', '我市光明区', '发布', '市规划和自然资源局|市气象局', '23.69');
INSERT INTO `meteorologicaldisaster` VALUES ('409', '2025-07-16 21:27:42', '2023-03-25 13:38:15', '2023-03-26 13:00:00', '1', '【深圳市地质灾害气象风险预警2023年第1号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2023年03月25日13时0分联合发布，有效期至2023年03月26日13时0分。', '13090', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.36');
INSERT INTO `meteorologicaldisaster` VALUES ('410', '2025-07-16 21:27:42', '2022-11-04 14:08:00', null, '0', '全市取消地质灾害预警', '12561', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('411', '2025-07-16 21:27:42', '2022-11-03 14:10:20', '2022-11-04 14:08:00', '1', '【深圳市地质灾害气象风险预警2022年第51号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年11月03日14时08分联合发布，有效期至2022年11月04日14时08分。', '12559', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('412', '2025-07-16 21:27:42', '2022-11-03 14:10:20', '2022-11-04 14:08:00', '1', '【深圳市地质灾害气象风险预警2022年第51号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年11月03日14时08分联合发布，有效期至2022年11月04日14时08分。', '12558', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('413', '2025-07-16 21:27:42', '2022-11-03 09:57:10', '2022-11-04 09:54:00', '1', '【深圳市地质灾害气象风险预警2022年第50号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年11月03日09时54分联合发布，有效期至2022年11月04日09时54分。', '12555', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('414', '2025-07-16 21:27:42', '2022-09-01 15:12:00', null, '0', '全市取消地质灾害预警', '11959', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('415', '2025-07-16 21:27:42', '2022-08-31 15:13:43', '2022-09-01 15:12:00', '1', '【深圳市地质灾害气象风险预警2022年第49号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月31日15时12分联合发布，有效期至2022年09月01日15时12分。', '11950', '黄色', '我市龙岗区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('416', '2025-07-16 21:27:42', '2022-08-18 16:49:00', null, '0', '全市取消地质灾害预警', '11864', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('417', '2025-07-16 21:27:42', '2022-08-17 16:50:41', '2022-08-18 16:49:00', '1', '【深圳市地质灾害气象风险预警2022年第48号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月17日16时49分联合发布，有效期至2022年08月18日16时49分。', '11860', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('418', '2025-07-16 21:27:42', '2022-08-13 12:54:00', null, '0', '全市取消地质灾害预警', '11846', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('419', '2025-07-16 21:27:42', '2022-08-12 12:53:38', '2022-08-13 12:54:00', '1', '【深圳市地质灾害气象风险预警2022年第47号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月12日12时54分联合发布，有效期至2022年08月13日12时54分。', '11842', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '24.01');
INSERT INTO `meteorologicaldisaster` VALUES ('420', '2025-07-16 21:27:42', '2022-08-12 12:54:00', null, '0', '全市取消地质灾害预警', '11841', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('421', '2025-07-16 21:27:42', '2022-08-11 12:55:52', '2022-08-12 12:54:00', '1', '【深圳市地质灾害气象风险预警2022年第46号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月11日12时54分联合发布，有效期至2022年08月12日12时54分。', '11839', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('422', '2025-07-16 21:27:42', '2022-08-11 12:55:52', '2022-08-12 12:54:00', '1', '【深圳市地质灾害气象风险预警2022年第46号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月11日12时54分联合发布，有效期至2022年08月12日12时54分。', '11838', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('423', '2025-07-16 21:27:42', '2022-08-11 12:55:52', '2022-08-12 12:54:00', '1', '【深圳市地质灾害气象风险预警2022年第46号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月11日12时54分联合发布，有效期至2022年08月12日12时54分。', '11835', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('424', '2025-07-16 21:27:42', '2022-08-11 12:55:52', '2022-08-12 12:54:00', '1', '【深圳市地质灾害气象风险预警2022年第46号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月11日12时54分联合发布，有效期至2022年08月12日12时54分。', '11832', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('425', '2025-07-16 21:27:42', '2022-08-11 08:57:24', '2022-08-12 08:56:00', '1', '【深圳市地质灾害气象风险预警2022年第45号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月11日08时56分联合发布，有效期至2022年08月12日08时56分。', '11829', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('426', '2025-07-16 21:27:42', '2022-08-11 08:11:14', '2022-08-12 08:05:00', '1', '【深圳市地质灾害气象风险预警2022年第44号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月11日08时04分联合发布，有效期至2022年08月12日08时04分。', '11828', '黄色', '我市盐田区、龙岗区、坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.9');
INSERT INTO `meteorologicaldisaster` VALUES ('427', '2025-07-16 21:27:42', '2022-08-10 19:27:23', '2022-08-11 19:27:00', '1', '【深圳市地质灾害气象风险预警2022年第43号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月10日19时27分联合发布，有效期至2022年08月11日19时27分。', '11827', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('428', '2025-07-16 21:27:42', '2022-08-10 19:27:23', '2022-08-11 19:27:00', '1', '【深圳市地质灾害气象风险预警2022年第43号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月10日19时27分联合发布，有效期至2022年08月11日19时27分。', '11824', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('429', '2025-07-16 21:27:42', '2022-08-10 19:27:23', '2022-08-11 19:27:00', '1', '【深圳市地质灾害气象风险预警2022年第43号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月10日19时27分联合发布，有效期至2022年08月11日19时27分。', '11821', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('430', '2025-07-16 21:27:42', '2022-08-10 07:19:40', '2022-08-11 07:17:00', '1', '【深圳市地质灾害气象风险预警2022年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月10日07时17分联合发布，有效期至2022年08月11日07时17分。', '11811', '黄色', '我市福田区、南山区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('431', '2025-07-16 21:27:42', '2022-08-10 00:15:29', '2022-08-11 00:14:00', '1', '【深圳市地质灾害气象风险预警2022年第41号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月10日00时14分联合发布，有效期至2022年08月11日00时14分。', '11808', '黄色', '我市盐田区、龙岗区、坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('432', '2025-07-16 21:27:42', '2022-08-07 17:38:00', null, '0', '全市取消地质灾害预警', '11783', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('433', '2025-07-16 21:27:42', '2022-08-06 17:42:41', '2022-08-07 17:38:00', '1', '【深圳市地质灾害气象风险预警2022年第40号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、盐田区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月06日17时38分联合发布，有效期至2022年08月07日17时38分。', '11782', '黄色', '我市南山区、盐田区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.92');
INSERT INTO `meteorologicaldisaster` VALUES ('434', '2025-07-16 21:27:42', '2022-08-06 17:38:00', null, '0', '全市取消地质灾害预警', '11781', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('435', '2025-07-16 21:27:42', '2022-08-05 17:40:15', '2022-08-06 17:38:00', '1', '【深圳市地质灾害气象风险预警2022年第39号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日17时38分联合发布，有效期至2022年08月06日17时38分。', '11779', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('436', '2025-07-16 21:27:42', '2022-08-05 17:40:15', '2022-08-06 17:38:00', '1', '【深圳市地质灾害气象风险预警2022年第39号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日17时38分联合发布，有效期至2022年08月06日17时38分。', '11775', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('437', '2025-07-16 21:27:42', '2022-08-05 17:40:15', '2022-08-06 17:38:00', '1', '【深圳市地质灾害气象风险预警2022年第39号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日17时38分联合发布，有效期至2022年08月06日17时38分。', '11772', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('438', '2025-07-16 21:27:42', '2022-08-05 17:40:15', '2022-08-06 17:38:00', '1', '【深圳市地质灾害气象风险预警2022年第39号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日17时38分联合发布，有效期至2022年08月06日17时38分。', '11771', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('439', '2025-07-16 21:27:42', '2022-08-05 17:40:15', '2022-08-06 17:38:00', '1', '【深圳市地质灾害气象风险预警2022年第39号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域（不含深汕特别合作区）发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日17时38分联合发布，有效期至2022年08月06日17时38分。', '11768', '黄色', '我市全市陆域（不含深汕特别合作区）', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('440', '2025-07-16 21:27:42', '2022-08-05 16:10:17', '2022-08-06 16:08:00', '1', '【深圳市地质灾害气象风险预警2022年第38号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日16时08分联合发布，有效期至2022年08月06日16时08分。', '11767', '黄色', '我市南山区、宝安区、龙华区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('441', '2025-07-16 21:27:42', '2022-08-05 12:14:27', '2022-08-06 12:13:00', '1', '【深圳市地质灾害气象风险预警2022年第37号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日12时13分联合发布，有效期至2022年08月06日12时13分。', '11766', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('442', '2025-07-16 21:27:42', '2022-08-05 12:14:27', '2022-08-06 12:13:00', '1', '【深圳市地质灾害气象风险预警2022年第37号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日12时13分联合发布，有效期至2022年08月06日12时13分。', '11764', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('443', '2025-07-16 21:27:42', '2022-08-05 12:14:27', '2022-08-06 12:13:00', '1', '【深圳市地质灾害气象风险预警2022年第37号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日12时13分联合发布，有效期至2022年08月06日12时13分。', '11761', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('444', '2025-07-16 21:27:42', '2022-08-05 11:30:34', '2022-08-06 11:29:00', '1', '【深圳市地质灾害气象风险预警2022年第36号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日11时29分联合发布，有效期至2022年08月06日11时29分。', '11760', '黄色', '我市盐田区、坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('445', '2025-07-16 21:27:42', '2022-08-05 04:30:19', '2022-08-06 04:29:00', '1', '【深圳市地质灾害气象风险预警2022年第35号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日04时29分联合发布，有效期至2022年08月06日04时29分。', '11759', '黄色', '我市福田区、罗湖区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('446', '2025-07-16 21:27:42', '2022-08-05 04:30:19', '2022-08-06 04:29:00', '1', '【深圳市地质灾害气象风险预警2022年第35号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月05日04时29分联合发布，有效期至2022年08月06日04时29分。', '11757', '黄色', '我市福田区、罗湖区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('447', '2025-07-16 21:27:42', '2022-08-04 16:11:45', '2022-08-05 16:11:00', '1', '【深圳市地质灾害气象风险预警2022年第34号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月04日16时11分联合发布，有效期至2022年08月05日16时11分。', '11746', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('448', '2025-07-16 21:27:42', '2022-08-04 14:02:04', '2022-08-05 14:01:00', '1', '【深圳市地质灾害气象风险预警2022年第33号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月04日14时01分联合发布，有效期至2022年08月05日14时01分。', '11739', '黄色', '我市龙华区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('449', '2025-07-16 21:27:42', '2022-08-04 12:31:31', '2022-08-05 12:30:00', '1', '【深圳市地质灾害气象风险预警2022年第32号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月04日12时30分联合发布，有效期至2022年08月05日12时30分。', '11736', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('450', '2025-07-16 21:27:42', '2022-08-04 11:50:08', '2022-08-05 11:49:00', '1', '【深圳市地质灾害气象风险预警2022年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月04日11时49分联合发布，有效期至2022年08月05日11时49分。', '11735', '黄色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('451', '2025-07-16 21:27:42', '2022-08-04 11:16:47', '2022-08-05 11:13:00', '1', '【深圳市地质灾害气象风险预警2022年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年08月04日11时13分联合发布，有效期至2022年08月05日11时13分。', '11734', '黄色', '我市盐田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('452', '2025-07-16 21:27:42', '2022-07-06 08:16:00', null, '0', '全市取消地质灾害预警', '11630', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('453', '2025-07-16 21:27:42', '2022-07-05 09:05:26', '2022-07-06 08:16:00', '1', '【深圳市地质灾害气象风险预警2022年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年07月05日08时16分联合发布，有效期至2022年07月06日08时16分。', '11617', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '23.18');
INSERT INTO `meteorologicaldisaster` VALUES ('454', '2025-07-16 21:27:42', '2022-07-05 08:16:00', null, '0', '全市取消地质灾害预警', '11616', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('455', '2025-07-16 21:27:42', '2022-07-04 08:19:05', '2022-07-05 08:16:00', '1', '【深圳市地质灾害气象风险预警2022年第28号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年07月04日08时16分联合发布，有效期至2022年07月05日08时16分。', '11611', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('456', '2025-07-16 21:27:42', '2022-06-11 03:53:00', null, '0', '全市取消地质灾害预警', '11457', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('457', '2025-07-16 21:27:42', '2022-06-10 03:54:36', '2022-06-11 03:53:00', '1', '【深圳市地质灾害气象风险预警2022年第27号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月10日03时53分联合发布，有效期至2022年06月11日03时53分。', '11454', '黄色', '我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('458', '2025-07-16 21:27:42', '2022-06-10 03:57:00', null, '0', '全市取消地质灾害预警', '11443', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('459', '2025-07-16 21:27:42', '2022-06-10 03:54:36', '2022-06-11 03:53:00', '1', '【深圳市地质灾害气象风险预警2022年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月10日03时53分联合发布，有效期至2022年06月11日03时53分。', '11442', '黄色', '我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('460', '2025-07-16 21:27:42', '2022-06-09 03:57:54', '2022-06-10 03:57:00', '1', '【深圳市地质灾害气象风险预警2022年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月09日03时57分联合发布，有效期至2022年06月10日03时57分。', '11441', '黄色', '我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('461', '2025-07-16 21:27:42', '2022-06-09 16:50:04', '2022-06-10 16:49:00', '1', '【深圳市地质灾害气象风险预警2022年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月09日16时49分联合发布，有效期至2022年06月10日16时49分。', '11436', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('462', '2025-07-16 21:27:42', '2022-06-09 03:57:54', '2022-06-10 03:57:00', '1', '【深圳市地质灾害气象风险预警2022年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月09日03时57分联合发布，有效期至2022年06月10日03时57分。', '11433', '黄色', '我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('463', '2025-07-16 21:27:42', '2022-06-09 03:57:54', '2022-06-10 03:57:00', '1', '【深圳市地质灾害气象风险预警2022年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月09日03时57分联合发布，有效期至2022年06月10日03时57分。', '11427', '黄色', '我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('464', '2025-07-16 21:27:42', '2022-06-08 21:45:48', '2022-06-09 21:44:00', '1', '【深圳市地质灾害气象风险预警2022年第24号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月08日21时44分联合发布，有效期至2022年06月09日21时44分。', '11426', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('465', '2025-07-16 21:27:42', '2022-06-08 21:45:48', '2022-06-09 21:44:00', '1', '【深圳市地质灾害气象风险预警2022年第24号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月08日21时44分联合发布，有效期至2022年06月09日21时44分。', '11425', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('466', '2025-07-16 21:27:42', '2022-06-08 14:21:24', '2022-06-09 14:20:00', '1', '【深圳市地质灾害气象风险预警2022年第23号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月08日14时20分联合发布，有效期至2022年06月09日14时20分。', '11417', '黄色', '我市南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('467', '2025-07-16 21:27:42', '2022-06-08 04:09:00', null, '0', '全市取消地质灾害预警', '11408', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('468', '2025-07-16 21:27:42', '2022-06-08 04:01:30', '2022-06-09 03:57:00', '1', '【深圳市地质灾害气象风险预警2022年第22号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月08日03时57分联合发布，有效期至2022年06月09日03时57分。', '11407', '黄色', '我市盐田区、龙岗区、坪山区、大鹏新区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.92');
INSERT INTO `meteorologicaldisaster` VALUES ('469', '2025-07-16 21:27:42', '2022-06-07 04:09:51', '2022-06-08 04:09:00', '1', '【深圳市地质灾害气象风险预警2022年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区、大鹏新区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月07日04时09分联合发布，有效期至2022年06月08日04时09分。', '11406', '黄色', '我市盐田区、坪山区、大鹏新区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('470', '2025-07-16 21:27:42', '2022-06-07 04:09:51', '2022-06-08 04:09:00', '1', '【深圳市地质灾害气象风险预警2022年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区、大鹏新区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月07日04时09分联合发布，有效期至2022年06月08日04时09分。', '11386', '黄色', '我市盐田区、坪山区、大鹏新区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('471', '2025-07-16 21:27:42', '2022-06-07 03:58:38', '2022-06-08 03:57:00', '1', '【深圳市地质灾害气象风险预警2022年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、宝安区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月07日03时57分联合发布，有效期至2022年06月08日03时57分。', '11385', '黄色', '我市福田区、罗湖区、南山区、宝安区、龙岗区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('472', '2025-07-16 21:27:42', '2022-06-07 03:54:07', '2022-06-08 03:53:00', '1', '【深圳市地质灾害气象风险预警2022年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年06月07日03时53分联合发布，有效期至2022年06月08日03时53分。', '11384', '黄色', '我市南山区、龙岗区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('473', '2025-07-16 21:27:42', '2022-05-28 16:04:00', null, '0', '全市取消地质灾害预警', '11329', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('474', '2025-07-16 21:27:42', '2022-05-27 16:05:31', '2022-05-28 16:04:00', '1', '【深圳市地质灾害气象风险预警2022年第19号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月27日16时04分联合发布，有效期至2022年05月28日16时04分。', '11328', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('475', '2025-07-16 21:27:42', '2022-05-27 16:05:31', '2022-05-28 16:04:00', '1', '【深圳市地质灾害气象风险预警2022年第19号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月27日16时04分联合发布，有效期至2022年05月28日16时04分。', '11325', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('476', '2025-07-16 21:27:42', '2022-05-27 16:05:31', '2022-05-28 16:04:00', '1', '【深圳市地质灾害气象风险预警2022年第19号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月27日16时04分联合发布，有效期至2022年05月28日16时04分。', '11320', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('477', '2025-07-16 21:27:42', '2022-05-27 15:47:26', '2022-05-28 15:45:00', '1', '【深圳市地质灾害气象风险预警2022年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月27日15时45分联合发布，有效期至2022年05月28日15时45分。', '11318', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('478', '2025-07-16 21:27:42', '2022-05-27 09:19:13', '2022-05-28 09:16:00', '1', '【深圳市地质灾害气象风险预警2022年第17号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月27日09时16分联合发布，有效期至2022年05月28日09时16分。', '11314', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('479', '2025-07-16 21:27:42', '2022-05-16 10:13:00', null, '0', '全市取消地质灾害预警', '11127', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('480', '2025-07-16 21:27:42', '2022-05-15 10:15:11', '2022-05-16 10:13:00', '1', '【深圳市地质灾害气象风险预警2022年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月15日10时13分联合发布，有效期至2022年05月16日10时13分。', '11124', '黄色', '我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('481', '2025-07-16 21:27:42', '2022-05-15 10:15:11', '2022-05-16 10:13:00', '1', '【深圳市地质灾害气象风险预警2022年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月15日10时13分联合发布，有效期至2022年05月16日10时13分。', '11123', '黄色', '我市福田区、罗湖区、南山区、盐田区、宝安区、龙岗区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('482', '2025-07-16 21:27:42', '2022-05-14 10:23:51', '2022-05-15 10:27:00', '1', '【深圳市地质灾害气象风险预警2022年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日10时27分联合发布，有效期至2022年05月15日10时27分。', '11122', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '24.05');
INSERT INTO `meteorologicaldisaster` VALUES ('483', '2025-07-16 21:27:42', '2022-05-14 10:23:51', '2022-05-15 10:27:00', '1', '【深圳市地质灾害气象风险预警2022年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日10时27分联合发布，有效期至2022年05月15日10时27分。', '11119', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '24.05');
INSERT INTO `meteorologicaldisaster` VALUES ('484', '2025-07-16 21:27:42', '2022-05-14 10:23:51', '2022-05-15 10:27:00', '1', '【深圳市地质灾害气象风险预警2022年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日10时27分联合发布，有效期至2022年05月15日10时27分。', '11114', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '24.05');
INSERT INTO `meteorologicaldisaster` VALUES ('485', '2025-07-16 21:27:42', '2022-05-14 21:35:27', '2022-05-15 21:40:00', '1', '【深圳市地质灾害气象风险预警2022年第15号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日21时40分联合发布，有效期至2022年05月15日21时40分。', '11113', '黄色', '我市龙华区', '发布', '市规划和自然资源局|市气象局', '24.08');
INSERT INTO `meteorologicaldisaster` VALUES ('486', '2025-07-16 21:27:42', '2022-05-14 10:23:51', '2022-05-15 10:27:00', '1', '【深圳市地质灾害气象风险预警2022年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日10时27分联合发布，有效期至2022年05月15日10时27分。', '11112', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '24.05');
INSERT INTO `meteorologicaldisaster` VALUES ('487', '2025-07-16 21:27:42', '2022-05-14 09:35:23', '2022-05-15 08:36:00', '1', '【深圳市地质灾害气象风险预警2022年第12号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日08时36分联合发布，有效期至2022年05月15日08时36分。', '11109', '黄色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '23.01');
INSERT INTO `meteorologicaldisaster` VALUES ('488', '2025-07-16 21:27:42', '2022-05-14 10:23:51', '2022-05-15 10:27:00', '1', '【深圳市地质灾害气象风险预警2022年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日10时27分联合发布，有效期至2022年05月15日10时27分。', '11110', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '24.05');
INSERT INTO `meteorologicaldisaster` VALUES ('489', '2025-07-16 21:27:42', '2022-05-14 09:35:23', '2022-05-15 08:36:00', '1', '【深圳市地质灾害气象风险预警2022年第12号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日08时36分联合发布，有效期至2022年05月15日08时36分。', '11108', '黄色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '23.01');
INSERT INTO `meteorologicaldisaster` VALUES ('490', '2025-07-16 21:27:42', '2022-05-14 09:55:23', '2022-05-15 10:05:00', '1', '【深圳市地质灾害气象风险预警2022年第13号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、盐田区、龙岗区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日10时05分联合发布，有效期至2022年05月15日10时05分。', '11107', '黄色', '我市福田区、罗湖区、南山区、盐田区、龙岗区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '24.16');
INSERT INTO `meteorologicaldisaster` VALUES ('491', '2025-07-16 21:27:42', '2022-05-14 09:35:23', '2022-05-15 08:36:00', '1', '【深圳市地质灾害气象风险预警2022年第12号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月14日08时36分联合发布，有效期至2022年05月15日08时36分。', '11106', '黄色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '23.01');
INSERT INTO `meteorologicaldisaster` VALUES ('492', '2025-07-16 21:27:42', '2022-05-13 21:42:40', '2022-05-14 21:40:00', '1', '【深圳市地质灾害气象风险预警2022年第11号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月13日21时40分联合发布，有效期至2022年05月14日21时40分。', '11105', '黄色', '我市龙华区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('493', '2025-07-16 21:27:42', '2022-05-13 21:42:40', '2022-05-14 21:40:00', '1', '【深圳市地质灾害气象风险预警2022年第11号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月13日21时40分联合发布，有效期至2022年05月14日21时40分。', '11098', '黄色', '我市龙华区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('494', '2025-07-16 21:27:42', '2022-05-13 19:55:51', '2022-05-14 19:55:00', '1', '【深圳市地质灾害气象风险预警2022年第10号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月13日19时55分联合发布，有效期至2022年05月14日19时55分。', '11097', '黄色', '我市深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('495', '2025-07-16 21:27:42', '2022-05-13 19:55:51', '2022-05-14 19:55:00', '1', '【深圳市地质灾害气象风险预警2022年第10号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月13日19时55分联合发布，有效期至2022年05月14日19时55分。', '11096', '黄色', '我市深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('496', '2025-07-16 21:27:42', '2022-05-13 10:23:19', '2022-05-14 10:27:00', '1', '【深圳市地质灾害气象风险预警2022年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月13日10时27分联合发布，有效期至2022年05月14日10时27分。', '11091', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '24.06');
INSERT INTO `meteorologicaldisaster` VALUES ('497', '2025-07-16 21:27:42', '2022-05-13 08:17:24', '2022-05-14 08:36:00', '1', '【深圳市地质灾害气象风险预警2022年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月13日08时36分联合发布，有效期至2022年05月14日08时36分。', '11090', '黄色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '24.31');
INSERT INTO `meteorologicaldisaster` VALUES ('498', '2025-07-16 21:27:42', '2022-05-13 08:17:24', '2022-05-14 08:36:00', '1', '【深圳市地质灾害气象风险预警2022年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月13日08时36分联合发布，有效期至2022年05月14日08时36分。', '11089', '黄色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '24.31');
INSERT INTO `meteorologicaldisaster` VALUES ('499', '2025-07-16 21:27:42', '2022-05-13 09:59:00', '2022-05-14 10:05:00', '1', '【深圳市地质灾害气象风险预警2022年第8号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、盐田区、龙岗区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月13日10时05分联合发布，有效期至2022年05月14日10时05分。', '11088', '黄色', '我市福田区、罗湖区、南山区、盐田区、龙岗区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '24.1');
INSERT INTO `meteorologicaldisaster` VALUES ('500', '2025-07-16 21:27:42', '2022-05-13 08:17:24', '2022-05-14 08:36:00', '1', '【深圳市地质灾害气象风险预警2022年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月13日08时36分联合发布，有效期至2022年05月14日08时36分。', '11086', '黄色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '24.31');
INSERT INTO `meteorologicaldisaster` VALUES ('501', '2025-07-16 21:27:42', '2022-05-12 21:41:07', '2022-05-13 21:40:00', '1', '【深圳市地质灾害气象风险预警2022年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月12日21时40分联合发布，有效期至2022年05月13日21时40分。', '11085', '黄色', '我市龙华区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('502', '2025-07-16 21:27:42', '2022-05-12 10:27:48', '2022-05-13 10:27:00', '1', '【深圳市地质灾害气象风险预警2022年第5号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月12日10时27分联合发布，有效期至2022年05月13日10时27分。', '11083', '橙色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('503', '2025-07-16 21:27:42', '2022-05-12 10:05:59', '2022-05-13 10:05:00', '1', '【深圳市地质灾害气象风险预警2022年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、盐田区、龙岗区、大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月12日10时05分联合发布，有效期至2022年05月13日10时05分。', '11082', '橙色', '我市福田区、罗湖区、南山区、盐田区、龙岗区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('504', '2025-07-16 21:27:42', '2022-05-12 08:37:04', '2022-05-13 08:36:00', '1', '【深圳市地质灾害气象风险预警2022年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月12日08时36分联合发布，有效期至2022年05月13日08时36分。', '11081', '黄色', '我市南山区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('505', '2025-07-16 21:27:42', '2022-05-12 03:53:33', '2022-05-13 03:52:00', '1', '【深圳市地质灾害气象风险预警2022年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、盐田区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月12日03时52分联合发布，有效期至2022年05月13日03时52分。', '11077', '黄色', '我市福田区、罗湖区、盐田区、龙岗区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('506', '2025-07-16 21:27:42', '2022-05-11 14:18:35', '2022-05-12 14:15:00', '1', '【深圳市地质灾害气象风险预警2022年第1号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2022年05月11日14时15分联合发布，有效期至2022年05月12日14时15分。', '11070', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('507', '2025-07-16 21:27:42', '2013-06-24 03:50:00', '2013-06-25 07:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局6月24日3时50分联合发布，有效期至2013年6月25日7时50分。', '4601', '黄色', '我市罗湖区', '发布', '市规划和国土资源委员会|市气象局', '28');
INSERT INTO `meteorologicaldisaster` VALUES ('508', '2025-07-16 21:27:42', '2021-10-11 21:47:00', null, '0', '全市取消地质灾害预警', '10796', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('509', '2025-07-16 21:27:42', '2021-10-10 18:29:11', '2021-10-11 18:21:00', '1', '【深圳市地质灾害气象风险预警2021年第49号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日18时21分联合发布，有效期至2021年10月11日18时21分。', '10791', '黄色', '我市龙岗区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.86');
INSERT INTO `meteorologicaldisaster` VALUES ('510', '2025-07-16 21:27:42', '2021-10-10 18:29:11', '2021-10-11 18:21:00', '1', '【深圳市地质灾害气象风险预警2021年第49号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日18时21分联合发布，有效期至2021年10月11日18时21分。', '10789', '黄色', '我市龙岗区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.86');
INSERT INTO `meteorologicaldisaster` VALUES ('511', '2025-07-16 21:27:42', '2021-10-10 18:29:11', '2021-10-11 18:21:00', '1', '【深圳市地质灾害气象风险预警2021年第49号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日18时21分联合发布，有效期至2021年10月11日18时21分。', '10788', '黄色', '我市龙岗区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.86');
INSERT INTO `meteorologicaldisaster` VALUES ('512', '2025-07-16 21:27:42', '2021-10-10 18:29:11', '2021-10-11 18:21:00', '1', '【深圳市地质灾害气象风险预警2021年第49号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日18时21分联合发布，有效期至2021年10月11日18时21分。', '10783', '黄色', '我市龙岗区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.86');
INSERT INTO `meteorologicaldisaster` VALUES ('513', '2025-07-16 21:27:42', '2021-10-10 21:44:50', '2021-10-11 21:47:00', '1', '【深圳市地质灾害气象风险预警2021年第50号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日21时47分联合发布，有效期至2021年10月11日21时47分。', '10782', '黄色', '我市宝安区、龙华区、坪山区', '发布', '市规划和自然资源局|市气象局', '24.04');
INSERT INTO `meteorologicaldisaster` VALUES ('514', '2025-07-16 21:27:42', '2021-10-10 18:29:11', '2021-10-11 18:21:00', '1', '【深圳市地质灾害气象风险预警2021年第49号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日18时21分联合发布，有效期至2021年10月11日18时21分。', '10781', '黄色', '我市龙岗区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.86');
INSERT INTO `meteorologicaldisaster` VALUES ('515', '2025-07-16 21:27:42', '2021-10-10 16:06:11', '2021-10-11 16:03:00', '1', '【深圳市地质灾害气象风险预警2021年第48号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日16时03分联合发布，有效期至2021年10月11日16时03分。', '10780', '黄色', '我市福田区、罗湖区、盐田区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('516', '2025-07-16 21:27:42', '2021-10-10 16:06:11', '2021-10-11 16:03:00', '1', '【深圳市地质灾害气象风险预警2021年第48号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日16时03分联合发布，有效期至2021年10月11日16时03分。', '10779', '黄色', '我市福田区、罗湖区、盐田区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('517', '2025-07-16 21:27:42', '2021-10-10 14:39:08', '2021-10-11 14:38:00', '1', '【深圳市地质灾害气象风险预警2021年第47号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、光明区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日14时38分联合发布，有效期至2021年10月11日14时38分。', '10778', '黄色', '我市南山区、光明区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('518', '2025-07-16 21:27:42', '2021-10-10 14:39:08', '2021-10-11 14:38:00', '1', '【深圳市地质灾害气象风险预警2021年第47号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、光明区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月10日14时38分联合发布，有效期至2021年10月11日14时38分。', '10777', '黄色', '我市南山区、光明区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('519', '2025-07-16 21:27:42', '2021-10-09 22:00:07', '2021-10-10 21:47:00', '1', '【深圳市地质灾害气象风险预警2021年第46号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月09日21时47分联合发布，有效期至2021年10月10日21时47分。', '10771', '橙色', '我市坪山区', '发布', '市规划和自然资源局|市气象局', '23.78');
INSERT INTO `meteorologicaldisaster` VALUES ('520', '2025-07-16 21:27:42', '2021-10-09 21:58:47', '2021-10-10 21:47:00', '1', '【深圳市地质灾害气象风险预警2021年第45号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月09日21时47分联合发布，有效期至2021年10月10日21时47分。', '10770', '黄色', '我市宝安区、龙华区', '发布', '市规划和自然资源局|市气象局', '23.8');
INSERT INTO `meteorologicaldisaster` VALUES ('521', '2025-07-16 21:27:42', '2021-10-09 14:39:52', '2021-10-10 14:38:00', '1', '【深圳市地质灾害气象风险预警2021年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月09日14时38分联合发布，有效期至2021年10月10日14时38分。', '10769', '橙色', '我市南山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('522', '2025-07-16 21:27:42', '2021-10-09 14:39:52', '2021-10-10 14:38:00', '1', '【深圳市地质灾害气象风险预警2021年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月09日14时38分联合发布，有效期至2021年10月10日14时38分。', '10768', '橙色', '我市南山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('523', '2025-07-16 21:27:42', '2021-10-09 18:04:48', '2021-10-10 18:03:00', '1', '【深圳市地质灾害气象风险预警2021年第44号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、深汕特别区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月09日18时21分联合发布，有效期至2021年10月10日18时21分。', '10766', '橙色', '我市龙岗区、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('524', '2025-07-16 21:27:42', '2021-10-09 14:39:52', '2021-10-10 14:38:00', '1', '【深圳市地质灾害气象风险预警2021年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月09日14时38分联合发布，有效期至2021年10月10日14时38分。', '10764', '橙色', '我市南山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('525', '2025-07-16 21:27:42', '2021-10-09 16:04:09', '2021-10-10 16:03:00', '1', '【深圳市地质灾害气象风险预警2021年第43号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、盐田区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月09日16时03分联合发布，有效期至2021年10月10日16时03分。', '10763', '橙色', '我市福田区、罗湖区、盐田区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('526', '2025-07-16 21:27:42', '2021-10-09 14:39:52', '2021-10-10 14:38:00', '1', '【深圳市地质灾害气象风险预警2021年第42号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月09日14时38分联合发布，有效期至2021年10月10日14时38分。', '10760', '橙色', '我市南山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('527', '2025-07-16 21:27:42', '2021-10-08 21:48:12', '2021-10-09 21:47:00', '1', '【深圳市地质灾害气象风险预警2021年第40号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日21时47分联合发布，有效期至2021年10月09日21时47分。', '10759', '橙色', '我市宝安区、龙华区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('528', '2025-07-16 21:27:42', '2021-10-08 21:48:12', '2021-10-09 21:47:00', '1', '【深圳市地质灾害气象风险预警2021年第40号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日21时47分联合发布，有效期至2021年10月09日21时47分。', '10758', '橙色', '我市宝安区、龙华区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('529', '2025-07-16 21:27:42', '2021-10-09 14:33:58', '2021-10-10 14:33:00', '1', '【深圳市地质灾害气象风险预警2021年第41号】根据目前降雨情况，结合我市地质环境条件，现对我市光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月09日14时33分联合发布，有效期至2021年10月10日14时33分。', '10757', '黄色', '我市光明区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('530', '2025-07-16 21:27:42', '2021-10-08 21:48:12', '2021-10-09 21:47:00', '1', '【深圳市地质灾害气象风险预警2021年第40号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日21时47分联合发布，有效期至2021年10月09日21时47分。', '10742', '橙色', '我市宝安区、龙华区、坪山区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('531', '2025-07-16 21:27:42', '2021-10-08 18:22:02', '2021-10-09 18:21:00', '1', '【深圳市地质灾害气象风险预警2021年第39号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、深汕特别合作区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日18时21分联合发布，有效期至2021年10月09日18时21分。', '10741', '橙色', '我市龙岗区、深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('532', '2025-07-16 21:27:42', '2021-10-08 16:05:30', '2021-10-09 16:03:00', '1', '【深圳市地质灾害气象风险预警2021年第38号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、盐田区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日16时03分联合发布，有效期至2021年10月09日16时03分。', '10739', '橙色', '我市福田区、罗湖区、盐田区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('533', '2025-07-16 21:27:42', '2021-10-08 14:39:02', '2021-10-09 14:37:00', '1', '【深圳市地质灾害气象风险预警2021年第37号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日14时37分联合发布，有效期至2021年10月09日14时37分。', '10738', '橙色', '我市南山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('534', '2025-07-16 21:27:42', '2021-10-08 14:36:30', '2021-10-09 14:33:00', '1', '【深圳市地质灾害气象风险预警2021年第36号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日14时33分联合发布，有效期至2021年10月09日14时33分。', '10737', '黄色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('535', '2025-07-16 21:27:42', '2021-10-08 12:25:40', '2021-10-09 12:25:00', '1', '【深圳市地质灾害气象风险预警2021年第35号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日12时25分联合发布，有效期至2021年10月09日12时25分。', '10733', '黄色', '我市福田区、罗湖区、南山区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('536', '2025-07-16 21:27:42', '2021-10-08 11:48:43', '2021-10-09 11:47:00', '1', '【深圳市地质灾害气象风险预警2021年第34号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日11时47分联合发布，有效期至2021年10月09日11时47分。', '10730', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('537', '2025-07-16 21:27:42', '2021-10-08 11:07:51', '2021-10-09 11:05:00', '1', '【深圳市地质灾害气象风险预警2021年第33号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年10月08日11时05分联合发布，有效期至2021年10月09日11时05分。', '10728', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('538', '2025-07-16 21:27:42', '2021-07-25 00:06:45', '2021-07-26 00:05:00', '1', '【深圳市地质灾害气象风险预警2021年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月25日00时05分联合发布，有效期至07月26日00时05分。', '10210', '黄色', '我市福田区、南山区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('539', '2025-07-16 21:27:42', '2021-05-26 10:46:00', null, '0', '全市取消地质灾害预警', '9856', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('540', '2025-07-16 21:27:42', '2021-05-25 10:49:26', '2021-05-26 10:46:00', '1', '【深圳市地质灾害气象风险预警2021年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作。市规划和自然资源局与市气象局05月25日10时50分联合发布，有效期至05月26日10时50分。', '9854', '黄色', '我市龙华区', '发布', '市规划和自然资源局|市气象局', '23.94');
INSERT INTO `meteorologicaldisaster` VALUES ('541', '2025-07-16 21:27:42', '2021-05-25 10:17:28', '2021-05-26 10:13:00', '1', '【深圳市地质灾害气象风险预警2021年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门做好地质灾害各项防御工作。市规划和自然资源局与市气象局05月25日10时20分联合发布，有效期至05月26日10时20分。', '9840', '黄色', '我市福田区、罗湖区、南山区', '发布', '市规划和自然资源局|市气象局', '23.93');
INSERT INTO `meteorologicaldisaster` VALUES ('542', '2025-07-16 21:27:42', '2021-09-16 16:40:42', '2021-09-17 16:36:00', '1', '【深圳市地质灾害气象风险预警2021年第32号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年09月16日16时36分联合发布，有效期至2021年09月17日16时36分。', '10622', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '23.92');
INSERT INTO `meteorologicaldisaster` VALUES ('543', '2025-07-16 21:27:42', '2021-06-25 18:30:00', null, '0', '全市取消地质灾害预警', '10008', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('544', '2025-07-16 21:27:42', '2021-07-20 13:26:35', '2021-07-21 13:24:00', '1', '【深圳市地质灾害气象风险预警2021年第11号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月20日13时24分联合发布，有效期至2021年07月21日13时24分。', '10140', '黄色', '我市福田区、南山区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('545', '2025-07-16 21:27:42', '2021-07-26 00:05:00', null, '0', '全市取消地质灾害预警', '10223', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('546', '2025-07-16 21:27:42', '2021-07-23 09:46:00', null, '0', '全市取消地质灾害预警', '10175', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('547', '2025-07-16 21:27:42', '2021-07-24 00:54:40', '2021-07-25 00:54:00', '1', '【深圳市地质灾害气象风险预警2021年第17号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月24日00时54分联合发布，有效期至07月25日00时54分。', '10185', '黄色', '我市罗湖区、坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.99');
INSERT INTO `meteorologicaldisaster` VALUES ('548', '2025-07-16 21:27:42', '2021-07-22 09:55:48', '2021-07-23 09:46:00', '1', '【深圳市地质灾害气象风险预警2021年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月22日09时55分联合发布，有效期至07月23日09时55分。', '10172', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.84');
INSERT INTO `meteorologicaldisaster` VALUES ('549', '2025-07-16 21:27:42', '2021-06-23 07:44:00', null, '0', '全市取消地质灾害预警', '9982', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('550', '2025-07-16 21:27:42', '2021-08-18 15:47:10', '2021-08-19 15:44:00', '1', '【深圳市地质灾害气象风险预警2021年第27号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月18日15时44分联合发布，有效期至2021年08月19日15时44分。', '10467', '黄色', '我市罗湖区、龙岗区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('551', '2025-07-16 21:27:42', '2021-09-14 13:06:49', '2021-09-15 13:04:00', '1', '【深圳市地质灾害气象风险预警2021年第28号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年09月14日13时04分联合发布，有效期至2021年09月15日13时04分。', '10581', '黄色', '我市福田区、罗湖区、南山区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('552', '2025-07-16 21:27:42', '2021-09-17 16:36:00', null, '0', '全市取消地质灾害预警', '10638', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('553', '2025-07-16 21:27:42', '2021-09-15 14:50:00', null, '0', '全市取消地质灾害预警', '10605', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('554', '2025-07-16 21:27:42', '2021-09-14 14:51:57', '2021-09-15 14:50:00', '1', '【深圳市地质灾害气象风险预警2021年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年09月14日14时50分联合发布，有效期至2021年09月15日14时50分。', '10601', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('555', '2025-07-16 21:27:42', '2021-07-22 09:55:48', '2021-07-23 09:46:00', '1', '【深圳市地质灾害气象风险预警2021年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月22日09时55分联合发布，有效期至07月23日09时55分。', '10170', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.84');
INSERT INTO `meteorologicaldisaster` VALUES ('556', '2025-07-16 21:27:42', '2021-06-24 18:32:23', '2021-06-25 18:30:00', '1', '【深圳市地质灾害气象风险预警2021年第8号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年06月24日18时37分联合发布，有效期至2021年06月25日18时37分。', '10004', '黄色', '我市宝安区、龙岗区、龙华区、光明区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('557', '2025-07-16 21:27:42', '2021-07-21 08:01:11', '2021-07-22 07:59:00', '1', '【深圳市地质灾害气象风险预警2021年第12号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区、大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月21日07时59分联合发布，有效期至2021年07月22日07时59分。', '10152', '橙色', '我市坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('558', '2025-07-16 21:27:42', '2021-07-25 00:06:45', '2021-07-26 00:05:00', '1', '【深圳市地质灾害气象风险预警2021年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月25日00时05分联合发布，有效期至07月26日00时05分。', '10209', '黄色', '我市福田区、南山区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('559', '2025-07-16 21:27:42', '2021-06-24 13:44:02', '2021-06-25 13:41:00', '1', '【深圳市地质灾害气象风险预警2021年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年06月24日13时41分联合发布，有效期至06月25日13时41分。', '9996', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('560', '2025-07-16 21:27:42', '2021-07-27 20:56:02', '2021-07-28 20:54:00', '1', '【深圳市地质灾害气象风险预警2021年第19号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、盐田区、宝安区、龙岗区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月27日20时54分联合发布，有效期至2021年07月28日20时54分。', '10245', '黄色', '我市福田区、盐田区、宝安区、龙岗区、龙华区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('561', '2025-07-16 21:27:42', '2021-07-28 20:54:00', null, '0', '全市取消地质灾害预警', '10276', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('562', '2025-07-16 21:27:42', '2021-08-07 01:03:01', '2021-08-08 01:01:00', '1', '【深圳市地质灾害气象风险预警2021年第23号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月07日01时10分联合发布，有效期至2021年08月08日01时10分。', '10370', '黄色', '我市福田区、罗湖区、南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('563', '2025-07-16 21:27:42', '2021-08-07 17:33:27', '2021-08-08 17:32:00', '1', '【深圳市地质灾害气象风险预警2021年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月07日17时32分联合发布，有效期至2021年08月08日17时32分。', '10394', '黄色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('564', '2025-07-16 21:27:42', '2021-09-14 14:19:38', '2021-09-15 14:17:00', '1', '【深圳市地质灾害气象风险预警2021年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年09月14日14时17分联合发布，有效期至2021年09月15日14时17分。', '10588', '黄色', '我市坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('565', '2025-07-16 21:27:42', '2021-07-21 13:16:19', '2021-07-22 13:09:00', '1', '【深圳市地质灾害气象风险预警2021年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月21日13时24分联合发布，有效期至07月22日13时24分。', '10162', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '23.88');
INSERT INTO `meteorologicaldisaster` VALUES ('566', '2025-07-16 21:27:42', '2021-08-08 17:32:00', null, '0', '全市取消地质灾害预警', '10395', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('567', '2025-07-16 21:27:42', '2021-08-07 17:33:27', '2021-08-08 17:32:00', '1', '【深圳市地质灾害气象风险预警2021年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月07日17时32分联合发布，有效期至2021年08月08日17时32分。', '10385', '黄色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('568', '2025-07-16 21:27:42', '2021-08-07 17:00:26', '2021-08-08 16:59:00', '1', '【深圳市地质灾害气象风险预警2021年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月07日16时59分联合发布，有效期至2021年08月08日16时59分。', '10384', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('569', '2025-07-16 21:27:42', '2021-06-23 18:41:39', '2021-06-24 18:37:00', '1', '【深圳市地质灾害气象风险预警2021年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年06月23日18时37分联合发布，有效期至2021年06月24日18时37分。', '9988', '黄色', '我市宝安区、龙岗区、龙华区、光明区', '发布', '市规划和自然资源局|市气象局', '23.92');
INSERT INTO `meteorologicaldisaster` VALUES ('570', '2025-07-16 21:27:42', '2021-07-21 13:16:19', '2021-07-22 13:09:00', '1', '【深圳市地质灾害气象风险预警2021年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月21日13时24分联合发布，有效期至07月22日13时24分。', '10163', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '23.88');
INSERT INTO `meteorologicaldisaster` VALUES ('571', '2025-07-16 21:27:42', '2021-09-14 14:51:57', '2021-09-15 14:50:00', '1', '【深圳市地质灾害气象风险预警2021年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年09月14日14时50分联合发布，有效期至2021年09月15日14时50分。', '10603', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('572', '2025-07-16 21:27:42', '2021-09-14 14:51:57', '2021-09-15 14:50:00', '1', '【深圳市地质灾害气象风险预警2021年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年09月14日14时50分联合发布，有效期至2021年09月15日14时50分。', '10592', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('573', '2025-07-16 21:27:42', '2021-08-05 19:55:00', null, '0', '全市取消地质灾害预警', '10352', '未知', '未知', '取消', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('574', '2025-07-16 21:27:42', '2021-07-21 13:16:19', '2021-07-22 13:09:00', '1', '【深圳市地质灾害气象风险预警2021年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月21日13时24分联合发布，有效期至07月22日13时24分。', '10169', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '23.88');
INSERT INTO `meteorologicaldisaster` VALUES ('575', '2025-07-16 21:27:42', '2021-08-07 17:33:27', '2021-08-08 17:32:00', '1', '【深圳市地质灾害气象风险预警2021年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月07日17时32分联合发布，有效期至2021年08月08日17时32分。', '10389', '黄色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('576', '2025-07-16 21:27:42', '2021-08-07 17:33:27', '2021-08-08 17:32:00', '1', '【深圳市地质灾害气象风险预警2021年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市全市陆域、深汕特别区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月07日17时32分联合发布，有效期至2021年08月08日17时32分。', '10387', '黄色', '我市全市陆域、深汕特别区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('577', '2025-07-16 21:27:42', '2021-07-21 09:43:24', '2021-07-22 09:41:00', '1', '【深圳市地质灾害气象风险预警2021年第13号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、盐田区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月21日09时55分联合发布，有效期至07月22日09时55分。', '10159', '黄色', '我市罗湖区、盐田区、龙岗区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('578', '2025-07-16 21:27:42', '2021-07-21 13:16:19', '2021-07-22 13:09:00', '1', '【深圳市地质灾害气象风险预警2021年第14号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月21日13时24分联合发布，有效期至07月22日13时24分。', '10168', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '23.88');
INSERT INTO `meteorologicaldisaster` VALUES ('579', '2025-07-16 21:27:42', '2021-07-19 12:24:00', '2021-07-20 12:22:00', '1', '【深圳市地质灾害气象风险预警2021年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月19日12时22分联合发布，有效期至2021年07月20日12时22分。', '10127', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('580', '2025-07-16 21:27:42', '2021-07-22 07:59:15', '2021-07-23 07:57:00', '1', '【深圳市地质灾害气象风险预警2021年第15号】根据目前降雨情况，结合我市地质环境条件，现对我市坪山区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月22日07时59分联合发布，有效期至07月23日07时59分。', '10167', '黄色', '我市坪山区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('581', '2025-07-16 21:27:42', '2021-08-06 01:11:11', '2021-08-07 01:10:00', '1', '【深圳市地质灾害气象风险预警2021年第22号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区、南山区、宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月06日01时10分联合发布，有效期至2021年08月07日01时10分。', '10359', '黄色', '我市福田区、罗湖区、南山区、宝安区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('582', '2025-07-16 21:27:42', '2021-06-24 13:44:02', '2021-06-25 13:41:00', '1', '【深圳市地质灾害气象风险预警2021年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年06月24日13时41分联合发布，有效期至06月25日13时41分。', '10005', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('583', '2025-07-16 21:27:42', '2021-08-04 19:57:42', '2021-08-05 19:55:00', '1', '【深圳市地质灾害气象风险预警2021年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月04日19时55分联合发布，有效期至2021年08月05日19时55分。', '10341', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('584', '2025-07-16 21:27:42', '2021-08-04 19:52:19', '2021-08-05 19:40:00', '1', '【深圳市地质灾害气象风险预警2021年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月04日19时40分联合发布，有效期至2021年08月05日19时40分。', '10340', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '23.79');
INSERT INTO `meteorologicaldisaster` VALUES ('585', '2025-07-16 21:27:42', '2021-09-14 13:37:10', '2021-09-15 13:36:00', '1', '【深圳市地质灾害气象风险预警2021年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年09月14日13时36分联合发布，有效期至2021年09月15日13时36分。', '10585', '黄色', '我市宝安区、龙岗区', '发布', '市规划和自然资源局|市气象局', '23.98');
INSERT INTO `meteorologicaldisaster` VALUES ('586', '2025-07-16 21:27:42', '2021-08-04 19:57:42', '2021-08-05 19:55:00', '1', '【深圳市地质灾害气象风险预警2021年第21号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月04日19时55分联合发布，有效期至2021年08月05日19时55分。', '10351', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '23.96');
INSERT INTO `meteorologicaldisaster` VALUES ('587', '2025-07-16 21:27:42', '2021-06-22 07:48:01', '2021-06-23 07:44:00', '1', '【深圳市地质灾害气象风险预警2021年第5号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年06月22日07时44分联合发布，有效期至2021年06月23日07时44分。', '9974', '黄色', '我市福田区、罗湖区', '发布', '市规划和自然资源局|市气象局', '23.93');
INSERT INTO `meteorologicaldisaster` VALUES ('588', '2025-07-16 21:27:42', '2021-09-14 14:51:57', '2021-09-15 14:50:00', '1', '【深圳市地质灾害气象风险预警2021年第31号】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年09月14日14时50分联合发布，有效期至2021年09月15日14时50分。', '10604', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('589', '2025-07-16 21:27:42', '2021-07-20 12:11:10', '2021-07-21 12:06:00', '1', '【深圳市地质灾害气象风险预警2021年第10号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月20日12时22分联合发布，有效期至2021年07月21日12时22分。', '10138', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '23.91');
INSERT INTO `meteorologicaldisaster` VALUES ('590', '2025-07-16 21:27:42', '2021-08-07 14:32:53', '2021-08-08 14:31:00', '1', '【深圳市地质灾害气象风险预警2021年第24号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年08月07日14时31分联合发布，有效期至2021年08月08日14时31分。', '10378', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('591', '2025-07-16 21:27:42', '2021-07-22 09:55:48', '2021-07-23 09:46:00', '1', '【深圳市地质灾害气象风险预警2021年第16号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年07月22日09时55分联合发布，有效期至07月23日09时55分。', '10171', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '23.84');
INSERT INTO `meteorologicaldisaster` VALUES ('592', '2025-07-16 21:27:42', '2021-06-24 13:44:02', '2021-06-25 13:41:00', '1', '【深圳市地质灾害气象风险预警2021年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年06月24日13时41分联合发布，有效期至06月25日13时41分。', '10007', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '23.95');
INSERT INTO `meteorologicaldisaster` VALUES ('593', '2025-07-16 21:27:42', '2021-06-22 07:41:40', '2021-06-23 07:40:00', '1', '【深圳市地质灾害气象风险预警2021年第4号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区、龙岗区、南山区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和自然资源局与市气象局2021年06月22日07时00分联合发布，有效期至2021年06月23日07时00分。', '9973', '黄色', '我市宝安区、光明区、龙岗区、南山区、龙华区', '发布', '市规划和自然资源局|市气象局', '23.97');
INSERT INTO `meteorologicaldisaster` VALUES ('594', '2025-07-16 21:27:42', '2021-05-04 20:40:00', '2021-05-05 20:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2021年5月4日20时40分联合发布，有效期至2021年5月5日20时40分', '10321', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('595', '2025-07-16 21:27:42', '2020-10-01 18:30:36', '2020-10-01 18:30:36', '1', null, '10301', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('596', '2025-07-16 21:27:42', '2020-09-30 18:30:00', '2020-10-01 18:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月30日18时30分联合发布，有效期至2020年10月1日18时30分', '10283', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('597', '2025-07-16 21:27:42', '2020-09-30 18:15:00', '2020-10-01 18:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区、大鹏新区、坪山区、深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月30日18时15分联合发布，有效期至2020年10月1日18时15分', '10282', '黄色', '我市龙华区、大鹏新区、坪山区、深汕合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('598', '2025-07-16 21:27:42', '2020-09-30 18:15:00', '2020-10-01 18:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华区、大鹏新区、坪山区、深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月30日18时15分联合发布，有效期至2020年10月1日18时15分', '10281', '黄色', '我市宝安区、龙岗区、龙华区、大鹏新区、坪山区、深汕合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('599', '2025-07-16 21:27:42', '2020-09-30 17:35:00', '2020-10-01 17:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月30日17时35分联合发布，有效期至2020年10月1日17时35分', '10262', '黄色', '我市宝安区、龙华区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('600', '2025-07-16 21:27:42', '2020-09-30 17:30:00', '2020-10-01 17:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月30日17时30分联合发布，有效期至2020年10月1日17时30分', '10261', '黄色', '我市宝安区、龙华区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('601', '2025-07-16 21:27:42', '2020-09-16 14:25:53', '2020-09-16 14:25:53', '1', null, '10241', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('602', '2025-07-16 21:27:42', '2020-09-15 14:25:00', '2020-09-16 14:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月15日14时25分联合发布，有效期至2020年9月16日14时25分', '10222', '黄色', '我市龙岗区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('603', '2025-07-16 21:27:42', '2020-09-15 13:50:00', '2020-09-16 13:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区、罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月15日13时50分联合发布，有效期至2020年9月16日13时50分', '10221', '黄色', '我市宝安区、光明区、罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('604', '2025-07-16 21:27:42', '2020-09-12 18:55:00', '2020-09-13 18:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月12日18时55分联合发布，有效期至2020年9月13日18时55分', '10201', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('605', '2025-07-16 21:27:42', '2020-09-12 16:50:00', '2020-09-13 16:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月12日16时50分联合发布，有效期至2020年9月13日16时50分', '10181', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('606', '2025-07-16 21:27:42', '2020-09-05 12:00:00', '2020-09-06 12:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年9月5日12时0分联合发布，有效期至2020年9月6日12时0分', '10161', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('607', '2025-07-16 21:27:42', '2020-08-19 11:40:00', '2020-08-20 11:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年8月19日11时40分联合发布，有效期至2020年8月20日11时40分', '10141', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('608', '2025-07-16 21:27:42', '2020-08-19 07:00:00', '2020-08-20 07:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙华区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年8月19日7时0分联合发布，有效期至2020年8月20日7时0分', '10121', '黄色', '我市龙华区、盐田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('609', '2025-07-16 21:27:42', '2020-08-19 05:15:00', '2020-08-20 05:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年8月19日5时15分联合发布，有效期至2020年8月20日5时15分', '10101', '黄色', '我市龙岗区、大鹏新区、坪山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('610', '2025-07-16 21:27:42', '2020-08-05 22:50:00', '2020-08-06 22:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年8月5日22时50分联合发布，有效期至2020年8月6日22时50分', '10082', '黄色', '我市龙岗区、罗湖区、盐田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('611', '2025-07-16 21:27:42', '2020-08-05 22:35:00', '2020-08-06 22:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年8月5日22时35分联合发布，有效期至2020年8月6日22时35分', '10081', '黄色', '我市龙岗区、罗湖区、盐田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('612', '2025-07-16 21:27:42', '2020-06-11 01:10:50', '2020-06-11 01:10:50', '1', null, '10061', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('613', '2025-07-16 21:27:42', '2020-06-10 01:10:00', '2020-06-11 01:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市深汕特别合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月10日1时05分联合发布，有效期至2020年6月11日1时05分', '10041', '黄色', '我市深汕特别合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('614', '2025-07-16 21:27:42', '2020-06-09 09:55:00', '2020-06-10 09:55:00', '1', '  【深圳市地质灾害气象风险分区预警】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月9日9时55分联合发布，有效期至2020年6月10日9时55分', '10021', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('615', '2025-07-16 21:27:42', '2020-06-09 08:55:00', '2020-06-10 08:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月9日8时55分联合发布，有效期至2020年6月10日8时55分', '10001', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('616', '2025-07-16 21:27:42', '2020-06-09 01:05:00', '2020-06-10 01:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月9日1时5分联合发布，有效期至2020年6月10日1时5分', '9981', '黄色', '我市深汕合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('617', '2025-07-16 21:27:42', '2020-06-08 13:05:00', '2020-06-09 13:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月8日13时5分联合发布，有效期至2020年6月9日13时5分', '9961', '黄色', '我市龙岗区、坪山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('618', '2025-07-16 21:27:42', '2020-06-08 11:15:00', '2020-06-09 11:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月8日11时15分联合发布，有效期至2020年6月9日11时15分', '9941', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('619', '2025-07-16 21:27:42', '2020-06-08 09:55:00', '2020-06-09 09:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月8日9时55分联合发布，有效期至2020年6月9日9时55分', '9921', '黄色', '我市盐田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('620', '2025-07-16 21:27:42', '2020-06-08 08:30:00', '2020-06-09 08:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月8日8时30分联合发布，有效期至2020年6月9日8时30分', '9901', '橙色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('621', '2025-07-16 21:27:42', '2020-06-08 06:05:00', '2020-06-09 06:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月8日6时5分联合发布，有效期至2020年6月9日6时5分', '9881', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('622', '2025-07-16 21:27:42', '2020-06-08 00:10:00', '2020-06-09 00:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市深汕合作区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月8日0时10分联合发布，有效期至2020年6月9日0时10分', '9861', '橙色', '我市深汕合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('623', '2025-07-16 21:27:42', '2020-06-07 09:45:00', '2020-06-08 09:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月7日9时45分联合发布，有效期至2020年6月8日9时45分', '9844', '黄色', '我市盐田区、坪山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('624', '2025-07-16 21:27:42', '2020-06-07 08:35:00', '2020-06-08 08:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月7日8时35分联合发布，有效期至2020年6月8日8时35分', '9843', '橙色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('625', '2025-07-16 21:27:42', '2020-06-07 05:45:00', '2020-06-08 05:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月7日5时45分联合发布，有效期至2020年6月8日5时45分', '9842', '黄色', '我市深汕合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('626', '2025-07-16 21:27:42', '2020-06-07 04:15:00', '2020-06-08 04:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年6月7日4时15分联合发布，有效期至2020年6月8日4时15分', '9841', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('627', '2025-07-16 21:27:42', '2020-05-23 00:20:33', '2020-05-23 00:20:33', '1', null, '9821', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('628', '2025-07-16 21:27:42', '2020-05-22 00:20:00', '2020-05-23 00:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2020年5月22日0时20分联合发布，有效期至2020年5月23日0时20分', '9801', '黄色', '我市深汕合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('629', '2025-07-16 21:27:42', '2019-07-10 13:15:00', '2019-07-11 13:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年7月10日13时15分联合发布，有效期至2019年7月11日13时15分', '9441', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('630', '2025-07-16 21:27:42', '2013-08-31 08:05:00', '2013-09-01 08:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、南山区、福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月31日8时5分联合发布，有效期至2013年9月1日8时5分。', '5104', '黄色', '我市龙岗区、罗湖区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('631', '2025-07-16 21:27:42', '2016-05-20 23:40:00', '2016-05-21 23:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日23时30分联合发布，有效期至2016年5月21日23时40分。', '6541', '黄色', '我市光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('632', '2025-07-16 21:27:42', '2019-05-22 09:19:43', '2019-05-22 09:19:43', '1', null, '9001', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('633', '2025-07-16 21:27:42', '2016-05-20 21:30:00', '2016-05-21 21:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日21时30分联合发布，有效期至2016年5月21日21时30分。', '6521', '黄色', '我市罗湖区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('634', '2025-07-16 21:27:42', '2019-04-19 17:50:00', '2019-04-20 17:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、大鹏新区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年4月19日17时50分联合发布，有效期至2019年4月20日17时50分', '8921', '黄色', '我市宝安区、龙华区、大鹏新区、光明区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('635', '2025-07-16 21:27:42', '2018-09-01 17:05:00', '2018-09-02 17:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月01日17时05分联合发布，有效期至2018年09月02日17时05分。', '8762', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('636', '2025-07-16 21:27:42', '2015-08-14 18:00:00', '2015-08-15 18:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月14日18时0分联合发布，有效期至2015年8月15日18时0分。', '6121', '黄色', '我市龙岗区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('637', '2025-07-16 21:27:42', '2019-07-10 09:15:00', '2019-07-11 09:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年7月10日9时15分联合发布，有效期至2019年7月11日9时15分', '9401', '黄色', '我市龙岗区、坪山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('638', '2025-07-16 21:27:42', '2013-05-27 11:30:22', '2013-05-27 11:30:22', '1', null, '4541', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('639', '2025-07-16 21:27:42', '2018-09-17 18:30:00', '2018-09-18 18:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月17日18时30分联合发布，有效期至2018年09月18日18时30分。', '8881', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('640', '2025-07-16 21:27:42', '2018-09-16 14:20:00', '2018-09-17 14:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月16日14时20分联合发布，有效期至2018年09月17日14时20分。', '8841', '橙色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('641', '2025-07-16 21:27:42', '2018-08-28 18:00:00', '2018-08-29 18:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月28日18时00分联合发布，有效期至2018年08月29日18时00分。', '8621', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('642', '2025-07-16 21:27:42', '2013-08-31 07:30:00', '2013-09-01 07:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、南山区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月31日7时30分联合发布，有效期至2013年9月1日7时30分。', '5103', '黄色', '我市龙岗区、罗湖区、南山区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('643', '2025-07-16 21:27:42', '2019-05-28 06:35:03', '2019-05-28 06:35:03', '1', null, '9101', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('644', '2025-07-16 21:27:42', '2013-08-31 07:50:56', '2013-08-31 07:50:56', '1', null, '5102', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('645', '2025-07-16 21:27:42', '2019-06-12 18:05:54', '2019-06-12 18:05:54', '1', null, '9261', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('646', '2025-07-16 21:27:42', '2018-09-01 16:55:00', '2018-09-02 16:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月01日16时50分联合发布，有效期至2018年09月02日16时50分。', '8761', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('647', '2025-07-16 21:27:42', '2018-09-18 18:30:25', '2018-09-18 18:30:25', '1', null, '8901', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('648', '2025-07-16 21:27:42', '2015-07-25 10:45:00', '2015-07-27 10:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、盐田区、南山区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局7月25日10时50分联合发布，有效期至2015年7月26日10时50分;', '6101', '黄色', '我市宝安区、龙岗区、龙华新区、盐田区、南山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '48');
INSERT INTO `meteorologicaldisaster` VALUES ('649', '2025-07-16 21:27:42', '2013-05-26 11:30:00', '2013-05-27 11:30:00', '1', '根据目前降雨情况，结合我市地质环境条件，现对宝安区、龙华新区、南山区发布地质灾害气象风险预警。有效时间为2013年5月26日11时30分至2013年5月27日11时30分。请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月26日11时30分联合发布。', '4521', '未知', '宝安区、龙华新区、南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('650', '2025-07-16 21:27:42', '2018-09-01 17:25:00', '2018-09-02 17:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月01日17时25分联合发布，有效期至2018年09月02日17时25分。', '8764', '橙色', '我市大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('651', '2025-07-16 21:27:42', '2017-06-16 05:30:00', '2017-06-17 05:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙华区、盐田区、南山区、大鹏新区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月16日05时30分联合发布，有效期至2017年06月17日05时30分。', '7581', '黄色', '我市罗湖区、龙华区、盐田区、南山区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('652', '2025-07-16 21:27:42', '2018-08-29 08:15:00', '2018-08-30 08:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月29日08时15分联合发布，有效期至2018年08月30日08时15分。', '8681', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('653', '2025-07-16 21:27:42', '2017-07-03 11:25:00', '2017-07-04 11:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月03日11时25分联合发布，有效期至2017年07月04日11时25分。', '7801', '黄色', '我市龙岗区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('654', '2025-07-16 21:27:42', '2015-07-24 09:35:00', '2015-07-25 09:35:00', '1', '  【深圳市地质灾害气象风险预警(2015年第13号)】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局7月24日9时35分联合发布，有效期至2015年7月25日9时35分。', '6063', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('655', '2025-07-16 21:27:42', '2017-06-15 11:15:01', '2017-06-15 11:15:01', '1', null, '7561', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('656', '2025-07-16 21:27:42', '2018-08-18 09:15:00', '2018-08-19 09:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月18日09时15分联合发布，有效期至2018年08月19日09时15分。', '8521', '黄色', '我市龙岗区、罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('657', '2025-07-16 21:27:42', '2017-06-14 11:15:00', '2017-06-15 11:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、坪山新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月14日11时15分联合发布，有效期至2017年06月15日11时15分。', '7542', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('658', '2025-07-16 21:27:42', '2013-08-31 07:00:56', '2013-08-31 07:50:00', '1', null, '5101', '未知', '未知', '发布', '未知', '0.82');
INSERT INTO `meteorologicaldisaster` VALUES ('659', '2025-07-16 21:27:42', '2016-05-22 05:10:07', '2016-05-22 07:00:00', '1', null, '6681', '未知', '未知', '发布', '未知', '1.83');
INSERT INTO `meteorologicaldisaster` VALUES ('660', '2025-07-16 21:27:42', '2015-05-22 15:55:48', '2015-05-22 15:55:48', '1', null, '5881', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('661', '2025-07-16 21:27:42', '2012-07-26 09:05:30', '2012-07-27 08:50:00', '1', null, '4241', '未知', '未知', '发布', '未知', '23.74');
INSERT INTO `meteorologicaldisaster` VALUES ('662', '2025-07-16 21:27:42', '2017-09-02 09:40:57', '2017-09-02 09:40:57', '1', null, '8141', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('663', '2025-07-16 21:27:42', '2013-08-03 09:55:00', '2013-08-04 10:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月3日9时55分联合发布，有效期至2013年8月4日10时00分。', '4781', '黄色', '我市罗湖区', '发布', '市规划和国土资源委员会|市气象局', '24.08');
INSERT INTO `meteorologicaldisaster` VALUES ('664', '2025-07-16 21:27:42', '2013-05-24 09:00:19', '2013-05-24 09:00:19', '1', null, '4501', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('665', '2025-07-16 21:27:42', '2016-06-09 13:05:00', '2016-06-10 13:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年06月09日13时05分联合发布，有效期至2016年06月10日13时05分。', '6881', '黄色', '我市宝安区、南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('666', '2025-07-16 21:27:42', '2013-08-30 07:50:00', '2013-08-31 07:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、南山区、福田区、光明新区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月30日7时50分联合发布，有效期至2013年8月31日7时50分。宝安区、龙华新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月30日7时50分联合发布，有效期至2013年8月31日7时50分;', '5081', '橙色', '我市龙岗区、罗湖区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('667', '2025-07-16 21:27:42', '2016-10-23 13:40:43', '2016-10-23 13:40:43', '1', null, '7421', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('668', '2025-07-16 21:27:42', '2013-08-30 06:55:00', '2013-08-31 07:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、罗湖区、龙华新区、南山区、福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月30日6时45分联合发布，有效期至2013年8月31日6时45分。', '5061', '黄色', '我市宝安区、龙岗区、罗湖区、龙华新区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24.08');
INSERT INTO `meteorologicaldisaster` VALUES ('669', '2025-07-16 21:27:42', '2016-08-03 08:05:53', '2016-08-03 08:05:53', '1', null, '6981', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('670', '2025-07-16 21:27:42', '2019-05-27 06:35:00', '2019-05-28 06:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年5月27日6时35分联合发布，有效期至2019年5月28日6时35分', '9081', '黄色', '我市福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('671', '2025-07-16 21:27:42', '2014-05-23 11:15:00', '2014-05-24 11:15:00', '1', '  【深圳市地质灾害气象风险预警【2014】23号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月23日11时15分联合发布，有效期至2014年5月24日11时15分。', '5681', '黄色', '我市宝安区、龙岗区、龙华新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('672', '2025-07-16 21:27:42', '2016-05-21 07:00:00', '2016-05-22 07:00:00', '1', '  【深圳市地质灾害气象风险预警（2016年第16号）】根据目前降雨情况，结合我市地质环境条件，现对我市龙华新区、盐田区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日7时00分联合发布，有效期至2016年5月22日7时00分;', '6642', '黄色', '我市龙华新区、盐田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('673', '2025-07-16 21:27:42', '2016-05-21 05:35:00', '2016-05-22 05:35:00', '1', '  【深圳市地质灾害气象风险预警（2016年第15号）】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、南山区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日5时35分联合发布，有效期至2016年5月22日5时35分。', '6621', '橙色', '我市罗湖区、南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('674', '2025-07-16 21:27:42', '2016-05-20 23:50:00', '2016-05-21 23:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日23时50分联合发布，有效期至2016年5月21日23时50分。', '6542', '黄色', '我市福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('675', '2025-07-16 21:27:42', '2017-09-04 09:50:00', '2017-09-05 09:50:00', '1', '  【深圳市地质灾害气象风险预警2017年第29号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年09月04日09时50分联合发布，有效期至2017年09月05日09时50分。', '8181', '黄色', '我市宝安区、南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('676', '2025-07-16 21:27:42', '2016-08-02 08:05:00', '2016-08-03 08:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年08月02日08时05分联合发布，有效期至2016年08月03日08时05分。', '6961', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('677', '2025-07-16 21:27:42', '2013-05-23 08:55:00', '2013-05-24 09:00:00', '1', '  根据目前降雨情况，结合我市地质环境条件，现对大鹏新区发布地质灾害预警。有效时间为2013年5月23日9时0分至2013年5月24日9时0分。请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月23日9时0分联合发布。', '4481', '未知', '大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24.08');
INSERT INTO `meteorologicaldisaster` VALUES ('678', '2025-07-16 21:27:42', '2019-05-28 11:05:00', '2019-05-29 11:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、盐田区、大鹏新区、福田区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年5月28日11时5分联合发布，有效期至2019年5月29日11时5分', '9121', '黄色', '我市宝安区、盐田区、大鹏新区、福田区、坪山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('679', '2025-07-16 21:27:42', '2013-08-30 04:30:00', '2013-08-31 04:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、罗湖区、南山区发布地质灾害气象风险三级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月30日5时30分联合发布，有效期至2013年8月31日5时30分。', '5041', '黄色', '我市宝安区、龙岗区、罗湖区、南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('680', '2025-07-16 21:27:42', '2018-06-06 10:25:00', '2018-06-07 10:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年06月06日10时25分联合发布，有效期至2018年06月07日10时25分。', '8321', '黄色', '我市宝安区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('681', '2025-07-16 21:27:42', '2015-10-08 11:00:06', '2015-10-08 11:00:06', '1', null, '6281', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('682', '2025-07-16 21:27:42', '2012-07-27 13:01:03', '2012-07-27 13:01:03', '1', null, '4301', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('683', '2025-07-16 21:27:42', '2017-07-17 16:40:00', '2017-07-18 16:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月17日16时40分联合发布，有效期至2017年07月18日16时40分。', '7841', '黄色', '我市大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('684', '2025-07-16 21:27:42', '2017-08-28 08:05:00', '2017-08-29 08:05:00', '1', '  【深圳市地质灾害气象风险预警2017年第26号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、南山区、福田区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年08月28日08时10分联合发布，有效期至2017年08月29日08时10分。', '8101', '黄色', '我市宝安区、龙华区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('685', '2025-07-16 21:27:42', '2014-05-13 08:10:00', '2014-05-14 08:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月13日8时5分联合发布，有效期至2014年5月14日8时5分。', '5482', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('686', '2025-07-16 21:27:42', '2018-08-28 16:15:00', '2018-08-29 16:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月28日16时15分联合发布，有效期至2018年08月29日16时15分。', '8601', '黄色', '我市盐田区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('687', '2025-07-16 21:27:42', '2017-07-17 21:20:00', '2017-07-18 21:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对宝安区、龙岗区、福田区、南山区、罗湖区、盐田区、龙华区、光明新区等8个区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月17日21时20分联合发布，有效期至2017年07月18日21时20分。', '7861', '黄色', '宝安区、龙岗区、福田区、南山区、罗湖区、盐田区、龙华区、光明新区等8个区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('688', '2025-07-16 21:27:42', '2013-07-30 11:47:53', '2013-07-30 11:47:53', '1', null, '4761', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('689', '2025-07-16 21:27:42', '2014-05-12 07:35:00', '2014-05-13 07:35:00', '1', '  【深圳市地质灾害气象风险预警（2014）14号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月12日8时10分联合发布，有效期至2014年5月13日8时10分。', '5461', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('690', '2025-07-16 21:27:42', '2016-10-22 13:20:41', '2016-10-22 13:20:41', '1', null, '7401', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('691', '2025-07-16 21:27:42', '2012-07-25 13:15:45', '2012-07-26 12:50:00', '1', null, '4221', '未知', '未知', '发布', '未知', '23.57');
INSERT INTO `meteorologicaldisaster` VALUES ('692', '2025-07-16 21:27:42', '2012-06-21 16:07:36', '2012-06-22 16:30:00', '1', null, '4061', '未知', '未知', '发布', '未知', '24.37');
INSERT INTO `meteorologicaldisaster` VALUES ('693', '2025-07-16 21:27:42', '2013-08-24 10:30:38', '2013-08-24 10:30:38', '1', null, '5021', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('694', '2025-07-16 21:27:42', '2017-06-19 18:30:11', '2017-06-19 18:30:11', '1', null, '7721', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('695', '2025-07-16 21:27:42', '2013-05-22 08:55:00', '2013-05-23 08:55:00', '1', '  根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害预警。有效时间为2013年5月22日8时55分至2013年5月23日8时55分。请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月22日8时55分联合发布。', '4462', '未知', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('696', '2025-07-16 21:27:42', '2014-05-09 07:30:00', '2014-05-10 07:30:00', '1', '  【深圳市地质灾害气象风险预警（2014）09号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、龙华新区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月9日7时30分联合发布，有效期至2014年5月10日7时30分。', '5381', '黄色', '我市龙岗区、罗湖区、龙华新区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('697', '2025-07-16 21:27:42', '2013-08-23 10:30:00', '2013-08-24 10:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、南山区、大鹏新区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月23日10时30分联合发布，有效期至2013年8月24日10时30分。', '5001', '黄色', '我市龙岗区、罗湖区、南山区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('698', '2025-07-16 21:27:42', '2016-07-10 00:30:00', '2016-07-11 00:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年07月10日00时30分联合发布，有效期至2016年07月11日00时30分。', '6921', '黄色', '我市宝安区、南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('699', '2025-07-16 21:27:42', '2017-07-18 21:40:00', '2017-07-19 21:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、南山区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月18日21时40分联合发布，有效期至2017年07月19日21时40分。', '7961', '黄色', '我市宝安区、龙华区、南山区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('700', '2025-07-16 21:27:42', '2019-06-11 18:05:00', '2019-06-12 18:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年6月11日18时5分联合发布，有效期至2019年6月12日18时5分', '9241', '黄色', '我市罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('701', '2025-07-16 21:27:42', '2014-05-11 08:00:00', '2014-05-12 08:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月11日8时5分联合发布，有效期至2014年5月12日8时5分。龙岗区、罗湖区、龙华新区、盐田区、南山区、大鹏新区、福田区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月11日8时5分联合发布，有效期至2014年5月12日8时5分;', '5441', '橙色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('702', '2025-07-16 21:27:42', '2019-05-24 15:51:18', '2019-05-24 15:51:18', '1', null, '9041', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('703', '2025-07-16 21:27:42', '2017-07-18 09:10:00', '2017-07-19 09:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月18日09时10分联合发布，有效期至2017年07月19日09时10分。', '7881', '橙色', '我市龙岗区、罗湖区、盐田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('704', '2025-07-16 21:27:42', '2015-07-24 07:05:00', '2015-07-25 07:05:00', '1', '  【深圳市地质灾害气象风险预警（2015年11号）】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局7月24日7时5分联合发布，有效期至2015年7月25日7时5分。', '6041', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('705', '2025-07-16 21:27:42', '2013-08-20 10:30:33', '2013-08-20 10:30:33', '1', null, '4981', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('706', '2025-07-16 21:27:42', '2017-06-14 11:10:00', '2017-06-15 11:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、坪山新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月14日11时10分联合发布，有效期至2017年06月15日11时10分。', '7541', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('707', '2025-07-16 21:27:42', '2019-08-27 01:30:06', '2019-08-27 01:30:06', '1', null, '9781', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('708', '2025-07-16 21:27:42', '2015-05-24 15:10:00', '2015-05-25 15:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月24日15时10分联合发布，有效期至2015年5月25日15时10分。（更正：刚刚对宝安、龙华、南山、大鹏、光明错发黄色预警，现于更正）', '5965', '黄色', '我市龙岗区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('709', '2025-07-16 21:27:42', '2013-07-26 10:40:00', '2013-07-27 10:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局7月26日10时40分联合发布，有效期至2013年7月27日10时40分。', '4741', '黄色', '我市龙岗区、罗湖区、盐田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('710', '2025-07-16 21:27:42', '2017-07-18 21:20:00', '2017-07-19 21:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、南山区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月18日21时20分联合发布，有效期至2017年07月19日21时20分。', '7941', '黄色', '我市宝安区、龙华区、南山区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('711', '2025-07-16 21:27:42', '2015-05-24 15:10:34', '2015-05-24 15:10:34', '1', null, '5963', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('712', '2025-07-16 21:27:42', '2016-05-20 22:20:00', '2016-05-21 22:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日22时20分联合发布，有效期至2016年5月21日22时20分。', '6523', '黄色', '我市罗湖区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('713', '2025-07-16 21:27:42', '2013-05-22 09:00:00', '2013-05-23 09:00:00', '1', '  根据目前降雨情况，结合我市地质环境条件，现对宝安区、龙岗区、龙华新区、盐田区、大鹏新区、坪山新区发布地质灾害预警。有效时间为2013年5月22日9时0分至2013年5月23日9时0分。请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月22日9时0分联合发布。', '4461', '未知', '宝安区、龙岗区、龙华新区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('714', '2025-07-16 21:27:42', '2016-08-10 10:05:00', '2016-08-11 10:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年08月10日10时05分联合发布，有效期至2016年08月11日10时05分。', '7141', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('715', '2025-07-16 21:27:42', '2013-08-19 10:15:00', '2013-08-20 10:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月19日10时30分联合发布，有效期至2013年8月20日10时30分。', '4961', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24.25');
INSERT INTO `meteorologicaldisaster` VALUES ('716', '2025-07-16 21:27:42', '2015-05-24 14:55:34', '2015-05-24 15:10:00', '1', null, '5961', '未知', '未知', '发布', '未知', '0.24');
INSERT INTO `meteorologicaldisaster` VALUES ('717', '2025-07-16 21:27:42', '2018-06-06 13:40:00', '2018-06-07 13:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年06月06日13时40分联合发布，有效期至2018年06月07日13时40分。', '8361', '黄色', '我市龙岗区、罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('718', '2025-07-16 21:27:42', '2013-08-18 10:30:00', '2013-08-19 10:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月18日10时30分联合发布，有效期至2013年8月19日10时30分。', '4941', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('719', '2025-07-16 21:27:42', '2017-06-20 09:35:00', '2017-06-21 09:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月20日09时35分联合发布，有效期至2017年06月21日09时35分。', '7761', '黄色', '我市福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('720', '2025-07-16 21:27:42', '2013-06-25 19:15:49', '2013-06-27 19:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、大鹏新区、光明新区、罗湖区、南山区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局6月25日19时15分联合发布，有效期至2013年6月26日19时15分。', '4702', '黄色', '我市宝安区、龙岗区、大鹏新区、光明新区、罗湖区、南山区', '发布', '市规划和国土资源委员会|市气象局', '47.82');
INSERT INTO `meteorologicaldisaster` VALUES ('721', '2025-07-16 21:27:42', '2017-08-27 08:10:00', '2017-08-28 08:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年08月27日08时10分联合发布，有效期至2017年08月28日08时10分。', '8061', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('722', '2025-07-16 21:27:42', '2013-08-18 07:30:24', '2013-08-18 07:30:24', '1', null, '4921', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('723', '2025-07-16 21:27:42', '2017-10-17 22:59:54', '2017-10-17 22:59:54', '1', null, '8301', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('724', '2025-07-16 21:27:42', '2013-06-24 06:00:00', '2013-06-25 06:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、罗湖区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局6月24日8时0分联合发布，有效期至2013年6月25日8时0分。', '4622', '黄色', '我市龙岗区、大鹏新区、罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('725', '2025-07-16 21:27:42', '2018-06-08 17:40:00', '2018-06-09 17:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年06月08日17时40分联合发布，有效期至2018年06月09日17时40分。', '8441', '黄色', '我市龙岗区、罗湖区、龙华区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('726', '2025-07-16 21:27:42', '2017-07-20 21:50:40', '2017-07-20 21:50:40', '1', null, '8041', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('727', '2025-07-16 21:27:42', '2018-06-09 18:10:00', '2018-06-10 18:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年06月09日18时10分联合发布，有效期至2018年06月10日18时10分。', '8481', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('728', '2025-07-16 21:27:42', '2018-06-08 05:35:00', '2018-06-09 05:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、盐田区、南山区、大鹏新区、福田区、光明新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年06月08日05时30分联合发布，有效期至2018年06月09日05时30分。', '8421', '黄色', '我市宝安区、盐田区、南山区、大鹏新区、福田区、光明新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('729', '2025-07-16 21:27:42', '2013-08-17 07:30:00', '2013-08-18 07:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月17日7时30分联合发布，有效期至2013年8月18日7时30分。', '4901', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('730', '2025-07-16 21:27:42', '2013-05-22 04:20:00', '2013-05-23 04:20:00', '1', '  根据目前降雨情况，结合我市地质环境条件，现对龙岗区、龙华新区、大鹏新区、坪山新区发布地质灾害预警。有效时间为2013年5月22日4时50分至2013年5月23日4时50分。请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月22日4时50分联合发布。', '4441', '未知', '龙岗区、龙华新区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('731', '2025-07-16 21:27:42', '2017-06-17 18:25:00', '2017-06-18 18:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月17日18时25分联合发布，有效期至2017年06月18日18时25分。', '7681', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('732', '2025-07-16 21:27:42', '2016-10-22 13:35:00', '2016-10-23 13:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年10月22日13时35分联合发布，有效期至2016年10月23日13时35分', '7402', '黄色', '我市龙岗区、罗湖区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('733', '2025-07-16 21:27:42', '2013-08-16 15:05:00', '2013-08-17 15:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、罗湖区、光明新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月16日15时50分联合发布，有效期至2013年8月17日15时50分。', '4881', '黄色', '我市宝安区、龙岗区、罗湖区、光明新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('734', '2025-07-16 21:27:42', '2017-10-16 23:00:00', '2017-10-17 23:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年10月16日23时00分联合发布，有效期至2017年10月17日23时00分。', '8281', '黄色', '我市龙岗区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('735', '2025-07-16 21:27:42', '2015-05-21 15:55:00', '2015-05-22 15:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日15时55分联合发布，有效期至2015年5月22日15时55分。', '5861', '黄色', '我市大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('736', '2025-07-16 21:27:42', '2013-08-16 08:30:00', '2013-08-17 08:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月16日8时30分联合发布，有效期至2013年8月17日8时30分。', '4862', '黄色', '我市龙岗区、罗湖区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('737', '2025-07-16 21:27:42', '2017-07-19 10:25:00', '2017-07-20 10:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对盐田区、罗湖区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月19日9时10分联合发布，有效期至2017年07月20日9时10分。', '7981', '黄色', '盐田区、罗湖区、龙岗区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('738', '2025-07-16 21:27:42', '2015-05-20 15:40:00', '2015-05-21 15:40:00', '1', '  【深圳市地质灾害气象风险预警2015年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、盐田区、大鹏新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日15时40分联合发布，有效期至2015年5月21日15时40分。', '5821', '黄色', '我市龙岗区、盐田区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('739', '2025-07-16 21:27:42', '2012-07-25 08:27:03', '2012-07-26 08:45:00', '1', null, '4181', '未知', '未知', '发布', '未知', '24.3');
INSERT INTO `meteorologicaldisaster` VALUES ('740', '2025-07-16 21:27:42', '2017-06-17 10:25:28', '2017-06-17 10:25:28', '1', null, '7641', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('741', '2025-07-16 21:27:42', '2013-08-16 07:50:00', '2013-08-17 07:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月16日7时50分联合发布，有效期至2013年8月17日7时50分。', '4861', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('742', '2025-07-16 21:27:42', '2016-05-24 05:35:13', '2016-05-24 05:35:13', '1', null, '6741', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('743', '2025-07-16 21:27:42', '2017-07-18 17:35:00', '2017-07-19 17:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月18日17时35分联合发布，有效期至2017年07月19日17时35分。', '7901', '黄色', '我市大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('744', '2025-07-16 21:27:42', '2016-05-28 14:25:00', '2016-05-29 14:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月28日14时25分联合发布，有效期至2016年5月29日14时25分。', '6762', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('745', '2025-07-16 21:27:42', '2013-04-22 15:15:00', '2013-04-23 15:15:00', '1', '  根据目前降雨情况，结合我市地质环境条件，现对宝安区、福田区、光明新区发布地质灾害预警。有效时间为2013年4月22日15时15分至2013年4月23日15时15分。;龙岗区、盐田区、大鹏新区、坪山新区发布地质灾害预警。有效时间为2013年4月22日15时15分至2013年4月23日15时15分。请各区政府、国土资源主管部门做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局4月22日15时15分联合发布。', '4404', '未知', '宝安区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('746', '2025-07-16 21:27:42', '2016-05-29 16:00:15', '2016-05-29 16:00:15', '1', null, '6781', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('747', '2025-07-16 21:27:42', '2016-08-03 11:30:00', '2016-08-04 11:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安、龙岗、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年08月03日11时30分联合发布，有效期至2016年08月04日11时30分。', '7001', '黄色', '我市宝安、龙岗、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('748', '2025-07-16 21:27:42', '2016-10-22 13:40:00', '2016-10-23 13:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年10月22日13时40分联合发布，有效期至2016年10月23日13时40分。', '7403', '黄色', '我市龙岗区、罗湖区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('749', '2025-07-16 21:27:42', '2014-07-07 12:50:00', '2014-07-08 12:50:00', '1', '  【深圳市地质灾害气象风险预警[2014]24号】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局7月7日12时50分联合发布，有效期至2014年7月8日12时50分。', '5721', '黄色', '我市罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('750', '2025-07-16 21:27:42', '2016-05-22 05:35:00', '2016-05-23 05:35:00', '1', '  【深圳市地质灾害气象风险预警2016年第17号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、罗湖区、南山区、大鹏新区、福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月22日5时10分联合发布，有效期至2016年5月23日5时10分。', '6701', '黄色', '我市宝安区、罗湖区、南山区、大鹏新区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('751', '2025-07-16 21:27:42', '2017-06-13 03:50:00', '2017-06-14 03:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月13日03时50分联合发布，有效期至2017年06月14日03时50分。', '7441', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('752', '2025-07-16 21:27:42', '2013-08-14 18:10:00', '2013-08-15 18:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月14日18时0分联合发布，有效期至2013年8月15日18时0分。', '4822', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('753', '2025-07-16 21:27:42', '2014-05-20 17:30:00', '2014-05-21 17:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、罗湖区、龙华新区、南山区、光明新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日17时30分联合发布，有效期至2014年5月21日17时30分。', '5621', '黄色', '我市宝安区、龙岗区、罗湖区、龙华新区、南山区、光明新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('754', '2025-07-16 21:27:42', '2016-08-04 08:25:03', '2016-08-04 11:30:00', '1', null, '7021', '未知', '未知', '发布', '未知', '3.08');
INSERT INTO `meteorologicaldisaster` VALUES ('755', '2025-07-16 21:27:42', '2017-06-13 11:10:00', '2017-06-14 11:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、福田区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月13日11时10分联合发布，有效期至2017年06月14日11时10分。', '7501', '橙色', '我市龙岗区、罗湖区、盐田区、福田区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('756', '2025-07-16 21:27:42', '2016-08-10 08:15:00', '2016-08-11 08:15:00', '1', '  【深圳市地质灾害气象风险预警2016年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、坪山新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年08月10日08时15分联合发布，有效期至2016年08月11日08时15分。', '7121', '黄色', '我市盐田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('757', '2025-07-16 21:27:42', '2016-10-18 15:50:00', '2016-10-19 15:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年10月18日15时50分联合发布，有效期至2016年10月19日15时50分。', '7261', '黄色', '我市罗湖区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('758', '2025-07-16 21:27:42', '2015-05-25 15:15:03', '2015-05-25 15:15:03', '1', null, '5981', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('759', '2025-07-16 21:27:42', '2016-08-27 23:00:00', '2016-08-28 23:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年08月27日00时00分联合发布，有效期至2016年08月28日23时00分。', '7221', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('760', '2025-07-16 21:27:42', '2016-08-10 06:40:00', '2016-08-11 06:40:00', '1', '  【深圳市地质灾害气象风险预警第28号】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年08月10日06时40分联合发布，有效期至2016年08月11日06时40分。', '7081', '黄色', '我市福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('761', '2025-07-16 21:27:42', '2016-08-11 07:05:26', '2016-08-11 10:05:00', '1', null, '7162', '未知', '未知', '发布', '未知', '2.99');
INSERT INTO `meteorologicaldisaster` VALUES ('762', '2025-07-16 21:27:42', '2014-05-23 08:00:00', '2014-05-24 08:00:00', '1', '  【深圳市地质灾害气象风险预警[2014]22号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月23日8时00分联合发布，有效期至2014年5月24日8时00分。', '5661', '黄色', '我市盐田区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('763', '2025-07-16 21:27:42', '2016-08-11 08:15:27', '2016-08-11 10:05:00', '1', null, '7181', '未知', '未知', '发布', '未知', '1.83');
INSERT INTO `meteorologicaldisaster` VALUES ('764', '2025-07-16 21:27:42', '2015-05-24 15:15:00', '2015-05-25 15:15:00', '1', '  【深圳市地质灾害气象风险预警2015年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月24日15时15分联合发布，有效期至2015年5月25日15时15分。5月24日14时55分联合发布，有效期至2015年5月25日15时10分。（更正：刚刚对宝安、龙华、南山、大鹏、光明错发黄色预警，现于更正）', '5966', '黄色', '我市龙岗区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('765', '2025-07-16 21:27:42', '2013-08-14 18:10:00', '2013-08-15 18:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月14日16时50分联合发布，有效期至2013年8月15日16时50分。', '4821', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('766', '2025-07-16 21:27:42', '2013-04-22 10:30:00', '2013-04-23 10:35:00', '1', '  根据目前降雨情况，结合我市地质环境条件，现对宝安区、光明新区、龙岗区、盐田区、大鹏新区、坪山新发布地质灾害预警。有效时间为2013年4月22日10时35分至2013年4月23日10时35分。请有关部门做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局4月22日10时35分联合发布。', '4403', '未知', '宝安区、光明新区、龙岗区、盐田区、大鹏新区、坪山新', '发布', '市规划和国土资源委员会|市气象局', '24.08');
INSERT INTO `meteorologicaldisaster` VALUES ('767', '2025-07-16 21:27:42', '2014-05-20 14:40:00', '2014-05-21 14:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日14时40分联合发布，有效期至2014年5月21日14时40分。', '5603', '黄色', '我市宝安区、龙岗区、龙华新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('768', '2025-07-16 21:27:42', '2013-08-03 10:05:00', '2013-08-04 10:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月3日10时25分联合发布，有效期至2013年8月4日10时25分。', '4782', '黄色', '我市龙岗区、罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('769', '2025-07-16 21:27:42', '2013-08-04 10:05:09', '2013-08-04 10:05:09', '1', null, '4801', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('770', '2025-07-16 21:27:42', '2014-05-24 11:15:05', '2014-05-24 11:15:05', '1', null, '5701', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('771', '2025-07-16 21:27:42', '2016-08-11 10:05:27', '2016-08-11 10:05:27', '1', null, '7201', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('772', '2025-07-16 21:27:42', '2012-07-23 23:13:58', '2012-07-24 22:55:00', '1', null, '4121', '未知', '未知', '发布', '未知', '23.68');
INSERT INTO `meteorologicaldisaster` VALUES ('773', '2025-07-16 21:27:42', '2012-07-24 08:42:14', '2012-07-25 08:45:00', '1', null, '4161', '未知', '未知', '发布', '未知', '24.05');
INSERT INTO `meteorologicaldisaster` VALUES ('774', '2025-07-16 21:27:42', '2016-10-20 13:20:00', '2016-10-21 13:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年10月20日13时20分联合发布，有效期至2016年10月21日13时20分。', '7361', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('775', '2025-07-16 21:27:42', '2016-08-03 08:25:00', '2016-08-04 08:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙华新区、南山区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年08月03日08时25分联合发布，有效期至2016年08月04日08时25分。', '6982', '黄色', '我市罗湖区、龙华新区、南山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('776', '2025-07-16 21:27:42', '2016-10-19 13:20:00', '2016-10-20 13:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年10月19日13时20分联合发布，有效期至2016年10月20日13时20分。', '7341', '橙色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('777', '2025-07-16 21:27:42', '2016-10-19 08:00:00', '2016-10-20 08:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、盐田区、宝安、坪山新区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年10月19日08时00分联合发布，有效期至2016年10月20日08时00分。', '7321', '黄色', '我市南山区、盐田区、宝安、坪山新区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('778', '2025-07-16 21:27:42', '2013-06-24 17:00:00', '2013-06-25 17:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、大鹏新区、罗湖区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局6月24日17时0分联合发布，有效期至2013年6月25日17时0分。', '4661', '黄色', '我市宝安区、龙岗区、大鹏新区、罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('779', '2025-07-16 21:27:42', '2014-05-17 04:00:00', '2014-05-19 04:00:00', '1', '  【深圳市地质灾害气象风险预警[2014]17号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月17日4时0分联合发布，有效期至2014年5月18日4时0分。', '5561', '黄色', '我市大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '48');
INSERT INTO `meteorologicaldisaster` VALUES ('780', '2025-07-16 21:27:42', '2016-08-04 08:55:00', '2016-08-05 08:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年08月04日08时55分联合发布，有效期至2016年08月05日08时55分。', '7022', '黄色', '我市罗湖区、龙岗区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('781', '2025-07-16 21:27:42', '2014-05-14 08:10:38', '2014-05-14 14:30:00', '1', null, '5521', '未知', '未知', '发布', '未知', '6.32');
INSERT INTO `meteorologicaldisaster` VALUES ('782', '2025-07-16 21:27:42', '2012-07-28 13:00:00', '2012-07-29 13:00:00', '1', null, '4361', '未知', '未知', '发布', '未知', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('783', '2025-07-16 21:27:42', '2016-05-21 04:15:00', '2016-05-22 04:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日4时15分联合发布，有效期至2016年5月22日4时50分。', '6583', '橙色', '我市福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('784', '2025-07-16 21:27:42', '2016-06-06 11:50:00', '2016-06-07 11:50:00', '1', null, '6841', '未知', '未知', '发布', '未知', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('785', '2025-07-16 21:27:42', '2016-06-10 13:05:01', '2016-06-10 13:05:01', '1', null, '6901', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('786', '2025-07-16 21:27:42', '2016-08-10 07:05:00', '2016-08-11 07:05:00', '1', '  【深圳市地质灾害气象风险预警第2016年29号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗、罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年08月10日07时05分联合发布，有效期至2016年08月11日07时05分。', '7101', '黄色', '我市龙岗、罗湖区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('787', '2025-07-16 21:27:42', '2014-05-19 04:00:49', '2014-05-19 04:00:49', '1', null, '5581', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('788', '2025-07-16 21:27:42', '2019-08-01 07:00:00', '2019-08-02 07:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月1日7时0分联合发布，有效期至2019年8月2日7时0分', '9501', '黄色', '我市南山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('789', '2025-07-16 21:27:42', '2016-05-20 20:10:00', '2016-05-21 20:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、大鹏新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日20时10分联合发布，有效期至2016年5月21日20时10分。', '6501', '黄色', '我市宝安区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('790', '2025-07-16 21:27:42', '2019-08-04 12:40:35', '2019-08-04 12:40:35', '1', null, '9681', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('791', '2025-07-16 21:27:42', '2016-05-21 04:20:00', '2016-05-22 04:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、大鹏新区、福田区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日4时20分联合发布，有效期至2016年5月22日4时20分。', '6584', '橙色', '我市宝安区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('792', '2025-07-16 21:27:42', '2013-06-24 19:15:00', '2013-06-25 19:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局6月24日19时15分联合发布，有效期至2013年6月25日19时15分。', '4681', '黄色', '全市', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('793', '2025-07-16 21:27:42', '2014-05-19 09:30:00', '2014-05-20 09:30:00', '1', '  【深圳市地质灾害气象风险预警[2014]18号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月19日9时30分联合发布，有效期至2014年5月20日9时30分。', '5582', '黄色', '我市龙岗区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('794', '2025-07-16 21:27:42', '2016-05-20 22:55:00', '2016-05-21 22:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、大鹏新区、罗湖区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日22时10分联合发布，有效期至2016年5月21日22时10分。', '6522', '黄色', '我市宝安区、大鹏新区、罗湖区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('795', '2025-07-16 21:27:42', '2019-07-31 20:55:00', '2019-08-01 20:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年7月31日20时55分联合发布，有效期至2019年8月1日20时55分', '9481', '黄色', '我市罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('796', '2025-07-16 21:27:42', '2016-05-21 02:40:00', '2016-05-22 02:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、大鹏新区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日2时40分联合发布，有效期至2016年5月22日2时40分。', '6561', '橙色', '我市宝安区、大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('797', '2025-07-16 21:27:42', '2016-01-29 07:20:00', '2016-01-30 07:20:00', '1', '  【深圳市地质灾害气象风险预警2016年第4号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局1月29日7时20分联合发布，有效期至2016年1月30日7时20分。', '6341', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('798', '2025-07-16 21:27:42', '2019-08-02 09:30:00', '2019-08-03 09:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月2日9时30分联合发布，有效期至2019年8月3日9时30分', '9541', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('799', '2025-07-16 21:27:42', '2012-06-23 18:13:14', '2012-06-24 18:00:00', '1', null, '4101', '未知', '未知', '发布', '未知', '23.78');
INSERT INTO `meteorologicaldisaster` VALUES ('800', '2025-07-16 21:27:42', '2016-05-21 04:10:00', '2016-05-22 04:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日4时10分联合发布，有效期至2016年5月22日4时10分。', '6582', '橙色', '我市福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('801', '2025-07-16 21:27:42', '2019-08-03 11:20:00', '2019-08-04 11:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对坪山区和龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月3日11时20分联合发布，有效期至2019年8月4日11时20分', '9581', '黄色', '坪山区和龙华区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('802', '2025-07-16 21:27:42', '2016-05-10 07:15:00', '2016-05-11 07:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月10日7时15分联合发布，有效期至2016年5月11日7时15分。', '6421', '黄色', '我市宝安区、南山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('803', '2025-07-16 21:27:42', '2019-08-03 11:35:00', '2019-08-04 11:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月3日11时35分联合发布，有效期至2019年8月4日11时35分', '9601', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('804', '2025-07-16 21:27:42', '2019-06-13 16:25:00', '2019-06-14 16:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年6月13日16时25分联合发布，有效期至2019年6月14日16时25分', '9361', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('805', '2025-07-16 21:27:42', '2019-07-11 13:15:30', '2019-07-11 13:15:30', '1', null, '9461', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('806', '2025-07-16 21:27:42', '2016-05-10 10:20:00', '2016-05-11 10:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、南山区、福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月10日10时20分联合发布，有效期至2016年5月11日10时20分。', '6461', '黄色', '我市宝安区、龙岗区、龙华新区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('807', '2025-07-16 21:27:42', '2019-08-03 09:30:00', '2019-08-04 09:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对罗湖区、福田区、深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月3日9时30分联合发布，有效期至2019年8月4日9时30分', '9561', '黄色', '罗湖区、福田区、深汕合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('808', '2025-07-16 21:27:42', '2019-07-31 21:10:00', '2019-08-01 21:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年7月31日21时10分联合发布，有效期至2019年8月1日21时10分', '9482', '黄色', '我市盐田区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('809', '2025-07-16 21:27:42', '2016-01-28 22:40:00', '2016-01-29 22:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局1月28日22时40分联合发布，有效期至2016年1月29日22时40分。', '6302', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('810', '2025-07-16 21:27:42', '2019-06-11 11:15:00', '2019-06-12 11:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年6月11日11时15分联合发布，有效期至2019年6月12日11时15分', '9181', '黄色', '我市龙岗区、大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('811', '2025-07-16 21:27:42', '2015-10-07 11:00:00', '2015-10-08 11:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局10月7日11时0分联合发布，有效期至2015年10月8日11时0分。', '6262', '黄色', '我市龙岗区、罗湖区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('812', '2025-07-16 21:27:42', '2016-05-10 09:10:00', '2016-05-11 10:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华新区、南山区、福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月10日10时15分联合发布，有效期至2016年5月11日10时15分。', '6441', '黄色', '我市宝安区、龙华新区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '25.08');
INSERT INTO `meteorologicaldisaster` VALUES ('813', '2025-07-16 21:27:42', '2016-01-28 23:40:00', '2016-01-29 23:40:00', '1', '  【深圳市地质灾害气象风险预警2016年第2号】根据目前降雨情况，结合我市地质环境条件，现对我市龙华新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局1月28日23时40分联合发布，有效期至2016年1月29日23时40分。', '6321', '黄色', '我市龙华新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('814', '2025-07-16 21:27:42', '2018-08-29 06:20:00', '2018-08-30 06:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月29日06时20分联合发布，有效期至2018年08月30日06时20分。', '8661', '黄色', '我市罗湖区、龙华区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('815', '2025-07-16 21:27:42', '2018-09-02 17:35:00', '2018-09-03 17:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月02日17时35分联合发布，有效期至2018年09月03日17时35分。', '8782', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('816', '2025-07-16 21:27:42', '2019-05-20 22:50:00', '2019-05-21 22:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年5月20日22时50分联合发布，有效期至2019年5月21日22时50分', '8981', '黄色', '我市宝安区、龙华区、光明区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('817', '2025-07-16 21:27:42', '2012-06-22 18:16:19', '2012-06-23 18:00:00', '1', null, '4082', '未知', '未知', '发布', '未知', '23.73');
INSERT INTO `meteorologicaldisaster` VALUES ('818', '2025-07-16 21:27:42', '2018-09-16 18:30:00', '2018-09-17 18:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险红色预警，气象因素致上述地区发生地质灾害的风险很高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月16日18时30分联合发布，有效期至2018年09月17日18时30分。', '8861', '红色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('819', '2025-07-16 21:27:42', '2018-09-03 17:35:33', '2018-09-03 17:35:33', '1', null, '8801', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('820', '2025-07-16 21:27:42', '2018-09-02 17:25:00', '2018-09-03 17:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月02日17时25分联合发布，有效期至2018年09月03日17时25分。', '8781', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('821', '2025-07-16 21:27:42', '2019-05-30 11:20:53', '2019-05-30 11:20:53', '1', null, '9161', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('822', '2025-07-16 21:27:42', '2019-04-21 14:30:52', '2019-04-21 14:30:52', '1', null, '8961', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('823', '2025-07-16 21:27:42', '2019-05-27 05:10:00', '2019-05-28 05:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年5月27日5时10分联合发布，有效期至2019年5月28日5时10分', '9061', '黄色', '我市盐田区、大鹏新区、坪山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('824', '2025-07-16 21:27:42', '2019-05-29 11:05:30', '2019-05-29 11:05:30', '1', null, '9141', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('825', '2025-07-16 21:27:42', '2019-06-13 03:30:00', '2019-06-14 03:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年6月13日3时30分联合发布，有效期至2019年6月14日3时30分', '9281', '黄色', '我市宝安区、南山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('826', '2025-07-16 21:27:42', '2018-08-19 09:15:20', '2018-08-19 09:15:20', '1', null, '8541', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('827', '2025-07-16 21:27:42', '2018-08-29 00:30:00', '2018-08-30 00:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月29日00时30分联合发布，有效期至2018年08月30日00时30分。', '8641', '黄色', '我市宝安区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('828', '2025-07-16 21:27:42', '2018-08-29 16:50:00', '2018-08-30 16:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月29日16时50分联合发布，有效期至2018年08月30日16时50分。', '8701', '橙色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('829', '2025-07-16 21:27:42', '2018-08-23 19:15:49', '2018-08-23 19:15:49', '1', null, '8581', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('830', '2025-07-16 21:27:42', '2012-06-22 18:05:12', '2012-06-23 17:50:00', '1', null, '4081', '未知', '未知', '发布', '未知', '23.75');
INSERT INTO `meteorologicaldisaster` VALUES ('831', '2025-07-16 21:27:42', '2017-09-04 06:10:00', '2017-09-05 06:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年09月04日06时10分联合发布，有效期至2017年09月05日06时10分。', '8161', '黄色', '我市龙岗区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('832', '2025-07-16 21:27:42', '2017-08-29 01:40:00', '2017-08-30 01:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年08月29日01时40分联合发布，有效期至2017年08月30日01时40分。', '8121', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('833', '2025-07-16 21:27:42', '2017-09-05 15:00:35', '2017-09-05 15:00:35', '1', null, '8221', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('834', '2025-07-16 21:27:42', '2018-06-06 11:45:00', '2018-06-07 11:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年06月06日11时45分联合发布，有效期至2018年06月07日11时45分。', '8341', '黄色', '我市盐田区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('835', '2025-07-16 21:27:42', '2018-09-16 11:55:00', '2018-09-17 11:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月16日11时55分联合发布，有效期至2018年09月17日11时55分。', '8822', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('836', '2025-07-16 21:27:42', '2017-06-19 18:45:00', '2017-06-20 18:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、罗湖区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月19日18时30分联合发布，有效期至2017年06月20日18时30分。', '7741', '黄色', '我市宝安区、龙岗区、罗湖区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('837', '2025-07-16 21:27:42', '2017-08-28 01:40:00', '2017-08-29 01:40:00', '1', '  【深圳市地质灾害气象风险预警2017年第25号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年08月28日01时40分联合发布，有效期至2017年08月29日01时40分。', '8081', '橙色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('838', '2025-07-16 21:27:42', '2017-07-18 17:55:00', '2017-07-19 17:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月18日17时55分联合发布，有效期至2017年07月19日17时55分。', '7921', '黄色', '我市大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('839', '2025-07-16 21:27:42', '2017-07-19 17:55:00', '2017-07-20 17:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对大鹏新区、坪山区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月19日17时55分联合发布，有效期至2017年07月20日17时55分。', '8001', '黄色', '大鹏新区、坪山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('840', '2025-07-16 21:27:42', '2017-06-16 10:25:00', '2017-06-17 10:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月16日10时25分联合发布，有效期至2017年06月17日10时25分。', '7621', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('841', '2025-07-16 21:27:42', '2017-06-18 18:30:00', '2017-06-19 18:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月18日18时30分联合发布，有效期至2017年06月19日18时30分。', '7701', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('842', '2025-07-16 21:27:42', '2017-06-16 06:20:00', '2017-06-17 06:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月16日06时20分联合发布，有效期至2017年06月17日06时20分。', '7601', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('843', '2025-07-16 21:27:42', '2017-06-21 09:35:22', '2017-06-21 09:35:22', '1', null, '7781', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('844', '2025-07-16 21:27:42', '2017-07-04 11:24:58', '2017-07-04 11:24:58', '1', null, '7821', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('845', '2025-07-16 21:27:42', '2017-06-17 17:25:00', '2017-06-18 17:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月17日17时25分联合发布，有效期至2017年06月18日17时25分。', '7661', '橙色', '我市龙岗区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('846', '2025-07-16 21:27:42', '2012-07-25 12:53:13', '2012-07-26 12:25:00', '1', null, '4201', '未知', '未知', '发布', '未知', '23.53');
INSERT INTO `meteorologicaldisaster` VALUES ('847', '2025-07-16 21:27:42', '2015-05-23 14:55:00', '2015-05-24 14:55:00', '1', '  【深圳市地质灾害气象风险预警2015年第7号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山新区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月23日14时55分联合发布，有效期至2015年5月24日14时55分。宝安区、龙华新区、大鹏新区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月23日14时55分联合发布，有效期至2015年5月24日14时55分;', '5922', '橙色', '我市龙岗区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('848', '2025-07-16 21:27:42', '2015-05-23 15:10:00', '2015-05-24 15:10:00', '1', '  【深圳市地质灾害气象风险预警2015年8号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山新区发布地质灾害气象风险二级(橙色)预警，全市其它地区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警市规划和国土资源委员会与市气象局5月23日15时10分联合发布，有效期至2015年5月24日15时10分;', '5941', '橙色', '我市龙岗区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('849', '2025-07-16 21:27:42', '2016-10-21 13:20:00', '2016-10-22 13:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年10月21日13时20分联合发布，有效期至2016年10月22日13时20分。', '7381', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('850', '2025-07-16 21:27:42', '2017-07-19 21:50:00', '2017-07-20 21:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对宝安区、龙华区、南山区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年07月19日21时40分联合发布，有效期至2017年07月20日21时40分。', '8021', '黄色', '宝安区、龙华区、南山区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('851', '2025-07-16 21:27:42', '2017-09-04 15:00:00', '2017-09-05 15:00:00', '1', '  【深圳市地质灾害气象风险预警2017年第30号】根据目前降雨情况，结合我市地质环境条件，现对我市光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年09月04日15时00分联合发布，有效期至2017年09月05日15时00分。', '8201', '黄色', '我市光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('852', '2025-07-16 21:27:42', '2018-06-07 17:40:00', '2018-06-08 17:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、龙华区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年06月07日17时40分联合发布，有效期至2018年06月08日17时40分。', '8401', '橙色', '我市龙岗区、罗湖区、龙华区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('853', '2025-07-16 21:27:42', '2018-06-07 05:30:00', '2018-06-08 05:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年06月07日05时30分联合发布，有效期至2018年06月08日05时30分。', '8381', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('854', '2025-07-16 21:27:42', '2016-05-28 16:00:00', '2016-05-29 16:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请相关部门和单位做好地质灾害各项防御工作,市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月28日16时00分联合发布，有效期至2016年5月29日16时00分。', '6763', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('855', '2025-07-16 21:27:42', '2015-05-13 17:30:25', '2015-05-13 17:30:25', '1', null, '5781', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('856', '2025-07-16 21:27:42', '2015-05-20 13:50:00', '2015-05-21 13:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日13时50分联合发布，有效期至2015年5月21日13时50分。', '5801', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('857', '2025-07-16 21:27:42', '2017-10-16 21:44:42', '2017-10-16 21:44:42', '1', null, '8261', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('858', '2025-07-16 21:27:42', '2014-07-08 12:50:58', '2014-07-08 12:50:58', '1', null, '5741', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('859', '2025-07-16 21:27:42', '2013-04-23 09:35:48', '2013-04-23 15:15:00', '1', null, '4421', '未知', '未知', '发布', '未知', '5.65');
INSERT INTO `meteorologicaldisaster` VALUES ('860', '2025-07-16 21:27:42', '2015-05-11 17:30:00', '2015-05-13 17:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、南山区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月11日17时30分联合发布，有效期至2015年5月12日17时30分。', '5762', '黄色', '我市宝安区、龙岗区、龙华新区、南山区', '发布', '市规划和国土资源委员会|市气象局', '48');
INSERT INTO `meteorologicaldisaster` VALUES ('861', '2025-07-16 21:27:42', '2015-05-26 09:30:00', '2015-05-27 09:30:00', '1', '  【深圳市地质灾害气象风险预警2015年第10号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、光明新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月26日9时30分联合发布，有效期至2015年5月27日9时30分。', '6001', '黄色', '我市龙岗区、大鹏新区、光明新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('862', '2025-07-16 21:27:42', '2017-06-13 07:50:00', '2017-06-14 07:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月13日07时50分联合发布，有效期至2017年06月14日07时50分。', '7461', '黄色', '我市南山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('863', '2025-07-16 21:27:42', '2016-05-23 05:35:00', '2016-05-24 05:35:00', '1', '  【深圳市地质灾害气象风险预警2016年第18号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、罗湖区、南山区、大鹏新区、福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月23日5时35分联合发布，有效期至2016年5月24日5时35分。', '6721', '黄色', '我市宝安区、罗湖区、南山区、大鹏新区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('864', '2025-07-16 21:27:42', '2015-07-24 08:40:00', '2015-07-25 08:40:00', '1', '  【深圳市地质灾害气象风险预警（2015年第12号）】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局7月24日8时40分联合发布，有效期至2015年7月25日8时40分。', '6061', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('865', '2025-07-16 21:27:42', '2017-06-13 12:05:00', '2017-06-14 12:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险黄色预警，龙岗区、罗湖区、盐田区、大鹏新区、福田区、坪山区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月13日12时05分联合发布，有效期至2017年06月14日12时05分。', '7521', '橙色', '我市南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('866', '2025-07-16 21:27:42', '2015-05-24 15:15:00', '2015-05-25 15:15:00', '1', '  【深圳市地质灾害气象风险预警2015年第9号 更正】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月24日15时15分联合发布，有效期至2015年5月25日15时15分。', '5967', '黄色', '我市龙岗区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('867', '2025-07-16 21:27:42', '2014-05-21 17:30:58', '2014-05-21 17:30:58', '1', null, '5641', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('868', '2025-07-16 21:27:42', '2016-08-05 08:55:11', '2016-08-05 08:55:11', '1', null, '7061', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('869', '2025-07-16 21:27:42', '2016-10-18 17:35:00', '2016-10-19 17:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年10月18日17时35分联合发布，有效期至2016年10月19日17时35分。', '7301', '黄色', '我市龙岗', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('870', '2025-07-16 21:27:42', '2015-05-23 14:40:00', '2015-05-24 14:40:00', '1', '  【深圳市地质灾害气象风险预警2015年第6号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、大鹏新区、光明新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月23日14时40分联合发布，有效期至2015年5月24日14时40分。', '5921', '黄色', '我市宝安区、龙岗区、龙华新区、大鹏新区、光明新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('871', '2025-07-16 21:27:42', '2016-08-11 06:40:26', '2016-08-11 10:05:00', '1', null, '7161', '未知', '未知', '发布', '未知', '3.41');
INSERT INTO `meteorologicaldisaster` VALUES ('872', '2025-07-16 21:27:42', '2013-08-18 07:20:00', '2013-08-19 07:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、盐田区、大鹏新区、光明新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月18日7时20分联合发布，有效期至2013年8月19日7时20分。', '4922', '黄色', '我市宝安区、龙岗区、龙华新区、盐田区、大鹏新区、光明新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('873', '2025-07-16 21:27:42', '2014-04-01 08:50:00', '2014-04-02 08:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局4月1日8时30分联合发布，有效期至2014年4月2日8时30分。', '5281', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('874', '2025-07-16 21:27:42', '2014-03-31 08:30:00', '2014-04-01 08:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局3月31日8时30分联合发布，有效期至2014年4月1日8时30分。', '5261', '橙色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('875', '2025-07-16 21:27:42', '2013-06-24 06:10:00', '2013-06-25 06:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田、龙岗、大鹏区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局6月24日6时10分联合发布，有效期至2013年6月25日6时10分。', '4621', '黄色', '我市福田、龙岗、大鹏区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('876', '2025-07-16 21:27:42', '2016-07-11 00:30:27', '2016-07-11 00:30:27', '1', null, '6941', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('877', '2025-07-16 21:27:42', '2014-05-15 08:10:40', '2014-05-15 08:10:40', '1', null, '5541', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('878', '2025-07-16 21:27:42', '2015-05-27 09:30:19', '2015-05-27 09:30:19', '1', null, '6021', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('879', '2025-07-16 21:27:42', '2019-08-03 12:40:00', '2019-08-04 12:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月3日12时40分联合发布，有效期至2019年8月4日12时40分', '9661', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('880', '2025-07-16 21:27:42', '2012-07-28 13:00:21', '2012-07-28 13:00:21', '1', null, '4341', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('881', '2025-07-16 21:27:42', '2016-10-18 16:35:00', '2016-10-19 16:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙华新区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年10月18日16时35分联合发布，有效期至2016年10月19日16时35分。', '7281', '黄色', '我市龙华新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('882', '2025-07-16 21:27:42', '2019-06-13 08:25:00', '2019-06-14 08:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年6月13日8时25分联合发布，有效期至2019年6月14日8时25分', '9341', '黄色', '我市光明区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('883', '2025-07-16 21:27:42', '2012-07-29 13:00:31', '2012-07-29 13:00:31', '1', null, '4381', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('884', '2025-07-16 21:27:42', '2014-03-30 21:00:00', '2014-03-31 21:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华新区、南山区、福田区、光明新区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局3月30日21时15分联合发布，有效期至2014年3月31日21时15分。', '5245', '橙色', '我市宝安区、龙华新区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('885', '2025-07-16 21:27:42', '2014-05-20 13:00:00', '2014-05-21 13:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月20日12时55分联合发布，有效期至2014年5月21日12时55分。', '5602', '黄色', '我市龙岗区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('886', '2025-07-16 21:27:42', '2012-07-27 13:00:00', '2012-07-28 13:00:00', '1', null, '4321', '未知', '未知', '发布', '未知', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('887', '2025-07-16 21:27:42', '2016-08-04 11:30:04', '2016-08-05 08:55:00', '1', null, '7041', '未知', '未知', '发布', '未知', '21.42');
INSERT INTO `meteorologicaldisaster` VALUES ('888', '2025-07-16 21:27:42', '2019-08-26 01:30:00', '2019-08-27 01:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市南山区、大鹏新区、深汕合作区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月26日1时30分联合发布，有效期至2019年8月27日1时30分', '9761', '黄色', '我市南山区、大鹏新区、深汕合作区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('889', '2025-07-16 21:27:42', '2014-05-14 08:10:00', '2014-05-15 08:10:00', '1', '  【深圳市地质灾害气象风险预警（2014）16号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月14日7时50分联合发布，有效期至2014年5月15日7时50分。', '5522', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('890', '2025-07-16 21:27:42', '2014-05-13 14:30:00', '2014-05-14 14:30:00', '1', '  【深圳市地质灾害气象风险预警（2014）15号】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月13日14时30分联合发布，有效期至2014年5月14日14时30分。', '5501', '橙色', '我市大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('891', '2025-07-16 21:27:42', '2016-06-06 11:50:00', '2016-06-07 11:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年06月06日11时30分联合发布，有效期至2016年06月07日11时30分。', '6821', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('892', '2025-07-16 21:27:42', '2014-03-30 19:30:00', '2014-03-31 19:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局3月30日20时30分联合发布，有效期至2014年3月31日20时30分。', '5244', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('893', '2025-07-16 21:27:42', '2014-04-02 08:30:00', '2014-04-03 08:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局4月2日8时30分联合发布，有效期至2014年4月3日8时30分。', '5301', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('894', '2025-07-16 21:27:42', '2016-02-01 11:27:12', '2016-02-01 11:27:12', '1', null, '6361', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('895', '2025-07-16 21:27:42', '2016-06-06 09:10:00', '2016-06-07 09:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2016年06月06日09时10分联合发布，有效期至2016年06月07日09时10分。', '6801', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('896', '2025-07-16 21:27:42', '2019-08-03 11:40:00', '2019-08-04 11:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月3日11时40分联合发布，有效期至2019年8月4日11时40分', '9621', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('897', '2025-07-16 21:27:42', '2018-06-10 18:11:01', '2018-06-10 18:11:01', '1', null, '8501', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('898', '2025-07-16 21:27:42', '2019-08-18 15:50:00', '2019-08-19 15:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月18日15时50分联合发布，有效期至2019年8月19日15时50分', '9721', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('899', '2025-07-16 21:27:42', '2019-08-19 15:50:32', '2019-08-19 15:50:32', '1', null, '9741', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('900', '2025-07-16 21:27:42', '2016-01-29 00:45:00', '2016-01-30 00:45:00', '1', '  【深圳市地质灾害气象风险预警2016年第3号】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区、南山区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局1月29日0时45分联合发布，有效期至2016年1月30日0时45分。', '6322', '黄色', '我市盐田区、南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('901', '2025-07-16 21:27:42', '2016-05-03 16:30:00', '2016-05-04 16:30:00', '1', '  【深圳市地质灾害气象风险预警2016年第5号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月3日16时30分联合发布，有效期至2016年5月4日16时30分。', '6381', '黄色', '我市龙岗区、罗湖区、盐田区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('902', '2025-07-16 21:27:42', '2014-05-08 23:00:00', '2014-05-09 23:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月8日23时00分联合发布，有效期至2014年5月9日23时00分。', '5362', '黄色', '我市福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('903', '2025-07-16 21:27:42', '2019-08-18 15:45:00', '2019-08-19 15:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月18日15时45分联合发布，有效期至2019年8月19日15时45分', '9701', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('904', '2025-07-16 21:27:42', '2016-05-09 10:01:53', '2016-05-09 10:01:53', '1', null, '6401', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('905', '2025-07-16 21:27:42', '2014-03-30 19:30:00', '2014-03-31 19:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局3月30日19时20分联合发布，有效期至2014年3月31日19时20分。', '5243', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('906', '2025-07-16 21:27:42', '2014-05-08 21:45:00', '2014-05-09 21:45:00', '1', '  【深圳市地质灾害气象风险预警(2014)07号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、南山区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月8日22时30分联合发布，有效期至2014年5月9日22时30分。', '5361', '黄色', '我市宝安区、南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('907', '2025-07-16 21:27:42', '2019-06-13 05:05:00', '2019-06-14 05:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年6月13日5时5分联合发布，有效期至2019年6月14日5时5分', '9301', '黄色', '我市罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('908', '2025-07-16 21:27:42', '2014-03-30 19:20:00', '2014-03-31 19:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局3月30日19时20分联合发布，有效期至2014年3月31日19时20分。', '5242', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('909', '2025-07-16 21:27:42', '2018-08-30 16:50:00', '2018-08-31 16:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月30日16时50分联合发布，有效期至2018年08月31日16时50分。', '8721', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('910', '2025-07-16 21:27:42', '2014-04-02 08:40:00', '2014-04-03 08:40:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局4月2日8时40分联合发布，有效期至2014年4月3日8时40分。', '5302', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('911', '2025-07-16 21:27:42', '2013-09-24 08:45:46', '2013-09-24 08:45:46', '1', null, '5221', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('912', '2025-07-16 21:27:42', '2019-06-14 16:25:36', '2019-06-14 16:25:36', '1', null, '9381', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('913', '2025-07-16 21:27:42', '2016-05-21 03:50:00', '2016-05-22 03:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市南山区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日3时50分联合发布，有效期至2016年5月22日3时50分;', '6581', '黄色', '我市南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('914', '2025-07-16 21:27:42', '2019-06-13 07:15:00', '2019-06-14 07:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年6月13日7时15分联合发布，有效期至2019年6月14日7时15分', '9321', '黄色', '我市大鹏新区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('915', '2025-07-16 21:27:42', '2015-10-05 11:00:00', '2015-10-06 11:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、龙华新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局10月5日11时0分联合发布，有效期至2015年10月6日11时0分。', '6223', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、福田区、龙华新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('916', '2025-07-16 21:27:42', '2019-08-03 11:55:00', '2019-08-04 11:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月3日11时55分联合发布，有效期至2019年8月4日11时55分', '9641', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('917', '2025-07-16 21:27:42', '2015-10-06 11:10:00', '2015-10-06 11:10:00', '1', null, '6241', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('918', '2025-07-16 21:27:42', '2016-05-10 10:20:00', '2016-05-11 10:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、南山区、福田区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月10日10时20分联合发布，有效期至2016年5月11日10时20分。', '6442', '黄色', '我市宝安区、龙岗区、龙华新区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('919', '2025-07-16 21:27:42', '2015-10-07 11:00:05', '2015-10-07 11:00:05', '1', null, '6261', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('920', '2025-07-16 21:27:42', '2014-04-04 16:17:37', '2014-04-04 16:17:37', '1', null, '5341', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('921', '2025-07-16 21:27:42', '2015-08-20 18:09:57', '2015-08-20 18:09:57', '1', null, '6141', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('922', '2025-07-16 21:27:42', '2014-05-09 17:50:00', '2014-05-10 17:50:00', '1', '  【深圳市地质灾害气象风险预警（2014）10号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月9日16时50分联合发布，有效期至2014年5月10日16时50分。', '5401', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('923', '2025-07-16 21:27:42', '2015-10-04 09:00:00', '2015-10-05 09:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、福田区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局10月4日9时0分联合发布，有效期至2015年10月5日9时0分。', '6181', '黄色', '我市龙岗区、大鹏新区、福田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('924', '2025-07-16 21:27:42', '2014-03-30 19:30:00', '2014-03-31 19:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局3月30日19时30分联合发布，有效期至2014年3月31日19时30分。', '5241', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('925', '2025-07-16 21:27:42', '2015-10-05 11:05:00', '2015-10-06 11:05:00', '1', '  【深圳市地质灾害气象风险预警2015年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、南山区、大鹏新区、福田区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局10月5日11时5分联合发布，有效期至2015年10月6日11时5分。', '6221', '黄色', '我市龙岗区、罗湖区、南山区、大鹏新区、福田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('926', '2025-07-16 21:27:42', '2015-07-24 08:45:00', '2015-07-25 08:45:00', '1', '  【深圳市地质灾害气象风险预警（2015年第12号）】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、罗湖区、大鹏新区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局7月24日8时45分联合发布，有效期至2015年7月25日8时45分。', '6062', '黄色', '我市宝安区、罗湖区、大鹏新区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('927', '2025-07-16 21:27:42', '2016-05-11 10:20:56', '2016-05-11 10:20:56', '1', null, '6481', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('928', '2025-07-16 21:27:42', '2015-07-24 10:50:00', '2015-07-25 10:50:00', '1', '  【深圳市地质灾害气象风险预警(2015年14号)】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、罗湖区发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局7月24日10时50分联合发布，有效期至2015年7月25日10时50分。', '6081', '橙色', '我市宝安区、罗湖区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('929', '2025-07-16 21:27:42', '2019-08-01 09:25:00', '2019-08-02 09:25:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年8月1日9时25分联合发布，有效期至2019年8月2日9时25分', '9521', '黄色', '全市陆地', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('930', '2025-07-16 21:27:42', '2015-07-25 10:50:00', '2015-07-26 10:50:00', '1', '  【深圳市地质灾害气象风险预警(2015年15号)】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、盐田区、南山区、大鹏新区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局7月25日10时50分联合发布，有效期至2015年7月26日10时50分。', '6102', '黄色', '我市宝安区、龙岗区、龙华新区、盐田区、南山区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('931', '2025-07-16 21:27:42', '2016-05-21 06:45:00', '2016-05-22 06:45:00', '1', '  【深圳市地质灾害气象风险预警（2016年第16号）】根据目前降雨情况，结合我市地质环境条件，现对我市龙华新区、盐田区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日6时45分联合发布，有效期至2016年5月22日6时45分。', '6641', '黄色', '我市龙华新区、盐田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('932', '2025-07-16 21:27:42', '2019-07-10 10:50:00', '2019-07-11 10:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年7月10日10时50分联合发布，有效期至2019年7月11日10时50分', '9421', '黄色', '我市罗湖区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('933', '2025-07-16 21:27:42', '2014-04-03 08:40:00', '2014-04-04 08:40:00', '1', '  【深圳市地质灾害气象风险预警(2014)6号】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局4月3日8时40分联合发布，有效期至2014年4月4日8时40分。', '5321', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('934', '2025-07-16 21:27:42', '2016-05-21 23:40:04', '2016-05-22 07:00:00', '1', null, '6661', '未知', '未知', '发布', '未知', '7.33');
INSERT INTO `meteorologicaldisaster` VALUES ('935', '2025-07-16 21:27:42', '2013-09-23 02:35:00', '2013-09-24 02:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、盐田区、大鹏新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局9月23日2时35分联合发布，有效期至2013年9月24日2时35分。', '5201', '黄色', '我市龙岗区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('936', '2025-07-16 21:27:42', '2014-05-13 07:35:31', '2014-05-13 07:35:31', '1', null, '5481', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('937', '2025-07-16 21:27:42', '2018-09-01 17:10:00', '2018-09-02 17:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月01日17时10分联合发布，有效期至2018年09月02日17时10分。', '8763', '橙色', '我市大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('938', '2025-07-16 21:27:42', '2016-05-21 05:10:00', '2016-05-22 05:10:00', '1', '  【深圳市地质灾害气象风险预警(2016年第14号)】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月21日5时10分联合发布，有效期至2016年5月22日5时10分。', '6601', '黄色', '我市龙岗区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('939', '2025-07-16 21:27:42', '2013-09-23 08:45:00', '2013-09-24 08:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局9月23日8时45分联合发布，有效期至2013年9月24日8时45分。', '5202', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('940', '2025-07-16 21:27:42', '2019-06-11 17:30:00', '2019-06-12 17:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市光明区、龙华区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年6月11日17时30分联合发布，有效期至2019年6月12日17时30分', '9221', '黄色', '我市光明区、龙华区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('941', '2025-07-16 21:27:42', '2014-05-10 16:50:00', '2014-05-11 16:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月10日16时50分联合发布，有效期至2014年5月11日16时50分。', '5421', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('942', '2025-07-16 21:27:42', '2018-08-22 19:15:00', '2018-08-23 19:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市盐田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月22日19时15分联合发布，有效期至2018年08月23日19时15分。', '8561', '黄色', '我市盐田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('943', '2025-07-16 21:27:42', '2014-05-11 09:10:00', '2014-05-12 09:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险二级(橙色)预警，气象因素致上述地区发生地质灾害的风险高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月11日8时10分联合发布，有效期至2014年5月12日8时10分。', '5442', '橙色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('944', '2025-07-16 21:27:42', '2018-06-09 05:30:00', '2018-06-10 05:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、盐田区、南山区、大鹏新区、福田区、光明区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年06月09日05时30分联合发布，有效期至2018年06月10日05时30分。', '8461', '黄色', '我市宝安区、盐田区、南山区、大鹏新区、福田区、光明区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('945', '2025-07-16 21:27:42', '2013-09-05 10:05:14', '2013-09-05 10:05:14', '1', null, '5181', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('946', '2025-07-16 21:27:42', '2015-05-24 15:00:00', '2015-05-25 15:00:00', '1', '  【深圳市地质灾害气象风险预警2015年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙华新区、南山区、大鹏新区、光明新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月24日15时0分联合发布，有效期至2015年5月25日15时0分。', '5962', '黄色', '我市宝安区、龙华新区、南山区、大鹏新区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('947', '2025-07-16 21:27:42', '2018-09-16 11:30:00', '2018-09-17 11:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、盐田区、大鹏新区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年09月16日11时30分联合发布，有效期至2018年09月17日11时30分。', '8821', '黄色', '我市龙岗区、罗湖区、盐田区、大鹏新区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('948', '2025-07-16 21:27:42', '2015-05-24 15:55:00', '2015-05-25 15:55:00', '1', '  【深圳市地质灾害气象风险预警2015年第9号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月24日14时55分联合发布，有效期至2015年5月25日15时10分。（更正：因预警信息系统问题，刚刚对宝安、龙华、南山、大鹏、光明错发黄色预警，现于更正）', '5964', '黄色', '我市龙岗区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('949', '2025-07-16 21:27:42', '2019-06-11 17:05:00', '2019-06-12 17:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年6月11日17时5分联合发布，有效期至2019年6月12日17时5分', '9201', '黄色', '我市宝安区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('950', '2025-07-16 21:27:42', '2013-04-23 15:15:48', '2013-04-23 15:15:48', '1', null, '4423', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('951', '2025-07-16 21:27:42', '2013-06-24 08:00:00', '2013-06-25 08:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、罗湖区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局6月24日7时55分联合发布，有效期至2013年6月25日7时55分。', '4641', '黄色', '我市龙岗区、大鹏新区、罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('952', '2025-07-16 21:27:42', '2015-05-23 13:00:00', '2015-05-24 13:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、光明新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月23日13时0分联合发布，有效期至2015年5月24日13时0分。', '5901', '黄色', '我市宝安区、龙岗区、龙华新区、光明新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('953', '2025-07-16 21:27:42', '2012-07-26 12:55:02', '2012-07-27 13:00:00', '1', null, '4281', '未知', '未知', '发布', '未知', '24.08');
INSERT INTO `meteorologicaldisaster` VALUES ('954', '2025-07-16 21:27:42', '2015-10-05 11:10:00', '2015-10-06 11:10:00', '1', '  【深圳市地质灾害气象风险预警2015年第20号】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、龙华新区、盐田区、大鹏新区、福田区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局10月5日11时10分联合发布，有效期至2015年10月6日11时10分。', '6224', '黄色', '我市龙岗区、罗湖区、龙华新区、盐田区、大鹏新区、福田区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('955', '2025-07-16 21:27:42', '2017-10-15 21:45:00', '2017-10-16 21:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年10月15日21时45分联合发布，有效期至2017年10月16日21时45分。', '8241', '黄色', '我市龙岗区、大鹏新区、坪山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('956', '2025-07-16 21:27:42', '2013-06-06 14:30:47', '2013-06-06 14:30:47', '1', null, '4581', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('957', '2025-07-16 21:27:42', '2015-05-11 16:45:00', '2015-05-12 16:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、罗湖区、龙华新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月11日16时45分联合发布，有效期至2015年5月12日16时45分。', '5761', '黄色', '我市宝安区、龙岗区、罗湖区、龙华新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('958', '2025-07-16 21:27:42', '2013-09-04 10:05:00', '2013-09-05 10:05:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、盐田区、大鹏新区、坪山新区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局9月4日10时5分联合发布，有效期至2013年9月5日10时5分。', '5161', '黄色', '我市龙岗区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('959', '2025-07-16 21:27:42', '2015-05-21 15:40:24', '2015-05-21 15:40:24', '1', null, '5841', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('960', '2025-07-16 21:27:42', '2013-04-22 09:25:00', '2013-04-23 09:25:00', '1', '  根据目前降雨情况，结合我市地质环境条件，现对盐田区、大鹏新区、坪山新区发布地质灾害预警。有效时间为2013年4月22日9时25分至2013年4月23日9时25分。请各区政府、国土资源主管部门做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局4月22日9时25分联合发布。', '4401', '未知', '盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('961', '2025-07-16 21:27:42', '2019-05-23 15:35:00', '2019-05-24 15:35:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年5月23日15时35分联合发布，有效期至2019年5月24日15时35分', '9021', '黄色', '我市宝安区、光明区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('962', '2025-07-16 21:27:42', '2019-04-20 14:30:00', '2019-04-21 14:30:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、福田区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年4月20日14时30分联合发布，有效期至2019年4月21日14时30分', '8941', '黄色', '我市龙岗区、罗湖区、福田区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('963', '2025-07-16 21:27:42', '2014-05-20 09:30:52', '2014-05-20 09:30:52', '1', null, '5601', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('964', '2025-07-16 21:27:42', '2013-09-02 08:00:07', '2013-09-02 08:00:07', '1', null, '5141', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('965', '2025-07-16 21:27:42', '2013-08-15 18:10:09', '2013-08-15 18:10:09', '1', null, '4841', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('966', '2025-07-16 21:27:42', '2016-05-28 13:45:00', '2016-05-29 13:45:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、光明新区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局5月28日13时45分联合发布，有效期至2016年5月29日13时45分。', '6761', '黄色', '我市宝安区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('967', '2025-07-16 21:27:42', '2012-07-24 03:24:31', '2012-07-25 03:20:00', '1', null, '4141', '未知', '未知', '发布', '未知', '23.92');
INSERT INTO `meteorologicaldisaster` VALUES ('968', '2025-07-16 21:27:42', '2013-09-01 08:00:00', '2013-09-02 08:00:00', '1', '【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市龙岗区、罗湖区、南山区、福田区、光明新区发布地质灾害气象风险三级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局9月1日8时00分联合发布，有效期至2013年9月2日8时00分。', '5121', '黄色', '我市龙岗区、罗湖区、南山区、福田区、光明新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('969', '2025-07-16 21:27:42', '2016-08-28 00:00:44', '2016-08-28 00:00:44', '1', null, '7241', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('970', '2025-07-16 21:27:42', '2018-08-31 16:50:00', '2018-09-01 16:50:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2018年08月31日16时50分联合发布，有效期至2018年09月01日16时50分。', '8741', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('971', '2025-07-16 21:27:42', '2017-06-13 08:55:00', '2017-06-14 08:55:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市大鹏新区发布地质灾害气象风险橙色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局2017年06月13日08时55分联合发布，有效期至2017年06月14日08时55分。', '7481', '橙色', '我市大鹏新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('972', '2025-07-16 21:27:42', '2015-10-05 11:15:55', '2015-10-06 11:05:00', '1', null, '6222', '未知', '未知', '发布', '未知', '23.82');
INSERT INTO `meteorologicaldisaster` VALUES ('973', '2025-07-16 21:27:42', '2019-05-29 11:20:00', '2019-05-30 11:20:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、盐田区、大鹏新区、坪山区发布地质灾害气象风险黄色预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和自然资源局与市气象局2019年5月29日11时05分联合发布，有效期至2019年5月30日11时05分', '9142', '黄色', '我市宝安区、盐田区、大鹏新区、坪山区', '发布', '市规划和自然资源局|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('974', '2025-07-16 21:27:42', '2012-06-20 14:54:53', '2012-06-21 14:40:00', '1', null, '4053', '未知', '未知', '发布', '未知', '23.75');
INSERT INTO `meteorologicaldisaster` VALUES ('975', '2025-07-16 21:27:42', '2015-10-04 11:15:00', '2015-10-05 11:15:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市罗湖区、南山区发布地质灾害气象风险三-级(黄色)预警，龙岗区、坪山新区、大鹏新区、福田区地质灾害气象风险三-级(黄色)预警持续生效中。气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局10月4日11时15分联合发布，有效期至2015年10月5日11时15分。', '6201', '黄色', '我市罗湖区、南山区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('976', '2025-07-16 21:27:42', '2013-04-22 09:35:00', '2013-04-23 09:35:00', '1', '  根据目前降雨情况，结合我市地质环境条件，现对龙岗区、盐田区、大鹏新区、坪山新区发布地质灾害预警。有效时间为2013年4月22日9时35分至2013年4月23日9时35分。请各区政府、国土资源主管部门做好地质灾害各项防御工作。市规划和国土资源委员会与市气象局4月22日9时35分联合发布。', '4402', '未知', '龙岗区、盐田区、大鹏新区、坪山新区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('977', '2025-07-16 21:27:42', '2013-06-05 14:30:00', '2013-06-06 14:30:00', '1', '  根据目前降雨情况，结合我市地质环境条件，现对龙岗区、龙华新区、罗湖区、福田区发布地质灾害气象风险预警，气象因素导致上述地区发生地质灾害的风险较高。有效时间为2013年6月5日14时30分至2013年6月6日14时30分。请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局6月5日14时30分联合发布。', '4561', '未知', '龙岗区、龙华新区、罗湖区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('978', '2025-07-16 21:27:42', '2013-08-31 08:10:00', '2013-09-01 08:10:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对我市福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局8月31日8时10分联合发布，有效期至2013年9月1日8时10分。', '5105', '黄色', '我市福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('979', '2025-07-16 21:27:42', '2013-06-26 19:15:51', '2013-06-26 19:15:51', '1', null, '4721', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('980', '2025-07-16 21:27:42', '2015-09-21 05:45:00', '2015-09-22 05:45:00', '1', '  【深圳市地质灾害气象风险预警 第16号】根据目前降雨情况，结合我市地质环境条件，现对我市宝安区、龙岗区、龙华新区、南山区、福田区发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局9月21日5时45分联合发布，有效期至2015年9月22日5时45分。', '6161', '黄色', '我市宝安区、龙岗区、龙华新区、南山区、福田区', '发布', '市规划和国土资源委员会|市气象局', '24');
INSERT INTO `meteorologicaldisaster` VALUES ('981', '2025-07-16 21:27:42', '2016-06-07 11:50:14', '2016-06-07 11:50:14', '1', null, '6861', '未知', '未知', '发布', '未知', '0');
INSERT INTO `meteorologicaldisaster` VALUES ('982', '2025-07-16 21:27:42', '2012-07-26 09:19:24', '2012-07-27 09:15:00', '1', null, '4261', '未知', '未知', '发布', '未知', '23.93');
INSERT INTO `meteorologicaldisaster` VALUES ('983', '2025-07-16 21:27:42', '2015-10-06 11:00:00', '2015-10-07 11:00:00', '1', '  【深圳市地质灾害气象风险预警】根据目前降雨情况，结合我市地质环境条件，现对全市陆地发布地质灾害气象风险三-级(黄色)预警，气象因素致上述地区发生地质灾害的风险较高，请市民、车辆避免靠近边坡、挡土墙和沟谷地带，如发现边坡出现异常，应立即远离并报警。市规划和国土资源委员会与市气象局10月6日11时0分联合发布，有效期至2015年10月7日11时0分。', '6242', '黄色', '全市陆地', '发布', '市规划和国土资源委员会|市气象局', '24');

-- ----------------------------
-- Table structure for monthly_warning_distribution
-- ----------------------------
DROP TABLE IF EXISTS `monthly_warning_distribution`;
CREATE TABLE `monthly_warning_distribution` (
  `month` int(11) DEFAULT NULL,
  `warning_count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of monthly_warning_distribution
-- ----------------------------
INSERT INTO `monthly_warning_distribution` VALUES ('1', '6', '1');
INSERT INTO `monthly_warning_distribution` VALUES ('2', '1', '2');
INSERT INTO `monthly_warning_distribution` VALUES ('3', '11', '3');
INSERT INTO `monthly_warning_distribution` VALUES ('4', '31', '4');
INSERT INTO `monthly_warning_distribution` VALUES ('5', '170', '5');
INSERT INTO `monthly_warning_distribution` VALUES ('6', '182', '6');
INSERT INTO `monthly_warning_distribution` VALUES ('7', '101', '7');
INSERT INTO `monthly_warning_distribution` VALUES ('8', '181', '8');
INSERT INTO `monthly_warning_distribution` VALUES ('9', '94', '9');
INSERT INTO `monthly_warning_distribution` VALUES ('10', '85', '10');
INSERT INTO `monthly_warning_distribution` VALUES ('11', '3', '11');

-- ----------------------------
-- Table structure for protective_measures_keywords
-- ----------------------------
DROP TABLE IF EXISTS `protective_measures_keywords`;
CREATE TABLE `protective_measures_keywords` (
  `keyword` text,
  `count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of protective_measures_keywords
-- ----------------------------
INSERT INTO `protective_measures_keywords` VALUES ('防御', '475', '1');
INSERT INTO `protective_measures_keywords` VALUES ('远离', '293', '2');
INSERT INTO `protective_measures_keywords` VALUES ('避免', '290', '3');

-- ----------------------------
-- Table structure for systemintro
-- ----------------------------
DROP TABLE IF EXISTS `systemintro`;
CREATE TABLE `systemintro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `subtitle` varchar(200) DEFAULT NULL COMMENT '副标题',
  `content` longtext NOT NULL COMMENT '内容',
  `picture1` longtext COMMENT '图片1',
  `picture2` longtext COMMENT '图片2',
  `picture3` longtext COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='系统简介';

-- ----------------------------
-- Records of systemintro
-- ----------------------------
INSERT INTO `systemintro` VALUES ('1', '2026-06-20 11:16:11', '系统简介', 'SYSTEM INTRODUCTION', '在平静的海平面上，每个人都可以成为领航员。但如果只有阳光而没有阴影，只有欢乐而没有痛苦，那就不是完整的人生。就拿最幸福的人来说吧——他的幸福是一团纠结的纱线。痛苦和幸福轮番而至，让我们悲喜交集，甚至死亡都让人生更加可爱。人在生命的严肃时刻，在悲伤与丧亲的阴影下，才最接近真实的自我。在生活和事业的各个方面，才智的功能远不如性格，头脑的功能远不如心性，天分远不如自制力、毅力与教养。我始终认为内心开始过严肃生活的人，他外在的生活会开始变得更为俭朴。在一个奢侈浪费的年代，但愿我能让世人了解：人类真正的需求是多么的稀少。不重蹈覆辙才是真正的醒悟。比别人优秀并无任何高贵之处，真正的高贵在于超越从前的自我。', 'upload/systemintro_picture1.jpg', 'upload/systemintro_picture2.jpg', 'upload/systemintro_picture3.jpg');

-- ----------------------------
-- Table structure for systemnotice
-- ----------------------------
DROP TABLE IF EXISTS `systemnotice`;
CREATE TABLE `systemnotice` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='系统公告';

-- ----------------------------
-- Records of systemnotice
-- ----------------------------
INSERT INTO `systemnotice` VALUES ('1', '2026-06-20 11:16:11', '这是系统公告');

-- ----------------------------
-- Table structure for time_level_correlation_hourly
-- ----------------------------
DROP TABLE IF EXISTS `time_level_correlation_hourly`;
CREATE TABLE `time_level_correlation_hourly` (
  `hour` int(11) DEFAULT NULL,
  `yellow_warning_count` int(11) DEFAULT NULL,
  `orange_warning_count` int(11) DEFAULT NULL,
  `red_warning_count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of time_level_correlation_hourly
-- ----------------------------
INSERT INTO `time_level_correlation_hourly` VALUES ('0', '16', '3', '0', '1');
INSERT INTO `time_level_correlation_hourly` VALUES ('1', '14', '2', '0', '2');
INSERT INTO `time_level_correlation_hourly` VALUES ('2', '2', '2', '0', '3');
INSERT INTO `time_level_correlation_hourly` VALUES ('3', '16', '0', '0', '4');
INSERT INTO `time_level_correlation_hourly` VALUES ('4', '13', '4', '0', '5');
INSERT INTO `time_level_correlation_hourly` VALUES ('5', '26', '2', '0', '6');
INSERT INTO `time_level_correlation_hourly` VALUES ('6', '17', '0', '0', '7');
INSERT INTO `time_level_correlation_hourly` VALUES ('7', '30', '1', '0', '8');
INSERT INTO `time_level_correlation_hourly` VALUES ('8', '52', '10', '0', '9');
INSERT INTO `time_level_correlation_hourly` VALUES ('9', '54', '3', '0', '10');
INSERT INTO `time_level_correlation_hourly` VALUES ('10', '41', '3', '0', '11');
INSERT INTO `time_level_correlation_hourly` VALUES ('11', '50', '2', '0', '12');
INSERT INTO `time_level_correlation_hourly` VALUES ('12', '25', '3', '0', '13');
INSERT INTO `time_level_correlation_hourly` VALUES ('13', '42', '2', '0', '14');
INSERT INTO `time_level_correlation_hourly` VALUES ('14', '37', '14', '0', '15');
INSERT INTO `time_level_correlation_hourly` VALUES ('15', '24', '2', '0', '16');
INSERT INTO `time_level_correlation_hourly` VALUES ('16', '37', '6', '0', '17');
INSERT INTO `time_level_correlation_hourly` VALUES ('17', '46', '11', '0', '18');
INSERT INTO `time_level_correlation_hourly` VALUES ('18', '39', '2', '2', '19');
INSERT INTO `time_level_correlation_hourly` VALUES ('19', '19', '3', '0', '20');
INSERT INTO `time_level_correlation_hourly` VALUES ('20', '9', '0', '0', '21');
INSERT INTO `time_level_correlation_hourly` VALUES ('21', '23', '4', '0', '22');
INSERT INTO `time_level_correlation_hourly` VALUES ('22', '12', '1', '0', '23');
INSERT INTO `time_level_correlation_hourly` VALUES ('23', '11', '3', '0', '24');

-- ----------------------------
-- Table structure for top5_keywords_per_area
-- ----------------------------
DROP TABLE IF EXISTS `top5_keywords_per_area`;
CREATE TABLE `top5_keywords_per_area` (
  `area` text,
  `word` text,
  `count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=317 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of top5_keywords_per_area
-- ----------------------------
INSERT INTO `top5_keywords_per_area` VALUES ('光明区', '地质灾害', '143', '1');
INSERT INTO `top5_keywords_per_area` VALUES ('光明区', '风险', '114', '2');
INSERT INTO `top5_keywords_per_area` VALUES ('光明区', '气象', '114', '3');
INSERT INTO `top5_keywords_per_area` VALUES ('光明区', '预警', '80', '4');
INSERT INTO `top5_keywords_per_area` VALUES ('光明区', '我市', '75', '5');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区', '地质灾害', '192', '6');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区', '气象', '172', '7');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区', '风险', '172', '8');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区', '发布', '121', '9');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区', '预警', '117', '10');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区等8个区', '地质灾害', '7', '11');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区等8个区', '气象', '6', '12');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区等8个区', '风险', '6', '13');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区等8个区', '年月日时', '4', '14');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区等8个区', '发布', '4', '15');
INSERT INTO `top5_keywords_per_area` VALUES ('光明新区等8个区', '预警', '4', '16');
INSERT INTO `top5_keywords_per_area` VALUES ('全市', '地质灾害', '3', '17');
INSERT INTO `top5_keywords_per_area` VALUES ('全市', '气象', '3', '18');
INSERT INTO `top5_keywords_per_area` VALUES ('全市', '风险', '3', '19');
INSERT INTO `top5_keywords_per_area` VALUES ('全市', '预警', '2', '20');
INSERT INTO `top5_keywords_per_area` VALUES ('全市', '边坡', '2', '21');
INSERT INTO `top5_keywords_per_area` VALUES ('全市', '发布', '2', '22');
INSERT INTO `top5_keywords_per_area` VALUES ('全市大鹏新区', '地质灾害', '4', '23');
INSERT INTO `top5_keywords_per_area` VALUES ('全市大鹏新区', '气象', '3', '24');
INSERT INTO `top5_keywords_per_area` VALUES ('全市大鹏新区', '风险', '3', '25');
INSERT INTO `top5_keywords_per_area` VALUES ('全市大鹏新区', '年月日时', '2', '26');
INSERT INTO `top5_keywords_per_area` VALUES ('全市大鹏新区', '发布', '2', '27');
INSERT INTO `top5_keywords_per_area` VALUES ('全市大鹏新区', '预警', '2', '28');
INSERT INTO `top5_keywords_per_area` VALUES ('全市陆地', '地质灾害', '250', '29');
INSERT INTO `top5_keywords_per_area` VALUES ('全市陆地', '气象', '222', '30');
INSERT INTO `top5_keywords_per_area` VALUES ('全市陆地', '风险', '222', '31');
INSERT INTO `top5_keywords_per_area` VALUES ('全市陆地', '发布', '150', '32');
INSERT INTO `top5_keywords_per_area` VALUES ('全市陆地', '预警', '149', '33');
INSERT INTO `top5_keywords_per_area` VALUES ('南山区', '地质灾害', '328', '34');
INSERT INTO `top5_keywords_per_area` VALUES ('南山区', '风险', '279', '35');
INSERT INTO `top5_keywords_per_area` VALUES ('南山区', '气象', '279', '36');
INSERT INTO `top5_keywords_per_area` VALUES ('南山区', '预警', '191', '37');
INSERT INTO `top5_keywords_per_area` VALUES ('南山区', '我市', '179', '38');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区', '地质灾害', '345', '39');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区', '风险', '281', '40');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区', '气象', '281', '41');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区', '预警', '198', '42');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区', '我市', '183', '43');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区和龙华区', '风险', '3', '44');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区和龙华区', '地质灾害', '3', '45');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区和龙华区', '气象', '3', '46');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区和龙华区', '边坡', '2', '47');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区和龙华区', '发布', '2', '48');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区和龙华区', '年月日时', '2', '49');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山区和龙华区', '预警', '2', '50');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '地质灾害', '2', '51');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '年月日时', '2', '52');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '新区', '2', '53');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '发布', '2', '54');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '盐田区', '1', '55');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '国土资源', '1', '56');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '大鹏', '1', '57');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '防御', '1', '58');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '现对', '1', '59');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '有效', '1', '60');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '气象局', '1', '61');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '时分', '1', '62');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '我市', '1', '63');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '做好', '1', '64');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '结合', '1', '65');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '各项', '1', '66');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '光明', '1', '67');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '有关', '1', '68');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '规划', '1', '69');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '工作', '1', '70');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '根据', '1', '71');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '地质', '1', '72');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '龙岗区', '1', '73');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '情况', '1', '74');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '环境', '1', '75');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '宝安区', '1', '76');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '目前', '1', '77');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '条件', '1', '78');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '降雨', '1', '79');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '时间', '1', '80');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '部门', '1', '81');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '委员会', '1', '82');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '山新', '1', '83');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '预警', '1', '84');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新', '联合', '1', '85');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新区', '地质灾害', '142', '86');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新区', '气象', '129', '87');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新区', '风险', '129', '88');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新区', '新区', '98', '89');
INSERT INTO `top5_keywords_per_area` VALUES ('坪山新区', '发布', '96', '90');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏区', '气象', '3', '91');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏区', '地质灾害', '3', '92');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏区', '风险', '3', '93');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏区', '我市', '2', '94');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏区', '边坡', '2', '95');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏区', '发布', '2', '96');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏区', '预警', '2', '97');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏新区', '地质灾害', '558', '98');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏新区', '气象', '457', '99');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏新区', '风险', '457', '100');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏新区', '预警', '323', '101');
INSERT INTO `top5_keywords_per_area` VALUES ('大鹏新区', '发布', '314', '102');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安', '气象', '3', '103');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安', '地质灾害', '3', '104');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安', '风险', '3', '105');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安', '预警', '2', '106');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安', '发布', '2', '107');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安', '新区', '2', '108');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安', '我市', '2', '109');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安', '边坡', '2', '110');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安', '年月日时', '2', '111');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安区', '地质灾害', '163', '112');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安区', '气象', '122', '113');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安区', '风险', '122', '114');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安区', '预警', '89', '115');
INSERT INTO `top5_keywords_per_area` VALUES ('宝安区', '年月日时', '84', '116');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明区', '地质灾害', '41', '117');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明区', '气象', '33', '118');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明区', '风险', '33', '119');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明区', '我市', '23', '120');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明区', '预警', '23', '121');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明新区', '地质灾害', '10', '122');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明新区', '气象', '9', '123');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明新区', '风险', '9', '124');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明新区', '我市', '6', '125');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明新区', '发布', '6', '126');
INSERT INTO `top5_keywords_per_area` VALUES ('我市光明新区', '预警', '6', '127');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域', '地质灾害', '124', '128');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域', '气象', '93', '129');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域', '风险', '93', '130');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域', '发布', '62', '131');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域', '预警', '62', '132');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域', '年月日时', '62', '133');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域', '我市', '62', '134');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域(不含深汕特别合作区)', '地质灾害', '4', '135');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域(不含深汕特别合作区)', '风险', '3', '136');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域(不含深汕特别合作区)', '气象', '3', '137');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域(不含深汕特别合作区)', '我市', '2', '138');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域(不含深汕特别合作区)', '发布', '2', '139');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域(不含深汕特别合作区)', '年月日时', '2', '140');
INSERT INTO `top5_keywords_per_area` VALUES ('我市全市陆域(不含深汕特别合作区)', '预警', '2', '141');
INSERT INTO `top5_keywords_per_area` VALUES ('我市南山区', '地质灾害', '212', '142');
INSERT INTO `top5_keywords_per_area` VALUES ('我市南山区', '风险', '167', '143');
INSERT INTO `top5_keywords_per_area` VALUES ('我市南山区', '气象', '167', '144');
INSERT INTO `top5_keywords_per_area` VALUES ('我市南山区', '预警', '114', '145');
INSERT INTO `top5_keywords_per_area` VALUES ('我市南山区', '我市', '110', '146');
INSERT INTO `top5_keywords_per_area` VALUES ('我市坪山区', '地质灾害', '58', '147');
INSERT INTO `top5_keywords_per_area` VALUES ('我市坪山区', '风险', '44', '148');
INSERT INTO `top5_keywords_per_area` VALUES ('我市坪山区', '气象', '44', '149');
INSERT INTO `top5_keywords_per_area` VALUES ('我市坪山区', '预警', '30', '150');
INSERT INTO `top5_keywords_per_area` VALUES ('我市坪山区', '我市', '30', '151');
INSERT INTO `top5_keywords_per_area` VALUES ('我市大鹏新区', '地质灾害', '162', '152');
INSERT INTO `top5_keywords_per_area` VALUES ('我市大鹏新区', '气象', '134', '153');
INSERT INTO `top5_keywords_per_area` VALUES ('我市大鹏新区', '风险', '134', '154');
INSERT INTO `top5_keywords_per_area` VALUES ('我市大鹏新区', '预警', '92', '155');
INSERT INTO `top5_keywords_per_area` VALUES ('我市大鹏新区', '我市', '91', '156');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安', '地质灾害', '7', '157');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安', '气象', '6', '158');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安', '风险', '6', '159');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安', '发布', '4', '160');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安', '预警', '4', '161');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安', '年月日时', '4', '162');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安', '我市', '4', '163');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安区', '地质灾害', '446', '164');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安区', '风险', '386', '165');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安区', '气象', '386', '166');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安区', '预警', '258', '167');
INSERT INTO `top5_keywords_per_area` VALUES ('我市宝安区', '我市', '257', '168');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对全市陆域(含深汕特别合作区)', '地质灾害', '4', '169');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对全市陆域(含深汕特别合作区)', '风险', '3', '170');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对全市陆域(含深汕特别合作区)', '气象', '3', '171');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对全市陆域(含深汕特别合作区)', '年月日时', '2', '172');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对全市陆域(含深汕特别合作区)', '我市', '2', '173');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对全市陆域(含深汕特别合作区)', '发布', '2', '174');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对全市陆域(含深汕特别合作区)', '预警', '2', '175');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对深汕特别合作区', '地质灾害', '4', '176');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对深汕特别合作区', '风险', '3', '177');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对深汕特别合作区', '气象', '3', '178');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对深汕特别合作区', '发布', '2', '179');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对深汕特别合作区', '预警', '2', '180');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对深汕特别合作区', '我市', '2', '181');
INSERT INTO `top5_keywords_per_area` VALUES ('我市对深汕特别合作区', '年月日时', '2', '182');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕合作区', '地质灾害', '28', '183');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕合作区', '气象', '24', '184');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕合作区', '风险', '24', '185');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕合作区', '预警', '16', '186');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕合作区', '我市', '16', '187');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕合作区', '年月日时', '16', '188');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕合作区', '发布', '16', '189');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别区', '地质灾害', '28', '190');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别区', '风险', '21', '191');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别区', '气象', '21', '192');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别区', '年月日时', '14', '193');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别区', '我市', '14', '194');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别区', '预警', '14', '195');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别区', '发布', '14', '196');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别合作区', '地质灾害', '62', '197');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别合作区', '气象', '49', '198');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别合作区', '风险', '49', '199');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别合作区', '预警', '35', '200');
INSERT INTO `top5_keywords_per_area` VALUES ('我市深汕特别合作区', '我市', '33', '201');
INSERT INTO `top5_keywords_per_area` VALUES ('我市盐田区', '地质灾害', '209', '202');
INSERT INTO `top5_keywords_per_area` VALUES ('我市盐田区', '风险', '169', '203');
INSERT INTO `top5_keywords_per_area` VALUES ('我市盐田区', '气象', '169', '204');
INSERT INTO `top5_keywords_per_area` VALUES ('我市盐田区', '预警', '117', '205');
INSERT INTO `top5_keywords_per_area` VALUES ('我市盐田区', '我市', '114', '206');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田', '气象', '3', '207');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田', '地质灾害', '3', '208');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田', '风险', '3', '209');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田', '发布', '2', '210');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田', '预警', '2', '211');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田', '边坡', '2', '212');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田', '我市', '2', '213');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田区', '地质灾害', '313', '214');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田区', '气象', '249', '215');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田区', '风险', '249', '216');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田区', '预警', '174', '217');
INSERT INTO `top5_keywords_per_area` VALUES ('我市福田区', '我市', '166', '218');
INSERT INTO `top5_keywords_per_area` VALUES ('我市罗湖区', '地质灾害', '185', '219');
INSERT INTO `top5_keywords_per_area` VALUES ('我市罗湖区', '气象', '154', '220');
INSERT INTO `top5_keywords_per_area` VALUES ('我市罗湖区', '风险', '154', '221');
INSERT INTO `top5_keywords_per_area` VALUES ('我市罗湖区', '预警', '106', '222');
INSERT INTO `top5_keywords_per_area` VALUES ('我市罗湖区', '我市', '104', '223');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华区', '地质灾害', '44', '224');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华区', '风险', '35', '225');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华区', '气象', '35', '226');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华区', '预警', '24', '227');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华区', '我市', '24', '228');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华新区', '地质灾害', '16', '229');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华新区', '气象', '15', '230');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华新区', '风险', '15', '231');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华新区', '我市', '10', '232');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华新区', '预警', '10', '233');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙华新区', '发布', '10', '234');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗', '地质灾害', '14', '235');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗', '风险', '12', '236');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗', '气象', '12', '237');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗', '预警', '8', '238');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗', '发布', '8', '239');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗', '年月日时', '8', '240');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗', '我市', '8', '241');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗区', '地质灾害', '456', '242');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗区', '气象', '395', '243');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗区', '风险', '395', '244');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗区', '预警', '269', '245');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗区', '我市', '262', '246');
INSERT INTO `top5_keywords_per_area` VALUES ('我市龙岗区', '发布', '262', '247');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕合作区', '地质灾害', '24', '248');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕合作区', '气象', '21', '249');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕合作区', '风险', '21', '250');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕合作区', '预警', '14', '251');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕合作区', '年月日时', '14', '252');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕合作区', '发布', '14', '253');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别区', '地质灾害', '92', '254');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别区', '风险', '69', '255');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别区', '气象', '69', '256');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别区', '我市', '46', '257');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别区', '发布', '46', '258');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别区', '年月日时', '46', '259');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别区', '预警', '46', '260');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别合作区', '地质灾害', '66', '261');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别合作区', '风险', '51', '262');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别合作区', '气象', '51', '263');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别合作区', '预警', '38', '264');
INSERT INTO `top5_keywords_per_area` VALUES ('深汕特别合作区', '我市', '34', '265');
INSERT INTO `top5_keywords_per_area` VALUES ('现对我市龙岗区', '地质灾害', '4', '266');
INSERT INTO `top5_keywords_per_area` VALUES ('现对我市龙岗区', '风险', '3', '267');
INSERT INTO `top5_keywords_per_area` VALUES ('现对我市龙岗区', '气象', '3', '268');
INSERT INTO `top5_keywords_per_area` VALUES ('现对我市龙岗区', '年月日时', '2', '269');
INSERT INTO `top5_keywords_per_area` VALUES ('现对我市龙岗区', '发布', '2', '270');
INSERT INTO `top5_keywords_per_area` VALUES ('现对我市龙岗区', '我市', '2', '271');
INSERT INTO `top5_keywords_per_area` VALUES ('现对我市龙岗区', '预警', '2', '272');
INSERT INTO `top5_keywords_per_area` VALUES ('盐田区', '地质灾害', '319', '273');
INSERT INTO `top5_keywords_per_area` VALUES ('盐田区', '风险', '261', '274');
INSERT INTO `top5_keywords_per_area` VALUES ('盐田区', '气象', '261', '275');
INSERT INTO `top5_keywords_per_area` VALUES ('盐田区', '预警', '186', '276');
INSERT INTO `top5_keywords_per_area` VALUES ('盐田区', '发布', '178', '277');
INSERT INTO `top5_keywords_per_area` VALUES ('福田区', '地质灾害', '297', '278');
INSERT INTO `top5_keywords_per_area` VALUES ('福田区', '气象', '259', '279');
INSERT INTO `top5_keywords_per_area` VALUES ('福田区', '风险', '259', '280');
INSERT INTO `top5_keywords_per_area` VALUES ('福田区', '发布', '177', '281');
INSERT INTO `top5_keywords_per_area` VALUES ('福田区', '预警', '174', '282');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区', '地质灾害', '449', '283');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区', '气象', '380', '284');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区', '风险', '380', '285');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区', '预警', '262', '286');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区', '发布', '253', '287');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区陆地', '地质灾害', '4', '288');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区陆地', '气象', '3', '289');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区陆地', '风险', '3', '290');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区陆地', '发布', '2', '291');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区陆地', '预警', '2', '292');
INSERT INTO `top5_keywords_per_area` VALUES ('罗湖区陆地', '年月日时', '2', '293');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华区', '地质灾害', '212', '294');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华区', '气象', '172', '295');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华区', '风险', '172', '296');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华区', '预警', '120', '297');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华区', '发布', '110', '298');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华区', '我市', '110', '299');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华区', '年月日时', '110', '300');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华新区', '地质灾害', '89', '301');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华新区', '风险', '81', '302');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华新区', '气象', '81', '303');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华新区', '新区', '65', '304');
INSERT INTO `top5_keywords_per_area` VALUES ('龙华新区', '发布', '60', '305');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗', '地质灾害', '10', '306');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗', '气象', '9', '307');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗', '风险', '9', '308');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗', '发布', '6', '309');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗', '预警', '6', '310');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗', '我市', '6', '311');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗区', '地质灾害', '282', '312');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗区', '风险', '225', '313');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗区', '气象', '225', '314');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗区', '预警', '161', '315');
INSERT INTO `top5_keywords_per_area` VALUES ('龙岗区', '发布', '156', '316');

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='用户表';

-- ----------------------------
-- Records of users
-- ----------------------------
INSERT INTO `users` VALUES ('1', 'admin', 'admin', 'upload/image1.jpg', '管理员', '2026-06-20 11:16:11');

-- ----------------------------
-- Table structure for warning_duration_distribution
-- ----------------------------
DROP TABLE IF EXISTS `warning_duration_distribution`;
CREATE TABLE `warning_duration_distribution` (
  `average_duration_hours` double DEFAULT NULL,
  `max_duration_hours` double DEFAULT NULL,
  `min_duration_hours` double DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of warning_duration_distribution
-- ----------------------------
INSERT INTO `warning_duration_distribution` VALUES ('17.18', '66.98', '0', '1');

-- ----------------------------
-- Table structure for warning_level_distribution
-- ----------------------------
DROP TABLE IF EXISTS `warning_level_distribution`;
CREATE TABLE `warning_level_distribution` (
  `warning_level` text,
  `count` int(11) DEFAULT NULL,
  `total_count` int(11) DEFAULT NULL,
  `percentage` double DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of warning_level_distribution
-- ----------------------------
INSERT INTO `warning_level_distribution` VALUES ('黄色', '655', '865', '75.72', '1');
INSERT INTO `warning_level_distribution` VALUES ('未知', '125', '865', '14.45', '2');
INSERT INTO `warning_level_distribution` VALUES ('橙色', '83', '865', '9.6', '3');
INSERT INTO `warning_level_distribution` VALUES ('红色', '2', '865', '0.23', '4');

-- ----------------------------
-- Table structure for word_frequency_for_wordcloud
-- ----------------------------
DROP TABLE IF EXISTS `word_frequency_for_wordcloud`;
CREATE TABLE `word_frequency_for_wordcloud` (
  `word` text,
  `count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of word_frequency_for_wordcloud
-- ----------------------------
INSERT INTO `word_frequency_for_wordcloud` VALUES ('地质灾害', '2792', '1');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('风险', '2310', '2');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('气象', '2308', '3');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('预警', '1588', '4');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('年月日时', '1339', '5');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('联合', '754', '6');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('黄色', '754', '7');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('气象局', '753', '8');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('规划', '753', '9');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('降雨', '751', '10');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('环境', '750', '11');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('条件', '750', '12');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('地质', '750', '13');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('现对', '749', '14');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('地区', '745', '15');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('上述', '744', '16');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('有效期', '744', '17');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('发生', '744', '18');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('深圳市', '740', '19');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('因素', '730', '20');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('边坡', '589', '21');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('部门', '475', '22');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('防御', '475', '23');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('第号', '474', '24');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('相关', '471', '25');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('各项', '461', '26');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('单位', '455', '27');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('自然资源', '428', '28');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('局与市', '426', '29');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('新区', '399', '30');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('国土资源', '330', '31');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('委员会', '327', '32');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('市民', '296', '33');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('远离', '296', '34');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('挡土墙', '296', '35');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('靠近', '293', '36');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('应立即', '293', '37');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('车辆', '293', '38');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('报警', '293', '39');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('避免', '293', '40');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('出现异常', '293', '41');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('沟谷', '293', '42');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('地带', '293', '43');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('发现', '293', '44');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('大鹏', '254', '45');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('龙岗区', '241', '46');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('福田区', '207', '47');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('罗湖区', '204', '48');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('宝安区', '197', '49');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('南山区', '187', '50');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('时分', '181', '51');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('盐田区', '175', '52');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('山区', '137', '53');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('光明', '132', '54');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('深汕', '121', '55');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('三级', '119', '56');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('全市', '113', '57');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('橙色', '88', '58');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('龙华区', '87', '59');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('合作', '87', '60');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('陆地', '76', '61');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('特别', '72', '62');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('生效', '70', '63');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('龙华', '41', '64');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('陆域', '35', '65');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('特别区', '34', '66');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('街道', '26', '67');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('二级', '14', '68');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('可能', '14', '69');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('不含', '13', '70');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('时间', '11', '71');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('有效', '11', '72');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('更正', '7', '73');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('东湖', '7', '74');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('龙岗', '7', '75');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('莲塘', '7', '76');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('东晓', '6', '77');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('黄贝', '6', '78');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('宝安', '6', '79');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('办事处', '6', '80');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('山洪', '5', '81');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('提醒', '5', '82');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('盐田', '5', '83');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('南澳', '4', '84');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('灾害', '4', '85');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('错发', '3', '86');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('主管部门', '3', '87');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('区政府', '3', '88');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('安全', '3', '89');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('注意', '3', '90');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('以及', '3', '91');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('清水河', '3', '92');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('马峦', '3', '93');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('现于', '3', '94');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('刚刚', '3', '95');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('区域', '3', '96');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('自身', '3', '97');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('沙头角', '3', '98');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('分区', '3', '99');
INSERT INTO `word_frequency_for_wordcloud` VALUES ('南山', '3', '100');

-- ----------------------------
-- Table structure for yearly_warning_trend
-- ----------------------------
DROP TABLE IF EXISTS `yearly_warning_trend`;
CREATE TABLE `yearly_warning_trend` (
  `year` int(11) DEFAULT NULL,
  `warning_count` int(11) DEFAULT NULL,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4;

-- ----------------------------
-- Records of yearly_warning_trend
-- ----------------------------
INSERT INTO `yearly_warning_trend` VALUES ('2012', '19', '1');
INSERT INTO `yearly_warning_trend` VALUES ('2013', '57', '2');
INSERT INTO `yearly_warning_trend` VALUES ('2014', '38', '3');
INSERT INTO `yearly_warning_trend` VALUES ('2015', '50', '4');
INSERT INTO `yearly_warning_trend` VALUES ('2016', '108', '5');
INSERT INTO `yearly_warning_trend` VALUES ('2017', '81', '6');
INSERT INTO `yearly_warning_trend` VALUES ('2018', '65', '7');
INSERT INTO `yearly_warning_trend` VALUES ('2019', '71', '8');
INSERT INTO `yearly_warning_trend` VALUES ('2020', '61', '9');
INSERT INTO `yearly_warning_trend` VALUES ('2021', '77', '10');
INSERT INTO `yearly_warning_trend` VALUES ('2022', '83', '11');
INSERT INTO `yearly_warning_trend` VALUES ('2023', '65', '12');
INSERT INTO `yearly_warning_trend` VALUES ('2024', '90', '13');

-- ----------------------------
-- Table structure for yonghu
-- ----------------------------
DROP TABLE IF EXISTS `yonghu`;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `nianling` int(11) DEFAULT NULL COMMENT '年龄',
  `lianxifangshi` varchar(200) DEFAULT NULL COMMENT '联系方式',
  `status` int(11) DEFAULT '0' COMMENT '状态',
  `passwordwrongnum` int(11) DEFAULT '0' COMMENT '密码错误次数',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8 COMMENT='用户';

-- ----------------------------
-- Records of yonghu
-- ----------------------------
INSERT INTO `yonghu` VALUES ('11', '2026-06-20 11:16:11', '用户账号1', '123456', '用户姓名1', 'upload/yonghu_touxiang1.jpg', '男', '1', '13823888881', '0', '0');
INSERT INTO `yonghu` VALUES ('12', '2026-06-20 11:16:11', '用户账号2', '123456', '用户姓名2', 'upload/yonghu_touxiang2.jpg', '男', '2', '13823888882', '0', '0');
INSERT INTO `yonghu` VALUES ('13', '2026-06-20 11:16:11', '用户账号3', '123456', '用户姓名3', 'upload/yonghu_touxiang3.jpg', '男', '3', '13823888883', '0', '0');
INSERT INTO `yonghu` VALUES ('14', '2026-06-20 11:16:11', '用户账号4', '123456', '用户姓名4', 'upload/yonghu_touxiang4.jpg', '男', '4', '13823888884', '0', '0');
INSERT INTO `yonghu` VALUES ('15', '2026-06-20 11:16:11', '用户账号5', '123456', '用户姓名5', 'upload/yonghu_touxiang5.jpg', '男', '5', '13823888885', '0', '0');
INSERT INTO `yonghu` VALUES ('16', '2026-06-20 11:16:11', '用户账号6', '123456', '用户姓名6', 'upload/yonghu_touxiang6.jpg', '男', '6', '13823888886', '0', '0');
INSERT INTO `yonghu` VALUES ('17', '2026-06-20 11:16:11', '用户账号7', '123456', '用户姓名7', 'upload/yonghu_touxiang7.jpg', '男', '7', '13823888887', '0', '0');
INSERT INTO `yonghu` VALUES ('18', '2026-06-20 11:16:11', '用户账号8', '123456', '用户姓名8', 'upload/yonghu_touxiang8.jpg', '男', '8', '13823888888', '0', '0');
INSERT INTO `yonghu` VALUES ('19', '2025-06-19 09:10:19', '11', '11', '测试用户', 'upload/yonghu_touxiang1.jpg', '男', '9', '13888888888', '0', '0');
