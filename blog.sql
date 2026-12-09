/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.1.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: blog
-- ------------------------------------------------------
-- Server version	13.1.2-MariaDB

SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT;
SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS;
SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION;
SET NAMES utf8mb4;
SET @OLD_TIME_ZONE=@@TIME_ZONE;
SET TIME_ZONE='+00:00';
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO';
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Current Database: `blog`
--

CREATE DATABASE IF NOT EXISTS `blog` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci;

USE `blog`;

--
-- Table structure for table `blogger`
--

DROP TABLE IF EXISTS `blogger`;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
CREATE TABLE `blogger` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `bio` text DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `email` varchar(255) NOT NULL,
  `age` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `chk_blogger_age` CHECK (`age` >= 18 and `age` < 120)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
SET character_set_client = @saved_cs_client;

--
-- Dumping data for table `blogger`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `blogger` WRITE;
ALTER TABLE `blogger` DISABLE KEYS;
INSERT INTO `blogger` VALUES
(1,'johnsmith','bad_password','Technology blogger','John Smith','2024-01-15 00:00:00','john@example.com',25),
(2,'sarahj','hello123','Travel blogger','Sarah Johnson','2023-06-20 00:00:00','sarah@example.com',28),
(3,'michaelb','bad_password','Fitness blogger','Michael Brown','2022-03-10 00:00:00','michael@example.com',32),
(4,'emilyw','emily123','Food blogger','Emily Wilson','2021-09-05 00:00:00','emily@example.com',24),
(5,'davidt','bad_password','Sports blogger','David Taylor','2025-02-12 00:00:00','david@example.com',35),
(6,'oliviam','olive456','Fashion blogger','Olivia Martin','2019-11-01 00:00:00','olivia@example.com',29),
(7,'jamesa','bad_password','Business blogger','James Anderson','2024-07-18 00:00:00','james@example.com',40),
(8,'sophial','sophia789','Lifestyle blogger','Sophia Lewis','2020-08-22 00:00:00','sophia@example.com',22),
(9,'danielh','bad_password','Science blogger','Daniel Harris','2023-12-01 00:00:00','daniel@example.com',31),
(10,'avaclark','ava123','Education blogger','Ava Clark','2026-01-10 00:00:00','ava@example.com',26);
ALTER TABLE `blogger` ENABLE KEYS;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Dumping events for database 'blog'
--

--
-- Dumping routines for database 'blog'
--
SET TIME_ZONE=@OLD_TIME_ZONE;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT;
SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS;
SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-08 18:32:43
