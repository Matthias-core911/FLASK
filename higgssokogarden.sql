-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Mar 09, 2026 at 12:55 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `higgssokogarden`
--

-- --------------------------------------------------------

--
-- Table structure for table `product_details`
--

CREATE TABLE `product_details` (
  `product_id` int(50) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `product_description` varchar(255) DEFAULT NULL,
  `product_cost` int(50) DEFAULT NULL,
  `product_photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_details`
--

INSERT INTO `product_details` (`product_id`, `product_name`, `product_description`, `product_cost`, `product_photo`) VALUES
(1, 'Kale', 'Organic curly green kale, high in fiber.', 80, 'image1.png'),
(2, 'Capsicum', 'Crunchy red bell pepper, rich in Vitamin C.', 120, 'image2.png'),
(3, 'Sweet Potato', 'Large garnet yam, perfect for roasting.', 220, 'image3.png'),
(4, 'Broccoli', 'Fresh broccoli crowns, great for steaming.', 50, 'image4.png'),
(5, 'Garlic', 'Whole bulb of aromatic white garlic.', 30, 'image5.png'),
(6, 'Carrots', 'Whole bunch of carrots with green tops.', 20, 'image6.png'),
(7, 'Eggplant', 'Deep purple Italian eggplant.', 150, 'image7.png'),
(8, 'Managu', 'Fresh summer squash with thin skin.', 70, 'image8.png'),
(9, 'kiwi', 'Good for skin.', 100, 'image9.png'),
(10, 'Red Onion', 'Sharp and sweet red onion for salads.', 50, 'image10.png'),
(11, 'Kale', 'Organic curly green kale, high in fiber.', 80, 'image1.png'),
(12, 'Kale', 'Organic curly green kale, high in fiber.', 80, 'image1.png'),
(13, 'Kale', 'Organic curly green kale, high in fiber.', 80, 'bakground.jpg'),
(14, 'Sweet Potato', '	Large garnet yam, perfect for roasting.', 220, 'baki.jpg'),
(15, 'managu', 'green vegies.', 70, 'istockphoto-1009803562-612x612.jpg'),
(16, 'garlic', 'green vegies.', 40, '_ (1).jpeg'),
(17, 'eggplant', 'green vegies.', 100, 'elderly assistance.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `spareparts`
--

CREATE TABLE `spareparts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `compatibility` varchar(100) DEFAULT NULL,
  `warranty` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spareparts`
--

INSERT INTO `spareparts` (`id`, `name`, `brand`, `compatibility`, `warranty`, `price`, `stock`, `photo`) VALUES
(1, 'Ceramic Brake Pads (Front)', 'Brembo', 'Toyota Camry 2018-2023', '24', 185.00, 12, '_ (1).jpeg'),
(2, 'Ceramic Brake Pads (Front)', 'Brembo', 'Toyota Camry 2018-2023', '24', 85.00, 12, '_ (1).jpeg'),
(3, 'Ceramic Brake Pads (Front)', 'Brembo', 'Toyota Camry 2018-2023', '24', 85.00, 12, '_ (1).jpeg');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(50) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`, `phone`) VALUES
(11, 'Sifuna', 'sifuna@gmail.com', '1224', '7123465678'),
(12, 'Saka', 'saka@gmail.com', '1234', '0778945612'),
(13, 'Wanyama', 'wanyama@gmail.com', '2580', '07123587469'),
(14, 'Matthias', 'mateo@gmail.com', '9999', '0714725836'),
(15, 'Arthur', 'Arthur@gmail.com', '000000', '01002345678'),
(16, 'Christian', 'christian@gmail.com', '7777', '0700234365'),
(17, 'Nigel', 'nigel@gmail.com', '147892', '0745678912'),
(18, 'Davy', 'davy@gmail.com', '05972', '0735795187'),
(19, 'Bradley', 'Bradley@gmail.com', '524169', '015975328'),
(20, 'Mwaura', 'Mwaura@gmail.com', '01169', '0155491228');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `product_details`
--
ALTER TABLE `product_details`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `spareparts`
--
ALTER TABLE `spareparts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `product_details`
--
ALTER TABLE `product_details`
  MODIFY `product_id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `spareparts`
--
ALTER TABLE `spareparts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
