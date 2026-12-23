-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: resource_booking
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `equipments`
--

DROP TABLE IF EXISTS `equipments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipments` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `lab_id` int NOT NULL COMMENT '所属研发空间',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备名称',
  `description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '说明',
  `img` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图片',
  `spec` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '型号规格',
  `quantity` int NOT NULL COMMENT '数量',
  `status` int NOT NULL COMMENT '状态：0-维修，1-正常',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `lab_id` (`lab_id`),
  CONSTRAINT `equipments_ibfk_1` FOREIGN KEY (`lab_id`) REFERENCES `labs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='研发空间设备表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipments`
--

LOCK TABLES `equipments` WRITE;
/*!40000 ALTER TABLE `equipments` DISABLE KEYS */;
INSERT INTO `equipments` VALUES (1,1,'RTX4090','深度学习训练显卡',NULL,'24G 显存',2,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(2,1,'开发主机','研发编译与功能验证',NULL,'i7 / 32G / 1T SSD',20,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(3,1,'投影仪','方案评审',NULL,'1080P',1,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(4,1,'千兆交换机','机房组网',NULL,'24 口',1,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(5,2,'示波器','电路波形观测',NULL,'100MHz 双通道',8,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(6,2,'信号发生器','信号源测试',NULL,'DDS 60MHz',6,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(7,2,'数字万用表','电子测量',NULL,'4 位半',10,0,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(8,2,'直流稳压电源','电路供电',NULL,'30V 5A',8,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(9,3,'光学测试台','光路校准',NULL,'1.2m 隔振台',4,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(10,3,'氦氖激光器','光学性能测试',NULL,'632.8nm',2,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(11,3,'力学轨道','运动参数验证',NULL,'气垫导轨 1.5m',3,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(12,3,'分光计','光谱测量',NULL,'0.1° 精度',4,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(13,4,'电子天平','试剂称量',NULL,'0.1mg',6,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(14,4,'离心机','样品分离',NULL,'4000rpm',2,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(15,4,'通风橱','材料样品处理',NULL,'1.5m',3,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(16,4,'pH 计','溶液酸碱度',NULL,'0.01pH',4,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(17,5,'显微镜','细胞观察',NULL,'1000x 光学',10,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(18,5,'恒温培养箱','菌种培养',NULL,'室温 ~ 60℃',2,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(19,5,'移液器','微量取样',NULL,'0.5-10μL',20,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(20,5,'PCR 仪','基因扩增',NULL,'96 孔',1,0,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(21,6,'GPU 训练服务器','大模型微调',NULL,'2 * RTX4090 / 128G',1,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(22,6,'RTX4090','深度学习训练显卡',NULL,'24G 显存',4,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(23,6,'深度相机','视觉数据采集',NULL,'RealSense D435i',3,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(24,6,'标注工作站','数据集标注',NULL,'i9 / 64G',6,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(25,7,'UR5 机械臂','机械臂联调验证',NULL,'负载 5kg',2,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(26,7,'Livox 激光雷达','SLAM 建图',NULL,'Mid-360',3,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(27,7,'RealSense 深度相机','视觉抓取',NULL,'D435i',4,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(28,7,'Jetson Orin','边缘计算',NULL,'32G',4,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(29,8,'开发主机','项目协同开发',NULL,'i7 / 32G / 1T SSD',40,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(30,8,'显示器','双屏开发',NULL,'27 寸 2K',40,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(31,8,'投影仪','项目评审',NULL,'1080P',2,1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(32,8,'代码服务器','Git 与 CI',NULL,'8 核 / 32G',1,1,'2026-09-16 18:56:36','2026-09-16 18:57:14');
/*!40000 ALTER TABLE `equipments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labs`
--

DROP TABLE IF EXISTS `labs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labs` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `description` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '简介',
  `img` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '封面',
  `location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '位置',
  `capacity` int NOT NULL COMMENT '容量',
  `open_time` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '开放开始时间',
  `close_time` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '开放结束时间',
  `status` int NOT NULL COMMENT '状态, 0-关闭，1-开放',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='研发空间信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labs`
--

LOCK TABLES `labs` WRITE;
/*!40000 ALTER TABLE `labs` DISABLE KEYS */;
INSERT INTO `labs` VALUES (1,'研发工位区','研发工位区',NULL,'研发中心102',20,'09:00','18:00',1,'2026-09-16 11:32:38','2026-09-16 12:04:27'),(2,'硬件调试区','硬件调试区',NULL,'研发中心201',20,'08:00','18:00',1,'2026-09-16 11:59:04','2026-09-16 12:04:06'),(3,'精密测量区','精密测量区',NULL,'研发中心101',20,'08:00','18:00',1,'2026-09-16 11:59:52','2026-09-16 12:03:56'),(4,'材料测试区','材料测试区',NULL,'研发中心301',20,'08:00','18:00',1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(5,'样品分析区','样品分析区',NULL,'研发中心302',20,'08:00','18:00',1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(6,'模型评测区','模型评测区',NULL,'研发中心401',30,'08:00','18:00',1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(7,'机器人联调区','机器人联调区',NULL,'研发中心402',20,'09:00','17:00',1,'2026-09-16 18:56:36','2026-09-16 18:56:36'),(8,'项目协作区','项目协作区',NULL,'研发中心501',40,'08:00','20:00',1,'2026-09-16 18:56:36','2026-09-16 18:56:36');
/*!40000 ALTER TABLE `labs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` int NOT NULL COMMENT '预约人',
  `lab_id` int NOT NULL COMMENT '研发空间',
  `equipment_id` int DEFAULT NULL COMMENT '设备，空表示预约研发空间',
  `date` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '预约日期',
  `start_time` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '开始时间',
  `end_time` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '结束时间',
  `remark` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '备注',
  `status` int NOT NULL COMMENT '预约状态 0待审核，1已通过，2已拒绝，3已取消',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `lab_id` (`lab_id`),
  KEY `equipment_id` (`equipment_id`),
  CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`lab_id`) REFERENCES `labs` (`id`),
  CONSTRAINT `reservations_ibfk_3` FOREIGN KEY (`equipment_id`) REFERENCES `equipments` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='预约信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
-- Runtime seed rows omitted from public source.
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '名称',
  `role` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色：member-成员，admin-管理员',
  `email` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '邮箱',
  `phone` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '手机号',
  `avatar` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '头像',
  `status` int NOT NULL COMMENT '状态：0-禁用，1-正常',
  `create_time` datetime NOT NULL COMMENT '创建时间',
  `update_time` datetime NOT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户信息表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1, 'demo_admin', '$2b$10$rGYa7GboBCistzf7jtJJ2el6fSK.MkuLqrtM0NmRj98bm.lHtLI1u', '演示用户1', 'admin', 'demo1@example.invalid', NULL, NULL, 1, '2026-09-11 15:30:07', '2026-09-16 10:49:56'), (2, 'demo_user_2', '$2b$10$giplzVBJ45vx8zio2AjLru5bTs3JAd8ZCnE3/17xqxEpC94B8yO6G', '演示用户2', 'member', 'demo2@example.invalid', NULL, NULL, 0, '2026-09-11 15:28:02', '2026-09-11 15:28:02'), (3, 'demo_user_3', '$2b$10$rITOcjzs8V2IDt2IbVZPFu4YT5q7FrlpN.E0Gvhu0N7uWJqKKUxIG', '演示用户3', 'member', 'demo3@example.invalid', NULL, NULL, 1, '2026-09-11 15:29:12', '2026-09-17 16:39:34'), (4, 'demo_user_4', '$2b$10$m0qyQWs4ad52tovE0pgcZOu5h2WJ6xvOPBrwMiyqokYk8Hc6DCP6.', '演示用户4', 'member', 'demo4@example.invalid', NULL, NULL, 1, '2026-09-09 16:56:41', '2026-09-17 09:51:10'), (9, 'demo_user_9', '$2b$10$d/mQKAHtaPqlntJX4ZpzC.zNv/HNi5HFiak8dOfzYE1cA.FV51XF6', '演示用户9', 'member', 'demo9@example.invalid', NULL, NULL, 1, '2026-09-15 18:40:28', '2026-09-15 18:40:28'), (10, 'demo_user_10', '$2b$10$L9thHRxyzB.GLidN1DnwVerIxHcgk3c1aiaCR2d.C0iNvewalkBrO', '演示用户10', 'member', 'demo10@example.invalid', NULL, NULL, 1, '2026-09-15 18:50:06', '2026-09-15 18:50:06');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'resource_booking'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-09-21 14:44:27
