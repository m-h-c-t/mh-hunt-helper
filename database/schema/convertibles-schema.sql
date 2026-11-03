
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

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `mhconverter` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `mhconverter`;
DROP TABLE IF EXISTS `aggr_convertible_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aggr_convertible_item` (
  `convertible_id` int DEFAULT NULL,
  `item_id` int DEFAULT NULL,
  `total_convertibles_opened` bigint DEFAULT NULL,
  `single_convertibles_opened` bigint DEFAULT NULL,
  `total_item_quantity` bigint DEFAULT NULL,
  `min_item_quantity` int DEFAULT NULL,
  `max_item_quantity` int DEFAULT NULL,
  `total_quantity_when_any` bigint DEFAULT NULL,
  `times_with_any` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `convertible_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `convertible_item` (
  `entry_id` int unsigned NOT NULL,
  `convertible_id` int unsigned NOT NULL,
  `convertible_quantity` int unsigned NOT NULL,
  `item_id` int unsigned NOT NULL,
  `item_quantity` int unsigned NOT NULL,
  KEY `convertible_id_item_id` (`convertible_id`,`item_id`),
  KEY `convertible_item_entry_id_IDX` (`entry_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `convertibles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `convertibles` (
  `id` int unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `convertibles_aggr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `convertibles_aggr` (
  `convertible_id` int unsigned DEFAULT NULL,
  `item_id` int unsigned DEFAULT NULL,
  `rate` int unsigned DEFAULT NULL,
  `total` int unsigned DEFAULT NULL,
  `total_items` bigint unsigned DEFAULT NULL,
  UNIQUE KEY `convertible_id_item_id` (`convertible_id`,`item_id`),
  KEY `convertible_id` (`convertible_id`),
  KEY `item_id` (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entries` (
  `entry_id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `asset_hash` varchar(20) NOT NULL,
  `submission_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `extension_version` int unsigned NOT NULL,
  `user_id2022` mediumint unsigned DEFAULT NULL,
  PRIMARY KEY (`entry_id`),
  KEY `entries_extension_version_IDX` (`extension_version`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `item_markethunt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_markethunt` (
  `item_id` int NOT NULL,
  `gold_value` bigint DEFAULT NULL,
  `sb_value` double DEFAULT NULL,
  PRIMARY KEY (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `id` int unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `50 update mhc convertibles_aggr` */;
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
/*!50106 CREATE*/ /*!50117 */ /*!50106 EVENT `50 update mhc convertibles_aggr` ON SCHEDULE EVERY 1 HOUR STARTS '2017-12-10 03:50:26' ON COMPLETION PRESERVE ENABLE DO BEGIN

/*DROP TABLE IF EXISTS mhconverter.convertibles_temp;
CREATE TABLE mhconverter.convertibles_temp LIKE mhconverter.convertibles_aggr;
ALTER TABLE mhconverter.convertibles_temp;

# add convertibles and items combinations
INSERT INTO mhconverter.convertibles_temp (convertible_id, item_id)
SELECT distinct ci.convertible_id, ci.item_id
FROM mhconverter.convertible_item ci;

# add convertibles total
UPDATE mhconverter.convertibles_temp ct
SET ct.total = (
	SELECT SUM(a.total) as total
	FROM (
		SELECT DISTINCT ci.entry_id, ci.convertible_id, ci.convertible_quantity as total
		FROM mhconverter.convertible_item ci
	) as a
	WHERE ct.convertible_id = a.convertible_id
	GROUP BY a.convertible_id
);

# add items total
UPDATE mhconverter.convertibles_temp AS t
SET t.total_items = (
	SELECT SUM(c.item_quantity)
	FROM mhconverter.convertible_item c
	WHERE c.convertible_id = t.convertible_id AND c.item_id = t.item_id
	GROUP BY c.convertible_id, c.item_id
);

# calculate the rate
UPDATE mhconverter.convertibles_temp AS t
SET t.rate = ROUND(t.total_items / t.total * 1000);

START TRANSACTION;
RENAME TABLE mhconverter.convertibles_aggr TO mhconverter.convertibles_aggr_old;
RENAME TABLE mhconverter.convertibles_temp TO mhconverter.convertibles_aggr;
COMMIT;

DROP TABLE IF EXISTS mhconverter.convertibles_aggr_old;*/

-- Issue 149 introduced a new stored proc for more detailed convertible stats
call aggregate_convertibles ();


END */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;
/*!50003 DROP PROCEDURE IF EXISTS `aggregate_convertibles` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE PROCEDURE `aggregate_convertibles`()
ac: BEGIN
	
	drop table if exists aggr_convertible_item_shadow;
	drop table if exists aggr_convertible_item_old;
	create table aggr_convertible_item_shadow like aggr_convertible_item;

	insert into aggr_convertible_item_shadow (convertible_id, item_id, total_convertibles_opened, single_convertibles_opened, total_item_quantity,
			min_item_quantity, max_item_quantity, total_quantity_when_any, times_with_any)
	select ci.convertible_id , ci.item_id , ac.total_convertibles_opened , ac.single_convertibles_opened ,
		sum(ci.item_quantity) as total_item_quantity, min(case when ci.convertible_quantity = 1 then ci.item_quantity else null end) as min_item_quantity,
		max(case when ci.convertible_quantity = 1 then ci.item_quantity else null end) as max_item_quantity,
		sum(case when ci.convertible_quantity = 1 then ci.item_quantity else null end) as total_quantity_when_any,
		count(distinct case when ci.convertible_quantity = 1 then entry_id else null end)  as times_with_any
		-- sum(case when ci.convertible_quantity = 1 then 1 else 0 end) as times_with_any
	from convertible_item ci 
		inner join (select convertible_id, sum(convertible_quantity) total_convertibles_opened, 
						sum(case when convertible_quantity = 1 then 1 else 0 end) as single_convertibles_opened
					from (
						select distinct ci.entry_id, ci.convertible_id, ci.convertible_quantity 
						from convertible_item ci
					) as ci
					group by convertible_id) ac 
			on ci.convertible_id = ac.convertible_id 
	-- where ci.convertible_id = 3010
	group by ci.convertible_id , ci.item_id , ac.total_convertibles_opened , ac.single_convertibles_opened 
	;


	start transaction;
	rename table aggr_convertible_item to aggr_convertible_item_old;
	rename table aggr_convertible_item_shadow to aggr_convertible_item;
	commit;
	drop table if exists aggr_convertible_item_old;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

