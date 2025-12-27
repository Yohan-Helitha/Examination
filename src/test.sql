-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: test
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `annou`
--

DROP TABLE IF EXISTS `annou`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `annou` (
  `id` int NOT NULL AUTO_INCREMENT,
  `annou_title` varchar(225) DEFAULT NULL,
  `date` varchar(45) DEFAULT NULL,
  `target_audience` varchar(45) DEFAULT NULL,
  `details` varchar(225) DEFAULT NULL,
  `tid` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `annou`
--

LOCK TABLES `annou` WRITE;
/*!40000 ALTER TABLE `annou` DISABLE KEYS */;
INSERT INTO `annou` VALUES (4,'OOP viva session','2025-05-08','students','Exam id is 1 and it will be held on 20th May sharp at 5.30 pm. Module code is IT2010.','1'),(5,'SE quiz 4','2025-05-09','students','Exam ID is 4 and the starting time is 4.30 pm. Quiz password is 321','1'),(6,'DMS quiz 4','2025-05-11','students','Exam id is 3 and it will be held on 20th May sharp at 3.30 pm. Module code is IT2090.','1'),(9,'ICS qiz 3','2025-05-15','students','Quizz will be held','1');
/*!40000 ALTER TABLE `annou` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam`
--

DROP TABLE IF EXISTS `exam`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam` (
  `id` int NOT NULL AUTO_INCREMENT,
  `module_code` varchar(45) DEFAULT NULL,
  `module` varchar(45) DEFAULT NULL,
  `start_time` varchar(45) DEFAULT NULL,
  `end_time` varchar(45) DEFAULT NULL,
  `pwd` varchar(45) DEFAULT NULL,
  `ins` text,
  `status` varchar(20) DEFAULT 'PENDING',
  `tid` int DEFAULT NULL,
  `navigation` varchar(15) DEFAULT NULL,
  `qbank` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam`
--

LOCK TABLES `exam` WRITE;
/*!40000 ALTER TABLE `exam` DISABLE KEYS */;
INSERT INTO `exam` VALUES (15,'IT2030','CN','21:39','1 Hour','dgT##GBP','You will get 3 mins for the exam\r\n ','Ended',1,NULL,'QB007'),(16,'IT2030','CN','22:15','1 Hour','*Liidr6M','3 mins exam ','Ended',1,'notAllowed','QB003'),(17,'IT2030','CN','23:15','1 Hour','5JPu6MiZ','This is hard','Ended',1,'notAllowed','QB008'),(18,'IT2060','OOP','20:42','1 Hour','sEWyWz#2','I want to test interface','Ended',1,'allowed','QB008'),(19,'IT2030','CN','15:02','1 Hour','','Test','Ended',1,'notAllowed','QB008'),(20,'IT2040','OSSA2','15:52','1 Hour','Y3Eyhw9F','This is during viva session\r\n','Ended',1,'Allowed','QB0011'),(21,'IT2060','OOP','15:15','1 Hour','jP7qnj5X','Quiz will be 30 min','Start',1,'allowed','QB008');
/*!40000 ALTER TABLE `exam` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam_results`
--

DROP TABLE IF EXISTS `exam_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_results` (
  `id` int NOT NULL AUTO_INCREMENT,
  `student_id` varchar(45) DEFAULT NULL,
  `exam_id` varchar(45) DEFAULT NULL,
  `module` varchar(45) DEFAULT NULL,
  `start_time` varchar(45) DEFAULT NULL,
  `total_questions` int DEFAULT NULL,
  `correct_answers` int DEFAULT NULL,
  `submitted_at` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_results`
--

LOCK TABLES `exam_results` WRITE;
/*!40000 ALTER TABLE `exam_results` DISABLE KEYS */;
INSERT INTO `exam_results` VALUES (8,'3','21','OOP','15:15',3,2,'2025-05-20 13:17:01');
/*!40000 ALTER TABLE `exam_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `q_ans`
--

DROP TABLE IF EXISTS `q_ans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `q_ans` (
  `ans_id` int NOT NULL AUTO_INCREMENT,
  `q_num` int NOT NULL,
  `q_banknum` varchar(10) NOT NULL,
  `ans` varchar(250) NOT NULL,
  `type` varchar(2) NOT NULL,
  PRIMARY KEY (`ans_id`),
  KEY `q_banknum_idx` (`q_banknum`),
  KEY `q_num_idx` (`q_num`),
  KEY `q_num_idx1` (`q_num`),
  KEY `q_banknum_idx2` (`q_banknum`),
  CONSTRAINT `q_banknum_q_ans` FOREIGN KEY (`q_banknum`) REFERENCES `user_qbank_module` (`q_banknum`) ON DELETE CASCADE,
  CONSTRAINT `q_num` FOREIGN KEY (`q_num`) REFERENCES `questions` (`q_num`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=173 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `q_ans`
--

LOCK TABLES `q_ans` WRITE;
/*!40000 ALTER TABLE `q_ans` DISABLE KEYS */;
INSERT INTO `q_ans` VALUES (153,45,'QB00011','nvvnm','w'),(154,45,'QB00011','xsdwr','c'),(155,45,'QB00011','13424','w'),(156,45,'QB00011','cfyu','w'),(161,47,'QB008','Compile','c'),(162,47,'QB008','Abstraction','w'),(163,47,'QB008','Encapsulation','w'),(164,47,'QB008','Interface','w'),(165,48,'QB008','Abstract','w'),(166,48,'QB008','Encapsulation','w'),(167,48,'QB008','Polymorphism','w'),(168,48,'QB008','Interface','c'),(169,49,'QB008','length','w'),(170,49,'QB008','Object','c'),(171,49,'QB008','Variable','w'),(172,49,'QB008','constant','w');
/*!40000 ALTER TABLE `q_ans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `questions` (
  `q_num` int NOT NULL AUTO_INCREMENT,
  `q_banknum` varchar(10) NOT NULL,
  `question` varchar(1000) NOT NULL,
  PRIMARY KEY (`q_num`),
  KEY `q_banknum_idx` (`q_banknum`),
  CONSTRAINT `q_banknum` FOREIGN KEY (`q_banknum`) REFERENCES `user_qbank_module` (`q_banknum`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions`
--

LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` VALUES (45,'QB00011','OOP MCQ'),(47,'QB008','What is not a OOP Concept?'),(48,'QB008','What OOP Concepts use \"Implements\" keyword'),(49,'QB008','What is instance of class?');
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request`
--

DROP TABLE IF EXISTS `request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `quizname` varchar(100) DEFAULT NULL,
  `module` varchar(100) DEFAULT NULL,
  `date` varchar(15) DEFAULT NULL,
  `reason` varchar(100) DEFAULT NULL,
  `stId` int DEFAULT NULL,
  `temail` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request`
--

LOCK TABLES `request` WRITE;
/*!40000 ALTER TABLE `request` DISABLE KEYS */;
INSERT INTO `request` VALUES (5,'asitha madumal','asitha@gmai.com','CN quiz 4','IT 2030','2025-05-14','I want to recheck my marks again',3,'it23588332@my.sliit.lk'),(9,'kivindu lakshan','kivindu@gmai.com','OSSA quiz2','IT2040','2025-04-29','check my paper again.',3,'it23588332@my.sliit.lk'),(10,'Pavith lakshan','pavith@gmail.com','OSSA quiz3','IT2030','2025-04-29','please check my 4th answers.',3,'it23588332@my.sliit.lk'),(13,'arani inothma','inothma@gmail.com','SE quiz2','IT2060','2025-04-28','please check my paper again',3,'it23588332@my.sliit.lk');
/*!40000 ALTER TABLE `request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fname` varchar(45) DEFAULT NULL,
  `lname` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `phone` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `deg` varchar(45) DEFAULT NULL,
  `bday` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (2,'Yohan','Helitha','ymyhelitha23@gmail.com','0766160745','Yohan$hx15','IT','23/12/2003'),(3,'Arani','Inothma','arani@gmail.com','0714782539','Yohan$hx15','SE','11/08/2002'),(4,'Asitha','Madhumal','asitha@gmail.com','0714782539','asitha@123','SE','12/23/2003');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher`
--

DROP TABLE IF EXISTS `teacher`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher` (
  `tid` int NOT NULL AUTO_INCREMENT,
  `t_fname` varchar(45) DEFAULT NULL,
  `t_lname` varchar(45) DEFAULT NULL,
  `tmail` varchar(45) DEFAULT NULL,
  `tphone` varchar(45) DEFAULT NULL,
  `uni` varchar(45) DEFAULT NULL,
  `tdeg` varchar(45) DEFAULT NULL,
  `posi` varchar(45) DEFAULT NULL,
  `exp` varchar(45) DEFAULT NULL,
  `pwd` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`tid`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher`
--

LOCK TABLES `teacher` WRITE;
/*!40000 ALTER TABLE `teacher` DISABLE KEYS */;
INSERT INTO `teacher` VALUES (1,'Yohan','Helitha','it23588332@my.sliit.lk','0714782539','SLIIT','SE','Lecturer','1','Yohan$hx15'),(2,'John','Doe','john@gmail.com','0766160745','SLIIT','Physology','Lecturer','1','Yohan$hx15');
/*!40000 ALTER TABLE `teacher` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_qbank_module`
--

DROP TABLE IF EXISTS `user_qbank_module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_qbank_module` (
  `q_banknum` varchar(10) NOT NULL,
  `username` varchar(100) NOT NULL,
  `module` varchar(100) NOT NULL,
  PRIMARY KEY (`q_banknum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_qbank_module`
--

LOCK TABLES `user_qbank_module` WRITE;
/*!40000 ALTER TABLE `user_qbank_module` DISABLE KEYS */;
INSERT INTO `user_qbank_module` VALUES ('QB00011','1','dhgfhj'),('QB001','asd','IWT'),('QB0011','1','OOC'),('QB002','asd','DMS'),('QB004','asd','CN'),('QB008','1','OOP');
/*!40000 ALTER TABLE `user_qbank_module` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-21 18:31:24
