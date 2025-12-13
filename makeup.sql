-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 11, 2025 at 08:56 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `makeup`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands_table`
--

DROP TABLE IF EXISTS `brands_table`;
CREATE TABLE IF NOT EXISTS `brands_table` (
  `brand_id` int NOT NULL AUTO_INCREMENT,
  `brand_name` varchar(100) DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  `description` text,
  `logo_url` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`brand_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `brands_table`
--

INSERT INTO `brands_table` (`brand_id`, `brand_name`, `active`, `description`, `logo_url`, `created_at`, `updated_at`) VALUES
(1, 'Maybelline', 1, NULL, NULL, '2025-12-04 09:15:00', '2025-12-04 09:15:00'),
(2, 'Loreal', 1, NULL, NULL, '2025-12-04 09:15:00', '2025-12-04 09:15:00'),
(3, 'Fenty Beauty', 1, NULL, NULL, '2025-12-04 09:15:00', '2025-12-04 09:15:00'),
(4, 'Huda Beauty', 1, NULL, NULL, '2025-12-04 09:15:00', '2025-12-04 09:15:00'),
(5, 'NYX', 1, NULL, NULL, '2025-12-04 09:15:00', '2025-12-04 09:15:00');

-- --------------------------------------------------------

--
-- Table structure for table `cart_table`
--

