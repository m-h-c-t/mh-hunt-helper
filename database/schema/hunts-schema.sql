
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

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `mhhunthelper` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `mhhunthelper`;
DROP TABLE IF EXISTS `aggr_rh_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aggr_rh_locations` (
  `location_id` int unsigned NOT NULL,
  `last_seen` date NOT NULL,
  `times_seen` int unsigned NOT NULL,
  PRIMARY KEY (`location_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_1_month`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_1_month` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_3_days`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_3_days` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_3_months`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_3_months` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_bday_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_bday_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_bday_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_bday_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_bday_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_bday_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_bday_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_bday_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_bday_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_bday_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_bday_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_bday_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_bday_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_bday_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_bday_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_bday_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_bday_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_bday_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_gwh_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_gwh_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_gwh_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_gwh_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_gwh_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_gwh_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_gwh_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_gwh_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_gwh_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_gwh_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_gwh_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_gwh_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_gwh_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_gwh_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_gwh_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_gwh_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_hlwn_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_hlwn_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_hlwn_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_hlwn_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_hlwn_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_hlwn_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_hlwn_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_hlwn_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_hlwn_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_hlwn_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_hlwn_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_hlwn_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_hlwn_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_hlwn_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_hlwn_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_hlwn_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_hlwn_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_hlwn_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_jaq_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_jaq_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_jaq_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_jaq_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_kg_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_kg_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_lny_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_lny_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_lny_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_lny_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_lny_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_lny_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_lny_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_lny_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_lny_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_lny_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_lny_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_lny_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_lny_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_lny_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_lny_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_lny_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_lucky_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_lucky_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_ny_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_ny_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_ny_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_ny_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_ny_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_ny_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_ronza_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_ronza_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_ronza_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_ronza_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_ronza_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_ronza_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_ronza_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_ronza_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_ronza_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_ronza_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_ronza_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_ronza_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_seh_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_seh_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_seh_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_seh_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_seh_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_seh_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_seh_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_seh_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_seh_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_seh_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_seh_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_seh_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_seh_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_seh_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_seh_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_seh_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_seh_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_seh_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_stpatty_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_stpatty_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `attractions_val_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attractions_val_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `attracted_hunts` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_id_location_id_stage_id_cheese_id` (`mouse_id`,`location_id`,`stage_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `auras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `code_name` (`code_name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `bases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bases` (
  `id` int unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ht_id` int unsigned DEFAULT NULL,
  `power` int DEFAULT NULL,
  `power_bonus` int DEFAULT NULL,
  `attraction_bonus` int DEFAULT NULL,
  `luck` int DEFAULT NULL,
  `cheese_effect` varchar(1024) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `charms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `charms` (
  `id` int unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ht_id` int unsigned DEFAULT NULL,
  `power` int DEFAULT NULL,
  `power_bonus` int DEFAULT NULL,
  `attraction_bonus` int DEFAULT NULL,
  `luck` int DEFAULT NULL,
  `cheese_effect` varchar(1024) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `cheese`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cheese` (
  `id` int unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ht_id` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `detail_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_types` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `version_added` int DEFAULT NULL,
  `detail_notes` varchar(1024) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `detail_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_values` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_1_month`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_1_month` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_3_days`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_3_days` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_3_months`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_3_months` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_bday_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_bday_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_bday_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_bday_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_bday_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_bday_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_bday_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_bday_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_bday_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_bday_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_bday_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_bday_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_bday_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_bday_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_bday_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_bday_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_bday_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_bday_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_gwh_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_gwh_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_gwh_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_gwh_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_gwh_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_gwh_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_gwh_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_gwh_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_gwh_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_gwh_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_gwh_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_gwh_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_gwh_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_gwh_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_gwh_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_gwh_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_hlwn_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_hlwn_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_hlwn_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_hlwn_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_hlwn_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_hlwn_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_hlwn_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_hlwn_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_hlwn_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_hlwn_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_hlwn_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_hlwn_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_hlwn_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_hlwn_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_hlwn_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_hlwn_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_hlwn_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_hlwn_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_jaq_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_jaq_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_jaq_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_jaq_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_kg_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_kg_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_lny_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_lny_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_lny_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_lny_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_lny_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_lny_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_lny_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_lny_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_lny_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_lny_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_lny_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_lny_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_lny_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_lny_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_lny_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_lny_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_lucky_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_lucky_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_ny_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_ny_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_ny_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_ny_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_ny_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_ny_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_ronza_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_ronza_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_ronza_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_ronza_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_ronza_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_ronza_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_ronza_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_ronza_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_ronza_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_ronza_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_ronza_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_ronza_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_seh_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_seh_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_seh_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_seh_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_seh_20`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_seh_20` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_seh_21`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_seh_21` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_seh_22`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_seh_22` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_seh_23`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_seh_23` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_seh_24`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_seh_24` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_seh_25`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_seh_25` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_seh_26`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_seh_26` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_stpatty_18`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_stpatty_18` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `drops_val_19`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `drops_val_19` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` int unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` int unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `loot_id_location_id_stage_id_cheese_id` (`loot_id`,`location_id`,`stage_id`,`cheese_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `filters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `filters` (
  `code_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Used for filters and naming aggregation tables',
  `display_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Populates dropdowns on MHCT, used for display purposes',
  `start_time` int unsigned DEFAULT NULL COMMENT 'First timestamp to include in the filter',
  `end_time` int unsigned DEFAULT NULL COMMENT 'Last timestamp to include in the filter',
  `updated` tinyint unsigned DEFAULT '1' COMMENT 'Whether there is some change that requires a closed filter to be re-aggregated',
  `minimum_seen` int unsigned DEFAULT '1' COMMENT 'Minimum numerator for calculating rates',
  `sort` int unsigned DEFAULT NULL COMMENT 'Sort order in display menus',
  `last_update` int DEFAULT NULL COMMENT 'Last time aggregation ran',
  `dynamic_start` int DEFAULT NULL COMMENT 'Amount of seconds aggregation should look backwards if there is no start_time',
  `display_name_short` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Short version of the display name',
  PRIMARY KEY (`code_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hd_bwrift`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hd_bwrift` (
  `hunt_id` int NOT NULL,
  `fl_effect_ng` tinyint DEFAULT '0' COMMENT 'Paladin''s Bane',
  `fl_effect_ac` tinyint DEFAULT '0' COMMENT 'Acolyte Influence',
  `fl_effect_ex` tinyint DEFAULT '0' COMMENT 'Fourth Portal',
  `fl_effect_fr` tinyint DEFAULT '0' COMMENT 'Frozen Portals',
  `fl_effect_st` tinyint DEFAULT '0' COMMENT 'Pursued',
  `fl_effect_un` tinyint DEFAULT '0' COMMENT 'Unlucky Alarm',
  `fl_hourglass` tinyint DEFAULT '0',
  `chamber_status` tinyint DEFAULT '0',
  `cleaver_status` tinyint DEFAULT '0',
  `fl_obelisk_charged` tinyint DEFAULT '0',
  `fl_acolyte_sand_drained` tinyint DEFAULT '0',
  PRIMARY KEY (`hunt_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hd_claw_shot_city`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hd_claw_shot_city` (
  `hunt_id` int NOT NULL,
  `at_boss` smallint NOT NULL,
  `poster_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_rare_poster` tinyint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hd_event_halloween`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hd_event_halloween` (
  `hunt_id` int NOT NULL,
  `is_firing_cannon` tinyint DEFAULT NULL,
  `is_in_stockpile` tinyint DEFAULT NULL,
  PRIMARY KEY (`hunt_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hd_event_lny`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hd_event_lny` (
  `hunt_id` int NOT NULL,
  `luck_bonus` tinyint DEFAULT NULL,
  PRIMARY KEY (`hunt_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hd_event_seh`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hd_event_seh` (
  `hunt_id` int NOT NULL,
  `can_double_eggs` tinyint DEFAULT NULL,
  `egg_charge_pre` tinyint DEFAULT NULL,
  `egg_charge_post` tinyint DEFAULT NULL,
  PRIMARY KEY (`hunt_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hd_fort_rox`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hd_fort_rox` (
  `hunt_id` int NOT NULL,
  `cannon_level` tinyint DEFAULT '0',
  `ballista_level` tinyint DEFAULT '0',
  `tower_autocatch` tinyint DEFAULT '0',
  PRIMARY KEY (`hunt_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hunt_aura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hunt_aura` (
  `hunt_id` int unsigned NOT NULL,
  `aura_id` int unsigned NOT NULL,
  UNIQUE KEY `hunt_id_aura_id` (`hunt_id`,`aura_id`) USING BTREE,
  KEY `hunt_id` (`hunt_id`) USING BTREE,
  KEY `aura_id` (`aura_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hunt_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hunt_details` (
  `hunt_id` int unsigned NOT NULL,
  `detail_type_id` int unsigned NOT NULL,
  `detail_value_id` int unsigned NOT NULL,
  PRIMARY KEY (`hunt_id`,`detail_type_id`),
  KEY `Index 2` (`detail_value_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hunt_loot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hunt_loot` (
  `hunt_id` int unsigned NOT NULL,
  `loot_id` int unsigned NOT NULL,
  `amount` int unsigned NOT NULL,
  `lucky` tinyint unsigned DEFAULT NULL,
  PRIMARY KEY (`hunt_id`,`loot_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hunt_pillages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hunt_pillages` (
  `hunt_id` int unsigned NOT NULL,
  `pillage_type` char(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` int unsigned NOT NULL,
  PRIMARY KEY (`hunt_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hunt_stage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hunt_stage` (
  `hunt_id` int unsigned NOT NULL,
  `stage_id` int unsigned NOT NULL,
  UNIQUE KEY `hunt_id_stage_id` (`hunt_id`,`stage_id`),
  KEY `hunt_id` (`hunt_id`),
  KEY `stage_id` (`stage_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `hunts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hunts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` mediumint unsigned DEFAULT NULL,
  `entry_id` int unsigned NOT NULL,
  `timestamp` int unsigned NOT NULL,
  `trap_id` int unsigned NOT NULL,
  `base_id` int unsigned NOT NULL,
  `charm_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `shield` tinyint unsigned DEFAULT '0',
  `caught` tinyint unsigned NOT NULL,
  `attracted` tinyint unsigned NOT NULL,
  `mouse_id` int unsigned DEFAULT NULL,
  `extension_version` int unsigned NOT NULL DEFAULT '0',
  `attraction_bonus` int DEFAULT NULL,
  `total_power` int DEFAULT NULL,
  `total_luck` int DEFAULT NULL,
  `is_lucky_catch` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `new_id_entry_id_timestamp` (`user_id`,`entry_id`,`timestamp`),
  KEY `cheese_id_location_id_extension_version` (`cheese_id`,`location_id`,`extension_version`),
  KEY `cheese_id_location_id` (`cheese_id`,`location_id`),
  KEY `cheese_id_location_id_mouse_id` (`cheese_id`,`location_id`,`mouse_id`),
  KEY `extension_version` (`extension_version`),
  KEY `mouse_id` (`mouse_id`),
  KEY `timestamp` (`timestamp`),
  KEY `timestamp_mouse` (`timestamp`,`mouse_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locations` (
  `id` int unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ht_id` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `loot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loot` (
  `old_id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id` int unsigned NOT NULL,
  `plural_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `loot_id_IDX` (`old_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mice` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ht_id` int unsigned DEFAULT NULL,
  `event` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `missing_mice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `missing_mice` (
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mouse_drops`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mouse_drops` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mouse_id` int unsigned NOT NULL,
  `loot_id` int unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `stage_id` int unsigned DEFAULT NULL,
  `cheese_id` int unsigned DEFAULT NULL,
  `total_drops` int unsigned NOT NULL DEFAULT '0',
  `total_hunts` int unsigned NOT NULL DEFAULT '0',
  `rate` bigint unsigned DEFAULT NULL,
  `total_catches` int unsigned DEFAULT NULL,
  `rate_per_catch` bigint unsigned DEFAULT NULL,
  `drop_count` int DEFAULT NULL,
  `min_amt` int DEFAULT NULL,
  `max_amt` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `mouse_drops_unique` (`mouse_id`,`loot_id`,`location_id`,`stage_id`),
  KEY `stage_id` (`stage_id`),
  KEY `location_id_cheese_id` (`location_id`,`cheese_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rejections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rejections` (
  `extension_version` bigint unsigned NOT NULL,
  `count` bigint unsigned NOT NULL DEFAULT '1',
  `pre_location_id` int unsigned NOT NULL,
  `post_location_id` int unsigned NOT NULL,
  PRIMARY KEY (`post_location_id`,`pre_location_id`,`extension_version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rh_hint_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rh_hint_submissions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `hint` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hunter_id_hash` char(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entry_timestamp` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `hint_entry_timestamp` (`hint`,`entry_timestamp`),
  KEY `hint_hunter_id_hash` (`hint`,`hunter_id_hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rh_hints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rh_hints` (
  `hint` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` int unsigned NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `rh_tracker`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rh_tracker` (
  `date` date NOT NULL,
  `location_id` int unsigned NOT NULL,
  PRIMARY KEY (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `stages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name_unique` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `stats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stats` (
  `display_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'MISSING',
  `value` bigint unsigned NOT NULL,
  `sort` tinyint unsigned NOT NULL,
  PRIMARY KEY (`display_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `top_contributors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `top_contributors` (
  `hunts` bigint unsigned NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `traps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `traps` (
  `id` int unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ht_id` int unsigned DEFAULT NULL,
  `type` varchar(1024) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `power` int DEFAULT NULL,
  `power_bonus` int DEFAULT NULL,
  `attraction_bonus` int DEFAULT NULL,
  `luck` int DEFAULT NULL,
  `cheese_effect` varchar(1024) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` mediumint unsigned NOT NULL AUTO_INCREMENT,
  `digest` char(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `digest2022` char(128) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_digest2022_IDX` (`digest2022`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `30 update mhmh` */;
DELIMITER ;;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 */ /*!50106 EVENT `30 update mhmh` ON SCHEDULE EVERY 1 HOUR STARTS '2017-06-02 11:30:30' ON COMPLETION PRESERVE DISABLE DO BEGIN

# UPDATE MHMH ENTITIES
START TRANSACTION;
# Mice missing from mhmh
INSERT IGNORE INTO mhmaphelper.mice (name, mhhh_id)
SELECT mhhh.name, mhhh.id
FROM mhhunthelper.mice mhhh
LEFT JOIN mhmaphelper.mice mhmh ON UPPER(mhhh.name) LIKE UPPER(mhmh.name)
WHERE mhmh.id IS NULL;

# Cheese missing from mhmh
INSERT IGNORE INTO mhmaphelper.cheeses (name, mhhh_id)
SELECT mhhh.name, mhhh.id
FROM mhhunthelper.cheese mhhh
LEFT JOIN mhmaphelper.cheeses mhmh ON UPPER(mhhh.name) LIKE UPPER(mhmh.name)
WHERE mhmh.id IS NULL;

# Stages missing from mhmh
INSERT IGNORE INTO mhmaphelper.stages (name, mhhh_id)
SELECT mhhh.name, mhhh.id
FROM mhhunthelper.stages mhhh
LEFT JOIN mhmaphelper.stages mhmh ON UPPER(mhhh.name) LIKE UPPER(mhmh.name)
WHERE mhmh.id IS NULL;

# locations missing from mhmh
INSERT IGNORE INTO mhmaphelper.locations (name, mhhh_id)
SELECT mhhh.name, mhhh.id
FROM mhhunthelper.locations mhhh
LEFT JOIN mhmaphelper.locations mhmh ON UPPER(mhhh.name) LIKE UPPER(mhmh.name)
WHERE mhmh.id IS NULL;

# update ids in mhmh
UPDATE mhmaphelper.cheeses c1
INNER JOIN mhhunthelper.cheese c2 ON UPPER(c1.name) LIKE UPPER(c2.name) SET c1.mhhh_id = c2.id;

UPDATE mhmaphelper.locations c1
INNER JOIN mhhunthelper.locations c2 ON UPPER(c1.name) LIKE UPPER(c2.name) SET c1.mhhh_id = c2.id;

UPDATE mhmaphelper.mice c1
INNER JOIN mhhunthelper.mice c2 ON UPPER(c1.name) LIKE UPPER(c2.name) SET c1.mhhh_id = c2.id;

UPDATE mhmaphelper.stages c1
INNER JOIN mhhunthelper.stages c2 ON UPPER(c1.name) LIKE UPPER(c2.name) SET c1.mhhh_id = c2.id;
COMMIT;


# UPDATE MHMH SETUPS =========

# UPDATE MHMH Attraction Rates ==========
START TRANSACTION;
# delete all previous ar
UPDATE mhmaphelper.setups s SET s.ar = NULL;

INSERT INTO mhmaphelper.setups (location_id, mouse_id, cheese_id, stage_id, ar)
SELECT l.id, m.id, c.id, st.id, h.rate
FROM mhhunthelper.attractions h FORCE INDEX (mouse_id_location_id_stage_id_cheese_id)
INNER JOIN mhmaphelper.locations l ON h.location_id = l.mhhh_id
INNER JOIN mhmaphelper.mice m ON h.mouse_id = m.mhhh_id
INNER JOIN mhmaphelper.cheeses c ON h.cheese_id = c.mhhh_id
LEFT JOIN mhmaphelper.stages st ON h.stage_id = st.mhhh_id
ON DUPLICATE KEY UPDATE `timestamp` = CURRENT_TIMESTAMP(), ar = h.rate;

COMMIT;

END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;;
/*!50106 DROP EVENT IF EXISTS `35 update stats` */;;
DELIMITER ;;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 */ /*!50106 EVENT `35 update stats` ON SCHEDULE EVERY 1 HOUR STARTS '2018-11-18 21:35:16' ON COMPLETION PRESERVE ENABLE DO BEGIN

CALL update_stats();
CALL update_top_contributors();
CALL aggr_rh_locations();

END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;;
/*!50106 DROP EVENT IF EXISTS `40 aggregate hunt_details` */;;
DELIMITER ;;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 */ /*!50106 EVENT `40 aggregate hunt_details` ON SCHEDULE EVERY 12 HOUR STARTS '2017-06-18 14:40:30' ON COMPLETION PRESERVE ENABLE DO BEGIN

CALL hd_bwrift();
CALL hd_fort_rox();
call hd_lucky_catch() ;
-- call hd_event_seh();
call hd_event_lny();
call hd_event_halloween();

END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;;
/*!50106 DROP EVENT IF EXISTS `5 Aggregate` */;;
DELIMITER ;;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 */ /*!50106 EVENT `5 Aggregate` ON SCHEDULE EVERY 1 HOUR STARTS '2017-06-19 09:05:30' ON COMPLETION PRESERVE ENABLE DO BEGIN

CALL aggregate_all();

END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;
/*!50003 DROP PROCEDURE IF EXISTS `aggregate` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `aggregate`(agg_filter varchar(255))
agg: BEGIN
	-- Updated Sep 27, 2020 - initial release
	DECLARE one_year int DEFAULT 60*60*24*300; -- This is 300 days to avoid event overlapping
	DECLARE start_time int;
	DECLARE end_time int;
	DECLARE minimum_seen int;
	DECLARE last_updated int;
	DECLARE code_name varchar(255) ;
	DECLARE table_suffix varchar(255);

	SELECT COALESCE (f.start_time, UNIX_TIMESTAMP() - dynamic_start, one_year), COALESCE(f.end_time, UNIX_TIMESTAMP()), 
		COALESCE (f.minimum_seen, 2), f.code_name INTO start_time, end_time, minimum_seen, code_name 
	FROM filters f 
	WHERE f.code_name = agg_filter COLLATE utf8_unicode_ci
	  AND (f.updated = 1
	  	OR (f.last_update < f.end_time 
	  		OR f.last_update IS NULL OR f.end_time IS NULL)
	   	);

	IF code_name IS NULL THEN
		SELECT CONCAT('Leaving, no work for ', COALESCE (agg_filter, '')) as debug;
		LEAVE agg;
	END IF;

	SET table_suffix = CONCAT('_', code_name);
	IF code_name = 'all_time' THEN
		SET table_suffix = '';
	END IF;
	

	-- Create the temp tables
	IF code_name <> 'all_time' THEN
		CALL exec_query(CONCAT('CREATE TABLE IF NOT EXISTS mhhunthelper.drops', table_suffix, ' LIKE mhhunthelper.drops;')); -- Note how bad this explodes if drops doesn't exist
		CALL exec_query(CONCAT('CREATE TABLE IF NOT EXISTS mhhunthelper.attractions', table_suffix, ' LIKE mhhunthelper.attractions;')); -- Note how bad this explodes if attractions doesn't exist
	END IF;
	CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.drops', table_suffix, '_temp;'));
	CALL exec_query(CONCAT('CREATE TABLE mhhunthelper.drops', table_suffix, '_temp LIKE mhhunthelper.drops;'));
	CALL exec_query(CONCAT('ALTER TABLE mhhunthelper.drops', table_suffix, '_temp;'));
	CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.attractions', table_suffix, '_temp;'));
	CALL exec_query(CONCAT('CREATE TABLE mhhunthelper.attractions', table_suffix, '_temp LIKE mhhunthelper.attractions;'));
	CALL exec_query(CONCAT('ALTER TABLE mhhunthelper.attractions', table_suffix, '_temp;'));
	-- Technically this can join with the filters table but we've already dealt with that when confirming the filter exists
	CALL exec_query(CONCAT('INSERT INTO mhhunthelper.drops', table_suffix, '_temp (location_id, loot_id, cheese_id, stage_id, total_drops, drop_count, min_amt, max_amt)
	SELECT h.location_id, hl.loot_id, h.cheese_id, hs.stage_id, SUM(hl.amount), count(hl.amount), min(hl.amount), max(hl.amount)
	FROM mhhunthelper.hunts h 
		INNER JOIN mhhunthelper.hunt_loot hl 
			ON h.id = hl.hunt_id
		LEFT JOIN mhhunthelper.hunt_stage hs
			ON h.id = hs.hunt_id 
	WHERE h.extension_version >= 11107
	  AND h.base_id not in (3150, 3364)
	  AND h.`timestamp` >= ', start_time, '
	  AND h.`timestamp` <= ', end_time, '
	GROUP BY h.location_id, hl.loot_id, h.cheese_id, hs.stage_id
	HAVING COUNT(DISTINCT h.id) >= ', minimum_seen, ';')); 

	CALL exec_query(CONCAT('UPDATE mhhunthelper.drops', table_suffix, '_temp s
	INNER JOIN (
		SELECT COUNT(DISTINCT h.id) AS total_hunts, h.cheese_id, h.location_id, hs.stage_id, SUM(h.caught) as total_catches
		FROM mhhunthelper.hunts h
		LEFT JOIN mhhunthelper.hunt_stage hs ON h.id = hs.hunt_id
		WHERE h.extension_version >=11107 AND h.base_id not in (3150, 3364) AND h.timestamp >= ', start_time, ' AND h.timestamp <= ', end_time, '
		GROUP BY h.location_id, hs.stage_id, h.cheese_id
		) a ON s.location_id = a.location_id AND s.cheese_id = a.cheese_id AND s.stage_id <=> a.stage_id
	SET s.total_hunts = a.total_hunts, s.total_catches = a.total_catches;'));

	CALL exec_query(CONCAT('INSERT INTO mhhunthelper.attractions', table_suffix, '_temp (location_id, mouse_id, cheese_id, stage_id, attracted_hunts)
	SELECT h.location_id, h.mouse_id, h.cheese_id, hs.stage_id, COUNT(DISTINCT h.id)
	FROM mhhunthelper.hunts h 
		LEFT JOIN mhhunthelper.hunt_stage hs
			ON h.id = hs.hunt_id 
	WHERE h.`timestamp` >= ', start_time, '
	  AND h.`timestamp` <= ', end_time, '
	GROUP BY h.location_id, hs.stage_id, h.mouse_id, h.cheese_id
	HAVING h.mouse_id IS NOT NULL AND COUNT(DISTINCT h.id) >= ', minimum_seen, ' ;')); 

	CALL exec_query(CONCAT('UPDATE mhhunthelper.attractions', table_suffix, '_temp s2
	INNER JOIN (
		SELECT COUNT(DISTINCT h.id) AS total_hunts, h.cheese_id, h.location_id, hs.stage_id
		FROM mhhunthelper.hunts h
		LEFT JOIN mhhunthelper.hunt_stage hs ON h.id = hs.hunt_id
		WHERE 1=1 AND h.timestamp > ', start_time, ' AND h.timestamp < ', end_time, '
		GROUP BY h.location_id, hs.stage_id, h.cheese_id
	) AS s ON s.cheese_id = s2.cheese_id AND s.location_id = s2.location_id AND s.stage_id <=> s2.stage_id
	SET s2.total_hunts = s.total_hunts, s2.rate = ROUND(s2.attracted_hunts/s.total_hunts*10000);'));

START TRANSACTION;
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.drops', table_suffix, ' TO mhhunthelper.drops', table_suffix, '_old;'));
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.drops', table_suffix, '_temp TO mhhunthelper.drops', table_suffix, ';'));
COMMIT;

START TRANSACTION;
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.attractions', table_suffix, ' TO mhhunthelper.attractions', table_suffix, '_old;'));
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.attractions', table_suffix, '_temp TO mhhunthelper.attractions', table_suffix, ';'));
COMMIT;

CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.drops', table_suffix, '_old;'));
CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.attractions', table_suffix, '_old;'));

UPDATE mhhunthelper.filters f set f.updated = 0, f.last_update = UNIX_TIMESTAMP() WHERE f.code_name = code_name COLLATE utf8_general_ci; 

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `aggregate_all` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `aggregate_all`()
BEGIN
	DECLARE _code_name varchar(255);
	DECLARE done INT DEFAULT FALSE;
	DECLARE cursor_filter CURSOR FOR select code_name FROM filters WHERE end_time is null OR updated = 1;
	DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
	OPEN cursor_filter;
	filter_loop: LOOP
		FETCH cursor_filter INTO _code_name;
		IF done THEN
			LEAVE filter_loop;
		ELSE
			CALL aggregate(_code_name) ;
		END IF;
		DO SLEEP(10);
	END LOOP filter_loop;
	CLOSE cursor_filter;
	
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `aggr_rh_locations` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `aggr_rh_locations`()
BEGIN
	DROP TABLE IF EXISTS mhhunthelper.aggr_rh_locations_temp;
	CREATE TABLE mhhunthelper.aggr_rh_locations_temp LIKE mhhunthelper.aggr_rh_locations;
	INSERT INTO mhhunthelper.aggr_rh_locations_temp SELECT location_id, max(`date`), count(*) FROM rh_tracker GROUP BY location_id;
	RENAME TABLE mhhunthelper.aggr_rh_locations TO mhhunthelper.aggr_rh_locations_old;
	RENAME TABLE mhhunthelper.aggr_rh_locations_temp TO mhhunthelper.aggr_rh_locations;
	DROP TABLE IF EXISTS mhhunthelper.aggr_rh_locations_old;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `exec_query` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `exec_query`(
        IN `query` TEXT
)
BEGIN

SET @my_query = query;
PREPARE stmt FROM @my_query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `hd_bwrift` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `hd_bwrift`()
hdbwr: BEGIN
	DECLARE oldest_hunt int;

	-- Figure out where we left off
	SELECT coalesce(max(hunt_id), 0) INTO oldest_hunt
	FROM hd_bwrift;

	start transaction;
	insert into hd_bwrift 
	select hunt_id, max(fl_effect_ng) fl_effect_ng, max(fl_effect_ac) fl_effect_ac, max(fl_effect_ex) fl_effect_ex, 
		max(fl_effect_fr) fl_effect_fr, max(fl_effect_st) fl_effect_st, max(fl_effect_un) fl_effect_un,
		max(fl_hourglass) fl_hourglass, max(chamber_status) chamber_status, max(cleaver_status) cleaver_status, 
		max(fl_obelisk_charged) fl_obelisk_charged, max(fl_acolyte_sand_drained) fl_acolyte_sand_drained
	from (
	SELECT h.id as hunt_id, case when dt.name = 'effect_ng' and hd.detail_value_id = 3 then 1 else 0 end as fl_effect_ng,
		case when dt.name = 'effect_ac' and hd.detail_value_id = 3 then 1 else 0 end as fl_effect_ac,
		case when dt.name = 'effect_ex' and hd.detail_value_id = 3 then 1 else 0 end as fl_effect_ex,
		case when dt.name = 'effect_fr' and hd.detail_value_id = 3 then 1 else 0 end as fl_effect_fr,
		case when dt.name = 'effect_st' and hd.detail_value_id = 3 then 1 else 0 end as fl_effect_st,
		case when dt.name = 'effect_un' and hd.detail_value_id = 3 then 1 else 0 end as fl_effect_un,
		case when dt.name = 'has_hourglass' and hd.detail_value_id = 3 then 1 else 0 end as fl_hourglass,
		case when dt.name = 'chamber_status' then hd.detail_value_id else 0 end as chamber_status, -- 2 or 4
		case when dt.name = 'cleaver_status' then hd.detail_value_id else 0 end as cleaver_status, -- 5, 14, 18, 69
		case when dt.name = 'obelisk_charged' and hd.detail_value_id = 3 then 1 else 0 end as fl_obelisk_charged,
		case when dt.name = 'acolyte_sand_drained' and hd.detail_value_id = 3 then 1 else 0 end as fl_acolyte_sand_drained
	from hunts h inner join hunt_details hd 
		on h.id = hd.hunt_id 
		INNER JOIN detail_types dt 
		ON hd.detail_type_id = dt.id 
		AND dt.name in ('effect_ng', 'effect_ac', 'effect_ex', 'effect_fr', 'effect_st', 'effect_un', 'has_hourglass',
						'chamber_status', 'cleaver_status', 'cleaver_status', 'obelisk_charged', 'acolyte_sand_drained')
	where h.location_id = (select id from locations where name = 'Bristle Woods Rift')
	  and h.id > oldest_hunt
	) as t 
	group by hunt_id
	;
	
	-- clean up what we did
	delete hd from hd_bwrift hfr inner join hunt_details as hd 
		on hfr.hunt_id = hd.hunt_id 
		INNER JOIN detail_types dt 
		ON hd.detail_type_id = dt.id 
		AND dt.name in ('effect_ng', 'effect_ac', 'effect_ex', 'effect_fr', 'effect_st', 'effect_un', 'has_hourglass',
					'chamber_status', 'cleaver_status', 'cleaver_status', 'obelisk_charged', 'acolyte_sand_drained')
	where hfr.hunt_id > oldest_hunt
	;
	commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `hd_event_halloween` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `hd_event_halloween`()
hdfr: BEGIN

	start transaction;
	insert into hd_event_halloween (hunt_id, is_firing_cannon, is_in_stockpile)
	select hunt_id, max(is_firing_cannon) is_firing_cannon, max(is_in_stockpile) is_in_stockpile
	from (
	SELECT h.id as hunt_id, 
		case when dt.name = 'is_firing_cannon' and hd.detail_value_id = 3 then 1 else 0 end as is_firing_cannon,
		case when dt.name = 'is_in_stockpile' and hd.detail_value_id = 3 then 1 else 0 end as is_in_stockpile
	from hunts h inner join hunt_details hd 
		on h.id = hd.hunt_id 
		INNER JOIN detail_types dt 
		ON hd.detail_type_id = dt.id 
		AND dt.name in ('is_firing_cannon', 'is_in_stockpile')
		inner join (
			select hd.hunt_id 
			from hunt_details hd inner join detail_types dt 
				on dt.id = hd.detail_type_id 
			where dt.name = 'is_halloween_hunt'
		) hh
		ON hh.hunt_id = hd.hunt_id 
	) as t 
	group by hunt_id
	;
	
	-- clean up what we did
	delete hd from hd_event_halloween heh inner join hunt_details as hd 
			on heh.hunt_id = hd.hunt_id 
		INNER JOIN detail_types dt 
			ON hd.detail_type_id = dt.id 
			AND dt.name in ('is_firing_cannon', 'is_in_stockpile', 'is_halloween_hunt')
	;
	commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `hd_event_lny` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `hd_event_lny`()
hdfr: BEGIN

	start transaction;
	insert into hd_event_lny (hunt_id, luck_bonus)
	select hd.hunt_id, dv.name 
	from hunt_details hd
		inner join detail_types dt 
			on hd.detail_type_id = dt.id 
			and dt.name = 'lny_luck'
		inner join (
			select hd2.hunt_id 
			from hunt_details hd2 
				inner join detail_types dt2 
					on hd2.detail_type_id = dt2.id 
					and dt2.name = 'is_lny_hunt'
		) lny_hunts
			on lny_hunts.hunt_id = hd.hunt_id 
		inner join detail_values dv 
			on hd.detail_value_id = dv.id
	;
	
	-- clean up what we did
	delete hd from hd_event_lny lny inner join hunt_details as hd 
			on lny.hunt_id = hd.hunt_id 
		INNER JOIN detail_types dt 
			ON hd.detail_type_id = dt.id 
			AND dt.name in ('is_lny_hunt', 'lny_luck')
	;
	commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `hd_event_seh` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `hd_event_seh`()
hdfr: BEGIN

	start transaction;
	insert into hd_event_seh (hunt_id, can_double_eggs, egg_charge_post, egg_charge_pre)
	select seh.hunt_id, max(can_double_eggs) as can_double_eggs, max(egg_charge_post) as egg_charge_post,
		max(egg_charge_pre) as egg_charge_pre
	from (
		select hd.hunt_id,
			case when dt.name = 'can_double_eggs' and hd.detail_value_id = 3 then 1 else 0 end as can_double_eggs,
			case when dt.name = 'egg_charge_post' then dv.name else null end as egg_charge_post,
			case when dt.name = 'egg_charge_pre' then dv.name else null end as egg_charge_pre
		from hunt_details hd
			inner join detail_types dt 
				on hd.detail_type_id = dt.id 
				and dt.name in ('can_double_eggs', 'egg_charge_post', 'egg_charge_pre')
			inner join (
				select hd2.hunt_id 
				from hunt_details hd2 
					inner join detail_types dt2 
						on hd2.detail_type_id = dt2.id 
						and dt2.name = 'is_egg_hunt'
			) seh_hunts
				on seh_hunts.hunt_id = hd.hunt_id 
			inner join detail_values dv 
				on hd.detail_value_id = dv.id
		) as seh
	group by seh.hunt_id
	;
	
	-- clean up what we did
	delete hd from hd_event_seh seh inner join hunt_details as hd 
			on seh.hunt_id = hd.hunt_id 
		INNER JOIN detail_types dt 
			ON hd.detail_type_id = dt.id 
			AND dt.name in ('can_double_eggs', 'egg_charge_post', 'egg_charge_pre', 'is_egg_hunt')
	;
	commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `hd_fort_rox` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `hd_fort_rox`()
hdfr: BEGIN
	DECLARE oldest_hunt int;

	-- Figure out where we left off
	SELECT coalesce(max(hunt_id), 0) INTO oldest_hunt
	FROM hd_fort_rox;

	start transaction;
	insert into hd_fort_rox
	select hunt_id, max(ballista) ballista, max(cannon) cannon, max(can_autocatch_any) can_autocatch_any
	from (
	SELECT h.id as hunt_id, case when dt.name = 'weakened_weremice' then 1 
			when dt.name = 'can_autocatch_weremice' then 2 
			when dt.name = 'autocatch_nightmancer' then 3 else 0 end as ballista,
		case when dt.name = 'weakened_critters' then 1 
			when dt.name = 'can_autocatch_critters' then 2 
			when dt.name = 'autocatch_nightfire' then 3 else 0 end as cannon,
		case when dt.name = 'can_autocatch_any' then 1 else 0 end as can_autocatch_any
	from hunts h inner join hunt_details hd 
		on h.id = hd.hunt_id 
		INNER JOIN detail_types dt 
		ON hd.detail_type_id = dt.id 
		AND dt.name in ('weakened_weremice', 'can_autocatch_weremice', 'autocatch_nightmancer', 'weakened_critters', 
						'can_autocatch_critters', 'autocatch_nightfire', 'can_autocatch_any')
	where h.location_id = (select id from locations where name = 'Fort Rox')
	  and h.id > oldest_hunt
	  and hd.detail_value_id = 3 -- only when these flags are true, they default to false
	) as t 
	group by hunt_id
	;
	
	-- clean up what we did
	delete hd from hd_fort_rox hfr inner join hunt_details as hd 
		on hfr.hunt_id = hd.hunt_id 
		INNER JOIN detail_types dt 
		ON hd.detail_type_id = dt.id 
		AND dt.name in ('weakened_weremice', 'can_autocatch_weremice', 'autocatch_nightmancer', 'weakened_critters', 
						'can_autocatch_critters', 'autocatch_nightfire', 'can_autocatch_any')
	where hfr.hunt_id > oldest_hunt
	;
	commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `hd_lucky_catch` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `hd_lucky_catch`()
hdlc: BEGIN
	DECLARE oldest_hunt int;

	-- Figure out where we left off
	SELECT coalesce(max(id), 0) INTO oldest_hunt
	FROM hunts where is_lucky_catch is not null;

	start transaction;
	
	update mhhunthelper.hunts h, hunt_details hd, detail_types dt, detail_values dv 
	set h.is_lucky_catch = case when dv.name = 'true' then 1 when dv.name = 'false' then 0 else null end 
	where h.id = hd.hunt_id 
	  and hd.detail_type_id = dt.id 
	  and dt.name = 'is_lucky_catch'
	  and hd.detail_value_id = dv.id 
	  and h.id > oldest_hunt
	;

	delete hd 
	from hunts h 
		inner join hunt_details hd 
			on h.id = hd.hunt_id 
		inner join detail_types dt 
			on hd.detail_type_id = dt.id 
	where dt.name = 'is_lucky_catch'
	  and h.is_lucky_catch is not null
	 and h.id > oldest_hunt;

 commit;

end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `test` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `test`()
BEGIN
DECLARE done INT DEFAULT FALSE;
DECLARE code_name, display_name VARCHAR(255);
DECLARE start_time, end_time, updated INT;
DECLARE cur1 CURSOR FOR SELECT code_name, display_name, start_time, end_time, updated FROM `events`;
DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

  OPEN cur1;

  read_loop: LOOP
    FETCH cur1 INTO code_name, display_name, start_time, end_time, updated;
    IF done THEN
      LEAVE read_loop;
    END IF;
    IF (updated = 0) THEN
    	SET updated = 0;
    	SELECT 4, display_name;
	 ELSEIF (NOT start_time AND NOT end_time) THEN
      CALL update_drops(CONCAT('_', code_name), '', '');
      SELECT 3;
    ELSEIF NOT end_time THEN
    	CALL update_drops(CONCAT('_', code_name), CONCAT(' AND h.timestamp >= ', start_time, ' '), '');
    	SELECT 1;
    ELSE
    	SELECT 5, code_name, display_name, start_time, end_time, updated;
      #CALL update_drops(CONCAT('_', code_name), CONCAT(' AND h.timestamp >= ', start_time, ' '), CONCAT(' AND h.timestamp <= ', end_time, ' '));
    END IF;
    #SELECT 2;
  END LOOP;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `update_attractions` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `update_attractions`(
	IN `table_name` TEXT,
	IN `from_time` VARCHAR(255),
	IN `until_time` VARCHAR(255)









,
	IN `seen` INT





)
BEGIN

CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.attractions', table_name, '_temp;'));
CALL exec_query(CONCAT('CREATE TABLE mhhunthelper.attractions', table_name, '_temp LIKE mhhunthelper.attractions;'));
CALL exec_query(CONCAT('ALTER TABLE mhhunthelper.attractions', table_name, '_temp;'));

# add attractions without rates
CALL exec_query(CONCAT('INSERT INTO mhhunthelper.attractions', table_name, '_temp (location_id, mouse_id, cheese_id, stage_id, attracted_hunts)
SELECT h.location_id, h.mouse_id, h.cheese_id, hs.stage_id, COUNT(DISTINCT h.id)
FROM (
	SELECT h2.id, h2.location_id, h2.mouse_id, h2.cheese_id, h2.timestamp
	FROM mhhunthelper.hunts h2
	WHERE h2.timestamp > (unix_timestamp(now()) - 25920000)
	ORDER BY h2.id DESC
) AS h
LEFT JOIN mhhunthelper.hunt_stage hs ON h.id = hs.hunt_id
WHERE 1=1 ', from_time, until_time, '
GROUP BY h.location_id, hs.stage_id, h.mouse_id, h.cheese_id
HAVING h.mouse_id IS NOT NULL AND COUNT(DISTINCT h.id) >= ', seen, ' ;')); #AND h.location_id NOT IN (24)

# update ar with and without stages
CALL exec_query(CONCAT('UPDATE mhhunthelper.attractions', table_name, '_temp s2
INNER JOIN (
	SELECT COUNT(DISTINCT h.id) AS total_hunts, h.cheese_id, h.location_id, hs.stage_id
	FROM mhhunthelper.hunts h
	LEFT JOIN mhhunthelper.hunt_stage hs ON h.id = hs.hunt_id
	WHERE 1=1 AND h.timestamp > (unix_timestamp(now()) - 25920000) ', from_time, until_time, '
	GROUP BY h.location_id, hs.stage_id, h.cheese_id
) AS s ON s.cheese_id = s2.cheese_id AND s.location_id = s2.location_id AND s.stage_id <=> s2.stage_id
SET s2.total_hunts = s.total_hunts, s2.rate = ROUND(s2.attracted_hunts/s.total_hunts*10000);'));

START TRANSACTION;
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.attractions', table_name, ' TO mhhunthelper.attractions', table_name, '_old;'));
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.attractions', table_name, '_temp TO mhhunthelper.attractions', table_name, ';'));
COMMIT;

CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.attractions', table_name, '_old;'));

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `update_drops` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `update_drops`(
	IN `table_name` VARCHAR(255),
	IN `from_time` VARCHAR(255),
	IN `until_time` VARCHAR(255)












)
BEGIN

CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.drops', table_name, '_temp;'));
CALL exec_query(CONCAT('CREATE TABLE mhhunthelper.drops', table_name, '_temp LIKE mhhunthelper.drops;'));
CALL exec_query(CONCAT('ALTER TABLE mhhunthelper.drops', table_name, '_temp;'));


CALL exec_query(CONCAT('INSERT INTO mhhunthelper.drops', table_name, '_temp (location_id, loot_id, cheese_id, stage_id, total_drops, drop_count, min_amt, max_amt)
SELECT h.location_id, hl.loot_id, h.cheese_id, hs.stage_id, SUM(hl.amount), count(hl.amount), min(hl.amount), max(hl.amount)
FROM (
	SELECT h2.id, h2.location_id, h2.cheese_id, h2.extension_version, h2.timestamp
	FROM mhhunthelper.hunts h2
	WHERE h2.timestamp > (unix_timestamp(now()) - 25920000)
	ORDER BY h2.id DESC) AS h
INNER JOIN mhhunthelper.hunt_loot hl ON h.id = hl.hunt_id
LEFT JOIN mhhunthelper.hunt_stage hs ON h.id = hs.hunt_id
WHERE h.extension_version >=11107 ', from_time, until_time, '
GROUP BY h.location_id, hl.loot_id, h.cheese_id, hs.stage_id
HAVING COUNT(DISTINCT h.id) >= 2;')); 


CALL exec_query(CONCAT('UPDATE mhhunthelper.drops', table_name, '_temp s
INNER JOIN (
	SELECT COUNT(DISTINCT h.id) AS total_hunts, h.cheese_id, h.location_id, hs.stage_id, SUM(h.caught) as total_catches
	FROM mhhunthelper.hunts h
	LEFT JOIN mhhunthelper.hunt_stage hs ON h.id = hs.hunt_id
	WHERE h.extension_version >=11107 AND h.timestamp > (unix_timestamp(now()) - 25920000) ', from_time, until_time, '
	GROUP BY h.location_id, hs.stage_id, h.cheese_id
	) a ON s.location_id = a.location_id AND s.cheese_id = a.cheese_id AND s.stage_id <=> a.stage_id
SET s.rate = ROUND(s.total_drops/a.total_hunts*1000), s.total_hunts = a.total_hunts, s.total_catches = a.total_catches, s.rate_per_catch = ROUND(s.total_drops/a.total_catches*1000);'));

START TRANSACTION;
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.drops', table_name, ' TO mhhunthelper.drops', table_name, '_old;'));
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.drops', table_name, '_temp TO mhhunthelper.drops', table_name, ';'));
COMMIT;

CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.drops', table_name, '_old;'));

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `update_drops_novers` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `update_drops_novers`(
	IN `table_name` VARCHAR(255),
	IN `from_time` VARCHAR(255),
	IN `until_time` VARCHAR(255)












)
BEGIN

CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.drops', table_name, '_temp;'));
CALL exec_query(CONCAT('CREATE TABLE mhhunthelper.drops', table_name, '_temp LIKE mhhunthelper.drops;'));
CALL exec_query(CONCAT('ALTER TABLE mhhunthelper.drops', table_name, '_temp;'));


CALL exec_query(CONCAT('INSERT INTO mhhunthelper.drops', table_name, '_temp (location_id, loot_id, cheese_id, stage_id, total_drops, drop_count, min_amt, max_amt)
SELECT h.location_id, hl.loot_id, h.cheese_id, hs.stage_id, SUM(hl.amount), count(hl.amount), min(hl.amount), max(hl.amount)
FROM (
	SELECT h2.id, h2.location_id, h2.cheese_id, h2.extension_version, h2.timestamp
	FROM mhhunthelper.hunts h2
	
	ORDER BY h2.id DESC) AS h
INNER JOIN mhhunthelper.hunt_loot hl ON h.id = hl.hunt_id
LEFT JOIN mhhunthelper.hunt_stage hs ON h.id = hs.hunt_id
WHERE h.extension_version >=11107 ', from_time, until_time, '
GROUP BY h.location_id, hl.loot_id, h.cheese_id, hs.stage_id
HAVING COUNT(DISTINCT h.id) >= 2;')); 


CALL exec_query(CONCAT('UPDATE mhhunthelper.drops', table_name, '_temp s
INNER JOIN (
	SELECT COUNT(DISTINCT h.id) AS total_hunts, h.cheese_id, h.location_id, hs.stage_id, SUM(h.caught) as total_catches
	FROM mhhunthelper.hunts h
	LEFT JOIN mhhunthelper.hunt_stage hs ON h.id = hs.hunt_id
	WHERE h.extension_version >=11107  ', from_time, until_time, '
	GROUP BY h.location_id, hs.stage_id, h.cheese_id
	) a ON s.location_id = a.location_id AND s.cheese_id = a.cheese_id AND s.stage_id <=> a.stage_id
SET s.rate = ROUND(s.total_drops/a.total_hunts*1000), s.total_hunts = a.total_hunts, s.total_catches = a.total_catches, s.rate_per_catch = ROUND(s.total_drops/a.total_catches*1000);'));

START TRANSACTION;
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.drops', table_name, ' TO mhhunthelper.drops', table_name, '_old;'));
CALL exec_query(CONCAT('RENAME TABLE mhhunthelper.drops', table_name, '_temp TO mhhunthelper.drops', table_name, ';'));
COMMIT;

CALL exec_query(CONCAT('DROP TABLE IF EXISTS mhhunthelper.drops', table_name, '_old;'));

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `update_stats` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `update_stats`()
BEGIN
DROP TABLE IF EXISTS mhhunthelper.stats_temp;
CREATE TABLE mhhunthelper.stats_temp LIKE mhhunthelper.stats;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Contributors' , COUNT(*), 1 FROM mhhunthelper.users;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Hunt submissions' , COUNT(*), 2 FROM mhhunthelper.hunts;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Map submissions', COUNT(*), 3 FROM mhmapspotter.map_records;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Convertible submissions', COUNT(*), 4 FROM mhconverter.entries;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Traps', COUNT(*), 5 FROM mhhunthelper.traps;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Bases', COUNT(*), 6 FROM mhhunthelper.bases;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Charms', COUNT(*), 7 FROM mhhunthelper.charms;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Cheese', COUNT(*), 8 FROM mhhunthelper.cheese;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Mice', COUNT(*), 9 FROM mhhunthelper.mice;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Locations', COUNT(*), 10 FROM mhhunthelper.locations;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Stages', COUNT(*), 11 FROM mhhunthelper.stages;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Loot', COUNT(*), 12 FROM mhhunthelper.loot;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Maps', COUNT(*), 13 FROM mhmapspotter.maps;
INSERT INTO mhhunthelper.stats_temp (display_name, `value`, sort) SELECT 'Convertibles', COUNT(*), 14 FROM mhconverter.convertibles;
RENAME TABLE mhhunthelper.stats TO mhhunthelper.stats_old;
RENAME TABLE mhhunthelper.stats_temp TO mhhunthelper.stats;
DROP TABLE IF EXISTS mhhunthelper.stats_old;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `update_top_contributors` */;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `update_top_contributors`()
BEGIN

DROP TABLE IF EXISTS mhhunthelper.top_contributors_temp;
CREATE TABLE mhhunthelper.top_contributors_temp LIKE mhhunthelper.top_contributors;
INSERT INTO mhhunthelper.top_contributors_temp SELECT count(id) as total_hunts FROM hunts GROUP BY user_id ORDER BY total_hunts DESC LIMIT 10;
RENAME TABLE mhhunthelper.top_contributors TO mhhunthelper.top_contributors_old;
RENAME TABLE mhhunthelper.top_contributors_temp TO mhhunthelper.top_contributors;
DROP TABLE IF EXISTS mhhunthelper.top_contributors_old;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `mhhunthelper` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

