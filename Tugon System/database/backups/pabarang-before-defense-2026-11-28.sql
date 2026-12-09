-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: pabarang
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admins` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'staff',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admins_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'Hon. Liza Bugais Adran','Punong Barangay','admin@pabarang.test','$2y$12$LZly0ozbTA1GJknVsOegS.v0C/2YOMjy8wmmjNLFiwsjz5at/y0HG','captain',1,'2026-11-28 01:30:21','2026-11-13 12:06:21','2026-11-28 01:30:21'),(2,'Ms. Maria L. Santos','Barangay Secretary','secretary@pabarang.test','$2y$12$yp2lIP4tps8tKj98MpJOPuotq2HPuuz8Dbun7BnSXfcjdTNRRcZly','secretary',1,'2026-11-21 02:37:03','2026-11-13 12:06:21','2026-11-21 02:37:03'),(3,'Mr. Federico L. Bautista','Chief Barangay Tanod','staff@pabarang.test','$2y$12$hs3IBugmZT4zm.EEPNrre.bldvDbI4nDmYvob.ESVFOQw4iWWUA2a','staff',1,'2026-11-21 02:36:49','2026-11-13 12:06:22','2026-11-21 02:36:49');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `announcements`
--

DROP TABLE IF EXISTS `announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `announcements` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `category` varchar(20) NOT NULL,
  `title` varchar(160) NOT NULL,
  `body` text NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `pinned` tinyint(1) NOT NULL DEFAULT 0,
  `posted_by` varchar(120) NOT NULL,
  `admin_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `announcements_admin_id_foreign` (`admin_id`),
  KEY `announcements_category_index` (`category`),
  CONSTRAINT `announcements_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcements`
--

LOCK TABLES `announcements` WRITE;
/*!40000 ALTER TABLE `announcements` DISABLE KEYS */;
INSERT INTO `announcements` VALUES (1,'event','Thank You for Joining the Barangay Assembly Day!','Thank you to everyone who lined up at the Barangay Alejal gym for the 2nd Semester Barangay Assembly Day on November 8. Your attendance helps us plan the programs and projects for the coming year. Missed it? Visit the Barangay Hall to view the reports presented.','images/assembly-day-registration.jpg',1,'Office of the Punong Barangay',NULL,'2026-11-09 01:00:00','2026-11-09 01:00:00'),(2,'utility','Scheduled Water Interruption - Zone 3 & Zone 4','Davao del Norte Water District has advised a scheduled water interruption in Zone 3 and Zone 4 due to pipeline maintenance. Please fill your containers and store enough water in advance. A water station will be set up near the Barangay Hall during the interruption.','images/water supply.jpg',0,'Barangay Alejal Office',NULL,'2026-11-06 01:00:00','2026-11-06 01:00:00'),(3,'advisory','Reminder: Curfew for Minors Strictly Enforced','This is a reminder that the municipal curfew ordinance for minors (10:00 PM to 4:00 AM) is strictly enforced within Barangay Alejal. Parents and guardians are reminded of their responsibility under the ordinance.',NULL,0,'Barangay Tanod Office',NULL,'2026-09-05 01:00:00','2026-09-05 01:00:00'),(4,'event','Recognition Program Honors Barangay Workers and Volunteers','Barangay Alejal held a recognition program at the barangay gym to thank our health workers, tanods, and volunteers for their service to the community this year. Congratulations to all the honorees, and thank you for serving Alejal.','images/meeting of honor.jpg',0,'Office of the Punong Barangay',NULL,'2026-11-04 01:00:00','2026-11-04 01:00:00'),(5,'assistance','4Ps Beneficiary Validation - Ongoing until September 30','Pantawid Pamilyang Pilipino Program (4Ps) beneficiaries are requested to visit the Barangay Hall for annual re-validation. Bring a valid ID and your 4Ps household ID.',NULL,0,'Barangay Social Worker',NULL,'2026-08-30 01:00:00','2026-08-30 01:00:00');
/*!40000 ALTER TABLE `announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `audit_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `action` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `actor` varchar(255) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (1,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-13 12:16:00'),(2,'Set emergency team status: Responding','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-13 12:16:04'),(3,'Set emergency team status: Off duty','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-13 12:16:05'),(4,'Set emergency team status: Available','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-13 12:16:07'),(5,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-13 12:16:20'),(6,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-13 12:16:36'),(7,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-13 12:17:00'),(8,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-13 12:41:33'),(9,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-13 12:44:18'),(10,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-14 09:06:46'),(11,'Updated resident popup: Barangay Assembly, Nov 8','Announcements','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-14 09:19:08'),(12,'Updated announcement: Free Anti-Rabies Vaccination Drive - Nov 16','Announcements','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-14 09:19:31'),(13,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-14 09:19:46'),(14,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-15 11:08:47'),(15,'Added calendar event: Barangay Assembly','Calendar','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-15 11:09:47'),(16,'Updated concern PB-2026-KN89UN: status pending -> progress, verification unverified -> verified, assigned to none -> Mr. Federico L. Bautista (Chief Barangay Tanod), edited internal notes, edited public update','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-15 11:11:33'),(17,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-15 11:13:33'),(18,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-17 16:21:06'),(19,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-17 16:32:12'),(20,'Logged in','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-19 12:56:41'),(21,'Logged in','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-19 12:57:12'),(22,'Logged in','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-19 13:01:29'),(23,'Logged in','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-19 13:02:37'),(24,'Logged in','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-19 13:03:38'),(25,'Logged in','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-19 13:03:49'),(26,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 13:05:24'),(27,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 13:06:53'),(28,'Logged in','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-19 13:07:28'),(29,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 13:07:58'),(30,'Logged in','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-19 13:10:08'),(31,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 13:10:40'),(32,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 13:11:47'),(33,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 13:12:19'),(34,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 17:56:40'),(35,'Set emergency team status: Off duty','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 17:56:46'),(36,'Set emergency team status: Responding','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 17:56:49'),(37,'Set emergency team status: Responding','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 17:56:50'),(38,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 17:56:53'),(39,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 18:39:24'),(40,'Set emergency team status: Available','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 18:39:28'),(41,'Set emergency team status: Responding','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 18:39:30'),(42,'Set emergency team status: Available','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 18:39:32'),(43,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 18:43:47'),(44,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 19:02:50'),(45,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 19:04:06'),(46,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 19:12:36'),(47,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-19 19:13:25'),(48,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 03:53:14'),(49,'Viewed document request file: DOC-2026-0014','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 03:53:23'),(50,'Viewed document request file: DOC-2026-0014','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 04:05:49'),(51,'Document request: pending -> processing: DOC-2026-0014','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 04:05:55'),(52,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 04:15:33'),(53,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 04:19:11'),(54,'Document request: pending -> processing: DOC-2026-0015','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 04:19:43'),(55,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 04:32:50'),(56,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','100.78.134.40','2026-11-20 06:20:46'),(57,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','100.78.134.40','2026-11-20 06:21:04'),(58,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','100.78.134.40','2026-11-20 06:33:52'),(59,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','100.78.134.40','2026-11-20 08:47:24'),(60,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','100.78.134.40','2026-11-20 08:47:33'),(61,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 11:46:53'),(62,'Viewed document request file: DOC-2026-0015','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 11:47:28'),(63,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 11:58:16'),(64,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 14:53:47'),(65,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-20 14:54:11'),(66,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 01:58:13'),(67,'Updated concern PB-2026-TVP9EU: status pending -> resolved, verification unverified -> verified, assigned to none -> Mr. Federico L. Bautista (Chief Barangay Tanod)','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:18:55'),(68,'Updated concern PB-2026-PBQ5HH: status pending -> resolved, verification unverified -> verified, assigned to none -> Francisco Sususco Intong Jr. (Barangay Kagawad)','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:19:04'),(69,'Updated concern PB-2026-4HF3VG: status pending -> resolved, verification unverified -> verified','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:19:12'),(70,'Updated concern PB-2026-KN89UN: status progress -> resolved, verification verified -> unverified','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:19:19'),(71,'Updated concern PB-2026-0006: status progress -> resolved','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:19:24'),(72,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:19:33'),(73,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:34:55'),(74,'Updated official account for Mr. Federico L. Bautista, password reset','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:35:37'),(75,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:35:40'),(76,'Logged in','Accounts','Mr. Federico L. Bautista (Chief Barangay Tanod)','127.0.0.1','2026-11-21 02:35:57'),(77,'Logged out','Accounts','Mr. Federico L. Bautista (Chief Barangay Tanod)','127.0.0.1','2026-11-21 02:36:43'),(78,'Logged in','Accounts','Mr. Federico L. Bautista (Chief Barangay Tanod)','127.0.0.1','2026-11-21 02:36:49'),(79,'Logged out','Accounts','Mr. Federico L. Bautista (Chief Barangay Tanod)','127.0.0.1','2026-11-21 02:36:58'),(80,'Logged in','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-21 02:37:03'),(81,'Logged out','Accounts','Ms. Maria L. Santos (Barangay Secretary)','127.0.0.1','2026-11-21 02:37:18'),(82,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:40:46'),(83,'Approved resident account ALJ-2026-0107','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:40:55'),(84,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:41:19'),(85,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:41:31'),(86,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:44:31'),(87,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:44:37'),(88,'Viewed document request file: DOC-2026-0016','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:44:44'),(89,'Document request: pending -> processing: DOC-2026-0016 (note: KARL)','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:44:57'),(90,'Document request: processing -> ready: DOC-2026-0016 (note: KARL)','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:45:23'),(91,'Document request: ready -> completed: DOC-2026-0016 (note: KARL)','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:45:40'),(92,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:47:35'),(93,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:49:41'),(94,'Kept concern photo flag: PB-2026-H9DXHM','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:57:34'),(95,'Marked concern photo OK: PB-2026-H9DXHM','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:57:37'),(96,'Kept concern photo flag: PB-2026-H9DXHM','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:57:38'),(97,'Updated concern PB-2026-H9DXHM: status pending -> progress, verification unverified -> verified, edited public update','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:57:55'),(98,'Updated concern PB-2026-H9DXHM: status progress -> resolved','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 02:59:12'),(99,'Marked concern photo OK: PB-2026-KW7A9W','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 03:00:24'),(100,'Updated concern PB-2026-KW7A9W: status pending -> resolved, verification unverified -> verified, assigned to none -> Rizza Mae Etulle Perges (Barangay Secretary)','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-21 03:00:32'),(101,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:25:42'),(102,'Document request: processing -> ready: DOC-2026-0015','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:26:15'),(103,'Printed document: DOC-2026-0015','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:26:18'),(104,'Document request: pending -> processing: DOC-2026-0010','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:27:21'),(105,'Document request: processing -> ready: DOC-2026-0010','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:27:22'),(106,'Document request: ready -> completed: DOC-2026-0010','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:27:22'),(107,'Printed document: DOC-2026-0010','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:27:26'),(108,'Printed document: DOC-2026-0005','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:27:53'),(109,'Printed document: DOC-2026-0005','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:28:06'),(110,'Printed document: DOC-2026-0005','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:28:19'),(111,'Printed document: DOC-2026-0016','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:29:12'),(112,'Printed document: DOC-2026-0015','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:29:21'),(113,'Updated concern PB-2026-H9DXHM: status resolved -> progress','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-22 16:32:46'),(114,'Failed login for official account admin@pabarang.test','Accounts',NULL,'127.0.0.1','2026-11-23 04:56:43'),(115,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 04:56:50'),(116,'Viewed document request file: DOC-2026-0016','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 04:57:30'),(117,'Printed document: DOC-2026-0016','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 04:57:42'),(118,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 04:58:49'),(119,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:09:00'),(120,'Set emergency team status: Off duty','System','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:09:07'),(121,'Set emergency team status: Responding','System','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:09:08'),(122,'Set emergency team status: Available','System','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:09:10'),(123,'Set emergency team status: Off duty','System','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:09:13'),(124,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:09:15'),(125,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:10:28'),(126,'Printed document: DOC-2026-0015','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:10:49'),(127,'Printed document: DOC-2026-0015','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:10:59'),(128,'Kept concern photo flag: PB-2026-KW7A9W','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:11:34'),(129,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-23 06:12:54'),(130,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 05:37:05'),(131,'Viewed document request file: DOC-2026-0016','Documents','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 05:38:19'),(132,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 05:39:00'),(133,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 08:02:06'),(134,'Approved resident account ALJ-2026-0108','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 08:02:15'),(135,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 08:03:19'),(136,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 08:03:32'),(137,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 08:06:53'),(138,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 13:44:46'),(139,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 13:57:36'),(140,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 14:40:18'),(141,'Updated concern PB-2026-ZY3HE4: verification unverified -> flagged, edited public update','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 14:41:22'),(142,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 14:41:26'),(143,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 14:42:03'),(144,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 14:46:15'),(145,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 14:46:47'),(146,'BR-00001 summons issued, emailed to respondent and complainant','Blotter','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-25 14:52:27'),(147,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-28 01:21:46'),(148,'Updated concern PB-2026-ZY3HE4: status pending -> rejected','Concerns','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-28 01:22:02'),(149,'Logged out','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-28 01:22:06'),(150,'Logged in','Accounts','Hon. Liza Bugais Adran (Punong Barangay)','127.0.0.1','2026-11-28 01:30:21');
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blotters`
--

