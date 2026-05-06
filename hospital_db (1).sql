-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 06, 2026 at 04:11 PM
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
-- Database: `hospital_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `appointment_date` date NOT NULL,
  `status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `patient_id`, `doctor_id`, `appointment_date`, `status`) VALUES
(1, 1, 1, '2026-03-15', 'Approved'),
(2, 2, 2, '2026-03-11', 'Approved'),
(3, 5, 5, '2026-03-12', 'Booked'),
(4, 5, 3, '2026-03-22', 'Approved'),
(5, 5, 5, '2026-03-22', 'Booked'),
(6, 3, 2, '2026-03-22', 'Approved'),
(7, 1, 5, '2026-03-12', 'Booked'),
(8, 6, 4, '2026-11-22', 'Rejected'),
(9, 1, 2, '2027-02-11', 'Rejected'),
(10, 1, 3, '2026-11-22', 'Approved'),
(11, 2, 2, '2026-04-29', 'Rejected'),
(12, 2, 6, '2026-10-22', 'Booked');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `specialization` varchar(100) NOT NULL,
  `fees` int(11) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`id`, `name`, `specialization`, `fees`, `password`) VALUES
(1, 'Dr Virat', 'skin', 1000, '1234'),
(2, 'Dr Rohit', 'Dentist', 1000, '1234'),
(3, 'Dr Rahul', 'heart', 1000, '1234'),
(4, 'Dr Dhoni', 'Child Specialist', 1000, '1234'),
(6, 'akshay kumar', 'eye', 1000, '1234');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `age` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `name`, `email`, `password`, `phone`, `gender`, `age`) VALUES
(1, 'Rohan Walke', 'rohan12@gmail.com', '1234', '9090909090', 'Male', 21),
(2, 'sanket bawdhankar', 'sanket12@gmail.com', '1234', '8625078387', 'Male', 21),
(3, 'sumit kapare ', 'sumit12@gmail.com', '1234', '8765432456', 'Male', 21),
(4, 'akshay kumar', 'akki12@gmail.com', '1234', '9090909090', 'Male', 55),
(5, 'Om acharya', 'om12@gmail.com', '1234', '4374748859', 'Male', 21),
(6, 'Vishal Pawar', 'vishal12@gmail.com', '1234', '1265762781', 'Male', 22),
(7, 'Arjun Patil', 'arjun12@gmail.com', '1234', '', 'Male', 23);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
