-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `sperminal` DEFAULT CHARACTER SET utf8 ;
USE `sperminal` ;

-- -----------------------------------------------------
-- Table `mydb`.`donor_profiles`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`donor_profiles` (
  `donor_id` INT NOT NULL,
  `name` VARCHAR(45) NULL,
  `ancestry` VARCHAR(45) NULL,
  `ethnicity` VARCHAR(45) NULL,
  `hair_color` VARCHAR(45) NULL,
  `height_cm` DECIMAL(5,2) NULL,
  `complexion` VARCHAR(45) NULL,
  `hair_texture` VARCHAR(45) NULL,
  `eye_color` VARCHAR(45) NULL,
  `weight_kg` DECIMAL(5,2) NULL,
  `cmv_status` ENUM('Positive', 'Negative') NULL,
  `family_limit` INT NULL,
  `blood_type` VARCHAR(3) NULL,
  `birthdate` DATE NULL,
  PRIMARY KEY (`donor_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`medical_histories`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`medical_histories` (
  `donor_id` INT NOT NULL,
  `sex` ENUM('M', 'F') NULL,
  `maternal_ancestry` VARCHAR(45) NULL,
  `paternal_ancestry` VARCHAR(45) NULL,
  `allergies` VARCHAR(45) NULL,
  `surgeries` VARCHAR(45) NULL,
  PRIMARY KEY (`donor_id`),
  INDEX `fk_medical_history_donor_profiles_idx` (`donor_id` ASC) VISIBLE,
  CONSTRAINT `fk_medical_history_donor_profiles`
    FOREIGN KEY (`donor_id`)
    REFERENCES `mydb`.`donor_profiles` (`donor_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`sperm_vials`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`sperm_vials` (
  `donation_id` INT NOT NULL,
  `donor_id` INT NOT NULL,
  `donation_date` DATE NULL,
  `sperm_motility` VARCHAR(45) NULL,
  `sperm_concentration` DECIMAL(13,2) NULL,
  `volume` DECIMAL(13,2) NULL,
  PRIMARY KEY (`donation_id`),
  INDEX `fk_sperm_vials_donor_profiles1_idx` (`donor_id` ASC) VISIBLE,
  CONSTRAINT `fk_sperm_vials_donor_profiles1`
    FOREIGN KEY (`donor_id`)
    REFERENCES `mydb`.`donor_profiles` (`donor_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`recipients`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`recipients` (
  `recipient_id` INT NOT NULL,
  `name` VARCHAR(45) NULL,
  `sex` VARCHAR(45) NULL,
  `relationship_status` VARCHAR(45) NULL,
  PRIMARY KEY (`recipient_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`sperm_requests`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`sperm_requests` (
  `request_id` INT NOT NULL,
  `recipient_id` INT NOT NULL,
  `donor_id` INT NOT NULL,
  `insemination_type` ENUM('IUI', 'ICI') NULL,
  `status` ENUM('ongoing', 'fulfilled') NULL,
  `request_date` VARCHAR(45) NULL,
  `fulfillment_date` DATE NULL,
  PRIMARY KEY (`request_id`),
  INDEX `fk_sperm_requests_donor_profiles1_idx` (`donor_id` ASC) VISIBLE,
  INDEX `fk_sperm_requests_recipients1_idx` (`recipient_id` ASC) VISIBLE,
  CONSTRAINT `fk_sperm_requests_donor_profiles1`
    FOREIGN KEY (`donor_id`)
    REFERENCES `mydb`.`donor_profiles` (`donor_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_sperm_requests_recipients1`
    FOREIGN KEY (`recipient_id`)
    REFERENCES `mydb`.`recipients` (`recipient_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
