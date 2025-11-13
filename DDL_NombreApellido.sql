-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema NombreApellido
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema NombreApellido
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `NombreApellido` DEFAULT CHARACTER SET utf8 ;
USE `NombreApellido` ;

-- -----------------------------------------------------
-- Table `NombreApellido`.`Student`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `NombreApellido`.`Student` (
  `idStudent` INT NOT NULL,
  `Name` VARCHAR(45) NULL,
  `Birthdate` DATETIME NULL,  
  `Age` VARCHAR(45) NULL,
  `Email` VARCHAR(45) NULL,
  `State` VARCHAR(45) NULL,
  `City` VARCHAR(45) NULL,
  `Address` VARCHAR(45) NULL,
  `Phone_Number` VARCHAR(45) NULL,
  `Gender` VARCHAR(45) NULL,

  PRIMARY KEY (`idStudent`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Rellenado
-- -----------------------------------------------------

INSERT INTO Student (idStudent, Name, Birthdate, Age, Email, State, City, Address, Phone_Number, Gender)
VALUES 

('1006', 'Sergio Alberto Reyes Gomez',	'5/04/2000', '25',	'sereyes@usbbog.edu.co', 'Cundinamarca', 'Bogota', 'Carrera 87c #22-13',	'3017475959', 'Masculino'),
('1006', 'Sergio Alberto Reyes Gomez',	'5/04/2000', '25',	'sereyes@usbbog.edu.co', 'Cundinamarca', 'Bogota',	'Carrera 87c #22-13',	'3017475959',	'Masculino'),
('1006', 'Sergio Alberto Reyes Gomez', '5/04/2000', '25', 'sereyes@usbbog.edu.co', 'Cundinamarca', 'Bogota', 'Carrera 87c #22-13', '3017475959', 'Masculino'),
('1007', 'Maria de los Angeles Lourdes', '5/12/1999', '26',	'mlourdes@usbbog,edu.co', 'Valle del Cauca', 'Popayan',	'Carrera 4 # 12-23', '3002185436',	'Femenino'),
('1007', 'Maria de los Angeles Lourdes', '5/12/1999', '26',	'mlourdes@usbbog,edu.co', 'Valle del Cauca', 'Popayan',	'Carrera 4 # 12-23', '3002185436',	'Femenino'),
('1007', 'Maria de los Angeles Lourdes', '5/12/1999', '26',	'mlourdes@usbbog,edu.co',	'Valle del Cauca',	'Popayan',	'Carrera 4 # 12-23', '3002185436',	'Femenino');


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

