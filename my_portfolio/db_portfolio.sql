-- MySQL dump 10.13  Distrib 8.4.13, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_portfolio
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Current Database: `db_portfolio`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `db_portfolio` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `db_portfolio`;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',3,'add_permission'),(6,'Can change permission',3,'change_permission'),(7,'Can delete permission',3,'delete_permission'),(8,'Can view permission',3,'view_permission'),(9,'Can add group',2,'add_group'),(10,'Can change group',2,'change_group'),(11,'Can delete group',2,'delete_group'),(12,'Can view group',2,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add contact message',7,'add_contactmessage'),(26,'Can change contact message',7,'change_contactmessage'),(27,'Can delete contact message',7,'delete_contactmessage'),(28,'Can view contact message',7,'view_contactmessage'),(29,'Can add education',8,'add_education'),(30,'Can change education',8,'change_education'),(31,'Can delete education',8,'delete_education'),(32,'Can view education',8,'view_education'),(33,'Can add experience',9,'add_experience'),(34,'Can change experience',9,'change_experience'),(35,'Can delete experience',9,'delete_experience'),(36,'Can view experience',9,'view_experience'),(37,'Can add profile',10,'add_profile'),(38,'Can change profile',10,'change_profile'),(39,'Can delete profile',10,'delete_profile'),(40,'Can view profile',10,'view_profile'),(41,'Can add project',11,'add_project'),(42,'Can change project',11,'change_project'),(43,'Can delete project',11,'delete_project'),(44,'Can view project',11,'view_project'),(45,'Can add skill',12,'add_skill'),(46,'Can change skill',12,'change_skill'),(47,'Can delete skill',12,'delete_skill'),(48,'Can view skill',12,'view_skill');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1500000$LHgusuNSMSApia5IJEX6pW$k79nQ/rilN2zqVKYszayUqnLiL4xbzAoNExAy9hbq5c=','2026-11-28 02:40:44.000000',1,'niazenayafreitas','Nia','Zenaya Freitas','25111niazenaya@gmail.com',1,1,'2026-11-28 02:38:02.000000');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE utf8mb4_unicode_ci,
  `object_repr` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2026-11-28 03:24:05.447591','1','Nia Zenaya Freitas',1,'[{\"added\": {}}]',10,1),(2,'2026-11-28 03:24:58.880194','1','Nia Zenaya Freitas',2,'[{\"changed\": {\"fields\": [\"Photo\"]}}]',10,1),(3,'2026-11-28 03:25:32.229488','1','Nia Zenaya Freitas',2,'[]',10,1),(4,'2026-11-28 03:33:37.965559','1','Nia Zenaya Freitas',2,'[{\"changed\": {\"fields\": [\"Photo\"]}}]',10,1),(5,'2026-11-28 03:33:47.205612','1','Nia Zenaya Freitas',2,'[{\"changed\": {\"fields\": [\"Photo\"]}}]',10,1),(6,'2026-11-28 03:33:49.018069','1','Nia Zenaya Freitas',2,'[]',10,1),(7,'2026-11-28 03:34:47.703277','1','Nia Zenaya Freitas',2,'[]',10,1),(8,'2026-11-28 03:56:18.592088','1','Nia Zenaya Freitas',2,'[{\"changed\": {\"fields\": [\"Biography\"]}}]',10,1),(9,'2026-11-28 04:02:17.150583','1','Nia Zenaya Freitas',2,'[{\"changed\": {\"fields\": [\"Birthplace\"]}}]',10,1),(10,'2026-11-28 04:10:40.554212','1','Universidade Nacional Timor Lorosa\'e',1,'[{\"added\": {}}]',8,1),(11,'2026-11-28 04:20:26.865146','1','Python',1,'[{\"added\": {}}]',12,1),(12,'2026-11-28 04:20:37.855108','2','HTML',1,'[{\"added\": {}}]',12,1),(13,'2026-11-28 04:20:49.668717','3','CSS',1,'[{\"added\": {}}]',12,1),(14,'2026-11-28 04:21:08.599046','4','JavaScript',1,'[{\"added\": {}}]',12,1),(15,'2026-11-28 04:21:19.606300','5','PHP',1,'[{\"added\": {}}]',12,1),(16,'2026-11-28 04:21:48.408000','6','DJANGO',1,'[{\"added\": {}}]',12,1),(17,'2026-11-28 04:22:00.092870','6','Django',2,'[{\"changed\": {\"fields\": [\"Name\"]}}]',12,1),(18,'2026-11-28 04:22:17.899412','7','MySQL',1,'[{\"added\": {}}]',12,1),(19,'2026-11-28 04:36:19.529099','1','Student Management CRUD System',1,'[{\"added\": {}}]',11,1),(20,'2026-11-28 04:36:52.845520','1','Student Management CRUD System',2,'[{\"changed\": {\"fields\": [\"Project link\"]}}]',11,1),(21,'2026-11-28 04:49:44.218889','1','Student Management CRUD System',2,'[{\"changed\": {\"fields\": [\"Image\"]}}]',11,1),(22,'2026-11-28 05:20:44.301606','7','MySQL',2,'[]',12,1),(23,'2026-11-28 05:20:45.989087','6','Django',2,'[]',12,1),(24,'2026-11-28 05:20:48.029366','5','PHP',2,'[]',12,1),(25,'2026-11-28 05:20:49.574694','4','JavaScript',2,'[]',12,1),(26,'2026-11-28 05:20:51.050079','2','HTML',2,'[]',12,1),(27,'2026-11-28 05:20:52.191222','3','CSS',2,'[]',12,1),(28,'2026-11-28 05:20:53.947466','1','Python',2,'[]',12,1),(29,'2026-11-28 05:31:56.125559','7','MySQL',2,'[]',12,1),(30,'2026-11-28 05:32:01.914006','6','Django',2,'[]',12,1),(31,'2026-11-28 05:32:07.829632','5','PHP',2,'[]',12,1),(32,'2026-11-28 05:32:13.653621','4','JavaScript',2,'[]',12,1),(33,'2026-11-28 05:32:19.060791','3','CSS',2,'[]',12,1),(34,'2026-11-28 05:32:24.822215','2','HTML',2,'[]',12,1),(35,'2026-11-28 05:32:33.270002','1','Python',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(36,'2026-11-28 05:44:24.119900','1','Python',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(37,'2026-11-28 06:06:49.732435','7','MySQL',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(38,'2026-11-28 06:06:53.505105','6','Django',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(39,'2026-11-28 06:06:56.126590','5','PHP',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(40,'2026-11-28 06:06:58.271788','4','JavaScript',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(41,'2026-11-28 06:07:01.235955','3','CSS',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(42,'2026-11-28 06:07:04.061239','2','HTML',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(43,'2026-11-28 06:07:06.625330','1','Python',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(44,'2026-11-28 06:07:08.689216','2','HTML',2,'[]',12,1),(45,'2026-11-28 06:07:10.570379','3','CSS',2,'[]',12,1),(46,'2026-11-28 06:07:12.296632','4','JavaScript',2,'[]',12,1),(47,'2026-11-28 06:07:14.025870','5','PHP',2,'[]',12,1),(48,'2026-11-28 06:07:16.180199','6','Django',2,'[]',12,1),(49,'2026-11-28 06:07:17.813088','7','MySQL',2,'[]',12,1),(50,'2026-11-28 06:09:26.353004','7','MySQL',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(51,'2026-11-28 06:09:26.396566','7','MySQL',2,'[]',12,1),(52,'2026-11-28 06:09:51.688832','2','HTML',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(53,'2026-11-28 06:10:00.748686','2','HTML',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(54,'2026-11-28 06:10:06.057352','6','Django',2,'[]',12,1),(55,'2026-11-28 06:10:08.111505','5','PHP',2,'[]',12,1),(56,'2026-11-28 06:10:09.925322','4','JavaScript',2,'[]',12,1),(57,'2026-11-28 06:10:12.090294','7','MySQL',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',12,1),(58,'2026-11-28 06:47:45.992692','1','Universidade Nacional Timor Lorosa\'e',2,'[]',8,1),(59,'2026-11-28 06:50:32.887495','2','CAFE Viqueque',1,'[{\"added\": {}}]',8,1),(60,'2026-11-28 06:50:55.958502','1','Universidade Nacional Timor Lorosa\'e',2,'[{\"changed\": {\"fields\": [\"End year\"]}}]',8,1),(61,'2026-11-28 06:51:17.991187','1','Universidade Nacional Timor Lorosa\'e',2,'[{\"changed\": {\"fields\": [\"End year\"]}}]',8,1),(62,'2026-11-28 06:58:29.294206','2','CAFE Viqueque',2,'[{\"changed\": {\"fields\": [\"Description\"]}}]',8,1),(63,'2026-11-28 07:17:14.019339','2','Personal Portfolio Website - Blogger',1,'[{\"added\": {}}]',11,1),(64,'2026-11-29 11:02:12.951631','1','niazenayafreitas',2,'[{\"changed\": {\"fields\": [\"First name\", \"Last name\"]}}]',4,1),(65,'2026-11-29 11:03:19.471090','1','Nia Zenaya Freitas',2,'[{\"changed\": {\"fields\": [\"Biography\"]}}]',10,1),(66,'2026-11-29 11:03:48.833349','1','Nia Zenaya Freitas',2,'[{\"changed\": {\"fields\": [\"Profession\"]}}]',10,1),(67,'2026-11-29 11:36:00.473519','1','Universidade Nacional Timor Lorosa\'e',2,'[{\"changed\": {\"fields\": [\"Description\"]}}]',8,1),(68,'2026-11-29 11:36:27.379674','1','Universidade Nacional Timor Lorosa\'e',2,'[{\"changed\": {\"fields\": [\"Description\"]}}]',8,1),(69,'2026-11-29 11:40:29.623064','2','CAFE Viqueque',2,'[{\"changed\": {\"fields\": [\"Level\", \"Description\"]}}]',8,1),(70,'2026-11-29 11:41:25.386705','1','Universidade Nacional Timor Lorosa\'e',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',8,1),(71,'2026-11-29 11:41:37.268019','1','Universidade Nacional Timor Lorosa\'e',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',8,1),(72,'2026-11-29 11:42:12.334557','2','CAFE Viqueque',2,'[{\"changed\": {\"fields\": [\"Level\"]}}]',8,1),(73,'2026-11-29 11:43:01.193966','2','CAFE Viqueque',2,'[{\"changed\": {\"fields\": [\"Description\"]}}]',8,1),(74,'2026-11-29 11:44:26.846219','1','Sistema CRUD Jestaun Estudante',2,'[{\"changed\": {\"fields\": [\"Title\", \"Description\"]}}]',11,1),(75,'2026-11-29 11:45:42.217293','2','Website Portfolio Pesoál - Blogger',2,'[{\"changed\": {\"fields\": [\"Title\", \"Description\"]}}]',11,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(2,'auth','group'),(3,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(7,'portfolio','contactmessage'),(8,'portfolio','education'),(9,'portfolio','experience'),(10,'portfolio','profile'),(11,'portfolio','project'),(12,'portfolio','skill'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-11-28 02:31:07.779610'),(2,'auth','0001_initial','2026-11-28 02:31:09.254197'),(3,'admin','0001_initial','2026-11-28 02:31:09.565002'),(4,'admin','0002_logentry_remove_auto_add','2026-11-28 02:31:09.579336'),(5,'admin','0003_logentry_add_action_flag_choices','2026-11-28 02:31:09.598252'),(6,'contenttypes','0002_remove_content_type_name','2026-11-28 02:31:09.824552'),(7,'auth','0002_alter_permission_name_max_length','2026-11-28 02:31:09.959013'),(8,'auth','0003_alter_user_email_max_length','2026-11-28 02:31:10.000099'),(9,'auth','0004_alter_user_username_opts','2026-11-28 02:31:10.014012'),(10,'auth','0005_alter_user_last_login_null','2026-11-28 02:31:10.123834'),(11,'auth','0006_require_contenttypes_0002','2026-11-28 02:31:10.132881'),(12,'auth','0007_alter_validators_add_error_messages','2026-11-28 02:31:10.153011'),(13,'auth','0008_alter_user_username_max_length','2026-11-28 02:31:10.309192'),(14,'auth','0009_alter_user_last_name_max_length','2026-11-28 02:31:10.476127'),(15,'auth','0010_alter_group_name_max_length','2026-11-28 02:31:10.512169'),(16,'auth','0011_update_proxy_permissions','2026-11-28 02:31:10.526649'),(17,'auth','0012_alter_user_first_name_max_length','2026-11-28 02:31:10.669536'),(18,'sessions','0001_initial','2026-11-28 02:31:10.741363'),(19,'portfolio','0001_initial','2026-11-28 02:34:11.564024');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `session_data` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('dnia388q6epl74i71p8x5md77vzqb9cr','.eJxVjMsKwjAQAP9lzxLYZrtJevTuN4TNo6YqCTTtSfx3KfSg15lh3uBl34rfe179kmAChMsvCxKfuR4iPaTem4qtbusS1JGo03Z1aym_rmf7NyjSC0zg0JlhRkSTMrGQsxJ0nsU4IcqJEAOnSHY0zNpY7RxbikNg0jKSJfh8AcpdNtI:1xX8Mm:H0bv34ekJkCO7PHb9HG6hDeInMxUyZe4Q24zvGH9_VE','2026-12-12 02:40:44.260245');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portfolio_contactmessage`
--

DROP TABLE IF EXISTS `portfolio_contactmessage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portfolio_contactmessage` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portfolio_contactmessage`
--

LOCK TABLES `portfolio_contactmessage` WRITE;
/*!40000 ALTER TABLE `portfolio_contactmessage` DISABLE KEYS */;
INSERT INTO `portfolio_contactmessage` VALUES (1,'JK','nzenayafreitas@gmail.com','HELP ME','lets fight together','2026-11-28 04:44:07.583829');
/*!40000 ALTER TABLE `portfolio_contactmessage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portfolio_education`
--

DROP TABLE IF EXISTS `portfolio_education`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portfolio_education` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `institution` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_year` int NOT NULL,
  `end_year` int DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portfolio_education`
--

LOCK TABLES `portfolio_education` WRITE;
/*!40000 ALTER TABLE `portfolio_education` DISABLE KEYS */;
INSERT INTO `portfolio_education` VALUES (1,'Universidade Nacional Timor Lorosa\'e','Estudante Lisensiatura iha Enjeñaria Informátika',2025,2029,'Agora daudaun ha\'u estuda hela fundamentu siénsia komputadór nian, programasaun, baze de dadus, rede komputadór, no sistema informasaun. Liuhusi aula sira no projetu akadémiku sira, ha\'u aprende oinsá atu analiza problema, dezeña solusaun sira ne\'ebé bazeia ba teknolojia, no servisu hamutuk iha ekipa.Ha\'u iha interese boot ba dezenvolvimentu software no teknolojia informasaun, no ha\'u kontinua hadi\'a ha\'u-nia abilidade tékniku no rezolve problema atu prepara an ba karreira iha IT.'),(2,'CAFE Viqueque','Ensinu Sekundáriu',2017,2024,'Ha\'u hala\'o ha\'u-nia edukasaun husi eskola primária to\'o eskola sekundária iha Centro de Aprendizagem e Formação Escolar (CAFE) Viqueque, ho área Siénsia Teknolojia(CT) nian. Mai ha\'u, CAFE Viqueque la\'ós de\'it eskola ida; maibé hanesan uma daruak ida ne\'ebé ha\'u bele aprende, buras, no dezenvolve hábitu estuda ne\'ebé di\'ak.Maske ha\'u-nia edukasaun iha tempu ne\'ebá la iha relasaun ho teknolojia informasaun, eskola sekundária sai baze atu ha\'u dezenvolve interese ba mundu teknolojia nian.');
/*!40000 ALTER TABLE `portfolio_education` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portfolio_experience`
--

DROP TABLE IF EXISTS `portfolio_experience`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portfolio_experience` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `position` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portfolio_experience`
--

LOCK TABLES `portfolio_experience` WRITE;
/*!40000 ALTER TABLE `portfolio_experience` DISABLE KEYS */;
/*!40000 ALTER TABLE `portfolio_experience` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portfolio_profile`
--

DROP TABLE IF EXISTS `portfolio_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portfolio_profile` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profession` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biography` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `birth_date` date DEFAULT NULL,
  `birthplace` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portfolio_profile`
--

LOCK TABLES `portfolio_profile` WRITE;
/*!40000 ALTER TABLE `portfolio_profile` DISABLE KEYS */;
INSERT INTO `portfolio_profile` VALUES (1,'Nia Zenaya Freitas','Estudante','Ha\'u nu\'udar estudante informatika ida-ne\'ebé iha interese ba programa, dezenvolvimentu web, no jestaun baze dadus.','2007-05-16','Baucau, Tirilolo','25111niazenaya@gmail.com','76830697','','profile/WhatsApp_Image_2026-10-11_at_09_iLpPAJW.52.22.jpeg');
/*!40000 ALTER TABLE `portfolio_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portfolio_project`
--

DROP TABLE IF EXISTS `portfolio_project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portfolio_project` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `technologies` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `project_link` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portfolio_project`
--

LOCK TABLES `portfolio_project` WRITE;
/*!40000 ALTER TABLE `portfolio_project` DISABLE KEYS */;
INSERT INTO `portfolio_project` VALUES (1,'Sistema CRUD Jestaun Estudante','Halo aplikasaun web ida atu jere dadus estudante sira nian ho funsaun atu aumenta, edita, no hamoos dadus. Projetu ida-ne\'e kria atu aplika konseitu CRUD no jestaun baze de dadus iha dezenvolvimentu web.','PHP, MySQL, HTML, CSS','projects/image_20261128_134850.jpg','https://25111niazenaya.rf.gd/'),(2,'Website Portfolio Pesoál - Blogger','Website portfolio pessoal ida ne\'ebé kria ho Blogger. Iha ne\'e iha ha\'u-nia profil, abilidade, no koleksaun ha\'u-nia projetu sira hanesan Web Developer. Website ida-ne\'e hatudu informasaun kona-ba ha\'u, abilidade sira ne\'ebé ha\'u iha hanesan HTML, CSS, JavaScript, PHP, Python, no Baze de Dadus, nomós projetu sira ne\'ebé ha\'u halo ona.','Blogger, HTML, CSS, JavaScript','projects/image_20261128_161431.jpg','https://zenayafreitas.blogspot.com/');
/*!40000 ALTER TABLE `portfolio_project` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portfolio_skill`
--

DROP TABLE IF EXISTS `portfolio_skill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portfolio_skill` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portfolio_skill`
--

LOCK TABLES `portfolio_skill` WRITE;
/*!40000 ALTER TABLE `portfolio_skill` DISABLE KEYS */;
INSERT INTO `portfolio_skill` VALUES (1,'Python','10'),(2,'HTML','50'),(3,'CSS','40'),(4,'JavaScript','20'),(5,'PHP','20'),(6,'Django','20'),(7,'MySQL','50');
/*!40000 ALTER TABLE `portfolio_skill` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 21:33:31
