-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: interchange.proxy.rlwy.net:13519
-- Generation Time: Nov 27, 2026 at 01:26 PM
-- Server version: 8.4.13
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `railway`
--

-- --------------------------------------------------------

--
-- Table structure for table `ailog`
--

CREATE TABLE `ailog` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `timestamp` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `aimodule`
--

CREATE TABLE `aimodule` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `desc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `confidence` int NOT NULL DEFAULT '90',
  `settings` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `announcement`
--

CREATE TABLE `announcement` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcement`
--

INSERT INTO `announcement` (`id`, `title`, `date`, `category`, `priority`, `content`, `createdAt`, `updatedAt`) VALUES
('3c9ba36f-6679-4c23-8402-c6390ca5c99b', 'Annual Team Building Retreat', 'Oct 28', 'Events', 'high', 'We are excited to announce our annual team building retreat! Join us for a weekend of fun, collaboration, and networking at the Mountain Resort. Transportation and accommodation will be provided.', '2026-08-04 10:33:49.228', '2026-08-04 10:33:49.228'),
('5c3833e1-c640-48c2-b6a9-e434a543270e', 'Annual Team Building Retreat', 'Oct 28', 'Events', 'high', 'We are excited to announce our annual team building retreat! Join us for a weekend of fun, collaboration, and networking at the Mountain Resort. Transportation and accommodation will be provided.', '2026-07-12 08:22:49.147', '2026-07-12 08:22:49.147'),
('7d44ce2e-7f4b-4a9e-b7d6-20a7ef09129a', 'New Health Insurance Policy', 'Oct 22', 'Updates', 'medium', 'Our health insurance provider has been updated to Blue Cross Premium. Please review the new policy documents in the Benefits section for details on coverage and benefits.', '2026-08-04 10:33:49.228', '2026-08-04 10:33:49.228'),
('8f943ee7-5279-44b4-9e64-210d65d0b93e', 'New Health Insurance Policy', 'Oct 22', 'Updates', 'medium', 'Our health insurance provider has been updated to Blue Cross Premium. Please review the new policy documents in the Benefits section for details on coverage and benefits.', '2026-07-12 08:22:49.147', '2026-07-12 08:22:49.147'),
('a21cab38-0149-4c1c-a35d-e389b29d02ea', 'WFH Policy Update', 'Oct 15', 'HR', 'low', 'Starting next month, our flexible work policy will allow for up to 3 days of remote work per week. Please coordinate with your manager for scheduling.', '2026-08-04 10:33:49.228', '2026-08-04 10:33:49.228'),
('fddf2671-ba63-4f55-af7d-bf018e72d5f9', 'WFH Policy Update', 'Oct 15', 'HR', 'low', 'Starting next month, our flexible work policy will allow for up to 3 days of remote work per week. Please coordinate with your manager for scheduling.', '2026-07-12 08:22:49.147', '2026-07-12 08:22:49.147');

-- --------------------------------------------------------

--
-- Table structure for table `approvallog`
--

CREATE TABLE `approvallog` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entityId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entityType` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `workflowId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `workflowVersion` int DEFAULT NULL,
  `stepOrder` int NOT NULL,
  `previousStep` int DEFAULT NULL,
  `nextStep` int DEFAULT NULL,
  `approverId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `comments` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `approvalstep`
--

CREATE TABLE `approvalstep` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `workflowId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `stepOrder` int NOT NULL,
  `sequence` int NOT NULL DEFAULT '0',
  `approverType` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ROLE',
  `approverRole` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `isRequired` tinyint(1) NOT NULL DEFAULT '1',
  `canSkip` tinyint(1) NOT NULL DEFAULT '0',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `approvalstep`
--

INSERT INTO `approvalstep` (`id`, `workflowId`, `stepOrder`, `sequence`, `approverType`, `approverRole`, `isRequired`, `canSkip`, `createdAt`) VALUES
('67445a0d-e264-433a-bb51-81a964a0f0d8', '69b85d6a-7513-4be0-a33b-586576125f38', 1, 1, 'MANAGER', 'MANAGER', 1, 0, '2026-11-03 13:12:36.847');

-- --------------------------------------------------------

--
-- Table structure for table `approvalworkflow`
--

CREATE TABLE `approvalworkflow` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `module` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `version` int NOT NULL DEFAULT '1',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `effectiveDate` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `approvalworkflow`
--

INSERT INTO `approvalworkflow` (`id`, `organizationId`, `name`, `module`, `description`, `version`, `status`, `isActive`, `effectiveDate`, `createdAt`, `updatedAt`) VALUES
('69b85d6a-7513-4be0-a33b-586576125f38', 'c66169a7-8a97-4273-9754-08f3a214195c', 'test comp change', 'SalaryIncrementRequest', 'test comp change', 1, 'Active', 1, '2026-11-03 13:12:36.847', '2026-11-03 13:12:36.847', '2026-11-03 13:12:36.847');

-- --------------------------------------------------------

--
-- Table structure for table `attendancelog`
--

CREATE TABLE `attendancelog` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `clockIn` datetime(3) NOT NULL,
  `clockOut` datetime(3) DEFAULT NULL,
  `totalWorkedMin` int NOT NULL DEFAULT '0',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Present',
  `mode` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Office',
  `shiftId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lateMinutes` int NOT NULL DEFAULT '0',
  `earlyExitMinutes` int NOT NULL DEFAULT '0',
  `overtimeMinutes` int NOT NULL DEFAULT '0',
  `breakMinutes` int NOT NULL DEFAULT '0',
  `isHalfDay` tinyint(1) NOT NULL DEFAULT '0',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendancelog`
--

INSERT INTO `attendancelog` (`id`, `userId`, `date`, `clockIn`, `clockOut`, `totalWorkedMin`, `status`, `mode`, `shiftId`, `lateMinutes`, `earlyExitMinutes`, `overtimeMinutes`, `breakMinutes`, `isHalfDay`, `createdAt`) VALUES
('0927fa52-d404-4fb5-9ab8-ef539248aa61', '919bf799-7654-424d-b92e-dd29c33f83a4', '2026-09-02', '2026-09-02 05:02:08.019', '2026-09-02 05:02:43.248', 0, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-02 05:02:08.033'),
('1d3d4049-50ca-45dd-97f6-28916964019a', '919bf799-7654-424d-b92e-dd29c33f83a4', '2026-10-30', '2026-10-30 12:50:51.825', '2026-10-30 12:50:58.965', 0, 'Late', 'Office', '581112d1-4fd1-4f3b-91e5-0a698d57e975', 230, 310, 0, 60, 1, '2026-10-30 12:50:51.833'),
('1ea0bdf5-ed96-46f4-842e-ef024cab40fd', '8538faa7-cca4-44ab-b977-727323180c29', '2026-09-01', '2026-09-01 10:30:00.000', '2026-09-01 17:00:00.000', 390, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-01 11:06:16.228'),
('23fd7c60-66c0-47d5-912a-b6435cb60c36', '919bf799-7654-424d-b92e-dd29c33f83a4', '2026-09-02', '2026-09-02 05:05:40.611', '2026-09-09 19:30:28.123', 10944, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-02 05:05:40.627'),
('46ded79a-5a22-4a94-803a-9eff374b9ef9', '8538faa7-cca4-44ab-b977-727323180c29', '2026-09-21', '2026-09-21 09:00:00.000', '2026-09-21 18:00:00.000', 480, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-17 11:22:23.887'),
('5709da92-4292-4d68-861e-48e1cf413016', '406e02a7-6797-40ee-9bfc-0c6fe5044564', '2026-09-01', '2026-09-01 10:00:00.000', '2026-09-01 18:00:00.000', 480, 'On Leave', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-01 11:27:35.950'),
('5bd205f1-6e75-4b02-b1b0-103b3bc7a4bb', 'b6327d4c-72c6-4894-bc01-b93d81d49e8e', '2026-11-19', '2026-11-19 09:00:00.000', '2026-11-19 18:00:00.000', 480, 'Present', 'Office', NULL, 0, 0, 0, 60, 0, '2026-11-19 06:18:36.725'),
('63cbda07-a0f1-40de-8e28-7b182192325f', '919bf799-7654-424d-b92e-dd29c33f83a4', '2026-09-02', '2026-09-02 04:57:53.319', '2026-09-02 04:59:49.593', 1, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-02 04:57:53.333'),
('81908253-a59b-4e00-a17c-5be63c26a512', 'f2cd7c13-e81a-4fe6-a35a-18c52c8bea57', '2026-10-30', '2026-10-30 10:39:25.619', '2026-10-30 10:40:29.001', 1, 'Late', 'Office', '581112d1-4fd1-4f3b-91e5-0a698d57e975', 99, 440, 0, 60, 1, '2026-10-30 10:39:25.628'),
('866dc2fc-d92b-48c8-b6c7-9ae9f4708dfa', '8538faa7-cca4-44ab-b977-727323180c29', '2026-09-02', '2026-09-02 10:31:00.000', '2026-09-02 18:30:00.000', 479, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-01 11:07:41.807'),
('8ae56ba1-045b-49cd-bddd-642af9c81ac8', '919bf799-7654-424d-b92e-dd29c33f83a4', '2026-09-02', '2026-09-02 05:04:06.628', '2026-09-02 05:04:31.205', 0, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-02 05:04:06.639'),
('b37929ab-a94a-470c-b875-99adbd499e45', '406e02a7-6797-40ee-9bfc-0c6fe5044564', '2026-09-20', '2026-09-20 09:00:00.000', '2026-09-20 18:00:00.000', 480, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-17 11:20:32.603'),
('c1e623ca-90e7-474a-8c19-0b545b9510e0', 'f2cd7c13-e81a-4fe6-a35a-18c52c8bea57', '2026-10-30', '2026-10-30 10:38:11.775', '2026-10-30 10:38:28.361', 0, 'Late', 'Office', '581112d1-4fd1-4f3b-91e5-0a698d57e975', 98, 442, 0, 60, 1, '2026-10-30 10:38:11.789'),
('ce8513f0-d93c-4556-8f45-f59897ba6a7b', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', '2026-09-18', '2026-09-18 05:23:17.592', NULL, 0, 'Present', 'Office', '581112d1-4fd1-4f3b-91e5-0a698d57e975', 0, 0, 0, 0, 0, '2026-09-18 05:23:17.600'),
('ddb53022-031d-47ba-93b3-454b1c574341', '919bf799-7654-424d-b92e-dd29c33f83a4', '2026-09-01', '2026-09-01 11:23:45.667', '2026-09-02 04:57:44.535', 1053, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-01 11:23:45.680'),
('e31996ea-81c0-42b1-a356-64b303ca80ff', '919bf799-7654-424d-b92e-dd29c33f83a4', '2026-09-01', '2026-09-01 07:22:15.697', '2026-09-01 07:22:19.639', 0, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-01 07:22:15.710'),
('e5894b0e-4166-438e-b193-bf36a99348d1', '8538faa7-cca4-44ab-b977-727323180c29', '2026-09-01', '2026-09-01 10:30:00.000', '2026-09-01 17:00:00.000', 390, 'Present', 'Office', NULL, 0, 0, 0, 0, 0, '2026-09-01 11:08:46.461');

-- --------------------------------------------------------

--
-- Table structure for table `attendancepolicy`
--

CREATE TABLE `attendancepolicy` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `lateMarkThresholdMin` int NOT NULL DEFAULT '15',
  `lateMarksForHalfDay` int NOT NULL DEFAULT '3',
  `earlyExitThresholdMin` int NOT NULL DEFAULT '15',
  `earlyExitsForHalfDay` int NOT NULL DEFAULT '3',
  `halfDayWorkMin` int NOT NULL DEFAULT '240',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auditlog`
--

CREATE TABLE `auditlog` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ipAddress` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auditlog`
--

