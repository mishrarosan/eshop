-- phpMyAdmin SQL Dump
-- version 4.6.6deb5
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 29, 2020 at 11:41 AM
-- Server version: 5.7.29-0ubuntu0.18.04.1
-- PHP Version: 5.6.40-24+ubuntu18.04.1+deb.sury.org+1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ownasia`
--

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `message` varchar(255) NOT NULL,
  `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`id`, `name`, `email`, `mobile`, `message`, `created`) VALUES
(1, 'Abhi', 'abhi@gmail.com', '8888888888', 'This is test message', '2018-03-21 11:54:15'),
(2, 'Abhinandan Kumar Tiwari', 'abhinandan431@gmail.com', '8093763084', 'test message', '2018-03-22 16:10:52'),
(3, 'Paterjoilt', 'yourmail@gmail.com', '', 'Hello. Here\'s an interesting proposal for you. http://casino.thegameslists.com', '2018-04-30 05:22:52'),
(4, 'Abhi Kumar', 'abhinandan431@gmail.com', '8093763084', '8093763084', '2020-04-22 19:09:14'),
(5, '', '', '', '', '2020-04-22 19:21:50'),
(6, 'Abhi Test', 'abhinandan431@gmail.com', '8093763084', '', '2020-04-22 19:22:26'),
(7, 'Abhi 23 Kumar', 'abhinandan431@gmail.com', '8093763084', '8093763084', '2020-04-22 19:34:16'),
(8, 'Abhi 24 Kumar', 'abhinandan431@gmail.com', '8093763084', 'Test from contact', '2020-04-22 19:36:36'),
(9, 'Abhi 24 Kumar', 'abhinandan431@gmail.com', '8093763084', 'Test from contact', '2020-04-22 19:37:43');

-- --------------------------------------------------------

--
-- Table structure for table `epin`
--

