-- =====================================================================
-- UNIVERSAL SMART HOSPITAL DATABASE SCRIPT: hospitalData.sql
-- Dual-Purpose Engine:
--   1. INITIATION: Clean creation of new hospital databases from scratch
--   2. UPGRADE / FIX: Running on existing databases without deleting/dropping data
-- 
-- Key Capabilities:
--   ✓ CREATE TABLE IF NOT EXISTS: Never drops or overwrites existing tables
--   ✓ ALTER TABLE ADD COLUMN IF NOT EXISTS: Automatically adds any missing columns
--   ✓ Preserves existing extra columns as-is
--   ✓ INSERT IGNORE INTO: Seeds required bootstrap configs without overwriting existing data
--   ✓ Supports all MariaDB (10.x/11.x) & MySQL platforms seamlessly
-- 
-- Total Tables: 207
-- Generated: 2026-09-20T09:08:00.491Z
-- =====================================================================

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- --------------------------------------------------
-- Table structure for `QR_code_settings`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `QR_code_settings` (
  `id` int(11) NOT NULL,
  `camera_type` varchar(15) DEFAULT NULL,
  `machine_type` varchar(100) DEFAULT '["camera"]',
  `auto_attendance` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `QR_code_settings`
ALTER TABLE `QR_code_settings`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `camera_type` varchar(15) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `machine_type` varchar(100) DEFAULT '["camera"]',
  ADD COLUMN IF NOT EXISTS `auto_attendance` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `QR_code_settings`
INSERT IGNORE INTO `QR_code_settings` (`id`, `camera_type`, `machine_type`, `auto_attendance`, `created_at`) VALUES ('1', 'environment', '[\"gun_machine\",\"camera\"]', '1', '2026-08-17 11:54:40');

-- --------------------------------------------------
-- Table structure for `addon_versions`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `addon_versions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `addon_id` int(11) DEFAULT NULL,
  `version` varchar(10) DEFAULT NULL,
  `version_order` int(11) DEFAULT NULL,
  `folder_path` text DEFAULT NULL,
  `sort_description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `addon_id` (`addon_id`),
  CONSTRAINT `addon_versions_ibfk_1` FOREIGN KEY (`addon_id`) REFERENCES `addons` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `addon_versions`
ALTER TABLE `addon_versions`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `addon_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `version` varchar(10) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `version_order` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `folder_path` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `sort_description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `addons`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `addons` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `product_id` varchar(100) NOT NULL,
  `image` text NOT NULL,
  `name` varchar(500) DEFAULT NULL,
  `config_name` varchar(200) NOT NULL DEFAULT '''''',
  `short_name` varchar(100) NOT NULL,
  `directory` varchar(500) NOT NULL,
  `description` text DEFAULT NULL,
  `price` float(10,2) NOT NULL DEFAULT 0.00,
  `current_version` varchar(50) DEFAULT NULL,
  `article_link` text NOT NULL,
  `installation_by` int(11) DEFAULT NULL,
  `uninstall_version` varchar(50) DEFAULT NULL,
  `unistall_by` int(11) DEFAULT NULL,
  `addon_prod` text DEFAULT NULL,
  `addon_ver` text DEFAULT NULL,
  `last_update` datetime DEFAULT NULL,
  `current_stage` int(11) NOT NULL DEFAULT 0 COMMENT '0 for buy addon,1 for folder available ready to install,2 for folder addon installed',
  `product_order` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `addons`
ALTER TABLE `addons`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `product_id` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `image` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(500) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `config_name` varchar(200) NOT NULL DEFAULT '''''',
  ADD COLUMN IF NOT EXISTS `short_name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `directory` varchar(500) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `price` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `current_version` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `article_link` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `installation_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `uninstall_version` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `unistall_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `addon_prod` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `addon_ver` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `last_update` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `current_stage` int(11) NOT NULL DEFAULT 0 COMMENT '0 for buy addon,1 for folder available ready to install,2 for folder addon installed',
  ADD COLUMN IF NOT EXISTS `product_order` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `addons`
INSERT IGNORE INTO `addons` (`id`, `product_id`, `image`, `name`, `config_name`, `short_name`, `directory`, `description`, `price`, `current_version`, `article_link`, `installation_by`, `uninstall_version`, `unistall_by`, `addon_prod`, `addon_ver`, `last_update`, `current_stage`, `product_order`, `created_at`, `updated_at`) VALUES ('1', '59406058', 'uploads/addon_images/shqra_images.jpeg', 'Smart Hospital QR Attendance', 'qrattendance-config', 'shqra', 'qr_code_attendance', 'QR Code Attendance addon adds automated Staff attendance using QR/Barcode module in Smart Hospital. Using this module Staff can submit their attendance by just scanning their ID Card.', '0.00', NULL, 'https://go.smart-hospital.in/qr-attendance', NULL, NULL, NULL, NULL, NULL, '2025-04-17 12:36:55', '0', '1', '2025-01-13 13:10:06', '2025-06-16 13:22:46');
INSERT IGNORE INTO `addons` (`id`, `product_id`, `image`, `name`, `config_name`, `short_name`, `directory`, `description`, `price`, `current_version`, `article_link`, `installation_by`, `uninstall_version`, `unistall_by`, `addon_prod`, `addon_ver`, `last_update`, `current_stage`, `product_order`, `created_at`, `updated_at`) VALUES ('2', '59412512', 'uploads/addon_images/shtfa_images.jpeg', 'Smart Hospital Two Factor Authentication', 'google-authenticate-config', 'shtfa', 'two_factor_authentication', 'Two Factor Authentication addon adds Two Factor Authentication module in Smart Hospital. Using this module you can enhance login security of your Smart Hospital users.', '0.00', NULL, 'https://go.smart-hospital.in/2fa', NULL, NULL, NULL, NULL, NULL, '2025-04-08 15:25:34', '0', '2', '2024-09-07 10:45:18', '2025-06-16 13:22:49');
INSERT IGNORE INTO `addons` (`id`, `product_id`, `image`, `name`, `config_name`, `short_name`, `directory`, `description`, `price`, `current_version`, `article_link`, `installation_by`, `uninstall_version`, `unistall_by`, `addon_prod`, `addon_ver`, `last_update`, `current_stage`, `product_order`, `created_at`, `updated_at`) VALUES ('3', '59406180', 'uploads/addon_images/shmb_images.jpeg', 'Smart Hospital Multi Branch', 'multibranch-config', 'shmb', 'multi_branch', 'Multi Branch addon adds Multi Branch module in Smart Hospital. Using this module Superadmin user can add other any number of hospital/branches.', '0.00', NULL, 'https://go.smart-hospital.in/multi-branch', NULL, NULL, NULL, NULL, NULL, '2025-04-17 12:37:02', '0', '3', '2024-09-07 10:45:18', '2025-06-16 13:22:52');
INSERT IGNORE INTO `addons` (`id`, `product_id`, `image`, `name`, `config_name`, `short_name`, `directory`, `description`, `price`, `current_version`, `article_link`, `installation_by`, `uninstall_version`, `unistall_by`, `addon_prod`, `addon_ver`, `last_update`, `current_stage`, `product_order`, `created_at`, `updated_at`) VALUES ('4', 'SMS115', 'uploads/addon_images/shsf_images.jpeg', 'Smart Hospital Survey Form', 'survey-form-config', 'shsf', 'survey_form', 'Smart Hospital Survey Form addon adds Survey module in Smart Hospital. Using it you can create new surveys for patient, staff or public users.', '0.00', NULL, 'https://go.smart-hospital.in/survey-form', NULL, NULL, NULL, NULL, NULL, '2025-04-17 12:36:55', '0', '1', '2025-01-13 13:10:06', '2025-06-16 13:22:46');
INSERT IGNORE INTO `addons` (`id`, `product_id`, `image`, `name`, `config_name`, `short_name`, `directory`, `description`, `price`, `current_version`, `article_link`, `installation_by`, `uninstall_version`, `unistall_by`, `addon_prod`, `addon_ver`, `last_update`, `current_stage`, `product_order`, `created_at`, `updated_at`) VALUES ('5', 'SMS114', 'uploads/addon_images/shwm_images.jpeg', 'Smart Hospital Whatsapp Messaging', 'whatsapp-messaging-config', 'shwm', 'whatsapp_messaging', 'Smart Hospital WhatsApp Messaging addon adds WhatsApp messaging module in Smart Hospital. Using this module you can send notification or direct messages to patient/staff WhatsApp number on their mobile.', '0.00', NULL, 'https://go.smart-hospital.in/whatsapp-messaging', NULL, NULL, NULL, '', '', '2026-01-09 12:37:27', '0', '0', '2025-01-13 12:10:06', '2026-01-27 07:39:33');

-- --------------------------------------------------
-- Table structure for `ambulance_call`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `ambulance_call` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) NOT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `vehicle_id` int(11) DEFAULT NULL,
  `contact_no` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `vehicle_model` varchar(20) DEFAULT NULL,
  `driver` varchar(100) NOT NULL,
  `date` datetime DEFAULT NULL,
  `call_from` varchar(200) NOT NULL,
  `call_to` varchar(200) NOT NULL,
  `charge_category_id` int(11) DEFAULT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `standard_charge` int(11) DEFAULT NULL,
  `discount_percentage` float(10,2) DEFAULT 0.00,
  `discount` float(10,2) DEFAULT 0.00,
  `tax_percentage` float(10,2) DEFAULT NULL,
  `amount` float(10,2) DEFAULT 0.00,
  `net_amount` float(10,2) DEFAULT NULL,
  `transaction_id` int(11) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `vehicle_id` (`vehicle_id`),
  KEY `generated_by` (`generated_by`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `transaction_id` (`transaction_id`),
  KEY `charge_id` (`charge_id`),
  KEY `idx_contact_no` (`contact_no`),
  KEY `idx_vehicle_model` (`vehicle_model`),
  KEY `idx_driver` (`driver`),
  KEY `index_date` (`date`),
  KEY `index_call_from` (`call_from`),
  KEY `index_call_to` (`call_to`),
  KEY `index_charge_category_id` (`charge_category_id`),
  KEY `index_standard_charge` (`standard_charge`),
  KEY `index_discount_percentage` (`discount_percentage`),
  KEY `index_discount` (`discount`),
  KEY `index_tax_percentage` (`tax_percentage`),
  KEY `index_amount` (`amount`),
  KEY `index_net_amount` (`net_amount`),
  CONSTRAINT `ambulance_call_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ambulance_call_ibfk_2` FOREIGN KEY (`vehicle_id`) REFERENCES `vehicles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ambulance_call_ibfk_3` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ambulance_call_ibfk_4` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ambulance_call_ibfk_5` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE SET NULL,
  CONSTRAINT `ambulance_call_ibfk_6` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `ambulance_call`
ALTER TABLE `ambulance_call`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `vehicle_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `contact_no` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `address` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `vehicle_model` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `driver` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `call_from` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `call_to` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `charge_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `standard_charge` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax_percentage` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `net_amount` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `transaction_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `annual_calendar`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `annual_calendar` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `holiday_type` int(11) NOT NULL COMMENT '1 for holiday , 2 for activity , 3 for vacation',
  `from_date` datetime DEFAULT NULL,
  `to_date` datetime DEFAULT NULL,
  `description` text NOT NULL,
  `is_active` int(11) NOT NULL DEFAULT 1 COMMENT '1 for active 0 for inactive',
  `holiday_color` varchar(200) NOT NULL,
  `front_site` int(11) NOT NULL DEFAULT 0,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_holiday_type` (`holiday_type`),
  KEY `idx_created_by` (`created_by`),
  KEY `index_from_date` (`from_date`) USING BTREE,
  KEY `index_to_date` (`to_date`) USING BTREE,
  CONSTRAINT `annual_calendar_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `annual_calendar`
ALTER TABLE `annual_calendar`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `holiday_type` int(11) NOT NULL COMMENT '1 for holiday , 2 for activity , 3 for vacation',
  ADD COLUMN IF NOT EXISTS `from_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `to_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL DEFAULT 1 COMMENT '1 for active 0 for inactive',
  ADD COLUMN IF NOT EXISTS `holiday_color` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `front_site` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_by` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `antenatal_examine`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `antenatal_examine` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `primary_examine_id` int(11) NOT NULL,
  `visit_details_id` int(11) DEFAULT NULL,
  `ipdid` int(11) DEFAULT NULL,
  `uter_size` varchar(250) DEFAULT NULL,
  `uterus_size` varchar(250) DEFAULT NULL,
  `presentation_position` varchar(250) DEFAULT NULL,
  `brim_presentation` varchar(250) DEFAULT NULL,
  `foeta_heart` varchar(250) DEFAULT NULL,
  `blood_pressure` varchar(250) DEFAULT NULL,
  `antenatal_oedema` varchar(250) DEFAULT NULL,
  `antenatal_weight` varchar(250) DEFAULT NULL,
  `urine_sugar` varchar(250) DEFAULT NULL,
  `urine` varchar(250) DEFAULT NULL,
  `remark` text DEFAULT NULL,
  `next_visit` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `visit_details_id` (`visit_details_id`),
  KEY `ipdid` (`ipdid`),
  KEY `index_uter_size` (`uter_size`),
  KEY `index_uterus_size` (`uterus_size`),
  KEY `index_presentation_position` (`presentation_position`),
  KEY `index_brim_presentation` (`brim_presentation`),
  KEY `index_foeta_heart` (`foeta_heart`),
  KEY `index_blood_pressure` (`blood_pressure`),
  KEY `index_antenatal_oedema` (`antenatal_oedema`),
  KEY `index_antenatal_weight` (`antenatal_weight`),
  KEY `index_urine_sugar` (`urine_sugar`),
  KEY `index_urine` (`urine`),
  KEY `primary_examine_id` (`primary_examine_id`),
  CONSTRAINT `antenatal_examine_ibfk_1` FOREIGN KEY (`visit_details_id`) REFERENCES `visit_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `antenatal_examine_ibfk_2` FOREIGN KEY (`ipdid`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `antenatal_examine_ibfk_3` FOREIGN KEY (`primary_examine_id`) REFERENCES `primary_examine` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `antenatal_examine`
ALTER TABLE `antenatal_examine`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `primary_examine_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `visit_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipdid` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `uter_size` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `uterus_size` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `presentation_position` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `brim_presentation` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `foeta_heart` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `blood_pressure` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `antenatal_oedema` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `antenatal_weight` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `urine_sugar` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `urine` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `remark` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `next_visit` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `appoint_priority`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `appoint_priority` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `appoint_priority` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_appoint_priority` (`appoint_priority`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `appoint_priority`
ALTER TABLE `appoint_priority`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `appoint_priority` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `appoint_priority`
INSERT IGNORE INTO `appoint_priority` (`id`, `appoint_priority`, `created_at`, `updated_at`) VALUES ('1', 'Normal', '0000-00-00 00:00:00', '2025-05-10 05:52:21');
INSERT IGNORE INTO `appoint_priority` (`id`, `appoint_priority`, `created_at`, `updated_at`) VALUES ('2', 'Urgent', '0000-00-00 00:00:00', '2025-05-10 05:52:21');
INSERT IGNORE INTO `appoint_priority` (`id`, `appoint_priority`, `created_at`, `updated_at`) VALUES ('3', 'Very Urgent', '0000-00-00 00:00:00', '2025-05-10 05:52:21');
INSERT IGNORE INTO `appoint_priority` (`id`, `appoint_priority`, `created_at`, `updated_at`) VALUES ('5', 'Low', '2021-09-24 13:28:40', '2025-05-10 05:52:21');

-- --------------------------------------------------
-- Table structure for `appointment`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `appointment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) DEFAULT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `visit_details_id` int(11) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `priority` varchar(100) NOT NULL,
  `specialist` varchar(100) NOT NULL,
  `doctor` int(11) DEFAULT NULL,
  `amount` float(10,2) NOT NULL DEFAULT 0.00,
  `message` text DEFAULT NULL,
  `appointment_status` varchar(50) NOT NULL DEFAULT 'pending',
  `source` varchar(100) NOT NULL,
  `is_opd` varchar(10) NOT NULL,
  `is_ipd` varchar(10) NOT NULL,
  `doctor_shift_time_id` int(11) DEFAULT NULL,
  `doctor_global_shift_id` int(11) DEFAULT NULL,
  `is_queue` int(11) DEFAULT NULL,
  `created_time` datetime DEFAULT NULL,
  `rejected_time` datetime DEFAULT NULL,
  `live_consult` varchar(50) DEFAULT NULL,
  `live_consult_link` int(11) NOT NULL DEFAULT 1 COMMENT '1 (link created) 0 (not created)',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor` (`doctor`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `visit_details_id` (`visit_details_id`),
  KEY `doctor_shift_time_id` (`doctor_shift_time_id`),
  CONSTRAINT `appointment_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `appointment_ibfk_2` FOREIGN KEY (`doctor`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `appointment_ibfk_3` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `appointment_ibfk_4` FOREIGN KEY (`visit_details_id`) REFERENCES `visit_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `appointment_ibfk_5` FOREIGN KEY (`doctor_shift_time_id`) REFERENCES `doctor_shift_time` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `appointment`
ALTER TABLE `appointment`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `visit_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `priority` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `specialist` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `doctor` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `message` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `appointment_status` varchar(50) NOT NULL DEFAULT 'pending',
  ADD COLUMN IF NOT EXISTS `source` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_opd` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_ipd` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_shift_time_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_global_shift_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_queue` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_time` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `rejected_time` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `live_consult` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `live_consult_link` int(11) NOT NULL DEFAULT 1 COMMENT '1 (link created) 0 (not created)',
  ADD COLUMN IF NOT EXISTS `created_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `appointment_payment`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `appointment_payment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `appointment_id` int(11) DEFAULT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `standard_amount` float(10,2) NOT NULL DEFAULT 0.00,
  `tax` float(10,2) NOT NULL DEFAULT 0.00,
  `discount_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  `paid_amount` float(10,2) NOT NULL,
  `payment_mode` varchar(50) DEFAULT NULL,
  `payment_type` varchar(100) NOT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `date` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `charge_id` (`charge_id`),
  KEY `appointment_id` (`appointment_id`),
  KEY `index_standard_amount` (`standard_amount`),
  KEY `index_tax` (`tax`),
  KEY `index_discount_percentage` (`discount_percentage`),
  KEY `index_paid_amount` (`paid_amount`),
  KEY `index_payment_mode` (`payment_mode`),
  KEY `index_payment_type` (`payment_type`),
  CONSTRAINT `appointment_payment_ibfk_2` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `appointment_payment_ibfk_3` FOREIGN KEY (`appointment_id`) REFERENCES `appointment` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `appointment_payment`
ALTER TABLE `appointment_payment`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `appointment_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `standard_amount` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `paid_amount` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `payment_mode` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `transaction_id` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `appointment_queue`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `appointment_queue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `appointment_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `position` int(11) DEFAULT NULL,
  `shift_id` int(11) DEFAULT NULL,
  `date` date NOT NULL DEFAULT '2021-01-11',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `appointment_id` (`appointment_id`),
  KEY `staff_id` (`staff_id`),
  KEY `global_shift_id` (`shift_id`),
  CONSTRAINT `appointment_queue_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointment` (`id`) ON DELETE CASCADE,
  CONSTRAINT `appointment_queue_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `appointment_queue_ibfk_3` FOREIGN KEY (`shift_id`) REFERENCES `doctor_shift_time` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `appointment_queue`
ALTER TABLE `appointment_queue`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `appointment_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `position` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `shift_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL DEFAULT '2021-01-11',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `bed`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `bed` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `bed_type_id` int(11) DEFAULT NULL,
  `bed_group_id` int(11) DEFAULT NULL,
  `is_active` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `bed_type_id` (`bed_type_id`),
  KEY `bed_group_id` (`bed_group_id`),
  KEY `index_name` (`name`),
  CONSTRAINT `bed_ibfk_1` FOREIGN KEY (`bed_type_id`) REFERENCES `bed_type` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bed_ibfk_2` FOREIGN KEY (`bed_group_id`) REFERENCES `bed_group` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bed_ibfk_3` FOREIGN KEY (`bed_group_id`) REFERENCES `bed_group` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `bed`
ALTER TABLE `bed`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `bed_type_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bed_group_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `bed_group`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `bed_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `color` varchar(50) NOT NULL DEFAULT '#f4f4f4',
  `description` text NOT NULL,
  `floor` int(11) NOT NULL,
  `is_active` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`),
  KEY `index_color` (`color`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `bed_group`
ALTER TABLE `bed_group`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `color` varchar(50) NOT NULL DEFAULT '#f4f4f4',
  ADD COLUMN IF NOT EXISTS `description` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `floor` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `bed_type`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `bed_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `bed_type`
ALTER TABLE `bed_type`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `bill`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `bill` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `case_id` int(11) NOT NULL,
  `attachment` mediumtext DEFAULT NULL,
  `attachment_name` mediumtext DEFAULT NULL,
  `amount` float(10,2) DEFAULT NULL,
  `payment_mode` varchar(100) DEFAULT NULL,
  `cheque_no` varchar(100) DEFAULT NULL,
  `cheque_date` date DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL,
  `note` mediumtext DEFAULT NULL,
  `received_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `case_id` (`case_id`),
  CONSTRAINT `bill_ibfk_1` FOREIGN KEY (`case_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `bill`
ALTER TABLE `bill`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `case_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `attachment` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment_name` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_mode` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_no` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `received_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `birth_report`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `birth_report` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `child_name` varchar(200) NOT NULL,
  `child_pic` text NOT NULL,
  `gender` varchar(200) NOT NULL,
  `birth_date` datetime DEFAULT NULL,
  `weight` varchar(200) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `contact` varchar(20) NOT NULL,
  `mother_pic` text NOT NULL,
  `father_name` varchar(200) NOT NULL,
  `father_pic` text NOT NULL,
  `birth_report` mediumtext DEFAULT NULL,
  `document` text NOT NULL,
  `address` text DEFAULT NULL,
  `is_active` varchar(10) NOT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `patient_id` (`patient_id`),
  KEY `index_child_name` (`child_name`),
  KEY `index_gender` (`gender`),
  KEY `index_weight` (`weight`),
  KEY `index_contact` (`contact`),
  CONSTRAINT `birth_report_ibfk_1` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `birth_report_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `birth_report`
ALTER TABLE `birth_report`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `child_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `child_pic` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `gender` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `birth_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `weight` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `contact` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `mother_pic` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `father_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `father_pic` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `birth_report` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `document` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `address` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `blood_bank_products`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `blood_bank_products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `is_blood_group` int(11) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `blood_bank_products`
ALTER TABLE `blood_bank_products`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_blood_group` int(11) DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `blood_donor`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `blood_donor` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `donor_name` varchar(100) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `blood_bank_product_id` int(11) DEFAULT NULL,
  `gender` varchar(11) DEFAULT NULL,
  `father_name` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `contact_no` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `blood_bank_product_id` (`blood_bank_product_id`),
  KEY `index_donor_name` (`donor_name`),
  KEY `index_gender` (`gender`),
  KEY `index_father_name` (`father_name`),
  KEY `index_contact_no` (`contact_no`),
  CONSTRAINT `blood_donor_ibfk_1` FOREIGN KEY (`blood_bank_product_id`) REFERENCES `blood_bank_products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `blood_donor`
ALTER TABLE `blood_donor`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `donor_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date_of_birth` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `blood_bank_product_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `gender` varchar(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `father_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `address` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `contact_no` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `blood_donor_cycle`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `blood_donor_cycle` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `blood_donor_cycle_id` int(11) NOT NULL,
  `blood_bank_product_id` int(11) DEFAULT NULL,
  `blood_donor_id` int(11) DEFAULT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `donate_date` date DEFAULT NULL,
  `bag_no` varchar(11) DEFAULT NULL,
  `lot` varchar(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `standard_charge` float(10,2) DEFAULT NULL,
  `apply_charge` float(10,2) DEFAULT NULL,
  `amount` float(10,2) DEFAULT NULL,
  `institution` text DEFAULT NULL,
  `note` text DEFAULT NULL,
  `discount_percentage` float(10,2) DEFAULT 0.00,
  `tax_percentage` float(10,2) DEFAULT 0.00,
  `volume` varchar(100) DEFAULT NULL,
  `unit` int(11) DEFAULT NULL,
  `available` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `blood_bank_product_id` (`blood_bank_product_id`),
  KEY `blood_donor_id` (`blood_donor_id`),
  KEY `charge_id` (`charge_id`),
  KEY `index_bag_no` (`bag_no`),
  KEY `index_lot` (`lot`),
  KEY `index_amount` (`amount`),
  KEY `index_unit` (`unit`),
  KEY `index_volume` (`volume`),
  KEY `index_quantity` (`quantity`),
  KEY `index_standard_charge` (`standard_charge`),
  KEY `index_apply_charge` (`apply_charge`),
  CONSTRAINT `blood_donor_cycle_ibfk_1` FOREIGN KEY (`blood_bank_product_id`) REFERENCES `blood_bank_products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blood_donor_cycle_ibfk_2` FOREIGN KEY (`blood_donor_id`) REFERENCES `blood_donor` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blood_donor_cycle_ibfk_3` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `blood_donor_cycle`
ALTER TABLE `blood_donor_cycle`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `blood_donor_cycle_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `blood_bank_product_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `blood_donor_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `donate_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bag_no` varchar(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `lot` varchar(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `quantity` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `standard_charge` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `apply_charge` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `institution` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax_percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `volume` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `unit` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `available` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `blood_issue`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `blood_issue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) NOT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `blood_donor_cycle_id` int(11) DEFAULT NULL,
  `date_of_issue` datetime DEFAULT NULL,
  `hospital_doctor` int(11) DEFAULT NULL,
  `reference` text DEFAULT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `standard_charge` int(11) NOT NULL,
  `tax_percentage` float(10,2) NOT NULL,
  `discount_percentage` float(10,2) DEFAULT 0.00,
  `amount` float(10,2) DEFAULT NULL,
  `net_amount` float(10,2) NOT NULL,
  `institution` text DEFAULT NULL,
  `technician` text DEFAULT NULL,
  `remark` text DEFAULT NULL,
  `organisation_id` int(11) DEFAULT NULL,
  `insurance_validity` date DEFAULT NULL,
  `insurance_id` varchar(250) DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `blood_donor_cycle_id` (`blood_donor_cycle_id`),
  KEY `patient_id` (`patient_id`),
  KEY `charge_id` (`charge_id`),
  KEY `generated_by` (`generated_by`),
  KEY `organisation_id` (`organisation_id`),
  KEY `index_standard_charge` (`standard_charge`),
  KEY `index_tax_percentage` (`tax_percentage`),
  KEY `index_discount_percentage` (`discount_percentage`),
  KEY `index_amount` (`amount`),
  KEY `index_net_amount` (`net_amount`),
  KEY `hospital_doctor` (`hospital_doctor`),
  CONSTRAINT `blood_issue_ibfk_1` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blood_issue_ibfk_2` FOREIGN KEY (`blood_donor_cycle_id`) REFERENCES `blood_donor_cycle` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blood_issue_ibfk_3` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blood_issue_ibfk_4` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blood_issue_ibfk_5` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blood_issue_ibfk_6` FOREIGN KEY (`organisation_id`) REFERENCES `organisation` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blood_issue_ibfk_7` FOREIGN KEY (`hospital_doctor`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `blood_issue`
ALTER TABLE `blood_issue`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `blood_donor_cycle_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date_of_issue` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `hospital_doctor` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `reference` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `standard_charge` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `tax_percentage` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `net_amount` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `institution` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `technician` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `remark` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `organisation_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_validity` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_id` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `captcha`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `captcha` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(250) NOT NULL,
  `status` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `captcha`
ALTER TABLE `captcha`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `status` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `case_references`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `case_references` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `bill_id` int(11) DEFAULT NULL,
  `discount_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `case_references_ibfk_1` (`bill_id`),
  CONSTRAINT `case_references_ibfk_1` FOREIGN KEY (`bill_id`) REFERENCES `bill` (`id`) ON DELETE SET NULL ON UPDATE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `case_references`
ALTER TABLE `case_references`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `bill_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `certificates`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `certificates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `certificate_name` varchar(100) NOT NULL,
  `certificate_text` text DEFAULT NULL,
  `left_header` text NOT NULL,
  `center_header` text NOT NULL,
  `right_header` text NOT NULL,
  `left_footer` text NOT NULL,
  `right_footer` text NOT NULL,
  `center_footer` text NOT NULL,
  `background_image` text NOT NULL,
  `created_for` tinyint(1) NOT NULL COMMENT '1 = staff, 2 = patients',
  `status` tinyint(1) NOT NULL,
  `header_height` int(11) NOT NULL,
  `content_height` int(11) NOT NULL,
  `footer_height` int(11) NOT NULL,
  `content_width` int(11) NOT NULL,
  `enable_patient_image` tinyint(1) NOT NULL COMMENT '0=no,1=yes',
  `enable_image_height` int(11) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `filename_path` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `certificates`
ALTER TABLE `certificates`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `certificate_name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `certificate_text` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `left_header` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `center_header` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `right_header` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `left_footer` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `right_footer` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `center_footer` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `background_image` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_for` tinyint(1) NOT NULL COMMENT '1 = staff, 2 = patients',
  ADD COLUMN IF NOT EXISTS `status` tinyint(1) NOT NULL,
  ADD COLUMN IF NOT EXISTS `header_height` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `content_height` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `footer_height` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `content_width` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `enable_patient_image` tinyint(1) NOT NULL COMMENT '0=no,1=yes',
  ADD COLUMN IF NOT EXISTS `enable_image_height` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `filename_path` text DEFAULT NULL;

-- --------------------------------------------------
-- Table structure for `charge_categories`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `charge_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `charge_type_id` int(11) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `short_code` varchar(30) DEFAULT NULL,
  `is_default` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `charge_type_id` (`charge_type_id`),
  KEY `index_name` (`name`),
  CONSTRAINT `charge_categories_ibfk_1` FOREIGN KEY (`charge_type_id`) REFERENCES `charge_type_master` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `charge_categories`
ALTER TABLE `charge_categories`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `charge_type_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `short_code` varchar(30) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_default` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `charge_categories`
INSERT IGNORE INTO `charge_categories` (`id`, `charge_type_id`, `name`, `description`, `short_code`, `is_default`, `created_at`, `updated_at`) VALUES ('6', '1', 'Doctor Consultation', 'Doctor Consultation Fees', NULL, 'yes', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `charge_categories` (`id`, `charge_type_id`, `name`, `description`, `short_code`, `is_default`, `created_at`, `updated_at`) VALUES ('7', '2', 'OPD Consultation', 'OPD Consultation Fees', NULL, 'yes', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `charge_categories` (`id`, `charge_type_id`, `name`, `description`, `short_code`, `is_default`, `created_at`, `updated_at`) VALUES ('8', '3', 'IPD Charges', 'IPD Hospitalization Charges', NULL, 'yes', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `charge_categories` (`id`, `charge_type_id`, `name`, `description`, `short_code`, `is_default`, `created_at`, `updated_at`) VALUES ('9', '4', 'Pathology Test', 'Pathology Diagnostic Test Fees', NULL, 'yes', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `charge_categories` (`id`, `charge_type_id`, `name`, `description`, `short_code`, `is_default`, `created_at`, `updated_at`) VALUES ('10', '5', 'Radiology Test', 'Radiology Imaging Test Fees', NULL, 'yes', '2026-08-14 09:51:56', '2026-08-14 09:51:56');

-- --------------------------------------------------
-- Table structure for `charge_type_master`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `charge_type_master` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `charge_type` varchar(200) NOT NULL,
  `is_default` varchar(10) NOT NULL,
  `is_active` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_charge_type` (`charge_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `charge_type_master`
ALTER TABLE `charge_type_master`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `charge_type` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_default` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `charge_type_master`
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'Appointment', 'yes', 'yes', '2021-09-24 14:10:32', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'OPD', 'yes', 'yes', '2021-09-24 14:10:02', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('3', 'IPD', 'yes', 'yes', '2021-09-24 14:10:47', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('4', 'Pathology', 'yes', 'yes', '2021-10-22 21:40:03', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('5', 'Radiology', 'yes', 'yes', '2021-10-22 22:10:21', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('6', 'Blood Bank', 'yes', 'yes', '2021-10-22 22:10:33', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('7', 'Ambulance', 'yes', 'yes', '2021-10-22 22:10:44', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('8', 'Procedures', 'yes', 'yes', '2018-08-17 13:40:07', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('9', 'Investigations', 'yes', 'yes', '2018-08-17 13:40:07', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('10', 'Supplier', 'yes', 'yes', '2018-08-17 13:40:07', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('11', 'Operations', 'yes', 'yes', '2018-08-17 13:40:07', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_master` (`id`, `charge_type`, `is_default`, `is_active`, `created_at`, `updated_at`) VALUES ('12', 'Others', 'yes', 'yes', '2018-08-17 13:40:07', '2025-05-10 05:52:22');

-- --------------------------------------------------
-- Table structure for `charge_type_module`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `charge_type_module` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `charge_type_master_id` int(11) DEFAULT NULL,
  `module_shortcode` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `charge_type_master_id` (`charge_type_master_id`),
  CONSTRAINT `charge_type_module_ibfk_1` FOREIGN KEY (`charge_type_master_id`) REFERENCES `charge_type_master` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `charge_type_module`
ALTER TABLE `charge_type_module`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `charge_type_master_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `module_shortcode` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `charge_type_module`
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('2', '1', 'appointment', '2021-10-23 03:52:42', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('4', '2', 'opd', '2021-10-23 03:52:45', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('5', '3', 'ipd', '2021-10-23 03:52:49', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('6', '4', 'pathology', '2021-10-23 03:52:52', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('7', '5', 'radiology', '2021-10-23 03:52:54', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('8', '6', 'blood_bank', '2021-10-23 03:52:56', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('9', '7', 'ambulance', '2021-10-23 03:52:59', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('10', '8', 'opd', '2021-10-23 03:53:03', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('11', '8', 'ipd', '2021-10-23 03:53:04', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('13', '9', 'pathology', '2021-10-23 03:53:09', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('14', '9', 'radiology', '2021-10-23 03:53:11', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('15', '10', 'opd', '2021-10-23 03:53:14', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('16', '10', 'ipd', '2021-10-23 03:53:16', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('17', '11', 'opd', '2021-10-23 03:53:18', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('18', '11', 'ipd', '2021-10-23 03:53:18', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('19', '12', 'appointment', '2021-10-23 03:53:20', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('20', '12', 'opd', '2021-10-23 03:53:21', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('21', '12', 'ipd', '2021-10-23 03:53:21', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('24', '12', 'pathology', '2021-10-23 03:53:25', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('25', '12', 'radiology', '2021-10-23 03:53:27', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('26', '12', 'blood_bank', '2021-10-23 03:53:30', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('27', '12', 'ambulance', '2021-10-23 03:53:31', '2025-05-10 05:52:22');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('28', '3', 'appointment', '2026-09-20 09:01:00', '2026-09-20 09:01:00');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('29', '3', 'opd', '2026-09-20 09:01:01', '2026-09-20 09:01:01');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('30', '3', 'pathology', '2026-09-20 09:01:03', '2026-09-20 09:01:03');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('31', '3', 'radiology', '2026-09-20 09:01:04', '2026-09-20 09:01:04');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('32', '3', 'blood_bank', '2026-09-20 09:01:04', '2026-09-20 09:01:04');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('33', '3', 'ambulance', '2026-09-20 09:01:05', '2026-09-20 09:01:05');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('34', '4', 'appointment', '2026-09-20 09:01:08', '2026-09-20 09:01:08');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('35', '4', 'opd', '2026-09-20 09:01:08', '2026-09-20 09:01:08');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('36', '4', 'ipd', '2026-09-20 09:01:09', '2026-09-20 09:01:09');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('37', '5', 'ipd', '2026-09-20 09:01:12', '2026-09-20 09:01:12');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('38', '6', 'ipd', '2026-09-20 09:01:13', '2026-09-20 09:01:13');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('39', '7', 'ipd', '2026-09-20 09:01:14', '2026-09-20 09:01:14');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('40', '2', 'ipd', '2026-09-20 09:01:15', '2026-09-20 09:01:15');
INSERT IGNORE INTO `charge_type_module` (`id`, `charge_type_master_id`, `module_shortcode`, `created_at`, `updated_at`) VALUES ('41', '1', 'ipd', '2026-09-20 09:01:16', '2026-09-20 09:01:16');

-- --------------------------------------------------
-- Table structure for `charge_units`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `charge_units` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit` varchar(50) DEFAULT NULL,
  `is_active` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_unit` (`unit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `charge_units`
ALTER TABLE `charge_units`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `unit` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `charge_units`
INSERT IGNORE INTO `charge_units` (`id`, `unit`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'INR', '0', '2026-08-22 05:03:36', '2026-08-22 05:03:52');

-- --------------------------------------------------
-- Table structure for `charges`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `charges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `charge_category_id` int(11) DEFAULT NULL,
  `tax_category_id` int(11) DEFAULT NULL,
  `charge_unit_id` int(11) DEFAULT NULL,
  `name` varchar(200) NOT NULL,
  `standard_charge` float(10,2) DEFAULT 0.00,
  `date` date DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `status` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `charge_category_id` (`charge_category_id`),
  KEY `tax_category_id` (`tax_category_id`),
  KEY `charge_unit_id` (`charge_unit_id`),
  KEY `index_name` (`name`),
  KEY `index_standard_charge` (`standard_charge`),
  KEY `index_date` (`date`),
  CONSTRAINT `charges_ibfk_1` FOREIGN KEY (`charge_category_id`) REFERENCES `charge_categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `charges_ibfk_2` FOREIGN KEY (`tax_category_id`) REFERENCES `tax_category` (`id`) ON DELETE CASCADE,
  CONSTRAINT `charges_ibfk_3` FOREIGN KEY (`charge_unit_id`) REFERENCES `charge_units` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `charges`
ALTER TABLE `charges`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `charge_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `tax_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `charge_unit_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `standard_charge` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `status` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `chat_connections`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `chat_connections` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `chat_user_one` int(11) NOT NULL,
  `chat_user_two` int(11) NOT NULL,
  `ip` varchar(30) DEFAULT NULL,
  `time` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `chat_user_one` (`chat_user_one`),
  KEY `chat_user_two` (`chat_user_two`),
  CONSTRAINT `chat_connections_ibfk_1` FOREIGN KEY (`chat_user_one`) REFERENCES `chat_users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chat_connections_ibfk_2` FOREIGN KEY (`chat_user_two`) REFERENCES `chat_users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `chat_connections`
ALTER TABLE `chat_connections`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `chat_user_one` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `chat_user_two` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ip` varchar(30) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `time` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `chat_messages`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `chat_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `message` text DEFAULT NULL,
  `chat_user_id` int(11) NOT NULL,
  `ip` varchar(30) NOT NULL,
  `time` int(11) NOT NULL,
  `is_first` int(11) DEFAULT 0,
  `is_read` int(11) NOT NULL DEFAULT 0,
  `chat_connection_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `chat_user_id` (`chat_user_id`),
  KEY `chat_connection_id` (`chat_connection_id`),
  CONSTRAINT `chat_messages_ibfk_1` FOREIGN KEY (`chat_user_id`) REFERENCES `chat_users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chat_messages_ibfk_2` FOREIGN KEY (`chat_connection_id`) REFERENCES `chat_connections` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `chat_messages`
ALTER TABLE `chat_messages`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `message` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `chat_user_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ip` varchar(30) NOT NULL,
  ADD COLUMN IF NOT EXISTS `time` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_first` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `is_read` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `chat_connection_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `chat_users`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `chat_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_type` varchar(20) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `create_staff_id` int(11) DEFAULT NULL,
  `create_patient_id` int(11) DEFAULT NULL,
  `is_active` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `patient_id` (`patient_id`),
  KEY `create_staff_id` (`create_staff_id`),
  KEY `create_patient_id` (`create_patient_id`),
  CONSTRAINT `chat_users_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chat_users_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chat_users_ibfk_3` FOREIGN KEY (`create_staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chat_users_ibfk_4` FOREIGN KEY (`create_patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `chat_users`
ALTER TABLE `chat_users`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `user_type` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `create_staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `create_patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `complaint`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `complaint` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `complaint_type_id` int(11) DEFAULT NULL,
  `source` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `email` varchar(200) NOT NULL,
  `date` date DEFAULT NULL,
  `description` text DEFAULT NULL,
  `action_taken` varchar(200) NOT NULL,
  `assigned` varchar(50) NOT NULL,
  `note` text DEFAULT NULL,
  `image` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `complaint_type_id` (`complaint_type_id`),
  CONSTRAINT `complaint_ibfk_1` FOREIGN KEY (`complaint_type_id`) REFERENCES `complaint_type` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `complaint`
ALTER TABLE `complaint`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `complaint_type_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `source` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `email` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `action_taken` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `assigned` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `image` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `complaint_type`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `complaint_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `complaint_type` varchar(100) NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_complaint_type` (`complaint_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `complaint_type`
ALTER TABLE `complaint_type`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `complaint_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `conference_staff`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `conference_staff` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `conference_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `conference_id` (`conference_id`),
  KEY `staff_id` (`staff_id`),
  CONSTRAINT `conference_staff_ibfk_1` FOREIGN KEY (`conference_id`) REFERENCES `conferences` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conference_staff_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `conference_staff`
ALTER TABLE `conference_staff`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `conference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `conferences`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `conferences` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `purpose` varchar(200) NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `visit_details_id` int(11) DEFAULT NULL,
  `ipd_id` int(11) DEFAULT NULL,
  `created_id` int(11) DEFAULT NULL,
  `title` text DEFAULT NULL,
  `date` datetime NOT NULL,
  `duration` int(11) NOT NULL,
  `password` varchar(100) NOT NULL,
  `host_video` int(11) NOT NULL,
  `client_video` int(11) NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `timezone` text DEFAULT NULL,
  `return_response` text DEFAULT NULL,
  `api_type` varchar(50) NOT NULL,
  `status` int(11) NOT NULL,
  `live_consult_link` int(11) NOT NULL DEFAULT 1 COMMENT 'appointment zoom link for front user status',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `patient_id` (`patient_id`),
  KEY `visit_details_id` (`visit_details_id`),
  KEY `ipd_id` (`ipd_id`),
  KEY `created_id` (`created_id`),
  CONSTRAINT `conferences_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conferences_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conferences_ibfk_3` FOREIGN KEY (`visit_details_id`) REFERENCES `visit_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conferences_ibfk_4` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conferences_ibfk_5` FOREIGN KEY (`created_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `conferences`
ALTER TABLE `conferences`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `purpose` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `visit_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `title` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `duration` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `password` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `host_video` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `client_video` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `timezone` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `return_response` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `api_type` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `status` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `live_consult_link` int(11) NOT NULL DEFAULT 1 COMMENT 'appointment zoom link for front user status',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `conferences_history`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `conferences_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `conference_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `total_hit` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `conference_id` (`conference_id`),
  KEY `staff_id` (`staff_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `conferences_history_ibfk_1` FOREIGN KEY (`conference_id`) REFERENCES `conferences` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conferences_history_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `conferences_history_ibfk_3` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `conferences_history`
ALTER TABLE `conferences_history`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `conference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `total_hit` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `consult_charges`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `consult_charges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `doctor` int(11) DEFAULT NULL,
  `standard_charge` float(10,2) NOT NULL,
  `date` date NOT NULL,
  `status` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `doctor` (`doctor`),
  CONSTRAINT `consult_charges_ibfk_1` FOREIGN KEY (`doctor`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `consult_charges`
ALTER TABLE `consult_charges`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `doctor` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `standard_charge` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `status` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `consultant_register`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `consultant_register` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ipd_id` int(11) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `ins_date` date DEFAULT NULL,
  `instruction` text DEFAULT NULL,
  `cons_doctor` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ipd_id` (`ipd_id`),
  KEY `cons_doctor` (`cons_doctor`),
  CONSTRAINT `consultant_register_ibfk_1` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `consultant_register_ibfk_2` FOREIGN KEY (`cons_doctor`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `consultant_register`
ALTER TABLE `consultant_register`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ins_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `instruction` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cons_doctor` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `content_for`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `content_for` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role` varchar(50) DEFAULT NULL,
  `content_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `content_id` (`content_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `content_for_ibfk_1` FOREIGN KEY (`content_id`) REFERENCES `contents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `content_for_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `content_for`
ALTER TABLE `content_for`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `role` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `content_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `user_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `content_types`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `content_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_active` int(11) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `content_types`
ALTER TABLE `content_types`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `contents`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `contents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `is_public` varchar(10) DEFAULT 'No',
  `file` text DEFAULT NULL,
  `note` text DEFAULT NULL,
  `date` date DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'no',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `contents`
ALTER TABLE `contents`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `title` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_public` varchar(10) DEFAULT 'No',
  ADD COLUMN IF NOT EXISTS `file` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `custom_field_values`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `custom_field_values` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `belong_table_id` int(11) DEFAULT NULL,
  `custom_field_id` int(11) DEFAULT NULL,
  `field_value` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `custom_field_id` (`custom_field_id`),
  KEY `index_field_value` (`field_value`),
  KEY `index_belong_table_id` (`belong_table_id`),
  KEY `index_custom_field_id` (`custom_field_id`),
  CONSTRAINT `custom_field_values_ibfk_1` FOREIGN KEY (`custom_field_id`) REFERENCES `custom_fields` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `custom_field_values`
ALTER TABLE `custom_field_values`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `belong_table_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `custom_field_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `field_value` varchar(500) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `custom_fields`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `custom_fields` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `belong_to` varchar(100) DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `bs_column` int(11) DEFAULT NULL,
  `validation` int(11) DEFAULT 0,
  `field_values` mediumtext DEFAULT NULL,
  `visible_on_print` int(11) DEFAULT NULL,
  `visible_on_report` int(11) DEFAULT NULL,
  `visible_on_table` int(11) DEFAULT NULL,
  `visible_on_patient_panel` int(11) DEFAULT NULL,
  `weight` int(11) DEFAULT NULL,
  `is_active` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`),
  KEY `index_belong_to` (`belong_to`),
  KEY `index_type` (`type`),
  KEY `index_visible_on_table` (`visible_on_table`),
  KEY `index_visible_on_print` (`visible_on_print`),
  KEY `index_visible_on_report` (`visible_on_report`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `custom_fields`
ALTER TABLE `custom_fields`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `belong_to` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bs_column` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `validation` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `field_values` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `visible_on_print` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `visible_on_report` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `visible_on_table` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `visible_on_patient_panel` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `weight` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `death_report`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `death_report` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) DEFAULT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `attachment` text NOT NULL,
  `attachment_name` text DEFAULT NULL,
  `death_date` datetime NOT NULL,
  `guardian_name` varchar(200) NOT NULL,
  `death_report` text DEFAULT NULL,
  `is_active` varchar(10) NOT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `death_report_ibfk_1` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `death_report_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `death_report`
ALTER TABLE `death_report`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `attachment_name` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `death_date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `guardian_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `death_report` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `department`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `department` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `department_name` varchar(200) NOT NULL,
  `is_active` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_department_name` (`department_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `department`
ALTER TABLE `department`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `department_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `discharge_card`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `discharge_card` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `case_reference_id` int(11) DEFAULT NULL,
  `opd_details_id` int(11) DEFAULT NULL,
  `ipd_details_id` int(11) DEFAULT NULL,
  `discharge_by` int(11) DEFAULT NULL,
  `discharge_date` datetime DEFAULT NULL,
  `discharge_status` int(11) NOT NULL,
  `death_date` datetime DEFAULT NULL,
  `refer_date` datetime DEFAULT NULL,
  `refer_to_hospital` varchar(255) DEFAULT NULL,
  `reason_for_referral` varchar(255) DEFAULT NULL,
  `operation` varchar(225) NOT NULL,
  `diagnosis` varchar(255) NOT NULL,
  `investigations` text DEFAULT NULL,
  `treatment_home` varchar(255) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `opd_details_id` (`opd_details_id`),
  KEY `ipd_details_id` (`ipd_details_id`),
  KEY `discharge_by` (`discharge_by`),
  CONSTRAINT `discharge_card_ibfk_1` FOREIGN KEY (`ipd_details_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `discharge_card_ibfk_2` FOREIGN KEY (`discharge_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `discharge_card_ibfk_3` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `discharge_card_ibfk_4` FOREIGN KEY (`opd_details_id`) REFERENCES `opd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `discharge_card_ibfk_5` FOREIGN KEY (`ipd_details_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `discharge_card_ibfk_6` FOREIGN KEY (`discharge_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `discharge_card`
ALTER TABLE `discharge_card`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `opd_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `discharge_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `discharge_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `discharge_status` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `death_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `refer_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `refer_to_hospital` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `reason_for_referral` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `operation` varchar(225) NOT NULL,
  ADD COLUMN IF NOT EXISTS `diagnosis` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `investigations` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `treatment_home` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `dispatch_receive`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `dispatch_receive` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(50) NOT NULL,
  `to_title` varchar(100) NOT NULL,
  `address` text DEFAULT NULL,
  `note` text DEFAULT NULL,
  `from_title` varchar(200) NOT NULL,
  `date` date DEFAULT NULL,
  `image` varchar(100) NOT NULL,
  `type` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_reference_no` (`reference_no`),
  KEY `index_to_title` (`to_title`),
  KEY `index_from_title` (`from_title`),
  KEY `index_date` (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `dispatch_receive`
ALTER TABLE `dispatch_receive`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `reference_no` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `to_title` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `address` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `from_title` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `image` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `doctor_absent`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `doctor_absent` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `index_date` (`date`),
  CONSTRAINT `doctor_absent_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `doctor_absent`
ALTER TABLE `doctor_absent`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `doctor_global_shift`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `doctor_global_shift` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `global_shift_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `global_shift_id` (`global_shift_id`),
  KEY `staff_id` (`staff_id`),
  CONSTRAINT `doctor_global_shift_ibfk_1` FOREIGN KEY (`global_shift_id`) REFERENCES `global_shift` (`id`) ON DELETE CASCADE,
  CONSTRAINT `doctor_global_shift_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `doctor_global_shift`
ALTER TABLE `doctor_global_shift`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `global_shift_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `doctor_shift_time`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `doctor_shift_time` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `day` varchar(20) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `doctor_global_shift_id` int(11) DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `doctor_global_shift_id` (`doctor_global_shift_id`),
  KEY `index_day` (`day`),
  CONSTRAINT `doctor_shift_time_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `doctor_shift_time_ibfk_3` FOREIGN KEY (`doctor_global_shift_id`) REFERENCES `doctor_global_shift` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `doctor_shift_time`
ALTER TABLE `doctor_shift_time`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `day` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_global_shift_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `start_time` time DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `end_time` time DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `dose_duration`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `dose_duration` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `dose_duration`
ALTER TABLE `dose_duration`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `dose_interval`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `dose_interval` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `dose_interval`
ALTER TABLE `dose_interval`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `duty_roster_assign`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `duty_roster_assign` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` int(11) NOT NULL,
  `roster_duty_date` date DEFAULT NULL,
  `floor_id` int(11) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `staff_id` int(11) NOT NULL,
  `duty_roster_list_id` int(11) NOT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `duty_roster_list_id` (`duty_roster_list_id`),
  KEY `department_id` (`department_id`),
  KEY `staff_id` (`staff_id`),
  KEY `floor_id` (`floor_id`),
  KEY `index_roster_duty_date` (`roster_duty_date`),
  KEY `duty_roster_assign_ibfk_5` (`generated_by`),
  CONSTRAINT `duty_roster_assign_ibfk_1` FOREIGN KEY (`duty_roster_list_id`) REFERENCES `duty_roster_list` (`id`) ON DELETE CASCADE,
  CONSTRAINT `duty_roster_assign_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `department` (`id`) ON DELETE CASCADE,
  CONSTRAINT `duty_roster_assign_ibfk_3` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `duty_roster_assign_ibfk_4` FOREIGN KEY (`floor_id`) REFERENCES `floor` (`id`) ON DELETE CASCADE,
  CONSTRAINT `duty_roster_assign_ibfk_5` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `duty_roster_assign`
ALTER TABLE `duty_roster_assign`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `code` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `roster_duty_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `floor_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `department_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `duty_roster_list_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `duty_roster_list`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `duty_roster_list` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `duty_roster_shift_id` int(11) NOT NULL,
  `duty_roster_start_date` date NOT NULL,
  `duty_roster_end_date` date NOT NULL,
  `duty_roster_total_day` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `duty_roster_shift_id` (`duty_roster_shift_id`),
  KEY `index_duty_roster_start_date` (`duty_roster_start_date`),
  KEY `index_duty_roster_end_date` (`duty_roster_end_date`),
  CONSTRAINT `duty_roster_list_ibfk_1` FOREIGN KEY (`duty_roster_shift_id`) REFERENCES `duty_roster_shift` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `duty_roster_list`
ALTER TABLE `duty_roster_list`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `duty_roster_shift_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `duty_roster_start_date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `duty_roster_end_date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `duty_roster_total_day` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `duty_roster_shift`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `duty_roster_shift` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `shift_name` varchar(255) NOT NULL,
  `shift_start` time NOT NULL,
  `shift_end` time NOT NULL,
  `shift_hour` time NOT NULL,
  `is_active` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_shift_name` (`shift_name`),
  KEY `index_shift_start` (`shift_start`),
  KEY `index_shift_end` (`shift_end`),
  KEY `index_shift_hour` (`shift_hour`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `duty_roster_shift`
ALTER TABLE `duty_roster_shift`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `shift_name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `shift_start` time NOT NULL,
  ADD COLUMN IF NOT EXISTS `shift_end` time NOT NULL,
  ADD COLUMN IF NOT EXISTS `shift_hour` time NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `email_config`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `email_config` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `email_type` varchar(100) DEFAULT NULL,
  `smtp_server` varchar(100) DEFAULT NULL,
  `smtp_port` varchar(100) DEFAULT NULL,
  `smtp_username` varchar(100) DEFAULT NULL,
  `smtp_password` varchar(100) DEFAULT NULL,
  `ssl_tls` varchar(100) DEFAULT NULL,
  `smtp_auth` varchar(10) NOT NULL,
  `is_active` varchar(10) NOT NULL DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `email_config`
ALTER TABLE `email_config`
  ADD COLUMN IF NOT EXISTS `id` int(10) unsigned NOT NULL,
  ADD COLUMN IF NOT EXISTS `email_type` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `smtp_server` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `smtp_port` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `smtp_username` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `smtp_password` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ssl_tls` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `smtp_auth` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `email_config`
INSERT IGNORE INTO `email_config` (`id`, `email_type`, `smtp_server`, `smtp_port`, `smtp_username`, `smtp_password`, `ssl_tls`, `smtp_auth`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'sendmail', '', '', '', '', '', 'true', 'yes', '2021-09-24 12:44:21', '2025-05-10 05:52:23');

-- --------------------------------------------------
-- Table structure for `events`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `events` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `event_title` varchar(200) NOT NULL,
  `event_description` text DEFAULT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `event_type` varchar(100) NOT NULL,
  `event_color` varchar(200) NOT NULL,
  `event_for` varchar(100) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `is_active` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `start_date` (`start_date`),
  KEY `index_end_date` (`end_date`),
  KEY `index_event_type` (`event_type`) USING BTREE,
  KEY `index_event_color` (`event_color`) USING BTREE,
  KEY `index_event_title` (`event_title`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `events_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `events`
ALTER TABLE `events`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `event_title` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `event_description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `start_date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `end_date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `event_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `event_color` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `event_for` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `role_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `expense_head`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `expense_head` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `exp_category` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'yes',
  `is_deleted` varchar(10) DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_exp_category` (`exp_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `expense_head`
ALTER TABLE `expense_head`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `exp_category` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'yes',
  ADD COLUMN IF NOT EXISTS `is_deleted` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `expenses`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `expenses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `exp_head_id` int(11) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `invoice_no` varchar(200) NOT NULL,
  `date` date DEFAULT NULL,
  `amount` float(10,2) DEFAULT NULL,
  `documents` text DEFAULT NULL,
  `note` text DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'yes',
  `is_deleted` varchar(10) DEFAULT 'no',
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `exp_head_id` (`exp_head_id`),
  KEY `generated_by` (`generated_by`),
  KEY `index_invoice_no` (`invoice_no`),
  KEY `index_name` (`name`),
  KEY `index_date` (`date`) USING BTREE,
  KEY `index_amount` (`amount`) USING BTREE,
  CONSTRAINT `expenses_ibfk_1` FOREIGN KEY (`exp_head_id`) REFERENCES `expense_head` (`id`) ON DELETE CASCADE,
  CONSTRAINT `expenses_ibfk_2` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `expenses`
ALTER TABLE `expenses`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `exp_head_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `invoice_no` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `documents` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'yes',
  ADD COLUMN IF NOT EXISTS `is_deleted` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `failed_message_queue`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `failed_message_queue` (
  `id` int(11) NOT NULL,
  `notification_type` text DEFAULT NULL,
  `sender_details` text DEFAULT NULL,
  `schedule_date` datetime DEFAULT NULL,
  `priority` int(11) NOT NULL DEFAULT 0 COMMENT '1=high-priority, 0=normal queue',
  `status` varchar(50) DEFAULT 'failed',
  `sent_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  `attempts` int(11) NOT NULL DEFAULT 0,
  `failed_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `failed_message_queue`
ALTER TABLE `failed_message_queue`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `notification_type` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `sender_details` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `schedule_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `priority` int(11) NOT NULL DEFAULT 0 COMMENT '1=high-priority, 0=normal queue',
  ADD COLUMN IF NOT EXISTS `status` varchar(50) DEFAULT 'failed',
  ADD COLUMN IF NOT EXISTS `sent_at` timestamp NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NULL DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attempts` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `failed_at` datetime NOT NULL;

-- --------------------------------------------------
-- Table structure for `filetypes`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `filetypes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `file_extension` text DEFAULT NULL,
  `file_mime` text DEFAULT NULL,
  `file_size` int(11) NOT NULL,
  `image_extension` text DEFAULT NULL,
  `image_mime` text DEFAULT NULL,
  `image_size` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `filetypes`
ALTER TABLE `filetypes`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `file_extension` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `file_mime` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `file_size` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `image_extension` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `image_mime` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `image_size` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `finding`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `finding` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `finding_category_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `finding_category_id` (`finding_category_id`),
  KEY `index_name` (`name`),
  CONSTRAINT `finding_ibfk_1` FOREIGN KEY (`finding_category_id`) REFERENCES `finding_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `finding`
ALTER TABLE `finding`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `finding_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `finding_category`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `finding_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `finding_category`
ALTER TABLE `finding_category`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `category` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `floor`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `floor` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `floor`
ALTER TABLE `floor`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `front_cms_media_gallery`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `front_cms_media_gallery` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `image` varchar(300) DEFAULT NULL,
  `thumb_path` varchar(300) DEFAULT NULL,
  `dir_path` varchar(300) DEFAULT NULL,
  `img_name` varchar(300) DEFAULT NULL,
  `thumb_name` varchar(300) DEFAULT NULL,
  `file_type` varchar(100) NOT NULL,
  `file_size` varchar(100) NOT NULL,
  `vid_url` mediumtext DEFAULT NULL,
  `vid_title` varchar(250) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `front_cms_media_gallery`
ALTER TABLE `front_cms_media_gallery`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `image` varchar(300) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `thumb_path` varchar(300) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `dir_path` varchar(300) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `img_name` varchar(300) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `thumb_name` varchar(300) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `file_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `file_size` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `vid_url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `vid_title` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `front_cms_menu_items`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `front_cms_menu_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `menu_id` int(11) DEFAULT NULL,
  `menu` varchar(100) DEFAULT NULL,
  `page_id` int(11) NOT NULL,
  `parent_id` int(11) NOT NULL,
  `ext_url` mediumtext DEFAULT NULL,
  `open_new_tab` int(11) DEFAULT 0,
  `ext_url_link` mediumtext DEFAULT NULL,
  `slug` varchar(200) DEFAULT NULL,
  `weight` int(11) DEFAULT NULL,
  `publish` int(11) NOT NULL DEFAULT 0,
  `description` mediumtext DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `front_cms_menu_items`
ALTER TABLE `front_cms_menu_items`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `menu_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `menu` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `page_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `parent_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ext_url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `open_new_tab` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `ext_url_link` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `slug` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `weight` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `publish` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `front_cms_menu_items`
INSERT IGNORE INTO `front_cms_menu_items` (`id`, `menu_id`, `menu`, `page_id`, `parent_id`, `ext_url`, `open_new_tab`, `ext_url_link`, `slug`, `weight`, `publish`, `description`, `is_active`, `created_at`, `updated_at`) VALUES ('1', '2', 'Home', '1', '0', NULL, NULL, NULL, 'home-1', NULL, '0', NULL, 'no', '2018-07-14 03:14:12', '2025-05-10 05:52:23');
INSERT IGNORE INTO `front_cms_menu_items` (`id`, `menu_id`, `menu`, `page_id`, `parent_id`, `ext_url`, `open_new_tab`, `ext_url_link`, `slug`, `weight`, `publish`, `description`, `is_active`, `created_at`, `updated_at`) VALUES ('2', '1', 'Appointment', '0', '0', '1', NULL, 'http://yourdomainname.com/form/appointment', 'appointment', '2', '0', NULL, 'no', '2021-09-27 12:04:57', '2025-05-10 05:52:23');
INSERT IGNORE INTO `front_cms_menu_items` (`id`, `menu_id`, `menu`, `page_id`, `parent_id`, `ext_url`, `open_new_tab`, `ext_url_link`, `slug`, `weight`, `publish`, `description`, `is_active`, `created_at`, `updated_at`) VALUES ('3', '1', 'Home', '1', '0', NULL, NULL, NULL, 'home', NULL, '0', NULL, 'no', '2019-01-24 03:18:17', '2025-05-10 05:52:23');
INSERT IGNORE INTO `front_cms_menu_items` (`id`, `menu_id`, `menu`, `page_id`, `parent_id`, `ext_url`, `open_new_tab`, `ext_url_link`, `slug`, `weight`, `publish`, `description`, `is_active`, `created_at`, `updated_at`) VALUES ('4', '2', 'Appointment', '0', '0', '1', NULL, 'http://yourdomainname.com/form/appointment', 'appointment-1', NULL, '0', NULL, 'no', '2019-11-02 10:54:41', '2025-05-10 05:52:23');

-- --------------------------------------------------
-- Table structure for `front_cms_menus`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `front_cms_menus` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `menu` varchar(100) DEFAULT NULL,
  `slug` varchar(200) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `open_new_tab` int(11) NOT NULL DEFAULT 0,
  `ext_url` mediumtext DEFAULT NULL,
  `ext_url_link` mediumtext DEFAULT NULL,
  `publish` int(11) NOT NULL DEFAULT 0,
  `content_type` varchar(10) NOT NULL DEFAULT 'manual',
  `is_active` varchar(10) DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `front_cms_menus`
ALTER TABLE `front_cms_menus`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `menu` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `slug` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `open_new_tab` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `ext_url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ext_url_link` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `publish` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `content_type` varchar(10) NOT NULL DEFAULT 'manual',
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `front_cms_menus`
INSERT IGNORE INTO `front_cms_menus` (`id`, `menu`, `slug`, `description`, `open_new_tab`, `ext_url`, `ext_url_link`, `publish`, `content_type`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'Main Menu', 'main-menu', 'Main menu', '0', '', '', '0', 'default', 'no', '2018-04-20 03:54:49', '2025-05-10 05:52:23');
INSERT IGNORE INTO `front_cms_menus` (`id`, `menu`, `slug`, `description`, `open_new_tab`, `ext_url`, `ext_url_link`, `publish`, `content_type`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'Bottom Menu', 'bottom-menu', 'Bottom Menu', '0', '', '', '0', 'default', 'no', '2018-04-20 03:54:55', '2025-05-10 05:52:23');

-- --------------------------------------------------
-- Table structure for `front_cms_page_contents`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `front_cms_page_contents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `page_id` int(11) DEFAULT NULL,
  `content_type` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `page_id` (`page_id`),
  CONSTRAINT `front_cms_page_contents_ibfk_1` FOREIGN KEY (`page_id`) REFERENCES `front_cms_pages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `front_cms_page_contents`
ALTER TABLE `front_cms_page_contents`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `page_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `content_type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `front_cms_pages`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `front_cms_pages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `page_type` varchar(10) NOT NULL DEFAULT 'manual',
  `is_homepage` int(11) DEFAULT 0,
  `title` varchar(250) DEFAULT NULL,
  `url` varchar(250) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `slug` varchar(200) DEFAULT NULL,
  `meta_title` mediumtext DEFAULT NULL,
  `meta_description` mediumtext DEFAULT NULL,
  `meta_keyword` mediumtext DEFAULT NULL,
  `feature_image` varchar(200) NOT NULL,
  `description` longtext DEFAULT NULL,
  `publish_date` date DEFAULT NULL,
  `publish` int(11) DEFAULT 0,
  `sidebar` int(11) DEFAULT 0,
  `layout_type` varchar(50) NOT NULL DEFAULT 'blank',
  `page_section_data` text DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `front_cms_pages`
ALTER TABLE `front_cms_pages`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `page_type` varchar(10) NOT NULL DEFAULT 'manual',
  ADD COLUMN IF NOT EXISTS `is_homepage` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `title` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `url` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `slug` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `meta_title` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `meta_description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `meta_keyword` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `feature_image` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` longtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `publish_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `publish` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `sidebar` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `layout_type` varchar(50) NOT NULL DEFAULT 'blank',
  ADD COLUMN IF NOT EXISTS `page_section_data` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `front_cms_pages`
INSERT IGNORE INTO `front_cms_pages` (`id`, `page_type`, `is_homepage`, `title`, `url`, `type`, `slug`, `meta_title`, `meta_description`, `meta_keyword`, `feature_image`, `description`, `publish_date`, `publish`, `sidebar`, `layout_type`, `page_section_data`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'default', '1', 'Home page first new', 'page/home-page-first-new', 'page', 'home-page-first-new', '', '', '', '', '<p>Home page first</p>', '0000-00-00', '1', '1', 'blank', NULL, 'no', '2021-09-28 15:49:10', '2025-05-10 05:52:23');
INSERT IGNORE INTO `front_cms_pages` (`id`, `page_type`, `is_homepage`, `title`, `url`, `type`, `slug`, `meta_title`, `meta_description`, `meta_keyword`, `feature_image`, `description`, `publish_date`, `publish`, `sidebar`, `layout_type`, `page_section_data`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'default', '0', 'Complain', 'page/complain', 'page', 'complain', 'Complain form', '                                                                                                                                                                                    complain form                                                                                                                                                                                                                                ', 'complain form', '', '<div class=\"col-md-12 col-sm-12\">\r\n<h2 class=\"text-center\">&nbsp;</h2>\r\n\r\n<p class=\"text-center\">[form-builder:complain]</p>\r\n</div>', '0000-00-00', '1', '1', 'blank', NULL, 'no', '2019-01-24 03:00:12', '2025-05-10 05:52:23');
INSERT IGNORE INTO `front_cms_pages` (`id`, `page_type`, `is_homepage`, `title`, `url`, `type`, `slug`, `meta_title`, `meta_description`, `meta_keyword`, `feature_image`, `description`, `publish_date`, `publish`, `sidebar`, `layout_type`, `page_section_data`, `is_active`, `created_at`, `updated_at`) VALUES ('3', 'default', '0', '404 page', 'page/404-page', 'page', '404-page', '', '                                ', '', '', '<title></title>\r\n<p>404 page found</p>', '0000-00-00', '0', NULL, 'blank', NULL, 'no', '2021-09-24 11:35:15', '2025-05-10 05:52:23');
INSERT IGNORE INTO `front_cms_pages` (`id`, `page_type`, `is_homepage`, `title`, `url`, `type`, `slug`, `meta_title`, `meta_description`, `meta_keyword`, `feature_image`, `description`, `publish_date`, `publish`, `sidebar`, `layout_type`, `page_section_data`, `is_active`, `created_at`, `updated_at`) VALUES ('4', 'default', '0', 'Contact us', 'page/contact-us', 'page', 'contact-us', '', '', '', '', '<p>[form-builder:contact_us]</p>', '0000-00-00', '0', NULL, 'blank', NULL, 'no', '2021-09-24 06:27:54', '2025-05-10 05:52:23');
INSERT IGNORE INTO `front_cms_pages` (`id`, `page_type`, `is_homepage`, `title`, `url`, `type`, `slug`, `meta_title`, `meta_description`, `meta_keyword`, `feature_image`, `description`, `publish_date`, `publish`, `sidebar`, `layout_type`, `page_section_data`, `is_active`, `created_at`, `updated_at`) VALUES ('5', 'manual', '0', 'our-appointment', 'page/our-appointment', 'page', 'our-appointment', '', '', '', '', '<form action=\"welcome/appointment\" method=\"get\">First name: <input name=\"fname\" type=\"text\" /><br />\r\nLast name: <input name=\"lname\" type=\"text\" /><br />\r\n<input type=\"submit\" value=\"Submit\" />&nbsp;</form>', '0000-00-00', '0', '1', 'blank', NULL, 'no', '2021-09-24 11:35:25', '2025-05-10 05:52:23');

-- --------------------------------------------------
-- Table structure for `front_cms_program_photos`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `front_cms_program_photos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `program_id` int(11) DEFAULT NULL,
  `media_gallery_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `program_id` (`program_id`),
  CONSTRAINT `front_cms_program_photos_ibfk_1` FOREIGN KEY (`program_id`) REFERENCES `front_cms_programs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `front_cms_program_photos`
ALTER TABLE `front_cms_program_photos`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `program_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `media_gallery_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `front_cms_programs`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `front_cms_programs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(50) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `url` mediumtext DEFAULT NULL,
  `title` varchar(200) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `event_start` date DEFAULT NULL,
  `event_end` date DEFAULT NULL,
  `event_venue` mediumtext DEFAULT NULL,
  `description` mediumtext DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'no',
  `meta_title` mediumtext DEFAULT NULL,
  `meta_description` mediumtext DEFAULT NULL,
  `meta_keyword` mediumtext DEFAULT NULL,
  `feature_image` text DEFAULT NULL,
  `publish_date` date DEFAULT NULL,
  `publish` varchar(10) NOT NULL DEFAULT '0',
  `sidebar` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `front_cms_programs`
ALTER TABLE `front_cms_programs`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `slug` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `title` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `event_start` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `event_end` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `event_venue` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `meta_title` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `meta_description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `meta_keyword` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `feature_image` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `publish_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `publish` varchar(10) NOT NULL DEFAULT '0',
  ADD COLUMN IF NOT EXISTS `sidebar` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `front_cms_settings`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `front_cms_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `theme` varchar(50) DEFAULT NULL,
  `theme_color` varchar(50) NOT NULL DEFAULT 'aurora',
  `home_layout` varchar(50) NOT NULL DEFAULT 'hospital',
  `home_section_data` longtext DEFAULT NULL,
  `static_pages_data` longtext DEFAULT NULL,
  `is_active_rtl` int(11) DEFAULT 0,
  `is_active_front_cms` int(11) DEFAULT 0,
  `is_active_online_appointment` int(11) DEFAULT NULL,
  `is_active_sidebar` int(11) DEFAULT 0,
  `logo` text DEFAULT NULL,
  `contact_us_email` varchar(100) DEFAULT NULL,
  `complain_form_email` varchar(100) DEFAULT NULL,
  `sidebar_options` mediumtext DEFAULT NULL,
  `fb_url` mediumtext DEFAULT NULL,
  `twitter_url` mediumtext DEFAULT NULL,
  `youtube_url` mediumtext DEFAULT NULL,
  `google_plus` mediumtext DEFAULT NULL,
  `instagram_url` mediumtext DEFAULT NULL,
  `pinterest_url` mediumtext DEFAULT NULL,
  `linkedin_url` mediumtext DEFAULT NULL,
  `google_analytics` mediumtext DEFAULT NULL,
  `footer_text` varchar(500) DEFAULT NULL,
  `fav_icon` varchar(250) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `front_cms_settings`
ALTER TABLE `front_cms_settings`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `theme` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `theme_color` varchar(50) NOT NULL DEFAULT 'aurora',
  ADD COLUMN IF NOT EXISTS `home_layout` varchar(50) NOT NULL DEFAULT 'hospital',
  ADD COLUMN IF NOT EXISTS `home_section_data` longtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `static_pages_data` longtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active_rtl` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `is_active_front_cms` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `is_active_online_appointment` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active_sidebar` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `logo` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `contact_us_email` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `complain_form_email` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `sidebar_options` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `fb_url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `twitter_url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `youtube_url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `google_plus` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `instagram_url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pinterest_url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `linkedin_url` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `google_analytics` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `footer_text` varchar(500) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `fav_icon` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `front_cms_settings`
INSERT IGNORE INTO `front_cms_settings` (`id`, `theme`, `theme_color`, `home_layout`, `home_section_data`, `static_pages_data`, `is_active_rtl`, `is_active_front_cms`, `is_active_online_appointment`, `is_active_sidebar`, `logo`, `contact_us_email`, `complain_form_email`, `sidebar_options`, `fb_url`, `twitter_url`, `youtube_url`, `google_plus`, `instagram_url`, `pinterest_url`, `linkedin_url`, `google_analytics`, `footer_text`, `fav_icon`, `created_at`, `updated_at`) VALUES ('1', 'atrium', 'aurora', 'hospital', '{\"hero_media\":{\"hospital\":{\"bg_image\":\"https:\\/\\/images.unsplash.com\\/photo-1538108149393-fbbd81895907?w=1920&q=80&auto=format&fit=crop\",\"bg_video\":\"https:\\/\\/videos.pexels.com\\/video-files\\/6130116\\/6130116-hd_1920_1080_30fps.mp4\"},\"specialist\":{\"bg_image\":\"https:\\/\\/images.unsplash.com\\/photo-1559839734-2b71ea197ec2?w=1920&q=80&auto=format&fit=crop\",\"bg_video\":\"\"},\"dental\":{\"bg_image\":\"https:\\/\\/images.unsplash.com\\/photo-1606811971618-4486d14f3f99?w=1920&q=80&auto=format&fit=crop\",\"bg_video\":\"\"},\"eye\":{\"bg_image\":\"https:\\/\\/images.unsplash.com\\/photo-1551601651-2a8555f1a136?w=1920&q=80&auto=format&fit=crop\",\"bg_video\":\"https:\\/\\/videos.pexels.com\\/video-files\\/7580479\\/7580479-uhd_4096_2160_25fps.mp4\"},\"diagnostic\":{\"bg_image\":\"https:\\/\\/images.pexels.com\\/videos\\/4468981\\/free-video-4468981.jpg?auto=compress&cs=tinysrgb&w=1920\",\"bg_video\":\"https:\\/\\/videos.pexels.com\\/video-files\\/4468981\\/4468981-hd_1920_1080_25fps.mp4\"},\"cardiology\":{\"bg_image\":\"https:\\/\\/images.unsplash.com\\/photo-1576091160550-2173dba999ef?w=1920&q=80&auto=format&fit=crop\",\"bg_video\":\"https:\\/\\/videos.pexels.com\\/video-files\\/7088514\\/7088514-hd_1920_1080_25fps.mp4\"}},\"hero\":{\"show\":\"1\",\"headline\":\"World-class care, close to home\",\"subheadline\":\"Doctor-led cardiac care in Bandra West, Mumbai\",\"cta_primary\":\"Book Appointment\",\"cta_secondary\":\"Find a Doctor\",\"emergency_number\":\"\",\"badge_text\":\"22 years \\u00b7 6,800 angioplasties \\u00b7 0 readmits in 2025\",\"trust_1_value\":\"9.8\\/10\",\"trust_1_label\":\"Insurance partners\",\"trust_2_value\":\"6,800+\",\"trust_2_label\":\"Angioplasties performed\",\"trust_3_value\":\"38\",\"trust_3_label\":\"Patient rating\",\"doc_photo\":\"https:\\/\\/images.unsplash.com\\/photo-1612349317150-e413f6a5b16d?w=400&q=80\",\"doc_name\":\"Prof. Rahul Bhatt, MD DM\",\"doc_role\":\"Senior Interventional Cardiologist\",\"doc_stat_1_value\":\"22\",\"doc_stat_1_label\":\"Years\",\"doc_stat_2_value\":\"6800+\",\"doc_stat_2_label\":\"Procedures\",\"doc_stat_3_value\":\"Top 1%\",\"doc_stat_3_label\":\"NIRF Rank\",\"doc_creds\":\"St George\'s London \\u00b7 FRCP \\u00b7 TAVI \\u00b7 Cath lab II\",\"doc_cta\":\"Book a slot today\",\"doc_next\":\"Next: 4:30 pm today\",\"doc_fine\":\"No upfront payment \\u00b7 cashless on 38 insurers\",\"ecg_left\":\"Cath lab on-call 24\\u00d77 \\u00b7 Bandra West\",\"ecg_right\":\"Tap-to-call \\u00b7 1800\\u00b7HEART\\u00b711\"},\"marquee\":{\"show\":\"1\",\"items\":[\"NABL accredited lab\",\"NABH certified hospital\",\"96% same-day appointments\",\"Reports in 4 hours\",\"Cashless on 38 insurers\",\"24\\u00d77 emergency care\",\"Free pickup & drop for diagnostics\"]},\"quick_tiles\":{\"show\":\"1\",\"tile_1_title\":\"Book an appointment\",\"tile_1_sub\":\"Book an appointment subtitle\",\"tile_1_more\":\"\",\"tile_2_title\":\"View lab reports\",\"tile_2_sub\":\"View lab reports subtitle\",\"tile_2_more\":\"\",\"tile_3_title\":\"Health check-ups\",\"tile_3_sub\":\"Health check-ups subtitle\",\"tile_3_more\":\"\",\"tile_4_title\":\"Emergency & trauma\",\"tile_4_sub\":\"Emergency & trauma  subtitle\",\"tile_4_more\":\"\"},\"departments\":{\"show\":\"1\",\"kicker\":\"Centres of excellence\",\"title\":\"Our Specialties\",\"subtitle\":\"\",\"count\":\"4\"},\"doctors\":{\"show\":\"1\",\"kicker\":\"Our Specialist Doctors\",\"title\":\"Our Doctors\",\"count\":\"4\"},\"how_it_works\":{\"show\":\"1\",\"title\":\"Three steps. No paperwork.\",\"items\":[{\"title\":\"Pick a slot\",\"desc\":\"Choose your doctor, day and time. No signup required, no payment to book \\u2014 just confirm and we will hold the slot.\"},{\"title\":\"Meet the specialist\",\"desc\":\"In-person at the hospital or a video consult from home. Past reports, history and family profiles \\u2014 all on one screen.\"},{\"title\":\"Get reports & care\",\"desc\":\"Lab reports on WhatsApp same-day. Follow-ups, refills and billing \\u2014 all from your patient portal, no chasing.\"}]},\"stats\":{\"show\":\"1\",\"kicker\":\"By the numbers\",\"title\":\"Trusted care, measurable results\",\"items\":[{\"value\":\"500+\",\"label\":\"Hospital Beds\",\"trend\":\"\"},{\"value\":\"120+\",\"label\":\"Expert Doctors\",\"trend\":\"Across 24 specialties\"},{\"value\":\"50K+\",\"label\":\"Happy Patients\",\"trend\":\"\"}]},\"locations\":{\"show\":\"1\",\"kicker\":\"Find us near you\",\"title\":\"Our Locations\",\"items\":[{\"name\":\" Smart Hospital \\u2014 Andheri West\",\"tag\":\"Multi-specialty & Emergency\",\"address\":\"Plot 42, Link Road, Andheri West, Mumbai 400053\",\"hours\":\"24\\u00d77 Emergency \\u00b7 OPD: Mon\\u2013Sat 9 AM\\u20139 PM\",\"phone\":\"+91 22 4567 8900\",\"map_url\":\"https:\\/\\/maps.app.goo.gl\\/exampleAndheriBranch\"},{\"name\":\"Smart Hospital \\u2014 Bandra East\",\"tag\":\"OPD & Diagnostics\",\"address\":\" 8 Kalanagar, Bandra East, Mumbai 400051\",\"hours\":\"Mon\\u2013Sat, 8 AM\\u20138 PM \\u00b7 Sun: 10 AM\\u20132 PM\",\"phone\":\"+91 22 2645 1122\",\"map_url\":\"https:\\/\\/maps.app.goo.gl\\/exampleBandraBranch\"}]},\"testimonials\":{\"show\":\"1\",\"kicker\":\"\",\"title\":\"What Patients Say\",\"items\":[{\"name\":\"Ramesh Kumar\",\"quote\":\"The doctors took great care of my mother during her stay\\u2026\"},{\"name\":\"Priya Sharma\",\"quote\":\"Booking the appointment online was simple and the consultation was very thorough\\u2026\"},{\"name\":\"Anil Verma\",\"quote\":\"Best hospital experience my family has had. Nursing staff is attentive\\u2026\"},{\"name\":\"Meera Iyer\",\"quote\":\"I was nervous before my surgery, but the team made me feel safe\\u2026\"}]},\"tpas\":{\"show\":\"1\",\"kicker\":\"Cashless cover\",\"title\":\"Cashless on 38 insurers & all major TPAs.\",\"subtitle\":\"Bring the card. We handle the paperwork. Pre-authorisation in under 90 minutes, on average \\u2014 including weekends.\",\"cta_text\":\"Check your insurer\",\"cta_url\":\"\",\"items\":[{\"name\":\"Star Health\"},{\"name\":\"HDFC Ergo\"},{\"name\":\"ICICI Lombard\"},{\"name\":\"Bajaj Allianz\"},{\"name\":\"Niva Bupa\"},{\"name\":\"Care Health\"},{\"name\":\"SBI General\"},{\"name\":\"Tata AIG\"},{\"name\":\"Aditya Birla\"},{\"name\":\"Manipal Cigna\"},{\"name\":\"New India\"},{\"name\":\"Reliance General\"}]},\"cta\":{\"show\":\"1\",\"title\":\"Ready to Book?\",\"subtitle\":\"\",\"button_text\":\"Book Now\",\"bullet_1\":\"\",\"bullet_2\":\"\",\"bullet_3\":\"\"},\"order\":[\"marquee\",\"quick_tiles\",\"departments\",\"doctors\",\"how_it_works\",\"stats\",\"locations\",\"testimonials\",\"tpas\",\"cta\"]}', '{\"appointment\":{\"heading\":\"Book an Appointment\",\"subheading\":\"\",\"note\":\"\"},\"annual_calendar\":{\"heading\":\"Annual Calendar\"},\"show_404\":{\"heading\":\"Page Not Found\",\"message\":\"The page you\'re looking for doesn\'t exist.\"}}', NULL, NULL, NULL, NULL, './uploads/hospital_content/logo/front_logo-5c43633b45eef9.94907504.png', NULL, NULL, '[]', '', '', '', '', '', '', '', '', '', './uploads/hospital_content/logo/front_fav_icon-5c4363af0eb936.39153151.png', '2024-08-21 09:29:55', '2026-05-27 06:25:43');

-- --------------------------------------------------
-- Table structure for `gateway_ins`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `gateway_ins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `online_appointment_id` int(11) DEFAULT NULL,
  `type` varchar(30) NOT NULL,
  `gateway_name` varchar(50) NOT NULL,
  `module_type` varchar(255) NOT NULL,
  `unique_id` varchar(255) NOT NULL,
  `parameter_details` mediumtext NOT NULL,
  `payment_status` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_type` (`type`),
  KEY `index_gateway_name` (`gateway_name`),
  KEY `index_module_type` (`module_type`),
  KEY `index_unique_id` (`unique_id`),
  KEY `online_appointment_id` (`online_appointment_id`),
  CONSTRAINT `gateway_ins_ibfk_1` FOREIGN KEY (`online_appointment_id`) REFERENCES `appointment` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `gateway_ins`
ALTER TABLE `gateway_ins`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `online_appointment_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(30) NOT NULL,
  ADD COLUMN IF NOT EXISTS `gateway_name` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `module_type` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `unique_id` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `parameter_details` mediumtext NOT NULL,
  ADD COLUMN IF NOT EXISTS `payment_status` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `gateway_ins_response`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `gateway_ins_response` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `gateway_ins_id` int(11) DEFAULT NULL,
  `posted_data` text DEFAULT NULL,
  `response` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `gateway_ins_id` (`gateway_ins_id`),
  CONSTRAINT `gateway_ins_response_ibfk_1` FOREIGN KEY (`gateway_ins_id`) REFERENCES `gateway_ins` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `gateway_ins_response`
ALTER TABLE `gateway_ins_response`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `gateway_ins_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `posted_data` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `response` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `general_calls`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `general_calls` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `contact` varchar(12) NOT NULL,
  `date` date NOT NULL,
  `description` text DEFAULT NULL,
  `follow_up_date` date DEFAULT NULL,
  `call_duration` varchar(50) NOT NULL,
  `note` mediumtext DEFAULT NULL,
  `call_type` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`),
  KEY `index_contact` (`contact`),
  KEY `index_date` (`date`),
  KEY `index_call_duration` (`call_duration`),
  KEY `index_follow_up_date` (`follow_up_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `general_calls`
ALTER TABLE `general_calls`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact` varchar(12) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `follow_up_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `call_duration` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `call_type` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `global_shift`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_shift` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(250) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `date_created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`),
  KEY `index_start_time` (`start_time`),
  KEY `index_end_time` (`end_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `global_shift`
ALTER TABLE `global_shift`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `start_time` time NOT NULL,
  ADD COLUMN IF NOT EXISTS `end_time` time NOT NULL,
  ADD COLUMN IF NOT EXISTS `date_created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `global_shift`
INSERT IGNORE INTO `global_shift` (`id`, `name`, `start_time`, `end_time`, `date_created`, `created_at`, `updated_at`) VALUES ('13', 'Morning Shift', '06:00:00', '13:00:00', '2026-08-16 08:10:51', '2026-08-14 09:51:56', '2026-08-16 08:10:51');
INSERT IGNORE INTO `global_shift` (`id`, `name`, `start_time`, `end_time`, `date_created`, `created_at`, `updated_at`) VALUES ('14', 'Evening Shift', '13:01:00', '19:00:00', '2026-08-16 08:11:54', '2026-08-14 09:51:56', '2026-08-16 08:11:54');
INSERT IGNORE INTO `global_shift` (`id`, `name`, `start_time`, `end_time`, `date_created`, `created_at`, `updated_at`) VALUES ('15', 'Night Shift', '19:01:00', '23:55:00', '2026-08-16 08:12:49', '2026-08-14 09:51:56', '2026-08-16 08:12:49');

-- --------------------------------------------------
-- Table structure for `hospital_theme_settings`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `hospital_theme_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `theme_preset` varchar(32) NOT NULL DEFAULT 'clinical',
  `primary_color` varchar(16) NOT NULL DEFAULT '#00B5AD',
  `font_color` varchar(16) NOT NULL DEFAULT '#0F172A',
  `font_family` varchar(64) NOT NULL DEFAULT 'Inter',
  `corner_radius` varchar(16) NOT NULL DEFAULT 'rounded',
  `text_size` varchar(16) NOT NULL DEFAULT 'normal',
  `density` varchar(16) NOT NULL DEFAULT 'comfortable',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `hospital_theme_settings`
ALTER TABLE `hospital_theme_settings`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `theme_preset` varchar(32) NOT NULL DEFAULT 'clinical',
  ADD COLUMN IF NOT EXISTS `primary_color` varchar(16) NOT NULL DEFAULT '#00B5AD',
  ADD COLUMN IF NOT EXISTS `font_color` varchar(16) NOT NULL DEFAULT '#0F172A',
  ADD COLUMN IF NOT EXISTS `font_family` varchar(64) NOT NULL DEFAULT 'Inter',
  ADD COLUMN IF NOT EXISTS `corner_radius` varchar(16) NOT NULL DEFAULT 'rounded',
  ADD COLUMN IF NOT EXISTS `text_size` varchar(16) NOT NULL DEFAULT 'normal',
  ADD COLUMN IF NOT EXISTS `density` varchar(16) NOT NULL DEFAULT 'comfortable',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `hospital_theme_settings`
INSERT IGNORE INTO `hospital_theme_settings` (`id`, `theme_preset`, `primary_color`, `font_color`, `font_family`, `corner_radius`, `text_size`, `density`, `created_at`, `updated_at`) VALUES ('1', 'clinical', '#00B5AD', '#0F172A', 'Roboto', 'soft', 'normal', 'comfortable', '2026-05-16 10:56:33', '2026-06-23 09:41:07');

-- --------------------------------------------------
-- Table structure for `icd10_codes`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `icd10_codes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `icd_code` varchar(20) NOT NULL,
  `icd_description` varchar(500) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_group` (`group_id`),
  CONSTRAINT `icd10_group_fk` FOREIGN KEY (`group_id`) REFERENCES `icd10_groups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `icd10_codes`
ALTER TABLE `icd10_codes`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `icd_code` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `icd_description` varchar(500) NOT NULL,
  ADD COLUMN IF NOT EXISTS `group_id` int(11) NOT NULL;

-- --------------------------------------------------
-- Table structure for `icd10_groups`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `icd10_groups` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `group_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `icd10_groups`
ALTER TABLE `icd10_groups`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `group_name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL;

-- --------------------------------------------------
-- Table structure for `income`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `income` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `inc_head_id` int(11) DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `invoice_no` varchar(200) NOT NULL,
  `date` date DEFAULT NULL,
  `amount` float(10,2) DEFAULT 0.00,
  `note` text DEFAULT NULL,
  `is_deleted` varchar(10) DEFAULT 'no',
  `documents` text DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'yes',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `refund` varchar(50) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `inc_head_id` (`inc_head_id`),
  KEY `generated_by` (`generated_by`),
  KEY `index_name` (`name`),
  KEY `index_invoice_no` (`invoice_no`),
  KEY `index_date` (`date`),
  KEY `index_amount` (`amount`),
  CONSTRAINT `income_ibfk_1` FOREIGN KEY (`inc_head_id`) REFERENCES `income_head` (`id`) ON DELETE CASCADE,
  CONSTRAINT `income_ibfk_2` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `income`
ALTER TABLE `income`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `inc_head_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `invoice_no` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_deleted` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `documents` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'yes',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `refund` varchar(50) DEFAULT '0';

-- --------------------------------------------------
-- Table structure for `income_head`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `income_head` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `income_category` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_active` varchar(10) NOT NULL DEFAULT 'yes',
  `is_deleted` varchar(10) NOT NULL DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_income_category` (`income_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `income_head`
ALTER TABLE `income_head`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `income_category` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL DEFAULT 'yes',
  ADD COLUMN IF NOT EXISTS `is_deleted` varchar(10) NOT NULL DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `ipd_details`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `ipd_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) DEFAULT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `height` varchar(5) DEFAULT NULL,
  `weight` varchar(5) DEFAULT NULL,
  `pulse` varchar(200) NOT NULL,
  `temperature` varchar(200) NOT NULL,
  `respiration` varchar(200) NOT NULL,
  `bp` varchar(20) DEFAULT NULL,
  `bed` int(11) DEFAULT NULL,
  `bed_group_id` int(11) DEFAULT NULL,
  `case_type` varchar(100) NOT NULL,
  `casualty` varchar(100) NOT NULL,
  `symptoms` longtext NOT NULL,
  `known_allergies` varchar(200) DEFAULT NULL,
  `patient_old` varchar(50) NOT NULL,
  `note` text DEFAULT NULL,
  `refference` varchar(200) NOT NULL,
  `cons_doctor` int(11) DEFAULT NULL,
  `organisation_id` int(11) DEFAULT NULL,
  `credit_limit` varchar(100) NOT NULL,
  `payment_mode` varchar(100) NOT NULL,
  `date` datetime DEFAULT NULL,
  `discharged` varchar(200) NOT NULL,
  `live_consult` varchar(50) DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `is_antenatal` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `cons_doctor` (`cons_doctor`),
  KEY `bed_group_id` (`bed_group_id`),
  KEY `bed` (`bed`),
  KEY `ipd_details_ibfk_7` (`generated_by`),
  CONSTRAINT `ipd_details_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_details_ibfk_2` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_details_ibfk_3` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_details_ibfk_4` FOREIGN KEY (`cons_doctor`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_details_ibfk_5` FOREIGN KEY (`bed_group_id`) REFERENCES `bed_group` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_details_ibfk_6` FOREIGN KEY (`bed`) REFERENCES `bed` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_details_ibfk_7` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `ipd_details`
ALTER TABLE `ipd_details`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `height` varchar(5) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `weight` varchar(5) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pulse` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `temperature` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `respiration` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `bp` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bed` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bed_group_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `casualty` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `symptoms` longtext NOT NULL,
  ADD COLUMN IF NOT EXISTS `known_allergies` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_old` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `refference` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `cons_doctor` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `organisation_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `credit_limit` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `payment_mode` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `discharged` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `live_consult` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_antenatal` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `ipd_doctors`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `ipd_doctors` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ipd_id` int(11) NOT NULL,
  `consult_doctor` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ipd_id` (`ipd_id`),
  KEY `consult_doctor` (`consult_doctor`),
  CONSTRAINT `ipd_doctors_ibfk_1` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_doctors_ibfk_2` FOREIGN KEY (`consult_doctor`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `ipd_doctors`
ALTER TABLE `ipd_doctors`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `consult_doctor` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `ipd_icd10_codes`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `ipd_icd10_codes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ipd_id` int(11) NOT NULL,
  `icd_code_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_ipd` (`ipd_id`),
  KEY `idx_code` (`icd_code_id`),
  CONSTRAINT `ipd_icd10_code_fk` FOREIGN KEY (`icd_code_id`) REFERENCES `icd10_codes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_icd10_ipd_fk` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `ipd_icd10_codes`
ALTER TABLE `ipd_icd10_codes`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `icd_code_id` int(11) NOT NULL;

-- --------------------------------------------------
-- Table structure for `ipd_prescription_basic`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `ipd_prescription_basic` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ipd_id` int(11) DEFAULT NULL,
  `visit_details_id` int(11) DEFAULT NULL,
  `attachment` text NOT NULL,
  `attachment_name` text NOT NULL,
  `header_note` text DEFAULT NULL,
  `footer_note` text DEFAULT NULL,
  `finding_description` text DEFAULT NULL,
  `is_finding_print` varchar(100) DEFAULT NULL,
  `date` date NOT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `prescribe_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ipd_id` (`ipd_id`),
  KEY `visit_details_id` (`visit_details_id`),
  KEY `generated_by` (`generated_by`),
  KEY `index_date` (`date`),
  KEY `prescribe_by` (`prescribe_by`),
  CONSTRAINT `ipd_prescription_basic_ibfk_1` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_prescription_basic_ibfk_2` FOREIGN KEY (`visit_details_id`) REFERENCES `visit_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_prescription_basic_ibfk_3` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_prescription_basic_ibfk_4` FOREIGN KEY (`prescribe_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `ipd_prescription_basic`
ALTER TABLE `ipd_prescription_basic`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `visit_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `attachment_name` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `header_note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `footer_note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `finding_description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_finding_print` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `prescribe_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `ipd_prescription_details`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `ipd_prescription_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `basic_id` int(11) DEFAULT NULL,
  `pharmacy_id` int(11) DEFAULT NULL,
  `dosage` int(11) DEFAULT NULL,
  `dose_interval_id` int(11) DEFAULT NULL,
  `dose_duration_id` int(11) DEFAULT NULL,
  `instruction` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `basic_id` (`basic_id`),
  KEY `pharmacy_id` (`pharmacy_id`),
  KEY `index_dosage` (`dosage`),
  KEY `index_dose_interval_id` (`dose_interval_id`),
  KEY `index_dose_duration_id` (`dose_duration_id`),
  CONSTRAINT `ipd_prescription_details_ibfk_1` FOREIGN KEY (`basic_id`) REFERENCES `ipd_prescription_basic` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_prescription_details_ibfk_2` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacy` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_prescription_details_ibfk_3` FOREIGN KEY (`dose_interval_id`) REFERENCES `dose_interval` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_prescription_details_ibfk_4` FOREIGN KEY (`dose_duration_id`) REFERENCES `dose_duration` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `ipd_prescription_details`
ALTER TABLE `ipd_prescription_details`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `basic_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `dosage` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `dose_interval_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `dose_duration_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `instruction` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `ipd_prescription_test`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `ipd_prescription_test` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ipd_prescription_basic_id` int(11) DEFAULT NULL,
  `pathology_id` int(11) DEFAULT NULL,
  `radiology_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ipd_prescription_basic_id` (`ipd_prescription_basic_id`),
  KEY `pathology_id` (`pathology_id`),
  KEY `radiology_id` (`radiology_id`),
  CONSTRAINT `ipd_prescription_test_ibfk_1` FOREIGN KEY (`ipd_prescription_basic_id`) REFERENCES `ipd_prescription_basic` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_prescription_test_ibfk_2` FOREIGN KEY (`pathology_id`) REFERENCES `pathology` (`id`) ON DELETE CASCADE,
  CONSTRAINT `ipd_prescription_test_ibfk_3` FOREIGN KEY (`radiology_id`) REFERENCES `radio` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `ipd_prescription_test`
ALTER TABLE `ipd_prescription_test`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_prescription_basic_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` datetime DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `item`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `item_category_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `unit` varchar(200) NOT NULL,
  `item_photo` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `item_category_id` (`item_category_id`),
  KEY `index_name` (`name`),
  KEY `index_unit` (`unit`),
  KEY `index_quantity` (`quantity`),
  KEY `index_date` (`date`),
  CONSTRAINT `item_ibfk_1` FOREIGN KEY (`item_category_id`) REFERENCES `item_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `item`
ALTER TABLE `item`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `item_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `unit` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `item_photo` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `quantity` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `item_category`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `item_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `item_category` varchar(255) DEFAULT NULL,
  `is_active` varchar(10) NOT NULL DEFAULT 'yes',
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_item_category` (`item_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `item_category`
ALTER TABLE `item_category`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `item_category` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL DEFAULT 'yes',
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `item_issue`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `item_issue` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `issue_type` int(11) DEFAULT NULL,
  `issue_to` int(11) DEFAULT NULL,
  `issue_by` varchar(100) DEFAULT NULL,
  `issue_date` date DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `item_category_id` int(11) DEFAULT NULL,
  `item_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `is_returned` int(11) NOT NULL DEFAULT 1,
  `is_active` varchar(10) DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `item_id` (`item_id`),
  KEY `item_category_id` (`item_category_id`),
  KEY `issue_to` (`issue_to`),
  KEY `index_issue_date` (`issue_date`),
  KEY `index_return_date` (`return_date`),
  KEY `index_quantity` (`quantity`),
  KEY `index_is_returned` (`is_returned`),
  CONSTRAINT `item_issue_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `item` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_issue_ibfk_2` FOREIGN KEY (`item_category_id`) REFERENCES `item_category` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_issue_ibfk_3` FOREIGN KEY (`issue_to`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `item_issue`
ALTER TABLE `item_issue`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `issue_type` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `issue_to` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `issue_by` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `issue_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `return_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `item_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `item_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `quantity` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_returned` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `item_stock`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `item_stock` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `item_id` int(11) DEFAULT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `symbol` varchar(10) NOT NULL DEFAULT '+',
  `store_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `purchase_price` float(10,2) DEFAULT 0.00,
  `date` date DEFAULT NULL,
  `attachment` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'yes',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `item_id` (`item_id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `store_id` (`store_id`),
  KEY `index_quantity` (`quantity`),
  KEY `index_purchase_price` (`purchase_price`),
  KEY `index_date` (`date`),
  KEY `item_stock_ibfk_4` (`generated_by`),
  CONSTRAINT `item_stock_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `item` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_stock_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `item_supplier` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_stock_ibfk_3` FOREIGN KEY (`store_id`) REFERENCES `item_store` (`id`) ON DELETE CASCADE,
  CONSTRAINT `item_stock_ibfk_4` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `item_stock`
ALTER TABLE `item_stock`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `item_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `supplier_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `symbol` varchar(10) NOT NULL DEFAULT '+',
  ADD COLUMN IF NOT EXISTS `store_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `quantity` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `purchase_price` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'yes',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `item_store`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `item_store` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `item_store` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_item_store` (`item_store`),
  KEY `index_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `item_store`
ALTER TABLE `item_store`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `item_store` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `code` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `item_supplier`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `item_supplier` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `item_supplier` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `contact_person_name` varchar(255) NOT NULL,
  `contact_person_phone` varchar(255) NOT NULL,
  `contact_person_email` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_item_supplier` (`item_supplier`),
  KEY `index_phone` (`phone`),
  KEY `index_email` (`email`),
  KEY `index_address` (`address`),
  KEY `index_contact_person_name` (`contact_person_name`),
  KEY `index_contact_person_phone` (`contact_person_phone`),
  KEY `index_contact_person_email` (`contact_person_email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `item_supplier`
ALTER TABLE `item_supplier`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `item_supplier` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `phone` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `email` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `address` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact_person_name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact_person_phone` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact_person_email` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `lab`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `lab` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lab_name` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `lab`
ALTER TABLE `lab`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `lab_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `languages`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `languages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `language` varchar(50) DEFAULT NULL,
  `short_code` varchar(255) NOT NULL,
  `country_code` varchar(255) NOT NULL,
  `is_deleted` varchar(10) NOT NULL DEFAULT 'yes',
  `is_rtl` varchar(10) NOT NULL DEFAULT 'no',
  `is_active` varchar(255) DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_language` (`language`),
  KEY `index_short_code` (`short_code`),
  KEY `index_country_code` (`country_code`),
  KEY `index_is_deleted` (`is_deleted`),
  KEY `index_is_rtl` (`is_rtl`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `languages`
ALTER TABLE `languages`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `language` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `short_code` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `country_code` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_deleted` varchar(10) NOT NULL DEFAULT 'yes',
  ADD COLUMN IF NOT EXISTS `is_rtl` varchar(10) NOT NULL DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `is_active` varchar(255) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `languages`
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'Azerbaijan', 'az', 'az', 'no', 'no', 'no', '2021-09-28 09:51:22', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'Albanian', 'sq', 'al', 'no', 'no', 'no', '2021-09-28 10:08:10', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('3', 'Amharic', 'am', 'am', 'no', 'no', 'no', '2021-09-28 09:50:47', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('4', 'English', 'en', 'us', 'no', 'no', 'no', '2021-09-16 05:20:47', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('5', 'Arabic', 'ar', 'sa', 'no', 'no', 'no', '2021-09-28 09:50:48', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('6', 'Afrikaans', 'af', 'af', 'no', 'no', 'no', '2021-09-28 10:51:19', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('7', 'Basque', 'eu', 'es', 'no', 'no', 'no', '2021-09-24 06:58:21', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('8', 'Bengali', 'bn', 'in', 'no', 'no', 'no', '2021-09-24 06:58:25', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('9', 'Bosnian', 'bs', 'bs', 'no', 'no', 'no', '2021-09-24 06:58:28', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('10', 'Welsh', 'cy', 'cy', 'no', 'no', 'no', '2021-09-24 06:58:31', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('11', 'Hungarian', 'hu', 'hu', 'no', 'no', 'no', '2021-09-24 06:58:35', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('12', 'Vietnamese', 'vi', 'vi', 'no', 'no', 'no', '2021-09-24 06:58:39', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('13', 'Haitian', 'ht', 'ht', 'no', 'no', 'no', '2021-09-24 06:58:43', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('14', 'Galician', 'gl', 'gl', 'no', 'no', 'no', '2021-09-24 06:58:47', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('15', 'Dutch', 'nl', 'nl', 'no', 'no', 'no', '2021-09-24 06:58:51', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('16', 'Greek', 'el', 'gr', 'no', 'no', 'no', '2021-09-24 06:58:53', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('17', 'Georgian', 'ka', 'ge', 'no', 'no', 'no', '2021-09-24 06:58:56', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('18', 'Gujarati', 'gu', 'in', 'no', 'no', 'no', '2021-09-24 06:58:59', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('19', 'Danish', 'da', 'dk', 'no', 'no', 'no', '2021-09-24 06:59:01', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('20', 'Hebrew', 'he', 'il', 'no', 'no', 'no', '2021-09-24 06:59:04', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('21', 'Yiddish', 'yi', 'il', 'no', 'no', 'no', '2021-09-24 06:59:07', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('22', 'Indonesian', 'id', 'id', 'no', 'no', 'no', '2021-09-24 06:59:10', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('23', 'Irish', 'ga', 'ga', 'no', 'no', 'no', '2021-09-24 06:59:14', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('24', 'Italian', 'it', 'it', 'no', 'no', 'no', '2021-09-24 06:59:17', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('25', 'Icelandic', 'is', 'is', 'no', 'no', 'no', '2021-09-24 06:59:20', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('26', 'Spanish', 'es', 'es', 'no', 'no', 'no', '2021-09-24 06:59:29', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('27', 'Kannada', 'kn', 'kn', 'no', 'no', 'no', '2021-09-24 06:59:32', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('28', 'Catalan', 'ca', 'ca', 'no', 'no', 'no', '2021-09-24 06:59:34', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('29', 'Chinese', 'zh', 'cn', 'no', 'no', 'no', '2021-09-24 06:59:36', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('30', 'Korean', 'ko', 'kr', 'no', 'no', 'no', '2021-09-24 06:59:39', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('31', 'Xhosa', 'xh', 'ls', 'no', 'no', 'no', '2021-09-24 06:59:42', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('32', 'Latin', 'la', 'la', 'no', 'no', 'no', '2021-09-24 06:59:45', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('33', 'Latvian', 'lv', 'lv', 'no', 'no', 'no', '2021-09-24 06:59:47', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('34', 'Lithuanian', 'lt', 'lt', 'no', 'no', 'no', '2021-09-24 06:59:50', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('35', 'Malagasy', 'mg', 'mg', 'no', 'no', 'no', '2021-09-24 06:59:52', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('36', 'Malay', 'ms', 'ms', 'no', 'no', 'no', '2021-09-24 07:00:01', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('37', 'Malayalam', 'ml', 'ml', 'no', 'no', 'no', '2021-09-24 07:00:05', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('38', 'Maltese', 'mt', 'mt', 'no', 'no', 'no', '2021-09-24 07:00:26', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('39', 'Macedonian', 'mk', 'mk', 'no', 'no', 'no', '2021-09-24 07:00:41', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('40', 'Maori', 'mi', 'nz', 'no', 'no', 'no', '2021-09-24 07:00:44', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('41', 'Marathi', 'mr', 'in', 'no', 'no', 'no', '2021-09-24 07:00:51', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('42', 'Mongolian', 'mn', 'mn', 'no', 'no', 'no', '2021-09-24 07:01:15', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('43', 'German', 'de', 'de', 'no', 'no', 'no', '2021-09-24 07:01:18', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('44', 'Nepali', 'ne', 'ne', 'no', 'no', 'no', '2021-09-24 07:01:21', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('45', 'Norwegian', 'no', 'no', 'no', 'no', 'no', '2021-09-24 07:01:41', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('46', 'Punjabi', 'pa', 'in', 'no', 'no', 'no', '2021-09-24 07:01:43', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('47', 'Persian', 'fa', 'ir', 'no', 'no', 'no', '2021-09-24 07:01:49', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('48', 'Portuguese', 'pt', 'pt', 'no', 'no', 'no', '2021-09-24 07:01:52', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('49', 'Romanian', 'ro', 'ro', 'no', 'no', 'no', '2021-09-24 07:01:56', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('50', 'Russian', 'ru', 'ru', 'no', 'no', 'no', '2021-09-24 07:01:59', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('51', 'Cebuano', 'ceb', 'ph', 'no', 'no', 'no', '2021-09-24 07:02:02', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('52', 'Sinhala', 'si', 'si', 'no', 'no', 'no', '2021-09-24 07:02:04', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('53', 'Slovakian', 'sk', 'sk', 'no', 'no', 'no', '2021-09-24 07:02:07', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('54', 'Slovenian', 'sl', 'sl', 'no', 'no', 'no', '2021-09-24 07:02:10', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('55', 'Swahili', 'sw', 'ke', 'no', 'no', 'no', '2021-09-24 07:02:12', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('56', 'Sundanese', 'su', 'sd', 'no', 'no', 'no', '2021-09-24 07:02:15', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('57', 'Thai', 'th', 'th', 'no', 'no', 'no', '2021-09-24 07:02:18', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('58', 'Tagalog', 'tl', 'tl', 'no', 'no', 'no', '2021-09-24 07:02:21', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('59', 'Tamil', 'ta', 'in', 'no', 'no', 'no', '2021-09-24 07:02:23', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('60', 'Telugu', 'te', 'in', 'no', 'no', 'no', '2021-09-24 07:02:26', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('61', 'Turkish', 'tr', 'tr', 'no', 'no', 'no', '2021-09-24 07:02:29', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('62', 'Uzbek', 'uz', 'uz', 'no', 'no', 'no', '2021-09-24 07:02:31', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('63', 'Urdu', 'ur', 'pk', 'no', 'no', 'no', '2021-09-24 07:02:34', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('64', 'Finnish', 'fi', 'fi', 'no', 'no', 'no', '2021-09-24 07:02:37', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('65', 'French', 'fr', 'fr', 'no', 'no', 'no', '2021-09-24 07:02:39', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('66', 'Hindi', 'hi', 'in', 'no', 'no', 'no', '2021-09-24 07:02:41', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('67', 'Czech', 'cs', 'cz', 'no', 'no', 'no', '2021-09-24 07:02:44', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('68', 'Swedish', 'sv', 'sv', 'no', 'no', 'no', '2021-09-24 07:02:46', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('69', 'Scottish', 'gd', 'gd', 'no', 'no', 'no', '2021-09-24 07:02:49', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('70', 'Estonian', 'et', 'et', 'no', 'no', 'no', '2021-09-24 07:02:52', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('71', 'Esperanto', 'eo', 'br', 'no', 'no', 'no', '2021-09-24 07:02:55', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('72', 'Javanese', 'jv', 'id', 'no', 'no', 'no', '2021-09-24 07:02:58', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('73', 'Japanese', 'ja', 'jp', 'no', 'no', 'no', '2021-09-24 07:03:01', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('74', 'Polish', 'pl', 'pl', 'no', 'no', 'no', '2021-09-28 06:39:06', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('75', 'Croatia', 'hr', 'hr', 'no', 'no', 'no', '2021-10-25 07:56:41', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('76', 'Kurdish', 'ku', 'iq', 'no', 'no', 'no', '2021-10-25 07:56:44', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('77', 'Lao', 'lo', 'la', 'no', 'no', 'no', '2021-10-25 07:56:47', '2025-05-10 05:52:25');
INSERT IGNORE INTO `languages` (`id`, `language`, `short_code`, `country_code`, `is_deleted`, `is_rtl`, `is_active`, `created_at`, `updated_at`) VALUES ('78', 'Portuguese (Brazil)', 'pt-br', 'br', 'no', 'no', 'no', '2026-03-30 12:14:42', '2026-03-30 12:16:02');

-- --------------------------------------------------
-- Table structure for `leave_types`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `leave_types` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(200) NOT NULL,
  `is_active` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `leave_types`
ALTER TABLE `leave_types`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `logs`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `message` text DEFAULT NULL,
  `record_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(50) NOT NULL,
  `ip_address` varchar(50) NOT NULL,
  `platform` varchar(50) NOT NULL,
  `agent` varchar(50) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `logs`
ALTER TABLE `logs`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `message` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `record_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `user_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `action` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ip_address` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `platform` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `agent` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `time` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `medication_report`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `medication_report` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `medicine_dosage_id` int(11) DEFAULT NULL,
  `pharmacy_id` int(11) DEFAULT NULL,
  `opd_details_id` int(11) DEFAULT NULL,
  `ipd_id` int(11) DEFAULT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `remark` text DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `generated_by` (`generated_by`),
  KEY `pharmacy_id` (`pharmacy_id`),
  KEY `ipd_id` (`ipd_id`),
  KEY `medicine_dosage_id` (`medicine_dosage_id`),
  KEY `opd_details_id` (`opd_details_id`),
  KEY `index_date` (`date`),
  KEY `index_time` (`time`),
  CONSTRAINT `medication_report_ibfk_1` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `medication_report_ibfk_2` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacy` (`id`) ON DELETE CASCADE,
  CONSTRAINT `medication_report_ibfk_3` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `medication_report_ibfk_4` FOREIGN KEY (`medicine_dosage_id`) REFERENCES `medicine_dosage` (`id`) ON DELETE CASCADE,
  CONSTRAINT `medication_report_ibfk_5` FOREIGN KEY (`opd_details_id`) REFERENCES `opd_details` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `medication_report`
ALTER TABLE `medication_report`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_dosage_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `opd_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `time` time NOT NULL,
  ADD COLUMN IF NOT EXISTS `remark` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `medicine_bad_stock`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `medicine_bad_stock` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `medicine_batch_details_id` int(11) DEFAULT NULL,
  `pharmacy_id` int(11) DEFAULT NULL,
  `outward_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `batch_no` varchar(100) NOT NULL,
  `quantity` varchar(20) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pharmacy_id` (`pharmacy_id`),
  KEY `medicine_batch_details_id` (`medicine_batch_details_id`),
  KEY `index_outward_date` (`outward_date`),
  KEY `index_expiry_date` (`expiry_date`),
  KEY `index_batch_no` (`batch_no`),
  KEY `index_quantity` (`quantity`),
  CONSTRAINT `medicine_bad_stock_ibfk_1` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacy` (`id`) ON DELETE CASCADE,
  CONSTRAINT `medicine_bad_stock_ibfk_2` FOREIGN KEY (`medicine_batch_details_id`) REFERENCES `medicine_batch_details` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `medicine_bad_stock`
ALTER TABLE `medicine_bad_stock`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_batch_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `outward_date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `expiry_date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `batch_no` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `quantity` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `medicine_batch_details`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `medicine_batch_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `supplier_bill_basic_id` int(11) DEFAULT NULL,
  `pharmacy_id` int(11) DEFAULT NULL,
  `inward_date` datetime NOT NULL,
  `expiry` date NOT NULL,
  `batch_no` varchar(100) NOT NULL,
  `packing_qty` varchar(100) NOT NULL,
  `purchase_rate_packing` varchar(100) NOT NULL,
  `quantity` varchar(200) NOT NULL,
  `mrp` float(10,2) DEFAULT 0.00,
  `purchase_price` float(10,2) DEFAULT 0.00,
  `tax` float(10,2) DEFAULT 0.00,
  `sale_rate` float(10,2) DEFAULT 0.00,
  `batch_amount` float(10,2) DEFAULT 0.00,
  `amount` float(10,2) DEFAULT 0.00,
  `available_quantity` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `supplier_bill_basic_id` (`supplier_bill_basic_id`),
  KEY `pharmacy_id` (`pharmacy_id`),
  KEY `index_inward_date` (`inward_date`),
  KEY `index_expiry` (`expiry`),
  KEY `index_batch_no` (`batch_no`),
  KEY `index_packing_qty` (`packing_qty`),
  KEY `index_purchase_rate_packing` (`purchase_rate_packing`),
  KEY `index_quantity` (`quantity`),
  KEY `index_mrp` (`mrp`),
  KEY `index_purchase_price` (`purchase_price`),
  KEY `index_tax` (`tax`),
  KEY `index_sale_rate` (`sale_rate`),
  KEY `index_batch_amount` (`batch_amount`),
  KEY `index_amount` (`amount`),
  KEY `index_available_quantity` (`available_quantity`),
  CONSTRAINT `medicine_batch_details_ibfk_1` FOREIGN KEY (`supplier_bill_basic_id`) REFERENCES `supplier_bill_basic` (`id`) ON DELETE CASCADE,
  CONSTRAINT `medicine_batch_details_ibfk_2` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacy` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `medicine_batch_details`
ALTER TABLE `medicine_batch_details`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `supplier_bill_basic_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `inward_date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `expiry` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `batch_no` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `packing_qty` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `purchase_rate_packing` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `quantity` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `mrp` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `purchase_price` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `sale_rate` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `batch_amount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `available_quantity` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `medicine_category`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `medicine_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `medicine_category` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_medicine_category` (`medicine_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `medicine_category`
ALTER TABLE `medicine_category`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_category` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `medicine_category`
INSERT IGNORE INTO `medicine_category` (`id`, `medicine_category`, `created_at`, `updated_at`) VALUES ('1', 'Analgesics & Pain Killers', '2026-09-01 03:57:56', '2026-09-01 03:57:56');
INSERT IGNORE INTO `medicine_category` (`id`, `medicine_category`, `created_at`, `updated_at`) VALUES ('2', 'Antipyretics', '2026-09-01 03:58:07', '2026-09-01 03:58:07');
INSERT IGNORE INTO `medicine_category` (`id`, `medicine_category`, `created_at`, `updated_at`) VALUES ('3', 'Antibiotics', '2026-09-01 03:58:15', '2026-09-01 03:58:15');
INSERT IGNORE INTO `medicine_category` (`id`, `medicine_category`, `created_at`, `updated_at`) VALUES ('4', 'Antifungal', '2026-09-01 03:58:26', '2026-09-01 03:58:26');

-- --------------------------------------------------
-- Table structure for `medicine_dosage`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `medicine_dosage` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `medicine_category_id` int(11) DEFAULT NULL,
  `dosage` varchar(100) NOT NULL,
  `units_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `medicine_category_id` (`medicine_category_id`),
  KEY `charge_units_id` (`units_id`),
  KEY `index_dosage` (`dosage`),
  CONSTRAINT `medicine_dosage_ibfk_1` FOREIGN KEY (`medicine_category_id`) REFERENCES `medicine_category` (`id`) ON DELETE CASCADE,
  CONSTRAINT `medicine_dosage_ibfk_2` FOREIGN KEY (`units_id`) REFERENCES `unit` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `medicine_dosage`
ALTER TABLE `medicine_dosage`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `dosage` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `units_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `medicine_group`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `medicine_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `group_name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_group_name` (`group_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `medicine_group`
ALTER TABLE `medicine_group`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `group_name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `medicine_supplier`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `medicine_supplier` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `supplier` varchar(200) NOT NULL,
  `contact` varchar(200) NOT NULL,
  `supplier_person` varchar(200) NOT NULL,
  `supplier_person_contact` varchar(200) NOT NULL,
  `supplier_drug_licence` varchar(200) NOT NULL,
  `address` varchar(200) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_supplier` (`supplier`),
  KEY `index_contact` (`contact`),
  KEY `index_supplier_person` (`supplier_person`),
  KEY `index_supplier_person_contact` (`supplier_person_contact`),
  KEY `index_supplier_drug_licence` (`supplier_drug_licence`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `medicine_supplier`
ALTER TABLE `medicine_supplier`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `supplier` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `supplier_person` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `supplier_person_contact` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `supplier_drug_licence` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `address` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `message_queue`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `message_queue` (
  `id` int(11) NOT NULL,
  `notification_type` text DEFAULT NULL,
  `sender_details` text DEFAULT NULL,
  `schedule_date` datetime DEFAULT NULL,
  `priority` int(11) NOT NULL DEFAULT 0 COMMENT '1=high-priority, 0=normal queue',
  `status` varchar(50) NOT NULL DEFAULT 'pending',
  `sent_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  `attempts` int(11) DEFAULT 0,
  `message_id` int(11) NOT NULL DEFAULT 0,
  `send_notification_id` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `message_queue`
ALTER TABLE `message_queue`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `notification_type` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `sender_details` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `schedule_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `priority` int(11) NOT NULL DEFAULT 0 COMMENT '1=high-priority, 0=normal queue',
  ADD COLUMN IF NOT EXISTS `status` varchar(50) NOT NULL DEFAULT 'pending',
  ADD COLUMN IF NOT EXISTS `sent_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `attempts` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `message_id` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `send_notification_id` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NULL DEFAULT NULL;

-- --------------------------------------------------
-- Table structure for `messages`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) DEFAULT NULL,
  `template_id` varchar(100) NOT NULL,
  `message` text DEFAULT NULL,
  `send_mail` varchar(10) DEFAULT '0',
  `send_sms` varchar(10) DEFAULT '0',
  `is_group` varchar(10) DEFAULT '0',
  `is_individual` varchar(10) DEFAULT '0',
  `file` varchar(200) NOT NULL,
  `group_list` text DEFAULT NULL,
  `user_list` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_title` (`title`),
  KEY `index_send_mail` (`send_mail`),
  KEY `index_send_sms` (`send_sms`),
  KEY `index_is_group` (`is_group`),
  KEY `index_is_individual` (`is_individual`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `messages`
ALTER TABLE `messages`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `title` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `template_id` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `message` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `send_mail` varchar(10) DEFAULT '0',
  ADD COLUMN IF NOT EXISTS `send_sms` varchar(10) DEFAULT '0',
  ADD COLUMN IF NOT EXISTS `is_group` varchar(10) DEFAULT '0',
  ADD COLUMN IF NOT EXISTS `is_individual` varchar(10) DEFAULT '0',
  ADD COLUMN IF NOT EXISTS `file` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `group_list` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `user_list` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `migrations`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `migrations` (
  `version` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `migrations`
ALTER TABLE `migrations`
  ADD COLUMN IF NOT EXISTS `version` bigint(20) NOT NULL;

-- --------------------------------------------------
-- Table structure for `notification_roles`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `notification_roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `send_notification_id` int(11) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  `is_active` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `send_notification_id` (`send_notification_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `notification_roles_ibfk_1` FOREIGN KEY (`send_notification_id`) REFERENCES `send_notification` (`id`) ON DELETE CASCADE,
  CONSTRAINT `notification_roles_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `notification_roles`
ALTER TABLE `notification_roles`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `send_notification_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `role_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `notification_setting`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `notification_setting` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(100) DEFAULT NULL,
  `is_mail` int(11) DEFAULT 0,
  `is_sms` int(11) DEFAULT 0,
  `is_whatsapp` int(11) DEFAULT 0,
  `is_mobileapp` int(11) NOT NULL,
  `is_notification` int(11) NOT NULL,
  `display_notification` int(11) NOT NULL,
  `display_sms` int(11) NOT NULL,
  `display_whatsapp` int(11) NOT NULL DEFAULT 1,
  `template` longtext DEFAULT NULL,
  `template_id` varchar(100) NOT NULL,
  `whatsapp_template_id` varchar(255) NOT NULL,
  `subject` text DEFAULT NULL,
  `variables` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_type` (`type`),
  KEY `index_is_mail` (`is_mail`),
  KEY `index_is_sms` (`is_sms`),
  KEY `index_is_mobileapp` (`is_mobileapp`),
  KEY `index_is_notification` (`is_notification`),
  KEY `index_display_notification` (`display_notification`),
  KEY `index_display_sms` (`display_sms`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `notification_setting`
ALTER TABLE `notification_setting`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_mail` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `is_sms` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `is_whatsapp` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `is_mobileapp` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_notification` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `display_notification` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `display_sms` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `display_whatsapp` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `template` longtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `template_id` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `whatsapp_template_id` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `subject` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `variables` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `notification_setting`
INSERT IGNORE INTO `notification_setting` (`id`, `type`, `is_mail`, `is_sms`, `is_whatsapp`, `is_mobileapp`, `is_notification`, `display_notification`, `display_sms`, `display_whatsapp`, `template`, `template_id`, `whatsapp_template_id`, `subject`, `variables`, `created_at`, `updated_at`) VALUES ('1', 'opd_patient_registration', '1', '0', '0', '0', '0', '1', '1', '1', 'Dear {{patient_name}} your OPD Registration at Smart Hospital is successful on date {{appointment_date}} with Patient Id {{patient_id}} and OPD No {{opdno}}', '', '', 'OPD Patient', '{{patient_name}} {{appointment_date}} {{patient_id}} {{opdno}}', '2021-10-22 05:57:53', '2025-05-10 05:52:25');
INSERT IGNORE INTO `notification_setting` (`id`, `type`, `is_mail`, `is_sms`, `is_whatsapp`, `is_mobileapp`, `is_notification`, `display_notification`, `display_sms`, `display_whatsapp`, `template`, `template_id`, `whatsapp_template_id`, `subject`, `variables`, `created_at`, `updated_at`) VALUES ('2', 'ipd_patient_registration', '1', '0', '0', '0', '0', '1', '1', '1', 'Dear {{patient_name}} your IPD Registration at Smart Hospital is successful  with Patient Id {{patient_id}} and IPD No {{ipd_no}}', '', '', 'IPD Patient Registration', '{{patient_name}} {{patient_id}} {{ipd_no}}', '2021-10-22 05:59:33', '2025-05-10 05:52:25');
INSERT IGNORE INTO `notification_setting` (`id`, `type`, `is_mail`, `is_sms`, `is_whatsapp`, `is_mobileapp`, `is_notification`, `display_notification`, `display_sms`, `display_whatsapp`, `template`, `template_id`, `whatsapp_template_id`, `subject`, `variables`, `created_at`, `updated_at`) VALUES ('3', 'ipd_patient_discharged', '1', '0', '0', '0', '0', '1', '1', '1', 'IPD Patient {{patient_name}} is now discharged from Smart Hospital\nTotal bill amount is {{currency_symbol}}{{total_amount}}\nTotal paid amount is {{currency_symbol}}{{paid_amount}}\nTotal balance bill amount is {{currency_symbol}}{{balance_amount}}', '', '', 'IPD Patient Discharge', '{{patient_name}} {{currency_symbol}} {{total_amount}} {{paid_amount}} {balance_amount}}', '2021-10-25 02:32:35', '2025-05-10 05:52:25');
INSERT IGNORE INTO `notification_setting` (`id`, `type`, `is_mail`, `is_sms`, `is_whatsapp`, `is_mobileapp`, `is_notification`, `display_notification`, `display_sms`, `display_whatsapp`, `template`, `template_id`, `whatsapp_template_id`, `subject`, `variables`, `created_at`, `updated_at`) VALUES ('5', 'login_credential', '1', '0', '0', '0', '0', '0', '1', '1', 'Hello {{display_name}} your Smart Hospital login details are Url: {{url}} Username: {{username}} Password: {{password}}', '', '', 'Smart Hospital Login Credential', '{{display_name}} {{url}} {{username}} {{password}}', '2021-10-22 06:18:21', '2025-05-10 05:52:25');
INSERT IGNORE INTO `notification_setting` (`id`, `type`, `is_mail`, `is_sms`, `is_whatsapp`, `is_mobileapp`, `is_notification`, `display_notification`, `display_sms`, `display_whatsapp`, `template`, `template_id`, `whatsapp_template_id`, `subject`, `variables`, `created_at`, `updated_at`) VALUES ('6', 'appointment_approved', '1', '0', '0', '0', '0', '1', '1', '1', 'Dear {{patient_name}} your appointment with {{staff_name}} {{staff_surname}} is confirmed on {{date}} with appointment no: {{appointment_no}}', '', '', 'Appointment Approved', '{{patient_name}} {{staff_name}}\n{{staff_surname}}  {{date}} {{appointment_no}}', '2021-10-22 23:56:24', '2025-05-10 05:52:25');
INSERT IGNORE INTO `notification_setting` (`id`, `type`, `is_mail`, `is_sms`, `is_whatsapp`, `is_mobileapp`, `is_notification`, `display_notification`, `display_sms`, `display_whatsapp`, `template`, `template_id`, `whatsapp_template_id`, `subject`, `variables`, `created_at`, `updated_at`) VALUES ('7', 'live_meeting', '1', '0', '0', '0', '0', '0', '1', '1', 'Dear staff, your live meeting {{title}} has been scheduled on {{date}} for the duration of {{duration}} minute.', '', '', 'Live Meeting', '{{title}} {{date}} {{duration}}', '2021-10-22 23:54:58', '2025-05-10 05:52:25');
INSERT IGNORE INTO `notification_setting` (`id`, `type`, `is_mail`, `is_sms`, `is_whatsapp`, `is_mobileapp`, `is_notification`, `display_notification`, `display_sms`, `display_whatsapp`, `template`, `template_id`, `whatsapp_template_id`, `subject`, `variables`, `created_at`, `updated_at`) VALUES ('8', 'live_consult', '1', '0', '0', '0', '0', '1', '1', '1', 'Dear patient, your live consultation {{title}} has been scheduled on {{date}} for the duration of {{duration}} minute.', '', '', 'Live Consultation', '{{title}} {{date}} {{duration}}', '2021-10-22 06:28:26', '2025-05-10 05:52:25');
INSERT IGNORE INTO `notification_setting` (`id`, `type`, `is_mail`, `is_sms`, `is_whatsapp`, `is_mobileapp`, `is_notification`, `display_notification`, `display_sms`, `display_whatsapp`, `template`, `template_id`, `whatsapp_template_id`, `subject`, `variables`, `created_at`, `updated_at`) VALUES ('9', 'opd_patient_discharged', '1', '0', '0', '0', '0', '1', '1', '1', 'OPD No {{opd_no}}  {{patient_name}} is now discharged from Smart Hospital.\r\n\r\nTotal bill amount was {{currency_symbol}}  {{total_amount}} \r\nTotal paid amount was {{currency_symbol}}{{paid_amount}}  \r\nTotal balance amount is {{currency_symbol}}{{balance_amount}}', '', '', 'OPD Patient Discharged', '{{patient_name}} {{mobileno}} {{email}} {{dob}} {{gender}} {{patient_unique_id}} {{opd_no}}{{currency_symbol}} {{billing_amount}}', '2021-10-22 06:25:06', '2025-05-10 05:52:25');
INSERT IGNORE INTO `notification_setting` (`id`, `type`, `is_mail`, `is_sms`, `is_whatsapp`, `is_mobileapp`, `is_notification`, `display_notification`, `display_sms`, `display_whatsapp`, `template`, `template_id`, `whatsapp_template_id`, `subject`, `variables`, `created_at`, `updated_at`) VALUES ('10', 'forgot_password', '1', '0', '0', '0', '0', '0', '0', '1', 'Dear  {{display_name}}, recently a request was submitted to reset password for your account with email: {{email}}. If you didn\'t make the request, just ignore this email, otherwise you can reset your password using this link <a href=\'{{resetpasslink}}\'>click here to reset your password</a>, if you\'re having trouble clicking the password reset link, copy and paste below URL  into your web browser. {{resetpasslink}} <br> Regards,  <br>\r\nSmart Hospital', '', '', 'Reset Password Request', '{{display_name}}  {{email}}  {{resetpasslink}', '2021-10-22 06:34:34', '2025-05-10 05:52:25');

-- --------------------------------------------------
-- Table structure for `nurse_note`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `nurse_note` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `date` datetime NOT NULL,
  `ipd_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `ipd_id` (`ipd_id`),
  KEY `staff_id` (`staff_id`),
  KEY `index_date` (`date`),
  KEY `nurse_note_ibfk_3` (`created_by`),
  CONSTRAINT `nurse_note_ibfk_1` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `nurse_note_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `nurse_note_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `nurse_note`
ALTER TABLE `nurse_note`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `comment` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_by` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp();

-- --------------------------------------------------
-- Table structure for `nurse_notes_comment`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `nurse_notes_comment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nurse_note_id` int(11) DEFAULT NULL,
  `comment_staffid` int(11) DEFAULT NULL,
  `comment_staff` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `nurse_note_id` (`nurse_note_id`),
  KEY `comment_staffid` (`comment_staffid`),
  CONSTRAINT `nurse_notes_comment_ibfk_1` FOREIGN KEY (`nurse_note_id`) REFERENCES `nurse_note` (`id`) ON DELETE CASCADE,
  CONSTRAINT `nurse_notes_comment_ibfk_2` FOREIGN KEY (`comment_staffid`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `nurse_notes_comment`
ALTER TABLE `nurse_notes_comment`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `nurse_note_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `comment_staffid` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `comment_staff` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `obstetric_history`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `obstetric_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) NOT NULL,
  `place_of_delivery` varchar(250) NOT NULL,
  `pregnancy_duration` varchar(250) NOT NULL,
  `pregnancy_complications` varchar(250) NOT NULL,
  `birth_weight` varchar(250) NOT NULL,
  `gender` varchar(100) NOT NULL,
  `infant_feeding` varchar(250) NOT NULL,
  `alive_dead` varchar(50) NOT NULL,
  `date` date DEFAULT NULL,
  `death_cause` varchar(250) NOT NULL,
  `previous_medical_history` text NOT NULL,
  `special_instruction` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_place_of_delivery` (`place_of_delivery`),
  KEY `index_pregnancy_duration` (`pregnancy_duration`),
  KEY `index_pregnancy_complications` (`pregnancy_complications`),
  KEY `index_birth_weight` (`birth_weight`),
  KEY `index_gender` (`gender`),
  KEY `index_infant_feeding` (`infant_feeding`),
  KEY `index_alive_dead` (`alive_dead`),
  KEY `index_date` (`date`),
  KEY `index_death_cause` (`death_cause`) USING BTREE,
  KEY `patient_id` (`patient_id`),
  CONSTRAINT `obstetric_history_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `obstetric_history`
ALTER TABLE `obstetric_history`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `place_of_delivery` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pregnancy_duration` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pregnancy_complications` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `birth_weight` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `gender` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `infant_feeding` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `alive_dead` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `death_cause` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `previous_medical_history` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `special_instruction` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `opd_details`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `opd_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `case_reference_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `is_ipd_moved` int(11) NOT NULL DEFAULT 0,
  `discharged` varchar(10) NOT NULL DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `generated_by` (`generated_by`),
  CONSTRAINT `opd_details_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `opd_details_ibfk_2` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `opd_details_ibfk_3` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `opd_details`
ALTER TABLE `opd_details`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_ipd_moved` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `discharged` varchar(10) NOT NULL DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `opd_icd10_codes`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `opd_icd10_codes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `opd_id` int(11) NOT NULL,
  `icd_code_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_opd` (`opd_id`),
  KEY `idx_code` (`icd_code_id`),
  CONSTRAINT `opd_icd10_code_fk` FOREIGN KEY (`icd_code_id`) REFERENCES `icd10_codes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `opd_icd10_opd_fk` FOREIGN KEY (`opd_id`) REFERENCES `opd_details` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `opd_icd10_codes`
ALTER TABLE `opd_icd10_codes`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `opd_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `icd_code_id` int(11) NOT NULL;

-- --------------------------------------------------
-- Table structure for `operation`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `operation` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `operation` varchar(250) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `is_active` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  KEY `index_operation` (`operation`),
  CONSTRAINT `operation_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `operation_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `operation`
ALTER TABLE `operation`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `operation` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `operation_category`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `operation_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(250) NOT NULL,
  `is_active` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_category` (`category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `operation_category`
ALTER TABLE `operation_category`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `category` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `operation_theatre`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `operation_theatre` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `opd_details_id` int(11) DEFAULT NULL,
  `ipd_details_id` int(11) DEFAULT NULL,
  `customer_type` varchar(50) DEFAULT NULL,
  `operation_id` int(11) NOT NULL,
  `date` datetime DEFAULT NULL,
  `operation_type` varchar(100) DEFAULT NULL,
  `consultant_doctor` int(11) DEFAULT NULL,
  `ass_consultant_1` varchar(50) DEFAULT NULL,
  `ass_consultant_2` varchar(50) DEFAULT NULL,
  `anesthetist` varchar(50) DEFAULT NULL,
  `anaethesia_type` varchar(50) DEFAULT NULL,
  `ot_technician` varchar(100) DEFAULT NULL,
  `ot_assistant` varchar(100) DEFAULT NULL,
  `result` text DEFAULT NULL,
  `remark` text DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `opd_details_id` (`opd_details_id`),
  KEY `ipd_details_id` (`ipd_details_id`),
  KEY `consultant_doctor` (`consultant_doctor`),
  KEY `generated_by` (`generated_by`),
  KEY `operation_id` (`operation_id`),
  KEY `index_date` (`date`),
  CONSTRAINT `operation_theatre_ibfk_1` FOREIGN KEY (`opd_details_id`) REFERENCES `opd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `operation_theatre_ibfk_2` FOREIGN KEY (`ipd_details_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `operation_theatre_ibfk_3` FOREIGN KEY (`consultant_doctor`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `operation_theatre_ibfk_4` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `operation_theatre_ibfk_5` FOREIGN KEY (`operation_id`) REFERENCES `operation` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `operation_theatre`
ALTER TABLE `operation_theatre`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `opd_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `customer_type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `operation_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `operation_type` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `consultant_doctor` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ass_consultant_1` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ass_consultant_2` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `anesthetist` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `anaethesia_type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ot_technician` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ot_assistant` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `result` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `remark` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `organisation`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `organisation` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `organisation_name` varchar(200) NOT NULL,
  `code` varchar(50) NOT NULL,
  `contact_no` varchar(20) NOT NULL,
  `address` varchar(300) NOT NULL,
  `contact_person_name` varchar(200) NOT NULL,
  `contact_person_phone` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_organisation_name` (`organisation_name`),
  KEY `index_code` (`code`),
  KEY `index_contact_no` (`contact_no`),
  KEY `index_address` (`address`),
  KEY `index_contact_person_name` (`contact_person_name`),
  KEY `index_contact_person_phone` (`contact_person_phone`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `organisation`
ALTER TABLE `organisation`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `organisation_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `code` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact_no` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `address` varchar(300) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact_person_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact_person_phone` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `organisations_charges`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `organisations_charges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `org_id` int(11) DEFAULT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `org_charge` float(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `org_id` (`org_id`),
  KEY `charge_id` (`charge_id`),
  CONSTRAINT `organisations_charges_ibfk_1` FOREIGN KEY (`org_id`) REFERENCES `organisation` (`id`) ON DELETE CASCADE,
  CONSTRAINT `organisations_charges_ibfk_2` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `organisations_charges`
ALTER TABLE `organisations_charges`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `org_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `org_charge` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `organisations_medicine_charges`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `organisations_medicine_charges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `medicine_batch_details_id` int(11) DEFAULT NULL,
  `org_id` int(11) DEFAULT NULL,
  `org_charge` float(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `medicine_batch_details_id` (`medicine_batch_details_id`),
  KEY `org_id` (`org_id`),
  CONSTRAINT `organisations_medicine_charges_ibfk_1` FOREIGN KEY (`medicine_batch_details_id`) REFERENCES `medicine_batch_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `organisations_medicine_charges_ibfk_2` FOREIGN KEY (`org_id`) REFERENCES `organisation` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `organisations_medicine_charges`
ALTER TABLE `organisations_medicine_charges`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_batch_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `org_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `org_charge` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `pathology`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pathology` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `test_name` varchar(100) DEFAULT NULL,
  `short_name` varchar(100) DEFAULT NULL,
  `test_type` varchar(100) DEFAULT NULL,
  `pathology_category_id` int(11) DEFAULT NULL,
  `unit` varchar(50) NOT NULL,
  `sub_category` varchar(50) NOT NULL,
  `report_days` varchar(50) NOT NULL,
  `method` varchar(50) NOT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pathology_category_id` (`pathology_category_id`),
  KEY `charge_id` (`charge_id`),
  KEY `index_test_name` (`test_name`),
  KEY `index_short_name` (`short_name`),
  KEY `index_test_type` (`test_type`),
  KEY `index_unit` (`unit`),
  KEY `index_sub_category` (`sub_category`),
  KEY `index_report_days` (`report_days`),
  KEY `index_method` (`method`),
  CONSTRAINT `pathology_ibfk_1` FOREIGN KEY (`pathology_category_id`) REFERENCES `pathology_category` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_ibfk_2` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pathology`
ALTER TABLE `pathology`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `test_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `short_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `test_type` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `unit` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `sub_category` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `report_days` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `method` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `pathology_billing`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pathology_billing` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `case_reference_id` int(11) DEFAULT NULL,
  `ipd_prescription_basic_id` int(11) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `doctor_name` varchar(100) NOT NULL,
  `total` float(10,2) DEFAULT 0.00,
  `discount_percentage` float(10,2) DEFAULT 0.00,
  `discount` float(10,2) DEFAULT 0.00,
  `tax_percentage` float(10,2) DEFAULT 0.00,
  `tax` float(10,2) DEFAULT 0.00,
  `net_amount` float(10,2) DEFAULT 0.00,
  `transaction_id` int(11) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `organisation_id` int(11) DEFAULT NULL,
  `insurance_validity` date DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `insurance_id` varchar(250) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Paid',
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `transaction_id` (`transaction_id`),
  KEY `generated_by` (`generated_by`),
  KEY `ipd_prescription_basic_id` (`ipd_prescription_basic_id`),
  KEY `index_date` (`date`),
  KEY `index_doctor_name` (`doctor_name`),
  KEY `index_total` (`total`),
  KEY `index_discount_percentage` (`discount_percentage`),
  KEY `index_discount` (`discount`),
  KEY `index_tax_percentage` (`tax_percentage`),
  KEY `index_tax` (`tax`),
  KEY `index_net_amount` (`net_amount`),
  KEY `organisation_id` (`organisation_id`),
  CONSTRAINT `pathology_billing_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_billing_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_billing_ibfk_3` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_billing_ibfk_4` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_billing_ibfk_5` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE SET NULL,
  CONSTRAINT `pathology_billing_ibfk_6` FOREIGN KEY (`ipd_prescription_basic_id`) REFERENCES `ipd_prescription_basic` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_billing_ibfk_7` FOREIGN KEY (`organisation_id`) REFERENCES `organisation` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pathology_billing`
ALTER TABLE `pathology_billing`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_prescription_basic_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `total` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax_percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `net_amount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `transaction_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `organisation_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_validity` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `insurance_id` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `status` varchar(50) DEFAULT 'Paid';

-- --------------------------------------------------
-- Table structure for `pathology_category`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pathology_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_category_name` (`category_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pathology_category`
ALTER TABLE `pathology_category`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `category_name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `pathology_parameter`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pathology_parameter` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parameter_name` varchar(100) NOT NULL,
  `test_value` varchar(100) NOT NULL,
  `reference_range` varchar(100) NOT NULL,
  `range_from` varchar(500) DEFAULT NULL,
  `range_to` varchar(500) DEFAULT NULL,
  `gender` varchar(100) NOT NULL,
  `unit` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `unit` (`unit`),
  KEY `index_parameter_name` (`parameter_name`),
  KEY `index_test_value` (`test_value`),
  KEY `index_reference_range` (`reference_range`),
  KEY `index_range_from` (`range_from`),
  KEY `index_range_to` (`range_to`),
  KEY `index_gender` (`gender`),
  KEY `index_unit` (`unit`),
  CONSTRAINT `pathology_parameter_ibfk_1` FOREIGN KEY (`unit`) REFERENCES `unit` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pathology_parameter`
ALTER TABLE `pathology_parameter`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `parameter_name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `test_value` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `reference_range` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `range_from` varchar(500) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `range_to` varchar(500) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `gender` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `unit` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `pathology_parameterdetails`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pathology_parameterdetails` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pathology_id` int(11) DEFAULT NULL,
  `pathology_parameter_id` int(11) DEFAULT NULL,
  `created_id` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pathology_id` (`pathology_id`),
  KEY `pathology_parameter_id` (`pathology_parameter_id`),
  CONSTRAINT `pathology_parameterdetails_ibfk_1` FOREIGN KEY (`pathology_id`) REFERENCES `pathology` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_parameterdetails_ibfk_2` FOREIGN KEY (`pathology_parameter_id`) REFERENCES `pathology_parameter` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pathology_parameterdetails`
ALTER TABLE `pathology_parameterdetails`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_parameter_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_id` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `pathology_report`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pathology_report` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pathology_bill_id` int(11) DEFAULT NULL,
  `pathology_id` int(11) DEFAULT NULL,
  `customer_type` varchar(50) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `reporting_date` date DEFAULT NULL,
  `parameter_update` date DEFAULT NULL,
  `tax_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  `apply_charge` float(10,2) NOT NULL,
  `collection_date` date DEFAULT NULL,
  `collection_specialist` int(11) DEFAULT NULL,
  `pathology_center` varchar(250) DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `patient_name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `pathology_report` varchar(255) DEFAULT NULL,
  `report_name` text DEFAULT NULL,
  `pathology_result` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_canceled` tinyint(1) NOT NULL DEFAULT 0,
  `canceled_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `pathology_bill_id` (`pathology_bill_id`),
  KEY `pathology_id` (`pathology_id`),
  KEY `collection_specialist` (`collection_specialist`),
  KEY `approved_by` (`approved_by`),
  KEY `index_reporting_date` (`reporting_date`),
  KEY `index_parameter_update` (`parameter_update`),
  KEY `index_tax_percentage` (`tax_percentage`),
  KEY `index_apply_charge` (`apply_charge`),
  KEY `index_collection_date` (`collection_date`),
  CONSTRAINT `pathology_report_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_report_ibfk_2` FOREIGN KEY (`pathology_bill_id`) REFERENCES `pathology_billing` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_report_ibfk_3` FOREIGN KEY (`pathology_id`) REFERENCES `pathology` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_report_ibfk_4` FOREIGN KEY (`collection_specialist`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_report_ibfk_5` FOREIGN KEY (`approved_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pathology_report`
ALTER TABLE `pathology_report`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_bill_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `customer_type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `reporting_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `parameter_update` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `tax_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `apply_charge` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `collection_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `collection_specialist` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_center` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `approved_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_report` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `report_name` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_result` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `is_canceled` tinyint(1) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `canceled_at` datetime DEFAULT NULL;

-- --------------------------------------------------
-- Table structure for `pathology_report_parameterdetails`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pathology_report_parameterdetails` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pathology_report_id` int(11) DEFAULT NULL,
  `pathology_parameterdetail_id` int(11) DEFAULT NULL,
  `pathology_report_value` varchar(200) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pathology_report_id` (`pathology_report_id`),
  KEY `pathology_parameterdetail_id` (`pathology_parameterdetail_id`),
  CONSTRAINT `pathology_report_parameterdetails_ibfk_1` FOREIGN KEY (`pathology_report_id`) REFERENCES `pathology_report` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pathology_report_parameterdetails_ibfk_2` FOREIGN KEY (`pathology_parameterdetail_id`) REFERENCES `pathology_parameterdetails` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pathology_report_parameterdetails`
ALTER TABLE `pathology_report_parameterdetails`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_report_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_parameterdetail_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_report_value` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `patient_bed_history`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `patient_bed_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `case_reference_id` int(11) DEFAULT NULL,
  `bed_group_id` int(11) DEFAULT NULL,
  `bed_id` int(11) DEFAULT NULL,
  `revert_reason` text DEFAULT NULL,
  `from_date` datetime DEFAULT NULL,
  `to_date` datetime DEFAULT NULL,
  `is_active` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `bed_group_id` (`bed_group_id`),
  KEY `bed_id` (`bed_id`),
  KEY `index_from_date` (`from_date`),
  KEY `index_to_date` (`to_date`),
  CONSTRAINT `patient_bed_history_ibfk_1` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_bed_history_ibfk_2` FOREIGN KEY (`bed_group_id`) REFERENCES `bed_group` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_bed_history_ibfk_3` FOREIGN KEY (`bed_id`) REFERENCES `bed` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `patient_bed_history`
ALTER TABLE `patient_bed_history`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bed_group_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bed_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `revert_reason` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `from_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `to_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `patient_charges`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `patient_charges` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `ipd_id` int(11) DEFAULT NULL,
  `opd_id` int(11) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `standard_charge` float(10,2) DEFAULT 0.00,
  `tpa_charge` float(10,2) DEFAULT 0.00,
  `discount_percentage` float(10,2) DEFAULT 0.00,
  `tax` float(10,2) DEFAULT 0.00,
  `apply_charge` float(10,2) DEFAULT 0.00,
  `amount` float(10,2) DEFAULT 0.00,
  `note` text DEFAULT NULL,
  `organisation_id` int(11) DEFAULT NULL,
  `insurance_validity` date DEFAULT NULL,
  `insurance_id` varchar(250) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `opd_id` (`opd_id`),
  KEY `ipd_id` (`ipd_id`),
  KEY `charge_id` (`charge_id`),
  KEY `organisation_id` (`organisation_id`),
  KEY `index_qty` (`qty`),
  KEY `index_standard_charge` (`standard_charge`),
  KEY `index_tpa_charge` (`tpa_charge`),
  KEY `index_discount_percentage` (`discount_percentage`),
  KEY `index_tax` (`tax`),
  KEY `index_apply_charge` (`apply_charge`),
  KEY `index_amount` (`amount`),
  CONSTRAINT `patient_charges_ibfk_1` FOREIGN KEY (`opd_id`) REFERENCES `opd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_charges_ibfk_2` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_charges_ibfk_3` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_charges_ibfk_4` FOREIGN KEY (`organisation_id`) REFERENCES `organisation` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `patient_charges`
ALTER TABLE `patient_charges`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `opd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `qty` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `standard_charge` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tpa_charge` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `apply_charge` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `organisation_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_validity` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_id` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `patient_id_card`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `patient_id_card` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `hospital_name` varchar(100) NOT NULL,
  `hospital_address` varchar(500) NOT NULL,
  `background` text NOT NULL,
  `logo` text NOT NULL,
  `sign_image` text NOT NULL,
  `header_color` varchar(100) NOT NULL,
  `enable_patient_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_guardian_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_patient_unique_id` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_address` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_phone` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_dob` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_blood_group` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `status` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_barcode` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_title` (`title`),
  KEY `index_hospital_name` (`hospital_name`),
  KEY `index_hospital_address` (`hospital_address`),
  KEY `index_header_color` (`header_color`),
  KEY `index_enable_patient_name` (`enable_patient_name`),
  KEY `index_enable_guardian_name` (`enable_guardian_name`),
  KEY `index_enable_patient_unique_id` (`enable_patient_unique_id`),
  KEY `index_enable_address` (`enable_address`),
  KEY `index_enable_phone` (`enable_phone`),
  KEY `index_enable_dob` (`enable_dob`),
  KEY `index_enable_blood_group` (`enable_blood_group`),
  KEY `index_status` (`status`),
  KEY `index_enable_barcode` (`enable_barcode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `patient_id_card`
ALTER TABLE `patient_id_card`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `title` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `hospital_name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `hospital_address` varchar(500) NOT NULL,
  ADD COLUMN IF NOT EXISTS `background` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `logo` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `sign_image` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `header_color` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `enable_patient_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_guardian_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_patient_unique_id` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_address` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_phone` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_dob` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_blood_group` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `status` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_barcode` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `patient_timeline`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `patient_timeline` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `timeline_date` datetime DEFAULT NULL,
  `description` text DEFAULT NULL,
  `document` varchar(255) NOT NULL,
  `status` varchar(100) NOT NULL,
  `date` datetime DEFAULT NULL,
  `generated_users_type` varchar(100) NOT NULL,
  `generated_users_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `generated_users_id` (`generated_users_id`),
  KEY `index_title` (`title`),
  KEY `index_date` (`date`),
  KEY `index_timeline_date` (`timeline_date`),
  CONSTRAINT `patient_timeline_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patient_timeline_ibfk_2` FOREIGN KEY (`generated_users_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `patient_timeline`
ALTER TABLE `patient_timeline`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `title` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `timeline_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `document` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `status` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_users_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `generated_users_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `patients`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `patients` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `lang_id` int(11) DEFAULT NULL,
  `sh_variant` varchar(10) DEFAULT NULL,
  `patient_name` varchar(100) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `age` int(11) NOT NULL,
  `month` int(11) NOT NULL,
  `day` int(11) NOT NULL,
  `as_of_date` date DEFAULT NULL,
  `image` text DEFAULT NULL,
  `mobileno` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `gender` varchar(100) DEFAULT NULL,
  `marital_status` varchar(100) NOT NULL,
  `blood_group` varchar(200) NOT NULL,
  `blood_bank_product_id` int(11) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `guardian_name` varchar(100) DEFAULT NULL,
  `patient_type` varchar(200) NOT NULL,
  `identification_number` varchar(60) NOT NULL,
  `known_allergies` varchar(200) NOT NULL,
  `note` varchar(200) NOT NULL,
  `is_ipd` varchar(200) NOT NULL,
  `app_key` varchar(200) NOT NULL,
  `organisation_id` int(11) DEFAULT NULL,
  `insurance_id` varchar(250) DEFAULT NULL,
  `insurance_validity` date DEFAULT NULL,
  `is_dead` varchar(255) NOT NULL DEFAULT 'no',
  `is_antenatal` int(11) NOT NULL,
  `is_active` varchar(255) DEFAULT 'no',
  `disable_at` date DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `blood_bank_product_id` (`blood_bank_product_id`),
  KEY `idx_patient_name` (`patient_name`),
  KEY `idx_dob` (`dob`),
  KEY `idx_age` (`age`),
  KEY `idx_month` (`month`),
  KEY `idx_mobileno` (`mobileno`),
  KEY `idx_email` (`email`),
  KEY `idx_gender` (`gender`),
  KEY `idx_marital_status` (`marital_status`),
  KEY `idx_address` (`address`(500)),
  KEY `idx_guardian_name` (`guardian_name`),
  KEY `organisation_id` (`organisation_id`),
  CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`blood_bank_product_id`) REFERENCES `blood_bank_products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patients_ibfk_2` FOREIGN KEY (`organisation_id`) REFERENCES `organisation` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `patients`
ALTER TABLE `patients`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `lang_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `sh_variant` varchar(10) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `dob` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `age` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `month` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `day` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `as_of_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `image` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `mobileno` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `email` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `gender` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `marital_status` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `blood_group` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `blood_bank_product_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `address` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `guardian_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_type` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `identification_number` varchar(60) NOT NULL,
  ADD COLUMN IF NOT EXISTS `known_allergies` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_ipd` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `app_key` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `organisation_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_id` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_validity` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_dead` varchar(255) NOT NULL DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `is_antenatal` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(255) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `disable_at` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `patients_vitals`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `patients_vitals` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) NOT NULL,
  `vital_id` int(11) NOT NULL,
  `reference_range` varchar(100) NOT NULL,
  `messure_date` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `index_reference_range` (`reference_range`),
  KEY `index_messure_date` (`messure_date`),
  KEY `vital_id` (`vital_id`),
  CONSTRAINT `patients_vitals_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patients_vitals_ibfk_2` FOREIGN KEY (`vital_id`) REFERENCES `vitals` (`id`) ON DELETE CASCADE,
  CONSTRAINT `patients_vitals_ibfk_3` FOREIGN KEY (`vital_id`) REFERENCES `vitals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `patients_vitals`
ALTER TABLE `patients_vitals`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `vital_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `reference_range` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `messure_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `payment_settings`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `payment_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `payment_type` varchar(200) NOT NULL,
  `api_username` varchar(200) DEFAULT NULL,
  `api_secret_key` varchar(200) NOT NULL,
  `salt` varchar(200) NOT NULL,
  `api_publishable_key` varchar(200) NOT NULL,
  `paytm_website` varchar(255) NOT NULL,
  `paytm_industrytype` varchar(255) NOT NULL,
  `api_password` varchar(200) DEFAULT NULL,
  `api_signature` varchar(200) DEFAULT NULL,
  `api_email` varchar(200) DEFAULT NULL,
  `paypal_demo` varchar(100) NOT NULL,
  `account_no` varchar(200) NOT NULL,
  `charge_type` varchar(255) DEFAULT NULL,
  `charge_value` varchar(255) DEFAULT NULL,
  `is_active` varchar(255) DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_payment_type` (`payment_type`),
  KEY `index_api_username` (`api_username`),
  KEY `index_api_secret_key` (`api_secret_key`),
  KEY `index_salt` (`salt`),
  KEY `index_api_publishable_key` (`api_publishable_key`),
  KEY `index_paytm_website` (`paytm_website`),
  KEY `index_paytm_industrytype` (`paytm_industrytype`),
  KEY `index_api_password` (`api_password`),
  KEY `index_api_signature` (`api_signature`),
  KEY `index_api_email` (`api_email`),
  KEY `index_paypal_demo` (`paypal_demo`),
  KEY `index_account_no` (`account_no`),
  KEY `index_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `payment_settings`
ALTER TABLE `payment_settings`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `payment_type` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `api_username` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `api_secret_key` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `salt` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `api_publishable_key` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `paytm_website` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `paytm_industrytype` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `api_password` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `api_signature` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `api_email` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `paypal_demo` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `account_no` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `charge_type` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `charge_value` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(255) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `payslip_allowance`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `payslip_allowance` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_payslip_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `allowance_type` varchar(200) NOT NULL,
  `amount` float NOT NULL,
  `cal_type` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `staff_payslip_id` (`staff_payslip_id`),
  KEY `index_allowance_type` (`allowance_type`),
  KEY `index_amount` (`amount`),
  KEY `index_cal_type` (`cal_type`),
  CONSTRAINT `payslip_allowance_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payslip_allowance_ibfk_2` FOREIGN KEY (`staff_payslip_id`) REFERENCES `staff_payslip` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `payslip_allowance`
ALTER TABLE `payslip_allowance`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_payslip_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `allowance_type` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float NOT NULL,
  ADD COLUMN IF NOT EXISTS `cal_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `permission_category`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `permission_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `perm_group_id` int(11) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `short_code` varchar(100) DEFAULT NULL,
  `enable_view` int(11) DEFAULT 0,
  `enable_add` int(11) DEFAULT 0,
  `enable_edit` int(11) DEFAULT 0,
  `enable_delete` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `permission_category`
ALTER TABLE `permission_category`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `perm_group_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `short_code` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `enable_view` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `enable_add` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `enable_edit` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `enable_delete` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `permission_category`
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('9', '3', 'Income', 'income', '1', '1', '1', '1', '2018-06-21 23:23:21', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('10', '3', 'Income Head', 'income_head', '1', '1', '1', '1', '2018-06-21 23:22:44', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('12', '4', 'Expense', 'expense', '1', '1', '1', '1', '2018-06-21 23:24:06', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('13', '4', 'Expense Head', 'expense_head', '1', '1', '1', '1', '2018-06-21 23:23:47', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('27', '8', 'Content Type', 'content_type', '1', '1', '1', '1', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('31', '10', 'Issue Item', 'issue_item', '1', '1', '0', '1', '2018-12-16 22:55:14', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('32', '10', 'Item Stock', 'item_stock', '1', '1', '1', '1', '2018-06-21 23:35:17', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('33', '10', 'Item', 'item', '1', '1', '1', '1', '2018-06-21 23:35:40', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('34', '10', 'Store', 'store', '1', '1', '1', '1', '2018-06-21 23:36:02', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('35', '10', 'Supplier', 'supplier', '1', '1', '1', '1', '2018-06-21 23:36:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('43', '13', 'Notice Board', 'notice_board', '1', '1', '1', '1', '2018-06-21 23:41:17', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('44', '13', 'Email / SMS', 'email_sms', '1', '0', '0', '0', '2018-06-21 23:40:54', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('48', '14', 'OPD Report', 'opd_report', '1', '0', '0', '0', '2018-12-17 21:59:18', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('53', '15', 'Languages', 'languages', '1', '1', '0', '0', '2021-09-12 22:56:36', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('54', '15', 'General Setting', 'general_setting', '1', '0', '1', '0', '2018-07-04 22:08:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('56', '15', 'Notification Setting', 'notification_setting', '1', '0', '1', '0', '2018-07-04 22:08:41', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('57', '15', 'SMS Setting', 'sms_setting', '1', '0', '1', '0', '2018-07-04 22:08:47', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('58', '15', 'Email Setting', 'email_setting', '1', '0', '1', '0', '2018-07-04 22:08:51', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('59', '15', 'Front CMS Setting', 'front_cms_setting', '1', '0', '1', '0', '2018-07-04 22:08:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('60', '15', 'Payment Methods', 'payment_methods', '1', '0', '1', '0', '2018-07-04 22:08:59', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('61', '16', 'Menus', 'menus', '1', '1', '0', '1', '2018-07-08 16:50:06', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('62', '16', 'Media Manager', 'media_manager', '1', '1', '0', '1', '2018-07-08 16:50:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('63', '16', 'Banner Images', 'banner_images', '1', '1', '0', '1', '2018-06-21 23:46:02', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('64', '16', 'Pages', 'pages', '1', '1', '1', '1', '2018-06-21 23:46:21', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('65', '16', 'Gallery', 'gallery', '1', '1', '1', '1', '2018-06-21 23:47:02', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('66', '16', 'Event', 'event', '1', '1', '1', '1', '2018-06-21 23:47:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('67', '16', 'News', 'notice', '1', '1', '1', '1', '2018-07-02 21:39:34', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('80', '17', 'Visitor Book', 'visitor_book', '1', '1', '1', '1', '2018-06-21 23:48:58', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('81', '17', 'Phone Call Log', 'phone_call_log', '1', '1', '1', '1', '2018-06-21 23:50:57', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('82', '17', 'Postal Dispatch', 'postal_dispatch', '1', '1', '1', '1', '2018-06-21 23:50:21', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('83', '17', 'Postal Receive', 'postal_receive', '1', '1', '1', '1', '2018-06-21 23:50:04', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('84', '17', 'Complain', 'complain', '1', '1', '1', '1', '2018-12-18 22:11:37', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('85', '17', 'Setup Front Office', 'setup_front_office', '1', '1', '1', '1', '2018-11-14 13:49:58', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('86', '18', 'Staff', 'staff', '1', '1', '1', '1', '2018-06-21 23:53:31', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('87', '18', 'Disable Staff', 'disable_staff', '1', '0', '0', '0', '2018-06-21 23:53:12', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('88', '18', 'Staff Attendance', 'staff_attendance', '1', '1', '1', '0', '2018-06-21 23:53:10', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('89', '14', 'Staff Attendance Report', 'staff_attendance_report', '1', '0', '0', '0', '2021-09-13 02:12:50', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('90', '18', 'Staff Payroll', 'staff_payroll', '1', '1', '1', '1', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('91', '14', 'Payroll Report', 'payroll_report', '1', '0', '0', '0', '2021-09-13 02:13:00', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('102', '21', 'Calendar To Do List', 'calendar_to_do_list', '1', '1', '1', '1', '2018-06-21 23:54:41', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('104', '10', 'Item Category', 'item_category', '1', '1', '1', '1', '2018-06-21 23:34:33', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('108', '18', ' Approve Leave Request', 'approve_leave_request', '1', '1', '1', '1', '2018-07-01 23:17:41', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('109', '18', 'Apply Leave', 'apply_leave', '1', '1', '0', '1', '2020-08-24 14:48:58', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('110', '18', 'LeaveTypes', 'leave_types', '1', '1', '1', '1', '2021-10-26 11:54:30', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('111', '18', 'Department', 'department', '1', '1', '1', '1', '2018-06-25 16:57:07', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('112', '18', 'Designation', 'designation', '1', '1', '1', '1', '2018-06-25 16:57:07', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('118', '22', 'Staff Role Count Widget', 'staff_role_count_widget', '1', '0', '0', '0', '2018-07-02 20:13:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('126', '15', 'Users', 'users', '1', '0', '0', '0', '2021-09-21 19:43:59', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('127', '18', 'Can See Other Users Profile', 'can_see_other_users_profile', '1', '0', '0', '0', '2018-07-02 21:42:29', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('129', '18', 'Staff Timeline', 'staff_timeline', '0', '1', '0', '1', '2018-07-04 21:08:52', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('130', '15', 'Backup', 'backup', '1', '1', '0', '1', '2018-07-08 17:17:17', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('131', '15', 'Restore', 'restore', '1', '0', '0', '0', '2018-07-08 17:17:17', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('132', '23', 'OPD Patient', 'opd_patient', '1', '1', '1', '1', '2018-12-19 22:37:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('134', '23', 'Prescription', 'prescription', '1', '1', '1', '1', '2018-10-10 14:28:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('135', '23', 'Visit', 'visit', '1', '1', '1', '1', '2021-09-16 20:39:58', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('137', '23', 'OPD Timeline', 'opd_timeline', '1', '1', '1', '1', '2021-02-24 01:02:04', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('138', '24', 'IPD Patients', 'ipd_patient', '1', '1', '1', '1', '2018-10-10 20:14:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('139', '24', 'Discharged Patients', 'discharged_patients', '1', '1', '1', '1', '2021-02-24 01:27:17', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('140', '24', 'Consultant Register', 'consultant_register', '1', '1', '1', '1', '2021-02-24 01:37:07', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('142', '24', 'IPD Timeline', 'ipd_timeline', '1', '1', '1', '1', '2021-02-25 01:30:00', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('143', '24', 'Charges', 'charges', '1', '1', '1', '1', '2018-10-10 14:28:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('144', '24', 'Payment', 'payment', '1', '1', '1', '1', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('146', '25', 'Medicine', 'medicine', '1', '1', '1', '1', '2018-10-10 14:28:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('148', '25', 'Pharmacy Bill', 'pharmacy_bill', '1', '1', '1', '1', '2021-02-25 01:33:40', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('149', '26', 'Pathology Test', 'pathology_test', '1', '1', '1', '1', '2021-02-25 01:36:32', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('152', '27', 'Radiology Test', 'radiology_test', '1', '1', '1', '1', '2021-02-25 01:45:31', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('153', '27', 'Radiology  Bill', 'radiology_bill', '1', '1', '1', '1', '2021-09-16 18:16:48', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('155', '22', 'Total Revenue', 'dash_total_revenue', '1', '0', '0', '0', '2018-12-19 22:08:05', '2026-05-21 11:07:23');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('156', '22', 'Bed Occupancy', 'dash_bed_occupancy', '1', '0', '0', '0', '2018-12-19 22:08:15', '2026-05-21 11:07:23');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('157', '22', 'Medicines Stock', 'dash_medicines_stock', '1', '0', '0', '0', '2018-12-19 22:08:25', '2026-05-21 11:07:23');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('158', '22', 'Today\'s Appointments', 'dash_today_appointments', '1', '0', '0', '0', '2018-12-19 22:08:37', '2026-05-21 11:07:23');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('159', '22', 'Outstanding Bills', 'dash_outstanding_bills', '1', '0', '0', '0', '2018-12-19 22:08:49', '2026-05-21 11:07:23');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('161', '22', 'Blood Bank', 'dash_blood_bank', '1', '0', '0', '0', '2018-12-19 22:09:13', '2026-05-21 11:07:23');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('162', '22', 'Recent Activity', 'dash_recent_activity', '1', '0', '0', '0', '2018-12-19 22:09:25', '2026-05-21 11:07:23');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('165', '29', 'Ambulance Call', 'ambulance_call', '1', '1', '1', '1', '2018-10-26 16:37:51', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('166', '29', 'Ambulance', 'ambulance', '1', '1', '1', '1', '2018-10-26 16:37:59', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('168', '30', 'Blood Issue', 'blood_issue', '1', '1', '1', '1', '2018-10-26 17:20:15', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('169', '30', 'Blood Donor', 'blood_donor', '1', '1', '1', '1', '2018-10-26 17:20:19', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('170', '25', 'Medicine Category', 'medicine_category', '1', '1', '1', '1', '2018-10-24 19:10:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('171', '27', 'Radiology Category', 'radiology_category', '1', '1', '1', '1', '2021-02-25 01:52:34', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('173', '31', 'Organisation', 'organisation', '1', '1', '1', '1', '2018-10-24 19:10:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('175', '26', 'Pathology Category', 'pathology_category', '1', '1', '1', '1', '2018-10-24 19:10:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('176', '32', 'Hospital Charges', 'hospital_charges', '1', '1', '1', '1', '2021-09-12 20:29:30', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('178', '14', 'IPD Report', 'ipd_report', '1', '0', '0', '0', '2018-12-11 23:09:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('179', '14', 'Pharmacy Bill Report', 'pharmacy_bill_report', '1', '0', '0', '0', '2018-12-11 23:09:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('180', '14', 'Pathology Patient Report', 'pathology_patient_report', '1', '0', '0', '0', '2018-12-11 23:09:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('181', '14', 'Radiology Patient Report', 'radiology_patient_report', '1', '0', '0', '0', '2018-12-11 23:09:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('182', '14', 'OT Report', 'ot_report', '1', '0', '0', '0', '2019-03-07 19:56:54', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('183', '14', 'Blood Donor Report', 'blood_donor_report', '1', '0', '0', '0', '2019-03-07 19:56:54', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('184', '14', 'Payroll Month Report', 'payroll_month_report', '1', '0', '0', '0', '2019-03-07 19:57:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('185', '14', 'Payroll Report', 'payroll_report', '1', '0', '0', '0', '2019-03-07 19:57:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('187', '14', 'User Log', 'user_log', '1', '0', '0', '0', '2018-12-11 23:09:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('188', '14', 'Patient Login Credential', 'patient_login_credential', '1', '0', '0', '0', '2018-12-11 23:09:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('189', '14', 'Email / SMS Log', 'email_sms_log', '1', '0', '0', '0', '2018-12-11 23:09:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('190', '22', 'Yearly Income & Expense Chart', 'yearly_income_expense_chart', '1', '0', '0', '0', '2018-12-11 23:22:05', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('191', '22', 'Monthly Income Overview', 'monthly_income_expense_chart', '1', '0', '0', '0', '2018-12-11 23:25:14', '2026-05-22 05:26:52');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('192', '23', 'OPD Prescription Print Header Footer ', 'opd_prescription_print_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('196', '24', 'Bed', 'bed', '1', '1', '1', '1', '2018-12-11 23:46:01', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('197', '24', 'IPD Prescription Print Header Footer', 'ipd_prescription_print_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('198', '24', 'Bed Status', 'bed_status', '1', '0', '0', '0', '2018-12-11 23:39:42', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('200', '25', 'Medicine Bad Stock', 'medicine_bad_stock', '1', '1', '0', '1', '2018-12-17 14:12:46', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('201', '25', 'Pharmacy Bill print Header Footer', 'pharmacy_bill_print_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('202', '30', 'Blood Stock', 'blood_stock', '1', '1', '0', '1', '2021-09-10 22:49:52', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('203', '32', 'Charge Category', 'charge_category', '1', '1', '1', '1', '2018-12-12 00:19:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('206', '14', 'TPA Report', 'tpa_report', '1', '0', '0', '0', '2019-03-07 19:49:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('207', '14', 'Ambulance Report', 'ambulance_report', '1', '0', '0', '0', '2019-03-07 19:49:41', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('208', '14', 'Discharge Patient Report', 'discharge_patient_report', '1', '0', '0', '0', '2019-03-07 19:49:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('209', '14', 'Appointment Report', 'appointment_report', '1', '0', '0', '0', '2019-03-07 19:50:10', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('211', '14', 'Blood Issue Report', 'blood_issue_report', '1', '0', '0', '0', '2019-03-07 19:57:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('212', '14', 'Income Report', 'income_report', '1', '0', '0', '0', '2019-03-07 19:57:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('213', '14', 'Expense Report', 'expense_report', '1', '0', '0', '0', '2019-03-07 19:57:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('214', '34', 'Birth Record', 'birth_record', '1', '1', '1', '1', '2018-06-21 23:36:02', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('215', '34', 'Death Record', 'death_record', '1', '1', '1', '1', '2018-06-21 23:36:02', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('218', '23', 'Move Patient in IPD', 'opd_move_patient_in_ipd', '1', '0', '0', '0', '2021-09-16 21:00:06', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('219', '23', 'Manual Prescription', 'manual_prescription', '1', '0', '0', '0', '2019-09-22 17:52:06', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('220', '24', 'Prescription ', 'ipd_prescription', '1', '1', '1', '1', '2019-09-23 13:59:27', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('221', '23', 'Charges', 'opd_charges', '1', '1', '1', '1', '2019-09-22 17:58:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('222', '23', 'Payment', 'opd_payment', '1', '1', '1', '1', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('224', '25', 'Import Medicine', 'import_medicine', '1', '0', '0', '0', '2019-09-22 18:03:31', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('225', '25', 'Medicine Purchase', 'medicine_purchase', '1', '1', '0', '1', '2021-10-02 04:59:02', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('226', '25', 'Medicine Supplier', 'medicine_supplier', '1', '1', '1', '1', '2019-09-22 18:09:36', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('227', '25', 'Medicine Dosage', 'medicine_dosage', '1', '1', '1', '1', '2019-09-22 18:17:16', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('236', '36', 'Patient', 'patient', '1', '1', '1', '1', '2021-09-21 21:29:37', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('237', '36', 'Enabled/Disabled', 'enabled_disabled', '1', '0', '0', '0', '2019-09-22 19:25:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('238', '22', 'Notification Center', 'notification_center', '1', '0', '0', '0', '2019-09-23 16:48:33', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('239', '36', 'Import', 'patient_import', '1', '0', '0', '0', '2019-10-03 14:20:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('240', '34', 'Birth Print Header Footer', 'birth_print_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('242', '34', 'Death Print Header Footer', 'death_print_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('243', '26', 'Print Header Footer', 'pathology_print_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('244', '27', 'Print Header Footer', 'radiology_print_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('246', '30', 'Print Header Footer', 'bloodbank_print_header_footer', '1', '0', '0', '0', '2021-10-07 04:06:58', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('247', '29', 'Print Header Footer', 'ambulance_print_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('248', '24', 'IPD Bill Print Header Footer', 'ipd_bill_print_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('249', '18', 'Print Payslip Header Footer', 'print_payslip_header_footer', '1', '0', '0', '0', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('250', '14', 'Income Group Report', 'income_group_report', '1', '0', '0', '0', '2020-08-11 18:52:52', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('251', '14', 'Expense Group Report', 'expense_group_report', '1', '0', '0', '0', '2019-10-03 17:15:56', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('253', '14', 'Inventory Stock Report', 'inventory_stock_report', '1', '0', '0', '0', '2019-10-03 18:20:31', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('254', '14', 'Inventory Item Report', 'add_item_report', '1', '0', '0', '0', '2019-10-03 18:23:22', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('255', '14', 'Inventory Issue Report', 'issue_inventory_report', '1', '0', '0', '0', '2019-10-03 18:24:40', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('256', '14', 'Expiry Medicine Report', 'expiry_medicine_report', '1', '0', '0', '0', '2019-10-03 19:00:11', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('257', '26', 'Pathology Bill', 'pathology_bill', '1', '1', '1', '1', '2021-02-25 01:58:10', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('258', '14', 'Birth Report', 'birth_report', '1', '0', '0', '0', '2019-10-13 16:12:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('259', '14', 'Death Report', 'death_report', '1', '0', '0', '0', '2019-10-13 16:13:56', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('260', '26', 'Pathology Unit', 'pathology_unit', '1', '1', '1', '1', '2020-07-21 14:13:49', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('261', '27', 'Radiology Unit', 'radiology_unit', '1', '1', '1', '1', '2020-07-21 14:14:47', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('262', '27', 'Radiology Parameter', 'radiology_parameter', '1', '1', '1', '1', '2020-07-21 14:20:28', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('263', '26', 'Pathology Parameter', 'pathology_parameter', '1', '1', '1', '1', '2020-07-21 14:20:28', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('264', '32', 'Charge Type', 'charge_type', '1', '1', '1', '1', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('265', '14', 'OPD Balance Report', 'opd_balance_report', '1', '0', '0', '0', '2020-07-27 15:03:34', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('266', '14', 'IPD Balance Report', 'ipd_balance_report', '1', '0', '0', '0', '2020-07-27 15:03:34', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('267', '15', 'Symptoms Type', 'symptoms_type', '1', '1', '1', '1', '2021-09-13 21:36:22', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('269', '37', 'Live Consultation', 'live_consultation', '1', '1', '0', '1', '2020-08-12 19:19:27', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('270', '37', 'Live Meeting', 'live_meeting', '1', '1', '0', '1', '2020-08-12 19:19:27', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('271', '14', 'Live Consultation Report', 'live_consultation_report', '1', '0', '0', '0', '2021-09-13 02:11:19', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('272', '14', 'Live Meeting Report', 'live_meeting_report', '1', '0', '0', '0', '2021-09-13 02:11:14', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('273', '37', 'Setting', 'setting', '1', '0', '1', '0', '2020-08-12 20:03:28', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('274', '15', 'Language Switcher', 'language_switcher', '1', '0', '0', '0', '2020-08-20 17:48:53', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('279', '15', 'Symptoms Head', 'symptoms_head', '1', '1', '1', '1', '2021-09-13 21:36:27', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('280', '18', 'Specialist', 'specialist', '1', '1', '1', '1', '2019-10-03 10:01:33', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('281', '22', 'Income by Module', 'dash_income_by_module', '1', '0', '0', '0', '2018-12-19 16:38:05', '2026-05-21 11:07:23');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('283', '38', 'Referral Category', 'referral_category', '1', '1', '1', '1', '2021-06-11 02:54:41', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('284', '38', 'Referral Commission', 'referral_commission', '1', '1', '1', '1', '2021-06-11 02:54:41', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('285', '38', 'Referral Person', 'referral_person', '1', '1', '1', '1', '2021-06-11 02:55:21', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('286', '38', 'Referral Payment', 'referral_payment', '1', '1', '1', '1', '2021-06-11 02:55:21', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('287', '15', 'Prefix Setting', 'prefix_setting', '1', '0', '1', '0', '2021-06-11 20:46:10', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('288', '15', 'Captcha Setting', 'captcha_setting', '1', '0', '1', '0', '2021-06-11 21:43:53', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('289', '32', 'Tax Category', 'tax_category', '1', '1', '1', '1', '2021-06-11 22:16:39', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('290', '32', 'Unit Type', 'unit_type', '1', '1', '1', '1', '2021-06-11 22:16:39', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('291', '25', 'Dosage Interval', 'dosage_interval', '1', '1', '1', '1', '2021-06-12 00:15:37', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('292', '25', 'Dosage Duration', 'dosage_duration', '1', '1', '1', '1', '2021-06-12 00:15:37', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('293', '30', 'Blood Bank Product', 'blood_bank_product', '1', '1', '1', '1', '2021-06-12 00:51:23', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('294', '39', 'Slot', 'online_appointment_slot', '1', '1', '1', '1', '2021-09-14 01:04:31', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('295', '39', 'Doctor Shift', 'online_appointment_doctor_shift', '1', '0', '1', '0', '2021-06-12 01:43:48', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('296', '39', 'Shift', 'online_appointment_shift', '1', '1', '1', '1', '2021-06-12 01:24:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('297', '39', 'Doctor Wise Appointment', 'doctor_wise_appointment', '1', '0', '0', '0', '2021-10-07 01:45:39', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('298', '39', 'Patient Queue', 'patient_queue', '1', '0', '0', '0', '2021-10-07 01:45:42', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('299', '23', 'OPD Medication', 'opd_medication', '1', '1', '1', '1', '2021-06-14 20:00:12', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('300', '24', 'IPD Medication', 'ipd_medication', '1', '1', '1', '1', '2021-06-14 20:00:12', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('301', '24', 'Bed History', 'bed_history', '1', '0', '0', '0', '2021-06-14 20:00:12', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('302', '30', 'Blood Bank Components', 'blood_bank_components', '1', '1', '0', '1', '2021-06-15 00:46:48', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('303', '23', 'Operation Theatre', 'opd_operation_theatre', '1', '1', '1', '1', '2021-09-07 22:49:13', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('304', '23', 'Lab Investigation', 'opd_lab_investigation', '1', '0', '0', '0', '2021-09-06 19:36:10', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('305', '23', 'Patient Discharge', 'opd_patient_discharge', '1', '0', '1', '0', '2021-09-06 19:39:16', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('306', '23', 'Patient Discharge Revert', 'opd_patient_discharge_revert', '1', '0', '0', '0', '2021-09-06 19:39:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('307', '23', 'Treatment History', 'opd_treatment_history', '1', '0', '0', '0', '2021-09-06 19:49:05', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('308', '24', 'Lab Investigation', 'ipd_lab_investigation', '1', '0', '0', '0', '2021-09-06 20:45:59', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('309', '24', 'Patient Discharge', 'ipd_patient_discharge', '1', '0', '1', '0', '2021-09-06 22:08:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('310', '24', 'Patient Discharge Revert', 'ipd_patient_discharge_revert', '1', '0', '0', '0', '2021-09-06 22:14:54', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('311', '30', 'Issue Component', 'issue_component', '1', '1', '1', '1', '2021-09-06 22:21:53', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('312', '26', '	Add/Edit Collection Person', 'pathology_add_edit_collection_person', '1', '0', '1', '0', '2021-09-16 20:06:13', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('313', '25', 'Partial Payment', 'pharmacy_partial_payment', '1', '1', '0', '1', '2021-09-07 01:10:15', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('314', '26', 'Partial Payment', 'pathology_partial_payment', '1', '1', '0', '1', '2021-09-07 02:34:33', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('315', '27', 'Partial Payment', 'radiology_partial_payment', '1', '1', '0', '1', '2021-09-07 02:38:15', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('316', '28', 'Partial Payment', 'radiology_partial_payment', '1', '1', '0', '1', '2021-09-07 02:39:02', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('317', '30', 'Partial Payment', 'blood_bank_partial_payment', '1', '1', '0', '1', '2021-09-07 02:47:22', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('318', '29', 'Partial Payment', 'ambulance_partial_payment', '1', '1', '0', '1', '2021-09-07 02:48:10', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('319', '23', 'Checkup', 'checkup', '1', '1', '1', '1', '2021-09-16 20:40:33', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('320', '23', 'Print Bill', 'opd_print_bill', '1', '0', '0', '0', '2021-09-07 23:09:27', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('321', '23', 'Live Consult', 'opd_live_consult', '1', '0', '0', '0', '2021-09-08 00:53:31', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('322', '24', 'Nurse Note', 'nurse_note', '1', '1', '1', '1', '2021-09-08 01:20:07', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('323', '24', 'Bed Type', 'bed_type', '1', '1', '1', '1', '2021-09-08 20:06:39', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('324', '24', 'Bed Group', 'bed_group', '1', '1', '1', '1', '2021-09-08 20:07:08', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('325', '24', 'Floor', 'floor', '1', '1', '1', '1', '2021-09-08 20:08:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('326', '24', 'Operation Theatre', 'ipd_operation_theatre', '1', '1', '1', '1', '2021-09-08 22:38:14', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('327', '24', 'Live Consult', 'ipd_live_consultation', '1', '0', '0', '0', '2021-09-08 23:05:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('329', '24', 'Treatment History', 'ipd_treatment_history', '1', '0', '0', '0', '2021-09-06 20:45:59', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('330', '41', 'OPD Billing', 'opd_billing', '1', '0', '0', '0', '2021-09-09 00:33:14', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('331', '41', 'OPD Billing Payment', 'opd_billing_payment', '1', '1', '0', '0', '2021-09-09 01:10:36', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('332', '41', 'IPD Billing', 'ipd_billing', '1', '0', '0', '0', '2021-09-09 00:52:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('333', '41', 'IPD Billing Payment', 'ipd_billing_payment', '1', '1', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('334', '41', 'Pharmacy Billing', 'pharmacy_billing', '1', '0', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('335', '41', 'Pharmacy Billing Payment', 'pharmacy_billing_payment', '1', '1', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('336', '41', 'Pathology Billing', 'pathology_billing', '1', '0', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('337', '41', 'Pathology Billing Payment', 'pathology_billing_payment', '1', '1', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('338', '41', 'Radiology Billing', 'radiology_billing', '1', '0', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('339', '41', 'Radiology Billing Payment', 'radiology_billing_payment', '1', '1', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('340', '41', 'Blood Bank Billing', 'blood_bank_billing', '1', '0', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('341', '41', 'Blood Bank Billing Payment', 'blood_bank_billing_payment', '1', '1', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('342', '41', 'Ambulance Billing', 'ambulance_billing', '1', '0', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('343', '41', 'Ambulance Billing Payment', 'ambulance_billing_payment', '1', '1', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('344', '41', 'Generate Bill', 'generate_bill', '1', '0', '0', '0', '2021-09-09 20:36:09', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('345', '41', 'Generate Discharge Card', 'generate_discharge_card', '1', '0', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('346', '40', 'Online Appointment', 'online_appointment', '1', '0', '0', '0', '2021-09-09 02:15:17', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('347', '31', 'TPA Charges ', 'tpa_charges', '1', '0', '1', '1', '2018-10-24 19:10:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('348', '15', 'System Notification Setting', 'system_notification_setting', '1', '0', '1', '0', '2018-07-04 22:08:41', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('349', '14', 'All Transaction Report', 'all_transaction_report', '1', '0', '0', '0', '2021-09-13 02:29:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('350', '14', 'Patient Visit Report', 'patient_visit_report', '1', '0', '0', '0', '2019-10-03 18:23:22', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('351', '14', 'Patient Bill Report', 'patient_bill_report', '1', '0', '0', '0', '2019-10-03 17:15:56', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('352', '14', 'Referral Report', 'referral_report', '1', '0', '0', '0', '2019-10-03 17:15:56', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('353', '27', 'Add/Edit Collection Person', 'radiology_add_edit_collection_person', '1', '0', '1', '0', '2021-09-16 20:06:41', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('354', '27', 'Add/Edit  Report', 'radiology_add_edit_report', '1', '0', '1', '0', '2021-09-16 20:06:50', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('355', '26', 'Add/Edit Report', 'pathology_add_edit_report', '1', '0', '1', '0', '2021-09-16 20:06:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('362', '42', 'Generate Certificate', 'generate_certificate', '1', '0', '0', '0', '2021-09-20 16:48:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('363', '42', 'Certificate', 'certificate', '1', '1', '1', '1', '2021-09-20 16:48:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('364', '42', 'Generate Staff ID Card', 'generate_staff_id_card', '1', '0', '0', '0', '2021-09-20 16:56:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('365', '42', 'Staff ID Card', 'staff_id_card', '1', '1', '1', '1', '2021-09-20 16:56:09', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('366', '42', 'Generate Patient ID Card', 'generate_patient_id_card', '1', '0', '0', '0', '2021-09-20 23:13:54', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('367', '42', 'Patient ID Card', 'patient_id_card', '1', '1', '1', '1', '2021-09-20 16:54:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('369', '14', 'Component Issue Report', 'component_issue_report', '1', '0', '0', '0', '2019-03-07 19:57:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('370', '14', 'Audit Trail Report', 'audit_trail_report', '1', '0', '0', '0', '2021-09-28 01:08:22', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('371', '43', 'Chat', 'chat', '1', '0', '0', '0', '2021-10-07 05:05:15', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('372', '15', 'Custom Fields', 'custom_fields', '1', '0', '0', '0', '2021-10-29 07:41:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('373', '14', 'Daily Transaction Report', 'daily_transaction_report', '1', '0', '0', '0', '2021-10-29 07:42:08', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('374', '15', 'Operation', 'operation', '1', '1', '1', '1', '2021-10-29 07:45:14', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('375', '15', 'Operation Category', 'operation_category', '1', '1', '1', '1', '2021-10-29 07:45:14', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('386', '39', 'Appointment', 'appointment', '1', '1', '0', '1', '2021-12-24 09:36:15', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('387', '39', 'Reschedule', 'reschedule', '1', '0', '0', '0', '2021-12-24 09:36:15', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('388', '15', 'Finding', 'finding', '1', '1', '1', '1', '2021-10-29 07:45:14', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('389', '15', 'Finding Category', 'finding_category', '1', '1', '1', '1', '2021-10-29 07:45:14', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('390', '41', 'Appointment Billing', 'appointment_billing', '1', '0', '0', '0', '2021-09-09 00:53:03', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('391', '15', 'Vital', 'vital', '1', '1', '1', '1', '2021-10-29 07:45:14', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('392', '23', 'OPD Vitals', 'opd_vitals', '1', '1', '1', '1', '2018-12-19 22:37:26', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('393', '24', 'IPD Vitals', 'ipd_vitals', '1', '1', '1', '1', '2021-02-25 01:30:00', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('394', '24', 'Previous Obstetric History', 'ipd_previous_obstetric_history', '1', '1', '1', '1', '2021-02-25 01:30:00', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('395', '24', 'Postnatal History', 'ipd_postnatal_history', '1', '1', '1', '1', '2021-02-25 01:30:00', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('396', '24', 'Antenatal', 'ipd_antenatal', '1', '1', '1', '1', '2021-02-25 01:30:00', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('397', '39', 'Print Appointment Header Footer', 'print_appointment_header_footer', '1', '0', '0', '0', '2024-02-29 09:05:48', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('398', '23', 'Antenatal', 'opd_antenatal', '1', '1', '1', '1', '2024-03-11 11:24:19', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('399', '41', 'Payment Receipt Header Footer', 'payment_receipt_header_footer', '1', '0', '0', '0', '2024-02-29 10:44:39', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('400', '13', 'Send Credential', 'send_credential', '1', '0', '0', '0', '2024-02-29 10:44:43', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('401', '24', 'IPD Antenatal Finding Print Header Footer', 'ipd_antenatal_finding_print_header_footer', '1', '0', '0', '0', '2024-02-29 10:44:47', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('402', '23', 'OPD Antenatal Finding Print Header Footer ', 'opd_antenatal_finding_print_header_footer', '1', '0', '0', '0', '2024-02-29 10:44:52', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('403', '24', 'Discharge Summary Print Header Footer', 'discharge_summary_print_header_footer', '1', '0', '0', '0', '2024-02-29 10:44:57', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('404', '24', 'IPD Obstetric History Print Header Footer', 'ipd_obstetric_history_print_header_footer', '1', '0', '0', '0', '2024-02-29 10:44:47', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('405', '39', 'Appointment Priority', 'appointment_priority', '1', '1', '1', '1', '2021-06-12 01:24:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('406', '25', 'Unit', 'medicine_unit', '1', '1', '1', '1', '2018-10-24 19:10:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('407', '25', 'Company', 'medicine_company', '1', '1', '1', '1', '2018-10-24 19:10:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('408', '25', 'Medicine Group', 'medicine_group', '1', '1', '1', '1', '2018-10-24 19:10:24', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('409', '8', 'Content Share List', 'content_share_list', '1', '0', '0', '1', '2024-04-20 06:05:46', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('410', '8', 'Upload/Share Content', 'upload_share_content', '1', '1', '0', '1', '2024-04-20 06:41:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('411', '8', 'Generate URL', 'generate_url', '1', '0', '0', '0', '2024-04-20 06:41:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('412', '8', 'Share', 'share_content', '1', '0', '0', '0', '2024-04-20 06:41:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('413', '23', 'OPD Bill Print Header Footer', 'opd_bill_print_header_footer', '1', '0', '1', '0', '2024-05-01 12:39:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('414', '15', 'Attendance Setting', 'attendance_setting', '1', '0', '1', '0', '2018-07-04 22:08:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('415', '44', 'Duty Roster', 'duty_roster', '1', '0', '0', '0', '2018-07-04 22:08:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('416', '44', 'Shift', 'roster_shift', '1', '1', '1', '1', '2024-08-08 09:03:23', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('417', '44', 'Roster List', 'roster_list', '1', '1', '0', '1', '2018-07-04 22:08:35', '2025-05-10 05:52:31');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('418', '44', 'Roster Assign', 'roster_assign', '1', '1', '1', '1', '2018-07-04 22:08:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('419', '45', 'Annual Calendar', 'annual_calendar', '1', '1', '1', '1', '2018-07-04 22:08:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('420', '14', 'Radiology Balance Report', 'radiology_balance_report', '1', '0', '0', '0', '2025-04-05 05:45:53', '2025-05-10 05:52:31');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('421', '14', 'Pathology Balance Report', 'pathology_balance_report', '1', '0', '0', '0', '2025-04-05 05:45:57', '2025-05-10 05:52:31');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('422', '14', 'Staff Day Wise Attendance Report', 'staff_day_wise_attendance_report', '1', '0', '0', '0', '2025-04-05 05:46:00', '2025-05-10 05:52:31');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('423', '14', 'Balance Amount Report', 'balance_amount_report', '1', '0', '0', '0', '2025-04-10 11:52:51', '2025-05-10 05:52:31');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('424', '14', 'Processing Transaction Report', 'processing_transaction_report', '1', '0', '0', '0', '2025-04-10 11:52:51', '2025-05-10 05:52:31');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('425', '14', 'Stock Report', 'stock_report', '1', '0', '0', '0', '2019-10-03 19:00:11', '2025-05-10 05:52:31');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('426', '14', 'Medicine Purchase Report', 'medicine_purchase_report', '1', '0', '0', '0', '2026-06-25 06:35:56', '2026-06-25 06:35:56');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('427', '14', 'Medicine Purchase Return Report', 'medicine_purchase_return_report', '1', '0', '0', '0', '2026-06-25 06:35:56', '2026-06-25 06:35:56');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('428', '15', 'ICD-10 Groups', 'icd10_groups', '1', '1', '1', '1', '2026-06-25 06:35:56', '2026-06-25 06:35:56');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('429', '15', 'ICD-10 Codes', 'icd10_codes', '1', '1', '1', '1', '2026-06-25 06:35:56', '2026-06-25 06:35:56');
INSERT IGNORE INTO `permission_category` (`id`, `perm_group_id`, `name`, `short_code`, `enable_view`, `enable_add`, `enable_edit`, `enable_delete`, `created_at`, `updated_at`) VALUES ('430', '15', 'Theme Studio', 'theme_studio', '1', '0', '1', '0', '2026-06-25 06:35:56', '2026-06-25 06:35:56');

-- --------------------------------------------------
-- Table structure for `permission_group`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `permission_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `short_code` varchar(100) NOT NULL,
  `is_active` int(11) DEFAULT 0,
  `system` int(11) NOT NULL,
  `sort_order` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`),
  KEY `index_short_code` (`short_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `permission_group`
ALTER TABLE `permission_group`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `short_code` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `system` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `sort_order` decimal(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `permission_group`
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('3', 'Income', 'income', '1', '0', '15.00', '2021-10-22 00:07:50', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('4', 'Expense', 'expense', '1', '0', '16.00', '2021-10-22 00:07:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('8', 'Download Center', 'download_center', '1', '0', '19.00', '2021-10-22 00:13:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('10', 'Inventory', 'inventory', '1', '0', '18.00', '2021-10-22 00:13:22', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('13', 'Messaging', 'communicate', '1', '0', '17.00', '2021-10-22 00:13:08', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('14', 'Reports', 'reports', '1', '1', '23.00', '2021-10-22 00:14:35', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('15', 'System Settings', 'system_settings', '1', '1', '24.00', '2021-10-22 00:16:02', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('16', 'Front CMS', 'front_cms', '1', '0', '21.00', '2021-10-22 00:14:07', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('17', 'Front Office', 'front_office', '1', '0', '10.00', '2021-10-22 00:05:56', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('18', 'Human Resource', 'human_resource', '1', '1', '12.00', '2021-10-22 00:06:27', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('21', 'Calendar To Do List', 'calendar_to_do_list', '1', '0', '28.00', '2021-10-22 00:22:27', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('22', 'Dashboard and Widgets', 'dashboard_and_widgets', '1', '1', '0.01', '2021-10-22 00:18:00', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('23', 'OPD', 'opd', '1', '0', '3.00', '2021-10-22 00:04:29', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('24', 'IPD', 'ipd', '1', '0', '4.00', '2021-10-22 00:04:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('25', 'Pharmacy', 'pharmacy', '1', '0', '5.00', '2021-10-22 00:04:47', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('26', 'Pathology', 'pathology', '1', '0', '6.00', '2021-10-22 00:04:59', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('27', 'Radiology', 'radiology', '1', '0', '7.00', '2021-10-22 00:05:09', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('29', 'Ambulance', 'ambulance', '1', '0', '9.00', '2021-10-22 00:05:31', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('30', 'Blood Bank', 'blood_bank', '1', '0', '8.00', '2021-10-22 00:05:21', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('31', 'TPA Management', 'tpa_management', '1', '0', '14.00', '2021-10-22 00:06:58', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('32', 'Hospital Charges', 'hospital_charges', '1', '1', '26.00', '2021-10-22 00:19:04', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('34', 'Birth Death Record', 'birth_death_report', '1', '0', '11.00', '2021-10-22 00:06:10', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('36', 'Patient', 'patient', '1', '0', '25.00', '2021-10-22 00:18:46', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('37', 'Live Consultation', 'live_consultation', '1', '0', '22.00', '2021-10-22 00:14:21', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('38', 'Referral', 'referral', '1', '0', '13.00', '2021-10-22 00:06:48', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('39', 'Appointment', 'appointment', '1', '0', '2.00', '2021-10-22 00:04:15', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('41', 'Billing', 'bill', '1', '0', '1.00', '2024-08-21 09:29:55', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('42', 'Certificate', 'certificate', '1', '0', '20.00', '2021-10-04 03:36:58', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('43', 'Chat', 'chat', '1', '0', '27.00', '2021-10-22 00:22:19', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('44', 'Duty Roster', 'duty_roster', '1', '0', '12.10', '2024-08-09 10:37:56', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_group` (`id`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('45', 'Annual Calendar', 'annual_calendar', '1', '0', '12.20', '2024-08-17 06:32:13', '2025-05-10 05:52:27');

-- --------------------------------------------------
-- Table structure for `permission_patient`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `permission_patient` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `permission_group_short_code` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `short_code` varchar(100) NOT NULL,
  `is_active` int(11) DEFAULT NULL,
  `system` int(11) NOT NULL,
  `sort_order` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_permission_group_short_code` (`permission_group_short_code`),
  KEY `index_name` (`name`),
  KEY `index_short_code` (`short_code`),
  KEY `index_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `permission_patient`
ALTER TABLE `permission_patient`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `permission_group_short_code` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `short_code` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `system` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `sort_order` decimal(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `permission_patient`
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('1', 'appointment', 'My Appointments', 'my_appointments', '1', '0', '1.00', '2021-09-27 13:17:05', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('2', 'opd', 'OPD', 'opd', '1', '0', '2.00', '2021-09-27 13:17:21', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('3', 'ipd', 'IPD', 'ipd', '1', '0', '3.00', '2021-09-25 09:33:07', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('4', 'pharmacy', 'Pharmacy', 'pharmacy', '1', '0', '4.00', '2021-09-25 06:03:29', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('5', 'pathology', 'Pathology', 'pathology', '1', '0', '5.00', '2021-09-27 13:15:45', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('6', 'radiology', 'Radiology', 'radiology', '1', '0', '6.00', '2021-09-27 13:15:47', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('7', 'ambulance', 'Ambulance', 'ambulance', '1', '0', '7.00', '2021-09-27 13:15:50', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('8', 'blood_bank', 'Blood Bank', 'blood_bank', '1', '0', '8.00', '2021-09-24 07:40:59', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('9', 'live_consultation', 'Live Consultation', 'live_consultation', '1', '0', '9.00', '2021-09-27 13:16:49', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('10', 'calendar_to_do_list', 'Calendar To Do List', 'calendar_to_do_list', '1', '0', '11.00', '2021-10-04 09:07:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('11', 'chat', 'Chat', 'chat', '1', '0', '11.00', '2021-10-04 07:34:59', '2025-05-10 05:52:27');
INSERT IGNORE INTO `permission_patient` (`id`, `permission_group_short_code`, `name`, `short_code`, `is_active`, `system`, `sort_order`, `created_at`, `updated_at`) VALUES ('12', 'download_center', 'Download Center', 'download_center', '1', '0', '12.00', '2024-06-26 12:29:50', '2025-05-10 05:52:27');

-- --------------------------------------------------
-- Table structure for `pharmacy`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pharmacy` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `medicine_name` varchar(200) DEFAULT NULL,
  `medicine_category_id` int(11) DEFAULT NULL,
  `medicine_image` text NOT NULL,
  `medicine_company` varchar(100) DEFAULT NULL,
  `medicine_composition` varchar(100) DEFAULT NULL,
  `medicine_group` varchar(100) DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `min_level` varchar(50) DEFAULT NULL,
  `reorder_level` varchar(50) DEFAULT NULL,
  `vat` float DEFAULT NULL,
  `unit_packing` varchar(50) DEFAULT NULL,
  `vat_ac` varchar(50) DEFAULT NULL,
  `rack_number` varchar(255) NOT NULL,
  `note` text DEFAULT NULL,
  `is_active` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `medicine_category_id` (`medicine_category_id`),
  KEY `idx_medicine_name` (`medicine_name`),
  KEY `index_medicine_name` (`medicine_name`),
  KEY `index_medicine_company` (`medicine_company`),
  KEY `index_medicine_composition` (`medicine_composition`),
  KEY `index_medicine_group` (`medicine_group`),
  KEY `index_unit` (`unit`),
  KEY `index_min_level` (`min_level`),
  KEY `index_reorder_level` (`reorder_level`),
  KEY `index_vat` (`vat`),
  KEY `index_unit_packing` (`unit_packing`),
  KEY `index_vat_ac` (`vat_ac`),
  KEY `index_rack_number` (`rack_number`),
  CONSTRAINT `pharmacy_ibfk_1` FOREIGN KEY (`medicine_category_id`) REFERENCES `medicine_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pharmacy`
ALTER TABLE `pharmacy`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_name` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_image` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_company` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_composition` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_group` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `unit` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `min_level` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `reorder_level` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `vat` float DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `unit_packing` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `vat_ac` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `rack_number` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `pharmacy_bill_basic`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pharmacy_bill_basic` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `ipd_prescription_basic_id` int(11) DEFAULT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `customer_name` varchar(50) DEFAULT NULL,
  `customer_type` varchar(50) DEFAULT NULL,
  `doctor_name` varchar(50) DEFAULT NULL,
  `file` varchar(200) NOT NULL,
  `total` float(10,2) DEFAULT 0.00,
  `discount_percentage` float(10,2) DEFAULT 0.00,
  `discount` float(10,2) DEFAULT 0.00,
  `tax_percentage` float(10,2) DEFAULT 0.00,
  `tax` float(10,2) DEFAULT 0.00,
  `net_amount` float(10,2) DEFAULT 0.00,
  `note` text DEFAULT NULL,
  `organisation_id` int(11) DEFAULT NULL,
  `insurance_validity` date DEFAULT NULL,
  `insurance_id` varchar(250) DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `generated_by` (`generated_by`),
  KEY `ipd_prescription_basic_id` (`ipd_prescription_basic_id`),
  KEY `index_customer_name` (`customer_name`),
  KEY `index_customer_type` (`customer_type`),
  KEY `index_doctor_name` (`doctor_name`),
  KEY `index_total` (`total`),
  KEY `index_discount_percentage` (`discount_percentage`),
  KEY `index_discount` (`discount`),
  KEY `index_tax_percentage` (`tax_percentage`),
  KEY `index_tax` (`tax`),
  KEY `index_net_amount` (`net_amount`),
  CONSTRAINT `pharmacy_bill_basic_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pharmacy_bill_basic_ibfk_2` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pharmacy_bill_basic_ibfk_3` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pharmacy_bill_basic_ibfk_4` FOREIGN KEY (`ipd_prescription_basic_id`) REFERENCES `ipd_prescription_basic` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pharmacy_bill_basic`
ALTER TABLE `pharmacy_bill_basic`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_prescription_basic_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `customer_name` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `customer_type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_name` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `file` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `total` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax_percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `net_amount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `organisation_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_validity` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_id` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `pharmacy_bill_detail`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pharmacy_bill_detail` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pharmacy_bill_basic_id` int(11) DEFAULT NULL,
  `medicine_batch_detail_id` int(11) DEFAULT NULL,
  `quantity` varchar(100) NOT NULL,
  `sale_price` float(10,2) NOT NULL,
  `discount` float(10,2) NOT NULL,
  `amount` float(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pharmacy_bill_basic_id` (`pharmacy_bill_basic_id`),
  KEY `medicine_batch_detail_id` (`medicine_batch_detail_id`),
  KEY `index_quantity` (`quantity`),
  KEY `index_sale_price` (`sale_price`),
  KEY `index_amount` (`amount`),
  CONSTRAINT `pharmacy_bill_detail_ibfk_1` FOREIGN KEY (`pharmacy_bill_basic_id`) REFERENCES `pharmacy_bill_basic` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pharmacy_bill_detail_ibfk_2` FOREIGN KEY (`medicine_batch_detail_id`) REFERENCES `medicine_batch_details` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pharmacy_bill_detail`
ALTER TABLE `pharmacy_bill_detail`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_bill_basic_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_batch_detail_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `quantity` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `sale_price` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `discount` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `pharmacy_company`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pharmacy_company` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_company_name` (`company_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pharmacy_company`
ALTER TABLE `pharmacy_company`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `company_name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `pharmacy_return_basic`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pharmacy_return_basic` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `return_no` varchar(50) NOT NULL,
  `pharmacy_bill_basic_id` int(11) DEFAULT NULL COMMENT 'FK to original sale bill (nullable for walk-in returns)',
  `date` datetime NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `customer_name` varchar(50) DEFAULT NULL,
  `customer_type` varchar(50) DEFAULT NULL,
  `doctor_name` varchar(50) DEFAULT NULL,
  `total` float(10,2) NOT NULL DEFAULT 0.00,
  `discount_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  `discount` float(10,2) NOT NULL DEFAULT 0.00,
  `tax_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  `tax` float(10,2) NOT NULL DEFAULT 0.00,
  `net_amount` float(10,2) NOT NULL DEFAULT 0.00,
  `note` text DEFAULT NULL,
  `returned_by` int(11) NOT NULL COMMENT 'FK to staff.id',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `prb_patient_fk` (`patient_id`),
  KEY `prb_bill_sale_fk` (`pharmacy_bill_basic_id`),
  KEY `prb_returned_by_fk` (`returned_by`),
  CONSTRAINT `prb_bill_sale_fk` FOREIGN KEY (`pharmacy_bill_basic_id`) REFERENCES `pharmacy_bill_basic` (`id`) ON DELETE SET NULL,
  CONSTRAINT `prb_patient_fk` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE SET NULL,
  CONSTRAINT `prb_returned_by_fk` FOREIGN KEY (`returned_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pharmacy_return_basic`
ALTER TABLE `pharmacy_return_basic`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `return_no` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_bill_basic_id` int(11) DEFAULT NULL COMMENT 'FK to original sale bill (nullable for walk-in returns)',
  ADD COLUMN IF NOT EXISTS `date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `customer_name` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `customer_type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_name` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `total` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `tax` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `net_amount` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `returned_by` int(11) NOT NULL COMMENT 'FK to staff.id',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp();

-- --------------------------------------------------
-- Table structure for `pharmacy_return_detail`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `pharmacy_return_detail` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pharmacy_return_basic_id` int(11) NOT NULL COMMENT 'FK to pharmacy_return_basic.id',
  `medicine_batch_detail_id` int(11) NOT NULL COMMENT 'FK to medicine_batch_details.id',
  `quantity` varchar(100) NOT NULL,
  `sale_price` float(10,2) NOT NULL DEFAULT 0.00,
  `discount` float(10,2) NOT NULL DEFAULT 0.00,
  `amount` float(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `prd_batch_detail_fk` (`medicine_batch_detail_id`),
  CONSTRAINT `prd_batch_detail_fk` FOREIGN KEY (`medicine_batch_detail_id`) REFERENCES `medicine_batch_details` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `pharmacy_return_detail`
ALTER TABLE `pharmacy_return_detail`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_return_basic_id` int(11) NOT NULL COMMENT 'FK to pharmacy_return_basic.id',
  ADD COLUMN IF NOT EXISTS `medicine_batch_detail_id` int(11) NOT NULL COMMENT 'FK to medicine_batch_details.id',
  ADD COLUMN IF NOT EXISTS `quantity` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `sale_price` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `discount` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp();

-- --------------------------------------------------
-- Table structure for `postnatal_examine`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `postnatal_examine` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) NOT NULL,
  `labor_time` datetime NOT NULL,
  `delivery_time` datetime NOT NULL,
  `routine_question` text NOT NULL,
  `general_remark` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `index_labor_time` (`labor_time`),
  KEY `index_delivery_time` (`delivery_time`),
  CONSTRAINT `postnatal_examine_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `postnatal_examine`
ALTER TABLE `postnatal_examine`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `labor_time` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `delivery_time` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `routine_question` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `general_remark` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `prefixes`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `prefixes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(100) DEFAULT NULL,
  `prefix` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_type` (`type`),
  KEY `index_prefix` (`prefix`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `prefixes`
ALTER TABLE `prefixes`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `prefix` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `prefixes`
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('1', 'ipd_no', 'IPDN', '2021-06-30 17:40:23', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('2', 'opd_no', 'OPDN', '2021-02-22 13:38:01', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('3', 'ipd_prescription', 'IPDP', '2021-02-12 18:42:07', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('4', 'opd_prescription', 'OPDP', '2021-02-12 18:42:17', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('5', 'appointment', 'APPN', '2021-10-22 05:37:43', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('6', 'pharmacy_billing', 'PHAB', '2021-10-22 05:37:43', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('7', 'operation_theater_reference_no', 'OTRN', '2021-10-22 05:37:43', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('8', 'blood_bank_billing', 'BLBB', '2021-10-22 05:40:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('9', 'ambulance_call_billing', 'AMCB', '2021-10-22 05:40:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('10', 'radiology_billing', 'RADB', '2021-10-22 05:40:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('11', 'pathology_billing', 'PATB', '2021-10-22 05:40:38', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('12', 'checkup_id', 'OCID', '2021-10-22 05:44:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('13', 'purchase_no', 'PHPN', '2021-10-22 05:44:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('14', 'transaction_id', 'TRID', '2021-10-22 05:44:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('15', 'birth_record_reference_no', 'BRRN', '2021-10-22 05:44:25', '2025-05-10 05:52:27');
INSERT IGNORE INTO `prefixes` (`id`, `type`, `prefix`, `created_at`, `updated_at`) VALUES ('16', 'death_record_reference_no', 'DRRN', '2021-10-22 05:44:25', '2025-05-10 05:52:27');

-- --------------------------------------------------
-- Table structure for `primary_examine`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `primary_examine` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ipdid` int(11) DEFAULT NULL,
  `visit_details_id` int(11) DEFAULT NULL,
  `bleeding` varchar(250) DEFAULT NULL,
  `headache` varchar(250) DEFAULT NULL,
  `pain` varchar(250) DEFAULT NULL,
  `constipation` varchar(250) DEFAULT NULL,
  `urinary_symptoms` varchar(250) NOT NULL,
  `vomiting` varchar(250) DEFAULT NULL,
  `cough` varchar(250) DEFAULT NULL,
  `vaginal` varchar(250) DEFAULT NULL,
  `discharge` varchar(250) DEFAULT NULL,
  `oedema` varchar(250) DEFAULT NULL,
  `haemoroids` varchar(250) DEFAULT NULL,
  `weight` varchar(250) NOT NULL,
  `height` varchar(11) NOT NULL,
  `date` datetime DEFAULT NULL,
  `general_condition` text NOT NULL,
  `finding_remark` varchar(250) NOT NULL,
  `pelvic_examination` text NOT NULL,
  `sp` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `visit_details_id` (`visit_details_id`),
  KEY `ipdid` (`ipdid`),
  KEY `index_bleeding` (`bleeding`),
  KEY `index_headache` (`headache`),
  KEY `index_pain` (`pain`),
  KEY `index_constipation` (`constipation`),
  KEY `index_urinary_symptoms` (`urinary_symptoms`),
  KEY `index_vomiting` (`vomiting`),
  KEY `index_cough` (`cough`),
  KEY `index_vaginal` (`vaginal`),
  KEY `index_discharge` (`discharge`),
  KEY `index_oedema` (`oedema`),
  KEY `index_haemoroids` (`haemoroids`),
  KEY `index_weight` (`weight`),
  KEY `index_height` (`height`),
  KEY `index_date` (`date`),
  CONSTRAINT `primary_examine_ibfk_1` FOREIGN KEY (`visit_details_id`) REFERENCES `visit_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `primary_examine_ibfk_2` FOREIGN KEY (`ipdid`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `primary_examine`
ALTER TABLE `primary_examine`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ipdid` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `visit_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bleeding` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `headache` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pain` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `constipation` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `urinary_symptoms` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `vomiting` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cough` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `vaginal` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `discharge` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `oedema` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `haemoroids` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `weight` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `height` varchar(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `general_condition` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `finding_remark` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pelvic_examination` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `sp` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `print_setting`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `print_setting` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `print_header` text NOT NULL,
  `print_footer` text NOT NULL,
  `setting_for` varchar(200) NOT NULL,
  `is_active` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `print_setting`
ALTER TABLE `print_setting`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `print_header` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `print_footer` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `setting_for` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `print_setting`
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'uploads/printing/1.jpg', '', 'opdpre', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'uploads/printing/2.jpg', '', 'opd', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('3', 'uploads/printing/3.jpg', '', 'ipdpres', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('4', 'uploads/printing/4.jpg', '', 'ipd', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('5', 'uploads/printing/5.jpg', '', 'bill', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('6', 'uploads/printing/6.jpg', '', 'pharmacy', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('7', 'uploads/printing/7.jpg', '', 'payslip', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('8', 'uploads/printing/8.jpg', '', 'paymentreceipt', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('9', 'uploads/printing/9.jpg', '', 'birth', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('10', 'uploads/printing/10.jpg', '', 'death', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('11', 'uploads/printing/11.jpg', '', 'pathology', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('12', 'uploads/printing/12.jpg', '', 'radiology', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('13', 'uploads/printing/13.jpg', '', 'ot', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('14', 'uploads/printing/14.jpg', '', 'bloodbank', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('15', 'uploads/printing/15.jpg', '', 'ambulance', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('16', 'uploads/printing/16.jpg', '', 'discharge_card', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('17', 'uploads/printing/17.jpg', '', 'obstetric_history', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('18', 'uploads/printing/18.jpg', '', 'opd_antenatal_finding', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('19', 'uploads/printing/19.jpg', '', 'ipd_antenatal_finding', 'yes', '2021-09-25 06:44:20', '2025-05-10 05:52:27');
INSERT IGNORE INTO `print_setting` (`id`, `print_header`, `print_footer`, `setting_for`, `is_active`, `created_at`, `updated_at`) VALUES ('20', 'uploads/printing/1788148757-15274288776a94fc15a5d9f!appoinment.png', '', 'appointment', 'yes', '2021-09-25 06:44:20', '2026-08-31 03:59:17');

-- --------------------------------------------------
-- Table structure for `purchase_return_basic`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `purchase_return_basic` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `supplier_bill_basic_id` int(11) NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `return_date` datetime NOT NULL,
  `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `reason` varchar(255) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `returned_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `supplier_bill_basic_id` (`supplier_bill_basic_id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `returned_by` (`returned_by`),
  CONSTRAINT `prb_bill_fk` FOREIGN KEY (`supplier_bill_basic_id`) REFERENCES `supplier_bill_basic` (`id`) ON DELETE CASCADE,
  CONSTRAINT `prb_staff_fk` FOREIGN KEY (`returned_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `prb_supplier_fk` FOREIGN KEY (`supplier_id`) REFERENCES `medicine_supplier` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `purchase_return_basic`
ALTER TABLE `purchase_return_basic`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `supplier_bill_basic_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `supplier_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `return_date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `total_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `reason` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `returned_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `purchase_return_detail`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `purchase_return_detail` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `purchase_return_basic_id` int(11) NOT NULL,
  `medicine_batch_details_id` int(11) NOT NULL,
  `pharmacy_id` int(11) DEFAULT NULL,
  `batch_no` varchar(100) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `purchase_price` decimal(10,2) DEFAULT 0.00,
  `amount` decimal(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `purchase_return_basic_id` (`purchase_return_basic_id`),
  KEY `medicine_batch_details_id` (`medicine_batch_details_id`),
  KEY `pharmacy_id` (`pharmacy_id`),
  CONSTRAINT `prd_batch_fk` FOREIGN KEY (`medicine_batch_details_id`) REFERENCES `medicine_batch_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `prd_medicine_fk` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacy` (`id`) ON DELETE CASCADE,
  CONSTRAINT `prd_return_fk` FOREIGN KEY (`purchase_return_basic_id`) REFERENCES `purchase_return_basic` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `purchase_return_detail`
ALTER TABLE `purchase_return_detail`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `purchase_return_basic_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `medicine_batch_details_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `batch_no` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `quantity` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `purchase_price` decimal(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `amount` decimal(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `qr_attendance_settings`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `qr_attendance_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `auto_attendance` tinyint(1) NOT NULL DEFAULT 1,
  `camera_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `scanner_enabled` tinyint(1) NOT NULL DEFAULT 1,
  `camera_facing_mode` varchar(20) NOT NULL DEFAULT 'environment',
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `qr_attendance_settings`
ALTER TABLE `qr_attendance_settings`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `auto_attendance` tinyint(1) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `camera_enabled` tinyint(1) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `scanner_enabled` tinyint(1) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `camera_facing_mode` varchar(20) NOT NULL DEFAULT 'environment',
  ADD COLUMN IF NOT EXISTS `updated_at` datetime DEFAULT NULL;

-- Bootstrap / configuration seed data for `qr_attendance_settings`
INSERT IGNORE INTO `qr_attendance_settings` (`id`, `auto_attendance`, `camera_enabled`, `scanner_enabled`, `camera_facing_mode`, `updated_at`) VALUES ('1', '1', '1', '0', 'environment', '2026-08-31 09:26:05');

-- --------------------------------------------------
-- Table structure for `radio`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `radio` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `test_name` varchar(255) DEFAULT NULL,
  `short_name` varchar(100) DEFAULT NULL,
  `test_type` varchar(100) DEFAULT NULL,
  `radiology_category_id` int(11) DEFAULT NULL,
  `sub_category` varchar(50) NOT NULL,
  `report_days` varchar(50) NOT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `charge_id` (`charge_id`),
  KEY `index_test_name` (`test_name`),
  KEY `index_short_name` (`short_name`),
  KEY `index_test_type` (`test_type`),
  CONSTRAINT `radio_ibfk_1` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `radio`
ALTER TABLE `radio`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `test_name` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `short_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `test_type` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `sub_category` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `report_days` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `radiology_billing`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `radiology_billing` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) DEFAULT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `ipd_prescription_basic_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `doctor_name` varchar(100) NOT NULL,
  `total` float(10,2) NOT NULL,
  `discount_percentage` float(10,2) NOT NULL,
  `discount` float(10,2) NOT NULL,
  `tax_percentage` float(10,2) NOT NULL,
  `tax` float(10,2) NOT NULL,
  `net_amount` float(10,2) NOT NULL,
  `transaction_id` int(11) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `organisation_id` int(11) DEFAULT NULL,
  `insurance_validity` date DEFAULT NULL,
  `insurance_id` varchar(250) DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(50) DEFAULT 'Paid',
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `doctor_id` (`doctor_id`),
  KEY `transaction_id` (`transaction_id`),
  KEY `generated_by` (`generated_by`),
  KEY `ipd_prescription_basic_id` (`ipd_prescription_basic_id`),
  KEY `index_date` (`date`),
  KEY `index_doctor_name` (`doctor_name`),
  KEY `index_total` (`total`),
  KEY `index_discount_percentage` (`discount_percentage`),
  KEY `index_discount` (`discount`),
  KEY `index_tax_percentage` (`tax_percentage`),
  KEY `index_tax` (`tax`),
  KEY `index_net_amount` (`net_amount`),
  KEY `index_transaction_id` (`transaction_id`),
  KEY `index_organisation_id` (`organisation_id`),
  KEY `index_insurance_validity` (`insurance_validity`),
  KEY `index_insurance_id` (`insurance_id`),
  CONSTRAINT `radiology_billing_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_billing_ibfk_2` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_billing_ibfk_3` FOREIGN KEY (`doctor_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_billing_ibfk_4` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_billing_ibfk_5` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE SET NULL,
  CONSTRAINT `radiology_billing_ibfk_6` FOREIGN KEY (`ipd_prescription_basic_id`) REFERENCES `ipd_prescription_basic` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_billing_ibfk_7` FOREIGN KEY (`organisation_id`) REFERENCES `organisation` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `radiology_billing`
ALTER TABLE `radiology_billing`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_prescription_basic_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `total` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `discount_percentage` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `discount` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `tax_percentage` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `tax` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `net_amount` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `transaction_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `organisation_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_validity` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `insurance_id` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `status` varchar(50) DEFAULT 'Paid';

-- --------------------------------------------------
-- Table structure for `radiology_parameter`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `radiology_parameter` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `parameter_name` varchar(100) NOT NULL,
  `test_value` varchar(100) NOT NULL,
  `reference_range` varchar(100) NOT NULL,
  `range_from` varchar(500) DEFAULT NULL,
  `range_to` varchar(500) DEFAULT NULL,
  `gender` varchar(100) NOT NULL,
  `unit` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_parameter_name` (`parameter_name`),
  KEY `index_test_value` (`test_value`),
  KEY `index_reference_range` (`reference_range`),
  KEY `index_range_from` (`range_from`),
  KEY `index_range_to` (`range_to`),
  KEY `index_gender` (`gender`),
  KEY `index_unit` (`unit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `radiology_parameter`
ALTER TABLE `radiology_parameter`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `parameter_name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `test_value` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `reference_range` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `range_from` varchar(500) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `range_to` varchar(500) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `gender` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `unit` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `radiology_parameterdetails`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `radiology_parameterdetails` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `radiology_id` int(11) DEFAULT NULL,
  `radiology_parameter_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `radiology_id` (`radiology_id`),
  KEY `radiology_parameter_id` (`radiology_parameter_id`),
  CONSTRAINT `radiology_parameterdetails_ibfk_1` FOREIGN KEY (`radiology_id`) REFERENCES `radio` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_parameterdetails_ibfk_2` FOREIGN KEY (`radiology_parameter_id`) REFERENCES `radiology_parameter` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `radiology_parameterdetails`
ALTER TABLE `radiology_parameterdetails`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_parameter_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `radiology_report`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `radiology_report` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `radiology_bill_id` int(11) DEFAULT NULL,
  `radiology_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `customer_type` varchar(50) DEFAULT NULL,
  `patient_name` varchar(100) DEFAULT NULL,
  `consultant_doctor` varchar(10) NOT NULL,
  `reporting_date` date DEFAULT NULL,
  `parameter_update` date DEFAULT NULL,
  `description` text DEFAULT NULL,
  `radiology_report` text DEFAULT NULL,
  `report_name` text DEFAULT NULL,
  `radiology_result` text DEFAULT NULL,
  `tax_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  `apply_charge` float(10,2) NOT NULL DEFAULT 0.00,
  `radiology_center` varchar(250) NOT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `collection_specialist` int(11) DEFAULT NULL,
  `collection_date` date DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_canceled` tinyint(1) NOT NULL DEFAULT 0,
  `canceled_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `radiology_id` (`radiology_id`),
  KEY `radiology_bill_id` (`radiology_bill_id`),
  KEY `patient_id` (`patient_id`),
  KEY `generated_by` (`generated_by`),
  KEY `collection_specialist` (`collection_specialist`),
  KEY `approved_by` (`approved_by`),
  KEY `index_customer_type` (`customer_type`),
  KEY `index_patient_name` (`patient_name`),
  KEY `index_consultant_doctor` (`consultant_doctor`),
  KEY `index_reporting_date` (`reporting_date`),
  KEY `index_parameter_update` (`parameter_update`),
  KEY `index_tax_percentage` (`tax_percentage`),
  KEY `index_apply_charge` (`apply_charge`),
  KEY `index_radiology_center` (`radiology_center`),
  CONSTRAINT `radiology_report_ibfk_1` FOREIGN KEY (`radiology_id`) REFERENCES `radio` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_report_ibfk_2` FOREIGN KEY (`radiology_bill_id`) REFERENCES `radiology_billing` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_report_ibfk_3` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_report_ibfk_4` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_report_ibfk_5` FOREIGN KEY (`collection_specialist`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_report_ibfk_6` FOREIGN KEY (`approved_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `radiology_report`
ALTER TABLE `radiology_report`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_bill_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `customer_type` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `consultant_doctor` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `reporting_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `parameter_update` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_report` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `report_name` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_result` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `tax_percentage` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `apply_charge` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `radiology_center` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `collection_specialist` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `collection_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `approved_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `is_canceled` tinyint(1) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `canceled_at` datetime DEFAULT NULL;

-- --------------------------------------------------
-- Table structure for `radiology_report_parameterdetails`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `radiology_report_parameterdetails` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `radiology_report_id` int(11) DEFAULT NULL,
  `radiology_parameterdetail_id` int(11) DEFAULT NULL,
  `radiology_report_value` varchar(200) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `radiology_report_id` (`radiology_report_id`),
  KEY `radiology_parameterdetail_id` (`radiology_parameterdetail_id`),
  CONSTRAINT `radiology_report_parameterdetails_ibfk_1` FOREIGN KEY (`radiology_report_id`) REFERENCES `radiology_report` (`id`) ON DELETE CASCADE,
  CONSTRAINT `radiology_report_parameterdetails_ibfk_2` FOREIGN KEY (`radiology_parameterdetail_id`) REFERENCES `radiology_parameterdetails` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `radiology_report_parameterdetails`
ALTER TABLE `radiology_report_parameterdetails`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_report_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_parameterdetail_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_report_value` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `read_notification`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `read_notification` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `notification_id` int(11) DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  CONSTRAINT `read_notification_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `read_notification`
ALTER TABLE `read_notification`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `notification_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `read_systemnotification`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `read_systemnotification` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `notification_id` int(11) DEFAULT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `is_active` varchar(10) NOT NULL,
  `date` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `notification_id` (`notification_id`),
  CONSTRAINT `read_systemnotification_ibfk_1` FOREIGN KEY (`notification_id`) REFERENCES `system_notification` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `read_systemnotification`
ALTER TABLE `read_systemnotification`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `notification_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `receiver_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `referral_category`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `referral_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `is_active` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `referral_category`
ALTER TABLE `referral_category`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `referral_category`
INSERT IGNORE INTO `referral_category` (`id`, `name`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'External Practitioners', '1', '2026-08-14 10:46:39', '2026-08-14 10:46:39');
INSERT IGNORE INTO `referral_category` (`id`, `name`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'Health Agents & Consultants', '1', '2026-08-14 10:46:39', '2026-08-14 10:46:39');
INSERT IGNORE INTO `referral_category` (`id`, `name`, `is_active`, `created_at`, `updated_at`) VALUES ('3', 'Diagnostic & Partner Clinics', '1', '2026-08-14 10:46:39', '2026-08-14 10:46:39');
INSERT IGNORE INTO `referral_category` (`id`, `name`, `is_active`, `created_at`, `updated_at`) VALUES ('4', 'Community Health NGOs', '1', '2026-08-14 10:46:39', '2026-08-14 10:46:39');

-- --------------------------------------------------
-- Table structure for `referral_commission`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `referral_commission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `referral_category_id` int(11) DEFAULT NULL,
  `referral_type_id` int(11) DEFAULT NULL,
  `commission` float DEFAULT NULL,
  `is_active` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `referral_category_id` (`referral_category_id`),
  KEY `referral_type_id` (`referral_type_id`),
  CONSTRAINT `referral_commission_ibfk_1` FOREIGN KEY (`referral_category_id`) REFERENCES `referral_category` (`id`) ON DELETE CASCADE,
  CONSTRAINT `referral_commission_ibfk_2` FOREIGN KEY (`referral_type_id`) REFERENCES `referral_type` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `referral_commission`
ALTER TABLE `referral_commission`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `referral_category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `referral_type_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `commission` float DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `referral_payment`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `referral_payment` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `referral_person_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `referral_type` int(11) DEFAULT NULL,
  `billing_id` int(11) NOT NULL,
  `bill_amount` float(10,2) DEFAULT 0.00,
  `percentage` float(10,2) DEFAULT 0.00,
  `amount` float(10,2) DEFAULT 0.00,
  `date` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(20) NOT NULL DEFAULT 'Unpaid',
  `paid_date` datetime DEFAULT NULL,
  `paid_by` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `referral_person_id` (`referral_person_id`),
  KEY `referral_type` (`referral_type`),
  KEY `index_bill_amount` (`bill_amount`),
  KEY `index_percentage` (`percentage`),
  KEY `index_amount` (`amount`),
  KEY `index_date` (`date`),
  CONSTRAINT `referral_payment_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `referral_payment_ibfk_2` FOREIGN KEY (`referral_person_id`) REFERENCES `referral_person` (`id`) ON DELETE CASCADE,
  CONSTRAINT `referral_payment_ibfk_3` FOREIGN KEY (`referral_type`) REFERENCES `referral_type` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `referral_payment`
ALTER TABLE `referral_payment`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `referral_person_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `referral_type` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `billing_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `bill_amount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `status` varchar(20) NOT NULL DEFAULT 'Unpaid',
  ADD COLUMN IF NOT EXISTS `paid_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `paid_by` int(11) DEFAULT NULL;

-- --------------------------------------------------
-- Table structure for `referral_person`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `referral_person` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `person_name` varchar(100) DEFAULT NULL,
  `person_phone` varchar(50) DEFAULT NULL,
  `standard_commission` float(10,2) NOT NULL DEFAULT 0.00,
  `address` varchar(100) DEFAULT NULL,
  `is_active` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `referral_category` (`category_id`),
  KEY `index_name` (`name`),
  KEY `index_contact` (`contact`),
  KEY `index_person_name` (`person_name`),
  KEY `index_person_phone` (`person_phone`),
  KEY `index_standard_commission` (`standard_commission`),
  CONSTRAINT `referral_person_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `referral_category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `referral_person`
ALTER TABLE `referral_person`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `category_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `contact` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `person_name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `person_phone` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `standard_commission` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `address` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `referral_person_commission`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `referral_person_commission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `referral_person_id` int(11) DEFAULT NULL,
  `referral_type_id` int(11) DEFAULT NULL,
  `commission` float(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `referral_person_id` (`referral_person_id`),
  KEY `referral_type_id` (`referral_type_id`),
  CONSTRAINT `referral_person_commission_ibfk_1` FOREIGN KEY (`referral_person_id`) REFERENCES `referral_person` (`id`) ON DELETE CASCADE,
  CONSTRAINT `referral_person_commission_ibfk_2` FOREIGN KEY (`referral_type_id`) REFERENCES `referral_type` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `referral_person_commission`
ALTER TABLE `referral_person_commission`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `referral_person_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `referral_type_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `commission` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `referral_type`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `referral_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `prefixes_type` varchar(100) NOT NULL,
  `is_active` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`),
  KEY `index_name` (`name`),
  KEY `index_prefixes_type` (`prefixes_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `referral_type`
ALTER TABLE `referral_type`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `prefixes_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `referral_type`
INSERT IGNORE INTO `referral_type` (`id`, `name`, `prefixes_type`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'opd', 'opd_no', '1', '2021-09-17 02:07:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `referral_type` (`id`, `name`, `prefixes_type`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'ipd', 'ipd_no', '1', '2021-09-17 02:07:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `referral_type` (`id`, `name`, `prefixes_type`, `is_active`, `created_at`, `updated_at`) VALUES ('3', 'pharmacy', 'pharmacy_billing', '1', '2021-09-17 02:07:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `referral_type` (`id`, `name`, `prefixes_type`, `is_active`, `created_at`, `updated_at`) VALUES ('4', 'pathology', 'pathology_billing', '1', '2021-09-17 02:07:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `referral_type` (`id`, `name`, `prefixes_type`, `is_active`, `created_at`, `updated_at`) VALUES ('5', 'radiology', 'radiology_billing', '1', '2021-09-17 02:07:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `referral_type` (`id`, `name`, `prefixes_type`, `is_active`, `created_at`, `updated_at`) VALUES ('6', 'blood_bank', 'blood_bank_billing', '1', '2021-09-17 02:07:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `referral_type` (`id`, `name`, `prefixes_type`, `is_active`, `created_at`, `updated_at`) VALUES ('7', 'ambulance', 'ambulance_call_billing', '1', '2021-09-17 02:07:51', '2025-05-10 05:52:28');

-- --------------------------------------------------
-- Table structure for `roles`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `is_active` int(11) DEFAULT 0,
  `is_system` int(11) NOT NULL DEFAULT 0,
  `is_superadmin` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `roles`
ALTER TABLE `roles`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `slug` varchar(150) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `is_system` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `is_superadmin` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `roles`
INSERT IGNORE INTO `roles` (`id`, `name`, `slug`, `is_active`, `is_system`, `is_superadmin`, `created_at`, `updated_at`) VALUES ('1', 'Admin', NULL, '0', '1', '0', '2018-12-25 06:19:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles` (`id`, `name`, `slug`, `is_active`, `is_system`, `is_superadmin`, `created_at`, `updated_at`) VALUES ('2', 'Accountant', NULL, '0', '1', '0', '2018-12-25 06:19:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles` (`id`, `name`, `slug`, `is_active`, `is_system`, `is_superadmin`, `created_at`, `updated_at`) VALUES ('3', 'Doctor', NULL, '0', '1', '0', '2018-07-21 05:07:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles` (`id`, `name`, `slug`, `is_active`, `is_system`, `is_superadmin`, `created_at`, `updated_at`) VALUES ('4', 'Pharmacist', NULL, '0', '1', '0', '2018-07-21 05:08:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles` (`id`, `name`, `slug`, `is_active`, `is_system`, `is_superadmin`, `created_at`, `updated_at`) VALUES ('5', 'Pathologist', NULL, '0', '1', '0', '2018-12-25 06:19:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles` (`id`, `name`, `slug`, `is_active`, `is_system`, `is_superadmin`, `created_at`, `updated_at`) VALUES ('6', 'Radiologist', NULL, '0', '1', '0', '2018-12-25 06:20:27', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles` (`id`, `name`, `slug`, `is_active`, `is_system`, `is_superadmin`, `created_at`, `updated_at`) VALUES ('7', 'Super Admin', NULL, '0', '1', '1', '2018-12-25 06:22:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles` (`id`, `name`, `slug`, `is_active`, `is_system`, `is_superadmin`, `created_at`, `updated_at`) VALUES ('8', 'Receptionist', NULL, '0', '1', '0', '2018-12-25 06:20:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles` (`id`, `name`, `slug`, `is_active`, `is_system`, `is_superadmin`, `created_at`, `updated_at`) VALUES ('9', 'Nurse', NULL, '0', '1', '0', '2020-12-23 01:58:58', '2025-05-10 05:52:28');

-- --------------------------------------------------
-- Table structure for `roles_permissions`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `roles_permissions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) DEFAULT NULL,
  `perm_cat_id` int(11) DEFAULT NULL,
  `can_view` int(11) DEFAULT NULL,
  `can_add` int(11) DEFAULT NULL,
  `can_edit` int(11) DEFAULT NULL,
  `can_delete` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_can_view` (`can_view`),
  KEY `index_can_add` (`can_add`),
  KEY `index_can_edit` (`can_edit`),
  KEY `index_can_delete` (`can_delete`),
  KEY `role_id` (`role_id`),
  KEY `perm_cat_id` (`perm_cat_id`),
  CONSTRAINT `roles_permissions_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `roles_permissions`
ALTER TABLE `roles_permissions`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `role_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `perm_cat_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `can_view` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `can_add` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `can_edit` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `can_delete` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `roles_permissions`
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1', '1', '346', '1', '0', '0', '0', '2021-09-15 02:19:21', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2', '1', '80', '1', '1', '1', '1', '2021-09-15 02:31:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('3', '1', '81', '1', '1', '1', '1', '2021-09-15 02:31:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('4', '1', '82', '1', '1', '1', '1', '2021-09-15 02:31:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('5', '1', '83', '1', '1', '1', '1', '2021-09-15 02:31:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('6', '1', '84', '1', '1', '1', '1', '2021-09-15 02:31:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('7', '1', '85', '1', '1', '1', '1', '2021-09-15 02:31:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('8', '1', '204', '1', '1', '1', '1', '2021-09-15 02:22:47', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('9', '1', '205', '1', '0', '0', '0', '2021-09-15 02:20:15', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('10', '1', '216', '1', '0', '0', '0', '2021-09-15 02:20:15', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('11', '1', '217', '1', '0', '0', '0', '2021-09-15 02:20:15', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('14', '1', '237', '1', '0', '0', '0', '2021-09-15 02:25:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('15', '1', '239', '1', '0', '0', '0', '2021-09-15 02:25:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('16', '1', '214', '1', '1', '1', '1', '2021-09-15 02:35:14', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('17', '1', '215', '1', '1', '1', '1', '2021-09-15 02:35:14', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('18', '1', '240', '1', '0', '1', '0', '2021-09-15 02:35:14', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('19', '1', '242', '1', '0', '1', '0', '2021-09-15 02:35:14', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('36', '1', '48', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('37', '1', '89', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('38', '1', '91', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('39', '1', '178', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('40', '1', '179', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('41', '1', '180', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('42', '1', '181', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('43', '1', '182', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('44', '1', '183', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('45', '1', '184', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('46', '1', '185', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('47', '1', '187', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('48', '1', '188', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('49', '1', '189', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('50', '1', '206', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('51', '1', '207', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('52', '1', '208', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('53', '1', '209', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('54', '1', '210', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('55', '1', '211', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('56', '1', '212', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('57', '1', '213', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('58', '1', '250', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('59', '1', '251', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('60', '1', '253', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('61', '1', '254', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('62', '1', '255', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('63', '1', '256', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('64', '1', '258', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('65', '1', '259', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('66', '1', '265', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('67', '1', '266', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('68', '1', '271', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('69', '1', '272', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('70', '1', '349', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('71', '1', '350', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('72', '1', '351', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('73', '1', '352', '1', '0', '0', '0', '2021-09-15 18:37:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('78', '1', '12', '1', '1', '1', '1', '2021-09-17 21:55:07', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('79', '1', '13', '1', '1', '1', '1', '2021-09-17 21:55:07', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('81', '1', '134', '1', '1', '1', '1', '2021-10-07 04:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('84', '1', '192', '1', '0', '1', '0', '2021-10-07 04:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('105', '1', '140', '1', '1', '1', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('106', '1', '142', '1', '1', '1', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('114', '1', '300', '1', '1', '1', '1', '2021-09-16 22:16:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('117', '1', '309', '1', '0', '1', '0', '2021-09-16 22:16:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('119', '1', '322', '1', '1', '1', '1', '2021-09-16 22:16:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('125', '1', '170', '1', '1', '1', '1', '2021-09-17 19:38:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('127', '1', '201', '1', '0', '1', '0', '2021-09-15 23:45:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('131', '1', '227', '1', '1', '1', '1', '2021-09-17 19:10:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('132', '1', '291', '1', '1', '1', '1', '2021-09-17 19:10:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('133', '1', '292', '1', '1', '1', '1', '2021-09-17 19:10:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('142', '1', '317', '1', '1', '0', '1', '2021-09-15 20:15:33', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('143', '1', '269', '1', '1', '0', '1', '2021-09-15 20:16:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('144', '1', '270', '1', '1', '0', '1', '2021-09-15 20:16:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('149', '1', '54', '1', '0', '1', '0', '2021-10-07 00:37:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('150', '1', '56', '1', '0', '1', '0', '2021-10-07 00:37:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('151', '1', '57', '1', '0', '1', '0', '2021-09-15 20:53:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('152', '1', '58', '1', '0', '1', '0', '2021-09-15 20:53:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('153', '1', '59', '1', '0', '1', '0', '2021-09-15 20:53:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('154', '1', '60', '1', '0', '1', '0', '2021-09-15 20:53:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('155', '1', '126', '1', '0', '0', '0', '2021-09-15 20:53:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('156', '1', '130', '1', '1', '0', '1', '2021-09-15 20:53:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('157', '1', '131', '1', '0', '0', '0', '2021-09-15 20:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('158', '1', '267', '1', '1', '1', '1', '2021-09-15 20:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('159', '1', '274', '1', '0', '0', '0', '2021-09-15 20:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('160', '1', '279', '1', '1', '1', '1', '2021-09-15 20:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('161', '1', '287', '1', '0', '1', '0', '2021-09-15 20:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('162', '1', '288', '1', '0', '1', '0', '2021-09-15 20:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('163', '1', '348', '1', '0', '1', '0', '2021-09-15 20:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('164', '1', '61', '1', '1', '0', '1', '2021-10-07 04:57:12', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('165', '1', '62', '1', '1', '0', '1', '2021-10-07 04:57:12', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('166', '1', '63', '1', '1', '0', '1', '2021-10-07 04:57:12', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('167', '1', '64', '1', '1', '1', '1', '2021-10-07 04:57:12', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('168', '1', '65', '1', '1', '1', '1', '2021-10-07 04:57:12', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('169', '1', '66', '1', '1', '1', '1', '2021-10-07 04:57:12', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('170', '1', '67', '1', '1', '1', '1', '2021-10-07 04:57:12', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('171', '1', '43', '1', '1', '1', '1', '2021-09-15 21:54:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('172', '1', '44', '1', '0', '0', '0', '2021-09-15 21:53:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('175', '1', '283', '1', '1', '1', '1', '2021-09-17 22:22:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('176', '1', '284', '1', '1', '1', '1', '2021-09-17 22:22:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('177', '1', '285', '1', '1', '1', '1', '2021-09-17 22:22:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('178', '1', '286', '1', '1', '1', '1', '2021-09-17 22:22:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('181', '1', '146', '1', '1', '1', '1', '2021-09-17 02:03:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('182', '1', '148', '1', '1', '1', '1', '2021-09-17 02:03:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('184', '1', '86', '1', '1', '1', '1', '2021-09-17 23:02:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('192', '1', '127', '1', '0', '0', '0', '2021-09-16 00:46:49', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('193', '1', '118', '1', '0', '0', '0', '2021-09-16 00:59:08', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('194', '1', '152', '1', '1', '1', '1', '2021-09-16 23:30:15', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('195', '1', '153', '1', '1', '1', '1', '2021-09-16 19:14:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('197', '1', '354', '1', '0', '1', '0', '2021-09-17 19:42:16', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('199', '1', '261', '1', '1', '1', '1', '2021-09-17 19:42:16', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('200', '1', '262', '1', '1', '1', '1', '2021-09-17 19:42:16', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('201', '1', '315', '1', '1', '0', '1', '2021-09-17 19:42:16', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('202', '1', '244', '1', '0', '1', '0', '2021-09-16 20:29:17', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('221', '1', '138', '1', '1', '1', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('222', '1', '139', '1', '1', '1', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('223', '1', '143', '1', '1', '1', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('224', '1', '144', '1', '1', '0', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('226', '1', '197', '1', '0', '1', '0', '2021-09-17 02:01:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('228', '1', '248', '1', '0', '1', '0', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('229', '1', '301', '1', '0', '0', '0', '2021-09-16 22:16:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('230', '1', '308', '1', '0', '0', '0', '2021-09-16 22:16:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('236', '1', '149', '1', '1', '1', '1', '2021-10-22 00:28:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('237', '1', '175', '1', '1', '1', '1', '2021-10-22 00:28:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('238', '1', '243', '1', '0', '1', '0', '2021-10-22 00:28:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('239', '1', '257', '1', '1', '1', '1', '2021-10-22 00:28:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('243', '1', '314', '1', '1', '0', '1', '2021-10-22 00:28:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('245', '1', '310', '1', '0', '0', '0', '2021-09-16 22:29:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('247', '1', '355', '1', '0', '1', '0', '2021-10-22 00:28:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('248', '1', '260', '1', '1', '1', '1', '2021-10-22 00:28:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('249', '1', '263', '1', '1', '1', '1', '2021-10-22 00:28:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('250', '1', '312', '1', '0', '1', '0', '2021-10-22 00:28:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('254', '1', '135', '1', '1', '1', '1', '2021-10-07 04:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('255', '1', '137', '1', '1', '1', '1', '2021-10-07 04:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('257', '1', '219', '1', '0', '0', '0', '2021-09-17 01:09:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('258', '1', '221', '1', '1', '1', '1', '2021-09-18 00:55:57', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('259', '1', '222', '1', '1', '0', '1', '2021-09-17 01:13:33', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('260', '1', '299', '1', '1', '1', '1', '2021-09-17 01:14:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('261', '1', '303', '1', '1', '1', '1', '2021-09-17 01:17:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('262', '1', '304', '1', '0', '0', '0', '2021-09-17 01:21:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('263', '1', '305', '1', '0', '1', '0', '2021-09-17 01:22:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('264', '1', '306', '1', '0', '0', '0', '2021-09-17 01:22:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('265', '1', '307', '1', '0', '0', '0', '2021-09-17 01:23:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('266', '1', '319', '1', '1', '1', '1', '2021-10-07 05:01:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('274', '1', '220', '1', '1', '1', '1', '2021-09-17 02:02:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('275', '1', '326', '1', '1', '1', '1', '2021-09-17 18:09:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('276', '1', '200', '1', '1', '0', '1', '2021-09-17 18:59:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('277', '1', '225', '1', '1', '1', '1', '2021-09-17 19:10:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('278', '1', '226', '1', '1', '1', '1', '2021-09-17 19:10:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('279', '1', '224', '1', '0', '0', '0', '2021-09-17 19:38:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('280', '1', '313', '1', '1', '0', '1', '2021-09-17 19:39:06', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('281', '1', '171', '1', '1', '1', '1', '2021-09-17 19:46:07', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('282', '1', '353', '1', '0', '1', '0', '2021-09-17 19:46:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('283', '1', '168', '1', '1', '1', '1', '2021-09-17 20:14:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('284', '1', '169', '1', '1', '1', '1', '2021-09-17 20:16:16', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('285', '1', '311', '1', '1', '1', '1', '2021-09-17 20:24:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('286', '1', '246', '1', '1', '1', '1', '2021-09-17 20:26:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('287', '1', '202', '1', '1', '0', '1', '2021-09-17 20:30:46', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('288', '1', '293', '1', '1', '1', '1', '2021-09-17 20:30:46', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('289', '1', '302', '1', '1', '0', '1', '2021-09-17 20:30:46', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('290', '1', '173', '1', '1', '1', '1', '2021-09-17 20:36:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('291', '1', '347', '1', '0', '1', '1', '2021-09-17 20:36:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('292', '1', '273', '1', '0', '1', '0', '2021-09-17 21:43:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('293', '1', '9', '1', '1', '1', '1', '2021-09-17 21:47:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('294', '1', '10', '1', '1', '1', '1', '2021-09-17 21:47:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('295', '1', '176', '1', '1', '1', '1', '2021-09-20 23:45:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('296', '1', '102', '1', '1', '1', '1', '2021-10-07 05:04:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('297', '1', '31', '1', '1', '0', '1', '2021-10-07 00:40:13', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('298', '1', '32', '1', '1', '1', '1', '2021-09-17 22:47:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('299', '1', '33', '1', '1', '1', '1', '2021-09-17 22:47:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('300', '1', '34', '1', '1', '1', '1', '2021-09-17 22:47:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('301', '1', '35', '1', '1', '1', '1', '2021-09-17 22:47:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('302', '1', '104', '1', '1', '1', '1', '2021-09-17 22:47:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('303', '1', '87', '1', '0', '0', '0', '2021-09-17 23:01:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('304', '1', '88', '1', '1', '1', '0', '2021-09-17 23:33:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('305', '1', '90', '1', '1', '0', '1', '2021-09-17 23:34:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('306', '1', '108', '1', '1', '1', '1', '2021-09-17 23:37:46', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('307', '1', '109', '1', '1', '0', '1', '2021-09-17 23:39:39', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('308', '1', '110', '1', '1', '1', '1', '2021-10-07 04:56:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('309', '1', '111', '1', '1', '1', '1', '2021-10-07 04:56:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('310', '1', '112', '1', '1', '1', '1', '2021-10-07 04:56:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('311', '1', '249', '1', '1', '1', '1', '2021-10-07 04:56:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('313', '1', '203', '1', '1', '1', '1', '2021-09-17 23:08:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('314', '1', '264', '1', '1', '0', '1', '2021-09-17 23:08:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('315', '1', '289', '1', '1', '1', '1', '2021-09-17 23:08:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('316', '1', '290', '1', '1', '1', '1', '2021-09-17 23:08:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('317', '1', '165', '1', '1', '1', '1', '2021-09-17 23:23:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('318', '1', '166', '1', '1', '1', '1', '2021-09-17 23:23:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('319', '1', '247', '1', '1', '1', '1', '2021-09-17 23:23:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('320', '1', '318', '1', '1', '0', '1', '2021-09-17 23:23:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('324', '2', '237', '1', '0', '0', '0', '2021-09-18 01:01:56', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('327', '2', '135', '1', '1', '1', '0', '2021-10-07 01:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('334', '2', '221', '1', '1', '1', '1', '2021-09-18 01:25:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('335', '2', '222', '1', '1', '0', '1', '2021-09-18 01:26:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('336', '2', '299', '1', '0', '0', '0', '2021-10-07 01:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('337', '2', '303', '1', '0', '0', '0', '2021-10-07 01:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('339', '2', '305', '1', '0', '1', '0', '2021-09-18 01:38:56', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('341', '2', '307', '1', '0', '0', '0', '2021-09-18 01:43:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('343', '2', '320', '1', '0', '0', '0', '2021-09-18 01:44:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('346', '2', '138', '1', '1', '1', '0', '2021-10-07 01:02:47', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('350', '2', '143', '1', '1', '1', '1', '2021-09-19 23:54:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('351', '2', '144', '1', '1', '0', '1', '2021-09-19 23:54:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('354', '2', '329', '1', '0', '0', '0', '2021-09-18 02:23:47', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('356', '2', '326', '1', '0', '0', '0', '2021-10-07 05:33:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('357', '3', '132', '1', '1', '1', '1', '2021-09-21 20:39:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('358', '3', '134', '1', '1', '1', '1', '2021-09-19 19:30:16', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('362', '3', '135', '1', '1', '1', '1', '2021-09-19 19:45:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('363', '3', '137', '1', '1', '1', '1', '2021-09-19 19:45:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('364', '3', '192', '1', '0', '1', '0', '2021-09-19 19:46:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('372', '1', '295', '1', '0', '1', '0', '2021-10-07 04:56:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('373', '3', '218', '1', '0', '0', '0', '2021-09-19 21:47:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('374', '3', '219', '1', '0', '0', '0', '2021-09-19 21:48:21', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('375', '3', '221', '1', '1', '1', '1', '2021-09-19 21:48:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('376', '3', '222', '1', '1', '0', '1', '2021-09-19 21:51:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('377', '3', '299', '1', '1', '1', '1', '2021-09-19 21:53:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('378', '3', '303', '1', '1', '1', '1', '2021-09-19 22:05:35', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('379', '2', '139', '1', '1', '1', '0', '2021-10-07 01:02:47', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('380', '3', '304', '1', '0', '0', '0', '2021-09-19 22:21:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('382', '3', '305', '1', '0', '1', '0', '2021-09-19 22:23:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('384', '2', '198', '1', '0', '0', '0', '2021-09-19 22:24:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('386', '2', '300', '1', '1', '1', '1', '2021-09-19 23:54:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('387', '2', '301', '1', '0', '0', '0', '2021-09-19 22:24:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('388', '2', '308', '1', '0', '0', '0', '2021-09-19 22:24:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('389', '2', '309', '1', '0', '0', '0', '2021-09-19 22:24:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('391', '2', '323', '1', '1', '1', '1', '2021-09-19 23:54:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('392', '2', '324', '1', '1', '1', '1', '2021-09-19 23:54:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('393', '2', '325', '1', '1', '1', '1', '2021-09-19 23:54:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('394', '3', '306', '1', '0', '0', '0', '2021-09-19 22:24:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('395', '3', '307', '1', '0', '0', '0', '2021-09-19 22:26:27', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('396', '3', '319', '1', '1', '1', '1', '2021-09-19 22:27:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('397', '3', '320', '1', '0', '0', '0', '2021-09-19 22:38:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('398', '3', '321', '1', '0', '0', '0', '2021-09-19 22:46:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('399', '3', '138', '1', '1', '1', '1', '2021-09-19 22:47:05', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('400', '3', '139', '1', '1', '1', '1', '2021-09-19 22:50:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('401', '3', '140', '1', '1', '1', '1', '2021-09-19 22:51:13', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('402', '3', '142', '1', '1', '1', '1', '2021-09-19 22:51:13', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('403', '3', '143', '1', '1', '1', '1', '2021-09-19 22:51:13', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('404', '3', '144', '1', '1', '0', '1', '2021-09-19 22:52:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('405', '3', '196', '1', '1', '1', '1', '2021-09-19 22:56:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('406', '3', '197', '1', '0', '1', '0', '2021-09-19 22:57:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('407', '3', '198', '1', '0', '0', '0', '2021-09-19 22:57:21', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('408', '3', '220', '1', '1', '1', '1', '2021-09-19 22:57:21', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('409', '3', '248', '1', '0', '1', '0', '2021-09-19 22:58:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('410', '3', '300', '1', '1', '1', '1', '2021-09-19 22:58:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('411', '3', '301', '1', '0', '0', '0', '2021-09-19 22:59:15', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('412', '3', '308', '1', '0', '0', '0', '2021-09-19 22:59:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('413', '3', '309', '1', '0', '1', '0', '2021-09-19 23:00:17', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('414', '3', '310', '1', '0', '0', '0', '2021-09-19 23:00:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('415', '3', '322', '1', '1', '1', '1', '2021-09-19 23:01:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('416', '3', '323', '1', '1', '1', '1', '2021-09-19 23:02:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('417', '3', '324', '1', '1', '1', '1', '2021-09-19 23:02:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('418', '3', '325', '1', '1', '1', '1', '2021-09-19 23:02:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('419', '3', '326', '1', '1', '1', '1', '2021-09-19 23:03:57', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('420', '3', '327', '1', '0', '0', '0', '2021-09-19 23:10:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('421', '3', '329', '1', '0', '0', '0', '2021-09-19 23:10:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('422', '3', '146', '1', '0', '0', '0', '2021-09-21 21:58:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('424', '2', '327', '1', '0', '0', '0', '2021-09-19 23:14:27', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('425', '3', '236', '1', '1', '1', '1', '2021-10-07 02:00:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('433', '3', '226', '1', '0', '0', '0', '2021-09-20 19:02:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('435', '3', '291', '1', '0', '0', '0', '2021-09-20 19:02:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('436', '3', '292', '1', '0', '0', '0', '2021-09-20 19:02:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('438', '3', '149', '1', '0', '0', '0', '2021-10-07 01:50:27', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('444', '3', '312', '1', '0', '0', '0', '2021-10-07 01:50:27', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('447', '2', '149', '1', '0', '0', '0', '2021-10-07 01:17:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('453', '2', '312', '1', '0', '1', '0', '2021-09-20 00:04:18', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('454', '2', '314', '1', '1', '0', '1', '2021-09-22 19:32:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('455', '2', '355', '1', '0', '1', '0', '2021-09-20 00:04:18', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('456', '3', '152', '1', '0', '0', '0', '2021-10-07 01:50:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('463', '3', '353', '1', '0', '0', '0', '2021-10-07 01:50:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('465', '2', '152', '1', '0', '0', '0', '2021-10-07 01:21:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('466', '2', '153', '1', '0', '0', '0', '2021-10-07 01:22:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('472', '2', '353', '1', '0', '1', '0', '2021-09-20 00:34:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('474', '3', '168', '1', '0', '0', '0', '2021-10-07 01:56:13', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('475', '2', '146', '1', '0', '0', '0', '2021-10-07 01:12:21', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('476', '2', '148', '1', '0', '0', '0', '2021-10-07 01:12:21', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('478', '2', '200', '1', '0', '0', '0', '2021-10-07 01:14:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('481', '2', '225', '1', '0', '0', '0', '2021-10-07 01:14:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('484', '2', '291', '1', '1', '0', '0', '2021-10-07 05:33:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('485', '2', '292', '1', '1', '0', '0', '2021-10-07 05:33:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('486', '2', '313', '1', '1', '0', '0', '2021-10-07 05:33:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('495', '3', '270', '1', '1', '0', '1', '2021-09-20 01:25:18', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('496', '2', '168', '1', '0', '0', '0', '2021-10-07 01:24:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('498', '2', '202', '1', '0', '0', '0', '2021-10-07 01:24:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('500', '2', '293', '1', '0', '0', '0', '2021-10-07 01:25:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('501', '2', '302', '1', '0', '0', '0', '2021-10-07 01:25:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('502', '2', '311', '1', '0', '0', '0', '2021-10-07 01:25:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('503', '2', '317', '1', '1', '0', '1', '2021-09-21 02:02:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('504', '3', '102', '1', '1', '1', '1', '2021-09-20 01:26:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('506', '3', '118', '1', '0', '0', '0', '2021-09-20 01:29:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('519', '3', '173', '1', '0', '0', '0', '2021-10-07 01:56:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('520', '3', '347', '1', '0', '0', '0', '2021-10-07 01:56:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('527', '3', '176', '1', '0', '0', '0', '2021-10-07 02:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('530', '3', '289', '1', '0', '0', '0', '2021-10-07 02:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('531', '3', '290', '1', '0', '0', '0', '2021-10-07 02:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('533', '3', '330', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('534', '3', '331', '1', '0', '0', '0', '2021-10-07 05:42:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('535', '3', '332', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('536', '3', '333', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('537', '3', '334', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('538', '3', '335', '1', '0', '0', '0', '2021-10-07 02:00:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('539', '3', '336', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('540', '3', '337', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('541', '3', '338', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('542', '3', '339', '1', '0', '0', '0', '2021-10-07 02:00:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('543', '3', '340', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('544', '3', '341', '1', '0', '0', '0', '2021-09-21 02:32:35', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('545', '3', '342', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('546', '3', '343', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('547', '3', '344', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('548', '3', '345', '1', '0', '0', '0', '2021-09-20 01:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('550', '3', '166', '1', '0', '0', '0', '2021-09-21 01:50:56', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('565', '3', '204', '1', '1', '1', '1', '2021-09-20 18:43:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('566', '3', '205', '1', '0', '0', '0', '2021-09-20 02:08:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('567', '3', '216', '1', '0', '0', '0', '2021-09-20 02:08:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('568', '3', '217', '1', '0', '0', '0', '2021-09-20 02:08:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('573', '3', '214', '1', '1', '1', '1', '2021-09-20 02:18:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('574', '3', '215', '1', '1', '1', '1', '2021-09-20 02:18:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('577', '3', '294', '1', '1', '1', '1', '2021-10-07 05:43:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('578', '3', '295', '1', '0', '1', '0', '2021-09-20 23:39:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('579', '3', '296', '1', '1', '1', '1', '2021-09-20 23:39:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('580', '3', '297', '1', '0', '0', '0', '2021-10-07 05:43:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('581', '3', '298', '1', '0', '0', '0', '2021-10-07 05:43:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('584', '2', '165', '1', '0', '0', '0', '2021-10-07 05:35:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('585', '2', '166', '1', '0', '0', '0', '2021-10-07 01:35:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('594', '2', '204', '1', '1', '1', '1', '2021-09-20 18:35:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('596', '2', '216', '1', '0', '0', '0', '2021-09-20 18:14:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('597', '2', '217', '1', '0', '0', '0', '2021-09-20 18:14:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('607', '2', '294', '1', '1', '1', '1', '2021-09-20 20:46:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('608', '2', '295', '1', '0', '1', '0', '2021-09-20 19:50:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('609', '2', '296', '1', '1', '1', '1', '2021-09-20 20:46:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('610', '2', '297', '1', '0', '1', '0', '2021-09-20 19:50:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('611', '2', '298', '1', '0', '1', '0', '2021-09-20 19:50:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('612', '2', '102', '1', '1', '1', '1', '2021-10-07 01:46:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('614', '2', '304', '1', '0', '0', '0', '2021-09-20 20:11:46', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('619', '3', '302', '1', '0', '0', '0', '2021-10-07 01:56:13', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('620', '3', '311', '1', '0', '0', '0', '2021-10-07 01:56:13', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('624', '3', '269', '1', '1', '0', '1', '2021-09-20 20:50:56', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('626', '2', '176', '1', '1', '1', '1', '2021-09-20 20:55:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('627', '2', '203', '1', '1', '1', '1', '2021-09-20 20:55:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('629', '2', '289', '1', '1', '1', '1', '2021-09-20 20:55:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('630', '2', '290', '1', '1', '1', '1', '2021-09-20 20:55:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('631', '2', '9', '1', '1', '1', '1', '2021-10-07 01:27:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('632', '2', '10', '1', '1', '1', '1', '2021-10-07 01:27:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('633', '2', '12', '1', '1', '1', '1', '2021-09-20 21:09:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('634', '2', '13', '1', '1', '1', '1', '2021-09-22 19:19:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('639', '2', '330', '1', '0', '0', '0', '2021-09-20 22:27:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('640', '2', '331', '1', '1', '0', '0', '2021-09-20 22:53:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('641', '2', '332', '1', '0', '0', '0', '2021-09-20 22:27:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('642', '2', '333', '1', '1', '0', '0', '2021-09-20 22:53:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('643', '2', '334', '1', '0', '0', '0', '2021-09-20 22:27:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('644', '2', '335', '1', '1', '0', '0', '2021-09-21 01:52:27', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('646', '2', '337', '1', '1', '0', '0', '2021-09-21 19:15:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('647', '2', '338', '1', '0', '0', '0', '2021-09-20 22:27:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('648', '2', '339', '1', '1', '0', '0', '2021-09-21 00:38:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('649', '2', '340', '1', '0', '0', '0', '2021-09-20 22:27:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('650', '2', '341', '1', '1', '0', '0', '2021-09-22 19:19:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('651', '2', '342', '1', '0', '0', '0', '2021-09-20 22:27:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('652', '2', '343', '1', '1', '0', '0', '2021-09-22 19:19:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('653', '2', '344', '1', '0', '0', '0', '2021-09-20 22:27:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('654', '2', '345', '1', '0', '0', '0', '2021-09-20 22:27:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('655', '2', '48', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('658', '2', '178', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('659', '2', '179', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('660', '2', '180', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('661', '2', '181', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('662', '2', '182', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('667', '2', '188', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('668', '2', '189', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('669', '2', '206', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('670', '2', '207', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('671', '2', '208', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('672', '2', '209', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('673', '2', '210', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('675', '2', '212', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('676', '2', '213', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('677', '2', '250', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('678', '2', '251', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('679', '2', '253', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('680', '2', '254', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('681', '2', '255', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('687', '2', '271', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('688', '2', '272', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('689', '2', '349', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('690', '2', '350', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('691', '2', '351', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('692', '2', '352', '1', '0', '0', '0', '2021-09-20 23:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('693', '3', '86', '1', '0', '0', '0', '2021-10-07 02:07:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('695', '2', '43', '1', '1', '1', '1', '2021-09-21 00:07:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('696', '2', '44', '1', '0', '0', '0', '2021-09-20 23:59:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('700', '3', '109', '1', '1', '0', '1', '2021-10-07 02:07:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('703', '2', '27', '1', '1', '0', '1', '2021-09-21 00:22:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('706', '2', '31', '1', '1', '0', '1', '2021-09-21 00:38:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('707', '2', '32', '1', '1', '1', '1', '2021-09-21 00:38:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('708', '2', '33', '1', '1', '1', '1', '2021-09-21 00:38:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('709', '2', '34', '1', '1', '1', '1', '2021-09-21 00:38:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('710', '2', '35', '1', '1', '1', '1', '2021-09-21 00:38:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('711', '2', '104', '1', '1', '1', '1', '2021-09-21 00:38:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('712', '2', '315', '1', '1', '0', '1', '2021-09-22 19:34:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('726', '3', '43', '1', '1', '1', '1', '2021-09-21 01:03:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('727', '3', '44', '1', '0', '0', '0', '2021-09-21 01:03:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('728', '3', '27', '1', '1', '0', '1', '2021-09-21 01:12:55', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('735', '3', '165', '1', '0', '0', '0', '2021-10-07 02:02:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('750', '3', '267', '1', '1', '1', '1', '2021-09-21 01:47:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('751', '3', '274', '1', '0', '0', '0', '2021-09-21 01:45:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('752', '3', '279', '1', '1', '1', '1', '2021-09-21 01:47:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('757', '2', '86', '1', '1', '1', '1', '2021-09-21 20:06:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('764', '2', '283', '1', '1', '1', '1', '2021-09-22 01:07:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('765', '2', '284', '1', '1', '1', '1', '2021-09-22 01:07:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('766', '2', '285', '1', '1', '1', '1', '2021-09-22 01:07:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('767', '2', '286', '1', '1', '1', '1', '2021-09-22 01:07:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('768', '3', '48', '1', '0', '0', '0', '2021-09-21 02:12:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('771', '3', '178', '1', '0', '0', '0', '2021-09-21 02:12:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('775', '3', '182', '1', '0', '0', '0', '2021-09-21 02:12:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('801', '3', '272', '1', '0', '0', '0', '2021-09-21 02:12:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('806', '2', '88', '1', '0', '0', '0', '2021-10-07 05:36:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('807', '2', '90', '1', '0', '0', '0', '2021-10-07 05:36:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('809', '2', '109', '1', '1', '0', '1', '2021-09-27 06:57:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('814', '2', '249', '1', '1', '1', '1', '2021-09-22 01:43:04', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('816', '2', '310', '1', '0', '0', '0', '2021-09-21 18:00:40', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('817', '2', '129', '0', '1', '0', '1', '2021-09-22 01:43:04', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('819', '1', '362', '1', '0', '0', '0', '2021-09-21 18:50:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('820', '1', '363', '1', '1', '1', '1', '2021-09-21 19:07:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('821', '1', '364', '1', '0', '0', '0', '2021-09-21 18:59:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('822', '1', '365', '1', '1', '1', '1', '2021-09-21 19:03:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('823', '1', '366', '1', '0', '0', '0', '2021-09-21 18:59:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('826', '2', '132', '1', '1', '1', '0', '2021-10-07 01:01:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('849', '2', '319', '1', '0', '0', '0', '2021-10-07 05:31:49', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('870', '3', '368', '1', '0', '0', '0', '2021-09-21 20:33:40', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('924', '8', '152', '1', '0', '0', '0', '2021-10-07 04:04:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('927', '4', '270', '1', '0', '0', '0', '2021-10-07 02:27:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('948', '4', '334', '1', '0', '0', '0', '2021-09-21 23:56:07', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('949', '4', '335', '1', '1', '0', '0', '2021-09-30 06:47:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('962', '4', '176', '1', '1', '1', '1', '2021-10-07 05:52:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('963', '4', '203', '1', '1', '1', '1', '2021-10-07 05:52:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('965', '4', '289', '1', '1', '1', '1', '2021-09-30 07:32:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('966', '4', '290', '1', '1', '1', '1', '2021-09-30 07:32:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('983', '4', '216', '1', '0', '0', '0', '2021-09-22 00:25:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('984', '4', '217', '1', '0', '0', '0', '2021-09-22 00:34:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('990', '4', '86', '1', '0', '0', '0', '2021-10-07 02:37:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('995', '4', '109', '1', '1', '0', '1', '2021-10-01 00:27:47', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1001', '2', '118', '1', '0', '0', '0', '2021-09-22 00:55:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1016', '4', '43', '1', '1', '1', '1', '2021-09-22 01:04:08', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1017', '4', '44', '1', '0', '0', '0', '2021-09-22 01:04:08', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1018', '4', '27', '1', '1', '0', '1', '2021-09-22 01:12:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1060', '4', '179', '1', '0', '0', '0', '2021-09-22 01:51:01', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1099', '2', '336', '1', '0', '0', '0', '2021-09-22 19:19:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1119', '1', '367', '1', '1', '1', '1', '2021-10-07 05:04:40', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1134', '9', '102', '1', '1', '1', '1', '2021-09-22 20:44:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1136', '9', '132', '1', '0', '0', '0', '2021-10-07 04:18:18', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1137', '9', '134', '1', '0', '0', '0', '2021-10-07 04:18:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1138', '9', '135', '1', '0', '0', '0', '2021-10-07 04:18:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1141', '9', '218', '1', '0', '0', '0', '2021-09-22 20:46:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1142', '9', '219', '1', '0', '0', '0', '2021-09-22 20:46:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1145', '9', '299', '1', '1', '1', '1', '2021-09-22 22:31:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1146', '9', '303', '1', '0', '0', '0', '2021-10-07 04:24:16', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1147', '9', '304', '1', '0', '0', '0', '2021-09-22 20:46:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1148', '9', '305', '1', '0', '0', '0', '2021-10-07 04:25:46', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1150', '9', '307', '1', '0', '0', '0', '2021-09-22 20:46:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1151', '9', '319', '1', '0', '0', '0', '2021-10-07 04:25:46', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1165', '5', '308', '1', '0', '0', '0', '2021-09-22 20:57:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1175', '5', '329', '1', '0', '0', '0', '2021-09-22 22:14:39', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1188', '1', '53', '1', '1', '0', '0', '2021-09-22 23:24:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1189', '5', '149', '1', '1', '1', '1', '2021-09-22 22:40:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1190', '5', '175', '1', '1', '1', '1', '2021-09-22 22:59:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1191', '5', '243', '1', '0', '1', '0', '2021-09-22 22:59:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1193', '5', '260', '1', '1', '1', '1', '2021-09-22 22:59:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1194', '5', '263', '1', '1', '1', '1', '2021-09-22 22:59:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1195', '5', '312', '1', '0', '1', '0', '2021-09-22 22:59:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1196', '5', '314', '1', '1', '0', '1', '2021-09-22 22:59:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1197', '5', '355', '1', '0', '1', '0', '2021-09-22 22:59:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1204', '9', '138', '1', '0', '0', '0', '2021-10-07 04:51:18', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1205', '9', '139', '1', '0', '0', '0', '2021-10-07 04:51:18', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1206', '9', '140', '1', '1', '1', '1', '2021-10-23 04:56:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1207', '9', '142', '1', '1', '1', '1', '2021-10-23 04:56:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1210', '9', '196', '1', '0', '0', '0', '2021-10-07 04:27:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1212', '9', '198', '1', '0', '0', '0', '2021-09-22 23:19:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1213', '9', '220', '1', '0', '0', '0', '2021-10-07 04:27:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1215', '9', '300', '1', '1', '1', '1', '2021-09-23 01:24:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1216', '9', '301', '1', '0', '0', '0', '2021-09-22 23:19:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1217', '9', '308', '1', '0', '0', '0', '2021-09-22 23:19:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1218', '9', '309', '1', '0', '0', '0', '2021-10-07 04:27:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1220', '9', '322', '1', '1', '1', '1', '2021-09-23 01:24:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1224', '9', '326', '1', '0', '0', '0', '2021-10-07 04:27:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1225', '9', '327', '1', '0', '0', '0', '2021-09-22 23:19:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1226', '9', '329', '1', '0', '0', '0', '2021-09-22 23:19:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1235', '1', '191', '1', '0', '0', '0', '2021-09-22 23:49:17', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1246', '5', '317', '1', '1', '0', '1', '2021-09-23 00:16:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1248', '5', '270', '1', '0', '0', '0', '2021-10-07 03:23:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1250', '5', '102', '1', '1', '1', '1', '2021-09-23 00:32:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1251', '5', '346', '1', '0', '0', '0', '2021-09-23 00:32:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1269', '5', '337', '1', '1', '0', '0', '2021-09-23 01:31:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1278', '5', '236', '1', '0', '0', '0', '2021-10-07 03:26:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1306', '5', '216', '1', '0', '0', '0', '2021-09-23 01:40:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1307', '5', '217', '1', '0', '0', '0', '2021-09-23 01:40:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1317', '5', '86', '1', '0', '0', '0', '2021-10-07 03:29:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1322', '5', '109', '1', '1', '0', '1', '2021-09-23 19:36:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1329', '5', '43', '1', '1', '1', '1', '2021-09-30 00:45:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1330', '5', '44', '1', '0', '0', '0', '2021-09-23 02:12:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1331', '5', '27', '1', '1', '0', '1', '2021-09-23 02:15:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1355', '9', '270', '1', '0', '0', '0', '2021-10-07 06:17:12', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1358', '9', '236', '1', '0', '0', '0', '2021-10-07 04:42:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1370', '5', '158', '1', '0', '0', '0', '2021-09-23 19:44:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1416', '5', '369', '1', '0', '0', '0', '2021-09-23 20:16:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1426', '5', '180', '1', '0', '0', '0', '2021-09-23 20:23:15', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1460', '6', '270', '1', '0', '0', '0', '2021-10-07 03:38:49', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1503', '6', '304', '1', '0', '0', '0', '2021-09-27 00:19:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1509', '6', '319', '1', '0', '0', '0', '2021-10-07 06:03:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1518', '9', '216', '1', '0', '0', '0', '2021-09-27 00:45:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1519', '9', '217', '1', '0', '0', '0', '2021-09-27 00:45:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1579', '2', '155', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1580', '2', '156', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1581', '2', '157', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1582', '2', '158', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1583', '2', '159', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1584', '2', '161', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1585', '2', '162', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1586', '2', '190', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1587', '2', '191', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1588', '2', '238', '1', '0', '0', '0', '2021-09-27 05:41:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1596', '9', '48', '1', '0', '0', '0', '2021-09-27 06:56:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1599', '9', '178', '1', '0', '0', '0', '2021-09-27 06:56:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1603', '9', '182', '1', '0', '0', '0', '2021-09-27 06:56:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1631', '9', '350', '1', '0', '0', '0', '2021-09-27 06:56:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1663', '9', '27', '1', '0', '0', '0', '2021-10-23 04:59:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1664', '9', '43', '1', '1', '1', '1', '2021-09-28 01:25:13', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1665', '9', '44', '1', '0', '0', '0', '2021-09-28 01:20:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1666', '9', '86', '1', '0', '0', '0', '2021-10-07 04:46:07', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1671', '9', '109', '1', '1', '0', '1', '2021-09-28 01:58:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1679', '9', '204', '1', '1', '1', '1', '2021-09-28 03:31:04', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1680', '9', '205', '1', '0', '0', '0', '2021-09-28 03:31:04', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1697', '6', '152', '1', '1', '1', '1', '2021-09-28 05:21:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1698', '6', '153', '1', '1', '1', '1', '2021-09-28 05:21:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1699', '6', '171', '1', '1', '1', '1', '2021-09-28 05:21:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1700', '6', '244', '1', '0', '1', '0', '2021-09-28 05:21:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1701', '6', '261', '1', '1', '1', '1', '2021-09-28 05:21:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1702', '6', '262', '1', '1', '1', '1', '2021-09-28 05:21:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1703', '6', '315', '1', '1', '0', '1', '2021-09-28 05:21:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1704', '6', '353', '1', '0', '1', '0', '2021-09-28 05:21:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1705', '6', '354', '1', '0', '1', '0', '2021-09-28 05:21:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1713', '6', '236', '1', '0', '0', '0', '2021-10-07 03:46:01', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1716', '6', '176', '1', '1', '1', '1', '2021-10-07 06:04:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1719', '6', '289', '1', '1', '1', '1', '2021-09-28 06:47:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1720', '6', '290', '1', '1', '1', '1', '2021-09-28 06:47:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1739', '6', '43', '1', '1', '1', '1', '2021-09-28 07:53:01', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1740', '6', '44', '1', '0', '0', '0', '2021-09-28 07:51:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1741', '6', '27', '1', '1', '0', '1', '2021-09-28 07:57:40', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1742', '6', '118', '1', '0', '0', '0', '2021-09-28 07:59:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1747', '6', '159', '1', '0', '0', '0', '2021-09-28 07:59:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1782', '2', '205', '1', '0', '0', '0', '2021-09-29 03:01:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1823', '6', '338', '1', '0', '0', '0', '2021-09-29 05:47:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1824', '6', '339', '1', '1', '0', '0', '2021-09-29 06:07:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1831', '2', '318', '1', '1', '0', '1', '2021-09-29 06:26:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1838', '6', '181', '1', '0', '0', '0', '2021-09-29 06:27:14', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1872', '6', '102', '1', '1', '1', '1', '2021-09-29 06:31:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1873', '6', '86', '1', '0', '0', '0', '2021-10-07 03:48:51', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1878', '6', '109', '1', '1', '0', '1', '2021-09-29 07:05:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1900', '6', '329', '1', '0', '0', '0', '2021-09-29 07:59:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1906', '5', '370', '1', '0', '0', '0', '2021-09-30 02:11:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1908', '4', '146', '1', '1', '1', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1909', '4', '148', '1', '1', '1', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1910', '4', '170', '1', '1', '1', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1911', '4', '200', '1', '1', '0', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1912', '4', '201', '1', '0', '1', '0', '2021-09-30 05:42:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1913', '4', '224', '1', '0', '0', '0', '2021-09-30 05:36:57', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1914', '4', '225', '1', '1', '0', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1915', '4', '226', '1', '1', '1', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1916', '4', '227', '1', '1', '1', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1917', '4', '291', '1', '1', '1', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1918', '4', '292', '1', '1', '1', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1919', '4', '313', '1', '1', '0', '1', '2021-10-07 02:24:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1931', '4', '236', '1', '0', '0', '0', '2021-10-07 02:30:35', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1934', '4', '118', '1', '0', '0', '0', '2021-10-01 00:51:45', '2026-08-20 11:20:58');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1937', '4', '157', '1', '0', '0', '0', '2021-10-01 00:51:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1944', '4', '238', '1', '0', '0', '0', '2021-10-01 00:51:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1957', '4', '256', '1', '0', '0', '0', '2021-10-01 00:54:01', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1976', '4', '102', '1', '1', '1', '1', '2021-10-01 01:33:49', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1977', '4', '274', '1', '0', '0', '0', '2021-10-01 01:36:40', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1980', '9', '137', '1', '1', '1', '1', '2021-10-23 04:54:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1981', '2', '173', '1', '1', '1', '1', '2021-10-07 05:34:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1982', '2', '347', '1', '0', '1', '1', '2021-10-07 05:34:24', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1995', '1', '196', '1', '1', '1', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1996', '1', '323', '1', '1', '1', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1997', '1', '324', '1', '1', '1', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1998', '1', '325', '1', '1', '1', '1', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('1999', '1', '236', '1', '1', '1', '1', '2021-10-07 00:36:12', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2001', '2', '270', '1', '0', '0', '0', '2021-10-07 01:25:46', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2002', '2', '236', '1', '1', '1', '0', '2021-10-07 01:28:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2003', '2', '266', '1', '0', '0', '0', '2021-10-07 01:43:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2019', '8', '132', '1', '1', '1', '1', '2021-10-07 04:00:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2020', '8', '135', '1', '1', '1', '1', '2021-10-07 04:00:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2021', '8', '218', '1', '0', '0', '0', '2021-10-07 04:00:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2022', '8', '219', '1', '0', '0', '0', '2021-10-07 04:00:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2023', '8', '221', '1', '1', '1', '1', '2021-10-07 06:09:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2024', '8', '222', '1', '1', '0', '1', '2021-10-07 06:09:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2025', '8', '138', '1', '1', '1', '1', '2021-10-07 04:00:35', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2026', '8', '139', '1', '1', '1', '1', '2021-10-07 04:00:35', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2027', '8', '143', '1', '1', '1', '1', '2021-10-07 06:10:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2028', '8', '144', '1', '1', '0', '1', '2021-10-07 06:10:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2029', '8', '326', '1', '0', '0', '0', '2021-10-07 04:01:17', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2031', '8', '196', '1', '1', '1', '1', '2021-10-07 06:10:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2032', '8', '198', '1', '0', '0', '0', '2021-10-07 04:03:01', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2034', '4', '202', '1', '0', '0', '0', '2021-10-07 04:03:15', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2035', '8', '146', '1', '0', '0', '0', '2021-10-07 04:03:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2036', '8', '148', '1', '0', '0', '0', '2021-10-07 04:03:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2037', '8', '200', '1', '0', '0', '0', '2021-10-07 04:03:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2038', '8', '225', '1', '0', '0', '0', '2021-10-07 04:03:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2039', '8', '149', '1', '0', '0', '0', '2021-10-07 04:04:27', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2042', '8', '168', '1', '0', '0', '0', '2021-10-07 04:04:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2043', '8', '270', '1', '0', '0', '0', '2021-10-07 04:05:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2044', '8', '173', '1', '0', '0', '0', '2021-10-07 04:06:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2045', '8', '347', '1', '0', '0', '0', '2021-10-07 04:06:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2046', '8', '330', '1', '0', '0', '0', '2021-10-07 04:08:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2047', '8', '332', '1', '0', '0', '0', '2021-10-07 04:08:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2048', '8', '334', '1', '0', '0', '0', '2021-10-07 04:08:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2049', '8', '336', '1', '0', '0', '0', '2021-10-07 04:08:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2050', '8', '338', '1', '0', '0', '0', '2021-10-07 04:08:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2051', '8', '340', '1', '0', '0', '0', '2021-10-07 04:08:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2052', '8', '342', '1', '0', '0', '0', '2021-10-07 04:08:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2053', '8', '236', '1', '1', '1', '0', '2021-10-07 04:08:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2055', '8', '165', '1', '1', '1', '1', '2021-10-07 06:12:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2056', '8', '166', '1', '1', '1', '1', '2021-10-07 06:12:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2057', '8', '80', '1', '1', '1', '1', '2021-10-07 04:11:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2058', '8', '81', '1', '1', '1', '1', '2021-10-07 04:11:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2059', '8', '82', '1', '1', '1', '1', '2021-10-07 04:11:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2060', '8', '83', '1', '1', '1', '1', '2021-10-07 04:11:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2061', '8', '84', '1', '1', '1', '1', '2021-10-07 04:11:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2062', '8', '85', '1', '1', '1', '1', '2021-10-07 04:11:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2063', '8', '204', '1', '1', '1', '1', '2021-10-07 04:11:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2064', '8', '205', '1', '0', '0', '0', '2021-10-07 04:11:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2065', '8', '214', '1', '0', '0', '0', '2021-10-07 04:11:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2066', '8', '215', '1', '0', '0', '0', '2021-10-07 04:11:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2067', '8', '86', '1', '0', '0', '0', '2021-10-07 04:11:47', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2068', '8', '109', '1', '1', '0', '1', '2021-10-07 04:11:47', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2069', '8', '31', '1', '0', '0', '0', '2021-10-07 04:12:14', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2070', '8', '32', '1', '0', '0', '0', '2021-10-07 04:12:14', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2071', '8', '48', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2072', '8', '89', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2073', '8', '178', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2074', '8', '180', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2075', '8', '181', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2076', '8', '182', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2077', '8', '207', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2078', '8', '208', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2079', '8', '209', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2080', '8', '253', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2081', '8', '254', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2082', '8', '255', '1', '0', '0', '0', '2021-10-07 04:13:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2083', '8', '118', '1', '0', '0', '0', '2021-10-07 04:14:18', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2084', '8', '238', '1', '0', '0', '0', '2021-10-07 04:14:18', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2085', '8', '102', '1', '1', '1', '1', '2021-10-07 04:14:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2086', '9', '321', '1', '0', '0', '0', '2021-10-07 04:25:46', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2093', '1', '132', '1', '1', '1', '1', '2021-10-07 04:54:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2094', '1', '198', '1', '0', '0', '0', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2095', '1', '327', '1', '0', '0', '0', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2096', '1', '329', '1', '0', '0', '0', '2021-10-07 04:55:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2108', '1', '294', '1', '1', '1', '1', '2021-10-07 04:56:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2109', '1', '296', '1', '1', '1', '1', '2021-10-07 04:56:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2110', '1', '297', '1', '0', '0', '0', '2021-10-07 04:56:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2111', '1', '298', '1', '0', '0', '0', '2021-10-07 04:56:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2112', '1', '129', '0', '1', '0', '1', '2021-10-07 04:56:43', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2113', '1', '27', '1', '1', '0', '1', '2021-10-07 04:56:54', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2114', '1', '155', '1', '0', '0', '0', '2021-10-07 04:57:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2115', '1', '156', '1', '0', '0', '0', '2021-10-07 04:57:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2116', '1', '157', '1', '0', '0', '0', '2021-10-07 04:57:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2117', '1', '158', '1', '0', '0', '0', '2021-10-07 04:57:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2118', '1', '159', '1', '0', '0', '0', '2021-10-07 04:57:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2119', '1', '161', '1', '0', '0', '0', '2021-10-07 04:57:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2120', '1', '162', '1', '0', '0', '0', '2021-10-07 04:57:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2121', '1', '190', '1', '0', '0', '0', '2021-10-07 04:57:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2122', '1', '238', '1', '0', '0', '0', '2021-10-07 04:57:41', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2127', '1', '320', '1', '0', '0', '0', '2021-10-07 05:01:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2128', '1', '321', '1', '0', '0', '0', '2021-10-07 05:01:34', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2135', '1', '371', '1', '0', '0', '0', '2021-10-07 05:05:30', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2150', '1', '280', '1', '1', '1', '1', '2021-10-07 05:29:08', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2151', '1', '369', '1', '0', '0', '0', '2021-10-07 05:30:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2152', '1', '370', '1', '0', '0', '0', '2021-10-07 05:30:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2153', '1', '281', '1', '0', '0', '0', '2021-10-07 05:30:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2154', '1', '282', '1', '0', '0', '0', '2021-10-07 05:30:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2155', '2', '321', '1', '0', '0', '0', '2021-10-07 05:31:49', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2156', '2', '197', '1', '0', '0', '0', '2021-10-07 05:33:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2157', '2', '248', '1', '0', '0', '0', '2021-10-07 05:33:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2158', '2', '264', '1', '1', '0', '1', '2021-10-07 05:34:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2159', '2', '247', '1', '0', '0', '0', '2021-10-07 05:35:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2160', '2', '281', '1', '0', '0', '0', '2021-10-07 05:40:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2161', '2', '282', '1', '0', '0', '0', '2021-10-07 05:40:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2162', '2', '371', '1', '0', '0', '0', '2021-10-07 05:40:26', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2163', '3', '257', '1', '0', '0', '0', '2021-10-07 05:41:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2164', '3', '355', '1', '0', '0', '0', '2021-10-07 05:41:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2165', '3', '153', '1', '0', '0', '0', '2021-10-07 05:41:40', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2166', '3', '244', '1', '0', '0', '0', '2021-10-07 05:41:40', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2167', '3', '354', '1', '0', '0', '0', '2021-10-07 05:41:40', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2168', '3', '202', '1', '0', '0', '0', '2021-10-07 05:42:06', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2169', '3', '246', '1', '0', '0', '0', '2021-10-07 05:42:06', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2170', '3', '237', '1', '0', '0', '0', '2021-10-07 05:43:04', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2171', '3', '240', '1', '0', '1', '0', '2021-10-07 05:43:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2172', '3', '242', '1', '0', '1', '0', '2021-10-07 05:43:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2173', '3', '129', '0', '1', '0', '1', '2021-10-07 05:43:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2174', '3', '183', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2175', '3', '188', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2176', '3', '206', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2177', '3', '207', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2178', '3', '208', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2179', '3', '209', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2180', '3', '211', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2181', '3', '258', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2182', '3', '271', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2183', '3', '350', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2184', '3', '369', '1', '0', '0', '0', '2021-10-07 05:46:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2185', '3', '238', '1', '0', '0', '0', '2021-10-07 05:46:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2186', '3', '362', '1', '0', '0', '0', '2021-10-07 05:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2187', '3', '363', '1', '1', '1', '1', '2021-10-07 05:47:07', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2188', '3', '366', '1', '0', '0', '0', '2021-10-07 05:46:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2189', '3', '367', '1', '1', '1', '1', '2021-10-07 05:47:07', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2190', '3', '371', '1', '0', '0', '0', '2021-10-07 05:47:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2194', '4', '132', '1', '0', '0', '0', '2021-10-07 05:50:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2195', '4', '138', '1', '0', '0', '0', '2021-10-07 05:51:05', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2196', '4', '264', '1', '1', '0', '1', '2021-10-07 05:52:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2198', '4', '371', '1', '0', '0', '0', '2021-10-07 05:56:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2201', '5', '132', '1', '0', '0', '0', '2021-10-07 05:56:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2202', '5', '304', '1', '0', '0', '0', '2021-10-07 05:56:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2204', '5', '138', '1', '0', '0', '0', '2021-10-07 05:57:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2205', '5', '139', '1', '0', '0', '0', '2021-10-07 05:57:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2206', '5', '307', '1', '0', '0', '0', '2021-10-07 05:57:47', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2207', '5', '257', '1', '1', '1', '1', '2021-10-07 05:58:05', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2209', '5', '168', '1', '1', '1', '1', '2021-10-07 05:58:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2210', '5', '169', '1', '1', '1', '1', '2021-10-07 05:58:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2211', '5', '202', '1', '1', '0', '1', '2021-10-07 05:58:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2212', '5', '246', '1', '0', '0', '0', '2021-10-07 05:58:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2213', '5', '293', '1', '1', '1', '1', '2021-10-07 05:58:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2214', '5', '302', '1', '1', '0', '1', '2021-10-07 05:58:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2215', '5', '311', '1', '1', '1', '1', '2021-10-07 05:58:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2216', '5', '336', '1', '0', '0', '0', '2021-10-07 05:59:04', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2217', '5', '274', '1', '0', '0', '0', '2021-10-07 06:00:38', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2219', '5', '183', '1', '0', '0', '0', '2021-10-07 06:01:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2220', '5', '211', '1', '0', '0', '0', '2021-10-07 06:01:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2221', '5', '371', '1', '0', '0', '0', '2021-10-07 06:02:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2222', '6', '132', '1', '0', '0', '0', '2021-10-07 06:03:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2223', '6', '135', '1', '0', '0', '0', '2021-10-07 06:03:09', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2224', '6', '138', '1', '0', '0', '0', '2021-10-07 06:03:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2225', '6', '139', '1', '0', '0', '0', '2021-10-07 06:03:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2226', '6', '308', '1', '0', '0', '0', '2021-10-07 06:03:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2227', '6', '309', '1', '0', '0', '0', '2021-10-07 06:03:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2228', '6', '203', '1', '1', '1', '1', '2021-10-07 06:04:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2229', '6', '264', '1', '1', '0', '1', '2021-10-07 06:04:58', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2231', '6', '274', '1', '0', '0', '0', '2021-10-07 06:06:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2232', '6', '371', '1', '0', '0', '0', '2021-10-07 06:07:27', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2233', '8', '304', '1', '0', '0', '0', '2021-10-07 06:09:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2234', '8', '305', '1', '0', '1', '0', '2021-10-07 06:09:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2235', '8', '306', '1', '0', '0', '0', '2021-10-07 06:09:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2236', '8', '307', '1', '0', '0', '0', '2021-10-07 06:09:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2237', '8', '319', '1', '1', '1', '1', '2021-10-07 06:09:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2238', '8', '320', '1', '0', '0', '0', '2021-10-07 06:09:52', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2239', '8', '301', '1', '0', '0', '0', '2021-10-07 06:10:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2240', '8', '309', '1', '0', '1', '0', '2021-10-07 06:10:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2241', '8', '310', '1', '0', '0', '0', '2021-10-07 06:10:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2242', '8', '329', '1', '0', '0', '0', '2021-10-07 06:10:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2243', '8', '257', '1', '0', '0', '0', '2021-10-07 06:10:57', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2244', '8', '153', '1', '0', '0', '0', '2021-10-07 06:11:07', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2245', '8', '169', '1', '0', '0', '0', '2021-10-07 06:11:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2246', '8', '202', '1', '0', '0', '0', '2021-10-07 06:11:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2247', '8', '302', '1', '0', '0', '0', '2021-10-07 06:11:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2248', '8', '311', '1', '0', '0', '0', '2021-10-07 06:11:37', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2249', '2', '348', '1', '0', '1', '0', '2021-10-07 06:17:44', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2250', '8', '247', '1', '1', '1', '1', '2021-10-07 06:12:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2251', '8', '318', '1', '1', '0', '1', '2021-10-07 06:12:31', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2252', '8', '294', '1', '1', '1', '1', '2021-10-07 06:13:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2253', '8', '295', '1', '0', '1', '0', '2021-10-07 06:13:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2254', '8', '296', '1', '1', '1', '1', '2021-10-07 06:13:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2255', '8', '297', '1', '0', '0', '0', '2021-10-07 06:13:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2256', '8', '298', '1', '0', '0', '0', '2021-10-07 06:13:02', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2257', '2', '56', '1', '0', '0', '0', '2021-10-07 06:13:19', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2258', '8', '43', '1', '1', '1', '1', '2021-10-07 06:13:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2259', '8', '44', '1', '0', '0', '0', '2021-10-07 06:13:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2260', '8', '27', '1', '1', '0', '1', '2021-10-07 06:13:28', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2261', '8', '274', '1', '0', '0', '0', '2021-10-07 06:13:45', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2262', '2', '54', '1', '0', '0', '0', '2021-10-07 06:13:47', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2263', '8', '183', '1', '0', '0', '0', '2021-10-07 06:15:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2264', '8', '256', '1', '0', '0', '0', '2021-10-07 06:15:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2265', '8', '258', '1', '0', '0', '0', '2021-10-07 06:15:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2266', '8', '259', '1', '0', '0', '0', '2021-10-07 06:15:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2267', '8', '350', '1', '0', '0', '0', '2021-10-07 06:15:00', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2268', '8', '162', '1', '0', '0', '0', '2021-10-07 06:15:18', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2269', '8', '371', '1', '0', '0', '0', '2021-10-07 06:15:32', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2271', '9', '274', '1', '0', '0', '0', '2021-10-07 06:19:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2272', '9', '118', '1', '0', '0', '0', '2021-10-07 06:20:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2273', '9', '238', '1', '0', '0', '0', '2021-10-07 06:20:29', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2274', '9', '371', '1', '0', '0', '0', '2021-10-07 06:20:40', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2275', '1', '218', '1', '0', '0', '0', '2021-10-07 06:20:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2276', '1', '330', '1', '0', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2277', '1', '331', '1', '1', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2278', '1', '332', '1', '0', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2279', '1', '333', '1', '1', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2280', '1', '334', '1', '0', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2281', '1', '335', '1', '1', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2282', '1', '336', '1', '0', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2283', '1', '337', '1', '1', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2284', '1', '338', '1', '0', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2285', '1', '339', '1', '1', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2286', '1', '340', '1', '0', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2287', '1', '341', '1', '1', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2288', '1', '342', '1', '0', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2289', '1', '343', '1', '1', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2290', '1', '344', '1', '0', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2291', '1', '345', '1', '0', '0', '0', '2021-10-22 00:27:48', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2292', '1', '372', '1', NULL, NULL, NULL, '2021-10-29 07:41:42', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2293', '1', '373', '1', NULL, NULL, NULL, '2021-10-29 07:42:20', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2294', '1', '374', '1', '1', '1', '1', '2021-10-29 07:45:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2295', '1', '375', '1', '1', '1', '1', '2021-10-29 07:45:25', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2296', '1', '386', '1', '1', '0', '1', '2021-11-10 06:22:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2297', '3', '386', '1', '1', '0', '1', '2021-11-10 06:22:22', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2298', '1', '387', '1', '0', '0', '0', '2021-11-10 06:24:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2299', '3', '387', '1', '0', '0', '0', '2021-11-10 06:24:10', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2300', '1', '419', '1', '1', '1', '1', '2024-08-20 10:19:15', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2301', '1', '415', '1', '0', '0', '0', '2024-08-20 10:19:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2302', '1', '416', '1', '1', '1', '1', '2024-08-20 10:19:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2303', '1', '417', '1', '1', '1', '1', '2024-08-20 10:19:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2304', '1', '418', '1', '1', '1', '1', '2024-08-20 10:19:36', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2305', '1', '414', '1', '0', '1', '0', '2024-08-20 10:20:08', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2306', '1', '398', '1', '1', '1', '1', '2024-08-20 10:21:04', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2307', '1', '402', '1', '0', '0', '0', '2024-08-20 10:21:04', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2308', '1', '413', '1', '0', '1', '0', '2024-08-20 10:21:04', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2309', '1', '409', '1', '0', '0', '1', '2024-08-20 10:21:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2310', '1', '410', '1', '1', '0', '1', '2024-08-20 10:21:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2311', '1', '411', '1', '0', '0', '0', '2024-08-20 10:21:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2312', '1', '412', '1', '0', '0', '0', '2024-08-20 10:21:50', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2313', '1', '406', '1', '1', '1', '1', '2024-08-20 10:22:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2314', '1', '407', '1', '1', '1', '1', '2024-08-20 10:22:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2315', '1', '408', '1', '1', '1', '1', '2024-08-20 10:22:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2316', '1', '405', '1', '1', '1', '1', '2024-08-20 10:22:33', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2317', '1', '393', '1', '1', '1', '1', '2024-08-20 10:23:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2318', '1', '394', '1', '1', '1', '1', '2024-08-20 10:23:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2319', '1', '395', '1', '1', '1', '1', '2024-08-20 10:23:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2320', '1', '396', '1', '1', '1', '1', '2024-08-20 10:23:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2321', '1', '401', '1', '0', '0', '0', '2024-08-20 10:23:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2322', '1', '403', '1', '0', '0', '0', '2024-08-20 10:23:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2323', '1', '404', '1', '0', '0', '0', '2024-08-20 10:23:11', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2324', '1', '392', '1', '1', '1', '1', '2024-08-20 10:25:03', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2325', '1', '400', '1', '0', '0', '0', '2024-08-20 10:25:23', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2326', '1', '390', '1', '0', '0', '0', '2024-08-20 10:25:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2327', '1', '399', '1', '0', '0', '0', '2024-08-20 10:25:53', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2328', '1', '388', '1', '1', '1', '1', '2024-08-20 10:27:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2329', '1', '389', '1', '1', '1', '1', '2024-08-20 10:27:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2330', '1', '391', '1', '1', '1', '1', '2024-08-20 10:27:59', '2025-05-10 05:52:28');
INSERT IGNORE INTO `roles_permissions` (`id`, `role_id`, `perm_cat_id`, `can_view`, `can_add`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES ('2331', '1', '397', '1', '0', '0', '0', '2024-08-20 10:31:13', '2025-05-10 05:52:28');

-- --------------------------------------------------
-- Table structure for `sch_settings`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `sch_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `base_url` varchar(500) DEFAULT NULL,
  `folder_path` text DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `biometric` int(11) DEFAULT 0,
  `biometric_device` text DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `start_month` varchar(100) NOT NULL,
  `session_id` int(11) DEFAULT NULL,
  `lang_id` int(11) DEFAULT NULL,
  `languages` varchar(255) NOT NULL DEFAULT '["4"]',
  `dise_code` varchar(50) DEFAULT NULL,
  `date_format` varchar(50) NOT NULL,
  `time_format` varchar(20) DEFAULT '24-hour',
  `currency` varchar(50) NOT NULL,
  `currency_symbol` varchar(50) NOT NULL,
  `is_rtl` varchar(10) DEFAULT 'disabled',
  `timezone` varchar(30) DEFAULT 'UTC',
  `image` varchar(100) DEFAULT NULL,
  `mini_logo` varchar(200) NOT NULL,
  `theme` varchar(200) NOT NULL DEFAULT 'default.jpg',
  `credit_limit` varchar(255) DEFAULT NULL,
  `opd_record_month` varchar(50) DEFAULT NULL,
  `is_active` varchar(255) DEFAULT 'no',
  `cron_secret_key` varchar(100) NOT NULL,
  `doctor_restriction` varchar(100) NOT NULL,
  `superadmin_restriction` varchar(200) NOT NULL,
  `patient_panel` varchar(50) NOT NULL,
  `patient_delete_account` varchar(10) NOT NULL DEFAULT 'disabled',
  `scan_code_type` varchar(50) NOT NULL DEFAULT 'barcode',
  `message_mode` int(11) NOT NULL DEFAULT 0,
  `message_queue_attempts` int(11) NOT NULL DEFAULT 3,
  `message_queue_batch_size` int(11) NOT NULL DEFAULT 50,
  `mobile_api_url` varchar(200) NOT NULL,
  `app_primary_color_code` varchar(50) NOT NULL,
  `app_secondary_color_code` varchar(50) NOT NULL,
  `app_logo` varchar(200) NOT NULL,
  `notification_poll_interval` int(11) NOT NULL DEFAULT 60,
  `zoom_api_key` varchar(200) NOT NULL,
  `zoom_api_secret` varchar(200) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `saas_key` text DEFAULT NULL,
  `referral_auto_pay` tinyint(1) NOT NULL DEFAULT 0,
  `referral_reminder_time` time NOT NULL DEFAULT '09:00:00',
  PRIMARY KEY (`id`),
  KEY `lang_id` (`lang_id`),
  KEY `session_id` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `sch_settings`
ALTER TABLE `sch_settings`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `base_url` varchar(500) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `folder_path` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `biometric` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `biometric_device` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `email` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `phone` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `address` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `start_month` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `session_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `lang_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `languages` varchar(255) NOT NULL DEFAULT '["4"]',
  ADD COLUMN IF NOT EXISTS `dise_code` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date_format` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `time_format` varchar(20) DEFAULT '24-hour',
  ADD COLUMN IF NOT EXISTS `currency` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `currency_symbol` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_rtl` varchar(10) DEFAULT 'disabled',
  ADD COLUMN IF NOT EXISTS `timezone` varchar(30) DEFAULT 'UTC',
  ADD COLUMN IF NOT EXISTS `image` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `mini_logo` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `theme` varchar(200) NOT NULL DEFAULT 'default.jpg',
  ADD COLUMN IF NOT EXISTS `credit_limit` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `opd_record_month` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(255) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `cron_secret_key` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `doctor_restriction` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `superadmin_restriction` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_panel` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_delete_account` varchar(10) NOT NULL DEFAULT 'disabled',
  ADD COLUMN IF NOT EXISTS `scan_code_type` varchar(50) NOT NULL DEFAULT 'barcode',
  ADD COLUMN IF NOT EXISTS `message_mode` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `message_queue_attempts` int(11) NOT NULL DEFAULT 3,
  ADD COLUMN IF NOT EXISTS `message_queue_batch_size` int(11) NOT NULL DEFAULT 50,
  ADD COLUMN IF NOT EXISTS `mobile_api_url` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `app_primary_color_code` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `app_secondary_color_code` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `app_logo` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `notification_poll_interval` int(11) NOT NULL DEFAULT 60,
  ADD COLUMN IF NOT EXISTS `zoom_api_key` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `zoom_api_secret` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `saas_key` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `referral_auto_pay` tinyint(1) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `referral_reminder_time` time NOT NULL DEFAULT '09:00:00';

-- Bootstrap / configuration seed data for `sch_settings`
INSERT IGNORE INTO `sch_settings` (`id`, `base_url`, `folder_path`, `name`, `biometric`, `biometric_device`, `email`, `phone`, `address`, `start_month`, `session_id`, `lang_id`, `languages`, `dise_code`, `date_format`, `time_format`, `currency`, `currency_symbol`, `is_rtl`, `timezone`, `image`, `mini_logo`, `theme`, `credit_limit`, `opd_record_month`, `is_active`, `cron_secret_key`, `doctor_restriction`, `superadmin_restriction`, `patient_panel`, `patient_delete_account`, `scan_code_type`, `message_mode`, `message_queue_attempts`, `message_queue_batch_size`, `mobile_api_url`, `app_primary_color_code`, `app_secondary_color_code`, `app_logo`, `notification_poll_interval`, `zoom_api_key`, `zoom_api_secret`, `created_at`, `updated_at`, `saas_key`, `referral_auto_pay`, `referral_reminder_time`) VALUES ('1', 'https://hospital.mkinfotrack.com/', '/home/u832627210/domains/mkinfotrack.com/public_html/hospital/', 'DHULIYAN MAX HEALTH CARE PVT. LTD.', '0', NULL, 'mail@demo.com', '9647902831', 'New Duckbanglow, Near Bus Stand (Rail Gate Markaz Masjid), New Housenagar, Samserganj, Murshidabad', '', NULL, '4', '[\"4\"]', '', 'd-m-Y', '12-hour', 'INR', '₹', 'disabled', 'Asia/Kolkata', '1788148115-6691649846a94f993856ff!181x18.png', '1788147506-20990160516a94f7320dcbe!DHULIYAN_MAX_LOGO_41x25.png', 'a', '20000', '1', 'no', '', 'disabled', 'disabled', 'enabled', 'disabled', 'barcode', '1', '3', '10', '', '#424242', '#eeeeee', '0app_logo.png', '60', '', '', '2021-10-21 23:58:24', '2026-08-31 03:58:47', NULL, '0', '09:00:00');

-- --------------------------------------------------
-- Table structure for `send_notification`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `send_notification` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(50) DEFAULT NULL,
  `publish_date` date DEFAULT NULL,
  `date` date DEFAULT NULL,
  `message` text DEFAULT NULL,
  `visible_staff` varchar(10) NOT NULL DEFAULT 'no',
  `visible_patient` varchar(10) NOT NULL DEFAULT 'no',
  `created_by` varchar(60) DEFAULT NULL,
  `created_id` int(11) DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'no',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_id` (`created_id`),
  KEY `index_title` (`title`),
  KEY `index_publish_date` (`publish_date`),
  KEY `index_date` (`date`),
  KEY `index_visible_staff` (`visible_staff`),
  KEY `index_visible_patient` (`visible_patient`),
  CONSTRAINT `send_notification_ibfk_1` FOREIGN KEY (`created_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `send_notification`
ALTER TABLE `send_notification`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `title` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `publish_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `message` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `visible_staff` varchar(10) NOT NULL DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `visible_patient` varchar(10) NOT NULL DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_by` varchar(60) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'no',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `share_content_for`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `share_content_for` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `group_id` varchar(20) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `share_content_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `upload_content_id` (`share_content_id`),
  KEY `student_id` (`patient_id`),
  KEY `staff_id` (`staff_id`),
  CONSTRAINT `share_content_for_ibfk_1` FOREIGN KEY (`share_content_id`) REFERENCES `share_contents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `share_content_for_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `share_content_for_ibfk_3` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `share_content_for`
ALTER TABLE `share_content_for`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `group_id` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `share_content_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `share_contents`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `share_contents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `send_to` varchar(50) DEFAULT NULL,
  `title` text DEFAULT NULL,
  `share_date` date DEFAULT NULL,
  `valid_upto` date DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  KEY `index_send_to` (`send_to`),
  KEY `index_share_date` (`share_date`),
  KEY `index_valid_upto` (`valid_upto`),
  KEY `index_created_by` (`created_by`),
  CONSTRAINT `share_contents_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `share_contents`
ALTER TABLE `share_contents`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `send_to` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `title` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `share_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `valid_upto` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `share_upload_contents`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `share_upload_contents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `upload_content_id` int(11) DEFAULT NULL,
  `share_content_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `upload_content_id` (`upload_content_id`),
  KEY `share_content_id` (`share_content_id`),
  CONSTRAINT `share_upload_contents_ibfk_1` FOREIGN KEY (`upload_content_id`) REFERENCES `upload_contents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `share_upload_contents_ibfk_2` FOREIGN KEY (`share_content_id`) REFERENCES `share_contents` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `share_upload_contents`
ALTER TABLE `share_upload_contents`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `upload_content_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `share_content_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `shift_details`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `shift_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `consult_duration` int(11) DEFAULT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `charge_id` (`charge_id`),
  KEY `index_consult_duration` (`consult_duration`),
  CONSTRAINT `shift_details_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `shift_details_ibfk_2` FOREIGN KEY (`charge_id`) REFERENCES `charges` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `shift_details`
ALTER TABLE `shift_details`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `consult_duration` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `shift_details`
INSERT IGNORE INTO `shift_details` (`id`, `staff_id`, `consult_duration`, `charge_id`, `created_at`, `updated_at`) VALUES ('1', '25', '15', '18', '2026-08-14 09:57:45', '2026-08-14 09:57:45');
INSERT IGNORE INTO `shift_details` (`id`, `staff_id`, `consult_duration`, `charge_id`, `created_at`, `updated_at`) VALUES ('2', '25', '15', '19', '2026-08-14 09:58:15', '2026-08-14 09:58:15');
INSERT IGNORE INTO `shift_details` (`id`, `staff_id`, `consult_duration`, `charge_id`, `created_at`, `updated_at`) VALUES ('3', '26', '15', '20', '2026-08-14 09:58:15', '2026-08-14 09:58:15');
INSERT IGNORE INTO `shift_details` (`id`, `staff_id`, `consult_duration`, `charge_id`, `created_at`, `updated_at`) VALUES ('4', '27', '20', '21', '2026-08-14 09:58:15', '2026-08-14 09:58:15');
INSERT IGNORE INTO `shift_details` (`id`, `staff_id`, `consult_duration`, `charge_id`, `created_at`, `updated_at`) VALUES ('5', '28', '15', '22', '2026-08-14 09:58:16', '2026-08-14 09:58:16');
INSERT IGNORE INTO `shift_details` (`id`, `staff_id`, `consult_duration`, `charge_id`, `created_at`, `updated_at`) VALUES ('6', '29', '15', '23', '2026-08-14 09:58:16', '2026-08-14 09:58:16');
INSERT IGNORE INTO `shift_details` (`id`, `staff_id`, `consult_duration`, `charge_id`, `created_at`, `updated_at`) VALUES ('7', '8', '5', '23', '2026-08-16 08:15:47', '2026-08-16 08:15:47');
INSERT IGNORE INTO `shift_details` (`id`, `staff_id`, `consult_duration`, `charge_id`, `created_at`, `updated_at`) VALUES ('8', '2', '5', '18', '2026-08-16 08:58:19', '2026-08-16 08:58:19');

-- --------------------------------------------------
-- Table structure for `sms_config`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `sms_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `api_id` varchar(100) NOT NULL,
  `authkey` varchar(100) NOT NULL,
  `senderid` varchar(100) NOT NULL,
  `contact` text DEFAULT NULL,
  `username` varchar(150) DEFAULT NULL,
  `url` varchar(150) DEFAULT NULL,
  `password` varchar(150) DEFAULT NULL,
  `is_active` varchar(10) DEFAULT 'disabled',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `sms_config`
ALTER TABLE `sms_config`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `api_id` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `authkey` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `senderid` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `username` varchar(150) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `url` varchar(150) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `password` varchar(150) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'disabled',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `source`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `source` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `source` varchar(100) NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_source` (`source`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `source`
ALTER TABLE `source`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `source` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `specialist`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `specialist` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `specialist_name` varchar(200) NOT NULL,
  `is_active` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_specialist_name` (`specialist_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `specialist`
ALTER TABLE `specialist`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `specialist_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `staff`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(200) DEFAULT NULL,
  `lang_id` int(11) NOT NULL,
  `sh_variant` varchar(10) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `staff_designation_id` int(11) DEFAULT NULL,
  `specialist` varchar(200) NOT NULL,
  `qualification` varchar(200) NOT NULL,
  `work_exp` varchar(200) NOT NULL,
  `specialization` varchar(200) NOT NULL,
  `name` varchar(200) NOT NULL,
  `surname` varchar(200) NOT NULL,
  `father_name` varchar(200) NOT NULL,
  `mother_name` varchar(200) NOT NULL,
  `contact_no` varchar(200) NOT NULL,
  `emergency_contact_no` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `dob` date DEFAULT NULL,
  `marital_status` varchar(100) NOT NULL,
  `date_of_joining` date DEFAULT NULL,
  `date_of_leaving` date DEFAULT NULL,
  `local_address` varchar(300) NOT NULL,
  `permanent_address` varchar(200) NOT NULL,
  `note` varchar(200) NOT NULL,
  `image` varchar(200) NOT NULL,
  `password` varchar(250) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `blood_group` varchar(100) NOT NULL,
  `account_title` varchar(200) NOT NULL,
  `bank_account_no` varchar(200) NOT NULL,
  `bank_name` varchar(200) NOT NULL,
  `ifsc_code` varchar(200) NOT NULL,
  `bank_branch` varchar(100) NOT NULL,
  `payscale` varchar(200) NOT NULL,
  `basic_salary` varchar(200) NOT NULL,
  `epf_no` varchar(200) NOT NULL,
  `contract_type` varchar(100) NOT NULL,
  `shift` varchar(100) NOT NULL,
  `location` varchar(100) NOT NULL,
  `facebook` varchar(200) NOT NULL,
  `twitter` varchar(200) NOT NULL,
  `linkedin` varchar(200) NOT NULL,
  `instagram` varchar(200) NOT NULL,
  `resume` text NOT NULL,
  `joining_letter` text NOT NULL,
  `resignation_letter` text NOT NULL,
  `other_document_name` varchar(200) NOT NULL,
  `other_document_file` text NOT NULL,
  `user_id` int(11) NOT NULL,
  `is_active` int(11) NOT NULL,
  `verification_code` varchar(100) NOT NULL,
  `zoom_api_key` varchar(100) NOT NULL,
  `zoom_api_secret` varchar(100) NOT NULL,
  `pan_number` varchar(30) NOT NULL,
  `identification_number` varchar(30) NOT NULL,
  `local_identification_number` varchar(30) NOT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `employee_id` (`employee_id`),
  KEY `staff_designation_id` (`staff_designation_id`),
  KEY `department_id` (`department_id`),
  KEY `index_name` (`name`),
  KEY `index_surname` (`surname`),
  KEY `index_father_name` (`father_name`),
  KEY `index_mother_name` (`mother_name`),
  KEY `index_contact_no` (`contact_no`),
  KEY `index_emergency_contact_no` (`emergency_contact_no`),
  KEY `index_email` (`email`),
  KEY `index_dob` (`dob`),
  KEY `index_marital_status` (`marital_status`),
  KEY `index_date_of_joining` (`date_of_joining`),
  KEY `index_date_of_leaving` (`date_of_leaving`),
  KEY `index_gender` (`gender`),
  KEY `index_blood_group` (`blood_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff`
ALTER TABLE `staff`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `employee_id` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `lang_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `sh_variant` varchar(10) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `department_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_designation_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `specialist` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `qualification` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `work_exp` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `specialization` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `surname` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `father_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `mother_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contact_no` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `emergency_contact_no` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `email` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `dob` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `marital_status` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date_of_joining` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date_of_leaving` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `local_address` varchar(300) NOT NULL,
  ADD COLUMN IF NOT EXISTS `permanent_address` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `image` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `password` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `gender` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `blood_group` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `account_title` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `bank_account_no` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `bank_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ifsc_code` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `bank_branch` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `payscale` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `basic_salary` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `epf_no` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `contract_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `shift` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `location` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `facebook` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `twitter` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `linkedin` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `instagram` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `resume` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `joining_letter` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `resignation_letter` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `other_document_name` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `other_document_file` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `user_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `verification_code` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `zoom_api_key` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `zoom_api_secret` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pan_number` varchar(30) NOT NULL,
  ADD COLUMN IF NOT EXISTS `identification_number` varchar(30) NOT NULL,
  ADD COLUMN IF NOT EXISTS `local_identification_number` varchar(30) NOT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `staff`
INSERT IGNORE INTO `staff` (`id`, `employee_id`, `lang_id`, `sh_variant`, `department_id`, `staff_designation_id`, `specialist`, `qualification`, `work_exp`, `specialization`, `name`, `surname`, `father_name`, `mother_name`, `contact_no`, `emergency_contact_no`, `email`, `dob`, `marital_status`, `date_of_joining`, `date_of_leaving`, `local_address`, `permanent_address`, `note`, `image`, `password`, `gender`, `blood_group`, `account_title`, `bank_account_no`, `bank_name`, `ifsc_code`, `bank_branch`, `payscale`, `basic_salary`, `epf_no`, `contract_type`, `shift`, `location`, `facebook`, `twitter`, `linkedin`, `instagram`, `resume`, `joining_letter`, `resignation_letter`, `other_document_name`, `other_document_file`, `user_id`, `is_active`, `verification_code`, `zoom_api_key`, `zoom_api_secret`, `pan_number`, `identification_number`, `local_identification_number`, `generated_by`, `created_at`, `updated_at`) VALUES ('1', '9001', '4', NULL, NULL, NULL, '', '', '', '', 'Super Admin', '', '', '', '', '', 'superadmin@gmail.com', NULL, '', NULL, NULL, '', '', '', '', '$2y$10$Kntq3iJ7z94KaLCerckHj.G8PwcIm15FdlTdEcqDeh4dPXIvAGxQy', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '0', '1', '', '', '', '', '', '', NULL, '2024-09-25 00:38:24', '2026-08-14 07:39:29');

-- --------------------------------------------------
-- Table structure for `staff_attendance`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_attendance` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `staff_attendance_type_id` int(11) DEFAULT NULL,
  `biometric_attendence` int(11) DEFAULT 0,
  `qrcode_attendance` int(11) NOT NULL DEFAULT 0,
  `biometric_device_data` text DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `remark` varchar(200) NOT NULL,
  `is_active` int(11) NOT NULL,
  `in_time` time DEFAULT NULL,
  `out_time` time DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `staff_attendance_type_id` (`staff_attendance_type_id`),
  CONSTRAINT `staff_attendance_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `staff_attendance_ibfk_2` FOREIGN KEY (`staff_attendance_type_id`) REFERENCES `staff_attendance_type` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_attendance`
ALTER TABLE `staff_attendance`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_attendance_type_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `biometric_attendence` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `qrcode_attendance` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `biometric_device_data` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `user_agent` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `remark` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `in_time` time DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `out_time` time DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `staff_attendance_type`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_attendance_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(200) NOT NULL,
  `key_value` varchar(200) NOT NULL,
  `is_active` varchar(50) NOT NULL,
  `for_qr_attendance` int(11) NOT NULL DEFAULT 1,
  `long_lang_name` varchar(250) DEFAULT NULL,
  `long_name_style` varchar(250) DEFAULT NULL,
  `for_schedule` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_type` (`type`),
  KEY `index_key_value` (`key_value`),
  KEY `index_is_active` (`is_active`),
  KEY `index_long_lang_name` (`long_lang_name`),
  KEY `index_long_name_style` (`long_name_style`),
  KEY `index_for_schedule` (`for_schedule`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_attendance_type`
ALTER TABLE `staff_attendance_type`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `key_value` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `for_qr_attendance` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `long_lang_name` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `long_name_style` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `for_schedule` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `staff_attendance_type`
INSERT IGNORE INTO `staff_attendance_type` (`id`, `type`, `key_value`, `is_active`, `for_qr_attendance`, `long_lang_name`, `long_name_style`, `for_schedule`, `created_at`, `updated_at`) VALUES ('1', 'Present', '<b class=\"text text-success\">P</b>', 'yes', '1', 'present', NULL, '1', '2024-08-21 09:29:55', '2025-05-10 05:52:29');
INSERT IGNORE INTO `staff_attendance_type` (`id`, `type`, `key_value`, `is_active`, `for_qr_attendance`, `long_lang_name`, `long_name_style`, `for_schedule`, `created_at`, `updated_at`) VALUES ('2', 'Late', '<b class=\"text text-warning\">L</b>', 'yes', '1', 'late', NULL, '1', '2024-08-21 09:29:55', '2025-05-10 05:52:29');
INSERT IGNORE INTO `staff_attendance_type` (`id`, `type`, `key_value`, `is_active`, `for_qr_attendance`, `long_lang_name`, `long_name_style`, `for_schedule`, `created_at`, `updated_at`) VALUES ('3', 'Absent', '<b class=\"text text-danger\">A</b>', 'yes', '0', 'absent', NULL, '0', '2024-08-21 09:29:55', '2025-05-10 05:52:29');
INSERT IGNORE INTO `staff_attendance_type` (`id`, `type`, `key_value`, `is_active`, `for_qr_attendance`, `long_lang_name`, `long_name_style`, `for_schedule`, `created_at`, `updated_at`) VALUES ('4', 'Half Day', '<b class=\"text text-warning\">F</b>', 'yes', '1', 'half_day', NULL, '1', '2024-08-21 09:29:55', '2025-05-10 05:52:29');
INSERT IGNORE INTO `staff_attendance_type` (`id`, `type`, `key_value`, `is_active`, `for_qr_attendance`, `long_lang_name`, `long_name_style`, `for_schedule`, `created_at`, `updated_at`) VALUES ('5', 'Holiday', 'H', 'yes', '0', 'holiday', NULL, '0', '2024-08-21 09:29:55', '2025-05-10 05:52:29');
INSERT IGNORE INTO `staff_attendance_type` (`id`, `type`, `key_value`, `is_active`, `for_qr_attendance`, `long_lang_name`, `long_name_style`, `for_schedule`, `created_at`, `updated_at`) VALUES ('6', 'Half Day Second Shift', '<b class=\"text text-warning\">SH</b>', 'yes', '1', 'half_day_second_shift', 'label label-info', '1', '2024-06-08 16:35:55', '2025-05-10 05:52:29');

-- --------------------------------------------------
-- Table structure for `staff_attendence_schedules`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_attendence_schedules` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_attendence_type_id` int(11) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  `entry_time_from` time DEFAULT NULL,
  `entry_time_to` time DEFAULT NULL,
  `total_institute_hour` time DEFAULT NULL,
  `is_active` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `role_id` (`role_id`),
  KEY `staff_attendence_type_id` (`staff_attendence_type_id`),
  KEY `index_entry_time_from` (`entry_time_from`),
  KEY `index_entry_time_to` (`entry_time_to`),
  KEY `index_total_institute_hour` (`total_institute_hour`),
  CONSTRAINT `staff_attendence_schedules_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `staff_attendence_schedules_ibfk_2` FOREIGN KEY (`staff_attendence_type_id`) REFERENCES `staff_attendance_type` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_attendence_schedules`
ALTER TABLE `staff_attendence_schedules`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_attendence_type_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `role_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `entry_time_from` time DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `entry_time_to` time DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `total_institute_hour` time DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `staff_designation`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_designation` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `designation` varchar(200) NOT NULL,
  `is_active` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_designation` (`designation`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_designation`
ALTER TABLE `staff_designation`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `designation` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `staff_id_card`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_id_card` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `hospital_name` varchar(255) NOT NULL,
  `hospital_address` varchar(255) NOT NULL,
  `background` text NOT NULL,
  `logo` text NOT NULL,
  `sign_image` text NOT NULL,
  `header_color` varchar(100) NOT NULL,
  `enable_staff_role` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_staff_id` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_staff_department` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_designation` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_fathers_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_mothers_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_date_of_joining` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_permanent_address` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_staff_dob` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_staff_phone` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `enable_staff_barcode` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `status` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_title` (`title`),
  KEY `index_hospital_name` (`hospital_name`),
  KEY `index_hospital_address` (`hospital_address`),
  KEY `index_header_color` (`header_color`),
  KEY `index_enable_staff_role` (`enable_staff_role`),
  KEY `index_enable_staff_id` (`enable_staff_id`),
  KEY `index_enable_staff_department` (`enable_staff_department`),
  KEY `index_enable_designation` (`enable_designation`),
  KEY `index_enable_name` (`enable_name`),
  KEY `index_enable_fathers_name` (`enable_fathers_name`),
  KEY `index_enable_mothers_name` (`enable_mothers_name`),
  KEY `index_enable_date_of_joining` (`enable_date_of_joining`),
  KEY `index_enable_permanent_address` (`enable_permanent_address`),
  KEY `index_enable_staff_dob` (`enable_staff_dob`),
  KEY `index_enable_staff_phone` (`enable_staff_phone`),
  KEY `index_enable_staff_barcode` (`enable_staff_barcode`),
  KEY `index_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_id_card`
ALTER TABLE `staff_id_card`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `title` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `hospital_name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `hospital_address` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `background` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `logo` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `sign_image` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `header_color` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `enable_staff_role` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_staff_id` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_staff_department` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_designation` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_fathers_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_mothers_name` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_date_of_joining` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_permanent_address` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_staff_dob` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_staff_phone` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `enable_staff_barcode` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `status` tinyint(1) NOT NULL COMMENT '0=disable,1=enable',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `staff_leave_details`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_leave_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `leave_type_id` int(11) DEFAULT NULL,
  `alloted_leave` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `leave_type_id` (`leave_type_id`),
  CONSTRAINT `staff_leave_details_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `staff_leave_details_ibfk_2` FOREIGN KEY (`leave_type_id`) REFERENCES `leave_types` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_leave_details`
ALTER TABLE `staff_leave_details`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `leave_type_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `alloted_leave` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `staff_leave_request`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_leave_request` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `leave_type_id` int(11) DEFAULT NULL,
  `leave_from` date NOT NULL,
  `leave_to` date NOT NULL,
  `leave_days` int(11) NOT NULL,
  `employee_remark` varchar(200) NOT NULL,
  `admin_remark` varchar(200) NOT NULL,
  `status` varchar(100) NOT NULL,
  `approved_date` date DEFAULT NULL,
  `applied_by` int(11) DEFAULT NULL,
  `status_updated_by` int(11) DEFAULT NULL,
  `document_file` text NOT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `leave_type_id` (`leave_type_id`),
  KEY `applied_by` (`applied_by`),
  KEY `index_leave_from` (`leave_from`),
  KEY `index_leave_to` (`leave_to`),
  KEY `index_leave_days` (`leave_days`),
  KEY `index_employee_remark` (`employee_remark`),
  KEY `index_admin_remark` (`admin_remark`),
  KEY `index_status` (`status`),
  KEY `index_approved_date` (`approved_date`),
  KEY `index_status_updated_by` (`status_updated_by`),
  KEY `index_date` (`date`),
  CONSTRAINT `staff_leave_request_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `staff_leave_request_ibfk_2` FOREIGN KEY (`leave_type_id`) REFERENCES `leave_types` (`id`) ON DELETE CASCADE,
  CONSTRAINT `staff_leave_request_ibfk_3` FOREIGN KEY (`applied_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_leave_request`
ALTER TABLE `staff_leave_request`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `leave_type_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `leave_from` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `leave_to` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `leave_days` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `employee_remark` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `admin_remark` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `status` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `approved_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `applied_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `status_updated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `document_file` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `staff_payroll`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_payroll` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `basic_salary` float(10,2) NOT NULL,
  `pay_scale` int(11) NOT NULL,
  `grade` varchar(50) NOT NULL,
  `is_active` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_payroll`
ALTER TABLE `staff_payroll`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `basic_salary` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `pay_scale` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `grade` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `staff_payslip`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_payslip` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `basic` float(10,2) NOT NULL,
  `total_allowance` float(10,2) NOT NULL,
  `total_deduction` float(10,2) NOT NULL,
  `leave_deduction` int(11) NOT NULL,
  `tax` float(10,2) NOT NULL DEFAULT 0.00,
  `net_salary` float(10,2) NOT NULL,
  `status` varchar(100) NOT NULL,
  `month` varchar(200) NOT NULL,
  `year` varchar(200) NOT NULL,
  `cheque_no` varchar(250) DEFAULT NULL,
  `cheque_date` date DEFAULT NULL,
  `attachment` varchar(250) DEFAULT NULL,
  `attachment_name` text DEFAULT NULL,
  `payment_mode` varchar(200) NOT NULL,
  `payment_date` date NOT NULL,
  `remark` text DEFAULT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `generated_by` (`generated_by`),
  KEY `index_basic` (`basic`),
  KEY `index_total_allowance` (`total_allowance`),
  KEY `index_total_deduction` (`total_deduction`),
  KEY `index_leave_deduction` (`leave_deduction`),
  KEY `index_tax` (`tax`),
  KEY `index_net_salary` (`net_salary`),
  KEY `index_status` (`status`),
  KEY `index_month` (`month`),
  KEY `index_year` (`year`),
  KEY `index_cheque_no` (`cheque_no`),
  KEY `index_cheque_date` (`cheque_date`),
  KEY `index_attachment` (`attachment`),
  KEY `index_payment_mode` (`payment_mode`),
  KEY `index_payment_date` (`payment_date`),
  CONSTRAINT `staff_payslip_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `staff_payslip_ibfk_2` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_payslip`
ALTER TABLE `staff_payslip`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `basic` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `total_allowance` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `total_deduction` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `leave_deduction` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `tax` float(10,2) NOT NULL DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `net_salary` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `status` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `month` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `year` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_no` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment_name` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_mode` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `payment_date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `remark` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `staff_roles`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `role_id` int(11) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `is_active` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `role_id` (`role_id`),
  KEY `staff_id` (`staff_id`),
  CONSTRAINT `staff_roles_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `staff_roles_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_roles`
ALTER TABLE `staff_roles`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `role_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `staff_roles`
INSERT IGNORE INTO `staff_roles` (`id`, `role_id`, `staff_id`, `is_active`, `created_at`, `updated_at`) VALUES ('1', '7', '1', '0', '2024-09-25 00:38:24', '2026-08-06 10:43:35');

-- --------------------------------------------------
-- Table structure for `staff_timeline`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `staff_timeline` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `staff_id` int(11) DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `timeline_date` date NOT NULL,
  `description` text DEFAULT NULL,
  `document` text NOT NULL,
  `status` varchar(10) NOT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `staff_id` (`staff_id`),
  KEY `index_title` (`title`),
  KEY `index_timeline_date` (`timeline_date`),
  KEY `index_status` (`status`),
  KEY `index_date` (`date`),
  CONSTRAINT `staff_timeline_ibfk_1` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `staff_timeline`
ALTER TABLE `staff_timeline`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `title` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `timeline_date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `document` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `status` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `supplier_bill_basic`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `supplier_bill_basic` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `invoice_no` varchar(100) NOT NULL,
  `date` datetime NOT NULL,
  `supplier_id` int(11) DEFAULT NULL,
  `file` varchar(200) NOT NULL,
  `total` float(10,2) NOT NULL,
  `tax` float(10,2) NOT NULL,
  `discount` float(10,2) NOT NULL,
  `net_amount` float(10,2) NOT NULL,
  `note` text DEFAULT NULL,
  `payment_mode` varchar(30) DEFAULT NULL,
  `cheque_no` varchar(255) DEFAULT NULL,
  `cheque_date` date DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL,
  `received_by` int(11) DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `attachment_name` varchar(255) DEFAULT NULL,
  `payment_note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `cheque_attachment` text DEFAULT NULL,
  `cheque_attachment_name` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `supplier_id` (`supplier_id`),
  KEY `received_by` (`received_by`),
  KEY `index_total` (`total`),
  KEY `index_tax` (`tax`),
  KEY `index_discount` (`discount`),
  KEY `index_net_amount` (`net_amount`),
  KEY `index_payment_mode` (`payment_mode`),
  KEY `index_cheque_no` (`cheque_no`),
  KEY `index_cheque_date` (`cheque_date`),
  KEY `index_payment_date` (`payment_date`),
  CONSTRAINT `supplier_bill_basic_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `medicine_supplier` (`id`) ON DELETE CASCADE,
  CONSTRAINT `supplier_bill_basic_ibfk_2` FOREIGN KEY (`received_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `supplier_bill_basic`
ALTER TABLE `supplier_bill_basic`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `invoice_no` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `supplier_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `file` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `total` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `tax` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `discount` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `net_amount` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_mode` varchar(30) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_no` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `received_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment_name` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  ADD COLUMN IF NOT EXISTS `cheque_attachment` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_attachment_name` text DEFAULT NULL;

-- --------------------------------------------------
-- Table structure for `symptoms`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `symptoms` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `symptoms_title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `type` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_symptoms_title` (`symptoms_title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `symptoms`
ALTER TABLE `symptoms`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `symptoms_title` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `symptoms_classification`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `symptoms_classification` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `symptoms_type` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_symptoms_type` (`symptoms_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `symptoms_classification`
ALTER TABLE `symptoms_classification`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `symptoms_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `system_notification`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `system_notification` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `notification_title` varchar(200) NOT NULL,
  `notification_type` varchar(50) NOT NULL,
  `notification_desc` text DEFAULT NULL,
  `notification_for` varchar(50) NOT NULL,
  `role_id` int(11) DEFAULT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `date` datetime NOT NULL,
  `is_active` varchar(10) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_notification_title` (`notification_title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `system_notification`
ALTER TABLE `system_notification`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `notification_title` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `notification_type` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `notification_desc` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `notification_for` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `role_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `receiver_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `system_notification_setting`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `system_notification_setting` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `event` varchar(100) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `staff_message` text DEFAULT NULL,
  `is_staff` int(11) NOT NULL DEFAULT 1,
  `patient_message` text DEFAULT NULL,
  `is_patient` int(11) NOT NULL DEFAULT 0,
  `variables` text DEFAULT NULL,
  `url` varchar(255) NOT NULL,
  `patient_url` varchar(255) NOT NULL,
  `notification_type` varchar(255) NOT NULL,
  `is_active` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_event` (`event`),
  KEY `index_is_staff` (`is_staff`),
  KEY `index_is_patient` (`is_patient`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `system_notification_setting`
ALTER TABLE `system_notification_setting`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `event` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `subject` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `staff_message` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_staff` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `patient_message` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_patient` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `variables` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `url` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_url` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `notification_type` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` int(11) NOT NULL DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `system_notification_setting`
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('1', 'notification_appointment_created', 'New Appointment Created', 'Appointment has been created for Patient: {{patient_name}} ({{patient_id}}). Appointment Date: {{appointment_date}}  With Doctor Name: {{doctor_name}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) your appointment has been created with Doctor: {{doctor_name}}.', '1', '{{appointment_date}} {{patient_name}} {{patient_id}} {{doctor_name}} {{message}}', '', '', 'appointment', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('2', 'appointment_approved', 'Appointment Status', 'Patient: {{patient_name}} ({{patient_id}}) appointment status is {{appointment_status}} with Doctor:  {{doctor_name}} Date: {{appointment_date}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) your appointment status is {{appointment_status}} Date: {{appointment_date}} with Doctor {{doctor_name}}.', '1', '{{appointment_date}} {{patient_name}} {{patient_id}} {{doctor_name}} {{message}} {{appointment_status}}', '', '', 'appointment', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('3', 'opd_visit_created', 'New OPD Visit Created', 'OPD Visit has been created for patient: {{patient_name}} ({{patient_id}}) with doctor: {{doctor_name}}. Patient Symptoms Details are {{symptoms_description}} and any known allergies: {{any_known_allergies}} .', '1', 'Dear: {{patient_name}} ({{patient_id}}) your OPD visit has been created.  Your Symptoms Details are {{symptoms_description}} and any known allergies: {{any_known_allergies}}. ', '1', '{{patient_name}} {{patient_id}} {{symptoms_description}} {{any_known_allergies}} {{appointment_date}} {{doctor_name}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('4', 'notification_opd_prescription_created', 'New OPD Prescription Created', 'New OPD prescription has been created for Patient: {{patient_name}} ({{patient_id}}) Checkup ID: ({{checkup_id}}). Prescription {{prescription_no}} prescribe by {{prescribe_by}}.  \r\n\r\n Prescription Details.\r\n(1) Finding Description: {{finding_description}}\r\n(2) Medicine Details: {{medicine}}\r\n(3) Radiology Test: {{radilogy_test}}\r\n(4) Pathology Test: {{pathology_test}}', '1', 'Dear {{patient_name}} ({{patient_id}}) Checkup ID: ({{checkup_id}}) your OPD ({{opd_no}}) prescription has been created . Please Check your finding details {{finding_description}} prescribe by {{prescribe_by}}.\r\n\r\nPlease Check prescription details. \r\n(1) Medicines Details: {{medicine}}\r\n(2) Radiology Test: {{radilogy_test}}\r\n(3) Pathology Test: {{pathology_test}}', '1', '{{prescription_no}} {{opd_no}} {{checkup_id}} {{finding_description}} {{medicine}} {{radilogy_test}} {{pathology_test}} {{prescribe_by}} {{generated_by}} {{patient_name}} {{patient_id}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('5', 'add_opd_patient_charge', 'Add OPD Patient Charge', 'New OPD charges added in OPD Number: ({{opd_no}}) For Patient: {{patient_name}} ({{patient_id}}). In OPD applied charges is {{charge_type}}, charge category {{charge_category}} and charge Name {{charge_name}} quantity {{qty}}. Total net payable bill amount is {{net_amount}} date {{date}}', '1', 'Dear {{patient_name}}({{patient_id}}) OPD Number ({{opd_no}}) . In OPD applied charge name {{charge_type}} , category {{charge_category}},  charge name {{charge_name}} quantity {{qty}} and your net payable bill amount is {{net_amount}} Date {{date}}.', '1', '{{patient_name}} {{patient_id}}  {{opd_no}} {{charge_type}} {{charge_category}} {{charge_name}} {{qty}} {{net_amount}} {{date}} {{doctor_name}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('6', 'add_opd_payment', 'Add OPD Payment', 'New OPD payment has been received from Patient: {{patient_name}}({{patient_id}}) OPD Number: ({{opd_no}}) transaction id: {{transaction_id}} payment date: {{date}} payment amount: {{amount}} payment mode: {{payment_mode}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) your payment successfully received. OPD Number: {{opd_no}} transaction id: {{transaction_id}} payment date: {{date}} payment amount: ${{amount}} payment mode: {{payment_mode}}. ', '1', '{{patient_name}} {{patient_id}} {{opd_no}} {{date}} {{amount}} {{payment_mode}} {{transaction_id}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('7', 'add_opd_medication_dose', 'New OPD Medication Dose', 'Consultant Doctor {{doctor_name}} has given medicine {{medicine_name}} Category is {{medicine_category}} Dosage {{dosage}} for OPD patient number is  {{opd_no}} patient name is {{patient_name}} medicine time  {{date}} {{time}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) OPD Number: {{opd_no}} you have been given the Medicine is {{medicine_name}} Dose ({{dosage}}) medicine time {{date}} {{time}}.', '1', '{{patient_name}} {{patient_id}}  {{opd_no}} {{case_id}} \r\n{{date}} {{time}}  {{medicine_name}} {{dosage}} {{medicine_category}}  {{doctor_name}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('8', 'add_nurse_note', 'New IPD Nurse Note', 'Add New Nurse Note for IPD Number: ({{ipd_no}}) Patient: {{patient_name}} ({{patient_id}}) Case ID: {{case_id}} with consultant doctor  {{doctor_name}}. \r\n\r\nNurse Note Details:\r\n(1) Nurse Name: {{nurse_name}} ({{nurse_id}})\r\n(2) Note: {{note}}\r\n(3) Comment: {{comment}}', '1', 'Dear {{patient_name}} ({{patient_id}}) IPD Number: ({{ipd_no}}) and Case ID: {{case_id}} your consultant doctor is {{doctor_name}}. \r\n\r\nNurse Note Details:\r\n(1) Nurse Name: {{nurse_name}} ({{nurse_id}})\r\n(2) Note: {{note}}\r\n(3) Comment: {{comment}}', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{case_id}} {{doctor_name}} {{date}} {{nurse_name}} {{nurse_id}} {{note}} {{comment}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('9', 'move_in_ipd_from_opd', 'Patient Move in IPD From OPD', 'Patient {{patient_name}} ({{patient_id}}) move in IPD From OPD. Symptoms Details: {{symptoms_description}} and known allergies is  {{any_known_allergies}}. The patient is being shifted from opd to ipd whose consultant doctor is {{doctor_name}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) you have been shifted from OPD to IPD consultant doctor is {{doctor_name}}. Check your symptoms details {{symptoms_description}} and known allergies {{any_known_allergies}}.\r\n\r\n', '1', '{{patient_name}} {{patient_id}} {{symptoms_description}} {{any_known_allergies}} {{appointment_date}} {{doctor_name}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('10', 'add_opd_operation', 'New OPD Operation', 'OPD Number: ({{opd_no}}) Patient: {{patient_name}} ({{patient_id}}) Case id: {{case_id}} has been shifted to the operation ward. Consultant Doctor is {{doctor_name}} .\r\n\r\nOperation Details.\r\nOperation Name: {{operation_name}}\r\nOperation Date: {{operation_date}}', '1', 'Dear {{patient_name}} {{patient_id}} your operation {{operation_name}} date is on {{operation_date}} and your consultant doctor is {{doctor_name}}.', '1', '{{patient_name}} {{patient_id}} {{opd_no}} {{case_id}} {{operation_name}} {{operation_date}} {{doctor_name}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('11', 'ipd_visit_created', 'New IPD Visit Created', 'IPD Visit has been created for {{patient_name}} ({{patient_id}}) with Doctor: {{doctor_name}}. Patient Symptoms Details are {{symptoms_description}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) your IPD visit has been created .', '1', '{{patient_name}} {{patient_id}} {{symptoms_description}} {{admission_date}} {{doctor_name}} {{bed_location}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('12', 'notification_ipd_prescription_created', 'Notification IPD Prescription Created', 'Prescription({{prescription_no}}) for IPD ({{ipd_no}}) prescribe by: {{priscribe_by}}. \r\n\r\nPrescription  Details-\r\nFinding Description: {{finding_description}}\r\nMedicine Name: {{medicine}}\r\nRadiology Test: {{radilogy_test}}\r\nPathology Test: {{pathology_test}}\r\n{{priscribe_by}}', '1', 'Dear {{patient_name}} {{patient_id}} your IPD prescription number {{prescription_no}} is prescribe by: {{priscribe_by}}. \r\n\r\nPrescription  Details-\r\n Finding Description: {{finding_description}}\r\n Medicine Name : {{medicine}}\r\n Radiology Test: {{radilogy_test}}\r\n Pathology Test: {{pathology_test}}', '1', '{{prescription_no}} {{ipd_no}} {{finding_description}} {{medicine}} {{radilogy_test}} {{pathology_test}} {{priscribe_by}} {{generated_by}} {{patient_name}} {{patient_id}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('14', 'add_ipd_operation', 'Add IPD Operation', 'Patient Name : {{patient_name}} ({{patient_id}}) IPD Number : {{ipd_no}} Case Id : {{case_id}} has been shifted to the operation ward. Whose doctor is {{doctor_name}}.\r\n\r\nOperation Details-\r\n(1) Operation Name: {{operation_name}}\r\n(2) Operation  Date:  {{operation_date}}', '1', 'Dear {{patient_name}} ({{patient_id}}) your operation {{operation_name}} date is on {{operation_date}} with {{doctor_name}}.', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{case_id}} {{operation_name}} {{operation_date}} {{doctor_name}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('15', 'add_ipd_generate_bill', 'Add IPD Generate Bill', 'Generated bill for IPD Number {{ipd_no}}  Patient Name {{patient_name}} {{patient_id}} .\r\n\r\nBill Details\r\nTotal Amount {{total}}\r\nNet Amount {{net_amount}}\r\nTax  {{tax}}\r\nPaid Amount   {{paid}}\r\nDue Amount   {{due}}', '1', 'Dear {{patient_name}} {{patient_id}}  your IPD bill is generated for Case Id {{case_id}} .\r\n\r\nBill Details\r\nTotal Amount {{total}}\r\nNet Amount {{net_amount}}\r\nTax  {{tax}}\r\nPaid Amount   {{paid}}\r\nDue Amount   {{due}}', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{case_id}} {{net_amount}} {{total}} {{tax}} {{paid}} {{due}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('16', 'add_ipd_patient_charge', 'Add IPD Patient Charge', 'Add Charge for IPD Patient Name : {{patient_name}} ({{patient_id}}) IPD Number ({{ipd_no}}) has applied charge {{charge_type}}, category  {{charge_category}}, and Name {{charge_name}} total quantity {{qty}} . Now total net amount {{net_amount}} date {{date}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) IPD Number {{ipd_no}} you have applied charge name is {{charge_type}}, category {{charge_category}} ,charge name {{charge_name}}  and total quantity {{qty}} now your net amount {{net_amount}} and date {{date}}.', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{charge_type}} {{charge_category}} {{charge_name}} {{qty}} {{net_amount}} {{date}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('17', 'add_ipd_payment', 'Add IPD Payment', 'Payment has been received from Patient Name: {{patient_name}} ({{patient_id}}) IPD NO: {{ipd_no}} transaction id: {{transaction_id}} payment date: {{date}} payment amount: {{amount}} payment mode: {{payment_mode}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) IPD: {{ipd_no}} we have received your payment amount ({{amount}}) transaction id: {{transaction_id}} payment date: {{date}} payment mode: {{payment_mode}} .', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{date}} {{amount}} {{payment_mode}} {{transaction_id}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('18', 'add_ipd_medication_dose', 'Add IPD Medication Dose', 'Doctor {{doctor_name}}  has given medicine {{medicine_name}} Category is {{medicine_category}} Dosage {{dosage}} to Patient:  {{patient_name}} {{patient_id}} at {{date}} {{time}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) IPD Number {{ipd_no}} you have been given the {{medicine_name}} dose {{dosage}} of medicine at {{date}} {{time}}.', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{case_id}} {{date}} {{time}} {{medicine_name}} {{dosage}} {{medicine_category}} {{doctor_name}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('20', 'add_consultant_register', 'Add Consultant Register', 'New Consultant Register: {doctor_name}} has been added  some instructions: {{instruction}} on date {{applied_date}} for the patients {{patient_name}} ({{patient_id}}) of IPD {{ipd_no}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) IPD Number: ({{ipd_no}}). Consultant: {{doctor_name}} has added some instructions: {{instruction}} on applied date {{applied_date}}.', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{case_id}} {{applied_date}} {{instruction_date}} {{doctor_name}} {{instruction}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('22', 'pharmacy_generate_bill', 'Pharmacy Generate Bill', 'Pharmacy Bill Generated for Patient: {{patient_name}} ({{patient_id}}) Case ID: {{case_id}}.\r\n\r\nPharmacy Bill Details-\r\nTotal Amount: {{total}}\r\nNet Amount: {{net_amount}}\r\nDiscount: {discount}} \r\nTax: {{tax}}\r\nPaid Amount  $ {{paid}}\r\nDue Amount  $ {{due_amount}}', '1', 'Dear {{patient_name}} {{patient_id}} your pharmacy bill is generated. \r\n\r\nBill Details-\r\nTotal Amount: {{total}}\r\nNet Amount: {{net_amount}}\r\nDiscount: {{discount}}\r\nTax: {{tax}}\r\nPaid Amount: {{paid}}\r\nDue Amount: {{due_amount}}', '1', '{{patient_name}} {{patient_id}} {{case_id}} {{bill_no}} {{medicine_details}} {{doctor_name}} {{total}} {{discount}} {{tax}} {{net_amount}} {{date}} {{paid}} {{due_amount}}', '', '', 'pharmacy', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('23', 'add_medicine', 'Add Medicine', 'New Add Medicine Details: \r\n\r\nMedicine Name  {{medicine_name}} , \r\nMedicine Category  {{medicine_category}} ,\r\nMedicine Company  {{medicine_company}} ,\r\nMedicine Composition  {{medicine_composition}} ,\r\nMedicine Group {{medicine_group}} , \r\nUnit {{unit}} ,\r\nPacking  {{unit_packing}} ,', '1', '', '0', '{{medicine_name}} {{medicine_category}} {{medicine_company}} {{medicine_composition}} {{medicine_group}} {{unit}} {{unit_packing}}', '', '', 'pharmacy', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('24', 'add_bad_stock', 'Add Bad Stock', 'Add Bad Stock Details :\r\n\r\nBatch No {{batch_no}}\r\nExpiry Date  {{expiry_date}}\r\nOutward Date   {{outward_date}}  \r\n Total Qty  {{qty}}', '1', '', '0', '{{batch_no}} {{expiry_date}} {{outward_date}} {{qty}}', '', '', 'pharmacy', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('25', 'purchase_medicine', 'Purchase Medicine', 'Purchase Medicine Details :\r\nSupplier Name: {{supplier_name}} \r\nMedicine Details: {{medicine_details}}\r\nPurchase Date: {{purchase_date}}\r\nInvoice Number:  {{invoice_number}}\r\nTotal: {{total}}\r\nDiscount: {{discount}} \r\nTax: {{tax}}\r\nNet Amount: {{net_amount}}', '1', '', '0', '{{supplier_name}} {{medicine_details}} {{purchase_date}} {{invoice_number}} {{total}} {{discount}} {{tax}} {{net_amount}}', '', '', 'pharmacy', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('26', 'pathology_investigation', 'Pathology Investigation', 'Pathology Test Report for Patient: {{patient_name}} ({{patient_id}}) case id: {{case_id}}. Pathology test assign by {{doctor_name}}. pathology charge- total amount {{total}}, discount {{discount}} ,tax {{tax}}  net amount is {{net_amount}} and total paid amount {{paid_amount}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) case id: {{case_id}}. Your pathology test bill number is {{bill_no}} and total amount {{total}}, tax {{tax}}, discount {{discount}} so now your net amount is {{net_amount}}.  You have paid your total amount {{paid_amount}}.', '1', '{{patient_name}} {{patient_id}} {{case_id}} {{bill_no}} {{date}} {{doctor_name}}  {{total}} {{discount}} {{tax}} {{net_amount}} {{paid_amount}}', '', '', 'pathology', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('27', 'pathology_sample_collection', 'Pathology Sample Collection', 'Pathology Bill Number {{bill_no}} Patient: {{patient_name}} ({{patient_id}}) Case id: {{case_id}}. Sample Collected  by  {{sample_collected_person_name}} on {{collected_date}} from {{pathology_center}} and report expected date is {{expected_date}}.', '1', 'Dear {{patient_name}} {{patient_id}} Case id: {{case_id}}  your pathology test sample collected by {{sample_collected_person_name}} on {{collected_date}} from {{pathology_center}} . Pathology Test report expected date {{expected_date}}. ', '1', '{{patient_name}} {{patient_id}} {{case_id}} {{bill_no}} {{test_name}} {{sample_collected_person_name}} {{collected_date}} {{pathology_center}} {{expected_date}} {{doctor_name}}', '', '', 'pathology', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('28', 'pathology_test_report', 'Pathology Test Report', 'Pathology Test Report Bill Number {{bill_no}} for Patient Name is {{patient_name}} {{patient_id}} Case id {{case_id}} and test approved by {{approved_by}} on {{approve_date}} . Pathology Test {{test_name}} sample collected by {{sample_collected_person_name}} on {{collected_date}} from {{pathology_center}} and Expected date {{expected_date}} . {{doctor_name}}', '1', 'Dear {{patient_name}} {{patient_id}} Case id  {{case_id}}. Your Pathology Test {{test_name}} sample collected by {{sample_collected_person_name}} on  {{collected_date}} from {{pathology_center}} .', '1', '{{patient_name}} {{patient_id}} {{case_id}} {{bill_no}} {{test_name}} {{sample_collected_person_name}} {{collected_date}} {{pathology_center}} {{expected_date}} {{approved_by}} {{approve_date}} {{doctor_name}}', '', '', 'pathology', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('29', 'radiology_investigation', 'Radiology Investigation', 'Radiology Test Report for Patient: {{patient_name}} ({{patient_id}}) case id: {{case_id}}. Radiology test assign by {{doctor_name}}. Test Charge total amount {{total}}, total discount {{discount}}, tax {{tax}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) case id: {{case_id}}. Your Radiology test bill number is {{bill_no}},  total bill amount {{total}} tax {{tax}}, discount {{discount}} so now your net amount {{net_amount}} and total paid amount is {{paid}}. ', '1', '{{patient_name}} {{patient_id}} {{case_id}} {{bill_no}} {{date}} {{doctor_name}}  {{total}} {{net_amount}} {{paid}} {{discount}} {{tax}}', '', '', 'radiology', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('30', 'radiology_sample_collection', 'Radiology Sample Collection', 'Radiology Bill Number: {{bill_no}} for Patient: {{patient_name}} ({{patient_id}}) Case id: {{case_id}}. Radiology test name is {{test_name}} and sample collected by {{sample_collected_person_name}} on {{collected_date}} from {{radiology_center}} and report expected date is {{expected_date}}.', '1', 'Dear {{patient_name}} {{patient_id}} Case id: {{case_id}}  your radiology test is {{test_name}} and  sample collected by {{sample_collected_person_name}} on {{collected_date}} from {{radiology_center}}. Test report expected date {{expected_date}}. ', '1', '{{patient_name}} {{patient_id}} {{case_id}} {{bill_no}} {{test_name}} {{sample_collected_person_name}} {{collected_date}} {{radiology_center}} {{expected_date}} {{doctor_name}}', '', '', 'radiology', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('31', 'radiology_test_report', 'Radiology Test Report', 'Radiology Bill Number {{bill_no}} Patient Name {{patient_name}} ({{patient_id}}) Case id ( {{case_id}}). Sample Collected  by  {{sample_collected_person_name}} on {{collected_date}} from {{radiology_center}} and Expected date is {{expected_date}}.', '1', 'Dear {{patient_name}} {{patient_id}} Case id ({{case_id}}) your radiology test sample collected by {{sample_collected_person_name}} on {{collected_date}} from  {{radiology_center}}. radiology test report expected date {{expected_date}} .', '1', '{{patient_name}} {{patient_id}} {{case_id}} {{bill_no}} {{test_name}} {{sample_collected_person_name}} {{collected_date}} {{radiology_center}} {{expected_date}} {{approved_by}} {{approved_date}} {{doctor_name}}', '', '', 'radiology', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('32', 'add_bag_stock', 'Add Bag Stock', 'New Add Bag Stock Details- Donor Name: {{donor_name}}, Blood Group: ({{blood_group}}) and contact number {{contact_no}} . Donate bag details blood bag number ({{bag}}) and charge {{charge_name}} donated date {{donate_date}}. Total amount {{total}} discount {{discount}} tax {{tax}} so total net amount is {{net_amount}}.', '1', '', '0', '{{donor_name}} {{blood_group}} {{contact_no}} {{donate_date}} {{bag}} {{charge_name}} {{total}} {{discount}} {{tax}} {{net_amount}}', '', '', 'blood_bank', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('33', 'blood_issue', 'Blood Issue', 'Blood issue for Bill Number {{bill_no}} Patient: {{patient_name}} ({{patient_id}}) Case Id {{case_id}} . Patient blood group is {{blood_group}} and bag number ({{bag}}) issue on {{issue_date}}, reference by {{reference_name}}. Applied charge name is {{charge_name}} and total amount {{total}}, discount {{discount}}, tax {{tax}}, now total net amount{{net_amount}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) case id: {{case_id}} your bill number {{bill_no}} blood group {{blood_group}} bag number is {{bag}} charge name  {{charge_name}} issue on {{issue_date}} reference by {{reference_name}} .Total amount {{total}}, discount {{discount}}, tax {{tax}} now your total net amount {{net_amount}}.', '1', '{{patient_name}} {{patient_id}} {{case_id}} {{bill_no}} {{issue_date}} {{reference_name}} {{blood_group}} {{bag}} {{charge_name}} {{total}} {{discount}} {{tax}} {{net_amount}} ', '', '', 'blood_bank', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('34', 'add_component_of_blood', 'Add Component of Blood', '{{component_name}} component has been added on the bag number {{bag}} of Blood Group {{blood_group}} .', '1', '', '0', '{{blood_group}} {{bag}} {{ component_name}} {{component_bag}}', '', '', 'blood_bank', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('35', 'component_issue', 'Component Issue', 'Component Issue for  Bill Number {{bill_no}} Patient Name is {{patient_name}} ({{patient_id}}) Case Id: {{case_id}}.  Blood group {{blood_group}} Component: {{component}}, bag number {{bag}} issue on {{issue_date}}  reference by {{reference_name}}. Applied charge name {{charge_name}} total amount {{total}}  discount {{discount}} tax {{tax}} now total net amount {{net_amount}}.', '1', 'Dear {{patient_name}} ({{patient_id}}) {{case_id}} you have issued a component {{component}} Bag number is {{bag}}  blood group is {{blood_group}} issue on  {{issue_date}} reference by {{reference_name}} . Total amount {{total}} Discount {{discount}} Tax {{tax}} now your total net amount  is {{net_amount}}.', '1', '{{patient_name}} {{patient_id}} {{case_id}} {{bill_no}} {{issue_date}} {{reference_name}} {{blood_group}} {{component}} {{bag}} {{charge_name}} {{total}} {{discount}} {{tax}} {{net_amount}} ', '', '', 'blood_bank', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('36', 'live_opd_consultation_add', 'Live OPD Consultation Add', 'Live Consultation for  OPD {{opd_no}} Patient  Name {{patient_name}} {{patient_id}}  with Consultant Doctor {{doctor_name}} {{doctor_id}} . Live consulatent Title  {{consultation_title}} Date {{consultation_date}} minutes {{consultation_date}} {{consultation_duration_minutes}}.', '1', 'Dear {{patient_name}} {{patient_id}} your live consultation subject {{consultation_title}} date {{consultation_date}} minute {{consultation_duration_minutes}}  with Consultant Doctor {{doctor_name}} ({{doctor_id}}).', '1', '{{patient_name}} {{patient_id}} {{consultation_title}} {{consultation_date}} {{consultation_duration_minutes}}  {{opd_no}} {{checkup_id}} {{doctor_id}} {{doctor_name}}', '', '', 'live_consultation', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('37', 'live_opd_consultation_start', 'Live Opd Consultation Start', 'patient_name: {{patient_name}} patient_id: {{patient_id}} consultation_title: {{consultation_title}} consultation_date: {{consultation_date}}  consultation_duration_minutes: {{consultation_duration_minutes}} opd_no: {{opd_no}} checkup_id: {{checkup_id}} doctor_name: {{doctor_name}}', '1', 'patient_name: {{patient_name}} patient_id: {{patient_id}} consultation_title: {{consultation_title}} consultation_date: {{consultation_date}}  consultation_duration_minutes: {{consultation_duration_minutes}} opd_no: {{opd_no}} checkup_id: {{checkup_id}} doctor_name: {{doctor_name}}', '1', '{{patient_name}} {{patient_id}} {{consultation_title}} {{consultation_date}} {{consultation_duration_minutes}}  {{opd_no}} {{checkup_id}} {{doctor_name}}', '', '', 'live_consultation', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('38', 'live_meeting_start', 'Live Meeting Start', 'Live Meeting has been created for Staff: {{staff_list}}  Meeting Title is {{meeting_title}}  and Meeting Date {{meeting_date}} Meeting Duration Minutes: {{meeting_duration_minutes}}.', '1', '', '0', '{{meeting_title}} {{meeting_date}} {{meeting_duration_minutes}} {{staff_list}}', '', '', 'live_consultation', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('39', 'live_meeting_add', 'Live Meeting Add', 'Live Meeting Created for Staff {{staff_list}} and  Meeting Title is {{meeting_title}} on Meeting Date {{meeting_date}} Meeting Duration Minutes{{meeting_duration_minutes}} .', '1', '', '0', '{{meeting_title}} {{meeting_date}} {{meeting_duration_minutes}} {{staff_list}}', '', '', 'live_consultation', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('40', 'add_referral_payment', 'Add Referral Payment', 'Patient Name {{patient_name}} ({{patient_id}}) in {{patient_type}} Bill number {{bill_no}} and patient bill amount is {{patient_bill_amount}}. Commission percentage of total bill {{commission_percentage}}. Commission amount {{commission_amount}} has been given to the payee {{payee}}.', '1', '', '0', '{{patient_name}} {{patient_id}} {{patient_type}} {{bill_no}} {{patient_bill_amount}} {{payee}} {{commission_percentage}} {{commission_amount}}', '', '', 'referral', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('41', 'patient_certificate_generate', 'Patient Certificate Generate', 'Patient Name {{patient_name}} {{patient_id}} certificate {{certificate_name}} has been generated. OPD/ IPD number {{opd_ipd_no}}.', '1', 'Dear Patient {{patient_name}} {{patient_id}} OPD / IPD number is {{opd_ipd_no}}  your certificate {{certificate_name}} has been generated.', '1', '{{patient_name}} {{patient_id}} {{opd_ipd_no}} {{certificate_name}}', '', '', 'certificate', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('42', 'patient_id_card_generate', 'remaining', 'ID Card is generated for Patient Name {{patient_name}} {{patient_id}} .', '1', 'Dear {{patient_name}} {{patient_id}} your id card is generated .', '1', '{{patient_name}} {{patient_id}}  {{id_card_template}}', '', '', 'certificate', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('43', 'generate_staff_id_card', 'Generate Staff ID Card', 'Staff ID card is generated for Role: {{role}}, staff name {{staff_name}} suename {{staff_surname}} employee id: {{employee_id}}.', '1', '', '0', '{{role}} {{staff_name}} {{staff_surname}} {{employee_id}} {{id_card_template}}', '', '', 'certificate', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('44', 'create_ambulance_call', 'Create Ambulance Call', '{{patient_name}} {{patient_id}} has booked an ambulance on {{date}} his charge name {{charge_name}} tax {{tax}}  net amount {{net_amount}} and total paid  amount {{paid_amount}}.\r\n\r\nAmbulance Details \r\n\r\nVehicle Model  {{vehicle_model}}\r\nDriver Name  {{driver_name}}', '1', 'Dear {{patient_name}} {{patient_id}} your ambulance is booked on {{date}} . Charge applied {{charge_name}}, tax {{tax}} net amount is {{net_amount}} and your paid amount is {{paid_amount}} .\r\n\r\nAmbulance Details-\r\nVehicle Model: {{vehicle_model}}\r\nDriver Name: {{driver_name}}', '1', '{{patient_name}} {{patient_id}} {{vehicle_model}} {{driver_name}} {{date}} {{charge_name}} {{tax}} {{net_amount}} {{paid_amount}}', '', '', 'ambulance', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('45', 'add_birth_record', 'Add Birth Record', 'Patient {{mother_name}} ({{mother_id}}) has given birth to a new baby {{child_name}} on {{birth_date}}.', '1', 'Dear {{mother_name}} {{mother_id}} case id : {{case_id}} your baby {{child_name}} is born on {{birth_date}}.', '1', '{{mother_name}} {{mother_id}} {{child_name}} {{birth_date}} {{case_id}}', '', '', 'birth_death_record', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('46', 'add_death_record', 'Add Death Record', 'Patient {{patient_name}} ({{patient_id}}) Case id :{{case_id}} has died on {{death_date}}.', '1', '', '0', '{{case_id}} {{patient_name}} {{patient_id}} {{death_date}}', '', '', 'birth_death_record', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('47', 'staff_enabale_disable', 'Staff Enabale/Disable', 'Staff Name: {{staff_name}} surname: {{staff_surname}} Employment ID: ({{employee_id}}) has been {{status}}.', '1', '', '0', '{{staff_name}} {{staff_surname}} {{employee_id}} {{status}}', '', '', 'human_resource', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('48', 'staff_generate_payroll', 'Staff Generate Payroll', 'Payroll Generated for  Month {{month}} year {{year}}  Role {{role}} . Basic Salary is {{basic_salary}} Earning  {{earning}} Deduction {{deduction}} Gross salary  {{gross_salary}}.  Now Total Net Salary {{net_salary}}.', '1', '', '0', '{{role}} {{month}} {{year}} {{basic_salary}} {{earning}} {{deduction}} {{gross_salary}} {{tax_amount}} {{net_salary}}', '', '', 'human_resource', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('49', 'staff_leave', 'Staff Leave', 'Staff {{staff_name}} {{staff_surname}} ({{employee_id}}) has applied leave on Date {{apply_date}} for leave {{days}} days. date {{leave_date}} . Currently Leave Status is {{leave_status}} .', '1', '', '0', '{{apply_date}} {{leave_type}} {{leave_date}} {{days}} {{staff_name}} {{staff_surname}} {{employee_id}}\r\n{{leave_status}}', '', '', 'human_resource', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('50', 'staff_leave_status', 'Staff Leave Status', 'Staff Name {{staff_name}} {{staff_surname}} {{employee_id}} has applied leave for {{days}} days. leave date: {{leave_date}}, Leave Status:  {{leave_status}}.', '1', '', '0', '{{apply_date}} {{leave_type}} {{leave_date}} {{days}} {{staff_name}} {{staff_surname}} {{employee_id}}\r\n{{leave_status}}', '', '', 'human_resource', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('51', 'live_ipd_consultation_add', 'Live IPD Consultation Add', 'Live Consultation for IPD {{ipd_no}} Patient  Name {{patient_name}} {{patient_id}} with Consultant Doctor {{doctor_name}} {{doctor_id}} . Live consulatent Title  {{consultation_title}} Date {{consultation_date}} minutes {{consultation_date}} {{consultation_duration_minutes}}.', '1', 'Dear {{patient_name}} {{patient_id}} your live consultation subject {{consultation_title}} date {{consultation_date}} minute {{consultation_duration_minutes}}  with Consultant Doctor {{doctor_name}} ({{doctor_id}}).', '1', '{{patient_name}} {{patient_id}} {{consultation_title}} {{consultation_date}} {{consultation_duration_minutes}} \r\n{{ipd_no}} {{doctor_id}} {{doctor_name}}', '', '', 'live_consultation', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('52', 'live_ipd_consultation_start', 'Live IPD Consultation Start', 'IPD No {{ipd_no}} Patient Name {{patient_name}} {{patient_id}}. Live Consultation Doctor {{doctor_name}}. \r\n\r\nLive Consultation Details.\r\nConsultation Title {{consultation_title}}\r\nConsultation Date  {{consultation_date}}\r\nConsultation Duration Minutes  {{consultation_duration_minutes}}', '1', 'Dear patient patient_name: {{patient_name}} patient_id: {{patient_id}} , your live consultation consultation_title: {{consultation_title}} has been scheduled on Consultation Date: {{consultation_date}} for the duration of consultation_duration_minutes: {{consultation_duration_minutes}} minute, ipd_no: {{ipd_no}} and your consultant doctor doctor_name: {{doctor_name}}  please do not share the link to any body.', '1', '{{patient_name}} {{patient_id}} {{consultation_title}} {{consultation_date}} {{consultation_duration_minutes}}  {{ipd_no}} {{doctor_name}}', '', '', 'live_consultation', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('53', 'add_ipd_discharge_patient', 'Add IPD Discharge Patient', 'IPD Patient: {{patient_name}}({{patient_id}}) status: ({{discharge_status}}) on {{discharge_date}}.', '1', 'Dear {{patient_name}} {{patient_id}} you have been {{discharge_status}} on {{discharge_date}}.', '1', '{{patient_name}} {{patient_id}} {{discharge_status}} {{discharge_date}} {{ipd_no}} {{case_id}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('54', 'add_opd_discharge_patient', 'Add OPD Discharge Patient', 'OPD Patient {{patient_name}} {{patient_id}} discharge status: {discharge_status}} on {{discharge_date}}.', '1', '\r\nDear {{patient_name}} {{patient_id}} you have been {{discharge_status}} on {{discharge_date}}.', '1', '{{patient_name}} {{patient_id}} {{discharge_status}} {{discharge_date}} {{opd_no}} {{case_id}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('55', 'add_payroll_payment', 'Add Payroll Payment', 'Month {{month}} salary amount {{payment_amount}} has been given to staff name {{staff}} on date {{payment_date}}.', '1', 'staff: {{staff}} payment_amount: {{payment_amount}} month: {{month}} year: {{year}} payment_mode: {{payment_mode}} payment_date: {{payment_date}}\r\n', '0', '{{staff}} {{payment_amount}} {{month}} {{year}} {{payment_mode}} {{payment_date}}', '', '', 'human_resource', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('56', 'add_opd_generate_bill', 'Add OPD Generate Bill', 'Generated bill for OPD Number {{opd_id}}  Patient Name {{patient_name}} {{patient_id}} .\r\n\r\nBill Details\r\nTotal Amount {{total}}\r\nNet Amount {{net_amount}}\r\nTax  {{tax}}\r\nPaid Amount   {{paid}}\r\nDue Amount   {{due}}', '1', 'Dear {{patient_name}} {{patient_id}}  your OPD bill is generated for Case Id {{case_id}} .\r\n\r\nBill Details\r\nTotal Amount {{total}}\r\nNet Amount {{net_amount}}\r\nTax  {{tax}}\r\nPaid Amount   {{paid}}\r\nDue Amount   {{due}}', '1', '{{patient_name}} {{patient_id}} {{opd_id}} {{case_id}} {{net_amount}} {{total}} {{tax}} {{paid}} {{due}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('57', 'patient_consultation_add', 'Patient Consultation Add', 'Live Consultation for Patient  Name {{patient_name}} {{patient_id}}  with Consultant Doctor {{doctor_name}} . Live consulatent Title  {{consultation_title}} Date {{consultation_date}} minutes {{consultation_date}} {{consultation_duration_minutes}}.', '1', 'Dear {{patient_name}} {{patient_id}} your live consultation subject {{consultation_title}} date {{consultation_date}} minute {{consultation_duration_minutes}}  with Consultant Doctor {{doctor_name}}.', '1', '{{patient_name}} {{patient_id}} {{consultation_title}} {{consultation_date}} {{consultation_duration_minutes}}  {{checkup_id}} {{doctor_name}}', '', '', 'live_consultation', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('58', 'opd_patient_discharge_revert', 'opd_patient_discharge_revert', 'patient_name: {{patient_name}} patient_id: {{patient_id}} discharge_status: {{discharge_status}} discharge_date: {{discharge_date}} opd_no: {{opd_no}} case_id: {{case_id}}', '1', 'patient_name: {{patient_name}} patient_id: {{patient_id}} discharge_status: {{discharge_status}} discharge_date: {{discharge_date}} opd_no: {{opd_no}} case_id: {{case_id}}', '1', '{{patient_name}} {{patient_id}} {{discharge_status}} {{discharge_date}} {{opd_no}} {{case_id}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('59', 'ipd_patient_discharge_revert', 'ipd_patient_discharge_revert', 'patient_name: {{patient_name}} patient_id: {{patient_id}} discharge_status: {{discharge_status}} discharge_date: {{discharge_date}} ipd_no: {{ipd_no}} case_id: {{case_id}}', '1', 'patient_name: {{patient_name}} patient_id: {{patient_id}} discharge_status: {{discharge_status}} discharge_date: {{discharge_date}} ipd_no: {{ipd_no}} case_id: {{case_id}}', '1', '{{patient_name}} {{patient_id}} {{discharge_status}} {{discharge_date}} {{ipd_no}} {{case_id}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('60', 'add_ipd_previous_obstetric_history', 'Add IPD ??Previous Obstetric History', 'IPD  Previous Obstetric History been created for Patient: {{patient_name}} ({{patient_id}}).', '1', 'IPD  Previous Obstetric History been created for Patient: {{patient_name}} ({{patient_id}}). ', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{case_id}} {{place_of_delivery}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('61', 'add_ipd_postnatal_history', 'Add IPD Postnatal History', 'IPD Postnatal History\r\n has been created for Patient: {{patient_name}} ({{patient_id}}).', '1', 'IPD Postnatal History\r\n has been created for Patient: {{patient_name}} ({{patient_id}}).\r\n', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{case_id}} {{labor_time}} {{delivery_time}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('62', 'add_ipd_antenatal', 'Add IPD Antenatal', 'IPD Antenatal has been created for Patient: {{patient_name}} ({{patient_id}}).', '1', 'IPD Antenatal has been created for Patient: {{patient_name}} ({{patient_id}}). \r\n\r\n', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{case_id}} {{date}}', '', '', 'ipd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('63', 'add_opd_antenatal', 'Add OPD Antenatal', 'OPD Antenatal has been created for Patient: {{patient_name}} ({{patient_id}}).', '1', '\r\n OPD Antenatal has been created for Patient: {{patient_name}} ({{patient_id}}).', '1', '{{patient_name}} {{patient_id}} {{opd_no}} {{case_id}} {{date}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');
INSERT IGNORE INTO `system_notification_setting` (`id`, `event`, `subject`, `staff_message`, `is_staff`, `patient_message`, `is_patient`, `variables`, `url`, `patient_url`, `notification_type`, `is_active`, `created_at`, `updated_at`) VALUES ('64', 'opd_new_checkup_created', 'OPD New Checkup Created', 'OPD New Checkup Created {{patient_name}} doctor and admin msg', '1', 'OPD New Checkup Created {{patient_name}} patient mesg', '1', '{{patient_name}} {{patient_id}} {{ipd_no}} {{case_id}} {{place_of_delivery}}', '', '', 'opd', '1', '2021-09-17 02:54:13', '2025-05-10 05:52:30');

-- --------------------------------------------------
-- Table structure for `tax_category`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `tax_category` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `percentage` float(10,2) DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `tax_category`
ALTER TABLE `tax_category`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `percentage` float(10,2) DEFAULT 0.00,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `transactions`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(100) DEFAULT NULL,
  `section` varchar(50) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `opd_id` int(11) DEFAULT NULL,
  `ipd_id` int(11) DEFAULT NULL,
  `pharmacy_bill_basic_id` int(11) DEFAULT NULL,
  `pathology_billing_id` int(11) DEFAULT NULL,
  `radiology_billing_id` int(11) DEFAULT NULL,
  `blood_donor_cycle_id` int(11) DEFAULT NULL,
  `blood_issue_id` int(11) DEFAULT NULL,
  `ambulance_call_id` int(11) DEFAULT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `attachment` text DEFAULT NULL,
  `attachment_name` text DEFAULT NULL,
  `amount_type` varchar(10) DEFAULT NULL,
  `amount` float(10,2) DEFAULT NULL,
  `processing_charge_type` varchar(255) NOT NULL,
  `gateway_processing_charge` float(10,2) NOT NULL,
  `payment_mode` varchar(100) DEFAULT NULL,
  `cheque_no` varchar(100) DEFAULT NULL,
  `cheque_date` date DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL,
  `note` text DEFAULT NULL,
  `received_by` int(11) DEFAULT NULL,
  `bill_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `opd_id` (`opd_id`),
  KEY `ipd_id` (`ipd_id`),
  KEY `pharmacy_bill_basic_id` (`pharmacy_bill_basic_id`),
  KEY `pathology_billing_id` (`pathology_billing_id`),
  KEY `radiology_billing_id` (`radiology_billing_id`),
  KEY `blood_donor_cycle_id` (`blood_donor_cycle_id`),
  KEY `blood_issue_id` (`blood_issue_id`),
  KEY `ambulance_call_id` (`ambulance_call_id`),
  KEY `appointment_id` (`appointment_id`),
  KEY `bill_id` (`bill_id`),
  KEY `idx_type` (`type`),
  KEY `idx_patient_id` (`patient_id`),
  KEY `index_type` (`type`),
  KEY `index_section` (`section`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_10` FOREIGN KEY (`ambulance_call_id`) REFERENCES `ambulance_call` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_11` FOREIGN KEY (`appointment_id`) REFERENCES `appointment` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_12` FOREIGN KEY (`bill_id`) REFERENCES `bill` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_3` FOREIGN KEY (`opd_id`) REFERENCES `opd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_4` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_5` FOREIGN KEY (`pharmacy_bill_basic_id`) REFERENCES `pharmacy_bill_basic` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_6` FOREIGN KEY (`pathology_billing_id`) REFERENCES `pathology_billing` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_7` FOREIGN KEY (`radiology_billing_id`) REFERENCES `radiology_billing` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_8` FOREIGN KEY (`blood_donor_cycle_id`) REFERENCES `blood_donor_cycle` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_9` FOREIGN KEY (`blood_issue_id`) REFERENCES `blood_issue` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `transactions`
ALTER TABLE `transactions`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `section` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `opd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_bill_basic_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_billing_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_billing_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `blood_donor_cycle_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `blood_issue_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ambulance_call_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `appointment_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment_name` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount_type` varchar(10) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `processing_charge_type` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `gateway_processing_charge` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `payment_mode` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_no` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `received_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bill_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `transactions_processing`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `transactions_processing` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `gateway_ins_id` int(11) NOT NULL,
  `type` varchar(100) DEFAULT NULL,
  `section` varchar(50) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `case_reference_id` int(11) DEFAULT NULL,
  `opd_id` int(11) DEFAULT NULL,
  `ipd_id` int(11) DEFAULT NULL,
  `pharmacy_bill_basic_id` int(11) DEFAULT NULL,
  `pathology_billing_id` int(11) DEFAULT NULL,
  `radiology_billing_id` int(11) DEFAULT NULL,
  `blood_donor_cycle_id` int(11) DEFAULT NULL,
  `blood_issue_id` int(11) DEFAULT NULL,
  `ambulance_call_id` int(11) DEFAULT NULL,
  `appointment_id` int(11) DEFAULT NULL,
  `attachment` varchar(250) DEFAULT NULL,
  `attachment_name` text DEFAULT NULL,
  `amount_type` varchar(10) DEFAULT NULL,
  `amount` float(10,2) DEFAULT NULL,
  `processing_charge_type` varchar(255) NOT NULL,
  `gateway_processing_charge` float(10,2) NOT NULL,
  `payment_mode` varchar(100) DEFAULT NULL,
  `cheque_no` varchar(100) DEFAULT NULL,
  `cheque_date` date DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL,
  `note` text DEFAULT NULL,
  `received_by` int(11) DEFAULT NULL,
  `bill_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `patient_id` (`patient_id`),
  KEY `case_reference_id` (`case_reference_id`),
  KEY `opd_id` (`opd_id`),
  KEY `ipd_id` (`ipd_id`),
  KEY `pharmacy_bill_basic_id` (`pharmacy_bill_basic_id`),
  KEY `pathology_billing_id` (`pathology_billing_id`),
  KEY `radiology_billing_id` (`radiology_billing_id`),
  KEY `blood_donor_cycle_id` (`blood_donor_cycle_id`),
  KEY `blood_issue_id` (`blood_issue_id`),
  KEY `ambulance_call_id` (`ambulance_call_id`),
  KEY `appointment_id` (`appointment_id`),
  KEY `bill_id` (`bill_id`),
  KEY `index_attachment` (`attachment`),
  KEY `index_amount_type` (`amount_type`),
  KEY `index_amount` (`amount`),
  KEY `index_payment_mode` (`payment_mode`),
  KEY `index_cheque_no` (`cheque_no`),
  KEY `index_cheque_date` (`cheque_date`),
  KEY `index_payment_date` (`payment_date`),
  CONSTRAINT `transactions_processing_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_10` FOREIGN KEY (`ambulance_call_id`) REFERENCES `ambulance_call` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_11` FOREIGN KEY (`appointment_id`) REFERENCES `appointment` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_12` FOREIGN KEY (`bill_id`) REFERENCES `bill` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_2` FOREIGN KEY (`case_reference_id`) REFERENCES `case_references` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_3` FOREIGN KEY (`opd_id`) REFERENCES `opd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_4` FOREIGN KEY (`ipd_id`) REFERENCES `ipd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_5` FOREIGN KEY (`pharmacy_bill_basic_id`) REFERENCES `pharmacy_bill_basic` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_6` FOREIGN KEY (`pathology_billing_id`) REFERENCES `pathology_billing` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_7` FOREIGN KEY (`radiology_billing_id`) REFERENCES `radiology_billing` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_8` FOREIGN KEY (`blood_donor_cycle_id`) REFERENCES `blood_donor_cycle` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_processing_ibfk_9` FOREIGN KEY (`blood_issue_id`) REFERENCES `blood_issue` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `transactions_processing`
ALTER TABLE `transactions_processing`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `gateway_ins_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `type` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `section` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `patient_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_reference_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `opd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pharmacy_bill_basic_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pathology_billing_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `radiology_billing_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `blood_donor_cycle_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `blood_issue_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ambulance_call_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `appointment_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment` varchar(250) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `attachment_name` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount_type` varchar(10) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `amount` float(10,2) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `processing_charge_type` varchar(255) NOT NULL,
  ADD COLUMN IF NOT EXISTS `gateway_processing_charge` float(10,2) NOT NULL,
  ADD COLUMN IF NOT EXISTS `payment_mode` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_no` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cheque_date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `received_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bill_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `unit`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `unit` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `unit_name` varchar(100) NOT NULL,
  `unit_type` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_unit_name` (`unit_name`),
  KEY `index_unit_type` (`unit_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `unit`
ALTER TABLE `unit`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `unit_name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `unit_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `unit`
INSERT IGNORE INTO `unit` (`id`, `unit_name`, `unit_type`, `created_at`, `updated_at`) VALUES ('13', 'g/dL', 'Pathology', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `unit` (`id`, `unit_name`, `unit_type`, `created_at`, `updated_at`) VALUES ('14', 'cells/mcL', 'Pathology', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `unit` (`id`, `unit_name`, `unit_type`, `created_at`, `updated_at`) VALUES ('15', 'mg/dL', 'Pathology', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `unit` (`id`, `unit_name`, `unit_type`, `created_at`, `updated_at`) VALUES ('16', 'mIU/L', 'Pathology', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `unit` (`id`, `unit_name`, `unit_type`, `created_at`, `updated_at`) VALUES ('17', 'mm', 'Radiology', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `unit` (`id`, `unit_name`, `unit_type`, `created_at`, `updated_at`) VALUES ('18', 'HU', 'Radiology', '2026-08-14 09:51:56', '2026-08-14 09:51:56');
INSERT IGNORE INTO `unit` (`id`, `unit_name`, `unit_type`, `created_at`, `updated_at`) VALUES ('19', 'Pcs', 'pharmacy', '2026-09-13 02:41:28', '2026-09-13 02:41:28');

-- --------------------------------------------------
-- Table structure for `upload_contents`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `upload_contents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `content_type_id` int(11) NOT NULL,
  `image` text DEFAULT NULL,
  `thumb_path` text DEFAULT NULL,
  `dir_path` varchar(300) DEFAULT NULL,
  `real_name` text NOT NULL,
  `img_name` text DEFAULT NULL,
  `thumb_name` varchar(300) DEFAULT NULL,
  `file_type` varchar(100) NOT NULL,
  `mime_type` text NOT NULL,
  `file_size` varchar(100) NOT NULL,
  `vid_url` text NOT NULL,
  `vid_title` varchar(250) NOT NULL,
  `upload_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `upload_by` (`upload_by`),
  KEY `upload_contents_ibfk_2` (`content_type_id`),
  CONSTRAINT `upload_contents_ibfk_1` FOREIGN KEY (`upload_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `upload_contents_ibfk_2` FOREIGN KEY (`content_type_id`) REFERENCES `content_types` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `upload_contents`
ALTER TABLE `upload_contents`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `content_type_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `image` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `thumb_path` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `dir_path` varchar(300) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `real_name` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `img_name` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `thumb_name` varchar(300) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `file_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `mime_type` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `file_size` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `vid_url` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `vid_title` varchar(250) NOT NULL,
  ADD COLUMN IF NOT EXISTS `upload_by` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `user_theme_preferences`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `user_theme_preferences` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `user_type` enum('staff','patient') NOT NULL,
  `theme_preset` varchar(32) DEFAULT NULL,
  `text_size` varchar(16) DEFAULT NULL,
  `density` varchar(16) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_pref_unique` (`user_id`,`user_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `user_theme_preferences`
ALTER TABLE `user_theme_preferences`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `user_id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `user_type` enum('staff','patient') NOT NULL,
  ADD COLUMN IF NOT EXISTS `theme_preset` varchar(32) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `text_size` varchar(16) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `density` varchar(16) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `userlog`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `userlog` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user` varchar(100) DEFAULT NULL,
  `role` varchar(100) DEFAULT NULL,
  `ipaddress` varchar(100) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `login_datetime` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `userlog`
ALTER TABLE `userlog`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `user` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `role` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipaddress` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `user_agent` varchar(500) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `login_datetime` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `users`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `childs` text DEFAULT NULL,
  `role` varchar(30) NOT NULL,
  `verification_code` varchar(200) NOT NULL,
  `is_active` varchar(10) DEFAULT 'yes',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `users`
ALTER TABLE `users`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `user_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `username` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `password` varchar(255) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `childs` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `role` varchar(30) NOT NULL,
  ADD COLUMN IF NOT EXISTS `verification_code` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `is_active` varchar(10) DEFAULT 'yes',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `users`
INSERT IGNORE INTO `users` (`id`, `user_id`, `username`, `password`, `childs`, `role`, `verification_code`, `is_active`, `created_at`, `updated_at`) VALUES ('1', '2', 'amit.kumar@gmail.com', '$2y$10$cCGgGLw4VX2tkaZSHHW8/.OtUhpxUItmkyDYqV3AiDOO6EuepJub.', NULL, 'patient', '', 'yes', '2026-08-14 09:51:56', '2026-08-14 09:51:56');

-- --------------------------------------------------
-- Table structure for `users_authentication`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `users_authentication` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `users_id` int(11) DEFAULT NULL,
  `token` varchar(200) NOT NULL,
  `expired_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `users_authentication`
ALTER TABLE `users_authentication`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `users_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `token` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `expired_at` datetime NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `vehicles`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `vehicles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `vehicle_no` varchar(20) DEFAULT NULL,
  `vehicle_model` varchar(100) NOT NULL DEFAULT 'None',
  `manufacture_year` varchar(4) DEFAULT NULL,
  `vehicle_type` varchar(100) NOT NULL,
  `driver_name` varchar(50) DEFAULT NULL,
  `driver_licence` varchar(50) NOT NULL DEFAULT 'None',
  `driver_contact` varchar(20) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_vehicle_no` (`vehicle_no`),
  KEY `index_vehicle_model` (`vehicle_model`),
  KEY `index_manufacture_year` (`manufacture_year`),
  KEY `index_vehicle_type` (`vehicle_type`),
  KEY `index_driver_name` (`driver_name`),
  KEY `index_driver_licence` (`driver_licence`),
  KEY `index_driver_contact` (`driver_contact`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `vehicles`
ALTER TABLE `vehicles`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `vehicle_no` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `vehicle_model` varchar(100) NOT NULL DEFAULT 'None',
  ADD COLUMN IF NOT EXISTS `manufacture_year` varchar(4) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `vehicle_type` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `driver_name` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `driver_licence` varchar(50) NOT NULL DEFAULT 'None',
  ADD COLUMN IF NOT EXISTS `driver_contact` varchar(20) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `visit_details`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `visit_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `opd_details_id` int(11) DEFAULT NULL,
  `organisation_id` int(11) DEFAULT NULL,
  `patient_charge_id` int(11) DEFAULT NULL,
  `transaction_id` int(11) DEFAULT NULL,
  `cons_doctor` int(11) DEFAULT NULL,
  `case_type` varchar(200) NOT NULL,
  `appointment_date` datetime DEFAULT NULL,
  `symptoms_type` int(11) DEFAULT NULL,
  `symptoms` text DEFAULT NULL,
  `bp` varchar(100) DEFAULT NULL,
  `height` varchar(100) DEFAULT NULL,
  `weight` varchar(100) DEFAULT NULL,
  `pulse` varchar(200) DEFAULT NULL,
  `temperature` varchar(200) DEFAULT NULL,
  `respiration` varchar(200) DEFAULT NULL,
  `known_allergies` varchar(100) DEFAULT NULL,
  `patient_old` varchar(50) DEFAULT NULL,
  `casualty` varchar(200) DEFAULT NULL,
  `refference` varchar(200) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `note` text DEFAULT NULL,
  `note_remark` mediumtext DEFAULT NULL,
  `payment_mode` varchar(100) NOT NULL,
  `generated_by` int(11) DEFAULT NULL,
  `live_consult` varchar(50) DEFAULT NULL,
  `is_antenatal` int(11) NOT NULL,
  `can_delete` varchar(11) NOT NULL DEFAULT 'yes',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `generated_by` (`generated_by`),
  KEY `opd_details_id` (`opd_details_id`),
  KEY `organisation_id` (`organisation_id`),
  KEY `cons_doctor` (`cons_doctor`),
  KEY `patient_charge_id` (`patient_charge_id`),
  KEY `transaction_id` (`transaction_id`),
  KEY `index_case_type` (`case_type`),
  KEY `index_appointment_date` (`appointment_date`),
  KEY `index_symptoms_type` (`symptoms_type`),
  KEY `index_bp` (`bp`),
  KEY `index_height` (`height`),
  KEY `index_weight` (`weight`),
  KEY `index_pulse` (`pulse`),
  KEY `index_temperature` (`temperature`),
  KEY `index_respiration` (`respiration`),
  KEY `index_known_allergies` (`known_allergies`),
  KEY `index_patient_old` (`patient_old`),
  KEY `index_casualty` (`casualty`),
  KEY `index_refference` (`refference`),
  KEY `index_date` (`date`),
  KEY `index_payment_mode` (`payment_mode`),
  KEY `index_generated_by` (`generated_by`),
  KEY `index_live_consult` (`live_consult`),
  KEY `index_is_antenatal` (`is_antenatal`),
  CONSTRAINT `visit_details_ibfk_1` FOREIGN KEY (`generated_by`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `visit_details_ibfk_2` FOREIGN KEY (`opd_details_id`) REFERENCES `opd_details` (`id`) ON DELETE CASCADE,
  CONSTRAINT `visit_details_ibfk_3` FOREIGN KEY (`organisation_id`) REFERENCES `organisation` (`id`) ON DELETE CASCADE,
  CONSTRAINT `visit_details_ibfk_4` FOREIGN KEY (`cons_doctor`) REFERENCES `staff` (`id`) ON DELETE CASCADE,
  CONSTRAINT `visit_details_ibfk_5` FOREIGN KEY (`patient_charge_id`) REFERENCES `patient_charges` (`id`) ON DELETE SET NULL,
  CONSTRAINT `visit_details_ibfk_6` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `visit_details`
ALTER TABLE `visit_details`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `opd_details_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `organisation_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_charge_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `transaction_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `cons_doctor` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `case_type` varchar(200) NOT NULL,
  ADD COLUMN IF NOT EXISTS `appointment_date` datetime DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `symptoms_type` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `symptoms` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `bp` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `height` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `weight` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `pulse` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `temperature` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `respiration` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `known_allergies` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `patient_old` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `casualty` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `refference` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `date` date DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note` text DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `note_remark` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `payment_mode` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `generated_by` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `live_consult` varchar(50) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_antenatal` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `can_delete` varchar(11) NOT NULL DEFAULT 'yes',
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `visitors_book`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `visitors_book` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `source` varchar(100) DEFAULT NULL,
  `purpose` varchar(100) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `contact` varchar(12) NOT NULL,
  `id_proof` varchar(50) NOT NULL,
  `visit_to` varchar(20) NOT NULL,
  `ipd_opd_staff_id` int(11) DEFAULT NULL,
  `related_to` varchar(60) NOT NULL,
  `no_of_pepple` int(11) NOT NULL,
  `date` date NOT NULL,
  `in_time` varchar(20) NOT NULL,
  `out_time` varchar(20) NOT NULL,
  `note` mediumtext DEFAULT NULL,
  `image` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_source` (`source`),
  KEY `index_purpose` (`purpose`),
  KEY `index_name` (`name`),
  KEY `index_email` (`email`),
  KEY `index_contact` (`contact`),
  KEY `index_id_proof` (`id_proof`),
  KEY `index_visit_to` (`visit_to`),
  KEY `index_related_to` (`related_to`),
  KEY `index_no_of_pepple` (`no_of_pepple`),
  KEY `index_date` (`date`),
  KEY `index_in_time` (`in_time`),
  KEY `index_out_time` (`out_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `visitors_book`
ALTER TABLE `visitors_book`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `source` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `purpose` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `email` varchar(100) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `contact` varchar(12) NOT NULL,
  ADD COLUMN IF NOT EXISTS `id_proof` varchar(50) NOT NULL,
  ADD COLUMN IF NOT EXISTS `visit_to` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_opd_staff_id` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `related_to` varchar(60) NOT NULL,
  ADD COLUMN IF NOT EXISTS `no_of_pepple` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `date` date NOT NULL,
  ADD COLUMN IF NOT EXISTS `in_time` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `out_time` varchar(20) NOT NULL,
  ADD COLUMN IF NOT EXISTS `note` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `image` text NOT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `visitors_purpose`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `visitors_purpose` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `visitors_purpose` varchar(100) NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `index_visitors_purpose` (`visitors_purpose`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `visitors_purpose`
ALTER TABLE `visitors_purpose`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `visitors_purpose` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `description` mediumtext DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- --------------------------------------------------
-- Table structure for `vitals`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `vitals` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `reference_range` varchar(100) NOT NULL,
  `unit` varchar(11) DEFAULT NULL,
  `is_system` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `unit` (`unit`),
  KEY `index_name` (`name`),
  KEY `index_reference_range` (`reference_range`),
  KEY `index_unit` (`unit`),
  KEY `index_is_system` (`is_system`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `vitals`
ALTER TABLE `vitals`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `name` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `reference_range` varchar(100) NOT NULL,
  ADD COLUMN IF NOT EXISTS `unit` varchar(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `is_system` int(11) NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `vitals`
INSERT IGNORE INTO `vitals` (`id`, `name`, `reference_range`, `unit`, `is_system`, `created_at`, `updated_at`) VALUES ('1', 'Height', '1  -  200', 'Centimeters', '1', '2024-03-14 06:03:18', '2025-05-10 05:52:30');
INSERT IGNORE INTO `vitals` (`id`, `name`, `reference_range`, `unit`, `is_system`, `created_at`, `updated_at`) VALUES ('2', 'Weight', '0  -  150', 'Kilograms', '1', '2024-05-20 09:06:24', '2025-05-10 05:52:30');
INSERT IGNORE INTO `vitals` (`id`, `name`, `reference_range`, `unit`, `is_system`, `created_at`, `updated_at`) VALUES ('3', 'Pulse ', '70 -   100 ', 'Beats per', '1', '2024-03-07 11:27:43', '2025-05-10 05:52:30');
INSERT IGNORE INTO `vitals` (`id`, `name`, `reference_range`, `unit`, `is_system`, `created_at`, `updated_at`) VALUES ('4', 'Temperature', '95.8  -  99.3', 'Fahrenheit ', '1', '2024-05-16 10:59:30', '2025-05-10 05:52:30');
INSERT IGNORE INTO `vitals` (`id`, `name`, `reference_range`, `unit`, `is_system`, `created_at`, `updated_at`) VALUES ('5', 'BP', '90/60  -  140/90', 'mmHg', '1', '2024-03-07 11:27:48', '2025-05-10 05:52:30');

-- --------------------------------------------------
-- Table structure for `zoom_settings`
-- --------------------------------------------------
CREATE TABLE IF NOT EXISTS `zoom_settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `zoom_api_key` varchar(200) DEFAULT NULL,
  `zoom_api_secret` varchar(200) DEFAULT NULL,
  `use_doctor_api` int(11) DEFAULT 1,
  `use_zoom_app` int(11) DEFAULT 1,
  `opd_duration` int(11) DEFAULT NULL,
  `ipd_duration` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ensure all required columns exist in `zoom_settings`
ALTER TABLE `zoom_settings`
  ADD COLUMN IF NOT EXISTS `id` int(11) NOT NULL,
  ADD COLUMN IF NOT EXISTS `zoom_api_key` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `zoom_api_secret` varchar(200) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `use_doctor_api` int(11) DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `use_zoom_app` int(11) DEFAULT 1,
  ADD COLUMN IF NOT EXISTS `opd_duration` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `ipd_duration` int(11) DEFAULT NULL,
  ADD COLUMN IF NOT EXISTS `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  ADD COLUMN IF NOT EXISTS `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp();

-- Bootstrap / configuration seed data for `zoom_settings`
INSERT IGNORE INTO `zoom_settings` (`id`, `zoom_api_key`, `zoom_api_secret`, `use_doctor_api`, `use_zoom_app`, `opd_duration`, `ipd_duration`, `created_at`, `updated_at`) VALUES ('1', '', '', '0', '0', '0', '0', '2021-10-29 09:58:05', '2025-05-10 05:52:30');

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- End of hospitalData.sql