INSERT INTO `auditlog` (`id`, `userId`, `action`, `details`, `ipAddress`, `createdAt`, `organizationId`) VALUES
('013ef77e-d6e3-417b-ac99-42b1bd54ff7e', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.9', '2026-09-01 11:17:44.988', NULL),
('01723583-795c-4b51-8015-f3eeede50813', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 06:27:07.781', NULL),
('01d5fdbb-80c3-4dec-ba8c-d4f2ee5c23c9', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '100.64.0.9', '2026-09-17 09:34:25.111', NULL),
('01e5f03c-4336-4cb0-9a32-db5d236f68be', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 13:22:48.792', NULL),
('03cb559a-fdc8-4946-9d67-66f8f83e19a8', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-11-03 12:21:07.981', NULL),
('03dc1f8c-6c73-4163-ba76-8e741319d794', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'REORDER_PRICING_PLANS', 'Reordered pricing plans list', '::ffff:100.64.0.15', '2026-09-01 10:24:54.872', NULL),
('03dcdea4-8906-4470-8d59-ef9efa6024c0', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:30:36.651', NULL),
('04058b24-0488-4ca3-894f-d99eede76bf3', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"Test Prov Org 1795066848351\" with admin \"test_prov_1795066848351@gmail.com\" on plan \"Trial\"', '100.64.0.1', '2026-11-19 05:40:49.361', NULL),
('0448e112-5928-485c-b253-17a79108d075', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-09-01 10:52:30.411', NULL),
('047ed6f7-6b5e-42cd-a405-3eace7c4e502', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.7', '2026-09-09 19:29:50.237', NULL),
('05b88b92-b348-49f5-954c-1e988a67e0a5', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-09-01 09:01:30.150', NULL),
('061a741d-f098-42ba-b78a-8f99d4413cd2', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:00:45.461', NULL),
('0699bb61-817b-4329-b19c-22612d51ed80', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 08:01:17.492', NULL),
('0781890a-0311-427f-ae37-48fbb3771ee3', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-09-28 13:46:16.037', NULL),
('0830c477-69f8-4c10-bdd2-0d841af709bb', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'USER_LOGIN', 'User logged in successfully', '100.64.0.14', '2026-09-18 05:13:57.521', NULL),
('084d624e-b0ef-45a6-a193-7c14f708f84e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:55:10.397', NULL),
('08e324d5-5fdc-4473-9e20-24b40e36299b', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.9', '2026-09-09 21:39:35.897', NULL),
('092ce388-f21c-4c10-89a6-92fa008ee019', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 06:14:22.957', NULL),
('09468238-4c99-47a4-876c-f6c71af67882', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:12:58.075', NULL),
('09a2fab6-85e9-4f31-b4ea-fe2cb48bdeec', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.7', '2026-09-09 19:30:49.915', NULL),
('0a27d1fb-d7f3-4a43-aee6-7bd361cb5d58', 'f2cd7c13-e81a-4fe6-a35a-18c52c8bea57', 'USER_LOGIN', 'User logged in successfully', '100.64.0.8', '2026-10-30 10:37:39.138', NULL),
('0a40f2fb-e07c-4972-b4e8-738b55156875', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-11-14 10:36:08.650', NULL),
('0ac414c0-aba1-45c2-bc3a-a60e728e00fe', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-09-09 19:28:01.755', NULL),
('0acf31b4-84d9-4147-9c50-738b359bd442', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:29:02.171', NULL),
('0af1fff7-2121-4072-902c-50987bc00aca', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:13:04.897', NULL),
('0b270ce8-b19e-4085-be16-a00d5634493a', NULL, 'USER_REGISTER', 'User registered successfully with role: CANDIDATE', '100.64.0.19', '2026-11-19 05:33:35.730', NULL),
('0bfb8966-e8e3-4f2f-a828-f03e75c93f4f', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.10', '2026-08-31 06:14:53.736', NULL),
('0c08745b-1c2e-4a74-92c2-fecfce265704', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 06:03:11.728', NULL),
('0c0aed69-6126-42cb-af2b-1083b3251bf9', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-09-17 09:10:22.239', NULL),
('0c307234-871f-4436-a894-dc7fe9e2d0d4', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.7', '2026-09-01 12:09:20.348', NULL),
('0c9a87cc-568e-445c-ba28-876cc9e0895d', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.22', '2026-09-01 11:39:42.571', NULL),
('0ccafe15-6dd0-4ee4-8f46-dd20b362cc52', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.20', '2026-10-30 10:40:51.685', NULL),
('0d33d919-cf12-43e5-bd92-4fa6ad819dfe', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:13:02.127', NULL),
('0e569af3-5dda-47ea-9d2e-284c11609556', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:54:58.880', NULL),
('0e8de686-cfae-4170-b3ca-d1c0fc546ec6', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.18', '2026-09-01 09:03:06.491', NULL),
('0e945572-44c8-41a1-9216-9f47ae629160', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.24', '2026-10-30 10:32:24.941', NULL),
('0ff291c9-3efa-4330-8d76-3463c6f624c3', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-10-31 17:44:56.244', NULL),
('104fd94c-ae93-4374-a638-8e91d8d5fc69', '9a378bd7-ac0f-426a-8171-365f461625fc', 'UPDATE_USER', 'Updated user profile for newcandi@gmail.com', '100.64.0.5', '2026-09-18 05:22:38.572', NULL),
('10734feb-64ae-4e90-a122-b653146ae622', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 11:09:02.394', NULL),
('111da49d-8893-4f70-ba9c-01260840288e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.8', '2026-08-31 06:12:52.741', NULL),
('1186eef3-1e20-4207-b27f-79a41af257ea', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 11:40:25.257', NULL),
('12622133-0ad1-48c2-9674-8c79f59a0d9e', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.23', '2026-09-01 07:28:14.769', NULL),
('12999b82-42b5-4410-b1ca-f9af7d958887', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.4', '2026-08-31 06:40:15.861', NULL),
('12bb1eaa-0a8b-4ca9-91c8-be09f7f957eb', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-01 10:01:59.485', NULL),
('1440c333-22c0-4653-87fc-e9f8b1061047', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:08:31.109', NULL),
('14a4338e-aea8-4a46-9749-388ecef66788', '34192d9f-250d-449b-99a0-4fe5d86420c2', 'USER_LOGIN', 'User logged in successfully', '100.64.0.21', '2026-11-23 17:52:46.907', NULL),
('14de0c60-0d3e-4d7f-b135-e8c4f82f6b24', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:14:28.757', NULL),
('155ea400-be3b-4150-89a5-ab3886a7576d', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.8', '2026-09-01 11:41:13.346', NULL),
('1574207d-b5b2-4178-8f89-4dcefdce07bd', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-09-17 11:47:15.334', NULL),
('1592bfce-632f-45a3-bd7c-08636d598f82', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:41:17.638', NULL),
('15a2f7ea-af49-4fae-aeb2-560234adf0a9', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 08:41:34.641', NULL),
('15f44dcd-5564-4bfd-ac9b-9704b5f8eccc', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 10:04:43.900', NULL),
('16128f34-cabf-498d-a7b3-327b2a776284', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-09-18 05:11:07.114', NULL),
('16848fe4-2ec4-48b3-92f0-460ad05e4869', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.15', '2026-09-01 10:25:24.375', NULL),
('16c1054a-cac0-4244-9ce0-c56daabf2561', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 06:47:24.766', NULL),
('1727604c-5f3d-405e-a8f4-5f7df618955b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.21', '2026-09-01 08:51:31.960', NULL),
('172b0aea-9ed3-40a6-bb90-7e9fc5ad70ab', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:17:10.133', NULL),
('1751d8cd-9e65-4a0e-94ba-9b0638723c6e', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-09-01 08:48:32.835', NULL),
('175b6a92-d923-41b4-81d2-37ac06e6a6ba', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.3', '2026-09-01 09:07:35.660', NULL),
('17e70e05-3f19-4332-af1f-116f440b09b6', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:46:31.351', NULL),
('17fa3137-c0d3-48c9-9a66-c3b768ab68bf', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:25:54.105', NULL),
('18cd48a3-d51c-454c-a11d-a272669226ab', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_ORGANIZATION', 'Deleted organization \"wearit global  pvt .ltd\" and all associated users and records.', '100.64.0.8', '2026-09-18 06:38:47.495', NULL),
('1aca396c-9219-4e98-a3e3-fa9cec5d0b19', '9a378bd7-ac0f-426a-8171-365f461625fc', 'USER_LOGIN', 'User logged in successfully', '100.64.0.11', '2026-09-18 05:05:01.369', NULL),
('1b0757d6-45aa-4b19-96bd-190ac22b5a65', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'UPDATE_USER', 'Updated user profile for candidate@gmail.com', '100.64.0.15', '2026-09-17 09:19:19.120', NULL),
('1bb33e79-f1b5-419b-890b-7517a620c507', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.3', '2026-09-01 08:47:30.871', NULL),
('1c612186-5b22-4160-9efb-6c24be7aa210', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 10:39:26.899', NULL),
('1c8c1d72-8fe3-444b-a4f7-f5ac97ba680b', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'BACKUP_CREATED', 'Generated DATA_AND_DOCUMENTS backup \"HCM_Backup_globaltech_solutions_2026-09-01T10-51-29-303Z.zip\" (0.02 MB, 258 records)', NULL, '2026-09-01 10:51:29.437', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('1d133e82-502e-4ff0-a475-38059348224c', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_USER', 'Deleted user: employee@hcm.ai', '::ffff:100.64.0.18', '2026-08-19 06:57:36.762', NULL),
('1d87fb10-1e08-47cb-8ef5-20869da2fbbf', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.25', '2026-10-31 18:03:14.996', NULL),
('1d9381d2-8e37-4ddc-bb7b-be5ae9bf5b44', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.20', '2026-09-09 21:29:09.712', NULL),
('1daff8da-f04a-441d-8a8c-bb1fe797f07c', NULL, 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-11-19 05:35:34.989', NULL),
('1dc4f944-16fb-48d1-89c9-9856e380c944', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:57:56.873', NULL),
('1e168a7a-da70-4193-9314-faab13cc9ce1', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.7', '2026-09-10 09:40:27.163', NULL),
('1e79fa86-41aa-4bd4-84af-5da78e6ff104', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 10:01:55.343', NULL),
('1e844ab2-096b-49e7-9d9d-d22ee61ac307', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for indore it hub: Plan=Professional, Status=ACTIVE, SubStatus=ACTIVE', '100.64.0.13', '2026-09-17 11:36:25.816', NULL),
('1f4962a2-5c79-417a-99d1-56ed82291306', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 11:23:00.103', NULL),
('200e8940-66e3-4422-8d1d-424f872b8990', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.15', '2026-09-01 10:28:26.065', NULL),
('20270320-325c-4599-b485-40b58141f443', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.23', '2026-09-01 09:59:27.982', NULL),
('206575bb-ef1f-4b9a-a87d-d8f6e2a0c922', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-10-09 12:10:36.231', NULL),
('20c9e877-73b5-481b-9953-fcaa2a1e9bfc', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-09-10 10:44:03.313', NULL),
('2162afb2-d0da-471d-bcee-863f1a8ac9bf', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.17', '2026-09-01 07:47:52.343', NULL),
('2187ed32-4cba-471d-b997-a9e6358a0b6d', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.20', '2026-09-17 09:03:13.256', NULL),
('2222de4d-3ba7-4e99-8e2e-182084dc6988', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-09-28 13:45:52.696', NULL),
('22977a38-7458-4f9d-ba72-36e46611cf4c', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 10:56:38.598', NULL),
('23102f18-ec09-4d48-a649-8ecf3e627030', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'REORDER_PRICING_PLANS', 'Reordered pricing plans list', '::ffff:100.64.0.22', '2026-09-01 10:24:52.985', NULL),
('2363f1be-03a8-42c3-a9ed-396f439173bb', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.3', '2026-11-26 18:10:38.826', NULL),
('23a8f091-0ccd-4385-86d4-bda3ecb281fa', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-09-09 19:24:32.476', NULL),
('23f72965-6be6-4309-9087-c10521ba2629', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.7', '2026-10-30 10:19:09.384', NULL),
('2467560f-510c-435b-aec0-c5d9977bc2ee', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_USER', 'Updated user details for: joker@gmail.com', '::ffff:100.64.0.7', '2026-09-01 09:59:15.986', NULL),
('248fff5b-54d7-4662-9ac9-ddee64ef8f0b', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.9', '2026-11-06 08:21:46.359', NULL),
('2550baca-2c94-40dd-b647-edf61a1ec7b3', 'ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-09-18 05:27:14.150', NULL),
('2573c53d-de06-48c7-bdd8-c5d678f9983d', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.3', '2026-09-02 05:22:01.354', NULL),
('25748564-2ef7-4219-8999-45ca1e82ea54', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for wearit global  pvt .ltd: Plan=undefined, MaxEmployees=undefined', '::ffff:100.64.0.11', '2026-09-01 09:45:40.023', NULL),
('25cea703-f2d2-471f-8e96-7b050d22fa33', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 09:46:48.274', NULL),
('262cc27a-ed77-46cc-ad0c-951120ec0bd6', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.4', '2026-09-01 09:58:25.668', NULL),
('26f3c4ce-a448-4bcc-8659-b17f72c9594f', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.5', '2026-09-01 09:34:56.429', NULL),
('27ebd202-94e1-49c9-bb63-579094feff82', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.23', '2026-09-01 11:03:08.206', NULL),
('28924b53-96f1-434b-81b6-6baa5275546e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:57:42.896', NULL),
('2892f1f5-5f32-4e1c-8ee2-e79b2890c68f', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-10-31 18:03:31.105', NULL),
('2941d230-4e71-49fc-a469-e0da1f939291', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Starterrrrrrrr', '::ffff:100.64.0.9', '2026-09-01 09:52:22.230', NULL),
('29fa9b2d-768e-4969-8d28-acdf254a8536', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'DELETE_USER', 'Deleted user: demo@gmail.com (CANDIDATE)', '::ffff:100.64.0.18', '2026-09-01 10:04:25.328', NULL),
('2a91cebf-049e-4115-ab97-6e5251dbe597', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 08:01:12.421', NULL),
('2bb8cdc1-d99c-48b2-aa84-406c864ccaa0', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.9', '2026-09-01 07:41:02.340', NULL),
('2be0e9ac-e08f-409f-9833-5f2740eb093a', '9a378bd7-ac0f-426a-8171-365f461625fc', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-09-18 04:53:21.284', NULL),
('2befc454-eea1-4475-9ce3-1c6f66da3496', '34192d9f-250d-449b-99a0-4fe5d86420c2', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-11-24 20:48:50.332', NULL),
('2c0d8db0-776b-4691-a184-44b19646f54c', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:54:53.496', NULL),
('2c6f5049-8aad-45f3-9c30-4afc04840298', 'ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-09-18 06:27:07.158', NULL),
('2ca6578b-ac16-44c3-a412-14ee99ca712c', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-09-28 13:45:41.932', NULL),
('2d05c41f-6c5b-4755-ba1b-791ed03bba6f', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-09-28 13:41:09.452', NULL),
('2d73f7da-a2a4-421b-a60d-683a40dffbee', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.11', '2026-09-01 07:52:17.824', NULL),
('2d9a6115-0b63-4cd2-b7e9-4e5705826a9d', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 06:21:47.259', NULL),
('2d9e2130-b9a7-4a2f-b9b6-c99d3e8dc050', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:30:14.292', NULL),
('2e0db7d7-c5ac-445f-8a3e-d28352312abf', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.4', '2026-09-01 10:39:18.155', NULL),
('2e49c755-fd27-4e02-a0d5-a0f035f0c5c1', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.12', '2026-09-09 19:30:58.916', NULL),
('2e72d1d4-38e7-4d03-94b5-f49eb5469c5b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'TOGGLE_FEATURE_ENTITLEMENT', 'Enabled feature \'advanced_reports\' for plan \'Starterrrrrrrr\'', '::ffff:100.64.0.12', '2026-09-09 19:29:20.615', NULL),
('2fbce72e-77da-4ff6-933f-7729b099f96f', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for test: Plan=Professional, Status=ACTIVE, SubStatus=ACTIVE', '100.64.0.19', '2026-11-17 13:52:14.401', NULL),
('304e037f-6f6d-407c-96a2-d18a96235dae', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"Auto Test Tenant 1795067138486\" with admin \"harshjain04055+1795067138486@gmail.com\" on plan \"Trial\"', '100.64.0.7', '2026-11-19 05:45:38.899', NULL),
('30cb6dd4-7678-4dff-8cff-289fa7f24670', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.24', '2026-11-03 12:17:10.963', NULL),
('30ccecd0-6058-4055-ac33-0d75a44b426a', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 08:01:25.390', NULL),
('30e4d65b-b483-4b97-b0aa-e2bab5660dbc', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-11-27 07:35:53.759', NULL),
('30efc179-5720-4057-89bf-4e5cc795ba40', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:08:28.800', NULL),
('312ea0bd-e09e-4609-8155-5fe39e968ced', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-11-27 06:29:15.064', NULL),
('3174590c-3d66-4303-ad01-3e0ac8390bec', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.18', '2026-09-09 21:53:16.937', NULL),
('325321fa-6ec4-4e20-9bb9-8d8f09602c75', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"nexus\" with admin \"prernav250@gmail.com\" on plan \"Trial\"', '100.64.0.11', '2026-11-19 07:06:00.881', NULL),
('325d5b1c-ab7c-4907-bc2b-8a69782d8897', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.17', '2026-09-09 21:29:39.872', NULL),
('32811e6b-ae3c-4c46-82e1-658adf61388b', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.19', '2026-09-17 09:21:51.126', NULL),
('3325058e-73d0-4ab4-8b92-eeff588bd013', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'REORDER_PRICING_PLANS', 'Reordered pricing plans list', '::ffff:100.64.0.22', '2026-09-01 10:24:51.196', NULL),
('33664a87-3c2b-423b-b1c6-8da5c2d89b75', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'USER_LOGIN', 'User logged in successfully', '100.64.0.4', '2026-09-18 05:23:04.904', NULL),
('34373aea-3317-43ca-acbd-5201c4c5018e', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.10', '2026-09-01 10:52:01.976', NULL),
('345ad5da-64ad-4901-97db-5baaadd21c97', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:30:44.971', NULL),
('3551c9b7-3495-4a5c-8dd0-d01ecd302c29', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.9', '2026-09-09 21:32:09.427', NULL),
('35b6b853-e55a-4cdb-a600-ab072d035058', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.20', '2026-11-19 11:49:11.641', NULL),
('35c279bc-7a52-48e6-bc5a-d7ef35918cb3', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-09-17 09:19:38.621', NULL),
('35db1e4b-ffbc-4d16-989d-4ff7bb29bc55', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.19', '2026-09-28 13:46:00.300', NULL),
('363bed2d-4797-4920-accf-f33a594399ad', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 11:30:36.798', NULL),
('3796c80b-ba80-46e1-bbd2-af5f96a0dcd7', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.4', '2026-09-01 11:59:27.652', NULL),
('39113434-ad46-463e-aec7-e62ad645b9a0', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for wearit global  pvt .ltd: Plan=undefined, MaxEmployees=undefined', '::ffff:100.64.0.6', '2026-09-01 09:50:16.829', NULL),
('39273e46-ab74-4123-9db6-3c0e79492645', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.7', '2026-08-31 21:08:19.588', NULL),
('3a0086f8-9e15-4d21-bcc4-74d90ececa4b', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 06:39:53.961', NULL),
('3a85d0e0-b663-4d00-886f-47bc2ac58616', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.8', '2026-11-19 05:36:44.731', NULL),
('3ac48daf-89c3-4128-8454-3512c5fc1e22', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 05:58:31.764', NULL),
('3ac4bba6-5a12-453b-a48f-a07550d681ae', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:10:03.773', NULL),
('3b3e93f0-c333-4cf0-884d-27ba3f01c1ce', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-11-19 05:40:45.522', NULL),
('3b5a3be0-3ac8-425a-bdcb-1df64323e44e', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.13', '2026-09-01 11:51:13.510', NULL),
('3bc21f42-efb9-47df-a34c-92498598cf53', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.11', '2026-09-01 10:20:29.272', NULL),
('3c14568c-fea1-4f39-831a-0a696a5e4246', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.3', '2026-09-10 09:40:13.999', NULL),
('3c5024a0-bfdf-4a7f-8566-36d703b8edc9', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'OFFER_SENT', 'Job offer extended to candidate for application: 54b22c73-4071-467d-b95b-d4ec617cfb85', 'System Workflow', '2026-09-17 09:16:45.248', NULL),
('3d3c9218-61a5-4d8c-84e0-3ad913060bc4', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'CREATE_USER', 'Created user Devi@gmail.com with role HR', '::ffff:100.64.0.7', '2026-08-19 06:51:07.883', NULL),
('3d52a7fc-dfd3-4912-a400-8cea728e126a', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"asdsdgf\" with admin \"harshjain04055@gmail.com\" on plan \"Trial\"', '100.64.0.13', '2026-11-19 06:07:00.019', NULL),
('3de99859-7326-4342-82fd-b195cc8d8e08', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'UPDATE_USER', 'Updated user profile for chai@gmail.com', '::ffff:100.64.0.10', '2026-09-01 10:02:35.819', NULL),
('3decf878-8e0b-4428-a43e-3d41ab436a48', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-11-19 06:46:48.873', NULL),
('3e68b49e-ebd1-4c79-9382-0226ae22b33f', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 08:32:57.362', NULL),
('3e7295af-5374-4a8f-9802-2163c7e21610', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:08:26.255', NULL),
('3eb56d95-df0d-45b1-9b1e-013c293ccf01', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-09-02 05:06:09.694', NULL),
('3f12c542-24dd-4166-8ec6-0cad457dc1a5', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:08:17.351', NULL),
('3f20e0c7-647d-4db7-9f1e-ef8450db5acb', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.19', '2026-09-01 07:21:45.826', NULL),
('3fbf4774-475b-4dd5-8fa6-ff9dd484b44f', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.5', '2026-08-13 09:13:14.445', NULL),
('40103c40-e161-4d3b-a23d-46ceea427d96', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:34:57.090', NULL),
('407af66d-912c-4886-afa9-44b8df7db93d', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:26:04.479', NULL),
('414f21fb-c6e7-4312-a351-3c7a7a8bd47e', 'ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'USER_LOGIN', 'User logged in successfully', '100.64.0.7', '2026-09-18 05:12:54.290', NULL),
('41e845eb-6c8d-4a61-a4df-57e9b301bcdf', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:39:05.498', NULL),
('43227d12-2bae-4d0a-8b4f-0bf91699cb33', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.7', '2026-09-01 07:54:10.774', NULL),
('436cfe42-9319-4571-8830-7839428477ad', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.21', '2026-09-01 11:17:30.893', NULL),
('43f3d236-7bc1-445e-8629-50394bdfe08f', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.19', '2026-11-26 19:09:02.256', NULL),
('44ada2b8-1d8a-46d9-b5bd-fb2e403a1ff9', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'OFFER_ACCEPTED', 'Candidate accepted offer for application: 00ab4749-8ab9-47d3-af08-e1ce801a4d9c', 'System Workflow', '2026-09-18 05:13:16.026', NULL),
('44c83706-3dfb-4f64-b1c0-e0dc7e13d491', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.11', '2026-09-01 10:39:40.196', NULL),
('4509d96d-608c-49ae-b3c7-54c07f2bc6c5', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_USER', 'Updated user details for: joker@gmail.com', '::ffff:100.64.0.12', '2026-09-01 10:12:52.749', NULL),
('452648ab-0639-4740-a123-2804c3b1fc10', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-09-10 09:38:22.513', NULL),
('455f46b7-396b-47f6-a973-aa77177e2dfd', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 06:31:29.082', NULL),
('466bf7b3-f1a0-4b07-9319-8059acc12c73', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-09-18 05:53:23.646', NULL),
('47978d01-fc2f-4307-a8d8-271f6e5bae83', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:13:09.269', NULL),
('47b4cb01-1605-4abc-9a16-dbdac08f4c45', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-09-01 08:57:04.667', NULL),
('48d79463-781b-4db6-8af7-b2a232bafbdd', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '127.0.0.1', '2026-09-10 10:48:20.059', NULL),
('491e72ce-12c7-47bc-880d-d113edc6dcf0', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.19', '2026-09-01 11:45:19.813', NULL),
('491eca0d-6040-4c1b-a646-947a292b4170', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 10:05:41.787', NULL),
('49e3fa55-fddb-4fea-abee-8540ee01d95e', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.20', '2026-08-14 13:25:31.588', NULL),
('49e9c681-4916-4900-a806-45feabfbc662', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 09:48:31.819', NULL),
('4aab3cb2-ffcf-44ee-acd7-2bf351d09c08', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 08:59:46.448', NULL),
('4aab4786-5573-43f9-bcda-887ca9f4e6b0', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-10-09 12:10:25.065', NULL),
('4ab6f102-0b66-42bf-8a3c-2e97f9a818b5', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:48:52.861', NULL),
('4b686aba-8bf3-4125-b606-59c7a6b2dc64', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.2', '2026-11-25 19:40:32.527', NULL),
('4b7f8e9e-7258-4a55-961f-44d170a57695', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.20', '2026-11-03 12:19:52.956', NULL),
('4c6a6ea5-85ac-4ce0-8ef1-eaf9be1d00b1', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-10-30 12:54:18.801', NULL),
('4c78924c-abd9-4c9e-8675-9ec481cb1145', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 08:00:27.762', NULL),
('4cf4e605-3912-46a5-b827-708e7155d1d0', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.10', '2026-09-09 21:57:51.316', NULL),
('4d74aa71-d3bd-4f60-90aa-90a1dca1db38', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'UPDATE_ROLE', 'Updated custom role: Candidate', '::ffff:100.64.0.10', '2026-09-01 10:05:19.263', NULL),
('4daf2ad7-0bdd-4338-afd6-bf84eb2a1863', '9a378bd7-ac0f-426a-8171-365f461625fc', 'USER_LOGIN', 'User logged in successfully', '100.64.0.23', '2026-09-18 05:02:15.281', NULL),
('4dba9ca9-2130-4042-9f48-8d778fd89a00', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.7', '2026-09-10 14:39:42.587', NULL),
('4df1ffbd-5639-4395-9196-25b3ce3424ed', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 06:15:02.852', NULL),
('4df30f5a-0642-4de1-b671-81bb4795a9b7', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-08-05 12:04:25.846', NULL),
('4df66afc-8d90-4a35-a64e-8f13ed440bbb', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.6', '2026-11-06 08:10:05.525', NULL),
('4e21a489-c363-4995-87b9-e9fa9da873e6', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 05:58:20.702', NULL),
('4e5fa337-dfcb-4a39-a192-932346bfe2df', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.13', '2026-09-01 10:05:27.363', NULL),
('4fd57a89-c425-446e-b5b9-c642cc519c4f', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '100.64.0.8', '2026-09-10 09:56:57.175', NULL),
('4fd7e467-6dbb-4612-9fc3-a05810e73990', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_SYSTEM_SETTINGS', 'Updated platform global settings', '::ffff:100.64.0.22', '2026-09-01 10:20:16.353', NULL),
('4fffb7a7-2ebe-41c2-9be3-040ef8afc2ae', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.2', '2026-09-10 10:37:08.285', NULL),
('501629dd-310e-4ae2-82c8-6a2c442737bf', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.8', '2026-08-18 10:47:12.334', NULL),
('507dc132-d35b-4c23-b696-7ccee4f362d4', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-11-19 05:41:36.464', NULL),
('5088eaea-07b0-4389-aabb-412058d6b859', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:49:10.570', NULL),
('517c63d8-6e6d-4a42-a136-7771216f9e60', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.16', '2026-08-14 13:24:49.879', NULL),
('523b9b64-f791-48dc-a7a9-f6af434e5c85', '9235a26d-cd0e-4e54-8fc5-a9ea27068aa6', 'USER_LOGIN', 'User logged in successfully', '100.64.0.22', '2026-09-18 05:04:24.886', NULL),
('5269b5bd-6b14-4b38-bfba-fcf8b16d4f54', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORGANIZATION', 'Updated metadata for organization \"Carman Solutions Group inc\" (e0741b3e-9129-4013-ad2c-e65167e3aba0)', '100.64.0.22', '2026-11-02 17:24:08.026', NULL),
('52762ccb-6802-4cc2-9a31-290517bcd544', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.2', '2026-09-09 21:32:18.817', NULL),
('52a5e5a2-9d83-4895-ad7e-cb0e7b355036', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DEACTIVATE_PRICING_PLAN', 'Deactivated pricing plan: Starter', '::ffff:100.64.0.8', '2026-09-01 09:50:28.337', NULL),
('54120761-3b25-4a24-b7ec-ad400c3bd219', '9235a26d-cd0e-4e54-8fc5-a9ea27068aa6', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-09-18 05:00:47.214', NULL),
('54408b1a-ae24-4f24-b6dd-2e075e824319', NULL, 'ORG_SETUP_COMPLETE', 'Organization setup completed.', '::1', '2026-08-04 12:44:54.064', NULL),
('5519e5e4-2870-4271-a634-f867b23beaf9', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for wearit global  pvt .ltd: Plan=undefined, MaxEmployees=undefined', '::ffff:100.64.0.9', '2026-09-01 09:48:52.182', NULL),
('5523e2c2-1f54-4735-ba59-159c0ace6567', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.17', '2026-09-09 21:34:59.400', NULL),
('55493721-27c5-4cb9-bba4-3394cdf24d89', '9a378bd7-ac0f-426a-8171-365f461625fc', 'USER_LOGIN', 'User logged in successfully', '100.64.0.4', '2026-09-18 05:22:01.333', NULL),
('55afc2e9-cbbe-4b0b-9d2c-3799bc1fd6bc', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 08:01:20.438', NULL),
('564935e5-c44e-42c0-a24c-5ea60b3f8c6a', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:57:11.543', NULL),
('571ebdd2-add8-4bc3-8a4d-9878d9f1d2d2', '3a3fea8d-dc61-4cb8-be2b-b2eac76bb136', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-09-18 04:54:51.087', NULL),
('576d421d-16c3-41f0-a206-62cf843b64e9', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 06:14:42.270', NULL),
('57c4bb72-c569-4f9f-8736-1186bee057c0', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:25:57.301', NULL),
('5822f17f-c15b-4922-ae72-22a37bec8fd7', 'ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'USER_LOGIN', 'User logged in successfully', '100.64.0.20', '2026-09-18 05:24:52.942', NULL),
('5832f626-2f8d-453b-ac69-859e01614b52', '33e794a3-9104-4f1c-9eaa-d1b07704f401', 'USER_LOGIN', 'User logged in successfully', '100.64.0.19', '2026-09-18 05:45:57.012', NULL),
('5872eef2-9197-4152-aeb3-1fec5e937989', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.19', '2026-09-01 10:42:08.601', NULL),
('58e1155f-fcaa-4a0f-ae69-bc7ec7058c81', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.20', '2026-11-23 17:08:19.779', NULL),
('5961e297-b979-4321-8f05-62eef133af60', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.4', '2026-09-01 11:07:10.386', NULL),
('59f18b7a-060d-4e1e-b839-4e99af5f29a3', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:55:01.913', NULL),
('5a4912cb-871b-40ee-9b0d-8bba0cbb568b', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.9', '2026-09-01 10:48:38.150', NULL),
('5b78ecfa-6aab-482c-a619-d37aef22014c', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-09-28 13:46:09.028', NULL),
('5c764403-2bf8-4988-8428-9b021165914e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Starterrrrrrrr', '::ffff:100.64.0.23', '2026-09-01 09:55:07.594', NULL),
('5d8095bf-fc75-46f4-bfeb-bc2452f56412', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-09-28 11:00:58.056', NULL),
('5d81a99a-fce0-4a20-9db9-f1b6b409c007', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_USER', 'Deleted user: Devi@gmail.com', '::ffff:100.64.0.9', '2026-08-19 06:57:11.859', NULL),
('5daf190b-542f-4dde-8fbe-5eb3d3fbbfde', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:30:40.148', NULL),
('5dd0b8ff-0ec5-4b60-97e3-3f4df4555a34', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-11-10 18:37:54.305', NULL),
('5e19c650-9f4b-42ed-96a8-2e1db90f0c37', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.19', '2026-09-01 10:25:56.453', NULL),
('5f233447-f703-4519-b3a6-4902b7f7cda2', 'ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'USER_LOGIN', 'User logged in successfully', '100.64.0.20', '2026-09-18 05:09:23.514', NULL),
('5f24c893-d6a2-4ade-8893-32d3c644a2cd', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'TOGGLE_FEATURE_ENTITLEMENT', 'Enabled feature \'advanced_reports\' for plan \'Professional\'', '::ffff:100.64.0.10', '2026-09-09 19:29:19.305', NULL),
('5f63b9db-1d57-4d9e-8c6c-fc02b335c889', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.6', '2026-09-10 10:45:09.939', NULL),
('5f73af32-23e8-44a0-8ffd-7f8d17c94b1b', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.23', '2026-10-30 12:47:50.262', NULL),
('5f7d7a23-8f94-4849-a835-ec85d4f3580d', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.17', '2026-09-09 21:29:29.891', NULL),
('61cd86a5-23d5-47de-8376-18279d753370', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.2', '2026-11-23 17:28:37.886', NULL),
('62d04f61-4d44-4203-b82b-8fe473a22e76', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.21', '2026-09-01 12:07:39.824', NULL),
('62f5186d-bfa9-401c-9dce-0866c95c38cf', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-11-24 16:04:12.930', NULL),
('636a98ab-8e7f-4081-9657-f9c9c5f3761a', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:33:18.143', NULL),
('63b7fe02-8ec0-4119-9d20-d1546731e6ca', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:30:37.675', NULL),
('64d06ace-2eae-4ef0-a9c0-84a4a35968e5', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.22', '2026-09-17 07:55:29.276', NULL),
('6571d154-7913-4e86-aeed-c54512f7d34e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.3', '2026-08-10 09:19:45.563', NULL),
('65813c0c-e942-4e57-b78e-27556e2f4c12', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 13:35:34.325', NULL),
('65a2ccd2-56fc-498c-a9ea-3acc22665a4e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 08:53:13.191', NULL),
('65de6212-684f-4ad5-a0a5-21c0e6aa3c19', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.17', '2026-08-20 14:43:43.470', NULL),
('667ad2b1-b579-400a-b36d-5e08556060f3', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-10-31 17:39:37.286', NULL),
('66cadba4-51bd-473f-88f7-22c5f8b6a4ff', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.7', '2026-10-30 12:51:30.934', NULL),
('66e3cde1-d923-47a5-ba3c-5b24d0be3092', 'b6327d4c-72c6-4894-bc01-b93d81d49e8e', 'USER_LOGIN', 'User logged in successfully', '100.64.0.8', '2026-11-19 06:12:28.379', NULL),
('696f20ec-e952-4360-acc4-67cf238ec8ab', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 14:01:15.188', NULL),
('6a87133c-3327-4ed9-9e80-45f3b494a1e1', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 06:30:26.214', NULL),
('6ad1e520-cbe7-4075-b1ca-64129f6921d7', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.14', '2026-09-28 13:41:23.832', NULL),
('6b0d33e5-c96e-40d7-a17f-0e4a4ba03d06', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Starterrrrrrrr', '::ffff:100.64.0.6', '2026-09-01 09:51:40.879', NULL),
('6b9f2985-f7dd-41d3-9cfe-eec96cd8a871', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'WORKFLOW_CREATED', 'Created workflow \"test comp change\" (v1) for module \"SalaryIncrementRequest\" with 1 steps.', 'Approval Workflow', '2026-11-03 13:12:36.855', NULL),
('6b9f7eee-cf9c-49c2-89aa-0f416583c2bf', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-09-01 11:45:27.878', NULL),
('6bb72719-8fe8-46b1-a2ef-825da98cc211', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.19', '2026-09-01 07:31:43.514', NULL),
('6c16c1b1-0b77-4be6-b536-cda3d0116d17', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.20', '2026-08-14 13:26:07.448', NULL),
('6c3d073f-fbf9-45d1-b06a-84f1b5edd113', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.2', '2026-09-17 09:33:48.404', NULL),
('6c5072ec-a4a5-454d-94d9-136cf9b237b5', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.22', '2026-08-19 06:47:39.767', NULL),
('6c891e49-cd43-4c56-b552-cf12cc873f1f', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:30:20.305', NULL),
('6dbf8095-deb7-4366-bde4-f6b2979cfb2c', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.15', '2026-09-01 10:12:47.618', NULL),
('6dc8d9af-d3c2-4d6b-8490-d123f79b4c58', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:30:42.635', NULL),
('6df5ac7d-abbc-4fb7-8217-ae9f8fe65914', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-01 09:49:07.346', NULL),
('6ec4f4d5-9fc9-4639-8bc4-e02e1f1021df', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.3', '2026-08-10 15:11:48.054', NULL),
('6ec73904-6a1b-4733-8043-6e9751659133', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-09-01 08:56:33.648', NULL),
('6eed812d-0581-4bfd-a9ac-657f35217415', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DEACTIVATE_PRICING_PLAN', 'Deactivated pricing plan: Enterprise', '::ffff:100.64.0.22', '2026-09-01 09:50:34.440', NULL),
('6f0d60ea-f158-48ff-8f87-1ee6df241479', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 14:06:00.286', NULL),
('6f6a876e-4e61-4ed2-9224-5a047b3db4b7', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-09-17 09:17:21.649', NULL),
('6faac608-be21-4613-a138-f15864cc6728', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.9', '2026-09-17 08:43:52.925', NULL),
('701c9409-17cf-4eff-b526-e576cd75faab', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.5', '2026-09-02 04:56:46.190', NULL),
('705332b5-8e9a-40e5-9a69-c4d25b607e6c', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.15', '2026-09-01 07:20:29.707', NULL),
('7089ac0b-9fea-403a-92fe-8c368332c9b7', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_USER', 'Updated user details for: joker@gmail.com', '::ffff:100.64.0.7', '2026-09-01 09:57:36.366', NULL),
('709248a8-b3c5-40a6-8603-b28b7fcb6c52', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:34:17.419', NULL),
('7126a72b-fe89-4a40-9c61-87c2c2d5e6df', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-09-18 05:00:24.613', NULL),
('71397d15-e1b2-4409-a8e2-6c01cbdebec8', '9a378bd7-ac0f-426a-8171-365f461625fc', 'USER_LOGIN', 'User logged in successfully', '100.64.0.11', '2026-09-18 05:31:50.401', NULL),
('71e75d93-7756-452a-99d2-54c4456f8dc8', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.11', '2026-09-28 13:41:18.033', NULL),
('72c54304-8dd8-4272-b34a-07b2150d4ce3', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.22', '2026-11-02 14:25:49.360', NULL),
('730b05a7-e73c-4faa-aaee-d68795bec977', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 10:54:04.956', NULL),
('7322abbd-63d1-4570-8cdb-96bbb09ea72e', 'ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-09-18 06:02:24.486', NULL),
('73585d0a-b9c6-414a-b241-f0196499f50d', NULL, 'USER_REGISTER', 'User registered successfully with role: CANDIDATE', '100.64.0.2', '2026-11-14 10:11:47.685', NULL),
('73750f15-003e-47a2-9534-63799a3af6ac', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:41:59.922', NULL),
('73802a3f-84e7-4169-baf3-fdffd53fed93', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.10', '2026-08-31 14:55:18.367', NULL),
('738acb88-5b3e-4b99-a029-bd23f996ca81', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 13:27:11.552', NULL),
('73aa4df9-132c-402e-a28c-49e5887c9591', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'UPDATE_ROLE', 'Updated custom role: Candidate', '::ffff:100.64.0.2', '2026-09-01 10:05:36.095', NULL),
('74b728f9-63ed-4d4d-9c32-5c1014ff29e1', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_USER', 'Deleted user: manager@hcm.ai', '::ffff:100.64.0.19', '2026-08-19 06:58:52.757', NULL),
('74db5825-956a-42cf-87c9-b3e2911f88bc', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-08-20 16:24:53.468', NULL),
('75973a8c-c0a4-4136-9c03-315c771b6fe8', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.18', '2026-08-31 06:23:59.222', NULL);
INSERT INTO `auditlog` (`id`, `userId`, `action`, `details`, `ipAddress`, `createdAt`, `organizationId`) VALUES
('75b9a14d-4c09-40c7-9849-35e1169db581', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.11', '2026-11-26 17:31:06.985', NULL),
('769120e2-9871-4136-98cf-c3bdb40ea136', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.13', '2026-08-20 14:43:20.884', NULL),
('778fe343-11a0-4434-beff-01fee191b593', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 08:34:31.997', NULL),
('77c65cae-4d1d-455a-b536-8f7f4882d7c2', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.3', '2026-09-01 09:08:36.652', NULL),
('780342eb-4d8c-41bf-954d-d7a45c9b45df', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORGANIZATION', 'Updated metadata for organization \"test registration\" (224c03ba-74be-41ff-ab5e-9c41c0defe14)', '100.64.0.5', '2026-11-23 17:29:46.205', NULL),
('7808efff-fe68-4462-b874-d0a8d5c2d0bd', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"information tech\" with admin \"ritikgawde9@gmail.com\" on plan \"Professional\"', '100.64.0.12', '2026-09-17 11:49:13.175', NULL),
('782c2468-631a-4901-956b-c37dd33ef752', '33e794a3-9104-4f1c-9eaa-d1b07704f401', 'USER_LOGIN', 'User logged in successfully', '100.64.0.20', '2026-09-18 05:33:06.535', NULL),
('789977b8-359e-4a10-ae1f-d9dc65a29eb2', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"Carman Solutions\" with admin \"kukatip@gmail.com\" on plan \"Trial\"', '100.64.0.24', '2026-11-02 17:26:19.840', NULL),
('78eefeb6-9005-42d9-af77-296cacf35bcb', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.18', '2026-09-09 21:31:54.954', NULL),
('7947faee-44e2-4cc9-b49e-cae390597e77', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.20', '2026-09-01 08:49:48.343', NULL),
('7a1b8c0b-876f-4179-974f-af29a8bfc1fa', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.9', '2026-09-10 09:38:47.632', NULL),
('7b965fe9-e1d1-450b-9ef4-1688aa004903', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.19', '2026-08-18 10:54:29.658', NULL),
('7bf3f664-94c8-415e-aad7-4e2da08e3f87', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 09:03:08.201', NULL),
('7c16de54-054a-45e4-9191-ddea3faba14e', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:57:49.721', NULL),
('7c49c585-2220-4752-889f-5a16935573c8', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORGANIZATION', 'Updated metadata for organization \"Carman Solutions Group inc\" (e0741b3e-9129-4013-ad2c-e65167e3aba0)', '100.64.0.10', '2026-11-02 17:24:42.535', NULL),
('7c5900d0-e0c4-47dd-84d1-cf693598af6f', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.23', '2026-08-20 16:25:11.274', NULL),
('7c7974c0-e2ce-4624-92d9-47bb5720d4a5', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-11-03 12:24:40.324', NULL),
('7d27d0e1-abd3-4b8f-823d-8fa56e9153e1', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '100.64.0.3', '2026-09-10 09:40:50.093', NULL),
('7d4a354e-5d45-4009-a997-e1a54667a9e1', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 09:53:55.758', NULL),
('7d836dd9-4629-45c2-8efa-0728654937c0', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 10:57:33.744', NULL),
('7ee84cf4-7223-4983-b97b-1c50e7303b46', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.21', '2026-09-01 10:44:04.671', NULL),
('7f038d02-bc33-49b8-becc-938d9f9d974e', '9a378bd7-ac0f-426a-8171-365f461625fc', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-09-18 05:26:07.126', NULL),
('7f729a2d-6d74-41c0-8117-564bee7aff6e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for wearit global  pvt .ltd: Plan=undefined, MaxEmployees=undefined', '::ffff:100.64.0.15', '2026-09-01 09:48:47.186', NULL),
('7f8f1d42-597f-48f9-93a9-0cd73e07bd97', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-09-01 12:45:19.332', NULL),
('7fbb0871-7a44-450d-8937-2241808a8eb1', '34192d9f-250d-449b-99a0-4fe5d86420c2', 'USER_LOGIN', 'User logged in successfully', '100.64.0.6', '2026-11-24 19:11:32.868', NULL),
('7fd7fbb9-e3fa-4c0a-b5a8-03c540b51790', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.19', '2026-09-01 11:43:39.458', NULL),
('80247de7-9825-4135-9752-7958f07b1057', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.20', '2026-09-01 07:18:39.229', NULL),
('80323125-6569-4b3b-81fe-45bb4314d50f', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-01 10:05:05.256', NULL),
('8091eae3-83ef-4144-8414-7cea84d35870', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.13', '2026-08-19 06:43:19.425', NULL),
('81213c45-21b8-4b67-a7b9-df52a96b01bc', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:25:49.519', NULL),
('815bad0d-650e-40cd-8a36-8915cb58f341', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.3', '2026-11-27 06:27:13.447', NULL),
('815c4664-5f6d-42c3-a2d0-07c3cb703169', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'CREATE_USER', 'Created user chai@gmail.com with role EMPLOYEE', '::ffff:100.64.0.22', '2026-08-19 06:59:58.282', NULL),
('817883f4-e8ec-4e8d-89f5-bb935d47864b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_USER', 'Updated user details for: joker@gmail.com', '::ffff:100.64.0.23', '2026-09-01 10:13:18.817', NULL),
('81a65b98-15b7-4c36-9708-7848052423f3', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.22', '2026-09-17 11:16:03.672', NULL),
('820aaade-e8e4-4328-a8dc-103ae60fa756', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.9', '2026-08-18 10:42:28.783', NULL),
('825a7c0f-f283-4333-bda6-64933ef36203', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 05:55:25.431', NULL),
('82bfe597-3181-4de7-a634-aab44735d003', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:48:45.254', NULL),
('82ceb023-0fdc-499f-8668-784681469801', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.9', '2026-09-01 11:42:18.488', NULL),
('83336311-c6f4-4c03-b922-02c71fbcfd19', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.5', '2026-09-09 19:29:02.776', NULL),
('83756a5c-fa6e-4e63-b470-bdb1122ec865', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.13', '2026-09-09 19:28:32.859', NULL),
('84566aae-9e36-4e44-8259-5f5334246b7a', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.18', '2026-09-01 09:02:18.884', NULL),
('8656e7ea-ee17-4e57-97d7-798669110140', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 09:31:21.826', NULL),
('865c8f68-c710-4eae-a3a2-ae41cf4ec59b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 09:00:30.583', NULL),
('89362c49-31d7-4593-bb5b-aaea7e4f3e90', '9235a26d-cd0e-4e54-8fc5-a9ea27068aa6', 'USER_LOGIN', 'User logged in successfully', '100.64.0.23', '2026-09-18 04:56:44.083', NULL),
('897335fc-5c8e-4eaa-81ba-c2097ed24d80', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"EvgaHCM-UAT\" with admin \"malini@evgahcm.com\" on plan \"Enterprise\"', '100.64.0.16', '2026-11-23 17:51:37.612', NULL),
('899eb4e3-8579-4808-96fb-6b70b488d9be', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-09-10 10:33:05.960', NULL),
('89c76eb7-3123-4afc-bcb1-eaf174bd3145', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-01 09:59:10.378', NULL),
('8abc8a05-bca2-4ab4-ad02-ab3da018d124', '34192d9f-250d-449b-99a0-4fe5d86420c2', 'USER_LOGIN', 'User logged in successfully', '100.64.0.7', '2026-11-24 16:23:43.678', NULL),
('8b3a7169-f326-4ce7-b967-ee9b4c768103', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.3', '2026-11-25 19:39:57.053', NULL),
('8bd54a2e-90e5-446f-92b9-d9b5d67552ba', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.25', '2026-10-30 10:33:01.889', NULL),
('8c4c760a-198c-4a2c-a717-413df8975645', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:34:29.621', NULL),
('8ca0d120-25d1-4feb-a0f3-0dc78f9c9f37', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:37:30.137', NULL),
('8d569357-a29a-4ff0-91f9-e9b2af516f01', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'ACTIVATE_PRICING_PLAN', 'Activated pricing plan: Starter', '::ffff:100.64.0.14', '2026-09-01 09:51:05.311', NULL),
('8d70c5b2-e00e-4b2b-91db-76452f234bb4', '33e794a3-9104-4f1c-9eaa-d1b07704f401', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-09-18 05:55:32.476', NULL),
('8dafbd3f-fac1-4bd2-9d68-a851fc8a977b', '919bf799-7654-424d-b92e-dd29c33f83a4', 'RESIGNATION_SUBMITTED', 'Employee initiated resignation. LWD: 2026-09-30', 'System Workflow', '2026-09-01 11:52:41.435', NULL),
('8e481f68-0355-43fe-827b-1c5944e88bee', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_USER', 'Deleted user: harshjain04055@gmail.com (ADMIN)', '100.64.0.12', '2026-11-19 05:59:45.102', NULL),
('8e50e0ba-2857-4a94-b195-69348a021ad2', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.6', '2026-09-17 09:10:52.111', NULL),
('8e7db216-be1f-4847-a9e1-baeaa9b1141f', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 10:01:49.769', NULL),
('8ea6ba32-1e04-471a-ba49-03765d1f94e0', NULL, 'UPDATE_ROLE', 'Updated custom role: Admin', '::ffff:100.64.0.16', '2026-08-19 06:48:24.838', NULL),
('8f52b9db-e696-48d7-acdc-8008d1fa2635', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.11', '2026-11-06 08:26:25.593', NULL),
('8f98b56d-b848-40ad-ba11-058ae3ac7653', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:34:24.219', NULL),
('906bf5bd-6c9d-47c5-a6da-4963c3e8f872', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-10-31 17:32:24.029', NULL),
('91dea001-4fb2-46ee-b93d-8d9d2cc1509a', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-09-17 09:40:09.731', NULL),
('91eb0f14-7e14-4c9f-b61f-840c94c53267', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.3', '2026-09-10 09:39:50.879', NULL),
('921d8432-60c3-4235-93ac-5e8a0c7d7403', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.16', '2026-08-19 06:49:23.416', NULL),
('92ee29ef-c89e-4524-a9d4-b0e73d6a6ee4', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_ORGANIZATION', 'Deleted organization \"Carman Solutions Group inc\" and all associated users and records.', '100.64.0.25', '2026-11-02 17:25:03.763', NULL),
('936194f3-be36-402b-862c-4426ad825b1c', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.17', '2026-08-20 14:43:00.540', NULL),
('943cc227-6f47-4baa-a381-e29764a06d31', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-01 09:42:00.345', NULL),
('94bd846a-f574-4129-93d4-55e924719b7a', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 14:02:01.804', NULL),
('958a4d5f-6df2-439e-b4af-babcf78beb89', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 09:58:18.326', NULL),
('95b9a8f5-9dc9-4067-b916-ec881321928e', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 14:02:31.502', NULL),
('9615d519-f3c6-44be-8c9f-0e6441f9d2eb', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:33:47.412', NULL),
('963c10d5-d357-4911-af0f-9d1cc834df88', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Starter', '::ffff:100.64.0.23', '2026-09-01 09:35:52.877', NULL),
('96f13c33-d78b-408c-90b7-89702182c42c', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 14:00:57.615', NULL),
('978ff510-9aae-4bff-8c2d-28674bfdcd27', NULL, 'DEPARTMENT_CREATED', 'Created department: data seience', '::1', '2026-08-04 11:26:52.647', NULL),
('97e391e4-0b6d-4b4c-9245-811e56448d41', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 10:01:43.711', NULL),
('97e9d654-04d0-4283-8f47-660720469d80', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.3', '2026-09-01 09:58:51.621', NULL),
('984bd1cb-5652-4495-a8f2-2831039dff5c', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.22', '2026-10-30 12:53:30.499', NULL),
('98cae87e-0b4d-4cfa-851b-e5911319fca4', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 14:20:58.128', NULL),
('991de0a7-902b-4e6f-ad10-bf7a5df2d0c6', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.13', '2026-09-09 19:30:42.084', NULL),
('9a35059b-9913-4c62-857b-7c116a211af4', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for wearit global  pvt .ltd: Plan=undefined, MaxEmployees=undefined', '::ffff:100.64.0.8', '2026-09-01 09:48:37.303', NULL),
('9a69d68d-7bda-4af2-bc0d-8f25c1874c41', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 16:19:05.421', NULL),
('9ad63f6b-524a-40d0-8cd0-8a88b97c707e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_ORGANIZATION', 'Deleted organization \"indore it hub\" and all associated users and records.', '100.64.0.7', '2026-09-17 11:48:36.719', NULL),
('9b15c21b-19c8-4f20-aa6f-f8eb2dbb92cf', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-10-30 10:10:56.570', NULL),
('9b1a01df-2a6b-4165-8c1f-3a92def4ea6a', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.22', '2026-09-17 11:34:37.393', NULL),
('9b1f6d6f-4ac7-4881-ad61-0037750129a3', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.8', '2026-09-01 11:53:32.578', NULL),
('9c1a757a-12e7-4c9f-affd-d68072849cb4', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.4', '2026-11-19 11:56:22.960', NULL),
('9c764788-73a5-41ce-888b-70e333698f8b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 09:12:56.008', NULL),
('9caa672e-9142-43de-96aa-1411578cba7c', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'ACTIVATE_PRICING_PLAN', 'Activated pricing plan: Professional', '::ffff:100.64.0.8', '2026-09-01 09:51:30.612', NULL),
('9cb04220-9b2a-4c47-af2a-6fbc1c738b64', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.20', '2026-09-28 11:01:06.141', NULL),
('9ddf5d01-6f9c-44b5-a689-b2a76c339807', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.12', '2026-09-09 21:28:15.601', NULL),
('9dea7410-0762-47d0-b6f6-040c194641ac', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'USER_LOGIN', 'User logged in successfully', '100.64.0.22', '2026-09-18 05:08:22.243', NULL),
('9e06c0ce-bf3a-48cc-a7e8-4742085bc4c0', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.7', '2026-09-09 21:30:01.658', NULL),
('9e0837d8-d851-48c6-a87f-c7dd13ff8d2f', '3a3fea8d-dc61-4cb8-be2b-b2eac76bb136', 'USER_LOGIN', 'User logged in successfully', '100.64.0.19', '2026-09-18 05:26:32.065', NULL),
('9e88e875-b484-4eef-b8c2-89868181623f', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.7', '2026-09-01 11:54:44.827', NULL),
('9e910ada-b9a2-4bb1-83be-a404d99a0042', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-11-14 09:50:37.431', NULL),
('9eb50a42-8a74-4ba9-96cb-6a819f7a4421', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-10-30 10:15:24.785', NULL),
('9f08f7a7-32df-4659-ab6c-f3b8eac3bc3e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_USER', 'Updated user details for: joker@gmail.com', '::ffff:100.64.0.20', '2026-09-01 09:59:57.082', NULL),
('9f1b444f-e8d4-414d-a83d-e2e58b803679', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:26:00.353', NULL),
('a0eea097-760a-4feb-a13b-4f1f7da94ce2', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.15', '2026-09-01 11:23:34.671', NULL),
('a0f5d23e-ec6d-443f-81ef-c68d27f6d0e0', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 08:48:42.024', NULL),
('a108f41d-13e1-46ff-9941-ca2b70c7314d', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.7', '2026-09-17 11:48:18.281', NULL),
('a116c23b-bbd6-4d48-aee4-6334d29b5de0', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.2', '2026-08-19 06:44:47.151', NULL),
('a1333f7f-ef6c-429e-bc40-8d90cb09b41a', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DEACTIVATE_PRICING_PLAN', 'Deactivated pricing plan: Professional', '::ffff:100.64.0.6', '2026-09-01 09:50:32.445', NULL),
('a288c838-e250-494a-890a-10c7fb0e5500', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:33:59.231', NULL),
('a3a62e08-bdc7-441b-85d2-8ce1e3403b46', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.4', '2026-08-31 06:40:27.602', NULL),
('a4063983-19eb-45bd-a86a-1be191822e23', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.6', '2026-11-25 19:10:23.570', NULL),
('a44b3858-a3b3-42ed-8051-1ede5ae8539b', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.11', '2026-09-09 19:28:17.269', NULL),
('a5499ed8-7913-434c-a821-5f8211cbf898', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 08:01:05.814', NULL),
('a6148f3c-2fbb-420d-a8ca-f940cbf20fd7', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.21', '2026-08-31 21:08:04.718', NULL),
('a66b521a-3230-4244-83e2-0c23f7259767', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.14', '2026-09-28 11:03:19.848', NULL),
('a6b3d248-fdb6-42d7-badf-ba788dd875e4', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:18:24.881', NULL),
('a7a20022-3831-408e-b10c-664e1c5e74d4', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-09-10 10:36:19.035', NULL),
('a8265608-c4ce-4473-b363-36897f233903', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:08:23.573', NULL),
('a835147d-ea7a-4767-806e-5e7e0d7686ad', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.12', '2026-09-09 19:29:41.128', NULL),
('a83b6806-0e69-402d-ae56-879f01ba0216', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.10', '2026-09-09 21:37:06.317', NULL),
('a84fd783-41a2-4992-8338-00fa75192816', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.15', '2026-09-09 19:30:22.245', NULL),
('a86c039e-ddd3-4116-9e75-58b2e1988bb3', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '127.0.0.1', '2026-09-10 10:31:32.767', NULL),
('a8f65f87-342f-407a-9ce9-36e41e3ca902', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-09-18 04:55:09.560', NULL),
('a99c150b-5b67-413c-9068-bee4ef337b64', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"asdadsdf\" with admin \"harshjain04055@gmail.com\" on plan \"Trial\"', '100.64.0.9', '2026-11-19 06:12:07.080', NULL),
('aa0f1e9f-4855-4089-aa02-83e3fa9120bb', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.11', '2026-09-17 09:20:46.620', NULL),
('aa7e0d00-1c81-4ab0-afd8-6fbaa488bbc8', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Starter', '::ffff:100.64.0.16', '2026-09-01 09:35:32.829', NULL),
('aa8dbb3d-3110-4d14-81b9-7be39dafa0b2', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 10:48:30.457', NULL),
('acdce530-b265-4c12-8dd6-5ffa8dba8f7e', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.16', '2026-08-31 06:31:45.257', NULL),
('ad4e904f-3c61-421e-acf9-40a8122012fa', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'OFFER_SENT', 'Job offer extended to candidate for application: 00ab4749-8ab9-47d3-af08-e1ce801a4d9c', 'System Workflow', '2026-09-18 05:28:45.942', NULL),
('ae4fdc35-5b05-4021-9d2b-f1c8df9bc9f7', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '127.0.0.1', '2026-09-10 10:24:49.136', NULL),
('aeb5fa16-c6ce-4e8b-8846-4fe94ec0f283', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:30:34.354', NULL),
('b03649cf-bb79-44f7-8845-d5d86c9bc144', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 16:18:21.119', NULL),
('b074b257-4611-4f9d-9dc3-7c2ffb598de3', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.14', '2026-09-10 09:40:01.994', NULL),
('b0a08877-2705-4260-96c0-94b08a1651e5', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'REORDER_PRICING_PLANS', 'Reordered pricing plans list', '::ffff:100.64.0.21', '2026-09-01 10:24:53.756', NULL),
('b0bd55d7-1a30-4ff2-87e3-7b13239d4b70', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 11:45:23.440', NULL),
('b0c94b4b-4fcd-4ceb-a0d3-917150d541cb', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:44:39.082', NULL),
('b0e3dbc3-c68b-4ff2-993d-c26b20d21ff1', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:47:23.268', NULL),
('b14c77f8-feb0-4845-acd8-d265d0e625d9', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-10-30 10:31:44.083', NULL),
('b1bd4074-7e18-4b58-bf97-4e1fd2fafef7', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.8', '2026-09-01 11:54:07.418', NULL),
('b1c211a0-bff5-4837-933f-557147825adf', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.12', '2026-09-01 10:40:57.113', NULL),
('b1cb4ad7-e3bc-4986-9d8f-79cb2303cd2a', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for wearit global  pvt .ltd: Plan=undefined, MaxEmployees=undefined', '::ffff:100.64.0.20', '2026-09-01 09:45:52.679', NULL),
('b257baae-9080-4744-8504-6f497c50dbc0', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.5', '2026-09-09 21:29:48.462', NULL),
('b2961200-8fef-428b-9e8a-0d9fb683ffa9', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.2', '2026-09-01 09:00:28.675', NULL),
('b3662c86-7102-46f7-a2a8-44414e308328', 'ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'USER_LOGIN', 'User logged in successfully', '100.64.0.6', '2026-09-18 05:06:07.959', NULL),
('b37c52d6-6400-4e39-a803-189c54b58ed6', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-11-03 13:04:29.778', NULL),
('b4795a18-484e-4c8f-ac5d-0de8b2b4e5b6', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.19', '2026-09-09 21:34:45.834', NULL),
('b5299b24-1ad1-4af7-ac39-0a31f01d80db', 'f2855a67-1944-40dc-862c-4290184faa25', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-09-28 11:01:56.491', NULL),
('b54fb177-7563-4dc0-8867-4eb643982748', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-09-01 07:20:03.730', NULL),
('b5819294-be1a-49f7-b33a-402b05bbc619', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-09-18 05:30:55.559', NULL),
('b5a7a7d3-6fbf-4443-88bd-83e6516630b0', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.2', '2026-08-19 06:01:19.227', NULL),
('b5b66786-ebff-4100-bcbd-0b669f24a891', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 08:01:02.321', NULL),
('b687869c-d914-4540-936d-64c308b8182e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-11-16 21:53:02.370', NULL),
('b6fd2683-67be-4a23-b612-0c6c26e56da3', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.9', '2026-11-02 17:21:29.532', NULL),
('b9862aeb-fde0-4976-8fee-4e2a0d0cdfe9', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.18', '2026-09-09 21:42:10.029', NULL),
('b98bf6bc-83d9-4d29-ba00-38a421d90f6f', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ROLE', 'Updated custom role: Admin', '::ffff:100.64.0.21', '2026-08-19 06:47:12.777', NULL),
('b98df760-0835-471a-9d11-991ec3cc9af2', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.17', '2026-09-01 10:37:29.976', NULL),
('b9a1d5a8-1503-4ecd-89a2-a2e2da31207c', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for indore it hub: Plan=Standard, Status=ACTIVE, SubStatus=TRIAL', '100.64.0.20', '2026-09-17 11:36:12.660', NULL),
('ba71c56d-5874-4a3a-80e3-d23dd6c0b88c', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-08-18 10:41:54.778', NULL),
('bab8eec5-b57f-45e5-9176-26a536d078f1', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-09-17 09:17:37.695', NULL),
('baefd2c1-5b1a-4343-a1e8-b7f2508cb452', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_ORG_SUBSCRIPTION', 'Updated subscription for wearit global  pvt .ltd: Plan=undefined, MaxEmployees=undefined', '::ffff:100.64.0.8', '2026-09-01 09:48:42.666', NULL),
('bb2bd456-a877-410b-948d-a4a6b76b70b5', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.21', '2026-09-01 10:42:45.827', NULL),
('bb77653f-545e-4f42-9b17-a91722d853a1', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 09:49:58.574', NULL),
('bc1dcc80-5f79-48bd-b267-798b833b0775', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'BACKUP_CREATED', 'Generated DATA_AND_DOCUMENTS backup \"HCM_Backup_globaltech_solutions_2026-09-01T10-45-46-563Z.zip\" (0.02 MB, 253 records)', NULL, '2026-09-01 10:45:47.584', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('bc289702-9c97-47b0-98c7-9fbe377563ab', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-11-19 06:56:09.530', NULL),
('bde8b45b-2973-42ee-a086-704c410d5f16', 'b6327d4c-72c6-4894-bc01-b93d81d49e8e', 'USER_LOGIN', 'User logged in successfully', '100.64.0.4', '2026-11-19 07:17:15.986', NULL),
('bed2e336-312c-4e0a-aa54-0d39e0c04d32', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.19', '2026-09-17 09:14:29.203', NULL),
('bf05d94b-c212-4ef1-a150-31d302863c24', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"test registration\" with admin \"onlineraj5985@gmail.com\" on plan \"Enterprise\"', '100.64.0.16', '2026-11-19 11:50:54.322', NULL),
('bf39d1a7-5860-477c-884b-a0b0339217cd', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.11', '2026-11-19 05:43:18.115', NULL),
('bfadd116-af87-4d7c-9a7b-0100a1864139', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.17', '2026-09-01 07:48:54.824', NULL),
('c13216fb-7085-43b2-ba90-79418f889b1d', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Enterprise', '100.64.0.2', '2026-11-19 11:53:19.607', NULL),
('c1b0ce6f-7ad7-4436-97cf-c0a77301996d', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.11', '2026-11-14 10:15:44.623', NULL),
('c22acdf0-a6c8-408d-bb8a-c3cb5e0f5dc8', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.2', '2026-09-01 12:13:36.752', NULL),
('c2ef1ef8-2a32-4455-b0f1-2ae071b12e18', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.6', '2026-11-02 13:54:29.707', NULL),
('c2f4c855-b198-46d1-905a-14e3a85deabc', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.7', '2026-09-01 11:00:35.254', NULL),
('c4cbcf68-3c6a-4dae-b91e-bec75768066a', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-10-31 18:00:45.526', NULL),
('c50adad1-7458-4ca7-8eb9-3542f5ce99cd', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.11', '2026-09-09 19:30:03.503', NULL),
('c52e1ba6-dcbf-4e3f-8cb8-ca56f5045174', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-09-17 09:13:52.028', NULL),
('c54029d6-0b73-48cf-b8fe-412d0e17388d', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_USER', 'Updated user details for: Devi@gmail.com', '::ffff:100.64.0.16', '2026-08-19 06:55:13.367', NULL),
('c55aa3ed-fe0e-47c1-8735-658911e2c554', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.13', '2026-09-01 11:27:21.068', NULL),
('c574806b-e5c9-426d-8229-81df3d51924d', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.2', '2026-09-18 06:35:31.245', NULL),
('c575a6cd-31e3-4c86-ad55-12995a13da0e', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.11', '2026-08-05 10:56:48.823', NULL),
('c590d176-f523-4c6c-99a2-6d0782afa385', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.24', '2026-10-31 17:55:42.426', NULL),
('c5b53da7-cf34-4148-b251-d838b52ab0cd', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.16', '2026-09-01 08:55:15.513', NULL),
('c5c878e0-9de2-4968-9128-a4c0115b197c', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-11-19 05:45:38.313', NULL),
('c5de95c4-6413-4d6e-aee6-429fbff3806b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-09-01 07:17:38.893', NULL),
('c6783ee3-358c-4e9a-828b-66ed44102187', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 14:25:36.930', NULL),
('c67ae568-5292-4987-b12f-2de3a9a25f3c', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.13', '2026-09-09 19:30:34.131', NULL),
('c69b9cf9-787d-486d-b935-34bc3cfd88c1', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-09-09 21:36:11.955', NULL),
('c775eb33-b792-428a-b2c4-fae879daaede', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.25', '2026-10-30 12:51:54.523', NULL),
('c794eaa0-c4b0-4f0e-a1be-72065e3c43b0', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 10:01:52.466', NULL),
('c7a48538-d73f-4a3d-bb36-c202b6230581', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-09-18 05:45:00.691', NULL),
('c8c231cf-8181-4557-b563-ae7bbede655b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 06:28:37.301', NULL),
('c97a78bb-29c6-4fe3-9e99-21af15dc7633', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:35:55.910', NULL),
('ca4ff675-eb95-4e8e-a2ee-781d44eb647c', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"test\" with admin \"onlinrraj5985@gmail.com\" on plan \"Professional\"', '100.64.0.4', '2026-11-17 13:14:50.922', NULL),
('ca5570fd-92f2-4bc9-a688-83b8090064c9', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.6', '2026-09-17 09:18:44.316', NULL),
('caf52f30-cf6b-495a-a9bf-44a02f8b5491', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Starterrrrrrrr', '100.64.0.17', '2026-11-19 11:53:33.687', NULL),
('cafdd23b-4543-4966-ab79-c6541d69f951', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.4', '2026-08-31 14:50:14.853', NULL),
('cb04b545-43ea-44cf-8db6-c0f9168db9f8', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-09-17 09:14:47.185', NULL),
('cc55cc0e-d667-4c16-b7e5-18575f6dd843', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-09-10 10:43:20.814', NULL),
('cd255ae9-1937-4097-8683-2b91e691f884', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"wearit global  pvt .ltd\" with admin \"joker@gmail.com\" on plan \"Starter\"', '::ffff:100.64.0.17', '2026-09-01 09:41:19.780', NULL),
('cdc5af52-ff30-46cc-875d-9838b8c51823', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.19', '2026-09-17 09:13:29.017', NULL),
('cdd1e282-9ea4-47fa-a3be-a13b86503063', 'b6327d4c-72c6-4894-bc01-b93d81d49e8e', 'USER_LOGIN', 'User logged in successfully', '100.64.0.14', '2026-11-19 07:25:05.758', NULL),
('ce214a49-370e-4ff4-8c4e-0459531a553b', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 07:41:00.225', NULL),
('ce49f9c2-6988-43c0-b61f-5805b678bf38', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 13:44:30.023', NULL),
('cece55e3-7b59-4c50-82cd-138b0ea898f6', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 11:02:54.791', NULL),
('cf6d0bf9-893e-4938-bf1d-30cf3a7cfbe0', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-09-01 08:50:28.500', NULL),
('d02255fe-dd1b-4f44-8f77-cf6fbf41829e', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 11:44:28.180', NULL),
('d1c0b4dd-99ed-43a7-b9f1-412bd3e59267', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 09:58:09.778', NULL),
('d1cf3b57-9351-49b2-ac58-8be53451f893', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.5', '2026-09-01 10:43:07.979', NULL),
('d1db26f7-8154-457e-a4b7-6ce37c2f8752', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.23', '2026-08-19 06:01:30.386', NULL),
('d201a7dd-70ad-4c19-9bc4-ed6f3b6f143b', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.4', '2026-09-09 21:48:06.674', NULL),
('d21812ce-b63c-427b-9a30-68fcaf75979b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"asdf\" with admin \"harshjain04055@gmail.com\" on plan \"Trial\"', '100.64.0.20', '2026-11-19 05:47:38.721', NULL),
('d3011b9f-4b5d-4bb8-b167-832bfbd55928', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'REORDER_PRICING_PLANS', 'Reordered pricing plans list', '::ffff:100.64.0.23', '2026-09-01 10:24:52.088', NULL),
('d3f2d556-63d4-4eaf-886c-aafaac4a4efd', '9a378bd7-ac0f-426a-8171-365f461625fc', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-09-17 11:50:40.793', NULL),
('d4e27e4c-e548-43aa-bf90-26c3ac41c48a', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.8', '2026-10-31 17:31:45.843', NULL),
('d54d4c5f-f900-4294-bb9a-8f28c345e517', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.3', '2026-09-28 11:03:33.710', NULL),
('d5f34526-2665-4bf5-a6de-8131ab2c48a5', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-09-18 05:55:12.988', NULL),
('d634430a-def4-4f20-864c-7812faeee03c', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-09-10 10:37:28.458', NULL),
('d6eea55a-16ee-41e5-b965-4cf9ef7d644f', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-09-17 08:52:38.128', NULL),
('d6fb8564-0b28-4591-92c9-f621b61a63ef', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 06:01:28.225', NULL),
('d71d1d2a-361c-48e4-a241-c71d8e71a276', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:12:53.246', NULL),
('d81fd411-fe9b-4d7b-9cfa-77978eaac82d', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-09-17 09:31:57.580', NULL),
('d9064622-d202-45de-b0b9-86c6dd820ed9', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '127.0.0.1', '2026-09-10 10:22:28.936', NULL),
('d9a35262-d972-4230-b41c-1ad0dc75b3b7', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 08:55:24.171', NULL),
('d9db9020-3ee1-4169-86ec-596d614c7f86', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.22', '2026-11-02 17:29:26.742', NULL),
('d9e9a6ae-0469-4431-9c15-2b983123c819', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:56:05.004', NULL),
('da07cffb-61d1-4e60-97e8-53094bac4cd7', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.10', '2026-09-10 10:42:56.923', NULL),
('da8e2be2-8fee-44ca-a0b5-f44e6154659e', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.16', '2026-09-01 10:46:25.533', NULL),
('daf87376-ec7b-423f-80bd-2cffb9e84add', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.2', '2026-09-17 07:55:59.480', NULL),
('dba92db8-2069-4b47-8839-4f05b6f31fed', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"indore it hub\" with admin \"indore@gmail.com\" on plan \"Trial\"', '100.64.0.20', '2026-09-17 11:35:46.121', NULL),
('dcc3d415-ea25-44e5-a556-d43302c89b37', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.2', '2026-09-01 10:13:57.295', NULL),
('de1e73a1-bab5-4bdb-92de-847b52114e0b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_USER', 'Deleted user: harshjain04055@gmail.com (ADMIN)', '100.64.0.15', '2026-11-19 06:10:47.541', NULL),
('de40a5c0-3b02-433e-ad6d-b6ee1905587e', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 07:35:37.636', NULL),
('de6d13eb-383f-4869-8993-06f5b119bfba', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-11-14 10:06:38.205', NULL),
('df055b6a-5add-44d6-b411-490eebd314d4', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.6', '2026-09-17 07:57:14.095', NULL),
('df206d9c-e92d-4401-aba3-4b4964611731', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 10:01:59.937', NULL),
('df38a938-aca8-4f09-b7f3-99fc4a2e43b8', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.15', '2026-09-01 11:16:50.993', NULL),
('df47c2c2-aa69-44fe-92c5-a8a01d31a18d', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.15', '2026-09-01 07:52:58.316', NULL),
('df6e207f-8d68-4754-bb34-7828876fdbaa', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'CREATE_ROLE', 'Created custom role: junnior intern', '::ffff:100.64.0.8', '2026-09-01 10:38:10.794', NULL),
('df9dc1ba-e902-4588-9d39-1d203044bb93', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.9', '2026-09-01 07:42:08.294', NULL),
('e227354d-d589-4855-a74e-376878c21982', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Starter', '::ffff:100.64.0.4', '2026-09-01 09:35:42.737', NULL),
('e2335ff6-d75d-44dc-9d87-5c829b4f9de1', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.19', '2026-10-30 10:29:25.514', NULL),
('e2ce59b3-4efd-4341-9dc5-a0b232e959f9', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '127.0.0.1', '2026-09-10 10:29:05.431', NULL),
('e2fcf0ce-1490-4b94-90ca-24f3a079c49b', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'BACKUP_CREATED', 'Generated DATA_ONLY backup \"HCM_Backup_globaltech_solutions_2026-09-01T10-51-47-221Z.zip\" (0.02 MB, 259 records)', NULL, '2026-09-01 10:51:47.259', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('e34dad62-aed1-4f59-af18-71623e822833', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.12', '2026-08-20 14:40:12.077', NULL),
('e3df29c3-73ec-4afb-b4ff-f0743973f538', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-09-18 05:23:54.627', NULL),
('e53f9514-ac40-4ac0-a495-65e59df8aa5c', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'ACTIVATE_PRICING_PLAN', 'Activated pricing plan: Enterprise', '::ffff:100.64.0.8', '2026-09-01 09:51:32.187', NULL),
('e56177e4-e612-4ab1-b1d9-3e7cc371d6fa', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-09-01 12:05:31.233', NULL),
('e5e5547d-7f93-4c22-bd83-059ea990ab38', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-09-17 09:11:10.446', NULL),
('e641c473-a28f-4a70-ba82-ca92c2dbc97d', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 11:35:47.396', NULL),
('e641ce1e-f962-4a10-83f7-693f43a06a91', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 16:18:44.537', NULL),
('e67107b4-0f9a-4583-b0d2-5a1e4fed2d4d', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.14', '2026-09-10 10:32:42.689', NULL),
('e724d48c-7268-43bf-b83a-69233182a694', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.18', '2026-09-09 20:47:20.461', NULL),
('e73f5fcf-0347-459b-beb6-a4824db33306', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.6', '2026-09-09 19:24:53.331', NULL),
('e83b6512-c23d-4d4e-b3b1-344b38f033c4', '34192d9f-250d-449b-99a0-4fe5d86420c2', 'USER_LOGIN', 'User logged in successfully', '100.64.0.1', '2026-11-23 20:22:56.196', NULL),
('e8808621-83ff-4984-bc54-3b5754c941b0', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-09-28 11:02:47.001', NULL),
('e885e396-db2a-4449-a491-888133a2229c', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 11:53:53.498', NULL),
('e8ec1407-7304-427d-809e-8681303faa3b', '34192d9f-250d-449b-99a0-4fe5d86420c2', 'USER_LOGIN', 'User logged in successfully', '100.64.0.18', '2026-11-23 18:00:50.802', NULL),
('e9973746-b0a2-4187-9fd3-00e437f8834f', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-11-06 08:26:40.884', NULL),
('eab269b7-e24d-4109-bbae-b76333fe5a2b', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Professional', '100.64.0.20', '2026-11-19 11:51:28.108', NULL),
('eb51f9a4-a6b5-4d6a-afba-191b5dcf2480', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.15', '2026-11-27 07:14:01.681', NULL),
('eb800499-236c-4b86-ada9-ff1891081df4', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:34:21.172', NULL),
('ebfebefe-33d3-4984-b360-216ce7312878', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.17', '2026-10-30 10:08:07.406', NULL),
('ec5c5912-2f35-4498-a8ed-985799e853a2', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.13', '2026-09-01 11:44:11.522', NULL),
('ec932770-58cd-43ef-8b81-bab9c75e4c49', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'REORDER_PRICING_PLANS', 'Reordered pricing plans list', '::ffff:100.64.0.13', '2026-09-01 10:24:50.678', NULL),
('ed6b3ae3-2235-45f1-ac11-3c54654c08f5', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 05:26:49.646', NULL),
('edf08fa3-2e5e-4cea-b105-46877f0592f3', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.5', '2026-08-07 10:30:06.948', NULL),
('eead25da-3952-434f-af41-816940e1512c', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:34:27.096', NULL),
('eed4b3ac-e0ef-42a9-9001-e54132925884', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 09:31:53.515', NULL),
('ef07ffc8-659c-4791-b0b9-b5d92314def2', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-04 13:26:40.621', NULL),
('ef1024e2-8eba-4655-b2de-e0ac1b1aa8d7', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-04 12:49:21.224', NULL),
('eff72e4f-374c-4862-b3c4-7f32dffd93b0', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-11-27 06:32:28.350', NULL),
('f0a19774-3cdb-479b-8bc5-7910a0046265', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-13 09:55:05.649', NULL),
('f1384c80-2424-4d40-8e40-76ee7df6cfcd', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_USER', 'Deleted user: admin@hcm.ai', '::ffff:100.64.0.20', '2026-08-19 06:57:22.254', NULL),
('f1cb0c93-cbd2-453f-aa34-c790a326523c', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-11-17 13:51:01.344', NULL),
('f24a0748-7cb8-46dc-8557-4145521c448a', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 06:37:03.986', NULL),
('f38a8866-0f46-4d3d-a3af-67005b47b1e1', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'PROVISION_ORGANIZATION', 'Provisioned organization \"Carman Solutions Group inc\" with admin \"hr@carmansg.com\" on plan \"Trial\"', '100.64.0.20', '2026-10-31 18:04:43.166', NULL),
('f430d9a4-15f2-4e6c-beee-ad36e6b6358e', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.12', '2026-09-01 07:32:32.162', NULL),
('f4401f4e-5d3b-4480-ac9e-f1dae11e1264', '34192d9f-250d-449b-99a0-4fe5d86420c2', 'USER_LOGIN', 'User logged in successfully', '100.64.0.13', '2026-11-25 17:03:41.434', NULL),
('f4ad9126-292e-45ea-b6c2-27b88b141eea', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.22', '2026-09-01 11:43:10.481', NULL),
('f4b56311-8487-4913-b6dd-4088bf61efa8', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_USER', 'Deleted user: harshjain04055@gmail.com (CANDIDATE)', '100.64.0.15', '2026-11-19 05:37:49.149', NULL),
('f55313a6-8e1f-4eae-9fcd-f6ca49d102e9', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.7', '2026-09-01 09:09:36.522', NULL),
('f5b0cfda-9e9f-486b-9754-839c2430a4ff', 'b6327d4c-72c6-4894-bc01-b93d81d49e8e', 'DELETE_USER', 'Deleted user: vibewthnature@gmail.com (EMPLOYEE)', '100.64.0.14', '2026-11-19 07:25:23.020', NULL),
('f6922365-ac54-493b-a62c-8ca34781b87e', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.21', '2026-08-14 13:26:29.057', NULL);
INSERT INTO `auditlog` (`id`, `userId`, `action`, `details`, `ipAddress`, `createdAt`, `organizationId`) VALUES
('f71fee1d-299f-4b5b-88ff-84a7cfa1ebee', NULL, 'USER_LOGIN', 'Demo user logged in successfully', '::1', '2026-08-05 08:59:34.494', NULL),
('f8141d06-4383-446f-9e66-b2309447aa92', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_USER', 'Deleted user: harshjain04055+1795067138486@gmail.com (ADMIN)', '100.64.0.10', '2026-11-19 05:59:22.517', NULL),
('f8164ec9-d90d-4014-9d64-732503026328', NULL, 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.16', '2026-08-07 10:37:19.836', NULL),
('f90e29da-3ec5-4c2c-bbbb-1722c148ee31', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.22', '2026-09-01 11:32:03.200', NULL),
('f91f3c10-f4b6-46a6-b73e-b9debb97cddf', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.14', '2026-09-01 10:11:25.123', NULL),
('f9bdaa58-a3b6-44aa-aa19-979db49f698c', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 06:03:25.825', NULL),
('f9dbf763-4b44-47ed-a5b8-b59bfd3b58b0', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-31 10:19:07.524', NULL),
('fa27160a-fc6c-4581-8a15-bf899c2d2429', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'USER_LOGIN', 'User logged in successfully', '100.64.0.12', '2026-09-18 04:52:00.812', NULL),
('fc0d7d28-a3f4-4a05-b6c0-22289d0e07da', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.11', '2026-09-01 10:40:00.354', NULL),
('fcbf56f2-d474-42b6-ad17-8d1912d527a3', NULL, 'USER_LOGIN', 'User logged in successfully', '::1', '2026-08-10 14:08:20.846', NULL),
('fccbd625-a7fd-43b8-a9fe-5ab51d9909a9', '919bf799-7654-424d-b92e-dd29c33f83a4', 'USER_LOGIN', 'User logged in successfully', '100.64.0.5', '2026-09-17 09:29:32.731', NULL),
('fccc30e1-41cb-4709-a81c-d154fbeb29ec', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::1', '2026-09-03 09:28:56.229', NULL),
('fcfa25da-a2fd-46c3-9c78-8df086813e08', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'DELETE_USER', 'Deleted user: harshjain04055@gmail.com (CANDIDATE)', '100.64.0.12', '2026-11-14 10:16:14.961', NULL),
('fd0bf677-5088-4acb-ae2e-21b0e1b1ff42', 'b6327d4c-72c6-4894-bc01-b93d81d49e8e', 'USER_LOGIN', 'User logged in successfully', '100.64.0.16', '2026-11-19 06:30:37.109', NULL),
('fda924df-bfed-4b28-befa-b99fcec3437f', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_PRICING_PLAN', 'Updated pricing plan: Starterrrrrrrr', '::ffff:100.64.0.8', '2026-09-01 09:54:07.332', NULL),
('fe31c83a-b9c5-4c09-b692-d404ecf16f1f', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '100.64.0.8', '2026-09-10 10:36:41.015', NULL),
('fec56b4e-da27-4618-a04c-5b894fac93d5', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.4', '2026-08-31 14:50:38.133', NULL),
('ff0c3013-1684-4692-b552-d6af71b1f0d3', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.10', '2026-09-02 05:20:56.700', NULL),
('ff3cc0d2-b234-4c80-a9ca-3988948562cf', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'USER_LOGIN', 'User logged in successfully', '::ffff:100.64.0.2', '2026-09-01 12:13:17.407', NULL),
('ff5fb536-ea8f-4315-b6b3-71459bb24b21', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'UPDATE_USER', 'Updated user details for: candidate@hcm.ai', '::1', '2026-08-04 11:22:17.324', NULL),
('ffc2ef72-7f21-4fcd-a3f4-6c578d10378a', '9a378bd7-ac0f-426a-8171-365f461625fc', 'USER_LOGIN', 'User logged in successfully', '100.64.0.11', '2026-09-18 05:03:27.892', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `backupjob`
--

CREATE TABLE `backupjob` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdByUserId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DATA_ONLY',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'QUEUED',
  `progress` int NOT NULL DEFAULT '0',
  `progressStep` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Initializing',
  `fileName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `filePath` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `storageProvider` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'local',
  `storageUrl` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `fileSize` bigint DEFAULT NULL,
  `checksum` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recordCounts` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `includedModules` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `errorMessage` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `completedAt` datetime(3) DEFAULT NULL,
  `expiresAt` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `backupjob`
--

INSERT INTO `backupjob` (`id`, `organizationId`, `createdByUserId`, `type`, `status`, `progress`, `progressStep`, `fileName`, `filePath`, `storageProvider`, `storageUrl`, `fileSize`, `checksum`, `recordCounts`, `includedModules`, `errorMessage`, `completedAt`, `expiresAt`, `createdAt`, `updatedAt`) VALUES
('4e173b33-a9ae-4f25-9bc2-7d4464b3ae00', 'c66169a7-8a97-4273-9754-08f3a214195c', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'DATA_AND_DOCUMENTS', 'COMPLETED', 100, 'Backup completed successfully', 'HCM_Backup_globaltech_solutions_2026-09-01T10-45-46-563Z.zip', '/app/public/backups/HCM_Backup_globaltech_solutions_2026-09-01T10-45-46-563Z.zip', 'local', NULL, 21009, '05a2f2e7e7c4431c52a40eb17e98ff3edd1d22ad5ee7e3a63401c3d03a0e89e7', '{\"organization\":1,\"users\":7,\"employee_profiles\":7,\"roles\":0,\"departments\":7,\"attendance\":1,\"leaves\":0,\"shifts\":1,\"payroll\":14,\"benefits\":1,\"recruitment\":2,\"documents\":2,\"support_tickets\":0,\"notifications\":6,\"audit_logs\":203,\"workflows\":0,\"settings\":1,\"offboarding\":0,\"tasks_goals\":0}', '[\"organization\",\"users\",\"employee_profiles\",\"roles\",\"departments\",\"attendance\",\"leaves\",\"shifts\",\"payroll\",\"benefits\",\"recruitment\",\"documents\",\"support_tickets\",\"notifications\",\"audit_logs\",\"workflows\",\"settings\",\"offboarding\",\"tasks_goals\"]', NULL, '2026-09-01 10:45:47.569', '2026-10-01 10:45:47.569', '2026-09-01 10:45:46.373', '2026-09-01 10:45:47.570'),
('87634751-067a-4572-a603-11d3546d19b7', 'c66169a7-8a97-4273-9754-08f3a214195c', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'DATA_AND_DOCUMENTS', 'COMPLETED', 100, 'Backup completed successfully', 'HCM_Backup_globaltech_solutions_2026-09-01T10-51-29-303Z.zip', '/app/public/backups/HCM_Backup_globaltech_solutions_2026-09-01T10-51-29-303Z.zip', 'local', NULL, 21453, 'a7f325296b7bedbeb0b1b1508718b756b7f22a60d2ba2dbe029298a583283034', '{\"organization\":1,\"users\":8,\"employee_profiles\":8,\"roles\":0,\"departments\":7,\"attendance\":1,\"leaves\":0,\"shifts\":1,\"payroll\":14,\"benefits\":1,\"recruitment\":2,\"documents\":2,\"support_tickets\":0,\"notifications\":6,\"audit_logs\":206,\"workflows\":0,\"settings\":1,\"offboarding\":0,\"tasks_goals\":0}', '[\"organization\",\"users\",\"employee_profiles\",\"roles\",\"departments\",\"attendance\",\"leaves\",\"shifts\",\"payroll\",\"benefits\",\"recruitment\",\"documents\",\"support_tickets\",\"notifications\",\"audit_logs\",\"workflows\",\"settings\",\"offboarding\",\"tasks_goals\"]', NULL, '2026-09-01 10:51:29.417', '2026-10-01 10:51:29.417', '2026-09-01 10:51:29.115', '2026-09-01 10:51:29.418'),
('a629da57-dc1e-404c-9af8-f3409e24453a', 'c66169a7-8a97-4273-9754-08f3a214195c', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'DATA_ONLY', 'COMPLETED', 100, 'Backup completed successfully', 'HCM_Backup_globaltech_solutions_2026-09-01T10-51-47-221Z.zip', '/app/public/backups/HCM_Backup_globaltech_solutions_2026-09-01T10-51-47-221Z.zip', 'local', NULL, 20610, 'bc9493e93c253d92a37ce4a12e9ef1cb56e2603aa1af76c0162d79a7e3267042', '{\"organization\":1,\"users\":8,\"employee_profiles\":8,\"roles\":0,\"departments\":7,\"attendance\":1,\"leaves\":0,\"shifts\":1,\"payroll\":14,\"benefits\":1,\"recruitment\":2,\"documents\":2,\"support_tickets\":0,\"notifications\":6,\"audit_logs\":207,\"workflows\":0,\"settings\":1,\"offboarding\":0,\"tasks_goals\":0}', '[\"organization\",\"users\",\"employee_profiles\",\"roles\",\"departments\",\"attendance\",\"leaves\",\"shifts\",\"payroll\",\"benefits\",\"recruitment\",\"documents\",\"support_tickets\",\"notifications\",\"audit_logs\",\"workflows\",\"settings\",\"offboarding\",\"tasks_goals\"]', NULL, '2026-09-01 10:51:47.241', '2026-10-01 10:51:47.241', '2026-09-01 10:51:47.033', '2026-09-01 10:51:47.242');

-- --------------------------------------------------------

--
-- Table structure for table `benefitclaim`
--

CREATE TABLE `benefitclaim` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` double NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Submitted',
  `managerStatus` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `managerComment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `managerApprovedAt` datetime(3) DEFAULT NULL,
  `finalApprovalStatus` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `finalApproverId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `finalApproverRole` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `finalApprovalComment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `finalApprovedAt` datetime(3) DEFAULT NULL,
  `paymentStatus` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `paymentMethod` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paymentReference` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paymentDate` datetime(3) DEFAULT NULL,
  `overallStatus` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Submitted',
  `approvalHistory` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `claimedAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `receiptName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `receiptUrl` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `benefitplan`
--

CREATE TABLE `benefitplan` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contribution` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `eligibility` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `empContribution` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0.00',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `autoEnroll` tinyint(1) NOT NULL DEFAULT '0',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `benefitplan`
--

INSERT INTO `benefitplan` (`id`, `organizationId`, `name`, `category`, `provider`, `contribution`, `eligibility`, `status`, `empContribution`, `description`, `autoEnroll`, `createdAt`, `updatedAt`) VALUES
('14776030-680f-4753-a6ce-b627301989c6', NULL, 'heart attack', 'Insurance', 'Medlife ', '1000', 'Full-time Only', 'Disabled', '100', NULL, 1, '2026-08-19 06:33:41.498', '2026-08-19 06:33:51.378'),
('1aa32e5b-a8a2-4c00-8333-7045d08ad980', NULL, 'Health life insurance ', 'Insurance', 'DD organization ', '100', 'All Employees', 'Active', '10', NULL, 1, '2026-08-18 11:44:41.111', '2026-08-18 11:44:41.111'),
('1c36f473-28f8-48de-a63f-27e7b5c052a3', 'c66169a7-8a97-4273-9754-08f3a214195c', 'plan 1', 'Insurance', 'wife relaxation', '10000', 'All Employees', 'Active', '200', NULL, 1, '2026-09-01 10:24:58.104', '2026-09-01 10:24:58.104'),
('2e631149-bc1a-43ae-b53b-205424d1e04c', 'c66169a7-8a97-4273-9754-08f3a214195c', 'test-Medical and Dental insurance ', 'Insurance', 'United HealthCare', '5%', 'All Employees', 'Active', '0.00', NULL, 1, '2026-11-03 13:15:30.018', '2026-11-03 13:15:30.018'),
('857bcb7e-0253-4d39-ab0d-2ca19486bbfc', NULL, 'Sud life', 'Health Insurance', 'metlife', '2000', 'All Employees', 'Active', 'Employee + Spouse', '', 0, '2026-07-13 09:02:02.137', '2026-07-13 09:02:02.137');

-- --------------------------------------------------------

--
-- Table structure for table `billingplan`
--

CREATE TABLE `billingplan` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Professional',
  `price` int NOT NULL DEFAULT '29',
  `cycle` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Monthly',
  `users` int NOT NULL DEFAULT '42',
  `addons` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '["Premium Support"]',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `billingplan`
--

INSERT INTO `billingplan` (`id`, `name`, `price`, `cycle`, `users`, `addons`, `createdAt`, `updatedAt`, `organizationId`) VALUES
('24cafc1b-e412-4f43-a245-c7ccc191c85a', 'Starter Plan', 99, 'Monthly', 10, '[\"Premium Support\",\"AI Engine\",\"Advanced Security\",\"Extra Users (Batch of 50)\"]', '2026-06-29 07:39:57.498', '2026-08-19 06:37:18.525', NULL),
('46ca5a90-29f9-4738-8a64-8c56febeaec6', 'Professional', 29, 'Monthly', 42, '[\"Premium Support\"]', '2026-11-19 06:12:29.338', '2026-11-19 06:12:29.338', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf'),
('8dc83877-8935-458d-a1a1-8b760903b09e', 'Professional', 29, 'Monthly', 42, '[\"Premium Support\"]', '2026-09-17 11:50:41.439', '2026-09-17 11:50:41.439', 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('9c685d3b-7cd1-48d2-8abd-c089afa86d44', 'Professional', 29, 'Monthly', 42, '[\"Premium Support\"]', '2026-11-23 17:52:47.644', '2026-11-23 17:52:47.644', '40cd6be6-6378-428d-9f12-721eaae8826a'),
('abc48ab7-d815-4f9a-8efe-5158d5102ce6', 'Pro', 299, 'Monthly', 50, '[]', '2026-07-20 06:30:54.472', '2026-07-20 06:30:54.472', NULL),
('d7bee64a-a9bb-4951-975c-76f9a4c493e4', 'Professional', 29, 'Monthly', 42, '[\"Premium Support\"]', '2026-09-09 19:24:37.158', '2026-09-09 19:24:37.158', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('ea52a8fb-9340-4171-aa82-5a0b5901a542', 'Enterprise', 999, 'Monthly', 100, '[]', '2026-07-20 06:30:50.451', '2026-07-20 06:30:50.451', NULL),
('fd189ba3-507e-45d6-a833-fbb4c697337d', 'Team', 99, 'Monthly', 15, '[]', '2026-07-20 06:30:56.743', '2026-07-20 06:30:56.743', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bonus`
--

CREATE TABLE `bonus` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` double NOT NULL,
  `reason` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `isTaxable` tinyint(1) NOT NULL DEFAULT '1',
  `effectiveMonth` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `candidateprofile`
--

CREATE TABLE `candidateprofile` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fullName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` datetime(3) DEFAULT NULL,
  `address` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `role` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currentSalary` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `noticePeriod` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatarUrl` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `resumeUrl` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `identityProofUrl` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `educationProofUrl` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `expectedSalary` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `experience` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedin` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portfolio` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `skills` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resumeData` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `profileViews` int NOT NULL DEFAULT '0',
  `resumeDownloads` int NOT NULL DEFAULT '0',
  `interviewChecklist` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `resumeScoreHistory` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `savedJobs` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `candidateprofile`
--

INSERT INTO `candidateprofile` (`id`, `userId`, `fullName`, `location`, `phone`, `dob`, `address`, `city`, `country`, `bio`, `role`, `currentSalary`, `noticePeriod`, `avatarUrl`, `resumeUrl`, `identityProofUrl`, `educationProofUrl`, `expectedSalary`, `experience`, `linkedin`, `portfolio`, `skills`, `resumeData`, `profileViews`, `resumeDownloads`, `interviewChecklist`, `resumeScoreHistory`, `savedJobs`) VALUES
('47136408-46d6-4532-be58-3e7043a58c41', 'f2855a67-1944-40dc-862c-4290184faa25', 'ffg', '', '', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1-3 Years', NULL, NULL, 'Match:85', NULL, 0, 0, NULL, NULL, NULL),
('477b8085-c6b1-4121-b9a4-c6e6a52ce61d', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'newcandi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1-3 Years', NULL, NULL, 'Match:85', NULL, 0, 0, NULL, NULL, NULL),
('78dafa83-bb32-43da-98ba-593b35566f72', '61de7fd2-016a-4bb6-a382-f43037e41307', 'qwertyuio', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1 Year', NULL, NULL, 'Match:75', NULL, 0, 0, NULL, NULL, NULL),
('87ee13b2-4052-4b20-b683-0a65a025df13', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'Alex Candidate', 'New York, NY', '+1 555-0199', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://meet.hcm.ai/resumes/alex_rivera.pdf', NULL, NULL, ',000', NULL, NULL, NULL, 'Software Development, Problem Solving', NULL, 0, 0, NULL, NULL, NULL),
('b942ed2a-648c-4fe5-9f37-7016744b0dd8', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'candidate indore ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1-3 Years', NULL, NULL, 'Match:85', NULL, 0, 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `compensationprofile`
--

CREATE TABLE `compensationprofile` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `baseSalary` double DEFAULT NULL,
  `monthlyCTC` double NOT NULL DEFAULT '0',
  `annualCTC` double NOT NULL DEFAULT '0',
  `currency` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `salaryStructureId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `salaryVersionId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `salaryBandId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `effectiveDate` datetime(3) NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `version` int NOT NULL DEFAULT '1',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `compensationprofile`
--

INSERT INTO `compensationprofile` (`id`, `employeeId`, `baseSalary`, `monthlyCTC`, `annualCTC`, `currency`, `salaryStructureId`, `salaryVersionId`, `salaryBandId`, `effectiveDate`, `status`, `version`, `createdAt`, `updatedAt`) VALUES
('052d0118-763f-49d9-94b0-dfb289581a29', '73117f5b-fb59-4042-8351-5f7c7e96f871', 0, 0, 0, 'USD', NULL, NULL, NULL, '2026-09-18 00:00:00.000', 'Active', 1, '2026-09-18 05:32:49.441', '2026-09-18 05:32:49.441'),
('0dfbf2f6-3447-438c-8ee4-031a616e65da', 'd957725e-7699-4ff8-89eb-2112caac3a0e', 0, 0, 0, 'USD', '0996f76f-4a11-4a93-90a9-af97ec0c2124', '44f08f38-b734-4e16-bcff-e73a7b797d3c', NULL, '2026-09-01 00:00:00.000', 'Active', 1, '2026-09-01 10:49:38.165', '2026-09-01 10:49:38.165'),
('26407d10-50cf-4974-b793-1d3ff08ff6f6', 'c2f3f57c-a26b-46e1-8228-4f5ccad4fe1a', 40000, 40000, 480000, 'USD', '0996f76f-4a11-4a93-90a9-af97ec0c2124', '44f08f38-b734-4e16-bcff-e73a7b797d3c', NULL, '2026-09-17 00:00:00.000', 'Active', 1, '2026-09-17 07:59:02.024', '2026-09-17 07:59:02.024'),
('275535ef-dd83-43fc-8ff4-bd2e76c1d9a7', 'd19f52d9-0e24-4cf2-bbc3-f9b5041d5129', 50000, 50000, 600000, 'USD', '0996f76f-4a11-4a93-90a9-af97ec0c2124', '44f08f38-b734-4e16-bcff-e73a7b797d3c', NULL, '2026-11-27 00:00:00.000', 'Active', 1, '2026-11-27 07:21:52.822', '2026-11-27 07:21:52.822'),
('4975bc8a-eed3-4613-936e-c92bea507a35', '5830b3e8-386f-41c2-826d-c238d42ed23c', 0, 0, 0, 'USD', NULL, NULL, NULL, '2026-09-18 00:00:00.000', 'Active', 1, '2026-09-18 04:54:28.013', '2026-09-18 04:54:28.013'),
('63578d48-1eab-44ab-b47b-96f8c3502b9f', 'e31b711d-d1fd-4fb3-8db1-ed2acae446e7', 0, 0, 0, 'USD', '0996f76f-4a11-4a93-90a9-af97ec0c2124', '44f08f38-b734-4e16-bcff-e73a7b797d3c', NULL, '2026-09-18 00:00:00.000', 'Active', 1, '2026-09-18 04:56:16.425', '2026-09-18 04:56:16.425'),
('6ebc0953-b160-4d15-ba56-8af191109f52', '7b3b197b-158a-4035-8631-a6a212fa0d16', 100000, 100000, 1200000, 'USD', '0996f76f-4a11-4a93-90a9-af97ec0c2124', '44f08f38-b734-4e16-bcff-e73a7b797d3c', NULL, '2026-08-20 00:00:00.000', 'Active', 1, '2026-08-19 07:11:32.523', '2026-09-01 10:02:35.801'),
('8204abf9-eaf7-443e-952c-6d755afab2d0', '58f0e9d5-9de9-4728-8b23-5066413537f5', 0, 0, 0, 'USD', NULL, NULL, NULL, '2026-09-18 00:00:00.000', 'Active', 1, '2026-09-18 05:05:48.956', '2026-09-18 05:05:48.956'),
('b403e9d1-096f-4a00-bd61-e266e84b1ec8', '5801d9e5-7917-41b3-b1e0-da452555f159', 123456, 123456, 1481472, 'USD', '0996f76f-4a11-4a93-90a9-af97ec0c2124', '44f08f38-b734-4e16-bcff-e73a7b797d3c', NULL, '2026-11-27 00:00:00.000', 'Active', 1, '2026-11-27 07:24:14.279', '2026-11-27 07:24:14.279'),
('ec8a1119-2cea-43bb-ac9b-9301596f7faf', '32b4d8b3-7ac2-4209-96c4-e9c41fc9f632', 0, 0, 0, 'USD', '0996f76f-4a11-4a93-90a9-af97ec0c2124', '44f08f38-b734-4e16-bcff-e73a7b797d3c', NULL, '2026-09-02 00:00:00.000', 'Active', 1, '2026-09-01 11:05:41.048', '2026-09-01 11:05:41.048'),
('ee17ab48-246b-460f-be52-e118b3f9819e', '37a99604-1c89-45ed-af42-d86898aac1a3', 0, 0, 0, 'USD', '0996f76f-4a11-4a93-90a9-af97ec0c2124', '44f08f38-b734-4e16-bcff-e73a7b797d3c', NULL, '2026-10-30 00:00:00.000', 'Active', 1, '2026-10-30 10:36:17.404', '2026-10-30 10:36:17.404');

-- --------------------------------------------------------

--
-- Table structure for table `compensationversion`
--

CREATE TABLE `compensationversion` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `previousSalary` double NOT NULL,
  `newSalary` double NOT NULL,
  `difference` double NOT NULL,
  `reason` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `approvedBy` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `effectiveDate` datetime(3) NOT NULL,
  `timestamp` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `version` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customrole`
--

CREATE TABLE `customrole` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isCustom` tinyint(1) NOT NULL DEFAULT '1',
  `permissions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `inheritsFrom` enum('SUPERADMIN','ADMIN','HR','MANAGER','EMPLOYEE','CANDIDATE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'EMPLOYEE',
  `status` enum('ACTIVE','INACTIVE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `landingPage` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permissionVersion` int NOT NULL DEFAULT '1',
  `createdById` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updatedById` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customrole`
--

INSERT INTO `customrole` (`id`, `name`, `description`, `isCustom`, `permissions`, `inheritsFrom`, `status`, `landingPage`, `permissionVersion`, `createdById`, `updatedById`, `createdAt`, `updatedAt`, `organizationId`) VALUES
('0f82ca72-15c7-4411-9ff4-5afd9e1b2992', 'Employee', 'Standard user access', 0, '{\"dashboard\":[\"view\"],\"profile\":[\"view\",\"edit\"],\"attendance\":[\"view\",\"create\"],\"leave\":[\"view\",\"create\"],\"payroll\":[\"view\"],\"benefits\":[\"view\"],\"documents\":[\"view\",\"create\"],\"performance\":[\"view\"],\"help_desk\":[\"view\",\"create\"],\"compliance\":[\"view\"],\"resignation\":[\"view\",\"create\"]}', 'EMPLOYEE', 'ACTIVE', NULL, 1, NULL, NULL, '2026-08-04 10:48:30.551', '2026-09-28 13:41:10.212', NULL),
('29dfbfa4-95ad-4eb1-b1a7-d4a9308f2bc2', 'Manager', 'Team management access', 0, '{\"dashboard\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"team_members\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"attendance_review\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"leave_approval\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"kpi_tracking\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"tasks\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"reviews\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"team_resignations\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"reimbursements\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"help_desk\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"reports\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"]}', 'MANAGER', 'ACTIVE', NULL, 1, NULL, NULL, '2026-08-04 10:48:30.544', '2026-09-28 13:41:10.202', NULL),
('2d9d70b2-8c9e-4fd0-8f80-af676ad495f9', 'Admin', 'Full system access', 0, '{\"dashboard\":[\"manage\",\"view\",\"create\",\"edit\",\"delete\",\"approve\"],\"org_setup\":[\"view\",\"delete\",\"approve\",\"manage\",\"create\"],\"departments\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"users\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"roles_permissions\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"payroll_center\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"payroll_operations\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"holidays\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"benefits_config\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"ai_center\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"compliance\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"integrations\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"billing\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"shift_management\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"shifts\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"overtime_rules\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"overtime_policies\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"resignations\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"reimbursements\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"approval_workflows\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"audit_logs\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"reports\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"settings\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"]}', 'ADMIN', 'ACTIVE', NULL, 3, NULL, NULL, '2026-08-04 10:48:30.524', '2026-09-28 13:41:10.183', NULL),
('3a8cd925-b1fb-4c2a-9508-6f027e9c5e46', 'HR Manager', 'People management access', 0, '{\"dashboard\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"job_posts\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"candidates\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"interviews\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"hiring_pipeline\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"offer_management\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"onboarding\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"offboarding_resignations\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"payroll_operations\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"approvals\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"reports\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"messages\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"]}', 'HR', 'ACTIVE', NULL, 1, NULL, '64d79bb3-92a8-4f1d-9144-487dc0c06bda', '2026-08-04 10:48:30.539', '2026-09-28 13:41:10.196', NULL),
('9f94f63e-acae-431c-9337-4a676d526a71', 'Super Admin', 'Ultimate system access', 0, '{\"dashboard\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"org_setup\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"departments\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"users\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"roles_permissions\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"payroll_center\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"holidays\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"benefits_config\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"ai_center\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"compliance\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"integrations\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"billing\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"shift_management\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"overtime_rules\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"resignations\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"reimbursements\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"approval_workflows\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"audit_logs\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"reports\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"],\"settings\":[\"view\",\"create\",\"edit\",\"delete\",\"approve\",\"manage\"]}', 'SUPERADMIN', 'ACTIVE', NULL, 1, NULL, NULL, '2026-08-04 10:48:30.513', '2026-09-28 13:41:10.167', NULL),
('a0e867ce-801c-406a-91c2-709af7b24971', 'junnior intern', 'see the view options but do not do edit ', 1, '{\"dashboard\":[\"view\"],\"profile\":[\"view\",\"create\",\"edit\"],\"leave\":[\"view\",\"create\",\"edit\"],\"payroll\":[\"view\"],\"benefits\":[\"view\"],\"documents\":[\"edit\",\"view\",\"create\",\"delete\"],\"performance\":[\"view\"],\"help_desk\":[\"view\",\"delete\",\"edit\",\"create\"]}', 'EMPLOYEE', 'ACTIVE', 'htdgfnb ', 1, '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', NULL, '2026-09-01 10:38:10.775', '2026-09-01 10:38:10.775', NULL),
('dd4a1cbf-e630-43b6-8f62-403db27a24d0', 'Candidate', 'Limited portal access', 0, '{\"dashboard\":[\"view\"],\"browse_jobs\":[\"view\"],\"my_applications\":[\"view\",\"create\"],\"resume_builder\":[\"view\",\"create\",\"edit\"],\"ai_score\":[],\"interview_schedule\":[\"view\"],\"notifications\":[\"view\"],\"messages\":[\"view\",\"create\"],\"offers\":[\"view\",\"approve\"],\"settings\":[\"view\",\"edit\"],\"ai_resume_score\":[\"view\",\"create\"]}', 'CANDIDATE', 'ACTIVE', NULL, 3, NULL, '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', '2026-08-04 10:48:30.560', '2026-09-28 13:41:10.218', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `deductionrule`
--

CREATE TABLE `deductionrule` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `valueType` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `isPreTax` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `deductionrule`
--

INSERT INTO `deductionrule` (`id`, `organizationId`, `name`, `code`, `category`, `valueType`, `value`, `isPreTax`, `status`, `createdAt`, `updatedAt`) VALUES
('8eda53df-a7fe-4869-895b-0982043c41b4', 'c66169a7-8a97-4273-9754-08f3a214195c', 'nnnnnnnnn', '6789', 'Professional Tax', 'Formula', '1,09', 0, 'Active', '2026-08-04 12:40:59.652', '2026-08-04 12:40:59.652'),
('cf6b4830-fdbf-4e40-b3dc-d7dd33b06b88', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'Professional Tax (PT)', 'PT', 'ProfessionalTax', 'Fixed', '200', 1, 'Active', '2026-11-19 06:12:29.390', '2026-11-19 06:12:29.390'),
('d5d11323-25d4-4ea8-9c71-d7ed87cc706e', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Professional Tax (PT)', 'PT_40CD6B', 'ProfessionalTax', 'Fixed', '200', 1, 'Active', '2026-11-23 17:52:47.781', '2026-11-23 17:52:47.781'),
('e12e8a33-a0c1-43f3-9c04-053bd4d5fa1d', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Provident Fund (PF)', 'PF_40CD6B', 'PF', 'Percentage', '12', 1, 'Active', '2026-11-23 17:52:47.764', '2026-11-23 17:52:47.764'),
('edde9e5e-bae9-4035-becb-82b4c0e2b19a', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'Provident Fund (PF)', 'PF', 'PF', 'Percentage', '12', 1, 'Active', '2026-11-19 06:12:29.382', '2026-11-19 06:12:29.382'),
('f0e84bfc-6465-45ba-a265-3cd56a68ece6', 'c66169a7-8a97-4273-9754-08f3a214195c', 'Benefit: Health life insurance ', 'BENEFIT_1aa32e5b-a8a2-4c00-8333-7045d08ad980', 'Benefit', 'Fixed', '10', 1, 'Active', '2026-09-02 05:23:27.550', '2026-09-02 05:23:27.550');

-- --------------------------------------------------------

--
-- Table structure for table `demobooking`
--

CREATE TABLE `demobooking` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `companySize` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `requirement` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `selectedDate` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `selectedSlot` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `companyName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `industry` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modules` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `demobooking`
--

INSERT INTO `demobooking` (`id`, `name`, `email`, `companySize`, `requirement`, `selectedDate`, `selectedSlot`, `companyName`, `phone`, `industry`, `country`, `message`, `modules`, `status`, `createdAt`, `updatedAt`) VALUES
('1e62fb9d-1111-456b-be8f-fb9c694a9d1b', 'vbd', 'sda@dfh.fdgd', '1-10', 'Global Payroll', 'Monday, Jul 20', '11:00 AM', NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', '2026-07-18 08:57:18.020', '2026-07-18 08:57:18.020'),
('1f7229fb-deb3-4552-a02e-3a1380d05e77', 'john deo', 'johndeo@gmail.com', '50-250', 'payroll hcm', '2026-07-19', '15:31', 'acme crape', '8527466515', 'Technology', 'United States', 'payroll hcm', '[\"Payroll HCM\"]', 'Pending', '2026-07-18 09:02:03.733', '2026-07-18 09:02:03.733'),
('25a064d1-77ea-4337-ba79-98232f82d01f', 'xcvcb', 'vdxzvz@cvb.hdf', '11-50', 'Time & Attendance', 'Monday, Jul 20', '11:00 AM', NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', '2026-07-18 09:07:38.050', '2026-07-18 09:07:38.050'),
('81782508-60ff-481f-a91f-cdf176ed9a39', 'Alex', 'alex@gmail.com', '11-50', 'AI Recruitment', 'Friday, Jul 3', '11:00 AM', NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', '2026-07-02 11:03:33.724', '2026-07-02 11:03:33.724'),
('d98740a4-cb25-4c9d-9f2c-93c824435a83', 'John', 'global@gmail.com', '50-250', 'Payroll HCM, Recruitment, Workflow Automation, Analytics, Performance Tracking', '2026-07-06', '11:30', 'global', '5465855555', 'Technology', 'United States', '', '[\"Payroll HCM\",\"Recruitment\",\"Workflow Automation\",\"Analytics\",\"Performance Tracking\"]', 'Pending', '2026-07-02 11:15:03.128', '2026-07-02 11:15:03.128'),
('dd13d4bf-2fb2-4bab-a61f-c1d93cb02eb8', 'fghfgh', 'fghfgh@gmail.com', '11-50', 'Global Payroll', 'Friday, Jul 24', '11:00 AM', NULL, NULL, NULL, NULL, NULL, NULL, 'Pending', '2026-07-22 06:03:53.895', '2026-07-22 06:03:53.895');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `head` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Corporate',
  `parentId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `color` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '#4f46e5',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Active',
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`id`, `name`, `code`, `head`, `parent`, `parentId`, `description`, `color`, `status`, `organizationId`) VALUES
('01e2faad-dce4-46bb-8f2c-e46240fca4cb', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', '359be53e-921d-4462-940c-2013e069d0fa'),
('148768a8-62f7-4199-bd80-ba179f9b6bb8', 'Product & Design', NULL, NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('1c8d062c-8f84-4620-9ca7-7298f56263c6', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', '3c5bbc75-52ba-4b82-a252-92942eebc4d3'),
('39f489ac-330c-414c-b5b9-3403097c0e1b', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', '27066433-0299-404d-b293-bc1c74c9aa8e'),
('3b238cf7-2dd1-49cc-9371-c254a3236ef6', 'nnnnnnn', 'NNN', 'Team Manager', 'Corporate', NULL, NULL, '#20ed1d', 'Active', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('41617991-4df0-42ba-b9a8-d0ab01ac4b03', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', '85f5eac2-c0f5-41f2-872f-1c94d2d4dd99'),
('4b12373b-6711-42ae-bba7-6eb14fa7892a', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', '224c03ba-74be-41ff-ab5e-9c41c0defe14'),
('5fd99e5c-6e95-4fbe-a728-a103a679cae7', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf'),
('74059d68-0032-4d6b-8a24-0ebde9fca95c', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('75f93559-a91a-4b67-8249-3d11e2901d3b', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', '40cd6be6-6378-428d-9f12-721eaae8826a'),
('7ab1bc23-0c6a-4550-b13b-8e73f7cb3f39', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', 'd39b0212-387b-450d-b70b-369f305c1a87'),
('7e06f79b-1cb3-4129-84d5-fb63564a002c', 'Human Resources', 'HUM', 'John Wick', 'Corporate', NULL, 'sez', '#48b6e5', 'Active', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('8185dc7f-a377-4e94-88ae-8b7846f50482', 'Mechanical', 'M', 'John Wick', 'Engineering', NULL, 'NA', '#dae548', 'Active', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('894e0032-238e-4885-8579-973358cff2ee', 'Engineering', NULL, 'Dolly Chaiwala', 'Corporate', NULL, NULL, '#4f46e5', 'Active', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('958e8040-de4f-4387-8139-8641d3915aae', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', '77b03c4e-7cd8-41de-b072-80138625e6f1'),
('9b7606fe-af49-494d-9d26-d73bf82c44f6', 'mnuu', NULL, 'Sarah Connor', 'Corporate', NULL, NULL, '#4f46e5', 'Active', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('c1213a57-fa56-4bc1-85c0-070992c64001', 'Management', 'MGMT', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', 'd069030b-f58c-483e-9b78-1de273faa848'),
('d46a3ad9-f059-414a-b2cf-06fdd6cc4f64', 'data seience', 'D', NULL, 'Corporate', NULL, NULL, '#4f46e5', 'Active', 'c66169a7-8a97-4273-9754-08f3a214195c');

-- --------------------------------------------------------

--
-- Table structure for table `document`
--

CREATE TABLE `document` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document`
--

INSERT INTO `document` (`id`, `userId`, `name`, `category`, `size`, `url`, `date`, `createdAt`, `organizationId`) VALUES
('1ad2c30e-e9cc-4fe0-84cc-e60ce5726330', '406e02a7-6797-40ee-9bfc-0c6fe5044564', 'Verified Employment Contract', 'Contracts', '1.2 MB', 'https://ik.imagekit.io/hcmkiaan/hcm/c66169a7-8a97-4273-9754-08f3a214195c/documents/verified_employment_contract_m9eV4PKtw.pdf', '2026-08-31', '2026-08-31 07:42:02.805', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('be95527d-2367-427d-b637-b7abef0afa23', '406e02a7-6797-40ee-9bfc-0c6fe5044564', 'Verified Employment Contract', 'Contracts', '1.2 MB', 'https://ik.imagekit.io/hcmkiaan/hcm/c66169a7-8a97-4273-9754-08f3a214195c/documents/verified_employment_contract_UmnPZlXt9.pdf', '2026-08-31', '2026-08-31 07:44:02.022', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('ce8d4cbd-ed4a-41cc-99e7-2f64f53e918c', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'DA.pdf', 'Contracts', '5.12 MB', 'https://ik.imagekit.io/hcmkiaan/hcm/documents/DA_ZbENQQQHM.pdf', '2026-09-01', '2026-09-01 11:10:52.144', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employeebenefit`
--

CREATE TABLE `employeebenefit` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `benefitPlanId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `enrollmentDate` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employeebenefit`
--

INSERT INTO `employeebenefit` (`id`, `employeeId`, `benefitPlanId`, `status`, `enrollmentDate`, `createdAt`, `updatedAt`) VALUES
('d38fbf00-b32a-4cda-9309-92cb7f7ba40a', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', '1aa32e5b-a8a2-4c00-8333-7045d08ad980', 'Active', NULL, '2026-09-02 05:23:27.529', '2026-09-02 05:23:27.529');

-- --------------------------------------------------------

--
-- Table structure for table `employeededuction`
--

CREATE TABLE `employeededuction` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deductionId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `customValue` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `effectiveDate` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employeededuction`
--

INSERT INTO `employeededuction` (`id`, `employeeId`, `deductionId`, `customValue`, `status`, `effectiveDate`, `createdAt`, `updatedAt`) VALUES
('9a009732-8f85-4320-9a21-79182b8f12b5', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'f0e84bfc-6465-45ba-a265-3cd56a68ece6', '10', 'Active', '2026-09-02 05:23:27.561', '2026-09-02 05:23:27.562', '2026-09-02 05:23:27.562');

-- --------------------------------------------------------

--
-- Table structure for table `employeeprofile`
--

CREATE TABLE `employeeprofile` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `fullName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` datetime(3) DEFAULT NULL,
  `gender` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bloodGroup` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `joiningDate` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `employmentType` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Full-time',
  `avatarUrl` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `bio` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `language` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'English (US)',
  `timezone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'UTC+00:00 (London)',
  `dateFormat` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'MM/DD/YYYY',
  `emailNotif` tinyint(1) NOT NULL DEFAULT '1',
  `pushNotif` tinyint(1) NOT NULL DEFAULT '1',
  `weeklySummary` tinyint(1) NOT NULL DEFAULT '1',
  `emergencyName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergencyPhone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergencyRelation` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `departmentId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `managerId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `applicationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `probationStart` datetime(3) DEFAULT NULL,
  `probationEnd` datetime(3) DEFAULT NULL,
  `probationReviewDate` datetime(3) DEFAULT NULL,
  `probationExtension` int DEFAULT NULL,
  `confirmationDate` datetime(3) DEFAULT NULL,
  `probationStatus` enum('UNDER_PROBATION','EXTENDED','CONFIRMED','REJECTED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'UNDER_PROBATION',
  `lifecycleStatus` enum('APPLIED','SHORTLISTED','INTERVIEW','OFFERED','OFFER_ACCEPTED','ONBOARDING','ACTIVE','PROBATION','CONFIRMED','ON_NOTICE','EXIT_CLEARANCE','RESIGNED','TERMINATED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'ACTIVE',
  `shiftId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `overtimePolicyId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `salaryType` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Monthly',
  `hourlyRate` double DEFAULT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employeeprofile`
--

INSERT INTO `employeeprofile` (`id`, `userId`, `employeeId`, `fullName`, `phone`, `dob`, `gender`, `bloodGroup`, `address`, `joiningDate`, `employmentType`, `avatarUrl`, `bio`, `language`, `timezone`, `dateFormat`, `emailNotif`, `pushNotif`, `weeklySummary`, `emergencyName`, `emergencyPhone`, `emergencyRelation`, `departmentId`, `managerId`, `applicationId`, `probationStart`, `probationEnd`, `probationReviewDate`, `probationExtension`, `confirmationDate`, `probationStatus`, `lifecycleStatus`, `shiftId`, `overtimePolicyId`, `salaryType`, `hourlyRate`, `organizationId`) VALUES
('1e04bf61-5c8d-4b0a-8725-2a8fbad81438', '4d7fe6b4-6125-4c9d-9e93-7812ae4b490a', 'EMP-001', 'Test Admin', NULL, NULL, NULL, NULL, 'United States', '2026-11-19 05:40:49.346', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '1c8d062c-8f84-4620-9ca7-7298f56263c6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('23ce9ded-55f3-4247-b5ec-c4bc8e4ac766', '930fc794-bd07-4be0-ae75-06a22d3d33bf', 'EMP-001', 'test registration', NULL, NULL, NULL, NULL, 'United States', '2026-11-19 11:50:54.307', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '4b12373b-6711-42ae-bba7-6eb14fa7892a', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('32b4d8b3-7ac2-4209-96c4-e9c41fc9f632', '54a85c43-e6c3-49b1-897f-f531058be717', 'EMP-009', 'szdfgvhb', '1234567876', NULL, NULL, NULL, 'htgfv', '2026-09-02 00:00:00.000', 'Intern', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '894e0032-238e-4885-8579-973358cff2ee', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'c66169a7-8a97-4273-9754-08f3a214195c'),
('37a99604-1c89-45ed-af42-d86898aac1a3', 'f2cd7c13-e81a-4fe6-a35a-18c52c8bea57', 'EMP-014', 'test23', '6784515188', NULL, NULL, NULL, 'test drive waycumming', '2026-10-30 00:00:00.000', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, 'd46a3ad9-f059-414a-b2cf-06fdd6cc4f64', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'c66169a7-8a97-4273-9754-08f3a214195c'),
('399b7884-90eb-4568-a400-8e546652a402', '82849783-af0f-4129-a9f9-f5edf0757024', 'EMP-001', 'david', NULL, NULL, NULL, NULL, 'india', '2026-11-19 07:06:00.865', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '41617991-4df0-42ba-b9a8-d0ab01ac4b03', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('3af9e973-c636-4cf4-bcb8-1f435f9c4581', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'EMP-11361', 'candidate', NULL, NULL, NULL, NULL, NULL, '2026-08-04 11:22:17.289', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('5801d9e5-7917-41b3-b1e0-da452555f159', '32868057-bf62-4dcf-ae49-dccef6fce39c', 'EMP-016', 'jone', '7896541236', NULL, NULL, NULL, 'indore', '2026-11-27 00:00:00.000', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, 'd46a3ad9-f059-414a-b2cf-06fdd6cc4f64', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'c66169a7-8a97-4273-9754-08f3a214195c'),
('5830b3e8-386f-41c2-826d-c238d42ed23c', '3a3fea8d-dc61-4cb8-be2b-b2eac76bb136', 'EMP-002', 'oneemp', '7894561231', NULL, NULL, NULL, 'dasfasdf', '2026-09-18 00:00:00.000', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '74059d68-0032-4d6b-8a24-0ebde9fca95c', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('58f0e9d5-9de9-4728-8b23-5066413537f5', 'ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'EMP-003', 'new hr', '7894561231', NULL, NULL, NULL, 'h', '2026-09-18 00:00:00.000', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '74059d68-0032-4d6b-8a24-0ebde9fca95c', '73117f5b-fb59-4042-8351-5f7c7e96f871', NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('6f94b248-c529-4a70-9f7a-bf92acfd9d4a', '64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'MGR-3601', 'SUPERADMIN', NULL, NULL, NULL, NULL, NULL, '2026-08-05 08:59:29.567', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('73117f5b-fb59-4042-8351-5f7c7e96f871', '33e794a3-9104-4f1c-9eaa-d1b07704f401', 'EMP-005', 'mango', '7894561324', NULL, NULL, NULL, 'sa', '2026-09-18 00:00:00.000', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '74059d68-0032-4d6b-8a24-0ebde9fca95c', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('7b3b197b-158a-4035-8631-a6a212fa0d16', '406e02a7-6797-40ee-9bfc-0c6fe5044564', 'EMP-16538', 'Dolly Chaiwala', '9895623036', NULL, NULL, NULL, '365. rkjshd', '2026-08-19 06:59:57.235', 'Full-time', 'https://res.cloudinary.com/lojyivli/image/upload/v1788162695/hcm/c66169a7-8a97-4273-9754-08f3a214195c/avatars/test_avatar.png', NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '894e0032-238e-4885-8579-973358cff2ee', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('80a8a1bf-8224-48d5-b0f1-db9140b5ed79', '919bf799-7654-424d-b92e-dd29c33f83a4', 'EMP-0005', 'John Doe', '7895451548', NULL, 'Male', 'O-', 'Not Provided', '2026-08-20 00:00:00.000', 'Full-time', 'https://res.cloudinary.com/lojyivli/image/upload/v1790593388/hcm/avatars/le4f9o9p9rhvzulpujvd.jpg', NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, '7895320', '', '', NULL, 'fb15da07-0f1f-4377-ad7f-cbb97848951c', NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ON_NOTICE', NULL, NULL, 'Monthly', NULL, NULL),
('8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'EMP-78211', 'newcandi', '', NULL, 'Male', 'O-', '', '2026-09-18 00:00:00.000', 'Candidate', 'https://res.cloudinary.com/lojyivli/image/upload/v1789710899/hcm/avatars/kkoew8xb69amm4mn6767.jpg', NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, '', '', '', NULL, '73117f5b-fb59-4042-8351-5f7c7e96f871', NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('9daa22f8-6988-4b49-a09a-f0599d9cdd98', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'EMP-5556', 'candidate indore ', '', NULL, NULL, NULL, '', '2026-09-17 09:19:19.097', 'Candidate', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('ae2400b3-6815-43ff-880b-2a817b379abd', '94d76ccb-bbfb-49d4-b8e8-c89507496bd8', 'EMP-7287', 'Prashant', NULL, NULL, NULL, NULL, NULL, '2026-11-06 08:22:38.100', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, '308fc17a-8051-497d-950b-da04c56e8faf'),
('c2f3f57c-a26b-46e1-8228-4f5ccad4fe1a', '121a90fd-f7db-4f72-8cd3-f3e6dbd1c189', 'EMP-010', 'testing', '7894561234', NULL, NULL, NULL, 'adsklfj', '2026-09-17 00:00:00.000', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '894e0032-238e-4885-8579-973358cff2ee', 'd957725e-7699-4ff8-89eb-2112caac3a0e', NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'c66169a7-8a97-4273-9754-08f3a214195c'),
('cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'EMP-002', 'Sarah Connor', '+1 555-0102', NULL, NULL, NULL, '88 Cyberdyne Road, LA', '2026-08-04 10:33:49.118', 'Full-time', 'https://i.pravatar.cc/150?u=sarah', NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '7e06f79b-1cb3-4129-84d5-fb63564a002c', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('d19f52d9-0e24-4cf2-bbc3-f9b5041d5129', 'eb54fe1c-7503-476a-a299-8f9235158a5e', 'EMP-015', 'abc', '7896541236', NULL, NULL, NULL, 'indore', '2026-11-27 00:00:00.000', 'Contract', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, 'd46a3ad9-f059-414a-b2cf-06fdd6cc4f64', 'e31b711d-d1fd-4fb3-8db1-ed2acae446e7', NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'c66169a7-8a97-4273-9754-08f3a214195c'),
('d4c71451-5693-47e5-b26a-71924c355885', 'b6327d4c-72c6-4894-bc01-b93d81d49e8e', 'EMP-001', 'Harsh Jain', NULL, NULL, NULL, NULL, 'United States', '2026-11-19 06:12:07.065', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '5fd99e5c-6e95-4fbe-a728-a103a679cae7', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('d6ee3a2d-d3c3-4086-b541-807706950c29', '8070572e-723c-46b2-a17a-10825a1bb7a5', 'EMP-001', 'Param', NULL, NULL, NULL, NULL, 'United States', '2026-11-02 17:26:19.825', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '958e8040-de4f-4387-8139-8641d3915aae', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('d957725e-7699-4ff8-89eb-2112caac3a0e', '8538faa7-cca4-44ab-b977-727323180c29', 'EMP-008', 'qwert', '7895456235', NULL, NULL, NULL, 'jhgf', '2026-09-01 00:00:00.000', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '894e0032-238e-4885-8579-973358cff2ee', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'c66169a7-8a97-4273-9754-08f3a214195c'),
('e1985c82-49c1-4659-a689-e9f4ca1cd67b', 'fbdbbf93-2c40-4279-8d83-a6f68d457c9e', 'EMP-001', 'test12', NULL, NULL, NULL, NULL, 'United States', '2026-11-17 13:14:50.908', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '01e2faad-dce4-46bb-8f2c-e46240fca4cb', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('e31b711d-d1fd-4fb3-8db1-ed2acae446e7', '9235a26d-cd0e-4e54-8fc5-a9ea27068aa6', 'EMP-012', 'onehr', '1234567897', NULL, NULL, NULL, 'ajaj', '2026-09-18 00:00:00.000', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, 'd46a3ad9-f059-414a-b2cf-06fdd6cc4f64', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, 'c66169a7-8a97-4273-9754-08f3a214195c'),
('e85f05fd-7d93-45aa-a10a-adc2654d15e4', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'EMP-0002', 'Demo', '', '1985-06-15 00:00:00.000', 'Male', NULL, '123 Enterprise Drive', '2026-08-20 16:35:31.852', 'Full-time', NULL, 'System Administrator overseeing core infrastructure and security protocols.', 'English (US)', 'UTC-08:00 (Pacific)', 'MM/DD/YYYY', 1, 0, 1, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('ecb9b6fd-7c76-456b-b440-60032af45589', '9a378bd7-ac0f-426a-8171-365f461625fc', 'EMP-001', 'tech', NULL, NULL, NULL, NULL, 'United States', '2026-09-17 11:49:13.163', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '74059d68-0032-4d6b-8a24-0ebde9fca95c', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('fb15da07-0f1f-4377-ad7f-cbb97848951c', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'EMP-0004', 'Team Manager', NULL, NULL, NULL, NULL, NULL, '2026-08-20 16:35:41.945', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL),
('fb973105-e296-4e8c-a5d2-95419ec4cc1b', '34192d9f-250d-449b-99a0-4fe5d86420c2', 'EMP-001', 'EvgaUSA-UAT', NULL, NULL, NULL, NULL, 'United States', '2026-11-23 17:51:37.566', 'Full-time', NULL, NULL, 'English (US)', 'UTC+00:00 (London)', 'MM/DD/YYYY', 1, 1, 1, NULL, NULL, NULL, '75f93559-a91a-4b67-8249-3d11e2901d3b', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UNDER_PROBATION', 'ACTIVE', NULL, NULL, 'Monthly', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employeesalarycomponent`
--

CREATE TABLE `employeesalarycomponent` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `componentId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `customValue` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `effectiveDate` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employeeskill`
--

CREATE TABLE `employeeskill` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `level` int NOT NULL DEFAULT '0',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employeeskill`
--

INSERT INTO `employeeskill` (`id`, `employeeId`, `name`, `level`, `createdAt`, `updatedAt`) VALUES
('02f131c0-11f7-4ef5-a97b-946d28cf0dde', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'React & Frontend Systems', 85, '2026-09-03 09:00:17.570', '2026-09-03 09:00:17.570'),
('0d0b85b1-e979-4d26-a395-73d922d141f6', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'Node.js & Backend Architecture', 80, '2026-09-28 11:01:00.605', '2026-09-28 11:01:00.605'),
('117e5e3a-f6e5-42d7-bbc9-7d2e11cf7ff3', '5830b3e8-386f-41c2-826d-c238d42ed23c', 'Node.js & Backend Architecture', 80, '2026-09-18 04:54:53.487', '2026-09-18 04:54:53.487'),
('20811929-2d07-460a-b622-dc9bad7e9ff4', 'e85f05fd-7d93-45aa-a10a-adc2654d15e4', 'React & Frontend Systems', 85, '2026-11-10 18:38:43.372', '2026-11-10 18:38:43.372'),
('20dfc4de-1bc7-4f7e-805a-385b0452f13d', '5830b3e8-386f-41c2-826d-c238d42ed23c', 'React & Frontend Systems', 85, '2026-09-18 04:54:53.487', '2026-09-18 04:54:53.487'),
('2108d99d-587a-49fc-a1dd-44ba99c1eae3', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'Database Optimization & SQL', 75, '2026-09-03 09:00:17.570', '2026-09-03 09:00:17.570'),
('39932316-d735-4190-be5c-feee6f41c88c', '8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', 'React & Frontend Systems', 85, '2026-09-18 05:23:07.208', '2026-09-18 05:23:07.208'),
('544ede10-d2c3-439d-aaa7-fac117e894df', '37a99604-1c89-45ed-af42-d86898aac1a3', 'React & Frontend Systems', 85, '2026-10-30 10:37:39.527', '2026-10-30 10:37:39.527'),
('54fea7f5-0196-4419-84a1-f321ac1d6367', 'e85f05fd-7d93-45aa-a10a-adc2654d15e4', 'Cloud & Infrastructure (AWS/Docker)', 70, '2026-11-10 18:38:43.372', '2026-11-10 18:38:43.372'),
('57ce041f-ce5a-467f-b11f-22cbe0c9b34d', '5830b3e8-386f-41c2-826d-c238d42ed23c', 'Cloud & Infrastructure (AWS/Docker)', 70, '2026-09-18 04:54:53.487', '2026-09-18 04:54:53.487'),
('5965a4c2-ff02-4b23-b7fe-773f7f2fcd2f', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'Cloud & Infrastructure (AWS/Docker)', 70, '2026-09-03 09:00:17.570', '2026-09-03 09:00:17.570'),
('6498dfb2-98e1-42ae-8277-9715d0f6fb10', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'Cloud & Infrastructure (AWS/Docker)', 70, '2026-09-09 19:30:24.498', '2026-09-09 19:30:24.498'),
('75cdbe40-1175-4d5c-a209-90ad0718b418', 'e85f05fd-7d93-45aa-a10a-adc2654d15e4', 'Database Optimization & SQL', 75, '2026-11-10 18:38:43.372', '2026-11-10 18:38:43.372'),
('7d7d76ec-d117-48c3-9866-ea614c5aeb2a', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'Database Optimization & SQL', 75, '2026-09-28 11:01:00.605', '2026-09-28 11:01:00.605'),
('7e86cfc4-ec93-42db-a51f-d14e9133c042', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'Node.js & Backend Architecture', 80, '2026-09-09 19:30:24.498', '2026-09-09 19:30:24.498'),
('930dca8f-a62d-4cdc-861e-29524d1be8ad', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'Database Optimization & SQL', 75, '2026-09-09 19:30:24.498', '2026-09-09 19:30:24.498'),
('aeb33707-dcac-4960-89a6-5a3789c14535', '37a99604-1c89-45ed-af42-d86898aac1a3', 'Database Optimization & SQL', 75, '2026-10-30 10:37:39.527', '2026-10-30 10:37:39.527'),
('b302a087-c21d-4fab-8349-d768f88afcd8', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'React & Frontend Systems', 85, '2026-09-28 11:01:00.605', '2026-09-28 11:01:00.605'),
('b6d269a1-007c-4d32-9015-3dbb29ca2674', '8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', 'Database Optimization & SQL', 75, '2026-09-18 05:23:07.208', '2026-09-18 05:23:07.208'),
('c367f828-9808-482c-82f8-ac5068accc26', 'e85f05fd-7d93-45aa-a10a-adc2654d15e4', 'Node.js & Backend Architecture', 80, '2026-11-10 18:38:43.372', '2026-11-10 18:38:43.372'),
('d3acbe80-c543-4763-a687-ba29908c5816', '8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', 'Node.js & Backend Architecture', 80, '2026-09-18 05:23:07.208', '2026-09-18 05:23:07.208'),
('d42610a3-c7ce-44b0-9b33-0cf4c75846dc', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'React & Frontend Systems', 85, '2026-09-09 19:30:24.498', '2026-09-09 19:30:24.498'),
('d653f2f6-fc52-44be-a644-dd97ec06744a', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'Node.js & Backend Architecture', 80, '2026-09-03 09:00:17.570', '2026-09-03 09:00:17.570'),
('e18d1c6a-3cab-40e0-966c-edaf1b260248', '37a99604-1c89-45ed-af42-d86898aac1a3', 'Cloud & Infrastructure (AWS/Docker)', 70, '2026-10-30 10:37:39.527', '2026-10-30 10:37:39.527'),
('e675548a-88fd-49cf-aef4-9480564b4c09', '37a99604-1c89-45ed-af42-d86898aac1a3', 'Node.js & Backend Architecture', 80, '2026-10-30 10:37:39.527', '2026-10-30 10:37:39.527'),
('eecc9090-9909-4fb0-9d15-c33c3195ffed', '8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', 'Cloud & Infrastructure (AWS/Docker)', 70, '2026-09-18 05:23:07.208', '2026-09-18 05:23:07.208'),
('fc870381-73a0-47ba-b843-966475425461', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'Cloud & Infrastructure (AWS/Docker)', 70, '2026-09-28 11:01:00.605', '2026-09-28 11:01:00.605'),
('ffd228e4-99da-4078-9b14-0b97b7283b6a', '5830b3e8-386f-41c2-826d-c238d42ed23c', 'Database Optimization & SQL', 75, '2026-09-18 04:54:53.487', '2026-09-18 04:54:53.487');

-- --------------------------------------------------------

--
-- Table structure for table `exitlifecycle`
--

CREATE TABLE `exitlifecycle` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `applicationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `exitType` enum('RESIGNATION','TERMINATION','RETIREMENT','DEATH') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'RESIGNATION',
  `status` enum('PENDING_MANAGER_APPROVAL','PENDING_HR_APPROVAL','APPROVED','REJECTED_BY_MANAGER','REJECTED_BY_HR','EMPLOYEE_RELIEVED','INITIATED','CLEARANCE_IN_PROGRESS','COMPLETED','CANCELLED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INITIATED',
  `submissionDate` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `lastWorkingDay` datetime(3) NOT NULL,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `itClearance` tinyint(1) NOT NULL DEFAULT '0',
  `financeClearance` tinyint(1) NOT NULL DEFAULT '0',
  `hrClearance` tinyint(1) NOT NULL DEFAULT '0',
  `exitInterviewFeedback` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `exitInterviewRating` int DEFAULT NULL,
  `managerId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `managerComment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `managerDecisionDate` datetime(3) DEFAULT NULL,
  `hrId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hrComment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `hrDecisionDate` datetime(3) DEFAULT NULL,
  `attachmentUrl` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `finalLastWorkingDay` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `exitlifecycle`
--

INSERT INTO `exitlifecycle` (`id`, `applicationId`, `employeeId`, `exitType`, `status`, `submissionDate`, `lastWorkingDay`, `reason`, `itClearance`, `financeClearance`, `hrClearance`, `exitInterviewFeedback`, `exitInterviewRating`, `managerId`, `managerComment`, `managerDecisionDate`, `hrId`, `hrComment`, `hrDecisionDate`, `attachmentUrl`, `finalLastWorkingDay`, `createdAt`, `updatedAt`) VALUES
('f1111fd5-00bd-4a00-bde9-e9eb52bea436', NULL, '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'RESIGNATION', 'PENDING_MANAGER_APPROVAL', '2026-09-01 11:52:41.385', '2026-09-30 00:00:00.000', 'nhi krna hai kam bhai ', 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-09-01 11:52:41.385', '2026-09-01 11:52:41.385');

-- --------------------------------------------------------

--
-- Table structure for table `generatedreport`
--

CREATE TABLE `generatedreport` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdByUserId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modules` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `format` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `department` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `period` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Generated',
  `fileSize` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `filePath` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `reportConfig` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `generatedreport`
--

INSERT INTO `generatedreport` (`id`, `organizationId`, `createdByUserId`, `title`, `category`, `modules`, `format`, `department`, `period`, `status`, `fileSize`, `filePath`, `reportConfig`, `createdAt`, `updatedAt`) VALUES
('1b2e8bc5-c637-46ff-84a0-779be3a82de0', 'c66169a7-8a97-4273-9754-08f3a214195c', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'Workforce Analytics Report - Oct 2026', 'Workforce Analytics', '[\"Workforce Analytics\"]', 'Executive Summary & Visual Tables', 'All Departments', 'Current Active Cycle (All-Time)', 'Generated', '1.6 MB', NULL, NULL, '2026-10-30 11:06:12.487', '2026-10-30 11:06:12.487'),
('1fa9fd77-d93a-479a-930f-0cbb21dd0304', 'c66169a7-8a97-4273-9754-08f3a214195c', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'Workforce Analytics Report - Oct 2026', 'Workforce Analytics', '[\"Workforce Analytics\",\"AI Insights\"]', 'Executive Summary & Visual Tables', 'All Departments', 'Current Active Cycle (All-Time)', 'Generated', '2.0 MB', NULL, NULL, '2026-10-30 11:07:04.848', '2026-10-30 11:07:04.848');

-- --------------------------------------------------------

--
-- Table structure for table `globalsettings`
--

CREATE TABLE `globalsettings` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'global-settings',
  `defaultCurrency` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `defaultPhoneCountry` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '+1',
  `dateFormat` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'DD/MM/YYYY',
  `platformMode` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Production',
  `maxOrgs` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Unlimited',
  `defaultTimezone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UTC+00:00 (London)',
  `masterCurrency` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD ($) - US Dollar',
  `globalMFA` tinyint(1) NOT NULL DEFAULT '1',
  `auditLogRetention` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '90 Days',
  `failedLoginAttempts` int NOT NULL DEFAULT '5',
  `ipWhitelisting` tinyint(1) NOT NULL DEFAULT '0',
  `basePricePerUser` double NOT NULL DEFAULT '8',
  `freeTrialDays` int NOT NULL DEFAULT '14',
  `gracePeriodDays` int NOT NULL DEFAULT '7',
  `invoiceInterval` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Monthly',
  `primaryModel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Google Gemini 1.5 Pro',
  `resumeScanAutoRank` tinyint(1) NOT NULL DEFAULT '1',
  `matchingThreshold` int NOT NULL DEFAULT '75',
  `apiRateLimit` int NOT NULL DEFAULT '1200',
  `reimbursementManagerApproval` tinyint(1) NOT NULL DEFAULT '1',
  `reimbursementFinalApprovalRole` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ADMIN',
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `globalsettings`
--

INSERT INTO `globalsettings` (`id`, `defaultCurrency`, `defaultPhoneCountry`, `dateFormat`, `platformMode`, `maxOrgs`, `defaultTimezone`, `masterCurrency`, `globalMFA`, `auditLogRetention`, `failedLoginAttempts`, `ipWhitelisting`, `basePricePerUser`, `freeTrialDays`, `gracePeriodDays`, `invoiceInterval`, `primaryModel`, `resumeScanAutoRank`, `matchingThreshold`, `apiRateLimit`, `reimbursementManagerApproval`, `reimbursementFinalApprovalRole`, `updatedAt`) VALUES
('global-settings', 'USD ($) - US Dollar', '+1', 'DD/MM/YYYY', 'Maintenance', 'Unlimited', 'UTC+00:00 (London)', 'USD ($) - US Dollar', 1, '90 Days', 5, 0, 8, 14, 7, 'Monthly', 'Google Gemini 1.5 Pro', 1, 75, 1200, 1, 'ADMIN', '2026-09-01 10:20:16.333');

-- --------------------------------------------------------

--
-- Table structure for table `googledriveintegration`
--

CREATE TABLE `googledriveintegration` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `accessToken` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `refreshToken` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `expiryDate` bigint DEFAULT NULL,
  `accountEmail` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `accountName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `folderId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `isConnected` tinyint(1) NOT NULL DEFAULT '0',
  `connectedAt` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `holiday`
--

CREATE TABLE `holiday` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `calendarId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('PUBLIC','COMPANY','REGIONAL','OPTIONAL') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PUBLIC',
  `region` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Upcoming',
  `repeat` tinyint(1) NOT NULL DEFAULT '0',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `holiday`
--

INSERT INTO `holiday` (`id`, `calendarId`, `name`, `date`, `type`, `region`, `status`, `repeat`, `description`, `createdAt`, `updatedAt`) VALUES
('77e82b14-343a-48ea-83ec-71c0ab77482e', NULL, 'Krishna Janmastmani', '2026-09-04', 'PUBLIC', 'All Regions', 'Upcoming', 1, NULL, '2026-09-01 10:21:51.071', '2026-09-01 10:21:51.071');

-- --------------------------------------------------------

--
-- Table structure for table `integration`
--

CREATE TABLE `integration` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Disconnected',
  `health` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '-',
  `sync` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Manual',
  `icon` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `interview`
--

CREATE TABLE `interview` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `applicationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `interviewerId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `dateTime` datetime(3) NOT NULL,
  `meetingLink` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `feedback` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `rating` int DEFAULT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Scheduled',
  `round` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Video Call',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice`
--

CREATE TABLE `invoice` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `amount` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '$0.00',
  `method` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Visa •••• 4242',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Paid',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoice`
--

INSERT INTO `invoice` (`id`, `date`, `amount`, `method`, `status`, `createdAt`, `updatedAt`, `organizationId`) VALUES
('006d5489-c9dd-48d1-80e8-367c1dfad424', '2026-10-01 00:00:00.000', '$4,280.00', 'Visa •••• 4242', 'Paid', '2026-11-19 06:12:29.339', '2026-11-19 06:12:29.339', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf'),
('00eb4476-26d8-4dcc-b7f0-da261b6b63ce', '2026-10-01 00:00:00.000', '$4,280.00', 'Visa •••• 4242', 'Paid', '2026-11-23 17:52:47.688', '2026-11-23 17:52:47.688', '40cd6be6-6378-428d-9f12-721eaae8826a'),
('0357f7a3-53e9-4760-8046-723cb238b370', '2026-10-01 00:00:00.000', '4,280.00', 'Visa •••• 4242', 'Paid', '2026-08-05 10:56:50.284', '2026-08-05 10:56:50.284', NULL),
('09360543-6603-4939-b5e4-53c7e8250033', '2026-08-01 00:00:00.000', '$4,200.00', 'Visa •••• 4242', 'Paid', '2026-09-17 11:50:41.422', '2026-09-17 11:50:41.422', 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('0e51e396-896a-4d32-b475-0a8186212af2', '2026-09-01 00:00:00.000', '$4,280.00', 'Visa •••• 4242', 'Paid', '2026-11-19 06:12:29.339', '2026-11-19 06:12:29.339', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf'),
('22efb725-2434-4f25-93fb-ed7a735f71b2', '2026-08-01 00:00:00.000', '4,200.00', 'Visa •••• 4242', 'Paid', '2026-08-05 10:56:50.284', '2026-08-05 10:56:50.284', NULL),
('2a7060db-7bd8-4f8f-9c3d-d942ba5fb1d3', '2026-07-01 00:00:00.000', '4,200.00', 'Visa •••• 4242', 'Refunded', '2026-08-05 10:56:50.284', '2026-08-05 10:56:50.284', NULL),
('34ac83f2-11ba-4b17-9504-00474529f88d', '2026-09-01 00:00:00.000', '4,280.00', 'Visa •••• 4242', 'Paid', '2026-08-05 10:56:50.284', '2026-08-05 10:56:50.284', NULL),
('38629a79-ee50-43f1-8705-f4eb91d5857f', '2026-07-01 00:00:00.000', '$4,200.00', 'Visa •••• 4242', 'Refunded', '2026-11-19 06:12:29.339', '2026-11-19 06:12:29.339', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf'),
('3bb677ca-0261-44c5-ad41-0f93d443a1f8', '2026-09-01 00:00:00.000', '$4,280.00', 'Visa •••• 4242', 'Paid', '2026-09-09 19:24:37.178', '2026-09-09 19:24:37.178', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('3e411079-e931-456c-b915-17db9e200293', '2026-10-01 00:00:00.000', '$4,280.00', 'Visa •••• 4242', 'Paid', '2026-09-17 11:50:41.422', '2026-09-17 11:50:41.422', 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('3eec29c9-d193-4d30-8f13-a96084d11575', '2026-08-01 00:00:00.000', '$4,200.00', 'Visa •••• 4242', 'Paid', '2026-09-09 19:24:37.178', '2026-09-09 19:24:37.178', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('3f510d08-a969-4e62-8d71-fe0fbfb7c587', '2026-07-01 00:00:00.000', '$4,200.00', 'Visa •••• 4242', 'Refunded', '2026-11-23 17:52:47.688', '2026-11-23 17:52:47.688', '40cd6be6-6378-428d-9f12-721eaae8826a'),
('5ad17d67-e651-4694-bac1-3649d407ad7b', '2026-08-01 00:00:00.000', '$4,200.00', 'Visa •••• 4242', 'Paid', '2026-11-23 17:52:47.688', '2026-11-23 17:52:47.688', '40cd6be6-6378-428d-9f12-721eaae8826a'),
('7068b6b0-de2f-4e9e-99e4-9c8e38aceceb', '2026-07-01 00:00:00.000', '$4,200.00', 'Visa •••• 4242', 'Refunded', '2026-09-17 11:50:41.422', '2026-09-17 11:50:41.422', 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('ba53199f-5617-4611-935f-e59a76d4d1ac', '2026-10-01 00:00:00.000', '$4,280.00', 'Visa •••• 4242', 'Paid', '2026-09-09 19:24:37.178', '2026-09-09 19:24:37.178', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('c2f5b636-b034-4524-93f0-d861cfe2122c', '2026-08-01 00:00:00.000', '$4,200.00', 'Visa •••• 4242', 'Paid', '2026-11-19 06:12:29.339', '2026-11-19 06:12:29.339', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf'),
('ca1806a3-647e-48c2-91aa-1a30c5395812', '2026-07-01 00:00:00.000', '$4,200.00', 'Visa •••• 4242', 'Refunded', '2026-09-09 19:24:37.178', '2026-09-09 19:24:37.178', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('ec1975de-1653-4f6a-950f-369aba82b350', '2026-09-01 00:00:00.000', '$4,280.00', 'Visa •••• 4242', 'Paid', '2026-09-17 11:50:41.422', '2026-09-17 11:50:41.422', 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('fce29515-0b08-4eb4-902d-239ff4e0204c', '2026-09-01 00:00:00.000', '$4,280.00', 'Visa •••• 4242', 'Paid', '2026-11-23 17:52:47.688', '2026-11-23 17:52:47.688', '40cd6be6-6378-428d-9f12-721eaae8826a');

-- --------------------------------------------------------

--
-- Table structure for table `jobapplication`
--

CREATE TABLE `jobapplication` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `jobId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `candidateId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('APPLIED','SCREENING','SHORTLISTED','INTERVIEWING','OFFERED','HIRED','REJECTED','WITHDRAWN') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'APPLIED',
  `resumeUrl` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coverLetter` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `submittedAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `lifecycleStatus` enum('APPLIED','SHORTLISTED','INTERVIEW','OFFERED','OFFER_ACCEPTED','ONBOARDING','ACTIVE','PROBATION','CONFIRMED','ON_NOTICE','EXIT_CLEARANCE','RESIGNED','TERMINATED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'APPLIED'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobapplication`
--

INSERT INTO `jobapplication` (`id`, `jobId`, `candidateId`, `status`, `resumeUrl`, `coverLetter`, `submittedAt`, `lifecycleStatus`) VALUES
('69d640e1-fd61-47c4-ab4f-6ef840647816', '653df041-f34a-4c4f-99dc-e78822e355b0', '47136408-46d6-4532-be58-3e7043a58c41', 'APPLIED', NULL, NULL, '2026-09-28 11:01:26.256', 'APPLIED');

-- --------------------------------------------------------

--
-- Table structure for table `jobpost`
--

CREATE TABLE `jobpost` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `requirements` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `salaryRange` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jobType` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `experience` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `openings` int NOT NULL DEFAULT '1',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Published',
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobpost`
--

INSERT INTO `jobpost` (`id`, `title`, `department`, `description`, `requirements`, `salaryRange`, `location`, `jobType`, `experience`, `openings`, `status`, `isActive`, `createdAt`, `updatedAt`, `organizationId`) VALUES
('4d8eb22b-2d83-484e-bb4e-48fab834170d', 'android', 'Engineering', '', '', '652', 'Remote', 'Full Time', '1-3 Years', 1, 'Published', 1, '2026-09-18 05:27:58.864', '2026-09-18 05:27:58.864', 'f50274d6-9d24-4a2c-a57a-54e450c7f520'),
('653df041-f34a-4c4f-99dc-e78822e355b0', 'DemoOne', 'General', 'Auto-generated job post for manual candidate addition.', '', NULL, NULL, NULL, NULL, 1, 'Published', 1, '2026-08-05 08:43:01.514', '2026-09-03 05:26:35.362', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('8871f32b-eea5-478e-bc64-54b347d7061c', 'Data Scientist', 'Engineering', 'Role Overview:\nWe are actively seeking a talented Data Scientist to join our Engineering team on a Full Time basis. In this role, you will collaborate across multidisciplinary groups to deliver high-impact results, solve complex challenges, and contribute to our strategic roadmap with emphasis on experience in data analysis SQL.\n\nKey Responsibilities:\n• Lead and execute key initiatives aligned with the Engineering department goals.\n• Collaborate closely with cross-functional stakeholders and leadership.\n• Design, implement, and optimize workflows for maximum scalability and output.\n• Champion industry best practices, quality standards, and continuous improvements.\n\nRequirements & Qualifications:\n• Demonstrated background in a similar capacity (3-5 Years).\n• Strong problem-solving, analytical, and interpersonal communication skills.\n• Proficiency in relevant modern frameworks, workflows, and industry standards.\n• Ability to thrive in a fast-paced, collaborative team environment.', 'experience in data analysis SQL', '50000', 'remote', 'Full Time', '3-5 Years', 1, 'Published', 1, '2026-11-25 20:56:30.599', '2026-11-25 20:56:30.599', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('b15fd604-94ca-4133-9887-9cf73544dcba', 'Team Lead', 'General', 'Auto-generated job post for manual candidate addition.', '', NULL, NULL, NULL, NULL, 1, 'Published', 1, '2026-08-05 08:40:10.017', '2026-09-03 05:26:35.362', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('ba3f7b8d-e82e-49bb-afa8-bd74e8135c52', 'senir job portel', 'Engineering', 'Position description not specified.', 'node js\n', 'eg kuud ', 'mumbai ', 'Contract', '8+ Years', 1, 'Published', 1, '2026-08-04 11:32:25.280', '2026-09-03 05:26:35.362', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('f546114d-6c8a-47df-968c-d7dbb99754ea', 'Test Job', NULL, 'Test description', 'Test requirements', NULL, NULL, NULL, NULL, 1, 'Published', 1, '2026-09-18 06:40:58.407', '2026-09-18 06:40:58.407', 'b94eac01-9b0f-465c-af7f-34af6f5f28db');

-- --------------------------------------------------------

--
-- Table structure for table `leavepolicy`
--

CREATE TABLE `leavepolicy` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `isPaid` tinyint(1) NOT NULL DEFAULT '1',
  `yearlyAllowance` int NOT NULL DEFAULT '0',
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leavepolicy`
--

INSERT INTO `leavepolicy` (`id`, `name`, `isPaid`, `yearlyAllowance`, `organizationId`, `createdAt`, `updatedAt`) VALUES
('066a6bfb-3f05-4ca9-b9c3-403b55742107', 'Maternity/Paternity Leave', 1, 90, 'c66169a7-8a97-4273-9754-08f3a214195c', '2026-09-03 09:00:03.223', '2026-09-03 09:00:03.223'),
('a8239155-6598-4b17-8437-dff3edaf4592', 'Sick Leave', 1, 12, 'c66169a7-8a97-4273-9754-08f3a214195c', '2026-09-03 09:00:03.223', '2026-09-03 09:00:03.223'),
('b5750dc9-db4f-44d5-8cf0-7a471ce7cd94', 'Annual Leave', 1, 18, 'c66169a7-8a97-4273-9754-08f3a214195c', '2026-09-03 09:00:03.223', '2026-09-03 09:00:03.223'),
('f1815b47-20d8-452f-897d-d0fd27d31f45', 'Unpaid Leave', 0, 0, 'c66169a7-8a97-4273-9754-08f3a214195c', '2026-09-03 09:00:03.223', '2026-09-03 09:00:03.223'),
('f4136fec-befd-45b8-95bd-84a75b7f3d8f', 'Casual Leave', 1, 6, 'c66169a7-8a97-4273-9754-08f3a214195c', '2026-09-03 09:00:03.223', '2026-09-03 09:00:03.223');

-- --------------------------------------------------------

--
-- Table structure for table `leaverequest`
--

CREATE TABLE `leaverequest` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `leaveType` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `startDate` date NOT NULL,
  `endDate` date NOT NULL,
  `totalDays` int NOT NULL,
  `reason` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('PENDING','MANAGER_APPROVED','APPROVED','REJECTED','CANCELLED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `managerComment` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergencyContact` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `attachmentName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attachmentUrl` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leaverequest`
--

INSERT INTO `leaverequest` (`id`, `userId`, `leaveType`, `startDate`, `endDate`, `totalDays`, `reason`, `status`, `managerComment`, `emergencyContact`, `createdAt`, `attachmentName`, `attachmentUrl`) VALUES
('30dac87b-5b36-4520-88a9-2f9e23c086e1', '919bf799-7654-424d-b92e-dd29c33f83a4', 'Casual Leave', '2026-09-02', '2026-09-03', 2, 'personal work at home', 'PENDING', NULL, '7899565655', '2026-09-02 05:16:27.379', 'Screenshot 2026-09-01 151230.png', 'https://ik.imagekit.io/hcmkiaan/hcm/leaves/Screenshot_2026-09-01_151230_jyIyqexkA.png'),
('cbb51be6-d12a-44d7-a10f-81fe915f6142', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'Sick Leave', '2026-09-20', '2026-09-22', 3, 'sdflkj', 'REJECTED', '', '6767688798', '2026-09-18 05:24:34.668', NULL, NULL),
('d414fcd5-3a5c-4980-b6e8-3cb5945a66c8', '8538faa7-cca4-44ab-b977-727323180c29', 'Sick Leave', '2026-09-02', '2026-09-03', 2, 'out of station', 'PENDING', NULL, NULL, '2026-09-01 11:16:15.276', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `notification`
--

CREATE TABLE `notification` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('INFO','SUCCESS','WARNING','ALERT') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'INFO',
  `isRead` tinyint(1) NOT NULL DEFAULT '0',
  `link` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `metadata` json DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ;

--
-- Dumping data for table `notification`
--

INSERT INTO `notification` (`id`, `userId`, `title`, `message`, `type`, `isRead`, `link`, `metadata`, `createdAt`, `updatedAt`, `organizationId`) VALUES
('003efbc7-327c-4704-b1b6-ab82d3b96258', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'Leave Approval Pending', 'John Doe requested 2 days of Casual Leave.', 'WARNING', 0, '/manager/leave', NULL, '2026-09-02 05:16:27.400', '2026-09-02 05:16:27.400', NULL),
('04213f9f-da1f-4c92-8113-1096635cd158', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'Shortlist Activation', 'You have been advanced to Screening/Shortlist for the Senior Frontend Developer.', 'SUCCESS', 1, '/candidate/notifications', NULL, '2026-08-10 10:04:09.374', '2026-09-03 08:45:16.184', NULL),
('09cd6c1d-bce0-4718-a2b8-69ece5ad184f', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'Interview Assignment', 'You have been assigned to conduct an interview for qwertyuio on 8/6/2026, 2:13:00 PM.', 'INFO', 1, '/employee/dashboard', NULL, '2026-08-05 08:43:38.961', '2026-09-01 11:23:04.510', NULL),
('0fb644d9-2f73-462e-a3cd-4b12a18ee6c8', '8538faa7-cca4-44ab-b977-727323180c29', 'Benefits Enrollment', 'test-Medical and Dental insurance  enrollment is now open.', 'INFO', 0, '/employee/benefits', NULL, '2026-11-03 13:15:30.050', '2026-11-03 13:15:30.050', NULL),
('12e14c56-a4b2-4287-a3c0-6a42dd5b5c86', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'Tactical Offer Payload', 'information tech has dispatched a formal career offer for the Team Lead role.', 'SUCCESS', 0, '/candidate/notifications', NULL, '2026-09-18 05:13:14.646', '2026-09-18 05:13:14.646', NULL),
('1ca25780-e30a-40b7-98fc-995248703354', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'Offer Accepted', 'newcandi accepted their offer. Ready for onboarding.', 'SUCCESS', 0, '/hr/onboarding', NULL, '2026-09-18 05:13:15.992', '2026-09-18 05:13:15.992', NULL),
('1d1f4fcf-f676-4a66-aead-65e2d02dcab4', '9235a26d-cd0e-4e54-8fc5-a9ea27068aa6', 'Offer Accepted', 'newcandi accepted their offer. Ready for onboarding.', 'SUCCESS', 0, '/hr/onboarding', NULL, '2026-09-18 05:13:15.980', '2026-09-18 05:13:15.980', NULL),
('1ee4247d-0a9a-4508-b507-05f588a41172', '121a90fd-f7db-4f72-8cd3-f3e6dbd1c189', 'Interview Assignment', 'You have been assigned to conduct an interview for candidate indore  on 9/17/2026, 10:00:00 AM.', 'INFO', 0, '/employee/dashboard', NULL, '2026-09-17 09:12:46.644', '2026-09-17 09:12:46.644', NULL),
('323b5c65-3d98-443f-addf-03560f634bf4', 'ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'Offer Accepted', 'newcandi accepted their offer. Ready for onboarding.', 'SUCCESS', 0, '/hr/onboarding', NULL, '2026-09-18 05:13:15.998', '2026-09-18 05:13:15.998', NULL),
('3a24281d-01f1-4792-9fbb-cf5cf85d42f3', '61de7fd2-016a-4bb6-a382-f43037e41307', 'Interview Confirmation', 'Interview scheduled with Sarah Connor tomorrow at 02:13 PM.', 'INFO', 0, '/candidate/interviews', NULL, '2026-08-05 08:43:38.954', '2026-08-05 08:43:38.954', NULL),
('3eb43902-fa97-4231-8c93-2ba596dcb247', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'Tactical Offer Payload', 'GlobalTech Solutions has dispatched a formal career offer for the Product Manager role.', 'SUCCESS', 0, '/candidate/notifications', NULL, '2026-09-17 09:15:54.438', '2026-09-17 09:15:54.438', NULL),
('52c18d77-1f84-4850-abaa-2df22eae454c', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'Leave Application Status', 'Your leave request has been rejected.', 'WARNING', 0, '/employee/leave', NULL, '2026-09-18 05:49:36.895', '2026-09-18 05:49:36.895', NULL),
('5c29acad-2356-4781-9cd3-66ba8fb83729', '919bf799-7654-424d-b92e-dd29c33f83a4', 'Benefits Enrollment', 'plan 1 enrollment is now open. Enrollment ends soon.', 'INFO', 1, '/employee/benefits', NULL, '2026-09-01 10:24:58.142', '2026-09-01 11:28:45.048', NULL),
('61f5fac3-747b-47bf-b55b-bc91b298a263', '61de7fd2-016a-4bb6-a382-f43037e41307', 'Shortlist Activation', 'You have been advanced to Screening/Shortlist for the DemoOne.', 'SUCCESS', 0, '/candidate/notifications', NULL, '2026-08-10 10:04:07.770', '2026-08-10 10:04:07.770', NULL),
('6d1e49c9-2f8c-4a1f-939f-9da4aaabf4bc', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'Interview Confirmation', 'Interview scheduled with oneemp tomorrow at 10:00 AM.', 'INFO', 0, '/candidate/interviews', NULL, '2026-09-18 05:10:42.197', '2026-09-18 05:10:42.197', NULL),
('72f643c5-7401-430f-be9f-7a8497e40815', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'Offer Accepted', 'newcandi accepted their offer. Ready for onboarding.', 'SUCCESS', 0, '/hr/onboarding', NULL, '2026-09-18 05:13:15.971', '2026-09-18 05:13:15.971', NULL),
('732b1414-53ce-4dc4-95c1-31b0cbfba7f0', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'Tactical Offer Payload', 'GlobalTech Solutions has dispatched a formal career offer for the Product Manager role.', 'SUCCESS', 0, '/candidate/notifications', NULL, '2026-09-17 09:15:53.861', '2026-09-17 09:15:53.861', NULL),
('7cbf87e8-09bd-4f62-8cb6-a21f72805f8f', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'Job Offer Extended', 'Congratulations! A formal offer has been extended for the role of Product Manager. Please review it in the Candidate Portal.', 'SUCCESS', 0, '/candidate/applications', NULL, '2026-09-17 09:16:45.241', '2026-09-17 09:16:45.241', NULL),
('7f8f5e39-c8d0-46b7-92f7-853f5b716f32', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'New Job Candidate', 'candidate@hcm.ai applied for DemoOne.', 'SUCCESS', 0, '/hr/candidates', NULL, '2026-09-03 05:57:51.476', '2026-09-03 05:57:51.476', NULL),
('8946af97-d895-4331-a466-997c1cc3995d', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'Welcome Aboard!', 'You accepted the job offer! Your portal has been upgraded to an Employee dashboard.', 'SUCCESS', 0, '/employee/dashboard', NULL, '2026-09-18 05:13:16.018', '2026-09-18 05:13:16.018', NULL),
('8f4587e6-6c13-4334-bc4a-24173f55152c', '8538faa7-cca4-44ab-b977-727323180c29', 'New Task Assigned', 'You have been assigned a new task: \"john\".', 'INFO', 0, '/employee/performance', NULL, '2026-09-01 11:25:00.918', '2026-09-01 11:25:00.918', NULL),
('9357429b-e1b9-4c17-b059-1fc574f2adfb', 'f2cd7c13-e81a-4fe6-a35a-18c52c8bea57', 'Benefits Enrollment', 'test-Medical and Dental insurance  enrollment is now open.', 'INFO', 0, '/employee/benefits', NULL, '2026-11-03 13:15:30.062', '2026-11-03 13:15:30.062', NULL),
('953ae647-9676-424c-9310-4797ed64de4b', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'Tactical Offer Payload', 'GlobalTech Solutions has dispatched a formal career offer for the Product Manager role.', 'SUCCESS', 0, '/candidate/notifications', NULL, '2026-09-17 09:15:53.912', '2026-09-17 09:15:53.912', NULL),
('9b4d4e78-5343-4dce-9751-d4c16fd54bb9', '8538faa7-cca4-44ab-b977-727323180c29', 'New Task Assigned', 'You have been assigned a new task: \"iuytre\".', 'INFO', 0, '/employee/performance', NULL, '2026-09-01 11:23:49.553', '2026-09-01 11:23:49.553', NULL),
('9c25dfd7-2e9e-49f1-b88b-6089f7c8e5c8', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'Task Completed', 'qwert completed task \"iuytre\".', 'SUCCESS', 0, '/manager/tasks', NULL, '2026-09-01 11:36:32.739', '2026-09-01 11:36:32.739', NULL),
('c647a1d0-04e8-4b84-b766-7c9715ef4213', '919bf799-7654-424d-b92e-dd29c33f83a4', 'Benefits Enrollment', 'test-Medical and Dental insurance  enrollment is now open.', 'INFO', 0, '/employee/benefits', NULL, '2026-11-03 13:15:30.056', '2026-11-03 13:15:30.056', NULL),
('c82eee09-4b4b-4183-b75f-d7e4396c0bbe', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'Tactical Offer Payload', 'GlobalTech Solutions has dispatched a formal career offer for the Product Manager role.', 'SUCCESS', 0, '/candidate/notifications', NULL, '2026-09-17 09:15:54.449', '2026-09-17 09:15:54.449', NULL),
('c91441f6-e82b-453b-8dca-77c7f58078d5', '61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'New Job Candidate', 'candidate@hcm.ai applied for DemoOne.', 'SUCCESS', 0, '/hr/candidates', NULL, '2026-09-03 05:57:45.834', '2026-09-03 05:57:45.834', NULL),
('cdbcf4fc-e065-4310-8574-6fc51c43b355', '579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'Job Offer Extended', 'Congratulations! A formal offer has been extended for the role of Team Lead. Please review it in the Candidate Portal.', 'SUCCESS', 0, '/candidate/applications', NULL, '2026-09-18 05:28:45.931', '2026-09-18 05:28:45.931', NULL),
('cef49890-2711-4e59-9ff4-e4fe7fc7450f', '3a3fea8d-dc61-4cb8-be2b-b2eac76bb136', 'Interview Assignment', 'You have been assigned to conduct an interview for newcandi on 9/18/2026, 10:00:00 AM.', 'INFO', 0, '/employee/dashboard', NULL, '2026-09-18 05:10:42.209', '2026-09-18 05:10:42.209', NULL),
('d3cf794e-433a-4670-847a-98e8b998fa2e', '9a378bd7-ac0f-426a-8171-365f461625fc', 'Offer Accepted', 'newcandi accepted their offer. Ready for onboarding.', 'SUCCESS', 0, '/hr/onboarding', NULL, '2026-09-18 05:13:15.986', '2026-09-18 05:13:15.986', NULL),
('d63c09fe-2a65-4bc8-9ae0-09e73573a8be', '406e02a7-6797-40ee-9bfc-0c6fe5044564', 'Benefits Enrollment', 'test-Medical and Dental insurance  enrollment is now open.', 'INFO', 0, '/employee/benefits', NULL, '2026-11-03 13:15:30.043', '2026-11-03 13:15:30.043', NULL),
('e09a9d45-d97b-4235-b64c-f98438ffbfbc', '121a90fd-f7db-4f72-8cd3-f3e6dbd1c189', 'Benefits Enrollment', 'test-Medical and Dental insurance  enrollment is now open.', 'INFO', 0, '/employee/benefits', NULL, '2026-11-03 13:15:30.033', '2026-11-03 13:15:30.033', NULL),
('e62c3459-f83f-49cf-b66a-c359c1fb9d23', 'd9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'Resignation Request Submitted', 'John Doe has submitted resignation. Requires your approval.', 'WARNING', 0, '/manager/resignations', NULL, '2026-09-01 11:52:41.422', '2026-09-01 11:52:41.422', NULL),
('f6ea6e1e-bbfd-4b36-a97d-1405a453b974', 'de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'Application Dispatched', 'Your career payload for DemoOne has been successfully submitted.', 'SUCCESS', 0, '/candidate/applications', NULL, '2026-09-03 05:57:37.313', '2026-09-03 05:57:37.313', NULL),
('fa85bc93-f503-444d-8d7f-d82d6fee845d', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'Interview Confirmation', 'Interview scheduled with testing tomorrow at 10:00 AM.', 'INFO', 0, '/candidate/interviews', NULL, '2026-09-17 09:12:46.626', '2026-09-17 09:12:46.626', NULL),
('fb3b91f6-b8a9-4f57-b9df-674af601be02', 'dcb9f199-6a79-4bea-a43f-fda401947f6a', 'Tactical Offer Payload', 'GlobalTech Solutions has dispatched a formal career offer for the Product Manager role.', 'SUCCESS', 0, '/candidate/notifications', NULL, '2026-09-17 09:15:54.428', '2026-09-17 09:15:54.428', NULL),
('fc29eab1-8e9e-4723-b686-be4d515bbe80', '406e02a7-6797-40ee-9bfc-0c6fe5044564', 'Benefits Enrollment', 'plan 1 enrollment is now open. Enrollment ends soon.', 'INFO', 0, '/employee/benefits', NULL, '2026-09-01 10:24:58.124', '2026-09-01 10:24:58.124', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `offer`
--

CREATE TABLE `offer` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `applicationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `candidate` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `salary` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `joiningDate` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Sent',
  `sentDate` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `letterContent` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `benefits` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `documentUrl` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expirationDate` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `terms` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `onboarding`
--

CREATE TABLE `onboarding` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `applicationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `manager` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `joiningDate` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `progress` int NOT NULL DEFAULT '0',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Not Started',
  `avatar` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `onboarding`
--

INSERT INTO `onboarding` (`id`, `applicationId`, `name`, `email`, `phone`, `role`, `department`, `manager`, `joiningDate`, `progress`, `status`, `avatar`, `createdAt`, `updatedAt`) VALUES
('92c93315-9866-4866-9641-f1d64c96450c', NULL, 'Candidate indore ', 'candidate@gmail.com', '', 'Product Manager', '', '', '2026-09-17', 33, 'Awaiting Documents', NULL, '2026-09-17 09:16:22.818', '2026-09-17 09:16:22.818');

-- --------------------------------------------------------

--
-- Table structure for table `organization`
--

CREATE TABLE `organization` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `legalName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `websiteUrl` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `industry` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `companySize` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logoUrl` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `address` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `taxId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `primaryEmail` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supportPhone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `timezone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'UTC-08:00 (Pacific Standard Time)',
  `currency` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'USD',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `pricingPlanId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ACTIVE',
  `subscriptionEnd` datetime(3) DEFAULT NULL,
  `subscriptionStart` datetime(3) DEFAULT NULL,
  `subscriptionStatus` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'TRIAL',
  `backupRetentionDays` int NOT NULL DEFAULT '30',
  `countryCode` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '+1',
  `dateFormat` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'DD/MM/YYYY',
  `sessionTimeout` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '15 Minutes',
  `twoFactorEnabled` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organization`
--

INSERT INTO `organization` (`id`, `name`, `legalName`, `websiteUrl`, `industry`, `companySize`, `logoUrl`, `address`, `taxId`, `primaryEmail`, `supportPhone`, `timezone`, `currency`, `createdAt`, `updatedAt`, `pricingPlanId`, `email`, `phone`, `status`, `subscriptionEnd`, `subscriptionStart`, `subscriptionStatus`, `backupRetentionDays`, `countryCode`, `dateFormat`, `sessionTimeout`, `twoFactorEnabled`) VALUES
('224c03ba-74be-41ff-ab5e-9c41c0defe14', 'test registration', NULL, NULL, 'Technology', NULL, NULL, 'United States', NULL, 'malini@evgahcm.com', NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-19 11:50:54.297', '2026-11-23 17:29:46.183', '96c67b6c-d30b-4ac1-b889-f44437572e02', NULL, '678-648-6230', 'ACTIVE', NULL, '2026-11-19 11:50:54.295', 'ACTIVE', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('27066433-0299-404d-b293-bc1c74c9aa8e', 'asdf', NULL, NULL, 'Technology', NULL, NULL, 'United States', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-19 05:47:38.685', '2026-11-19 05:47:38.685', NULL, NULL, NULL, 'ACTIVE', '2026-12-03 05:47:38.628', '2026-11-19 05:47:38.684', 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('308fc17a-8051-497d-950b-da04c56e8faf', 'Test Org 1793953353436', NULL, NULL, 'Technology', '1-50', NULL, NULL, NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-06 08:22:38.092', '2026-11-06 08:22:38.092', NULL, 'test_demo_1793953353436@example.com', '9876543210', 'ACTIVE', '2026-11-20 08:22:38.091', '2026-11-06 08:22:38.091', 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('359be53e-921d-4462-940c-2013e069d0fa', 'test', NULL, NULL, 'Technology', NULL, NULL, 'United States', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-17 13:14:50.896', '2026-11-17 13:52:14.387', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', NULL, NULL, 'ACTIVE', NULL, '2026-11-17 13:14:50.894', 'ACTIVE', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('3c5bbc75-52ba-4b82-a252-92942eebc4d3', 'Test Prov Org 1795066848351', NULL, NULL, 'Technology', NULL, NULL, 'United States', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-19 05:40:49.331', '2026-11-19 05:40:49.331', NULL, NULL, NULL, 'ACTIVE', '2026-12-03 05:40:49.268', '2026-11-19 05:40:49.330', 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('40cd6be6-6378-428d-9f12-721eaae8826a', 'EvgaHCM-UAT', NULL, NULL, 'Technology', NULL, NULL, 'United States', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-23 17:51:37.552', '2026-11-23 17:51:37.552', '96c67b6c-d30b-4ac1-b889-f44437572e02', NULL, NULL, 'ACTIVE', NULL, '2026-11-23 17:51:37.551', 'ACTIVE', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'asdadsdf', NULL, NULL, 'Technology', NULL, NULL, 'United States', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-19 06:12:07.054', '2026-11-19 06:12:29.271', '96c67b6c-d30b-4ac1-b889-f44437572e02', NULL, NULL, 'ACTIVE', '2026-12-03 06:12:06.988', '2026-11-19 06:12:07.053', 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('77b03c4e-7cd8-41de-b072-80138625e6f1', 'Carman Solutions', NULL, NULL, 'Technology', NULL, NULL, 'United States', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-02 17:26:19.814', '2026-11-19 07:24:51.967', NULL, NULL, NULL, 'SUSPENDED', '2026-11-16 17:26:19.725', '2026-11-02 17:26:19.813', 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('8569b5a8-efc4-4525-8538-9f0d7e40d83c', 'Temp Delete Test Org', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-09-18 06:40:32.070', '2026-09-18 06:40:32.070', NULL, NULL, NULL, 'ACTIVE', NULL, NULL, 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('85f5eac2-c0f5-41f2-872f-1c94d2d4dd99', 'nexus', NULL, NULL, 'Healthcare', NULL, NULL, 'india', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-19 07:06:00.854', '2026-11-19 07:06:00.854', NULL, NULL, NULL, 'ACTIVE', '2026-12-03 07:06:00.767', '2026-11-19 07:06:00.853', 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('b6ad29a4-f2b8-4741-ae2e-ab9564f1394c', 'Temp Delete Test Org', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-09-18 06:40:06.828', '2026-09-18 06:40:06.828', NULL, NULL, NULL, 'ACTIVE', NULL, NULL, 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('b94eac01-9b0f-465c-af7f-34af6f5f28db', 'Temp Delete Test Org', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-09-18 06:40:55.211', '2026-09-18 06:43:42.222', NULL, NULL, NULL, 'SUSPENDED', NULL, NULL, 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('c66169a7-8a97-4273-9754-08f3a214195c', 'Test LLC', 'regi', 'https.com add', NULL, NULL, 'https://res.cloudinary.com/lojyivli/image/upload/v1788256750/hcm/logos/zbwgw69yortcrditnrcf.jpg', '100 Innovation Way, Silicon Valley, CA', 'TX-99887766', 'test@gmail.com', '9999999999', NULL, NULL, '2026-08-04 10:33:48.913', '2026-10-30 10:54:25.335', '96c67b6c-d30b-4ac1-b889-f44437572e02', NULL, NULL, 'ACTIVE', NULL, NULL, 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('d069030b-f58c-483e-9b78-1de273faa848', 'asdsdgf', NULL, NULL, 'Technology', NULL, NULL, 'United States', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-19 06:06:59.995', '2026-11-19 07:25:16.537', NULL, NULL, NULL, 'SUSPENDED', '2026-12-03 06:06:59.936', '2026-11-19 06:06:59.994', 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('d39b0212-387b-450d-b70b-369f305c1a87', 'Auto Test Tenant 1795067138486', NULL, NULL, 'Technology', NULL, NULL, 'India', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-11-19 05:45:38.868', '2026-11-19 05:45:38.868', NULL, NULL, NULL, 'ACTIVE', '2026-12-03 05:45:38.813', '2026-11-19 05:45:38.867', 'TRIAL', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1),
('f50274d6-9d24-4a2c-a57a-54e450c7f520', 'information tech', NULL, NULL, 'Technology', NULL, NULL, 'United States', NULL, NULL, NULL, 'UTC-08:00 (Pacific Standard Time)', 'USD', '2026-09-17 11:49:13.150', '2026-09-18 06:38:27.924', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', NULL, NULL, 'SUSPENDED', NULL, '2026-09-17 11:49:13.149', 'ACTIVE', 30, '+1', 'DD/MM/YYYY', '15 Minutes', 1);

-- --------------------------------------------------------

--
-- Table structure for table `organizationpaymentmethod`
--

CREATE TABLE `organizationpaymentmethod` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Visa',
  `last4` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '4242',
  `expiry` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '12/28',
  `cardholder` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Enterprise Client',
  `isDefault` tinyint(1) NOT NULL DEFAULT '1',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `organizationpaymentmethod`
--

INSERT INTO `organizationpaymentmethod` (`id`, `organizationId`, `type`, `last4`, `expiry`, `cardholder`, `isDefault`, `createdAt`, `updatedAt`) VALUES
('5ca153b9-3856-49b8-94d1-0a8f4d0fd45b', 'f50274d6-9d24-4a2c-a57a-54e450c7f520', 'Visa', '4242', '12/28', 'Enterprise Client', 1, '2026-09-17 11:50:41.442', '2026-09-17 11:50:41.442'),
('9b401509-edda-458d-b607-069f24f06530', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'Visa', '4242', '12/28', 'Enterprise Client', 1, '2026-11-19 06:12:29.340', '2026-11-19 06:12:29.340'),
('e2adf9fa-c5af-4506-a7f2-4ca6ac9a17aa', 'c66169a7-8a97-4273-9754-08f3a214195c', 'Visa', '4242', '12/28', 'Enterprise Client', 1, '2026-09-09 19:24:37.137', '2026-09-09 19:24:37.137'),
('e689e7d5-b48f-43da-91ec-1e521f8248b0', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Visa', '4242', '12/28', 'Enterprise Client', 1, '2026-11-23 17:52:47.703', '2026-11-23 17:52:47.703');

-- --------------------------------------------------------

--
-- Table structure for table `overtimepolicy`
--

CREATE TABLE `overtimepolicy` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `weekdayMultiplier` double NOT NULL DEFAULT '1.5',
  `weekendMultiplier` double NOT NULL DEFAULT '2',
  `holidayMultiplier` double NOT NULL DEFAULT '2',
  `minOvertimeMin` int NOT NULL DEFAULT '30',
  `maxOvertimeMin` int NOT NULL DEFAULT '240',
  `isDefault` tinyint(1) NOT NULL DEFAULT '0',
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `overtimepolicy`
--

INSERT INTO `overtimepolicy` (`id`, `name`, `weekdayMultiplier`, `weekendMultiplier`, `holidayMultiplier`, `minOvertimeMin`, `maxOvertimeMin`, `isDefault`, `organizationId`, `createdAt`, `updatedAt`) VALUES
('f13a7c33-f34b-49ab-a08d-94123bbcf690', '1.5X', 1.5, 2, 2, 40, 80, 0, NULL, '2026-11-03 15:06:13.120', '2026-11-03 15:06:13.120');

-- --------------------------------------------------------

--
-- Table structure for table `payrollconfiguration`
--

CREATE TABLE `payrollconfiguration` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `masterCurrency` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `payrollCycle` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Monthly',
  `calculationBase` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Fixed Days',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payrollitem`
--

CREATE TABLE `payrollitem` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `snapshotId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` double NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payrollitem`
--

INSERT INTO `payrollitem` (`id`, `snapshotId`, `name`, `code`, `type`, `amount`, `createdAt`) VALUES
('007228f4-2a4f-44e5-9936-67d8cecddc8b', '1aa88bee-b758-401e-9814-2f7318a224e4', 'nnnnnnnnn', '6789', 'Deduction', 0, '2026-08-19 06:02:00.565'),
('1aacaaf5-1e40-46b0-b6fd-84a548becccf', '1aa88bee-b758-401e-9814-2f7318a224e4', 'bbbbbbb', 'JJJJ', 'Deduction', 0, '2026-08-19 06:02:00.565'),
('2f6e1552-34ff-4934-981b-3ef41ac5dc00', 'c7c70af7-9a16-4e8d-aa5b-9841945e06fb', 'nnnnnnnnn', '6789', 'Deduction', 0, '2026-10-30 10:59:51.513'),
('3e7e9901-4db2-4cd0-9df2-c1c510cbdc2a', '47cd4c70-9c48-4454-a8fb-d1bd0f7aa29b', 'nhujjjjjj', '67890', 'Deduction', 0, '2026-09-01 10:10:26.625'),
('51b2eb8a-34d6-4b65-91ce-9356b10eecca', '183a5a3a-ff25-455d-90b6-a965d8c55ca0', 'nhujjjjjj', '67890', 'Deduction', 0, '2026-09-01 10:10:26.362'),
('6fa61570-e631-495a-b104-9293b609584a', 'a7e3e9e1-c374-4f59-84a5-6a4ce3ca78c0', 'Loss of Pay (LOP)', 'LOP_DEDUCT', 'Deduction', 100000, '2026-09-01 10:10:26.468'),
('78a9db09-1299-4b80-980d-4e7f64eaf444', 'a7e3e9e1-c374-4f59-84a5-6a4ce3ca78c0', 'nhujjjjjj', '67890', 'Deduction', 0, '2026-09-01 10:10:26.468'),
('7ad4f9dd-73db-403b-b9c8-04f8cd7b673a', '47cd4c70-9c48-4454-a8fb-d1bd0f7aa29b', 'nnnnnnnnn', '6789', 'Deduction', 0, '2026-09-01 10:10:26.625'),
('aa1fe30e-1a9d-4659-819c-f8eac4c094b2', 'd2fce742-184e-417a-833e-092674e0ce97', 'nhujjjjjj', '67890', 'Deduction', 0, '2026-09-01 10:10:26.565'),
('ab9dee94-c0ed-46f8-bbd5-a13fa8949755', 'a7e3e9e1-c374-4f59-84a5-6a4ce3ca78c0', 'nnnnnnnnn', '6789', 'Deduction', 0, '2026-09-01 10:10:26.468'),
('c97fedd6-e552-4291-9f03-eaa450df106d', '682337e3-d6c8-49a0-8804-7191d2471f3e', 'nhujjjjjj', '67890', 'Deduction', 0, '2026-09-01 10:10:26.307'),
('cd7783bc-b4f4-415d-b236-58dfd174856c', '183a5a3a-ff25-455d-90b6-a965d8c55ca0', 'nnnnnnnnn', '6789', 'Deduction', 0, '2026-09-01 10:10:26.362'),
('d081842d-c812-40fd-a77f-14623939e799', '682337e3-d6c8-49a0-8804-7191d2471f3e', 'nnnnnnnnn', '6789', 'Deduction', 0, '2026-09-01 10:10:26.307'),
('d3efaa6f-0a6a-4a45-95ed-dce3feb9ca09', 'd2fce742-184e-417a-833e-092674e0ce97', 'nnnnnnnnn', '6789', 'Deduction', 0, '2026-09-01 10:10:26.565'),
('eb710ca2-369b-4edd-8164-15e8e8c54c19', 'c7c70af7-9a16-4e8d-aa5b-9841945e06fb', 'nhujjjjjj', '67890', 'Deduction', 0, '2026-10-30 10:59:51.513');

-- --------------------------------------------------------

--
-- Table structure for table `payrollsnapshot`
--

CREATE TABLE `payrollsnapshot` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `month` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `monthlyCTC` double NOT NULL DEFAULT '0',
  `salaryStructureVersionId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grossSalary` double NOT NULL,
  `totalDeductions` double NOT NULL,
  `totalContributions` double NOT NULL DEFAULT '0',
  `netSalary` double NOT NULL,
  `employerCost` double NOT NULL DEFAULT '0',
  `totalWorkingDays` double NOT NULL DEFAULT '0',
  `presentDays` double NOT NULL DEFAULT '0',
  `paidLeaveDays` double NOT NULL DEFAULT '0',
  `unpaidLeaveDays` double NOT NULL DEFAULT '0',
  `overtimeHours` double NOT NULL DEFAULT '0',
  `overtimeAmount` double NOT NULL DEFAULT '0',
  `calculationLog` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Draft',
  `paymentDate` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payrollsnapshot`
--

INSERT INTO `payrollsnapshot` (`id`, `employeeId`, `month`, `monthlyCTC`, `salaryStructureVersionId`, `grossSalary`, `totalDeductions`, `totalContributions`, `netSalary`, `employerCost`, `totalWorkingDays`, `presentDays`, `paidLeaveDays`, `unpaidLeaveDays`, `overtimeHours`, `overtimeAmount`, `calculationLog`, `status`, `paymentDate`, `createdAt`, `updatedAt`) VALUES
('183a5a3a-ff25-455d-90b6-a965d8c55ca0', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'September', 0, '44f08f38-b734-4e16-bcff-e73a7b797d3c', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[\"[2026-09-01T10:10:26.351Z] Starting payroll calculation for September with CTC: 0\",\"[2026-09-01T10:10:26.357Z] Calculated Deduction Rule [nnnnnnnnn] (6789): 0\",\"[2026-09-01T10:10:26.361Z] Error parsing tax slabs for rule IT tax rule : Unexpected token \'r\', \\\"frkjsndscjv\\\"... is not valid JSON\",\"[2026-09-01T10:10:26.361Z] Final Result: Gross: 0, Deductions: 0, Net: 0, Employer Cost: 0\"]', 'Paid', '2026-09-01 10:10:26.361', '2026-09-01 10:10:26.362', '2026-09-01 10:10:26.362'),
('1aa88bee-b758-401e-9814-2f7318a224e4', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'August', 0, '059bd0a5-fde0-4278-9571-532b346d0592', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[\"[2026-08-19T06:02:00.505Z] Starting payroll calculation for August with CTC: 0\",\"[2026-08-19T06:02:00.522Z] Calculated Deduction Rule [nnnnnnnnn] (6789): 0\",\"[2026-08-19T06:02:00.530Z] Final Result: Gross: 0, Deductions: 0, Net: 0, Employer Cost: 0\"]', 'Draft', NULL, '2026-08-19 06:02:00.565', '2026-08-19 06:02:00.565'),
('47cd4c70-9c48-4454-a8fb-d1bd0f7aa29b', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'September', 0, '44f08f38-b734-4e16-bcff-e73a7b797d3c', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[\"[2026-09-01T10:10:26.611Z] Starting payroll calculation for September with CTC: 0\",\"[2026-09-01T10:10:26.619Z] Calculated Deduction Rule [nnnnnnnnn] (6789): 0\",\"[2026-09-01T10:10:26.623Z] Error parsing tax slabs for rule IT tax rule : Unexpected token \'r\', \\\"frkjsndscjv\\\"... is not valid JSON\",\"[2026-09-01T10:10:26.623Z] Final Result: Gross: 0, Deductions: 0, Net: 0, Employer Cost: 0\"]', 'Paid', '2026-09-01 10:10:26.624', '2026-09-01 10:10:26.625', '2026-09-01 10:10:26.625'),
('682337e3-d6c8-49a0-8804-7191d2471f3e', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'September', 0, '44f08f38-b734-4e16-bcff-e73a7b797d3c', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[\"[2026-09-01T10:10:26.269Z] Starting payroll calculation for September with CTC: 0\",\"[2026-09-01T10:10:26.279Z] Calculated Deduction Rule [nnnnnnnnn] (6789): 0\",\"[2026-09-01T10:10:26.285Z] Error parsing tax slabs for rule IT tax rule : Unexpected token \'r\', \\\"frkjsndscjv\\\"... is not valid JSON\",\"[2026-09-01T10:10:26.285Z] Final Result: Gross: 0, Deductions: 0, Net: 0, Employer Cost: 0\"]', 'Paid', '2026-09-01 10:10:26.306', '2026-09-01 10:10:26.307', '2026-09-01 10:10:26.307'),
('a7e3e9e1-c374-4f59-84a5-6a4ce3ca78c0', '7b3b197b-158a-4035-8631-a6a212fa0d16', 'September', 100000, '44f08f38-b734-4e16-bcff-e73a7b797d3c', 0, 100000, 0, -100000, 0, 1, 0, 0, 1, 0, 0, '[\"[2026-09-01T10:10:26.398Z] Starting payroll calculation for September with CTC: 100000\",\"[2026-09-01T10:10:26.444Z] Calculated Metrics: Working Days: 1, Present: 0, Paid Leaves: 0, LOP Days: 1\",\"[2026-09-01T10:10:26.444Z] Calculated LOP Deduction for 1 days = 100000\",\"[2026-09-01T10:10:26.450Z] Calculated Deduction Rule [nnnnnnnnn] (6789): 0\",\"[2026-09-01T10:10:26.453Z] Error parsing tax slabs for rule IT tax rule : Unexpected token \'r\', \\\"frkjsndscjv\\\"... is not valid JSON\",\"[2026-09-01T10:10:26.453Z] Final Result: Gross: 0, Deductions: 100000, Net: -100000, Employer Cost: 0\"]', 'Paid', '2026-09-01 10:10:26.467', '2026-09-01 10:10:26.468', '2026-09-01 10:10:26.468'),
('c7c70af7-9a16-4e8d-aa5b-9841945e06fb', '37a99604-1c89-45ed-af42-d86898aac1a3', 'October', 0, '44f08f38-b734-4e16-bcff-e73a7b797d3c', 0, 0, 0, 0, 0, 22, 0.5, 0, 21.5, 0, 0, '[\"[2026-10-30T10:59:51.443Z] Starting payroll calculation for October with CTC: 0\",\"[2026-10-30T10:59:51.474Z] Calculated Metrics: Working Days: 22, Present: 0.5, Paid Leaves: 0, LOP Days: 21.5\",\"[2026-10-30T10:59:51.508Z] Calculated Deduction Rule [nnnnnnnnn] (6789): 0\",\"[2026-10-30T10:59:51.512Z] Error parsing tax slabs for rule IT tax rule : Unexpected token \'r\', \\\"frkjsndscjv\\\"... is not valid JSON\",\"[2026-10-30T10:59:51.512Z] Final Result: Gross: 0, Deductions: 0, Net: 0, Employer Cost: 0\"]', 'Paid', '2026-10-30 10:59:51.512', '2026-10-30 10:59:51.513', '2026-10-30 10:59:51.513'),
('d2fce742-184e-417a-833e-092674e0ce97', '3af9e973-c636-4cf4-bcb8-1f435f9c4581', 'September', 0, '44f08f38-b734-4e16-bcff-e73a7b797d3c', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '[\"[2026-09-01T10:10:26.553Z] Starting payroll calculation for September with CTC: 0\",\"[2026-09-01T10:10:26.561Z] Calculated Deduction Rule [nnnnnnnnn] (6789): 0\",\"[2026-09-01T10:10:26.564Z] Error parsing tax slabs for rule IT tax rule : Unexpected token \'r\', \\\"frkjsndscjv\\\"... is not valid JSON\",\"[2026-09-01T10:10:26.564Z] Final Result: Gross: 0, Deductions: 0, Net: 0, Employer Cost: 0\"]', 'Paid', '2026-09-01 10:10:26.564', '2026-09-01 10:10:26.565', '2026-09-01 10:10:26.565');

-- --------------------------------------------------------

--
-- Table structure for table `payslip`
--

CREATE TABLE `payslip` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `month` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `basic` double NOT NULL,
  `hra` double NOT NULL,
  `allowance` double NOT NULL,
  `bonus` double NOT NULL DEFAULT '0',
  `pf` double NOT NULL,
  `tax` double NOT NULL,
  `netPay` double NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Unpaid',
  `paymentDate` datetime(3) DEFAULT NULL,
  `currency` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `performancegoal`
--

CREATE TABLE `performancegoal` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `progress` int NOT NULL DEFAULT '0',
  `priority` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Medium',
  `deadline` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `performancegoal`
--

INSERT INTO `performancegoal` (`id`, `employeeId`, `title`, `progress`, `priority`, `deadline`, `createdAt`, `updatedAt`) VALUES
('020cb68b-2a59-47a3-9646-149a754f9670', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'Lead Departmental Knowledge Transfer & Mentorship', 100, 'Low', '2026-12-02 09:00:15.245', '2026-09-03 09:00:15.250', '2026-09-03 09:00:15.250'),
('1d9c3e5c-f5d1-40f9-b2ad-b755b50191a0', 'e85f05fd-7d93-45aa-a10a-adc2654d15e4', 'Lead Departmental Knowledge Transfer & Mentorship', 100, 'Low', '2027-02-08 18:38:43.357', '2026-11-10 18:38:43.357', '2026-11-10 18:38:43.357'),
('316a819f-f258-42b5-b425-bdb46a82ee5a', 'e85f05fd-7d93-45aa-a10a-adc2654d15e4', 'Implement Core Architecture & Performance Benchmarks', 75, 'High', '2026-12-10 18:38:43.357', '2026-11-10 18:38:43.357', '2026-11-10 18:38:43.357'),
('37a32bf9-b8e8-4d17-b159-ed69827c67db', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'Implement Core Architecture & Performance Benchmarks', 75, 'High', '2026-10-03 09:00:15.245', '2026-09-03 09:00:15.250', '2026-09-03 09:00:15.250'),
('37b84064-de20-45a5-8a50-c263b20997d4', '7b3b197b-158a-4035-8631-a6a212fa0d16', 'bill gates ko dubble chai', 0, 'Medium', '2026-09-02 00:00:00.000', '2026-09-01 11:31:19.769', '2026-09-01 11:31:19.769'),
('39f6871d-be2e-4d00-9845-bc51c1d00650', 'e85f05fd-7d93-45aa-a10a-adc2654d15e4', 'Automate CI/CD & Unit Test Suite Coverage', 45, 'Medium', '2027-01-09 18:38:43.357', '2026-11-10 18:38:43.357', '2026-11-10 18:38:43.357'),
('3e41dfd1-1cba-4ad4-a646-d409c8502944', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'Automate CI/CD & Unit Test Suite Coverage', 45, 'Medium', NULL, '2026-09-09 19:30:23.692', '2026-09-09 19:30:23.692'),
('561584d1-dd1d-4ce0-95ee-7963748898d9', '37a99604-1c89-45ed-af42-d86898aac1a3', 'Lead Departmental Knowledge Transfer & Mentorship', 100, 'Low', NULL, '2026-10-30 10:37:39.417', '2026-10-30 10:37:39.417'),
('57cf80bb-9c6a-403b-9704-1ff5e06ccf88', '8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', 'Automate CI/CD & Unit Test Suite Coverage', 45, 'Medium', NULL, '2026-09-18 05:23:06.399', '2026-09-18 05:23:06.399'),
('8162350b-f41b-4e26-8c95-f029754c778e', '8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', 'Implement Core Architecture & Performance Benchmarks', 75, 'High', NULL, '2026-09-18 05:23:06.399', '2026-09-18 05:23:06.399'),
('821a8727-8c6b-4d6e-9b50-8ba6d562126c', '5830b3e8-386f-41c2-826d-c238d42ed23c', 'Automate CI/CD & Unit Test Suite Coverage', 45, 'Medium', NULL, '2026-09-18 04:54:52.699', '2026-09-18 04:54:52.699'),
('8ce71bd5-6255-4977-a018-3e5bac971cea', '7b3b197b-158a-4035-8631-a6a212fa0d16', 'bill gates chai', 0, 'Critical', '2026-09-02 00:00:00.000', '2026-09-01 11:29:55.218', '2026-09-01 11:30:23.709'),
('93a64f97-9528-4d56-8414-494a66e83414', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'Automate CI/CD & Unit Test Suite Coverage', 45, 'Medium', '2026-11-02 09:00:15.245', '2026-09-03 09:00:15.250', '2026-09-03 09:00:15.250'),
('a0d15397-3624-4924-afbb-d7c6fa6dc2c6', '5830b3e8-386f-41c2-826d-c238d42ed23c', 'Lead Departmental Knowledge Transfer & Mentorship', 100, 'Low', NULL, '2026-09-18 04:54:52.699', '2026-09-18 04:54:52.699'),
('a20e2d0a-0109-43f7-abe6-f7077251e617', '5830b3e8-386f-41c2-826d-c238d42ed23c', 'Implement Core Architecture & Performance Benchmarks', 75, 'High', NULL, '2026-09-18 04:54:52.699', '2026-09-18 04:54:52.699'),
('a96c30a9-cf3d-4539-af63-41e8ee8df5ac', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'Lead Departmental Knowledge Transfer & Mentorship', 100, 'Low', NULL, '2026-09-09 19:30:23.692', '2026-09-09 19:30:23.692'),
('add8c776-9666-4562-be41-a438419f8dc9', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'Automate CI/CD & Unit Test Suite Coverage', 45, 'Medium', '2026-11-27 11:01:00.599', '2026-09-28 11:01:00.599', '2026-09-28 11:01:00.599'),
('b0a87efd-3c78-44d6-99b2-6d544e57a3d9', '8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', 'Lead Departmental Knowledge Transfer & Mentorship', 100, 'Low', NULL, '2026-09-18 05:23:06.399', '2026-09-18 05:23:06.399'),
('c17f24bf-e250-46f7-ad4f-bcdebbd8cc2b', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'Implement Core Architecture & Performance Benchmarks', 75, 'High', NULL, '2026-09-09 19:30:23.692', '2026-09-09 19:30:23.692'),
('c3000d00-9f37-4552-9f23-515417c7635f', '37a99604-1c89-45ed-af42-d86898aac1a3', 'Automate CI/CD & Unit Test Suite Coverage', 45, 'Medium', NULL, '2026-10-30 10:37:39.417', '2026-10-30 10:37:39.417'),
('c9bb835d-2e07-45df-99f8-7e0ed07a9f00', '37a99604-1c89-45ed-af42-d86898aac1a3', 'Implement Core Architecture & Performance Benchmarks', 75, 'High', NULL, '2026-10-30 10:37:39.417', '2026-10-30 10:37:39.417'),
('dfee3aba-70c3-4a3f-a40e-4ee516c933bd', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'Implement Core Architecture & Performance Benchmarks', 75, 'High', '2026-10-28 11:01:00.599', '2026-09-28 11:01:00.599', '2026-09-28 11:01:00.599'),
('e93d9781-eed7-4d70-adb3-21d77e4ae016', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'Lead Departmental Knowledge Transfer & Mentorship', 100, 'Low', '2026-12-27 11:01:00.599', '2026-09-28 11:01:00.599', '2026-09-28 11:01:00.599'),
('f5f01bd0-1ae6-483f-afb4-9ed4fa01d8d9', 'd957725e-7699-4ff8-89eb-2112caac3a0e', 'api testign ', 100, 'High', '2026-09-01 00:00:00.000', '2026-09-01 10:59:29.461', '2026-09-01 11:20:18.075');

-- --------------------------------------------------------

--
-- Table structure for table `performancereview`
--

CREATE TABLE `performancereview` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `period` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `reviewer` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `performancereview`
--

INSERT INTO `performancereview` (`id`, `employeeId`, `period`, `reviewer`, `rating`, `text`, `createdAt`) VALUES
('003607c4-cc73-4ed0-bc0e-62c60e4f7b55', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'Annual Performance Evaluation', 'Michael Torres (Engineering Lead)', '4.8 / 5.0', 'Consistently meets sprint deliverables ahead of schedule with great code quality and architectural integrity.', '2026-09-03 09:00:20.325'),
('12179a5d-c50a-4c0a-acd4-0f58818f4261', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'Annual Performance Evaluation', 'Michael Torres (Engineering Lead)', '4.8 / 5.0', 'Consistently meets sprint deliverables ahead of schedule with great code quality and architectural integrity.', '2026-09-09 19:30:24.528'),
('13a79d19-3a75-4cfa-bbb1-7b1453f02f11', '8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', 'Annual Performance Evaluation', 'Michael Torres (Engineering Lead)', '4.8 / 5.0', 'Consistently meets sprint deliverables ahead of schedule with great code quality and architectural integrity.', '2026-09-18 05:23:07.221'),
('17ae6b94-2114-43bd-8e86-9609fae697af', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'Annual Performance Evaluation', 'Michael Torres (Engineering Lead)', '4.8 / 5.0', 'Consistently meets sprint deliverables ahead of schedule with great code quality and architectural integrity.', '2026-09-28 11:01:00.614'),
('343cfa62-fbdf-4a87-8fef-54fa2dff2a74', 'e85f05fd-7d93-45aa-a10a-adc2654d15e4', 'Q1 2026 Review Cycle', 'Sarah Jenkins (VP Engineering)', '4.9 / 5.0', 'Outstanding architectural contributions, proactive problem solving, and excellent mentorship across cross-functional engineering teams.', '2026-11-10 18:38:43.384'),
('5faaebc7-6dbb-4fda-ae8a-70a44f2f6cb3', '7b3b197b-158a-4035-8631-a6a212fa0d16', 'Annual 2026', 'Team Manager', '3', '{\"strengths\":\"\",\"improvement\":\"\",\"summary\":\"\",\"status\":\"Submitted\"}', '2026-09-01 11:37:32.420'),
('64db603c-509f-4c3d-a39e-90217694a5ee', 'd957725e-7699-4ff8-89eb-2112caac3a0e', 'Annual 2026', 'Team Manager', '5', '{\"strengths\":\"\",\"improvement\":\"\",\"summary\":\"\",\"status\":\"Draft\"}', '2026-09-01 11:38:00.484'),
('6983637b-7195-43bf-8947-a02efe560eb5', '37a99604-1c89-45ed-af42-d86898aac1a3', 'Q1 2026 Review Cycle', 'Sarah Jenkins (VP Engineering)', '4.9 / 5.0', 'Outstanding architectural contributions, proactive problem solving, and excellent mentorship across cross-functional engineering teams.', '2026-10-30 10:37:39.769'),
('745b015c-599f-4790-b22f-c72c9d19a93e', '37a99604-1c89-45ed-af42-d86898aac1a3', 'Annual Performance Evaluation', 'Michael Torres (Engineering Lead)', '4.8 / 5.0', 'Consistently meets sprint deliverables ahead of schedule with great code quality and architectural integrity.', '2026-10-30 10:37:39.769'),
('a1003572-5a63-43ba-8ef1-e2d53ca6fa0f', '80a8a1bf-8224-48d5-b0f1-db9140b5ed79', 'Q1 2026 Review Cycle', 'Sarah Jenkins (VP Engineering)', '4.9 / 5.0', 'Outstanding architectural contributions, proactive problem solving, and excellent mentorship across cross-functional engineering teams.', '2026-09-09 19:30:24.528'),
('a7ada066-e1e7-4299-964e-0b90beb38383', 'cbdd7180-2a47-4909-84b7-7d33f0ba9c78', 'Q1 2026 Review Cycle', 'Sarah Jenkins (VP Engineering)', '4.9 / 5.0', 'Outstanding architectural contributions, proactive problem solving, and excellent mentorship across cross-functional engineering teams.', '2026-09-03 09:00:20.325'),
('b8cdb717-8e82-438b-b391-ca76c94b677a', '8e8e7429-3fa7-4ac2-81d2-f67f476c8d9f', 'Q1 2026 Review Cycle', 'Sarah Jenkins (VP Engineering)', '4.9 / 5.0', 'Outstanding architectural contributions, proactive problem solving, and excellent mentorship across cross-functional engineering teams.', '2026-09-18 05:23:07.221'),
('d6672a4c-5407-49a4-93b1-e98d85c5e453', '5830b3e8-386f-41c2-826d-c238d42ed23c', 'Annual Performance Evaluation', 'Michael Torres (Engineering Lead)', '4.8 / 5.0', 'Consistently meets sprint deliverables ahead of schedule with great code quality and architectural integrity.', '2026-09-18 04:54:53.495'),
('e7d61f42-76a6-4112-ba57-dd62a0ee4cf7', 'fb15da07-0f1f-4377-ad7f-cbb97848951c', 'Q1 2026 Review Cycle', 'Sarah Jenkins (VP Engineering)', '4.9 / 5.0', 'Outstanding architectural contributions, proactive problem solving, and excellent mentorship across cross-functional engineering teams.', '2026-09-28 11:01:00.614'),
('f6e8fb42-b143-4956-bc5a-5051792103bd', 'e85f05fd-7d93-45aa-a10a-adc2654d15e4', 'Annual Performance Evaluation', 'Michael Torres (Engineering Lead)', '4.8 / 5.0', 'Consistently meets sprint deliverables ahead of schedule with great code quality and architectural integrity.', '2026-11-10 18:38:43.384'),
('fd75af33-544d-4028-ac06-f17e4ea7a15c', '5830b3e8-386f-41c2-826d-c238d42ed23c', 'Q1 2026 Review Cycle', 'Sarah Jenkins (VP Engineering)', '4.9 / 5.0', 'Outstanding architectural contributions, proactive problem solving, and excellent mentorship across cross-functional engineering teams.', '2026-09-18 04:54:53.495');

-- --------------------------------------------------------

--
-- Table structure for table `platformfeature`
--

CREATE TABLE `platformfeature` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `displayOrder` int NOT NULL DEFAULT '0',
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `platformfeature`
--

INSERT INTO `platformfeature` (`id`, `name`, `category`, `description`, `icon`, `displayOrder`, `isActive`, `createdAt`, `updatedAt`) VALUES
('advanced_reports', 'Advanced Analytics & Exports', 'Analytics', 'Custom report builder and scheduled automated exports', NULL, 14, 1, '2026-09-09 19:29:12.440', '2026-09-09 19:29:12.440'),
('ai_resume_scoring', 'AI Resume Scoring & Matching', 'AI & Automation', 'Automated resume analysis, scoring, and matching', NULL, 7, 1, '2026-09-09 19:29:12.377', '2026-09-09 19:29:12.377'),
('approval_workflows', 'Custom Approval Workflows', 'Automation', 'Multi-level approval chains for leaves & expenses', NULL, 9, 1, '2026-09-09 19:29:12.397', '2026-09-09 19:29:12.397'),
('attendance_leave', 'Attendance & Leave Tracking', 'Core HR', 'Web clock-in/out, timesheets, and leave management', NULL, 1, 1, '2026-09-09 19:29:12.322', '2026-09-09 19:29:12.322'),
('audit_compliance', 'Audit Logs & Statutory Compliance', 'Security', 'Granular audit logs and compliance policy center', NULL, 15, 1, '2026-09-09 19:29:12.448', '2026-09-09 19:29:12.448'),
('backup_center', 'Organization Backup Center', 'Data & Backup', 'Tenant data & documents export, Google Drive sync, and archives', NULL, 12, 1, '2026-09-09 19:29:12.422', '2026-09-09 19:29:12.422'),
('benefits_insurance', 'Benefits & Insurance Config', 'Benefits', 'Employee insurance schemes and wellness allowances', NULL, 5, 1, '2026-09-09 19:29:12.360', '2026-09-09 19:29:12.360'),
('documents_vault', 'Document Vault & Storage', 'Documents', 'Secure document storage, categories, and employee vault', NULL, 10, 1, '2026-09-09 19:29:12.405', '2026-09-09 19:29:12.405'),
('employee_directory', 'Employee Directory & Profiles', 'Core HR', 'Centralized employee records, docs, and org charts', NULL, 2, 1, '2026-09-09 19:29:12.333', '2026-09-09 19:29:12.333'),
('offboarding_exit', 'Offboarding & Exit Lifecycle', 'Core HR', 'Resignations, clearance checklists, and exit interviews', NULL, 13, 1, '2026-09-09 19:29:12.433', '2026-09-09 19:29:12.433'),
('payroll_operations', 'Payroll & Compensation', 'Payroll', 'Salary components, deductions, tax brackets & pay runs', NULL, 4, 1, '2026-09-09 19:29:12.352', '2026-09-09 19:29:12.352'),
('performance_kpi', 'Performance & KPI Tracking', 'Performance', '1-on-1 reviews, objectives, and KPI targets', NULL, 8, 1, '2026-09-09 19:29:12.387', '2026-09-09 19:29:12.387'),
('recruitment_pipeline', 'Recruitment & Job Pipeline', 'Recruitment', 'Job posts, Kanban candidate funnel, and offer letters', NULL, 6, 1, '2026-09-09 19:29:12.368', '2026-09-09 19:29:12.368'),
('shifts_calendars', 'Shifts & Work Calendars', 'Core HR', 'Shift rotations, work calendar versions, and holiday schedules', NULL, 3, 1, '2026-09-09 19:29:12.339', '2026-09-09 19:29:12.339'),
('support_tickets', 'Help Desk & Support Tickets', 'Support', 'Internal support tickets, communication threads, and SLA tracking', NULL, 11, 1, '2026-09-09 19:29:12.413', '2026-09-09 19:29:12.413');

-- --------------------------------------------------------

--
-- Table structure for table `policy`
--

CREATE TABLE `policy` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'All',
  `owner` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `effectiveDate` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expiryDate` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT '1.0',
  `requiresSignature` tinyint(1) NOT NULL DEFAULT '1',
  `status` enum('Active','Expiring Soon','Renewing','Archived','Resolved') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `pdfName` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pdfData` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `acknowledgments` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `policy`
--

INSERT INTO `policy` (`id`, `name`, `category`, `department`, `owner`, `effectiveDate`, `expiryDate`, `version`, `requiresSignature`, `status`, `description`, `pdfName`, `pdfData`, `acknowledgments`, `createdAt`, `updatedAt`, `organizationId`) VALUES
('24abd885-8125-42e3-bc5c-f679da5e1b1f', 'policy 24', 'Ethics & Conduct', 'Human Resources', 'HR Dept', '2026-08-19', NULL, '1.0', 1, 'Active', 'newrtrdytfhgjhj', 'report.pdf', 'data:application/pdf;base64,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ZYwR5hagFEA/4IsbPOEBL/hv3vBeoXLBUs20JlbP5miaDveC5m+YZ79/exlJpPvpzuRHihPAVjCWCmVuZHN0cmVhbQplbmRvYmoKMTggMCBvYmoKPDwKPj4KZW5kb2JqCjE0IDAgb2JqCjw8Ci9Db250ZW50cyBbIDE1IDAgUiAxNiAwIFIgMTcgMCBSIF0KL0Nyb3BCb3ggWyAwLjAgMC4wIDYxMi4wIDc5Mi4wIF0KL01lZGlhQm94IFsgMC4wIDAuMCA2MTIuMCA3OTIuMCBdCi9QYXJlbnQgMiAwIFIKL1Jlc291cmNlcyAxOCAwIFIKL1JvdGF0ZSAwCi9UeXBlIC9QYWdlCj4+CmVuZG9iagoyIDAgb2JqCjw8Ci9Db3VudCAyCi9LaWRzIFsgMyAwIFIgMTQgMCBSIF0KL1R5cGUgL1BhZ2VzCj4+CmVuZG9iagoxIDAgb2JqCjw8Ci9QYWdlcyAyIDAgUgovVHlwZSAvQ2F0YWxvZwo+PgplbmRvYmoKMTkgMCBvYmoKPDwKL0F1dGhvciAoKQovQ3JlYXRpb25EYXRlIChEOjIwMjYwODE1MTgzMzEzKzA1JzMwJykKL01vZERhdGUgKEQ6MjAyNjA4MTUxODMzMTMrMDUnMzAnKQovUHJvZHVjZXIgKE1pY3Jvc29mdDogUHJpbnQgVG8gUERGKQovVGl0bGUgKP7/AFUAbgB0AGkAdABsAGUAZAAgAGQAbwBjAHUAbQBlAG4AdAAgAC0AIABHAG8AbwBnAGwAZQAgAEQAbwBjAHMpCj4+CmVuZG9iagp4cmVmCjAgMjANCjAwMDAwMDAwMDAgNjU1MzUgZg0KMDAwMDI4Mjk0MCAwMDAwMCBuDQowMDAwMjgyODc0IDAwMDAwIG4NCjAwMDAyMzIzMzEgMDAwMDAgbg0KMDAwMDAwMDAwOSAwMDAwMCBuDQowMDAwMDI2MzcwIDAwMDAwIG4NCjAwMDAwNDg4MTQgMDAwMDAgbg0KMDAwMDA3MjcwNCAwMDAwMCBuDQowMDAwMDk4NDA1IDAwMDAwIG4NCjAwMDAxMjUxMTggMDAwMDAgbg0KMDAwMDE1MjU5OCAwMDAwMCBuDQowMDAwMTc5MjM1IDAwMDAwIG4NCjAwMDAyMDY2OTMgMDAwMDAgbg0KMDAwMDIzMjMwOSAwMDAwMCBuDQowMDAwMjgyNjk2IDAwMDAwIG4NCjAwMDAyMzI1NDQgMDAwMDAgbg0KMDAwMDI1NzIxNiAwMDAwMCBuDQowMDAwMjgyNDg1IDAwMDAwIG4NCjAwMDAyODI2NzQgMDAwMDAgbg0KMDAwMDI4Mjk4OSAwMDAwMCBuDQp0cmFpbGVyCjw8Ci9JbmZvIDE5IDAgUgovUm9vdCAxIDAgUgovU2l6ZSAyMAo+PgpzdGFydHhyZWYKMjgzMjA4CiUlRU9GCg==', '0/5', '2026-08-18 11:48:30.944', '2026-08-18 11:48:30.944', NULL);
INSERT INTO `policy` (`id`, `name`, `category`, `department`, `owner`, `effectiveDate`, `expiryDate`, `version`, `requiresSignature`, `status`, `description`, `pdfName`, `pdfData`, `acknowledgments`, `createdAt`, `updatedAt`, `organizationId`) VALUES
('37c6b7b9-aeda-4968-ba5b-a8062f80c43c', 'handbook', 'Internal Policy', 'Human Resources', 'HR Dept', '2026-11-03', NULL, '1.0', 1, 'Active', NULL, NULL, NULL, '0', '2026-11-03 13:13:42.838', '2026-11-03 13:13:42.838', 'c66169a7-8a97-4273-9754-08f3a214195c'),
('f5015509-3495-4fe2-a434-de55b6c2d06c', 'office policy 101', 'Internal Policy', 'Human Resources', 'HR Dept', '2026-09-02', NULL, '1.0', 1, 'Active', 'respect all the employees properly ', NULL, NULL, '0/1', '2026-09-01 10:28:01.948', '2026-09-01 10:28:01.948', 'c66169a7-8a97-4273-9754-08f3a214195c');

-- --------------------------------------------------------

--
-- Table structure for table `policyacknowledgment`
--

CREATE TABLE `policyacknowledgment` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `policyId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pricingfeature`
--

CREATE TABLE `pricingfeature` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `pricingPlanId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `feature` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `displayOrder` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pricingfeature`
--

INSERT INTO `pricingfeature` (`id`, `pricingPlanId`, `feature`, `displayOrder`) VALUES
('088718f9-f155-4882-9c89-2bfca05a5fa1', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'offboarding_exit', 12),
('09585ed9-6edd-4187-8d9b-1595f4175034', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'attendance_leave', 0),
('0d57abe3-4c9b-499c-8530-d15f9cb63653', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'Custom Workflow Automation', 0),
('0d891e5d-f1db-42e6-b3fa-769375335312', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'approval_workflows', 8),
('0f21ec5d-31a8-4079-805b-390d0691a334', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'backup_center', 11),
('10a4324e-243c-4662-a5e0-57c80071b522', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'payroll_operations', 3),
('11b91abc-f8be-4159-8641-bba219f2e1fc', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'support_tickets', 10),
('1d7c0b50-cf5d-43c4-a5d0-94a44e9668b7', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'payroll_operations', 3),
('216d1185-5baf-40dc-bf09-2949d233a3cb', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'support_tickets', 10),
('22beabce-567a-4ff3-84b7-ac0836212950', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'backup_center', 11),
('27c86ca7-7595-4818-bc9d-0ae9bcf2f8e8', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'Email Support', 3),
('2cece2b7-9a3a-4d82-b3ff-496b7d5a446c', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'backup_center', 11),
('2ddd6802-eb49-4ed0-9df3-a2e2f1eb84f0', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'Dedicated Account Manager', 2),
('311e7549-1f5a-4a46-835e-31b5cae446ec', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'shifts_calendars', 2),
('368a2bf9-6518-4916-aa05-4650a808b853', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'attendance_leave', 0),
('383c83f1-eb73-40d4-be8f-0a31c378da2d', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'audit_compliance', 14),
('3922c4d3-5a96-4984-9df8-a555b09b77c9', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'employee_directory', 1),
('39960519-5863-4b89-b9d8-4e3a787d645f', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'Employee Self Service', 0),
('3a0e1734-a039-4d9e-a0ec-7a4ad4687315', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'attendance_leave', 0),
('3fc8e705-97cb-4730-888a-bd449460b6c1', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'benefits_insurance', 4),
('4155c9c8-fffc-40fa-b930-2557aaba73ea', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'performance_kpi', 7),
('42b67804-dd58-433a-a1ba-3250b69d5489', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'approval_workflows', 8),
('440d924f-0af3-4f67-aa91-79cf070ed553', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'shifts_calendars', 2),
('4ccf51ab-9eca-4997-ae17-f6a87f0234dd', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'Unlimited AI Screen credits', 3),
('52a00e1d-d51d-4ea5-bc92-003d5d453992', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'performance_kpi', 7),
('6179fa8f-2d53-4764-b06e-2b0615883036', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'employee_directory', 1),
('620d5226-709e-4989-ad5c-9731c7fc9e55', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'approval_workflows', 8),
('66586dc4-2453-47f8-adb6-e48e1c478e13', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'documents_vault', 9),
('6a816921-92ee-42d4-a2fc-41fb1d39b101', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'audit_compliance', 13),
('6c2b6080-89b3-4d84-8143-5606e2f3ace6', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'payroll_operations', 3),
('6f6fb00f-23c4-4196-9cb1-9a4b8bde71de', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'advanced_reports', 13),
('730f0a53-cb8d-4fd2-b3a7-a9bc1a871eeb', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'employee_directory', 1),
('74426226-d75a-45f5-afb2-abb4bbce523c', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'recruitment_pipeline', 5),
('7e2eb7aa-63f8-461d-ad35-cec639d49f82', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'offboarding_exit', 12),
('830ff260-48f6-458f-83e8-b21e5bf4be46', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'support_tickets', 10),
('8a9621e2-3ebc-49af-a319-e3f60e86b3d5', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'Core Directory & Attendance', 1),
('96a31573-9685-4cc7-b880-23524d53c4f7', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'ai_resume_scoring', 6),
('96fed978-2150-4f8d-b3eb-530aa5899ce2', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'recruitment_pipeline', 5),
('9701db92-9fde-41cd-b931-001c43d64943', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'performance_kpi', 7),
('974225ff-a47e-4c75-a209-496936cf4c9c', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'HIPAA/SOC2 Security Suite', 4),
('b9aebfa6-f769-45d4-8ed5-8fe844a88ac2', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'audit_compliance', 13),
('beb77247-5666-477e-b38f-6b258ee95292', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'ai_resume_scoring', 6),
('c2cbb0e1-2266-4a99-9fcd-1ae18add5ca3', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'offboarding_exit', 12),
('cc82eea8-9b33-4214-be0e-e5a017fb2ce6', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'Biometric/Clock-in Synced Logs', 1),
('d06d5e4f-0902-4cd7-b6a3-6b6045505c9a', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'advanced_reports', 18),
('d0c3b102-546d-4d08-a072-b055a1712025', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'recruitment_pipeline', 5),
('d7f7196a-8e64-43b1-84e5-219d65b32933', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'documents_vault', 9),
('e68e664b-4f6c-4d60-b452-8c3b22b1cedf', 'd388aefd-e63e-43e8-ad9c-be482cd13db2', 'advanced_reports', 14),
('ec690628-1118-4f6a-ab43-30291c58eff3', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'documents_vault', 9),
('f0694e1e-e3e8-458d-b726-5581b5094e69', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'Document Storage (5GB)', 2),
('f0772e7e-1e02-4d3b-9e18-93b82721c1ee', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'ai_resume_scoring', 6),
('f51ddbbf-7f1b-45e7-9807-606ab69abdfb', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'benefits_insurance', 4),
('f66ed8bf-74b3-485e-85d2-8e184dafef45', '96c67b6c-d30b-4ac1-b889-f44437572e02', 'benefits_insurance', 4),
('faf26a91-01d7-4602-bd29-adc04f5b1a90', '58035c8d-9f0f-4b02-bee0-abd34684e377', 'shifts_calendars', 2);

-- --------------------------------------------------------

--
-- Table structure for table `pricingplan`
--

CREATE TABLE `pricingplan` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `monthlyPrice` double NOT NULL,
  `yearlyPrice` double NOT NULL,
  `currency` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `billingCycle` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Monthly',
  `trialDays` int NOT NULL DEFAULT '14',
  `maxEmployees` int NOT NULL DEFAULT '100',
  `maxAdmins` int NOT NULL DEFAULT '3',
  `storageLimit` int NOT NULL DEFAULT '10',
  `aiCredits` int DEFAULT '0',
  `supportLevel` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Standard',
  `buttonText` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Start Trial',
  `buttonLink` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '/login',
  `isPopular` tinyint(1) NOT NULL DEFAULT '0',
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `displayOrder` int NOT NULL DEFAULT '0',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pricingplan`
--

INSERT INTO `pricingplan` (`id`, `name`, `description`, `monthlyPrice`, `yearlyPrice`, `currency`, `billingCycle`, `trialDays`, `maxEmployees`, `maxAdmins`, `storageLimit`, `aiCredits`, `supportLevel`, `buttonText`, `buttonLink`, `isPopular`, `isActive`, `displayOrder`, `createdAt`, `updatedAt`) VALUES
('58035c8d-9f0f-4b02-bee0-abd34684e377', 'Starterrrrrrrr', 'Essential HR tools for small growing teams.', 0, 140, 'USD', 'Both', 14, 150, 2, 5, 50, 'Email Support', 'Start Free Trial', '/login', 1, 1, 2, '2026-08-04 11:13:52.686', '2026-11-19 11:53:33.668'),
('96c67b6c-d30b-4ac1-b889-f44437572e02', 'Enterprise', 'Tailored security, unlimited scaling, and full features.', 0, 948, 'USD', 'Both', 30, 9999, 99, 500, 5000, 'Dedicated Account Manager', 'Contact Enterprise', '/book-demo', 0, 1, 1, '2026-08-04 11:13:52.787', '2026-11-19 11:53:19.590'),
('d388aefd-e63e-43e8-ad9c-be482cd13db2', 'Professional', 'Advanced automation & analytics for scaling firms.', 0, 372, 'USD', 'Both', 14, 100, 5, 25, 500, 'Priority 24/7 Support', 'Get Professional', '/login', 1, 1, 0, '2026-08-04 11:13:52.761', '2026-11-19 11:51:28.090');

-- --------------------------------------------------------

--
-- Table structure for table `salaryband`
--

CREATE TABLE `salaryband` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `minSalary` double NOT NULL,
  `maxSalary` double NOT NULL,
  `recommendedSalary` double DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salarycomponent`
--

CREATE TABLE `salarycomponent` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Earning',
  `calculationType` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Fixed',
  `calculationBase` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `sequence` int NOT NULL DEFAULT '0',
  `isTaxable` tinyint(1) NOT NULL DEFAULT '1',
  `isAutoBalance` tinyint(1) NOT NULL DEFAULT '0',
  `isEmployerContribution` tinyint(1) NOT NULL DEFAULT '0',
  `isEmployeeDeduction` tinyint(1) NOT NULL DEFAULT '0',
  `roundingRule` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Nearest',
  `displayOrder` int NOT NULL DEFAULT '0',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `salarycomponent`
--

INSERT INTO `salarycomponent` (`id`, `organizationId`, `name`, `code`, `category`, `calculationType`, `calculationBase`, `value`, `formula`, `sequence`, `isTaxable`, `isAutoBalance`, `isEmployerContribution`, `isEmployeeDeduction`, `roundingRule`, `displayOrder`, `status`, `createdAt`, `updatedAt`) VALUES
('1f3f6b87-a183-4513-b537-8dc26ec06013', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'House Rent Allowance', 'HRA', 'Earning', 'Percentage', 'Basic', '40', NULL, 2, 1, 0, 0, 0, 'Nearest', 0, 'Active', '2026-11-19 06:12:29.351', '2026-11-19 06:12:29.351'),
('21145d87-f6b4-4d81-9d12-b03f7a4a24e4', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'Special Allowance', 'SPECIAL_ALLOWANCE', 'Earning', 'Auto Balance', 'CTC', '0', NULL, 3, 1, 1, 0, 0, 'Nearest', 0, 'Active', '2026-11-19 06:12:29.361', '2026-11-19 06:12:29.361'),
('29ef4cf9-6afd-4d57-a5fd-b6c54ba27167', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Conveyance Allowance', 'CONVEYANCE_40CD6B', 'Earning', 'Fixed', 'CTC', '1600', NULL, 4, 0, 0, 0, 0, 'Nearest', 0, 'Active', '2026-11-23 17:52:47.738', '2026-11-23 17:52:47.738'),
('2ac9eeff-5d1b-43a2-a08e-b540705e140e', '40cd6be6-6378-428d-9f12-721eaae8826a', 'House Rent Allowance', 'HRA_40CD6B', 'Earning', 'Percentage', 'Basic', '40', NULL, 2, 1, 0, 0, 0, 'Nearest', 0, 'Active', '2026-11-23 17:52:47.708', '2026-11-23 17:52:47.708'),
('464b5e09-31f2-4b2f-a41f-e045dc376b7d', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'Medical Allowance', 'MEDICAL', 'Earning', 'Fixed', 'CTC', '1250', NULL, 5, 0, 0, 0, 0, 'Nearest', 0, 'Active', '2026-11-19 06:12:29.374', '2026-11-19 06:12:29.374'),
('564799ea-c6bb-4b16-af28-d2c58f9650f6', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'Basic Salary', 'BASIC', 'Earning', 'Percentage', 'CTC', '50', NULL, 1, 1, 0, 0, 0, 'Nearest', 0, 'Active', '2026-11-19 06:12:29.342', '2026-11-19 06:12:29.342'),
('6de5fb93-b2b1-4628-8a3e-ab8b67808ee3', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'Conveyance Allowance', 'CONVEYANCE', 'Earning', 'Fixed', 'CTC', '1600', NULL, 4, 0, 0, 0, 0, 'Nearest', 0, 'Active', '2026-11-19 06:12:29.368', '2026-11-19 06:12:29.368'),
('88c3695f-eb71-49a5-92b7-b4c0f0ebbcf8', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Special Allowance', 'SPECIAL_ALLOWANCE_40CD6B', 'Earning', 'Auto Balance', 'CTC', '0', NULL, 3, 1, 1, 0, 0, 'Nearest', 0, 'Active', '2026-11-23 17:52:47.723', '2026-11-23 17:52:47.723'),
('a78fac65-b866-4e75-816c-67f1277b80a5', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Basic Salary', 'BASIC_40CD6B', 'Earning', 'Percentage', 'CTC', '50', NULL, 1, 1, 0, 0, 0, 'Nearest', 0, 'Active', '2026-11-23 17:52:47.691', '2026-11-23 17:52:47.691'),
('af9453b0-1dad-4ea2-89e2-7732a075b94d', 'c66169a7-8a97-4273-9754-08f3a214195c', 'Fahhhhh', 'DWSA0292', 'Deduction', 'Fixed', 'Basic', '100', '', 0, 1, 1, 0, 1, 'Nearest', 0, 'Active', '2026-08-19 07:05:52.409', '2026-08-19 07:05:52.409'),
('b98ac617-b789-46e6-9ed5-a9c8d2c26efa', 'c66169a7-8a97-4273-9754-08f3a214195c', 'bbbbbbb', 'JJJJ', 'Deduction', 'Manual', 'Gross', 'nnnn', '', 0, 1, 0, 0, 1, 'Nearest', 0, 'Active', '2026-08-04 10:55:36.484', '2026-08-04 10:55:36.484'),
('c3d503e5-6d7e-4384-9858-0608052b09d0', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Medical Allowance', 'MEDICAL_40CD6B', 'Earning', 'Fixed', 'CTC', '1250', NULL, 5, 0, 0, 0, 0, 'Nearest', 0, 'Active', '2026-11-23 17:52:47.749', '2026-11-23 17:52:47.749'),
('e2dbe1d6-8fa4-460e-9e7a-d078441bdc66', 'c66169a7-8a97-4273-9754-08f3a214195c', 'nhujjjjjj', '67890', 'Deduction', 'Manual', 'Gross', '67899', '', 0, 1, 0, 0, 1, 'Nearest', 0, 'Active', '2026-08-04 12:40:22.138', '2026-08-04 12:40:22.138');

-- --------------------------------------------------------

--
-- Table structure for table `salaryincrementrequest`
--

CREATE TABLE `salaryincrementrequest` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `requestedSalary` double NOT NULL,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `effectiveDate` datetime(3) NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `workflowId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salarystructure`
--

CREATE TABLE `salarystructure` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `country` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `currency` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USD',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `isDefault` tinyint(1) NOT NULL DEFAULT '0',
  `currentVersionId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `salarystructure`
--

INSERT INTO `salarystructure` (`id`, `organizationId`, `name`, `description`, `country`, `state`, `currency`, `status`, `isDefault`, `currentVersionId`, `createdAt`, `updatedAt`) VALUES
('0996f76f-4a11-4a93-90a9-af97ec0c2124', 'c66169a7-8a97-4273-9754-08f3a214195c', 'Daily wages', 'The salary got must be by daily working', NULL, NULL, 'USD', 'Active', 1, '44f08f38-b734-4e16-bcff-e73a7b797d3c', '2026-08-19 07:03:45.132', '2026-08-19 07:03:45.188'),
('0cc8b5eb-559e-4bfb-85be-28683eca7780', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Standard Executive CTC Structure', 'Standard enterprise CTC breakdown template with Basic, HRA, and Special Allowance', NULL, NULL, 'USD', 'Active', 1, '56be07ee-4383-48eb-a2f9-d1c39570da54', '2026-11-23 17:52:47.810', '2026-11-23 17:52:47.834'),
('324401e9-de7c-4330-a8d8-4a688a218249', 'c66169a7-8a97-4273-9754-08f3a214195c', 'nnnnn', 'nnnnn', NULL, NULL, 'USD', 'Active', 0, '176906b4-68b2-422f-867d-49e6b80dcecc', '2026-08-04 11:16:21.481', '2026-08-04 11:16:21.503'),
('5b8d3656-ced0-46cb-985f-db4ebe7d1079', 'c66169a7-8a97-4273-9754-08f3a214195c', 'nnnnnnn', 'bbnnnnn', NULL, NULL, 'USD', 'Active', 0, '059bd0a5-fde0-4278-9571-532b346d0592', '2026-08-04 11:20:59.843', '2026-08-19 07:03:45.090'),
('990b7ce0-ff2d-45dc-9b7d-66e271558b4a', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'Standard Executive CTC Structure', 'Standard enterprise CTC breakdown template with Basic, HRA, and Special Allowance', NULL, NULL, 'USD', 'Active', 1, 'b425cce5-11ab-4df0-80be-6776cc2945a6', '2026-11-19 06:12:29.409', '2026-11-19 06:12:29.421'),
('cb33bbf6-943d-43c9-a617-72b202e8cabd', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Standard Executive CTC Structure', 'Standard enterprise CTC breakdown template with Basic, HRA, and Special Allowance', NULL, NULL, 'USD', 'Active', 1, '12cb5693-d56b-4653-bbb5-b08b71ee701e', '2026-11-23 17:52:47.807', '2026-11-23 17:52:47.824');

-- --------------------------------------------------------

--
-- Table structure for table `salarystructurecomponent`
--

CREATE TABLE `salarystructurecomponent` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `versionId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `componentId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sequence` int NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `calculationType` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `calculationBase` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `value` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `formula` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `salarystructurecomponent`
--

INSERT INTO `salarystructurecomponent` (`id`, `versionId`, `componentId`, `sequence`, `category`, `calculationType`, `calculationBase`, `value`, `formula`, `createdAt`, `updatedAt`) VALUES
('0962b7a8-437d-4afa-96d0-ded959d02115', '12cb5693-d56b-4653-bbb5-b08b71ee701e', 'a78fac65-b866-4e75-816c-67f1277b80a5', 2, 'Earning', 'Percentage', 'CTC', '50', NULL, '2026-11-23 17:52:47.815', '2026-11-23 17:52:47.815'),
('0e5ab1f3-4992-4683-ae9f-f7dc2027c668', '059bd0a5-fde0-4278-9571-532b346d0592', 'b98ac617-b789-46e6-9ed5-a9c8d2c26efa', 1, 'Deduction', 'Manual', 'Gross', 'nnnn', '', '2026-08-04 11:20:59.871', '2026-08-04 11:20:59.871'),
('1da0dd27-2bff-4f65-b2ce-4d3a37d337b1', '56be07ee-4383-48eb-a2f9-d1c39570da54', 'a78fac65-b866-4e75-816c-67f1277b80a5', 1, 'Earning', 'Percentage', 'CTC', '50', NULL, '2026-11-23 17:52:47.819', '2026-11-23 17:52:47.819'),
('438a1ce3-7aba-4cc4-8532-8577c01abc73', '56be07ee-4383-48eb-a2f9-d1c39570da54', '88c3695f-eb71-49a5-92b7-b4c0f0ebbcf8', 3, 'Earning', 'Auto Balance', 'CTC', '0', NULL, '2026-11-23 17:52:47.819', '2026-11-23 17:52:47.819'),
('5f9fd1e5-048c-4d47-987f-efe1258a6ac2', 'b425cce5-11ab-4df0-80be-6776cc2945a6', '564799ea-c6bb-4b16-af28-d2c58f9650f6', 1, 'Earning', 'Percentage', 'CTC', '50', NULL, '2026-11-19 06:12:29.414', '2026-11-19 06:12:29.414'),
('62961cd8-abc3-410b-9b25-dd6d62f8d77c', 'b425cce5-11ab-4df0-80be-6776cc2945a6', '464b5e09-31f2-4b2f-a41f-e045dc376b7d', 5, 'Earning', 'Fixed', 'CTC', '1250', NULL, '2026-11-19 06:12:29.414', '2026-11-19 06:12:29.414'),
('7a6ceb99-eafc-462e-9f20-8eaecd018626', 'b425cce5-11ab-4df0-80be-6776cc2945a6', '1f3f6b87-a183-4513-b537-8dc26ec06013', 2, 'Earning', 'Percentage', 'Basic', '40', NULL, '2026-11-19 06:12:29.414', '2026-11-19 06:12:29.414'),
('87052196-d190-478e-a3ea-d862da8d4fbb', '12cb5693-d56b-4653-bbb5-b08b71ee701e', 'a78fac65-b866-4e75-816c-67f1277b80a5', 3, 'Earning', 'Percentage', 'CTC', '50', NULL, '2026-11-23 17:52:47.815', '2026-11-23 17:52:47.815'),
('974ffeeb-ed39-4c32-ae8a-c411d396e5d8', 'b425cce5-11ab-4df0-80be-6776cc2945a6', '6de5fb93-b2b1-4628-8a3e-ab8b67808ee3', 4, 'Earning', 'Fixed', 'CTC', '1600', NULL, '2026-11-19 06:12:29.414', '2026-11-19 06:12:29.414'),
('a1a03a8b-676b-4a1a-b471-7c9c9b65216e', '56be07ee-4383-48eb-a2f9-d1c39570da54', 'a78fac65-b866-4e75-816c-67f1277b80a5', 5, 'Earning', 'Percentage', 'CTC', '50', NULL, '2026-11-23 17:52:47.819', '2026-11-23 17:52:47.819'),
('a81e7862-41f8-4125-a21f-763cf87ebab6', '12cb5693-d56b-4653-bbb5-b08b71ee701e', 'a78fac65-b866-4e75-816c-67f1277b80a5', 1, 'Earning', 'Percentage', 'CTC', '50', NULL, '2026-11-23 17:52:47.815', '2026-11-23 17:52:47.815'),
('ae55d3e1-4d3e-49a0-944d-bcc6dc46efad', '12cb5693-d56b-4653-bbb5-b08b71ee701e', 'c3d503e5-6d7e-4384-9858-0608052b09d0', 5, 'Earning', 'Fixed', 'CTC', '1250', NULL, '2026-11-23 17:52:47.815', '2026-11-23 17:52:47.815'),
('b1d50f9e-f55f-415e-9c2f-10acf88e66a8', '44f08f38-b734-4e16-bcff-e73a7b797d3c', 'e2dbe1d6-8fa4-460e-9e7a-d078441bdc66', 1, 'Deduction', 'Manual', 'Gross', '67899', '', '2026-08-19 07:03:45.168', '2026-08-19 07:03:45.168'),
('d224512f-97d5-4c95-ad9e-5fa89b5bc8b6', '56be07ee-4383-48eb-a2f9-d1c39570da54', 'a78fac65-b866-4e75-816c-67f1277b80a5', 4, 'Earning', 'Percentage', 'CTC', '50', NULL, '2026-11-23 17:52:47.819', '2026-11-23 17:52:47.819'),
('e355b431-1641-4ffa-87a3-c5721fc2f8f2', '12cb5693-d56b-4653-bbb5-b08b71ee701e', '29ef4cf9-6afd-4d57-a5fd-b6c54ba27167', 4, 'Earning', 'Fixed', 'CTC', '1600', NULL, '2026-11-23 17:52:47.815', '2026-11-23 17:52:47.815'),
('f88c3a31-ae8c-42ba-8c0a-44c74973a36d', '56be07ee-4383-48eb-a2f9-d1c39570da54', '2ac9eeff-5d1b-43a2-a08e-b540705e140e', 2, 'Earning', 'Percentage', 'Basic', '40', NULL, '2026-11-23 17:52:47.819', '2026-11-23 17:52:47.819'),
('f9a729dc-0ed7-42b0-8bcc-289d3c1d940b', 'b425cce5-11ab-4df0-80be-6776cc2945a6', '21145d87-f6b4-4d81-9d12-b03f7a4a24e4', 3, 'Earning', 'Auto Balance', 'CTC', '0', NULL, '2026-11-19 06:12:29.414', '2026-11-19 06:12:29.414'),
('fe5bdeb9-3046-451e-b190-aca25b3b0b6c', '176906b4-68b2-422f-867d-49e6b80dcecc', 'b98ac617-b789-46e6-9ed5-a9c8d2c26efa', 1, 'Deduction', 'Manual', 'Gross', 'nnnn', '', '2026-08-04 11:16:21.494', '2026-08-04 11:16:21.494');

-- --------------------------------------------------------

--
-- Table structure for table `salarystructureversion`
--

CREATE TABLE `salarystructureversion` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `structureId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `version` int NOT NULL,
  `effectiveFrom` datetime(3) DEFAULT NULL,
  `effectiveTo` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `salarystructureversion`
--

INSERT INTO `salarystructureversion` (`id`, `structureId`, `version`, `effectiveFrom`, `effectiveTo`, `createdAt`, `updatedAt`) VALUES
('059bd0a5-fde0-4278-9571-532b346d0592', '5b8d3656-ced0-46cb-985f-db4ebe7d1079', 1, '2026-08-04 11:20:59.842', NULL, '2026-08-04 11:20:59.843', '2026-08-04 11:20:59.843'),
('12cb5693-d56b-4653-bbb5-b08b71ee701e', 'cb33bbf6-943d-43c9-a617-72b202e8cabd', 1, '2026-11-23 17:52:47.814', NULL, '2026-11-23 17:52:47.815', '2026-11-23 17:52:47.815'),
('176906b4-68b2-422f-867d-49e6b80dcecc', '324401e9-de7c-4330-a8d8-4a688a218249', 1, '2026-08-04 11:16:21.478', NULL, '2026-08-04 11:16:21.481', '2026-08-04 11:16:21.481'),
('44f08f38-b734-4e16-bcff-e73a7b797d3c', '0996f76f-4a11-4a93-90a9-af97ec0c2124', 1, '2026-08-19 07:03:45.131', NULL, '2026-08-19 07:03:45.132', '2026-08-19 07:03:45.132'),
('56be07ee-4383-48eb-a2f9-d1c39570da54', '0cc8b5eb-559e-4bfb-85be-28683eca7780', 1, '2026-11-23 17:52:47.819', NULL, '2026-11-23 17:52:47.819', '2026-11-23 17:52:47.819'),
('b425cce5-11ab-4df0-80be-6776cc2945a6', '990b7ce0-ff2d-45dc-9b7d-66e271558b4a', 1, '2026-11-19 06:12:29.413', NULL, '2026-11-19 06:12:29.414', '2026-11-19 06:12:29.414');

-- --------------------------------------------------------

--
-- Table structure for table `shift`
--

CREATE TABLE `shift` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `startTime` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `endTime` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `breakDurationMin` int NOT NULL DEFAULT '60',
  `workingHoursMin` int NOT NULL DEFAULT '480',
  `graceInMin` int NOT NULL DEFAULT '15',
  `graceOutMin` int NOT NULL DEFAULT '15',
  `isDefault` tinyint(1) NOT NULL DEFAULT '0',
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shift`
--

INSERT INTO `shift` (`id`, `name`, `startTime`, `endTime`, `breakDurationMin`, `workingHoursMin`, `graceInMin`, `graceOutMin`, `isDefault`, `organizationId`, `createdAt`, `updatedAt`) VALUES
('0181f8a2-1f65-445d-a217-63b7e9a04ca1', 'Evening Shift', '14:00', '23:00', 60, 480, 15, 15, 0, 'c66169a7-8a97-4273-9754-08f3a214195c', '2026-09-09 19:24:37.142', '2026-09-09 19:24:37.142'),
('0d6647d3-e374-4251-adb7-7e084e251676', 'Standard Morning Shift', '09:00', '18:00', 60, 480, 15, 15, 1, '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', '2026-11-19 06:12:29.312', '2026-11-19 06:12:29.312'),
('1d315029-71f0-4747-b38f-3197146cc46d', 'Evening Shift', '14:00', '23:00', 60, 480, 15, 15, 0, '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', '2026-11-19 06:12:29.312', '2026-11-19 06:12:29.312'),
('436b399f-690f-4fda-968d-40b2695ccd77', 'Evening Shift', '14:00', '23:00', 60, 480, 15, 15, 0, '40cd6be6-6378-428d-9f12-721eaae8826a', '2026-11-23 17:52:47.634', '2026-11-23 17:52:47.634'),
('581112d1-4fd1-4f3b-91e5-0a698d57e975', 'Standard Morning Shift', '09:00', '18:00', 60, 480, 15, 15, 1, 'c66169a7-8a97-4273-9754-08f3a214195c', '2026-09-09 19:24:37.142', '2026-09-09 19:24:37.142'),
('6539df0a-ea80-4857-8037-3191223d905b', 'Evening Shift', '14:00', '23:00', 60, 480, 15, 15, 0, 'f50274d6-9d24-4a2c-a57a-54e450c7f520', '2026-09-17 11:50:41.435', '2026-09-17 11:50:41.435'),
('674e5f8e-645c-4652-98ce-efd694bef9d2', 'Standard Morning Shift', '09:00', '18:00', 60, 480, 15, 15, 1, '40cd6be6-6378-428d-9f12-721eaae8826a', '2026-11-23 17:52:47.634', '2026-11-23 17:52:47.634'),
('85a83735-1530-4e3f-a1d2-3c4bf200d2d4', 'Standard Morning Shift', '09:00', '18:00', 60, 480, 15, 15, 1, 'f50274d6-9d24-4a2c-a57a-54e450c7f520', '2026-09-17 11:50:41.435', '2026-09-17 11:50:41.435');

-- --------------------------------------------------------

--
-- Table structure for table `supportticket`
--

CREATE TABLE `supportticket` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `userId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('OPEN','IN_PROGRESS','RESOLVED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'OPEN',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `supportticket`
--

INSERT INTO `supportticket` (`id`, `userId`, `subject`, `category`, `priority`, `status`, `createdAt`) VALUES
('b48ee626-7105-43e1-83bd-a1c3684872e4', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'uyhjmbn', 'Hardware Request', 'High', 'OPEN', '2026-09-01 11:20:24.139'),
('de1eb0bb-22ab-4f96-92cd-50753024c631', 'f2cd7c13-e81a-4fe6-a35a-18c52c8bea57', 'hi', 'General', 'Medium', 'OPEN', '2026-11-03 12:34:24.412');

-- --------------------------------------------------------

--
-- Table structure for table `task`
--

CREATE TABLE `task` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `employeeId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `priority` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Medium',
  `dueDate` datetime(3) DEFAULT NULL,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `task`
--

INSERT INTO `task` (`id`, `employeeId`, `title`, `description`, `status`, `priority`, `dueDate`, `createdAt`, `updatedAt`) VALUES
('196594fa-2d18-4884-9283-1f19e1267abc', 'd957725e-7699-4ff8-89eb-2112caac3a0e', 'john', NULL, 'In Progress', 'High', '2026-09-02 00:00:00.000', '2026-09-01 11:25:00.898', '2026-09-01 11:25:15.628'),
('73bcfa99-30c7-4d1b-b820-065defb38045', 'd957725e-7699-4ff8-89eb-2112caac3a0e', 'iuytre', NULL, 'Completed', 'Medium', '2026-09-02 00:00:00.000', '2026-09-01 11:23:49.535', '2026-09-01 11:36:32.714');

-- --------------------------------------------------------

--
-- Table structure for table `taxrule`
--

CREATE TABLE `taxrule` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slabs` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `taxrule`
--

INSERT INTO `taxrule` (`id`, `organizationId`, `name`, `country`, `state`, `slabs`, `status`, `createdAt`, `updatedAt`) VALUES
('0e79f1da-09fe-420b-92be-50cbe42e4a9a', '40cd6be6-6378-428d-9f12-721eaae8826a', 'IT Tax Rule (Progressive)', 'India', NULL, '[{\"min\":0,\"max\":250000,\"rate\":0,\"baseTax\":0},{\"min\":250000,\"max\":500000,\"rate\":5,\"baseTax\":0},{\"min\":500000,\"max\":1000000,\"rate\":20,\"baseTax\":12500},{\"min\":1000000,\"max\":null,\"rate\":30,\"baseTax\":112500}]', 'Active', '2026-11-23 17:52:47.792', '2026-11-23 17:52:47.792'),
('7bed0418-2de4-4aa8-a17e-6cce4ee1d4a8', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'IT Tax Rule (Progressive)', 'India', NULL, '[{\"min\":0,\"max\":250000,\"rate\":0,\"baseTax\":0},{\"min\":250000,\"max\":500000,\"rate\":5,\"baseTax\":0},{\"min\":500000,\"max\":1000000,\"rate\":20,\"baseTax\":12500},{\"min\":1000000,\"max\":null,\"rate\":30,\"baseTax\":112500}]', 'Active', '2026-11-19 06:12:29.397', '2026-11-19 06:12:29.397'),
('e3503b43-a5d7-429b-a89d-b3367f7b9745', 'c66169a7-8a97-4273-9754-08f3a214195c', 'IT tax rule ', 'india', 'indore', 'frkjsndscjv iuewfhe eaiodcc ccudfascc  u osjhfd frfjs j;oid [w9ofp bz lhdieuhv iuldsh flun  ohf iud vulhd COdjeo fviosd', 'Active', '2026-09-01 10:06:47.726', '2026-09-01 10:06:47.726');

-- --------------------------------------------------------

--
-- Table structure for table `ticketmessage`
--

CREATE TABLE `ticketmessage` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ticketId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `senderId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `attachmentUrl` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ticketmessage`
--

INSERT INTO `ticketmessage` (`id`, `ticketId`, `senderId`, `text`, `attachmentUrl`, `createdAt`) VALUES
('1a1f1397-448f-4ba7-9172-1ec497293c26', 'de1eb0bb-22ab-4f96-92cd-50753024c631', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'test', NULL, '2026-11-03 12:34:24.412'),
('b41401c2-4bba-4c18-9fbb-d5907e0c385f', 'b48ee626-7105-43e1-83bd-a1c3684872e4', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'hey', NULL, '2026-09-01 11:20:34.771'),
('f6530f88-72a4-49dd-b388-cc38ef61f232', 'b48ee626-7105-43e1-83bd-a1c3684872e4', 'bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'htygj', NULL, '2026-09-01 11:20:24.139');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `passwordHash` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('SUPERADMIN','ADMIN','HR','MANAGER','EMPLOYEE','CANDIDATE') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'EMPLOYEE',
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL,
  `organizationId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customRoleId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `email`, `passwordHash`, `role`, `isActive`, `status`, `createdAt`, `updatedAt`, `organizationId`, `customRoleId`) VALUES
('121a90fd-f7db-4f72-8cd3-f3e6dbd1c189', 'testing@demo.com', '$2b$10$0yljDMpa8xMQLkowGZL7ieWTJOhUAMt2YAUdEVmv7LtZx3rPoK5C.', 'EMPLOYEE', 1, 'Active', '2026-09-17 07:59:02.024', '2026-09-17 07:59:02.024', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('32868057-bf62-4dcf-ae49-dccef6fce39c', 'jon@123gmail.com', '$2b$10$msOZ5RWcIUqd8cLgAfSpbuJN3oVNoW2/jo7KRBO1WdD5g4hUhuda2', 'EMPLOYEE', 1, 'Active', '2026-11-27 07:24:14.279', '2026-11-27 07:24:14.279', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('33e794a3-9104-4f1c-9eaa-d1b07704f401', 'mango@gmail.com', '$2b$10$9L6bASVNmrKZ1V1/dqDsQOiM1Y6Z1E6f/MKCvqr81vEAtoEGZw3iK', 'MANAGER', 1, 'Active', '2026-09-18 05:32:49.441', '2026-09-18 05:32:49.441', 'f50274d6-9d24-4a2c-a57a-54e450c7f520', NULL),
('34192d9f-250d-449b-99a0-4fe5d86420c2', 'malini@evgahcm.com', '$2b$10$O4EdKrBg7AjyfV94nSDx1.j20Wazwhqa1pYh2uaA77yS0ej44CRfm', 'ADMIN', 1, 'Active', '2026-11-23 17:51:37.567', '2026-11-23 17:51:37.567', '40cd6be6-6378-428d-9f12-721eaae8826a', NULL),
('3a3fea8d-dc61-4cb8-be2b-b2eac76bb136', 'one@gmail.com', '$2b$10$kHOv1GFeGpCI/kjrNTpjAewYMoHfnMMoff/2epZShYsvNWlfDKdJ6', 'EMPLOYEE', 1, 'Active', '2026-09-18 04:54:28.013', '2026-09-18 04:54:28.013', 'f50274d6-9d24-4a2c-a57a-54e450c7f520', NULL),
('406e02a7-6797-40ee-9bfc-0c6fe5044564', 'chai@gmail.com', '$2b$10$x199rXOktZpLHV/UzeiZw.rLCpP6cT6MjLJKJTk4DhxhwNAun1Ld6', 'EMPLOYEE', 1, 'Active', '2026-08-19 06:59:57.235', '2026-09-01 10:02:35.306', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('4d7fe6b4-6125-4c9d-9e93-7812ae4b490a', 'test_prov_1795066848351@gmail.com', '$2b$10$PwZmlquJ/ZCIIzpSM7iSCOs792NPHRhyIxDVSmaBVkhrOyqZxf1bq', 'ADMIN', 1, 'Active', '2026-11-19 05:40:49.347', '2026-11-19 05:40:49.347', '3c5bbc75-52ba-4b82-a252-92942eebc4d3', NULL),
('54a85c43-e6c3-49b1-897f-f531058be717', 'asdf@gmail.com', '$2b$10$qPNS8s5bSLxKEXSx8YG6Iu3SdFujrPcXrVXBXEbOWBUQIEAoGXTrS', 'CANDIDATE', 1, 'Active', '2026-09-01 11:05:41.048', '2026-09-01 11:05:41.048', 'c66169a7-8a97-4273-9754-08f3a214195c', 'a0e867ce-801c-406a-91c2-709af7b24971'),
('579f79f4-42f4-4d6e-81e2-ec3e0f80151a', 'newcandi@gmail.com', '$2b$10$Nfi9NXXYdSpg8XI1jblvH.6tMxSVMNUKpI/0xB0UlezC5TFDQtvm6', 'EMPLOYEE', 1, 'Active', '2026-09-18 05:10:15.353', '2026-09-18 05:55:00.363', 'f50274d6-9d24-4a2c-a57a-54e450c7f520', NULL),
('61bd0bff-e0a9-44ee-a7ba-dd7cc6872f76', 'admin@hcm.ai', '$2b$10$8JZtG9hGIaOJbbnxk2gSNeHQs2AK2GAYowG33iDSEJhIFbyqHuz2m', 'ADMIN', 1, 'Active', '2026-08-20 16:31:02.820', '2026-08-31 06:39:49.282', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('61de7fd2-016a-4bb6-a382-f43037e41307', 'qwerty@gmail.com', '$2b$10$LcX.vLR2v6whxgsPtZlVz.kQRKGJvxY4qEVAeKE1jx3eux4zfUfs6', 'CANDIDATE', 1, 'Active', '2026-08-05 08:43:01.480', '2026-08-05 08:43:01.480', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('64d79bb3-92a8-4f1d-9144-487dc0c06bda', 'superadmin@hcm.ai', '$2b$10$mBUtZIaHcZpEZemwumSJZuPPiSL6OtfiWqSzG99HFeOmK1AnUbB9y', 'SUPERADMIN', 1, 'Active', '2026-08-04 10:33:49.084', '2026-08-31 06:12:51.662', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('8070572e-723c-46b2-a17a-10825a1bb7a5', 'kukatip@gmail.com', '$2b$10$TvvBbsoar5yrjXSBxEGow.LIqDAvvmgjFFItQ38o9IWjOBATUaAsm', 'ADMIN', 1, 'Active', '2026-11-02 17:26:19.826', '2026-11-02 17:26:19.826', '77b03c4e-7cd8-41de-b072-80138625e6f1', NULL),
('82849783-af0f-4129-a9f9-f5edf0757024', 'prernav250@gmail.com', '$2b$10$0G55.2KklSLpPklHEa.dvee1Q0dnVMU.siryZQK9NDi9ptnVibBD6', 'ADMIN', 1, 'Active', '2026-11-19 07:06:00.866', '2026-11-19 07:06:00.866', '85f5eac2-c0f5-41f2-872f-1c94d2d4dd99', NULL),
('8538faa7-cca4-44ab-b977-727323180c29', 'r@gmail.com', '$2b$10$Ky9T2tYt63Rmwmwg0cXSAeFrcwlZi/WdadL.HAlWNlSXeIPunyxlu', 'EMPLOYEE', 1, 'Active', '2026-09-01 10:49:38.165', '2026-09-01 10:49:38.165', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('919bf799-7654-424d-b92e-dd29c33f83a4', 'employee@hcm.ai', '$2b$10$zq/I/3C8twemNRd8vvSQW.MfmoQc1HxdEjFqd6I0P7Ytw3iQQ7tLO', 'EMPLOYEE', 1, 'Active', '2026-08-20 16:35:44.311', '2026-09-28 11:03:09.139', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('9235a26d-cd0e-4e54-8fc5-a9ea27068aa6', 'hr@gmail.com', '$2b$10$nCOlc0Fvh8/CCyC9zYagGuzSrap8iDDe7oOsk1PWd79G/WicKlQOi', 'HR', 1, 'Active', '2026-09-18 04:56:16.425', '2026-09-18 04:56:16.425', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('930fc794-bd07-4be0-ae75-06a22d3d33bf', 'onlineraj5985@gmail.com', '$2b$10$3MELgjyxZO2jEbNc16xHk.j428Xk.MQmyBnxUV7jN8Y11Uv2fI2vK', 'ADMIN', 1, 'Active', '2026-11-19 11:50:54.308', '2026-11-19 11:50:54.308', '224c03ba-74be-41ff-ab5e-9c41c0defe14', NULL),
('94d76ccb-bbfb-49d4-b8e8-c89507496bd8', 'test_demo_1793953353436@example.com', 'INVITED_PENDING_PASSWORD', 'ADMIN', 0, 'Pending', '2026-11-06 08:22:38.096', '2026-11-06 08:22:38.096', '308fc17a-8051-497d-950b-da04c56e8faf', NULL),
('9a378bd7-ac0f-426a-8171-365f461625fc', 'ritikgawde9@gmail.com', '$2b$10$TLdzUsG.KxxJcFnG210YoeBkj/5XgJn/yk2IPYRqz4MK/LlxLtMfq', 'ADMIN', 1, 'Active', '2026-09-17 11:49:13.164', '2026-09-17 11:49:13.164', 'f50274d6-9d24-4a2c-a57a-54e450c7f520', NULL),
('b6327d4c-72c6-4894-bc01-b93d81d49e8e', 'harshjain04055@gmail.com', '$2b$10$nvbxyW72LpIzr6TFMvYV1Opw2qHk8wI7saqox8CV2eakR98hfGaba', 'ADMIN', 1, 'Active', '2026-11-19 06:12:07.066', '2026-11-19 06:12:07.066', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', NULL),
('bec710b7-fcb8-4103-99ac-8e737b7cd5ae', 'hr@hcm.ai', '$2b$10$HM3b/q/O1QSR.4595OnhpOfdIVWEVVmutfehuxMZJTjZnhpN8o/Nm', 'HR', 1, 'Active', '2026-08-04 10:33:49.118', '2026-09-03 09:35:30.805', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('ca5044a1-4575-4ad9-8f4b-81d53a5b6089', 'newhr@gmail.com', '$2b$10$wd0jN1W9PfWwctKeJdLmgevqMQ2z6Tkc8uGMUeq2GJtToCgCNqSpi', 'HR', 1, 'Active', '2026-09-18 05:05:48.956', '2026-09-18 05:05:48.956', 'f50274d6-9d24-4a2c-a57a-54e450c7f520', NULL),
('d9a13b75-eee2-4fdb-869a-a92fbb364e5b', 'manager@hcm.ai', '$2b$10$fQP0gP20tjwOji8MOabELuOn9O3susAzPDZkaPLJvnZpGH81ydNwS', 'MANAGER', 1, 'Active', '2026-08-20 16:35:39.082', '2026-08-31 08:01:15.043', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('dcb9f199-6a79-4bea-a43f-fda401947f6a', 'candidate@gmail.com', '$2b$10$d4nlE.fuiqqqwKrlhLK0Juh5qkqKmb8fVFHlsryFfNmqRy2eFGKee', 'CANDIDATE', 1, 'Active', '2026-09-17 09:12:32.607', '2026-09-17 09:19:19.097', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('de4fbfb9-923c-417f-a1f4-30ab42cb0bb7', 'candidate@hcm.ai', '$2b$10$Pb/1/nObp71LVi/q0K5QA.zfePHgncMQnMT8hjOJJGJJ1.1QUm9T2', 'CANDIDATE', 1, 'Active', '2026-08-04 10:33:49.149', '2026-08-31 08:01:22.989', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('eb54fe1c-7503-476a-a299-8f9235158a5e', 'admin@gmail.com', '$2b$10$5MI8JSF08i9iX.Ou2ZJFJ.Jz2dkbjP1AV4h.TbsIgVDMk./i1oUT6', 'HR', 1, 'Active', '2026-11-27 07:21:52.822', '2026-11-27 07:21:52.822', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('f2855a67-1944-40dc-862c-4290184faa25', 'lightlabcreation@gmail.com', '$2b$10$Cj49nOpfKK4qpDHGEgrKROKuDAxhoRVoZkqwT8MRoS8Sirz0dXgCS', 'CANDIDATE', 1, 'Active', '2026-09-28 11:01:26.241', '2026-09-28 11:01:56.472', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('f2cd7c13-e81a-4fe6-a35a-18c52c8bea57', 'prashantonline@gmail.com', '$2b$10$1bEdhiF8wze2dFSi7SiokejDqLawYbiXnlS55m5AfeamRnZKh9AVO', 'EMPLOYEE', 1, 'Active', '2026-10-30 10:36:17.404', '2026-10-30 10:36:17.404', 'c66169a7-8a97-4273-9754-08f3a214195c', NULL),
('fbdbbf93-2c40-4279-8d83-a6f68d457c9e', 'onlinrraj5985@gmail.com', '$2b$10$kpuuPzzPgD1BwWRw9wQaaez4C1JkZ6gN6IppqtYBvPrV4t8pv54sm', 'ADMIN', 1, 'Active', '2026-11-17 13:14:50.909', '2026-11-17 13:14:50.909', '359be53e-921d-4462-940c-2013e069d0fa', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `workcalendar`
--

CREATE TABLE `workcalendar` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `companyId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `timezone` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'UTC',
  `isDefaultCompanyCalendar` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `createdAt` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `workcalendar`
--

INSERT INTO `workcalendar` (`id`, `companyId`, `name`, `description`, `timezone`, `isDefaultCompanyCalendar`, `status`, `createdAt`, `updatedAt`) VALUES
('12b96414-da00-46ba-b47d-4a2d3826ebb2', '40cd6be6-6378-428d-9f12-721eaae8826a', 'Standard Corporate Calendar', 'Standard Monday-Friday 40hr work week schedule', 'UTC', 1, 'ACTIVE', '2026-11-23 17:52:47.647', '2026-11-23 17:52:47.647'),
('1dad5f80-538c-493f-acac-4f395afb834f', NULL, 'India ', 'Na', 'UTC', 0, 'Active', '2026-08-18 11:41:56.705', '2026-08-18 11:41:56.705'),
('76568e36-79fa-41ed-8af8-bbaf02d4125d', 'c66169a7-8a97-4273-9754-08f3a214195c', 'Standard Corporate Calendar', 'Standard Monday-Friday 40hr work week schedule', 'UTC', 1, 'ACTIVE', '2026-09-28 13:41:10.178', '2026-09-28 13:41:10.178'),
('c1bca266-c70a-4c4d-961d-be09230a6fad', '4e75f3bc-ac8b-430b-b6b0-3009326ba7bf', 'Standard Corporate Calendar', 'Standard Monday-Friday 40hr work week schedule', 'UTC', 1, 'ACTIVE', '2026-11-19 06:12:29.397', '2026-11-19 06:12:29.397');

-- --------------------------------------------------------

--
-- Table structure for table `workcalendarassignment`
--

CREATE TABLE `workcalendarassignment` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `calendarId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entityType` enum('EMPLOYEE','DEPARTMENT','LOCATION','SHIFT','BRANCH') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entityId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `effectiveFrom` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `effectiveTo` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `workcalendarassignment`
--

INSERT INTO `workcalendarassignment` (`id`, `calendarId`, `entityType`, `entityId`, `effectiveFrom`, `effectiveTo`) VALUES
('5b782b23-924a-4e09-b004-a392b94b0629', '1dad5f80-538c-493f-acac-4f395afb834f', 'EMPLOYEE', 'bdc1592f-59f7-4a89-bfad-94197a1ea2ec', '2026-08-19 06:06:43.441', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `workcalendarversion`
--

CREATE TABLE `workcalendarversion` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `calendarId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `versionNumber` int NOT NULL DEFAULT '1',
  `effectiveFrom` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `effectiveTo` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `workcalendarversion`
--

INSERT INTO `workcalendarversion` (`id`, `calendarId`, `versionNumber`, `effectiveFrom`, `effectiveTo`) VALUES
('05e1f1b7-dcb7-49ef-a280-09b3b1cfd3cb', 'c1bca266-c70a-4c4d-961d-be09230a6fad', 1, '2026-11-19 06:12:29.397', NULL),
('56c6cbf7-38af-4a3c-8231-44306337ab8f', '12b96414-da00-46ba-b47d-4a2d3826ebb2', 1, '2026-11-23 17:52:47.647', NULL),
('69bfa578-d755-47e5-a4fa-b93825a741e2', '76568e36-79fa-41ed-8af8-bbaf02d4125d', 1, '2026-09-28 13:41:10.178', NULL),
('ba18433c-c0d4-4ad9-b3e7-2cf325242098', '1dad5f80-538c-493f-acac-4f395afb834f', 1, '2026-08-18 11:41:56.705', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `workcalendarweekend`
--

CREATE TABLE `workcalendarweekend` (
  `id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `versionId` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `dayOfWeek` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('FULL_DAY','HALF_DAY','WORKING_DAY') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'FULL_DAY'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `workcalendarweekend`
--

INSERT INTO `workcalendarweekend` (`id`, `versionId`, `dayOfWeek`, `type`) VALUES
('0b509b2c-b1b1-4f01-a300-1b4a216329a6', '56c6cbf7-38af-4a3c-8231-44306337ab8f', 'SATURDAY', 'FULL_DAY'),
('1039e3d9-1972-4930-ad3d-bb21019a8120', '69bfa578-d755-47e5-a4fa-b93825a741e2', 'SUNDAY', 'FULL_DAY'),
('1fd9d1b9-0964-446e-8cda-e34dc9b82a96', '56c6cbf7-38af-4a3c-8231-44306337ab8f', 'SUNDAY', 'FULL_DAY'),
('22de833a-738e-4796-8636-3287ba9bd237', 'ba18433c-c0d4-4ad9-b3e7-2cf325242098', 'SATURDAY', 'FULL_DAY'),
('5682a35a-21a3-4209-a9f1-79a20e37175d', 'ba18433c-c0d4-4ad9-b3e7-2cf325242098', 'SUNDAY', 'FULL_DAY'),
('6a43b70f-4d2d-4123-bf0d-467f64d6f256', '69bfa578-d755-47e5-a4fa-b93825a741e2', 'SATURDAY', 'FULL_DAY'),
('d524f0ea-b2d1-4106-ade8-3fd976808493', '05e1f1b7-dcb7-49ef-a280-09b3b1cfd3cb', 'SATURDAY', 'FULL_DAY'),
('feaf8e11-748a-47e0-bf41-ca8e0b3041c2', '05e1f1b7-dcb7-49ef-a280-09b3b1cfd3cb', 'SUNDAY', 'FULL_DAY');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ailog`
--
ALTER TABLE `ailog`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `aimodule`
--
ALTER TABLE `aimodule`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `aimodule_name_key` (`name`);

--
-- Indexes for table `announcement`
--
ALTER TABLE `announcement`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `approvallog`
--
ALTER TABLE `approvallog`
  ADD PRIMARY KEY (`id`),
  ADD KEY `approvallog_approverId_fkey` (`approverId`);

--
-- Indexes for table `approvalstep`
--
ALTER TABLE `approvalstep`
  ADD PRIMARY KEY (`id`),
  ADD KEY `approvalstep_workflowId_fkey` (`workflowId`);

--
-- Indexes for table `approvalworkflow`
--
ALTER TABLE `approvalworkflow`
  ADD PRIMARY KEY (`id`),
  ADD KEY `approvalworkflow_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `attendancelog`
--
ALTER TABLE `attendancelog`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attendancelog_userId_fkey` (`userId`),
  ADD KEY `attendancelog_shiftId_fkey` (`shiftId`);

--
-- Indexes for table `attendancepolicy`
--
ALTER TABLE `attendancepolicy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attendancepolicy_organizationId_key` (`organizationId`);

--
-- Indexes for table `auditlog`
--
ALTER TABLE `auditlog`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auditlog_userId_fkey` (`userId`),
  ADD KEY `auditlog_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `backupjob`
--
ALTER TABLE `backupjob`
  ADD PRIMARY KEY (`id`),
  ADD KEY `backupjob_organizationId_idx` (`organizationId`),
  ADD KEY `backupjob_status_idx` (`status`),
  ADD KEY `backupjob_createdAt_idx` (`createdAt`),
  ADD KEY `backupjob_createdByUserId_fkey` (`createdByUserId`);

--
-- Indexes for table `benefitclaim`
--
ALTER TABLE `benefitclaim`
  ADD PRIMARY KEY (`id`),
  ADD KEY `benefitclaim_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `benefitplan`
--
ALTER TABLE `benefitplan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `benefitplan_organizationId_name_key` (`organizationId`,`name`),
  ADD KEY `benefitplan_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `billingplan`
--
ALTER TABLE `billingplan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `billingplan_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `bonus`
--
ALTER TABLE `bonus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bonus_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `candidateprofile`
--
ALTER TABLE `candidateprofile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `candidateprofile_userId_key` (`userId`);

--
-- Indexes for table `compensationprofile`
--
ALTER TABLE `compensationprofile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `compensationprofile_employeeId_key` (`employeeId`),
  ADD KEY `compensationprofile_salaryStructureId_fkey` (`salaryStructureId`),
  ADD KEY `compensationprofile_salaryVersionId_fkey` (`salaryVersionId`),
  ADD KEY `compensationprofile_salaryBandId_fkey` (`salaryBandId`);

--
-- Indexes for table `compensationversion`
--
ALTER TABLE `compensationversion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `compensationversion_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `customrole`
--
ALTER TABLE `customrole`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customrole_name_key` (`name`),
  ADD UNIQUE KEY `customrole_organizationId_name_key` (`organizationId`,`name`),
  ADD KEY `customrole_createdById_fkey` (`createdById`),
  ADD KEY `customrole_updatedById_fkey` (`updatedById`);

--
-- Indexes for table `deductionrule`
--
ALTER TABLE `deductionrule`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `deductionrule_code_key` (`code`),
  ADD KEY `deductionrule_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `demobooking`
--
ALTER TABLE `demobooking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `department_organizationId_name_key` (`organizationId`,`name`),
  ADD KEY `department_parentId_fkey` (`parentId`),
  ADD KEY `department_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `document`
--
ALTER TABLE `document`
  ADD PRIMARY KEY (`id`),
  ADD KEY `document_userId_fkey` (`userId`),
  ADD KEY `document_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `employeebenefit`
--
ALTER TABLE `employeebenefit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employeebenefit_employeeId_fkey` (`employeeId`),
  ADD KEY `employeebenefit_benefitPlanId_fkey` (`benefitPlanId`);

--
-- Indexes for table `employeededuction`
--
ALTER TABLE `employeededuction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employeededuction_employeeId_fkey` (`employeeId`),
  ADD KEY `employeededuction_deductionId_fkey` (`deductionId`);

--
-- Indexes for table `employeeprofile`
--
ALTER TABLE `employeeprofile`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employeeprofile_userId_key` (`userId`),
  ADD UNIQUE KEY `employeeprofile_applicationId_key` (`applicationId`),
  ADD UNIQUE KEY `employeeprofile_organizationId_employeeId_key` (`organizationId`,`employeeId`),
  ADD KEY `employeeprofile_departmentId_fkey` (`departmentId`),
  ADD KEY `employeeprofile_managerId_fkey` (`managerId`),
  ADD KEY `employeeprofile_shiftId_fkey` (`shiftId`),
  ADD KEY `employeeprofile_overtimePolicyId_fkey` (`overtimePolicyId`);

--
-- Indexes for table `employeesalarycomponent`
--
ALTER TABLE `employeesalarycomponent`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employeesalarycomponent_employeeId_fkey` (`employeeId`),
  ADD KEY `employeesalarycomponent_componentId_fkey` (`componentId`);

--
-- Indexes for table `employeeskill`
--
ALTER TABLE `employeeskill`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employeeskill_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `exitlifecycle`
--
ALTER TABLE `exitlifecycle`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `exitlifecycle_employeeId_key` (`employeeId`),
  ADD UNIQUE KEY `exitlifecycle_applicationId_key` (`applicationId`);

--
-- Indexes for table `generatedreport`
--
ALTER TABLE `generatedreport`
  ADD PRIMARY KEY (`id`),
  ADD KEY `generatedreport_organizationId_idx` (`organizationId`),
  ADD KEY `generatedreport_createdAt_idx` (`createdAt`),
  ADD KEY `generatedreport_createdByUserId_fkey` (`createdByUserId`);

--
-- Indexes for table `globalsettings`
--
ALTER TABLE `globalsettings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `googledriveintegration`
--
ALTER TABLE `googledriveintegration`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `googledriveintegration_organizationId_key` (`organizationId`);

--
-- Indexes for table `holiday`
--
ALTER TABLE `holiday`
  ADD PRIMARY KEY (`id`),
  ADD KEY `holiday_calendarId_fkey` (`calendarId`);

--
-- Indexes for table `integration`
--
ALTER TABLE `integration`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `integration_name_key` (`name`);

--
-- Indexes for table `interview`
--
ALTER TABLE `interview`
  ADD PRIMARY KEY (`id`),
  ADD KEY `interview_applicationId_fkey` (`applicationId`),
  ADD KEY `interview_interviewerId_fkey` (`interviewerId`);

--
-- Indexes for table `invoice`
--
ALTER TABLE `invoice`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `jobapplication`
--
ALTER TABLE `jobapplication`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobapplication_jobId_fkey` (`jobId`),
  ADD KEY `jobapplication_candidateId_fkey` (`candidateId`);

--
-- Indexes for table `jobpost`
--
ALTER TABLE `jobpost`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobpost_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `leavepolicy`
--
ALTER TABLE `leavepolicy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `leavepolicy_name_key` (`name`),
  ADD UNIQUE KEY `leavepolicy_organizationId_name_key` (`organizationId`,`name`),
  ADD KEY `leavepolicy_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `leaverequest`
--
ALTER TABLE `leaverequest`
  ADD PRIMARY KEY (`id`),
  ADD KEY `leaverequest_userId_fkey` (`userId`);

--
-- Indexes for table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notification_userId_fkey` (`userId`),
  ADD KEY `notification_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `offer`
--
ALTER TABLE `offer`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `offer_applicationId_key` (`applicationId`);

--
-- Indexes for table `onboarding`
--
ALTER TABLE `onboarding`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `onboarding_applicationId_key` (`applicationId`);

--
-- Indexes for table `organization`
--
ALTER TABLE `organization`
  ADD PRIMARY KEY (`id`),
  ADD KEY `organization_pricingPlanId_fkey` (`pricingPlanId`);

--
-- Indexes for table `organizationpaymentmethod`
--
ALTER TABLE `organizationpaymentmethod`
  ADD PRIMARY KEY (`id`),
  ADD KEY `organizationpaymentmethod_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `overtimepolicy`
--
ALTER TABLE `overtimepolicy`
  ADD PRIMARY KEY (`id`),
  ADD KEY `overtimepolicy_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `payrollconfiguration`
--
ALTER TABLE `payrollconfiguration`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payrollconfiguration_organizationId_key` (`organizationId`);

--
-- Indexes for table `payrollitem`
--
ALTER TABLE `payrollitem`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payrollitem_snapshotId_fkey` (`snapshotId`);

--
-- Indexes for table `payrollsnapshot`
--
ALTER TABLE `payrollsnapshot`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payrollsnapshot_employeeId_fkey` (`employeeId`),
  ADD KEY `payrollsnapshot_salaryStructureVersionId_fkey` (`salaryStructureVersionId`);

--
-- Indexes for table `payslip`
--
ALTER TABLE `payslip`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payslip_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `performancegoal`
--
ALTER TABLE `performancegoal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `performancegoal_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `performancereview`
--
ALTER TABLE `performancereview`
  ADD PRIMARY KEY (`id`),
  ADD KEY `performancereview_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `platformfeature`
--
ALTER TABLE `platformfeature`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `policy`
--
ALTER TABLE `policy`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `policy_organizationId_name_key` (`organizationId`,`name`);

--
-- Indexes for table `policyacknowledgment`
--
ALTER TABLE `policyacknowledgment`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `policyacknowledgment_policyId_userId_key` (`policyId`,`userId`),
  ADD KEY `policyacknowledgment_userId_fkey` (`userId`),
  ADD KEY `policyacknowledgment_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `pricingfeature`
--
ALTER TABLE `pricingfeature`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pricingfeature_pricingPlanId_fkey` (`pricingPlanId`);

--
-- Indexes for table `pricingplan`
--
ALTER TABLE `pricingplan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pricingplan_name_key` (`name`);

--
-- Indexes for table `salaryband`
--
ALTER TABLE `salaryband`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `salaryband_organizationId_name_key` (`organizationId`,`name`),
  ADD KEY `salaryband_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `salarycomponent`
--
ALTER TABLE `salarycomponent`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `salarycomponent_code_key` (`code`),
  ADD UNIQUE KEY `salarycomponent_organizationId_code_key` (`organizationId`,`code`),
  ADD KEY `salarycomponent_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `salaryincrementrequest`
--
ALTER TABLE `salaryincrementrequest`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salaryincrementrequest_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `salarystructure`
--
ALTER TABLE `salarystructure`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salarystructure_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `salarystructurecomponent`
--
ALTER TABLE `salarystructurecomponent`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salarystructurecomponent_versionId_fkey` (`versionId`),
  ADD KEY `salarystructurecomponent_componentId_fkey` (`componentId`);

--
-- Indexes for table `salarystructureversion`
--
ALTER TABLE `salarystructureversion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salarystructureversion_structureId_fkey` (`structureId`);

--
-- Indexes for table `shift`
--
ALTER TABLE `shift`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `shift_organizationId_name_key` (`organizationId`,`name`),
  ADD KEY `shift_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `supportticket`
--
ALTER TABLE `supportticket`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supportticket_userId_fkey` (`userId`);

--
-- Indexes for table `task`
--
ALTER TABLE `task`
  ADD PRIMARY KEY (`id`),
  ADD KEY `task_employeeId_fkey` (`employeeId`);

--
-- Indexes for table `taxrule`
--
ALTER TABLE `taxrule`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `taxrule_organizationId_name_key` (`organizationId`,`name`),
  ADD KEY `taxrule_organizationId_fkey` (`organizationId`);

--
-- Indexes for table `ticketmessage`
--
ALTER TABLE `ticketmessage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticketmessage_ticketId_fkey` (`ticketId`),
  ADD KEY `ticketmessage_senderId_fkey` (`senderId`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_email_key` (`email`),
  ADD KEY `user_organizationId_fkey` (`organizationId`),
  ADD KEY `user_customRoleId_fkey` (`customRoleId`);

--
-- Indexes for table `workcalendar`
--
ALTER TABLE `workcalendar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `workcalendar_companyId_fkey` (`companyId`);

--
-- Indexes for table `workcalendarassignment`
--
ALTER TABLE `workcalendarassignment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `workcalendarassignment_calendarId_fkey` (`calendarId`);

--
-- Indexes for table `workcalendarversion`
--
ALTER TABLE `workcalendarversion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `workcalendarversion_calendarId_fkey` (`calendarId`);

--
-- Indexes for table `workcalendarweekend`
--
ALTER TABLE `workcalendarweekend`
  ADD PRIMARY KEY (`id`),
  ADD KEY `workcalendarweekend_versionId_fkey` (`versionId`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `approvallog`
--
ALTER TABLE `approvallog`
  ADD CONSTRAINT `approvallog_approverId_fkey` FOREIGN KEY (`approverId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `approvalstep`
--
ALTER TABLE `approvalstep`
  ADD CONSTRAINT `approvalstep_workflowId_fkey` FOREIGN KEY (`workflowId`) REFERENCES `approvalworkflow` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `approvalworkflow`
--
ALTER TABLE `approvalworkflow`
  ADD CONSTRAINT `approvalworkflow_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `attendancelog`
--
ALTER TABLE `attendancelog`
  ADD CONSTRAINT `attendancelog_shiftId_fkey` FOREIGN KEY (`shiftId`) REFERENCES `shift` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `attendancelog_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `attendancepolicy`
--
ALTER TABLE `attendancepolicy`
  ADD CONSTRAINT `attendancepolicy_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `auditlog`
--
ALTER TABLE `auditlog`
  ADD CONSTRAINT `auditlog_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `auditlog_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `backupjob`
--
ALTER TABLE `backupjob`
  ADD CONSTRAINT `backupjob_createdByUserId_fkey` FOREIGN KEY (`createdByUserId`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `backupjob_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `benefitclaim`
--
ALTER TABLE `benefitclaim`
  ADD CONSTRAINT `benefitclaim_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `benefitplan`
--
ALTER TABLE `benefitplan`
  ADD CONSTRAINT `benefitplan_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `billingplan`
--
ALTER TABLE `billingplan`
  ADD CONSTRAINT `billingplan_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bonus`
--
ALTER TABLE `bonus`
  ADD CONSTRAINT `bonus_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `candidateprofile`
--
ALTER TABLE `candidateprofile`
  ADD CONSTRAINT `candidateprofile_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `compensationprofile`
--
ALTER TABLE `compensationprofile`
  ADD CONSTRAINT `compensationprofile_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `compensationprofile_salaryBandId_fkey` FOREIGN KEY (`salaryBandId`) REFERENCES `salaryband` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `compensationprofile_salaryStructureId_fkey` FOREIGN KEY (`salaryStructureId`) REFERENCES `salarystructure` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `compensationprofile_salaryVersionId_fkey` FOREIGN KEY (`salaryVersionId`) REFERENCES `salarystructureversion` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `compensationversion`
--
ALTER TABLE `compensationversion`
  ADD CONSTRAINT `compensationversion_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `customrole`
--
ALTER TABLE `customrole`
  ADD CONSTRAINT `customrole_createdById_fkey` FOREIGN KEY (`createdById`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `customrole_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `customrole_updatedById_fkey` FOREIGN KEY (`updatedById`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `deductionrule`
--
ALTER TABLE `deductionrule`
  ADD CONSTRAINT `deductionrule_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `department`
--
ALTER TABLE `department`
  ADD CONSTRAINT `department_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `department_parentId_fkey` FOREIGN KEY (`parentId`) REFERENCES `department` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `document`
--
ALTER TABLE `document`
  ADD CONSTRAINT `document_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `document_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employeebenefit`
--
ALTER TABLE `employeebenefit`
  ADD CONSTRAINT `employeebenefit_benefitPlanId_fkey` FOREIGN KEY (`benefitPlanId`) REFERENCES `benefitplan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employeebenefit_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employeededuction`
--
ALTER TABLE `employeededuction`
  ADD CONSTRAINT `employeededuction_deductionId_fkey` FOREIGN KEY (`deductionId`) REFERENCES `deductionrule` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employeededuction_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employeeprofile`
--
ALTER TABLE `employeeprofile`
  ADD CONSTRAINT `employeeprofile_applicationId_fkey` FOREIGN KEY (`applicationId`) REFERENCES `jobapplication` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employeeprofile_departmentId_fkey` FOREIGN KEY (`departmentId`) REFERENCES `department` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employeeprofile_managerId_fkey` FOREIGN KEY (`managerId`) REFERENCES `employeeprofile` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employeeprofile_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employeeprofile_overtimePolicyId_fkey` FOREIGN KEY (`overtimePolicyId`) REFERENCES `overtimepolicy` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employeeprofile_shiftId_fkey` FOREIGN KEY (`shiftId`) REFERENCES `shift` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `employeeprofile_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employeesalarycomponent`
--
ALTER TABLE `employeesalarycomponent`
  ADD CONSTRAINT `employeesalarycomponent_componentId_fkey` FOREIGN KEY (`componentId`) REFERENCES `salarycomponent` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employeesalarycomponent_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `employeeskill`
--
ALTER TABLE `employeeskill`
  ADD CONSTRAINT `employeeskill_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `exitlifecycle`
--
ALTER TABLE `exitlifecycle`
  ADD CONSTRAINT `exitlifecycle_applicationId_fkey` FOREIGN KEY (`applicationId`) REFERENCES `jobapplication` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `exitlifecycle_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `generatedreport`
--
ALTER TABLE `generatedreport`
  ADD CONSTRAINT `generatedreport_createdByUserId_fkey` FOREIGN KEY (`createdByUserId`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `generatedreport_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `googledriveintegration`
--
ALTER TABLE `googledriveintegration`
  ADD CONSTRAINT `googledriveintegration_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `holiday`
--
ALTER TABLE `holiday`
  ADD CONSTRAINT `holiday_calendarId_fkey` FOREIGN KEY (`calendarId`) REFERENCES `workcalendar` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `interview`
--
ALTER TABLE `interview`
  ADD CONSTRAINT `interview_applicationId_fkey` FOREIGN KEY (`applicationId`) REFERENCES `jobapplication` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `interview_interviewerId_fkey` FOREIGN KEY (`interviewerId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice`
--
ALTER TABLE `invoice`
  ADD CONSTRAINT `invoice_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `jobapplication`
--
ALTER TABLE `jobapplication`
  ADD CONSTRAINT `jobapplication_candidateId_fkey` FOREIGN KEY (`candidateId`) REFERENCES `candidateprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `jobapplication_jobId_fkey` FOREIGN KEY (`jobId`) REFERENCES `jobpost` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `jobpost`
--
ALTER TABLE `jobpost`
  ADD CONSTRAINT `jobpost_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `leavepolicy`
--
ALTER TABLE `leavepolicy`
  ADD CONSTRAINT `leavepolicy_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `leaverequest`
--
ALTER TABLE `leaverequest`
  ADD CONSTRAINT `leaverequest_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `notification`
--
ALTER TABLE `notification`
  ADD CONSTRAINT `notification_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `notification_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `offer`
--
ALTER TABLE `offer`
  ADD CONSTRAINT `offer_applicationId_fkey` FOREIGN KEY (`applicationId`) REFERENCES `jobapplication` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `onboarding`
--
ALTER TABLE `onboarding`
  ADD CONSTRAINT `onboarding_applicationId_fkey` FOREIGN KEY (`applicationId`) REFERENCES `jobapplication` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `organization`
--
ALTER TABLE `organization`
  ADD CONSTRAINT `organization_pricingPlanId_fkey` FOREIGN KEY (`pricingPlanId`) REFERENCES `pricingplan` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `organizationpaymentmethod`
--
ALTER TABLE `organizationpaymentmethod`
  ADD CONSTRAINT `organizationpaymentmethod_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `overtimepolicy`
--
ALTER TABLE `overtimepolicy`
  ADD CONSTRAINT `overtimepolicy_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payrollconfiguration`
--
ALTER TABLE `payrollconfiguration`
  ADD CONSTRAINT `payrollconfiguration_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payrollitem`
--
ALTER TABLE `payrollitem`
  ADD CONSTRAINT `payrollitem_snapshotId_fkey` FOREIGN KEY (`snapshotId`) REFERENCES `payrollsnapshot` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payrollsnapshot`
--
ALTER TABLE `payrollsnapshot`
  ADD CONSTRAINT `payrollsnapshot_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payrollsnapshot_salaryStructureVersionId_fkey` FOREIGN KEY (`salaryStructureVersionId`) REFERENCES `salarystructureversion` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `payslip`
--
ALTER TABLE `payslip`
  ADD CONSTRAINT `payslip_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `performancegoal`
--
ALTER TABLE `performancegoal`
  ADD CONSTRAINT `performancegoal_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `performancereview`
--
ALTER TABLE `performancereview`
  ADD CONSTRAINT `performancereview_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `policy`
--
ALTER TABLE `policy`
  ADD CONSTRAINT `policy_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `policyacknowledgment`
--
ALTER TABLE `policyacknowledgment`
  ADD CONSTRAINT `policyacknowledgment_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `policyacknowledgment_policyId_fkey` FOREIGN KEY (`policyId`) REFERENCES `policy` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `policyacknowledgment_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pricingfeature`
--
ALTER TABLE `pricingfeature`
  ADD CONSTRAINT `pricingfeature_pricingPlanId_fkey` FOREIGN KEY (`pricingPlanId`) REFERENCES `pricingplan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salaryband`
--
ALTER TABLE `salaryband`
  ADD CONSTRAINT `salaryband_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salarycomponent`
--
ALTER TABLE `salarycomponent`
  ADD CONSTRAINT `salarycomponent_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salaryincrementrequest`
--
ALTER TABLE `salaryincrementrequest`
  ADD CONSTRAINT `salaryincrementrequest_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salarystructure`
--
ALTER TABLE `salarystructure`
  ADD CONSTRAINT `salarystructure_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salarystructurecomponent`
--
ALTER TABLE `salarystructurecomponent`
  ADD CONSTRAINT `salarystructurecomponent_componentId_fkey` FOREIGN KEY (`componentId`) REFERENCES `salarycomponent` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `salarystructurecomponent_versionId_fkey` FOREIGN KEY (`versionId`) REFERENCES `salarystructureversion` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salarystructureversion`
--
ALTER TABLE `salarystructureversion`
  ADD CONSTRAINT `salarystructureversion_structureId_fkey` FOREIGN KEY (`structureId`) REFERENCES `salarystructure` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `shift`
--
ALTER TABLE `shift`
  ADD CONSTRAINT `shift_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `supportticket`
--
ALTER TABLE `supportticket`
  ADD CONSTRAINT `supportticket_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `task`
--
ALTER TABLE `task`
  ADD CONSTRAINT `task_employeeId_fkey` FOREIGN KEY (`employeeId`) REFERENCES `employeeprofile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `taxrule`
--
ALTER TABLE `taxrule`
  ADD CONSTRAINT `taxrule_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ticketmessage`
--
ALTER TABLE `ticketmessage`
  ADD CONSTRAINT `ticketmessage_senderId_fkey` FOREIGN KEY (`senderId`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `ticketmessage_ticketId_fkey` FOREIGN KEY (`ticketId`) REFERENCES `supportticket` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `user_customRoleId_fkey` FOREIGN KEY (`customRoleId`) REFERENCES `customrole` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `user_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `organization` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `workcalendar`
--
ALTER TABLE `workcalendar`
  ADD CONSTRAINT `workcalendar_companyId_fkey` FOREIGN KEY (`companyId`) REFERENCES `organization` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `workcalendarassignment`
--
ALTER TABLE `workcalendarassignment`
  ADD CONSTRAINT `workcalendarassignment_calendarId_fkey` FOREIGN KEY (`calendarId`) REFERENCES `workcalendar` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `workcalendarversion`
--
ALTER TABLE `workcalendarversion`
  ADD CONSTRAINT `workcalendarversion_calendarId_fkey` FOREIGN KEY (`calendarId`) REFERENCES `workcalendar` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `workcalendarweekend`
--
ALTER TABLE `workcalendarweekend`
  ADD CONSTRAINT `workcalendarweekend_versionId_fkey` FOREIGN KEY (`versionId`) REFERENCES `workcalendarversion` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
