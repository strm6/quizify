CREATE DATABASE  IF NOT EXISTS `quizify` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `quizify`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: quizify
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `answers`
--

DROP TABLE IF EXISTS `answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `answers` (
  `answer_id` int(11) NOT NULL AUTO_INCREMENT,
  `question_id` int(11) NOT NULL,
  `answer_text` text NOT NULL,
  `is_correct` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`answer_id`),
  KEY `fk_question` (`question_id`),
  CONSTRAINT `fk_question` FOREIGN KEY (`question_id`) REFERENCES `questions` (`question_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=110 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `answers`
--

LOCK TABLES `answers` WRITE;
/*!40000 ALTER TABLE `answers` DISABLE KEYS */;
INSERT INTO `answers` VALUES (1,1,'PHP',1),(2,1,'HTML',0),(3,1,'CSS',0),(4,1,'JavaScript',0),(5,2,'session_start()',1),(6,2,'start_session()',0),(7,2,'sessionBegin()',0),(8,2,'open_session()',0),(9,3,'True',1),(10,3,'False',0),(11,4,'mysql:',1),(12,5,'42',1),(13,5,'32',0),(14,5,'52',0),(15,5,'37',0),(16,6,'55',1),(17,6,'65',0),(18,6,'45',0),(19,6,'35',0),(20,7,'56',1),(21,8,'12',1),(22,9,'25%',1),(23,9,'50%',0),(24,9,'75%',0),(25,9,'100%',0),(26,10,'8',1),(27,11,'True',1),(28,11,'False',0),(29,12,'8',1),(30,13,'10',0),(31,13,'20',1),(32,13,'30',0),(33,13,'40',0),(34,14,'5',1),(35,15,'True',1),(36,15,'False',0),(37,16,'81',1),(38,16,'72',0),(39,16,'91',0),(40,16,'99',0),(41,17,'27',1),(42,17,'9',0),(43,17,'18',0),(44,17,'36',0),(45,18,'180',1),(46,19,'50',0),(47,19,'75',0),(48,19,'100',1),(49,19,'150',0),(50,20,'49',1),(51,20,'42',0),(52,20,'56',0),(53,20,'63',0),(54,21,'9',1),(55,22,'180°',1),(56,22,'90°',0),(57,22,'360°',0),(58,22,'270°',0),(59,23,'63',1),(60,24,'3/4',1),(61,24,'1/2',0),(62,24,'1/4',0),(63,24,'2/3',0),(64,25,'120',1),(65,25,'24',0),(66,25,'60',0),(67,25,'720',0),(68,26,'True',0),(69,26,'False',1),(70,27,'13',1),(71,28,'250',1),(72,29,'50',1),(73,29,'15',0),(74,29,'30',0),(75,29,'100',0),(76,30,'7',1),(77,31,'True',0),(78,31,'False',1),(79,32,'12',1),(80,32,'18',0),(81,32,'24',0),(82,32,'8',0),(83,33,'12',1),(84,33,'6',0),(85,33,'18',0),(86,33,'8',0),(87,34,'6',1),(88,35,'12',1),(89,35,'14',0),(90,35,'16',0),(91,35,'10',0),(92,36,'15',1),(93,37,'True',1),(94,37,'False',0),(95,38,'30',1),(96,38,'25',0),(97,38,'20',0),(98,38,'35',0),(99,39,'27',1),(100,40,'8',1),(101,41,'90°',1),(102,41,'45°',0),(103,41,'180°',0),(104,41,'360°',0),(105,42,'28',1),(106,42,'30',0),(107,42,'26',0),(108,42,'32',0),(109,43,'2:3',1);
/*!40000 ALTER TABLE `answers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `questions` (
  `question_id` int(11) NOT NULL AUTO_INCREMENT,
  `quiz_id` int(11) NOT NULL,
  `question_text` text NOT NULL,
  `question_type` enum('multiple_choice','true_false','fill_blank') NOT NULL DEFAULT 'multiple_choice',
  PRIMARY KEY (`question_id`),
  KEY `fk_quiz` (`quiz_id`),
  CONSTRAINT `fk_quiz` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`quiz_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions`
--

LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` VALUES (1,1,'Which language runs server-side in a typical LAMP stack?','multiple_choice'),(2,1,'Which function is used to start a session in PHP?','multiple_choice'),(3,1,'PSR stands for “PHP Standard Recommendation.”','true_false'),(4,1,'The DSN (Data Source Name) string for a MySQL PDO connection typically starts with _____.','fill_blank'),(5,2,'What is the sum of 15 and 27?','multiple_choice'),(6,2,'What is the difference between 100 and 45?','multiple_choice'),(7,2,'Multiply 7 by 8.','fill_blank'),(8,2,'Divide 144 by 12.','fill_blank'),(9,2,'What percentage is 25 out of 100?','multiple_choice'),(10,2,'If you have 3 apples and you buy 5 more, how many apples do you have?','fill_blank'),(11,2,'Is 29 a prime number?','true_false'),(12,2,'Find the next number in the sequence: 2, 4, 6, ?','fill_blank'),(13,2,'What is 10% of 200?','multiple_choice'),(14,2,'Solve for x: 2x + 5 = 15','fill_blank'),(15,2,'True or False: Zero is an even number.','true_false'),(16,2,'What is the square of 9?','multiple_choice'),(17,2,'What is the cube of 3?','multiple_choice'),(18,2,'If a car travels 60 km in 1 hour, how far does it travel in 3 hours?','fill_blank'),(19,2,'Simplify: 50% of 200.','multiple_choice'),(20,2,'What is the value of 7^2?','multiple_choice'),(21,2,'Find the median of the set: 3, 8, 9, 15, 22.','fill_blank'),(22,2,'What is the sum of the angles in a triangle?','multiple_choice'),(23,2,'What is the product of 9 and 7?','fill_blank'),(24,2,'Convert 0.75 to a fraction.','multiple_choice'),(25,2,'What is 5! (5 factorial)?','multiple_choice'),(26,2,'Is 0 a natural number?','true_false'),(27,2,'What is the next prime number after 11?','fill_blank'),(28,2,'If 20% of a number is 50, what is the number?','fill_blank'),(29,2,'What is the area of a rectangle with length 10 and width 5?','multiple_choice'),(30,2,'Solve for x: 5x = 35.','fill_blank'),(31,2,'True or False: The number 1 is considered a prime number.','true_false'),(32,2,'Find the least common multiple of 4 and 6.','multiple_choice'),(33,2,'What is the greatest common divisor of 24 and 36?','multiple_choice'),(34,2,'If a number is divisible by 2 and 3, it must be divisible by ____.','fill_blank'),(35,2,'What is the square root of 144?','multiple_choice'),(36,2,'Calculate the average of: 5, 10, 15, 20, 25.','fill_blank'),(37,2,'True or False: 100 is a perfect square.','true_false'),(38,2,'What is 15% of 200?','multiple_choice'),(39,2,'Solve: 3^3','fill_blank'),(40,2,'Find the next number in the series: 1, 1, 2, 3, 5, ?','fill_blank'),(41,2,'How many degrees are in a right angle?','multiple_choice'),(42,2,'What is the sum of the first five prime numbers?','multiple_choice'),(43,2,'If a bag contains 12 red and 18 blue marbles, what is the ratio of red to blue marbles?','fill_blank');
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quizzes`
--

DROP TABLE IF EXISTS `quizzes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quizzes` (
  `quiz_id` int(11) NOT NULL AUTO_INCREMENT,
  `created_by` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`quiz_id`),
  KEY `fk_quizzes_users` (`created_by`),
  CONSTRAINT `fk_quizzes_users` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quizzes`
--

LOCK TABLES `quizzes` WRITE;
/*!40000 ALTER TABLE `quizzes` DISABLE KEYS */;
INSERT INTO `quizzes` VALUES (1,1,'Sample Quiz','This quiz is for the demonstraion purpose only!!!','2025-03-05 13:30:02'),(2,1,'General Aptitute Quiz','There are 50 Questions, happy learning!!!\r\n','2025-03-05 17:18:22');
/*!40000 ALTER TABLE `quizzes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_answers`
--

DROP TABLE IF EXISTS `user_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_answers` (
  `user_answer_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `quiz_id` int(11) NOT NULL,
  `question_id` int(11) NOT NULL,
  `answer_id` int(11) DEFAULT NULL,
  `fill_blank_response` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`user_answer_id`),
  KEY `fk_ua_user` (`user_id`),
  KEY `fk_ua_quiz` (`quiz_id`),
  KEY `fk_ua_question` (`question_id`),
  CONSTRAINT `fk_ua_question` FOREIGN KEY (`question_id`) REFERENCES `questions` (`question_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ua_quiz` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`quiz_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ua_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_answers`
--

LOCK TABLES `user_answers` WRITE;
/*!40000 ALTER TABLE `user_answers` DISABLE KEYS */;
INSERT INTO `user_answers` VALUES (29,2,1,3,9,NULL,'2025-03-05 15:41:43'),(30,2,1,4,NULL,'mysql:','2025-03-05 15:41:46'),(31,2,1,1,1,NULL,'2025-03-05 15:41:50'),(32,2,1,2,5,NULL,'2025-03-05 15:41:54');
/*!40000 ALTER TABLE `user_answers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','0192023a7bbd73250516f069df18b500','admin@example.com','admin'),(2,'testuser','6ad14ba9986e3615423dfca256d04e3f','user@example.com','user');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'quizify'
--

--
-- Dumping routines for database 'quizify'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-02 14:24:09
