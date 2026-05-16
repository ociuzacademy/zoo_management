-- phpMyAdmin SQL Dump
-- version 5.0.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 20, 2022 at 12:47 PM
-- Server version: 10.4.14-MariaDB
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_zoo`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add tbl_booking', 7, 'add_tbl_booking'),
(26, 'Can change tbl_booking', 7, 'change_tbl_booking'),
(27, 'Can delete tbl_booking', 7, 'delete_tbl_booking'),
(28, 'Can view tbl_booking', 7, 'view_tbl_booking'),
(29, 'Can add tbl_user', 8, 'add_tbl_user'),
(30, 'Can change tbl_user', 8, 'change_tbl_user'),
(31, 'Can delete tbl_user', 8, 'delete_tbl_user'),
(32, 'Can view tbl_user', 8, 'view_tbl_user'),
(33, 'Can add tbl_leave', 9, 'add_tbl_leave'),
(34, 'Can change tbl_leave', 9, 'change_tbl_leave'),
(35, 'Can delete tbl_leave', 9, 'delete_tbl_leave'),
(36, 'Can view tbl_leave', 9, 'view_tbl_leave'),
(37, 'Can add tbl_appoinment', 10, 'add_tbl_appoinment'),
(38, 'Can change tbl_appoinment', 10, 'change_tbl_appoinment'),
(39, 'Can delete tbl_appoinment', 10, 'delete_tbl_appoinment'),
(40, 'Can view tbl_appoinment', 10, 'view_tbl_appoinment'),
(41, 'Can add tbl_report', 11, 'add_tbl_report'),
(42, 'Can change tbl_report', 11, 'change_tbl_report'),
(43, 'Can delete tbl_report', 11, 'delete_tbl_report'),
(44, 'Can view tbl_report', 11, 'view_tbl_report'),
(45, 'Can add tbl_notice', 12, 'add_tbl_notice'),
(46, 'Can change tbl_notice', 12, 'change_tbl_notice'),
(47, 'Can delete tbl_notice', 12, 'delete_tbl_notice'),
(48, 'Can view tbl_notice', 12, 'view_tbl_notice'),
(49, 'Can add tbl_food', 13, 'add_tbl_food'),
(50, 'Can change tbl_food', 13, 'change_tbl_food'),
(51, 'Can delete tbl_food', 13, 'delete_tbl_food'),
(52, 'Can view tbl_food', 13, 'view_tbl_food'),
(53, 'Can add tbl_needs', 14, 'add_tbl_needs'),
(54, 'Can change tbl_needs', 14, 'change_tbl_needs'),
(55, 'Can delete tbl_needs', 14, 'delete_tbl_needs'),
(56, 'Can view tbl_needs', 14, 'view_tbl_needs'),
(57, 'Can add tbl_notification', 12, 'add_tbl_notification'),
(58, 'Can change tbl_notification', 12, 'change_tbl_notification'),
(59, 'Can delete tbl_notification', 12, 'delete_tbl_notification'),
(60, 'Can view tbl_notification', 12, 'view_tbl_notification'),
(61, 'Can add tbl_login', 15, 'add_tbl_login'),
(62, 'Can change tbl_login', 15, 'change_tbl_login'),
(63, 'Can delete tbl_login', 15, 'delete_tbl_login'),
(64, 'Can view tbl_login', 15, 'view_tbl_login'),
(65, 'Can add tbl_animal', 16, 'add_tbl_animal'),
(66, 'Can change tbl_animal', 16, 'change_tbl_animal'),
(67, 'Can delete tbl_animal', 16, 'delete_tbl_animal'),
(68, 'Can view tbl_animal', 16, 'view_tbl_animal'),
(69, 'Can add tbl_foodsupply', 13, 'add_tbl_foodsupply'),
(70, 'Can change tbl_foodsupply', 13, 'change_tbl_foodsupply'),
(71, 'Can delete tbl_foodsupply', 13, 'delete_tbl_foodsupply'),
(72, 'Can view tbl_foodsupply', 13, 'view_tbl_foodsupply'),
(73, 'Can add tbl_foodstock', 17, 'add_tbl_foodstock'),
(74, 'Can change tbl_foodstock', 17, 'change_tbl_foodstock'),
(75, 'Can delete tbl_foodstock', 17, 'delete_tbl_foodstock'),
(76, 'Can view tbl_foodstock', 17, 'view_tbl_foodstock'),
(77, 'Can add tbl_vaccine', 18, 'add_tbl_vaccine'),
(78, 'Can change tbl_vaccine', 18, 'change_tbl_vaccine'),
(79, 'Can delete tbl_vaccine', 18, 'delete_tbl_vaccine'),
(80, 'Can view tbl_vaccine', 18, 'view_tbl_vaccine');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(16, 'zooapp', 'tbl_animal'),
(10, 'zooapp', 'tbl_appoinment'),
(7, 'zooapp', 'tbl_booking'),
(17, 'zooapp', 'tbl_foodstock'),
(13, 'zooapp', 'tbl_foodsupply'),
(9, 'zooapp', 'tbl_leave'),
(15, 'zooapp', 'tbl_login'),
(14, 'zooapp', 'tbl_needs'),
(12, 'zooapp', 'tbl_notification'),
(11, 'zooapp', 'tbl_report'),
(8, 'zooapp', 'tbl_user'),
(18, 'zooapp', 'tbl_vaccine');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2022-04-12 05:19:54.009133'),
(2, 'auth', '0001_initial', '2022-04-12 05:20:08.346953'),
(3, 'admin', '0001_initial', '2022-04-12 05:20:11.524135'),
(4, 'admin', '0002_logentry_remove_auto_add', '2022-04-12 05:20:11.544136'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2022-04-12 05:20:11.564137'),
(6, 'contenttypes', '0002_remove_content_type_name', '2022-04-12 05:20:11.895156'),
(7, 'auth', '0002_alter_permission_name_max_length', '2022-04-12 05:20:12.544193'),
(8, 'auth', '0003_alter_user_email_max_length', '2022-04-12 05:20:12.675200'),
(9, 'auth', '0004_alter_user_username_opts', '2022-04-12 05:20:12.728203'),
(10, 'auth', '0005_alter_user_last_login_null', '2022-04-12 05:20:13.722260'),
(11, 'auth', '0006_require_contenttypes_0002', '2022-04-12 05:20:13.778264'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2022-04-12 05:20:14.026278'),
(13, 'auth', '0008_alter_user_username_max_length', '2022-04-12 05:20:14.121283'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2022-04-12 05:20:14.226289'),
(15, 'auth', '0010_alter_group_name_max_length', '2022-04-12 05:20:14.304294'),
(16, 'auth', '0011_update_proxy_permissions', '2022-04-12 05:20:14.338296'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2022-04-12 05:20:14.421300'),
(18, 'sessions', '0001_initial', '2022-04-12 05:20:16.268406'),
(19, 'zooapp', '0001_initial', '2022-04-13 09:48:55.689092'),
(20, 'zooapp', '0002_tbl_user', '2022-04-18 07:30:25.469109'),
(21, 'zooapp', '0003_tbl_leave', '2022-04-19 08:28:10.459143'),
(22, 'zooapp', '0004_tbl_appoinment', '2022-04-25 04:31:29.237471'),
(23, 'zooapp', '0005_tbl_appoinment_doctor_email', '2022-04-25 04:55:35.727205'),
(24, 'zooapp', '0006_auto_20220425_1102', '2022-04-25 05:32:54.791933'),
(25, 'zooapp', '0007_tbl_report', '2022-04-25 06:22:46.771456'),
(26, 'zooapp', '0008_tbl_notice', '2022-04-25 10:33:12.985842'),
(27, 'zooapp', '0009_tbl_food', '2022-04-26 05:20:52.625619'),
(28, 'zooapp', '0010_tbl_needs', '2022-04-26 10:51:45.027915'),
(29, 'zooapp', '0011_tbl_booking_ticket_no', '2022-05-13 06:01:53.116894'),
(30, 'zooapp', '0012_alter_tbl_booking_ticket_no', '2022-05-13 10:51:51.202749'),
(31, 'zooapp', '0013_delete_tbl_booking', '2022-05-13 11:56:54.875521'),
(32, 'zooapp', '0014_tbl_booking', '2022-05-13 11:57:29.269488'),
(33, 'zooapp', '0015_rename_tbl_notice_tbl_notification', '2022-05-14 05:46:55.313753'),
(34, 'zooapp', '0016_tbl_login', '2022-05-14 06:15:35.923167'),
(35, 'zooapp', '0017_alter_tbl_booking_ticket_no', '2022-05-14 06:16:11.317191'),
(36, 'zooapp', '0018_tbl_animal', '2022-05-14 09:05:40.044420'),
(37, 'zooapp', '0019_rename_scientific_nmae_tbl_animal_scientific_name', '2022-05-16 07:20:35.118906'),
(38, 'zooapp', '0020_auto_20220516_1353', '2022-05-16 08:23:09.705782'),
(39, 'zooapp', '0002_delete_tbl_appoinment', '2022-05-16 10:28:17.368265'),
(40, 'zooapp', '0003_tbl_appoinment', '2022-05-16 10:28:42.976729'),
(41, 'zooapp', '0004_rename_tbl_food_tbl_foodsupply', '2022-05-16 11:45:55.565527'),
(42, 'zooapp', '0005_tbl_foodstock', '2022-05-18 09:53:11.821647'),
(43, 'zooapp', '0006_auto_20220518_1535', '2022-05-18 10:06:02.503314'),
(44, 'zooapp', '0007_tbl_needs_food_id', '2022-05-18 10:38:15.483667'),
(45, 'zooapp', '0008_auto_20220519_1616', '2022-05-19 10:47:02.015562'),
(46, 'zooapp', '0009_tbl_vaccine', '2022-05-19 11:27:51.131893'),
(47, 'zooapp', '0010_tbl_booking_count', '2022-05-20 07:16:15.823629');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('36z6yioydc93rudcwdwhjmfcb46scl99', 'e30:1nrvo0:C-VYQ248i8tQYal5y6hGsx35cqVv8Y1_N4ZFkO6kbT0', '2022-06-03 06:08:08.841047'),
('8nigo6e2kt363nwp2w934xe6q4omq5ob', 'eyJpZCI6M30:1nqZ1l:WIxgXa5KlQ5gSh85hWpIMMKFS5v8XgNFLbkBBVY90eA', '2022-05-30 11:36:41.953169'),
('jaakjnnaj0d6pdq5lvjjdk5hg6qa9u03', 'eyJpZCI6Mn0:1nplAh:zVfvQSCeqdn1L1ocoKLyMx_drPXsWzuQlzb7ETm3kR8', '2022-05-28 06:22:35.621172'),
('nxhxz6sk5r047pjr38ubd8h1u6iq0iki', 'eyJpZCI6MX0:1nkkHh:Uc_ZiNnmZlAXI227AAU1FWccet_gHfz9zCjk6w4_3LI', '2022-05-14 10:25:05.176743'),
('pp9in6sp6go9nb7bqpwtpkodefgmgdyu', 'eyJpZCI6MX0:1nkhrx:NoG4veZPbwWBqQFoXl2b4hlXEuW-dEtBwoLi7AIBrUI', '2022-05-14 07:50:21.292968');

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_animal`
--

