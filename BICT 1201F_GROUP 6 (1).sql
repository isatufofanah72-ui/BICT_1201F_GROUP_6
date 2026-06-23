-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 23, 2026 at 02:26 AM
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
-- Database: `market_stall_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `allocations`
--

CREATE TABLE `allocations` (
  `allocation_id` int(11) NOT NULL,
  `stall_id` int(11) NOT NULL,
  `vendor_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `allocation_status` enum('Active','Expired','Terminated') NOT NULL DEFAULT 'Active',
  `allocated_by` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `allocations`
--

INSERT INTO `allocations` (`allocation_id`, `stall_id`, `vendor_id`, `start_date`, `end_date`, `allocation_status`, `allocated_by`) VALUES
(1, 1, 1, '2025-01-01', '2025-12-31', 'Expired', 'Market Manager - Freetown'),
(2, 2, 2, '2025-02-01', '2026-01-31', 'Expired', 'Market Manager - Freetown'),
(3, 3, 3, '2025-03-01', '2026-02-28', 'Expired', 'Market Manager - Freetown'),
(4, 5, 7, '2025-01-15', '2025-12-31', 'Expired', 'Market Manager - Freetown'),
(5, 6, 8, '2025-04-01', '2026-03-31', 'Expired', 'Market Manager - Freetown'),
(6, 8, 4, '2025-05-01', '2026-04-30', 'Expired', 'Market Manager - kono'),
(7, 9, 5, '2025-01-10', '2026-01-09', 'Expired', 'Market Manager - Bo'),
(8, 10, 9, '2025-06-01', '2026-05-31', 'Expired', 'Market Manager - Bo'),
(9, 11, 6, '2025-03-15', '2026-03-14', 'Expired', 'Market Manager - Kenema'),
(10, 13, 10, '2025-07-01', '2026-06-30', 'Active', 'Market Manager - Makeni'),
(11, 15, 2, '2024-06-01', '2024-12-31', 'Expired', 'Market Manager - Freetown');

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

