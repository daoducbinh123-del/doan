-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th9 28, 2025 lúc 09:22 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `sports_store`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Sofa'),
(2, 'Bàn ăn'),
(3, 'Tủ kệ'),
(4, 'Ghế'),
(5, 'Trang trí');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`id`, `customer_name`, `address`, `phone`, `total`, `status`, `created_at`) VALUES
(1, 'daoducbinh', 'hưng yên', '1203233233', 3000000, 'pending', '2025-09-27 06:03:08');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 1, 2500000),
(2, 1, 2, 1, 500000);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL,
  `price` int(11) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `name`, `category`, `price`, `stock`, `image`, `description`, `created_at`) VALUES
(1, 'Giày chạy Nike Air', 'running', 2500000, 9, 'nike.jpg', 'Giày nhẹ, thoáng, phù hợp chạy bộ.', '2025-09-26 15:20:04'),
(2, 'Bóng đá Adidas', 'football', 500000, 24, 'bongda1.jpg', 'Bóng đạt chuẩn thi đấu.', '2025-09-26 15:20:04'),
(3, 'Tạ tay 10kg', 'gym', 300000, 15, 'tatay10kg.jpg', 'Tạ tay bọc cao su.', '2025-09-26 15:20:04'),
(4, 'Vợt cầu lông Yonex', 'badminton', 1200000, 20, 'votcaulong1.jpg', 'Vợt nhẹ cho trình độ trung-cao.', '2025-09-26 15:20:04'),
(5, 'Bóng bàn DHS 3 sao', 'table_tennis', 150000, 50, 'bongban1.jpg', 'Bóng tiêu chuẩn thi đấu.', '2025-09-26 15:20:04'),
(6, 'Vợt tennis Wilson', 'tennis', 2800000, 15, 'tenneis1.jpg', 'Vợt carbon siêu bền.', '2025-09-26 15:20:04'),
(7, 'Bóng đá Adidas Tango', 'football', 550000, 30, 'bongda2.jpg', 'Bóng đạt chuẩn FIFA, dùng cho sân cỏ nhân tạo', '2025-09-28 16:55:08'),
(8, 'Giày đá bóng Nike Mercurial', 'football', 2200000, 15, 'bongda3.jpg', 'Giày đá bóng chuyên nghiệp cho cầu thủ tốc độ', '2025-09-28 16:55:08'),
(9, 'Găng tay thủ môn Puma', 'football', 750000, 20, 'bongda4.jpg', 'Găng tay thủ môn cao cấp, độ bám tốt', '2025-09-28 16:55:08'),
(10, 'Bóng rổ Spalding NBA', 'basketball', 1200000, 25, 'bongro1.jpg', 'Bóng rổ da tổng hợp, tiêu chuẩn NBA', '2025-09-28 16:55:09'),
(11, 'Giày bóng rổ Jordan', 'basketball', 3500000, 10, 'bongro2.jpg', 'Giày bóng rổ chính hãng Nike Jordan', '2025-09-28 16:55:09'),
(12, 'Áo bóng rổ Lakers', 'basketball', 650000, 20, 'bongro3.jpg', 'Áo đấu Los Angeles Lakers', '2025-09-28 16:55:09'),
(13, 'Bóng đá Adidas Tango', 'football', 550000, 30, 'bongda8.jpg', 'Bóng đạt chuẩn FIFA, dùng cho sân cỏ nhân tạo', '2025-09-28 16:55:09'),
(14, 'Giày đá bóng Nike Mercurial', 'football', 2200000, 15, 'bongda9.jpg', 'Giày đá bóng chuyên nghiệp cho cầu thủ tốc độ', '2025-09-28 16:55:09'),
(15, 'Găng tay thủ môn Puma', 'football', 750000, 20, 'bongda10.jpg', 'Găng tay thủ môn cao cấp, độ bám tốt', '2025-09-28 16:55:09'),
(16, 'Bóng rổ Spalding NBA', 'basketball', 1200000, 25, 'bongro4.jpg', 'Bóng rổ da tổng hợp, tiêu chuẩn NBA', '2025-09-28 16:55:09'),
(17, 'Giày bóng rổ Jordan', 'basketball', 3500000, 10, 'bongro2.jpg', 'Giày bóng rổ chính hãng Nike Jordan', '2025-09-28 16:55:09'),
(18, 'Áo bóng rổ Lakers', 'basketball', 650000, 20, 'bongro3.jpg', 'Áo đấu Los Angeles Lakers', '2025-09-28 16:55:09'),
(19, 'Tạ tay 15kg', 'gym', 350000, 40, 'tatay15kg.jpg', 'Tạ tay bằng thép bọc cao su', '2025-09-28 16:55:09'),
(20, 'Thảm tập Yoga', 'gym', 250000, 50, 'gym1.jpg', 'Thảm tập yoga chống trơn trượt', '2025-09-28 16:55:09'),
(21, 'Dây kháng lực', 'gym', 180000, 60, 'gym2.jpg', '', '2025-09-28 16:55:09'),
(22, 'Giày chạy bộ Adidas Ultraboost', 'running', 3200000, 15, 'gym2.jpg', 'Giày chạy bộ siêu nhẹ, đệm Boost', '2025-09-28 16:55:09'),
(24, 'Bình nước thể thao 750ml', 'running', 120000, 100, 'gym4.jpg', 'Bình nước giữ nhiệt cho runner', '2025-09-28 16:55:09'),
(25, 'Vợt cầu lông Yonex Astrox', 'badminton', 2100000, 20, 'caulong1.jpg', 'Vợt cầu lông Yonex chính hãng, công nghệ Astrox', '2025-09-28 16:55:09'),
(26, 'Giày cầu lông Kawasaki', 'badminton', 950000, 25, 'caulong2.jpg', 'Giày cầu lông nhẹ, thoáng khí', '2025-09-28 16:55:09'),
(27, 'Ống cầu Feather', 'badminton', 380000, 40, 'caulong3.jpg', 'Ống cầu lông lông vũ cao cấp', '2025-09-28 16:55:09'),
(28, 'Vợt bóng bàn Butterfly', 'table_tennis', 1350000, 15, 'bongban2.jpg', 'Vợt bóng bàn chuyên nghiệp Butterfly', '2025-09-28 16:55:09'),
(29, 'Bóng bàn DHS 3 sao (hộp 6 quả)', 'table_tennis', 250000, 50, 'bongban3.jpg', 'Bóng đạt chuẩn ITTF', '2025-09-28 16:55:09'),
(30, 'Bàn bóng bàn Double Fish', 'table_tennis', 6500000, 5, 'bongban4.jpg', 'Bàn bóng bàn thi đấu, gấp gọn', '2025-09-28 16:55:09'),
(31, 'Vợt tennis Wilson Pro Staff', 'tennis', 3500000, 12, 'tennis2.jpg', 'Vợt tennis carbon siêu bền, chuyên nghiệp', '2025-09-28 16:55:09'),
(32, 'Bóng tennis Head (hộp 3 quả)', 'tennis', 180000, 40, 'tennis3.jpg', 'Bóng tennis chất lượng cao', '2025-09-28 16:55:09'),
(33, 'Giày tennis Asics Gel', 'tennis', 2200000, 18, 'tennis4.jpg', 'Giày tennis đệm Gel, êm ái khi di chuyển', '2025-09-28 16:55:09'),
(34, 'Áo đấu Manchester United 2025', 'football', 890000, 25, 'bongda5.jpg', 'Áo đấu chính hãng MU mùa giải 2025', '2025-09-28 16:55:09'),
(35, 'Balo đựng đồ thể thao Nike', 'football', 450000, 40, 'bongda6.jpg', 'Balo thể thao dung tích lớn', '2025-09-28 16:55:09'),
(36, 'Ống bảo vệ ống đồng Adidas', 'football', 220000, 35, 'bongda7.jpg', 'Bảo vệ ống đồng khi thi đấu bóng đá', '2025-09-28 16:55:09'),
(37, 'Bảng rổ treo tường mini', 'basketball', 850000, 12, 'bongro7.jpg', 'Bảng rổ mini phù hợp tập luyện trong nhà', '2025-09-28 16:55:09'),
(38, 'Quần bóng rổ Nike', 'basketball', 390000, 30, 'bongro8.jpg', 'Quần bóng rổ Nike chất liệu thoáng mát', '2025-09-28 16:55:09'),
(39, 'Bó gối thể thao McDavid', 'basketball', 320000, 20, 'gym5.jpg', 'Bó gối bảo vệ khớp khi chơi bóng rổ', '2025-09-28 16:55:09'),
(40, 'Xà đơn gắn cửa', 'gym', 700000, 10, 'gym6.jpg', 'Xà đơn gắn cửa, dễ lắp đặt', '2025-09-28 16:55:09'),
(41, 'Găng tay tập gym', 'gym', 180000, 45, 'gym7.jpg', 'Găng tay chống trượt, bảo vệ tay khi tập', '2025-09-28 16:55:09'),
(42, 'Bình lắc Shake Protein', 'gym', 150000, 60, 'gym8.jpg', 'Bình lắc 700ml, có lưới lọc bột protein', '2025-09-28 16:55:09'),
(43, 'Áo khoác chạy bộ chống gió', 'running', 560000, 22, 'run1.jpg', 'Áo khoác nhẹ, chống gió, thoáng khí', '2025-09-28 16:55:09'),
(44, 'Đèn đeo đầu chạy bộ ban đêm', 'running', 260000, 30, 'run2.jpg', 'Đèn LED đeo đầu dành cho runner buổi tối', '2025-09-28 16:55:09'),
(45, 'Băng đô thấm mồ hôi', 'running', 80000, 70, 'run3.jpg', 'Băng đô cotton thấm hút mồ hôi tốt', '2025-09-28 16:55:09'),
(46, 'Áo cầu lông Lining', 'badminton', 420000, 25, 'caulong4.jpg', 'Áo cầu lông thoáng khí, thiết kế đẹp', '2025-09-28 16:55:09'),
(47, 'Băng quấn cán vợt Yonex', 'badminton', 60000, 100, 'caulong5.jpg', 'Băng quấn cán vợt thấm hút mồ hôi', '2025-09-28 16:55:09'),
(48, 'Túi đựng vợt 6 ngăn', 'badminton', 890000, 15, 'caulong6.jpg', 'Túi đựng vợt cầu lông cao cấp, 6 ngăn tiện lợi', '2025-09-28 16:55:09'),
(49, 'Keo dán mặt vợt Butterfly', 'table_tennis', 190000, 40, 'bongban5.jpg', 'Keo dán chuyên dụng cho mặt vợt bóng bàn', '2025-09-28 16:55:09'),
(50, 'Áo thi đấu bóng bàn Donic', 'table_tennis', 480000, 18, 'bongban6.jpg', 'Áo đấu Donic chất liệu thoáng mát', '2025-09-28 16:55:09'),
(51, 'Giày bóng bàn Mizuno', 'table_tennis', 1250000, 12, 'bongban7.jpg', 'Giày bóng bàn Mizuno nhẹ, bám sàn tốt', '2025-09-28 16:55:09'),
(52, 'Bao đựng vợt tennis Wilson 3 ngăn', 'tennis', 1100000, 15, 'tennis5.jpg', 'Túi đựng vợt tennis Wilson tiện lợi', '2025-09-28 16:55:09'),
(53, 'Mặt vợt tennis Babolat RPM', 'tennis', 890000, 20, 'tennis6.jpg', 'Mặt vợt RPM Spin nổi tiếng, kiểm soát bóng tốt', '2025-09-28 16:55:09'),
(54, 'Áo thi đấu tennis Nike', 'tennis', 650000, 22, 'tennis7.jpg', 'Áo tennis Nike chính hãng, thoáng khí', '2025-09-28 16:55:09');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `fullname`, `username`, `password`, `phone`, `created_at`) VALUES
(1, 'Đào Đức Beo', 'beo', '$2y$10$EvG.Mt1b2bDQ4M2ljmucq.5aO.Dp68QTNQwC2nulCgaK3acnhltwq', '1203233233', '2025-09-26 15:24:21'),
(2, 'Đào Đức Beoo', 'beoo', '$2y$10$lrRs6lIJ50g26fDjtRThmOT9cpYr8Kj.6ESqD/Yz4h5zZb03Wi9.C', '12032332335', '2025-09-26 15:25:16');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
