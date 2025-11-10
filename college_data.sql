-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 28, 2025 at 07:48 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `college_data`
--

-- --------------------------------------------------------

--
-- Table structure for table `batches`
--

CREATE TABLE `batches` (
  `batch` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `batches`
--

INSERT INTO `batches` (`batch`) VALUES
('2021-22'),
('2022-23');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(100) NOT NULL,
  `hod_id` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`department_id`, `department_name`, `hod_id`) VALUES
(1, 'Civil Engineering', '101'),
(2, 'Computer Science & Engineering', '130'),
(3, 'Electronics & Communication Engineering', '103'),
(4, 'Mechanical Engineering', '104');

-- --------------------------------------------------------

--
-- Table structure for table `education_details`
--

CREATE TABLE `education_details` (
  `usn` varchar(50) NOT NULL,
  `level` varchar(50) NOT NULL,
  `studied_in_karnataka` enum('YES','NO') DEFAULT NULL,
  `state` varchar(55) DEFAULT NULL,
  `reg_number` varchar(55) DEFAULT NULL,
  `passing_year` int(11) DEFAULT NULL,
  `obtained_marks` decimal(5,2) DEFAULT NULL,
  `max_marks` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `education_details`
--

INSERT INTO `education_details` (`usn`, `level`, `studied_in_karnataka`, `state`, `reg_number`, `passing_year`, `obtained_marks`, `max_marks`) VALUES
('4GE23CS416', 'X/CBSE/ICSE', 'YES', 'Karnataka', ' 20200077383', 2020, 537.00, 625.00),
('4GE23CS416', 'PUC/XII', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS416', 'Diploma', 'YES', 'Karnataka', '130CS20046', 2023, 785.00, 999.99),
('4GE23CS416', 'Degree', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS417', 'X/CBSE/ICSE', 'YES', 'Karnataka', ' 00ka00', 2019, 1.00, 625.00),
('4GE23CS417', 'PUC/XII', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS417', 'Diploma', 'YES', 'Karnataka', ' 01ka000', 2022, 2.00, 725.00),
('4GE23CS417', 'Degree', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS421', 'X/CBSE/ICSE', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS421', 'PUC/XII', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS421', 'Diploma', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS421', 'Degree', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS401', 'X/CBSE/ICSE', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS401', 'PUC/XII', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS401', 'Diploma', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS401', 'Degree', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS402', 'X/CBSE/ICSE', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS402', 'PUC/XII', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS402', 'Diploma', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS402', 'Degree', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS403', 'X/CBSE/ICSE', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS403', 'PUC/XII', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS403', 'Diploma', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CS403', 'Degree', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CE416', 'X/CBSE/ICSE', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CE416', 'PUC/XII', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CE416', 'Diploma', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CE416', 'Degree', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CE402', 'X/CBSE/ICSE', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CE402', 'PUC/XII', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CE402', 'Diploma', 'NO', '', '', 0, 0.00, 0.00),
('4GE23CE402', 'Degree', 'NO', '', '', 0, 0.00, 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `faculty`
--

CREATE TABLE `faculty` (
  `faculty_id` varchar(20) NOT NULL,
  `name` varchar(25) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone_no` varchar(15) NOT NULL,
  `designation` varchar(11) NOT NULL,
  `qualification` varchar(11) NOT NULL,
  `profilePhoto` longtext DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faculty`
--

INSERT INTO `faculty` (`faculty_id`, `name`, `email`, `phone_no`, `designation`, `qualification`, `profilePhoto`, `department_id`) VALUES
('123fac', 'ARUN', 'arun@gmail.com', '7896541236', 'Professor', 'ME', 'uploads\\8890189.png', 2),
('130', 'SWAROOPA A P', 'swaroop1812@gmail.com', '7698745896', 'Professor', 'puc', 'uploads/photos\\kothi.png', 2),
('4GE20', 'SANDEEP M', 'sandeep@gmail.com', '9535522469', 'Professor', 'PHD', 'uploads\\360_F_575216364_IrGn1B8XT0a3kse5vW7X5dg6mErnfyKQ.webp', 2),
('CE123', 'Raghu', 'raghu@gmail.com', '7896541230', 'Professor', 'ME', 'uploads\\pexels-magda-ehlers-pexels-4116639.jpg', 1),
('EC123', 'Ramu', 'ramu@gmail.com', '7896541230', 'Professor', 'ME', 'uploads\\kothi.png', 3),
('ME123', 'Ranjan', 'ranjan@gmail.com', '1236984758', 'Professor', 'ME', 'uploads\\pexels-magda-ehlers-pexels-4116639.jpg', 4);

-- --------------------------------------------------------

--
-- Table structure for table `hod_roles`
--

CREATE TABLE `hod_roles` (
  `HOD_id` int(25) NOT NULL,
  `department_id` int(11) NOT NULL,
  `faculty_id` varchar(20) NOT NULL,
  `assigned_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `end_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hod_roles`
--

INSERT INTO `hod_roles` (`HOD_id`, `department_id`, `faculty_id`, `assigned_date`, `end_date`) VALUES
(22, 2, '4GE20', '2025-04-12 18:30:00', '2025-04-13'),
(23, 2, '130', '2025-04-12 18:30:00', '2025-04-22'),
(24, 2, '4GE20', '2025-04-21 18:30:00', '2025-04-22'),
(25, 2, '130', '2025-04-21 18:30:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ia_marks`
--

CREATE TABLE `ia_marks` (
  `id` int(11) NOT NULL,
  `subject_id` varchar(24) DEFAULT NULL,
  `ia_type` varchar(255) DEFAULT NULL,
  `test_name` varchar(255) DEFAULT NULL,
  `max_marks` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ia_marks`
--

INSERT INTO `ia_marks` (`id`, `subject_id`, `ia_type`, `test_name`, `max_marks`) VALUES
(43, 'BCS301', 'Written Test', 'IA-1', 50),
(44, 'BCS301', 'Assignment', 'Assignment-1', 20),
(45, 'BCS302', 'Written Test', 'IA-1', 50),
(46, 'BCS302', 'Assignment', 'Assignment-1', 20),
(47, 'BCS303', 'Written Test', 'IA-1', 50),
(48, 'BCS303', 'Quiz', 'Q-1', 10),
(49, 'BCS304', 'Written Test', 'IA-1', 50),
(50, 'BCS304', 'Quiz', 'Q-1', 20),
(51, 'BCS306A', 'Written Test', 'IA-1', 50),
(52, 'BCS358A', 'Practical', 'LAB', 100),
(53, 'BCSL305', 'Practical', 'LAB', 100),
(54, 'BBOC407', 'Written Test', 'IA-1', 50),
(55, 'BBOC407', 'Assignment', 'Assignment-1', 20),
(56, 'BCS401', 'Written Test', 'IA-1', 50),
(57, 'BCS401', 'Quiz', 'Q-1', 10),
(58, 'BCS402', 'Written Test', 'IA-1', 50),
(59, 'BCS402', 'Assignment', 'Assignment-1', 20),
(60, 'BCS403', 'Written Test', 'IA-1', 50),
(61, 'BCS403', 'Practical', 'LAB', 100),
(62, 'BCS405A', 'Written Test', 'IA-1', 50),
(63, 'BCS405A', 'Quiz', 'Q-1', 20),
(64, 'BCSL404', 'Practical', 'LAB', 100),
(65, 'BCSL456D', 'Practical', 'LAB', 100),
(66, 'BCSL504', 'Practical', 'LAB1', 100);

-- --------------------------------------------------------

--
-- Table structure for table `schemes`
--

CREATE TABLE `schemes` (
  `scheme` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schemes`
--

INSERT INTO `schemes` (`scheme`) VALUES
('2021'),
('2022');

-- --------------------------------------------------------

--
-- Table structure for table `semesters`
--

CREATE TABLE `semesters` (
  `semester` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `semesters`
--

INSERT INTO `semesters` (`semester`) VALUES
(0),
(1),
(2),
(3),
(4),
(5),
(6),
(7),
(8);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(11) NOT NULL,
  `name` varchar(45) NOT NULL,
  `usn` varchar(20) NOT NULL,
  `father_name` varchar(55) DEFAULT NULL,
  `mother_name` varchar(55) DEFAULT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `aadhar` varchar(16) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(55) DEFAULT NULL,
  `reservation` varchar(55) DEFAULT NULL,
  `caste` varchar(55) DEFAULT NULL,
  `nationality` varchar(55) DEFAULT NULL,
  `religion` varchar(55) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `state` varchar(55) DEFAULT NULL,
  `city_type` enum('Urban','Rural') NOT NULL,
  `photo` longtext DEFAULT NULL,
  `permanent_address` text DEFAULT NULL,
  `correspondent_address` text DEFAULT NULL,
  `admission_quota` varchar(55) DEFAULT NULL,
  `seat_no` varchar(10) DEFAULT NULL,
  `rank` int(11) DEFAULT 0,
  `admission_date` date DEFAULT NULL,
  `seat_allotted_category` varchar(55) DEFAULT NULL,
  `actual_category` varchar(55) DEFAULT NULL,
  `semester` int(11) DEFAULT NULL,
  `department_id` int(11) NOT NULL,
  `batch` varchar(15) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `usn`, `father_name`, `mother_name`, `gender`, `aadhar`, `phone`, `email`, `reservation`, `caste`, `nationality`, `religion`, `dob`, `state`, `city_type`, `photo`, `permanent_address`, `correspondent_address`, `admission_quota`, `seat_no`, `rank`, `admission_date`, `seat_allotted_category`, `actual_category`, `semester`, `department_id`, `batch`, `status`) VALUES
(25, 'S P Darshan', '4GE23CS416', 'Prasanna S', 'Rekha M', 'Male', '449939519134', '7676324020', 'spdarshan252', 'GN', 'BESTHA', 'INDIAN', 'HINDU', '2004-07-02', 'KARNATAKA', 'Urban', 'uploads\\2d84aefa6c554b41a00b89ee301126b7_Screenshot 2025-04-13 051655.png', 'Chamarajanagar', 'Chamarajanagar', 'KCET', 'K3180', 1080, '2023-12-23', 'GN', 'CAT-1', 5, 2, '2022-23', 'Active'),
(26, 'SHABBU', '4GE23CS417', 'SHAKSHAVALI', 'HONNUR BEE', 'Male', '0000000000', '0000000000', 'shabbu@gmail.com', '2b', 'muslim', 'indian', 'muslim', '2002-01-01', 'karnataka', 'Urban', 'uploads\\kothi.png', 'chamarajanagara', 'chamarajanagara', 'cet', '00ge00', 1, '2023-01-01', '2b', '2b', 7, 2, '2022-23', 'active'),
(27, 'SWAROOPA A P', '4GE23CS421', '', '', '', '', '', '', '', '', '', '', NULL, '', '', 'uploads\\8045724.jpg', '', '', '', '', 0, NULL, '', '', 5, 2, '2022-23', 'active'),
(28, 'Ranjan', '4GE23CS401', '', '', '', '', '', '', '', '', '', '', NULL, '', '', 'uploads\\8890189.png', '', '', '', '', 0, NULL, '', '', 5, 2, '2022-23', 'active'),
(29, 'Ramu', '4GE23CS402', '', '', '', '', '', '', '', '', '', '', NULL, '', '', 'uploads\\kothi.png', '', '', '', '', 0, NULL, '', '', 5, 2, '2022-23', 'active'),
(30, 'Suman', '4GE23CS403', '', '', '', '', '', '', '', '', '', '', NULL, '', '', 'uploads\\pexels-magda-ehlers-pexels-4116639.jpg', '', '', '', '', 0, NULL, '', '', 5, 2, '2022-23', 'active'),
(31, 'Ravi', '4GE23CE416', '', '', '', '', '', '', '', '', '', '', NULL, '', '', 'uploads\\8045724.jpg', '', '', '', '', 0, NULL, '', '', 5, 1, '2022-23', 'active'),
(32, 'Sagar', '4GE23CE402', '', '', '', '', '', '', '', '', '', '', NULL, '', '', NULL, '', '', '', '', 0, NULL, '', '', 1, 1, '2022-23', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `student_marks`
--

CREATE TABLE `student_marks` (
  `id` int(11) NOT NULL,
  `usn` varchar(255) DEFAULT NULL,
  `test_id` int(11) DEFAULT NULL,
  `marks` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_marks`
--

INSERT INTO `student_marks` (`id`, `usn`, `test_id`, `marks`) VALUES
(54, '4GE23CS416', 43, 45),
(55, '4GE23CS416', 44, 18),
(56, '4GE23CS416', 45, 48),
(57, '4GE23CS416', 46, 17),
(58, '4GE23CS416', 47, 45),
(59, '4GE23CS416', 48, 9),
(60, '4GE23CS416', 49, 48),
(61, '4GE23CS416', 50, 17),
(62, '4GE23CS416', 51, 44),
(63, '4GE23CS416', 52, 98),
(64, '4GE23CS416', 53, 97),
(65, '4GE23CS416', 54, 47),
(66, '4GE23CS416', 55, 18),
(67, '4GE23CS416', 56, 46),
(68, '4GE23CS416', 57, 8),
(69, '4GE23CS416', 58, 45),
(70, '4GE23CS416', 59, 20),
(71, '4GE23CS416', 60, 48),
(72, '4GE23CS416', 61, 95),
(73, '4GE23CS416', 62, 45),
(74, '4GE23CS416', 63, 17),
(75, '4GE23CS416', 64, 96),
(76, '4GE23CS416', 65, 97),
(77, '4GE23CS416', 66, 50);

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subject_code` varchar(50) NOT NULL,
  `subject_name` varchar(255) NOT NULL,
  `scheme` varchar(11) NOT NULL,
  `department_id` int(11) NOT NULL,
  `semester` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subject_code`, `subject_name`, `scheme`, `department_id`, `semester`) VALUES
('BBOC407', 'Biology for Engineers', '2022', 2, 4),
('BCS301', 'Mathematics for Computer Science', '2022', 2, 3),
('BCS302', 'Digital Design and Computer Organisation', '2022', 2, 3),
('BCS303', 'Operating System ', '2022', 2, 3),
('BCS304', 'Data Structures and Application', '2022', 2, 3),
('BCS306A', 'OOPS With Java', '2022', 2, 3),
('BCS358A', 'Data Analytics With Excel', '2022', 2, 3),
('BCS401', 'Analysis and Design of Algorithms', '2022', 2, 4),
('BCS402', 'Microcontroller', '2022', 2, 4),
('BCS403', 'Database Management System', '2022', 2, 4),
('BCS405A', 'Discrete Mathematical Structures', '2022', 2, 4),
('BCS501', 'Software Engineeering and Project Management', '2022', 2, 5),
('BCS502', 'Computer Network', '2022', 2, 5),
('BCS503', 'Theory of Computaion', '2022', 2, 5),
('BCS515B', 'Artificial Intelligence', '2022', 2, 5),
('BCSL305', 'Data Structures Laboratory', '2022', 2, 3),
('BCSL404', 'Analysis and Design of Algorithms Laboratory', '2022', 2, 4),
('BCSL456D', 'Technical Writing using Latex', '2022', 2, 4),
('BCSL504', 'Web Technology Lab', '2022', 2, 5);

-- --------------------------------------------------------

--
-- Table structure for table `subject_assignments`
--

CREATE TABLE `subject_assignments` (
  `assignment_id` int(11) NOT NULL,
  `faculty_id` varchar(25) NOT NULL,
  `subject_code` varchar(20) NOT NULL,
  `semester` int(11) NOT NULL,
  `batch` varchar(50) NOT NULL,
  `department_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subject_assignments`
--

INSERT INTO `subject_assignments` (`assignment_id`, `faculty_id`, `subject_code`, `semester`, `batch`, `department_id`) VALUES
(109, '4GE20', 'BCS301', 3, '2022-23', 2),
(110, '4GE20', 'BCS302', 3, '2022-23', 2),
(111, '4GE20', 'BCS303', 3, '2022-23', 2),
(112, '4GE20', 'BCS304', 3, '2022-23', 2),
(113, '4GE20', 'BCS306A', 3, '2022-23', 2),
(114, '4GE20', 'BCS358A', 3, '2022-23', 2),
(115, '4GE20', 'BCSL305', 3, '2022-23', 2),
(116, '4GE20', 'BBOC407', 4, '2022-23', 2),
(117, '4GE20', 'BCS401', 4, '2022-23', 2),
(118, '4GE20', 'BCS402', 4, '2022-23', 2),
(119, '4GE20', 'BCS403', 4, '2022-23', 2),
(120, '4GE20', 'BCS405A', 4, '2022-23', 2),
(121, '4GE20', 'BCSL404', 4, '2022-23', 2),
(122, '4GE20', 'BCSL456D', 4, '2022-23', 2),
(123, '4GE20', 'BCS501', 5, '2022-23', 2),
(124, '4GE20', 'BCS502', 5, '2022-23', 2),
(125, '4GE20', 'BCS503', 5, '2022-23', 2),
(126, '4GE20', 'BCS515B', 5, '2022-23', 2),
(127, '4GE20', 'BCSL504', 5, '2022-23', 2);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` varchar(55) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','student','professor','office','hod') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `department_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `password`, `role`, `created_at`, `department_id`) VALUES
('11', '11', 'office', '2025-03-21 22:04:56', NULL),
('4GE23CS416', 'student', 'student', '2025-04-13 01:13:55', 2),
('4GE20', 'faculty123', 'professor', '2025-04-13 01:17:15', 2),
('130', 'faculty123', 'hod', '2025-04-13 01:57:36', 2),
('1', '1', 'hod', '2025-04-22 08:15:02', NULL),
('11', '', 'admin', '2025-04-22 08:15:39', NULL),
('01', '1', 'admin', '2025-04-22 08:17:46', NULL),
('4GE23CS417', 'student123', 'student', '2025-04-22 08:52:36', 2),
('123fac', 'faculty123', 'professor', '2025-04-22 09:05:40', 2),
('4GE23CS421', 'student123', 'student', '2025-04-28 06:57:59', NULL),
('4GE23CS401', 'student123', 'student', '2025-04-28 06:59:08', NULL),
('4GE23CS402', 'student123', 'student', '2025-04-28 07:00:13', NULL),
('4GE23CS403', 'student123', 'student', '2025-04-28 07:00:54', NULL),
('4GE23CE416', 'student123', 'student', '2025-04-28 07:01:55', NULL),
('4GE23CE402', 'student123', 'student', '2025-04-28 07:03:04', NULL),
('CE123', 'faculty123', 'professor', '2025-04-28 07:04:27', 1),
('ME123', 'faculty123', 'professor', '2025-04-28 07:05:47', 4),
('EC123', 'faculty123', 'professor', '2025-04-28 07:06:54', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `batches`
--
ALTER TABLE `batches`
  ADD PRIMARY KEY (`batch`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`),
  ADD UNIQUE KEY `hod_id` (`hod_id`);

--
-- Indexes for table `education_details`
--
ALTER TABLE `education_details`
  ADD KEY `edu_usn` (`usn`);

--
-- Indexes for table `faculty`
--
ALTER TABLE `faculty`
  ADD UNIQUE KEY `faculty_id` (`faculty_id`),
  ADD KEY `fac_dip` (`department_id`);

--
-- Indexes for table `hod_roles`
--
ALTER TABLE `hod_roles`
  ADD PRIMARY KEY (`HOD_id`),
  ADD KEY `hod_dip` (`department_id`),
  ADD KEY `hod_fac` (`faculty_id`);

--
-- Indexes for table `ia_marks`
--
ALTER TABLE `ia_marks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_sub_id` (`subject_id`);

--
-- Indexes for table `schemes`
--
ALTER TABLE `schemes`
  ADD PRIMARY KEY (`scheme`);

--
-- Indexes for table `semesters`
--
ALTER TABLE `semesters`
  ADD PRIMARY KEY (`semester`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usn` (`usn`),
  ADD KEY `std_sem` (`semester`),
  ADD KEY `std_dip` (`department_id`),
  ADD KEY `fk_students_batch` (`batch`);

--
-- Indexes for table `student_marks`
--
ALTER TABLE `student_marks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usn` (`usn`,`test_id`),
  ADD KEY `fk_test_id` (`test_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subject_code`),
  ADD KEY `sub_dep` (`department_id`),
  ADD KEY `sub_sem` (`semester`),
  ADD KEY `sub_schem` (`scheme`);

--
-- Indexes for table `subject_assignments`
--
ALTER TABLE `subject_assignments`
  ADD PRIMARY KEY (`assignment_id`),
  ADD UNIQUE KEY `subject_code` (`subject_code`,`semester`,`batch`),
  ADD KEY `fk_faculty_id` (`faculty_id`),
  ADD KEY `fk_semester` (`semester`),
  ADD KEY `fk_batch` (`batch`),
  ADD KEY `fk_department_id` (`department_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD KEY `user_dip` (`department_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `hod_roles`
--
ALTER TABLE `hod_roles`
  MODIFY `HOD_id` int(25) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `ia_marks`
--
ALTER TABLE `ia_marks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `student_marks`
--
ALTER TABLE `student_marks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT for table `subject_assignments`
--
ALTER TABLE `subject_assignments`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `education_details`
--
ALTER TABLE `education_details`
  ADD CONSTRAINT `edu_usn` FOREIGN KEY (`usn`) REFERENCES `students` (`usn`) ON DELETE CASCADE;

--
-- Constraints for table `faculty`
--
ALTER TABLE `faculty`
  ADD CONSTRAINT `fac_dip` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE CASCADE;

--
-- Constraints for table `hod_roles`
--
ALTER TABLE `hod_roles`
  ADD CONSTRAINT `hod_dip` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hod_fac` FOREIGN KEY (`faculty_id`) REFERENCES `faculty` (`faculty_id`) ON DELETE CASCADE;

--
-- Constraints for table `ia_marks`
--
ALTER TABLE `ia_marks`
  ADD CONSTRAINT `fk_sub_id` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_code`);

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `fk_students_batch` FOREIGN KEY (`batch`) REFERENCES `batches` (`batch`) ON DELETE CASCADE,
  ADD CONSTRAINT `std_dip` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `std_sem` FOREIGN KEY (`semester`) REFERENCES `semesters` (`semester`) ON DELETE CASCADE;

--
-- Constraints for table `student_marks`
--
ALTER TABLE `student_marks`
  ADD CONSTRAINT `fk_test_id` FOREIGN KEY (`test_id`) REFERENCES `ia_marks` (`id`),
  ADD CONSTRAINT `fk_usn` FOREIGN KEY (`usn`) REFERENCES `students` (`usn`);

--
-- Constraints for table `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `sub_dep` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sub_schem` FOREIGN KEY (`scheme`) REFERENCES `schemes` (`scheme`) ON DELETE CASCADE,
  ADD CONSTRAINT `sub_sem` FOREIGN KEY (`semester`) REFERENCES `semesters` (`semester`) ON DELETE CASCADE;

--
-- Constraints for table `subject_assignments`
--
ALTER TABLE `subject_assignments`
  ADD CONSTRAINT `fk_batch` FOREIGN KEY (`batch`) REFERENCES `batches` (`batch`),
  ADD CONSTRAINT `fk_department_id` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  ADD CONSTRAINT `fk_faculty_id` FOREIGN KEY (`faculty_id`) REFERENCES `faculty` (`faculty_id`),
  ADD CONSTRAINT `fk_semester` FOREIGN KEY (`semester`) REFERENCES `semesters` (`semester`),
  ADD CONSTRAINT `fk_subject` FOREIGN KEY (`subject_code`) REFERENCES `subjects` (`subject_code`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `user_dip` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
