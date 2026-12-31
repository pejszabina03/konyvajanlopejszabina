CREATE DATABASE `konyvajanlo` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

CREATE TABLE `ertekelesek` (
  `ertekeles_id` int NOT NULL AUTO_INCREMENT,
  `felhasznalo_id` int NOT NULL,
  `konyv_id` int NOT NULL,
  `ertekeles` int NOT NULL,
  PRIMARY KEY (`ertekeles_id`),
  UNIQUE KEY `uq_ertekeles_felhasznalo_konyv` (`felhasznalo_id`,`konyv_id`),
  KEY `konyv_id` (`konyv_id`),
  CONSTRAINT `ertekelesek_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`),
  CONSTRAINT `ertekelesek_ibfk_2` FOREIGN KEY (`konyv_id`) REFERENCES `konyvek` (`konyv_id`),
  CONSTRAINT `chk_ertekeles_tartomany` CHECK ((`ertekeles` between 1 and 5)),
  CONSTRAINT `ertekelesek_chk_1` CHECK ((`ertekeles` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=185 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `felhasznaloi_izles` (
  `felhasznalo_id` int NOT NULL,
  `mufaj_id` int NOT NULL,
  `suly` int NOT NULL,
  PRIMARY KEY (`felhasznalo_id`,`mufaj_id`),
  KEY `mufaj_id` (`mufaj_id`),
  CONSTRAINT `felhasznaloi_izles_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`),
  CONSTRAINT `felhasznaloi_izles_ibfk_2` FOREIGN KEY (`mufaj_id`) REFERENCES `mufajok` (`mufaj_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `felhasznalok` (
  `felhasznalo_id` int NOT NULL AUTO_INCREMENT,
  `felhasznalo_nev` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `jelszo_hash` varchar(255) NOT NULL,
  PRIMARY KEY (`felhasznalo_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `kapcsolo_konyv_mufaj` (
  `konyv_id` int NOT NULL,
  `mufaj_id` int NOT NULL,
  PRIMARY KEY (`konyv_id`,`mufaj_id`),
  KEY `mufaj_id` (`mufaj_id`),
  CONSTRAINT `kapcsolo_konyv_mufaj_ibfk_1` FOREIGN KEY (`konyv_id`) REFERENCES `konyvek` (`konyv_id`),
  CONSTRAINT `kapcsolo_konyv_mufaj_ibfk_2` FOREIGN KEY (`mufaj_id`) REFERENCES `mufajok` (`mufaj_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `konyv_valasztas` (
  `valasztas_id` int NOT NULL AUTO_INCREMENT,
  `felhasznalo_id` int NOT NULL,
  `konyv_id` int NOT NULL,
  `dontes` enum('like','dislike') NOT NULL,
  `datum` date NOT NULL,
  PRIMARY KEY (`valasztas_id`),
  KEY `felhasznalo_id` (`felhasznalo_id`),
  KEY `konyv_id` (`konyv_id`),
  CONSTRAINT `konyv_valasztas_ibfk_1` FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalok` (`felhasznalo_id`),
  CONSTRAINT `konyv_valasztas_ibfk_2` FOREIGN KEY (`konyv_id`) REFERENCES `konyvek` (`konyv_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `konyvek` (
  `konyv_id` int NOT NULL AUTO_INCREMENT,
  `cim` varchar(255) NOT NULL,
  `szerzo` varchar(255) NOT NULL,
  `leiras` text NOT NULL,
  `megjelenes_eve` smallint NOT NULL,
  `borito_kep_url` varchar(255) DEFAULT NULL,
  `mufaj` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`konyv_id`)
) ENGINE=InnoDB AUTO_INCREMENT=589 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `mufajok` (
  `mufaj_id` int NOT NULL AUTO_INCREMENT,
  `mufaj_nev` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`mufaj_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;