-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Apr 15, 2026 at 08:38 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `greenfield_hub`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(50) NOT NULL,
  `storage_type` varchar(50) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `storage_type`, `notes`) VALUES
(1, 'Vegetables', NULL, NULL),
(2, 'Fruits', NULL, NULL),
(3, 'Dairy', NULL, NULL),
(4, 'Seasonal', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `farmers`
--

CREATE TABLE `farmers` (
  `farmer_id` int(11) NOT NULL,
  `farmer_name` varchar(100) NOT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `farm_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `farmers`
--

INSERT INTO `farmers` (`farmer_id`, `farmer_name`, `phone_number`, `email`, `address`, `farm_name`) VALUES
(1, 'Michael Divine', '07123456789', 'greenfieldfarm@email.com', '19 Greenfield Lane', 'Greenfield Farm'),
(2, 'Mason Fitzpatrick', '07111111111', 'masonfarmer@greenfieldhub.com', '12 Oak Farm Road, Countryside CF10 2AB', 'Oak Valley Farm'),
(3, 'Temitope Ibrahim', '07222222222', 'temitopefarmer@greenfieldhub.com', '8 Riverbank Lane, Countryside CF14 5TT', 'Riverbank Produce Farm');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `produce_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `produce`
--

CREATE TABLE `produce` (
  `produce_id` int(11) NOT NULL,
  `produce_name` varchar(100) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `quantity_available` int(11) DEFAULT 0,
  `farmer_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `harvest_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `storage_location` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produce`
--

INSERT INTO `produce` (`produce_id`, `produce_name`, `unit_price`, `quantity_available`, `farmer_id`, `category_id`, `harvest_date`, `expiry_date`, `storage_location`) VALUES
(1, 'Carrots', 1.50, 120, 1, 1, '2026-03-08', '2026-04-10', 'Cold Room A'),
(2, 'Strawberries', 3.20, 18, 1, 2, '2026-03-10', '2026-03-16', 'Cold Room B'),
(3, 'Milk', 1.20, 65, 1, 3, '2026-03-07', '2026-03-18', 'Refrigerated Shelf 2'),
(4, 'Pumpkin', 4.00, 40, 1, 4, NULL, NULL, NULL),
(5, 'Tomatoes', 2.30, 40, 1, 1, '2026-03-09', '2026-04-12', 'Cold Room A'),
(6, 'Broccoli', 2.50, 22, 1, 1, '2026-03-20', '2026-04-18', 'Cold Room A'),
(7, 'Lettuce', 1.80, 45, 2, 1, '2026-03-05', '2026-04-09', 'Cold Room A'),
(8, 'Cucumbers', 1.90, 35, 2, 1, '2026-03-14', '2026-04-10', 'Cold Room B'),
(9, 'Potatoes', 3.40, 90, 1, 1, '2026-03-01', '2026-05-01', 'Dry Storage'),
(10, 'Onions', 2.10, 75, 3, 1, '2026-03-02', '2026-04-30', 'Dry Storage'),
(11, 'Bananas', 2.60, 55, 2, 2, '2026-03-10', '2026-03-18', 'Cold Room B'),
(12, 'Grapes', 3.80, 28, 3, 2, '2026-03-09', '2026-03-17', 'Cold Room B'),
(13, 'Cheese', 4.20, 30, 1, 3, '2026-03-07', '2026-04-20', 'Refrigerated Shelf 2'),
(14, 'Yoghurt', 1.40, 48, 1, 3, '2026-03-08', '2026-03-25', 'Refrigerated Shelf 2'),
(15, 'Butternut Squash', 3.60, 26, 3, 4, '2026-03-01', '2026-04-25', 'Dry Storage'),
(16, 'Pears', 2.70, 37, 2, 2, '2026-03-06', '2026-03-22', 'Cold Room B');

-- --------------------------------------------------------

--
-- Table structure for table `stock`
--

CREATE TABLE `stock` (
  `stock_id` int(11) NOT NULL,
  `produce_id` int(11) NOT NULL,
  `quantity_available` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(55) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `user_role` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone_number` varchar(15) DEFAULT NULL,
  `registration_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `username`, `password_hash`, `user_role`, `email`, `phone_number`, `registration_date`) VALUES
(1, 'Divine', 'michaelfamirojudivine@gmail.com', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'customer', 'michaelfamirojudivine@gmail.com', '07446745844', '2026-04-14 19:07:46'),
(2, 'mason fitzap', 'mason@gmail.com', '$2y$10$K5sOG81lI1AioaNgXOFNMOQSasKqbnqY0Nb3ptavbUDikQrmmBUgm', 'customer', 'mason@gmail.com', '+447446745845', '2026-04-14 19:51:32'),
(3, 'Admin User', 'admin', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'admin', 'admin@greenfieldhub.com', '07000000000', '2026-04-14 23:08:52'),
(4, 'Mason Fitzpatrick', 'masonfarmer', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'farmer', 'masonfarmer@greenfieldhub.com', '07111111111', '2026-04-14 23:09:49'),
(5, 'Temitope Ibrahim', 'temitopefarmer', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'farmer', 'temitopefarmer@greenfieldhub.com', '07222222222', '2026-04-14 23:09:49'),
(6, 'Greenfield Farmer', 'greenfieldfarmer', '$2y$10$BA/dTy1yIPzpCdzbe5rf9uOtWGfkp86mEgZk3ltq0iU.1s8U3C6MW', 'farmer', 'farmer@greenfieldhub.com', '07333333333', '2026-04-14 23:09:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `farmers`
--
ALTER TABLE `farmers`
  ADD PRIMARY KEY (`farmer_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`);

--
-- Indexes for table `produce`
--
ALTER TABLE `produce`
  ADD PRIMARY KEY (`produce_id`);

--
-- Indexes for table `stock`
--
ALTER TABLE `stock`
  ADD PRIMARY KEY (`stock_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `farmers`
--
ALTER TABLE `farmers`
  MODIFY `farmer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `produce`
--
ALTER TABLE `produce`
  MODIFY `produce_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `stock`
--
ALTER TABLE `stock`
  MODIFY `stock_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
