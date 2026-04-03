-- MySQL SQL Dump
-- Version: 8.0.x
-- Host: 127.0.0.1
-- Generation Time: CURRENT_TIMESTAMP
-- PHP Version: 8.x
-- Compatible with MySQL Community Server

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS `scheduling_db` 
  DEFAULT CHARACTER SET utf8mb4 
  COLLATE utf8mb4_unicode_ci;
USE `scheduling_db`;

-- --------------------------------------------------------
-- Table structure for table `class_schedule_info`
-- --------------------------------------------------------
CREATE TABLE `class_schedule_info` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `schedule_id` INT(30) NOT NULL,
  `course_id` INT(30) NOT NULL,
  `subject` INT(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `courses`
-- --------------------------------------------------------
CREATE TABLE `courses` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `course` VARCHAR(200) NOT NULL,
  `description` TEXT NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `courses` (`id`, `course`, `description`) VALUES
(1, 'Information Technology', 'IT'),
(4, 'BSCS', 'Bachelor of Science in Computer Science'),
(5, 'BSIS', 'Bachelor of Science in Information Systems'),
(6, 'BSED', 'Bachelor in Secondary Education');

-- --------------------------------------------------------
-- Table structure for table `faculty`
-- --------------------------------------------------------
CREATE TABLE `faculty` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `id_no` VARCHAR(100) NOT NULL,
  `firstname` VARCHAR(100) NOT NULL,
  `middlename` VARCHAR(100) NOT NULL,
  `lastname` VARCHAR(100) NOT NULL,
  `contact` VARCHAR(100) NOT NULL,
  `gender` VARCHAR(100) NOT NULL,
  `address` TEXT NOT NULL,
  `email` VARCHAR(200) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `faculty` (`id`, `id_no`, `firstname`, `middlename`, `lastname`, `contact`, `gender`, `address`, `email`) VALUES
(1, '06232014', 'John', 'C', 'Smith', '+18456-5455-55', 'Male', 'Sample Address', 'jsmith@sample.com'),
(2, '37362629', 'Claire', 'C', 'Blake', '+12345687923', 'Female', 'Sample Address', 'cblake@sample.com');

-- --------------------------------------------------------
-- Table structure for table `schedules`
-- --------------------------------------------------------
CREATE TABLE `schedules` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `faculty_id` INT(30) NOT NULL,
  `title` VARCHAR(200) NOT NULL,
  `schedule_type` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1= class, 2= meeting, 3=others',
  `description` TEXT NOT NULL,
  `location` TEXT NOT NULL,
  `is_repeating` TINYINT(1) NOT NULL DEFAULT 1,
  `repeating_data` TEXT NOT NULL,
  `schedule_date` DATE NOT NULL,
  `time_from` TIME NOT NULL,
  `time_to` TIME NOT NULL,
  `date_created` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `schedules` (`id`, `faculty_id`, `title`, `schedule_type`, `description`, `location`, `is_repeating`, `repeating_data`, `schedule_date`, `time_from`, `time_to`, `date_created`) VALUES
(3, 2, 'Class 101 (M & Th)', 1, 'Sample Only', 'Online', 1, '{"dow":"1,4","start":"2020-10-01","end":"2020-11-30"}', '0000-00-00', '09:00:00', '12:00:00', '2020-10-20 15:51:01');

-- --------------------------------------------------------
-- Table structure for table `subjects`
-- --------------------------------------------------------
CREATE TABLE `subjects` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `subject` VARCHAR(200) NOT NULL,
  `description` TEXT NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `subjects` (`id`, `subject`, `description`) VALUES
(1, 'DBMS', 'Database Management System'),
(2, 'Mathematics', 'Mathematics'),
(3, 'English', 'English'),
(4, 'Computer Hardware', 'Computer Hardware'),
(5, 'History', 'History');

-- --------------------------------------------------------
-- Table structure for table `users`
-- --------------------------------------------------------
CREATE TABLE `users` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `name` TEXT NOT NULL,
  `username` VARCHAR(200) NOT NULL,
  `password` TEXT NOT NULL,
  `type` TINYINT(1) NOT NULL DEFAULT 3 COMMENT '1=Admin, 2=Staff, 3=Subscriber',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `users` (`id`, `name`, `username`, `password`, `type`) VALUES
(1, 'Administrator', 'admin', '0192023a7bbd73250516f069df18b500', 1);

COMMIT;