DROP TABLE IF EXISTS `blotters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `blotters` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL,
  `zone` varchar(255) NOT NULL,
  `complainant` varchar(255) NOT NULL,
  `complainant_info` varchar(255) NOT NULL DEFAULT '',
  `complainant_email` varchar(255) DEFAULT NULL,
  `respondent` varchar(255) NOT NULL DEFAULT '',
  `respondent_info` varchar(255) NOT NULL DEFAULT '',
  `respondent_email` varchar(255) DEFAULT NULL,
  `narrative` text NOT NULL,
  `incident` varchar(255) DEFAULT NULL,
  `place` varchar(255) NOT NULL DEFAULT '',
  `witnesses` varchar(255) NOT NULL DEFAULT '',
  `recorded_by` varchar(255) NOT NULL DEFAULT 'Barangay Secretary',
  `referred_to` varchar(255) NOT NULL DEFAULT '',
  `source_concern_code` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'filed',
  `hearing_at` datetime DEFAULT NULL,
  `hearing_place` varchar(255) DEFAULT NULL,
  `summons_sent_at` datetime DEFAULT NULL,
  `served_by` varchar(255) DEFAULT NULL,
  `served_at` datetime DEFAULT NULL,
  `service_method` varchar(255) DEFAULT NULL,
  `mediator` varchar(255) DEFAULT NULL,
  `pangkat_members` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`pangkat_members`)),
  `pangkat_at` datetime DEFAULT NULL,
  `settlement` text DEFAULT NULL,
  `close_reason` varchar(255) DEFAULT NULL,
  `cfa_no` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blotters_cfa_no_unique` (`cfa_no`),
  KEY `blotters_source_concern_code_index` (`source_concern_code`),
  KEY `blotters_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blotters`
