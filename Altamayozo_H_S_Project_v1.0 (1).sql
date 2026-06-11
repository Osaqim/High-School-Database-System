CREATE DATABASE  IF NOT EXISTS `altamayozo_high_school` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `altamayozo_high_school`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: altamayozo_high_school
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Table structure for table `school_subjects`
--

DROP TABLE IF EXISTS `school_subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `school_subjects` (
  `Subject_ID` int NOT NULL AUTO_INCREMENT,
  `Subject_Name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`Subject_ID`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `school_subjects`
--

LOCK TABLES `school_subjects` WRITE;
/*!40000 ALTER TABLE `school_subjects` DISABLE KEYS */;
INSERT INTO `school_subjects` VALUES (1,'الرياضيات'),(2,'الفيزياء'),(3,'الكيمياء'),(4,'اللغة العربية'),(5,'اللغة الإنجليزية'),(6,'الحاسب الآلي');
/*!40000 ALTER TABLE `school_subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `Student_ID` int NOT NULL AUTO_INCREMENT,
  `Student_Name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Birth_Date` date DEFAULT NULL,
  `Gender` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Enrollment_Date` date DEFAULT NULL,
  `Email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Academic_Level` int DEFAULT NULL,
  `GPA` decimal(5,2) DEFAULT NULL,
  `Track` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`Student_ID`),
  UNIQUE KEY `Email` (`Email`),
  CONSTRAINT `students_chk_1` CHECK ((`Gender` in (_utf8mb4'F',_utf8mb4'M'))),
  CONSTRAINT `students_chk_2` CHECK ((`Academic_Level` between 1 and 6)),
  CONSTRAINT `students_chk_3` CHECK ((`GPA` between 0.00 and 100.00)),
  CONSTRAINT `students_chk_4` CHECK ((`Track` in (_utf8mb4'علمي',_utf8mb4'إنساني')))
) ENGINE=MyISAM AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'أشرف هوساوي','2009-01-15','M','2024-09-01','ashraf.new_email@student.edu',1,97.00,'علمي'),(2,'ياسر جلال','2008-03-22','M','2023-09-01','yasser@student.edu',3,84.00,'علمي'),(3,'بندر الثقفي','2007-05-11','M','2022-09-01','bandar@student.edu',5,79.00,'إنساني'),(4,'فيصل الحربي','2009-08-19','M','2024-09-01','faisal@student.edu',1,90.00,'علمي'),(5,'سلطان العتيبي','2008-11-02','M','2023-09-01','sultan@student.edu',3,83.00,'إنساني'),(6,'رائد المطيري','2007-02-28','M','2022-09-01','raed@student.edu',5,98.00,'علمي'),(7,'مشاري الغامدي','2009-04-14','M','2024-09-01','meshari@student.edu',2,76.00,'إنساني'),(8,'تركي القحطاني','2008-07-07','M','2023-09-01','turki@student.edu',4,93.00,'علمي'),(9,'عادل الشمراني','2007-10-25','M','2022-09-01','adel@school.edu',6,86.00,'علمي'),(10,'نواف الزهراني','2009-12-12','M','2024-09-01','nawaf@student.edu',1,70.00,'إنساني'),(11,'ريم عبدالله','2009-02-20','F','2024-09-01','reem@student.edu',1,99.00,'علمي'),(12,'أمل خالد','2008-04-10','F','2023-09-01','amal@student.edu',3,88.00,'إنساني'),(13,'شهد محمد','2007-06-05','F','2022-09-01','shahad@student.edu',5,82.00,'علمي'),(14,'نورة علي','2009-09-15','F','2024-09-01','noura.a@student.edu',2,75.00,'إنساني'),(15,'سارة فهد','2008-10-30','F','2023-09-01','sara.f@student.edu',4,96.00,'علمي'),(16,'منى أحمد','2007-01-25','F','2022-09-01','mona@student.edu',6,92.00,'علمي'),(17,'هيفاء سعد','2009-05-18','F','2024-09-01','haifa@student.edu',1,78.00,'إنساني'),(18,'نجلاء سلطان','2008-08-14','F','2023-09-01','najla@student.edu',3,85.00,'علمي'),(19,'أروى حمد','2007-11-22','F','2022-09-01','arwa@student.edu',5,94.00,'علمي'),(20,'غادة صالح','2009-03-09','F','2024-09-01','ghada@student.edu',2,73.00,'إنساني'),(21,'خالد فهد','2009-06-11','M','2024-09-01','khaled.f@student.edu',1,80.00,'علمي'),(22,'سعود بدر','2008-02-17','M','2023-09-01','saud@student.edu',3,77.00,'إنساني'),(23,'عبدالمحسن علي','2007-07-29','M','2022-09-01','abdulmohsen@student.edu',5,89.00,'علمي'),(24,'فهد سلمان','2009-10-04','M','2024-09-01','fahad@student.edu',1,82.40,'علمي'),(25,'زياد منصور','2008-05-23','M','2023-09-01','ziad@student.edu',4,95.60,'علمي'),(26,'جواهر نايف','2007-09-11','F','2022-09-01','jawahir@student.edu',6,97.60,'علمي'),(27,'عبير طارق','2009-07-03','F','2024-09-01','abeer@student.edu',2,78.40,'إنساني'),(28,'شروق ماجد','2008-12-25','F','2023-09-01','shorouq@student.edu',3,87.00,'علمي'),(29,'مها ثامر','2007-03-19','F','2022-09-01','maha@student.edu',5,84.40,'إنساني'),(30,'أسامة سمير','2009-11-08','M','2024-09-01','osama@student.edu',1,93.40,'علمي');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teachers`
--

DROP TABLE IF EXISTS `teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teachers` (
  `Teacher_ID` int NOT NULL AUTO_INCREMENT,
  `Teacher_Name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Birth_Date` date DEFAULT NULL,
  `Gender` char(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Office_Number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`Teacher_ID`),
  UNIQUE KEY `Email` (`Email`),
  CONSTRAINT `teachers_chk_1` CHECK ((`Gender` in (_utf8mb4'F',_utf8mb4'M')))
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teachers`
--

LOCK TABLES `teachers` WRITE;
/*!40000 ALTER TABLE `teachers` DISABLE KEYS */;
INSERT INTO `teachers` VALUES (1,'أحمد الفيفي','1980-05-12','M','ahmed@school.edu','A-110'),(2,'خالد الدوسري','1983-08-22','M','khaled@school.edu','A-102'),(3,'سارة القحطاني','1988-01-15','F','sara@school.edu','B-201'),(4,'محمد الشمراني','1975-11-30','M','mohammed@school.edu','A-103'),(5,'فاطمة العتيبي','1990-04-05','F','fatimah@school.edu','B-202'),(6,'عبدالله الزهراني','1982-09-18','M','abdullah@school.edu','A-104'),(7,'هند المطيري','1986-07-24','F','hind@school.edu','B-203'),(8,'علي الحربي','1979-03-14','M','ali@school.edu','A-105'),(9,'نورة السديري','1992-12-01','F','noura@school.edu','B-204'),(10,'يوسف الغامدي','1985-06-10','M','yousef@school.edu','A-106');
/*!40000 ALTER TABLE `teachers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'altamayozo_high_school'
--

--
-- Dumping routines for database 'altamayozo_high_school'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-10 11:23:37
