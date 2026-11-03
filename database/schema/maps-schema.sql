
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

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `mhmapspotter` /*!40100 DEFAULT CHARACTER SET utf16 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `mhmapspotter`;
DROP TABLE IF EXISTS `map_mice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `map_mice` (
  `map_id` int unsigned NOT NULL,
  `mouse_id` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`map_id`,`mouse_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf16 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `map_mice_aggr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `map_mice_aggr` (
  `map_type_id` int unsigned NOT NULL,
  `mouse_id` int unsigned NOT NULL,
  `seen_maps` int unsigned NOT NULL DEFAULT '0',
  `total_maps` int unsigned NOT NULL DEFAULT '0',
  `rate` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`map_type_id`,`mouse_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf16;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `map_mice_aggr_gt_101_200`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `map_mice_aggr_gt_101_200` (
  `map_type_id` int unsigned NOT NULL,
  `mouse_id` int unsigned NOT NULL,
  `seen_maps` int unsigned NOT NULL DEFAULT '0',
  `total_maps` int unsigned NOT NULL DEFAULT '0',
  `rate` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`map_type_id`,`mouse_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf16 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `map_mice_aggr_gt_last_100`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `map_mice_aggr_gt_last_100` (
  `map_type_id` int unsigned NOT NULL,
  `mouse_id` int unsigned NOT NULL,
  `seen_maps` int unsigned NOT NULL DEFAULT '0',
  `total_maps` int unsigned NOT NULL DEFAULT '0',
  `rate` smallint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`map_type_id`,`mouse_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf16 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `map_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `map_records` (
  `map_id` int unsigned NOT NULL,
  `map_type_id` int unsigned NOT NULL DEFAULT '0',
  `timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `extension_version` int unsigned NOT NULL,
  `user_id` mediumint unsigned DEFAULT NULL,
  PRIMARY KEY (`map_id`),
  KEY `map_records_extension_version_IDX` (`extension_version`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf16;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `maps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maps` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(75) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf16;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `mice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mice` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  `wiki_url` varchar(255) COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `ht_id` int unsigned DEFAULT NULL,
  `mhhh_id` int unsigned DEFAULT NULL,
  `special` tinyint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `mhhh_id` (`mhhh_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `45 update map_mice_aggr` */;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 */ /*!50106 EVENT `45 update map_mice_aggr` ON SCHEDULE EVERY 1 HOUR STARTS '2017-07-17 11:45:30' ON COMPLETION PRESERVE ENABLE DO BEGIN

CREATE TABLE IF NOT EXISTS mhmapspotter.map_mice_aggr_temp LIKE mhmapspotter.map_mice_aggr;
DROP TABLE IF EXISTS mhmapspotter.map_mice_aggr_old;

TRUNCATE mhmapspotter.map_mice_aggr_temp;

INSERT INTO mhmapspotter.map_mice_aggr_temp (mouse_id, map_type_id, seen_maps)
SELECT mm.mouse_id, mr.map_type_id, COUNT(DISTINCT mr.map_id)
FROM mhmapspotter.map_records mr
INNER JOIN mhmapspotter.map_mice mm ON mr.map_id = mm.map_id
GROUP BY mr.map_type_id, mm.mouse_id;

UPDATE mhmapspotter.map_mice_aggr_temp mma
INNER JOIN (
	SELECT mr.map_type_id, COUNT(DISTINCT mr.map_id) AS total_maps
	FROM mhmapspotter.map_records mr
	GROUP BY mr.map_type_id) AS a ON mma.map_type_id = a.map_type_id
SET mma.total_maps = a.total_maps;

UPDATE mhmapspotter.map_mice_aggr_temp mma SET mma.rate = ROUND(mma.seen_maps/mma.total_maps*10000);

START TRANSACTION;
RENAME TABLE mhmapspotter.map_mice_aggr TO mhmapspotter.map_mice_aggr_old;
RENAME TABLE mhmapspotter.map_mice_aggr_temp TO mhmapspotter.map_mice_aggr;
COMMIT;
DROP TABLE IF EXISTS mhmapspotter.map_mice_aggr_old;

END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