CREATE TABLE `epin` (
  `id` int(11) NOT NULL,
  `epin` varchar(50) NOT NULL,
  `amount` float(10,2) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0-Inactive, 1-Active',
  `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `epin`
--

INSERT INTO `epin` (`id`, `epin`, `amount`, `user_id`, `username`, `name`, `status`, `created`, `created_by`) VALUES
(1, '1026308559610', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(2, '1026713365973', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(3, '1026217309983', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(4, '1026347546022', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(5, '1026191951848', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(6, '1026210425363', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(7, '1026623287407', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(8, '1026709864248', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(9, '1026263850651', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(10, '1026716226286', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 10:51:54', 995),
(11, '1026742745577', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(12, '1026595412606', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(13, '1026507753120', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(14, '1026362185983', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(15, '1026130194382', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(16, '1026515190846', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(17, '1026393920606', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(18, '1026692498963', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(19, '1026339187873', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(20, '1026255792506', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(21, '1026709847204', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(22, '1026683813512', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(23, '1026232797010', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(24, '1026637520462', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(25, '1026175445744', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(26, '1026814133721', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(27, '1026524426066', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(28, '1026695665851', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(29, '1026536962619', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(30, '1026240977902', 500.00, 1026, 'ILC00001026', 'JOGA BADAIK', 0, '2020-05-12 11:30:52', 995),
(31, '1027868209666', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(32, '1027365883077', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(33, '1027957580167', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(34, '1027529914869', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(35, '1027846776512', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(36, '1027307277618', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(37, '1027450684295', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(38, '1027156903653', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(39, '1027708411547', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(40, '1027132846748', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-12 13:07:55', 995),
(41, '1025788986669', 500.00, 1025, 'ILC00001025', 'ARBAN CHHATRIA', 0, '2020-05-14 10:22:51', 995),
(42, '1025383238747', 500.00, 1025, 'ILC00001025', 'ARBAN CHHATRIA', 0, '2020-05-14 10:29:28', 995),
(43, '1045415662250', 500.00, 1045, 'ILC00001045', 'RAIDAS MANKEE', 0, '2020-05-18 12:47:35', 995),
(44, '1045883671032', 500.00, 1045, 'ILC00001045', 'RAIDAS MANKEE', 0, '2020-05-18 12:47:35', 995),
(45, '1045431864912', 500.00, 1045, 'ILC00001045', 'RAIDAS MANKEE', 0, '2020-05-18 12:47:35', 995),
(46, '1027282235290', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(47, '1027123351586', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(48, '1027159207243', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(49, '1027296729025', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(50, '1027387492155', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(51, '1027563651692', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(52, '1027146199196', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(53, '1027394458725', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(54, '1027264750250', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(55, '1027488173044', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(56, '1027274847625', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(57, '1027794346301', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(58, '1027170550199', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(59, '1027367126820', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(60, '1027892468188', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(61, '1027940940397', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(62, '1027408568181', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(63, '1027394189295', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(64, '1027336612973', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(65, '1027452440131', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-18 15:24:08', 995),
(66, '1058656832076', 500.00, 1058, 'ILC00001058', 'SUJIT KUJUR', 0, '2020-05-19 12:02:05', 995),
(67, '1025721554614', 500.00, 1025, 'ILC00001025', 'ARBAN CHHATRIA', 0, '2020-05-20 10:44:12', 995),
(68, '1045964184894', 500.00, 1045, 'ILC00001045', 'RAIDAS MANKEE', 0, '2020-05-20 14:26:44', 995),
(69, '1045910114120', 500.00, 1045, 'ILC00001045', 'RAIDAS MANKEE', 0, '2020-05-20 14:26:44', 995),
(70, '1027364569485', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-20 15:35:54', 1027),
(71, '1027236146115', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 1, '2020-05-20 15:35:54', 1027),
(72, '1027197462047', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-20 15:35:54', 1027),
(73, '1027165936425', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 1, '2020-05-20 15:35:54', 1027),
(74, '1027233501610', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 1, '2020-05-20 15:35:54', 1027),
(75, '1027772941565', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-20 15:35:54', 1027),
(76, '1027231396821', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-20 15:35:54', 1027),
(77, '1027477123699', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-20 15:35:54', 1027),
(78, '1027866155149', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-20 15:35:54', 1027),
(79, '1027666268865', 500.00, 1027, 'ILC00001027', 'JAGA BADAIK', 0, '2020-05-20 15:35:54', 1027),
(80, '1113760260942', 500.00, 1113, 'ILC00001113', 'SURESH KUMAR SORENG', 0, '2020-05-22 14:27:29', 995),
(81, '1052818129124', 500.00, 1052, 'ILC00001052', 'SAMEER SORENG', 0, '2020-05-22 16:58:14', 995),
(82, '1052270283638', 500.00, 1052, 'ILC00001052', 'SAMEER SORENG', 0, '2020-05-22 16:58:14', 995),
(83, '1025192246546', 500.00, 1025, 'ILC00001025', 'ARBAN CHHATRIA', 0, '2020-05-23 09:03:09', 995),
(84, '1025335241240', 500.00, 1025, 'ILC00001025', 'ARBAN CHHATRIA', 1, '2020-05-23 09:03:09', 995),
(85, '1025661405575', 500.00, 1025, 'ILC00001025', 'ARBAN CHHATRIA', 1, '2020-05-23 09:03:09', 995),
(86, '1025460943525', 500.00, 1025, 'ILC00001025', 'ARBAN CHHATRIA', 1, '2020-05-23 09:03:09', 995),
(87, '1025825584933', 500.00, 1025, 'ILC00001025', 'ARBAN CHHATRIA', 1, '2020-05-23 09:03:09', 995),
(88, '1059588774596', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 0, '2020-05-23 11:16:58', 995),
(89, '1059474128251', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 0, '2020-05-23 11:16:58', 995),
(90, '1059236317074', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 0, '2020-05-23 11:16:58', 995),
(91, '1059876708586', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 0, '2020-05-23 11:16:58', 995),
(92, '1059901279256', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 0, '2020-05-23 11:16:58', 995),
(93, '1059783848136', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 0, '2020-05-23 11:16:58', 995),
(94, '1059799632988', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 0, '2020-05-23 11:16:58', 995),
(95, '1059403428011', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 1, '2020-05-23 11:16:58', 995),
(96, '1059207256817', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 1, '2020-05-23 11:16:58', 995),
(97, '1059337318903', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 1, '2020-05-23 11:16:58', 995),
(98, '1059970499575', 500.00, 1059, 'ILC00001059', 'GHANASHYAM SAHOO', 1, '2020-05-23 11:16:58', 995),
(99, '1128361744679', 15000.00, 1128, 'GBL00001128', 'Abhi Kumar', 1, '2020-07-25 10:10:52', 995),
(100, '1128307980179', 15000.00, 1128, 'GBL00001128', 'Abhi Kumar', 1, '2020-07-25 10:10:52', 995);

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `story` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '0-Inactive, 1-Active',
  `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `prizes`
--

CREATE TABLE `prizes` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `prizes`
--

INSERT INTO `prizes` (`id`, `name`, `image`) VALUES
(1, 'BIKE Honda Shine', 'bike.jpg'),
(2, 'LG LED TV 43”', 'tv.jpg'),
(3, 'DOUBLE BOX BAD', 'bed.png'),
(4, 'SOFA SET SET', 'sofa.jpg'),
(5, 'DINING TABLE', 'dining.jpg'),
(6, 'LG REFRIGETOR', 'friz.jpg'),
(7, 'LG WASHING MACHINE', 'wash.jpeg'),
(8, 'HP LAPTOP', 'laptop.jpeg'),
(9, 'IPHONE', ''),
(10, 'SAMSUNG AC', ''),
(11, 'All time cash Rs. 75000/-', '');

-- --------------------------------------------------------

--
-- Table structure for table `subscribe`
--

CREATE TABLE `subscribe` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobile` varchar(50) NOT NULL,
  `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `subscribe`
--

INSERT INTO `subscribe` (`id`, `name`, `email`, `mobile`, `created`) VALUES
(1, 'Abhi Test', 'abhinandan431@gmail.com', '8093763084', '2020-04-22 19:22:54');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` bigint(20) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` int(11) NOT NULL DEFAULT '1' COMMENT '1-User,2-Admin',
  `name` varchar(255) NOT NULL,
  `profile` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `state` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `pincode` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `pan` varchar(255) NOT NULL,
  `aadhar` varchar(255) NOT NULL,
  `nomineename` varchar(255) NOT NULL,
  `nomineerelation` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL COMMENT '0-pending, 1-active, 2-Inactive',
  `bankname` varchar(255) NOT NULL,
  `bankaccount` varchar(255) NOT NULL,
  `bankaccountname` varchar(255) NOT NULL,
  `bankifsc` varchar(255) NOT NULL,
  `bankbranch` varchar(255) NOT NULL,
  `imm_child` int(11) NOT NULL,
  `pic_pan` varchar(255) NOT NULL,
  `pic_id` varchar(255) NOT NULL,
  `pic_passbook` varchar(255) NOT NULL,
  `epin` varchar(250) NOT NULL,
  `sponsor_username` varchar(100) NOT NULL,
  `sponsor_id` int(11) NOT NULL,
  `is_print` tinyint(1) NOT NULL DEFAULT '0',
  `next_award_id` int(11) NOT NULL DEFAULT '1',
  `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `role`, `name`, `profile`, `address`, `state`, `city`, `pincode`, `email`, `mobile`, `pan`, `aadhar`, `nomineename`, `nomineerelation`, `status`, `bankname`, `bankaccount`, `bankaccountname`, `bankifsc`, `bankbranch`, `imm_child`, `pic_pan`, `pic_id`, `pic_passbook`, `epin`, `sponsor_username`, `sponsor_id`, `is_print`, `next_award_id`, `created`, `updated`) VALUES
(995, 'Admin', 'd8578edf8458ce06fbc5bb76a58c5ca4', 2, 'Administrator', '', '', '', '', '', '', '', '', '', '', '', 1, '', '', '', '', '', 1, '', '', '', '1027364569485', '', 0, 0, 1, '2025-06-02 05:04:59', '2020-05-25 06:33:14'),
(1128, 'GBL00001128', 'd8578edf8458ce06fbc5bb76a58c5ca4', 1, 'Abhi Kumar', '', 'Bhubaneswar BH', 'Odisha', '', '', 'abhinandan431@gmail.com', '08093763084', '', '454545', '', '', 1, '', '', '', '', '', 0, '', '', '', '1026713365973', 'GBL00001128', 1128, 0, 1, '2020-07-23 17:09:05', '2020-07-23 18:41:04');

-- --------------------------------------------------------

--
-- Table structure for table `winner`
--

CREATE TABLE `winner` (
  `id` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `prizeid` int(11) NOT NULL,
  `created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `winner`
--

INSERT INTO `winner` (`id`, `userid`, `prizeid`, `created`) VALUES
(1, 1128, 1, '2020-07-25 13:24:14');

-- --------------------------------------------------------

--
-- Table structure for table `winner_control`
--

CREATE TABLE `winner_control` (
  `id` int(11) NOT NULL,
  `next_winner_id` int(11) NOT NULL,
  `next_winner_count` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `winner_control`
--

INSERT INTO `winner_control` (`id`, `next_winner_id`, `next_winner_count`) VALUES
(1, 1128, 10);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `epin`
--
ALTER TABLE `epin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `prizes`
--
ALTER TABLE `prizes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscribe`
--
ALTER TABLE `subscribe`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `winner`
--
ALTER TABLE `winner`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `winner_control`
--
ALTER TABLE `winner_control`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT for table `epin`
--
ALTER TABLE `epin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;
--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `prizes`
--
ALTER TABLE `prizes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
--
-- AUTO_INCREMENT for table `subscribe`
--
ALTER TABLE `subscribe`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1129;
--
-- AUTO_INCREMENT for table `winner`
--
ALTER TABLE `winner`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `winner_control`
--
ALTER TABLE `winner_control`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