--

LOCK TABLES `blotters` WRITE;
/*!40000 ALTER TABLE `blotters` DISABLE KEYS */;
INSERT INTO `blotters` VALUES (1,'Neighbor Dispute','Purok 2','Pedro Ramos','Purok 2 resident','pedro.ramos@example.com','Mario Cruz','Purok 2 resident','mario.cruz@example.com','Disagreement about where the boundary fence between the two houses should stand.','Oct 8, 2026','Purok 2, boundary fence','','Barangay Secretary','Lupon Tagapamayapa',NULL,'summons','2026-11-27 09:03:00','Barangay Hall, Barangay Alejal','2026-11-25 22:52:26',NULL,NULL,NULL,'Hon. Liza Bugais Adran',NULL,NULL,NULL,NULL,NULL,'2026-10-09 00:45:00','2026-11-25 14:52:27'),(2,'Noise Complaint','Purok 5','Luis Garcia','Purok 5 resident',NULL,'Dante Flores','Purok 5 resident',NULL,'Loud videoke past midnight on several nights despite earlier warnings.','Oct 4, 2026','Purok 5, Rizal Street','Two neighbors','Barangay Secretary','Lupon Tagapamayapa',NULL,'hearing','2026-10-16 15:00:00','Barangay Hall, Barangay Alejal',NULL,NULL,NULL,NULL,'Kgd. Reyes',NULL,NULL,NULL,NULL,NULL,'2026-10-05 03:15:00','2026-10-05 03:15:00'),(3,'Neighbor Dispute','Purok 3','Ana Lopez','Purok 3 resident',NULL,'Rosa Villar','Purok 3 resident',NULL,'Dispute over a shared drainage pipe that overflowed into the complainant\'s yard.','Sep 28, 2026','Purok 3, shared fence line','','Barangay Secretary','Lupon Tagapamayapa',NULL,'settled','2026-10-02 14:00:00',NULL,NULL,NULL,NULL,NULL,'Kgd. Mendoza',NULL,NULL,'Both parties agreed to share the cost of repairing the pipe.',NULL,NULL,'2026-09-29 02:30:00','2026-09-29 02:30:00'),(4,'Crime/Safety','Purok 1','Juan Dela Cruz','Purok 1 resident',NULL,'Unknown persons','',NULL,'Residents reported unknown persons loitering near the elementary school at night.','Oct 5, 2026','Near the elementary school','','Barangay Secretary','','PB-2026-0003','recorded',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-06 01:00:00','2026-10-06 01:00:00');
/*!40000 ALTER TABLE `blotters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `concerns`
--

DROP TABLE IF EXISTS `concerns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `concerns` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tracking_code` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `purok` varchar(255) NOT NULL,
  `reporter_name` varchar(255) DEFAULT NULL,
  `contact` varchar(255) NOT NULL DEFAULT '',
  `is_anonymous` tinyint(1) NOT NULL DEFAULT 0,
  `resident_id` bigint(20) unsigned DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `location_accuracy` int(10) unsigned DEFAULT NULL,
  `location_adjusted` tinyint(1) NOT NULL DEFAULT 0,
  `evidence_path` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `resolved_at` timestamp NULL DEFAULT NULL,
  `verification` varchar(255) NOT NULL DEFAULT 'unverified',
  `flag_reason` text DEFAULT NULL,
  `assigned_to` varchar(255) DEFAULT NULL,
  `internal_notes` text DEFAULT NULL,
  `public_update` text DEFAULT NULL,
  `story_public` tinyint(1) NOT NULL DEFAULT 0,
  `story_note` varchar(160) DEFAULT NULL,
  `story_photo_path` varchar(255) DEFAULT NULL,
  `blotter_ref` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `photo_check_status` varchar(20) NOT NULL DEFAULT 'pending',
  `photo_flags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`photo_flags`)),
  `photo_sha256` char(64) DEFAULT NULL,
  `photo_dhash` char(16) DEFAULT NULL,
  `photo_check_source` varchar(20) DEFAULT NULL,
  `photo_sensitive` tinyint(1) NOT NULL DEFAULT 0,
  `photo_checked_at` timestamp NULL DEFAULT NULL,
  `photo_review` varchar(10) DEFAULT NULL,
  `photo_reviewed_by` varchar(255) DEFAULT NULL,
  `photo_reviewed_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `concerns_tracking_code_unique` (`tracking_code`),
  KEY `concerns_resident_id_foreign` (`resident_id`),
  KEY `concerns_photo_check_status_index` (`photo_check_status`),
  KEY `concerns_photo_sha256_index` (`photo_sha256`),
  KEY `concerns_status_index` (`status`),
  CONSTRAINT `concerns_resident_id_foreign` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `concerns`
--

LOCK TABLES `concerns` WRITE;
/*!40000 ALTER TABLE `concerns` DISABLE KEYS */;
INSERT INTO `concerns` VALUES (1,'PB-2026-0001','Streetlights','The streetlight in front of the basketball court has been out for two weeks.','Purok 2','Maria Santos','0917-000-0101',0,NULL,7.4215000,125.7062000,NULL,0,NULL,'pending',NULL,'unverified',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,'2026-10-01 10:45:00','2026-10-01 10:45:00','pending',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL),(2,'PB-2026-0002','Environment','Garbage along the creek is not collected and is clogging the drain.','Purok 4',NULL,'0917-000-0102',1,NULL,7.4182000,125.7120000,NULL,0,NULL,'progress',NULL,'verified',NULL,'Kgd. Reyes',NULL,'Garbage pickup is scheduled for this week.',0,NULL,NULL,NULL,'2026-10-03 06:25:00','2026-10-04 02:00:00','pending',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL),(3,'PB-2026-0003','Crime/Safety','Suspicious people loitering near the elementary school at night.','Purok 1','Juan Dela Cruz','0917-000-0103',0,NULL,7.4236000,125.7084000,NULL,0,NULL,'blotter',NULL,'verified',NULL,NULL,NULL,NULL,0,NULL,NULL,'BR-00004','2026-10-05 11:10:00','2026-10-06 01:00:00','pending',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL),(4,'PB-2026-0004','Water Supply','No water supply in our street since Monday morning.','Purok 3','Ana Lopez','0917-000-0104',0,NULL,7.4199000,125.7035000,NULL,0,NULL,'resolved','2026-10-09 07:30:00','verified',NULL,'Kgd. Mendoza',NULL,'The pipe was repaired and water supply is back.',0,NULL,NULL,NULL,'2026-10-06 23:20:00','2026-10-09 07:30:00','pending',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL),(5,'PB-2026-0005','Noise','Videoke until 2 AM almost every night on the same street.','Purok 5',NULL,'0917-000-0105',1,NULL,7.4228000,125.7101000,NULL,0,NULL,'pending',NULL,'flagged','Possible duplicate of an earlier report.',NULL,NULL,NULL,0,NULL,NULL,NULL,'2026-10-10 13:40:00','2026-10-10 13:40:00','pending',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL),(6,'PB-2026-0006','Infrastructure','Large pothole on the main road near the barangay hall.','Purok 2','Pedro Ramos','0917-000-0106',0,NULL,NULL,NULL,NULL,0,NULL,'resolved','2026-11-21 02:19:24','verified',NULL,'Kgd. Reyes',NULL,'The road crew has been scheduled for repair.',0,NULL,NULL,NULL,'2026-10-11 02:05:00','2026-11-21 02:19:24','pending',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL),(7,'PB-2026-KN89UN','Noise','Videoke gabiing dako - saba kaayo ang silingan, alas 12 na sa kadlawon','Purok 1','Kent Andre Aguilar','09171234567',0,1,7.3287390,125.6701540,96,1,'evidence/jVBdQoePg33irSj2JDzekHLAxWeD9nLQpd9Ph3AU.jpg','resolved','2026-11-21 02:19:19','unverified',NULL,'Mr. Federico L. Bautista (Chief Barangay Tanod)','Please do this sir','We are checking it now maam',0,NULL,NULL,NULL,'2026-11-15 11:07:33','2026-11-21 02:19:19','clear','[]','0480e5fdba51714a5cca7efd19306280ecaf8c62f9ba36cac3ac1c0c16865f51','783a33d3d2d3dbf9','basic+ai',0,'2026-11-20 04:26:01',NULL,NULL,NULL),(8,'PB-2026-4HF3VG','Water Supply','walay tbig','Purok 2',NULL,'',1,NULL,NULL,NULL,NULL,0,'evidence/4XutdVPzzQuN4Fy92lhommeceJV5J4o9WxbroXZq.jpg','resolved','2026-11-21 02:19:12','verified',NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,'2026-11-17 05:18:25','2026-11-21 02:19:12','clear','[]','1d1400c1e5efb6b19e576741a7683336ff00c74157bbefd8fb1c53729a8f2959','f3f1e0e4ece4e467','basic+ai',0,'2026-11-20 04:26:03',NULL,NULL,NULL),(9,'PB-2026-PBQ5HH','Water Supply','walay tubig sa purok 1','Purok 1',NULL,'aguilarkentandre@gmail.com',1,NULL,7.3863700,125.6587890,NULL,1,'evidence/9oWGNRcBykElyhNgG3XSXol6ejLbVF98tngaYdeZ.jpg','resolved','2026-11-21 02:19:04','verified',NULL,'Francisco Sususco Intong Jr. (Barangay Kagawad)',NULL,NULL,0,NULL,NULL,NULL,'2026-11-20 08:45:04','2026-11-21 02:19:04','clear','[]','f03510db2ba9c0275a1871305bf90cc1519eaa153c0a88e124f2115c581a8209','faf6ecdeba70fefe','basic+ai',0,'2026-11-20 08:45:10',NULL,NULL,NULL),(10,'PB-2026-TVP9EU','Infrastructure','Naguba ang gym','Purok 2','Kent','kentandreaguilar@gmail.com',0,NULL,7.3865330,125.6587460,NULL,1,'evidence/QDff7Pf2Mb3KZXwHCAyG2rG6EKjE90t1VmmT11z1.jpg','resolved','2026-11-21 02:18:54','verified',NULL,'Mr. Federico L. Bautista (Chief Barangay Tanod)',NULL,NULL,0,NULL,NULL,NULL,'2026-11-21 01:45:00','2026-11-21 02:18:55','clear','[]','1ae33eb7f19302b78f372dfe3fc080a6127eaae6c4691425866d6f2c6ff0ada5','1ede63f2e0a381dc','basic+ai',0,'2026-11-21 02:47:21',NULL,NULL,NULL),(11,'PB-2026-H9DXHM','Noise','saba kayu silingan - sig ayaw yawa','Purok 2','Karl Angelo Gabaes','09090909090',0,11,7.3847860,125.6588020,NULL,1,'evidence/Dx2F9u6o8bNUtrYZSaRQhIA3APgYFGHK4Odi376K.jpg','progress',NULL,'verified',NULL,NULL,NULL,'Reklamo sa porpis dol',0,NULL,NULL,NULL,'2026-11-21 02:57:14','2026-11-22 16:32:46','flagged','[{\"code\":\"ai_generated_visual\",\"label\":\"Looks AI-generated (99% likely, Sightengine)\",\"severity\":\"medium\",\"source\":\"ai\"}]','3fa09c5476fd73a739aa0d1ec95647038d8b5877fdf42754df1e2a0bf9eef4f7','8e16b28ec62be9a8','basic+ai',0,'2026-11-21 02:57:21','kept','Hon. Liza Bugais Adran','2026-11-21 02:57:38'),(12,'PB-2026-KW7A9W','Infrastructure','naguba ang court sa alemag yawa - tabangggg mamaaa','Purok 2',NULL,'',1,NULL,7.3857620,125.6569570,NULL,1,'evidence/iuh4GFOVTUTpu2s5VFHIMWxHMb95VMZUKcJT3qce.jpg','resolved','2026-11-21 03:00:32','verified',NULL,'Rizza Mae Etulle Perges (Barangay Secretary)',NULL,NULL,0,NULL,NULL,NULL,'2026-11-21 02:59:54','2026-11-21 03:00:32','flagged','[{\"code\":\"duplicate\",\"label\":\"Same photo as an earlier report\",\"severity\":\"strong\",\"source\":\"basic\",\"related\":[\"PB-2026-H9DXHM\"]},{\"code\":\"ai_generated_visual\",\"label\":\"Looks AI-generated (99% likely, Sightengine)\",\"severity\":\"medium\",\"source\":\"ai\"}]','3fa09c5476fd73a739aa0d1ec95647038d8b5877fdf42754df1e2a0bf9eef4f7','8e16b28ec62be9a8','basic+ai',0,'2026-11-21 03:00:04','kept','Hon. Liza Bugais Adran','2026-11-23 06:11:34'),(13,'PB-2026-ZY3HE4','Water Supply','No Water here in purok 5 - walay tubig diria available gainang alas 6 pa ni sa buntag, alas 10 am na karon','Purok 5','Kent Andre Aguilar','09171234567',0,1,7.3859020,125.6630440,120,1,'evidence/m45Hmv43RrhVKvk3Y9132pHd8SsjxwI10DvGSo98.png','rejected',NULL,'flagged','Nonsense photo',NULL,NULL,'Ilisda ang picture ana, ayaw pag gara gara',0,NULL,NULL,NULL,'2026-11-25 14:40:01','2026-11-28 01:22:02','flagged','[{\"code\":\"screenshot\",\"label\":\"May be a screenshot (phone-screen size, no camera data)\",\"severity\":\"weak\",\"source\":\"basic\"},{\"code\":\"ai_label\",\"label\":\"File is labeled as AI-generated\",\"severity\":\"strong\",\"source\":\"basic\"},{\"code\":\"ai_generated_visual\",\"label\":\"Looks AI-generated (99% likely, Sightengine)\",\"severity\":\"medium\",\"source\":\"ai\"}]','2e333707b2e59b7aa6080789b9d6bd09f79dca28fb4c4da51725c2aed09d599c','8800401737008082','basic+ai',0,'2026-11-28 01:27:02',NULL,NULL,NULL);
/*!40000 ALTER TABLE `concerns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_request_logs`
--

DROP TABLE IF EXISTS `document_request_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `document_request_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `document_request_id` bigint(20) unsigned NOT NULL,
  `status` varchar(20) NOT NULL,
  `admin_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `document_request_logs_document_request_id_foreign` (`document_request_id`),
  KEY `document_request_logs_admin_id_foreign` (`admin_id`),
  CONSTRAINT `document_request_logs_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  CONSTRAINT `document_request_logs_document_request_id_foreign` FOREIGN KEY (`document_request_id`) REFERENCES `document_requests` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=73 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_request_logs`
--

LOCK TABLES `document_request_logs` WRITE;
/*!40000 ALTER TABLE `document_request_logs` DISABLE KEYS */;
INSERT INTO `document_request_logs` VALUES (39,3,'pending',NULL,'2026-11-06 06:05:00'),(40,3,'processing',1,'2026-11-07 01:15:00'),(41,3,'ready',1,'2026-11-08 02:30:00'),(42,3,'completed',1,'2026-11-09 03:45:00'),(46,5,'pending',NULL,'2026-11-13 08:20:00'),(47,5,'processing',1,'2026-11-14 01:15:00'),(48,5,'ready',1,'2026-11-15 02:30:00'),(49,6,'pending',NULL,'2026-11-14 03:00:00'),(50,6,'rejected',1,'2026-11-15 01:15:00'),(53,8,'pending',NULL,'2026-11-17 05:30:00'),(54,8,'processing',1,'2026-11-18 01:15:00'),(57,10,'pending',NULL,'2026-11-19 02:10:00'),(59,12,'pending',NULL,'2026-11-20 00:05:00'),(61,14,'pending',NULL,'2026-11-20 03:52:54'),(62,14,'processing',1,'2026-11-20 04:05:55'),(63,15,'pending',NULL,'2026-11-20 04:18:35'),(64,15,'processing',1,'2026-11-20 04:19:43'),(65,16,'pending',NULL,'2026-11-21 02:44:26'),(66,16,'processing',1,'2026-11-21 02:44:57'),(67,16,'ready',1,'2026-11-21 02:45:23'),(68,16,'completed',1,'2026-11-21 02:45:40'),(69,15,'ready',1,'2026-11-22 16:26:15'),(70,10,'processing',1,'2026-11-22 16:27:21'),(71,10,'ready',1,'2026-11-22 16:27:22'),(72,10,'completed',1,'2026-11-22 16:27:22');
/*!40000 ALTER TABLE `document_request_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_requests`
--

DROP TABLE IF EXISTS `document_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `document_requests` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `ref` varchar(40) NOT NULL,
  `resident_id` bigint(20) unsigned DEFAULT NULL,
  `type` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `summary` varchar(160) NOT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`details`)),
  `files` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`files`)),
  `note` text DEFAULT NULL,
  `assessed` tinyint(1) NOT NULL DEFAULT 0,
  `handled_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `document_requests_ref_unique` (`ref`),
  KEY `document_requests_resident_id_foreign` (`resident_id`),
  KEY `document_requests_handled_by_foreign` (`handled_by`),
  KEY `document_requests_type_index` (`type`),
  KEY `document_requests_status_index` (`status`),
  CONSTRAINT `document_requests_handled_by_foreign` FOREIGN KEY (`handled_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL,
  CONSTRAINT `document_requests_resident_id_foreign` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_requests`
--

LOCK TABLES `document_requests` WRITE;
/*!40000 ALTER TABLE `document_requests` DISABLE KEYS */;
INSERT INTO `document_requests` VALUES (3,'DOC-2026-0003',1,'clearance','completed','School Requirement','{\"Purpose\":\"School Requirement\",\"Copies\":\"1\"}','[]',NULL,1,1,'2026-11-06 06:05:00','2026-11-06 06:05:00'),(5,'DOC-2026-0005',5,'indigency','ready','Scholarship Application','{\"Purpose\":\"Scholarship Application\"}','[]','All set! Just pick it up at the secretary\'s table, 8 AM to 5 PM.',1,1,'2026-11-13 08:20:00','2026-11-13 08:20:00'),(6,'DOC-2026-0006',8,'residency','rejected','Work Requirement','{\"Purpose\":\"Work Requirement\",\"Years of residency\":\"3\"}','[]','The ID photo was too blurry to read. Please file again with a clearer picture of your ID.',1,1,'2026-11-14 03:00:00','2026-11-14 03:00:00'),(8,'DOC-2026-0008',1,'residency','processing','School Enrollment','{\"Purpose\":\"School Enrollment\",\"Years of residency\":\"19\"}','[]',NULL,1,1,'2026-11-17 05:30:00','2026-11-17 05:30:00'),(10,'DOC-2026-0010',3,'vaccination','completed','Routine Child Immunization, Nov 24','{\"For\":\"Dependent\",\"Dependent\":\"Princess Ramos (age 1)\",\"Vaccine\":\"Routine Child Immunization\",\"Preferred date\":\"Nov 24, 2026\"}','[]',NULL,0,1,'2026-11-19 02:10:00','2026-11-22 16:27:22'),(12,'DOC-2026-0012',4,'business','pending','Rodel\'s Vulcanizing Shop','{\"Business name\":\"Rodel\'s Vulcanizing Shop\",\"Business address\":\"Purok 4, along the national highway\",\"Type of business\":\"Vulcanizing and tire repair\"}','[]',NULL,0,NULL,'2026-11-20 00:05:00','2026-11-20 00:05:00'),(14,'DOC-2026-0014',1,'clearance','processing','Employment','{\"Purpose\":\"Employment\",\"Copies\":\"3\"}','[{\"label\":\"Valid ID\",\"name\":\"ai.png\",\"path\":\"document-requests\\/1\\/gfBdk9Jhadk7wryYapjh8m1xiuqBC1suz9KIq4jX.png\",\"check\":{\"status\":\"flagged\",\"flags\":[{\"code\":\"ai_generated_visual\",\"label\":\"Looks AI-generated (99% likely, Sightengine)\",\"severity\":\"medium\",\"source\":\"ai\"}],\"source\":\"basic+ai\",\"checked_at\":\"2026-11-20T12:15:55+08:00\"}}]',NULL,0,1,'2026-11-20 03:52:54','2026-11-20 04:15:55'),(15,'DOC-2026-0015',1,'clearance','ready','Other: Enrollment','{\"Purpose\":\"Other: Enrollment\",\"Copies\":\"1\"}','[{\"label\":\"Valid ID\",\"name\":\"ai.png\",\"path\":\"document-requests\\/1\\/q85zij5yjFNGeaAmLSUMHcDh4iKlMaMeTuuxEVzK.png\",\"check\":{\"status\":\"flagged\",\"flags\":[{\"code\":\"ai_generated_visual\",\"label\":\"Looks AI-generated (99% likely, Sightengine)\",\"severity\":\"medium\",\"source\":\"ai\"}],\"source\":\"basic+ai\",\"checked_at\":\"2026-11-20T12:22:22+08:00\"}}]',NULL,0,1,'2026-11-20 04:18:35','2026-11-22 16:26:15'),(16,'DOC-2026-0016',11,'clearance','completed','Employment','{\"Purpose\":\"Employment\",\"Copies\":\"5\"}','[{\"label\":\"Valid ID\",\"name\":\"imageedit_1_4736128550.jpg\",\"path\":\"document-requests\\/11\\/4FX35PMU60ymiaQuNURDY0vYr3072Syec83HEmIe.jpg\",\"check\":{\"status\":\"flagged\",\"flags\":[{\"code\":\"ai_generated_visual\",\"label\":\"Looks AI-generated (99% likely, Sightengine)\",\"severity\":\"medium\",\"source\":\"ai\"}],\"source\":\"basic+ai\",\"checked_at\":\"2026-11-21T10:47:29+08:00\"}}]','KARL',0,1,'2026-11-21 02:44:26','2026-11-21 02:47:29');
/*!40000 ALTER TABLE `document_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `category` varchar(20) NOT NULL DEFAULT 'community',
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `starts_at` datetime NOT NULL,
  `ends_at` datetime DEFAULT NULL,
  `all_day` tinyint(1) NOT NULL DEFAULT 0,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `allows_preregistration` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `events_created_by_foreign` (`created_by`),
  KEY `events_category_index` (`category`),
  CONSTRAINT `events_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (1,'Barangay Assembly','assembly','Please bring valid ID and Birth Certificate','Covered Court','2026-11-16 00:00:00','2026-11-17 00:00:00',1,1,0,1,'2026-11-15 11:09:47','2026-11-15 11:09:47'),(2,'Feeding Program for Kids','health','Free lugaw and fruits for kids 2 to 6 years old. Bring your child\'s health card so the BHWs can update their weight.','Barangay Health Center','2026-11-10 08:00:00','2026-11-10 11:00:00',0,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(3,'Tanod Monthly Meeting','assembly','Roving schedule for December and the holiday checkpoints.','Barangay Hall','2026-11-13 19:00:00','2026-11-13 21:00:00',0,0,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(4,'Purok 2 Clean-up Drive','community','Bring gloves, a sako and a bolo if you have one. Snacks are on the barangay. Let\'s clear the canals before the rains.','Purok 2 chapel (meet-up point)','2026-11-21 06:00:00','2026-11-21 10:00:00',0,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(5,'Free BP and Blood Sugar Check','health','Walk in, no appointment needed. Please fast for at least 8 hours if you want your blood sugar checked.','Barangay Health Center','2026-11-24 08:00:00','2026-11-24 12:00:00',0,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(6,'SK Basketball League Opening','youth','Parade of teams at 3 PM, first game at 5 PM. Come and cheer for your purok!','Barangay Alejal Gym','2026-11-27 15:00:00','2026-11-27 20:00:00',0,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(7,'Bonifacio Day (Office Closed)','holiday','The barangay hall is closed. For emergencies, call the barangay team hotline.',NULL,'2026-11-30 00:00:00',NULL,1,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(8,'Regular Session of the Sangguniang Barangay','assembly','Agenda includes the 2027 annual budget and the holiday peace and order plan. Residents are welcome to observe.','Barangay Session Hall','2026-12-02 09:00:00','2026-12-02 12:00:00',0,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(9,'Free Flu Shots for Seniors','health','For residents 60 and up. Pre-register on Tugon so we can prepare enough doses. Bring your Senior Citizen ID.','Barangay Health Center','2026-12-05 08:00:00','2026-12-05 12:00:00',0,1,1,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(10,'Feast of the Immaculate Conception (Office Closed)','holiday','The barangay hall is closed for the holiday.',NULL,'2026-12-08 00:00:00',NULL,1,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(11,'Parol-Making Contest','community','One entry per purok, recycled materials only. Cash prizes for the top three. Judging at 5 PM.','Barangay Covered Court','2026-12-12 14:00:00','2026-12-12 18:00:00',0,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(12,'SK Youth Christmas Get-Together','youth','Games, raffle and a simple salo-salo for the youth of Alejal, 15 to 30 years old.','Barangay Alejal Gym','2026-12-19 16:00:00','2026-12-19 21:00:00',0,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(13,'Pasko sa Alejal: Barangay Christmas Party','community','Bring the whole family! Program, raffle and a little dance number from each purok.','Barangay Covered Court','2026-12-20 17:00:00','2026-12-20 22:00:00',0,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(14,'Christmas Eve and Christmas Day (Office Closed)','holiday','Merry Christmas from Barangay Alejal! The hall reopens on December 26.',NULL,'2026-12-24 00:00:00','2026-12-25 00:00:00',1,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59'),(15,'Rizal Day (Office Closed)','holiday','The barangay hall is closed for the holiday.',NULL,'2026-12-30 00:00:00',NULL,1,1,0,1,'2026-11-19 18:42:59','2026-11-19 18:42:59');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2026_11_05_000000_create_pabarang_tables',1),(2,'2026_11_05_100000_change_blotter_incident_to_string',1),(3,'2026_11_05_200000_add_summons_fields_to_blotters',1),(4,'2026_11_05_300000_create_accounts_tables',1),(5,'2026_11_06_000001_create_document_requests_tables',1),(6,'2026_11_06_000002_create_announcements_tables',1),(7,'2026_11_06_000003_create_officials_table',1),(8,'2026_11_07_000001_add_calendar_fields_to_events',1),(9,'2026_11_07_000001_create_resident_password_resets_table',1),(10,'2026_11_08_000001_add_location_accuracy_to_concerns_table',1),(11,'2026_11_08_000001_add_photo_check_to_concerns_table',1),(12,'2026_11_14_000001_add_public_story_fields_to_concerns',1),(13,'2026_11_14_172431_create_cache_and_queue_tables',1),(14,'2026_11_14_172432_add_lookup_indexes_and_drop_legacy_tables',1),(15,'2026_11_18_204732_add_image_path_to_announcements_table',2),(16,'2026_11_19_213053_add_tour_completed_at_to_residents_table',3),(17,'2026_11_20_120015_add_id_check_to_residents_table',4),(18,'2026_11_20_201515_add_birthdate_and_bio_to_officials_table',5),(19,'2026_11_20_202735_add_email_to_officials_table',6),(20,'2026_11_23_001920_add_pangkat_and_close_reason_to_blotters',7);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `officials`
--

DROP TABLE IF EXISTS `officials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `officials` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `group` varchar(10) NOT NULL DEFAULT 'council',
  `name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `committee` varchar(255) DEFAULT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `sort_order` smallint(5) unsigned NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `contact` varchar(30) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `term` varchar(40) DEFAULT NULL,
  `birthdate` date DEFAULT NULL,
  `bio` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `officials_group_index` (`group`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `officials`
--

LOCK TABLES `officials` WRITE;
/*!40000 ALTER TABLE `officials` DISABLE KEYS */;
INSERT INTO `officials` VALUES (1,'council','Liza Bugais Adran','Punong Barangay','Overall Barangay Administration','images/captain.jpg',1,'2026-11-13 12:05:57','2026-11-13 12:05:57',NULL,NULL,'2023 - 2026',NULL,NULL),(2,'council','Catherine Peregrino Inso','Barangay Kagawad',NULL,'images/sb-cath.jpg',3,'2026-11-13 12:05:57','2026-11-20 12:28:32',NULL,NULL,'2023 - 2026',NULL,NULL),(3,'council','Gil Berth Bahulay Maay','Barangay Kagawad',NULL,'images/sb-gil.jpg',4,'2026-11-13 12:05:57','2026-11-20 12:28:32',NULL,NULL,'2023 - 2026',NULL,NULL),(4,'council','Francisco Sususco Intong Jr.','Barangay Kagawad',NULL,'images/sb-intong.jpg',2,'2026-11-13 12:05:57','2026-11-20 12:28:32',NULL,NULL,'2023 - 2026',NULL,NULL),(5,'council','Rizza Mae Etulle Perges','Barangay Secretary','Records & Documentation',NULL,10,'2026-11-13 12:05:57','2026-11-20 12:28:32',NULL,'rizzamaeperges@gmail.com','Appointed',NULL,NULL),(6,'council','Olivia Requillo Caduyac','Barangay Treasurer','Finance & Budget',NULL,11,'2026-11-13 12:05:57','2026-11-20 12:28:32',NULL,NULL,'Appointed',NULL,NULL),(8,'sk','Aira Mae T. Domingo','SK Kagawad','Youth Sports & Recreation',NULL,12,'2026-11-13 12:05:57','2026-11-20 12:28:32','0928 555 0112',NULL,'2023 - 2026',NULL,NULL),(9,'sk','Jhon Paul S. Ferrer','SK Kagawad','Youth Livelihood',NULL,13,'2026-11-13 12:05:57','2026-11-20 12:28:32','0929 555 0113',NULL,'2023 - 2026',NULL,NULL),(10,'tanod','Federico L. Bautista','Chief Barangay Tanod','Peace & Security',NULL,14,'2026-11-13 12:05:57','2026-11-20 12:28:32','0930 555 0114',NULL,'Appointed',NULL,NULL),(11,'tanod','Renato P. Custodio','Barangay Tanod','Peace & Security',NULL,15,'2026-11-13 12:05:57','2026-11-20 12:28:32','0931 555 0115',NULL,'Appointed',NULL,NULL),(12,'tanod','Alfredo M. Bello','Barangay Tanod','Peace & Security',NULL,16,'2026-11-13 12:05:57','2026-11-20 12:28:32','0932 555 0116',NULL,'Appointed',NULL,NULL),(13,'lupon','Ernesto P. Villareal','Lupong Tagapamayapa Member','Katarungang Pambarangay',NULL,17,'2026-11-13 12:05:57','2026-11-20 12:28:32','0933 555 0117',NULL,'Appointed',NULL,NULL),(24,'council','Julito M. Cachero','Barangay Kagawad',NULL,NULL,5,'2026-11-20 12:28:32','2026-11-20 12:28:32',NULL,NULL,'2023 - 2026',NULL,NULL),(25,'council','Dexter C. Dagondon','Barangay Kagawad',NULL,NULL,6,'2026-11-20 12:28:32','2026-11-20 12:28:32',NULL,NULL,'2023 - 2026',NULL,NULL),(26,'council','Arnold D. Cordero','Barangay Kagawad',NULL,NULL,7,'2026-11-20 12:28:32','2026-11-20 12:28:32',NULL,NULL,'2023 - 2026',NULL,NULL),(27,'council','Jane N. Roper','Barangay Kagawad',NULL,NULL,8,'2026-11-20 12:28:32','2026-11-20 12:28:32',NULL,NULL,'2023 - 2026',NULL,NULL),(28,'council','Ernan John T. Inso','SK Chairperson',NULL,NULL,9,'2026-11-20 12:28:32','2026-11-20 12:28:32',NULL,'ernan.inso23@gmail.com','2023 - 2026',NULL,NULL);
/*!40000 ALTER TABLE `officials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resident_password_resets`
--

DROP TABLE IF EXISTS `resident_password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `resident_password_resets` (
  `email` varchar(255) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resident_password_resets`
--

LOCK TABLES `resident_password_resets` WRITE;
/*!40000 ALTER TABLE `resident_password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `resident_password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resident_popups`
--

DROP TABLE IF EXISTS `resident_popups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `resident_popups` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  `category` varchar(20) NOT NULL DEFAULT 'event',
  `title` varchar(80) NOT NULL,
  `body` varchar(280) NOT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `updated_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `resident_popups_updated_by_foreign` (`updated_by`),
  CONSTRAINT `resident_popups_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `admins` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resident_popups`
--

LOCK TABLES `resident_popups` WRITE;
/*!40000 ALTER TABLE `resident_popups` DISABLE KEYS */;
INSERT INTO `resident_popups` VALUES (1,1,'event','Barangay Assembly, Nov 8','All registered residents are invited to the Barangay Assembly at 2:00 PM at the Barangay Hall covered court, where the annual budget and community programs will be presented.','popups/VtFrsWfUAo4B3tF382tM6QdSinUogT7NC4WTVfjU.jpg',1,'2026-11-13 12:05:57','2026-11-14 09:19:08');
/*!40000 ALTER TABLE `resident_popups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `residents`
--

DROP TABLE IF EXISTS `residents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `residents` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(255) NOT NULL,
  `middle_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) NOT NULL,
  `birthdate` date DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `civil_status` varchar(255) DEFAULT NULL,
  `occupation` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `purok` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `contact` varchar(255) DEFAULT NULL,
  `emergency_contact` varchar(255) DEFAULT NULL,
  `id_type` varchar(255) DEFAULT NULL,
  `valid_id_path` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `resident_no` varchar(255) DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `tour_completed_at` timestamp NULL DEFAULT NULL,
  `reject_reason` varchar(300) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_check` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`id_check`)),
  `id_sha256` char(64) DEFAULT NULL,
  `id_dhash` char(16) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `residents_email_unique` (`email`),
  UNIQUE KEY `residents_resident_no_unique` (`resident_no`),
  KEY `residents_status_index` (`status`),
  KEY `residents_id_sha256_index` (`id_sha256`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `residents`
--

LOCK TABLES `residents` WRITE;
/*!40000 ALTER TABLE `residents` DISABLE KEYS */;
INSERT INTO `residents` VALUES (1,'Kent Andre',NULL,'Aguilar','2007-03-15','Male','Single',NULL,'kentandreaguilar@gmail.com','$2y$12$ZjdpcV854PNAq20fwndEqeEUO/xPCLI4Ku9tb9AUFa/BXi3t9DjnK','Purok 1','Purok 1, Barangay Alejal','09171234567',NULL,'Student ID',NULL,'approved','ALJ-2026-0001','2026-11-13 12:06:22','2026-11-19 13:39:14',NULL,NULL,'2026-11-13 12:06:22','2026-11-19 13:39:14',NULL,NULL,NULL),(2,'Juan','Santos','Dela Cruz','1990-06-02','Male','Married','Farmer','juan.delacruz@example.com','$2y$12$uwvqVq1MmEI4pWRsbyYLjOqDQwiFTJuhpZ6IFhL1PTHpykWfOdQD.','Purok 3','Purok 3, Barangay Alejal','09181234567','Rosa Dela Cruz - 09191234567','PhilSys National ID',NULL,'pending',NULL,NULL,NULL,NULL,NULL,'2026-11-13 12:06:22','2026-11-13 12:06:22',NULL,NULL,NULL),(3,'Maricel',NULL,'Ramos','1988-04-12','Female','Single','Sari-sari store owner','maricel@sample.tugon.test','$2y$12$sZdNmwumGqtrlrjODbzutOTKxoQaIUN/TF3L/rIXbNqOtA.hSxJP2','Purok 2','Purok 2, Barangay Alejal','09171110001',NULL,'PhilSys National ID',NULL,'approved','ALJ-2026-0101','2026-10-01 01:00:00',NULL,NULL,NULL,'2026-11-19 18:43:00','2026-11-19 18:43:28',NULL,NULL,NULL),(4,'Rodel',NULL,'Bagaipo','1995-09-03','Male','Single','Construction worker','rodel@sample.tugon.test','$2y$12$r5uYV6XOFc/fPRjhY90TjeJeEMH0hNn5mgEBhsLL8iCy8vBttr/Mu','Purok 4','Purok 4, Barangay Alejal','09171110002',NULL,'PhilSys National ID',NULL,'approved','ALJ-2026-0102','2026-10-01 01:00:00',NULL,NULL,NULL,'2026-11-19 18:43:00','2026-11-19 18:43:28',NULL,NULL,NULL),(5,'Jessa Mae',NULL,'Lumantas','2004-01-27','Female','Single','Student','jessa@sample.tugon.test','$2y$12$GsORwE2X8SstEy5j1uGty.pARYxO9kHYh3FSohnwQ9pK1QbpTpEv2','Purok 5','Purok 5, Barangay Alejal','09171110003',NULL,'PhilSys National ID',NULL,'approved','ALJ-2026-0103','2026-10-01 01:00:00',NULL,NULL,NULL,'2026-11-19 18:43:00','2026-11-19 18:43:28',NULL,NULL,NULL),(6,'Nestor',NULL,'Abellana','1961-11-08','Male','Single','Retired','nestor@sample.tugon.test','$2y$12$zKkOLXpj3bPPhL6t5T2w.OT.n7EGG2j2s0KdjNNPRUIwT4Evrj6XO','Purok 3','Purok 3, Barangay Alejal','09171110004',NULL,'PhilSys National ID',NULL,'approved','ALJ-2026-0104','2026-10-01 01:00:00',NULL,NULL,NULL,'2026-11-19 18:43:01','2026-11-19 18:43:29',NULL,NULL,NULL),(7,'Lorna',NULL,'Cabahug','1979-06-19','Female','Single','Vendor','lorna@sample.tugon.test','$2y$12$Cc4/zigA7z2CX8jImz686.MynQq8e1DgRK89KUWFo87Ez58rzN..i','Purok 6','Purok 6, Barangay Alejal','09171110005',NULL,'PhilSys National ID',NULL,'approved','ALJ-2026-0105','2026-10-01 01:00:00',NULL,NULL,NULL,'2026-11-19 18:43:01','2026-11-19 18:43:29',NULL,NULL,NULL),(8,'Arnel',NULL,'Tumulak','1990-02-14','Male','Single','Tricycle driver','arnel@sample.tugon.test','$2y$12$8qkEF9vf/Kzz3Zu6dDBkGeNvfUbzfdSuWadmwSP0Xyjhw8aewqXwe','Purok 2','Purok 2, Barangay Alejal','09171110006',NULL,'PhilSys National ID',NULL,'approved','ALJ-2026-0106','2026-10-01 01:00:00',NULL,NULL,NULL,'2026-11-19 18:43:01','2026-11-19 18:43:29',NULL,NULL,NULL),(9,'Kent',NULL,'Aguilar','2007-11-04','Male','Widowed',NULL,'keny@gmail.com','$2y$12$ZxGLSVo3ilLAbyZrmqlny.1cTGTLffEKXqnOGiYFG15xYseof/fMO','Purok 1','127918','09922516865','Papa -09922516879','PWD ID','valid-ids/DJZVrJc0XOs9QF7V6MvJbKb2G1TZt3LSWZxjI562.jpg','pending',NULL,NULL,NULL,NULL,NULL,'2026-11-20 08:47:03','2026-11-20 08:47:06','{\"status\":\"clear\",\"flags\":[],\"source\":\"basic+ai\",\"checked_at\":\"2026-11-20T16:47:06+08:00\"}','e9c89d03bdb2c7271f601460c8cce5256e63be7817ccfb097237d9131723b559','6fd8c8d8c8e8a0ce'),(10,'Jared',NULL,'Aguilar','2007-11-16','Female','Separated','Factory Worker','kent@gmail.com','$2y$12$RWf87LfRVkVXLP6bcIImbeOf2kZDIvoBptAnNMZ3.O2A8l2luhsaW','Purok 2','Sapphire','09939739820','Kent - 09922516865','Postal ID','valid-ids/VR5KPGtA9p1wFDtr9ZQvf1pJgbJkrfcGXay6zNMp.jpg','pending',NULL,NULL,NULL,NULL,NULL,'2026-11-21 01:54:47','2026-11-21 02:47:24','{\"status\":\"clear\",\"flags\":[],\"source\":\"basic+ai\",\"checked_at\":\"2026-11-21T10:47:24+08:00\"}','5ea4c2695f6c2717e6d53fabda9fd26ea76fb1c6eec1bebe7a730db36b87b1ca','eaf9f077363a1f38'),(11,'Karl Angelo',NULL,'Gabaes','2007-05-23','Male','Single',NULL,'k@gmail.com','$2y$12$ObXhbT6xPw3O7Nfiut3p2OH2W1NJQvzqjG3nspHMZOLRdH.jW3Kyi','Purok 1','didto dapit alemag','09090909090',NULL,'PhilSys National ID','valid-ids/0n8EaYJZqMguQ7r3VkVukBO2tfkFHS17Oknj3VIV.jpg','approved','ALJ-2026-0107','2026-11-21 02:40:55','2026-11-21 02:41:09',NULL,NULL,'2026-11-21 02:40:13','2026-11-21 02:47:27','{\"status\":\"flagged\",\"flags\":[{\"code\":\"ai_generated_visual\",\"label\":\"Looks AI-generated (99% likely, Sightengine)\",\"severity\":\"medium\",\"source\":\"ai\"}],\"source\":\"basic+ai\",\"checked_at\":\"2026-11-21T10:47:27+08:00\"}','1f07ecec58ec094de3f86aa7cedb321205c38d6def91de566ba4a066e5920f03','8e16b28ec62be9a8'),(12,'Ashley',NULL,'Piamonte','2007-03-24','Female','Single',NULL,'piamonteashley214@gmail.com','$2y$12$IgORrLS4rQPFAx4eDnN1q.2noUi/3nmSf8IjBCzsraBrAPE7xONNO','Purok 1','secret','09765213238','Taylor - 09305969033','PhilSys National ID','valid-ids/e5aR3Bd6xi7s91YT3ibf7mwKEdlYB9RLiPjo6vqg.jpg','approved','ALJ-2026-0108','2026-11-25 08:02:14',NULL,NULL,NULL,'2026-11-25 08:01:50','2026-11-28 01:26:52','{\"status\":\"flagged\",\"flags\":[{\"code\":\"too_small\",\"label\":\"Very small image (150\\u00d7150 px)\",\"severity\":\"medium\",\"source\":\"basic\"}],\"source\":\"basic+ai\",\"checked_at\":\"2026-11-28T09:26:52+08:00\"}','8fab00847b6df6f2bc4506dbad2751d1f14bfec4b551bcdd052cc182f94c3171','cedeecdedc9c9c9c');
/*!40000 ALTER TABLE `residents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-28 10:22:36
