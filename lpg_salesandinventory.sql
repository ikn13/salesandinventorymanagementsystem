-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 26, 2025 at 02:22 AM
-- Server version: 8.3.0
-- PHP Version: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lpg_salesandinventory`
--

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

DROP TABLE IF EXISTS `branches`;
CREATE TABLE IF NOT EXISTS `branches` (
  `branch_id` int NOT NULL AUTO_INCREMENT,
  `branch_name` varchar(100) NOT NULL,
  `branch_location` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`branch_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `branch_stock`
--

DROP TABLE IF EXISTS `branch_stock`;
CREATE TABLE IF NOT EXISTS `branch_stock` (
  `stock_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`stock_id`),
  KEY `branch_id` (`branch_id`),
  KEY `product_id` (`product_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `branch_stock_summary`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `branch_stock_summary`;
CREATE TABLE IF NOT EXISTS `branch_stock_summary` (
`branch_id` int
,`branch_name` varchar(100)
,`product_code` varchar(50)
,`product_name` varchar(100)
,`total_delivered` int
,`current_available` int
,`total_sold` int
,`calculated_sold` bigint
,`sold_percentage` decimal(16,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `deliveries`
--

DROP TABLE IF EXISTS `deliveries`;
CREATE TABLE IF NOT EXISTS `deliveries` (
  `delivery_id` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL,
  `products` text NOT NULL,
  `delivery_date` date NOT NULL,
  `total_cost` decimal(10,2) NOT NULL,
  `notes` text,
  `date_created` datetime DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`delivery_id`),
  KEY `supplier_id` (`supplier_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `order_history_with_brands`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `order_history_with_brands`;
CREATE TABLE IF NOT EXISTS `order_history_with_brands` (
`order_id` int
,`order_date` timestamp
,`customer_name` varchar(255)
,`products` text
,`brands` text
,`quantities` text
);

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
CREATE TABLE IF NOT EXISTS `suppliers` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(100) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text,
  `date_created` datetime DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`supplier_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblbranchstock`
--

DROP TABLE IF EXISTS `tblbranchstock`;
CREATE TABLE IF NOT EXISTS `tblbranchstock` (
  `id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int NOT NULL,
  `product_code` varchar(50) NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `total` decimal(10,2) GENERATED ALWAYS AS ((`quantity` * `price`)) STORED,
  `date_added` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `branch_id` (`branch_id`),
  KEY `product_code` (`product_code`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblbranch_distribution`
--

DROP TABLE IF EXISTS `tblbranch_distribution`;
CREATE TABLE IF NOT EXISTS `tblbranch_distribution` (
  `distribution_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int NOT NULL,
  `product_code` varchar(50) NOT NULL,
  `quantity_distributed` int NOT NULL,
  `distribution_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `distributed_by` int DEFAULT NULL,
  `notes` text,
  PRIMARY KEY (`distribution_id`),
  KEY `branch_id` (`branch_id`),
  KEY `product_code` (`product_code`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblbranch_stock`
--

DROP TABLE IF EXISTS `tblbranch_stock`;
CREATE TABLE IF NOT EXISTS `tblbranch_stock` (
  `id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int NOT NULL,
  `product_code` varchar(50) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `quantity` int NOT NULL,
  `total_cost` decimal(12,2) NOT NULL,
  `date_added` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `initial_quantity` int DEFAULT '0',
  `current_quantity` int DEFAULT '0',
  `sold_quantity` int DEFAULT '0',
  `replace_quantity` int DEFAULT '0',
  `last_updated` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `branch_id` (`branch_id`),
  KEY `product_code` (`product_code`)
) ENGINE=MyISAM AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblbranch_stock`
--

INSERT INTO `tblbranch_stock` (`id`, `branch_id`, `product_code`, `product_name`, `product_price`, `quantity`, `total_cost`, `date_added`, `initial_quantity`, `current_quantity`, `sold_quantity`, `replace_quantity`, `last_updated`) VALUES
(43, 1, '03', 'Single Stove', 500.00, 10, 5000.00, '2025-12-24 07:10:20', 10, 4, 4, 2, '2025-12-25 11:28:19'),
(44, 1, '06', 'Camel Flat Iron CFI-1010.', 750.00, 10, 7500.00, '2025-12-24 07:10:20', 10, 4, 4, 2, '2025-12-25 11:27:51'),
(45, 2, '03', 'Single Stove', 500.00, 10, 5000.00, '2025-12-24 08:36:06', 10, 10, 0, 0, '2025-12-24 16:36:06'),
(46, 2, '06', 'Camel Flat Iron CFI-1010.', 750.00, 10, 7500.00, '2025-12-24 08:36:06', 10, 10, 0, 0, '2025-12-24 16:36:06');

-- --------------------------------------------------------

--
-- Table structure for table `tblbrands`
--

DROP TABLE IF EXISTS `tblbrands`;
CREATE TABLE IF NOT EXISTS `tblbrands` (
  `brand_id` int NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(155) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`brand_id`),
  UNIQUE KEY `brand_name` (`brand_name`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblbrands`
--

INSERT INTO `tblbrands` (`brand_id`, `brand_name`, `created_at`) VALUES
(1, 'Petron Gasul', '2025-10-28 06:53:44'),
(2, 'Dowell', '2025-12-09 14:36:59'),
(3, 'La Germania', '2025-12-09 14:37:35'),
(4, 'Fiesta Gas', '2025-12-09 14:43:55'),
(5, 'Standard', '2025-12-09 14:44:05'),
(6, 'Camel', '2025-12-09 14:44:21'),
(7, 'Reyna', '2025-12-09 14:44:36');

-- --------------------------------------------------------

--
-- Table structure for table `tblcashiers`
--

DROP TABLE IF EXISTS `tblcashiers`;
CREATE TABLE IF NOT EXISTS `tblcashiers` (
  `cashier_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `date_created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cashier_id`),
  KEY `user_id` (`user_id`),
  KEY `branch_id` (`branch_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblgcashproof`
--

DROP TABLE IF EXISTS `tblgcashproof`;
CREATE TABLE IF NOT EXISTS `tblgcashproof` (
  `id` int NOT NULL AUTO_INCREMENT,
  `photos` longblob NOT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `gcash_reference` varchar(100) NOT NULL,
  `branch_id` int NOT NULL,
  `date_added` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY `id` (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblgcashproof`
--

INSERT INTO `tblgcashproof` (`id`, `photos`, `photo_path`, `gcash_reference`, `branch_id`, `date_added`) VALUES
(14, '', 'gcash_1_1766633111_694cae97dd284.png', '45645123875656', 1, '2025-12-25 03:25:11');

-- --------------------------------------------------------

--
-- Table structure for table `tblorderitems`
--

DROP TABLE IF EXISTS `tblorderitems`;
CREATE TABLE IF NOT EXISTS `tblorderitems` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` varchar(50) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblorderitems`
--

INSERT INTO `tblorderitems` (`order_item_id`, `order_id`, `product_id`, `product_name`, `quantity`) VALUES
(37, 31, '06', 'Camel Flat Iron CFI-1010.', 1),
(36, 30, '03', 'Single Stove', 1),
(35, 30, '06', 'Camel Flat Iron CFI-1010.', 1),
(34, 29, '03', 'Single Stove', 1),
(31, 28, '06', 'Camel Flat Iron CFI-1010.', 1),
(32, 28, '03', 'Single Stove', 1),
(33, 29, '06', 'Camel Flat Iron CFI-1010.', 1),
(38, 31, '03', 'Single Stove', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tblorderitemshistory`
--

DROP TABLE IF EXISTS `tblorderitemshistory`;
CREATE TABLE IF NOT EXISTS `tblorderitemshistory` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` varchar(50) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `quantity` int NOT NULL,
  `history_created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_item_id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_product_id` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblorderitemshistory`
--

INSERT INTO `tblorderitemshistory` (`order_item_id`, `order_id`, `product_id`, `product_name`, `quantity`, `history_created`) VALUES
(15, 28, '06', 'Camel Flat Iron CFI-1010.', 1, '2025-12-25 01:41:43'),
(5, 23, '01', 'LPG 11klgs', 1, '2025-12-14 13:55:58'),
(6, 23, '02', 'LPG 8klgs', 1, '2025-12-14 13:55:58'),
(14, 27, '03', 'Single Stove', 1, '2025-12-21 17:11:14'),
(11, 26, '06', 'Camel Flat Iron CFI-1010.', 1, '2025-12-21 15:53:11'),
(12, 26, '03', 'Single Stove', 1, '2025-12-21 15:53:11'),
(13, 27, '06', 'Camel Flat Iron CFI-1010.', 1, '2025-12-21 17:11:14'),
(16, 28, '03', 'Single Stove', 1, '2025-12-25 01:41:43'),
(17, 29, '06', 'Camel Flat Iron CFI-1010.', 1, '2025-12-25 01:42:04'),
(18, 29, '03', 'Single Stove', 1, '2025-12-25 01:42:04'),
(19, 30, '06', 'Camel Flat Iron CFI-1010.', 1, '2025-12-25 03:25:11'),
(20, 30, '03', 'Single Stove', 1, '2025-12-25 03:25:11'),
(21, 31, '06', 'Camel Flat Iron CFI-1010.', 1, '2025-12-25 03:27:51'),
(22, 31, '03', 'Single Stove', 1, '2025-12-25 03:27:51');

-- --------------------------------------------------------

--
-- Table structure for table `tblorders`
--

DROP TABLE IF EXISTS `tblorders`;
CREATE TABLE IF NOT EXISTS `tblorders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `order_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `customer_name` varchar(255) NOT NULL,
  `contact_number` varchar(50) NOT NULL,
  `address` text NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `gcash_reference` varchar(100) DEFAULT NULL,
  `payment_image` varchar(255) DEFAULT NULL,
  `payment_image_path` varchar(500) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `delivery_fee` decimal(10,2) DEFAULT '0.00',
  `amount_received` decimal(10,2) NOT NULL,
  `change_amount` decimal(10,2) NOT NULL,
  `branch_id` int NOT NULL,
  `branch_name` varchar(100) NOT NULL,
  `cashier_id` int DEFAULT NULL,
  `order_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `payment_status` varchar(100) NOT NULL,
  `cash_tendered` decimal(10,2) NOT NULL DEFAULT '0.00',
  `receipt_number` varchar(50) DEFAULT NULL,
  `return_status` enum('None','Returned','Replaced') DEFAULT 'None',
  `cancellation_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `canceled_by` int DEFAULT NULL,
  `cancel_date` datetime DEFAULT NULL,
  `return_reason` text,
  `return_date` datetime DEFAULT NULL,
  `returned_by` int DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `cashier_id` (`cashier_id`),
  KEY `idx_gcash_reference` (`gcash_reference`),
  KEY `idx_receipt_number` (`receipt_number`),
  KEY `fk_orders_canceled_by` (`canceled_by`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='Stores order information including GCash payments';

--
-- Dumping data for table `tblorders`
--

INSERT INTO `tblorders` (`order_id`, `order_date`, `customer_name`, `contact_number`, `address`, `payment_method`, `gcash_reference`, `payment_image`, `payment_image_path`, `total_amount`, `delivery_fee`, `amount_received`, `change_amount`, `branch_id`, `branch_name`, `cashier_id`, `order_status`, `payment_status`, `cash_tendered`, `receipt_number`, `return_status`, `cancellation_reason`, `canceled_by`, `cancel_date`, `return_reason`, `return_date`, `returned_by`) VALUES
(30, '2025-12-25 03:25:11', 'Test', '', '', 'GCash', '45645123875656', 'gcash_1_1766633111_694cae97dd284.png', NULL, 1250.00, 0.00, 1250.00, 0.00, 1, 'Luna', 23, 'Completed', 'Paid', 1250.00, '45648s', 'Replaced', NULL, NULL, NULL, 'Other', '2025-12-25 11:26:08', 23),
(31, '2025-12-25 03:27:51', 'Test', '', '', 'Cash', '', '', NULL, 1250.00, 0.00, 1250.00, 0.00, 1, 'Luna', 23, 'Completed', 'Paid', 1250.00, '456123561', 'Replaced', NULL, NULL, NULL, 'Other', '2025-12-25 11:28:19', 23),
(28, '2025-12-25 01:41:43', 'Ivy', '', '', 'Cash', '', '', NULL, 1260.00, 10.00, 1260.00, 0.00, 1, 'Luna', 23, 'Completed', 'Paid', 1260.00, '45612356', 'None', NULL, NULL, NULL, NULL, NULL, NULL),
(29, '2025-12-25 01:42:04', 'Ivy', '', '', 'Cash', '', '', NULL, 1250.00, 0.00, 1250.00, 0.00, 1, 'Luna', 23, 'Completed', 'Paid', 1250.00, '85623145', 'Replaced', NULL, NULL, NULL, 'Defective regulator', '2025-12-25 10:50:28', 23);

-- --------------------------------------------------------

--
-- Table structure for table `tblordershistory`
--

DROP TABLE IF EXISTS `tblordershistory`;
CREATE TABLE IF NOT EXISTS `tblordershistory` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `order_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `customer_name` varchar(255) NOT NULL,
  `contact_number` varchar(50) NOT NULL,
  `address` text NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `gcash_reference` varchar(100) DEFAULT NULL,
  `payment_image` varchar(255) DEFAULT NULL,
  `payment_image_path` varchar(500) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `delivery_fee` decimal(10,2) DEFAULT '0.00',
  `amount_received` decimal(10,2) NOT NULL,
  `change_amount` decimal(10,2) NOT NULL,
  `branch_id` int NOT NULL,
  `branch_name` varchar(100) NOT NULL,
  `cashier_id` int DEFAULT NULL,
  `order_status` varchar(100) NOT NULL,
  `payment_status` varchar(100) NOT NULL,
  `cash_tendered` decimal(10,2) NOT NULL DEFAULT '0.00',
  `receipt_number` varchar(50) DEFAULT NULL,
  `return_status` enum('None','Returned','Replaced') DEFAULT 'None',
  `cancellation_reason` varchar(255) DEFAULT NULL,
  `canceled_by` int DEFAULT NULL,
  `cancel_date` datetime DEFAULT NULL,
  `return_reason` text,
  `return_date` datetime DEFAULT NULL,
  `returned_by` int DEFAULT NULL,
  `history_created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`),
  KEY `idx_gcash_reference` (`gcash_reference`),
  KEY `idx_cashier_id` (`cashier_id`),
  KEY `idx_receipt_number` (`receipt_number`),
  KEY `idx_canceled_by` (`canceled_by`)
) ENGINE=MyISAM AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblordershistory`
--

INSERT INTO `tblordershistory` (`order_id`, `order_date`, `customer_name`, `contact_number`, `address`, `payment_method`, `gcash_reference`, `payment_image`, `payment_image_path`, `total_amount`, `delivery_fee`, `amount_received`, `change_amount`, `branch_id`, `branch_name`, `cashier_id`, `order_status`, `payment_status`, `cash_tendered`, `receipt_number`, `return_status`, `cancellation_reason`, `canceled_by`, `cancel_date`, `return_reason`, `return_date`, `returned_by`, `history_created`) VALUES
(31, '2025-12-25 03:27:51', 'Test', '', '', 'Cash', '', '', NULL, 1250.00, 0.00, 1250.00, 0.00, 1, 'Luna', 23, 'Completed', 'Paid', 1250.00, '456123561', 'Replaced', NULL, NULL, NULL, 'Other', '2025-12-25 11:28:19', 23, '2025-12-25 03:27:51'),
(30, '2025-12-25 03:25:11', 'Test', '', '', 'GCash', '45645123875656', 'gcash_1_1766633111_694cae97dd284.png', NULL, 1250.00, 0.00, 1250.00, 0.00, 1, 'Luna', 23, 'Completed', 'Paid', 1250.00, '45648s', 'Replaced', NULL, NULL, NULL, 'Other', '2025-12-25 11:26:08', 23, '2025-12-25 03:25:11');

-- --------------------------------------------------------

--
-- Table structure for table `tblorder_deletion_log`
--

DROP TABLE IF EXISTS `tblorder_deletion_log`;
CREATE TABLE IF NOT EXISTS `tblorder_deletion_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(50) NOT NULL,
  `order_data` longtext NOT NULL,
  `items_data` longtext NOT NULL,
  `deleted_by` int NOT NULL,
  `branch_id` int NOT NULL,
  `deleted_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_deleted_at` (`deleted_at`),
  KEY `idx_branch_id` (`branch_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbloritemshistory`
--

DROP TABLE IF EXISTS `tbloritemshistory`;
CREATE TABLE IF NOT EXISTS `tbloritemshistory` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` varchar(50) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_product_id` (`product_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblpayments`
--

DROP TABLE IF EXISTS `tblpayments`;
CREATE TABLE IF NOT EXISTS `tblpayments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(50) NOT NULL,
  `cashier_id` int NOT NULL,
  `branch_id` int NOT NULL,
  `payment_method` enum('Cash','GCash','Bank Transfer') NOT NULL,
  `amount_received` decimal(10,2) NOT NULL,
  `change_amount` decimal(10,2) DEFAULT '0.00',
  `payment_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('Completed','Refunded') DEFAULT 'Completed',
  PRIMARY KEY (`payment_id`),
  KEY `order_id` (`order_id`),
  KEY `branch_id` (`branch_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblpayments`
--

INSERT INTO `tblpayments` (`payment_id`, `order_id`, `cashier_id`, `branch_id`, `payment_method`, `amount_received`, `change_amount`, `payment_date`, `status`) VALUES
(1, '2', 13, 1, 'Cash', 1800.00, 0.00, '2025-09-03 15:49:46', 'Completed'),
(2, '3', 13, 1, 'Cash', 1000.00, 500.00, '2025-09-04 15:03:11', 'Completed'),
(3, '4', 13, 1, 'Cash', 1500.00, 200.00, '2025-09-06 03:15:37', 'Completed'),
(4, '5', 13, 1, 'Cash', 1500.00, 200.00, '2025-09-06 07:24:22', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `tblproductcategories`
--

DROP TABLE IF EXISTS `tblproductcategories`;
CREATE TABLE IF NOT EXISTS `tblproductcategories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `category_description` text,
  `date_created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblproductcategories`
--

INSERT INTO `tblproductcategories` (`category_id`, `category_name`, `category_description`, `date_created`) VALUES
(1, 'LPG TANKS', NULL, '2025-08-15 06:16:34'),
(2, 'Accessories', NULL, '2025-08-15 06:56:41'),
(7, 'Kitchen Equipment', NULL, '2025-11-26 13:24:39');

-- --------------------------------------------------------

--
-- Table structure for table `tblproductmanagement`
--

DROP TABLE IF EXISTS `tblproductmanagement`;
CREATE TABLE IF NOT EXISTS `tblproductmanagement` (
  `product_code` varchar(50) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_category` varchar(100) NOT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `product_brand` varchar(155) NOT NULL,
  `product_unit_cost` decimal(10,2) NOT NULL,
  `product_quantity` int NOT NULL,
  `product_price` decimal(10,2) NOT NULL,
  `branch_id` int NOT NULL,
  `category_id` int NOT NULL,
  `brand_id` int DEFAULT NULL,
  `product_quantity_track` int DEFAULT '0',
  PRIMARY KEY (`product_code`),
  KEY `brand_id` (`brand_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblproductmanagement`
--

INSERT INTO `tblproductmanagement` (`product_code`, `product_name`, `product_category`, `brand`, `product_brand`, `product_unit_cost`, `product_quantity`, `product_price`, `branch_id`, `category_id`, `brand_id`, `product_quantity_track`) VALUES
('05', 'Standard Automatic Rice Cooker, MDL: SAC-5J.', 'Kitchen Equipment', NULL, 'Standard', 1300.00, 50, 1350.00, 0, 7, 5, 50),
('04', 'Dowell IC-D2 Induction Cooker', 'Kitchen Equipment', NULL, 'Dowell', 2500.00, 50, 2550.00, 0, 7, 2, 50),
('03', 'Single Stove', 'Accessories', NULL, 'Solanes', 350.00, 60, 500.00, 0, 2, 1, 80),
('02', 'LPG 8klgs', 'LPG TANKS', NULL, 'Solanes', 800.00, 50, 850.00, 0, 1, 1, 50),
('01', 'LPG 11klgs', 'LPG TANKS', NULL, 'Solanes', 1000.00, 50, 1100.00, 0, 1, 1, 50),
('06', 'Camel Flat Iron CFI-1010.', 'Accessories', NULL, 'Camel', 700.00, 40, 750.00, 0, 2, 6, 60),
('20', 'Test product', 'LPG TANKS', NULL, 'Petron Gasul', 50.00, 35, 100.00, 0, 1, 1, 35);

-- --------------------------------------------------------

--
-- Table structure for table `tblproduct_deliveries`
--

DROP TABLE IF EXISTS `tblproduct_deliveries`;
CREATE TABLE IF NOT EXISTS `tblproduct_deliveries` (
  `delivery_id` int NOT NULL AUTO_INCREMENT,
  `product_code` varchar(50) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `delivery_quantity` int DEFAULT NULL,
  `unit_cost` decimal(10,2) DEFAULT NULL,
  `total_cost` decimal(10,2) DEFAULT NULL,
  `delivery_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `branch_id` int DEFAULT NULL,
  `received_by` varchar(100) DEFAULT NULL,
  `product_category` varchar(255) DEFAULT NULL,
  `previous_quantity` int DEFAULT NULL,
  `new_quantity` int DEFAULT NULL,
  `previous_unit_cost` decimal(10,2) DEFAULT NULL,
  `new_unit_cost` decimal(10,2) DEFAULT NULL,
  `product_quantity_track` int DEFAULT '0',
  PRIMARY KEY (`delivery_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblproduct_deliveries`
--

INSERT INTO `tblproduct_deliveries` (`delivery_id`, `product_code`, `product_name`, `delivery_quantity`, `unit_cost`, `total_cost`, `delivery_date`, `branch_id`, `received_by`, `product_category`, `previous_quantity`, `new_quantity`, `previous_unit_cost`, `new_unit_cost`, `product_quantity_track`) VALUES
(1, '03', 'Single Stove', 30, 350.00, 10500.00, '2025-12-17 01:07:28', NULL, 'Admin', 'Accessories', 10, 40, NULL, NULL, 80),
(2, '20', 'Test product', 20, 50.00, 1000.00, '2025-12-19 15:09:02', NULL, 'Admin', 'LPG TANKS', 10, 30, NULL, NULL, 30),
(3, '20', 'Test product', 5, 50.00, 250.00, '2025-12-19 15:21:47', NULL, 'Admin', 'LPG TANKS', 30, 35, NULL, NULL, 35),
(4, '06', 'Camel Flat Iron CFI-1010.', 10, 700.00, 7000.00, '2025-12-21 13:44:49', NULL, 'Admin', 'Accessories', 15, 25, NULL, NULL, 60);

-- --------------------------------------------------------

--
-- Table structure for table `tblproduct_sales`
--

DROP TABLE IF EXISTS `tblproduct_sales`;
CREATE TABLE IF NOT EXISTS `tblproduct_sales` (
  `sale_id` int NOT NULL AUTO_INCREMENT,
  `product_code` varchar(50) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `quantity_sold` int DEFAULT NULL,
  `sale_price` decimal(10,2) DEFAULT NULL,
  `unit_cost` decimal(10,2) DEFAULT NULL,
  `total_sale` decimal(10,2) DEFAULT NULL,
  `total_cost` decimal(10,2) DEFAULT NULL,
  `profit` decimal(10,2) DEFAULT NULL,
  `sale_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `branch_id` int DEFAULT NULL,
  PRIMARY KEY (`sale_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblreturns`
--

DROP TABLE IF EXISTS `tblreturns`;
CREATE TABLE IF NOT EXISTS `tblreturns` (
  `return_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `return_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `return_reason` text,
  `product_details` text,
  `action_taken` enum('Replaced','Refunded','Repaired') DEFAULT NULL,
  `handled_by` int DEFAULT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`return_id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblreturns`
--

INSERT INTO `tblreturns` (`return_id`, `order_id`, `return_date`, `return_reason`, `product_details`, `action_taken`, `handled_by`, `notes`, `created_at`) VALUES
(7, 21, '2025-12-14 11:37:03', 'Leaking valve', 'Receipt #56465 -  - Php 750.00', 'Repaired', 12, '', '2025-12-14 03:37:03'),
(8, 29, '2025-12-25 10:50:28', 'Defective regulator', 'Receipt #85623145 - Ivy - Php 1250.00', 'Replaced', 23, 'Damage\n\nReplaced Items (Total: 2):\n- Single Stove (Qty: 1)\n- Camel Flat Iron CFI-1010. (Qty: 1)\n', '2025-12-25 02:50:28'),
(9, 30, '2025-12-25 11:26:08', 'Other', 'Receipt #45648s - Test - Php 1250.00', 'Replaced', 23, '\n\nReplaced Items (Total: 1):\n- Camel Flat Iron CFI-1010. (Qty: 1)\n', '2025-12-25 03:26:08'),
(10, 31, '2025-12-25 11:28:20', 'Other', 'Receipt #456123561 - Test - Php 1250.00', 'Replaced', 23, '\n\nReplaced Items (Total: 1):\n- Single Stove (Qty: 1)\n', '2025-12-25 03:28:20');

-- --------------------------------------------------------

--
-- Table structure for table `tblsales_transactions`
--

DROP TABLE IF EXISTS `tblsales_transactions`;
CREATE TABLE IF NOT EXISTS `tblsales_transactions` (
  `sale_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int NOT NULL,
  `product_code` varchar(50) NOT NULL,
  `quantity_sold` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `sale_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `sold_by` int DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`sale_id`),
  KEY `branch_id` (`branch_id`),
  KEY `product_code` (`product_code`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblstock_log`
--

DROP TABLE IF EXISTS `tblstock_log`;
CREATE TABLE IF NOT EXISTS `tblstock_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int NOT NULL,
  `product_code` varchar(50) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `quantity_change` int NOT NULL,
  `new_quantity` int NOT NULL,
  `reason` varchar(255) NOT NULL,
  `created_by` int NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblstock_log`
--

INSERT INTO `tblstock_log` (`log_id`, `branch_id`, `product_code`, `product_name`, `quantity_change`, `new_quantity`, `reason`, `created_by`, `created_at`) VALUES
(1, 1, '03', 'Single Stove', -1, 2, 'Product Replacement - Return', 12, '2025-12-13 23:52:47'),
(2, 1, '06', 'Camel Flat Iron CFI-1010.', -1, 7, 'Product Replacement - Return', 12, '2025-12-14 09:38:33'),
(3, 1, '06', 'Camel Flat Iron CFI-1010.', -1, 8, 'Product Replacement - Return', 12, '2025-12-14 10:49:30'),
(4, 1, '03', 'Single Stove', -1, 7, 'Product Replacement - Return', 23, '2025-12-25 10:50:28'),
(5, 1, '06', 'Camel Flat Iron CFI-1010.', -1, 7, 'Product Replacement - Return', 23, '2025-12-25 10:50:28'),
(6, 1, '06', 'Camel Flat Iron CFI-1010.', -1, 5, 'Product Replacement - Return', 23, '2025-12-25 11:26:08'),
(7, 1, '03', 'Single Stove', -1, 4, 'Product Replacement - Return', 23, '2025-12-25 11:28:20');

-- --------------------------------------------------------

--
-- Table structure for table `tblusers`
--

DROP TABLE IF EXISTS `tblusers`;
CREATE TABLE IF NOT EXISTS `tblusers` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(100) NOT NULL DEFAULT 'Cashier',
  `branch_id` int NOT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `date_created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `session_id` varchar(128) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `auth_token` varchar(64) DEFAULT NULL,
  `is_logged_in` tinyint(1) DEFAULT '0',
  `last_activity` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  KEY `fk_branch` (`branch_id`),
  KEY `idx_is_logged_in` (`is_logged_in`),
  KEY `idx_last_activity` (`last_activity`)
) ENGINE=MyISAM AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tblusers`
--

INSERT INTO `tblusers` (`user_id`, `username`, `password`, `role`, `branch_id`, `fullname`, `email`, `date_created`, `session_id`, `last_login`, `auth_token`, `is_logged_in`, `last_activity`) VALUES
(6, 'Admin', '12345', 'Admin', 0, 'Admin-Main Branch', 'sample@gmail.com', '2025-08-15 05:46:16', NULL, NULL, NULL, 0, NULL),
(23, 'Luna', '12345', 'Cashier 1', 1, 'Luna', '143hairproducts@gmail.com', '2025-12-24 06:31:08', NULL, NULL, NULL, 0, NULL),
(24, 'Nueva', '12345', 'Cashier 2', 2, 'Nueva', 'branch2@gmail.com', '2025-12-24 06:31:33', NULL, NULL, NULL, 0, NULL),
(25, 'San Nicholas', '12345', 'Cashier 3', 3, 'San Nicholas', 'branch3@gmail.com', '2025-12-24 07:09:54', NULL, NULL, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_gcash_transactions`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `vw_gcash_transactions`;
CREATE TABLE IF NOT EXISTS `vw_gcash_transactions` (
`order_id` int
,`customer_name` varchar(255)
,`total_amount` decimal(10,2)
,`gcash_reference` varchar(100)
,`payment_image_path` varchar(500)
,`order_date` timestamp
);

-- --------------------------------------------------------

--
-- Structure for view `branch_stock_summary`
--
DROP TABLE IF EXISTS `branch_stock_summary`;

DROP VIEW IF EXISTS `branch_stock_summary`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `branch_stock_summary`  AS SELECT `bs`.`branch_id` AS `branch_id`, `u`.`fullname` AS `branch_name`, `bs`.`product_code` AS `product_code`, `bs`.`product_name` AS `product_name`, `bs`.`initial_quantity` AS `total_delivered`, `bs`.`current_quantity` AS `current_available`, `bs`.`sold_quantity` AS `total_sold`, (`bs`.`initial_quantity` - `bs`.`current_quantity`) AS `calculated_sold`, round(((`bs`.`sold_quantity` / `bs`.`initial_quantity`) * 100),2) AS `sold_percentage` FROM (`tblbranch_stock` `bs` join `tblusers` `u` on((`bs`.`branch_id` = `u`.`branch_id`))) WHERE (`bs`.`branch_id` <> 0) ;

-- --------------------------------------------------------

--
-- Structure for view `order_history_with_brands`
--
DROP TABLE IF EXISTS `order_history_with_brands`;

DROP VIEW IF EXISTS `order_history_with_brands`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `order_history_with_brands`  AS SELECT `o`.`order_id` AS `order_id`, `o`.`order_date` AS `order_date`, `o`.`customer_name` AS `customer_name`, group_concat(distinct `p`.`product_name` order by `p`.`product_name` ASC separator ', ') AS `products`, group_concat(distinct coalesce(`p`.`brand`,'No Brand') order by `p`.`product_name` ASC separator ', ') AS `brands`, group_concat(distinct `oi`.`quantity` order by `p`.`product_name` ASC separator ', ') AS `quantities` FROM ((`tblorders` `o` join `tblorderitems` `oi` on((`o`.`order_id` = `oi`.`order_id`))) join `tblproductmanagement` `p` on((`oi`.`product_id` = `p`.`product_code`))) GROUP BY `o`.`order_id` ORDER BY `o`.`order_date` DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_gcash_transactions`
--
DROP TABLE IF EXISTS `vw_gcash_transactions`;

DROP VIEW IF EXISTS `vw_gcash_transactions`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_gcash_transactions`  AS SELECT `tblorders`.`order_id` AS `order_id`, `tblorders`.`customer_name` AS `customer_name`, `tblorders`.`total_amount` AS `total_amount`, `tblorders`.`gcash_reference` AS `gcash_reference`, `tblorders`.`payment_image_path` AS `payment_image_path`, `tblorders`.`order_date` AS `order_date` FROM `tblorders` WHERE ((`tblorders`.`payment_method` = 'GCash') AND (`tblorders`.`gcash_reference` is not null)) ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
