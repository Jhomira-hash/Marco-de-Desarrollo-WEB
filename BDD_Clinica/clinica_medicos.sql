-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: clinica
-- ------------------------------------------------------
-- Server version	8.0.39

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
-- Table structure for table `medicos`
--

DROP TABLE IF EXISTS `medicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medicos` (
  `id_medico` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `id_especialidad` int NOT NULL,
  `dni` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_medico`),
  UNIQUE KEY `dni` (`dni`),
  KEY `id_especialidad` (`id_especialidad`),
  CONSTRAINT `medicos_ibfk_1` FOREIGN KEY (`id_especialidad`) REFERENCES `especialidades` (`id_especialidad`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicos`
--

LOCK TABLES `medicos` WRITE;
/*!40000 ALTER TABLE `medicos` DISABLE KEYS */;
INSERT INTO `medicos` VALUES (1,'Luis','García',1,'10000001','luis.garcia@clinic.com','987111001'),(2,'María','Castro',1,'10000002','maria.castro@clinic.com','987111002'),(3,'Pedro','Rojas',1,'10000003','pedro.rojas@clinic.com','987111003'),(4,'Lucía','Vargas',1,'10000004','lucia.vargas@clinic.com','987111004'),(5,'Andrés','Torres',1,'10000005','andres.torres@clinic.com','987111005'),(6,'Carolina','Mendoza',2,'20000001','carolina.mendoza@clinic.com','987222001'),(7,'Héctor','Salas',2,'20000002','hector.salas@clinic.com','987222002'),(8,'Sofía','Morales',2,'20000003','sofia.morales@clinic.com','987222003'),(9,'Julio','Pérez',2,'20000004','julio.perez@clinic.com','987222004'),(10,'Elena','Campos',2,'20000005','elena.campos@clinic.com','987222005'),(11,'Rosa','Fernández',3,'30000001','rosa.fernandez@clinic.com','987333001'),(12,'Daniel','Silva',3,'30000002','daniel.silva@clinic.com','987333002'),(13,'Natalia','Romero',3,'30000003','natalia.romero@clinic.com','987333003'),(14,'Ricardo','Alonso',3,'30000004','ricardo.alonso@clinic.com','987333004'),(15,'Gabriela','Cruz',3,'30000005','gabriela.cruz@clinic.com','987333005'),(16,'Laura','Ramírez',4,'40000001','laura.ramirez@clinic.com','987444001'),(17,'Paola','Suárez',4,'40000002','paola.suarez@clinic.com','987444002'),(18,'Claudia','Ortega',4,'40000003','claudia.ortega@clinic.com','987444003'),(19,'Marcos','Valdez',4,'40000004','marcos.valdez@clinic.com','987444004'),(20,'Fátima','León',4,'40000005','fatima.leon@clinic.com','987444005'),(21,'Esteban','Luna',5,'50000001','esteban.luna@clinic.com','987555001'),(22,'Andrea','Navarro',5,'50000002','andrea.navarro@clinic.com','987555002'),(23,'Tomás','Cáceres',5,'50000003','tomas.caceres@clinic.com','987555003'),(24,'Silvia','Reyes',5,'50000004','silvia.reyes@clinic.com','987555004'),(25,'Jorge','Mejía',5,'50000005','jorge.mejia@clinic.com','987555005'),(26,'Oscar','Delgado',6,'60000001','oscar.delgado@clinic.com','987666001'),(27,'Rodrigo','Aguilar',6,'60000002','rodrigo.aguilar@clinic.com','987666002'),(28,'Valeria','Flores',6,'60000003','valeria.flores@clinic.com','987666003'),(29,'Hugo','Campos',6,'60000004','hugo.campos@clinic.com','987666004'),(30,'Melisa','López',6,'60000005','melisa.lopez@clinic.com','987666005'),(31,'Patricia','Herrera',7,'70000001','patricia.herrera@clinic.com','987777001'),(32,'José','Maldonado',7,'70000002','jose.maldonado@clinic.com','987777002'),(33,'Carla','Zúñiga',7,'70000003','carla.zuniga@clinic.com','987777003'),(34,'Felipe','Ibáñez',7,'70000004','felipe.ibanez@clinic.com','987777004'),(35,'Mónica','Arias',7,'70000005','monica.arias@clinic.com','987777005'),(36,'Ignacio','Vega',8,'80000001','ignacio.vega@clinic.com','987888001'),(37,'Camila','Rojas',8,'80000002','camila.rojas@clinic.com','987888002'),(38,'Eduardo','Mora',8,'80000003','eduardo.mora@clinic.com','987888003'),(39,'Patricio','Cano',8,'80000004','patricio.cano@clinic.com','987888004'),(40,'Verónica','Soto',8,'80000005','veronica.soto@clinic.com','987888005');
/*!40000 ALTER TABLE `medicos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-29 14:48:44
