-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 22, 2026 at 10:31 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `careplus_hospital`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(10) UNSIGNED NOT NULL,
  `patient_id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `reason` text DEFAULT NULL,
  `status` enum('pending','confirmed','cancelled','completed') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `payment_method` varchar(30) NOT NULL DEFAULT 'pay_at_hospital',
  `payment_status` enum('unpaid','paid') NOT NULL DEFAULT 'unpaid',
  `payment_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `paid_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `patient_id`, `doctor_id`, `appointment_date`, `appointment_time`, `reason`, `status`, `created_at`, `payment_method`, `payment_status`, `payment_amount`, `paid_at`) VALUES
(1, 1, 1, '2026-12-20', '10:30:00', 'fobvhv', 'completed', '2026-12-17 10:47:36', 'pay_at_hospital', 'paid', 1000.00, '2026-12-18 07:35:30'),
(2, 1, 2, '2026-12-24', '11:15:00', '', 'cancelled', '2026-12-17 13:55:10', 'pay_at_hospital', 'unpaid', 0.00, NULL),
(3, 1, 1, '2026-12-28', '09:30:00', '', 'cancelled', '2026-12-17 16:00:00', 'pay_at_hospital', 'unpaid', 0.00, NULL),
(4, 1, 1, '2026-12-28', '09:30:00', '', 'cancelled', '2026-12-17 16:12:53', 'pay_at_hospital', 'unpaid', 0.00, NULL),
(5, 1, 1, '2026-12-29', '09:00:00', '', 'completed', '2026-12-17 16:29:53', 'pay_at_hospital', 'paid', 1000.00, '2026-12-18 11:10:54'),
(6, 1, 1, '2026-12-31', '09:00:00', '', 'completed', '2026-12-17 16:36:48', 'pay_at_hospital', 'paid', 1000.00, '2026-12-18 11:10:49'),
(7, 1, 1, '2026-12-19', '09:00:00', '', 'cancelled', '2026-12-17 17:41:10', 'pay_at_hospital', 'unpaid', 0.00, NULL),
(8, 1, 1, '2027-02-03', '09:00:00', '', 'cancelled', '2026-12-17 17:59:21', 'pay_at_hospital', 'unpaid', 0.00, NULL),
(9, 5, 1, '2027-01-30', '09:30:00', 'bjhjhjhjh', 'cancelled', '2026-12-18 01:22:21', 'pay_at_hospital', 'paid', 1000.00, '2026-12-18 07:35:37'),
(10, 6, 1, '2027-01-21', '12:00:00', '', 'cancelled', '2026-12-18 05:22:56', 'pay_at_hospital', 'paid', 1000.00, '2026-12-18 11:10:38'),
(11, 6, 1, '2027-01-20', '11:20:00', '', 'cancelled', '2026-12-18 05:24:05', 'pay_at_hospital', 'paid', 1000.00, '2026-12-18 11:10:44'),
(12, 7, 1, '2027-01-12', '11:40:00', 'jjj', 'completed', '2026-12-18 06:43:50', 'pay_at_hospital', 'paid', 1000.00, '2026-12-18 12:39:42'),
(13, 9, 2, '2027-01-19', '12:10:00', '', 'completed', '2026-12-21 16:00:10', 'pay_at_hospital', 'paid', 1298.79, '2026-12-21 21:49:50'),
(14, 10, 1, '2027-01-04', '12:40:00', '', 'completed', '2026-12-22 05:15:29', 'pay_at_hospital', 'paid', 1000.00, '2026-12-22 11:03:15');

-- --------------------------------------------------------

--
-- Table structure for table `appointment_tickets`
--

CREATE TABLE `appointment_tickets` (
  `id` int(10) UNSIGNED NOT NULL,
  `appointment_id` int(10) UNSIGNED NOT NULL,
  `ticket_number` varchar(40) NOT NULL,
  `qr_token_hash` char(64) NOT NULL,
  `ticket_status` enum('valid','cancelled','used') DEFAULT 'valid',
  `issued_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment_tickets`
--

INSERT INTO `appointment_tickets` (`id`, `appointment_id`, `ticket_number`, `qr_token_hash`, `ticket_status`, `issued_at`) VALUES
(1, 1, 'CP-TKT-2026-000001', 'bbb5bc8b005407424994fc0ded8f28d21f193b59d81100bc5661d101d8ae90c6', 'valid', '2026-12-17 10:47:36'),
(2, 2, 'CP-TKT-2026-000002', 'cd0cf327c8e0d367d9e5b653414c7094eae233363826cf0cafc1d1b5642a3d0d', 'cancelled', '2026-12-17 13:55:10'),
(3, 3, 'CP-TKT-2026-000003', 'c96d546dca87bd806b40476bd7b48ba0d9283f20a172835668736bbbf7c79553', 'cancelled', '2026-12-17 16:00:00'),
(4, 4, 'CP-TKT-2026-000004', 'ef5c5f9a2bc5191a1c89e973adf3308a4328d1eda35fb7cf3653b6a1051da966', 'cancelled', '2026-12-17 16:12:53'),
(5, 5, 'CP-TKT-2026-000005', 'd5c38c9a5e4eb1e48a3f544a522cd9ef6a8177ba3249df8f39ce44e0872f65d0', 'valid', '2026-12-17 16:29:53'),
(6, 6, 'CP-TKT-2026-000006', 'bd9630df83c36bbc6959224a93dc82795c8d7e6822c2fbc7fba0455d074ccfc0', 'valid', '2026-12-17 16:36:48'),
(7, 7, 'CP-TKT-2026-000007', '8d3ca0e9d4e2f952c254a061863ea3059c4ed5f3e293aed4c78bf574cd826290', 'cancelled', '2026-12-17 17:41:10'),
(8, 8, 'CP-TKT-2026-000008', '94cb5880903bc6c77018d02e318cade3b214d98bf9826e36557ddc024de86cb8', 'cancelled', '2026-12-17 17:59:21'),
(9, 9, 'CP-TKT-2026-000009', '7ceb73a781dbb21a1edb37433b718d0699fd221ba8928d3bfc738d0e0a8e8cd9', 'cancelled', '2026-12-18 01:22:21'),
(10, 10, 'CP-TKT-2026-000010', '8406b95f2b608d857fd555a37c14e331835773f74dae140831c346e043c03d77', 'cancelled', '2026-12-18 05:22:56'),
(11, 11, 'CP-TKT-2026-000011', '65bd377a04fc02e8af42155db573027568184de6920d4b317fbf4617dbdaa217', 'cancelled', '2026-12-18 05:24:05'),
(12, 12, 'CP-TKT-2026-000012', '4a8725dfdf7522b69dd2fb3debc1ba74c081f08bc82d915d26cfad0acca344f0', 'valid', '2026-12-18 06:43:50'),
(13, 13, 'CP-TKT-2026-000013', '5b8fc767f01efb525e4086001db80222a463cccd1837aa15c80e33451b38baa7', 'valid', '2026-12-21 16:00:10'),
(14, 14, 'CP-TKT-2026-000014', '0f2e1ca4817764005fdaf9e62fb5f83c9d7b79c38563e270338d084e2837f2b7', 'valid', '2026-12-22 05:15:29');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `description`) VALUES
(1, 'Cardiology', 'Heart and cardiovascular care'),
(2, 'Neurology', 'Brain and nervous system treatment'),
(3, 'Dermatology', 'Skin, hair and nail treatment'),
(4, 'Orthopedics', 'Bone, joint and muscle treatment'),
(5, 'Pediatrics', 'Healthcare for infants and children'),
(6, 'Dentistry', 'Dental and oral healthcare'),
(7, 'General Medicine', 'General medical consultation'),
(8, 'Gynecology', 'Womens reproductive healthcare');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `department_id` int(10) UNSIGNED DEFAULT NULL,
  `qualification` varchar(150) DEFAULT NULL,
  `experience_years` int(10) UNSIGNED DEFAULT 0,
  `consultation_fee` decimal(10,2) DEFAULT 0.00,
  `bio` text DEFAULT NULL,
  `license_number` varchar(60) DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`id`, `user_id`, `department_id`, `qualification`, `experience_years`, `consultation_fee`, `bio`, `license_number`, `specialization`, `status`, `created_at`) VALUES
(1, 3, 1, 'MBBS MD MS', 5, 1000.00, 'Dr. James Wilson is a dedicated cardiology specialist at CarePlus Hospital, committed to providing high-quality care for patients with heart and cardiovascular conditions. His clinical interests include heart disease prevention, hypertension management, cardiovascular health assessments, and the diagnosis and treatment of various heart-related conditions.\r\n\r\nHe believes in providing personalized treatment through careful evaluation, accurate diagnosis, and patient education. His approach focuses on helping patients understand their heart health and make informed decisions about their treatment and long-term well-being.\r\n\r\nAt CarePlus Hospital, he aims to deliver compassionate, patient-centered cardiovascular care in a supportive and professional environment.', '0987654321', 'cardiologist', 'active', '2026-12-17 10:23:10'),
(2, 4, 6, 'MBBS MD MS', 10, 1298.79, '', '0890809090', 'dentistry', 'active', '2026-12-17 11:03:27'),
(3, 8, 7, 'MBBS', 9, 999.87, 'nothing is more richer than fucking poor', '6566566555', 'General medicine', 'active', '2026-12-18 07:12:00');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_availability`
--