DROP TABLE IF EXISTS `cart_table`;
CREATE TABLE IF NOT EXISTS `cart_table` (
  `cart_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `added_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`cart_id`),
  UNIQUE KEY `unique_cart_item` (`customer_id`,`product_id`),
  KEY `product_id` (`product_id`),
  KEY `idx_cart_customer` (`customer_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories_table`
--

DROP TABLE IF EXISTS `categories_table`;
CREATE TABLE IF NOT EXISTS `categories_table` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `parent_category_id` int DEFAULT NULL,
  `description` text,
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`category_id`),
  KEY `parent_category_id` (`parent_category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `categories_table`
--

INSERT INTO `categories_table` (`category_id`, `category_name`, `parent_category_id`, `description`, `active`, `created_at`) VALUES
(1, 'Lipstick', NULL, 'Various types of lipstick, lip gloss, and lip liners', 1, '2025-12-04 09:17:08'),
(2, 'Skincare Creams', NULL, 'Face creams, moisturizers, and skincare treatments', 1, '2025-12-04 09:17:08'),
(3, 'Perfumes', NULL, 'Perfumes, colognes, and fragrances', 1, '2025-12-04 09:17:08'),
(4, 'Eye Makeup', NULL, 'Eyeshadow, eyeliner, mascara, and eyebrow products', 1, '2025-12-04 09:17:08'),
(5, 'Makeup Tools', NULL, 'Brushes, mirrors, sponges, and makeup applicators', 1, '2025-12-04 09:17:08'),
(6, 'Face Makeup', NULL, 'Foundation, concealer, powder, and blush', 1, '2025-12-04 09:17:08'),
(7, 'Nail Care', NULL, 'Nail polish, nail treatments, and manicure tools', 1, '2025-12-04 09:17:08'),
(8, 'Hair Care', NULL, 'Shampoo, conditioner, hair masks, and styling products', 1, '2025-12-04 09:17:08'),
(9, 'Men\'s Grooming', NULL, 'Skincare and grooming products for men', 1, '2025-12-04 09:17:08'),
(10, 'Sun Protection', NULL, 'Sunscreens and sun care products', 1, '2025-12-04 09:17:08'),
(11, 'Makeup Sets', NULL, 'Complete makeup kits and gift sets', 1, '2025-12-04 09:17:08'),
(12, 'Natural & Organic', NULL, 'Natural, organic, and cruelty-free cosmetics', 1, '2025-12-04 09:17:08');

-- --------------------------------------------------------

--
-- Table structure for table `customers_table`
--

DROP TABLE IF EXISTS `customers_table`;
CREATE TABLE IF NOT EXISTS `customers_table` (
  `customer_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text,
  `city` varchar(100) DEFAULT NULL,
  `registration_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_customers_email` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders_table`
--

DROP TABLE IF EXISTS `orders_table`;
CREATE TABLE IF NOT EXISTS `orders_table` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int NOT NULL,
  `order_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `total_amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `shipping_address` text NOT NULL,
  `payment_method` enum('cash_on_delivery','online_payment','store_pickup') NOT NULL,
  `order_status` enum('pending','processing','shipped','delivered','cancelled') DEFAULT 'pending',
  `tracking_number` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `idx_orders_customer` (`customer_id`),
  KEY `idx_orders_status` (`order_status`),
  KEY `idx_orders_date` (`order_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_items_table`
--

DROP TABLE IF EXISTS `order_items_table`;
CREATE TABLE IF NOT EXISTS `order_items_table` (
  `order_item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_item_id`),
  KEY `idx_order_items_order` (`order_id`),
  KEY `idx_order_items_product` (`product_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products_table`
--

DROP TABLE IF EXISTS `products_table`;
CREATE TABLE IF NOT EXISTS `products_table` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) DEFAULT NULL,
  `description` text,
  `brand_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `barcode` varchar(50) DEFAULT NULL,
  `purchase_price` decimal(10,2) DEFAULT NULL,
  `sale_price` decimal(10,2) DEFAULT NULL,
  `stock_quantity` int DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  `imported_quantity` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  KEY `idx_products_category` (`category_id`),
  KEY `idx_products_brand` (`brand_id`),
  KEY `idx_products_active` (`active`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products_table`
--

INSERT INTO `products_table` (`product_id`, `name`, `description`, `brand_id`, `category_id`, `barcode`, `purchase_price`, `sale_price`, `stock_quantity`, `active`, `imported_quantity`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Fit Me Foundation', NULL, 1, NULL, '8009518388824', 50.02, 100.03, 2, 1, 100, '2025-12-04 09:15:00', '2025-12-06 15:09:53', NULL),
(2, 'SuperStay Lipstick', NULL, 1, NULL, '697594899405', 41.67, 83.33, 80, 1, 100, '2025-12-04 09:15:00', '2025-12-06 13:15:02', NULL),
(3, 'Infallible Primer', NULL, 2, NULL, '8992222092647', 30.00, 60.00, 40, 1, 60, '2025-12-04 09:15:00', '2025-12-06 13:14:05', NULL),
(4, 'Fenty Bronzer', NULL, 3, NULL, '1', 0.00, 0.00, 29, 1, 50, '2025-12-04 09:15:00', '2025-12-06 15:09:53', NULL),
(5, 'Huda Lip Contour', NULL, 4, NULL, '6972799216880', 30.36, 60.71, 45, 1, 80, '2025-12-04 09:15:00', '2025-12-06 13:14:36', NULL),
(6, 'NYX Concealer', NULL, 5, NULL, '6972780216114', 39.29, 78.57, 70, 1, 100, '2025-12-04 09:15:00', '2025-12-06 13:13:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_images_table`
--

DROP TABLE IF EXISTS `product_images_table`;
CREATE TABLE IF NOT EXISTS `product_images_table` (
  `image_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `image_url` varchar(500) NOT NULL,
  `is_main` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`image_id`),
  KEY `product_id` (`product_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `promotions_table`
--

DROP TABLE IF EXISTS `promotions_table`;
CREATE TABLE IF NOT EXISTS `promotions_table` (
  `promotion_id` int NOT NULL AUTO_INCREMENT,
  `product_id` int NOT NULL,
  `discount_percentage` decimal(5,2) NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`promotion_id`),
  KEY `product_id` (`product_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role_table`
--

DROP TABLE IF EXISTS `role_table`;
CREATE TABLE IF NOT EXISTS `role_table` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `role_table`
--

INSERT INTO `role_table` (`role_id`, `role`) VALUES
(1, 'Manager'),
(2, 'Cashier');

-- --------------------------------------------------------

--
-- Table structure for table `sales_table`
--

DROP TABLE IF EXISTS `sales_table`;
CREATE TABLE IF NOT EXISTS `sales_table` (
  `sale_id` int NOT NULL AUTO_INCREMENT,
  `sale_date` datetime DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `customer_id` int DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `sale_type` enum('online','instore') DEFAULT 'instore',
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`sale_id`),
  KEY `idx_sales_user` (`user_id`),
  KEY `idx_sales_customer` (`customer_id`),
  KEY `idx_sales_date` (`sale_date`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sales_table`
--

INSERT INTO `sales_table` (`sale_id`, `sale_date`, `user_id`, `customer_id`, `total_amount`, `sale_type`, `notes`, `created_at`, `updated_at`) VALUES
(1, '2025-11-23 11:20:00', 2, NULL, 97.00, 'instore', NULL, '2025-12-04 09:15:00', '2025-12-04 09:15:00'),
(2, '2025-11-23 14:55:00', 3, NULL, 55.00, 'instore', NULL, '2025-12-04 09:15:00', '2025-12-04 09:15:00'),
(3, '2025-11-24 10:10:00', 2, NULL, 75.00, 'instore', NULL, '2025-12-04 09:15:00', '2025-12-04 09:15:00'),
(4, '2025-12-06 17:09:53', 2, NULL, 110.03, 'instore', NULL, '2025-12-06 15:09:53', '2025-12-06 15:09:53');

-- --------------------------------------------------------

--
-- Table structure for table `sale_items_table`
--

DROP TABLE IF EXISTS `sale_items_table`;
CREATE TABLE IF NOT EXISTS `sale_items_table` (
  `sale_item_id` int NOT NULL AUTO_INCREMENT,
  `sale_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`sale_item_id`),
  KEY `fk_sale_item_product` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `sale_items_table`
--

INSERT INTO `sale_items_table` (`sale_item_id`, `sale_id`, `product_id`, `quantity`, `unit_price`, `subtotal`) VALUES
(1, 1, 1, 1, 30.00, 30.00),
(2, 1, 6, 2, 25.00, 50.00),
(3, 1, 2, 1, 22.00, 22.00),
(4, 2, 4, 1, 55.00, 55.00),
(5, 3, 3, 1, 32.00, 32.00),
(6, 3, 2, 2, 22.00, 44.00),
(7, 4, 4, 1, 10.00, 10.00),
(8, 4, 1, 1, 100.03, 100.03);

-- --------------------------------------------------------

--
-- Table structure for table `users_table`
--

DROP TABLE IF EXISTS `users_table`;
CREATE TABLE IF NOT EXISTS `users_table` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `full_name` varchar(150) DEFAULT NULL,
  `password_hash` varchar(150) DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_user_role` (`role_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users_table`
--

INSERT INTO `users_table` (`user_id`, `username`, `email`, `full_name`, `password_hash`, `role_id`, `phone`, `active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'yasmin', NULL, NULL, '1234', 1, NULL, 1, '2025-12-04 09:15:00', '2025-12-04 09:15:00', NULL),
(2, 'salma', NULL, NULL, '5678', 2, NULL, 1, '2025-12-04 09:15:00', '2025-12-04 09:15:00', NULL),
(3, 'fatima', NULL, NULL, 'hashed_pw_3', 2, NULL, 1, '2025-12-04 09:15:00', '2025-12-04 09:15:00', NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
