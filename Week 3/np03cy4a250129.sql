-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 02, 2026 at 05:18 AM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `np03cy4a250129`
--

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `CourseID` int(10) UNSIGNED NOT NULL,
  `Title` varchar(100) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `ImageURL` varchar(500) NOT NULL,
  `ImageAlt` varchar(150) NOT NULL,
  `LevelID` int(10) UNSIGNED NOT NULL,
  `DurationWeeks` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`CourseID`, `Title`, `Description`, `ImageURL`, `ImageAlt`, `LevelID`, `DurationWeeks`) VALUES
(1, 'Computer Science', 'Learn computer basics and programming skills.', 'images/computer.jpg', 'Computer and programming', 1, 6),
(2, 'English Learning', 'Improve your grammar, writing and communication.', 'images/library.jpg', 'Books in a library', 1, 5),
(3, 'Study Skills', 'Develop better study habits and time management.', 'images/study.jpg', 'Students learning', 2, 8);

-- --------------------------------------------------------

--
-- Stand-in structure for view `course_resources`
-- (See below for the actual view)
--
CREATE TABLE `course_resources` (
`CourseName` varchar(100)
,`LevelName` varchar(30)
,`ResourceTitle` varchar(100)
,`URL` varchar(500)
);

-- --------------------------------------------------------

--
-- Table structure for table `levels`
--

CREATE TABLE `levels` (
  `LevelID` int(10) UNSIGNED NOT NULL,
  `LevelName` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `levels`
--

INSERT INTO `levels` (`LevelID`, `LevelName`) VALUES
(3, 'Advanced'),
(1, 'Beginner'),
(2, 'Intermediate');

-- --------------------------------------------------------

--
-- Table structure for table `resources`
--

CREATE TABLE `resources` (
  `ResourceID` int(10) UNSIGNED NOT NULL,
  `Title` varchar(100) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `URL` varchar(500) NOT NULL,
  `CourseID` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `resources`
--

INSERT INTO `resources` (`ResourceID`, `Title`, `Description`, `URL`, `CourseID`) VALUES
(1, 'W3Schools', 'Tutorials and references for web technologies.', 'https://www.w3schools.com/', 1),
(2, 'Khan Academy', 'Free lessons and activities in computing.', 'https://www.khanacademy.org/', 1),
(3, 'Coursera', 'Online courses in language and communication.', 'https://www.coursera.org/', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`CourseID`),
  ADD KEY `fk_courses_level` (`LevelID`);

--
-- Indexes for table `levels`
--
ALTER TABLE `levels`
  ADD PRIMARY KEY (`LevelID`),
  ADD UNIQUE KEY `LevelName` (`LevelName`);

--
-- Indexes for table `resources`
--
ALTER TABLE `resources`
  ADD PRIMARY KEY (`ResourceID`),
  ADD KEY `fk_resources_course` (`CourseID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `CourseID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `levels`
--
ALTER TABLE `levels`
  MODIFY `LevelID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `resources`
--
ALTER TABLE `resources`
  MODIFY `ResourceID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- --------------------------------------------------------

--
-- Structure for view `course_resources`
--
DROP TABLE IF EXISTS `course_resources`;

CREATE ALGORITHM=UNDEFINED DEFINER=`np03cy4a250129`@`localhost` SQL SECURITY DEFINER VIEW `course_resources`  AS SELECT `c`.`Title` AS `CourseName`, `l`.`LevelName` AS `LevelName`, `r`.`Title` AS `ResourceTitle`, `r`.`URL` AS `URL` FROM ((`courses` `c` join `levels` `l` on(`c`.`LevelID` = `l`.`LevelID`)) join `resources` `r` on(`c`.`CourseID` = `r`.`CourseID`)) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `fk_courses_level` FOREIGN KEY (`LevelID`) REFERENCES `levels` (`LevelID`) ON UPDATE CASCADE;

--
-- Constraints for table `resources`
--
ALTER TABLE `resources`
  ADD CONSTRAINT `fk_resources_course` FOREIGN KEY (`CourseID`) REFERENCES `courses` (`CourseID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