CREATE TABLE `zooapp_tbl_animal` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `category` varchar(100) NOT NULL,
  `scientific_name` varchar(100) NOT NULL,
  `breading_time` varchar(100) NOT NULL,
  `age` varchar(100) NOT NULL,
  `food` varchar(100) NOT NULL,
  `vaccination` varchar(100) NOT NULL,
  `medical_history` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zooapp_tbl_animal`
--

INSERT INTO `zooapp_tbl_animal` (`id`, `name`, `category`, `scientific_name`, `breading_time`, `age`, `food`, `vaccination`, `medical_history`) VALUES
(2, 'elephent', 'fhg', 'fdgfg', '50-60 days', '12', 'gfgfg', 'gfgfd', 'gfgdfg');

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_appoinment`
--

CREATE TABLE `zooapp_tbl_appoinment` (
  `id` bigint(20) NOT NULL,
  `staff_email` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `time` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `animal_id_id` bigint(20) NOT NULL,
  `doctor_id_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zooapp_tbl_appoinment`
--

INSERT INTO `zooapp_tbl_appoinment` (`id`, `staff_email`, `date`, `time`, `status`, `animal_id_id`, `doctor_id_id`) VALUES
(1, 'geetha@gmail.com', '2022-05-20', '13:08', 'pending', 2, 9),
(2, 'geetha@gmail.com', '2022-05-21', '04:31', 'pending', 2, 9);

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_booking`
--

CREATE TABLE `zooapp_tbl_booking` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `time` varchar(100) NOT NULL,
  `age_cat` varchar(100) NOT NULL,
  `price` varchar(100) NOT NULL,
  `ticket_no` int(11) NOT NULL,
  `status` varchar(100) NOT NULL,
  `count` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zooapp_tbl_booking`
--

INSERT INTO `zooapp_tbl_booking` (`id`, `name`, `email`, `date`, `time`, `age_cat`, `price`, `ticket_no`, `status`, `count`) VALUES
(5, 'geetha', 'geetha@gmail.com', '22/2/2022', '10.40pm', 'group ticket', '100', 100, 'paid', ''),
(6, 'binitha', 'geetha@gmail.com', '2022-05-20', '04:34', 'Family Ticket', '', 101, 'paid', ''),
(7, 'sona', 'sona@gmail.com', '2022-05-21', '13:16', 'Adult', '', 102, 'paid', '20'),
(8, 'sona', 'sona@gmail.com', '2022-05-21', '01:34', 'Family Ticket', '', 103, 'paid', '12'),
(9, 'sona', 'sona@gmail.com', '2022-05-03', '01:36', 'Group Ticket', '1500', 104, 'paid', '10'),
(10, 'geetha', 'geetha@gmail.com', '2022-05-28', '01:37', 'Childrens', '50', 105, 'paid', '10'),
(11, 'geetha', 'geetha@gmail.com', '2022-05-21', '01:53', 'Camera Ticket', '250', 106, 'paid', '10'),
(12, 'liya', 'liyatps07@gmail.com', '2022-05-21', '03:21', 'Family Ticket', '400', 107, 'paid', '10');

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_foodstock`
--

CREATE TABLE `zooapp_tbl_foodstock` (
  `id` bigint(20) NOT NULL,
  `food_name` varchar(100) NOT NULL,
  `food_qty` varchar(100) NOT NULL,
  `stock` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `staff_id_id` bigint(20) NOT NULL,
  `food_category` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zooapp_tbl_foodstock`
--

INSERT INTO `zooapp_tbl_foodstock` (`id`, `food_name`, `food_qty`, `stock`, `date`, `status`, `staff_id_id`, `food_category`) VALUES
(1, 'vegitables', '100', '30', '2022-05-27', 'pending', 7, 'vegitarian');

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_foodsupply`
--

CREATE TABLE `zooapp_tbl_foodsupply` (
  `id` bigint(20) NOT NULL,
  `food_name` varchar(100) NOT NULL,
  `food_qty` varchar(100) NOT NULL,
  `price` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `supplier_id_id` bigint(20) NOT NULL,
  `food_category` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zooapp_tbl_foodsupply`
--

INSERT INTO `zooapp_tbl_foodsupply` (`id`, `food_name`, `food_qty`, `price`, `date`, `status`, `supplier_id_id`, `food_category`) VALUES
(3, 'meat', '100', '1500', '2022-05-20', 'pending', 8, 'non-veg');

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_leave`
--

CREATE TABLE `zooapp_tbl_leave` (
  `id` bigint(20) NOT NULL,
  `reason` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `user_id_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_login`
--

CREATE TABLE `zooapp_tbl_login` (
  `id` bigint(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `pswd` varchar(100) NOT NULL,
  `utype` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zooapp_tbl_login`
--

INSERT INTO `zooapp_tbl_login` (`id`, `email`, `pswd`, `utype`) VALUES
(3, 'admin@gmail.com', 'admin', 'admin'),
(4, 'geetha@gmail.com', '123', 'staff'),
(5, 'roshan@gmail.com', '123', 'supplier'),
(6, 'rony@gmail.com', '123', 'doctor');

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_needs`
--

CREATE TABLE `zooapp_tbl_needs` (
  `id` bigint(20) NOT NULL,
  `needs` varchar(100) NOT NULL,
  `food_qty` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `staff_id_id` bigint(20) NOT NULL,
  `food_id_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zooapp_tbl_needs`
--

INSERT INTO `zooapp_tbl_needs` (`id`, `needs`, `food_qty`, `date`, `status`, `staff_id_id`, `food_id_id`) VALUES
(2, 'dfgfgfgfgf', '100', '2022-05-27', 'pending', 7, 1);

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_notification`
--

CREATE TABLE `zooapp_tbl_notification` (
  `id` bigint(20) NOT NULL,
  `notice` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `doctor_id_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_report`
--

CREATE TABLE `zooapp_tbl_report` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `report` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `staff_id_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_user`
--

CREATE TABLE `zooapp_tbl_user` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `phone` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `pswd` varchar(100) NOT NULL,
  `utype` varchar(100) NOT NULL,
  `pin` varchar(100) NOT NULL,
  `street` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zooapp_tbl_user`
--

INSERT INTO `zooapp_tbl_user` (`id`, `name`, `city`, `phone`, `email`, `pswd`, `utype`, `pin`, `street`) VALUES
(6, '', '', '', 'admin@gmail.com', 'admin', 'admin', '', ''),
(7, 'geetha p', 'thrissur', '987575757575', 'geetha@gmail.com', '123', 'staff', '', ''),
(8, 'roshan', 'thrissur', '546565656565', 'roshan@gmail.com', '123', 'supplier', '', ''),
(9, 'Rony', 'thrissur,kerala', '8676767676767', 'rony@gmail.com', '123', 'doctor', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `zooapp_tbl_vaccine`
--

CREATE TABLE `zooapp_tbl_vaccine` (
  `id` bigint(20) NOT NULL,
  `v_name` varchar(100) NOT NULL,
  `v_date` varchar(100) NOT NULL,
  `discription` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `animal_id_id` bigint(20) NOT NULL,
  `staff_id_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `zooapp_tbl_vaccine`
--

INSERT INTO `zooapp_tbl_vaccine` (`id`, `v_name`, `v_date`, `discription`, `status`, `animal_id_id`, `staff_id_id`) VALUES
(1, 'ytyty', '2022-05-21', 'tyryrty', 'pending', 2, 7);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `zooapp_tbl_animal`
--
ALTER TABLE `zooapp_tbl_animal`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `zooapp_tbl_appoinment`
--
ALTER TABLE `zooapp_tbl_appoinment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zooapp_tbl_appoinmen_animal_id_id_bd1ca1c7_fk_zooapp_tb` (`animal_id_id`),
  ADD KEY `zooapp_tbl_appoinmen_doctor_id_id_cf4e2a3a_fk_zooapp_tb` (`doctor_id_id`);

--
-- Indexes for table `zooapp_tbl_booking`
--
ALTER TABLE `zooapp_tbl_booking`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `zooapp_tbl_foodstock`
--
ALTER TABLE `zooapp_tbl_foodstock`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zooapp_tbl_foodstock_staff_id_id_b077dea0_fk_zooapp_tbl_user_id` (`staff_id_id`);

--
-- Indexes for table `zooapp_tbl_foodsupply`
--
ALTER TABLE `zooapp_tbl_foodsupply`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zooapp_tbl_food_supplier_id_id_18710435_fk_zooapp_tbl_user_id` (`supplier_id_id`);

--
-- Indexes for table `zooapp_tbl_leave`
--
ALTER TABLE `zooapp_tbl_leave`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zooapp_tbl_leave_user_id_id_0435934d_fk_zooapp_tbl_user_id` (`user_id_id`);

--
-- Indexes for table `zooapp_tbl_login`
--
ALTER TABLE `zooapp_tbl_login`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `zooapp_tbl_needs`
--
ALTER TABLE `zooapp_tbl_needs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zooapp_tbl_needs_staff_id_id_6836aba6_fk_zooapp_tbl_user_id` (`staff_id_id`),
  ADD KEY `zooapp_tbl_needs_food_id_id_af536308_fk_zooapp_tbl_foodstock_id` (`food_id_id`);

--
-- Indexes for table `zooapp_tbl_notification`
--
ALTER TABLE `zooapp_tbl_notification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zooapp_tbl_notice_doctor_id_id_3222c7e0_fk_zooapp_tbl_user_id` (`doctor_id_id`);

--
-- Indexes for table `zooapp_tbl_report`
--
ALTER TABLE `zooapp_tbl_report`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zooapp_tbl_report_staff_id_id_ee5e5373_fk_zooapp_tbl_user_id` (`staff_id_id`);

--
-- Indexes for table `zooapp_tbl_user`
--
ALTER TABLE `zooapp_tbl_user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `zooapp_tbl_vaccine`
--
ALTER TABLE `zooapp_tbl_vaccine`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zooapp_tbl_vaccine_animal_id_id_25d0d8ef_fk_zooapp_tbl_animal_id` (`animal_id_id`),
  ADD KEY `zooapp_tbl_vaccine_staff_id_id_c73589a9_fk_zooapp_tbl_user_id` (`staff_id_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `zooapp_tbl_animal`
--
ALTER TABLE `zooapp_tbl_animal`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `zooapp_tbl_appoinment`
--
ALTER TABLE `zooapp_tbl_appoinment`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `zooapp_tbl_booking`
--
ALTER TABLE `zooapp_tbl_booking`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `zooapp_tbl_foodstock`
--
ALTER TABLE `zooapp_tbl_foodstock`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `zooapp_tbl_foodsupply`
--
ALTER TABLE `zooapp_tbl_foodsupply`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `zooapp_tbl_leave`
--
ALTER TABLE `zooapp_tbl_leave`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `zooapp_tbl_login`
--
ALTER TABLE `zooapp_tbl_login`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `zooapp_tbl_needs`
--
ALTER TABLE `zooapp_tbl_needs`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `zooapp_tbl_notification`
--
ALTER TABLE `zooapp_tbl_notification`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `zooapp_tbl_report`
--
ALTER TABLE `zooapp_tbl_report`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `zooapp_tbl_user`
--
ALTER TABLE `zooapp_tbl_user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `zooapp_tbl_vaccine`
--
ALTER TABLE `zooapp_tbl_vaccine`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `zooapp_tbl_appoinment`
--
ALTER TABLE `zooapp_tbl_appoinment`
  ADD CONSTRAINT `zooapp_tbl_appoinmen_animal_id_id_bd1ca1c7_fk_zooapp_tb` FOREIGN KEY (`animal_id_id`) REFERENCES `zooapp_tbl_animal` (`id`),
  ADD CONSTRAINT `zooapp_tbl_appoinmen_doctor_id_id_cf4e2a3a_fk_zooapp_tb` FOREIGN KEY (`doctor_id_id`) REFERENCES `zooapp_tbl_user` (`id`);

--
-- Constraints for table `zooapp_tbl_foodstock`
--
ALTER TABLE `zooapp_tbl_foodstock`
  ADD CONSTRAINT `zooapp_tbl_foodstock_staff_id_id_b077dea0_fk_zooapp_tbl_user_id` FOREIGN KEY (`staff_id_id`) REFERENCES `zooapp_tbl_user` (`id`);

--
-- Constraints for table `zooapp_tbl_foodsupply`
--
ALTER TABLE `zooapp_tbl_foodsupply`
  ADD CONSTRAINT `zooapp_tbl_food_supplier_id_id_18710435_fk_zooapp_tbl_user_id` FOREIGN KEY (`supplier_id_id`) REFERENCES `zooapp_tbl_user` (`id`);

--
-- Constraints for table `zooapp_tbl_leave`
--
ALTER TABLE `zooapp_tbl_leave`
  ADD CONSTRAINT `zooapp_tbl_leave_user_id_id_0435934d_fk_zooapp_tbl_user_id` FOREIGN KEY (`user_id_id`) REFERENCES `zooapp_tbl_user` (`id`);

--
-- Constraints for table `zooapp_tbl_needs`
--
ALTER TABLE `zooapp_tbl_needs`
  ADD CONSTRAINT `zooapp_tbl_needs_food_id_id_af536308_fk_zooapp_tbl_foodstock_id` FOREIGN KEY (`food_id_id`) REFERENCES `zooapp_tbl_foodstock` (`id`),
  ADD CONSTRAINT `zooapp_tbl_needs_staff_id_id_6836aba6_fk_zooapp_tbl_user_id` FOREIGN KEY (`staff_id_id`) REFERENCES `zooapp_tbl_user` (`id`);

--
-- Constraints for table `zooapp_tbl_notification`
--
ALTER TABLE `zooapp_tbl_notification`
  ADD CONSTRAINT `zooapp_tbl_notice_doctor_id_id_3222c7e0_fk_zooapp_tbl_user_id` FOREIGN KEY (`doctor_id_id`) REFERENCES `zooapp_tbl_user` (`id`);

--
-- Constraints for table `zooapp_tbl_report`
--
ALTER TABLE `zooapp_tbl_report`
  ADD CONSTRAINT `zooapp_tbl_report_staff_id_id_ee5e5373_fk_zooapp_tbl_user_id` FOREIGN KEY (`staff_id_id`) REFERENCES `zooapp_tbl_user` (`id`);

--
-- Constraints for table `zooapp_tbl_vaccine`
--
ALTER TABLE `zooapp_tbl_vaccine`
  ADD CONSTRAINT `zooapp_tbl_vaccine_animal_id_id_25d0d8ef_fk_zooapp_tbl_animal_id` FOREIGN KEY (`animal_id_id`) REFERENCES `zooapp_tbl_animal` (`id`),
  ADD CONSTRAINT `zooapp_tbl_vaccine_staff_id_id_c73589a9_fk_zooapp_tbl_user_id` FOREIGN KEY (`staff_id_id`) REFERENCES `zooapp_tbl_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
