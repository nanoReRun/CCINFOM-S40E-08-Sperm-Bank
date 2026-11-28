-- -----------------------------------------------------
-- This is a separate file for record-inserting, as importing the schema results in insertion duplication errors.
-- -----------------------------------------------------

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

-- -----------------------------------------------------
-- Data for table `sperm_bank`.`donor_profiles`
-- -----------------------------------------------------
START TRANSACTION;
USE `sperm_bank`;
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (1, 'Shuichi', NULL, 'Saihara', 'nonbinary', 'Japanese', 'Japanese', 'black', 'straight', 'fine', 171, 58, 'fair', 'gray', 2, 'A+', '2001-09-07', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (2, 'Carlos Antonio', 'Kwong', 'Ortiz', 'man', 'Alien', 'Filipino-Chinese', 'black', 'straight', 'medium', 181, 85, 'darker_white', 'brown', 5, 'B+', '2007-08-08', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (3, 'Julius', 'Caesar', 'Zeppeli', 'man', 'Italian', 'Italian', 'black', 'straight', 'fine', 185, 80, 'fair', 'blue', 3, 'AB+', '1990-04-03', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (4, 'Chihiro', NULL, 'Fujisaki', 'man', 'Japanese', 'Japanese', 'blond', 'straight', 'fine', 148, 41, 'pale', 'hazel', 5, 'O-', '2002-08-12', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (5, 'William', 'Antonio', 'Zeppeli', 'man', 'Italian', 'Italian', 'black', 'curly', 'medium', 177, 79, 'pale', 'blue', 6, 'O+', '2000-12-04', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (6, 'Makoto', NULL, 'Naegi', 'man', 'Japanese', 'Japanese', 'blond', 'straight', 'fine', 160, 52, 'pale', 'brown', 1, 'AB+', '1999-01-06', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (7, 'Alexander', 'B', 'Khan', 'man', 'Mongolian-Dragonborn', 'Filipino', 'black', 'straight', 'coarse', 170, 65, 'brown', 'brown', 2, 'AB-', '2001-07-05', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (8, 'Joseph', NULL, 'Joestar', 'man', 'British', 'British', 'brown', 'wavy', 'medium', 195, 115, 'fair', 'blue', 3, 'A+', '2005-03-07', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (9, 'Fuyuhiko', NULL, 'Kuzuryu', 'man', 'Japanese', 'Japanese', 'blond', 'straight', 'coarse', 157, 43, 'pale', 'brown', 5, 'O-', '2001-06-09', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (10, 'Gundham', NULL, 'Tanaka', 'man', 'Japanese', 'Japanese', 'black', 'wavy', 'medium', 182, 74, 'fair', 'red', 1, 'O+', '1995-11-03', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (11, 'Hajime', NULL, 'Hinata', 'man', 'Japanese', 'Japanese', 'brown', 'straight', 'medium', 179, 67, 'fair', 'hazel', 3, 'AB-', '2006-01-01', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (12, 'Nagito', NULL, 'Komaeda', 'man', 'Japanese', 'Japanese', 'black', 'wavy', 'fine', 180, 65, 'pale', 'gray', 3, 'A-', '2006-04-28', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (13, 'Nekomaru', NULL, 'Nidai', 'man', 'Japanese', 'Japanese', 'black', 'straight', 'coarse', 198, 122, 'darker_white', 'red', 5, 'A-', '1985-03-30', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (14, 'Angus', NULL, 'Delaney', 'man', 'Canadian-German', 'Canadian', 'brown', 'straight', 'medium', 190, 130, 'brown', 'brown', 3, 'A-', '1988-02-01', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (15, 'Kel', 'Eidoscope', 'Reyes', 'other', 'Filipino', 'Filipino', 'black', 'straight', 'fine', 145, 50, 'fair', 'brown', 2, 'O+', '1999-03-12', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (16, 'Noctis', 'Lucis', 'Caelum', 'man', 'Lucis', 'Lucis', 'black', 'straight', 'fine', 176, 70, 'pale', 'blue', 2, 'O-', '1995-06-13', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (17, 'Darren', 'Jason', 'Watkins', 'man', 'Ghanaian', 'Ghanaian', 'black', 'coily', 'coarse', 172, 72, 'brown', 'brown', 1, 'AB+', '2005-11-11', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (18, 'Case', 'Dylan', 'Baker', 'man', 'British-German', 'Irish', 'red', 'curly', 'coarse', 188, 300, 'pale', 'green', 3, 'B-', '1987-06-25', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (19, 'Mark', 'Edward', 'Fischbach', 'man', 'Korean-German', 'Korean-German', 'black', 'wavy', 'medium', 178, 90, 'fair', 'brown', 4, 'B+', '1983-02-04', 0);
INSERT INTO `sperm_bank`.`donor_profiles` (`donor_id`, `first_name`, `middle_name`, `last_name`, `gender`, `ancestry`, `ethnicity`, `hair_color`, `hair_type`, `hair_texture`, `height_cm`, `weight_kg`, `complexion`, `eye_color`, `family_limit`, `blood_type`, `birthdate`, `is_deleted`) VALUES (20, 'Weak', NULL, 'Kingsley', 'man', 'Mexican', 'British-Mexican', 'blond', 'straight', 'fine', 195, 115, 'pale', 'brown', 2, 'O+', '1992-09-23', 0);

COMMIT;


-- -----------------------------------------------------
-- Data for table `sperm_bank`.`medical_histories`
-- -----------------------------------------------------
START TRANSACTION;
USE `sperm_bank`;
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (1, 'M', 'Japanese', 'Japanese', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (2, 'M', 'Filipino-Chinese', 'Filipino', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (3, 'M', 'Italian', 'Italian', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (4, 'M', 'Japanese', 'Japanese', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (5, 'M', 'Italian', 'Italian', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (6, 'M', 'Japanese', 'Japanese', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (7, 'M', 'Filipino', 'Filipino', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (8, 'M', 'British', 'British', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (9, 'M', 'Japanese', 'Japanese', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (10, 'M', 'Japanese', 'Japanese', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (11, 'M', 'Japanese', 'Japanese', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (12, 'M', 'Japanese', 'Japanese', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (13, 'M', 'Japanese', 'Japanese', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (14, 'M', 'German', 'Canadian', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (15, 'M', 'Filipino', 'Filipino', 'positive', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (16, 'M', 'Lucis', 'Lucis', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (17, 'M', 'Ghanaian', 'Ghanaian', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (18, 'M', 'British-Irish', 'German', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (19, 'M', 'Korean', 'German', 'negative', 0);
INSERT INTO `sperm_bank`.`medical_histories` (`donor_id`, `sex`, `maternal_ancestry`, `paternal_ancestry`, `cmv_status`, `is_deleted`) VALUES (20, 'M', 'Mexican', 'British', 'negative', 0);

COMMIT;


-- -----------------------------------------------------
-- Data for table `sperm_bank`.`sperm_vials`
-- -----------------------------------------------------
START TRANSACTION;
USE `sperm_bank`;
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (1, 1, '2025-01-05', 65.50, 72.30, 3.20, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (2, 2, '2025-01-08', 58.20, 85.60, 2.80, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (3, 3, '2025-01-12', 71.40, 95.20, 3.50, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (4, 4, '2025-01-15', 62.80, 68.40, 2.50, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (5, 5, '2025-01-19', 75.60, 110.30, 4.10, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (6, 6, '2025-02-02', 54.30, 48.70, 2.20, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (7, 7, '2025-02-06', 68.90, 92.50, 3.60, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (8, 8, '2025-02-11', 60.70, 76.80, 2.90, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (9, 9, '2025-02-16', 73.20, 105.40, 3.80, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (10, 10, '2025-02-20', 49.80, 42.60, 2.10, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (11, 11, '2025-03-03', 66.40, 88.90, 3.30, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (12, 12, '2025-03-07', 57.60, 63.20, 2.70, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (13, 13, '2025-03-12', 78.30, 125.60, 4.20, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (14, 14, '2025-03-17', 63.50, 79.40, 3.00, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (15, 15, '2025-03-22', 70.80, 98.30, 3.70, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (16, 16, '2025-04-04', 52.60, 55.80, 2.40, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (17, 17, '2025-04-09', 67.70, 82.60, 3.10, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (18, 18, '2025-04-14', 74.50, 115.20, 4.00, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (19, 19, '2025-04-19', 61.30, 71.50, 2.80, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (20, 20, '2025-04-24', 69.20, 90.70, 3.40, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (21, 1, '2025-05-03', 72.10, 102.40, 3.60, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (22, 2, '2025-05-08', 55.70, 59.30, 2.60, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (23, 3, '2025-05-13', 76.80, 118.50, 4.30, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (24, 4, '2025-05-18', 64.90, 81.20, 3.20, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (25, 5, '2025-05-23', 68.40, 94.60, 3.50, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (26, 6, '2025-06-02', 50.20, 46.80, 2.30, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (27, 7, '2025-06-07', 71.60, 108.70, 3.90, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (28, 8, '2025-06-12', 62.40, 74.50, 2.90, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (29, 9, '2025-06-17', 79.10, 132.40, 4.50, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (30, 10, '2025-06-22', 56.80, 61.70, 2.70, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (31, 11, '2025-07-04', 69.50, 96.30, 3.60, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (32, 12, '2025-07-09', 60.20, 70.80, 2.80, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (33, 13, '2025-07-14', 74.80, 121.60, 4.10, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (34, 14, '2025-07-19', 53.90, 52.40, 2.40, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (35, 15, '2025-07-24', 77.20, 113.80, 4.00, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (36, 16, '2025-08-03', 63.70, 84.90, 3.20, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (37, 17, '2025-08-08', 70.40, 99.50, 3.70, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (38, 18, '2025-08-13', 58.90, 66.30, 2.60, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (39, 19, '2025-08-18', 81.50, 140.20, 4.60, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (40, 20, '2025-08-23', 66.80, 87.40, 3.30, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (41, 1, '2026-01-05', 68.30, 91.60, 3.40, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (42, 5, '2026-01-12', 73.60, 107.80, 3.80, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (43, 9, '2026-02-03', 62.10, 78.50, 2.90, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (44, 13, '2026-02-10', 79.40, 128.30, 4.20, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (45, 17, '2026-03-02', 57.30, 64.90, 2.70, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (46, 2, '2026-03-09', 70.60, 97.20, 3.50, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (47, 6, '2026-04-04', 64.20, 83.70, 3.10, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (48, 10, '2026-04-11', 75.90, 116.40, 4.00, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (49, 14, '2026-05-02', 59.60, 69.80, 2.80, 0);
INSERT INTO `sperm_bank`.`sperm_vials` (`donation_id`, `donor_id`, `donation_date`, `sperm_motility`, `sperm_concentration`, `volume`, `is_deleted`) VALUES (50, 18, '2026-05-09', 72.80, 103.50, 3.70, 0);

COMMIT;


-- -----------------------------------------------------
-- Data for table `sperm_bank`.`recipients`
-- -----------------------------------------------------
START TRANSACTION;
USE `sperm_bank`;
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (1, 'Erin Clire', 'Gi', 'Si', 'woman', 'single', 0);
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (2, 'Kelloggs', NULL, 'Seyer', 'other', 'single', 0);
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (3, 'Toko', NULL, 'Fukawa', 'woman', 'married', 0);
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (4, 'Chisato', NULL, 'Mera', 'woman', 'married', 0);
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (5, 'Aoi', NULL, 'Asahina', 'woman', 'married', 0);
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (6, 'Celestia', NULL, 'Ludenberg', 'woman', 'married', 0);
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (7, 'Jilian', 'Marie', 'Maullion', 'woman', 'married', 0);
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (8, 'Vara', NULL, 'Villas', 'woman', 'single', 0);
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (9, 'Baks', NULL, 'Furstopping', 'transman', 'married', 0);
INSERT INTO `sperm_bank`.`recipients` (`recipient_id`, `first_name`, `middle_name`, `last_name`, `gender`, `relationship_status`, `is_deleted`) VALUES (10, 'Zhang', NULL, 'Weili', 'woman', 'widowed', 0);

COMMIT;


-- -----------------------------------------------------
-- Data for table `sperm_bank`.`sperm_requests`
-- -----------------------------------------------------
START TRANSACTION;
USE `sperm_bank`;
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (1, 1, 7, 'iui', 'fulfilled', '2026-01-05', '2026-02-10', 0);
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (2, 2, 6, 'ici', 'ongoing', '2026-01-12', NULL, 0);
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (3, 3, 3, 'ivf', 'fulfilled', '2026-02-01', '2026-03-15', 0);
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (4, 4, 4, 'iui', 'cancelled', '2026-02-14', NULL, 0);
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (5, 5, 5, 'ici', 'fulfilled', '2026-03-03', '2026-03-20', 0);
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (6, 6, 8, 'ivf', 'ongoing', '2026-04-10', NULL, 0);
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (7, 7, 5, 'iui', 'fulfilled', '2026-05-08', '2026-06-12', 0);
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (8, 8, 14, 'ici', 'ongoing', '2026-06-17', NULL, 0);
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (9, 9, 12, 'ivf', 'ongoing', '2026-07-22', NULL, 0);
INSERT INTO `sperm_bank`.`sperm_requests` (`request_id`, `recipient_id`, `donor_id`, `insemination_type`, `status`, `request_date`, `fulfillment_date`, `is_deleted`) VALUES (10, 10, 9, 'iui', 'fulfilled', '2026-08-05', '2026-09-01', 0);

COMMIT;


-- -----------------------------------------------------
-- Data for table `sperm_bank`.`allergies`
-- -----------------------------------------------------
START TRANSACTION;
USE `sperm_bank`;
INSERT INTO `sperm_bank`.`allergies` (`donor_id`, `allergy`) VALUES (15, 'CCINFOM');
INSERT INTO `sperm_bank`.`allergies` (`donor_id`, `allergy`) VALUES (2, 'Schoolwork');

COMMIT;


-- -----------------------------------------------------
-- Data for table `sperm_bank`.`surgeries`
-- -----------------------------------------------------
START TRANSACTION;
USE `sperm_bank`;
INSERT INTO `sperm_bank`.`surgeries` (`donor_id`, `surgery`) VALUES (10, 'Animal Control Superpower');
INSERT INTO `sperm_bank`.`surgeries` (`donor_id`, `surgery`) VALUES (20, 'Cyberectomy');

COMMIT;