CREATE TABLE `doctor_availability` (
  `id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `day_of_week` tinyint(3) UNSIGNED NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `slot_minutes` int(10) UNSIGNED DEFAULT 30
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_availability`
--

INSERT INTO `doctor_availability` (`id`, `doctor_id`, `day_of_week`, `start_time`, `end_time`, `slot_minutes`) VALUES
(10, 1, 0, '10:00:00', '16:00:00', 10),
(11, 1, 1, '10:00:00', '16:00:00', 10),
(12, 1, 2, '10:00:00', '16:00:00', 10),
(13, 1, 3, '10:00:00', '16:00:00', 10),
(14, 1, 4, '10:00:00', '16:00:00', 10),
(15, 1, 5, '10:00:00', '16:00:00', 10),
(16, 1, 6, '10:00:00', '16:00:00', 10),
(17, 2, 0, '10:00:00', '16:00:00', 10),
(18, 2, 1, '10:00:00', '16:00:00', 10),
(19, 2, 2, '10:00:00', '16:00:00', 10),
(20, 2, 3, '10:00:00', '16:00:00', 10),
(21, 2, 4, '10:00:00', '16:00:00', 10),
(22, 2, 5, '10:00:00', '16:00:00', 10),
(23, 2, 6, '10:00:00', '16:00:00', 10);

-- --------------------------------------------------------

--
-- Table structure for table `doctor_leaves`
--

CREATE TABLE `doctor_leaves` (
  `id` int(10) UNSIGNED NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `leave_date` date NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_leaves`
--

INSERT INTO `doctor_leaves` (`id`, `doctor_id`, `leave_date`, `reason`, `created_at`) VALUES
(1, 1, '2026-12-25', 'personal leave', '2026-12-17 15:25:41');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_leave_requests`
--

CREATE TABLE `doctor_leave_requests` (
  `id` int(11) NOT NULL,
  `doctor_id` int(10) UNSIGNED NOT NULL,
  `leave_date` date NOT NULL,
  `reason` varchar(500) NOT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `admin_note` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `reviewed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_leave_requests`
--

INSERT INTO `doctor_leave_requests` (`id`, `doctor_id`, `leave_date`, `reason`, `status`, `admin_note`, `created_at`, `reviewed_at`) VALUES
(1, 1, '2026-12-25', 'personal leave', 'approved', '', '2026-12-17 15:23:24', '2026-12-17 21:10:41'),
(2, 1, '2026-12-31', 'test rejection workflow', 'rejected', '', '2026-12-17 16:33:43', '2026-12-17 22:19:26'),
(3, 1, '2026-12-27', 'Testing Admin Note Saving', 'rejected', 'Rejected for testing purposes. Please submit your leave requests in advance.', '2026-12-17 16:47:01', '2026-12-17 22:33:37'),
(4, 1, '2027-01-01', 'i dont want to come', 'rejected', '', '2026-12-17 17:52:41', '2026-12-17 23:38:40');

-- --------------------------------------------------------

--
-- Table structure for table `medical_records`
--

CREATE TABLE `medical_records` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `record_type` varchar(50) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medical_records`
--

INSERT INTO `medical_records` (`id`, `user_id`, `title`, `record_type`, `file_path`, `notes`, `created_at`) VALUES
(1, 1, 'Sample Blood Test', 'Lab Report', 'uploads/medical_records/record_1_4b183fb022e7071829997575ee1900ff.png', 'Test medical record upload', '2026-12-17 15:04:33');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `is_read`, `created_at`) VALUES
(1, 1, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket for its current status.', 1, '2026-12-17 10:47:36'),
(2, 1, 'Appointment Request Received', 'Your appointment request with Sachit Chaudhary has been received. Please check your appointment ticket for its current status.', 1, '2026-12-17 13:55:10'),
(3, 1, 'Appointment Cancelled', 'Your appointment #2 has been cancelled successfully.', 1, '2026-12-17 13:56:15'),
(4, 3, 'Leave Request Approved', 'Your leave request for 25 Dec 2026 has been approved.', 1, '2026-12-17 15:25:41'),
(5, 1, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 1, '2026-12-17 16:00:00'),
(6, 1, 'Appointment Confirmed', 'Hello Suchit Kumar Chaudhary, your appointment for 28 Dec 2026 at 09:30 AM has been confirmed by CarePlus Hospital.', 1, '2026-12-17 16:09:01'),
(7, 1, 'Appointment Cancelled', 'Your appointment #3 has been cancelled successfully.', 1, '2026-12-17 16:11:50'),
(8, 1, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 1, '2026-12-17 16:12:53'),
(9, 1, 'Appointment Confirmed', 'Hello Suchit Kumar Chaudhary, your appointment for 28 Dec 2026 at 09:30 AM has been confirmed by CarePlus Hospital.', 1, '2026-12-17 16:13:44'),
(10, 1, 'Appointment Cancelled', 'Your appointment #4 has been cancelled successfully.', 1, '2026-12-17 16:24:49'),
(11, 1, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 1, '2026-12-17 16:29:53'),
(12, 1, 'Appointment Confirmed', 'Hello Suchit Kumar Chaudhary, your appointment for 29 Dec 2026 at 09:00 AM has been confirmed by CarePlus Hospital.', 1, '2026-12-17 16:30:40'),
(13, 3, 'Leave Request Rejected', 'Your leave request for 31 Dec 2026 has been rejected.', 1, '2026-12-17 16:34:26'),
(14, 1, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 1, '2026-12-17 16:36:48'),
(15, 3, 'Leave Request Rejected', 'Your leave request for 27 Dec 2026 has been rejected. Admin note: Rejected for testing purposes. Please submit your leave requests in advance.', 1, '2026-12-17 16:48:37'),
(16, 1, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 1, '2026-12-17 17:41:10'),
(17, 2, 'New Appointment Booking', 'New appointment booking received. Patient: Suchit Kumar Chaudhary. Doctor: Dr. Manjay Thakur. Date: 19 Dec 2026. Time: 09:00 AM. Appointment ID: #7.', 1, '2026-12-17 17:41:10'),
(18, 2, 'New Doctor Leave Request', 'Manjay Thakur submitted a leave request for 01 Jan 2027. Reason: i dont want to come Request ID: #4', 1, '2026-12-17 17:52:41'),
(19, 3, 'Leave Request Rejected', 'Your leave request for 01 Jan 2027 has been rejected.', 1, '2026-12-17 17:53:40'),
(20, 1, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 1, '2026-12-17 17:59:21'),
(21, 2, 'New Appointment Booking', 'New appointment booking received. Patient: Suchit Kumar Chaudhary. Doctor: Dr. Manjay Thakur. Date: 03 Feb 2027. Time: 09:00 AM. Appointment ID: #8.', 1, '2026-12-17 17:59:21'),
(22, 1, 'Appointment Cancelled', 'Your appointment #8 has been cancelled successfully.', 1, '2026-12-17 18:01:18'),
(23, 3, 'Patient Cancelled Appointment', 'Patient Suchit Kumar Chaudhary cancelled appointment #8 with Dr. Manjay Thakur scheduled for 03 Feb 2027 at 09:00 AM.', 1, '2026-12-17 18:01:18'),
(24, 2, 'Appointment Cancelled', 'Patient Suchit Kumar Chaudhary cancelled appointment #8 with Dr. Manjay Thakur scheduled for 03 Feb 2027 at 09:00 AM.', 1, '2026-12-17 18:01:18'),
(25, 5, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 0, '2026-12-18 01:22:21'),
(26, 2, 'New Appointment Booking', 'New appointment booking received. Patient: Sujan Kumar Chaudhary. Doctor: Dr. Manjay Thakur. Date: 30 Jan 2027. Time: 09:30 AM. Appointment ID: #9.', 1, '2026-12-18 01:22:21'),
(27, 5, 'Appointment Confirmed', 'Hello Sujan Kumar Chaudhary, your appointment for 30 Jan 2027 at 09:30 AM has been confirmed by CarePlus Hospital.', 0, '2026-12-18 01:23:43'),
(28, 1, 'Payment Received', 'Hello Suchit Kumar Chaudhary, your hospital payment of Rs. 1,000.00 for appointment #1 has been recorded successfully. Thank you for choosing CarePlus Hospital.', 1, '2026-12-18 01:50:30'),
(29, 5, 'Payment Received', 'Hello Sujan Kumar Chaudhary, your hospital payment of Rs. 1,000.00 for appointment #9 has been recorded successfully. Thank you for choosing CarePlus Hospital.', 0, '2026-12-18 01:50:37'),
(30, 6, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 0, '2026-12-18 05:22:56'),
(31, 2, 'New Appointment Booking', 'New appointment booking received. Patient: Govind. Doctor: Dr. Manjay Thakur. Date: 21 Jan 2027. Time: 12:00 PM. Appointment ID: #10.', 1, '2026-12-18 05:22:56'),
(32, 6, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 0, '2026-12-18 05:24:05'),
(33, 2, 'New Appointment Booking', 'New appointment booking received. Patient: Govind. Doctor: Dr. Manjay Thakur. Date: 20 Jan 2027. Time: 11:20 AM. Appointment ID: #11.', 1, '2026-12-18 05:24:05'),
(34, 6, 'Payment Received', 'Hello Govind, your hospital payment of Rs. 1,000.00 for appointment #10 has been recorded successfully. Thank you for choosing CarePlus Hospital.', 0, '2026-12-18 05:25:38'),
(35, 6, 'Payment Received', 'Hello Govind, your hospital payment of Rs. 1,000.00 for appointment #11 has been recorded successfully. Thank you for choosing CarePlus Hospital.', 0, '2026-12-18 05:25:44'),
(36, 1, 'Payment Received', 'Hello Suchit Kumar Chaudhary, your hospital payment of Rs. 1,000.00 for appointment #6 has been recorded successfully. Thank you for choosing CarePlus Hospital.', 0, '2026-12-18 05:25:49'),
(37, 1, 'Payment Received', 'Hello Suchit Kumar Chaudhary, your hospital payment of Rs. 1,000.00 for appointment #5 has been recorded successfully. Thank you for choosing CarePlus Hospital.', 0, '2026-12-18 05:25:54'),
(38, 1, 'Appointment Confirmed', 'Hello Suchit Kumar Chaudhary, your appointment for 19 Dec 2026 at 09:00 AM has been confirmed by CarePlus Hospital.', 0, '2026-12-18 05:26:01'),
(39, 1, 'Appointment Cancelled', 'Hello Suchit Kumar Chaudhary, your appointment for 19 Dec 2026 at 09:00 AM has been cancelled by CarePlus Hospital.', 0, '2026-12-18 05:26:08'),
(40, 5, 'Appointment Cancelled', 'Hello Sujan Kumar Chaudhary, your appointment for 30 Jan 2027 at 09:30 AM has been cancelled by CarePlus Hospital.', 0, '2026-12-18 05:26:21'),
(41, 6, 'Appointment Cancelled', 'Hello Govind, your appointment for 21 Jan 2027 at 12:00 PM has been cancelled by CarePlus Hospital.', 0, '2026-12-18 05:26:26'),
(42, 6, 'Appointment Cancelled', 'Hello Govind, your appointment for 20 Jan 2027 at 11:20 AM has been cancelled by CarePlus Hospital.', 0, '2026-12-18 05:26:31'),
(43, 1, 'Appointment Confirmed', 'Hello Suchit Kumar Chaudhary, your appointment for 31 Dec 2026 at 09:00 AM has been confirmed by CarePlus Hospital.', 0, '2026-12-18 05:26:43'),
(44, 1, 'Appointment Completed', 'Hello Suchit Kumar Chaudhary, your appointment on 31 Dec 2026 has been marked as completed. Thank you for choosing CarePlus Hospital.', 0, '2026-12-18 05:26:49'),
(45, 1, 'Appointment Completed', 'Hello Suchit Kumar Chaudhary, your appointment on 29 Dec 2026 has been marked as completed. Thank you for choosing CarePlus Hospital.', 0, '2026-12-18 05:26:56'),
(46, 7, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 0, '2026-12-18 06:43:50'),
(47, 2, 'New Appointment Booking', 'New appointment booking received. Patient: maria. Doctor: Dr. Manjay Thakur. Date: 12 Jan 2027. Time: 11:40 AM. Appointment ID: #12.', 1, '2026-12-18 06:43:50'),
(48, 7, 'Appointment Confirmed', 'Hello maria, your appointment for 12 Jan 2027 at 11:40 AM has been confirmed by CarePlus Hospital.', 0, '2026-12-18 06:44:47'),
(49, 7, 'Appointment Completed', 'Hello maria, your appointment on 12 Jan 2027 has been marked as completed. Thank you for choosing CarePlus Hospital.', 0, '2026-12-18 06:44:54'),
(50, 7, 'Payment Received', 'Hello maria, your hospital payment of Rs. 1,000.00 for appointment #12 has been recorded successfully. Thank you for choosing CarePlus Hospital.', 0, '2026-12-18 06:54:42'),
(51, 9, 'Appointment Request Received', 'Your appointment request with Jhony liver has been received. Please check your appointment ticket.', 1, '2026-12-21 16:00:10'),
(52, 2, 'New Appointment Booking', 'New appointment booking received. Patient: Oshika Shrestha. Doctor: Dr. Jhony liver. Date: 19 Jan 2027. Time: 12:10 PM. Appointment ID: #13.', 0, '2026-12-21 16:00:10'),
(53, 9, 'Payment Received', 'Hello Oshika Shrestha, your hospital payment of Rs. 1,298.79 for appointment #13 has been recorded successfully. Thank you for choosing CarePlus Hospital.', 1, '2026-12-21 16:04:50'),
(54, 9, 'Appointment Confirmed', 'Hello Oshika Shrestha, your appointment for 19 Jan 2027 at 12:10 PM has been confirmed by CarePlus Hospital.', 1, '2026-12-21 16:04:52'),
(55, 9, 'Appointment Completed', 'Hello Oshika Shrestha, your appointment on 19 Jan 2027 has been marked as completed. Thank you for choosing CarePlus Hospital.', 1, '2026-12-21 16:04:56'),
(56, 10, 'Appointment Request Received', 'Your appointment request with Manjay Thakur has been received. Please check your appointment ticket.', 0, '2026-12-22 05:15:29'),
(57, 2, 'New Appointment Booking', 'New appointment booking received. Patient: Kancha Kumar Chaudhary. Doctor: Dr. Manjay Thakur. Date: 04 Jan 2027. Time: 12:40 PM. Appointment ID: #14.', 0, '2026-12-22 05:15:29'),
(58, 10, 'Appointment Confirmed', 'Hello Kancha Kumar Chaudhary, your appointment for 04 Jan 2027 at 12:40 PM has been confirmed by CarePlus Hospital.', 0, '2026-12-22 05:18:07'),
(59, 10, 'Appointment Completed', 'Hello Kancha Kumar Chaudhary, your appointment on 04 Jan 2027 has been marked as completed. Thank you for choosing CarePlus Hospital.', 0, '2026-12-22 05:18:12'),
(60, 10, 'Payment Received', 'Hello Kancha Kumar Chaudhary, your hospital payment of Rs. 1,000.00 for appointment #14 has been recorded successfully. Thank you for choosing CarePlus Hospital.', 0, '2026-12-22 05:18:15');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `email`, `token_hash`, `expires_at`, `used_at`, `created_at`) VALUES
(2, 'samirchaudharya@gmail.com', '96a938d9f2434a9ea64693cbe6b32be2ecf89cf9eb14548553bf84634f0c890f', '2026-12-17 23:20:24', '2026-12-17 22:50:53', '2026-12-17 17:05:24'),
(3, 'samirjaiswal776@gmail.com', '5ac2d2bf4b0c81e2c93008f9230e54fefd27014ec62bcabc0a3a5823b01af17c', '2026-12-18 08:15:35', NULL, '2026-12-18 02:00:35'),
(4, 'sujan@gmail.com', '5fdc65f5888d59d23857bc5228e162bc916913754ef693a77f1164cea3b355fd', '2026-12-18 08:16:22', '2026-12-18 07:46:55', '2026-12-18 02:01:22'),
(6, 'samirchaudharya@gmail.com', 'efa0cbd1340efc790b25d76fc09e3afd59b7d40e9287c7fefa7ab63c490ebfdd', '2026-12-18 08:27:55', '2026-12-18 07:58:20', '2026-12-18 02:12:55');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(190) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('patient','doctor','admin') DEFAULT 'patient',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `patient_id` varchar(32) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` varchar(30) DEFAULT NULL,
  `country` varchar(80) DEFAULT NULL,
  `province` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `postal_code` varchar(20) DEFAULT NULL,
  `emergency_contact_name` varchar(100) DEFAULT NULL,
  `emergency_relationship` varchar(50) DEFAULT NULL,
  `emergency_contact_phone` varchar(20) DEFAULT NULL,
  `emergency_alternative_phone` varchar(20) DEFAULT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `preferred_language` varchar(20) DEFAULT 'English',
  `preferred_contact_method` varchar(20) DEFAULT 'email',
  `appointment_reminders` tinyint(1) DEFAULT 1,
  `accessibility_assistance` varchar(255) DEFAULT NULL,
  `privacy_consent_at` datetime DEFAULT NULL,
  `terms_version` varchar(20) DEFAULT NULL,
  `marketing_consent` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `phone`, `password_hash`, `role`, `created_at`, `patient_id`, `date_of_birth`, `gender`, `country`, `province`, `city`, `address`, `postal_code`, `emergency_contact_name`, `emergency_relationship`, `emergency_contact_phone`, `emergency_alternative_phone`, `profile_photo`, `preferred_language`, `preferred_contact_method`, `appointment_reminders`, `accessibility_assistance`, `privacy_consent_at`, `terms_version`, `marketing_consent`) VALUES
(1, 'Suchit Kumar Chaudhary', 'samirchaudharya@gmail.com', '+97765273425', '$2y$12$1x2do9BNKH.zlU7dCqnoj./SPJq6b8LNTt7T3iHBSuUAgo3S5eMVa', 'patient', '2026-12-17 08:49:10', 'CP-2026-7F95299F', '2004-07-11', 'Male', 'Nepal', 'Madhesh', 'Kathmandu', 'baundhara', '2051903', 'Samir Chaudhary', 'Sibling', '9889999999', '9999988900', 'profile_photos/c916d26d245672bf05d1d2fea48c021c.jpg', 'Nepali', 'phone', 1, 'nothing', '2026-12-17 14:34:10', '1.0', 1),
(2, 'Samir Chaudhary', 'samirjaiswal776@gmail.com', '9814789057', '$2y$12$mAsWuyEK41x7hy4XJ5qmJePKGwQTHfEnKO8Yz5.pj3NEVGzMb7lBu', 'admin', '2026-12-17 10:02:07', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'English', 'email', 1, NULL, NULL, NULL, 0),
(3, 'Manjay Thakur', 'manjay@gmail.com', '9814285265', '$2y$12$jKnMQgSTI2X/ed.1fIwUxOSOLtuD5YAzGWenedR3r2WV3s5OAlrM2', 'doctor', '2026-12-17 10:23:10', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'doctor_photos/0fbb5a52d40aab5d1bbf5180cc4c4be6.jpg', 'English', 'email', 1, NULL, NULL, NULL, 0),
(4, 'Jhony liver', 'sachit@gmail.com', '9743993752', '$2y$12$8hSJMyFQTYKCZI.oF/O6MuhqL7jABQ7qdp/pz4g0qhWXVPGhTQdPm', 'doctor', '2026-12-17 11:03:27', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'doctor_4_3dc7146890da8ac5916894ae.jpg', 'English', 'email', 1, NULL, NULL, NULL, 0),
(5, 'Sujan Kumar Chaudhary', 'sujan@gmail.com', '+977 9876765434', '$2y$12$6byr6btk4thFxfadvc4bd.Ek.hNn3jWjDa1XMvGwAtSFKPHFSlwSq', 'patient', '2026-12-18 01:20:42', 'CP-2026-5608655E', '2008-11-18', 'Male', 'Nepal', 'Madhesh Province', 'Malangwa', 'bawndhara', '2051903', 'Samir Chaudhary', 'Sibling', '9889999999', '9999988900', 'profile_photos/8d745fde5cedf32f7d35502ee041f05b.png', 'Nepali', 'email', 1, 'I need wheelchair assistance.', '2026-12-18 07:05:42', '1.0', 1),
(6, 'Govind', 'govind@gmail.com', '+977 9876545454', '$2y$12$4BDxiPvBk.nF..lVKkchMOfG9P6Yg/omW6HvtM5veM9X3ZFOBxsyi', 'patient', '2026-12-18 05:21:54', 'CP-2026-35A239A3', '2004-07-28', 'Male', 'Nepal', 'Madhesh Province', 'Siraha', 'jhkjdkfjds', '76767', 'samir', 'Friend', '9878787865', '9876665544', 'profile_photos/d7adf6ba1ce6cc9571b4dadc43d00d9c.png', 'Nepali', 'email', 1, 'none', '2026-12-18 11:06:54', '1.0', 1),
(7, 'maria', 'maria@gmail.com', '+977 9876767878', '$2y$12$X94BOTPVZohvGd0xF0oyC.hKbruDztdEbJLV9bFXbmweOwe52YjuC', 'patient', '2026-12-18 06:41:03', 'CP-2026-AA79FB31', '2002-02-19', 'Female', 'Nepal', 'Bagmati Province', 'Bhaktapur', '', '8989', '', '', '', '', 'profile_photos/734249b58d316dda3aec15f9c6133f8f.webp', 'English', 'email', 1, '', '2026-12-18 12:26:03', '1.0', 1),
(8, 'rahul', 'rahul@gmail.com', '9877666676', '$2y$12$2/g/6BAO18wTRAz0SwqxYOmlkKOvVKZZ5fYhuISsMVl2fH1bXKA1C', 'doctor', '2026-12-18 07:12:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'English', 'email', 1, NULL, NULL, NULL, 0),
(9, 'Oshika Shrestha', 'oshika@gmail.com', '+977 9876543221', '$2y$12$Cxs48a73j5NiIpM6f830Luad4TRCV/WDE8MUtwVg2U48aozknrwoa', 'patient', '2026-12-21 15:58:18', 'CP-2026-129A315B', '2006-01-10', 'Female', 'Nepal', 'Bagmati Province', 'Bharatpur', 'jhkjdkfjds', '8989', 'samir', 'Friend', '9878787865', '9876665544', 'profile_photos/0409779f285428f08a848ef359190b4f.webp', 'Nepali', 'email', 1, 'none', '2026-12-21 21:43:18', '1.0', 1),
(10, 'Kancha Kumar Chaudhary', 'kancha@gmail.com', '+977 9887661212', '$2y$12$UyGEsCug3M6huoYS16p6aOdziO7hwtS/cKtkPHA/gRbqRxnWtWli2', 'patient', '2026-12-22 05:14:07', 'CP-2026-04120707', '2004-07-11', 'Male', 'Nepal', 'Madhesh Province', 'Malangwa', '', '8787', 'Sujan Kumar Chaudhary', 'Friend', '9876765434', '9876765434', 'profile_photos/37db0e3b01b3aa883669fbb3e93aafce.png', 'Nepali', 'email', 1, '', '2026-12-22 10:59:07', '1.0', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `idx_doctor_date` (`doctor_id`,`appointment_date`);

--
-- Indexes for table `appointment_tickets`
--
ALTER TABLE `appointment_tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ticket_number` (`ticket_number`),
  ADD UNIQUE KEY `qr_token_hash` (`qr_token_hash`),
  ADD UNIQUE KEY `unique_appointment_ticket` (`appointment_id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `license_number` (`license_number`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `doctor_leaves`
--
ALTER TABLE `doctor_leaves`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_doctor_leave` (`doctor_id`,`leave_date`);

--
-- Indexes for table `doctor_leave_requests`
--
ALTER TABLE `doctor_leave_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_doctor_leave_status` (`doctor_id`,`leave_date`,`status`);

--
-- Indexes for table `medical_records`
--
ALTER TABLE `medical_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_token_hash` (`token_hash`),
  ADD KEY `idx_reset_email` (`email`),
  ADD KEY `idx_reset_expiry` (`expires_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `patient_id` (`patient_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `appointment_tickets`
--
ALTER TABLE `appointment_tickets`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `doctor_leaves`
--
ALTER TABLE `doctor_leaves`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `doctor_leave_requests`
--
ALTER TABLE `doctor_leave_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `medical_records`
--
ALTER TABLE `medical_records`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`);

--
-- Constraints for table `appointment_tickets`
--
ALTER TABLE `appointment_tickets`
  ADD CONSTRAINT `appointment_tickets_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `doctors`
--
ALTER TABLE `doctors`
  ADD CONSTRAINT `doctors_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `doctors_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `doctor_availability`
--
ALTER TABLE `doctor_availability`
  ADD CONSTRAINT `doctor_availability_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `doctor_leaves`
--
ALTER TABLE `doctor_leaves`
  ADD CONSTRAINT `doctor_leaves_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `doctor_leave_requests`
--
ALTER TABLE `doctor_leave_requests`
  ADD CONSTRAINT `fk_leave_request_doctor` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `medical_records`
--
ALTER TABLE `medical_records`
  ADD CONSTRAINT `medical_records_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
