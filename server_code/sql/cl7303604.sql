-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl7303604
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl7303604`
--

/*!40000 DROP DATABASE IF EXISTS `cl7303604`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl7303604` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl7303604`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jieguotongzhi`
--

DROP TABLE IF EXISTS `jieguotongzhi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jieguotongzhi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `qingjiariqi` date NOT NULL COMMENT '请假日期',
  `qingjiatianshu` varchar(200) DEFAULT NULL COMMENT '请假天数',
  `kechengmingcheng` varchar(200) NOT NULL COMMENT '课程名称',
  `qingjiayuanyin` varchar(200) NOT NULL COMMENT '请假原因',
  `shenpiqingkuang` varchar(200) DEFAULT NULL COMMENT '审批情况',
  `tongzhishijian` datetime DEFAULT NULL COMMENT '通知时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706974183003 DEFAULT CHARSET=utf8 COMMENT='结果通知';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jieguotongzhi`
--

LOCK TABLES `jieguotongzhi` WRITE;
/*!40000 ALTER TABLE `jieguotongzhi` DISABLE KEYS */;
INSERT INTO `jieguotongzhi` VALUES (61,'2024-02-03 15:22:26','学号1','学生姓名1','2024-02-03','请假天数1','课程名称1','请假原因1','审批情况1','2024-02-03 23:22:26'),(62,'2024-02-03 15:22:26','学号2','学生姓名2','2024-02-03','请假天数2','课程名称2','请假原因2','审批情况2','2024-02-03 23:22:26'),(63,'2024-02-03 15:22:26','学号3','学生姓名3','2024-02-03','请假天数3','课程名称3','请假原因3','审批情况3','2024-02-03 23:22:26'),(64,'2024-02-03 15:22:26','学号4','学生姓名4','2024-02-03','请假天数4','课程名称4','请假原因4','审批情况4','2024-02-03 23:22:26'),(65,'2024-02-03 15:22:26','学号5','学生姓名5','2024-02-03','请假天数5','课程名称5','请假原因5','审批情况5','2024-02-03 23:22:26'),(66,'2024-02-03 15:22:26','学号6','学生姓名6','2024-02-03','请假天数6','课程名称6','请假原因6','审批情况6','2024-02-03 23:22:26'),(1706974183002,'2024-02-03 15:29:42','1','1','2024-02-03','2','数学','病假','已通过','2024-02-03 23:29:40');
/*!40000 ALTER TABLE `jieguotongzhi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-02-03 15:22:26','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"结果通知\",\"menuJump\":\"列表\",\"tableName\":\"jieguotongzhi\"}],\"fontClass\":\"icon-common22\",\"menu\":\"结果通知管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-circle\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"学生\",\"menuJump\":\"列表\",\"tableName\":\"xuesheng\"}],\"fontClass\":\"icon-user6\",\"menu\":\"学生管理\",\"unicode\":\"&#xef9c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"学生请假统计\",\"审批\"],\"menu\":\"请假申请\",\"menuJump\":\"列表\",\"tableName\":\"qingjiashenqing\"}],\"fontClass\":\"icon-common3\",\"menu\":\"请假申请管理\",\"unicode\":\"&#xeda5;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"请假统计\",\"通知\"],\"menu\":\"请假审批\",\"menuJump\":\"列表\",\"tableName\":\"qingjiashenpi\"}],\"fontClass\":\"icon-common26\",\"menu\":\"请假审批管理\",\"unicode\":\"&#xee2b;\"}],\"frontMenu\":[],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"学生请假统计\"],\"menu\":\"请假申请\",\"menuJump\":\"列表\",\"tableName\":\"qingjiashenqing\"}],\"fontClass\":\"icon-common3\",\"menu\":\"请假申请管理\",\"unicode\":\"&#xeda5;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"请假审批\",\"menuJump\":\"列表\",\"tableName\":\"qingjiashenpi\"}],\"fontClass\":\"icon-common26\",\"menu\":\"请假审批管理\",\"unicode\":\"&#xee2b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"结果通知\",\"menuJump\":\"列表\",\"tableName\":\"jieguotongzhi\"}],\"fontClass\":\"icon-common22\",\"menu\":\"结果通知管理\",\"unicode\":\"&#xee04;\"}],\"frontMenu\":[],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"学生\",\"tableName\":\"xuesheng\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qingjiashenpi`
--

DROP TABLE IF EXISTS `qingjiashenpi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qingjiashenpi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `qingjiariqi` date NOT NULL COMMENT '请假日期',
  `kechengmingcheng` varchar(200) NOT NULL COMMENT '课程名称',
  `qingjiatianshu` varchar(200) DEFAULT NULL COMMENT '请假天数',
  `qingjiayuanyin` varchar(200) NOT NULL COMMENT '请假原因',
  `shenpiqingkuang` varchar(200) DEFAULT NULL COMMENT '审批情况',
  `shenpishijian` datetime DEFAULT NULL COMMENT '审批时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706974173295 DEFAULT CHARSET=utf8 COMMENT='请假审批';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qingjiashenpi`
--

LOCK TABLES `qingjiashenpi` WRITE;
/*!40000 ALTER TABLE `qingjiashenpi` DISABLE KEYS */;
INSERT INTO `qingjiashenpi` VALUES (51,'2024-02-03 15:22:26','学号1','学生姓名1','2024-02-03','课程名称1','请假天数1','请假原因1','已通过','2024-02-03 23:22:26'),(52,'2024-02-03 15:22:26','学号2','学生姓名2','2024-02-03','课程名称2','请假天数2','请假原因2','已通过','2024-02-03 23:22:26'),(53,'2024-02-03 15:22:26','学号3','学生姓名3','2024-02-03','课程名称3','请假天数3','请假原因3','已通过','2024-02-03 23:22:26'),(54,'2024-02-03 15:22:26','学号4','学生姓名4','2024-02-03','课程名称4','请假天数4','请假原因4','已通过','2024-02-03 23:22:26'),(55,'2024-02-03 15:22:26','学号5','学生姓名5','2024-02-03','课程名称5','请假天数5','请假原因5','已通过','2024-02-03 23:22:26'),(56,'2024-02-03 15:22:26','学号6','学生姓名6','2024-02-03','课程名称6','请假天数6','请假原因6','已通过','2024-02-03 23:22:26'),(1706974173294,'2024-02-03 15:29:33','1','1','2024-02-03','数学','2','病假','已通过','2024-02-03 23:29:29');
/*!40000 ALTER TABLE `qingjiashenpi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qingjiashenqing`
--

DROP TABLE IF EXISTS `qingjiashenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `qingjiashenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `qingjiariqi` date NOT NULL COMMENT '请假日期',
  `qingjiatianshu` double DEFAULT NULL COMMENT '请假天数',
  `kechengmingcheng` varchar(200) NOT NULL COMMENT '课程名称',
  `qingjiayuanyin` varchar(200) NOT NULL COMMENT '请假原因',
  `shenpizhuangtai` varchar(200) DEFAULT NULL COMMENT '审批状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706974139058 DEFAULT CHARSET=utf8 COMMENT='请假申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qingjiashenqing`
--

LOCK TABLES `qingjiashenqing` WRITE;
/*!40000 ALTER TABLE `qingjiashenqing` DISABLE KEYS */;
INSERT INTO `qingjiashenqing` VALUES (41,'2024-02-03 15:22:26','学号1','学生姓名1','2024-02-03',1,'课程名称1','请假原因1','已审批'),(42,'2024-02-03 15:22:26','学号2','学生姓名2','2024-02-03',2,'课程名称2','请假原因2','已审批'),(43,'2024-02-03 15:22:26','学号3','学生姓名3','2024-02-03',3,'课程名称3','请假原因3','已审批'),(44,'2024-02-03 15:22:26','学号4','学生姓名4','2024-02-03',4,'课程名称4','请假原因4','已审批'),(45,'2024-02-03 15:22:26','学号5','学生姓名5','2024-02-03',5,'课程名称5','请假原因5','已审批'),(46,'2024-02-03 15:22:26','学号6','学生姓名6','2024-02-03',6,'课程名称6','请假原因6','已审批'),(1706974139057,'2024-02-03 15:28:58','1','1','2024-02-03',2,'数学','病假','已审批');
/*!40000 ALTER TABLE `qingjiashenqing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `smsregistercode`
--

DROP TABLE IF EXISTS `smsregistercode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `smsregistercode` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `mobile` varchar(200) NOT NULL COMMENT '手机',
  `role` varchar(200) NOT NULL COMMENT '角色',
  `code` varchar(200) NOT NULL COMMENT '验证码',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8 COMMENT='短信验证码';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `smsregistercode`
--

LOCK TABLES `smsregistercode` WRITE;
/*!40000 ALTER TABLE `smsregistercode` DISABLE KEYS */;
INSERT INTO `smsregistercode` VALUES (71,'2024-02-03 15:22:26','手机1','角色1','验证码1'),(72,'2024-02-03 15:22:26','手机2','角色2','验证码2'),(73,'2024-02-03 15:22:26','手机3','角色3','验证码3'),(74,'2024-02-03 15:22:26','手机4','角色4','验证码4'),(75,'2024-02-03 15:22:26','手机5','角色5','验证码5'),(76,'2024-02-03 15:22:26','手机6','角色6','验证码6'),(77,'2024-02-03 15:28:21','13612312312','学生','917080');
/*!40000 ALTER TABLE `smsregistercode` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1706974114156,'1','xuesheng','学生','8h50iybetk7pfyxx940w801prbgx1ipn','2024-02-03 15:28:39','2024-02-03 16:30:43'),(2,1,'admin','users','管理员','x823ozqqskbpmq3f77sitlcifo3m89j0','2024-02-03 15:29:23','2024-02-03 16:31:15');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-02-03 15:22:26','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xuesheng`
--

DROP TABLE IF EXISTS `xuesheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xuesheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) NOT NULL COMMENT '学号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `xueshengxingming` varchar(200) NOT NULL COMMENT '学生姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `mobile` varchar(200) DEFAULT NULL COMMENT '手机号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xuehao` (`xuehao`),
  UNIQUE KEY `mobile` (`mobile`)
) ENGINE=InnoDB AUTO_INCREMENT=1706974114157 DEFAULT CHARSET=utf8 COMMENT='学生';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xuesheng`
--

LOCK TABLES `xuesheng` WRITE;
/*!40000 ALTER TABLE `xuesheng` DISABLE KEYS */;
INSERT INTO `xuesheng` VALUES (31,'2024-02-03 15:22:26','学号1','123456','学生姓名1','file/xueshengTouxiang1.jpg','男','19819881111'),(32,'2024-02-03 15:22:26','学号2','123456','学生姓名2','file/xueshengTouxiang2.jpg','男','19819881112'),(33,'2024-02-03 15:22:26','学号3','123456','学生姓名3','file/xueshengTouxiang3.jpg','男','19819881113'),(34,'2024-02-03 15:22:26','学号4','123456','学生姓名4','file/xueshengTouxiang4.jpg','男','19819881114'),(35,'2024-02-03 15:22:26','学号5','123456','学生姓名5','file/xueshengTouxiang5.jpg','男','19819881115'),(36,'2024-02-03 15:22:26','学号6','123456','学生姓名6','file/xueshengTouxiang6.jpg','男','19819881116'),(1706974114156,'2024-02-03 15:28:34','1','1','1','file/1706974091586.jpg','女','13612312312');
/*!40000 ALTER TABLE `xuesheng` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-02-20 20:33:53
