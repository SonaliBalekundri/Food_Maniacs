-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 19, 2021 at 07:11 PM
-- Server version: 10.4.16-MariaDB
-- PHP Version: 7.4.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `foodmaniacs`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `Username` varchar(20) NOT NULL,
  `password` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`Username`, `password`) VALUES
('admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `donate_food`
--

CREATE TABLE `donate_food` (
  `Name` varchar(25) NOT NULL,
  `Contact` varchar(20) NOT NULL,
  `Email-id` varchar(20) NOT NULL,
  `Address` text NOT NULL,
  `Food Type` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `donate_food`
--

INSERT INTO `donate_food` (`Name`, `Contact`, `Email-id`, `Address`, `Food Type`) VALUES
('Anjali', '1234567890', 'anu@gmail.com', 'Bangalore', 'Rice'),
('Sahil Mukadam', '8050321113', 'abc@gmail.com', 'Belagavi', 'Pasta'),
('Sonu', '903696000', 'asd@gmail.com', 'goa', 'chicken kadai');

-- --------------------------------------------------------

--
-- Table structure for table `donate_money`
--

CREATE TABLE `donate_money` (
  `Name` varchar(25) NOT NULL,
  `Contact` varchar(20) NOT NULL,
  `Email-id` varchar(20) NOT NULL,
  `Amount` varchar(10) NOT NULL,
  `Transaction id` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `donate_money`
--

INSERT INTO `donate_money` (`Name`, `Contact`, `Email-id`, `Amount`, `Transaction id`) VALUES
('Ramesh', '123456789', 'Balappa@hotmail.com', '3000', 'T1014125102541001');

-- --------------------------------------------------------

--
-- Table structure for table `donate_other_items`
--

CREATE TABLE `donate_other_items` (
  `Name` varchar(25) NOT NULL,
  `Contact` varchar(20) NOT NULL,
  `Email-id` varchar(20) NOT NULL,
  `Address` varchar(20) NOT NULL,
  `Type` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `donate_other_items`
--

INSERT INTO `donate_other_items` (`Name`, `Contact`, `Email-id`, `Address`, `Type`) VALUES
('Sonali Balekundri', '9036893641', 'sonu@gmail.com', 'Mumbai', 'Clothes');

-- --------------------------------------------------------

--
-- Table structure for table `new_account`
--

CREATE TABLE `new_account` (
  `Name` varchar(25) NOT NULL,
  `Contact` varchar(20) NOT NULL,
  `Email-id` varchar(30) NOT NULL,
  `Password` varchar(20) NOT NULL,
  `Confirm Password` varchar(20) NOT NULL,
  `Address` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `new_account`
--

INSERT INTO `new_account` (`Name`, `Contact`, `Email-id`, `Password`, `Confirm Password`, `Address`) VALUES
('Sahil', '8050321113', 's@gmail.com', 'sahil', 'sahil', 'belgaum');

-- --------------------------------------------------------

--
-- Table structure for table `receive_food`
--

CREATE TABLE `receive_food` (
  `Name` varchar(25) NOT NULL,
  `Contact` varchar(20) NOT NULL,
  `Email-id` varchar(20) NOT NULL,
  `Quantity` varchar(10) NOT NULL,
  `Address` varchar(50) NOT NULL,
  `Purpose` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `receive_food`
--

INSERT INTO `receive_food` (`Name`, `Contact`, `Email-id`, `Quantity`, `Address`, `Purpose`) VALUES
('Priyanka', '3456789012', 'priya@gmail.com', '69', 'brand galli', 'donation to poor'),
('Sonali Balekundri', '9449043663', 'bale@gmail.com', '5', 'Goa', 'Donation for the poor.');

-- --------------------------------------------------------

--
-- Table structure for table `receive_other_items`
--

CREATE TABLE `receive_other_items` (
  `Name` varchar(25) NOT NULL,
  `Contact` varchar(20) NOT NULL,
  `Email-id` varchar(25) NOT NULL,
  `Type` varchar(25) NOT NULL,
  `Quantity` varchar(10) NOT NULL,
  `Address` text NOT NULL,
  `Purpose` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `receive_other_items`
--

INSERT INTO `receive_other_items` (`Name`, `Contact`, `Email-id`, `Type`, `Quantity`, `Address`, `Purpose`) VALUES
('Sahil Mukadam', '1234567890', 's.69@hotmail.com', 'laptop', '3', 'Kolhapur', 'To donate at schools.'),
('Zoya', '567890123', 'z@gmail.com', 'books', '7', 'belgaum', 'study');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`password`);

--
-- Indexes for table `donate_food`
--
ALTER TABLE `donate_food`
  ADD PRIMARY KEY (`Contact`);

--
-- Indexes for table `donate_money`
--
ALTER TABLE `donate_money`
  ADD PRIMARY KEY (`Contact`);

--
-- Indexes for table `donate_other_items`
--
ALTER TABLE `donate_other_items`
  ADD PRIMARY KEY (`Contact`);

--
-- Indexes for table `new_account`
--
ALTER TABLE `new_account`
  ADD PRIMARY KEY (`Contact`);

--
-- Indexes for table `receive_food`
--
ALTER TABLE `receive_food`
  ADD PRIMARY KEY (`Contact`);

--
-- Indexes for table `receive_other_items`
--
ALTER TABLE `receive_other_items`
  ADD PRIMARY KEY (`Contact`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
