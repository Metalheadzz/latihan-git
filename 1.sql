-- --------------------------------------------------------
-- Host:                         localhost
-- Server version:               10.4.32-MariaDB - mariadb.org binary distribution
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dumping structure for table mylab.kwh
CREATE TABLE IF NOT EXISTS `kwh` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `devName` varchar(50) DEFAULT NULL,
  `devModel` varchar(50) DEFAULT NULL,
  `manufacturer` varchar(50) DEFAULT NULL,
  `sn` varchar(50) DEFAULT NULL,
  `dayaL1` decimal(6,2) DEFAULT NULL,
  `dayaL2` decimal(6,2) DEFAULT NULL,
  `dayaL3` decimal(6,2) DEFAULT NULL,
  `dayaAvg` decimal(6,2) DEFAULT NULL,
  `teganganL1` decimal(6,2) DEFAULT NULL,
  `teganganL2` decimal(6,2) DEFAULT NULL,
  `teganganL3` decimal(6,2) DEFAULT NULL,
  `teganganAvg` decimal(6,2) DEFAULT NULL,
  `arusL1` decimal(6,3) DEFAULT NULL,
  `arusL2` decimal(6,3) DEFAULT NULL,
  `arusL3` decimal(6,3) DEFAULT NULL,
  `arusAvg` decimal(6,3) DEFAULT NULL,
  `powerAct` decimal(6,2) DEFAULT NULL,
  `powerReact` decimal(6,2) DEFAULT NULL,
  `powerAppr` decimal(6,2) DEFAULT NULL,
  `powerfactor` decimal(6,2) DEFAULT NULL,
  `frekuensi` decimal(5,2) DEFAULT NULL,
  `energyAct` decimal(6,2) DEFAULT NULL,
  `energyReact` decimal(6,2) DEFAULT NULL,
  `kwh` decimal(6,2) DEFAULT NULL,
  `sublokasi` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table mylab.kwh: ~11 rows (approximately)
INSERT INTO `kwh` (`id`, `devName`, `devModel`, `manufacturer`, `sn`, `dayaL1`, `dayaL2`, `dayaL3`, `dayaAvg`, `teganganL1`, `teganganL2`, `teganganL3`, `teganganAvg`, `arusL1`, `arusL2`, `arusL3`, `arusAvg`, `powerAct`, `powerReact`, `powerAppr`, `powerfactor`, `frekuensi`, `energyAct`, `energyReact`, `kwh`, `sublokasi`, `created_at`) VALUES
	(1, 'test', 'test1', 'test2', 'sn123456', 1.25, 1.25, 4.65, 5.25, 54.23, 54.23, 54.23, 54.23, 5.693, 5.693, 5.693, 5.693, 5.44, 5.44, 5.44, 5.44, 4.12, 5.11, 41.20, 44.22, 'UNSK', '2025-10-21 16:14:02'),
	(2, 'testA', 'modelA', 'makerA', 'SN0001', 1.25, 1.30, 4.60, 5.05, 54.20, 54.30, 54.10, 54.20, 5.600, 5.610, 5.620, 5.610, 5.40, 5.41, 5.42, 0.98, 50.00, 5.10, 41.00, 44.00, 'UNSK', '2025-10-21 16:15:53'),
	(3, 'testB', 'modelB', 'makerB', 'SN0002', 1.35, 1.40, 4.70, 5.15, 54.25, 54.35, 54.15, 54.25, 5.610, 5.620, 5.630, 5.620, 5.41, 5.42, 5.43, 0.97, 50.10, 5.11, 41.10, 44.10, 'UNSK', '2025-10-21 16:15:53'),
	(4, 'testC', 'modelC', 'makerC', 'SN0003', 1.45, 1.50, 4.80, 5.25, 54.30, 54.40, 54.20, 54.30, 5.620, 5.630, 5.640, 5.630, 5.42, 5.43, 5.44, 0.96, 50.20, 5.12, 41.20, 44.20, 'UNSK', '2025-10-21 16:15:53'),
	(5, 'testD', 'modelD', 'makerD', 'SN0004', 1.55, 1.60, 4.90, 5.35, 54.35, 54.45, 54.25, 54.35, 5.630, 5.640, 5.650, 5.640, 5.43, 5.44, 5.45, 0.95, 50.30, 5.13, 41.30, 44.30, 'UNSK', '2025-10-21 16:15:53'),
	(6, 'testE', 'modelE', 'makerE', 'SN0005', 1.65, 1.70, 5.00, 5.45, 54.40, 54.50, 54.30, 54.40, 5.640, 5.650, 5.660, 5.650, 5.44, 5.45, 5.46, 0.94, 50.40, 5.14, 41.40, 44.40, 'UNSK', '2025-10-21 16:15:53'),
	(7, 'testF', 'modelF', 'makerF', 'SN0006', 1.75, 1.80, 5.10, 5.55, 54.45, 54.55, 54.35, 54.45, 5.650, 5.660, 5.670, 5.660, 5.45, 5.46, 5.47, 0.93, 50.50, 5.15, 41.50, 44.50, 'UNSK', '2025-10-21 16:15:53'),
	(8, 'testG', 'modelG', 'makerG', 'SN0007', 1.85, 1.90, 5.20, 5.65, 54.50, 54.60, 54.40, 54.50, 5.660, 5.670, 5.680, 5.670, 5.46, 5.47, 5.48, 0.92, 50.60, 5.16, 41.60, 44.60, 'UNSK', '2025-10-21 16:15:53'),
	(9, 'testH', 'modelH', 'makerH', 'SN0008', 1.95, 2.00, 5.30, 5.75, 54.55, 54.65, 54.45, 54.55, 5.670, 5.680, 5.690, 5.680, 5.47, 5.48, 5.49, 0.91, 50.70, 5.17, 41.70, 44.70, 'UNSK', '2025-10-21 16:15:53'),
	(10, 'testI', 'modelI', 'makerI', 'SN0009', 2.05, 2.10, 5.40, 5.85, 54.60, 54.70, 54.50, 54.60, 5.680, 5.690, 5.700, 5.690, 5.48, 5.49, 5.50, 0.90, 50.80, 5.18, 41.80, 44.80, 'UNSK', '2025-10-21 16:15:53'),
	(11, 'testJ', 'modelJ', 'makerJ', 'SN0010', 2.15, 2.20, 5.50, 5.95, 54.65, 54.75, 54.55, 54.65, 5.690, 5.700, 5.710, 5.700, 5.49, 5.50, 5.51, 0.89, 50.90, 5.19, 41.90, 44.90, 'UNSK', '2025-10-21 16:15:53');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