CREATE TABLE `complaints` (
  `complaint_id` int(11) NOT NULL,
  `vendor_id` int(11) NOT NULL,
  `stall_id` int(11) NOT NULL,
  `complaint_date` date NOT NULL DEFAULT curdate(),
  `description` text NOT NULL,
  `status` enum('Open','In Progress','Resolved') NOT NULL DEFAULT 'Open'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `complaints`
--

INSERT INTO `complaints` (`complaint_id`, `vendor_id`, `stall_id`, `complaint_date`, `description`, `status`) VALUES
(1, 1, 1, '2025-02-10', 'Roof leaking during heavy rain, causing damage to goods.', 'Resolved'),
(2, 3, 3, '2025-04-05', 'Neighbouring stall playing loud music disrupting business.', 'In Progress'),
(3, 5, 9, '2025-03-18', 'Inadequate lighting in the stall area during evening trading hours.', 'Open'),
(4, 7, 5, '2025-02-28', 'Drainage system blocked near stall causing bad odour.', 'Resolved'),
(5, 2, 2, '2025-05-10', 'Requesting stall expansion due to increased stock volume.', 'Open');

-- --------------------------------------------------------

--
-- Table structure for table `markets`
--

CREATE TABLE `markets` (
  `market_id` int(11) NOT NULL,
  `market_name` varchar(100) NOT NULL,
  `location` varchar(150) NOT NULL,
  `city` varchar(80) NOT NULL DEFAULT 'Freetown',
  `total_stalls` int(11) NOT NULL,
  `open_days` varchar(50) NOT NULL DEFAULT 'Mon-Sat',
  `created_at` date NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `markets`
--

INSERT INTO `markets` (`market_id`, `market_name`, `location`, `city`, `total_stalls`, `open_days`, `created_at`) VALUES
(1, 'Freetown Central Market', 'Wallace Johnson Street, Central Freetown', 'Freetown', 120, 'Mon-Sat', '2026-06-10'),
(2, 'Lumley Beach Market', 'Lumley Beach Road', 'Freetown', 60, 'Mon-Sun', '2026-06-10'),
(3, 'Bo City Market', 'Main Street, Bo', 'Bo', 80, 'Mon-Sat', '2026-06-10'),
(4, 'Kenema Market', 'Hangha Road, Kenema', 'Kenema', 70, 'Mon-Sat', '2026-06-10'),
(5, 'Makeni Central Market', 'Teko Road, Makeni', 'Makeni', 50, 'Tue-Sun', '2026-06-10');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `allocation_id` int(11) NOT NULL,
  `amount_paid` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` enum('Cash','Mobile Money','Bank Transfer') NOT NULL DEFAULT 'Cash',
  `receipt_number` varchar(50) NOT NULL,
  `months_covered` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `allocation_id`, `amount_paid`, `payment_date`, `payment_method`, `receipt_number`, `months_covered`) VALUES
(1, 1, 350000.00, '2025-01-05', 'Cash', 'RCP-2025-001', 1),
(2, 1, 350000.00, '2025-02-04', 'Mobile Money', 'RCP-2025-002', 1),
(3, 1, 350000.00, '2025-03-03', 'Cash', 'RCP-2025-003', 1),
(4, 2, 420000.00, '2025-02-10', 'Bank Transfer', 'RCP-2025-004', 1),
(5, 2, 420000.00, '2025-03-08', 'Cash', 'RCP-2025-005', 1),
(6, 3, 500000.00, '2025-03-12', 'Mobile Money', 'RCP-2025-006', 1),
(7, 3, 1000000.00, '2025-04-01', 'Bank Transfer', 'RCP-2025-007', 2),
(8, 4, 200000.00, '2025-01-20', 'Cash', 'RCP-2025-008', 1),
(9, 5, 300000.00, '2025-04-05', 'Cash', 'RCP-2025-009', 1),
(10, 6, 250000.00, '2025-05-10', 'Mobile Money', 'RCP-2025-010', 1),
(11, 7, 220000.00, '2025-01-15', 'Cash', 'RCP-2025-011', 1),
(12, 7, 220000.00, '2025-02-14', 'Cash', 'RCP-2025-012', 1),
(13, 8, 310000.00, '2025-06-05', 'Bank Transfer', 'RCP-2025-013', 1),
(14, 9, 290000.00, '2025-03-20', 'Cash', 'RCP-2025-014', 1),
(15, 10, 240000.00, '2025-07-08', 'Mobile Money', 'RCP-2025-015', 1);

-- --------------------------------------------------------

--
-- Table structure for table `stallcategories`
--

CREATE TABLE `stallcategories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stallcategories`
--

INSERT INTO `stallcategories` (`category_id`, `category_name`, `description`) VALUES
(1, 'Food & Beverages', 'Fresh food, cooked meals, drinks and snacks'),
(2, 'Clothing & Textiles', 'Fabric, clothes, shoes and accessories'),
(3, 'Electronics', 'Mobile phones, accessories and small electronics'),
(4, 'Produce & Vegetables', 'Fresh fruits, vegetables and farm produce'),
(5, 'Crafts & Artwork', 'Handmade crafts, artwork and cultural items'),
(6, 'Pharmaceuticals', 'Over-the-counter medicines and health products');

-- --------------------------------------------------------

--
-- Table structure for table `stalls`
--

CREATE TABLE `stalls` (
  `stall_id` int(11) NOT NULL,
  `market_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `stall_number` varchar(20) NOT NULL,
  `size_sqm` decimal(5,2) NOT NULL,
  `monthly_rent` decimal(10,2) NOT NULL,
  `status` enum('Available','Occupied','Under Maintenance') NOT NULL DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stalls`
--

INSERT INTO `stalls` (`stall_id`, `market_id`, `category_id`, `stall_number`, `size_sqm`, `monthly_rent`, `status`) VALUES
(1, 1, 1, 'FCM-A01', 12.00, 367500.00, 'Occupied'),
(2, 1, 2, 'FCM-A02', 15.00, 441000.00, 'Occupied'),
(3, 1, 3, 'FCM-B01', 10.00, 525000.00, 'Occupied'),
(4, 1, 4, 'FCM-B02', 18.00, 294000.00, 'Occupied'),
(5, 1, 5, 'FCM-C01', 8.00, 210000.00, 'Occupied'),
(6, 2, 1, 'LBM-A01', 10.00, 300000.00, 'Occupied'),
(7, 2, 2, 'LBM-A02', 12.00, 380000.00, 'Available'),
(8, 2, 4, 'LBM-B01', 20.00, 250000.00, 'Occupied'),
(9, 3, 1, 'BCM-A01', 14.00, 220000.00, 'Occupied'),
(10, 3, 6, 'BCM-A02', 9.00, 310000.00, 'Occupied'),
(11, 4, 2, 'KEM-A01', 11.00, 290000.00, 'Occupied'),
(12, 4, 4, 'KEM-B01', 16.00, 210000.00, 'Available'),
(13, 5, 1, 'MAK-A01', 13.00, 240000.00, 'Occupied'),
(14, 5, 3, 'MAK-A02', 8.00, 460000.00, 'Under Maintenance'),
(15, 1, 6, 'FCM-D01', 7.00, 336000.00, 'Occupied');

-- --------------------------------------------------------

--
-- Table structure for table `vendors`
--

CREATE TABLE `vendors` (
  `vendor_id` int(11) NOT NULL,
  `first_name` varchar(80) NOT NULL,
  `last_name` varchar(80) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `email` varchar(120) DEFAULT NULL,
  `national_id` varchar(50) NOT NULL,
  `address` varchar(200) DEFAULT NULL,
  `registered_date` date NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vendors`
--

INSERT INTO `vendors` (`vendor_id`, `first_name`, `last_name`, `phone_number`, `email`, `national_id`, `address`, `registered_date`) VALUES
(1, 'Aminata', 'Koroma', '+23276100001', 'aminata.k@gmail.com', 'SL-NID-10001', '12 Kissy Road, Freetown', '2026-06-10'),
(2, 'Mohamed', 'Sesay', '+23276100002', 'msesay@yahoo.com', 'SL-NID-10002', '5 Wellington Street, Freetown', '2026-06-10'),
(3, 'Fatmata', 'Bangura', '+23276199003', NULL, 'SL-NID-10003', '3 Lumley Village, Freetown', '2026-06-10'),
(4, 'Ibrahim', 'Conteh', '+23276100004', 'i.conteh@gmail.com', 'SL-NID-10004', '8 Bo Highway, Bo', '2026-06-10'),
(5, 'Mariama', 'Turay', '+23276100005', NULL, 'SL-NID-10005', '22 Kenema Town, Kenema', '2026-06-10'),
(6, 'Sorie', 'Kamara', '+23276100006', 'soriekam@gmail.com', 'SL-NID-10006', '14 Teko Road, Makeni', '2026-06-10'),
(7, 'Hawa', 'Jalloh', '+23276100007', 'hawa.j@outlook.com', 'SL-NID-10007', '7 Congo Town, Freetown', '2026-06-10'),
(8, 'Bockarie', 'Musa', '+23276100008', NULL, 'SL-NID-10008', '19 Lumley Road, Freetown', '2026-06-10'),
(9, 'Adama', 'Fofanah', '+23276100009', 'adama.f@gmail.com', 'SL-NID-10009', '2 Dambara Road, Bo', '2026-06-10'),
(10, 'Isatu', 'Kanu', '+23276100010', 'isatu.kanu@gmail.com', 'SL-NID-10010', '11 Hangha Road, Kenema', '2026-06-10');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `allocations`
--
ALTER TABLE `allocations`
  ADD PRIMARY KEY (`allocation_id`),
  ADD KEY `stall_id` (`stall_id`),
  ADD KEY `vendor_id` (`vendor_id`);

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`complaint_id`),
  ADD KEY `vendor_id` (`vendor_id`),
  ADD KEY `stall_id` (`stall_id`);

--
-- Indexes for table `markets`
--
ALTER TABLE `markets`
  ADD PRIMARY KEY (`market_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD UNIQUE KEY `receipt_number` (`receipt_number`),
  ADD KEY `allocation_id` (`allocation_id`);

--
-- Indexes for table `stallcategories`
--
ALTER TABLE `stallcategories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `stalls`
--
ALTER TABLE `stalls`
  ADD PRIMARY KEY (`stall_id`),
  ADD KEY `market_id` (`market_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `vendors`
--
ALTER TABLE `vendors`
  ADD PRIMARY KEY (`vendor_id`),
  ADD UNIQUE KEY `phone_number` (`phone_number`),
  ADD UNIQUE KEY `national_id` (`national_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `allocations`
--
ALTER TABLE `allocations`
  MODIFY `allocation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `complaints`
--
ALTER TABLE `complaints`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `markets`
--
ALTER TABLE `markets`
  MODIFY `market_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `stallcategories`
--
ALTER TABLE `stallcategories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `stalls`
--
ALTER TABLE `stalls`
  MODIFY `stall_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `vendors`
--
ALTER TABLE `vendors`
  MODIFY `vendor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `allocations`
--
ALTER TABLE `allocations`
  ADD CONSTRAINT `allocations_ibfk_1` FOREIGN KEY (`stall_id`) REFERENCES `stalls` (`stall_id`),
  ADD CONSTRAINT `allocations_ibfk_2` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`vendor_id`);

--
-- Constraints for table `complaints`
--
ALTER TABLE `complaints`
  ADD CONSTRAINT `complaints_ibfk_1` FOREIGN KEY (`vendor_id`) REFERENCES `vendors` (`vendor_id`),
  ADD CONSTRAINT `complaints_ibfk_2` FOREIGN KEY (`stall_id`) REFERENCES `stalls` (`stall_id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`allocation_id`) REFERENCES `allocations` (`allocation_id`);

--
-- Constraints for table `stalls`
--
ALTER TABLE `stalls`
  ADD CONSTRAINT `stalls_ibfk_1` FOREIGN KEY (`market_id`) REFERENCES `markets` (`market_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `stalls_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `stallcategories` (`category_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
