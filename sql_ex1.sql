CREATE SCHEMA `tertiary-institution` ;

CREATE TABLE `tertiary-institution`.`students` (
  `student_id` INT NOT NULL AUTO_INCREMENT,
  `student_name` VARCHAR(45) NOT NULL,
  `student_major` VARCHAR(45) NOT NULL,
  `year_of_study` INT NOT NULL,
  PRIMARY KEY (`student_id`));
  
CREATE TABLE `tertiary-institution`.`courses` (
  `course_id` INT NOT NULL AUTO_INCREMENT,
  `course_name` VARCHAR(45) NOT NULL,
  `department` VARCHAR(45) NOT NULL,
  `credits` INT NOT NULL,
  PRIMARY KEY (`course_id`));
  
CREATE TABLE `tertiary-institution`.`enrollments` (
  `enrollment_id` INT NOT NULL AUTO_INCREMENT,
  `student_id` INT NOT NULL,
  `course_id` INT NOT NULL,
  PRIMARY KEY (`enrollment_id`));
  
INSERT INTO `tertiary-institution`.`students` 
(`student_id`, `student_name`, `student_major`, `year_of_study`) 
VALUES ('10072', 'Amanda Dlamini', 'Computer Science', '2');

INSERT INTO `tertiary-institution`.`students` 
(`student_id`, `student_name`, `student_major`, `year_of_study`) 
VALUES ('20018', 'Thabo Nkosi', 'Business Management', '3');

INSERT INTO `tertiary-institution`.`students` 
(`student_id`, `student_name`, `student_major`, `year_of_study`) 
VALUES ('30001', 'Priya Singh', 'Engineering', '1');

INSERT INTO `tertiary-institution`.`courses` 
(`course_id`, `course_name`, `department`, `credits`) 
VALUES ('101', 'Introduction to SQL', 'Computer Science', '3');

INSERT INTO `tertiary-institution`.`courses` 
(`course_id`, `course_name`, `department`, `credits`) 
VALUES ('102', 'Data Structures', 'Computer Science', '4');

INSERT INTO `tertiary-institution`.`courses` 
(`course_id`, `course_name`, `department`, `credits`) 
VALUES ('201', 'Marketing', 'Business', '3');

INSERT INTO `tertiary-institution`.`enrollments` 
(`enrollment_id`, `student_id`, `course_id`) 
VALUES ('1001', '10072', '101');

INSERT INTO `tertiary-institution`.`enrollments` 
(`enrollment_id`, `student_id`, `course_id`) 
VALUES ('1002', '20018', '201');

INSERT INTO `tertiary-institution`.`enrollments` 
(`enrollment_id`, `student_id`, `course_id`) 
VALUES ('1003', '30001', '101');

INSERT INTO `tertiary-institution`.`enrollments` 
(`enrollment_id`, `student_id`, `course_id`) 
VALUES ('1004', '10072', '102');

ALTER TABLE `tertiary-institution`.`enrollments` 
ADD COLUMN `enrollment_date` INT NOT NULL AFTER `course_id`;
