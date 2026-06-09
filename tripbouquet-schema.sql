/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.5.29-MariaDB, for Linux (x86_64)
--
-- Host: tripbouquet-temp-restore.cuqbsfo6nkhb.ap-south-1.rds.amazonaws.com    Database: travlogy_productiondb
-- ------------------------------------------------------
-- Server version	8.0.40

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `travlogy_productiondb`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `travlogy_productiondb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `travlogy_productiondb`;

--
-- Table structure for table `aadharpay_agent_merchant_code`
--

DROP TABLE IF EXISTS `aadharpay_agent_merchant_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `aadharpay_agent_merchant_code` (
  `id` int NOT NULL AUTO_INCREMENT,
  `agent_id` int DEFAULT NULL,
  `merchant_code` int DEFAULT NULL,
  `firm` varchar(100) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `confirmation_request_id` varchar(45) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '0',
  `ip_address` varchar(45) DEFAULT NULL,
  `latitude` varchar(45) DEFAULT NULL,
  `longitude` varchar(45) DEFAULT NULL,
  `refno` varchar(45) DEFAULT NULL,
  `txnid` varchar(45) DEFAULT NULL,
  `callback_status` tinyint(1) DEFAULT NULL,
  `statusbank2` tinyint(1) DEFAULT NULL,
  `bank1` tinyint(1) DEFAULT NULL,
  `bank2` tinyint(1) DEFAULT NULL,
  `bank3` tinyint(1) DEFAULT NULL,
  `is_new` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `aadharpay_transaction_helper`
--

DROP TABLE IF EXISTS `aadharpay_transaction_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `aadharpay_transaction_helper` (
  `id` int NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `aadhar` varchar(45) DEFAULT NULL,
  `bank_iinno` varchar(45) DEFAULT NULL,
  `request_remarks` varchar(45) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `status_text` varchar(200) DEFAULT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `supplier_charge` decimal(12,2) DEFAULT NULL,
  `company_commission_charge` decimal(12,2) DEFAULT NULL,
  `distributor_commission_charge` decimal(12,2) DEFAULT NULL,
  `distributor_tds` decimal(12,2) DEFAULT NULL,
  `agent_charge` decimal(12,2) DEFAULT NULL,
  `agent_commission_charge` decimal(12,2) DEFAULT NULL,
  `agent_tds` decimal(12,2) DEFAULT NULL,
  `total_commission` decimal(12,2) DEFAULT NULL,
  `agent_id` int DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `latitude` varchar(45) DEFAULT NULL,
  `longitude` varchar(45) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  `update_count` int DEFAULT NULL,
  `update_ip_address` varchar(45) DEFAULT NULL,
  `updated` datetime DEFAULT NULL,
  `created` datetime DEFAULT CURRENT_TIMESTAMP,
  `ack_no` varchar(45) DEFAULT NULL,
  `status_code` int DEFAULT NULL,
  `error_code` varchar(45) DEFAULT NULL,
  `is_aeps` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `additional_service_request_web`
--

DROP TABLE IF EXISTS `additional_service_request_web`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `additional_service_request_web` (
  `REQ_ID` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(50) DEFAULT NULL,
  `REQ_OBJ` text,
  `STATUS` tinyint(1) DEFAULT '0',
  `query_date` datetime DEFAULT NULL,
  `webservices` varchar(20) DEFAULT 'abacus',
  `carrier` varchar(50) DEFAULT NULL,
  `origin` varchar(50) DEFAULT NULL,
  `destination` varchar(50) DEFAULT NULL,
  `farebasiscode` varchar(50) DEFAULT NULL,
  `travel_date` datetime DEFAULT NULL,
  `NoOfAdults` int DEFAULT NULL,
  `NoofChilds` int DEFAULT '0',
  `NoofInfant` int DEFAULT '0',
  `avail_request` varchar(1000) DEFAULT ' ',
  PRIMARY KEY (`REQ_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `additional_service_response_web`
--

DROP TABLE IF EXISTS `additional_service_response_web`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `additional_service_response_web` (
  `RES_ID` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(50) DEFAULT NULL,
  `RES_OBJ` longtext,
  `STATUS` tinyint(1) NOT NULL DEFAULT '0',
  `indigoSessionId` varchar(1000) DEFAULT 'NA',
  `JourneySellKey` varchar(1000) DEFAULT 'NA',
  `FareSellKey` varchar(1000) DEFAULT 'NA',
  PRIMARY KEY (`RES_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `airFareCalender`
--

DROP TABLE IF EXISTS `airFareCalender`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `airFareCalender` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partnerid` int NOT NULL,
  `origin` varchar(4) DEFAULT NULL,
  `destination` varchar(4) DEFAULT ' ',
  `travelDate` varchar(20) NOT NULL,
  `carrier` varchar(5) NOT NULL,
  `flightNumber` int DEFAULT NULL,
  `fare` double(10,2) NOT NULL DEFAULT '0.00',
  `actualfare` varchar(20) DEFAULT ' ',
  `insertdate` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `partnerid` (`partnerid`,`origin`,`travelDate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_avail_cache`
--

DROP TABLE IF EXISTS `air_avail_cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_avail_cache` (
  `id` int NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_fare_details`
--

DROP TABLE IF EXISTS `air_fare_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_fare_details` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `flightNo` varchar(20) DEFAULT NULL,
  `flightno_from` int DEFAULT '0',
  `flightno_to` int DEFAULT '0',
  `Class` text,
  `P_Discount` double(5,2) NOT NULL DEFAULT '0.00',
  `p_discount_basic` double(15,2) NOT NULL DEFAULT '0.00',
  `p_discount_gross` double(15,2) NOT NULL DEFAULT '0.00',
  `A_Discount` int NOT NULL DEFAULT '0',
  `A_Amount` int NOT NULL DEFAULT '0',
  `Valid_From` varchar(20) DEFAULT NULL,
  `Valid_To` varchar(20) DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `client_id` int DEFAULT '1001',
  `discount_on` char(1) DEFAULT 'B' COMMENT 'B=Base Fare & G=Gross Fare (Base Fare + Taxes)',
  `p_p_discount` double(15,2) DEFAULT '0.00',
  `p_a_discount` double(15,2) DEFAULT '0.00',
  `p_a_amount` double(15,2) DEFAULT '0.00',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `C_Id` bigint DEFAULT '0',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `client_id` (`client_id`,`domestic_international_flag`,`Carrier`,`flightNo`,`Valid_From`,`Valid_To`),
  KEY `C_Id` (`C_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_fare_details_codeshare`
--

DROP TABLE IF EXISTS `air_fare_details_codeshare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_fare_details_codeshare` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `flightNo` varchar(20) DEFAULT NULL,
  `flightno_from` int DEFAULT '0',
  `flightno_to` int DEFAULT '0',
  `Class` text,
  `P_Discount` double(5,2) NOT NULL DEFAULT '0.00',
  `p_discount_basic` double(15,2) NOT NULL DEFAULT '0.00',
  `p_discount_gross` double(15,2) NOT NULL DEFAULT '0.00',
  `A_Discount` int NOT NULL DEFAULT '0',
  `A_Amount` int NOT NULL DEFAULT '0',
  `Valid_From` varchar(20) DEFAULT NULL,
  `Valid_To` varchar(20) DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `client_id` int DEFAULT '1001',
  `discount_on` char(1) DEFAULT 'B' COMMENT 'B=Base Fare & G=Gross Fare (Base Fare + Taxes)',
  `p_p_discount` double(15,2) DEFAULT '0.00',
  `p_a_discount` double(15,2) DEFAULT '0.00',
  `p_a_amount` double(15,2) DEFAULT '0.00',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `C_Id` bigint DEFAULT '0',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `p_discount_basic_codeshare` double(15,3) DEFAULT '0.000',
  `p_discount_gross_codeshare` double(15,3) DEFAULT '0.000',
  `A_Discount_codeshare` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `client_id` (`client_id`,`domestic_international_flag`,`Carrier`,`flightNo`,`Valid_From`,`Valid_To`),
  KEY `C_Id` (`C_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_fare_details_corp`
--

DROP TABLE IF EXISTS `air_fare_details_corp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_fare_details_corp` (
  `User_ID` int NOT NULL,
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `flightNo` varchar(20) DEFAULT '0',
  `flightno_from` int DEFAULT '0',
  `flightno_to` int DEFAULT '0',
  `Class` text,
  `P_Discount` double(15,3) NOT NULL DEFAULT '0.000',
  `p_discount_basic` double(15,2) NOT NULL DEFAULT '0.00',
  `p_discount_gross` double(15,2) NOT NULL DEFAULT '0.00',
  `A_Discount` int NOT NULL DEFAULT '0',
  `A_Amount` int NOT NULL DEFAULT '0',
  `Valid_From` varchar(20) DEFAULT NULL,
  `Valid_To` varchar(20) DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `discount_on` char(1) DEFAULT 'B' COMMENT 'B=Base Fare & G=Gross Fare',
  `p_p_discount` double(15,2) DEFAULT '0.00',
  `p_a_discount` double(15,2) DEFAULT '0.00',
  `p_a_amount` double(15,2) DEFAULT '0.00',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `C_Id` bigint DEFAULT '0',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `User_ID` (`User_ID`,`domestic_international_flag`,`Carrier`,`flightNo`,`Valid_From`,`Valid_To`),
  KEY `C_Id` (`C_Id`),
  KEY `idx_1` (`statusFlag`,`C_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=634 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_fare_details_corp_codeshare`
--

DROP TABLE IF EXISTS `air_fare_details_corp_codeshare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_fare_details_corp_codeshare` (
  `User_ID` int NOT NULL,
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `flightNo` varchar(20) DEFAULT '0',
  `flightno_from` int DEFAULT '0',
  `flightno_to` int DEFAULT '0',
  `Class` text,
  `P_Discount` double(15,3) NOT NULL DEFAULT '0.000',
  `p_discount_basic` double(15,2) NOT NULL DEFAULT '0.00',
  `p_discount_gross` double(15,2) NOT NULL DEFAULT '0.00',
  `A_Discount` int NOT NULL DEFAULT '0',
  `A_Amount` int NOT NULL DEFAULT '0',
  `Valid_From` varchar(20) DEFAULT NULL,
  `Valid_To` varchar(20) DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `discount_on` char(1) DEFAULT 'B' COMMENT 'B=Base Fare & G=Gross Fare',
  `p_p_discount` double(15,2) DEFAULT '0.00',
  `p_a_discount` double(15,2) DEFAULT '0.00',
  `p_a_amount` double(15,2) DEFAULT '0.00',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `C_Id` bigint DEFAULT '0',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `p_discount_basic_codeshare` double(15,2) DEFAULT '0.00',
  `p_discount_gross_codeshare` double(15,2) DEFAULT '0.00',
  `A_Discount_codeshare` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `User_ID` (`User_ID`,`domestic_international_flag`,`Carrier`,`flightNo`,`Valid_From`,`Valid_To`),
  KEY `C_Id` (`C_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_fare_diff`
--

DROP TABLE IF EXISTS `air_fare_diff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_fare_diff` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `AbacusAdultBaseFare` varchar(11) DEFAULT NULL,
  `ArzooAdultBaseFare` varchar(11) DEFAULT NULL,
  `origin` varchar(11) DEFAULT NULL,
  `destination` varchar(11) DEFAULT NULL,
  `carrier` varchar(11) DEFAULT NULL,
  `flightNum` varchar(11) DEFAULT NULL,
  `cabin` varchar(11) DEFAULT NULL,
  `departDate` varchar(25) DEFAULT NULL,
  `arrivalDate` varchar(25) DEFAULT NULL,
  `farebasiscode` text,
  `sync` char(1) DEFAULT 'F',
  `Error_desc` text,
  `created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`UID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_rules`
--

DROP TABLE IF EXISTS `air_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_rules` (
  `uid` tinyint NOT NULL AUTO_INCREMENT,
  `carrier` varchar(3) DEFAULT NULL,
  `booking_class` varchar(2) DEFAULT NULL,
  `refundable` varchar(10) DEFAULT NULL,
  `reschedule_chg` text,
  `fare_type` text,
  `cancelation_chg` text,
  `rules` text,
  `rule_order` tinyint DEFAULT '0',
  `restricted_fare` char(1) DEFAULT 'Y',
  PRIMARY KEY (`uid`),
  UNIQUE KEY `uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `arz_desiya_etourcity`
--

DROP TABLE IF EXISTS `arz_desiya_etourcity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `arz_desiya_etourcity` (
  `Travlogy` varchar(200) DEFAULT NULL,
  `tid` int DEFAULT NULL,
  `uid` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `arzoo_partner`
--

DROP TABLE IF EXISTS `arzoo_partner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `arzoo_partner` (
  `discount_id` int NOT NULL DEFAULT '0',
  `description` varchar(100) NOT NULL,
  `discount_type` varchar(20) NOT NULL DEFAULT 'N' COMMENT 'for psa ''Y''',
  `partner_id` int DEFAULT '0',
  `partnerid` int DEFAULT '0',
  `variable_commission_retain` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`discount_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bene_name_verify`
--

DROP TABLE IF EXISTS `bene_name_verify`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bene_name_verify` (
  `id` int NOT NULL AUTO_INCREMENT,
  `mobile` varchar(45) DEFAULT NULL,
  `accno` varchar(45) DEFAULT NULL,
  `bankid` int DEFAULT NULL,
  `referenceid` int DEFAULT NULL,
  `pincode` varchar(45) DEFAULT NULL,
  `address` varchar(245) DEFAULT NULL,
  `dob` varchar(45) DEFAULT NULL,
  `gst_state` varchar(45) DEFAULT NULL,
  `bene_id` varchar(45) DEFAULT NULL,
  `benename` varchar(245) DEFAULT NULL,
  `ifsc` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3162 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_booking_remarks`
--

DROP TABLE IF EXISTS `bus_booking_remarks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_booking_remarks` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `created_by` varchar(45) DEFAULT NULL,
  `created_by_name` varchar(45) DEFAULT NULL,
  `created_on` varchar(45) DEFAULT NULL,
  `event_category` varchar(45) DEFAULT NULL,
  `last_modified_by` varchar(45) DEFAULT NULL,
  `last_modified_by_name` varchar(45) DEFAULT NULL,
  `last_modified_on` varchar(45) DEFAULT NULL,
  `remarks` varchar(400) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_city_master`
--

DROP TABLE IF EXISTS `bus_city_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_city_master` (
  `CityName` varchar(50) DEFAULT NULL,
  `CityCode` int NOT NULL AUTO_INCREMENT,
  `status` tinyint(1) DEFAULT '0',
  `TBOID` int NOT NULL DEFAULT '0',
  `REDBUSID` int DEFAULT '0',
  PRIMARY KEY (`CityCode`)
) ENGINE=InnoDB AUTO_INCREMENT=34035 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_discount_master`
--

DROP TABLE IF EXISTS `bus_discount_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_discount_master` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `userid` varchar(20) DEFAULT NULL,
  `partnerid` int DEFAULT '1001',
  `Start_Date` datetime DEFAULT NULL,
  `End_Date` datetime DEFAULT NULL,
  `P_Discount` double(5,2) NOT NULL DEFAULT '0.00',
  `A_Discount` int NOT NULL DEFAULT '0',
  `A_Amount` int NOT NULL DEFAULT '0',
  `statusFlag` char(1) DEFAULT 'E',
  `dataTimeModification` datetime DEFAULT NULL,
  `C_id` bigint DEFAULT NULL,
  `commission` double(15,2) DEFAULT '0.00',
  `V_Discount` double(15,2) DEFAULT '0.00',
  `supplier_id` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_passenger`
--

DROP TABLE IF EXISTS `bus_passenger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_passenger` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `lead_passenger` tinyint(1) DEFAULT NULL,
  `title` varchar(45) DEFAULT NULL,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `gender` int DEFAULT NULL,
  `age` int DEFAULT NULL,
  `address` varchar(256) DEFAULT NULL,
  `id_number` varchar(45) DEFAULT NULL,
  `id_type` varchar(45) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `phone_no` varchar(20) DEFAULT NULL,
  `seat_index` int DEFAULT NULL,
  `seat_name` varchar(45) DEFAULT NULL,
  `seat_is_upper` tinyint(1) DEFAULT NULL,
  `seat_offered_price` decimal(12,2) DEFAULT NULL,
  `seat_json` text,
  `seat_booking_amount` decimal(12,2) DEFAULT NULL,
  `is_cancelled` tinyint(1) DEFAULT NULL,
  `supplier_charge` decimal(12,2) DEFAULT NULL,
  `company_charge` decimal(12,2) DEFAULT NULL,
  `distributor_charge` decimal(12,2) DEFAULT NULL,
  `distributor_tds` decimal(12,2) DEFAULT NULL,
  `agent_charge` decimal(12,2) DEFAULT NULL,
  `agent_tds` decimal(12,2) DEFAULT NULL,
  `can_id` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_redbus_block_master`
--

DROP TABLE IF EXISTS `bus_redbus_block_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_redbus_block_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(100) DEFAULT NULL,
  `response_obj` text,
  `response_type` varchar(20) DEFAULT ' ',
  `created_datetime` varchar(20) DEFAULT ' ',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_supplier_master`
--

DROP TABLE IF EXISTS `bus_supplier_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_supplier_master` (
  `supplier_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `upper_commission` double(15,2) DEFAULT '0.00',
  `activeflag` char(1) DEFAULT 'N',
  `variable_percentage` double(15,2) DEFAULT '0.00',
  `base_supplier` char(1) DEFAULT 'N',
  PRIMARY KEY (`supplier_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_ticket_cancel_policy`
--

DROP TABLE IF EXISTS `bus_ticket_cancel_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_ticket_cancel_policy` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cancellation_charge` decimal(12,2) DEFAULT NULL,
  `cancellation_charge_type` varchar(45) DEFAULT NULL,
  `policy_string` varchar(400) DEFAULT NULL,
  `time_before_dept` varchar(45) DEFAULT NULL,
  `from_date` varchar(45) DEFAULT NULL,
  `to_date` varchar(45) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_ticket_cancellation`
--

DROP TABLE IF EXISTS `bus_ticket_cancellation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_ticket_cancellation` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `remarks` varchar(45) DEFAULT NULL,
  `supplier_change_request_id` int DEFAULT NULL,
  `supplier_credit_note_no` varchar(45) DEFAULT NULL,
  `supplier_change_request_status` int DEFAULT NULL,
  `supplier_change_request_status_text` varchar(45) DEFAULT NULL,
  `supplier_credit_note_created_on` varchar(45) DEFAULT NULL,
  `supplier_total_price` decimal(12,2) DEFAULT NULL,
  `supplier_refunded_amount` decimal(12,2) DEFAULT NULL,
  `supplier_cancellation_charge` decimal(12,2) DEFAULT NULL,
  `supplier_total_service_charge` decimal(12,2) DEFAULT NULL,
  `company_cancellation_charge` decimal(12,2) DEFAULT NULL,
  `net_refunded_amount` decimal(12,2) DEFAULT NULL,
  `is_rollback` tinyint(1) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  `seat_id` varchar(50) DEFAULT NULL,
  `can_req_datetime` varchar(20) DEFAULT NULL,
  `can_req_remark` mediumtext,
  `can_req_by` varchar(45) DEFAULT NULL,
  `can_status` varchar(45) DEFAULT 'Pending',
  `can_remark` mediumtext,
  `can_by` varchar(45) DEFAULT NULL,
  `can_datetime` varchar(20) DEFAULT NULL,
  `refund_status` varchar(45) DEFAULT 'Pending',
  `refund_datetime` varchar(20) DEFAULT NULL,
  `refund_remark` mediumtext,
  `refund_by` varchar(45) DEFAULT NULL,
  `tds_reversed` decimal(15,2) DEFAULT '0.00',
  `final_refund_amount` decimal(15,2) DEFAULT '0.00',
  `discount_recalled` decimal(15,2) DEFAULT '0.00',
  `commission_recalled` decimal(15,2) DEFAULT '0.00',
  `dsa_tds_recalled` decimal(15,2) DEFAULT '0.00',
  `company_charge_recalled` decimal(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_transaction_helper`
--

DROP TABLE IF EXISTS `bus_transaction_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_transaction_helper` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `reference_no` int DEFAULT NULL,
  `trace_id` varchar(45) DEFAULT NULL,
  `is_domestic` tinyint(1) DEFAULT '1',
  `ticket_no` varchar(45) DEFAULT NULL,
  `arrival_time` varchar(45) DEFAULT NULL,
  `block_duration` varchar(45) DEFAULT NULL,
  `booking_status` int DEFAULT NULL,
  `booking_mode` int DEFAULT NULL,
  `bus_id` int DEFAULT NULL,
  `bus_type` varchar(100) DEFAULT NULL,
  `date_of_journey` varchar(45) DEFAULT NULL,
  `departure_time` varchar(45) DEFAULT NULL,
  `destination` varchar(100) DEFAULT NULL,
  `destination_id` int DEFAULT NULL,
  `origin` varchar(100) DEFAULT NULL,
  `origin_id` int DEFAULT NULL,
  `route_id` varchar(45) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `status_text` varchar(500) DEFAULT NULL,
  `http_status_code` int DEFAULT NULL,
  `no_of_seats` varchar(45) DEFAULT NULL,
  `travel_name` varchar(100) DEFAULT NULL,
  `travel_operator_pnr` varchar(145) DEFAULT NULL,
  `boardingpoint_details` varchar(100) DEFAULT NULL,
  `dropingpoint_details` varchar(100) DEFAULT NULL,
  `supplier_invoice_number` varchar(45) DEFAULT NULL,
  `supplier_invoice_created_on` varchar(45) DEFAULT NULL,
  `supplier_invoice_created_by` varchar(45) DEFAULT NULL,
  `supplier_invoice_amount` varchar(45) DEFAULT NULL,
  `supplier_invoice_status` int DEFAULT NULL,
  `supplier_invoice_status_text` varchar(45) DEFAULT NULL,
  `price_json` text,
  `booking_amount` decimal(12,2) DEFAULT NULL,
  `supplier_charge` decimal(12,2) DEFAULT NULL,
  `company_charge` decimal(12,2) DEFAULT NULL,
  `distributor_charge` decimal(12,2) DEFAULT NULL,
  `agent_charge` decimal(12,2) DEFAULT NULL,
  `supplier_commission` decimal(12,2) DEFAULT NULL,
  `commission` decimal(12,2) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `agent_markup` decimal(12,2) DEFAULT NULL,
  `distributor_tds` decimal(12,2) DEFAULT NULL,
  `agent_tds` decimal(12,2) DEFAULT NULL,
  `is_cancelled` tinyint(1) DEFAULT NULL,
  `is_rolledback` tinyint(1) DEFAULT NULL,
  `is_refunded` tinyint(1) DEFAULT NULL,
  `refund_amount` decimal(12,2) DEFAULT NULL,
  `agent_id` int DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `boardingpoint_number` varchar(50) DEFAULT NULL,
  `dropingpoint_number` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commission_charge_agent`
--

DROP TABLE IF EXISTS `commission_charge_agent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_charge_agent` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `company_to_directagent_id` int DEFAULT NULL,
  `distributor_to_agent_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `charge_percentage` decimal(12,2) DEFAULT NULL,
  `charge_fixed` decimal(12,2) DEFAULT NULL,
  `charge_maximum_limit` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commission_charge_company_to_customer`
--

DROP TABLE IF EXISTS `commission_charge_company_to_customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_charge_company_to_customer` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `supplier_to_company_id` int unsigned NOT NULL,
  `discount_percentage` decimal(12,2) DEFAULT NULL,
  `discount_fixed` decimal(12,2) DEFAULT NULL,
  `discount_maximum_limit` decimal(12,2) DEFAULT NULL,
  `charge_percentage` decimal(12,2) DEFAULT NULL,
  `charge_fixed` decimal(12,2) DEFAULT NULL,
  `charge_maximum_limit` decimal(12,2) DEFAULT NULL,
  `variable_commission_percentage` decimal(12,2) DEFAULT NULL,
  `variable_commission_percentage_maximum_limit` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `supplier_to_company_id_fk_idx` (`supplier_to_company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commission_charge_company_to_directagent`
--

DROP TABLE IF EXISTS `commission_charge_company_to_directagent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_charge_company_to_directagent` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `supplier_to_company_id` int unsigned NOT NULL,
  `commission_slab_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `commission_percentage` decimal(12,2) DEFAULT NULL,
  `commission_fixed` decimal(12,2) DEFAULT NULL,
  `charge_percentage` decimal(12,2) DEFAULT NULL,
  `charge_fixed` decimal(12,2) DEFAULT NULL,
  `variable_commission_percentage` varchar(45) DEFAULT NULL,
  `commission_maximum_limit` decimal(12,2) DEFAULT NULL,
  `charge_maximum_limit` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `supplier_to_company_id_fk_idx` (`supplier_to_company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commission_charge_company_to_distributor`
--

DROP TABLE IF EXISTS `commission_charge_company_to_distributor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_charge_company_to_distributor` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `supplier_to_company_id` int NOT NULL,
  `commission_slab_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `commission_percentage` decimal(12,2) DEFAULT NULL,
  `commission_fixed` decimal(12,2) DEFAULT NULL,
  `charge_percentage` decimal(12,2) DEFAULT NULL,
  `charge_fixed` decimal(12,2) DEFAULT NULL,
  `variable_commission_percentage` decimal(12,2) DEFAULT NULL,
  `charge_maximum_limit` decimal(12,2) DEFAULT NULL,
  `commission_maximum_limit` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `supplier_to_company_fk_idx` (`supplier_to_company_id`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`tripbouquetadmin`@`%`*/ /*!50003 TRIGGER `commission_charge_company_to_distributor_BEFORE_UPDATE` BEFORE UPDATE ON `commission_charge_company_to_distributor` FOR EACH ROW BEGIN
  update commission_charge_distributor_to_agent 
    set commission_percentage = commission_percentage * (NEW.commission_percentage/OLD.commission_percentage),
         commission_fixed = NEW.commission_fixed * (NEW.commission_fixed/OLD.commission_fixed)
        where company_to_distributor_id = NEW.id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `commission_charge_distributor_to_agent`
--

DROP TABLE IF EXISTS `commission_charge_distributor_to_agent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_charge_distributor_to_agent` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `company_to_distributor_id` int NOT NULL,
  `commission_slab_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `commission_percentage` decimal(12,2) DEFAULT NULL,
  `commission_fixed` decimal(12,2) DEFAULT NULL,
  `charge_percentage` decimal(12,2) DEFAULT NULL,
  `charge_fixed` decimal(12,2) DEFAULT NULL,
  `variable_commission_percentage` decimal(12,2) DEFAULT NULL,
  `commission_maximum_limit` decimal(12,2) DEFAULT NULL,
  `charge_maximum_limit` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `company_to_distributor_id_fk_idx` (`company_to_distributor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=244 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commission_charge_slab`
--

DROP TABLE IF EXISTS `commission_charge_slab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_charge_slab` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slab_type_id` int NOT NULL,
  `active` tinyint(1) NOT NULL,
  `dflt` tinyint(1) NOT NULL,
  `valid_from` datetime NOT NULL,
  `valid_to` datetime NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commission_charge_slab_type`
--

DROP TABLE IF EXISTS `commission_charge_slab_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_charge_slab_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commission_charge_supplier_to_company`
--

DROP TABLE IF EXISTS `commission_charge_supplier_to_company`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_charge_supplier_to_company` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `supplier_id` int DEFAULT NULL,
  `service_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `sub_category_id` int DEFAULT NULL,
  `slab_id` int DEFAULT NULL,
  `commission_percentage` decimal(12,2) DEFAULT NULL,
  `commission_fixed` decimal(12,2) DEFAULT NULL,
  `charge_percentage` decimal(12,2) DEFAULT NULL,
  `charge_fixed` decimal(12,2) DEFAULT NULL,
  `is_variable_commission` tinyint(1) DEFAULT NULL,
  `commission_maximum_limit` decimal(12,2) DEFAULT NULL,
  `charge_maximum_limit` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`tripbouquetadmin`@`%`*/ /*!50003 TRIGGER `commission_charge_supplier_to_company_BEFORE_UPDATE` BEFORE UPDATE ON `commission_charge_supplier_to_company` FOR EACH ROW BEGIN
  update commission_charge_company_to_distributor 
    set commission_percentage = commission_percentage * (NEW.commission_percentage/OLD.commission_percentage),
         commission_fixed = NEW.commission_fixed * (NEW.commission_fixed/OLD.commission_fixed)
        where supplier_to_company_id = NEW.id;
        
        
  update commission_charge_company_to_directagent 
    set commission_percentage = commission_percentage * (NEW.commission_percentage/OLD.commission_percentage),
         commission_fixed = NEW.commission_fixed * (NEW.commission_fixed/OLD.commission_fixed)
        where supplier_to_company_id = NEW.id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `commission_charge_user_slab`
--

DROP TABLE IF EXISTS `commission_charge_user_slab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_charge_user_slab` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  `slab_id` int NOT NULL,
  `active` tinyint(1) NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1788 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `credit_base_master`
--

DROP TABLE IF EXISTS `credit_base_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_base_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userid` int DEFAULT NULL,
  `partnerid` int DEFAULT NULL,
  `created_datetime` varchar(20) DEFAULT NULL,
  `top_limit` double(15,2) DEFAULT '0.00',
  `updatedby` varchar(100) DEFAULT NULL,
  `active` char(1) DEFAULT 'N' COMMENT 'N = InActive, Y = Active',
  `revoke_datetime` varchar(20) DEFAULT ' ',
  `revoked_by` varchar(100) DEFAULT ' ',
  `days` int DEFAULT '0',
  `EncString` varchar(30) DEFAULT ' ',
  `approvalId` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `userid` (`userid`,`partnerid`,`active`),
  KEY `approvalId_idx` (`approvalId`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `credit_base_master_approval`
--

DROP TABLE IF EXISTS `credit_base_master_approval`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_base_master_approval` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userid` int DEFAULT NULL,
  `partnerid` int DEFAULT NULL,
  `created_datetime` varchar(20) DEFAULT NULL,
  `top_limit` double(15,2) DEFAULT '0.00',
  `updatedby` varchar(100) DEFAULT NULL,
  `active` char(1) DEFAULT 'N' COMMENT 'N = Approval Panding , Y = Approved , R = Rejected',
  `revoke_datetime` varchar(20) DEFAULT ' ',
  `revoked_by` varchar(100) DEFAULT ' ',
  `days` int DEFAULT '0',
  `approvalCode` varchar(10) DEFAULT NULL,
  `approvedBy` varchar(45) DEFAULT ' ',
  `approvedAt` varchar(20) DEFAULT ' ',
  `actionString` varchar(45) DEFAULT ' ',
  `remarks` varchar(1000) DEFAULT ' ',
  PRIMARY KEY (`id`),
  KEY `userid` (`userid`,`partnerid`,`active`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `credit_child`
--

DROP TABLE IF EXISTS `credit_child`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_child` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `master_credit_id` int DEFAULT NULL,
  `valid_from` varchar(20) DEFAULT ' ',
  `valid_to` varchar(20) DEFAULT ' ',
  `credit_type` varchar(20) DEFAULT 'Base Credit' COMMENT 'Base Credit , OD',
  `credit_amount` double(15,2) DEFAULT '0.00',
  `credit_utilized` double(15,2) DEFAULT '0.00',
  `credit_balance` double(15,2) DEFAULT '0.00',
  `active_flag` char(1) DEFAULT 'N' COMMENT 'N = InActive , Y = Active , E - Expired',
  `status` char(1) DEFAULT 'N' COMMENT 'N = Not Attempted , P = Processed , R = Rejected ',
  `created_by` varchar(100) DEFAULT ' ',
  `created_date` varchar(20) DEFAULT ' ',
  `remarks` varchar(1000) DEFAULT ' ',
  `approved_by` varchar(100) DEFAULT ' ',
  `approved_date` varchar(20) DEFAULT ' ',
  `approved_remarks` varchar(1000) DEFAULT ' ',
  `revoked_by` varchar(100) DEFAULT ' ',
  `revoked_date` varchar(20) DEFAULT ' ',
  `revoked_remarks` varchar(1000) DEFAULT ' ',
  `wallet_balance` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`uid`),
  KEY `master_credit` (`master_credit_id`),
  CONSTRAINT `credit_child_fk` FOREIGN KEY (`master_credit_id`) REFERENCES `credit_master` (`credit_uid`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `credit_child_txn`
--

DROP TABLE IF EXISTS `credit_child_txn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_child_txn` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tid` varchar(100) DEFAULT '0',
  `txn_date` varchar(20) DEFAULT ' ',
  `created_date` varchar(20) DEFAULT ' ',
  `userid` int DEFAULT '0',
  `partnerid` int DEFAULT '0',
  `charge_type` varchar(2) DEFAULT 'D' COMMENT 'D = Debit  , CR = Refund , CT = Topup , CD = Deposit',
  `master_credit_id` int DEFAULT '0',
  `credit_id` int DEFAULT '0',
  `opening_credit_balance` double(15,2) DEFAULT '0.00',
  `credit_utilized` double(15,2) DEFAULT '0.00',
  `txn_amount` double(15,2) DEFAULT '0.00',
  `closing_credit_balance` double(15,2) DEFAULT '0.00',
  `remarks` varchar(1000) DEFAULT ' ',
  `opening_balance` double(15,2) DEFAULT '0.00',
  `closing_balance` double(15,2) DEFAULT '0.00',
  `amount_received` char(1) DEFAULT 'N',
  `amount_received_at` varchar(20) DEFAULT ' ',
  `deposit_request_id` varchar(100) DEFAULT ' ',
  `balance_txn_amount` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`uid`),
  KEY `creditid_idx` (`credit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `credit_master`
--

DROP TABLE IF EXISTS `credit_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_master` (
  `credit_uid` int NOT NULL AUTO_INCREMENT,
  `userid` int DEFAULT NULL,
  `partnerid` int DEFAULT NULL,
  `adminid` int DEFAULT '0',
  `valid_from` varchar(20) DEFAULT ' ',
  `valid_to` varchar(20) DEFAULT ' ',
  `days` int DEFAULT '0',
  `wallet_balance` double(15,2) DEFAULT '0.00',
  `credit_amount` double(15,2) DEFAULT '0.00',
  `credit_utilized` double(15,2) DEFAULT '0.00',
  `total_refund_amount` double(15,2) DEFAULT '0.00',
  `total_deposit_amount` double(15,2) DEFAULT '0.00',
  `total_topup_amount` double(15,2) DEFAULT '0.00',
  `closing_balance` double(15,2) DEFAULT '0.00',
  `balance_deposit` double(15,2) DEFAULT '0.00',
  `created_by` varchar(100) DEFAULT ' ',
  `created_date` varchar(20) DEFAULT ' ',
  `uniqueID` varchar(50) DEFAULT ' ',
  `balance_deposit_id` varchar(100) DEFAULT ' ',
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`credit_uid`),
  KEY `userid` (`userid`,`partnerid`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `credit_matching`
--

DROP TABLE IF EXISTS `credit_matching`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `credit_matching` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `master_credit_id` int DEFAULT NULL,
  `credit_id` int DEFAULT NULL,
  `credit_txn_id` int DEFAULT NULL,
  `txn_id` int DEFAULT NULL,
  `txn_amount` double(15,2) DEFAULT '0.00',
  `amount_adjested` double(15,2) DEFAULT '0.00',
  `balance_amount` double(15,2) DEFAULT '0.00',
  `deposit_request_id` varchar(100) DEFAULT ' ',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `discount_voucher_master`
--

DROP TABLE IF EXISTS `discount_voucher_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `discount_voucher_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `voucher_code` varchar(20) NOT NULL,
  `description` varchar(400) DEFAULT NULL,
  `terms_condition` text,
  `valid_from` varchar(20) DEFAULT NULL,
  `valid_to` varchar(20) DEFAULT NULL,
  `voucher_type` char(1) DEFAULT 'A' COMMENT 'A = Actual , P = Percentage',
  `voucher_value` double(15,2) DEFAULT '0.00',
  `active` char(1) DEFAULT 'Y',
  `company_markup_type` char(1) DEFAULT 'A' COMMENT 'A = Actual , P = Percentage',
  `company_markup_value` double(15,2) DEFAULT '0.00',
  `created_datetime` varchar(20) DEFAULT NULL,
  `created_by` varchar(100) DEFAULT NULL,
  `offer_details` text,
  `what_do_you_get` text,
  `how_do_you_get` text,
  `cancellation_terms_conditions` text,
  `promo_image` varchar(100) DEFAULT ' ',
  `available_for` varchar(45) DEFAULT 'B2C' COMMENT 'B2C / B2B / Both',
  `service` varchar(45) DEFAULT 'Flight' COMMENT 'Flight / Hotel / Bus ',
  `carrier` varchar(10) DEFAULT 'All',
  `fareType` varchar(100) DEFAULT 'All',
  PRIMARY KEY (`uid`),
  UNIQUE KEY `voucher_code` (`voucher_code`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmt_bank`
--

DROP TABLE IF EXISTS `dmt_bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmt_bank` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bank_name` varchar(150) DEFAULT NULL,
  `ifsc_code` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1941 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmt_beneficiary`
--

DROP TABLE IF EXISTS `dmt_beneficiary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmt_beneficiary` (
  `beneficiary_id` int unsigned NOT NULL AUTO_INCREMENT,
  `mobile` varchar(45) DEFAULT NULL,
  `bene_id` int DEFAULT NULL,
  `bank_id` varchar(45) DEFAULT NULL,
  `bank_name` varchar(45) DEFAULT NULL,
  `name` varchar(45) DEFAULT NULL,
  `acc_no` varchar(45) DEFAULT NULL,
  `ifsc` varchar(45) DEFAULT NULL,
  `verified` varchar(45) DEFAULT NULL,
  `bank_type` varchar(45) DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT '0',
  `gst_state` varchar(45) DEFAULT NULL,
  `dob` varchar(45) DEFAULT NULL,
  `address` varchar(256) DEFAULT NULL,
  `pincode` varchar(45) DEFAULT NULL,
  `bank3` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`beneficiary_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8776 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmt_beneficiary_backup`
--

DROP TABLE IF EXISTS `dmt_beneficiary_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmt_beneficiary_backup` (
  `beneficiary_id` int unsigned NOT NULL AUTO_INCREMENT,
  `mobile` varchar(45) DEFAULT NULL,
  `bene_id` int DEFAULT NULL,
  `bank_id` varchar(45) DEFAULT NULL,
  `bank_name` varchar(45) DEFAULT NULL,
  `name` varchar(45) DEFAULT NULL,
  `acc_no` varchar(45) DEFAULT NULL,
  `ifsc` varchar(45) DEFAULT NULL,
  `verified` varchar(45) DEFAULT NULL,
  `bank_type` varchar(45) DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`beneficiary_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmt_remitter`
--

DROP TABLE IF EXISTS `dmt_remitter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmt_remitter` (
  `remitter_id` int unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `dob` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `address` varchar(256) DEFAULT NULL,
  `remaining_limit` decimal(12,2) DEFAULT NULL,
  `bank3_flag` varchar(45) DEFAULT NULL,
  `remaining_limit_bank1` decimal(12,2) DEFAULT NULL,
  `remaining_limit_bank2` decimal(12,2) DEFAULT NULL,
  `remaining_limit_bank3` decimal(12,2) DEFAULT NULL,
  `gst_state` varchar(45) DEFAULT NULL,
  `pincode` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`remitter_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmt_transaction_request_log`
--

DROP TABLE IF EXISTS `dmt_transaction_request_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmt_transaction_request_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `bane_id` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `created` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12126 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmtcommissionslabdetails`
--

DROP TABLE IF EXISTS `dmtcommissionslabdetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmtcommissionslabdetails` (
  `id` int NOT NULL AUTO_INCREMENT,
  `slab_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `amt_from` int NOT NULL,
  `amt_to` int NOT NULL,
  `charges_fixed` double DEFAULT NULL,
  `charges_var` double DEFAULT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=342 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmtcommissionslabid_userid`
--

DROP TABLE IF EXISTS `dmtcommissionslabid_userid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmtcommissionslabid_userid` (
  `id` int NOT NULL AUTO_INCREMENT,
  `slab_id` int NOT NULL,
  `user_id` int NOT NULL,
  `active` tinyint(1) NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=413 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmtcommissionslabs`
--

DROP TABLE IF EXISTS `dmtcommissionslabs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmtcommissionslabs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slabtype` int NOT NULL,
  `active` tinyint(1) NOT NULL,
  `dflt` tinyint(1) NOT NULL,
  `valid_from` datetime NOT NULL,
  `valid_to` datetime NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`,`slabtype`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmtcommissionslabtypes`
--

DROP TABLE IF EXISTS `dmtcommissionslabtypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmtcommissionslabtypes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmttaxsettings`
--

DROP TABLE IF EXISTS `dmttaxsettings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmttaxsettings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `amt_from` int NOT NULL,
  `amt_to` int NOT NULL,
  `commission` double NOT NULL,
  `gst` double NOT NULL,
  `tds` double NOT NULL,
  `valid_from` datetime NOT NULL,
  `valid_to` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmttransactions`
--

DROP TABLE IF EXISTS `dmttransactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmttransactions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `User_ID` int NOT NULL,
  `serialno` varchar(50) NOT NULL,
  `referenceno` int NOT NULL,
  `ackno` int NOT NULL,
  `mobile` varchar(50) NOT NULL,
  `bene_id` int DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `commission` decimal(12,2) DEFAULT NULL,
  `rnfi_plus_taxes` decimal(12,2) DEFAULT NULL,
  `agent_charges` decimal(12,2) DEFAULT NULL,
  `distributor_charges` decimal(12,2) DEFAULT NULL,
  `geebaku_charges` decimal(12,2) DEFAULT NULL,
  `txn_status_code` int DEFAULT NULL,
  `txn_status` varchar(100) DEFAULT NULL,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_on` datetime DEFAULT NULL,
  `next_update_on` datetime DEFAULT NULL,
  `update_count` int DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  `pipe` varchar(45) DEFAULT NULL,
  `address` varchar(245) DEFAULT NULL,
  `pincode` varchar(45) DEFAULT NULL,
  `dob` varchar(45) DEFAULT NULL,
  `gst_state` varchar(45) DEFAULT NULL,
  `utr` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18018 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmtvendors`
--

DROP TABLE IF EXISTS `dmtvendors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmtvendors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text,
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `dmtvendorsettings`
--

DROP TABLE IF EXISTS `dmtvendorsettings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dmtvendorsettings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `vendor_id` int NOT NULL,
  `amt_from` int NOT NULL,
  `amt_to` int NOT NULL,
  `vendor_charges_fixed` double NOT NULL DEFAULT '0',
  `vendor_charges_var` double NOT NULL DEFAULT '0',
  `valid_from` datetime NOT NULL,
  `valid_to` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exclusive_offer_category_master`
--

DROP TABLE IF EXISTS `exclusive_offer_category_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `exclusive_offer_category_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(300) DEFAULT ' ',
  `description` varchar(400) DEFAULT ' ',
  `active` char(1) DEFAULT 'Y',
  `created_datetime` varchar(20) DEFAULT ' ',
  `created_by` varchar(100) DEFAULT ' ',
  PRIMARY KEY (`uid`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `exclusive_offer_master`
--

DROP TABLE IF EXISTS `exclusive_offer_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `exclusive_offer_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `promo_heading` varchar(300) DEFAULT ' ',
  `promo_code` varchar(20) NOT NULL DEFAULT ' ',
  `promo_value` double(15,2) DEFAULT '0.00',
  `description` varchar(400) DEFAULT ' ',
  `promo_image` varchar(100) DEFAULT ' ',
  `terms_condition` text,
  `valid_from` varchar(20) DEFAULT ' ',
  `valid_to` varchar(20) DEFAULT ' ',
  `active` char(1) DEFAULT 'Y',
  `created_datetime` varchar(20) DEFAULT ' ',
  `created_by` varchar(100) DEFAULT ' ',
  `offer_details` text,
  `what_do_you_get` text,
  `how_do_you_get` text,
  `cancellation_terms_conditions` text,
  `offer_category` varchar(100) DEFAULT NULL,
  `carrier` varchar(10) DEFAULT 'All',
  `fareType` varchar(100) DEFAULT 'All',
  PRIMARY KEY (`uid`),
  UNIQUE KEY `promo_code` (`promo_code`)
) ENGINE=InnoDB AUTO_INCREMENT=139 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fare_type_airline`
--

DROP TABLE IF EXISTS `fare_type_airline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fare_type_airline` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `airline` varchar(20) DEFAULT NULL,
  `airline_name` varchar(30) DEFAULT ' ',
  `faretypefor` char(1) DEFAULT 'A' COMMENT 'A = All , N = Normal',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fare_type_master`
--

DROP TABLE IF EXISTS `fare_type_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fare_type_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `faretype` varchar(50) DEFAULT ' ',
  `active` char(1) DEFAULT 'Y',
  `faretype_display_name` varchar(50) DEFAULT ' ',
  `airline` varchar(5) DEFAULT ' ',
  `supplier` varchar(50) DEFAULT ' ',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=140 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_agent_markup`
--

DROP TABLE IF EXISTS `fixed_departure_agent_markup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_agent_markup` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `markup` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_cancellation_details`
--

DROP TABLE IF EXISTS `fixed_departure_cancellation_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_cancellation_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `can_id` int DEFAULT NULL,
  `trn_air_passenger_id` int DEFAULT NULL,
  `passenger_id` int DEFAULT NULL,
  `journey_type` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_cancellation_master`
--

DROP TABLE IF EXISTS `fixed_departure_cancellation_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_cancellation_master` (
  `can_id` int NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `user_cancellation_remarks` varchar(45) DEFAULT NULL,
  `supplier_cancellation_charge` decimal(12,2) DEFAULT NULL,
  `supplier_cancellation_remarks` varchar(45) DEFAULT NULL,
  `admin_cancellation_charge` decimal(12,2) DEFAULT NULL,
  `admin_cancellation_remarks` varchar(45) DEFAULT NULL,
  `cancellation_status` enum('PENDING','SEND_FOR_SUPPLIER_APPROVAL','SUPPLIER_APPROVED','SUPPLIER_REJECTED','COMPANY_APPROVED','REFUNDED') DEFAULT NULL,
  `cancellation_date` datetime DEFAULT NULL,
  `refund_amount` decimal(12,2) DEFAULT NULL,
  `refund_date` datetime DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `tid_can_id` int DEFAULT NULL,
  PRIMARY KEY (`can_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_customer_details`
--

DROP TABLE IF EXISTS `fixed_departure_customer_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_customer_details` (
  `passenger_id` int NOT NULL AUTO_INCREMENT,
  `passenager_category` varchar(10) DEFAULT NULL,
  `passenger_title` varchar(10) DEFAULT NULL,
  `passenger_firstname` varchar(100) DEFAULT NULL,
  `paasenger_middlename` varchar(100) DEFAULT NULL,
  `passenger_lastname` varchar(100) DEFAULT NULL,
  `passenger_dob` varchar(100) DEFAULT NULL,
  `passenger_identity_card_type` varchar(100) DEFAULT NULL,
  `passenger_identity_card_no` varchar(100) DEFAULT NULL,
  `passenger_address` varchar(100) DEFAULT NULL,
  `passenger_country` varchar(100) DEFAULT NULL,
  `ticket_id` int DEFAULT NULL,
  `is_lead_passenger` tinyint(1) DEFAULT NULL,
  `passenegr_identity_expiry_date` varchar(50) DEFAULT NULL,
  `is_cancelled` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`passenger_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_distributor_markup`
--

DROP TABLE IF EXISTS `fixed_departure_distributor_markup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_distributor_markup` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `markup` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_flight`
--

DROP TABLE IF EXISTS `fixed_departure_flight`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_flight` (
  `flight_id` int NOT NULL AUTO_INCREMENT,
  `flight_code` varchar(45) DEFAULT NULL,
  `flight_name` varchar(45) DEFAULT NULL,
  `flight_no` varchar(45) DEFAULT NULL,
  `departure_airport_code` varchar(45) DEFAULT NULL,
  `departure_airport` varchar(45) DEFAULT NULL,
  `departure_terminal` varchar(45) DEFAULT NULL,
  `departure_day` varchar(45) DEFAULT NULL,
  `departure_date` varchar(45) DEFAULT NULL,
  `departure_time` varchar(45) DEFAULT NULL,
  `departure_city` varchar(45) DEFAULT NULL,
  `departure_state` varchar(45) DEFAULT NULL,
  `departure_country` varchar(45) DEFAULT NULL,
  `arrival_airport_code` varchar(45) DEFAULT NULL,
  `arrival_airport` varchar(45) DEFAULT NULL,
  `arrival_terminal` varchar(45) DEFAULT NULL,
  `arrival_day` varchar(45) DEFAULT NULL,
  `arrival_date` varchar(45) DEFAULT NULL,
  `arrival_time` varchar(45) DEFAULT NULL,
  `arrival_city` varchar(45) DEFAULT NULL,
  `arrival_state` varchar(45) DEFAULT NULL,
  `arrival_country` varchar(45) DEFAULT NULL,
  `travel_offer_id` int DEFAULT NULL,
  `is_arrival_next_day` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`flight_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_pnr`
--

DROP TABLE IF EXISTS `fixed_departure_pnr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_pnr` (
  `pnr_id` int NOT NULL AUTO_INCREMENT,
  `date_of_journey` varchar(45) DEFAULT NULL,
  `pnr` varchar(45) DEFAULT NULL,
  `travel_offer_id` int DEFAULT NULL,
  `sales_closing_date` varchar(50) DEFAULT NULL,
  `namelist_sending_date` varchar(50) DEFAULT NULL,
  `admin_approve_status` tinyint(1) DEFAULT NULL,
  `supplier_approve_status` tinyint(1) DEFAULT NULL,
  `company_b2b_markup` int DEFAULT NULL,
  `company_b2c_markup` int DEFAULT NULL,
  `available_seats` int DEFAULT NULL,
  `seat_per_pnr` int DEFAULT '0',
  PRIMARY KEY (`pnr_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_settings`
--

DROP TABLE IF EXISTS `fixed_departure_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `aliasFormat` varchar(20) DEFAULT NULL,
  `alias` varchar(50) DEFAULT NULL,
  `showCustomIcon` tinyint(1) DEFAULT NULL,
  `customIconPath` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_supplier_ledger`
--

DROP TABLE IF EXISTS `fixed_departure_supplier_ledger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_supplier_ledger` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `balance_credit` double(15,2) DEFAULT NULL COMMENT 'balanced cash',
  `credit_added` double(15,3) DEFAULT NULL COMMENT 'cash added',
  `updated_by` varchar(50) DEFAULT NULL,
  `partnerid` int DEFAULT NULL,
  `created_datetime` datetime DEFAULT NULL,
  `transaction_type` varchar(5) DEFAULT 'TR',
  `email_sent` char(1) DEFAULT 'N',
  `sms_sent` char(1) DEFAULT 'N',
  `Remarks` text,
  `virtual_transaction` char(1) DEFAULT 'N',
  `psa_id` int DEFAULT '0',
  `credit_given` float(15,2) DEFAULT '0.00',
  `credit_available` float(15,2) DEFAULT '0.00',
  `tid` int DEFAULT '0',
  `deposit_req_id` varchar(40) DEFAULT NULL,
  `can_id` int DEFAULT '0',
  `trx_username` varchar(50) DEFAULT NULL,
  `wallette_type` varchar(20) DEFAULT 'Transaction' COMMENT 'Transaction , DMT , IRCTC',
  `refrence_number` varchar(100) DEFAULT NULL,
  `description` text,
  `sender_id` int DEFAULT NULL,
  `receiver_id` int DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`,`created_datetime`),
  KEY `user_id_credit` (`user_id`,`credit_added`,`created_datetime`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`tripbouquetadmin`@`%`*/ /*!50003 TRIGGER `fixed_departure_supplier_ledger_BEFORE_INSERT` BEFORE INSERT ON `fixed_departure_supplier_ledger` FOR EACH ROW BEGIN
DECLARE _tid, _id, _user_id, _can_id, _done, _id_json, _pxCount INT(10);
  DECLARE _uid INT(5) ZEROFILL;

  DECLARE _user_str, _trn_type, _user_receiver, _ref_no, _payment_mode, _status, _tkt_id, _category, _remarks,
    _rowDataFor, _credit_reversal, _pax, _pax_type, _GivenName, _Surname, _flight, _Destination, _Origin, _pnr_number,
     _companyOrDealer, _receiver, _sender, _type, _sender_id, _receiver_id, _DepartureDate VARCHAR(100);
  DECLARE _msg, _json_pax, _json_flight, _json_pax_array, _json_flight_array VARCHAR(1000);
  declare _json text;
  declare _credit_added, _txnAmt double(12,2);
  
  DEClARE cursor_pax CURSOR FOR SELECT pax_type,  GivenName,  Surname  FROM trn_air_psngr_dtls where Tid = _tid LIMIT 1;
  DEClARE cursor_pax_intl CURSOR FOR SELECT nameref,  givenname,  surname  FROM trn_int_air_psngr_dtls where tid = _tid LIMIT 1;
  DEClARE cursor_flight CURSOR FOR SELECT concat(AirLine,'-', FlightNo), Destination, Origin, pnr_number, DepartureDate FROM trn_air_flight_details where Tid =  _tid;
  
  DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
     
     
    set _sender_id = 1;
   

    if(new.receiver_id is not null) then
    set _receiver_id = new.receiver_id; 
    elseif(_sender_id <> NEW.user_id) then
    set _receiver_id = NEW.user_id;
        set new.receiver_id = NEW.user_id;
  end if;
    
   set _sender = (select Corp_Name from if_corporates_dtls where User_ID = _sender_id);
    set _sender_id = (select UserIdentity from if_corporates_dtls where User_ID = _sender_id);

    set _receiver = (select user_name from fixed_departure_supplier_regisration where uid = _receiver_id);
    set _receiver_id = (select uid from fixed_departure_supplier_regisration where uid = _receiver_id);
  
    
    
    
    
    
  if(new.type is null) then
        set _type = 'Flight Booking';
        set new.type = 'FTB';
  elseif(new.description = 'fixed_departure') then
      set _type = 'Flight Booking';
      set new.type = 'FTB';
  elseif (new.description = 'refund') then
      set _type = 'Transaction Refund';
  end if;
    
    
    
    
  
  SET _id = (SELECT AUTO_INCREMENT FROM information_schema.tables WHERE TABLE_NAME = 'fixed_departure_supplier_ledger' AND table_schema = DATABASE( ));
  SET _trn_type = NEW.`transaction_type`;
  set _can_id =  NEW.can_id;
  set _remarks = NEW.Remarks;
  set _tid = 0;
  set _category = getTxnCategory(NEW.remarks);
  
  IF(INSTR(NEW.remarks, 'TID --A') > 0 OR INSTR(NEW.remarks, 'Tid') > 0 OR INSTR(NEW.remarks, 'tid') > 0) THEN 
    
    IF(_tid = 0) THEN
      SET _tid = SUBSTRING_INDEX(NEW.Remarks, "TID --A", -1); 
      SET _rowDataFor = concat("Cancellation ", SUBSTRING_INDEX(NEW.Remarks, "against", 1));
      set _status = 'Cancelled';
     END IF;
     IF(_tid = 0) THEN
      SET _tid = SUBSTRING_INDEX(NEW.Remarks, "Tid ", -1); 
      SET _rowDataFor = "Flight booking";
      set _status = 'Success';
     END IF;
     IF(_tid = 0) THEN
      SET _tid = SUBSTRING_INDEX(NEW.Remarks, "tid : ", -1); 
      SET _rowDataFor = concat(SUBSTRING_INDEX(NEW.Remarks, "against", 1));
      set _status = 'Success';
     END IF;
     
     
     set _json_pax = "";
     set _done = 0;
     
    select ifnull(max(id), 0) + 1 into _id_json from json_to_array_helper;
     
     select count(*) into _pxCount  FROM trn_air_psngr_dtls where Tid = _tid;
     if(_pxCount > 0) then
     OPEN cursor_pax;
      loop_pax: LOOP
      FETCH cursor_pax INTO _pax_type, _GivenName, _Surname;

      IF _done THEN
      LEAVE loop_pax;
      END IF;
      
      SET _json_pax = JSON_OBJECT("title", _pax_type,  "firstName", _GivenName, "lastName", _Surname);
      insert into json_to_array_helper set json = _json_pax, id = _id_json;
      
      set _done = 0;
      END LOOP loop_pax;
    CLOSE cursor_pax;
    
    else 
    OPEN cursor_pax_intl;
      loop_pax: LOOP
      FETCH cursor_pax_intl INTO _pax_type, _GivenName, _Surname;

      IF _done THEN
      LEAVE loop_pax;
      END IF;
      
      SET _json_pax = JSON_OBJECT("title", _pax_type,  "firstName", _GivenName, "lastName", _Surname);
      insert into json_to_array_helper set json = _json_pax, id = _id_json;
      
      set _done = 0;
      END LOOP loop_pax;
    CLOSE cursor_pax_intl;
    end if;
    
    SELECT group_concat(json) into _json_pax_array FROM json_to_array_helper where id = _id_json;
    
    set _json_pax_array = concat('[', _json_pax_array, ']');
    
    set _json_flight = "";
    set _done = 0;
    
    set _id_json = _id_json + 1;
    OPEN cursor_flight;
      loop_flight: LOOP
      FETCH cursor_flight INTO _flight, _Destination, _Origin, _pnr_number, _DepartureDate;

      IF _done THEN
        LEAVE loop_flight;
      END IF;
      
      SET _json_flight = JSON_OBJECT("flightNo", _flight,  "destination", _Destination, "origin", _Origin, "PNR", _pnr_number, "DepartureDate", _DepartureDate);
      insert into json_to_array_helper set json = _json_flight, id = _id_json;
      
      set _done = 0;
      END LOOP loop_flight;
    CLOSE cursor_flight;
    set _done = 0;
    
    SELECT group_concat(json) into _json_flight_array FROM json_to_array_helper where id = _id_json;
    
    set _json_flight_array = concat('[', _json_flight_array, ']');
    
    
    
  elseif(new.type = 'CN' or new.type = 'DN') then     
    SET _tid = 0;
    SET _rowDataFor = "Credit debit note";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') initiated Credit Debit Note');
    set _category = "CDN";
  
    END IF;
  
  SET _uid = NEW.user_id;
  SET _user_str = CONCAT('GOS', _uid);
    
 
      
  
  SET _json = '';
    IF(_tid = 0) THEN
    SET _json = JSON_OBJECT("status", "Approved",  "description", _msg, "reason", _rowDataFor, "type", _type, 
      "approvedBy", New.updated_by, "senderId", _sender_id, 'sender', _sender, "beneficiary", _receiver,"beneficiaryId", _receiver_id, 'txnAmount', New.credit_added, 
      'dataTime', DATE_FORMAT(now(), "%M %e %Y %r"), 'category', _category);
  ELSE
    set _txnAmt = ifnull((select (SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
        FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid)
                -
                (SELECT SUM(e.`corp_disc`) FROM `trn_air_fare_dtls` e
      WHERE e.`Tid`= A.tid) +A.`transaction_charges`  
            from trn_tranction A where  Tid = _tid), 0);
    SET _msg = CONCAT('Ticket id ', IFNULL(_tid, ''), ' is booked by ', IFNULL(New.updated_by, ' '));
    SET _json = JSON_OBJECT("status", _status,  "description", _msg, "reason", _rowDataFor, "pax", ifnull(_json_pax_array, '[]'), "flight", 
    ifnull(_json_flight_array, '[]'),"type", _type, 'txnAmount', New.credit_added, 'dataTime', DATE_FORMAT(now(), "%M %e %Y %r"), 
    'category', _category, "senderId", _sender_id, 'sender', _sender, "beneficiary", _receiver,"beneficiaryId", _receiver_id, 
        'tid', ifnull((select Ref_id from trn_tranction where Tid = _tid), ''), 'txnAmt', _txnAmt);
  END IF;
   
  SET _ref_no = CONCAT(IFNULL(NEW.transaction_type, ''), '-', IFNULL(DATE_FORMAT(NEW.created_datetime, "%d%m%y-%H%i%s"), ''), '-', _id);
  SET NEW.refrence_number = _ref_no;
  
 
  
  if(NEW.tid > 0) then
    SET NEW.tid = NEW.tid;
  else
    SET NEW.tid = _tid;
  end if;
  
  SET NEW.description = _json;
  
  
    

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `fixed_departure_supplier_regisration`
--

DROP TABLE IF EXISTS `fixed_departure_supplier_regisration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_supplier_regisration` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `user_name` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `dob` varchar(45) NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `middle_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `gender` varchar(45) NOT NULL,
  `agency_name` varchar(45) NOT NULL,
  `address_line1` varchar(100) NOT NULL,
  `address_line2` varchar(45) DEFAULT NULL,
  `country_name` varchar(45) NOT NULL,
  `state` varchar(45) NOT NULL,
  `city` varchar(45) NOT NULL,
  `pincode` varchar(45) NOT NULL,
  `landline_no` varchar(45) DEFAULT NULL,
  `mobile_no` varchar(45) NOT NULL,
  `active` varchar(45) NOT NULL,
  `admin_activation_status` varchar(1) NOT NULL,
  `creation_datetime` varchar(45) NOT NULL,
  `modification_datetime` varchar(45) NOT NULL,
  `last_login` varchar(45) DEFAULT NULL,
  `approved_datetime` varchar(100) NOT NULL,
  `activation_code` varchar(50) DEFAULT ' ',
  `wallet_balance` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_ticket_details`
--

DROP TABLE IF EXISTS `fixed_departure_ticket_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_ticket_details` (
  `ticket_id` int NOT NULL AUTO_INCREMENT,
  `pnr_id` int DEFAULT NULL,
  `no_of_ticket_buying` int DEFAULT NULL,
  `booked_by` int DEFAULT NULL,
  `booked_date` varchar(100) DEFAULT NULL,
  `total_amount_paid` decimal(12,2) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  `pnr` varchar(45) DEFAULT NULL,
  `adult_base_fare` decimal(12,2) DEFAULT NULL,
  `adult_tax` decimal(12,2) DEFAULT NULL,
  `adult_other_charges` decimal(12,2) DEFAULT NULL,
  `adult_discount` decimal(12,2) DEFAULT NULL,
  `child_base_fare` decimal(12,2) DEFAULT NULL,
  `child_tax` decimal(12,2) DEFAULT NULL,
  `child_other_charges` decimal(12,2) DEFAULT NULL,
  `child_discount` decimal(12,2) DEFAULT NULL,
  `infant_base_fare` decimal(12,2) DEFAULT NULL,
  `infant_tax` decimal(12,2) DEFAULT NULL,
  `infant_other_charges` decimal(12,2) DEFAULT NULL,
  `infant_discount` decimal(12,2) DEFAULT NULL,
  `company_markup` decimal(12,2) DEFAULT NULL,
  `distributor_markup` decimal(12,2) DEFAULT NULL,
  `agent_markup` decimal(12,2) DEFAULT NULL,
  `mobile_number` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `offer_price` decimal(12,2) DEFAULT NULL,
  `supplier_id` varchar(20) DEFAULT ' ',
  PRIMARY KEY (`ticket_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fixed_departure_travel_offer_master`
--

DROP TABLE IF EXISTS `fixed_departure_travel_offer_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `fixed_departure_travel_offer_master` (
  `travel_offer_id` int NOT NULL AUTO_INCREMENT,
  `flight_carrier_name` varchar(100) DEFAULT NULL,
  `no_of_seat_available` int DEFAULT NULL,
  `airfare_cost` int DEFAULT NULL,
  `max_checkin_weight` int DEFAULT '15',
  `max_cabin_weight` int DEFAULT '7',
  `purchased_date` varchar(100) DEFAULT NULL,
  `seat_per_pnr` int DEFAULT NULL,
  `sales_start_date` varchar(100) DEFAULT NULL,
  `base_fare_adult` int DEFAULT NULL,
  `tax_adult` int DEFAULT NULL,
  `other_charges_adult` int DEFAULT NULL,
  `discount_adult` int DEFAULT NULL,
  `b2b_price_adult` int DEFAULT NULL,
  `b2c_price_adult` int DEFAULT '0',
  `base_fare_infant` int DEFAULT NULL,
  `tax_infant` int DEFAULT NULL,
  `other_charges_infant` int DEFAULT NULL,
  `discount_infant` int DEFAULT NULL,
  `b2b_price_infant` int DEFAULT NULL,
  `b2c_price_infant` int DEFAULT '0',
  `name_change_penalty` int DEFAULT NULL,
  `fare_class` varchar(20) DEFAULT NULL,
  `fare_basis` varchar(20) DEFAULT NULL,
  `purchase_amount` int DEFAULT NULL,
  `purchased_by` varchar(100) DEFAULT NULL,
  `cost_paid_by_dealer` int DEFAULT NULL,
  `refundable` tinyint(1) DEFAULT '0',
  `refundable_3days_before` double DEFAULT '0',
  `refundable_7days_before` double DEFAULT '0',
  `refundable_30days_before` double DEFAULT '0',
  `fare_rules` varchar(100) DEFAULT NULL,
  `airlines_remark` varchar(200) DEFAULT NULL,
  `remark` varchar(200) DEFAULT NULL,
  `domestic_interntional` varchar(1) DEFAULT NULL,
  `base_fare_child` int DEFAULT NULL,
  `tax_child` int DEFAULT NULL,
  `other_charges_child` int DEFAULT NULL,
  `discount_child` int DEFAULT NULL,
  `b2b_child` int DEFAULT NULL,
  `b2c_price_child` int DEFAULT '0',
  `sales_closing_day_before` int DEFAULT '0',
  `admin_approve_status` tinyint(1) DEFAULT '0',
  `user_approve_status` tinyint(1) DEFAULT '0',
  `cutetax` int DEFAULT NULL,
  `airport_tax` int DEFAULT NULL,
  `namelist_sending_date` varchar(50) DEFAULT NULL,
  `purchase_ref` varchar(100) DEFAULT NULL,
  `sales_closing_date` varchar(45) DEFAULT NULL,
  `company_markup` int DEFAULT NULL,
  `supplier_id` int DEFAULT NULL,
  PRIMARY KEY (`travel_offer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `flight_lead`
--

DROP TABLE IF EXISTS `flight_lead`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight_lead` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `agent_id` int DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `geebaku_bus_stations`
--

DROP TABLE IF EXISTS `geebaku_bus_stations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `geebaku_bus_stations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `TBOID` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `gst_state_details`
--

DROP TABLE IF EXISTS `gst_state_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gst_state_details` (
  `id` int NOT NULL,
  `state_code` varchar(45) DEFAULT NULL,
  `statename` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_address`
--

DROP TABLE IF EXISTS `hotel_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_address` (
  `address_id` int NOT NULL AUTO_INCREMENT,
  `country_id` int DEFAULT NULL,
  `state_province` varchar(145) DEFAULT NULL,
  `postal_code` varchar(145) DEFAULT NULL,
  `city_name` varchar(145) DEFAULT NULL,
  PRIMARY KEY (`address_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28681 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_address_line`
--

DROP TABLE IF EXISTS `hotel_address_line`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_address_line` (
  `line_id` int NOT NULL AUTO_INCREMENT,
  `line` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `address_id` int DEFAULT NULL,
  PRIMARY KEY (`line_id`)
) ENGINE=InnoDB AUTO_INCREMENT=57259 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_attribute`
--

DROP TABLE IF EXISTS `hotel_attribute`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_attribute` (
  `attribute_id` int NOT NULL AUTO_INCREMENT,
  `attribute_type` varchar(145) DEFAULT NULL,
  `attribute_name` varchar(256) DEFAULT NULL,
  `basic_property_info_id` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`attribute_id`)
) ENGINE=InnoDB AUTO_INCREMENT=91467 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_award`
--

DROP TABLE IF EXISTS `hotel_award`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_award` (
  `award_id` int NOT NULL AUTO_INCREMENT,
  `review_url` varchar(545) DEFAULT NULL,
  `rating` int DEFAULT NULL,
  `provider` varchar(145) DEFAULT NULL,
  PRIMARY KEY (`award_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28407 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_basic_property_info`
--

DROP TABLE IF EXISTS `hotel_basic_property_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_basic_property_info` (
  `basic_property_info_id` int NOT NULL AUTO_INCREMENT,
  `city_id` int DEFAULT NULL,
  `policy_id` int DEFAULT NULL,
  `no_of_floors` int DEFAULT NULL,
  `address_id` int DEFAULT NULL,
  `position_id` int DEFAULT NULL,
  `hotel_category_id` int DEFAULT NULL,
  `brand_code` int DEFAULT NULL,
  `tbo_hotel_code` int DEFAULT NULL,
  `renovation_year` int DEFAULT NULL,
  `location_category_code` varchar(45) DEFAULT NULL,
  `no_of_rooms` int DEFAULT NULL,
  `built_year` int DEFAULT NULL,
  `hotel_category_name` varchar(145) DEFAULT NULL,
  `award_id` int DEFAULT NULL,
  `hotel_name` varchar(145) DEFAULT NULL,
  `is_halal` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`basic_property_info_id`),
  KEY `hotel_id` (`tbo_hotel_code`),
  KEY `city_id_hotel_id` (`city_id`,`tbo_hotel_code`)
) ENGINE=InnoDB AUTO_INCREMENT=28581 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_city`
--

DROP TABLE IF EXISTS `hotel_city`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_city` (
  `city_id` int NOT NULL,
  `destination` varchar(256) DEFAULT NULL,
  `state_province` varchar(256) DEFAULT NULL,
  `state_province_code` varchar(45) DEFAULT NULL,
  `country` varchar(256) DEFAULT NULL,
  `country_code` varchar(45) DEFAULT NULL,
  `data_inserted` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`city_id`),
  KEY `city_id_inserted` (`city_id`,`data_inserted`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_city_new`
--

DROP TABLE IF EXISTS `hotel_city_new`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_city_new` (
  `city_id` int NOT NULL,
  `destination` varchar(256) DEFAULT NULL,
  `state_province` varchar(256) DEFAULT NULL,
  `state_province_code` varchar(45) DEFAULT NULL,
  `country` varchar(256) DEFAULT NULL,
  `country_code` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_contact_number`
--

DROP TABLE IF EXISTS `hotel_contact_number`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_contact_number` (
  `contact_number_id` int NOT NULL AUTO_INCREMENT,
  `phone_tech_type` varchar(45) DEFAULT NULL,
  `phone_number` varchar(145) DEFAULT NULL,
  `basic_property_info_id` int DEFAULT NULL,
  PRIMARY KEY (`contact_number_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29980 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_country_master`
--

DROP TABLE IF EXISTS `hotel_country_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_country_master` (
  `country_name_id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(145) DEFAULT NULL,
  `content` varchar(145) DEFAULT NULL,
  PRIMARY KEY (`country_name_id`)
) ENGINE=InnoDB AUTO_INCREMENT=61643 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_country_name`
--

DROP TABLE IF EXISTS `hotel_country_name`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_country_name` (
  `country_name_id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(145) DEFAULT NULL,
  `content` varchar(145) DEFAULT NULL,
  PRIMARY KEY (`country_name_id`)
) ENGINE=InnoDB AUTO_INCREMENT=46912 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_guest`
--

DROP TABLE IF EXISTS `hotel_guest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_guest` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `lead_passenger` tinyint(1) DEFAULT NULL,
  `title` varchar(45) DEFAULT NULL,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `gender` int DEFAULT NULL,
  `age` int DEFAULT NULL,
  `address` varchar(256) DEFAULT NULL,
  `id_number` varchar(45) DEFAULT NULL,
  `id_type` varchar(45) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `phone_no` varchar(20) DEFAULT NULL,
  `room_index` varchar(20) DEFAULT NULL,
  `room_booking_amount` decimal(12,2) DEFAULT NULL,
  `is_cancelled` tinyint(1) DEFAULT NULL,
  `supplier_charge` decimal(12,2) DEFAULT NULL,
  `company_charge` decimal(12,2) DEFAULT NULL,
  `distributor_charge` decimal(12,2) DEFAULT NULL,
  `distributor_tds` decimal(12,2) DEFAULT NULL,
  `agent_charge` decimal(12,2) DEFAULT NULL,
  `agent_tds` decimal(12,2) DEFAULT NULL,
  `passportNo` varchar(45) DEFAULT NULL,
  `passportExpDate` varchar(45) DEFAULT NULL,
  `passportIssueDate` varchar(45) DEFAULT NULL,
  `paxType` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_information`
--

DROP TABLE IF EXISTS `hotel_information`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_information` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `hotel_id` varchar(50) DEFAULT NULL,
  `hotel_info_response` longtext,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=10864 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_leonardo_property_id`
--

DROP TABLE IF EXISTS `hotel_leonardo_property_id`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_leonardo_property_id` (
  `country_name_id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(145) DEFAULT NULL,
  `content` varchar(145) DEFAULT NULL,
  PRIMARY KEY (`country_name_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_policy`
--

DROP TABLE IF EXISTS `hotel_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_policy` (
  `policy_id` int NOT NULL AUTO_INCREMENT,
  `check_out_time` varchar(145) DEFAULT NULL,
  `Check_in_time` varchar(145) DEFAULT NULL,
  PRIMARY KEY (`policy_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28582 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_position`
--

DROP TABLE IF EXISTS `hotel_position`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_position` (
  `position_id` int NOT NULL AUTO_INCREMENT,
  `latitude` varchar(50) DEFAULT NULL,
  `longitude` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`position_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28582 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_reserved_room_details`
--

DROP TABLE IF EXISTS `hotel_reserved_room_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_reserved_room_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `roomIndex` varchar(45) DEFAULT NULL,
  `roomTypeCode` varchar(1000) DEFAULT NULL,
  `roomTypeName` varchar(1000) DEFAULT NULL,
  `ratePlanCode` varchar(1000) DEFAULT NULL,
  `supplierPrice` varchar(45) DEFAULT NULL,
  `price` mediumtext,
  `roomPromotion` varchar(1000) DEFAULT NULL,
  `smokingPreference` varchar(45) DEFAULT NULL,
  `lastCancellationDate` varchar(45) DEFAULT NULL,
  `cancellationPolicy` varchar(500) DEFAULT NULL,
  `adultCount` varchar(45) DEFAULT NULL,
  `childCount` varchar(45) DEFAULT NULL,
  `requireAllPaxDetails` varchar(45) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  `dayRates` varchar(500) DEFAULT NULL,
  `bedTypes` varchar(500) DEFAULT NULL,
  `amenities` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_room`
--

DROP TABLE IF EXISTS `hotel_room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_room` (
  `hotel_room_id` int NOT NULL AUTO_INCREMENT,
  `hotel_code` int DEFAULT NULL,
  `allow_extra_bed` varchar(45) DEFAULT NULL,
  `bed_types` varchar(145) DEFAULT NULL,
  `room_images` varchar(145) DEFAULT NULL,
  `room_id` int DEFAULT NULL,
  `room_size_feet` varchar(45) DEFAULT NULL,
  `room_type_name` varchar(145) DEFAULT NULL,
  `no_of_extra_bed` int DEFAULT NULL,
  `max_occupancy` int DEFAULT NULL,
  `room_size_meter` varchar(45) DEFAULT NULL,
  `min_occupancy` int DEFAULT NULL,
  `basic_property_info_id` int DEFAULT NULL,
  `room_view_id` int DEFAULT NULL,
  PRIMARY KEY (`hotel_room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_room_facility`
--

DROP TABLE IF EXISTS `hotel_room_facility`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_room_facility` (
  `hotel_room_facility_id` int NOT NULL AUTO_INCREMENT,
  `facility_id` int DEFAULT NULL,
  `facility_name` varchar(145) DEFAULT NULL,
  `hotel_room_id` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`hotel_room_facility_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_room_view`
--

DROP TABLE IF EXISTS `hotel_room_view`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_room_view` (
  `hotel_room_view_id` int NOT NULL AUTO_INCREMENT,
  `view_id` int DEFAULT NULL,
  `view_name` varchar(145) DEFAULT NULL,
  PRIMARY KEY (`hotel_room_view_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_special_tag`
--

DROP TABLE IF EXISTS `hotel_special_tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_special_tag` (
  `special_tag_id` int NOT NULL AUTO_INCREMENT,
  `tag_id` varchar(45) DEFAULT NULL,
  `tag_name` varchar(145) DEFAULT NULL,
  `basic_property_info_id` int DEFAULT NULL,
  PRIMARY KEY (`special_tag_id`)
) ENGINE=InnoDB AUTO_INCREMENT=308 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_sub_section`
--

DROP TABLE IF EXISTS `hotel_sub_section`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_sub_section` (
  `sub_section_id` int NOT NULL AUTO_INCREMENT,
  `sub_title` varchar(145) DEFAULT NULL,
  `hotel_room_id` int DEFAULT NULL,
  `vendor_message_id` int DEFAULT NULL,
  `hotel_text_id` int DEFAULT NULL,
  PRIMARY KEY (`sub_section_id`)
) ENGINE=InnoDB AUTO_INCREMENT=607133 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_text`
--

DROP TABLE IF EXISTS `hotel_text`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_text` (
  `hotel_text_id` int NOT NULL AUTO_INCREMENT,
  `text_format` varchar(256) DEFAULT NULL,
  `content` text,
  `sub_section_id` varchar(45) DEFAULT NULL,
  `text_id` int DEFAULT NULL,
  PRIMARY KEY (`hotel_text_id`)
) ENGINE=InnoDB AUTO_INCREMENT=607133 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_theme`
--

DROP TABLE IF EXISTS `hotel_theme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_theme` (
  `theme_id` int NOT NULL AUTO_INCREMENT,
  `theme_name` varchar(145) DEFAULT NULL,
  `basic_property_info_id` int DEFAULT NULL,
  PRIMARY KEY (`theme_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20607 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_ticket_cancel_policy`
--

DROP TABLE IF EXISTS `hotel_ticket_cancel_policy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_ticket_cancel_policy` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cancellation_charge` decimal(12,2) DEFAULT NULL,
  `cancellation_charge_type` varchar(45) DEFAULT NULL,
  `policy_string` varchar(400) DEFAULT NULL,
  `time_before_dept` varchar(45) DEFAULT NULL,
  `from_date` varchar(45) DEFAULT NULL,
  `to_date` varchar(45) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  `base_currency` varchar(45) DEFAULT NULL,
  `room_id` int DEFAULT NULL,
  `room_index` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_ticket_cancellation`
--

DROP TABLE IF EXISTS `hotel_ticket_cancellation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_ticket_cancellation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `b2B2BStatus` varchar(45) DEFAULT NULL,
  `totalServiceCharge` varchar(45) DEFAULT NULL,
  `changeRequestId` int DEFAULT NULL,
  `changeRequestStatus` varchar(45) DEFAULT NULL,
  `responseStatus` varchar(45) DEFAULT NULL,
  `refundedAmount` varchar(45) DEFAULT NULL,
  `totalPrice` varchar(45) DEFAULT NULL,
  `cancellationCharge` varchar(45) DEFAULT NULL,
  `creditNoteNo` varchar(45) DEFAULT NULL,
  `creditNoteCreatedOn` varchar(45) DEFAULT NULL,
  `totalGSTAmount` varchar(45) DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `company_cancellation_charge` decimal(12,2) DEFAULT NULL,
  `supplierChangeRequestStatusText` varchar(100) DEFAULT NULL,
  `supplierChangeRequestStatus` varchar(100) DEFAULT NULL,
  `is_rollback` tinyint(1) DEFAULT '0',
  `net_refunded_amount` decimal(12,2) DEFAULT NULL,
  `remarks` varchar(250) DEFAULT NULL,
  `supplier_cancellation_charge` decimal(12,2) DEFAULT NULL,
  `supplier_change_request_id` varchar(45) DEFAULT NULL,
  `supplier_change_request_status` varchar(45) DEFAULT NULL,
  `supplier_change_request_status_text` varchar(500) DEFAULT NULL,
  `supplier_credit_note_created_on` varchar(45) DEFAULT NULL,
  `supplier_credit_note_no` varchar(45) DEFAULT NULL,
  `supplier_refunded_amount` varchar(45) DEFAULT NULL,
  `supplier_total_price` varchar(45) DEFAULT NULL,
  `supplier_total_service_charge` varchar(45) DEFAULT NULL,
  `can_req_datetime` varchar(20) DEFAULT ' ',
  `can_req_remark` mediumtext,
  `can_req_by` varchar(45) DEFAULT ' ',
  `can_status` varchar(20) DEFAULT 'Pending',
  `can_remark` mediumtext,
  `can_by` varchar(45) DEFAULT ' ',
  `can_datetime` varchar(20) DEFAULT ' ',
  `refund_status` varchar(20) DEFAULT 'Pending',
  `refund_datetime` varchar(20) DEFAULT ' ',
  `refund_remark` mediumtext,
  `refund_by` varchar(45) DEFAULT ' ',
  `tds_reversed` decimal(15,2) DEFAULT '0.00',
  `final_refund_amount` decimal(15,2) DEFAULT '0.00',
  `discount_recalled` decimal(15,2) DEFAULT '0.00',
  `commission_recalled` decimal(15,2) DEFAULT '0.00',
  `dsa_tds_recalled` decimal(15,2) DEFAULT '0.00',
  `company_charge_recalled` decimal(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_transaction_helper`
--

DROP TABLE IF EXISTS `hotel_transaction_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_transaction_helper` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `reference_no` int DEFAULT NULL,
  `trace_id` varchar(45) DEFAULT NULL,
  `is_domestic` tinyint(1) DEFAULT '1',
  `booking_ref_no` varchar(45) DEFAULT NULL,
  `booking_status` int DEFAULT NULL,
  `booking_mode` int DEFAULT NULL,
  `status` int DEFAULT NULL,
  `status_text` varchar(500) DEFAULT NULL,
  `http_status_code` int DEFAULT NULL,
  `supplier_invoice_number` varchar(45) DEFAULT NULL,
  `supplier_invoice_created_on` varchar(45) DEFAULT NULL,
  `supplier_invoice_created_by` varchar(45) DEFAULT NULL,
  `supplier_invoice_amount` varchar(45) DEFAULT NULL,
  `supplier_invoice_status` int DEFAULT NULL,
  `supplier_invoice_status_text` varchar(45) DEFAULT NULL,
  `price_json` text,
  `booking_amount` decimal(12,2) DEFAULT NULL,
  `supplier_charge` decimal(12,2) DEFAULT NULL,
  `company_charge` decimal(12,2) DEFAULT NULL,
  `distributor_charge` decimal(12,2) DEFAULT NULL,
  `agent_charge` decimal(12,2) DEFAULT NULL,
  `supplier_commission` decimal(12,2) DEFAULT NULL,
  `commission` decimal(12,2) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `agent_markup` decimal(12,2) DEFAULT NULL,
  `distributor_tds` decimal(12,2) DEFAULT NULL,
  `agent_tds` decimal(12,2) DEFAULT NULL,
  `is_cancelled` tinyint(1) DEFAULT NULL,
  `is_rolledback` tinyint(1) DEFAULT NULL,
  `is_refunded` tinyint(1) DEFAULT NULL,
  `refund_amount` decimal(12,2) DEFAULT NULL,
  `agent_id` int DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `booking_id` varchar(45) DEFAULT NULL,
  `confirmation_no` varchar(100) DEFAULT NULL,
  `hotel_name` varchar(100) DEFAULT NULL,
  `hotel_policy_detail` text,
  `star_rating` varchar(45) DEFAULT NULL,
  `address_line1` varchar(500) DEFAULT NULL,
  `address_line2` varchar(500) DEFAULT NULL,
  `latitude` varchar(45) DEFAULT NULL,
  `longitude` varchar(45) DEFAULT NULL,
  `city` varchar(45) DEFAULT NULL,
  `checkin_date` varchar(45) DEFAULT NULL,
  `checkout_date` varchar(45) DEFAULT NULL,
  `no_of_rooms` varchar(45) DEFAULT NULL,
  `booking_date` varchar(45) DEFAULT NULL,
  `special_request` varchar(500) DEFAULT NULL,
  `cancellation_policy` varchar(500) DEFAULT NULL,
  `last_cancellation_date` varchar(45) DEFAULT NULL,
  `block_duration` varchar(45) DEFAULT NULL,
  `cancellation_request_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_vendor_message`
--

DROP TABLE IF EXISTS `hotel_vendor_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_vendor_message` (
  `vendor_message_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(45) DEFAULT NULL,
  `info_type` int DEFAULT NULL,
  `basic_property_info_id` int DEFAULT NULL,
  PRIMARY KEY (`vendor_message_id`)
) ENGINE=InnoDB AUTO_INCREMENT=86987 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `iata_airport`
--

DROP TABLE IF EXISTS `iata_airport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `iata_airport` (
  `city_name` varchar(150) DEFAULT NULL,
  `country` varchar(40) DEFAULT NULL,
  `airport_code` varchar(4) DEFAULT NULL,
  `airport_desc` varchar(150) DEFAULT NULL,
  `country_abrv` varchar(4) DEFAULT NULL,
  `airport_id` int NOT NULL AUTO_INCREMENT,
  `active` char(1) DEFAULT 'Y',
  `active_flag` char(1) DEFAULT 'N',
  `time_zone` varchar(20) DEFAULT 'NA',
  `city_search` varchar(300) DEFAULT ' ',
  `order_by` tinyint DEFAULT '0',
  PRIMARY KEY (`airport_id`),
  KEY `idx_country` (`country_abrv`,`airport_code`),
  KEY `idx_airport_code` (`airport_code`)
) ENGINE=InnoDB AUTO_INCREMENT=10034 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `iata_airport_timezone`
--

DROP TABLE IF EXISTS `iata_airport_timezone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `iata_airport_timezone` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) DEFAULT NULL,
  `City` varchar(100) DEFAULT NULL,
  `Country` varchar(100) DEFAULT NULL,
  `Iata_Code` varchar(5) DEFAULT NULL,
  `ICAO` varchar(100) DEFAULT NULL,
  `Latitude` varchar(30) DEFAULT NULL,
  `Longitude` varchar(30) DEFAULT NULL,
  `Altitude` varchar(30) DEFAULT NULL,
  `Timezone` varchar(4) DEFAULT NULL,
  `DST` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_Iata_Code` (`Iata_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `iata_airport_zone`
--

DROP TABLE IF EXISTS `iata_airport_zone`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `iata_airport_zone` (
  `city_name` varchar(50) DEFAULT NULL,
  `country` varchar(40) DEFAULT NULL,
  `airport_code` varchar(4) DEFAULT NULL,
  `airport_desc` varchar(80) DEFAULT NULL,
  `airport_id` int NOT NULL AUTO_INCREMENT,
  `time_zone` varchar(20) DEFAULT 'NA',
  PRIMARY KEY (`airport_id`),
  KEY `airport_code` (`airport_code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_agent_distributor_incentive_given`
--

DROP TABLE IF EXISTS `if_agent_distributor_incentive_given`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_agent_distributor_incentive_given` (
  `id` int NOT NULL AUTO_INCREMENT,
  `starttid` int DEFAULT NULL,
  `endtid` int DEFAULT NULL,
  `givendate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `incentive_amount` double(15,2) DEFAULT '0.00',
  `partner_id` int DEFAULT '0',
  `incentiveFrom` varchar(20) DEFAULT ' ',
  `incentiveTo` varchar(20) DEFAULT ' ',
  `transactionAmount` double(15,2) DEFAULT '0.00',
  `serviceTax` double(15,2) DEFAULT '0.00',
  `tds_on_stax` double(15,2) DEFAULT '0.00',
  `incentive` double(15,2) DEFAULT '0.00',
  `tds_on_incentive` double(15,2) DEFAULT '0.00',
  `net_stax` double(15,2) DEFAULT '0.00',
  `net_incentive` double(15,2) DEFAULT '0.00',
  `total_incentive_paid` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_agent_distributor_incentive_master`
--

DROP TABLE IF EXISTS `if_agent_distributor_incentive_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_agent_distributor_incentive_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partnerid` varchar(20) DEFAULT 'All',
  `product_type_Id` int DEFAULT NULL,
  `product_type` varchar(50) DEFAULT NULL,
  `inentive_type` char(1) DEFAULT 'P',
  `incentive_value` double(15,2) DEFAULT '0.00',
  `active` char(1) DEFAULT 'Y',
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `order_by` int DEFAULT '9',
  `user_id` varchar(20) DEFAULT '0',
  `incentive_value_actual` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_agent_distributor_mapping`
--

DROP TABLE IF EXISTS `if_agent_distributor_mapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_agent_distributor_mapping` (
  `agent_id` int unsigned DEFAULT NULL,
  `agent_partner_id` int unsigned DEFAULT NULL,
  `distributor_id` int unsigned DEFAULT NULL,
  `distributor_partner_id` int unsigned DEFAULT NULL,
  `start_date` varchar(20) DEFAULT NULL,
  `end_date` varchar(20) DEFAULT NULL,
  `createddate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `active_flag` char(1) DEFAULT 'N',
  `UID` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`UID`),
  UNIQUE KEY `UID` (`UID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_air_meal_master`
--

DROP TABLE IF EXISTS `if_air_meal_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_air_meal_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `carrier` char(4) DEFAULT NULL,
  `meal_code` char(10) DEFAULT NULL,
  `meal_description` varchar(100) DEFAULT NULL,
  `meal_amount` double(15,2) DEFAULT '0.00',
  `meal_charge_amount` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`uid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_bank_dtls_mst`
--

DROP TABLE IF EXISTS `if_bank_dtls_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_bank_dtls_mst` (
  `id` int NOT NULL AUTO_INCREMENT,
  `bank_name` varchar(50) DEFAULT NULL,
  `address` varchar(300) DEFAULT NULL,
  `account_no` varchar(20) DEFAULT NULL,
  `IFSC CODE` varchar(20) DEFAULT NULL,
  `activeflag` char(1) DEFAULT 'Y',
  `userId` int DEFAULT '0',
  `BankName_Deposit` varchar(100) DEFAULT ' ',
  `activeflag_deposit` char(1) DEFAULT 'N',
  `ledgerType` char(1) DEFAULT 'B',
  `subLedgerGroup` int DEFAULT '0',
  `GSTNumber` varchar(20) DEFAULT 'GSTNumber',
  `State` varchar(50) DEFAULT 'NA',
  `dmt_nondmt` varchar(10) DEFAULT 'NonDMT' COMMENT 'NonDMT , DMT',
  `account_code` varchar(20) DEFAULT 'NOACCOUNT',
  `ledger_type` varchar(40) DEFAULT 'NA',
  `partnerId` bigint NOT NULL DEFAULT '0' COMMENT '0 for company, other values for distributor id or direct agent id',
  `account_name` varchar(300) NOT NULL,
  `branch_name` varchar(300) NOT NULL,
  `remarks` varchar(512) DEFAULT NULL,
  `bank_logo` varchar(256) DEFAULT NULL,
  `bankQRCode` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `userId` (`userId`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_carrier_dtls`
--

DROP TABLE IF EXISTS `if_carrier_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_carrier_dtls` (
  `CarrierId` int NOT NULL AUTO_INCREMENT,
  `Carrier_Name` varchar(40) NOT NULL DEFAULT '',
  `CarrierDescription` text,
  `Status` tinyint(1) NOT NULL DEFAULT '1',
  `general_terms_condition` longtext,
  `activeflag` char(1) DEFAULT 'N',
  `carrier_desc` varchar(50) DEFAULT 'none ',
  `carrier_image` varchar(50) DEFAULT 'none',
  `airport_tax` int DEFAULT '0',
  `service_tax` double(11,3) DEFAULT '0.000',
  `airport_tax_usd` int DEFAULT '0',
  `taxFormula` varchar(100) DEFAULT '0',
  `additional_tax` int DEFAULT '0',
  `smallimage` varchar(30) DEFAULT 'none',
  `webservice` varchar(20) DEFAULT 'NA',
  `webservice_psa` varchar(20) DEFAULT 'NA',
  `webservice_whitelabel` varchar(20) DEFAULT 'NA',
  `website` varchar(100) DEFAULT ' ',
  `tollfree` varchar(30) DEFAULT ' ',
  PRIMARY KEY (`CarrierId`),
  KEY `Status` (`Status`),
  KEY `activeflag` (`activeflag`)
) ENGINE=InnoDB AUTO_INCREMENT=110 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_city_state_mst`
--

DROP TABLE IF EXISTS `if_city_state_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_city_state_mst` (
  `id` int NOT NULL AUTO_INCREMENT,
  `city_name` varchar(50) DEFAULT NULL,
  `state_name` varchar(50) DEFAULT NULL,
  `zone_id` int DEFAULT '0',
  `zone` varchar(20) DEFAULT NULL,
  `countryCode` char(3) DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3968 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporate_class_master`
--

DROP TABLE IF EXISTS `if_corporate_class_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_class_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `class_name` varchar(20) DEFAULT NULL,
  `class_abbr` char(2) DEFAULT '',
  `psa_user_id` int DEFAULT NULL,
  `psa_discount_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporate_credit_limit_log`
--

DROP TABLE IF EXISTS `if_corporate_credit_limit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_credit_limit_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `balance_credit` double(15,2) DEFAULT NULL COMMENT 'balanced cash',
  `credit_added` double(15,3) DEFAULT NULL COMMENT 'cash added',
  `updated_by` varchar(50) DEFAULT NULL,
  `partnerid` int DEFAULT NULL,
  `created_datetime` datetime DEFAULT NULL,
  `transaction_type` varchar(5) DEFAULT 'TR',
  `email_sent` char(1) DEFAULT 'N',
  `sms_sent` char(1) DEFAULT 'N',
  `Remarks` text,
  `virtual_transaction` char(1) DEFAULT 'N',
  `psa_id` int DEFAULT '0',
  `credit_given` float(15,2) DEFAULT '0.00',
  `credit_available` float(15,2) DEFAULT '0.00',
  `tid` int DEFAULT '0',
  `deposit_req_id` varchar(40) DEFAULT NULL,
  `can_id` int DEFAULT '0',
  `trx_username` varchar(50) DEFAULT NULL,
  `wallette_type` varchar(20) DEFAULT 'Transaction' COMMENT 'Transaction , DMT , IRCTC',
  `refrence_number` varchar(100) DEFAULT NULL,
  `description` text,
  `sender_id` int DEFAULT NULL,
  `receiver_id` int DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`,`created_datetime`),
  KEY `user_id_credit` (`user_id`,`credit_added`,`created_datetime`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`tripbouquetadmin`@`%`*/ /*!50003 TRIGGER `if_corporate_credit_limit_log_BEFORE_INSERT` BEFORE INSERT ON `if_corporate_credit_limit_log` FOR EACH ROW BEGIN
DECLARE _tid, _id, _user_id, _can_id, _done, _id_json, _pxCount INT(10);
  DECLARE _uid INT(5) ZEROFILL;

  DECLARE _user_str, _trn_type, _user_receiver, _ref_no, _payment_mode, _status, _tkt_id, _category, _remarks,
    _rowDataFor, _credit_reversal, _pax, _pax_type, _GivenName, _Surname, _flight, _Destination, _Origin, _pnr_number,
     _companyOrDealer, _receiver, _sender, _type, _sender_id, _receiver_id, _DepartureDate VARCHAR(100);
  DECLARE _msg, _json_pax, _json_flight, _json_pax_array, _json_flight_array VARCHAR(1000);
  declare _json text;
  declare _credit_added, _txnAmt double(12,2);
  
  DEClARE cursor_pax CURSOR FOR SELECT pax_type,  GivenName,  Surname  FROM trn_air_psngr_dtls where Tid = _tid LIMIT 1;
  DEClARE cursor_pax_intl CURSOR FOR SELECT nameref,  givenname,  surname  FROM trn_int_air_psngr_dtls where tid = _tid LIMIT 1;
  DEClARE cursor_flight CURSOR FOR SELECT concat(AirLine,'-', FlightNo), Destination, Origin, pnr_number, DepartureDate FROM trn_air_flight_details where Tid =  _tid;
  
  DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
     
     
 if(new.sender_id=0) then
  set new.sender_id = 1;
  end if;
  
  if(_sender_id=0) then
  set _sender_id = 1;
  end if;
    
    if(new.sender_id is not null) then
    set _sender_id = new.sender_id; 
    elseif(new.updated_by = 'GOSTREE B2B' OR new.updated_by = 'GOSTREE' OR new.updated_by = 'gostree') then
		set _sender_id = 1;
        set new.sender_id = _sender_id;
    else
    set _sender_id   = (select User_ID from if_corporates_dtls where Corp_Name = new.updated_by  or UserName =  new.updated_by order by User_ID DESC LIMIT 1);
    set new.sender_id = _sender_id;
    end if;
    
    if(new.receiver_id is not null) then
    set _receiver_id = new.receiver_id; 
    elseif(_sender_id <> NEW.user_id) then
    set _receiver_id = NEW.user_id;
        set new.receiver_id = NEW.user_id;
  end if;
    
  set _sender = (select Corp_Name from if_corporates_dtls where User_ID = _sender_id);
    set _sender_id = (select UserIdentity from if_corporates_dtls where User_ID = _sender_id);
    
    set _receiver = (select Corp_Name from if_corporates_dtls where User_ID = _receiver_id);
    set _receiver_id = (select UserIdentity from if_corporates_dtls where User_ID = _receiver_id);
  
    
    
    
    
    
    
  if(new.description = 'transfer') then
    set _type = 'Money Transfer';
  elseif(new.description = 'recharge') then
    set _type = 'Recharge';
elseif(new.description = 'irctcpg') then
    set _type = 'IRCTCPG';
elseif(new.description = 'bus' or  new.description = 'bus ticket') then
  set _type = 'Bus';
elseif(new.description = 'hotel' or  new.description = 'hotel ticket') then
  set _type = 'Hotel';

elseif(new.description = 'aadhaarpay') then
  set _type = 'Aadhaarpay';
  elseif(new.description = 'insurance') then
	set _type = 'Insurance';
  elseif(new.description = 'verification') then
    set _type = 'Account Verification';
  elseif(new.description = 'refund') then
    set _type = 'Transaction Refund';
  elseif(new.type = 'FRC' or new.type = 'FRD') then
    set _type = 'Reversal';
  elseif(new.type = 'CN') then
    set _type = 'Credit Note';
  elseif(new.type = 'DN') then
    set _type = 'Debit Note';
  elseif(new.type = 'FTC' or new.type = 'FTD') then
    set _type = 'Wallet Recharge';
  elseif(new.type = 'AEAC' or new.type = 'AEDD' or new.type = 'AEDC' or new.type = 'AECD' or new.type = 'AECC') then
	set _type = 'AEPS';
  elseif(new.type is null) then
    set _type = 'Flight Booking';
        set new.type = 'FTB';
  end if;
    
    
    
    
  
  SET _id = (SELECT AUTO_INCREMENT FROM information_schema.tables WHERE TABLE_NAME = 'if_corporate_credit_limit_log' AND table_schema = DATABASE( ));
  SET _trn_type = NEW.`transaction_type`;
  set _can_id =  NEW.can_id;
  set _remarks = NEW.Remarks;
  set _tid = 0;
  set _category = getTxnCategory(NEW.remarks);
  
  IF(INSTR(NEW.remarks, 'TID --A') > 0 OR INSTR(NEW.remarks, 'Tid') > 0 OR INSTR(NEW.remarks, 'tid') > 0) THEN 
    
    IF(_tid = 0) THEN
      SET _tid = SUBSTRING_INDEX(NEW.Remarks, "TID --A", -1); 
      SET _rowDataFor = concat("Cancellation ", SUBSTRING_INDEX(NEW.Remarks, "against", 1));
      set _status = 'Cancelled';
     END IF;
     IF(_tid = 0) THEN
      SET _tid = SUBSTRING_INDEX(NEW.Remarks, "Tid ", -1); 
      SET _rowDataFor = "Flight booking";
      set _status = 'Success';
     END IF;
     IF(_tid = 0) THEN
      SET _tid = SUBSTRING_INDEX(NEW.Remarks, "tid : ", -1); 
      SET _rowDataFor = concat(SUBSTRING_INDEX(NEW.Remarks, "against", 1));
      set _status = 'Success';
     END IF;
     
     
     set _json_pax = "";
     set _done = 0;
     
    select ifnull(max(id), 0) + 1 into _id_json from json_to_array_helper;
     
     select count(*) into _pxCount  FROM trn_air_psngr_dtls where Tid = _tid;
     if(_pxCount > 0) then
     OPEN cursor_pax;
      loop_pax: LOOP
      FETCH cursor_pax INTO _pax_type, _GivenName, _Surname;

      IF _done THEN
      LEAVE loop_pax;
      END IF;
      
      SET _json_pax = JSON_OBJECT("title", _pax_type,  "firstName", _GivenName, "lastName", _Surname);
      insert into json_to_array_helper set json = _json_pax, id = _id_json;
      
      set _done = 0;
      END LOOP loop_pax;
    CLOSE cursor_pax;
    
    else 
    OPEN cursor_pax_intl;
      loop_pax: LOOP
      FETCH cursor_pax_intl INTO _pax_type, _GivenName, _Surname;

      IF _done THEN
      LEAVE loop_pax;
      END IF;
      
      SET _json_pax = JSON_OBJECT("title", _pax_type,  "firstName", _GivenName, "lastName", _Surname);
      insert into json_to_array_helper set json = _json_pax, id = _id_json;
      
      set _done = 0;
      END LOOP loop_pax;
    CLOSE cursor_pax_intl;
    end if;
    
    SELECT group_concat(json) into _json_pax_array FROM json_to_array_helper where id = _id_json;
    
    set _json_pax_array = concat('[', _json_pax_array, ']');
    
    set _json_flight = "";
    set _done = 0;
    
    set _id_json = _id_json + 1;
    OPEN cursor_flight;
      loop_flight: LOOP
      FETCH cursor_flight INTO _flight, _Destination, _Origin, _pnr_number, _DepartureDate;

      IF _done THEN
        LEAVE loop_flight;
      END IF;
      
      SET _json_flight = JSON_OBJECT("flightNo", _flight,  "destination", _Destination, "origin", _Origin, "PNR", _pnr_number, "DepartureDate", _DepartureDate);
      insert into json_to_array_helper set json = _json_flight, id = _id_json;
      
      set _done = 0;
      END LOOP loop_flight;
    CLOSE cursor_flight;
    set _done = 0;
    
    SELECT group_concat(json) into _json_flight_array FROM json_to_array_helper where id = _id_json;
    
    set _json_flight_array = concat('[', _json_flight_array, ']');
    
    
    
  elseif(new.type = 'CN' or new.type = 'DN' or new.type = 'FRC') then     
    SET _tid = 0;
    SET _rowDataFor = "Credit debit note";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') initiated Credit Debit Note');
    set _category = "CDN";
  elseif(new.type = 'MTA' or new.type = 'MTAC' or new.type = 'MTD' or new.type = 'MTB' or new.type = 'MTV' or new.type = 'MTE' or new.type = 'MTBAV') then 
    SET _tid = 0;                   
    SET _rowDataFor = "DMT";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') initiated DMT');
    set _category = "DMT";
    elseif(new.type = 'RCA' or new.type = 'RCAC' or new.type = 'RCD' or new.type = 'RCB' or new.type = 'RCV' or new.type = 'RCE' or new.type = 'RCBAV') then 
    SET _tid = 0;                   
    SET _rowDataFor = "Recharge";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') initiated Recharge');
    set _category = "Recharge";
    elseif(new.type = 'FTC' or new.type = 'FTD' or new.type = 'FTD' or new.type = 'FRD') then   
    SET _rowDataFor = "Wallet recharge";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') Funds Transferred');
    set _category = "Fund";
  elseif(new.type = 'BSA' or new.type = 'BSAC' or new.type = 'BSD' or new.type = 'BSB' or new.type = 'BSV' or new.type = 'BSE' or new.type = 'BSBAV') then 
    SET _tid = 0;                   
    SET _rowDataFor = "Bus";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') initiated bus ticket');
    set _category = "Bus";
    elseif(new.type = 'ISA' or new.type = 'ISAC' or new.type = 'ISD' or new.type = 'ISB' or new.type = 'ISV' or new.type = 'ISE' or new.type = 'ISBAV') then 
    SET _tid = 0;                   
    SET _rowDataFor = "IRCTCPG";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') initiated IRCTCPG');
    set _category = "IRCTCPG";
     elseif(new.type = 'HTA' or new.type = 'HTAC' or new.type = 'HTD' or new.type = 'HTB' or new.type = 'HTV' or new.type = 'HTE' or new.type = 'HTBAV') then 
    SET _tid = 0;                   
    SET _rowDataFor = "Hotel";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') initiated hotel ticket');
    set _category = "Hotel";
    
     elseif(new.type = 'TICA' or new.type = 'TIAC' or new.type = 'TICD' or new.type = 'TICB' or new.type = 'TICV' or new.type = 'TICE' ) then 
    SET _tid = 0;                   
    SET _rowDataFor = "Insurance";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') initiated travel Insurance policy');
    set _category = "Insurance";
    
  elseif(new.type = 'APA' or new.type = 'APAC' or new.type = 'APD' or new.type = 'APB' or new.type = 'APV' or new.type = 'APE' or new.type = 'APBAV') then 
    SET _tid = 0;                   
    SET _rowDataFor = "Aadhaarpay";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') initiated aadhaarpay');
    set _category = "Aadhaarpay";
    
    elseif(new.type = 'AEAC' or new.type = 'AEDD' or new.type = 'AEDC' or new.type = 'AECD' or new.type = 'AECC') then   
    SET _tid = 0;
    SET _rowDataFor = "AEPS Transaction Settlement";
    SET _msg = CONCAT('User ', IFNULL(_sender, '') ,'( ', IFNULL(_sender_id, '') ,') AEPS Settlement');
    set _category = "AEPS";
    END IF;
  
  SET _uid = NEW.user_id;
  SET _user_str = CONCAT('GOS', _uid);
    
 
      
  
  SET _json = '';
    IF(_tid = 0) THEN
    SET _json = JSON_OBJECT("status", "Approved",  "description", _msg, "reason", _rowDataFor, "type", _type, 
      "approvedBy", New.updated_by, "senderId", _sender_id, 'sender', _sender, "beneficiary", _receiver,"beneficiaryId", _receiver_id, 'txnAmount', New.credit_added, 
      'dataTime', DATE_FORMAT(now(), "%M %e %Y %r"), 'category', _category);
  ELSE
    set _txnAmt = ifnull((select (SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
        FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid)
                -
                (SELECT SUM(e.`corp_disc`) FROM `trn_air_fare_dtls` e
      WHERE e.`Tid`= A.tid) +A.`transaction_charges`  
            from trn_tranction A where  Tid = _tid), 0);
    SET _msg = CONCAT('Ticket id ', IFNULL(_tid, ''), ' is booked by ', IFNULL(New.updated_by, ' '));
    SET _json = JSON_OBJECT("status", _status,  "description", _msg, "reason", _rowDataFor, "pax", ifnull(_json_pax_array, '[]'), "flight", 
    ifnull(_json_flight_array, '[]'),"type", _type, 'txnAmount', New.credit_added, 'dataTime', DATE_FORMAT(now(), "%M %e %Y %r"), 
    'category', _category, "senderId", _sender_id, 'sender', _sender, "beneficiary", _receiver,"beneficiaryId", _receiver_id, 
        'tid', ifnull((select Ref_id from trn_tranction where Tid = _tid), ''), 'txnAmt', _txnAmt);
  END IF;
   
  SET _ref_no = CONCAT(IFNULL(NEW.transaction_type, ''), '-', IFNULL(DATE_FORMAT(NEW.created_datetime, "%d%m%y-%H%i%s"), ''), '-', _id);
  SET NEW.refrence_number = _ref_no;
  
 
  
  if(NEW.tid > 0) then
    SET NEW.tid = NEW.tid;
  else
    SET NEW.tid = _tid;
  end if;
  
  SET NEW.description = _json;
  
  
    

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `if_corporate_credit_limit_log_dmt`
--

DROP TABLE IF EXISTS `if_corporate_credit_limit_log_dmt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_credit_limit_log_dmt` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `balance_credit` double(15,2) DEFAULT NULL COMMENT 'balanced cash',
  `credit_added` double(15,2) DEFAULT NULL COMMENT 'cash added',
  `updated_by` varchar(50) DEFAULT NULL,
  `partnerid` int DEFAULT NULL,
  `created_datetime` datetime DEFAULT NULL,
  `transaction_type` varchar(2) NOT NULL DEFAULT 'TR',
  `email_sent` char(1) DEFAULT 'N',
  `sms_sent` char(1) DEFAULT 'N',
  `Remarks` text,
  `virtual_transaction` char(1) DEFAULT 'N',
  `psa_id` int DEFAULT '0',
  `credit_given` float(15,2) DEFAULT '0.00',
  `credit_available` float(15,2) DEFAULT '0.00',
  `tid` int DEFAULT '0',
  `deposit_req_id` varchar(40) DEFAULT NULL,
  `can_id` int DEFAULT '0',
  `trx_username` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`,`created_datetime`),
  KEY `user_id_credit` (`user_id`,`credit_added`,`created_datetime`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporate_credit_limit_log_helper`
--

DROP TABLE IF EXISTS `if_corporate_credit_limit_log_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_credit_limit_log_helper` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `ref_id` int DEFAULT NULL,
  `sender_id` int DEFAULT NULL,
  `sender` varchar(100) DEFAULT NULL,
  `receiver_id` int DEFAULT NULL,
  `receiver` varchar(100) DEFAULT NULL,
  `json_description` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporate_credit_limit_log_irctc`
--

DROP TABLE IF EXISTS `if_corporate_credit_limit_log_irctc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_credit_limit_log_irctc` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `balance_credit` double(15,2) DEFAULT NULL COMMENT 'balanced cash',
  `credit_added` double(15,2) DEFAULT NULL COMMENT 'cash added',
  `updated_by` varchar(50) DEFAULT NULL,
  `partnerid` int DEFAULT NULL,
  `created_datetime` datetime DEFAULT NULL,
  `transaction_type` varchar(2) NOT NULL DEFAULT 'TR',
  `email_sent` char(1) DEFAULT 'N',
  `sms_sent` char(1) DEFAULT 'N',
  `Remarks` text,
  `virtual_transaction` char(1) DEFAULT 'N',
  `psa_id` int DEFAULT '0',
  `credit_given` float(15,2) DEFAULT '0.00',
  `credit_available` float(15,2) DEFAULT '0.00',
  `tid` int DEFAULT '0',
  `deposit_req_id` varchar(40) DEFAULT NULL,
  `can_id` int DEFAULT '0',
  `trx_username` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`,`created_datetime`),
  KEY `user_id_credit` (`user_id`,`credit_added`,`created_datetime`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporate_credit_limit_request`
--

DROP TABLE IF EXISTS `if_corporate_credit_limit_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_credit_limit_request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `corp_name` varchar(50) DEFAULT NULL,
  `deposit_amount` float(9,2) DEFAULT '0.00',
  `deposit_datetime` datetime DEFAULT NULL,
  `deposit_bank_id` int DEFAULT '0',
  `mode_of_payment` varchar(20) DEFAULT NULL,
  `chq_num` varchar(20) DEFAULT NULL,
  `chq_bank` text,
  `chq_bank_branch` text,
  `mop_oth_remarks` text,
  `remarks` text,
  `created_datetime` datetime DEFAULT NULL,
  `processed_flag` varchar(1) DEFAULT 'P' COMMENT 'S-Processed,P-Pending,A-Aborted',
  `processed_datetime` datetime DEFAULT NULL,
  `processed_remark` varchar(1000) NOT NULL DEFAULT ' ',
  `email_sent` varchar(1) NOT NULL DEFAULT 'N',
  `request_id` varchar(40) DEFAULT ' ',
  `account_no` varchar(20) DEFAULT '0',
  `Tid` varchar(252) DEFAULT '0',
  `account_holder_name` varchar(100) DEFAULT ' ',
  `issuance_date` varchar(20) DEFAULT '2010-02-20',
  `log_id` int DEFAULT '0',
  `Bill_Num` varchar(20) DEFAULT NULL,
  `updated_by` varchar(100) DEFAULT ' ',
  `dmt_nondmt` char(10) DEFAULT 'NonDMT' COMMENT 'NonDMT , DMT , IRCTC',
  `bank_charges` double(15,2) DEFAULT '0.00',
  `gst_on_bank_charges` double(15,2) DEFAULT '0.00',
  `net_deposit_amount` double(15,2) DEFAULT '0.00',
  `partner_id` int NOT NULL DEFAULT '0' COMMENT '0 for company and other for distributor_id',
  `payment_mode` varchar(32) DEFAULT NULL,
  `deposit_slip_file_name` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `created_datetime` (`created_datetime`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporate_credit_master`
--

DROP TABLE IF EXISTS `if_corporate_credit_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_credit_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT '0',
  `partner_id` int DEFAULT '0',
  `credit_amount` double(15,3) DEFAULT '0.000',
  `created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `valid_till` varchar(20) DEFAULT ' ',
  `activeflag` char(1) DEFAULT 'Y',
  `created_by` varchar(20) DEFAULT ' ',
  `credit_deposit_id` varchar(50) DEFAULT ' ',
  `revoke_datetime` varchar(20) DEFAULT ' ',
  `revoked_by` varchar(20) DEFAULT ' ',
  `revoke_remarks` text,
  `credit_remark` text,
  `auth_code` varchar(20) DEFAULT ' ',
  `auth_datetime` varchar(20) DEFAULT ' ',
  `auth_by` varchar(20) DEFAULT ' ',
  `auth_status` char(1) DEFAULT 'N',
  `genuine_flag` char(1) DEFAULT 'Y',
  PRIMARY KEY (`id`),
  KEY `activeflag` (`activeflag`,`user_id`,`partner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporate_credit_master_ref`
--

DROP TABLE IF EXISTS `if_corporate_credit_master_ref`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_credit_master_ref` (
  `user_id` int DEFAULT NULL,
  `ref_name` varchar(200) DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporate_credit_payment_mode_mst`
--

DROP TABLE IF EXISTS `if_corporate_credit_payment_mode_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_credit_payment_mode_mst` (
  `PaymentModeName` varchar(32) NOT NULL,
  `PaymentModeValue` varchar(32) NOT NULL,
  `IsEnabled` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`PaymentModeValue`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporate_gst_details`
--

DROP TABLE IF EXISTS `if_corporate_gst_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporate_gst_details` (
  `userId` int NOT NULL,
  `gstNumber` varchar(20) NOT NULL,
  `gstAddress` varchar(250) NOT NULL,
  `gstEmail` varchar(255) NOT NULL,
  `gstMobile` varchar(15) NOT NULL,
  `gstName` varchar(250) NOT NULL,
  `gstState` varchar(64) NOT NULL,
  `gstPincode` varchar(64) NOT NULL,
  `gstCity` varchar(64) NOT NULL,
  `gstDocumentPath` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporates_di_credit_psa`
--

DROP TABLE IF EXISTS `if_corporates_di_credit_psa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporates_di_credit_psa` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `userid` int DEFAULT NULL,
  `psaid` int DEFAULT NULL,
  `created_datetime` varchar(20) DEFAULT NULL,
  `amount` double(15,2) DEFAULT '0.00',
  `taken_in_di` char(1) DEFAULT 'N',
  `taken_in_date` varchar(20) DEFAULT NULL,
  `taken_in_di_dsa` char(1) DEFAULT 'N',
  `taken_in_date_dsa` varchar(20) DEFAULT NULL,
  `master_uid` int DEFAULT '0',
  `remaining_amount` double(15,2) DEFAULT '0.00',
  `active_flag` char(1) DEFAULT 'Y',
  `disabled_at` varchar(20) DEFAULT 'NA',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporates_dtls`
--

DROP TABLE IF EXISTS `if_corporates_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporates_dtls` (
  `Corp_Name` varchar(150) NOT NULL,
  `User_ID` int NOT NULL AUTO_INCREMENT,
  `UserIdentity` varchar(100) DEFAULT NULL,
  `UserName` varchar(100) NOT NULL DEFAULT '',
  `Password` varchar(100) NOT NULL DEFAULT '',
  `unecpwd` varchar(100) DEFAULT NULL,
  `password_xml` varchar(100) DEFAULT NULL,
  `title` char(20) DEFAULT 'Mr',
  `FirstName` varchar(150) NOT NULL,
  `LastName` varchar(150) NOT NULL,
  `Address` text,
  `CityName` varchar(100) DEFAULT NULL,
  `email` varchar(255) NOT NULL DEFAULT '',
  `CountryName` varchar(100) DEFAULT NULL,
  `Pincode` varchar(25) DEFAULT NULL,
  `LandLineNumber` varchar(25) DEFAULT NULL,
  `MobileNumber` varchar(25) DEFAULT NULL,
  `alternateNo` varchar(25) DEFAULT ' ',
  `Activation_code` varchar(255) DEFAULT NULL,
  `Created_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `Activation_date` datetime DEFAULT '0000-00-00 00:00:00',
  `Modified_date` datetime DEFAULT '0000-00-00 00:00:00',
  `last_login` datetime DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `Gender` char(1) NOT NULL DEFAULT '',
  `StateName` varchar(100) NOT NULL DEFAULT '',
  `DOB` date DEFAULT '1900-01-01',
  `corporate_login` char(1) DEFAULT 'N',
  `balance_credit` double(15,2) DEFAULT '0.00',
  `balance_credit_dmt` double(15,2) DEFAULT '0.00',
  `balance_credit_irctc` double(15,2) DEFAULT '0.00',
  `corporate_type` varchar(20) DEFAULT 'corporate',
  `ref_name1` varchar(20) DEFAULT ' ',
  `ref_name2` varchar(20) DEFAULT ' ',
  `ref_contactno1` varchar(20) DEFAULT ' ',
  `re_contactno2` varchar(20) DEFAULT ' ',
  `admin_flag` char(1) DEFAULT 'N',
  `agent_id` int DEFAULT '0',
  `agent_discount_id` bigint DEFAULT NULL,
  `user_class` varchar(20) DEFAULT ' ',
  `partner_id` int NOT NULL DEFAULT '1002',
  `pannumber` varchar(15) DEFAULT 'pannumber',
  `Remarks` text NOT NULL,
  `account_code` varchar(20) DEFAULT ' ',
  `ref_id` int DEFAULT '0',
  `zonal_id` smallint DEFAULT '0',
  `virtual_user` char(1) DEFAULT 'N',
  `TDS` double(15,2) DEFAULT '20.00',
  `psa_logo` varchar(150) DEFAULT 'NA',
  `subuser_limitation` int DEFAULT '5',
  `pan_proof` text,
  `pan_proof_back` varchar(100) DEFAULT NULL,
  `residence_proof` text,
  `residence_proof_back` varchar(100) DEFAULT NULL,
  `verify_proof` char(1) DEFAULT 'N',
  `asked_tourcode` char(1) DEFAULT 'N' COMMENT 'N - No , Y - Yes',
  `GSTNumber` varchar(50) DEFAULT 'GSTNumber',
  `bank_name` varchar(200) DEFAULT NULL,
  `issued_check_favor` varchar(200) DEFAULT NULL,
  `bank_acc_no` varchar(200) DEFAULT NULL,
  `bank_branch` varchar(200) DEFAULT NULL,
  `credit_limit` varchar(200) DEFAULT NULL,
  `Mobile_Number` varchar(200) DEFAULT NULL,
  `service_tax_number` varchar(200) DEFAULT NULL,
  `service_tax_percentage` varchar(200) DEFAULT NULL,
  `LandLine_Number` varchar(200) DEFAULT NULL,
  `aepsAgentUuid` varchar(200) DEFAULT NULL,
  `Pin_code` varchar(200) DEFAULT NULL,
  `rbl_agent_id` int DEFAULT NULL,
  `mobileWareUuid` varchar(200) DEFAULT NULL,
  `district` varchar(200) DEFAULT NULL,
  `secureAgentUuid` varchar(200) DEFAULT NULL,
  `kyc_status` int NOT NULL DEFAULT '0',
  `is_general_enabled` tinyint NOT NULL DEFAULT '0',
  `is_irctc_pg_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `is_dmt_enabled` tinyint(1) DEFAULT '0',
  `office_space_type` varchar(100) DEFAULT NULL,
  `is_iata_registration` tinyint(1) DEFAULT '0',
  `is_transaction_enabled` tinyint(1) DEFAULT '1',
  `website` varchar(100) DEFAULT NULL,
  `is_recharge_enabled` tinyint(1) DEFAULT '0',
  `is_bus_enabled` tinyint(1) DEFAULT '0',
  `iata_registration_number` varchar(145) DEFAULT NULL,
  `iata_document_path` varchar(145) DEFAULT NULL,
  `is_hotel_enabled` tinyint(1) DEFAULT '0',
  `is_aadhaarpay_enabled` tinyint(1) DEFAULT '0',
  `is_aeps_enabled` tinyint(1) DEFAULT '0',
  `is_insurance_enabled` tinyint(1) DEFAULT '0',
  `is_islandhopper_enabled` tinyint(1) DEFAULT '0',
  `is_panservice_enabled` tinyint(1) DEFAULT '0',
  `agency_approved` tinyint(1) DEFAULT '0',
  `credit_cs` tinyint(1) DEFAULT '0',
  `availableOD` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`User_ID`),
  KEY `FK_IF_USER_DTLS_1` (`StateName`),
  KEY `Corp_Name` (`Corp_Name`,`ref_id`),
  KEY `UserName` (`UserName`,`Password`),
  FULLTEXT KEY `contactPersonName` (`title`,`FirstName`,`LastName`)
) ENGINE=InnoDB AUTO_INCREMENT=1439 DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC COMMENT='InnoDB free: 10240 kB; (`StateId`) REFER `indoflights/IF_STA';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporates_others_dtls`
--

DROP TABLE IF EXISTS `if_corporates_others_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporates_others_dtls` (
  `User_ID` int DEFAULT NULL,
  `travlogyhear` varchar(200) DEFAULT NULL,
  `srcinfo` varchar(200) DEFAULT NULL,
  `noofpayment` varchar(200) DEFAULT NULL,
  `PaymentMode` varchar(200) DEFAULT NULL,
  `ChequeNo` varchar(200) DEFAULT NULL,
  `DraweeBank` varchar(200) DEFAULT NULL,
  `BankBranch` varchar(200) DEFAULT NULL,
  `Amount` varchar(200) DEFAULT NULL,
  `IssuDate` varchar(200) DEFAULT NULL,
  `travlogyEarning` varchar(200) DEFAULT NULL,
  `BankName_Number` varchar(200) DEFAULT NULL,
  `DepositeDate` varchar(200) DEFAULT NULL,
  `sellingprice` varchar(200) DEFAULT NULL,
  `amountbalance` varchar(200) DEFAULT NULL,
  `Secondpartner_Firstname` varchar(200) DEFAULT NULL,
  `Seconpartner_Lastname` varchar(200) DEFAULT NULL,
  `uid` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporates_subagent_dtls`
--

DROP TABLE IF EXISTS `if_corporates_subagent_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporates_subagent_dtls` (
  `Corp_Name` varchar(150) NOT NULL,
  `User_ID` int NOT NULL AUTO_INCREMENT,
  `Admin_User_ID` int NOT NULL,
  `UserIdentity` varchar(100) DEFAULT NULL,
  `UserName` varchar(100) NOT NULL DEFAULT '',
  `Password` varchar(100) NOT NULL DEFAULT '',
  `unecpwd` varchar(100) DEFAULT NULL,
  `password_xml` varchar(100) DEFAULT NULL,
  `title` char(20) DEFAULT 'Mr',
  `FirstName` varchar(150) NOT NULL,
  `LastName` varchar(150) NOT NULL,
  `Address` text,
  `CityName` varchar(100) DEFAULT NULL,
  `email` varchar(255) NOT NULL DEFAULT '',
  `CountryName` varchar(100) DEFAULT NULL,
  `Pincode` varchar(25) DEFAULT NULL,
  `LandLineNumber` varchar(25) DEFAULT NULL,
  `MobileNumber` varchar(25) DEFAULT NULL,
  `alternateNo` varchar(25) DEFAULT ' ',
  `Activation_code` varchar(255) DEFAULT NULL,
  `Created_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `Activation_date` datetime DEFAULT '0000-00-00 00:00:00',
  `Modified_date` datetime DEFAULT '0000-00-00 00:00:00',
  `last_login` datetime DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `Gender` char(1) NOT NULL DEFAULT '',
  `StateName` varchar(100) NOT NULL DEFAULT '',
  `DOB` date DEFAULT '1900-01-01',
  `corporate_login` char(1) DEFAULT 'N',
  `balance_credit` double(15,2) DEFAULT '0.00',
  `balance_credit_dmt` double(15,2) DEFAULT '0.00',
  `balance_credit_irctc` double(15,2) DEFAULT '0.00',
  `corporate_type` varchar(20) DEFAULT 'corporate',
  `ref_name1` varchar(20) DEFAULT ' ',
  `ref_name2` varchar(20) DEFAULT ' ',
  `ref_contactno1` varchar(20) DEFAULT ' ',
  `re_contactno2` varchar(20) DEFAULT ' ',
  `admin_flag` char(1) DEFAULT 'N',
  `agent_id` int DEFAULT '0',
  `agent_discount_id` bigint DEFAULT NULL,
  `user_class` varchar(20) DEFAULT ' ',
  `partner_id` int NOT NULL DEFAULT '1002',
  `pannumber` varchar(15) DEFAULT 'pannumber',
  `Remarks` text NOT NULL,
  `account_code` varchar(20) DEFAULT ' ',
  `ref_id` int DEFAULT '0',
  `zonal_id` smallint DEFAULT '0',
  `virtual_user` char(1) DEFAULT 'N',
  `TDS` double(15,2) DEFAULT '20.00',
  `psa_logo` varchar(150) DEFAULT 'NA',
  `subuser_limitation` int DEFAULT '5',
  `pan_proof` text,
  `pan_proof_back` varchar(100) DEFAULT NULL,
  `residence_proof` text,
  `residence_proof_back` varchar(100) DEFAULT NULL,
  `verify_proof` char(1) DEFAULT 'N',
  `asked_tourcode` char(1) DEFAULT 'N' COMMENT 'N - No , Y - Yes',
  `GSTNumber` varchar(50) DEFAULT 'GSTNumber',
  `bank_name` varchar(200) DEFAULT NULL,
  `issued_check_favor` varchar(200) DEFAULT NULL,
  `bank_acc_no` varchar(200) DEFAULT NULL,
  `bank_branch` varchar(200) DEFAULT NULL,
  `credit_limit` varchar(200) DEFAULT NULL,
  `Mobile_Number` varchar(200) DEFAULT NULL,
  `service_tax_number` varchar(200) DEFAULT NULL,
  `service_tax_percentage` varchar(200) DEFAULT NULL,
  `LandLine_Number` varchar(200) DEFAULT NULL,
  `aepsAgentUuid` varchar(200) DEFAULT NULL,
  `Pin_code` varchar(200) DEFAULT NULL,
  `rbl_agent_id` int DEFAULT NULL,
  `mobileWareUuid` varchar(200) DEFAULT NULL,
  `district` varchar(200) DEFAULT NULL,
  `secureAgentUuid` varchar(200) DEFAULT NULL,
  `kyc_status` int NOT NULL DEFAULT '0',
  `is_general_enabled` tinyint NOT NULL DEFAULT '0',
  `is_irctc_pg_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `is_dmt_enabled` tinyint(1) DEFAULT '0',
  `office_space_type` varchar(100) DEFAULT NULL,
  `is_iata_registration` tinyint(1) DEFAULT '0',
  `is_transaction_enabled` tinyint(1) DEFAULT '1',
  `website` varchar(100) DEFAULT NULL,
  `is_recharge_enabled` tinyint(1) DEFAULT '0',
  `is_bus_enabled` tinyint(1) DEFAULT '0',
  `iata_registration_number` varchar(145) DEFAULT NULL,
  `iata_document_path` varchar(145) DEFAULT NULL,
  `is_hotel_enabled` tinyint(1) DEFAULT '0',
  `is_aadhaarpay_enabled` tinyint(1) DEFAULT '0',
  `is_aeps_enabled` tinyint(1) DEFAULT '0',
  `is_insurance_enabled` tinyint(1) DEFAULT '0',
  `is_islandhopper_enabled` tinyint(1) DEFAULT '0',
  `is_panservice_enabled` tinyint(1) DEFAULT '0',
  `agency_approved` tinyint(1) DEFAULT '0',
  `credit_cs` tinyint(1) DEFAULT '0',
  `availableOD` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`User_ID`),
  KEY `FK_IF_USER_DTLS_1` (`StateName`),
  KEY `Corp_Name` (`Corp_Name`,`ref_id`),
  KEY `UserName` (`UserName`,`Password`),
  FULLTEXT KEY `contactPersonName` (`title`,`FirstName`,`LastName`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_corporates_user_markup`
--

DROP TABLE IF EXISTS `if_corporates_user_markup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_corporates_user_markup` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `userid` int NOT NULL,
  `partnerid` int NOT NULL,
  `carrier` varchar(50) NOT NULL DEFAULT ' ',
  `markup_type` varchar(20) DEFAULT 'F' COMMENT 'F=Fixed,P=Percent',
  `markup_value` double(15,2) DEFAULT '0.00',
  `max_baseprice` int DEFAULT '0',
  `markup_typeon` varchar(20) DEFAULT 'B' COMMENT 'B=Base Fare,G=Gross Fare',
  `domestic_international_flag` char(2) DEFAULT 'D',
  `class` varchar(100) DEFAULT 'Normal' COMMENT 'Normal,Coupon',
  `supplier` varchar(50) DEFAULT 'All',
  PRIMARY KEY (`uid`),
  KEY `userid` (`userid`,`carrier`,`domestic_international_flag`),
  KEY `partnerid` (`partnerid`,`userid`,`domestic_international_flag`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_country_master`
--

DROP TABLE IF EXISTS `if_country_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_country_master` (
  `CountryId` int NOT NULL AUTO_INCREMENT,
  `Country_Code` varchar(255) DEFAULT NULL,
  `Country_Name` varchar(50) NOT NULL,
  `dialCode` varchar(50) NOT NULL,
  `Status` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`CountryId`)
) ENGINE=InnoDB AUTO_INCREMENT=242 DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_country_mst`
--

DROP TABLE IF EXISTS `if_country_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_country_mst` (
  `CountryId` int NOT NULL AUTO_INCREMENT,
  `Country_Code` varchar(255) DEFAULT NULL,
  `Country_Name` varchar(50) NOT NULL,
  `Status` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`CountryId`)
) ENGINE=InnoDB AUTO_INCREMENT=219 DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_farerule_travlogy_charges`
--

DROP TABLE IF EXISTS `if_farerule_travlogy_charges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_farerule_travlogy_charges` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partnerType` varchar(20) DEFAULT NULL,
  `cancellationamount` double(15,2) DEFAULT '0.00',
  `displayorder` tinyint DEFAULT '9',
  `description` varchar(20) DEFAULT ' ',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_flight_exception_mst`
--

DROP TABLE IF EXISTS `if_flight_exception_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_flight_exception_mst` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `carrier` varchar(20) DEFAULT NULL,
  `flightno` varchar(20) DEFAULT NULL,
  `date_from` varchar(20) DEFAULT 'NA',
  `date_to` varchar(20) DEFAULT 'NA',
  `origin` varchar(20) DEFAULT 'NA',
  `destination` varchar(20) DEFAULT 'NA',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_guest_dtls`
--

DROP TABLE IF EXISTS `if_guest_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_guest_dtls` (
  `GUEST_ID` int unsigned NOT NULL AUTO_INCREMENT,
  `EMAIL` varchar(255) DEFAULT NULL,
  `MOBILE_NUMBER` varchar(25) DEFAULT NULL,
  `NAME` varchar(100) DEFAULT NULL,
  `sync_flag` char(1) DEFAULT 'N',
  `country_code` varchar(10) DEFAULT 'IND',
  `lastName` varchar(50) DEFAULT ' ',
  `sabse_user_id` varchar(100) DEFAULT ' ',
  `MobileNumber` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`GUEST_ID`),
  KEY `GUEST_ID` (`GUEST_ID`,`EMAIL`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1 COMMENT='FOR STORING THE DETAILS OF UN REGISTERED USERS';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_intl_carrier_dtls`
--

DROP TABLE IF EXISTS `if_intl_carrier_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_intl_carrier_dtls` (
  `CarrierId` int NOT NULL AUTO_INCREMENT,
  `Carrier_Name` varchar(100) NOT NULL,
  `CarrierDescription` text,
  `Status` tinyint(1) NOT NULL DEFAULT '1',
  `general_terms_condition` longtext,
  `activeflag` char(1) DEFAULT 'N',
  `carrier_desc` varchar(50) DEFAULT 'none ',
  `carrier_image` varchar(50) DEFAULT 'none',
  `airport_tax` int DEFAULT '0',
  `service_tax` double(11,2) DEFAULT '0.00',
  `airport_tax_usd` int DEFAULT '0',
  `taxFormula` varchar(100) DEFAULT '0',
  `additional_tax` int DEFAULT '0',
  `smallimage` varchar(100) DEFAULT 'none',
  `webservice` varchar(20) DEFAULT 'NA',
  `website` varchar(100) DEFAULT ' ',
  `contact_number` varchar(100) DEFAULT ' ',
  PRIMARY KEY (`CarrierId`),
  KEY `Status` (`Status`),
  KEY `activeflag` (`activeflag`)
) ENGINE=InnoDB AUTO_INCREMENT=745 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_intl_webservice_master`
--

DROP TABLE IF EXISTS `if_intl_webservice_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_intl_webservice_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `partner` varchar(20) DEFAULT NULL,
  `carrier` char(5) DEFAULT NULL,
  `domestic_international_flag` char(1) DEFAULT 'D',
  `supplier` varchar(20) DEFAULT 'NA' COMMENT 'NA = block , hermes = hermes , scrap = scrap, indigo = indigo , goair = GoAir',
  `carrier_exception_intl` varchar(500) DEFAULT 'NA',
  `supplier_multicity` varchar(45) DEFAULT 'NA',
  `supplier_rtspecial` varchar(20) DEFAULT 'NA',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=116 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_lcc_carrier`
--

DROP TABLE IF EXISTS `if_lcc_carrier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_lcc_carrier` (
  `id` int NOT NULL AUTO_INCREMENT,
  `origin` varchar(50) DEFAULT NULL,
  `destination` varchar(50) DEFAULT NULL,
  `carrier` varchar(20) DEFAULT NULL,
  `flight_no` varchar(50) DEFAULT 'NA',
  `mon` char(2) DEFAULT 'T',
  `tue` char(2) DEFAULT 'T',
  `wed` char(2) DEFAULT 'T',
  `thu` char(2) DEFAULT 'T',
  `fri` char(2) DEFAULT 'T',
  `sat` char(2) DEFAULT 'T',
  `sun` char(2) DEFAULT 'T',
  `via_sector` varchar(50) DEFAULT ' ',
  `effective` varchar(50) DEFAULT ' ',
  PRIMARY KEY (`id`),
  KEY `origin` (`origin`,`destination`)
) ENGINE=InnoDB AUTO_INCREMENT=81509 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_lcc_state_code_master`
--

DROP TABLE IF EXISTS `if_lcc_state_code_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_lcc_state_code_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `statename` varchar(50) DEFAULT NULL,
  `state_abvr` varchar(5) DEFAULT NULL,
  `state_like` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_lcc_supplier_master`
--

DROP TABLE IF EXISTS `if_lcc_supplier_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_lcc_supplier_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `carrier` char(10) DEFAULT NULL,
  `agentName` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `iataNumber` varchar(50) DEFAULT ' ',
  `Supplier` varchar(100) DEFAULT NULL,
  `Location` varchar(50) DEFAULT NULL,
  `active` char(20) DEFAULT 'NO',
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_modified` datetime DEFAULT NULL,
  `updatedby` varchar(100) DEFAULT NULL,
  `issueTrue` varchar(20) DEFAULT 'NA',
  `client_name` varchar(500) DEFAULT ' ',
  `login_type` varchar(20) DEFAULT 'Normal' COMMENT 'Normal = main , Coupon = Coupon',
  PRIMARY KEY (`id`),
  KEY `iataNumber` (`iataNumber`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_sales_representative_master`
--

DROP TABLE IF EXISTS `if_sales_representative_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_sales_representative_master` (
  `refrence_id` int NOT NULL AUTO_INCREMENT,
  `refrence_name` varchar(150) NOT NULL DEFAULT ' ',
  `city` varchar(50) DEFAULT ' ',
  `user_type` varchar(20) DEFAULT 'sales_user',
  `active_flag` char(1) DEFAULT 'Y',
  `admin_user` varchar(150) DEFAULT NULL,
  `sales_admin_user` varchar(150) DEFAULT ' ',
  `super_admin_user` varchar(150) DEFAULT ' ',
  `active_agent` char(1) DEFAULT 'Y',
  PRIMARY KEY (`refrence_id`),
  UNIQUE KEY `refrence_id` (`refrence_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_state_mst`
--

DROP TABLE IF EXISTS `if_state_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_state_mst` (
  `StateId` int unsigned NOT NULL AUTO_INCREMENT,
  `StateName` varchar(200) DEFAULT NULL,
  `Status` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`StateId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_subpsa_details`
--

DROP TABLE IF EXISTS `if_subpsa_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_subpsa_details` (
  `User_ID` int NOT NULL AUTO_INCREMENT,
  `UserIdentity` varchar(100) DEFAULT NULL,
  `agent_discount_id` int DEFAULT NULL,
  `Corp_Name` varchar(50) NOT NULL,
  `UserName` varchar(100) NOT NULL DEFAULT '',
  `Password` varchar(100) NOT NULL DEFAULT '',
  `password_xml` varchar(100) DEFAULT NULL,
  `email` varchar(255) NOT NULL DEFAULT '',
  `Address` text,
  `CountryName` varchar(100) DEFAULT NULL,
  `Pincode` varchar(25) DEFAULT NULL,
  `LandLineNumber` varchar(25) DEFAULT NULL,
  `MobileNumber` varchar(25) DEFAULT NULL,
  `Activation_code` varchar(255) DEFAULT NULL,
  `Created_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `Activation_date` datetime DEFAULT '0000-00-00 00:00:00',
  `Modified_date` datetime DEFAULT '0000-00-00 00:00:00',
  `status` tinyint(1) DEFAULT NULL,
  `CityName` varchar(100) DEFAULT NULL,
  `FirstName` varchar(150) NOT NULL,
  `LastName` varchar(150) NOT NULL,
  `Gender` char(1) NOT NULL DEFAULT '',
  `StateName` varchar(100) NOT NULL DEFAULT '',
  `DOB` date DEFAULT '1900-01-01',
  `Send_Update` tinyint unsigned NOT NULL DEFAULT '0',
  `Update_Via` tinyint unsigned NOT NULL DEFAULT '0',
  `sync_flag` char(1) DEFAULT 'N',
  `e_status` char(1) DEFAULT 'N',
  `error_flag` char(1) DEFAULT 'N',
  `corporate_login` char(1) DEFAULT 'N',
  `credit_limit` double(15,2) DEFAULT '0.00',
  `balance_credit` double(15,2) DEFAULT '0.00',
  `last_login` datetime DEFAULT NULL,
  `corporate_type` varchar(20) DEFAULT 'corporate',
  `ownership_type` varchar(25) NOT NULL DEFAULT ' ',
  `nature_business` varchar(20) DEFAULT ' ',
  `years_in_business` int DEFAULT '1',
  `tot_employees` int DEFAULT '1',
  `district` varchar(100) DEFAULT ' ',
  `website` varchar(50) DEFAULT ' ',
  `turnover` varchar(20) DEFAULT ' ',
  `expected_month_avg` varchar(20) DEFAULT ' ',
  `bank_name` varchar(30) DEFAULT ' ',
  `bank_branch` varchar(50) DEFAULT ' ',
  `bank_acc_no` varchar(20) DEFAULT ' ',
  `bank_phone` varchar(30) DEFAULT ' ',
  `ref_name1` varchar(20) DEFAULT ' ',
  `ref_name2` varchar(20) DEFAULT ' ',
  `ref_contactno1` varchar(20) DEFAULT ' ',
  `re_contactno2` varchar(20) DEFAULT ' ',
  `admin_flag` char(1) DEFAULT 'N',
  `agent_id` int DEFAULT '0',
  `user_class` varchar(20) DEFAULT ' ',
  `partner_id` int DEFAULT '1002',
  `pannumber` varchar(15) DEFAULT 'pannumber',
  `Remarks` text NOT NULL,
  `account_code` varchar(20) DEFAULT ' ',
  `issued_check_favor` varchar(50) DEFAULT ' ',
  `ref_id` int DEFAULT '0',
  `cs_id` char(1) DEFAULT 'F',
  `zonal_id` smallint DEFAULT '0',
  `virtual_user` char(1) DEFAULT 'N',
  `alternateNo` varchar(25) DEFAULT ' ',
  `accholder` varchar(100) DEFAULT ' ',
  `FirstName_2` varchar(150) DEFAULT ' ',
  `LastName_2` varchar(150) DEFAULT ' ',
  `Frenchise_Email` varchar(255) DEFAULT ' ',
  `TDS` double(15,2) DEFAULT '10.00',
  `ECESS` double(15,2) DEFAULT '0.00',
  `HECESS` double(15,2) DEFAULT '0.00',
  `view_transaction` char(1) DEFAULT 'N' COMMENT 'V-view,M-Modify,N-None',
  `show_credit_limit` char(1) DEFAULT 'N',
  `view_balance_log` char(1) DEFAULT 'N',
  `view_deposit_req` char(1) DEFAULT 'N',
  `view_discount` char(1) DEFAULT 'N',
  `view_markup` char(1) DEFAULT 'N',
  `Meal_preference` varchar(150) NOT NULL DEFAULT ' ',
  `Passport_number` varchar(20) NOT NULL DEFAULT ' ',
  `FF_airline` varchar(20) NOT NULL DEFAULT ' ',
  `FFairline_number` varchar(20) NOT NULL DEFAULT ' ',
  `Authorization_required` char(1) DEFAULT 'N',
  `Authorization_authority` char(1) DEFAULT 'N',
  `auth_user_id1` int DEFAULT '0',
  `auth_user_id2` int DEFAULT '0',
  `auth_user_id3` int DEFAULT '0',
  `dom_flight_travel_option` char(1) DEFAULT 'N',
  `int_flight_travel_option` char(1) DEFAULT 'N',
  `dom_hotel_travel_option` char(1) DEFAULT 'N',
  `int_hotel_travel_option` char(1) DEFAULT 'N',
  `car_travel_option` char(1) DEFAULT 'N',
  `bus_travel_option` char(1) DEFAULT 'N',
  `train_travel_option` char(1) DEFAULT 'N',
  `role_id` int DEFAULT '0',
  `department_id` int DEFAULT '0',
  `branch_id` int DEFAULT '0',
  `job_id` int DEFAULT '0',
  `Name_Ref` varchar(5) DEFAULT 'Mr.',
  `GSTNumber` varchar(50) DEFAULT 'GSTNumber',
  PRIMARY KEY (`User_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_user_dtls`
--

DROP TABLE IF EXISTS `if_user_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_user_dtls` (
  `User_ID` int NOT NULL AUTO_INCREMENT,
  `UserName` varchar(100) NOT NULL DEFAULT '',
  `Password` varchar(100) NOT NULL DEFAULT '',
  `email` varchar(255) NOT NULL DEFAULT '',
  `Address` text,
  `CountryName` varchar(100) DEFAULT ' ',
  `Pincode` varchar(25) DEFAULT ' ',
  `LandLineNumber` varchar(25) DEFAULT NULL,
  `MobileNumber` varchar(25) DEFAULT NULL,
  `Activation_code` varchar(255) DEFAULT NULL,
  `Created_date` datetime NOT NULL DEFAULT '2021-01-01 00:00:00',
  `Activation_date` datetime DEFAULT '2021-01-01 00:00:00',
  `Modified_date` datetime DEFAULT '2021-01-01 00:00:01',
  `status` tinyint(1) DEFAULT NULL,
  `CityName` varchar(100) DEFAULT NULL,
  `FirstName` varchar(150) NOT NULL,
  `LastName` varchar(150) NOT NULL,
  `Gender` char(1) NOT NULL DEFAULT '',
  `StateName` varchar(100) NOT NULL DEFAULT '',
  `DOB` varchar(20) DEFAULT NULL,
  `sync_flag` char(1) DEFAULT 'N',
  `corporate_login` char(1) DEFAULT 'N',
  `credit_limit` double(15,3) DEFAULT '0.000',
  `balance_credit` double(15,3) DEFAULT '0.000',
  `last_login` datetime DEFAULT NULL,
  `agency_name` text,
  `agencyflag` char(1) DEFAULT 'N',
  `Middle_Name` varchar(150) DEFAULT ' ',
  `partner_id` int DEFAULT '1001',
  PRIMARY KEY (`User_ID`),
  KEY `FK_IF_USER_DTLS_1` (`StateName`),
  KEY `User_ID` (`User_ID`,`email`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_user_gst_dtls`
--

DROP TABLE IF EXISTS `if_user_gst_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_user_gst_dtls` (
  `userId` int NOT NULL,
  `gstNumber` varchar(20) NOT NULL,
  `gstAddress` varchar(250) NOT NULL,
  `gstEmail` varchar(255) NOT NULL,
  `gstMobile` varchar(15) NOT NULL,
  `gstName` varchar(250) NOT NULL,
  `gstState` varchar(64) NOT NULL,
  `gstPincode` varchar(64) NOT NULL,
  `gstCity` varchar(64) NOT NULL,
  `gstDocumentPath` varchar(145) DEFAULT NULL,
  PRIMARY KEY (`userId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `if_zonal_master`
--

DROP TABLE IF EXISTS `if_zonal_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `if_zonal_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `zonal_id` smallint NOT NULL DEFAULT '0',
  `zip_code` varchar(20) NOT NULL,
  `zonal_desc` varchar(50) DEFAULT NULL,
  `zone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `insurance_booking_helper`
--

DROP TABLE IF EXISTS `insurance_booking_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_booking_helper` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `request_type` int DEFAULT NULL,
  `bookingId` varchar(45) DEFAULT NULL,
  `traceId` varchar(100) DEFAULT NULL,
  `request_str` text,
  `response_str` text,
  `request_datetime` varchar(100) DEFAULT NULL,
  `uniqueId` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `insurance_coverage_details`
--

DROP TABLE IF EXISTS `insurance_coverage_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_coverage_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `coverage` varchar(255) DEFAULT NULL,
  `sum_insured` double(15,2) DEFAULT '0.00',
  `excess` varchar(200) DEFAULT ' ',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `insurance_passenger`
--

DROP TABLE IF EXISTS `insurance_passenger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_passenger` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `title` varchar(45) DEFAULT NULL,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `dob` varchar(20) DEFAULT ' ',
  `age` int DEFAULT NULL,
  `address1` varchar(256) DEFAULT NULL,
  `address2` varchar(255) DEFAULT ' ',
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `pincode` varchar(20) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `email` varchar(128) DEFAULT NULL,
  `phone_no` varchar(20) DEFAULT NULL,
  `benificiary_name` varchar(100) DEFAULT ' ',
  `relation_to_insured` varchar(45) DEFAULT NULL,
  `passport_number` varchar(20) DEFAULT NULL,
  `relaton_to_benificiary` varchar(45) DEFAULT ' ',
  `majorDestination` varchar(50) DEFAULT ' ',
  `policyNo` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `insurance_premium_details`
--

DROP TABLE IF EXISTS `insurance_premium_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_premium_details` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `cancellationCharge` double(15,2) DEFAULT '0.00',
  `maxAge` int DEFAULT '0',
  `minAge` int DEFAULT '0',
  `netPrice` double(15,2) DEFAULT '0.00',
  `passengerCount` tinyint DEFAULT '0',
  `publishPrice` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `insurance_ticket_cancellation`
--

DROP TABLE IF EXISTS `insurance_ticket_cancellation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_ticket_cancellation` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `remarks` varchar(45) DEFAULT NULL,
  `supplier_change_request_id` int DEFAULT NULL,
  `supplier_credit_note_no` varchar(45) DEFAULT NULL,
  `supplier_change_request_status` int DEFAULT NULL,
  `supplier_change_request_status_text` varchar(45) DEFAULT NULL,
  `supplier_credit_note_created_on` varchar(45) DEFAULT NULL,
  `supplier_total_price` decimal(12,2) DEFAULT NULL,
  `supplier_refunded_amount` decimal(12,2) DEFAULT NULL,
  `supplier_cancellation_charge` decimal(12,2) DEFAULT NULL,
  `supplier_total_service_charge` decimal(12,2) DEFAULT NULL,
  `company_cancellation_charge` decimal(12,2) DEFAULT NULL,
  `net_refunded_amount` decimal(12,2) DEFAULT NULL,
  `is_rollback` tinyint(1) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  `seat_id` varchar(50) DEFAULT NULL,
  `can_req_datetime` varchar(20) DEFAULT NULL,
  `can_req_remark` mediumtext,
  `can_req_by` varchar(45) DEFAULT NULL,
  `can_status` varchar(45) DEFAULT 'Pending',
  `can_remark` mediumtext,
  `can_by` varchar(45) DEFAULT NULL,
  `can_datetime` varchar(20) DEFAULT NULL,
  `refund_status` varchar(45) DEFAULT 'Pending',
  `refund_datetime` varchar(20) DEFAULT NULL,
  `refund_remark` mediumtext,
  `refund_by` varchar(45) DEFAULT NULL,
  `tds_reversed` decimal(15,2) DEFAULT '0.00',
  `final_refund_amount` decimal(15,2) DEFAULT '0.00',
  `discount_recalled` decimal(15,2) DEFAULT '0.00',
  `commission_recalled` decimal(15,2) DEFAULT '0.00',
  `dsa_tds_recalled` decimal(15,2) DEFAULT '0.00',
  `company_charge_recalled` decimal(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `insurance_transaction_helper`
--

DROP TABLE IF EXISTS `insurance_transaction_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_transaction_helper` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tid_ref` int DEFAULT NULL,
  `reference_no` int DEFAULT NULL,
  `agent_id` int DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `trace_id` varchar(45) DEFAULT NULL,
  `policy_number` varchar(100) DEFAULT ' ',
  `depart_date` varchar(20) DEFAULT NULL,
  `return_date` varchar(20) DEFAULT ' ',
  `insurance_type` varchar(20) DEFAULT ' ',
  `duration` int DEFAULT '0',
  `number_of_pax` int DEFAULT '0',
  `pax_age_array` varchar(100) DEFAULT ' ',
  `planCode` varchar(100) DEFAULT NULL,
  `planType` varchar(45) DEFAULT ' ',
  `planName` varchar(100) DEFAULT ' ',
  `planDescription` varchar(100) DEFAULT ' ',
  `planCoverage` int DEFAULT '0',
  `planCategory` varchar(20) DEFAULT ' ',
  `policyStartDate` varchar(20) DEFAULT ' ',
  `policyEndDate` varchar(20) DEFAULT ' ',
  `planKey` varchar(300) DEFAULT ' ',
  `ip_address` varchar(45) DEFAULT NULL,
  `created` varchar(20) DEFAULT ' ',
  `selected_insurance` text,
  `publishFare` double(15,2) DEFAULT '0.00',
  `netFare` double(15,2) DEFAULT '0.00',
  `agentMarkup` double(15,2) DEFAULT '0.00',
  `bookingId` varchar(45) DEFAULT NULL,
  `distributor_charge` double(15,2) DEFAULT '0.00',
  `distributor_tds` double(15,2) DEFAULT '0.00',
  `commission` double(15,2) DEFAULT '0.00',
  `agent_tds` double(15,2) DEFAULT '0.00',
  `company_charge` double(15,2) DEFAULT '0.00',
  `agent_charge` double(15,2) DEFAULT '0.00',
  `supplier_commission` double(15,2) DEFAULT '0.00',
  `supplier_tds` double(15,2) DEFAULT '0.00',
  `is_cancelled` tinyint(1) DEFAULT NULL,
  `is_rolledback` tinyint(1) DEFAULT NULL,
  `is_refunded` tinyint(1) DEFAULT NULL,
  `refund_amount` decimal(15,2) DEFAULT '0.00',
  `supplier_charge` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ipadd_list`
--

DROP TABLE IF EXISTS `ipadd_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipadd_list` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `IP_Address` varchar(20) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`uid`),
  UNIQUE KEY `uid` (`uid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_agent_map`
--

DROP TABLE IF EXISTS `irctc_agent_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_agent_map` (
  `id` int NOT NULL AUTO_INCREMENT,
  `irctc_agent_id` varchar(45) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_cancel_refund`
--

DROP TABLE IF EXISTS `irctc_cancel_refund`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_cancel_refund` (
  `cancel_refund_id` int NOT NULL AUTO_INCREMENT,
  `transaction_id` varchar(45) DEFAULT NULL,
  `pnr_no` varchar(45) DEFAULT NULL,
  `operator_id` varchar(45) DEFAULT NULL,
  `pg_name` varchar(250) DEFAULT NULL,
  `class` varchar(10) DEFAULT NULL,
  `refund_amount` decimal(12,2) DEFAULT NULL,
  `waiting_auto_cancelled` varchar(3) DEFAULT NULL,
  `transaction_date` varchar(45) DEFAULT NULL,
  `actual_refund_date` varchar(45) DEFAULT NULL,
  `tdr_can` varchar(20) DEFAULT NULL,
  `user_id` varchar(45) DEFAULT NULL,
  `principal_user_id` varchar(45) DEFAULT NULL,
  `cancellation_id` varchar(45) NOT NULL,
  `refund_service_tax` varchar(45) DEFAULT '0',
  PRIMARY KEY (`cancel_refund_id`),
  UNIQUE KEY `cancellation_id_UNIQUE` (`cancellation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_daily_booking`
--

DROP TABLE IF EXISTS `irctc_daily_booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_daily_booking` (
  `daily_booking_id` int NOT NULL AUTO_INCREMENT,
  `transaction_id` varchar(45) NOT NULL,
  `pnr_no` varchar(45) DEFAULT NULL,
  `client_transaction_id` varchar(200) DEFAULT NULL,
  `booking_amount` decimal(12,2) DEFAULT NULL,
  `pg_name` varchar(256) DEFAULT NULL,
  `class` varchar(45) DEFAULT NULL,
  `transaction_date` varchar(45) DEFAULT NULL,
  `user_id` varchar(45) DEFAULT NULL,
  `principal_user_id` varchar(45) DEFAULT NULL,
  `amc_charge_including_gst` decimal(12,2) DEFAULT NULL,
  `tid` int DEFAULT NULL,
  `company_user_id` int DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`daily_booking_id`),
  UNIQUE KEY `transaction_id_UNIQUE` (`transaction_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_dbl_verify_request_logs`
--

DROP TABLE IF EXISTS `irctc_dbl_verify_request_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_dbl_verify_request_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `enc_req` varchar(1000) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `is_ip_valid` tinyint(1) DEFAULT NULL,
  `merchantCode` varchar(45) DEFAULT NULL,
  `reservationId` varchar(45) DEFAULT NULL,
  `txnAmount` varchar(45) DEFAULT NULL,
  `bankTxnId` varchar(45) DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_success` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_failed_txn_refund`
--

DROP TABLE IF EXISTS `irctc_failed_txn_refund`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_failed_txn_refund` (
  `id` int NOT NULL AUTO_INCREMENT,
  `transaction_date` varchar(45) DEFAULT NULL,
  `transaction_id` varchar(45) DEFAULT NULL,
  `operator_txn_id` varchar(45) DEFAULT NULL,
  `booking_class` varchar(45) DEFAULT NULL,
  `pg_name` varchar(45) DEFAULT NULL,
  `refund_amount` varchar(45) DEFAULT NULL,
  `refund_date` varchar(45) DEFAULT NULL,
  `sub_agent_user_id` varchar(45) DEFAULT NULL,
  `master_user_id` varchar(45) DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_ip_whitelist`
--

DROP TABLE IF EXISTS `irctc_ip_whitelist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_ip_whitelist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ip` varchar(45) DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_request_logs`
--

DROP TABLE IF EXISTS `irctc_request_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_request_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `enc_req` varchar(1000) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `is_ip_valid` tinyint(1) DEFAULT NULL,
  `merchantCode` varchar(45) DEFAULT NULL,
  `reservationId` varchar(45) DEFAULT NULL,
  `txnAmount` varchar(45) DEFAULT NULL,
  `currencyType` varchar(45) DEFAULT NULL,
  `appCode` varchar(45) DEFAULT NULL,
  `pymtMode` varchar(45) DEFAULT NULL,
  `txnDate` varchar(145) DEFAULT NULL,
  `securityId` varchar(45) DEFAULT NULL,
  `RU` varchar(256) DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_success` tinyint(1) DEFAULT NULL,
  `failure_reason` enum('SUCCESS','WRONG_CHECKSUM','WRONG_ENCRYPTION','MISSING_PARAMETER') DEFAULT 'SUCCESS',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_tdr_refund`
--

DROP TABLE IF EXISTS `irctc_tdr_refund`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_tdr_refund` (
  `tdr_refund_id` int NOT NULL AUTO_INCREMENT,
  `bal_date` varchar(45) DEFAULT NULL,
  `transaction_id` varchar(45) DEFAULT NULL,
  `pnr_num` varchar(45) DEFAULT NULL,
  `user_id` varchar(45) DEFAULT NULL,
  `principal_user_id` varchar(45) DEFAULT NULL,
  `trace_no` varchar(45) DEFAULT NULL,
  `pg_name` varchar(45) DEFAULT NULL,
  `ref_amount` decimal(12,2) DEFAULT NULL,
  `ticket_amount` decimal(12,2) DEFAULT NULL,
  `txn_date` varchar(45) DEFAULT NULL,
  `ticket_type` varchar(45) DEFAULT NULL,
  `ref_status` varchar(45) DEFAULT NULL,
  `ref_date` varchar(45) DEFAULT NULL,
  `remarks` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`tdr_refund_id`),
  UNIQUE KEY `transaction_id_UNIQUE` (`transaction_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_transaction_helper`
--

DROP TABLE IF EXISTS `irctc_transaction_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_transaction_helper` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `reservation_id` varchar(45) DEFAULT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `commission` decimal(12,2) DEFAULT '0.00',
  `agent_charge` decimal(12,2) DEFAULT '0.00',
  `distributor_charge` decimal(12,2) DEFAULT '0.00',
  `company_charge` decimal(12,2) DEFAULT '0.00',
  `supplier_charge` decimal(12,2) DEFAULT '0.00',
  `tid_ref` int DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created` datetime DEFAULT CURRENT_TIMESTAMP,
  `supplier_commission` decimal(12,2) DEFAULT NULL,
  `is_processed` tinyint(1) DEFAULT NULL,
  `processed_remark` varchar(100) DEFAULT NULL,
  `processed_date` varchar(45) DEFAULT NULL,
  `refund_date` varchar(45) DEFAULT NULL,
  `refund_amount` varchar(45) DEFAULT NULL,
  `paxmobile` varchar(10) DEFAULT ' ',
  `travelremark` varchar(50) DEFAULT ' ',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `irctc_upload_file_process_log`
--

DROP TABLE IF EXISTS `irctc_upload_file_process_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `irctc_upload_file_process_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date DEFAULT NULL,
  `total_failed_amount` decimal(12,2) DEFAULT NULL,
  `total_success_amount` decimal(12,2) DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `refunded_ledger_ids` varchar(5000) DEFAULT NULL,
  `upload_type` varchar(45) DEFAULT NULL,
  `total_success_count` int DEFAULT NULL,
  `total_failed_count` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `json_to_array_helper`
--

DROP TABLE IF EXISTS `json_to_array_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `json_to_array_helper` (
  `json` varchar(200) DEFAULT NULL,
  `id` int DEFAULT NULL,
  `uid` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=32363 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kafila_booking_status`
--

DROP TABLE IF EXISTS `kafila_booking_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kafila_booking_status` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `journey_type` char(1) DEFAULT 'O',
  `Booking_id` varchar(100) DEFAULT NULL,
  `last_hit` varchar(20) DEFAULT NULL,
  `status` char(1) DEFAULT 'N',
  `next_hit` varchar(20) DEFAULT NULL,
  `webservices` varchar(30) DEFAULT ' ',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kafila_session_master`
--

DROP TABLE IF EXISTS `kafila_session_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kafila_session_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tokenid` varchar(1000) DEFAULT ' ',
  `valid_till` varchar(20) DEFAULT ' ',
  `active` char(1) DEFAULT 'N',
  `MemberId` varchar(200) DEFAULT ' ',
  `AgencyId` varchar(200) DEFAULT ' ',
  `webservice` varchar(20) DEFAULT 'tbo' COMMENT 'tbo , tbo_credit',
  `auth_response` varchar(2000) DEFAULT ' ',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=325 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `landing_page_promos`
--

DROP TABLE IF EXISTS `landing_page_promos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `landing_page_promos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `agent_id` int DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `is_deleted` tinyint(1) DEFAULT NULL,
  `created` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `image_path` varchar(100) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `log_transaction_status_update`
--

DROP TABLE IF EXISTS `log_transaction_status_update`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_transaction_status_update` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL DEFAULT '0',
  `newStatus` tinyint(1) DEFAULT NULL,
  `oldStatus` tinyint(1) DEFAULT NULL,
  `targetUserId` int NOT NULL,
  `updateDateTime` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `login_dtls`
--

DROP TABLE IF EXISTS `login_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_dtls` (
  `u_id` int NOT NULL AUTO_INCREMENT,
  `dept_id` int DEFAULT NULL,
  `user_name` varchar(50) DEFAULT NULL,
  `user_passwd` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` int DEFAULT NULL,
  PRIMARY KEY (`u_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `meta_headers`
--

DROP TABLE IF EXISTS `meta_headers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `meta_headers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `meta_name` varchar(100) DEFAULT NULL,
  `meta_content` varchar(500) DEFAULT NULL,
  `display` tinyint(1) DEFAULT '1',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `nsdl_trn_helper`
--

DROP TABLE IF EXISTS `nsdl_trn_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `nsdl_trn_helper` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `req_type` varchar(50) DEFAULT NULL,
  `site_url` varchar(100) DEFAULT NULL,
  `ack_no` varchar(100) DEFAULT NULL,
  `amount` float DEFAULT '0',
  `agentMarkup` double DEFAULT '0',
  `agentComm` double DEFAULT '0',
  `supplierShare` double DEFAULT '0',
  `companyShare` double DEFAULT '0',
  `companyMarkup` double DEFAULT '0',
  `distShare` double DEFAULT '0',
  `distMarkup` double DEFAULT '0',
  `req_status` varchar(10) DEFAULT '0',
  `message` varchar(300) DEFAULT NULL,
  `redir_url` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pa_application_dto`
--

DROP TABLE IF EXISTS `pa_application_dto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pa_application_dto` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `appliType` varchar(10) DEFAULT NULL,
  `category` varchar(10) DEFAULT NULL,
  `title` int DEFAULT NULL,
  `lastName` varchar(50) DEFAULT NULL,
  `firstName` varchar(50) DEFAULT NULL,
  `middleName` varchar(50) DEFAULT NULL,
  `dob` varchar(50) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `consent` varchar(20) DEFAULT NULL,
  `nameOnPanCard` varchar(50) DEFAULT NULL,
  `knownByOtherName` varchar(10) DEFAULT '0',
  `otherTitle` varchar(10) DEFAULT NULL,
  `otherLastName` varchar(50) DEFAULT NULL,
  `otherFirstName` varchar(50) DEFAULT NULL,
  `otherMiddleName` varchar(50) DEFAULT NULL,
  `tokenNo` varchar(100) DEFAULT NULL,
  `nameAsPerAadhar` varchar(50) DEFAULT NULL,
  `applnMode` varchar(20) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pa_od_office_address`
--

DROP TABLE IF EXISTS `pa_od_office_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pa_od_office_address` (
  `tid` int DEFAULT NULL,
  `token_number` varchar(50) DEFAULT NULL,
  `flatNo` varchar(10) DEFAULT NULL,
  `nameOfPremises` varchar(50) DEFAULT NULL,
  `road` varchar(50) DEFAULT NULL,
  `area` varchar(50) DEFAULT NULL,
  `town` varchar(50) DEFAULT NULL,
  `countryName` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `pinCode` varchar(10) DEFAULT NULL,
  `zipCode` varchar(10) DEFAULT NULL,
  `officeName` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pa_od_ra_address`
--

DROP TABLE IF EXISTS `pa_od_ra_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pa_od_ra_address` (
  `tid` int DEFAULT NULL,
  `token_number` varchar(50) DEFAULT NULL,
  `raFlatNo` varchar(10) DEFAULT NULL,
  `raNameOfPremises` varchar(50) DEFAULT NULL,
  `raRoad` varchar(50) DEFAULT NULL,
  `raArea` varchar(50) DEFAULT NULL,
  `raTown` varchar(50) DEFAULT NULL,
  `raCountryName` varchar(50) DEFAULT NULL,
  `raState` varchar(50) DEFAULT NULL,
  `raPinCode` varchar(10) DEFAULT NULL,
  `raZipCode` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pa_od_residence_address`
--

DROP TABLE IF EXISTS `pa_od_residence_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pa_od_residence_address` (
  `tid` int DEFAULT NULL,
  `token_number` varchar(50) DEFAULT NULL,
  `rflatNo` varchar(10) DEFAULT NULL,
  `rnameOfPremises` varchar(50) DEFAULT NULL,
  `rroad` varchar(50) DEFAULT NULL,
  `rarea` varchar(50) DEFAULT NULL,
  `rtown` varchar(50) DEFAULT NULL,
  `rcountryName` varchar(50) DEFAULT NULL,
  `rstate` varchar(50) DEFAULT NULL,
  `rpinCode` varchar(10) DEFAULT NULL,
  `rzipCode` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pa_od_source_of_income`
--

DROP TABLE IF EXISTS `pa_od_source_of_income`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pa_od_source_of_income` (
  `tid` int DEFAULT NULL,
  `token_number` varchar(50) DEFAULT NULL,
  `salary` varchar(10) DEFAULT '0',
  `otherSource` varchar(10) DEFAULT '0',
  `businessProf` varchar(10) DEFAULT '0',
  `businessPrfCode` varchar(10) DEFAULT NULL,
  `noIncome` varchar(10) DEFAULT '0',
  `housePro` varchar(10) DEFAULT '0',
  `capitalGains` varchar(10) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pa_other_details`
--

DROP TABLE IF EXISTS `pa_other_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pa_other_details` (
  `tid` int DEFAULT NULL,
  `token_number` varchar(50) DEFAULT NULL,
  `phyPanIsReq` varchar(10) DEFAULT '0',
  `addrForCommunication` varchar(10) DEFAULT NULL,
  `isdCode` varchar(5) DEFAULT NULL,
  `stdCode` varchar(10) DEFAULT NULL,
  `telOrMobNo` varchar(20) DEFAULT NULL,
  `emailId` varchar(50) DEFAULT NULL,
  `place` varchar(50) DEFAULT NULL,
  `date` varchar(50) DEFAULT NULL,
  `raValue` varchar(10) DEFAULT '0',
  `raTitle` varchar(10) DEFAULT NULL,
  `raLastName` varchar(50) DEFAULT NULL,
  `raFirstName` varchar(50) DEFAULT NULL,
  `raMiddleName` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pa_parent_details`
--

DROP TABLE IF EXISTS `pa_parent_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pa_parent_details` (
  `tid` int DEFAULT NULL,
  `token_number` varchar(50) DEFAULT NULL,
  `singleParent` varchar(10) DEFAULT '0',
  `fatherLastName` varchar(50) DEFAULT NULL,
  `fatherFirstName` varchar(50) DEFAULT NULL,
  `fatherMiddleName` varchar(50) DEFAULT NULL,
  `motherLastName` varchar(50) DEFAULT NULL,
  `motherFirstName` varchar(50) DEFAULT NULL,
  `motherMiddleName` varchar(50) DEFAULT NULL,
  `parentNamePrint` varchar(10) DEFAULT NULL,
  `reEnterFatherLastName` varchar(50) DEFAULT NULL,
  `reEnterFatherFirstName` varchar(50) DEFAULT NULL,
  `reEnterFatherMiddleName` varchar(50) DEFAULT NULL,
  `reEnterMotherLastName` varchar(50) DEFAULT NULL,
  `reEnterMotherFirstName` varchar(50) DEFAULT NULL,
  `reEnterMotherMiddleName` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_category_map`
--

DROP TABLE IF EXISTS `package_category_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_category_map` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int DEFAULT NULL,
  `dealid` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_category_master`
--

DROP TABLE IF EXISTS `package_category_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_category_master` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `caregory_description` varchar(100) DEFAULT ' ',
  `active` tinyint(1) DEFAULT '1',
  `domestic_international` char(1) DEFAULT 'D' COMMENT 'D=Domestic , I=International',
  `approved_flag` varchar(20) DEFAULT 'false',
  `approved_by` varchar(50) DEFAULT ' ',
  `approved_date` varchar(30) DEFAULT '2021-01-01 00:00:01',
  `modified_by` varchar(30) DEFAULT ' ',
  `modified_date` varchar(30) DEFAULT '2021-01-01 00:00:01',
  `sites` varchar(20) DEFAULT 'both',
  `category_title` varchar(500) DEFAULT ' ',
  `category_meta` varchar(500) DEFAULT ' ',
  `category_keyword` varchar(500) DEFAULT ' ',
  `advertise_in_group` tinyint(1) DEFAULT '0',
  `advertise` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `caregory_description` (`caregory_description`,`domestic_international`),
  UNIQUE KEY `caregory_description_2` (`caregory_description`,`domestic_international`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_category_request_data`
--

DROP TABLE IF EXISTS `package_category_request_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_category_request_data` (
  `id` int NOT NULL AUTO_INCREMENT,
  `request_id` varchar(45) NOT NULL,
  `name` varchar(45) NOT NULL,
  `mobile_no` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `no_of_adult` varchar(45) NOT NULL,
  `no_of_child` varchar(45) DEFAULT NULL,
  `no_of_infant` varchar(45) DEFAULT NULL,
  `package_price` int NOT NULL,
  `tour_period` varchar(45) NOT NULL,
  `prefered_hotel_category` varchar(45) NOT NULL,
  `nationality` varchar(45) NOT NULL,
  `passport` varchar(45) NOT NULL,
  `opt_for_air_travel` varchar(45) NOT NULL,
  `departure_date` varchar(45) NOT NULL,
  `any_remarks` varchar(450) DEFAULT NULL,
  `any_sightseeing_required` varchar(450) DEFAULT NULL,
  `active` int NOT NULL DEFAULT '1',
  `package_name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_features_master`
--

DROP TABLE IF EXISTS `package_features_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_features_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `description` varchar(50) DEFAULT NULL,
  `icon_img_name` varchar(50) DEFAULT NULL,
  `order_by` int DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_history`
--

DROP TABLE IF EXISTS `package_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dealid` varchar(20) NOT NULL,
  `username` varchar(30) NOT NULL DEFAULT ' ',
  `operation_type` varchar(50) NOT NULL DEFAULT ' ',
  `date_time` varchar(30) NOT NULL DEFAULT '2021-01-01 00:00:01',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_hotel_info`
--

DROP TABLE IF EXISTS `package_hotel_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_hotel_info` (
  `Info_id` int NOT NULL AUTO_INCREMENT,
  `deal_id` int DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL,
  `h_row` int DEFAULT NULL,
  `h_coloum` int DEFAULT NULL,
  `Tr_td_Count` int DEFAULT NULL,
  PRIMARY KEY (`Info_id`),
  UNIQUE KEY `Info_id` (`Info_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_hotel_info_detail`
--

DROP TABLE IF EXISTS `package_hotel_info_detail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_hotel_info_detail` (
  `Infodetail_id` int NOT NULL AUTO_INCREMENT,
  `Info_id` int DEFAULT NULL,
  `h_description` text,
  PRIMARY KEY (`Infodetail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_itinerary_subelement_master`
--

DROP TABLE IF EXISTS `package_itinerary_subelement_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_itinerary_subelement_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `dayindicator` int DEFAULT NULL,
  `heading` varchar(200) DEFAULT NULL,
  `description` text,
  `image` varchar(145) DEFAULT NULL,
  PRIMARY KEY (`uid`),
  KEY `dayindicator` (`dayindicator`)
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_itineraty_master`
--

DROP TABLE IF EXISTS `package_itineraty_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_itineraty_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `dealid` int DEFAULT NULL,
  `dayheading` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_master`
--

DROP TABLE IF EXISTS `package_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_master` (
  `dealid` int NOT NULL AUTO_INCREMENT,
  `packagename` varchar(200) DEFAULT NULL,
  `highlightoftour` text,
  `valid_from` varchar(30) DEFAULT '2021-01-01 00:00:01',
  `valid_to` varchar(30) DEFAULT '2021-01-01 00:00:01',
  `packagestartfrom` varchar(100) DEFAULT NULL,
  `packageendsat` varchar(100) DEFAULT NULL,
  `days` tinyint DEFAULT NULL,
  `nights` tinyint DEFAULT NULL,
  `createddate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `createdby` varchar(100) DEFAULT NULL,
  `priceonwards` double(15,2) DEFAULT '0.00',
  `cost_include` text,
  `cost_exclude` text,
  `tnc` text,
  `category_id_1` int DEFAULT '0',
  `imagename` varchar(255) DEFAULT NULL,
  `active` int DEFAULT '1',
  `ImpNotes` text,
  `package_title` text,
  `meta_description` text,
  `meta_keyword` text,
  `itenary_destinations` text,
  `main_includes` text,
  `other1_name` varchar(100) DEFAULT ' ',
  `other1_description` text,
  `other2_name` varchar(100) DEFAULT ' ',
  `other2_description` text,
  `approved_flag` varchar(20) DEFAULT 'false',
  `approved_by` varchar(50) DEFAULT ' ',
  `approved_date` varchar(30) DEFAULT '2021-01-01 00:00:01',
  `modified_by` varchar(50) DEFAULT ' ',
  `modified_date` varchar(20) DEFAULT '2021-01-01 00:00:01',
  `sites` varchar(10) DEFAULT 'both',
  `imageName1` varchar(255) DEFAULT ' ',
  `imageName2` varchar(255) DEFAULT NULL,
  `imageName3` varchar(255) DEFAULT NULL,
  `imageName4` varchar(255) DEFAULT NULL,
  `imageName5` varchar(255) DEFAULT NULL,
  `latitude` varchar(20) DEFAULT ' ',
  `longitude` varchar(20) DEFAULT ' ',
  `hot_deal` char(1) DEFAULT 'N',
  `package_features` varchar(100) DEFAULT '1,2,3,4',
  `commission` double(15,2) DEFAULT '0.00',
  `commission_b2c` double(15,2) DEFAULT '0.00',
  `currency` varchar(45) DEFAULT 'Rs',
  PRIMARY KEY (`dealid`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_tnc_highlight_content`
--

DROP TABLE IF EXISTS `package_tnc_highlight_content`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_tnc_highlight_content` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tnc_highlight_heading_id` int DEFAULT NULL,
  `content` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_tnc_highlight_heading`
--

DROP TABLE IF EXISTS `package_tnc_highlight_heading`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_tnc_highlight_heading` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dealid` int NOT NULL,
  `heading` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `package_users`
--

DROP TABLE IF EXISTS `package_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `package_users` (
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL DEFAULT ' ',
  `user_role` varchar(50) NOT NULL COMMENT 'SuperAdmin = superadmin, Entry - entry , Admin = admin',
  `user_department` varchar(50) NOT NULL COMMENT ' Admin - admin, Inbound  = inbound , OutBound = outbound',
  `EncPassword` varchar(500) NOT NULL DEFAULT ' ',
  PRIMARY KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `partner_contactus`
--

DROP TABLE IF EXISTS `partner_contactus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `partner_contactus` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partner_id` varchar(45) DEFAULT NULL,
  `reference_id` varchar(45) DEFAULT NULL,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `contact_number` varchar(45) DEFAULT NULL,
  `message` varchar(300) DEFAULT NULL,
  `created` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `partner_enquiry`
--

DROP TABLE IF EXISTS `partner_enquiry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `partner_enquiry` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partner_id` int DEFAULT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(150) DEFAULT NULL,
  `city_of_residence` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `contact_number` varchar(45) DEFAULT NULL,
  `current_occupation` varchar(100) DEFAULT NULL,
  `experiance_years` int DEFAULT NULL,
  `partner_type` varchar(100) DEFAULT NULL,
  `created` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `partner_site_address`
--

DROP TABLE IF EXISTS `partner_site_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `partner_site_address` (
  `partnerid` int DEFAULT NULL,
  `siteaddress` varchar(80) DEFAULT NULL,
  `uid` int NOT NULL AUTO_INCREMENT,
  `orderby` int DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `idx_site` (`siteaddress`),
  KEY `idx_partnerid` (`partnerid`)
) ENGINE=MyISAM AUTO_INCREMENT=26 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_gateway_bank_name`
--

DROP TABLE IF EXISTS `payment_gateway_bank_name`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_gateway_bank_name` (
  `id` int NOT NULL AUTO_INCREMENT,
  `method_id` varchar(45) DEFAULT NULL,
  `bank_name` varchar(100) DEFAULT NULL,
  `bank_code` varchar(45) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `charge` double(15,2) DEFAULT '0.00',
  `charge_type` char(1) DEFAULT 'A' COMMENT 'P = Percentage , A = Actual',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=194 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_gateway_charges`
--

DROP TABLE IF EXISTS `payment_gateway_charges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_gateway_charges` (
  `id` int NOT NULL AUTO_INCREMENT,
  `method_id` int DEFAULT NULL,
  `charge` decimal(5,2) DEFAULT NULL,
  `charge_type` enum('P','A') DEFAULT 'A',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_gateway_method`
--

DROP TABLE IF EXISTS `payment_gateway_method`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_gateway_method` (
  `id` int NOT NULL AUTO_INCREMENT,
  `method` varchar(45) NOT NULL,
  `method_label` varchar(45) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `selected` tinyint(1) NOT NULL DEFAULT '0',
  `order_by` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_gateway_request`
--

DROP TABLE IF EXISTS `payment_gateway_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_gateway_request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `pg_order_id` varchar(200) DEFAULT NULL,
  `pg_transaction_id` varchar(200) DEFAULT NULL,
  `order_timestamp` datetime DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `currency` varchar(10) DEFAULT NULL,
  `payment_status` varchar(50) DEFAULT NULL,
  `pg_response` varchar(1000) DEFAULT NULL,
  `payment_timestamp` datetime DEFAULT NULL,
  `payment_reason` varchar(50) DEFAULT NULL,
  `pg_name` varchar(45) DEFAULT NULL,
  `method` varchar(100) DEFAULT NULL,
  `refund_status` varchar(100) DEFAULT NULL,
  `amount_refunded` double DEFAULT NULL,
  `user_type` varchar(45) DEFAULT NULL,
  `pg_charge` double DEFAULT NULL,
  `txnid` varchar(20) DEFAULT ' ',
  `pg_request` varchar(1000) DEFAULT ' ',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1151 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_master_gateway_method_map`
--

DROP TABLE IF EXISTS `payment_master_gateway_method_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_master_gateway_method_map` (
  `id` int NOT NULL AUTO_INCREMENT,
  `master_method_id` varchar(45) DEFAULT NULL,
  `gateway_method_id` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_master_method`
--

DROP TABLE IF EXISTS `payment_master_method`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_master_method` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partner_id` int DEFAULT NULL,
  `service_id` int DEFAULT NULL,
  `method_label` varchar(45) DEFAULT NULL,
  `method` varchar(45) DEFAULT NULL,
  `order_by` int NOT NULL DEFAULT '0',
  `method_own_charge_handle` tinyint(1) NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `gst_rate` decimal(12,2) DEFAULT NULL,
  `selected` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pnr_request_web`
--

DROP TABLE IF EXISTS `pnr_request_web`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pnr_request_web` (
  `SESSION_ID` varchar(500) DEFAULT NULL,
  `REQ_OBJ` varchar(500) DEFAULT NULL,
  `query_date` varchar(500) DEFAULT NULL,
  `tid` varchar(500) DEFAULT NULL,
  `webservice` varchar(500) DEFAULT NULL,
  `STATUS` varchar(500) DEFAULT NULL,
  `RESENDPNRCOUNTER` varchar(45) DEFAULT NULL,
  `uid` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pnr_response_web`
--

DROP TABLE IF EXISTS `pnr_response_web`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pnr_response_web` (
  `RES_ID` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(50) DEFAULT NULL,
  `RES_OBJ` longtext,
  `STATUS` tinyint(1) NOT NULL DEFAULT '0',
  `query_date` datetime DEFAULT NULL,
  `webservice` varchar(20) DEFAULT 'abacus',
  PRIMARY KEY (`RES_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pnrrequest_web_cancel`
--

DROP TABLE IF EXISTS `pnrrequest_web_cancel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pnrrequest_web_cancel` (
  `REQ_ID` int NOT NULL AUTO_INCREMENT,
  `sessionId` varchar(50) DEFAULT ' ',
  `Tid` int DEFAULT NULL,
  `cancellationid` int DEFAULT '0',
  `Journey_Type` char(20) DEFAULT NULL,
  `airline` varchar(20) NOT NULL,
  `status` int DEFAULT NULL,
  `querydate` datetime DEFAULT NULL,
  `cancellationamount` double(15,2) DEFAULT '0.00',
  `refundamount` double(15,2) DEFAULT '0.00',
  `completedate` datetime DEFAULT NULL,
  `pnrnumber` varchar(20) DEFAULT ' ',
  `cancellationType` varchar(20) DEFAULT 'Query' COMMENT 'Query = get Cancellation Charges , Cancel=  Cancellation',
  PRIMARY KEY (`REQ_ID`)
) ENGINE=MyISAM AUTO_INCREMENT=201 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `popular_routes_master`
--

DROP TABLE IF EXISTS `popular_routes_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `popular_routes_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `origin` varchar(5) NOT NULL,
  `origin_city` varchar(100) DEFAULT ' ',
  `destination` varchar(5) DEFAULT ' ',
  `destination_city` varchar(100) DEFAULT ' ',
  `valid_from` varchar(20) DEFAULT ' ',
  `valid_to` varchar(20) DEFAULT ' ',
  `active_flag` char(1) DEFAULT 'Y' COMMENT 'Y = Active , N = Inactive',
  `class_of_booking` char(5) DEFAULT '',
  `originCountryCode` varchar(10) DEFAULT NULL,
  `destinationCountryCode` varchar(10) DEFAULT NULL,
  `imagePath` varchar(500) DEFAULT ' ',
  `travelDate` varchar(45) DEFAULT '',
  `priceStartFrom` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `price_request_web`
--

DROP TABLE IF EXISTS `price_request_web`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `price_request_web` (
  `REQ_ID` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(30) DEFAULT NULL,
  `REQ_OBJ` text,
  `STATUS` tinyint(1) DEFAULT '0',
  `query_date` datetime DEFAULT NULL,
  `webservices` varchar(20) DEFAULT 'abacus',
  `carrier` varchar(5) DEFAULT NULL,
  `origin` varchar(50) DEFAULT NULL,
  `destination` varchar(50) DEFAULT NULL,
  `farebasiscode` varchar(50) DEFAULT NULL,
  `travel_date` datetime DEFAULT NULL,
  `NoOfAdults` tinyint(1) DEFAULT NULL,
  `NoofChilds` tinyint(1) DEFAULT '0',
  `NoofInfant` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`REQ_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=313 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `price_response_web`
--

DROP TABLE IF EXISTS `price_response_web`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `price_response_web` (
  `RES_ID` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(50) DEFAULT NULL,
  `RES_OBJ` longtext,
  `STATUS` tinyint(1) NOT NULL DEFAULT '0',
  `indigoSessionId` varchar(1000) DEFAULT 'NA',
  `JourneySellKey` varchar(1000) DEFAULT 'NA',
  `FareSellKey` varchar(1000) DEFAULT 'NA',
  PRIMARY KEY (`RES_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=313 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `processlock`
--

DROP TABLE IF EXISTS `processlock`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `processlock` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `locked` tinyint(1) NOT NULL DEFAULT '0',
  `created_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `locked_on` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `unlocked_on` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `product_access_master`
--

DROP TABLE IF EXISTS `product_access_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_access_master` (
  `product_id` int NOT NULL,
  `agent_allowed` varchar(200) DEFAULT NULL,
  `partner_id_allowed` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_cancellation_charges`
--

DROP TABLE IF EXISTS `prtn_cancellation_charges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_cancellation_charges` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `discount_id` int DEFAULT '0',
  `partnerid` int NOT NULL,
  `carrier` varchar(50) NOT NULL DEFAULT ' ',
  `cancellation_type` varchar(20) DEFAULT 'F' COMMENT 'F=Fixed,P=Percent',
  `cancellation_charges` int DEFAULT '0',
  `max_baseprice` int DEFAULT '0',
  `cancellation_typeon` varchar(20) DEFAULT 'B',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `created_datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `supplier` varchar(100) DEFAULT 'All',
  `fareType` varchar(100) DEFAULT 'Normal',
  `reschedule_charges` int DEFAULT '0',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=1227 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_client_commission_mst_bus`
--

DROP TABLE IF EXISTS `prtn_client_commission_mst_bus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_client_commission_mst_bus` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `P_Discount` double(15,3) NOT NULL DEFAULT '0.000',
  `A_Discount` int NOT NULL DEFAULT '0',
  `partner_id` int DEFAULT '0',
  `statusFlag` char(1) DEFAULT 'E',
  `dataTimeModification` datetime DEFAULT NULL,
  `A_Amount` int DEFAULT '0',
  `Start_Date` datetime DEFAULT NULL,
  `End_Date` datetime DEFAULT NULL,
  `g_id` int DEFAULT '0',
  `V_Commission` double(15,2) DEFAULT '0.00',
  `supplier_id` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_client_commission_mst_new`
--

DROP TABLE IF EXISTS `prtn_client_commission_mst_new`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_client_commission_mst_new` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Client_Id` varchar(20) NOT NULL,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `FlightNo` int DEFAULT NULL,
  `Flightno_From` int DEFAULT '0',
  `Flightno_To` int DEFAULT '0',
  `Class` varchar(100) DEFAULT NULL,
  `Commission_On` char(1) DEFAULT 'B' COMMENT 'B=On Basefare , G =On Grossfare , A=Actual',
  `P_Commission` double(15,3) DEFAULT '0.000',
  `p_commission_basic` double(15,3) NOT NULL DEFAULT '0.000',
  `p_commission_gross` double(15,3) NOT NULL DEFAULT '0.000',
  `A_Commission` double(15,3) DEFAULT '0.000',
  `A_Amount` int DEFAULT NULL,
  `Valid_From` datetime DEFAULT NULL,
  `Valid_To` datetime DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Trans_Type` char(1) DEFAULT '1',
  `commission_on_transcharge` double(15,3) DEFAULT '0.000',
  `domestic_international_flag` char(1) NOT NULL DEFAULT 'D' COMMENT 'it shows domestic or international',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `g_id` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `Client_Id` (`Client_Id`,`domestic_international_flag`,`Carrier`,`FlightNo`,`Valid_From`,`Valid_To`)
) ENGINE=MyISAM AUTO_INCREMENT=54 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_client_commission_mst_new_codeshare`
--

DROP TABLE IF EXISTS `prtn_client_commission_mst_new_codeshare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_client_commission_mst_new_codeshare` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Client_Id` varchar(20) NOT NULL,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` varchar(20) DEFAULT NULL,
  `Destination` char(5) DEFAULT NULL,
  `Carrier` char(5) DEFAULT NULL,
  `FlightNo` int DEFAULT NULL,
  `Flightno_From` int DEFAULT '0',
  `Flightno_To` int DEFAULT '0',
  `Class` varchar(100) DEFAULT NULL,
  `Commission_On` char(1) DEFAULT 'B' COMMENT 'B=On Basefare , G =On Grossfare , A=Actual',
  `P_Commission` double(15,3) DEFAULT '0.000',
  `p_commission_basic` double(15,3) NOT NULL DEFAULT '0.000',
  `p_commission_gross` double(15,3) NOT NULL DEFAULT '0.000',
  `A_Commission` double(15,3) DEFAULT '0.000',
  `A_Amount` int DEFAULT NULL,
  `Valid_From` datetime DEFAULT NULL,
  `Valid_To` datetime DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Trans_Type` char(1) DEFAULT '1',
  `commission_on_transcharge` double(15,3) DEFAULT '0.000',
  `domestic_international_flag` char(1) NOT NULL DEFAULT 'D' COMMENT 'it shows domestic or international',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `g_id` int DEFAULT '0',
  `p_commission_basic_codeshare` double(15,3) DEFAULT '0.000',
  `p_commission_gross_codeshare` double(15,3) DEFAULT '0.000',
  `A_Commission_codeshare` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_client_ip_mst`
--

DROP TABLE IF EXISTS `prtn_client_ip_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_client_ip_mst` (
  `id` int NOT NULL AUTO_INCREMENT,
  `client_id` varchar(20) DEFAULT NULL,
  `client_ipaddress` text,
  `User_ID` varchar(20) DEFAULT ' ',
  `dailyHitCount` int DEFAULT '0',
  `website_address` varchar(255) DEFAULT ' ',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`User_ID`(10))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_client_mst`
--

DROP TABLE IF EXISTS `prtn_client_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_client_mst` (
  `client_id` varchar(20) NOT NULL DEFAULT ' ',
  `client_name` varchar(100) NOT NULL DEFAULT ' ',
  `client_password` varchar(50) NOT NULL,
  `servicegiven` varchar(20) DEFAULT 'whitelabel',
  `booking_emails` text,
  `email_header` text,
  `email_footer` text,
  `email_footer1` text,
  `smtp_address` varchar(50) DEFAULT ' ',
  `sender_email_id` varchar(50) DEFAULT ' ',
  `sender_email_password` varchar(50) DEFAULT ' ',
  `eticket_lcc_htmlfilename` varchar(50) DEFAULT ' ',
  `eticket_gds_htmlfilenane` varchar(50) DEFAULT ' ',
  `ticket_logo` varchar(20) DEFAULT ' ',
  `psa_module` char(1) DEFAULT 'N',
  `wl_partnerid` varchar(20) DEFAULT ' ',
  `partner_siteaddress` varchar(50) DEFAULT 'NA',
  `account_code` varchar(20) DEFAULT ' ',
  `new_header` varchar(300) DEFAULT NULL,
  `new_footer` varchar(300) DEFAULT NULL,
  `loginheader` varchar(300) DEFAULT NULL,
  `newhomepage` varchar(300) DEFAULT NULL,
  `newhomepage1` varchar(300) DEFAULT NULL,
  `subheader_show` char(1) DEFAULT 'Y',
  `own_partner` char(1) DEFAULT 'N',
  `virtual_management` char(1) DEFAULT 'N',
  `First_Name` varchar(150) DEFAULT ' ',
  `Last_Name` varchar(150) DEFAULT ' ',
  `Address` varchar(900) DEFAULT NULL,
  `CityName` varchar(100) DEFAULT ' ',
  `StateName` varchar(100) DEFAULT ' ',
  `CountryName` varchar(50) DEFAULT ' ',
  `Pin_code` varchar(10) DEFAULT ' ',
  `Mobile_Number` varchar(20) DEFAULT ' ',
  `LandLine_Number` varchar(20) DEFAULT ' ',
  `email` varchar(150) DEFAULT ' ',
  `TDS_Charge_flag` char(1) DEFAULT 'Y',
  `sales_representative_id` varchar(50) DEFAULT '-1',
  `commission_group_id` int DEFAULT '0',
  `partnername` varchar(50) DEFAULT ' ',
  `agent_desc` varchar(20) DEFAULT 'Agents',
  `payment_gateway_name` varchar(30) DEFAULT 'TravelPartnerLive.com',
  `partner_cs_number` varchar(20) DEFAULT ' ',
  `site_title` varchar(250) DEFAULT ' ',
  `client_display_name` varchar(50) DEFAULT NULL,
  `zonal_id` int DEFAULT '0',
  `master_user_id` int DEFAULT '0',
  `TDS` double(15,3) DEFAULT '10.000',
  `pan_proof` varchar(300) DEFAULT NULL,
  `distributor_module` char(1) DEFAULT 'N',
  `gst_charge` double(15,2) DEFAULT '0.00',
  `send_booking_sms` varchar(200) DEFAULT NULL,
  `send_booking_email` varchar(200) DEFAULT NULL,
  `Stax_Charge_flag` int DEFAULT NULL,
  `client_ipaddress` varchar(20) DEFAULT NULL,
  `smtp_port` varchar(45) DEFAULT NULL,
  `description` text,
  `keywords` text,
  `additional_tax` char(1) DEFAULT NULL,
  `credit_allowed` char(1) DEFAULT 'N',
  PRIMARY KEY (`client_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_convenience_mst`
--

DROP TABLE IF EXISTS `prtn_convenience_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_convenience_mst` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partner_id` int DEFAULT NULL,
  `user_id` int DEFAULT '0',
  `convenience_actual` int DEFAULT '0',
  `convenience_percentage` tinyint DEFAULT '0',
  `service_type` varchar(20) DEFAULT ' ' COMMENT 'D = Domestic Flight , I = International Flights , H = Domestic Hotel , IH = International Hotel , B = Bus , M = Mobile Recharge',
  `convenience_actual_return` int DEFAULT '0',
  `convenience_percentage_return` tinyint DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_octax_master`
--

DROP TABLE IF EXISTS `prtn_octax_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_octax_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partnerid` varchar(20) NOT NULL,
  `carrier` varchar(10) NOT NULL,
  `valid_from` datetime NOT NULL,
  `valid_to` datetime NOT NULL,
  `oc_tax` int DEFAULT '0',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `order_by` int DEFAULT '0',
  `octaxon` char(1) DEFAULT 'A' COMMENT 'A = Actual , P = Percentage',
  `octax` double(15,2) DEFAULT '0.00',
  `supplier` varchar(50) DEFAULT 'All',
  `fareType` varchar(100) DEFAULT 'All',
  `user_id` int DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_carrier_flag` (`carrier`,`domestic_international_flag`),
  KEY `idx_flag` (`domestic_international_flag`)
) ENGINE=InnoDB AUTO_INCREMENT=19494 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_octax_master_sectorwise`
--

DROP TABLE IF EXISTS `prtn_octax_master_sectorwise`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_octax_master_sectorwise` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partnerid` varchar(20) NOT NULL,
  `user_id` int DEFAULT '0',
  `carrier` varchar(10) NOT NULL,
  `origin` varchar(10) DEFAULT '',
  `destination` varchar(10) DEFAULT '',
  `flightno` varchar(10) DEFAULT '0',
  `valid_from` varchar(20) NOT NULL,
  `valid_to` varchar(20) NOT NULL,
  `oc_tax` int DEFAULT '0',
  `order_by` int DEFAULT '0',
  `octax` double(15,2) DEFAULT '0.00',
  `supplier` varchar(50) DEFAULT 'All',
  `fareType` varchar(100) DEFAULT 'All',
  PRIMARY KEY (`id`),
  KEY `idx_carrier_flag` (`carrier`,`origin`,`destination`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_payment_configuration`
--

DROP TABLE IF EXISTS `prtn_payment_configuration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_payment_configuration` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partnerid` int DEFAULT NULL,
  `payment_mode` varchar(20) DEFAULT NULL,
  `merchantid` varchar(100) DEFAULT NULL,
  `client_id` varchar(100) DEFAULT NULL,
  `SecretKey` varchar(100) DEFAULT ' ',
  `AccessKey` varchar(50) DEFAULT ' ',
  `CheckoutPageURL` varchar(500) DEFAULT ' ',
  `merchant_password` varchar(100) DEFAULT ' ',
  `cash_credit` char(2) DEFAULT 'CA' COMMENT 'CA - Cash , CR = Credit',
  `payment_url` varchar(500) DEFAULT ' ',
  `refund_url` varchar(500) DEFAULT ' ',
  `balance_url` varchar(500) DEFAULT ' ',
  `gettransaction_url` varchar(500) DEFAULT ' ',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_paymentmode_mst`
--

DROP TABLE IF EXISTS `prtn_paymentmode_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_paymentmode_mst` (
  `id` int NOT NULL AUTO_INCREMENT,
  `payment_mode` varchar(20) DEFAULT ' ',
  `payment_value` varchar(20) DEFAULT ' ',
  `payment_mode_description` varchar(20) DEFAULT ' ',
  `account_code` varchar(20) DEFAULT 'NOACCOUNT',
  `transaction_fees_on` char(1) DEFAULT 'A' COMMENT 'P = Percentage A= Actual',
  `tranaction_fees_value` double(15,3) DEFAULT '0.000',
  `partnerid` varchar(20) DEFAULT NULL,
  `image_path` varchar(50) DEFAULT ' ',
  `separate_settings` char(1) DEFAULT 'N',
  `payment_mode_id` int DEFAULT '0',
  `serviceid` tinyint DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_paymentmode_mst_backup`
--

DROP TABLE IF EXISTS `prtn_paymentmode_mst_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_paymentmode_mst_backup` (
  `id` int NOT NULL AUTO_INCREMENT,
  `payment_mode` varchar(20) DEFAULT ' ',
  `payment_value` varchar(20) DEFAULT ' ',
  `payment_mode_description` varchar(20) DEFAULT ' ',
  `account_code` varchar(20) DEFAULT 'NOACCOUNT',
  `transaction_fees_on` char(1) DEFAULT 'A' COMMENT 'P = Percentage A= Actual',
  `tranaction_fees_value` double(15,3) DEFAULT '0.000',
  `partnerid` varchar(20) DEFAULT NULL,
  `image_path` varchar(50) DEFAULT ' ',
  `separate_settings` char(1) DEFAULT 'N',
  `payment_mode_id` int DEFAULT '0',
  `serviceid` tinyint DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6907 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_service`
--

DROP TABLE IF EXISTS `prtn_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_service` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_name` varchar(20) DEFAULT NULL,
  `service_desc` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `is_instant_disabled` tinyint(1) NOT NULL DEFAULT '1',
  `instant_disable_message` varchar(256) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=26 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_services_mst`
--

DROP TABLE IF EXISTS `prtn_services_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_services_mst` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partner_id` int DEFAULT NULL,
  `service_avail` varchar(30) DEFAULT NULL,
  `service_option` varchar(30) DEFAULT NULL,
  `display_order` tinyint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_partner` (`partner_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3403 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_topup_mst`
--

DROP TABLE IF EXISTS `prtn_topup_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_topup_mst` (
  `sno` int NOT NULL AUTO_INCREMENT,
  `partnerid` varchar(20) DEFAULT NULL,
  `payment_uid` int DEFAULT NULL,
  `denomination` int DEFAULT '0',
  `scharge_p` double(15,2) DEFAULT NULL,
  `scharge_act` int DEFAULT NULL,
  `incentive_scharge_p` double(15,2) DEFAULT '0.00',
  `incentive_scharge_act` int DEFAULT '0',
  `bank_charges` double(15,2) DEFAULT '0.00',
  `bank_charges_act_per` char(1) DEFAULT 'P',
  `dmt_nondmt` char(10) DEFAULT 'NonDMT' COMMENT 'NonDMT , DMT',
  PRIMARY KEY (`sno`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_transaction_fee_master`
--

DROP TABLE IF EXISTS `prtn_transaction_fee_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_transaction_fee_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `partnerid` int DEFAULT NULL,
  `user_id` int DEFAULT '0',
  `transaction_in_percentage` char(11) DEFAULT '0',
  `transaction_in_actual` char(11) DEFAULT '0',
  `transaction_fees` char(1) DEFAULT 'N',
  `carrier` char(5) DEFAULT '',
  `orderby` tinyint DEFAULT '0',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `transaction_fees_in_percentage` double(5,2) DEFAULT '0.00',
  `class` varchar(100) DEFAULT 'Normal' COMMENT 'Normal,Coupon',
  `transaction_in_percent` double(7,3) DEFAULT '0.000',
  `supplier` varchar(50) DEFAULT 'All',
  `faretype_display_name` varchar(100) DEFAULT 'Normal',
  PRIMARY KEY (`uid`),
  KEY `idx_user` (`user_id`,`carrier`,`domestic_international_flag`)
) ENGINE=MyISAM AUTO_INCREMENT=2542 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `query_master_cs`
--

DROP TABLE IF EXISTS `query_master_cs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `query_master_cs` (
  `Qid` int unsigned NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  PRIMARY KEY (`Qid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `query_remark`
--

DROP TABLE IF EXISTS `query_remark`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `query_remark` (
  `Qid` int DEFAULT NULL,
  `CS_ID` int DEFAULT NULL,
  `R_Date` datetime DEFAULT NULL,
  `remark` varchar(200) DEFAULT NULL,
  `uid` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `recharge_transaction_helper`
--

DROP TABLE IF EXISTS `recharge_transaction_helper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `recharge_transaction_helper` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(45) DEFAULT NULL,
  `operator` varchar(45) DEFAULT NULL,
  `reference_no` int DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `status_code` int DEFAULT NULL,
  `ack_no` varchar(200) DEFAULT NULL,
  `commission` decimal(12,2) DEFAULT '0.00',
  `agent_charge` decimal(12,2) DEFAULT '0.00',
  `distributor_charge` decimal(12,2) DEFAULT '0.00',
  `company_charge` decimal(12,2) DEFAULT '0.00',
  `supplier_charge` decimal(12,2) DEFAULT '0.00',
  `supplier_commission` decimal(12,2) DEFAULT NULL,
  `tid_ref` int DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated` datetime DEFAULT NULL,
  `update_count` int DEFAULT NULL,
  `update_ip_address` varchar(45) DEFAULT NULL,
  `optional` varchar(200) DEFAULT NULL,
  `agent_tds` decimal(12,2) DEFAULT '0.00',
  `distributor_tds` decimal(12,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2040 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `superdestributorchild`
--

DROP TABLE IF EXISTS `superdestributorchild`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `superdestributorchild` (
  `dsId` int NOT NULL AUTO_INCREMENT,
  `sdId` int DEFAULT NULL,
  `dsName` varchar(100) DEFAULT NULL,
  `dsEmail` varchar(200) DEFAULT NULL,
  `dsPassword` varchar(100) DEFAULT NULL,
  `dsPasswordActual` varchar(100) DEFAULT NULL,
  `dsPartnerID` varchar(20) DEFAULT NULL,
  `dsAdminId` int DEFAULT NULL,
  `dsCreatedDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `dsActive` char(1) DEFAULT 'Y' COMMENT 'Y = Active , N = InActive',
  `topCashLimit` double(15,2) DEFAULT '0.00',
  `credit_time` int DEFAULT '1',
  `dmt_group_id` char(2) DEFAULT 'S' COMMENT 'P-Platinum , G-Gold , S-Silver',
  `aeps_group_id` varchar(40) DEFAULT '0,0,0' COMMENT 'platinum,gold,silver',
  PRIMARY KEY (`dsId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `superdestributormaster`
--

DROP TABLE IF EXISTS `superdestributormaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `superdestributormaster` (
  `sdid` int NOT NULL AUTO_INCREMENT,
  `sdName` varchar(100) DEFAULT NULL,
  `sdEmail` varchar(200) DEFAULT ' ',
  `sdPassword` varchar(100) DEFAULT NULL,
  `sdPasswordActual` varchar(100) DEFAULT NULL,
  `sdCreatedAt` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sdActive` char(1) DEFAULT 'Y' COMMENT 'Y = Active , N = Inactive',
  `sdTravlogyId` int DEFAULT '0',
  `logo` varchar(200) DEFAULT ' ',
  `partner_site_address` varchar(255) DEFAULT ' ',
  `new_header` text,
  `new_footer` text,
  `distributor_module` char(1) DEFAULT 'N',
  `virtual_flag` char(1) DEFAULT 'N',
  `show_travlogy_details_mysccount` char(1) DEFAULT 'Y',
  `utility_markups` varchar(30) DEFAULT '16,17,18',
  `revoke_all_entries` char(1) DEFAULT 'N' COMMENT 'Y = Yes , N = No',
  PRIMARY KEY (`sdid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplier`
--

DROP TABLE IF EXISTS `supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `supplier_name` varchar(150) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplier_service_category`
--

DROP TABLE IF EXISTS `supplier_service_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_service_category` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `category_name` varchar(45) DEFAULT NULL,
  `category_code` varchar(45) DEFAULT NULL,
  `icon` varchar(45) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplier_service_category_map`
--

DROP TABLE IF EXISTS `supplier_service_category_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_service_category_map` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_id` int unsigned NOT NULL,
  `category_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `supplier_service_category_map_category_id_idx` (`category_id`),
  CONSTRAINT `supplier_service_category_map_category_id` FOREIGN KEY (`category_id`) REFERENCES `supplier_service_category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplier_service_category_slab`
--

DROP TABLE IF EXISTS `supplier_service_category_slab`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_service_category_slab` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `minimum` int DEFAULT NULL,
  `maximum` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplier_service_category_slab_map`
--

DROP TABLE IF EXISTS `supplier_service_category_slab_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_service_category_slab_map` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int DEFAULT NULL,
  `sub_category_id` int DEFAULT NULL,
  `slab_id` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplier_service_category_sub_category_map`
--

DROP TABLE IF EXISTS `supplier_service_category_sub_category_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_service_category_sub_category_map` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int unsigned NOT NULL,
  `sub_category_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `supplier_category_sub_category_map_category_id_idx` (`category_id`),
  KEY `supplier_category_sub_category_map_sub_category_id_fk_idx` (`sub_category_id`),
  CONSTRAINT `supplier_category_sub_category_map_category_id_fk` FOREIGN KEY (`category_id`) REFERENCES `supplier_service_category` (`id`),
  CONSTRAINT `supplier_category_sub_category_map_sub_category_id_fk` FOREIGN KEY (`sub_category_id`) REFERENCES `supplier_service_sub_category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplier_service_map`
--

DROP TABLE IF EXISTS `supplier_service_map`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_service_map` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `supplier_id` int unsigned NOT NULL,
  `service_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `supplier_service_map_supplier_id_fk_idx` (`supplier_id`),
  KEY `supplier_service_map_service_id_idx` (`service_id`),
  CONSTRAINT `supplier_service_map_supplier_id_fk` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplier_service_master`
--

DROP TABLE IF EXISTS `supplier_service_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_service_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_id` int DEFAULT NULL,
  `supplier_id` int DEFAULT NULL,
  `supplier_enabled` tinyint(1) DEFAULT '0',
  `data_source_dev` varchar(45) DEFAULT 'API',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `supplier_service_sub_category`
--

DROP TABLE IF EXISTS `supplier_service_sub_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier_service_sub_category` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sub_category_name` varchar(45) DEFAULT NULL,
  `sub_category_code` varchar(45) DEFAULT NULL,
  `icon` varchar(45) DEFAULT NULL,
  `sub_category_description` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=90 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbo_session_master`
--

DROP TABLE IF EXISTS `tbo_session_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbo_session_master` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `tokenid` varchar(1000) DEFAULT NULL,
  `MemberId` varchar(20) DEFAULT ' ',
  `AgencyId` varchar(20) DEFAULT ' ',
  `webservice` varchar(20) DEFAULT 'Normal',
  `valid_till` varchar(20) DEFAULT ' ',
  `active` char(1) DEFAULT 'N',
  `auth_response` text,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=1913 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tds_file_master`
--

DROP TABLE IF EXISTS `tds_file_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tds_file_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `qid` int NOT NULL,
  `filename` text,
  `pannumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tds_quarter_master`
--

DROP TABLE IF EXISTS `tds_quarter_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tds_quarter_master` (
  `qid` int NOT NULL AUTO_INCREMENT,
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `Description` text,
  `tds_file_url` text NOT NULL,
  PRIMARY KEY (`qid`),
  UNIQUE KEY `qid` (`qid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `transaction_refrenceno_generator`
--

DROP TABLE IF EXISTS `transaction_refrenceno_generator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaction_refrenceno_generator` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `value` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `value_UNIQUE` (`value`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `travlogy_partner`
--

DROP TABLE IF EXISTS `travlogy_partner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `travlogy_partner` (
  `discount_id` int NOT NULL DEFAULT '0',
  `description` varchar(100) NOT NULL,
  `discount_type` varchar(20) NOT NULL DEFAULT 'N' COMMENT 'for psa ''Y''',
  `partner_id` int DEFAULT '0',
  `partnerid` int DEFAULT '0',
  `variable_commission_retain` double(15,2) DEFAULT '0.00',
  `user_class` varchar(50) NOT NULL,
  `variable_commission_retain_bus` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`discount_id`),
  UNIQUE KEY `user_class_UNIQUE` (`user_class`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_cancellation_master`
--

DROP TABLE IF EXISTS `trn_air_cancellation_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_cancellation_master` (
  `can_id` int NOT NULL AUTO_INCREMENT,
  `tid` int NOT NULL,
  `can_req_datetime` datetime DEFAULT NULL,
  `can_req_remark` text,
  `can_req_by` varchar(50) DEFAULT NULL,
  `can_status` varchar(20) DEFAULT 'Pending',
  `can_remark` text,
  `can_by` varchar(50) DEFAULT NULL,
  `can_datetime` datetime DEFAULT NULL,
  `refund_status` varchar(20) NOT NULL DEFAULT 'pending',
  `refund_datetime` datetime DEFAULT NULL,
  `refund_remark` text,
  `refund_by` varchar(50) DEFAULT NULL,
  `cancel_charges` int NOT NULL DEFAULT '0',
  `refund_amount` double(15,2) NOT NULL DEFAULT '0.00',
  `commission_recalled` double(15,2) NOT NULL DEFAULT '0.00',
  `final_refund_amount` double(15,2) NOT NULL DEFAULT '0.00',
  `dr_num` varchar(20) DEFAULT ' ',
  `request_ipaddress` varchar(20) DEFAULT ' ',
  `dz_number` varchar(20) DEFAULT ' ',
  `Travlogy_cancellation_charge` double(15,2) DEFAULT '0.00',
  `Airline_cancellation_charge` double(15,2) DEFAULT '0.00',
  `Travlogy_hidden_charge` double(15,3) DEFAULT '0.000',
  `Tds_reversed` double(15,2) DEFAULT '0.00',
  `Ecess_reversed` double(15,2) DEFAULT '0.00',
  `HEcess_reversed` double(15,2) DEFAULT '0.00',
  `Stax_reversed` double(15,2) DEFAULT '0.00',
  `Auto_refund_flag` char(1) DEFAULT 'Y',
  `journey_type` char(1) DEFAULT 'O',
  `discount_recalled` double(15,2) DEFAULT '0.00',
  `partner_refund` char(1) DEFAULT 'N',
  `partner_cancellation_charges` double(15,2) DEFAULT '0.00',
  `supplier_unique_id` int NOT NULL DEFAULT '0',
  `gst_reversed` double(15,2) DEFAULT '0.00',
  `gstOnCommissionRecalled` double(15,2) DEFAULT '0.00',
  `tdsOnCommissionRecalled` double(15,2) DEFAULT '0.00',
  `markupRecalled` double(15,2) DEFAULT '0.00',
  `gstOnMarkupRecalled` double(15,2) DEFAULT '0.00',
  `tdsOnMarkupRecalled` double(15,2) DEFAULT '0.00',
  `cancellation_type` tinyint DEFAULT '3' COMMENT 'NoShow = 1, FlightCancelled = 2, Others = 3',
  PRIMARY KEY (`can_id`),
  KEY `can_status` (`can_status`,`can_datetime`),
  KEY `tid` (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_cancellation_master_details`
--

DROP TABLE IF EXISTS `trn_air_cancellation_master_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_cancellation_master_details` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `canid` int DEFAULT NULL,
  `response_status` varchar(20) DEFAULT ' ',
  `response_string` varchar(2000) DEFAULT ' ',
  `created_datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `close_status` char(1) DEFAULT 'N',
  `last_execute_datetime` varchar(20) DEFAULT ' ',
  `ChangeRequestId` varchar(20) DEFAULT ' ',
  `Status` char(20) DEFAULT '',
  `Remarks` varchar(500) DEFAULT ' ',
  `bookingid` int DEFAULT '0',
  `close_datetime` varchar(20) DEFAULT ' ',
  `request_status` char(1) DEFAULT '0',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_cancellation_master_details_status`
--

DROP TABLE IF EXISTS `trn_air_cancellation_master_details_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_cancellation_master_details_status` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `canid` int DEFAULT NULL,
  `cancellation_uid` int DEFAULT NULL,
  `request_string` varchar(500) DEFAULT NULL,
  `created_datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ResponseStatus` varchar(20) DEFAULT ' ',
  `TraceId` varchar(200) DEFAULT NULL,
  `ChangeRequestId` int DEFAULT '0',
  `TicketId` varchar(200) DEFAULT NULL,
  `RefundedAmount` double(15,2) DEFAULT '0.00',
  `CancellationCharge` double(15,2) DEFAULT '0.00',
  `ServiceTaxOnRAF` double(15,2) DEFAULT '0.00',
  `ChangeRequestStatus` char(1) DEFAULT '0',
  `ChangeRequestStatus_desc` varchar(30) DEFAULT ' ',
  `SwachhBharatCess` double(15,2) DEFAULT '0.00',
  `CreditNoteNo` varchar(50) DEFAULT ' ',
  `KrishiKalyanCess` double(15,2) DEFAULT '0.00',
  `CreditNoteCreatedOn` varchar(20) DEFAULT ' ',
  `response_string` varchar(2000) DEFAULT ' ',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_fare_dtls`
--

DROP TABLE IF EXISTS `trn_air_fare_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_fare_dtls` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `Type_of_Fare` enum('O','R') DEFAULT NULL COMMENT 'O --one way , R -Return',
  `TravlogyAdultBaseFare` double(11,2) DEFAULT NULL,
  `TravlogyChildBaseFare` double(11,2) DEFAULT NULL,
  `TravlogyInfantBaseFare` double(11,2) DEFAULT NULL,
  `ActualAdultBaseFare` double(11,2) DEFAULT '0.00',
  `ActualChildBaseFare` double(15,3) DEFAULT '0.000',
  `ActualInfantBaseFare` double(15,3) DEFAULT '0.000',
  `ActualTotalTax1` double(15,3) DEFAULT '0.000',
  `ActualTotalTax2` double(15,3) DEFAULT '0.000',
  `Currency_Code` varchar(5) DEFAULT 'Rs',
  `corp_disc` double(15,3) DEFAULT '0.000',
  `transaction_charges` double(15,2) DEFAULT '0.00',
  `service_tax` double(15,2) DEFAULT '0.00',
  `service_charges` double(15,2) DEFAULT '0.00',
  `travlogy_commission` double(15,3) DEFAULT '0.000',
  `markup` double(15,3) DEFAULT '0.000',
  `show_discount` double(15,3) DEFAULT '0.000',
  `adultAirportTax` double(15,3) DEFAULT '0.000',
  `childAirportTax` double(15,3) DEFAULT '0.000',
  `infantAirportTax` double(15,3) DEFAULT '0.000',
  `adult_yq` double(15,3) DEFAULT '0.000',
  `adult_wo` double(15,3) DEFAULT '0.000',
  `adult_other` double(15,3) DEFAULT '0.000',
  `child_yq` double(15,3) DEFAULT '0.000',
  `child_wo` double(15,3) DEFAULT '0.000',
  `child_other` double(15,3) DEFAULT '0.000',
  `infant_yq` double(15,3) DEFAULT '0.000',
  `infant_wo` double(15,3) DEFAULT '0.000',
  `infant_other` double(15,3) DEFAULT '0.000',
  `adult_commission` double(15,3) DEFAULT '0.000',
  `child_commission` double(15,3) DEFAULT '0.000',
  `infant_commission` double(15,3) DEFAULT '0.000',
  `octax` double(15,3) DEFAULT '0.000',
  `octax_child` double(15,3) DEFAULT '0.000',
  `commission_on_scharge` double(15,3) DEFAULT '0.000',
  `TDS` double(15,2) DEFAULT '0.00',
  `ECESS` double(15,2) DEFAULT '0.00',
  `HECESS` double(15,2) DEFAULT '0.00',
  `least_fare_day` varchar(80) DEFAULT NULL,
  `actual_travlogy_commission` double(15,2) DEFAULT NULL,
  `lowest_fare_day` varchar(50) DEFAULT NULL,
  `reason` varchar(60) DEFAULT NULL,
  `service_tax_ecess` double(15,3) DEFAULT '0.000',
  `service_tax_hecess` double(15,3) DEFAULT '0.000',
  `supplier_unique_id` int DEFAULT '0',
  `Supplier_PLB` double(15,2) DEFAULT '0.00',
  `Supplier_IATA` double(15,2) DEFAULT '0.00',
  `k3_adt` double(6,2) NOT NULL DEFAULT '0.00',
  `k3_chd` double(6,2) NOT NULL DEFAULT '0.00',
  `k3_inf` double(7,2) NOT NULL DEFAULT '0.00',
  `gst_type` varchar(20) DEFAULT 'NA/NA',
  `gst_on_corp_disc` double(15,2) DEFAULT '0.00',
  `Tr_Hotel` int DEFAULT NULL,
  `gst_on_scharge` double(15,2) DEFAULT NULL,
  `tds_on_scharge` double(15,2) DEFAULT NULL,
  `dsa_commission` double(15,2) DEFAULT NULL,
  `gst_on_dsa_commission` double(15,2) DEFAULT NULL,
  `tds_on_dsa_commission` double(15,2) DEFAULT NULL,
  `adult_farediff` double(15,2) DEFAULT '0.00',
  `child_farediff` double(15,2) DEFAULT '0.00',
  `infant_farediff` double(15,2) DEFAULT '0.00',
  `published_fare` double(15,2) DEFAULT '0.00',
  `offered_fare` double(15,2) DEFAULT '0.00',
  `meal_charges` double(15,2) DEFAULT '0.00',
  `baggage_charges` double(15,2) DEFAULT '0.00',
  `seat_charges` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`UID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_fare_dtls_additional`
--

DROP TABLE IF EXISTS `trn_air_fare_dtls_additional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_fare_dtls_additional` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `charge_type` varchar(20) DEFAULT 'NA' COMMENT 'Meal , Baggage , Seat , FareDifference',
  `created_datetime` varchar(20) DEFAULT ' ',
  `created_by` varchar(50) DEFAULT ' ',
  `total_fare` double(15,2) DEFAULT '0.00',
  `charge_flag` char(1) DEFAULT 'N',
  `charge_by` varchar(50) DEFAULT ' ',
  `charge_at` varchar(20) DEFAULT ' ',
  `charge_ledger_id` int DEFAULT '0',
  `uniquestring` varchar(20) DEFAULT ' ',
  `type_of_fare` char(1) DEFAULT 'O' COMMENT 'O = Onward , R = Return',
  `authorize_by` varchar(50) DEFAULT ' ',
  `authorize_at` varchar(20) DEFAULT ' ',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_fare_dtls_additional_child`
--

DROP TABLE IF EXISTS `trn_air_fare_dtls_additional_child`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_fare_dtls_additional_child` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `additional_uid` int DEFAULT NULL,
  `flight_uid` int DEFAULT '0',
  `passenger_uid` int DEFAULT '0',
  `sector` varchar(20) DEFAULT ' ',
  `meal_baggage_code` varchar(20) DEFAULT ' ',
  `description` varchar(20) DEFAULT NULL,
  `adult_charge` double(15,2) DEFAULT '0.00',
  `child_charge` double(15,2) DEFAULT '0.00',
  `infant_charge` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_fare_supplier`
--

DROP TABLE IF EXISTS `trn_air_fare_supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_fare_supplier` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `Type_of_Fare` varchar(1) DEFAULT NULL,
  `TravlogyAdultBaseFare` double(11,2) DEFAULT '0.00',
  `TravlogyChildBaseFare` double(11,2) DEFAULT '0.00',
  `TravlogyInfantBaseFare` double(11,2) DEFAULT '0.00',
  `ActualAdultBaseFare` double(11,2) DEFAULT '0.00',
  `ActualChildBaseFare` double(15,3) DEFAULT '0.000',
  `ActualInfantBaseFare` double(15,3) DEFAULT '0.000',
  `ActualTotalTax1` double(15,3) DEFAULT '0.000',
  `ActualTotalTax2` double(15,3) DEFAULT '0.000',
  `Currency_Code` varchar(5) DEFAULT 'Rs',
  `corp_disc` double(15,3) DEFAULT '0.000',
  `transaction_charges` double(15,2) DEFAULT '0.00',
  `service_tax` double(15,2) DEFAULT '0.00',
  `service_charges` double(15,2) DEFAULT '0.00',
  `travlogy_commission` double(15,3) DEFAULT '0.000',
  `markup` double(15,3) DEFAULT '0.000',
  `show_discount` double(15,3) DEFAULT '0.000',
  `adultAirportTax` double(15,3) DEFAULT '0.000',
  `childAirportTax` double(15,3) DEFAULT '0.000',
  `infantAirportTax` double(15,3) DEFAULT '0.000',
  `adult_yq` double(15,3) DEFAULT '0.000',
  `adult_wo` double(15,3) DEFAULT '0.000',
  `adult_other` double(15,3) DEFAULT '0.000',
  `child_yq` double(15,3) DEFAULT '0.000',
  `child_wo` double(15,3) DEFAULT '0.000',
  `child_other` double(15,3) DEFAULT '0.000',
  `infant_yq` double(15,3) DEFAULT '0.000',
  `infant_wo` double(15,3) DEFAULT '0.000',
  `infant_other` double(15,3) DEFAULT '0.000',
  `adult_commission` double(15,3) DEFAULT '0.000',
  `child_commission` double(15,3) DEFAULT '0.000',
  `infant_commission` double(15,3) DEFAULT '0.000',
  `octax` double(15,3) DEFAULT '0.000',
  `octax_child` double(15,3) DEFAULT '0.000',
  `commission_on_scharge` double(15,3) DEFAULT '0.000',
  `TDS` double(15,2) DEFAULT '0.00',
  `ECESS` double(15,2) DEFAULT '0.00',
  `HECESS` double(15,2) DEFAULT '0.00',
  `least_fare_day` varchar(80) DEFAULT NULL,
  `actual_travlogy_commission` double(15,2) DEFAULT NULL,
  `lowest_fare_day` varchar(50) DEFAULT NULL,
  `reason` varchar(60) DEFAULT NULL,
  `service_tax_ecess` double(15,3) DEFAULT '0.000',
  `service_tax_hecess` double(15,3) DEFAULT '0.000',
  `updatedBy` varchar(50) DEFAULT 'NULL',
  `Created_date` datetime DEFAULT '0000-00-00 00:00:00',
  `Supplier_PLB` double(15,2) DEFAULT '0.00',
  `Supplier_IATA` double(15,2) DEFAULT '0.00',
  `Supplier_SCharge` double(15,2) DEFAULT '0.00',
  `Supplier_STax` double(15,2) DEFAULT '0.00',
  `Supplier_TDS` double(15,2) DEFAULT '0.00',
  `gst_on_scharge` double(15,2) DEFAULT '0.00',
  `tds_on_scharge` double(15,2) DEFAULT '0.00',
  `dsa_commission` double(15,2) DEFAULT '0.00',
  `gst_on_dsa_commission` double(15,2) DEFAULT '0.00',
  `tds_on_dsa_commission` double(15,2) DEFAULT '0.00',
  `published_fare` double(15,2) DEFAULT NULL,
  `offered_fare` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`UID`),
  KEY `Tid` (`Tid`,`Type_of_Fare`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_flight_details`
--

DROP TABLE IF EXISTS `trn_air_flight_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_flight_details` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `AirLine` varchar(4) DEFAULT NULL,
  `Arrival_Date` varchar(32) DEFAULT NULL,
  `Cabin` varchar(10) DEFAULT NULL,
  `DepartureDate` varchar(31) DEFAULT NULL,
  `Destination` varchar(11) DEFAULT NULL,
  `FlightNo` varchar(11) DEFAULT NULL,
  `Origin` varchar(11) DEFAULT NULL,
  `Type_Of_Flight` varchar(10) DEFAULT NULL,
  `No_of_Stops` int DEFAULT NULL,
  `journey_type` enum('O','R','D') DEFAULT 'D' COMMENT 'O -- one way ,R -- return ,D-- deafult',
  `confirmationid` varchar(20) DEFAULT ' ',
  `supplier` varchar(50) DEFAULT 'NA',
  `pnr_number` varchar(20) DEFAULT 'NA',
  `airline_pnr` varchar(20) DEFAULT 'NA',
  `issued_through` varchar(60) DEFAULT 'NA',
  `location` varchar(60) DEFAULT 'NA',
  `commission` double(15,2) DEFAULT '0.00',
  `commission_on_transfees` double(15,3) DEFAULT '0.000',
  `flight_id` varchar(5) DEFAULT ' ',
  `farebasiscode` text,
  `farerule` text,
  `sp_message` text,
  `flttime` varchar(6) DEFAULT ' ',
  `mile` varchar(6) DEFAULT '0',
  `viadetails` text,
  `supplier_issue` varchar(100) DEFAULT ' ',
  `TourCode` varchar(50) DEFAULT ' ',
  `depart_terminal` varchar(100) DEFAULT ' ',
  `arrival_terminal` varchar(100) DEFAULT ' ',
  `pnr_hap` varchar(50) DEFAULT 'NA',
  `baggage` varchar(20) DEFAULT ' ',
  `booking_id` varchar(100) DEFAULT ' ',
  `is_refundable` varchar(45) DEFAULT 'false',
  `is_passport_mandatory` varchar(45) DEFAULT 'false',
  `cabin_baggage` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`UID`),
  KEY `Tid` (`Tid`),
  KEY `pnr_number` (`pnr_number`,`issued_through`),
  KEY `airline_pnr` (`airline_pnr`,`pnr_number`,`confirmationid`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_passenger_save_master`
--

DROP TABLE IF EXISTS `trn_air_passenger_save_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_passenger_save_master` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `user_type` char(1) DEFAULT 'S' COMMENT 'S - Agent , C = Corporate , R = B2C',
  `pax_title` varchar(20) DEFAULT NULL,
  `pax_first_name` varchar(50) DEFAULT NULL,
  `pax_last_name` varchar(50) DEFAULT NULL,
  `pax_type` varchar(20) DEFAULT 'Adult' COMMENT 'Adult , Child , Infant',
  `pax_dob` varchar(20) DEFAULT NULL,
  `pax_passport` varchar(20) DEFAULT NULL,
  `pax_passport_issue_date` varchar(20) DEFAULT NULL,
  `pax_passport_expire_date` varchar(20) DEFAULT NULL,
  `pax_issue_country` varchar(50) DEFAULT NULL,
  `active` char(1) DEFAULT 'Y',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_pnr_details`
--

DROP TABLE IF EXISTS `trn_air_pnr_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_pnr_details` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `PNR_No` char(20) DEFAULT NULL,
  `Origin` char(10) DEFAULT NULL,
  `Destination` char(10) DEFAULT NULL,
  `Journey_Type` char(1) DEFAULT NULL,
  `TotalBaseFare` int DEFAULT NULL,
  `TravlogyTotalBaseFare` int DEFAULT NULL,
  `Tax1` int DEFAULT NULL,
  `Tax2` int DEFAULT NULL,
  `Eticket` char(1) DEFAULT 'N',
  `Created_Date` datetime DEFAULT NULL,
  `Cancel_Status` char(1) DEFAULT 'N',
  `Cancle_Date` datetime DEFAULT NULL,
  `Currency_Code` varchar(5) DEFAULT 'Rs',
  `ReferenceNO` varchar(20) DEFAULT ' ',
  `Message` text,
  `Status` varchar(20) DEFAULT ' ',
  `adults` tinyint DEFAULT '0',
  `child` tinyint DEFAULT '0',
  `infant` tinyint DEFAULT '0',
  `jrnytime` varchar(6) DEFAULT '0',
  `cabin_type` char(3) DEFAULT 'E' COMMENT 'E= Economy , B- Business , F - First  , ER = Economy REfundable',
  `pnr_hap` varchar(50) DEFAULT 'NA',
  `avail_request_sectors` varchar(500) DEFAULT ' ',
  `fareType` varchar(45) DEFAULT 'Regular',
  PRIMARY KEY (`UID`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_psngr_dtls`
--

DROP TABLE IF EXISTS `trn_air_psngr_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_psngr_dtls` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `GivenName` text,
  `Surname` text,
  `NameRef` varchar(20) DEFAULT NULL,
  `Age` int DEFAULT NULL,
  `one_ffno` varchar(40) DEFAULT 'NA',
  `round_ffno` varchar(40) DEFAULT 'NA',
  `infant_birth_date` varchar(12) DEFAULT ' ',
  `NameReference` varchar(20) DEFAULT ' ',
  `one_airline` varchar(50) DEFAULT ' ',
  `round_airline` varchar(50) DEFAULT ' ',
  `meal_request` varchar(20) DEFAULT '0',
  `sub_psa_id` int DEFAULT '0',
  `meal_request_return` varchar(20) DEFAULT '0',
  `pax_type` char(10) DEFAULT 'ADT' COMMENT 'ADT = Adult , CHD = Child , INF = Infant',
  `baggage` varchar(20) DEFAULT '0',
  `baggage_return` varchar(20) DEFAULT '0',
  `panNumber` varchar(45) DEFAULT NULL,
  `guardianTitle` varchar(45) DEFAULT NULL,
  `guardianFirstName` varchar(45) DEFAULT NULL,
  `guardianLastName` varchar(45) DEFAULT NULL,
  `studentId` varchar(45) DEFAULT '',
  PRIMARY KEY (`UID`),
  FULLTEXT KEY `paxName` (`NameRef`,`GivenName`,`Surname`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_air_psngr_fare_dtls`
--

DROP TABLE IF EXISTS `trn_air_psngr_fare_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_air_psngr_fare_dtls` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `passtype` char(10) DEFAULT 'ADT' COMMENT 'ADT = Adult , CHD = Child , INF = Infant',
  `journeytype` char(1) DEFAULT 'O' COMMENT 'O = Onward , R = Return',
  `basefare` int DEFAULT '0',
  `total_tax` int DEFAULT '0',
  `total_tax_desc` varchar(50) DEFAULT 'Rs',
  `tax1` int DEFAULT '0',
  `tax1_desc` varchar(50) DEFAULT 'Rs',
  `tax2` int DEFAULT '0',
  `tax2_desc` varchar(50) DEFAULT 'Rs',
  `tax3` int DEFAULT '0',
  `tax3_desc` varchar(50) DEFAULT 'Rs',
  `tax4` int DEFAULT '0',
  `tax4_desc` varchar(50) DEFAULT 'Rs',
  `tax5` int DEFAULT '0',
  `tax5_desc` varchar(50) DEFAULT 'Rs',
  `tax6` int DEFAULT '0',
  `tax6_desc` varchar(50) DEFAULT 'Rs',
  `tax7` int DEFAULT '0',
  `tax7_desc` varchar(50) DEFAULT 'Rs',
  `tax8` int DEFAULT '0',
  `tax8_desc` varchar(50) DEFAULT 'Rs',
  `tax9` int DEFAULT '0',
  `tax9_desc` varchar(50) DEFAULT 'Rs',
  `tax10` int DEFAULT '0',
  `tax10_desc` varchar(50) DEFAULT 'Rs',
  `tax_other` int DEFAULT '0',
  `tax_other_desc` varchar(50) DEFAULT 'MISC',
  `currency_code` varchar(5) DEFAULT 'INR',
  PRIMARY KEY (`uid`),
  KEY `Tid` (`tid`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_attachment_dtl`
--

DROP TABLE IF EXISTS `trn_attachment_dtl`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_attachment_dtl` (
  `Tid` int unsigned NOT NULL AUTO_INCREMENT,
  `file_path` varchar(200) DEFAULT NULL,
  `file_name` varchar(200) DEFAULT NULL,
  `created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `updated_by` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`Tid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_block_credit_cards`
--

DROP TABLE IF EXISTS `trn_block_credit_cards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_block_credit_cards` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `typeOfUser` varchar(1) DEFAULT NULL,
  `card_number` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_booking_sms_master`
--

DROP TABLE IF EXISTS `trn_booking_sms_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_booking_sms_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `recipient_number` varchar(20) DEFAULT NULL,
  `smstext` text,
  `created_date` datetime DEFAULT NULL,
  `sms_sent_at` datetime DEFAULT NULL,
  `smssent` char(1) DEFAULT 'N',
  `sms_response` varchar(100) DEFAULT ' ',
  `senderid` varchar(20) DEFAULT 'TRVLGY',
  `marketing_alert_flag` char(1) DEFAULT 'N' COMMENT 'N = Alert , Y = Marketing Alert',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_delivery_address_dtls`
--

DROP TABLE IF EXISTS `trn_delivery_address_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_delivery_address_dtls` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `City_Name` varchar(100) DEFAULT NULL,
  `State_Name` varchar(100) DEFAULT NULL,
  `Postal_Code` varchar(25) DEFAULT NULL,
  `Country_Name` varchar(100) DEFAULT NULL,
  `First_name` varchar(150) DEFAULT NULL,
  `Last_name` varchar(150) DEFAULT NULL,
  `Phone_num` varchar(20) DEFAULT NULL,
  `Address` text,
  `House_Num` varchar(101) DEFAULT NULL,
  `Street_Name` varchar(50) DEFAULT NULL,
  `land_line` varchar(50) DEFAULT ' ',
  `mobile` varchar(20) DEFAULT ' ',
  `email` varchar(255) DEFAULT ' ',
  `countryCode` varchar(45) DEFAULT 'IN',
  PRIMARY KEY (`UID`),
  KEY `Tid` (`Tid`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_distributor_di_master`
--

DROP TABLE IF EXISTS `trn_distributor_di_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_distributor_di_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `transaction_amount` double(15,2) DEFAULT '0.00',
  `incentive_type` char(1) DEFAULT 'P',
  `incentive_value` double(15,2) DEFAULT '0.00',
  `incentive_amount` double(15,2) DEFAULT '0.00',
  `tr_type` int DEFAULT NULL,
  `incentive_payout_id` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_distributor_incentive_master`
--

DROP TABLE IF EXISTS `trn_distributor_incentive_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_distributor_incentive_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `transaction_amount` double(15,2) DEFAULT '0.00',
  `incentive_type` char(1) DEFAULT 'P',
  `incentive_value` double(15,2) DEFAULT '0.00',
  `incentive_amount` double(15,2) DEFAULT '0.00',
  `tr_type` int DEFAULT NULL,
  `incentive_payout_id` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_eticket_dtl`
--

DROP TABLE IF EXISTS `trn_eticket_dtl`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_eticket_dtl` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `flight_uid` int DEFAULT NULL,
  `pass_uid` int DEFAULT NULL,
  `Tid` int DEFAULT NULL,
  `eticket_no` varchar(30) NOT NULL,
  `can_id` int DEFAULT '0',
  `seat_id` varchar(6) DEFAULT NULL,
  PRIMARY KEY (`uid`),
  UNIQUE KEY `uid` (`uid`),
  KEY `eticket_no` (`eticket_no`,`Tid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_gst_details`
--

DROP TABLE IF EXISTS `trn_gst_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_gst_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `gstnumber` varchar(20) DEFAULT NULL,
  `gstaddress` varchar(250) DEFAULT NULL,
  `gstemail` varchar(255) DEFAULT NULL,
  `gstmobile` varchar(15) DEFAULT NULL,
  `gstcompany` varchar(250) DEFAULT NULL,
  `gstDocumentPath` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_hold_pnr_dtl`
--

DROP TABLE IF EXISTS `trn_hold_pnr_dtl`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_hold_pnr_dtl` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `created_date` varchar(20) DEFAULT 'Null',
  `updated_by` varchar(20) DEFAULT ' ',
  `fare_rule` varchar(1000) DEFAULT ' ',
  `valid_till` varchar(20) DEFAULT ' ',
  `active_inactive` char(1) DEFAULT 'N' COMMENT 'A - Abort , D - DeActive , Y - Active',
  `pnr_number` varchar(10) DEFAULT ' ',
  PRIMARY KEY (`uid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_hotel_details`
--

DROP TABLE IF EXISTS `trn_hotel_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_hotel_details` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `Amount_no_tax` varchar(50) DEFAULT NULL COMMENT 'It is (discounted cost + extra guest)*no of night) without Tax',
  `Tax` int DEFAULT NULL,
  `currency_code` varchar(5) DEFAULT 'INR' COMMENT 'By default all the rates are in INR, so this field indicate the currency send by the webclient.',
  `HotelName` varchar(100) DEFAULT ' ',
  `HotelCode` varchar(100) DEFAULT ' ',
  `Category` varchar(20) DEFAULT ' ',
  `Address` varchar(100) DEFAULT ' ',
  `Checkindate` varchar(30) DEFAULT ' ',
  `Checkoutdate` varchar(30) DEFAULT ' ',
  `Amount_with_tax` varchar(50) DEFAULT '0' COMMENT 'It is (discounted cost + extra guest)*no of night) with Tax',
  `NoofRooms` varchar(40) DEFAULT '0',
  `ExtraGuestCharge` varchar(20) DEFAULT '0',
  `city` varchar(20) DEFAULT ' ',
  `desiyabasefare` varchar(20) DEFAULT ' ' COMMENT 'It is ((ws fare+extra guest)*no of night) without Tax',
  `telephone_number` varchar(50) DEFAULT '0',
  `email` varchar(250) DEFAULT '0',
  `rootypecode` varchar(100) DEFAULT NULL,
  `rateplantype` varchar(200) DEFAULT NULL,
  `roomdtls` varchar(500) DEFAULT NULL,
  `URL` varchar(40) DEFAULT '0',
  `Policy` text,
  `Etours_Allocid` varchar(100) DEFAULT ' ',
  `fax` varchar(50) DEFAULT ' ',
  `TravlogyBaseFare` varchar(20) DEFAULT '0.0' COMMENT 'Travlogy Base Fare without Discount and Tax\r\nIt is Travlogy Base Fare((roomcost + extra guest)*no of night) without Discount and Tax',
  `commission` double(15,2) DEFAULT '0.00',
  `Alloc_avail` char(1) DEFAULT 'N',
  `Ws_key` text,
  `check_in_time` varchar(20) DEFAULT ' ',
  `check_out_time` varchar(20) DEFAULT ' ',
  `webservices` varchar(20) DEFAULT 'NA',
  `no_of_nights` int DEFAULT '1',
  `ws_cancel_id` varchar(20) DEFAULT ' ',
  `user_markup` double(15,3) DEFAULT '0.000',
  `agentCommission` varchar(20) DEFAULT '0',
  `residentOfIndia` tinyint(1) NOT NULL DEFAULT '1',
  `exchangeRate` varchar(6) NOT NULL DEFAULT '1' COMMENT 'currency exchange rate',
  `SupCurrencyCode` varchar(5) DEFAULT 'INR',
  `least_fare_day` varchar(80) DEFAULT NULL,
  `tds` double(15,2) DEFAULT '0.00',
  `ecess` double(15,2) DEFAULT '0.00',
  `hecess` double(15,2) DEFAULT '0.00',
  `Sup_TDS` double(6,2) DEFAULT '0.00',
  PRIMARY KEY (`UID`),
  KEY `Tid` (`Tid`),
  KEY `Checkindate` (`Checkindate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_imagica_cancellation_master`
--

DROP TABLE IF EXISTS `trn_imagica_cancellation_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_imagica_cancellation_master` (
  `tid` int unsigned NOT NULL AUTO_INCREMENT,
  `can_id` varchar(200) DEFAULT NULL,
  `adult_stax` varchar(200) DEFAULT NULL,
  `child_stax` varchar(200) DEFAULT NULL,
  `college_stax` varchar(200) DEFAULT NULL,
  `senior_stax` varchar(200) DEFAULT NULL,
  `adult_commission` varchar(200) DEFAULT NULL,
  `child_commission` varchar(200) DEFAULT NULL,
  `senior_commission` varchar(200) DEFAULT NULL,
  `college_commission` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_imagica_details`
--

DROP TABLE IF EXISTS `trn_imagica_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_imagica_details` (
  `booking_reference_number` varchar(200) DEFAULT NULL,
  `Tid` int unsigned NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`Tid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_imagica_pax_master`
--

DROP TABLE IF EXISTS `trn_imagica_pax_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_imagica_pax_master` (
  `nameref` varchar(200) DEFAULT NULL,
  `firstname` varchar(200) DEFAULT NULL,
  `lastname` varchar(200) DEFAULT NULL,
  `mobilenumber` varchar(200) DEFAULT NULL,
  `dateofbirth` date DEFAULT NULL,
  `tid` int unsigned NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_int_air_psngr_dtls`
--

DROP TABLE IF EXISTS `trn_int_air_psngr_dtls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_int_air_psngr_dtls` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `givenname` text,
  `surname` text,
  `nameref` varchar(20) DEFAULT NULL,
  `psgrtype` varchar(6) DEFAULT 'ADT' COMMENT 'CNN = Child , INF = Infant',
  `birth_date` varchar(12) DEFAULT '',
  `age` int DEFAULT '0',
  `one_airline` varchar(45) DEFAULT ' ' COMMENT 'Airline Code',
  `one_ffno` varchar(40) DEFAULT 'NA',
  `round_airline` varchar(45) DEFAULT ' ' COMMENT 'Airline Code',
  `round_ffno` varchar(40) DEFAULT 'NA',
  `Passport_No` varchar(30) DEFAULT ' ',
  `Passport_IssuingPlace` varchar(20) DEFAULT ' ',
  `Passport_IssuingDate` varchar(20) DEFAULT ' ',
  `Passport_ExpireDate` varchar(20) DEFAULT ' ',
  `meal_request` varchar(40) DEFAULT 'NA' COMMENT 'Meal Request Code',
  `basefare` int DEFAULT '0',
  `discount` int DEFAULT '0',
  `markup` int DEFAULT '0',
  `scharge` int DEFAULT '0',
  `tcharge` int DEFAULT '0',
  `total_tax` int DEFAULT '0',
  `total_tax_desc` varchar(30) DEFAULT 'Rs',
  `tax1` int DEFAULT '0',
  `tax1_desc` varchar(30) DEFAULT 'Rs',
  `tax2` int DEFAULT '0',
  `tax2_desc` varchar(30) DEFAULT 'Rs',
  `tax3` int DEFAULT '0',
  `tax3_desc` varchar(30) DEFAULT 'Rs',
  `tax4` int DEFAULT '0',
  `tax4_desc` varchar(30) DEFAULT 'Rs',
  `tax5` int DEFAULT '0',
  `tax5_desc` varchar(30) DEFAULT 'Rs',
  `tax6` int DEFAULT '0',
  `tax6_desc` varchar(30) DEFAULT 'Rs',
  `tax7` int DEFAULT '0',
  `tax7_desc` varchar(30) DEFAULT 'Rs',
  `tax8` int DEFAULT '0',
  `tax8_desc` varchar(30) DEFAULT 'Rs',
  `tax9` int DEFAULT '0',
  `tax9_desc` varchar(30) DEFAULT 'Rs',
  `tax10` int DEFAULT '0',
  `tax10_desc` varchar(30) DEFAULT 'Rs',
  `tax_other` int DEFAULT '0',
  `tax_other_desc` varchar(30) DEFAULT 'MISC',
  `currency_code` varchar(5) DEFAULT 'INR',
  `status` varchar(10) DEFAULT 'Pending',
  `stax` int DEFAULT '0',
  `sub_psa_id` int DEFAULT '0',
  `visatype` varchar(20) DEFAULT ' ',
  `panNumber` varchar(45) DEFAULT NULL,
  `guardianTitle` varchar(45) DEFAULT NULL,
  `guardianFirstName` varchar(45) DEFAULT NULL,
  `guardianLastName` varchar(45) DEFAULT NULL,
  `studentId` varchar(45) DEFAULT '',
  PRIMARY KEY (`uid`),
  KEY `Tid` (`tid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_offline_business`
--

DROP TABLE IF EXISTS `trn_offline_business`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_offline_business` (
  `tid` int DEFAULT NULL,
  `uid` int NOT NULL AUTO_INCREMENT,
  `amount` varchar(200) DEFAULT NULL,
  `created_date` datetime DEFAULT NULL,
  `description` varchar(200) DEFAULT NULL,
  `transaction_type` varchar(200) DEFAULT NULL,
  `Discount` varchar(200) DEFAULT NULL,
  `supplier` varchar(200) DEFAULT NULL,
  `supplier_net_amount` varchar(200) DEFAULT NULL,
  `a.travlogy_commission` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_offline_business_child`
--

DROP TABLE IF EXISTS `trn_offline_business_child`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_offline_business_child` (
  `tid` int unsigned NOT NULL AUTO_INCREMENT,
  `created_date` date DEFAULT NULL,
  `xo_id` varchar(200) DEFAULT NULL,
  `arrival_date` date DEFAULT NULL,
  `departure_date` date DEFAULT NULL,
  `no_of_room` int DEFAULT NULL,
  `no_of_adult` int DEFAULT NULL,
  `Uid` int DEFAULT NULL,
  `Active_flag` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_paymentmode_mst`
--

DROP TABLE IF EXISTS `trn_paymentmode_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_paymentmode_mst` (
  `description` varchar(50) NOT NULL DEFAULT ' ',
  `KKCPercent` double(15,2) DEFAULT '0.00',
  `value` varchar(40) DEFAULT NULL,
  `payment_mode` varchar(20) DEFAULT NULL,
  `account_code` varchar(20) DEFAULT 'NOACCOUNT',
  `payment_mode_description` varchar(50) DEFAULT ' ',
  `image_path` varchar(50) DEFAULT ' ',
  `service_id` varchar(20) DEFAULT ' ',
  `mode_type` char(2) DEFAULT '',
  `uid` int DEFAULT NULL,
  `payment_thru` varchar(20) DEFAULT NULL,
  `display_order` smallint DEFAULT NULL,
  `show_payment` varchar(50) DEFAULT NULL,
  `bank_id` int NOT NULL DEFAULT '0',
  `bankServiceChargePercent` double(15,2) DEFAULT '0.00',
  `ServiceTaxPercent` double(15,2) DEFAULT '0.00',
  `SBCPercent` double(15,2) DEFAULT '0.00',
  `KKC_id` int DEFAULT '0',
  `SBC_id` int DEFAULT '0',
  `serviceTax_id` int DEFAULT '0',
  `bank_serviceCharge_id` int DEFAULT '0',
  `otherIncomeId` int DEFAULT '0',
  `ChargeType` char(1) DEFAULT 'P' COMMENT 'P , V',
  `mngmnt_fee_id` int DEFAULT '0',
  `gatewayid` int DEFAULT '0',
  `cash_credit` char(2) DEFAULT 'CA',
  PRIMARY KEY (`description`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_pmt_ccavenue`
--

DROP TABLE IF EXISTS `trn_pmt_ccavenue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_pmt_ccavenue` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `orderId` varchar(50) DEFAULT NULL,
  `bankRefNo` varchar(100) DEFAULT NULL,
  `request_data` varchar(1700) DEFAULT NULL,
  `response_data` varchar(1700) DEFAULT NULL,
  `orderAmount` double(15,2) DEFAULT NULL,
  `transDateTime` varchar(20) DEFAULT NULL,
  `responseDateTime` varchar(20) DEFAULT NULL,
  `trackingId` varchar(50) DEFAULT NULL,
  `orderStatus` varchar(20) DEFAULT NULL,
  `statusMessage` varchar(500) DEFAULT NULL,
  `failureMessage` varchar(500) DEFAULT NULL,
  `paymentMode` varchar(50) DEFAULT NULL,
  `siteURL` varchar(200) DEFAULT NULL,
  `returnURl` varchar(200) DEFAULT NULL,
  `failURL` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_pmt_paygoal`
--

DROP TABLE IF EXISTS `trn_pmt_paygoal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_pmt_paygoal` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `orderId` varchar(50) DEFAULT ' ',
  `paygoal_hash` varchar(200) DEFAULT ' ',
  `paygoal_data` varchar(500) DEFAULT ' ',
  `orderAmount` double(15,2) DEFAULT '0.00',
  `orderAmountInPaisa` double(15,2) DEFAULT '0.00',
  `RESPONSE_DATE_TIME` varchar(20) DEFAULT ' ',
  `CUST_ID` varchar(20) DEFAULT ' ',
  `CARD_MASK` varchar(20) DEFAULT ' ',
  `RRN` varchar(20) DEFAULT ' ',
  `STATUS` varchar(20) DEFAULT ' ',
  `CARD_ISSUER_BANK` varchar(100) DEFAULT ' ',
  `ACQ_ID` varchar(40) DEFAULT ' ',
  `TXNTYPE` varchar(20) DEFAULT ' ',
  `HASH` varchar(200) DEFAULT ' ',
  `PAYMENT_TYPE` varchar(20) DEFAULT ' ',
  `TOTAL_AMOUNT` varchar(20) DEFAULT '0',
  `RESPONSE_CODE` varchar(20) DEFAULT ' ',
  `AUTH_CODE` varchar(20) DEFAULT ' ',
  `MOP_TYPE` varchar(20) DEFAULT ' ',
  `CURRENCY_CODE` varchar(20) DEFAULT ' ',
  `PG_TXN_MESSAGE` varchar(20) DEFAULT ' ',
  `PRODUCT_DESC` varchar(100) DEFAULT ' ',
  `PG_REF_NUM` varchar(20) DEFAULT ' ',
  `RESPONSE_MESSAGE` varchar(200) DEFAULT NULL,
  `CARD_ISSUER_COUNTRY` varchar(20) DEFAULT ' ',
  `TXN_ID` varchar(20) DEFAULT ' ',
  `RETURN_URL` varchar(100) DEFAULT ' ',
  `PAY_ID` varchar(20) DEFAULT ' ',
  `ORDER_ID` varchar(40) DEFAULT ' ',
  `siteURL` varchar(200) DEFAULT ' ',
  `returnURL` varchar(200) DEFAULT ' ',
  `failURL` varchar(100) DEFAULT NULL,
  `param_request` varchar(1000) DEFAULT ' ',
  `param_response` varchar(1000) DEFAULT ' ',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_pmt_payu`
--

DROP TABLE IF EXISTS `trn_pmt_payu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_pmt_payu` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `orderId` varchar(50) DEFAULT NULL,
  `bankRefNo` varchar(100) DEFAULT NULL,
  `trnType` varchar(100) DEFAULT NULL,
  `request_data` varchar(1700) DEFAULT NULL,
  `response_data` varchar(1700) DEFAULT NULL,
  `orderAmount` double(15,2) DEFAULT NULL,
  `transDateTime` varchar(20) DEFAULT NULL,
  `responseDateTime` varchar(20) DEFAULT NULL,
  `trackingId` varchar(50) DEFAULT NULL,
  `orderStatus` varchar(20) DEFAULT NULL,
  `statusMessage` varchar(500) DEFAULT NULL,
  `failureMessage` varchar(500) DEFAULT NULL,
  `paymentMode` varchar(50) DEFAULT NULL,
  `siteURL` varchar(200) DEFAULT NULL,
  `returnURl` varchar(200) DEFAULT NULL,
  `failURL` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_pmt_phonepe`
--

DROP TABLE IF EXISTS `trn_pmt_phonepe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_pmt_phonepe` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `orderId` varchar(50) DEFAULT NULL,
  `bankRefNo` varchar(100) DEFAULT NULL,
  `trnType` varchar(100) DEFAULT NULL,
  `request_data` varchar(1700) DEFAULT NULL,
  `response_data` varchar(1700) DEFAULT NULL,
  `orderAmount` double(15,2) DEFAULT NULL,
  `transDateTime` varchar(20) DEFAULT NULL,
  `responseDateTime` varchar(20) DEFAULT NULL,
  `trackingId` varchar(50) DEFAULT NULL,
  `orderStatus` varchar(20) DEFAULT NULL,
  `statusMessage` varchar(500) DEFAULT NULL,
  `failureMessage` varchar(500) DEFAULT NULL,
  `paymentMode` varchar(50) DEFAULT NULL,
  `siteURL` varchar(200) DEFAULT NULL,
  `returnURl` varchar(200) DEFAULT NULL,
  `failURL` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_pmt_razorpay`
--

DROP TABLE IF EXISTS `trn_pmt_razorpay`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_pmt_razorpay` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `orderId` varchar(50) DEFAULT ' ',
  `razorpay_order_id` varchar(100) DEFAULT ' ',
  `orderAmount` double(15,2) DEFAULT '0.00',
  `orderAmountInPaisa` double(15,2) DEFAULT '0.00',
  `razorpay_payment_id` varchar(100) DEFAULT ' ',
  `razorpay_signature` varchar(500) DEFAULT ' ',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_red_transaction`
--

DROP TABLE IF EXISTS `trn_red_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_red_transaction` (
  `tid` int unsigned NOT NULL AUTO_INCREMENT,
  `red_flag_by` varchar(200) DEFAULT NULL,
  `red_flag_datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `assign_to` varchar(200) DEFAULT NULL,
  `close_flag` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_red_transaction_remark`
--

DROP TABLE IF EXISTS `trn_red_transaction_remark`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_red_transaction_remark` (
  `tid` int unsigned NOT NULL AUTO_INCREMENT,
  `remarks` varchar(200) DEFAULT NULL,
  `updated_by` varchar(200) DEFAULT NULL,
  `created_datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_remarks_dtl`
--

DROP TABLE IF EXISTS `trn_remarks_dtl`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_remarks_dtl` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `remarks` text,
  `Tid` int NOT NULL,
  `updated_by` varchar(20) NOT NULL,
  `created_date` datetime DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_summary_mst`
--

DROP TABLE IF EXISTS `trn_summary_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_summary_mst` (
  `Tid` int DEFAULT NULL,
  `travel_date` varchar(100) DEFAULT NULL,
  `carrier` varchar(200) DEFAULT NULL,
  `sector_details` varchar(200) DEFAULT NULL,
  `journey_type` varchar(200) DEFAULT NULL,
  `uid` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_supplier_balance_mst`
--

DROP TABLE IF EXISTS `trn_supplier_balance_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_supplier_balance_mst` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `supplierid` varchar(50) DEFAULT NULL,
  `carrier` varchar(10) DEFAULT NULL,
  `current_balance` varchar(20) DEFAULT '0',
  `last_updated` varchar(20) DEFAULT ' ',
  `sale_update_flag` varchar(20) DEFAULT ' ',
  `total_sale_last_day` double(15,3) DEFAULT '0.000',
  PRIMARY KEY (`UID`),
  UNIQUE KEY `UID` (`UID`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_supplier_commission_mst`
--

DROP TABLE IF EXISTS `trn_supplier_commission_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_supplier_commission_mst` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `supplier_id` int NOT NULL,
  `trans_type` varchar(2) DEFAULT '1',
  `traveldate_from` varchar(20) NOT NULL,
  `traveldate_to` varchar(20) NOT NULL,
  `origin` varchar(5) DEFAULT ' ',
  `destination` varchar(5) DEFAULT ' ',
  `carrier` varchar(4) DEFAULT NULL,
  `flightNo` varchar(20) DEFAULT '0',
  `flightno_from` int DEFAULT '0',
  `flightno_to` int DEFAULT '0',
  `class` varchar(100) DEFAULT ' ',
  `sector` text,
  `p_commission_base` float(9,3) DEFAULT '0.000',
  `p_commission_gross` float(9,3) DEFAULT '0.000',
  `flat_commission_amount` float(9,3) DEFAULT '0.000',
  `valid_from` datetime DEFAULT NULL,
  `valid_to` datetime DEFAULT NULL,
  `service_charge` int DEFAULT '0',
  `service_charge_on` char(2) DEFAULT 'NA',
  `category` varchar(20) DEFAULT 'Normal',
  `Tds` double(15,3) DEFAULT '0.000',
  `service_tax` double(15,3) DEFAULT '0.000',
  `dom_int_flag` char(20) DEFAULT 'D',
  `tourcode` varchar(50) DEFAULT 'NA',
  `tourcode_commission` double(15,2) DEFAULT '0.00',
  `class_exception` varchar(100) DEFAULT ' ',
  `origin_exception` text,
  `destination_exception` text,
  `p_commission_basic_yq` float(9,2) DEFAULT '0.00',
  `p_commission_base_receive` double(15,2) DEFAULT '0.00',
  `p_commission_gross_receive` double(15,2) DEFAULT '0.00',
  `flat_commission_amount_receive` double(15,2) DEFAULT '0.00',
  `p_commission_basic_yq_receive` double(15,2) DEFAULT '0.00',
  `tourcode_commission_on` char(1) DEFAULT 'A' COMMENT 'A = Actual , P = Percentage',
  `segment_charges` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`UID`),
  UNIQUE KEY `UID` (`UID`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_supplier_credit_card_mst`
--

DROP TABLE IF EXISTS `trn_supplier_credit_card_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_supplier_credit_card_mst` (
  `id` int NOT NULL AUTO_INCREMENT,
  `UID` int NOT NULL,
  `TMU_Card_Entry` varchar(100) DEFAULT ' ',
  `EntryStatus` varchar(20) DEFAULT ' ' COMMENT 'Active/Inactive',
  `Created_DateTime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_supplier_mst`
--

DROP TABLE IF EXISTS `trn_supplier_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_supplier_mst` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `supplier` varchar(50) DEFAULT NULL,
  `account_code` varchar(20) DEFAULT 'NOACCOUNT',
  `lower_limit` int DEFAULT '0',
  `sms_sent_to` varchar(200) DEFAULT ' ',
  `active_flag` char(1) DEFAULT 'N',
  `userId` int DEFAULT NULL,
  `group` char(1) NOT NULL DEFAULT 'C',
  `account_type` varchar(20) DEFAULT 'NA',
  `subLedgerGroup` int DEFAULT '4',
  `KKC_userID` int DEFAULT '0',
  `SBC_UserID` int DEFAULT '0',
  `ServiceTax_UserId` int DEFAULT '0',
  `KKC_Percent` double(15,2) DEFAULT '0.00',
  `SBC_Percent` double(15,2) DEFAULT '0.00',
  `ServiceTax_Percent` double(15,2) DEFAULT '0.00',
  `OtherIncomeUserID` int DEFAULT '0',
  `SalesLedgerUserID` int DEFAULT '0',
  `PurchaseLedgerUserID` int DEFAULT '0',
  `RBLUserID` int DEFAULT '0',
  `SecureUserID` int DEFAULT '0',
  `OtherChargeUserID` int DEFAULT '0',
  `SI_userID` int DEFAULT '0',
  `SI_ServiceTax_UserID` int DEFAULT '0',
  `SI_TDS_UserID` int DEFAULT '0',
  `Supplier_TDS_UserID` int DEFAULT '0',
  `CorpDiscountUserID` int DEFAULT '0',
  `CommissionUserID` int DEFAULT '0',
  `ServiceTax_Out_UserID` int DEFAULT '0',
  `Client_TDS_UserID` int DEFAULT '0',
  `Suplr_comm_rcvd_UserID` int DEFAULT '0',
  `GSTNumber` varchar(20) DEFAULT NULL,
  `State` varchar(20) DEFAULT NULL,
  `cancellationCharge_UserID` int DEFAULT '0',
  PRIMARY KEY (`UID`),
  UNIQUE KEY `UID` (`UID`),
  KEY `userId` (`userId`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_tid_payment_master`
--

DROP TABLE IF EXISTS `trn_tid_payment_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_tid_payment_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tid` int DEFAULT NULL,
  `mode_of_payment` varchar(20) DEFAULT NULL,
  `amount` double(15,2) DEFAULT NULL,
  `created_date` datetime DEFAULT NULL,
  `response_date` datetime DEFAULT NULL,
  `transaction_type` tinyint DEFAULT NULL,
  `verify_flag` char(1) DEFAULT 'N',
  `remarks` text,
  `verify_date` datetime DEFAULT NULL,
  `fare_difference` double(15,2) DEFAULT '0.00',
  `baggage_amount` double(15,2) DEFAULT '0.00',
  `meal_anount` double(15,2) DEFAULT '0.00',
  `seat_amount` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_topup_amount`
--

DROP TABLE IF EXISTS `trn_topup_amount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_topup_amount` (
  `sno` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `topup_amount` double(15,2) DEFAULT '0.00',
  `sfees` double(15,2) DEFAULT '0.00',
  `netfees` double(15,2) DEFAULT '0.00',
  `topupdate` datetime DEFAULT NULL,
  `incentive` double(15,2) DEFAULT '0.00',
  `gst` double(15,2) DEFAULT '0.00',
  `gateway_fee` double(15,2) DEFAULT '0.00',
  `sgst` double(15,2) DEFAULT '0.00',
  `cgst` double(15,2) DEFAULT '0.00',
  `igst` double(15,2) DEFAULT '0.00',
  `dmt_nondmt` char(10) DEFAULT 'NonDMT' COMMENT 'NonDMT , DMT',
  PRIMARY KEY (`sno`),
  KEY `Tid` (`Tid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_tranction`
--

DROP TABLE IF EXISTS `trn_tranction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_tranction` (
  `Tid` int NOT NULL AUTO_INCREMENT,
  `Ref_id` varchar(45) DEFAULT 'A000',
  `Trans_Date` datetime DEFAULT NULL,
  `User_Type` char(1) DEFAULT NULL,
  `User_ID` int DEFAULT NULL,
  `Status` char(10) DEFAULT 'Pending',
  `Cancel_status` char(1) DEFAULT 'N',
  `Cancel_Date` datetime DEFAULT NULL,
  `Email_Sent` char(1) DEFAULT 'N',
  `eTicket_sent` char(20) DEFAULT 'N',
  `Enc_TransId` varchar(20) DEFAULT ' ',
  `discount_code` varchar(20) DEFAULT ' ',
  `discount_value` int DEFAULT '0',
  `transaction_charges` double(15,2) DEFAULT '0.00',
  `payment_mode` varchar(50) DEFAULT 'credit',
  `Remarks` text,
  `Login_Id` varchar(40) DEFAULT ' ',
  `sync_flag` char(1) DEFAULT 'N',
  `Tr_type` tinyint DEFAULT '1' COMMENT '1 Flight , 2 Hotel , 3 Car',
  `partnerid` varchar(20) DEFAULT '1001',
  `webservices` varchar(20) DEFAULT 'abacus',
  `auto_eticket` char(1) DEFAULT 'N',
  `partner_user_id` varchar(20) DEFAULT ' ',
  `priceflag` varchar(5) DEFAULT 'N',
  `request_ipaddress` varchar(100) DEFAULT ' ',
  `eticket_flag` char(1) DEFAULT 'N',
  `Bill_Num` varchar(10) DEFAULT ' ',
  `cancelation_request_date` datetime DEFAULT NULL,
  `cancelation_remarks` text,
  `status_hotel` varchar(10) DEFAULT 'Pending',
  `status_car` varchar(10) DEFAULT 'Pending',
  `cs_id` int DEFAULT '0',
  `smsflag` char(1) DEFAULT 'N',
  `ticketed_datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user` varchar(20) DEFAULT ' ',
  `ticketedby_flag` char(1) DEFAULT 'N',
  `xml_transaction_flag` char(1) DEFAULT 'N',
  `offline_payment_flag` char(1) DEFAULT 'N',
  `PartnerreferenceID` varchar(20) DEFAULT NULL,
  `Sub_Psa_ID` int DEFAULT '0',
  `currency_code` varchar(10) DEFAULT 'INR',
  `corporate_tr_type` varchar(20) DEFAULT NULL,
  `manual_ticketing` char(1) NOT NULL DEFAULT 'N' COMMENT 'N = Auto Ticketing\r\nY = Manual Ticketing - skip auto billing',
  `creditAgainstTid` int DEFAULT '0',
  `payment_collected_at` datetime DEFAULT NULL,
  `group_booking` char(1) DEFAULT 'N',
  `verify_pnr` char(1) DEFAULT 'N' COMMENT 'N-Not verified,Y-Verified',
  `Reason` varchar(50) DEFAULT NULL,
  `sabse_order_id` varchar(100) DEFAULT ' ',
  `sabse_invoice_id` varchar(100) DEFAULT ' ',
  `holdpnr` varchar(20) DEFAULT 'N',
  `venderTrackingID` varchar(31) DEFAULT NULL,
  `management_fee` double(15,3) DEFAULT '0.000',
  `management_fees_stax` double(15,3) DEFAULT '0.000',
  `management_fees_ecess` double(15,3) DEFAULT '0.000',
  `management_fees_hecess` double(15,3) DEFAULT '0.000',
  `transaction_unit` varchar(30) DEFAULT ' ',
  `location_grade_corporate` varchar(30) DEFAULT NULL,
  `reference_no_corporate` varchar(30) DEFAULT NULL,
  `tourcode` varchar(250) DEFAULT ' ',
  `holdpnr_validity` varchar(20) DEFAULT ' ',
  `status_imagica` varchar(10) DEFAULT 'Pending',
  `distributor_partnerid` varchar(20) DEFAULT ' ',
  `fully_match` varchar(20) DEFAULT 'N',
  `gst_on_transacton_charge` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`Tid`),
  KEY `User_ID` (`User_ID`,`Tr_type`,`Trans_Date`,`Status`,`Sub_Psa_ID`),
  KEY `index_1` (`User_ID`,`Tr_type`,`Trans_Date`,`Sub_Psa_ID`,`Status`),
  KEY `Tid` (`Tid`),
  KEY `holdpnr` (`holdpnr`,`holdpnr_validity`),
  KEY `Status1` (`Status`,`Email_Sent`,`Tr_type`,`eticket_flag`,`partner_user_id`,`xml_transaction_flag`),
  KEY `partnerid` (`partnerid`),
  KEY `Tr_type` (`Tr_type`),
  CONSTRAINT `trn_tranction_ibfk_1` FOREIGN KEY (`partnerid`) REFERENCES `prtn_client_mst` (`client_id`),
  CONSTRAINT `trn_tranction_ibfk_2` FOREIGN KEY (`Tr_type`) REFERENCES `trn_transaction_type` (`IDTransactionType`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_transaction_fee_master`
--

DROP TABLE IF EXISTS `trn_transaction_fee_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_transaction_fee_master` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partnerid` int DEFAULT NULL,
  `payment_mode_id` int DEFAULT NULL,
  `transaction_charge` double(5,2) DEFAULT '0.00',
  `userid` int DEFAULT '0',
  `actual_percentage_flag` char(1) DEFAULT 'P' COMMENT 'P = Percentage , A = Actual',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_transaction_status`
--

DROP TABLE IF EXISTS `trn_transaction_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_transaction_status` (
  `IDTransactionStatus` smallint NOT NULL,
  `TransactionName` varchar(32) NOT NULL,
  `Description` varchar(32) NOT NULL,
  PRIMARY KEY (`IDTransactionStatus`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trn_transaction_type`
--

DROP TABLE IF EXISTS `trn_transaction_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `trn_transaction_type` (
  `IDTransactionType` tinyint NOT NULL,
  `TransactionName` varchar(32) NOT NULL,
  `Description` varchar(128) DEFAULT NULL,
  `IsEnabled` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`IDTransactionType`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_name` varchar(20) DEFAULT NULL,
  `user_password` varchar(30) DEFAULT NULL,
  `user_hash` varchar(32) DEFAULT NULL,
  `first_name` varchar(30) DEFAULT NULL,
  `last_name` varchar(30) DEFAULT NULL,
  `reports_to_id` varchar(36) DEFAULT NULL,
  `is_admin` char(3) DEFAULT '0',
  `receive_notifications` char(1) DEFAULT '1',
  `description` text,
  `date_entered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_user_id` varchar(36) DEFAULT NULL,
  `created_by` varchar(36) DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `department` varchar(50) DEFAULT NULL,
  `phone_home` varchar(50) DEFAULT NULL,
  `phone_mobile` varchar(50) DEFAULT NULL,
  `phone_work` varchar(50) DEFAULT NULL,
  `phone_other` varchar(50) DEFAULT NULL,
  `phone_fax` varchar(50) DEFAULT NULL,
  `email1` varchar(100) DEFAULT NULL,
  `email2` varchar(100) DEFAULT NULL,
  `status` varchar(25) DEFAULT NULL,
  `address_street` varchar(150) DEFAULT NULL,
  `address_city` varchar(100) DEFAULT NULL,
  `address_state` varchar(100) DEFAULT NULL,
  `address_country` varchar(25) DEFAULT NULL,
  `address_postalcode` varchar(9) DEFAULT NULL,
  `user_preferences` text,
  `deleted` tinyint(1) NOT NULL DEFAULT '0',
  `portal_only` tinyint(1) DEFAULT '0',
  `employee_status` varchar(25) DEFAULT NULL,
  `messenger_id` varchar(25) DEFAULT NULL,
  `messenger_type` varchar(25) DEFAULT NULL,
  `is_group` tinyint(1) DEFAULT '0',
  `user_role` varchar(20) DEFAULT 'user',
  `marketing` char(3) DEFAULT 'N',
  `show_cancellation` char(1) DEFAULT 'N',
  `show_refund` char(1) DEFAULT 'N',
  `new_franchisee_update` char(1) DEFAULT 'N',
  `sales_representative_id` varchar(500) DEFAULT '-1',
  `assigned_city` text,
  `assigned_state` text,
  `deposit_req` char(1) DEFAULT 'N',
  `credit_flag` char(1) DEFAULT 'N',
  `users_right` char(1) DEFAULT 'N',
  `assigned_partner_type` varchar(20) DEFAULT '0',
  `access_type` char(2) DEFAULT NULL,
  `is_corporate_user` varchar(1) DEFAULT 'N',
  `role_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_name` (`user_name`),
  KEY `user_password` (`user_password`),
  KEY `user_name_other` (`user_name`,`user_password`,`user_role`),
  KEY `id` (`id`,`user_name`)
) ENGINE=MyISAM AUTO_INCREMENT=397 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users_role`
--

DROP TABLE IF EXISTS `users_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_role` (
  `users_role_id` int NOT NULL AUTO_INCREMENT,
  `description` varchar(256) DEFAULT NULL,
  `active` tinyint(1) DEFAULT NULL,
  `role` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`users_role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users_role_to_features`
--

DROP TABLE IF EXISTS `users_role_to_features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_role_to_features` (
  `users_role_to_features_id` int NOT NULL AUTO_INCREMENT,
  `users_role_id` int DEFAULT NULL,
  `name` varchar(145) DEFAULT NULL,
  `type` varchar(45) DEFAULT NULL,
  `route` varchar(100) DEFAULT NULL,
  `icon` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`users_role_to_features_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3474 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'travlogy_productiondb'
--

--
-- Dumping routines for database 'travlogy_productiondb'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `getTxnCategory` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` FUNCTION `getTxnCategory`(str varchar(200)) RETURNS varchar(50) CHARSET latin1
    DETERMINISTIC
BEGIN
DECLARE _type, _reversal, _gst, _tds VARCHAR(500);

  if(INSTR(str, 'Reversed') > 0 or INSTR(str, 'Refund') > 0 or INSTR(str, 'Refunded')) then
    set _reversal =  "_R";
  else
    set _reversal =  "";
  end if;
    
    if(INSTR(str, 'GST') > 0 ) then
    set _gst =  "_GST";
  else
    set _gst = "";
  end if;
    
    
    if(INSTR(str, 'TDS') > 0 ) then
    set _tds =  "_TDS";
  else
    set _tds = "";
  end if;
     
  if(INSTR(str, 'SCharge') > 0 ) then
    set _type =  "SCharge";
  elseif(INSTR(str, 'Commission') > 0) then
    set _type =  "Commission";
    elseif(INSTR(str, 'Discount') > 0) then
    set _type =  "Discount";
  elseif(INSTR(str, 'Markup') > 0) then
    set _type =  "Markup";
  elseif(INSTR(str, 'TID --A') > 0) then
    set _type =  "Booking";
  elseif(INSTR(str, 'Tid') > 0) then
    set _type =  "Booking";
  else
    set _type =  "";
  end if;
    
  RETURN concat(_type, _gst, _tds, _reversal);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `password8` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` FUNCTION `password8`(_plain_text_pass varchar(200)) RETURNS varchar(300) CHARSET latin1
    DETERMINISTIC
BEGIN
RETURN CONCAT('*', UPPER(SHA1(UNHEX(SHA1(_plain_text_pass)))));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `split_str` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` FUNCTION `split_str`(_string varchar(200), _splitter varchar(1), _position int(5)) RETURNS varchar(200) CHARSET latin1
    DETERMINISTIC
BEGIN
 RETURN SUBSTRING_INDEX(SUBSTRING_INDEX(_string, _splitter, _position), _splitter, -1) ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `add_missing_irctc_pg_ledger` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `add_missing_irctc_pg_ledger`()
    DETERMINISTIC
BEGIN
 declare _id, _user_id, _updated_by, _partnerid, _transaction_type, _email_sent, _sms_sent, _Remarks, _virtual_transaction, _psa_id, _credit_given, _credit_available, _tid, _deposit_req_id, _can_id, _trx_username, _wallette_type, _refrence_number, _description, _sender_id, _receiver_id, _type, _mobile varchar(1000);
 
 declare _balance_credit, _credit_added, _balance_credit_old, _credit_added_old, _balance_credit_new, _credit_added_new decimal(12,2);
 
 declare  _created_datetime_old, _created_datetime, _created_datetime_temp timestamp;
 
 
 declare _user_id_temp, _updated_by_temp, _partnerid_temp, _transaction_type_temp, _email_sent_temp, _sms_sent_temp, _Remarks_temp, _virtual_transaction_temp, _psa_id_temp, _credit_given_temp, _credit_available_temp, _tid_temp, _deposit_req_id_temp, _can_id_temp, _trx_username_temp, _wallette_type_temp, _refrence_number_temp, _description_temp, _sender_id_temp, _receiver_id_temp, _type_temp, _mobile_temp varchar(1000);
  
  declare _balance_credit_temp, _credit_added_temp decimal(12,2);
  
  declare _Done int default 0;
  
  DEClARE cursor_flight CURSOR FOR select `user_id`,`balance_credit`,`credit_added` ,`updated_by`, `partnerid` ,
  `created_datetime`,`transaction_type`,`email_sent`, `sms_sent`,`Remarks` ,`virtual_transaction` ,`psa_id`, 
  `credit_given`,`credit_available`, `tid`,`deposit_req_id`,`can_id`,`trx_username`,`wallette_type`,`refrence_number`,
  `description`,`sender_id`,`receiver_id`,`type` , `mobile` from if_corporate_credit_limit_log order by id limit 15001, 5000;
  
  DEClARE cursor_flight_temp CURSOR FOR select user_id, balance_credit, credit_added, updated_by, partnerid, created_datetime, transaction_type, email_sent, sms_sent, Remarks, virtual_transaction, psa_id, credit_given, credit_available, tid, deposit_req_id, can_id, trx_username, wallette_type, refrence_number, description, sender_id, receiver_id, type, mobile 
  from if_corporate_credit_limit_log_temp where created_datetime between _created_datetime_old and _created_datetime  order by id;
  
  DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
  
   
   OPEN cursor_flight;
      loop_flight: LOOP
      FETCH cursor_flight INTO _user_id, _balance_credit, _credit_added, _updated_by, _partnerid, _created_datetime, _transaction_type, _email_sent, _sms_sent, _Remarks, _virtual_transaction, _psa_id, _credit_given, _credit_available, _tid, _deposit_req_id, _can_id, _trx_username, _wallette_type, _refrence_number, _description, _sender_id, _receiver_id, _type, _mobile;

      IF _done THEN
        LEAVE loop_flight;
      END IF;
      
      
       set _balance_credit_old = 0;
       set _credit_added_old = 0;
       
			  OPEN cursor_flight_temp;
			  loop_flight_temp: LOOP
				FETCH cursor_flight_temp INTO _user_id_temp, _balance_credit_temp, _credit_added_temp, _updated_by_temp, _partnerid_temp, _created_datetime_temp, _transaction_type_temp, _email_sent_temp, _sms_sent_temp, _Remarks_temp, _virtual_transaction_temp, _psa_id_temp, _credit_given_temp, _credit_available_temp, _tid_temp, _deposit_req_id_temp, _can_id_temp, _trx_username_temp, _wallette_type_temp, _refrence_number_temp, _description_temp, _sender_id_temp, _receiver_id_temp, _type_temp, _mobile_temp;

			  IF _done THEN
				LEAVE loop_flight_temp;
			  END IF;
			  
			   set _balance_credit_old = 0;
       set _credit_added_old = 0;
			  select balance_credit, credit_added into _balance_credit_old, _credit_added_old from if_corporate_credit_limit_log_new where user_id = _user_id_temp order by id desc limit 1;
			  set _balance_credit_new  = _balance_credit_old + _credit_added_old;
			  set _credit_added_new  = _credit_added_temp;
			  
			  insert into if_corporate_credit_limit_log_new(user_id, balance_credit, credit_added, updated_by, partnerid, created_datetime, transaction_type, email_sent, sms_sent, Remarks, virtual_transaction, psa_id, credit_given, credit_available, tid, deposit_req_id, can_id, trx_username, wallette_type, refrence_number, description, sender_id, receiver_id, type, mobile)
				values(_user_id_temp, _balance_credit_new, -1 * _credit_added_new, _updated_by_temp, _partnerid_temp, _created_datetime_temp, _transaction_type_temp, _email_sent_temp, _sms_sent_temp, _Remarks_temp, _virtual_transaction_temp, _psa_id_temp, _credit_given_temp, _credit_available_temp, _tid_temp, _deposit_req_id_temp, _can_id_temp, _trx_username_temp, _wallette_type_temp, _refrence_number_temp, _description_temp, _sender_id_temp, _receiver_id_temp, _type_temp, _mobile_temp);
			  
			  set _done = 0;
			  END LOOP loop_flight_temp;
			CLOSE cursor_flight_temp;
			set _done = 0;
       set _balance_credit_old = 0;
       set _credit_added_old = 0;
      
    
      select balance_credit, credit_added into _balance_credit_old, _credit_added_old from if_corporate_credit_limit_log_new where user_id = _user_id order by id desc limit 1;
      set _balance_credit_new  = _balance_credit_old + _credit_added_old;
      set _credit_added_new  = _credit_added;
      
      
     insert into if_corporate_credit_limit_log_new(user_id, balance_credit, credit_added, updated_by, partnerid, created_datetime, transaction_type, email_sent, sms_sent, Remarks, virtual_transaction, psa_id, credit_given, credit_available, tid, deposit_req_id, can_id, trx_username, wallette_type, refrence_number, description, sender_id, receiver_id, type, mobile)
     values (_user_id, _balance_credit_new, _credit_added_new, _updated_by, _partnerid, _created_datetime, _transaction_type, _email_sent, _sms_sent, _Remarks, _virtual_transaction, _psa_id, _credit_given, _credit_available, _tid, _deposit_req_id, _can_id, _trx_username, _wallette_type, _refrence_number, _description, _sender_id, _receiver_id, _type, _mobile);
      
      
      set _created_datetime_old = _created_datetime;
     
      set _done = 0;
      END LOOP loop_flight;
    CLOSE cursor_flight;
    set _done = 0;
 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `assign_user_default_commission_group` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `assign_user_default_commission_group`()
BEGIN
  DEClARE _agent_slab_type_id, _direct_agent_slab_type_id, _distributor_slab_type_id, _user_slab_count, _slab_id,
    _agent_slab_id, _direct_agent_slab_id, _distributor_slab_id, _bus_service_id, _recharge_service_id, _hotel_service_id,_User_ID, _user_bus_slab_count, _user_recharge_slab_count, _user_hotel_slab_count int(10);
  DEClARE _is_bus_enabled, _is_recharge_enabled, _is_hotel_enabled, _done, _count tinyint(1);
    declare _admin_flag varchar(50);
    
  DEClARE cursor_user CURSOR FOR SELECT User_ID, is_bus_enabled, is_recharge_enabled, is_hotel_enabled, admin_flag 
    FROM if_corporates_dtls where corporate_type = 'sub_agent';
  DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _done = 1;
    
    SELECT id into _agent_slab_type_id FROM commission_charge_slab_type where `name` = 'AGENTS';
  SELECT id into _direct_agent_slab_type_id FROM commission_charge_slab_type where `name` = 'DIRECT AGENTS';
  SELECT id into _distributor_slab_type_id FROM commission_charge_slab_type where `name` = 'DISTRIBUTORS';
  
    SELECT id into _agent_slab_id FROM commission_charge_slab where slab_type_id = _agent_slab_type_id and dflt = 1;
  SELECT id into _direct_agent_slab_id FROM commission_charge_slab where slab_type_id = _direct_agent_slab_type_id and dflt = 1;
  SELECT id into _distributor_slab_id FROM commission_charge_slab where slab_type_id = _distributor_slab_type_id and dflt = 1;
    
    SELECT id into _bus_service_id FROM prtn_service where service_name = 'bus';
  SELECT id into _recharge_service_id FROM prtn_service where service_name = 'recharge';
    SELECT id into _hotel_service_id FROM prtn_service where service_name = 'hotel';
  
    OPEN cursor_user;
    loop_user: LOOP
    FETCH cursor_user INTO _User_ID, _is_bus_enabled, _is_recharge_enabled, _is_hotel_enabled, _admin_flag;

    IF _done THEN
    LEAVE loop_user;
    END IF;
    
       if(_admin_flag = 'N') then
    update if_corporates_dtls set is_bus_enabled = 1, is_recharge_enabled = 1, is_hotel_enabled = 1 where User_ID = _User_ID;
       END IF;
       
      SELECT count(*) into _user_recharge_slab_count FROM commission_charge_user_slab where user_id = _User_ID and active = 1 and service_id = _recharge_service_id;
      SELECT count(*) into _user_bus_slab_count FROM commission_charge_user_slab where user_id = _User_ID and active = 1 and service_id = _bus_service_id;
       SELECT count(*) into _user_hotel_slab_count FROM commission_charge_user_slab where user_id = _User_ID and active = 1 and service_id = _hotel_service_id;
      
    SELECT count(*) into _count  FROM if_agent_distributor_mapping where agent_id = _User_ID;
        
         if(_admin_flag = 'Y') then
      set _slab_id = _distributor_slab_id;
    elseif(_count > 0) then
      set _slab_id = _agent_slab_id;
        else 
      set _slab_id = _direct_agent_slab_id;
        end if;
        
        if(_user_recharge_slab_count = 0) then
      insert into commission_charge_user_slab set service_id = _recharge_service_id, user_id = _user_id, slab_id = _slab_id, active = 1;
        end if;
        
        if(_user_bus_slab_count = 0) then
      insert into commission_charge_user_slab set service_id = _bus_service_id, user_id = _user_id, slab_id = _slab_id, active = 1;
        end if;

         if(_user_hotel_slab_count = 0) then
      insert into commission_charge_user_slab set service_id = _hotel_service_id, user_id = _user_id, slab_id = _slab_id, active = 1;
        end if;
    
    set _done = 0;
    END LOOP loop_user;
  CLOSE cursor_user;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `bus_partial_refund_transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `bus_partial_refund_transaction`(_tid int, _seat_id int, _company_cancellation_charge_per_seat decimal(12,2), _suppler_refunded_amount  decimal(12,2),  _company_id int, OUT refund_bal DOUBLE(15,2))
    DETERMINISTIC
BEGIN
	declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done, _agent_id, _distributor_id, 
		_agent_partner_id, _reference_no, _no_of_seats, _count int;
	declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile, _agent_name,_userType,paymentMode varchar(100);
	declare _balance_credit,_credit_added, _amount, _last_bal, _supplier_invoice_amount,
		_seat_offered_price, _supplier_charge, _company_charge, _distributor_charge, _distributor_tds, _agent_charge, _agent_tds, _seat_booking_amount decimal(12, 2);
  
        
	if(_tid > 0) then
		SELECT User_ID into _agent_id FROM trn_tranction where Tid = _tid;
		SELECT User_Type into _userType FROM trn_tranction where Tid = _tid;
		SELECT payment_mode into paymentMode FROM trn_tranction where Tid = _tid;



		SELECT distributor_id, agent_partner_id into _distributor_id, _agent_partner_id 
			FROM if_agent_distributor_mapping where agent_id = _agent_id;
            
		select reference_no, supplier_invoice_amount, no_of_seats into _reference_no, _supplier_invoice_amount, _no_of_seats 
			from bus_transaction_helper where tid_ref = _tid;

		SELECT Corp_Name into _agent_name FROM if_corporates_dtls where User_ID = _agent_id;
    
		set _updated_by = _agent_name;
		set _partnerid = _agent_partner_id;
		set _virtual_transaction = 'N';
		set _deposit_req_id = 0;
		set _transaction_type = 'GBS';
			
		-- 1. single seat cancellation
		if(_seat_id > 0) then
			update bus_passenger set is_cancelled = 1 where seat_index = _seat_id and tid_ref = _tid;

			select count(*) into _count from bus_passenger where tid_ref = _tid and is_cancelled = 0;

			if(_count = 0) then
				update bus_transaction_helper set is_cancelled = 1, status_text = 'Cancelled', status = 3 where tid_ref = _tid;
			end if;


			SELECT seat_offered_price, seat_booking_amount, supplier_charge, company_charge, distributor_charge, distributor_tds, agent_charge, agent_tds, phone_no 
				into _seat_offered_price,_seat_booking_amount, _supplier_charge, _company_charge, _distributor_charge, _distributor_tds, _agent_charge, _agent_tds, _mobile
				FROM bus_passenger where seat_index = _seat_id and tid_ref = _tid;
			
            set refund_bal= _seat_booking_amount - (_seat_offered_price - _suppler_refunded_amount - _company_cancellation_charge_per_seat);
			
			if(( _userType ="S" || _userType="C" ) && paymentMode="Corporate") then 
				-- BUS_AGENT 'BSA' bus ticket price reversal (+)
				set _amount = refund_bal;
				if(_amount <> 0) then
				set _type = 'BSAC';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against commission/charge refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_AGENT_CREDIT 'BSAC'  bus ticket commission price reversal (-)

				set _amount = _agent_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSA';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against commission/charge refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_AGENT 'BSA' bus ticket commission tds price reversal (+)

				set _amount = _agent_tds;
				if(_amount <> 0) then
					set _type = 'BSAC';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against TDS refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;	
				-- BUS_DISTRIBUTOR_CREDIT 'BSB'

				set _amount = _distributor_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSD';
					set _receiver_id = _distributor_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against commission/charge refund');
					set _user_id = _distributor_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_DISTRIBUTOR_DEBIT 'BSD'

				set _amount = _distributor_tds;
				if(_amount <> 0) then
					set _type = 'BSB';
					set _receiver_id = _distributor_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against TDS refund');
					set _user_id = _distributor_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;

				-- BUS_COMPANY_CREDIT 'BSE'

				set _amount = _company_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSV';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against commission/charge refund');
					set _user_id = _company_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_COMPANY_DEBIT 'BSV'

				set _amount = _supplier_charge;
				if(_amount <> 0) then
					set _type = 'BSE';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against supplier charge refund');
					set _user_id = _company_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _company_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks, _virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
			end if;
		-- 2. all seat cancellation
		else

			select IFNULL(supplier_invoice_amount, 0), IFNULL(supplier_charge,0), IFNULL(company_charge,0), IFNULL(distributor_charge +distributor_tds ,0), IFNULL(agent_charge +agent_tds ,0), 
			IFNULL((booking_amount + commission - supplier_commission),0), IFNULL(distributor_tds,0),  IFNULL(agent_tds,0)
			into _seat_offered_price, _supplier_charge, _company_charge, _distributor_charge, _agent_charge, 
			_seat_booking_amount, _distributor_tds, _agent_tds
			from bus_transaction_helper where tid_ref = _tid;

			SELECT phone_no into _mobile FROM bus_passenger where tid_ref = _tid limit 1;
			set refund_bal= _seat_booking_amount - (_seat_offered_price - _suppler_refunded_amount) - (_company_cancellation_charge_per_seat * _no_of_seats);
				
            if(( _userType ="S" || _userType="C" ) && paymentMode="Corporate") then  
				-- BUS_AGENT 'BSA' bus ticket price reversal (+)
				set _amount = refund_bal;
				if(_amount <> 0) then
					set _type = 'BSAC';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against ticket price refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;	
				-- BUS_AGENT_CREDIT 'BSAC'  bus ticket commission price reversal (-)

				set _amount = _agent_charge * -1;
				if(_amount <> 0) then
				set _type = 'BSA';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against agent commission/charge refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_AGENT 'BSA' bus ticket commission tds price reversal (+)

				set _amount = _agent_tds;
				if(_amount <> 0) then
					set _type = 'BSAC';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against agent TDS refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_DISTRIBUTOR_CREDIT 'BSB'

				set _amount = _distributor_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSD';
					set _receiver_id = _distributor_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against distributor commission/charge refund');
					set _user_id = _distributor_id;

				
					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;

				-- BUS_DISTRIBUTOR_DEBIT 'BSD'

				set _amount = _distributor_tds;
				if(_amount <> 0) then
					set _type = 'BSB';
					set _receiver_id = _distributor_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against distributor TDS refund');
					set _user_id = _distributor_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;

				-- BUS_COMPANY_CREDIT 'BSE'

				set _amount = _company_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSV';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against company commission/charge refund');
					set _user_id = _company_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;

				-- BUS_COMPANY_DEBIT 'BSV'

				set _amount = _supplier_charge;
				if(_amount <> 0) then
					set _type = 'BSE';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against supplier charge refund');
					set _user_id = _company_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _company_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks, _virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
			end if;
			update bus_passenger set is_cancelled = 1 where tid_ref = _tid;
			update bus_transaction_helper set is_cancelled = 1, status_text = 'Cancelled', status = 3, refund_amount = refund_bal, is_refunded = 1 where tid_ref = _tid;
		end if;
	end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `bus_refund_transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `bus_refund_transaction`(_tid int)
    DETERMINISTIC
BEGIN
  declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done int;
  declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile varchar(100);
  declare _balance_credit,_credit_added, _amount, _last_bal decimal(12, 2);
              
  DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
    partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile 
        from if_corporate_credit_limit_log 
        where tid = _tid;
  DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
  if(_tid > 0) then
    set _Done = 0;
    OPEN cursor_credit_limit;
    loop_credit_limit: LOOP
      FETCH cursor_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
      _partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type, _mobile;
    
      IF _Done THEN
      LEAVE loop_credit_limit;
      END IF;
      
      set _amount = _credit_added * -1;
      
      select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
      update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
      
      if(_type = 'BSA') then
      set _type = 'BSAC';
      elseif(_type = 'BSB') then
      set _type = 'BSD';
      elseif(_type = 'BSE') then
      set _type = 'BSV';
      elseif(_type = 'BSAC') then
      set _type = 'BSA';
      elseif(_type = 'BSD') then
      set _type = 'BSB';
      elseif(_type = 'BSV') then
      set _type = 'BSE';
      end if;
    
      INSERT INTO if_corporate_credit_limit_log 
      (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
      VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),CONCAT(_Remarks, ' refund'),_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
     
      set _Done = 0;
    END LOOP loop_credit_limit;
    CLOSE cursor_credit_limit;
  end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `clear_database` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `clear_database`(status tinyint(1))
BEGIN
if(status = 1) then

        
        truncate travlogy_productioncache.air_avail_cache;
        truncate travlogy_productioncache.air_compressed_response;
        truncate travlogy_productioncache.air_compressed_response1;
        truncate travlogy_productioncache.airfarecalender;
       truncate travlogy_productioncache.airfarecalenderhit;
       truncate travlogy_productioncache.airfarecalender_request;
       truncate travlogy_productioncache.availrequest_web;
       truncate travlogy_productioncache.availrequest_webconnect;
       truncate travlogy_productioncache.cache_block_mst;
       truncate travlogy_productioncache.pnrrequest_web;
       truncate travlogy_productioncache.tbo_session_master;
       
        
        truncate commission_master.air_fare_details;
        truncate commission_master.air_fare_details_codeshare;
        truncate commission_master.air_fare_details_corp;
        truncate commission_master.air_fare_details_corp_codeshare;
        truncate commission_master.prtn_client_commission_mst_new;
        truncate commission_master.prtn_client_commission_mst_new_codeshare;
       
       
        
        truncate travlogy_productiondb.additional_service_request_web;
        truncate travlogy_productiondb.additional_service_response_web;
        truncate travlogy_productiondb.air_fare_details;
        truncate travlogy_productiondb.air_fare_details_codeshare;
        truncate travlogy_productiondb.air_fare_details_corp;
        truncate travlogy_productiondb.air_fare_details_corp_codeshare;
        truncate travlogy_productiondb.air_fare_diff;
        truncate travlogy_productiondb.air_rules;
        truncate travlogy_productiondb.arz_desiya_etourCity;
        truncate travlogy_productiondb.arzoo_partner;
        truncate travlogy_productiondb.bus_booking_remarks;
        truncate travlogy_productiondb.bus_city_master;
        truncate travlogy_productiondb.bus_discount_master;
        truncate travlogy_productiondb.bus_passenger;
        truncate travlogy_productiondb.bus_supplier_master;
        truncate travlogy_productiondb.bus_ticket_cancellation;
        truncate travlogy_productiondb.bus_ticket_cancel_policy;
        truncate travlogy_productiondb.bus_transaction_helper;
       
        truncate travlogy_productiondb.commission_charge_agent;
        truncate travlogy_productiondb.commission_charge_company_to_directagent;
        truncate travlogy_productiondb.commission_charge_company_to_distributor;
        truncate travlogy_productiondb.commission_charge_distributor_to_agent;
        
        
        truncate travlogy_productiondb.commission_charge_supplier_to_company;
        truncate travlogy_productiondb.commission_charge_user_slab;
        -- truncate travlogy_productiondb.commission_charge_user_slab_20210115;
        truncate travlogy_productiondb.dmt_beneficiary;
        -- truncate travlogy_productiondb.dmt_beneficiary_backup;
        truncate travlogy_productiondb.dmtcommissionslabdetails;
        truncate travlogy_productiondb.dmtcommissionslabid_userid;
        
        
        truncate travlogy_productiondb.dmt_remitter;
        truncate travlogy_productiondb.dmttaxsettings;
        truncate travlogy_productiondb.dmt_transaction_request_log;
       
        truncate travlogy_productiondb.dmttransactions;
        truncate travlogy_productiondb.dmtvendors;
        truncate travlogy_productiondb.dmtvendorsettings;
        truncate travlogy_productiondb.flight_lead;
       
        
        
        
        truncate travlogy_productiondb.if_agent_distributor_incentive_given;
        truncate travlogy_productiondb.if_agent_distributor_incentive_master;
        truncate travlogy_productiondb.if_agent_distributor_mapping;
        truncate travlogy_productiondb.if_air_meal_master;
        truncate travlogy_productiondb.if_bank_dtls_mst;
        
        
        truncate travlogy_productiondb.if_corporate_class_master;
        truncate travlogy_productiondb.if_corporate_credit_limit_log;
        truncate travlogy_productiondb.if_corporate_credit_limit_log_dmt;
       
        truncate travlogy_productiondb.if_corporate_credit_limit_log_helper;
        truncate travlogy_productiondb.if_corporate_credit_limit_log_irctc;
        truncate travlogy_productiondb.if_corporate_credit_limit_request;
         truncate travlogy_productiondb.if_corporate_credit_master;
         truncate travlogy_productiondb.if_corporate_credit_master_ref;
        
         truncate travlogy_productiondb.if_corporate_gst_details;
         truncate travlogy_productiondb.if_corporates_di_credit_psa;
         -- truncate travlogy_productiondb.if_corporates_dtls;

		-- INSERT INTO `if_corporates_dtls`VALUES('Buzzholidayz Company Staff', 1, 'BUZZStaff00001', 'buzz', '*CA30621943C678C75BF3818EE3F41564CA407F46', NULL, 'Mr', 'buzz', ' ', 'buzz', 'Noida', 'kg@oari.co', 'India', '201301', '01212771234', '9999999999', ' ', 'jfYQzke6RQJqpy9', '2007-12-01 00:00:00', '2007-12-01 00:00:00', '2007-12-01 00:00:00', '2021-03-05 17:22:47', 0, 'M', 'MAHARASHTRA', '1974-11-28', 'Y', 60.60, 0.00, 0.00, 'company', ' ', ' ', ' ', ' ', 'N', 1025, 1026, 'A', 1002, 'PANNUMBER', '', '123', 1, 1, 'N', 20.00, '415.png', 5, '', NULL, '', NULL, 'Y', 'N', 'GSTNumber', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0, 0, 0, '0', 1, 1, NULL, 0, 0), 
          -- ('Travlogy Demo-Sub Agent', 415, 'BUZZ0001', 'demos', '*F4E126E4DAA4D893F4FE7FE545AECE5E5328A45C', NULL, 'Mr', 'Dev', 'Oari', 'Travlogy.com', 'Noida', 'kg@oari.co', 'India', '201301', '01212771234', '9910923489', ' ', 'jfYQzke6RQJqpy9', '2007-12-01 00:00:00', '2007-12-01 00:00:00', '2007-12-01 00:00:00', '2021-02-13 13:33:00', 1, 'M', 'MAHARASHTRA', '0000-00-00', 'Y', 0.00, 0.00, 0.00, 'sub_agent', ' ', ' ', ' ', ' ', 'N', 1030, 415, 'A', 1002, 'PANNUMBER', '', '123', 1, 1, 'N', 20.00, 'NA', 5, '', NULL, '', NULL, '1', 'N', 'GSTNumber', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 0, 1, 'owned', 0, 1, NULL, 1, 1);
		 -- INSERT INTO `if_corporates_dtls` 
 -- (`Corp_Name`,`User_ID`,`UserIdentity`,`UserName`,`Password`,`unecpwd`,`password_xml`,`title`,`FirstName`,`LastName`,`Address`,`CityName`,`email`,`CountryName`,`Pincode`,`LandLineNumber`,`MobileNumber`,`alternateNo`,`Activation_code`,`Created_date`,`Activation_date`,`Modified_date`,`last_login`,`status`,`Gender`,`StateName`,`DOB`,`corporate_login`,`balance_credit`,`balance_credit_dmt`,`balance_credit_irctc`,`corporate_type`,`ref_name1`,`ref_name2`,`ref_contactno1`,`re_contactno2`,`admin_flag`,`agent_id`,`agent_discount_id`,`user_class`,`partner_id`,`pannumber`,`Remarks`,`account_code`,`ref_id`,`zonal_id`,`virtual_user`,`TDS`,`psa_logo`,`subuser_limitation`,`pan_proof`,`pan_proof_back`,`residence_proof`,`residence_proof_back`,`verify_proof`,`asked_tourcode`,`GSTNumber`,`bank_name`,`issued_check_favor`,`bank_acc_no`,`bank_branch`,`credit_limit`,`Mobile_Number`,`service_tax_number`,`service_tax_percentage`,`LandLine_Number`,`aepsAgentUuid`,`Pin_code`,`rbl_agent_id`,`mobileWareUuid`,`district`,`secureAgentUuid`,`kyc_status`,`is_general_enabled`,`is_irctc_pg_enabled`,`is_dmt_enabled`,`office_space_type`,`is_iata_registration`,`is_transaction_enabled`,`website`,`is_recharge_enabled`,`is_bus_enabled`,`iata_registration_number`,`iata_document_path`,`is_hotel_enabled`,`is_aadhaarpay_enabled`)
 -- VALUES('Air Paradise Company Staff', 1, 'BUZZStaff00001', 'buzz', '*CA30621943C678C75BF3818EE3F41564CA407F46', NULL, NULL, 'Mr', 'buzz', ' ', 'buzz', 'Noida', 'kg@oari.co', 'India', '201301', '01212771234', '9999999999', ' ', 'jfYQzke6RQJqpy9', '2007-12-01 00:00:00', '2007-12-01 00:00:00', '2007-12-01 00:00:00', '2021-03-05 17:22:47', '', 0, 'M', 'MAHARASHTRA', '1974-11-28', 'Y', 60.60, 0.00, 0.00, 'company', ' ', ' ', ' ', ' ', 'N', 1025, 1026, 'A', 1002, 'PANNUMBER', '', '123', 1, 1, 'N', 20.00, '415.png', 5, '', NULL, '', NULL, 'Y', 'N', 'GSTNumber', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 0, 0, 0, '0', 1, 1, NULL, 0, 0, '', '', 0, 0), 
          -- ('Travlogy Demo-Sub Agent', 415, 'BUZZ0001', 'demos', '*F4E126E4DAA4D893F4FE7FE545AECE5E5328A45C', NULL, NULL, 'Mr', 'Dev', 'Oari', 'Travlogy.com', 'Noida', 'kg@oari.co', 'India', '201301', '01212771234', '9910923489', ' ', 'jfYQzke6RQJqpy9', '2007-12-01 00:00:00', '2007-12-01 00:00:00', '2007-12-01 00:00:00', '2021-02-13 13:33:00', '', 1, 'M', 'MAHARASHTRA', '0000-00-00', 'Y', 0.00, 0.00, 0.00, 'sub_agent', ' ', ' ', ' ', ' ', 'N', 1030, 415, 'A', 1002, 'PANNUMBER', '', '123', 1, 1, 'N', 20.00, 'NA', 5, '', NULL, '', NULL, '1', 'N', 'GSTNumber', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 0, 1, 'owned', 0, 1, NULL, 1, 1, '', '', 0, 0);
          
          -- ALTER TABLE if_corporates_dtls AUTO_INCREMENT=1001;




        truncate travlogy_productiondb.if_corporates_others_dtls;
        truncate travlogy_productiondb.if_corporates_user_markup;
        truncate travlogy_productiondb.if_farerule_travlogy_charges;
        truncate travlogy_productiondb.if_flight_exception_mst;
        truncate travlogy_productiondb.if_guest_dtls;
        
        
        
        
       
      
        truncate travlogy_productiondb.if_sales_representative_master;
        
        truncate travlogy_productiondb.if_subpsa_details;
        truncate travlogy_productiondb.if_user_dtls;
        truncate travlogy_productiondb.ipadd_list;
        truncate travlogy_productiondb.json_to_array_helper;
        truncate travlogy_productiondb.login_dtls;
        truncate travlogy_productiondb.log_transaction_status_update;
        truncate travlogy_productiondb.package_category_master;
        truncate travlogy_productiondb.partner_site_address;

        insert into travlogy_productiondb.partner_site_address(partnerid, siteaddress, orderby) values('1002','ap.tours','0');


        truncate travlogy_productiondb.pnrrequest_web_cancel;
        truncate travlogy_productiondb.price_request_web;
        truncate travlogy_productiondb.price_response_web;
        truncate travlogy_productiondb.processlock;
        truncate travlogy_productiondb.product_access_master;
        truncate travlogy_productiondb.prtn_cancellation_charges;
        truncate travlogy_productiondb.prtn_client_commission_mst_bus;
       
       
        truncate travlogy_productiondb.prtn_client_commission_mst_new;
        truncate travlogy_productiondb.prtn_client_commission_mst_new_codeshare;
        truncate travlogy_productiondb.prtn_client_ip_mst;
         -- truncate travlogy_productiondb.prtn_client_mst;


-- insert into travlogy_productiondb.prtn_client_mst 
-- (`client_id`,`client_name`,`client_password`,`servicegiven`,`booking_emails`,`email_header`,`email_footer`,`email_footer1`,`smtp_address`,`nder_email_id`,`sender_email_password`,`eticket_lcc_htmlfilename`,`eticket_gds_htmlfilenane`,`ticket_logo`,`psa_module`,`wl_partnerid`,`partner_siteaddress`,`account_code`,`new_header`,`new_footer`,`loginheader`,`newhomepage`,`newhomepage1`,`subheader_show`,`own_partner`,`virtual_management`,`First_Name`,`Last_Name`,`Address`,`CityName`,`StateName`,`CountryName`,`Pin_code`,`Mobile_Number`,`LandLine_Number`,`email`,`TDS_Charge_flag`,`sales_representative_id`,`commission_group_id`,`partnername`,`agent_desc`,`payment_gateway_name`,`partner_cs_number`,`site_title`,`client_display_name`,`zonal_id`,`master_user_id`,`TDS`,`pan_proof`,`distributor_module`,`gst_charge`,`send_booking_sms`,`send_booking_email`,`Stax_Charge_flag`,`client_ipaddress`,`smtp_port`,`description`,`keywords`,`additional_tax`,`logo`)
-- values ('1001','Buzzholidayz B2B','*C354A4806850CE93B03CC4CA07961A6D4C1A0EB6','whitelabel','no-reply@buzzholidayz.com','<tr>\n   <td colspan=2>\n        <table width=\"90%\" align=left cellpadding=0 cellspacing=0>\n          <tr>\n              <td valign=top width=50% align=left>\n                  <img src=\"http://www.buzzholidayz.com/image/logo.gif\">\n               </td>\n                 <td valign=top align=right width=40%>\n                     <img src=\"http://www.buzzholidayz.com/image/contact_details.gif\" >\n               </td>                           \n          </tr>\n         </table>    \n  </td>\n </tr>\n <tr>\n  <td colspan=2> \n       Dear <b><userName></b>,\n   </td>\n </tr>\n <tr>\n  <td colspan=2 height=10>\n  </td>\n </tr>\n <tr>\n  <td colspan=2>\n        Thank you for choosing <b>www.buzzholidayz.com</b>\n     </td>\n </tr>','<tr>\r\n    <td colspan=2 height=10></td>\r\n</tr>\r\n','<tr><td colspan=2>\n   <br><font color=\"red\">Airlines may change their prices any minute. This fare is not guaranteed until the Airline PNR is generated. Generation of a Transaction ID (TID) is the confirmation of booking request and payment received by www.buzzholidayz.com and under no circumstances, is it equivalent to Buzzholidayz\'s final purchase price of respective Air ticket.<br>There might be situations, where the fare displayed may increase by the time purchase is made with the respective Airline. In this event, www.buzzholidayz.com will revert to you with the new fare or alternate options regarding your flight booking.</font>\n <br><br><br>Thank you <br> <b> www.buzzholidayz.com </b>\n </td></tr>','smtp.gmail.com','no-reply@www.buzzholidayz.com','%Oari100%','eticket_travlogy_lcc.htm','eticket_travlogy_lcc.htm','company_logo.png','Y','1001','www.buzzholidayz.com',' ','http://localhost:8080/partner_header/1001/travlogy_header.jsp','http://localhost:8080/partner_header/1001/travlogy_footer.jsp','/1001/travlogy_homepage.jsp','/WEB-INF/homepages/travlogy_homepage.jsp','/WEB-INF/homepages/travlogy_homepage.jsp','N','N','N',' ',' ',NULL,' ',' ',' ',' ',' ',' ',' ','N','-1','0','Buzzholidayz  B2B','B2C','Buzzholidayz','022-67134444',':: BUZZHOLIDAYZ.COM ::','Travlogy','0','0','10.000',NULL,'N','0.00',NULL,NULL,NULL,NULL,NULL,'Oari Holidays is a one-stop shop for all your air travel requirements. travlogy offers you the best deals across all major domestic and international airlines.','cheap air tickets, cheap airline deals,cheap ticket, cheap tickets, discount ticket, discount airfare, discounted fares,cheap flights,online booking,travlogy flights,travlogy fare, Oari Holidays', (`client_id`,`client_name`,`client_password`,`servicegiven`,`booking_emails`,`email_header`,`email_footer`,`email_footer1`,`smtp_address`,`nder_email_id`,`sender_email_password`,`eticket_lcc_htmlfilename`,`eticket_gds_htmlfilenane`,`ticket_logo`,`psa_module`,`wl_partnerid`,`partner_siteaddress`,`account_code`,`new_header`,`new_footer`,`loginheader`,`newhomepage`,`newhomepage1`,`subheader_show`,`own_partner`,`virtual_management`,`First_Name`,`Last_Name`,`Address`,`CityName`,`StateName`,`CountryName`,`Pin_code`,`Mobile_Number`,`LandLine_Number`,`email`,`TDS_Charge_flag`,`sales_representative_id`,`commission_group_id`,`partnername`,`agent_desc`,`payment_gateway_name`,`partner_cs_number`,`site_title`,`client_display_name`,`zonal_id`,`master_user_id`,`TDS`,`pan_proof`,`distributor_module`,`gst_charge`,`send_booking_sms`,`send_booking_email`,`Stax_Charge_flag`,`client_ipaddress`,`smtp_port`,`description`,`keywords`,`additional_tax`,`logo`)),
-- ('1002','Buzzholidayz PSA','*0BA393B812FA77F5C34907B56181C0D614AA35E9','whitelabel','no-reply@buzzholidayz.com','<tr>     <td colspan=2>          Dear <b><userName></b>,     </td>  </tr>  <tr>      <td colspan=2 height=10>    </td>  </tr>  <tr>      <td colspan=2>          Thank you for choosing <b>www.buzzholidayz.com</b>   </td>  </tr>','<tr>\r\n <td colspan=2 height=10></td>\r\n</tr>\r\n\r\n','<tr><td colspan=2>\n   <br><font color=\"red\">Airlines may change their prices any minute. This fare is not guaranteed until the Airline PNR is generated. Generation of a Transaction ID (TID) is the confirmation of booking request and payment received by www.buzzholidayz.com and under no circumstances, is it equivalent to Buzzholidayz\'s final purchase price of respective Air ticket.<br>There might be situations, where the fare displayed may increase by the time purchase is made with the respective Airline. In this event, Buzzholidayz will revert to you with the new fare or alternate options regarding your flight booking.</font>\n   <br><br>For assistance please email <b>support@buzzholidayz.com </b> <br>Wish you a Happy Journey<br>Thank you <br> <b> www.buzzholidayz.com </b>\n </td></tr>','smtp.gmail.com','no-reply@www.buzzholidayz.com','%Oari100%','eticket_lcc.htm','eticket_lcc.htm','company_logo.png','Y','1002','www.buzzholidayz.com',' ','http://localhost:8080/partner_header/1002/Header.jsp','http://localhost:8080/partner_header/1002/Footer.jsp','/1002/Header.jsp','/WEB-INF/registration/Cologin_silver.jsp','/WEB-INF/homepages/corporate_homepage.jsp','Y','Y','N',' ',' ',NULL,' ',' ',' ',' ',' ',' ',' ','Y','-1','0','Buzzholidayz PSA','PSA','Buzzholidayz','022-67134444',':: BUZZHOLIDAYZ.COM ::','Travlogy','0','0','10.000',NULL,'N','0.00',NULL,NULL,NULL,NULL,NULL,'Oari Holidays is a one-stop shop for all your air travel requirements. travlogy offers you the best deals across all major domestic and international airlines.','cheap air tickets, cheap airline deals,cheap ticket, cheap tickets, discount ticket, discount airfare, discounted fares,cheap flights,online booking,travlogy flights,travlogy fare, Oari Holidays', (`client_id`,`client_name`,`client_password`,`servicegiven`,`booking_emails`,`email_header`,`email_footer`,`email_footer1`,`smtp_address`,`nder_email_id`,`sender_email_password`,`eticket_lcc_htmlfilename`,`eticket_gds_htmlfilenane`,`ticket_logo`,`psa_module`,`wl_partnerid`,`partner_siteaddress`,`account_code`,`new_header`,`new_footer`,`loginheader`,`newhomepage`,`newhomepage1`,`subheader_show`,`own_partner`,`virtual_management`,`First_Name`,`Last_Name`,`Address`,`CityName`,`StateName`,`CountryName`,`Pin_code`,`Mobile_Number`,`LandLine_Number`,`email`,`TDS_Charge_flag`,`sales_representative_id`,`commission_group_id`,`partnername`,`agent_desc`,`payment_gateway_name`,`partner_cs_number`,`site_title`,`client_display_name`,`zonal_id`,`master_user_id`,`TDS`,`pan_proof`,`distributor_module`,`gst_charge`,`send_booking_sms`,`send_booking_email`,`Stax_Charge_flag`,`client_ipaddress`,`smtp_port`,`description`,`keywords`,`additional_tax`,`logo`)),
-- ('111001','Buzzholidayz DSA','*EA4646656A8863544664654FAA919EBD586815E7','whitelabel','no-reply@buzzholidayz.com','<tr>   <td colspan=2><table width=\"90%\" align=left cellpadding=0 cellspacing=0><tr><td valign=top width=50% align=left><img src=\"http://www.buzzholidayz.com/partner_header/image/111001/logo.jpg\"></td><td valign=top align=right width=40%></td></tr></table></td></tr><tr><td colspan=2>Dear <b>customer</b></td></tr><tr><td colspan=2 height=10></td></tr><tr><td colspan=2>Thank you for choosing <b>www.buzzholidayz.com</b></td></tr>','<tr> <td colspan=2 height=10></td></tr><tr><td colspan=2>Please note, there is a minor chance that seats are not available or confirmed on the requested flight. In that case, the amount in full shall be reversed to your account immediately</td></tr>','<tr><td colspan=2><br>For assistance please email <b>support@buzzholidayz.com</b><br>Wish you a Happy Journey<br>Thanks & Regards ,<br><br>Team<br><b>www.buzzholidayz.com</b></td></tr>','smtp.gmail.com','no-reply@www.buzzholidayz.com','%Oari100%','eticket_lcc.htm','eticket_lcc.htm','company_logo.png','Y','111001','www.buzzholidayz.com','111001','http://localhost:8080/partner_header/111001/Header.jsp','http://localhost:8080/partner_header/111001/Footer.jsp','/WEB-INF/homepages/DSA_Homepage.jsp','/WEB-INF/registration/Cologin_silver.jsp','/WEB-INF/homepages/DSA_Homepage.jsp','Y','N','N','RAVIKANTH','PYNDA','Veda Payment Solutions\r\n1-8-747/2&3, Behind Moon Cafe\r\nOld Nallakunta','Hyderabad','Telangana','India','500044','9160392345','9160392345','kg@oari.co','N','3','415','Buzzholidayz DSA','Agents','Buzzholidayz','9160392345',':: BUZZHOLIDAYZ.COM ::','BUZZ','0','0','3.750','ASPPK2377K','Y','0.00',NULL,NULL,NULL,NULL,NULL,'Oari Holidays is a one-stop shop for all your air travel requirements. travlogy offers you the best deals across all major domestic and international airlines.','cheap air tickets, cheap airline deals,cheap ticket, cheap tickets, discount ticket, discount airfare, discounted fares,cheap flights,online booking,travlogy flights,travlogy fare, Oari Holidays', (`client_id`,`client_name`,`client_password`,`servicegiven`,`booking_emails`,`email_header`,`email_footer`,`email_footer1`,`smtp_address`,`nder_email_id`,`sender_email_password`,`eticket_lcc_htmlfilename`,`eticket_gds_htmlfilenane`,`ticket_logo`,`psa_module`,`wl_partnerid`,`partner_siteaddress`,`account_code`,`new_header`,`new_footer`,`loginheader`,`newhomepage`,`newhomepage1`,`subheader_show`,`own_partner`,`virtual_management`,`First_Name`,`Last_Name`,`Address`,`CityName`,`StateName`,`CountryName`,`Pin_code`,`Mobile_Number`,`LandLine_Number`,`email`,`TDS_Charge_flag`,`sales_representative_id`,`commission_group_id`,`partnername`,`agent_desc`,`payment_gateway_name`,`partner_cs_number`,`site_title`,`client_display_name`,`zonal_id`,`master_user_id`,`TDS`,`pan_proof`,`distributor_module`,`gst_charge`,`send_booking_sms`,`send_booking_email`,`Stax_Charge_flag`,`client_ipaddress`,`smtp_port`,`description`,`keywords`,`additional_tax`,`logo`));



        truncate travlogy_productiondb.prtn_convenience_mst;
        truncate travlogy_productiondb.prtn_octax_master;
        truncate travlogy_productiondb.prtn_paymentmode_mst;
        
         truncate travlogy_productiondb.prtn_services_mst;

         insert into travlogy_productiondb.prtn_services_mst(partner_id, service_avail, service_option, display_order) 
            values('1002','Flights','flights','0'), ('1002','Money Transfer','moneytransfer','1'), ('1002','Recharge','recharge','2'), ('1002','Bus','buses','3'), ('1002','Hotels','hotels','4');



        truncate travlogy_productiondb.prtn_topup_mst;
        truncate travlogy_productiondb.prtn_transaction_fee_master;
        truncate travlogy_productiondb.query_master_cs;
        truncate travlogy_productiondb.query_remark;
        truncate travlogy_productiondb.recharge_transaction_helper;
        truncate travlogy_productiondb.superDestributorChild;
        truncate travlogy_productiondb.superdestributorchild;
        truncate travlogy_productiondb.superdestributormaster;
       
       
       
        
        truncate travlogy_productiondb.supplier_service_category_map;
        truncate travlogy_productiondb.supplier_service_category_slab;
        truncate travlogy_productiondb.supplier_service_category_slab_map;
        truncate travlogy_productiondb.supplier_service_category_sub_category_map;
        truncate travlogy_productiondb.supplier_service_map;
        
        truncate travlogy_productiondb.tbo_session_master;
        truncate travlogy_productiondb.tds_file_master;
        truncate travlogy_productiondb.tds_quarter_master;
        truncate travlogy_productiondb.transaction_refrenceno_generator;
       
       
       
       
        truncate travlogy_productiondb.trn_imagica_pax_master;
        truncate travlogy_productiondb.trn_int_air_psngr_dtls;
        truncate travlogy_productiondb.trn_offline_business;
        truncate travlogy_productiondb.trn_offline_business_child;
        
        truncate travlogy_productiondb.trn_red_transaction;
        truncate travlogy_productiondb.trn_red_transaction_remark;
        truncate travlogy_productiondb.trn_remarks_dtl;
        truncate travlogy_productiondb.trn_summary_mst;
        truncate travlogy_productiondb.trn_supplier_commission_mst;
        truncate travlogy_productiondb.trn_supplier_credit_card_mst;
        truncate travlogy_productiondb.trn_supplier_mst;
        truncate travlogy_productiondb.trn_tid_payment_master;
        truncate travlogy_productiondb.trn_topup_amount;
        truncate travlogy_productiondb.trn_tranction;
        truncate travlogy_productiondb.trn_transaction_fee_master;
        truncate travlogy_productiondb.trn_transaction_status;
        
         truncate travlogy_productiondb.trn_air_cancellation_master;
        truncate travlogy_productiondb.trn_air_cancellation_master_details;
        truncate travlogy_productiondb.trn_air_cancellation_master_details_status;
        truncate travlogy_productiondb.trn_air_fare_dtls;
        truncate travlogy_productiondb.trn_air_fare_dtls_additional;
        truncate travlogy_productiondb.trn_air_fare_dtls_additional_child;
       
       
        truncate travlogy_productiondb.trn_air_fare_supplier;
        truncate travlogy_productiondb.trn_air_flight_details;
        truncate travlogy_productiondb.trn_air_passenger_save_master;
        truncate travlogy_productiondb.trn_air_pnr_details;
        truncate travlogy_productiondb.trn_air_psngr_dtls;
        truncate travlogy_productiondb.trn_air_psngr_fare_dtls;
        truncate travlogy_productiondb.trn_attachment_dtl;
        truncate travlogy_productiondb.trn_block_credit_cards;
        truncate travlogy_productiondb.trn_booking_sms_master;
        truncate travlogy_productiondb.trn_delivery_address_dtls;
        truncate travlogy_productiondb.trn_distributor_di_master;
        truncate travlogy_productiondb.trn_distributor_incentive_master;
        truncate travlogy_productiondb.trn_eticket_dtl;
        truncate travlogy_productiondb.trn_gst_details;
        truncate travlogy_productiondb.trn_hold_pnr_dtl;
        truncate travlogy_productiondb.trn_hotel_details;
        truncate travlogy_productiondb.trn_imagica_cancellation_master;
        truncate travlogy_productiondb.trn_imagica_details;
        
        -- aadhaarpay
        truncate travlogy_productiondb.aadharpay_agent_merchant_code;
        truncate travlogy_productiondb.aadharpay_transaction_helper;
        truncate travlogy_productiondb.bene_name_verify;
        
        -- fixed departure
        truncate travlogy_productiondb.fixed_departure_agent_markup;
        truncate travlogy_productiondb.fixed_departure_cancellation_details;
        truncate travlogy_productiondb.fixed_departure_cancellation_master;
        truncate travlogy_productiondb.fixed_departure_customer_details;
        truncate travlogy_productiondb.fixed_departure_distributor_markup;
        truncate travlogy_productiondb.fixed_departure_flight;
        truncate travlogy_productiondb.fixed_departure_pnr;
        truncate travlogy_productiondb.fixed_departure_supplier_regisration;
        truncate travlogy_productiondb.fixed_departure_ticket_details;
        truncate travlogy_productiondb.fixed_departure_travel_offer_master;
       
       -- irctc tables
       truncate travlogy_productiondb.irctc_agent_map;
       truncate travlogy_productiondb.irctc_cancel_refund;
       truncate travlogy_productiondb.irctc_daily_booking;
       truncate travlogy_productiondb.irctc_failed_txn_refund;
       truncate travlogy_productiondb.irctc_tdr_refund;
       truncate travlogy_productiondb.irctc_transaction_helper;
       truncate travlogy_productiondb.irctc_upload_file_process_log;
       
       -- kafila tables
       truncate travlogy_productiondb.kafila_booking_status;
       truncate travlogy_productiondb.kafila_session_master;
       
       -- package tables
       truncate travlogy_productiondb.package_category_map;
       truncate travlogy_productiondb.package_category_request_data;
       truncate travlogy_productiondb.package_history;
       truncate travlogy_productiondb.package_hotel_info;
       truncate travlogy_productiondb.package_hotel_info_detail;
       truncate travlogy_productiondb.package_itinerary_subelement_master;
       truncate travlogy_productiondb.package_itineraty_master;
       truncate travlogy_productiondb.package_master;
       
       -- payment tables
       truncate travlogy_productiondb.prtn_payment_configuration;
       
       -- supplier credential table
       truncate travlogy_productiondb.if_lcc_supplier_master;
       INSERT INTO `if_lcc_supplier_master` VALUES (5,'tbo','ANUPAMEB','ANUPAMEB@123','ApiIntegrationNew','TRAVEL BOUTIQUE ONLINE','Delhi','YES','2019-12-28 04:53:07',NULL,NULL,'NA',' ','Normal');
       
        select 'DONE';
else
        select 'PLEASE TRY';
end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `clear_hotel_static_data` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `clear_hotel_static_data`()
BEGIN
	delete from  hotel_address;
	delete from  hotel_address_line;
	delete from  hotel_attribute;
	delete from  hotel_award;
	delete from  hotel_basic_property_info;
	delete from  hotel_contact_number;
	delete from  hotel_country_name;
	delete from  hotel_policy;
	delete from  hotel_position;
	delete from  hotel_room;
	delete from  hotel_room_facility;
	delete from  hotel_room_view;
	delete from  hotel_special_tag;
	delete from  hotel_sub_section;
	delete from  hotel_text;
	delete from  hotel_theme;
	delete from  hotel_vendor_message;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `dmt_process_pending_txn` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `dmt_process_pending_txn`(_tid int, _issuccess tinyint(1))
    DETERMINISTIC
BEGIN
	if(_issuccess = 1) then
		update dmttransactions set txn_status_code = 1, txn_status = "Transaction Successful" where tid_ref = _tid and txn_status_code <> 1 and txn_status_code <> 0;
	else
		update dmttransactions set txn_status_code = 0, txn_status = "Transaction Refunded" where tid_ref = _tid and txn_status_code <> 1 and txn_status_code <> 0;
		call dmt_refund_transaction(_tid);
	end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `dmt_refund_transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `dmt_refund_transaction`(_tid int)
    DETERMINISTIC
BEGIN
	declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done int;
	declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile varchar(100);
	declare _balance_credit,_credit_added, _amount, _last_bal decimal(12, 2);

	DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
		partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile 
        from if_corporate_credit_limit_log 
        where tid = _tid;
	DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
    if(_tid > 0) then
		set _Done = 0;
		OPEN cursor_credit_limit;
			loop_credit_limit: LOOP
				FETCH cursor_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
					_partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type, _mobile;
			
				IF _Done THEN
					LEAVE loop_credit_limit;
				END IF;
              
				set _amount = _credit_added * -1;
                
                select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
				update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
                
                if(_type = 'MTA') then
					set _type = 'MTAC';
                elseif(_type = 'MTB') then
					set _type = 'MTD';
				elseif(_type = 'MTE') then
					set _type = 'MTV';
				elseif(_type = 'MTAC') then
					set _type = 'MTA';
                elseif(_type = 'MTD') then
					set _type = 'MTB';
				elseif(_type = 'MTV') then
					set _type = 'MTE';
                end if;
		
				INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),CONCAT(_Remarks, ' refund'),_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid, _mobile);
			 
				set _Done = 0;
			END LOOP loop_credit_limit;
		CLOSE cursor_credit_limit;
      end if; 
	
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `fully_refund_transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `fully_refund_transaction`(_tid int, _service_type varchar(20))
    DETERMINISTIC
BEGIN
  declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done int;
  declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile varchar(100);
  declare _balance_credit,_credit_added, _amount, _last_bal decimal(12, 2);
              
  DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
    partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile 
        from if_corporate_credit_limit_log 
        where tid = _tid;
  DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
	if(_tid > 0) then
	  set _Done = 0;
	  OPEN cursor_credit_limit;
		loop_credit_limit: LOOP
		  FETCH cursor_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
			_partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type, _mobile;
		
		  IF _Done THEN
			LEAVE loop_credit_limit;
		  END IF;
		  
		  set _amount = _credit_added * -1;
		  
		  select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
		  update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
		  
          
          if(_service_type = 'moneytransfer') then
				if(_type = 'MTA') then
					set _type = 'MTAC';
				  elseif(_type = 'MTB') then
					set _type = 'MTD';
				  elseif(_type = 'MTE') then
					set _type = 'MTV';
				  elseif(_type = 'MTAC') then
					set _type = 'MTA';
				  elseif(_type = 'MTD') then
					set _type = 'MTB';
				  elseif(_type = 'MTV') then
					set _type = 'MTE';
				  end if;
          elseif(_service_type = 'recharge') then
			  if(_type = 'RCA') then
				set _type = 'RCAC';
			  elseif(_type = 'RCB') then
				set _type = 'RCD';
			  elseif(_type = 'RCE') then
				set _type = 'RCV';
			  elseif(_type = 'RCAC') then
				set _type = 'RCA';
			  elseif(_type = 'RCD') then
				set _type = 'RCB';
			  elseif(_type = 'RCV') then
				set _type = 'RCE';
			  end if;
			elseif(_service_type = 'aadhaarpay') then
             if(_type = 'APA') then
				set _type = 'APAC';
			  elseif(_type = 'APB') then
				set _type = 'APD';
			  elseif(_type = 'APE') then
				set _type = 'APV';
			  elseif(_type = 'APAC') then
				set _type = 'APA';
			  elseif(_type = 'APD') then
				set _type = 'APB';
			  elseif(_type = 'APV') then
				set _type = 'APE';
			  end if;
             end if;
	  
		  INSERT INTO if_corporate_credit_limit_log 
			(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
			VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),CONCAT(_Remarks, ' refund'),_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
		 
		  set _Done = 0;
		END LOOP loop_credit_limit;
	  CLOSE cursor_credit_limit;
	end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_company_dashboard_data` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_company_dashboard_data`(userId INTEGER(10), companyId INTEGER(10), _view varchar(50), _viewpie varchar(50))
    DETERMINISTIC
BEGIN
  
    declare _from_date, _to_date, _from_date_pie, _to_date_pie date;
    
    if(_view = 'daily') then
    set _from_date = CURRENT_DATE - INTERVAL 1 DAY;
        set _to_date = CURRENT_DATE;
    elseif(_view = 'weekly') then
    set _from_date = CURRENT_DATE - INTERVAL 7 DAY;
        set _to_date = CURRENT_DATE;
  elseif(_view = 'fortnight') then
    set _from_date = CURRENT_DATE - INTERVAL 15 DAY;
        set _to_date = CURRENT_DATE;
    elseif(_view = 'monthly') then
    set _from_date = CURRENT_DATE - INTERVAL 30 DAY;
        set _to_date = CURRENT_DATE;
    end if;
    
    if(_viewpie = 'daily') then
    set _from_date_pie = CURRENT_DATE - INTERVAL 1 DAY;
        set _to_date_pie = CURRENT_DATE;
    elseif(_viewpie = 'weekly') then
    set _from_date_pie = CURRENT_DATE - INTERVAL 7 DAY;
        set _to_date_pie = CURRENT_DATE;
  elseif(_viewpie = 'fortnight') then
    set _from_date_pie = CURRENT_DATE - INTERVAL 15 DAY;
        set _to_date_pie = CURRENT_DATE;
    elseif(_viewpie = 'monthly') then
    set _from_date_pie = CURRENT_DATE - INTERVAL 30 DAY;
        set _to_date_pie = CURRENT_DATE;
    end if;
    
  
 
  select count(*) AS dsa_fund_request_count, SUM(deposit_amount) AS dsa_fund_request_count_price 
    FROM if_corporate_credit_limit_request 
    WHERE user_id in (SELECT User_ID FROM if_corporates_dtls A where admin_flag = 'Y')
    and processed_flag = 'P';
  
 
  select count(*) AS agent_fund_request_count, SUM(deposit_amount) AS agent_fund_request_count_price 
    FROM if_corporate_credit_limit_request 
    WHERE user_id in (SELECT User_ID FROM if_corporates_dtls A where agent_id = 0 and User_ID <> companyId)
    and processed_flag = 'P';
 
 
  SELECT count(*) as cancellation_request_count, SUM((SELECT amount FROM trn_tid_payment_master WHERE tid  = A.tid)) as cancellation_request_count_price 
    FROM trn_air_cancellation_master A where can_status = 'Pending';
 
 
  select 0 as reschedule_request_count, 0 as reschedule_request_count_price;
  
 
  SELECT COUNT(*) AS flight_count, SUM((SELECT SUM(amount) FROM trn_tid_payment_master WHERE tid  = A.tid))  AS flight_count_price
    FROM trn_tranction A WHERE DATE(Trans_Date) between _from_date and _to_date and `Status` <> 'Pending';
 
 
  select count(*)  AS dmt_count, sum(amount + commission)  as dmt_count_price
    FROM dmttransactions where txn_status_code = 1 and date(created_on)  between _from_date and _to_date;
  
 
  select count(*) AS fund_transfer_count, sum(credit_added)  as fund_transfer_count_price 
    from if_corporate_credit_limit_log 
    where type in ('FTC', 'FRC', 'FTD', 'FRD') and date(created_datetime)  between _from_date and _to_date;
            

    select count(distinct CONCAT(journey_type, Tid)) AS departure_schedule_count, SUM((SELECT SUM(amount) FROM trn_tid_payment_master WHERE tid  = A.Tid)) AS departure_schedule_count_price 
    FROM trn_air_flight_details A 
    where DATE(DepartureDate) > _to_date;
     
 
  select count(distinct CONCAT(journey_type, Tid)) AS departure_completed_count, SUM((SELECT SUM(amount) FROM trn_tid_payment_master WHERE tid  = A.Tid)) AS departure_completed_count_price 
    FROM trn_air_flight_details A 
    where DATE(DepartureDate) < _to_date;
    
 
  select count(*) AS pending_kyc_count from if_corporates_dtls where kyc_status = 0 and corporate_type <> 'discount';
    
 
  select (SELECT sum(amount) FROM trn_tid_payment_master A WHERE DATE(created_date)  between _from_date_pie and _to_date_pie and ((select status from trn_tranction where tid = A.tid) = 'SUCCESS'  or (select status from trn_tranction where tid = A.tid) = 'SuccessTkd' ))  AS flight_total_price,
    (SELECT SUM(amount + commission) FROM dmttransactions where txn_status_code = 1 and date(created_on)  between _from_date_pie and _to_date_pie)  AS dmt_total_price,
        (SELECT SUM(amount + commission) FROM recharge_transaction_helper where (status_code = 200 OR status_code = 201) and date(created)  between _from_date_pie and _to_date_pie)  AS recharge_total_price,
        
        
        
        
        (SELECT count(*) FROM trn_tid_payment_master A WHERE DATE(created_date)  between _from_date_pie and _to_date_pie  
        and ((select status from trn_tranction where tid = A.tid) = 'SUCCESS'  or (select status from trn_tranction where tid = A.tid) = 'SuccessTkd' ))  AS flight_total_count,
    (SELECT count(*) FROM dmttransactions where txn_status_code = 1 and date(created_on)  between _from_date_pie and _to_date_pie)  AS dmt_total_count,
        (SELECT count(*) FROM recharge_transaction_helper where (status_code = 200 OR status_code = 201) 
        and date(created)  between _from_date_pie and _to_date_pie)  AS recharge_total_count,
        
        (SELECT count(*) FROM irctc_transaction_helper where status = "successful" 
        and date(created)  between _from_date_pie and _to_date_pie)  AS irctcpg_total_count,
        
        (SELECT SUM(amount + commission) FROM irctc_transaction_helper where status = "successful"  
        and date(created)  between _from_date_pie and _to_date_pie)  AS irctcpg_total_price,
        
        
        (SELECT count(*) FROM bus_transaction_helper where status=2
        and date(created)  between _from_date_pie and _to_date_pie)  AS bus_total_count,
        
        (SELECT SUM(booking_amount + commission) FROM bus_transaction_helper where status=2  
        and date(created)  between _from_date_pie and _to_date_pie)  AS bus_total_price,
        
        (SELECT count(*) FROM hotel_transaction_helper where status = 1 
        and date(created)  between _from_date_pie and _to_date_pie)  AS hotel_total_count,
        
        
        (SELECT SUM(booking_amount + commission) FROM hotel_transaction_helper where status=1
        and date(created)  between _from_date_pie and _to_date_pie)  AS hotel_total_price,
        
        (SELECT count(*) FROM aadharpay_transaction_helper where status = 1 
        and date(created)  between _from_date_pie and _to_date_pie)  AS aadhaarpay_total_count,
        
        
        (SELECT SUM(amount ) FROM aadharpay_transaction_helper where status = 1
        and date(created)  between _from_date_pie and _to_date_pie)  AS aadhaarpay_total_price;
        
 
  SELECT COUNT(*)  AS recharge_count, SUM(amount + commission)  AS recharge_count_price
    FROM recharge_transaction_helper WHERE (status_code = 200 OR status_code = 201) AND DATE(created)  BETWEEN _from_date AND _to_date;
    
   
       
	SELECT COUNT(*)  AS hotel_count, SUM(a.booking_amount + a.commission)  AS hotel_count_price
		FROM hotel_transaction_helper a WHERE  a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date;
  
  
  
    
  
    SELECT COUNT(*)  AS bus_count, SUM(a.booking_amount + a.commission)  AS bus_count_price
		FROM  bus_transaction_helper a WHERE  a.status=2 AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
    
    SELECT COUNT(*)  AS irctcpg_count, SUM(a.amount + a.commission)  AS irctcpg_count_price
		FROM irctc_transaction_helper a WHERE  a.status = "successful" AND DATE(a.created) BETWEEN _from_date AND _to_date;
   
   
    SELECT COUNT(*)  AS aadhaarpay_count, SUM(a.amount)  AS aadhaarpay_count_price
		FROM aadharpay_transaction_helper a WHERE  a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date;
    

  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_dashboard_calendar_data` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_dashboard_calendar_data`(agentId INTEGER(10),isDistributor BOOLEAN, dte date)
    DETERMINISTIC
BEGIN

  DECLARE _from_date, _to_date, _from_date_pie, _to_date_pie DATE;
  
  SET _from_date = dte - INTERVAL 31 DAY;
  SET _to_date = dte;

  
 
  
  IF isDistributor THEN
  
   
   
  SELECT DATE(created_date) created_date, sum(amount) amount, 'Flight' item_type, count(*) count  FROM trn_tid_payment_master WHERE tid 
    IN (SELECT Tid FROM trn_tranction WHERE User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND DATE(Trans_Date) BETWEEN _from_date AND _to_date) group by DATE(created_date);
 
   
   
   SELECT DATE(a.created) created_date, sum(a.booking_amount + a.commission) amount, 'Hotel' item_type, count(*) count
     FROM trn_tranction b,hotel_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date group by DATE(a.created);
    

   
    SELECT DATE(a.created) created_date, sum(a.booking_amount + a.commission) amount, 'Bus' item_type, count(*) count
     FROM trn_tranction b,bus_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND  a.status=2 AND DATE(a.created) BETWEEN _from_date AND _to_date group by DATE(a.created);
    

     
    SELECT  DATE(created_on) created_date, SUM(amount + commission)  amount, 'DMT' item_type, COUNT(*)  count
    FROM dmttransactions WHERE User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId)  
    AND txn_status_code = 1 AND DATE(created_on)  BETWEEN _from_date AND _to_date group by DATE(created_on);
  
  
   
      SELECT DATE(created) created_date, SUM(amount )  amount, 'Aadhaar Pay' item_type, COUNT(*)  count
		FROM aadharpay_transaction_helper a, trn_tranction b WHERE b.Tid = a.tid_ref  
         AND b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
         AND   a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date group by DATE(a.created);
    

  
    
  ELSE
  
  
   
    SELECT DATE(created_date) created_date, sum(amount) amount, 'Flight' item_type, count(*) count FROM trn_tid_payment_master WHERE tid IN 
    (SELECT Tid FROM trn_tranction WHERE User_ID = agentId AND DATE(Trans_Date) BETWEEN _from_date AND _to_date)  group by DATE(created_date);
    
    
  
  SELECT DATE(a.created) created_date, sum(a.booking_amount + a.commission) amount, 'Hotel' item_type, count(*) count
    FROM trn_tranction b,hotel_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID = agentId AND a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date group by DATE(a.created);
    
	
  SELECT DATE(a.created) created_date, sum(a.booking_amount + a.commission) amount, 'Bus' item_type, count(*) count
    FROM trn_tranction b,bus_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID = agentId AND a.status=2 AND DATE(a.created) BETWEEN _from_date AND _to_date group by DATE(a.created);
    
      
  SELECT  DATE(created_on) created_date, SUM(amount + commission)  amount, 'DMT' item_type, COUNT(*)  count
    FROM dmttransactions WHERE User_ID = agentId  
     AND txn_status_code = 1 AND DATE(created_on)  BETWEEN _from_date AND _to_date group by DATE(created_on);
     
     
       SELECT DATE(created) created_date, SUM(amount )  amount, 'Recharge' item_type, COUNT(*)  count
		FROM aadharpay_transaction_helper a, trn_tranction b WHERE b.Tid = a.tid_ref  
         AND b.User_ID = agentId AND   a.status_code = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date group by DATE(a.created);
    
    
     
       SELECT DATE(created) created_date, SUM(amount )  amount, 'IRCTC PG' item_type, COUNT(*)  count
		FROM aadharpay_transaction_helper a, trn_tranction b WHERE b.Tid = a.tid_ref  
         AND b.User_ID = agentId AND   a.status_code = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date group by DATE(a.created);
    
    
    
     
       SELECT DATE(created) created_date, SUM(amount )  amount, 'Aadhaar Pay' item_type, COUNT(*)  count
		FROM aadharpay_transaction_helper a, trn_tranction b WHERE b.Tid = a.tid_ref  
         AND b.User_ID = agentId AND   a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date group by DATE(a.created);
    
    
    
    
    
    
  END IF;

  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_dashboard_data` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_dashboard_data`(agentId INTEGER(10),isDistributor BOOLEAN)
    DETERMINISTIC
BEGIN

  DECLARE _from_date, _to_date, _from_date_pie, _to_date_pie DATE;
  
  SET _from_date = CURRENT_DATE - INTERVAL 1 DAY;
    SET _to_date = CURRENT_DATE;

  
  SELECT balance_credit ,balance_credit_dmt,balance_credit_irctc FROM if_corporates_dtls WHERE User_ID = agentId;
  
  
  IF isDistributor THEN
   SELECT COUNT(*) AS flight_count FROM trn_tranction WHERE User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND Trans_Date >= CURRENT_DATE - INTERVAL 1 DAY;
   
  SELECT SUM(amount) AS flight_total_price FROM trn_tid_payment_master WHERE tid 
    IN (SELECT Tid FROM trn_tranction WHERE User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND Trans_Date >= CURRENT_DATE - INTERVAL 1 DAY);  
   

  ELSE
    SELECT COUNT(*) AS flight_count FROM trn_tranction WHERE User_ID = agentId AND Trans_Date >= CURRENT_DATE - INTERVAL 1 DAY;
    
    SELECT SUM(amount) AS flight_total_price FROM trn_tid_payment_master WHERE tid IN 
    (SELECT Tid FROM trn_tranction WHERE User_ID = agentId AND Trans_Date >= CURRENT_DATE - INTERVAL 1 DAY);
  
  END IF;
  
  IF isDistributor THEN
   SELECT COUNT(*) AS pending_deposit_count FROM if_corporate_credit_limit_request WHERE user_id IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
   AND processed_flag = 'P';
    SELECT SUM(deposit_amount) AS pending_deposit_count_price FROM if_corporate_credit_limit_request 
    WHERE user_id IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
   AND processed_flag = 'P';

  ELSE
    SELECT 0 AS pending_deposit_count;
    SELECT 0 AS pending_deposit_count_price;
  
  END IF;
  
  IF isDistributor THEN
   SELECT SUM(credit_added) AS fund_transferred FROM if_corporate_credit_limit_log 
   WHERE user_id IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
   AND transaction_type = 'CA' AND credit_added > 0 AND created_datetime >= CURRENT_DATE - INTERVAL 1 DAY;
   
  ELSE
    SELECT 0 AS fund_transferred;
    
  
  END IF;
  
  IF isDistributor THEN
     
    
  SELECT COUNT(*)  AS recharge_count, SUM(a.amount + a.commission)  AS recharge_count_price
     FROM trn_tranction b,recharge_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND (a.status_code = 200 OR a.status_code = 201) AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  ELSE
     
  SELECT COUNT(*)  AS recharge_count, SUM(a.amount + a.commission)  AS recharge_count_price
    FROM trn_tranction b,recharge_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID = agentId AND (a.status_code = 200 OR a.status_code = 201) AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  
  END IF;
  
  IF isDistributor THEN
     
    SELECT COUNT(*)  AS dmt_count, SUM(amount + commission)  AS dmt_count_price
    FROM dmttransactions WHERE User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId)  
    AND txn_status_code = 1 AND DATE(created_on)  BETWEEN _from_date AND _to_date;
  
    
  ELSE
     
  SELECT COUNT(*)  AS dmt_count, SUM(amount + commission)  AS dmt_count_price
    FROM dmttransactions WHERE User_ID = agentId  
     AND DATE(created_on)  BETWEEN _from_date AND _to_date;

  END IF;
  
  
  IF isDistributor THEN
     
    
  SELECT COUNT(*)  AS bus_count, SUM(a.booking_amount + a.commission)  AS bus_count_price
     FROM trn_tranction b,bus_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND  a.status=2 AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  ELSE
     
  SELECT COUNT(*)  AS bus_count, SUM(a.booking_amount + a.commission)  AS bus_count_price
    FROM trn_tranction b,bus_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID = agentId AND a.status=2 AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  
  END IF;
  
  
  IF isDistributor THEN
     
    
  SELECT COUNT(*)  AS hotel_count, SUM(a.booking_amount + a.commission)  AS hotel_count_price
     FROM trn_tranction b,hotel_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  ELSE
     
  SELECT COUNT(*)  AS hotel_count, SUM(a.booking_amount + a.commission)  AS hotel_count_price
    FROM trn_tranction b,hotel_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID = agentId AND a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  
  END IF;
  
  
  IF isDistributor THEN
     
    
  SELECT COUNT(*)  AS irctcpg_count, SUM(a.amount + a.commission)  AS irctcpg_count_price
     FROM trn_tranction b,irctc_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND a.status = "successful" AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  ELSE
     
  SELECT COUNT(*)  AS irctcpg_count, SUM(a.amount + a.commission)  AS irctcpg_count_price
    FROM trn_tranction b,irctc_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID = agentId AND a.status = "successful" AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  
  END IF;
  
  IF isDistributor THEN
     
    
  SELECT COUNT(*)  AS aadhaarpay_count, SUM(a.amount)  AS aadhaarpay_count_price
     FROM trn_tranction b,aadharpay_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) 
    AND a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  ELSE
     
  SELECT COUNT(*)  AS aadhaarpay_count, SUM(a.amount)  AS aadhaarpay_count_price
    FROM trn_tranction b,aadharpay_transaction_helper a WHERE b.Tid = a.tid_ref  
    AND b.User_ID = agentId AND a.status = 1 AND DATE(a.created) BETWEEN _from_date AND _to_date;
    
  
  END IF;
  
  IF isDistributor THEN
    
     
     
    select count(distinct CONCAT(journey_type, a.Tid)) AS departure_schedule_count, SUM((SELECT SUM(amount) FROM trn_tid_payment_master WHERE tid  = a.Tid)) AS departure_schedule_count_price 
    FROM trn_air_flight_details a ,trn_tranction b
    where b.Tid = a.Tid  and DATE(DepartureDate) > _to_date   
    AND b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) ;
    
    
  
    
  ELSE
    
     
      select count(distinct CONCAT(journey_type, a.Tid)) AS departure_schedule_count, SUM((SELECT SUM(amount) FROM trn_tid_payment_master WHERE tid  = a.Tid)) AS departure_schedule_count_price 
    FROM trn_air_flight_details a ,trn_tranction b
    where b.Tid = a.Tid  and DATE(DepartureDate) > _to_date   
    AND b.User_ID = agentId ;
    
  
  END IF;
  
  
  
  IF isDistributor THEN
     
     
      select count(distinct CONCAT(journey_type, a.Tid)) AS departure_completed_count, SUM((SELECT SUM(amount) 
      FROM trn_tid_payment_master WHERE tid  = a.Tid)) AS departure_completed_count_price 
    FROM trn_air_flight_details a, trn_tranction b 
    where b.Tid = a.Tid  and DATE(DepartureDate) < _to_date and  b.User_ID IN (SELECT agent_id FROM if_agent_distributor_mapping WHERE distributor_id = agentId) ;
    
  
    
  ELSE
    
   select count(distinct CONCAT(journey_type, a.Tid)) AS departure_completed_count, SUM((SELECT SUM(amount) 
      FROM trn_tid_payment_master WHERE tid  = a.Tid)) AS departure_completed_count_price 
    FROM trn_air_flight_details a, trn_tranction b 
    where b.Tid = a.Tid  and DATE(DepartureDate) < _to_date and  b.User_ID = agentId;
    
  
  END IF;
  
  
 
 

  

  END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_fixed_departure_cancellation_request_list` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_fixed_departure_cancellation_request_list`(_loggedInUserId INTEGER(10), _dateFrom date, _dateTo date, _statusType varchar(100), _supplier_id INTEGER(10))
    DETERMINISTIC
BEGIN
  SELECT F.domestic_interntional, E.pnr, 
  CONCAT(C.passenger_title, ' ', C.passenger_firstname, ' ', C.passenger_lastname) passengerName, D.mobile_number passengerMobileNumber,
  D.booked_by, D.booked_date, A.cancellation_status, H.Corp_Name, H.UserName, H.MobileNumber, A.can_id, 
  D.tid_ref, A.created, A.user_cancellation_remarks, A.supplier_cancellation_remarks, A.supplier_cancellation_charge, 
  A.admin_cancellation_remarks, A.admin_cancellation_charge, A.refund_date, A.refund_amount, E.namelist_sending_date,
    @passengers:=(select count(*) from fixed_departure_customer_details where ticket_id = D.ticket_id ) passengers,  
    @can_passengers:=(select count(*) from fixed_departure_cancellation_details where can_id = A.can_id )  can_passengers,
    group_concat(CONCAT(C.passenger_title, ' ', C.passenger_firstname, ' ', C.passenger_lastname)) paxname,
    CONCAT(G.first_name, ' ', G.middle_name, ' ', G.last_name) supplier_name, G.agency_name supplier_agency, G.mobile_no supplier_mobile,
    D.offer_price * (@can_passengers/@passengers) offer_price, D.total_amount_paid * (@can_passengers/@passengers) total_amount_paid
  FROM fixed_departure_cancellation_master A, 
  fixed_departure_cancellation_details B, 
  fixed_departure_customer_details C, 
  fixed_departure_ticket_details D,
  fixed_departure_pnr E,
  fixed_departure_travel_offer_master F, 
  fixed_departure_supplier_regisration G,
  if_corporates_dtls H
  where A.can_id = B.can_id 
  and B.passenger_id = C.passenger_id 
  and C.ticket_id = D.ticket_id 
  and D.pnr_id = E.pnr_id
  and E.travel_offer_id = F.travel_offer_id 
  and F.supplier_id = G.uid
  and D.booked_by = H.user_id
  and (_supplier_id = 0 or (F.supplier_id = _supplier_id and (A.cancellation_status = 'SEND_FOR_SUPPLIER_APPROVAL' or A.cancellation_status = 'SUPPLIER_APPROVED' or A.cancellation_status = 'SUPPLIER_REJECTED'))) 
  and date(A.created) between _dateFrom and _dateTo 
  and (A.cancellation_status = _statusType or _statusType = ' ') 
  group by A.can_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_flight_booking_details` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_flight_booking_details`(transactionId INTEGER(10))
    DETERMINISTIC
BEGIN
		DECLARE clientId INT(10);
		DECLARE transactionType INT(10);
        declare _userType varchar(20);
		
        select User_Type into _userType from trn_tranction where Tid = transactionId ;
		/**Booking agency info **/

        if(_userType = 'G') then
			SELECT a.`NAME` Corp_Name,'' title,`NAME` FirstName,a.lastName LastName,'' Address,'' CityName,EMAIL email,MOBILE_NUMBER MobileNumber,
				'' LandLineNumber,'' Pincode,country_code CountryName,'' StateName, "NA" as psa_logo
				FROM if_guest_dtls a JOIN trn_tranction b ON a.GUEST_ID = b.User_ID WHERE b.Tid = transactionId;
		elseif(_userType = 'R') then
			SELECT a.FirstName Corp_Name,'' title,a.FirstName,a.LastName,a.Address,a.CityName,a.email,a.MobileNumber,
				a.LandLineNumber,a.Pincode,a.CountryName,a.StateName, "NA" as psa_logo
				FROM if_user_dtls a JOIN trn_tranction b ON a.User_ID = b.User_ID WHERE b.Tid = transactionId;
        else
			SELECT a.Corp_Name,a.title,a.FirstName,a.LastName,a.Address,a.CityName,a.email,a.MobileNumber,
			a.LandLineNumber,a.Pincode,a.CountryName,a.StateName, a.psa_logo
			FROM if_corporates_dtls a JOIN trn_tranction b ON a.User_ID = b.User_ID WHERE b.Tid = transactionId;
        end if;
		/**Ticket delivery address details **/
		SELECT City_Name, State_Name , Postal_Code , Country_Name, First_Name,Last_Name,Phone_num AS customer_number ,email AS customer_email,Address FROM trn_delivery_address_dtls WHERE Tid = transactionId;
		
		
		SET clientId = (SELECT partnerid FROM trn_tranction WHERE Tid = transactionId LIMIT 1);
		
		SET transactionType = (SELECT Tr_type FROM trn_tranction WHERE Tid = transactionId LIMIT 1);
		
		/**Client details **/
		SELECT client_name,booking_emails,IFNULL((select psa_logo FROM if_corporates_dtls a JOIN trn_tranction b ON a.User_ID = b.User_ID WHERE b.Tid = transactionId ), ticket_logo) ticket_logo,First_Name,Last_Name,Address,CityName,StateName,CountryName,
		Pin_code,Mobile_Number,LandLine_Number FROM prtn_client_mst WHERE client_id = clientId;
		
		/**Ticket status info **/
		SELECT User_Type,User_ID,webservices,Ref_id,STATUS,payment_mode,User_ID,Trans_Date,ticketed_datetime,
		Tr_type,Remarks,ticketedby_flag,cancelation_remarks,manual_ticketing,
		(SELECT ( GROUP_CONCAT(CONCAT(c.`pnr_number`))  ) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` ) AS confirmationid,
		(SELECT ( GROUP_CONCAT(CONCAT(c.`pnr_number`))  ) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O') AS onward_gds_number,
		(SELECT ( GROUP_CONCAT(CONCAT(c.`pnr_number`))  ) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R' ) AS return_gds_number,
		-- if((SELECT sum(INSTR(c.`farerule`,'This fare is Refundable')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O') =0, 'Non-Refundable', if((SELECT count(*) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid`  and c.`journey_type` = 'O') =(SELECT sum(INSTR(c.`farerule`,'This fare is Refundable')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O'), 'Refundable', 'Partial-Refundable')) is_onward_refundable,
        -- if((SELECT sum(INSTR(c.`farerule`,'This fare is Refundable')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R') =0, 'Non-Refundable', if((SELECT count(*) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R' ) =(SELECT sum(INSTR(c.`farerule`,'This fare is Refundable')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R'), 'Refundable', 'Partial-Refundable')) is_return_refundable
        if((SELECT sum(INSTR(c.`is_refundable`,'true')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O') =0, 'Non-Refundable', if((SELECT count(*) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid`  and c.`journey_type` = 'O') = (SELECT sum(INSTR(c.`is_refundable`,'true')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O'), 'Refundable', 'Partial-Refundable')) is_onward_refundable,
        if((SELECT sum(INSTR(c.`is_refundable`,'true')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R') =0, 'Non-Refundable', if((SELECT count(*) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid`  and c.`journey_type` = 'R') = (SELECT sum(INSTR(c.`is_refundable`,'true')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R'), 'Refundable', 'Partial-Refundable')) is_return_refundable
          FROM trn_tranction A WHERE Tid= transactionId;
		
		
		
		IF transactionType = 1 THEN


        /**Onward flight info **/
		SELECT a.AirLine,a.FlightNo,a.Origin,a.Destination,a.DepartureDate,a.Arrival_Date,a.baggage,a.cabin_baggage,a.is_refundable,
		a.confirmationid as pnr_number,a.Cabin,a.farerule ,a.TourCode,if( a.flttime = ' ', TIMESTAMPDIFF(MINUTE,a.DepartureDate,a.Arrival_Date),a.flttime) AS journey_time_minutes,
		b.CarrierDescription,b.website,b.tollfree,b.carrier_image,a.sp_message as fareType , a.farerule as fareRule,
		c.city_name AS origincityname, c.airport_desc AS originairpotdesc,
		d.city_name AS destinationcityname, d.airport_desc AS destinationairpotdesc, a.depart_terminal,a.arrival_terminal, a.sp_message,
        (SELECT tollfree FROM if_carrier_dtls where Carrier_Name = a.AirLine LIMIT 1) tollfree
		FROM trn_air_flight_details a
		JOIN if_carrier_dtls b ON b.Carrier_Name = a.AirLine
		LEFT JOIN iata_airport c ON c.airport_code = a.Origin
		LEFT JOIN iata_airport d ON d.airport_code = a.Destination	
		WHERE Tid=transactionId AND a.journey_type='O' ORDER BY a.UID;		
		

        /**Return flight info **/
		SELECT a.AirLine,a.FlightNo,a.Origin,a.Destination,a.DepartureDate,a.Arrival_Date,a.baggage,a.cabin_baggage,a.is_refundable,
		a.confirmationid as pnr_number,a.Cabin,a.farerule ,a.TourCode,if( a.flttime = ' ', TIMESTAMPDIFF(MINUTE,a.DepartureDate,a.Arrival_Date),a.flttime) AS journey_time_minutes,
		b.CarrierDescription,b.website,b.tollfree,b.carrier_image,a.sp_message as fareType , a.farerule as fareRule,
		c.city_name AS origincityname, c.airport_desc AS originairpotdesc,
		d.city_name AS destinationcityname, d.airport_desc AS destinationairpotdesc, a.depart_terminal,a.arrival_terminal, a.sp_message,
        (SELECT tollfree FROM if_carrier_dtls where Carrier_Name = a.AirLine LIMIT 1) tollfree
		FROM trn_air_flight_details a
		JOIN if_carrier_dtls b ON b.Carrier_Name = a.AirLine
		LEFT JOIN iata_airport c ON c.airport_code = a.Origin
		LEFT JOIN iata_airport d ON d.airport_code = a.Destination	
		WHERE Tid=transactionId AND a.journey_type='R' ORDER BY a.UID;
		
		/**GST DETAIL INFO**/
		SELECT gstnumber,gstaddress,gstemail,gstmobile,gstcompany FROM trn_gst_details WHERE tid = transactionId;
		
		/**Passenger DETAIL INFO**/
	--	SELECT GivenName AS first_name,Surname AS last_name,NameReference AS title,Age AS age,NameRef AS passengerType ,infant_birth_date AS birth_date,'' AS passport_number,
	--		'' AS passport_expiration_date, (SELECT eticket_no FROM trn_eticket_dtl WHERE Tid = transactionId AND pass_uid = A.UID LIMIT 1) AS eticketNo, one_ffno
     --   FROM trn_air_psngr_dtls A WHERE tid = transactionId;
         SELECT GivenName AS first_name,Surname AS last_name,
             NameReference AS title,Age AS age,NameRef AS passengerType ,
            infant_birth_date AS birth_date,'' AS passport_number,'' as passportCountry,
        	'' AS passport_expiration_date,
           (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c WHERE c.Tid = A.`Tid`
             AND c.pass_uid = A.UID ) AS eticketNo,

             (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c , `trn_air_flight_details` r WHERE c.`flight_uid` = r.`UID` and c.Tid = A.`Tid`
             AND c.pass_uid = A.UID and r.`journey_type` = 'O') AS onward_eticketNo,
           (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c , `trn_air_flight_details` r WHERE c.`flight_uid` = r.`UID` and c.Tid = A.`Tid`
             AND c.pass_uid = A.UID and r.`journey_type` = 'R') AS return_eticketNo,


          (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS confirmationid,

               (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND y.`journey_type` = 'O' AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS onward_confirmationid,
          (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND y.`journey_type` = 'R' AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS return_confirmationid,

                  one_ffno

             ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as adult_onward_baggage
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as adult_return_baggage

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as child_onward_baggage
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as child_return_baggage


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as infant_onward_baggage
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as infant_return_baggage


           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
            ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as adult_onward_meal
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as adult_return_meal

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as child_onward_meal
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as child_return_meal


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as infant_onward_meal
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as infant_return_meal


           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as adult_onward_seat
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as adult_return_seat

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as child_onward_seat
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as child_return_seat


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as infant_onward_seat
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as infant_return_seat


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage') as adult_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as adult_return_baggage_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as child_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as child_return_baggage_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as infant_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as infant_return_baggage_str



           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
            ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal' ) as adult_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as adult_return_meal_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as child_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as child_return_meal_str


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as infant_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as infant_return_meal_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat'  ) as adult_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as adult_return_seat_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as child_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat') as child_return_seat_str


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as infant_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as infant_return_seat_str


        FROM trn_air_psngr_dtls A WHERE  A.`Tid` =transactionId;



		ELSE

        /**Onward flight info **/
		SELECT a.AirLine,a.FlightNo,a.Origin,a.Destination,a.DepartureDate,a.Arrival_Date,a.baggage,
		a.confirmationid as pnr_number,a.Cabin,a.farerule ,a.TourCode,if( a.flttime = ' ', TIMESTAMPDIFF(MINUTE,a.DepartureDate,a.Arrival_Date),a.flttime) AS journey_time_minutes,
		b.CarrierDescription,b.website,b.contact_number tollfree,b.carrier_image,
		c.city_name AS origincityname, c.airport_desc AS originairpotdesc,
		d.city_name AS destinationcityname, d.airport_desc AS destinationairpotdesc, a.depart_terminal,a.arrival_terminal, a.sp_message,
        (SELECT contact_number FROM if_intl_carrier_dtls where Carrier_Name = a.AirLine LIMIT 1) tollfree
		FROM trn_air_flight_details a
		JOIN if_intl_carrier_dtls b ON b.Carrier_Name = a.AirLine
		LEFT JOIN iata_airport c ON c.airport_code = a.Origin
		LEFT JOIN iata_airport d ON d.airport_code = a.Destination	
		WHERE Tid=transactionId AND a.journey_type='O' ORDER BY a.UID;		
		

        /**Return flight info **/
		SELECT a.AirLine,a.FlightNo,a.Origin,a.Destination,a.DepartureDate,a.Arrival_Date,a.baggage,
		a.confirmationid as pnr_number,a.Cabin,a.farerule ,a.TourCode,if( a.flttime = ' ', TIMESTAMPDIFF(MINUTE,a.DepartureDate,a.Arrival_Date),a.flttime) AS journey_time_minutes,
		b.CarrierDescription,b.website,b.contact_number tollfree,b.carrier_image,
		c.city_name AS origincityname, c.airport_desc AS originairpotdesc,
		d.city_name AS destinationcityname, d.airport_desc AS destinationairpotdesc, a.depart_terminal,a.arrival_terminal, a.sp_message,
        (SELECT contact_number FROM if_intl_carrier_dtls where Carrier_Name = a.AirLine LIMIT 1) tollfree
		FROM trn_air_flight_details a
		JOIN if_intl_carrier_dtls b ON b.Carrier_Name = a.AirLine
		LEFT JOIN iata_airport c ON c.airport_code = a.Origin
		LEFT JOIN iata_airport d ON d.airport_code = a.Destination	
		WHERE Tid=transactionId AND a.journey_type='R' ORDER BY a.UID;
		
		/**GST DETAIL INFO**/
		SELECT gstnumber,gstaddress,gstemail,gstmobile,gstcompany FROM trn_gst_details WHERE tid = transactionId;


		/**Passenger DETAIL INFO**/
		SELECT GivenName AS first_name,Surname AS last_name,nameref AS title,Age AS age,psgrtype AS passengerType ,birth_date AS birth_date,Passport_No AS passport_number,
			Passport_ExpireDate AS passport_expiration_date,Passport_IssuingPlace as passportCountry ,
			(SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c WHERE c.Tid = A.`Tid`
             AND c.pass_uid = A.UID ) AS eticketNo,

           (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c , `trn_air_flight_details` r WHERE c.`flight_uid` = r.`UID` and c.Tid = A.`Tid`
             AND c.pass_uid = A.UID and r.`journey_type` = 'O') AS onward_eticketNo,
           (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c , `trn_air_flight_details` r WHERE c.`flight_uid` = r.`UID` and c.Tid = A.`Tid`
             AND c.pass_uid = A.UID and r.`journey_type` = 'R') AS return_eticketNo,

          (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS confirmationid,

               (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND y.`journey_type` = 'O' AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS onward_confirmationid,
          (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND y.`journey_type` = 'R' AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS return_confirmationid,


                  one_ffno
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as adult_onward_baggage
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as adult_return_baggage

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as child_onward_baggage
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as child_return_baggage


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as infant_onward_baggage
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as infant_return_baggage


           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
            ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as adult_onward_meal
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as adult_return_meal

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as child_onward_meal
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as child_return_meal


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as infant_onward_meal
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as infant_return_meal


           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as adult_onward_seat
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as adult_return_seat

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as child_onward_seat
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as child_return_seat


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as infant_onward_seat
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as infant_return_seat


            ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage') as adult_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as adult_return_baggage_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as child_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as child_return_baggage_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as infant_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as infant_return_baggage_str



           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
            ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal' ) as adult_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as adult_return_meal_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as child_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as child_return_meal_str


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as infant_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as infant_return_meal_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat'  ) as adult_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as adult_return_seat_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as child_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat') as child_return_seat_str


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as infant_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as infant_return_seat_str



        FROM trn_int_air_psngr_dtls A WHERE A.tid = transactionId;
		END IF;
		
		/**Flight passenger detail info **/
		SELECT Origin,Destination,Journey_Type,

        (SELECT SUM(ActualAdultBaseFare+ ActualChildBaseFare+ActualInfantBaseFare) FROM trn_air_fare_dtls WHERE Tid = transactionId) as TotalBaseFare,
        (SELECT SUM(ActualTotalTax1+markup) FROM trn_air_fare_dtls WHERE Tid = transactionId) as Tax1,
        (SELECT SUM(ActualTotalTax2) FROM trn_air_fare_dtls WHERE Tid = transactionId) as Tax2,
        (SELECT SUM(meal_charges+baggage_charges+seat_charges) FROM trn_air_fare_dtls WHERE Tid = transactionId) as additionalCharges,

        (SELECT SUM(corp_disc) FROM trn_air_fare_dtls WHERE Tid = transactionId) AS agentCommission,
        (SELECT SUM(markup) FROM trn_air_fare_dtls WHERE Tid = transactionId) AS agentMarkup,
		(SELECT SUM(k3_adt+k3_chd+k3_inf) FROM trn_air_fare_dtls WHERE Tid = transactionId) as gst,adults,child,infant,cabin_type ,

		(SELECT SUM(ActualAdultBaseFare+ ActualChildBaseFare+ActualInfantBaseFare) FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'O') as onwardTotalBaseFare,
        (SELECT SUM(ActualTotalTax1+markup) FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'O') as onwardTax1,
        (SELECT SUM(ActualTotalTax2) FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'O') as onwardTax2,
        (SELECT SUM(meal_charges+baggage_charges+seat_charges) FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'O') as onwardAdditionalCharges,
		(SELECT SUM(k3_adt) * adults + SUM(k3_chd) * child + SUM(k3_inf) * infant  FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'O') onwardGST,

		(SELECT SUM(ActualAdultBaseFare+ ActualChildBaseFare+ActualInfantBaseFare) FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'R') as returnTotalBaseFare,
        (SELECT SUM(ActualTotalTax1+markup) FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'R') as returnTax1,
        (SELECT SUM(ActualTotalTax2) FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'R') as returnTax2,
        (SELECT SUM(meal_charges+baggage_charges+seat_charges) FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'R') as returnAdditionalCharges,
		(SELECT SUM(k3_adt) * adults + SUM(k3_chd) * child + SUM(k3_inf) * infant FROM trn_air_fare_dtls WHERE Tid = transactionId and Type_of_Fare = 'R') returnGST

		FROM trn_air_pnr_details WHERE Tid = transactionId;

		/**fare detail Oneway**/
		SELECT o1.*,q1.Journey_Type,p1.`markup` as agentMarkup,(p1.`markup` / (q1.`adults`+q1.`child`+q1.`infant`)) as tamarkup ,(p1.`ActualTotalTax2`/ (q1.`adults`+q1.`child`+q1.`infant`)) as dsamarkup,
		p1.`octax`,p1.`octax_child`,(t1.transaction_charges/ (q1.`adults`+q1.`child`+q1.`infant`)) as transaction_charges FROM trn_air_psngr_fare_dtls o1,
		`trn_air_fare_dtls` p1 , `trn_air_pnr_details` q1, `trn_tranction` t1  WHERE o1.`tid` = p1.`Tid` and o1.`tid` = q1.`Tid` and o1.tid  = t1.tid 
		and o1.`journeytype` = p1.`Type_of_Fare`
		and  o1.tid = transactionId AND o1.journeytype = 'O';	


		/**fare detail Return**/
		SELECT o1.*,q1.Journey_Type,p1.`markup` as agentMarkup,(p1.`markup` / (q1.`adults`+q1.`child`+q1.`infant`)) as tamarkup ,(p1.`ActualTotalTax2`/ (q1.`adults`+q1.`child`+q1.`infant`)) as dsamarkup,
		p1.`octax`,p1.`octax_child`,(t1.transaction_charges/ (q1.`adults`+q1.`child`+q1.`infant`)) as transaction_charges FROM trn_air_psngr_fare_dtls o1,
		`trn_air_fare_dtls` p1 , `trn_air_pnr_details` q1, `trn_tranction` t1   WHERE o1.`tid` = p1.`Tid` and o1.`tid` = q1.`Tid`  and o1.tid  = t1.tid 
		and o1.`journeytype` = p1.`Type_of_Fare`
		and  o1.tid = transactionId AND o1.journeytype = 'R';	
		
	
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_flight_booking_details_per_pax` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_flight_booking_details_per_pax`(transactionId INTEGER(10), paxuid INTEGER(10))
    DETERMINISTIC
BEGIN
		DECLARE clientId INT(10);
		DECLARE transactionType INT(10);
        declare _userType varchar(20);
        declare _paxxType varchar(20);
		
        SELECT pax_type into _paxxType FROM trn_air_psngr_dtls A WHERE  A.`Tid` =transactionId AND A.`UID` =paxuid;
        select User_Type into _userType from trn_tranction where Tid = transactionId ;
		
        
        if(_userType = 'G') then
			SELECT a.`NAME` Corp_Name,'' title,`NAME` FirstName,a.lastName LastName,'' Address,'' CityName,EMAIL email,MOBILE_NUMBER MobileNumber,
				'' LandLineNumber,'' Pincode,country_code CountryName,'' StateName, "NA" as psa_logo 
				FROM if_guest_dtls a JOIN trn_tranction b ON a.GUEST_ID = b.User_ID WHERE b.Tid = transactionId;
		elseif(_userType = 'R') then
			SELECT a.FirstName Corp_Name,'' title,a.FirstName,a.LastName,a.Address,a.CityName,a.email,a.MobileNumber,
				a.LandLineNumber,a.Pincode,a.CountryName,a.StateName, "NA" as psa_logo  
				FROM if_user_dtls a JOIN trn_tranction b ON a.User_ID = b.User_ID WHERE b.Tid = transactionId;
        else
			SELECT a.Corp_Name,a.title,a.FirstName,a.LastName,a.Address,a.CityName,a.email,a.MobileNumber,
			a.LandLineNumber,a.Pincode,a.CountryName,a.StateName, a.psa_logo 
			FROM if_corporates_dtls a JOIN trn_tranction b ON a.User_ID = b.User_ID WHERE b.Tid = transactionId;
        end if;
		
		SELECT City_Name, State_Name , Postal_Code , Country_Name, First_Name,Last_Name,Phone_num AS customer_number ,email AS customer_email,Address FROM trn_delivery_address_dtls WHERE Tid = transactionId;
		
		
		SET clientId = (SELECT partnerid FROM trn_tranction WHERE Tid = transactionId LIMIT 1);
		
		SET transactionType = (SELECT Tr_type FROM trn_tranction WHERE Tid = transactionId LIMIT 1);
		
		
		SELECT client_name,booking_emails,IFNULL((select psa_logo FROM if_corporates_dtls a JOIN trn_tranction b ON a.User_ID = b.User_ID WHERE b.Tid = transactionId ), ticket_logo) ticket_logo,First_Name,Last_Name,Address,CityName,StateName,CountryName,
		Pin_code,Mobile_Number,LandLine_Number FROM prtn_client_mst WHERE client_id = clientId;
		
		
		SELECT User_Type,User_ID,webservices,Ref_id,STATUS,payment_mode,User_ID,Trans_Date,ticketed_datetime,
		Tr_type,Remarks,ticketedby_flag,cancelation_remarks,manual_ticketing,
		(SELECT ( GROUP_CONCAT(CONCAT(c.`pnr_number`))  ) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` ) AS confirmationid,
		(SELECT ( GROUP_CONCAT(CONCAT(c.`pnr_number`))  ) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O') AS onward_gds_number,
		(SELECT ( GROUP_CONCAT(CONCAT(c.`pnr_number`))  ) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R' ) AS return_gds_number,
		-- if((SELECT sum(INSTR(c.`farerule`,'This fare is Refundable')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O') =0, 'Non-Refundable', if((SELECT count(*) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid`  and c.`journey_type` = 'O') =(SELECT sum(INSTR(c.`farerule`,'This fare is Refundable')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O'), 'Refundable', 'Partial-Refundable')) is_onward_refundable,
        -- if((SELECT sum(INSTR(c.`farerule`,'This fare is Refundable')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R') =0, 'Non-Refundable', if((SELECT count(*) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R' ) =(SELECT sum(INSTR(c.`farerule`,'This fare is Refundable')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R'), 'Refundable', 'Partial-Refundable')) is_return_refundable
        if((SELECT sum(INSTR(c.`is_refundable`,'true')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O') =0, 'Non-Refundable', if((SELECT count(*) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid`  and c.`journey_type` = 'O') = (SELECT sum(INSTR(c.`is_refundable`,'true')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'O'), 'Refundable', 'Partial-Refundable')) is_onward_refundable,
        if((SELECT sum(INSTR(c.`is_refundable`,'true')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R') =0, 'Non-Refundable', if((SELECT count(*) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid`  and c.`journey_type` = 'R') = (SELECT sum(INSTR(c.`is_refundable`,'true')) FROM `trn_air_flight_details` c WHERE c.`Tid` = A.`Tid` and c.`journey_type` = 'R'), 'Refundable', 'Partial-Refundable')) is_return_refundable
          FROM trn_tranction A WHERE Tid= transactionId;
		
		
		
		IF transactionType = 1 THEN 
        
        
        
		SELECT a.AirLine,a.FlightNo,a.Origin,a.Destination,a.DepartureDate,a.Arrival_Date,a.baggage,a.cabin_baggage,a.is_refundable,
		a.confirmationid as pnr_number,a.Cabin,a.farerule ,a.TourCode,if( a.flttime = ' ', TIMESTAMPDIFF(MINUTE,a.DepartureDate,a.Arrival_Date),a.flttime) AS journey_time_minutes,
		b.CarrierDescription,b.website,b.tollfree,b.carrier_image,a.sp_message as fareType , a.farerule as fareRule,
		c.city_name AS origincityname, c.airport_desc AS originairpotdesc,
		d.city_name AS destinationcityname, d.airport_desc AS destinationairpotdesc, a.depart_terminal,a.arrival_terminal, a.sp_message,
        (SELECT tollfree FROM if_carrier_dtls where Carrier_Name = a.AirLine LIMIT 1) tollfree
		FROM trn_air_flight_details a 
		JOIN if_carrier_dtls b ON b.Carrier_Name = a.AirLine 
		LEFT JOIN iata_airport c ON c.airport_code = a.Origin
		LEFT JOIN iata_airport d ON d.airport_code = a.Destination	
		WHERE Tid=transactionId AND a.journey_type='O' ORDER BY a.UID;		
		

        
		SELECT a.AirLine,a.FlightNo,a.Origin,a.Destination,a.DepartureDate,a.Arrival_Date,a.baggage,a.cabin_baggage,a.is_refundable,
		a.confirmationid as pnr_number,a.Cabin,a.farerule ,a.TourCode,if( a.flttime = ' ', TIMESTAMPDIFF(MINUTE,a.DepartureDate,a.Arrival_Date),a.flttime) AS journey_time_minutes,
		b.CarrierDescription,b.website,b.tollfree,b.carrier_image,a.sp_message as fareType , a.farerule as fareRule,
		c.city_name AS origincityname, c.airport_desc AS originairpotdesc,
		d.city_name AS destinationcityname, d.airport_desc AS destinationairpotdesc, a.depart_terminal,a.arrival_terminal, a.sp_message,
        (SELECT tollfree FROM if_carrier_dtls where Carrier_Name = a.AirLine LIMIT 1) tollfree
		FROM trn_air_flight_details a 
		JOIN if_carrier_dtls b ON b.Carrier_Name = a.AirLine 
		LEFT JOIN iata_airport c ON c.airport_code = a.Origin
		LEFT JOIN iata_airport d ON d.airport_code = a.Destination	
		WHERE Tid=transactionId AND a.journey_type='R' ORDER BY a.UID;
		
		
		SELECT gstnumber,gstaddress,gstemail,gstmobile,gstcompany FROM trn_gst_details WHERE tid = transactionId;
		
		
	
	
     
         SELECT GivenName AS first_name,Surname AS last_name, 
             NameReference AS title,Age AS age,NameRef AS passengerType ,
            infant_birth_date AS birth_date,'' AS passport_number,'' as passportCountry,
        	'' AS passport_expiration_date, 
           (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c WHERE c.Tid = A.`Tid`
             AND c.pass_uid = A.UID ) AS eticketNo,

             (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c , `trn_air_flight_details` r WHERE c.`flight_uid` = r.`UID` and c.Tid = A.`Tid`
             AND c.pass_uid = A.UID and r.`journey_type` = 'O') AS onward_eticketNo,
           (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c , `trn_air_flight_details` r WHERE c.`flight_uid` = r.`UID` and c.Tid = A.`Tid`
             AND c.pass_uid = A.UID and r.`journey_type` = 'R') AS return_eticketNo,

             
          (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS confirmationid,
             
               (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND y.`journey_type` = 'O' AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS onward_confirmationid,
          (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND y.`journey_type` = 'R' AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS return_confirmationid,

                  one_ffno
                  
             ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as adult_onward_baggage
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as adult_return_baggage

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as child_onward_baggage
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as child_return_baggage


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as infant_onward_baggage
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as infant_return_baggage


           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
            ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as adult_onward_meal
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as adult_return_meal

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as child_onward_meal
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as child_return_meal


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as infant_onward_meal
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as infant_return_meal


           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as adult_onward_seat
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as adult_return_seat

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as child_onward_seat
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as child_return_seat


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as infant_onward_seat
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as infant_return_seat


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage') as adult_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as adult_return_baggage_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as child_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as child_return_baggage_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as infant_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as infant_return_baggage_str



           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
            ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal' ) as adult_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as adult_return_meal_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as child_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as child_return_meal_str


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as infant_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as infant_return_meal_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat'  ) as adult_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as adult_return_seat_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as child_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat') as child_return_seat_str


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as infant_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as infant_return_seat_str

                  
        FROM trn_air_psngr_dtls A WHERE  A.`Tid` =transactionId AND A.`UID` =paxuid;
        
		ELSE
        
        
		SELECT a.AirLine,a.FlightNo,a.Origin,a.Destination,a.DepartureDate,a.Arrival_Date,a.baggage,
		a.confirmationid as pnr_number,a.Cabin,a.farerule ,a.TourCode,if( a.flttime = ' ', TIMESTAMPDIFF(MINUTE,a.DepartureDate,a.Arrival_Date),a.flttime) AS journey_time_minutes,
		b.CarrierDescription,b.website,b.contact_number tollfree,b.carrier_image,
		c.city_name AS origincityname, c.airport_desc AS originairpotdesc,
		d.city_name AS destinationcityname, d.airport_desc AS destinationairpotdesc, a.depart_terminal,a.arrival_terminal, a.sp_message,
        (SELECT contact_number FROM if_intl_carrier_dtls where Carrier_Name = a.AirLine LIMIT 1) tollfree
		FROM trn_air_flight_details a 
		JOIN if_intl_carrier_dtls b ON b.Carrier_Name = a.AirLine 
		LEFT JOIN iata_airport c ON c.airport_code = a.Origin
		LEFT JOIN iata_airport d ON d.airport_code = a.Destination	
		WHERE Tid=transactionId AND a.journey_type='O' ORDER BY a.UID;		
		

        
		SELECT a.AirLine,a.FlightNo,a.Origin,a.Destination,a.DepartureDate,a.Arrival_Date,a.baggage,
		a.confirmationid as pnr_number,a.Cabin,a.farerule ,a.TourCode,if( a.flttime = ' ', TIMESTAMPDIFF(MINUTE,a.DepartureDate,a.Arrival_Date),a.flttime) AS journey_time_minutes,
		b.CarrierDescription,b.website,b.contact_number tollfree,b.carrier_image,
		c.city_name AS origincityname, c.airport_desc AS originairpotdesc,
		d.city_name AS destinationcityname, d.airport_desc AS destinationairpotdesc, a.depart_terminal,a.arrival_terminal, a.sp_message,
        (SELECT contact_number FROM if_intl_carrier_dtls where Carrier_Name = a.AirLine LIMIT 1) tollfree
		FROM trn_air_flight_details a 
		JOIN if_intl_carrier_dtls b ON b.Carrier_Name = a.AirLine 
		LEFT JOIN iata_airport c ON c.airport_code = a.Origin
		LEFT JOIN iata_airport d ON d.airport_code = a.Destination	
		WHERE Tid=transactionId AND a.journey_type='R' ORDER BY a.UID;
		
		
		SELECT gstnumber,gstaddress,gstemail,gstmobile,gstcompany FROM trn_gst_details WHERE tid = transactionId;
        
        
		
		SELECT GivenName AS first_name,Surname AS last_name,nameref AS title,Age AS age,psgrtype AS passengerType ,birth_date AS birth_date,Passport_No AS passport_number,
			Passport_ExpireDate AS passport_expiration_date, Passport_IssuingPlace as passportCountry ,
			(SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c WHERE c.Tid = A.`Tid`
             AND c.pass_uid = A.UID ) AS eticketNo,
             
           (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c , `trn_air_flight_details` r WHERE c.`flight_uid` = r.`UID` and c.Tid = A.`Tid`
             AND c.pass_uid = A.UID and r.`journey_type` = 'O') AS onward_eticketNo,
           (SELECT group_concat(distinct (c.`eticket_no`)) FROM trn_eticket_dtl c , `trn_air_flight_details` r WHERE c.`flight_uid` = r.`UID` and c.Tid = A.`Tid`
             AND c.pass_uid = A.UID and r.`journey_type` = 'R') AS return_eticketNo,

          (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS confirmationid,
             
               (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND y.`journey_type` = 'O' AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS onward_confirmationid,
          (SELECT group_concat(distinct (y.`confirmationid`)) FROM trn_air_flight_details y WHERE y.Tid = A.`Tid` AND y.`journey_type` = 'R' AND
             y.uid in (SELECT x.flight_uid FROM trn_eticket_dtl x WHERE x.Tid = A.`Tid` AND x.pass_uid = A.UID)) AS return_confirmationid,

             
                  one_ffno
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as adult_onward_baggage
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as adult_return_baggage

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as child_onward_baggage
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as child_return_baggage


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' ) as infant_onward_baggage
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' ) as infant_return_baggage


           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
            ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as adult_onward_meal
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as adult_return_meal

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as child_onward_meal
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as child_return_meal


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' ) as infant_onward_meal
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' ) as infant_return_meal


           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as adult_onward_seat
           ,(select sum(ab.`adult_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as adult_return_seat

           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as child_onward_seat
           ,(select sum(ab.`child_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as child_return_seat


           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' ) as infant_onward_seat
           ,(select sum(ab.`infant_charge`) from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' ) as infant_return_seat


            ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage') as adult_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as adult_return_baggage_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as child_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as child_return_baggage_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as infant_onward_baggage_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`description`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Baggage' and ab.`meal_baggage_code`!='No Baggage' ) as infant_return_baggage_str



           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
            ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal' ) as adult_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as adult_return_meal_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as child_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as child_return_meal_str


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as infant_onward_meal_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Meal' and ab.`meal_baggage_code`!='No Meal'  ) as infant_return_meal_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat'  ) as adult_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as adult_return_seat_str

           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as child_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat') as child_return_seat_str


           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID` and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'O' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as infant_onward_seat_str
           ,(select group_concat(concat(ab.`sector` ,'|',ab.`meal_baggage_code`))  from `trn_air_fare_dtls_additional_child` ab , `trn_air_fare_dtls_additional` aa where
           ab.`additional_uid` = aa.`uid` and ab.`passenger_uid` = A.`UID`  and aa.`tid` = A.`Tid` and aa.`type_of_fare` = 'R' and aa.`charge_type`='Seat' and ab.`meal_baggage_code`!='No Seat' ) as infant_return_seat_str


                  
        FROM trn_int_air_psngr_dtls A WHERE A.tid = transactionId AND A.uid =paxuid;
		END IF;
        
        
	   SELECT o1.*,(p1.`markup` / (q1.`adults`+q1.`child`+q1.`infant`)) as tamarkup ,(p1.`ActualTotalTax2`/ (q1.`adults`+q1.`child`+q1.`infant`)) as dsamarkup,
        p1.`octax`,p1.`octax_child` FROM trn_air_psngr_fare_dtls o1,
        `trn_air_fare_dtls` p1 , `trn_air_pnr_details` q1 WHERE o1.`tid` = p1.`Tid` and o1.`tid` = q1.`Tid`
        and o1.`journeytype` = p1.`Type_of_Fare`
        and  o1.tid = transactionId AND o1.journeytype = 'O';	

		
		
      SELECT o1.*,(p1.`markup` / (q1.`adults`+q1.`child`+q1.`infant`)) as tamarkup ,(p1.`ActualTotalTax2`/ (q1.`adults`+q1.`child`+q1.`infant`)) as dsamarkup,
        p1.`octax`,p1.`octax_child` FROM trn_air_psngr_fare_dtls o1,
        `trn_air_fare_dtls` p1 , `trn_air_pnr_details` q1 WHERE o1.`tid` = p1.`Tid` and o1.`tid` = q1.`Tid`
        and o1.`journeytype` = p1.`Type_of_Fare`
        and  o1.tid = transactionId AND o1.journeytype = 'R';	
		
		
		SELECT Origin,Destination,Journey_Type,
		(SELECT pax_type FROM trn_air_psngr_dtls WHERE Tid = transactionId AND UID = paxuid) as PaxType,
        (SELECT SUM(ActualAdultBaseFare+ ActualChildBaseFare+ActualInfantBaseFare) FROM trn_air_fare_dtls WHERE Tid = transactionId) as TotalBaseFare,
        (SELECT SUM(ActualTotalTax1+markup) FROM trn_air_fare_dtls WHERE Tid = transactionId) as Tax1,
        (SELECT SUM(ActualTotalTax2) FROM trn_air_fare_dtls WHERE Tid = transactionId) as Tax2,
        (SELECT SUM(meal_charges+baggage_charges+seat_charges) FROM trn_air_fare_dtls WHERE Tid = transactionId) as additionalCharges,

        (SELECT SUM(corp_disc) FROM trn_air_fare_dtls WHERE Tid = transactionId) AS agentCommission,
        (SELECT SUM(markup) FROM trn_air_fare_dtls WHERE Tid = transactionId) AS agentMarkup,
		(SELECT SUM(k3_adt+k3_chd+k3_inf) FROM trn_air_fare_dtls WHERE Tid = transactionId) as gst,adults,child,infant,cabin_type 
            
		FROM trn_air_pnr_details WHERE Tid = transactionId;

		
		
	
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_flight_cancellation_request_list` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_flight_cancellation_request_list`(loggedInUserId INTEGER(10), dateFrom DATE, dateTo DATE, statusType VARCHAR(100))
    DETERMINISTIC
BEGIN
SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date, IFNULL(D.Status, '') status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    A.can_datetime, A.refund_status, A.refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID 
        -- and A.journey_type =  R.journey_type
    inner join if_corporates_dtls E on D.User_ID = E.User_ID
  WHERE date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ')
      group by A.can_id

     union all

     SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,IFNULL(D.Status, '') status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_int_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID

    inner join if_corporates_dtls E on D.User_ID = E.User_ID
  WHERE date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ')
      group by A.can_id



   union all

 SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date, IFNULL(D.Status, '') status, E.NAME bookedByCorp, E.NAME bookedByUser,E.MOBILE_NUMBER agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID 
        -- and A.journey_type =  R.journey_type
    inner join if_guest_dtls E on D.User_ID = E.GUEST_ID and D.User_Type = 'G'
  WHERE date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ')
      group by A.can_id

     union all

     SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,IFNULL(D.Status, '') status,E.NAME bookedByCorp, E.NAME bookedByUser,E.MOBILE_NUMBER agentMobileNumber ,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_int_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID

    inner join if_guest_dtls E on D.User_ID = E.GUEST_ID and D.User_Type = 'G'
  WHERE date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ')
      group by A.can_id



     union all


      SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date, IFNULL(D.Status, '') status,  E.UserName bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID 
        -- and A.journey_type =  R.journey_type
    inner join if_user_dtls E on D.User_ID = E.User_ID and D.User_Type = 'R'
  WHERE date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ')
      group by A.can_id

     union all

     SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,IFNULL(D.Status, '') status, E.UserName bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_int_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID

    inner join if_user_dtls E on D.User_ID = E.User_ID and D.User_Type = 'R'
  WHERE date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ')
      group by A.can_id

      ;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_flight_cancellation_request_list_intl` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_flight_cancellation_request_list_intl`(loggedInUserId INTEGER(10), dateFrom DATE, dateTo DATE, statusType VARCHAR(100))
    DETERMINISTIC
BEGIN
SELECT B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,D.Status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.`ActualInfantBaseFare`  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
        FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)
                -
                (SELECT SUM(e.`corp_disc`) FROM `trn_air_fare_dtls` e
      WHERE e.`Tid`= A.tid GROUP BY tid)
            +D.`transaction_charges`) AS flightFare
  FROM trn_air_cancellation_master A, trn_eticket_dtl B, `trn_int_air_psngr_dtls` C, trn_tranction D, if_corporates_dtls E,trn_air_pnr_details F
  WHERE A.can_id = B.can_id AND B.pass_uid = C.uid AND A.tid = D.Tid AND D.User_ID = E.User_ID AND A.tid = F.Tid 
     and date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ')
     group by A.tid ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_flight_cancellation_request_list_refunded` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_flight_cancellation_request_list_refunded`(loggedInUserId INTEGER(10), dateFrom DATE, dateTo DATE, statusType VARCHAR(100))
    DETERMINISTIC
BEGIN
SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date, IFNULL(D.Status, '') status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID and A.journey_type =  R.journey_type
    inner join if_corporates_dtls E on D.User_ID = E.User_ID
  WHERE date(A.refund_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id

     union all

     SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,IFNULL(D.Status, '') status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_int_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID

    inner join if_corporates_dtls E on D.User_ID = E.User_ID
  WHERE date(A.refund_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id



   union all

 SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date, IFNULL(D.Status, '') status, E.NAME bookedByCorp, E.NAME bookedByUser,E.MOBILE_NUMBER agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID and A.journey_type =  R.journey_type
    inner join if_guest_dtls E on D.User_ID = E.GUEST_ID and D.User_Type = 'G'
  WHERE date(A.refund_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id

     union all

     SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,IFNULL(D.Status, '') status,E.NAME bookedByCorp, E.NAME bookedByUser,E.MOBILE_NUMBER agentMobileNumber ,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_int_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID

    inner join if_guest_dtls E on D.User_ID = E.GUEST_ID and D.User_Type = 'G'
  WHERE date(A.refund_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id



     union all


      SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date, IFNULL(D.Status, '') status,  E.UserName bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID and A.journey_type =  R.journey_type
    inner join if_user_dtls E on D.User_ID = E.User_ID and D.User_Type = 'R'
  WHERE date(A.refund_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id

     union all

     SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,IFNULL(D.Status, '') status, E.UserName bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_int_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID

    inner join if_user_dtls E on D.User_ID = E.User_ID and D.User_Type = 'R'
  WHERE date(A.refund_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id

      ;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_flight_cancellation_request_list_refund_pending` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_flight_cancellation_request_list_refund_pending`(loggedInUserId INTEGER(10), dateFrom DATE, dateTo DATE, statusType VARCHAR(100))
    DETERMINISTIC
BEGIN
SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date, IFNULL(D.Status, '') status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID and A.journey_type =  R.journey_type
    inner join if_corporates_dtls E on D.User_ID = E.User_ID
  WHERE date(A.can_req_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id

     union all

     SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,IFNULL(D.Status, '') status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_int_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID

    inner join if_corporates_dtls E on D.User_ID = E.User_ID
  WHERE date(A.can_req_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id



   union all

 SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date, IFNULL(D.Status, '') status, E.NAME bookedByCorp, E.NAME bookedByUser,E.MOBILE_NUMBER agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID and A.journey_type =  R.journey_type
    inner join if_guest_dtls E on D.User_ID = E.GUEST_ID and D.User_Type = 'G'
  WHERE date(A.can_req_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id

     union all

     SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,IFNULL(D.Status, '') status,E.NAME bookedByCorp, E.NAME bookedByUser,E.MOBILE_NUMBER agentMobileNumber ,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_int_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID

    inner join if_guest_dtls E on D.User_ID = E.GUEST_ID and D.User_Type = 'G'
  WHERE date(A.can_req_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id



     union all


      SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date, IFNULL(D.Status, '') status,  E.UserName bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID and A.journey_type =  R.journey_type
    inner join if_user_dtls E on D.User_ID = E.User_ID and D.User_Type = 'R'
  WHERE date(A.can_req_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id

     union all

     SELECT D.tr_type,D.webservices, B.eticket_no, B.pass_uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,IFNULL(D.Status, '') status, E.UserName bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,B.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A
    left join trn_eticket_dtl B on A.tid = B.Tid
    left join trn_tranction D on A.tid = D.Tid
    left join trn_air_pnr_details F on A.tid = F.Tid
    inner join trn_int_air_psngr_dtls C on B.pass_uid = C.uid
        inner join trn_air_flight_details R on B.flight_uid = R.UID

    inner join if_user_dtls E on D.User_ID = E.User_ID and D.User_Type = 'R'
  WHERE date(A.can_req_datetime) between dateFrom and dateTo and A.refund_status = statusType  and A.can_status ='Processed' 
      group by A.can_id

      ;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_holdpnr_list` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_holdpnr_list`(agentid INTEGER(10))
    DETERMINISTIC
BEGIN
	
    if agentid = 0 then
    select a.tid,a.tr_type,a.Enc_TransId,b.pnr_no,a.holdpnr,a.holdpnr_validity,
       c.amount,a.status,a.Tr_type,
       (select group_concat(CONCAT(d.Origin,'-',d.Destination)) as sector from trn_air_flight_details d where d.tid = a.tid order by d.UID ) as sector,
       (select group_concat(CONCAT(e.airline)) as airline from trn_air_flight_details e where e.tid = a.tid  order by e.UID  ) as airline,
       (select e1.DepartureDate from trn_air_flight_details e1 where e1.tid = a.tid order by e1.UID limit 1 ) as depart_date,
       (select group_concat(CONCAT(f.nameref ,' ' , f.givenname , ' ' , f.surname)) from trn_int_air_psngr_dtls f where f.tid = a.tid ) as Pax ,
       (select group_concat(CONCAT(g.NameReference ,' ' , g.givenname , ' ' , g.surname)) from trn_air_psngr_dtls g where g.tid = a.tid ) as domPax ,
       b.adults,b.child,b.infant
       from trn_tranction a , trn_air_pnr_details b , trn_tid_payment_master c
       where a.tid = b.tid and a.tid = c.tid and  a.status in ('Pending') and a.holdpnr = 'Y'
       and a.user_type in ('C', 'S') order by a.tid;

    else
    	
       select a.tid,a.tr_type,a.Enc_TransId,b.pnr_no,a.holdpnr,a.holdpnr_validity,
       c.amount,a.status,a.Tr_type,
       (select group_concat(CONCAT(d.Origin,'-',d.Destination)) as sector from trn_air_flight_details d where d.tid = a.tid order by d.UID ) as sector,
       (select group_concat(CONCAT(e.airline)) as airline from trn_air_flight_details e where e.tid = a.tid  order by e.UID  ) as airline,
       (select e1.DepartureDate from trn_air_flight_details e1 where e1.tid = a.tid order by e1.UID limit 1 ) as depart_date,
       (select group_concat(CONCAT(f.nameref ,' ' , f.givenname , ' ' , f.surname)) from trn_int_air_psngr_dtls f where f.tid = a.tid ) as Pax ,
       (select group_concat(CONCAT(g.NameReference ,' ' , g.givenname , ' ' , g.surname)) from trn_air_psngr_dtls g where g.tid = a.tid ) as domPax ,
       b.adults,b.child,b.infant
       from trn_tranction a , trn_air_pnr_details b , trn_tid_payment_master c
       where a.tid = b.tid and a.tid = c.tid and  a.status in ('Pending') and a.holdpnr = 'Y'
       and a.user_type in ('C', 'S') and a.user_id = agentid order by a.tid;

	end if;	
	
	END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_non_pnr_flight_cancellation_request_list` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_non_pnr_flight_cancellation_request_list`(loggedInUserId INTEGER(10), dateFrom DATE, dateTo DATE, statusType VARCHAR(100))
    DETERMINISTIC
BEGIN
SELECT D.tr_type, PNR_No eticket_no, C.uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,D.Status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,A.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A, trn_air_psngr_dtls C, trn_tranction D, if_corporates_dtls E, trn_air_pnr_details F
  WHERE A.tid = C.Tid AND A.tid = D.Tid AND D.User_ID = E.User_ID and  D.User_Type in ('S','C') AND A.tid = F.Tid
    and sync_flag = 'N'   and (can_status = statusType or statusType = ' ')
        group by A.can_id

  union all

  SELECT D.tr_type, PNR_No eticket_no, C.uid, CONCAT(C.`nameref`, ' ', C.`givenname`,' ', C.`surname`) passengerName,
    D.User_ID bookedById,D.Trans_Date,D.Status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,A.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A, `trn_int_air_psngr_dtls` C, trn_tranction D, if_corporates_dtls E, trn_air_pnr_details F
  WHERE A.tid = C.Tid AND A.tid = D.Tid AND D.User_ID = E.User_ID and  D.User_Type in ('S','C') AND A.tid = F.Tid
    and sync_flag = 'N'  and date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ') group by A.can_id


   union all

SELECT D.tr_type, PNR_No eticket_no, C.uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,D.Status,  E.NAME bookedByCorp, E.NAME bookedByUser,E.MOBILE_NUMBER agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,A.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A, trn_air_psngr_dtls C, trn_tranction D, if_guest_dtls E, trn_air_pnr_details F
  WHERE A.tid = C.Tid AND A.tid = D.Tid AND D.User_ID = E.GUEST_ID and D.User_Type = 'G'  AND A.tid = F.Tid
     and (can_status = statusType or statusType = ' ')
        group by A.can_id

      union all

  SELECT D.tr_type, PNR_No eticket_no, C.uid, CONCAT(C.`nameref`, ' ', C.`givenname`,' ', C.`surname`) passengerName,
    D.User_ID bookedById,D.Trans_Date,D.Status, E.NAME bookedByCorp, E.NAME bookedByUser,E.MOBILE_NUMBER agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,A.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A, `trn_int_air_psngr_dtls` C, trn_tranction D, if_guest_dtls E, trn_air_pnr_details F
  WHERE A.tid = C.Tid AND A.tid = D.Tid AND D.User_ID = E.GUEST_ID and D.User_Type = 'G' AND A.tid = F.Tid
    and date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ') group by A.can_id



      union all

SELECT D.tr_type, PNR_No eticket_no, C.uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,D.Status,   E.UserName bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, A.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,A.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A, trn_air_psngr_dtls C, trn_tranction D, if_user_dtls E, trn_air_pnr_details F
  WHERE A.tid = C.Tid AND A.tid = D.Tid AND D.User_ID = E.User_ID and D.User_Type = 'R'  AND A.tid = F.Tid
     and (can_status = statusType or statusType = ' ')
        group by A.can_id

      union all

  SELECT D.tr_type, PNR_No eticket_no, C.uid, CONCAT(C.`nameref`, ' ', C.`givenname`,' ', C.`surname`) passengerName,
    D.User_ID bookedById,D.Trans_Date,D.Status,  E.UserName bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,A.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A, `trn_int_air_psngr_dtls` C, trn_tranction D, if_user_dtls E, trn_air_pnr_details F
  WHERE A.tid = C.Tid AND A.tid = D.Tid AND D.User_ID = E.User_ID and D.User_Type = 'R' AND A.tid = F.Tid
    and date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ') group by A.can_id



    ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_non_pnr_flight_cancellation_request_list_intl` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `get_non_pnr_flight_cancellation_request_list_intl`(loggedInUserId INTEGER(10), dateFrom DATE, dateTo DATE, statusType VARCHAR(100))
    DETERMINISTIC
BEGIN
SELECT D.tr_type, PNR_No eticket_no, C.uid, CONCAT(C.NameRef, ' ', C.GivenName,' ', C.Surname) passengerName,
    D.User_ID bookedById,D.Trans_Date,D.Status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,A.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid and f.Type_of_Fare = A.journey_type GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A, trn_air_psngr_dtls C, trn_tranction D, if_corporates_dtls E, trn_air_pnr_details F 
  WHERE A.tid = C.Tid AND A.tid = D.Tid AND D.User_ID = E.User_ID AND A.tid = F.Tid 
    and sync_flag = 'N'  and date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ') 
        group by A.can_id
        
  union all
        
  SELECT D.tr_type, PNR_No eticket_no, C.uid, CONCAT(C.`nameref`, ' ', C.`givenname`,' ', C.`surname`) passengerName,
    D.User_ID bookedById,D.Trans_Date,D.Status, E.Corp_Name bookedByCorp, E.UserName bookedByUser,E.MobileNumber agentMobileNumber,
    A.can_id, A.tid, can_req_datetime, can_req_remark, can_req_by, can_status, can_remark, can_by,
    can_datetime, refund_status, refund_datetime, refund_remark, refund_by, cancel_charges, refund_amount,D.Remarks,D.cancelation_request_date,
    commission_recalled, final_refund_amount, dr_num, A.request_ipaddress, dz_number, Travlogy_cancellation_charge,
    Airline_cancellation_charge, Travlogy_hidden_charge, Tds_reversed, Ecess_reversed, HEcess_reversed,
    Stax_reversed, Auto_refund_flag, F.journey_type, discount_recalled, partner_refund, partner_cancellation_charges,
    supplier_unique_id, gst_reversed,A.can_id,( F.`adults`+F.`child`+F.`infant`) AS passengers ,D.cancelation_request_date ,
    (SELECT GROUP_CONCAT(CONCAT(NameReference,' ',givenname,' ',surname)) FROM trn_air_psngr_dtls G WHERE G.tid = A.tid )AS paxname
    ,(SELECT Phone_num FROM trn_delivery_address_dtls I WHERE I.Tid = A.tid )AS passengerMobileNumber
    ,(SELECT DepartureDate FROM trn_air_flight_details H WHERE H.Tid = A.tid GROUP BY Tid)AS travelDate
    ,((SELECT SUM(f.ActualAdultBaseFare+f.ActualChildBaseFare+f.ActualInfantBaseFare  +f.`ActualTotalTax1`+f.`ActualTotalTax2`)
    FROM trn_air_fare_dtls f WHERE f.`Tid`= A.tid GROUP BY tid)) AS flightFare
  FROM trn_air_cancellation_master A, `trn_int_air_psngr_dtls` C, trn_tranction D, if_corporates_dtls E, trn_air_pnr_details F
  WHERE A.tid = C.Tid AND A.tid = D.Tid AND D.User_ID = E.User_ID AND A.tid = F.Tid 
    and sync_flag = 'N'  and date(can_req_datetime) between dateFrom and dateTo and (can_status = statusType or statusType = ' ') group by A.can_id ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `hotel_refund_transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `hotel_refund_transaction`(_tid int, _refund decimal(12,2))
    DETERMINISTIC
BEGIN
  declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done, _counter int;
  declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile varchar(100);
  declare _balance_credit,_credit_added, _amount, _last_bal decimal(12, 2);
              
  DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
    partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile 
        from if_corporate_credit_limit_log 
        where tid = _tid order by id desc;
  DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
  if(_tid > 0) then
    set _Done = 0;
      set _counter = 0;
    OPEN cursor_credit_limit;
    loop_credit_limit: LOOP
      FETCH cursor_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
      _partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type, _mobile;
    
      IF _Done THEN
      LEAVE loop_credit_limit;
      END IF;
      
      set _amount = _credit_added * -1;
          if(_counter = 0 and _refund > 0) then
      set _amount = _refund;
          end if;
      
      select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
      update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
      
      if(_type = 'HTA') then
      set _type = 'HTAC';
      elseif(_type = 'HTB') then
      set _type = 'HTD';
      elseif(_type = 'HTE') then
      set _type = 'HTV';
      elseif(_type = 'HTAC') then
      set _type = 'HTA';
      elseif(_type = 'HTD') then
      set _type = 'HTB';
      elseif(_type = 'HTV') then
      set _type = 'HTE';
      end if;
    
      INSERT INTO if_corporate_credit_limit_log 
      (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
      VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),CONCAT(_Remarks, ' refund'),_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
     
      set _Done = 0;
          set _counter = _counter + 1;
    END LOOP loop_credit_limit;
    CLOSE cursor_credit_limit;
  end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `if_corporates_dtls_update_UserIdentity` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `if_corporates_dtls_update_UserIdentity`()
    DETERMINISTIC
BEGIN
	declare _UserIdentity varchar(30);
	declare _prefix, _admin_flag varchar(30);
    declare _User_ID, _partner_id, _Done, _count int default 0;

	DECLARE cursor_session_presenter CURSOR FOR SELECT `User_ID`, partner_id, admin_flag FROM `if_corporates_dtls`;
	DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
    OPEN cursor_session_presenter;
		loop_session_presenter: LOOP
			FETCH cursor_session_presenter INTO _User_ID, _partner_id, _admin_flag;
		
			IF _Done THEN
				LEAVE loop_session_presenter;
			END IF;
			
            if(_partner_id != 1002 && _admin_flag = 'Y') then
				Select count(*) into _count from if_corporates_dtls where partner_id != 1002 and admin_flag = 'Y' and User_ID < _User_ID;
				set _prefix= 'GBKDIS';
				set _UserIdentity = concat(_prefix, LPAD( _count + 1, 4, '0'));
			elseif(_partner_id != 1002 && _admin_flag = 'N') then
				Select count(*) into _count from if_corporates_dtls where partner_id != 1002 and admin_flag = 'N'  and User_ID < _User_ID;
				set _prefix= 'GBKDSC';
				set _UserIdentity = concat(_prefix, LPAD( _count + 1, 4, '0'));
			elseif(_partner_id = 1002) then
				Select count(*) into _count from if_corporates_dtls where partner_id = 1002 and User_ID < _User_ID;
				set _prefix= 'GBK';
				set _UserIdentity = concat(_prefix, LPAD( _count + 1, 4, '0'));
			end if;
			update if_corporates_dtls set UserIdentity = _UserIdentity  where User_ID = _User_ID;
            
			set _Done = 0;
		END LOOP loop_session_presenter;
	CLOSE cursor_session_presenter;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_cancel_req` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_cancel_req`(tid INTEGER(11), remark TEXT, req_by VARCHAR(50), req_ipaddress VARCHAR(20), OUT can_id INTEGER(11))
    DETERMINISTIC
BEGIN
insert into trn_air_cancellation_master
(tid,can_req_datetime,can_req_by,can_req_remark,request_ipaddress)
 VALUES (tid,now(),req_by,remark,req_ipaddress);
SELECT LAST_INSERT_ID() into can_id;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_cancel_request` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_cancel_request`(tid INTEGER(11), remark TEXT, req_by VARCHAR(50), req_ipaddress VARCHAR(20), journey_type CHAR(1), OUT can_id INTEGER(11))
    DETERMINISTIC
BEGIN
  insert into `trn_air_cancellation_master` (tid,can_req_datetime,can_req_by,can_req_remark,request_ipaddress,journey_type) VALUES (tid,now(),req_by,remark,req_ipaddress,journey_type);
  SELECT LAST_INSERT_ID() into can_id;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_cancel_request_trn` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_cancel_request_trn`(_t_id INTEGER(11), _remark TEXT, _req_by VARCHAR(50), _req_ipaddress VARCHAR(50), _journey_type CHAR(1), OUT _can_id INTEGER(11))
    DETERMINISTIC
BEGIN
declare _count int(10);
declare _isDomestic, _isReturn tinyint(1) default 0;

select count(*) into _count from trn_air_psngr_dtls where Tid = _t_id;
if(_count > 0) then
  set _isDomestic = 1;
  select count(*) into _count from trn_air_fare_dtls where Type_of_Fare = 'R' and Tid = _t_id;

  if(_count > 0) then
    set _isReturn = 1;
  end if;
end if;

if(_isReturn) then
  select count(*) into _count from trn_air_cancellation_master where tid = _t_id and journey_type = 'O';
    if(_count > 0) then
    select can_id into _can_id from trn_air_cancellation_master where tid = _t_id and journey_type = 'O';
  else
    insert into `trn_air_cancellation_master` (tid,can_req_datetime,can_req_by,can_req_remark,request_ipaddress,journey_type) VALUES (_t_id,now(),_req_by,_remark,_req_ipaddress,'O');
    SELECT LAST_INSERT_ID() into _can_id;
    end if;
    
    select count(*) into _count from trn_air_cancellation_master where tid = _t_id and journey_type = 'R';
    if(_count > 0) then
    select can_id into _can_id from trn_air_cancellation_master where tid = _t_id and journey_type = 'R';
  else
    insert into `trn_air_cancellation_master` (tid,can_req_datetime,can_req_by,can_req_remark,request_ipaddress,journey_type) VALUES (_t_id,now(),_req_by,_remark,_req_ipaddress,'R');
    SELECT LAST_INSERT_ID() into _can_id;
    end if;
else
  select count(*) into _count from trn_air_cancellation_master where tid = _t_id and journey_type = 'O';
    if(_count > 0) then
    select can_id into _can_id from trn_air_cancellation_master where tid = _t_id and journey_type = 'O';
  else
      insert into `trn_air_cancellation_master` (tid,can_req_datetime,can_req_by,can_req_remark,request_ipaddress,journey_type) VALUES (_t_id,now(),_req_by,_remark,_req_ipaddress,'O');
    SELECT LAST_INSERT_ID() into _can_id;
  end if;
end if;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_fixed_departure_cancel_request_trn` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_fixed_departure_cancel_request_trn`(_fd_can_id INTEGER(11))
    DETERMINISTIC
BEGIN
declare _tid_ref, _user_id_1, _trn_air_passenger_id int(10);
declare _user_cancellation_remarks, _supplier_cancellation_remarks, _admin_cancellation_remarks, 
_can_req_datetime, _refund_date, _Corp_Name, _cancellation_date, _pax_type,_supplier_name varchar(500);
declare _supplier_cancellation_charge, _admin_cancellation_charge, _refund_amount,

_adult_base_fare, _adult_tax, _adult_other_charges, _adult_discount,
_child_base_fare, _child_tax, _child_other_charges, _child_discount,
_infant_base_fare, _infant_tax, _infant_other_charges, _infant_discount, 
_company_markup, _distributor_markup, _agent_markup

 decimal(12,2);
declare _isDomestic, _isReturn tinyint(1) default 0;

declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done, _tid int;
declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile,_supplier_id varchar(100);
declare _balance_credit,_credit_added, _amount, _last_bal, _cancel_charges decimal(12, 2);

DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
	partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile 
	from if_corporate_credit_limit_log 
	where tid = (select tid_ref from fixed_departure_cancellation_master where tid_can_id = _fd_can_id );

DECLARE cursor_supplier_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
	partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile
	from fixed_departure_supplier_ledger
	where tid = (select tid_ref from fixed_departure_cancellation_master where tid_can_id = _fd_can_id );
    
DECLARE cursor_fd_cancellation_details CURSOR FOR SELECT trn_air_passenger_id  
	FROM fixed_departure_cancellation_details where can_id = (select can_id from fixed_departure_cancellation_master where tid_can_id = _fd_can_id );    
    
DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
-- set _can_id = _fd_can_id;
-- 1. get cancellation data from fixed departure tables through _fd_can_id    
    
SELECT tid_ref, user_id, user_cancellation_remarks, supplier_cancellation_charge, supplier_cancellation_remarks, 
admin_cancellation_charge, admin_cancellation_remarks, created, cancellation_date, refund_amount, refund_date 
into _tid_ref, _user_id, _user_cancellation_remarks, _supplier_cancellation_charge, _supplier_cancellation_remarks, 
_admin_cancellation_charge, _admin_cancellation_remarks, _can_req_datetime,_cancellation_date, _refund_amount, _refund_date
FROM fixed_departure_cancellation_master
where  cancellation_status = 'COMPANY_APPROVED' and tid_can_id = _fd_can_id;


SELECT adult_base_fare, adult_tax, adult_other_charges, adult_discount,
child_base_fare, child_tax, child_other_charges, child_discount,
infant_base_fare, infant_tax, infant_other_charges, infant_discount, 
company_markup, distributor_markup, agent_markup,supplier_id

into

_adult_base_fare, _adult_tax, _adult_other_charges, _adult_discount,
_child_base_fare, _child_tax, _child_other_charges, _child_discount,
_infant_base_fare, _infant_tax, _infant_other_charges, _infant_discount, 
_company_markup, _distributor_markup, _agent_markup,_supplier_id

 FROM fixed_departure_ticket_details where tid_ref = _tid_ref;    
    
    
SELECT Tr_type, User_ID

into

_transaction_type, _user_id_1

 FROM trn_tranction where Tid = _tid_ref;

set _sender_id = 1;
	
set _cancel_charges = ifnull(_supplier_cancellation_charge, 0) + ifnull(_admin_cancellation_charge, 0);
	
 set _refund_amount = ifnull(_refund_amount, 0) - ifnull(_supplier_cancellation_charge, 0) - ifnull(_admin_cancellation_charge, 0);
    
SELECT Corp_Name into _Corp_Name  FROM if_corporates_dtls where User_ID = _user_id_1;

SELECT agency_name into _supplier_name  FROM fixed_departure_supplier_regisration where uid = _supplier_id;    

select _fd_can_id, _tid_ref, _cancel_charges, _refund_amount, _Corp_Name, _supplier_name, _admin_cancellation_charge, _supplier_cancellation_charge;  


































































































  
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_fixed_departure_cancel_request_trn_org` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_fixed_departure_cancel_request_trn_org`(_fd_can_id INTEGER(11), OUT _can_id INTEGER(11))
    DETERMINISTIC
BEGIN
declare _tid_ref, _user_id_1, _trn_air_passenger_id int(10);
declare _user_cancellation_remarks, _supplier_cancellation_remarks, _admin_cancellation_remarks, 
_can_req_datetime, _refund_date, _Corp_Name, _cancellation_date, _pax_type,_supplier_name varchar(500);
declare _supplier_cancellation_charge, _admin_cancellation_charge, _refund_amount,

_adult_base_fare, _adult_tax, _adult_other_charges, _adult_discount,
_child_base_fare, _child_tax, _child_other_charges, _child_discount,
_infant_base_fare, _infant_tax, _infant_other_charges, _infant_discount, 
_company_markup, _distributor_markup, _agent_markup

 decimal(12,2);
declare _isDomestic, _isReturn tinyint(1) default 0;

declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done, _tid int;
declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile,_supplier_id varchar(100);
declare _balance_credit,_credit_added, _amount, _last_bal decimal(12, 2);

DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
	partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile 
	from if_corporate_credit_limit_log 
	where tid = _tid;
	
DECLARE cursor_supplier_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
	partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile
	from fixed_departure_supplier_ledger
	where tid = _tid;
	
	
    
DECLARE cursor_fd_cancellation_details CURSOR FOR SELECT trn_air_passenger_id  
	FROM fixed_departure_cancellation_details where can_id = _fd_can_id;

DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;

-- 1. get cancellation data from fixed departure tables through _fd_can_id

SELECT tid_ref, user_id, user_cancellation_remarks, supplier_cancellation_charge, supplier_cancellation_remarks, 
admin_cancellation_charge, admin_cancellation_remarks, created, cancellation_date, refund_amount, refund_date 
into _tid_ref, _user_id, _user_cancellation_remarks, _supplier_cancellation_charge, _supplier_cancellation_remarks, 
_admin_cancellation_charge, _admin_cancellation_remarks, _can_req_datetime,_cancellation_date, _refund_amount, _refund_date
FROM fixed_departure_cancellation_master
where  cancellation_status = 'COMPANY_APPROVED' and can_id = _fd_can_id;


SELECT adult_base_fare, adult_tax, adult_other_charges, adult_discount,
child_base_fare, child_tax, child_other_charges, child_discount,
infant_base_fare, infant_tax, infant_other_charges, infant_discount, 
company_markup, distributor_markup, agent_markup,supplier_id

into

_adult_base_fare, _adult_tax, _adult_other_charges, _adult_discount,
_child_base_fare, _child_tax, _child_other_charges, _child_discount,
_infant_base_fare, _infant_tax, _infant_other_charges, _infant_discount, 
_company_markup, _distributor_markup, _agent_markup,_supplier_id

 FROM fixed_departure_ticket_details where tid_ref = _tid_ref;
 
 
SELECT Tr_type

into

_transaction_type

 FROM trn_tranction where Tid = _tid_ref;



-- 3. update trn_air_cancellation_master can id  into trn_air_passeger 

        set _Done = 0;
        OPEN cursor_fd_cancellation_details;
            loop_fd_cancellation_details: LOOP
                FETCH cursor_fd_cancellation_details INTO _trn_air_passenger_id;
            
                IF _Done THEN
                    LEAVE loop_fd_cancellation_details;
                END IF;
                
                IF _transaction_type= '1' THEN

                   SELECT pax_type into _pax_type FROM trn_air_psngr_dtls where UID = _trn_air_passenger_id;
                else
                   SELECT psgrtype into _pax_type FROM `trn_int_air_psngr_dtls` where uid = _trn_air_passenger_id;

                end if;
                
                if(_pax_type = 'ADT') then
					set _refund_amount = _refund_amount + _adult_base_fare + _adult_tax + _adult_other_charges - _adult_discount 
											+ _company_markup + _distributor_markup + _agent_markup;
                elseif(_pax_type = 'CHD') then
					set _refund_amount = _refund_amount + _child_base_fare + _child_tax + _child_other_charges - _child_discount
											+ _company_markup + _distributor_markup + _agent_markup;
                elseif(_pax_type = 'INF') then
					set _refund_amount = _refund_amount + _infant_base_fare + _infant_tax + _infant_other_charges - _infant_discount
											+ _company_markup + _distributor_markup + _agent_markup;
                 end if;
            
                set _Done = 0;
            END LOOP loop_fd_cancellation_details;
        CLOSE cursor_fd_cancellation_details;
        
 set _refund_amount = ifnull(_refund_amount, 0) - ifnull(_supplier_cancellation_charge, 0) - ifnull(_admin_cancellation_charge, 0);
    
SELECT Corp_Name into _Corp_Name  FROM if_corporates_dtls where User_ID = _user_id_1;

SELECT agency_name into _supplier_name  FROM fixed_departure_supplier_regisration where uid = _supplier_id;


-- 2. insert into trn_air_cancellation_master with final refund amount

insert into trn_air_cancellation_master(tid, can_req_datetime, can_req_remark, can_req_by, can_status,can_remark, can_by, can_datetime, refund_status, refund_datetime, refund_remark, refund_by, refund_amount, commission_recalled, final_refund_amount, Auto_refund_flag, journey_type, discount_recalled, partner_refund, cancellation_type)
values (_tid_ref, _can_req_datetime, _user_cancellation_remarks, _Corp_Name, 'Processed', _admin_cancellation_remarks, 'company', _cancellation_date, 'Processed', current_timestamp(), _admin_cancellation_remarks, 'company', _refund_amount, 0.00, _refund_amount, 1, 'O', 200, 'N', 1);

select last_insert_id() into _can_id;

-- 3. update trn_air_cancellation_master can id  into trn_air_passeger 

        set _Done = 0;
        OPEN cursor_fd_cancellation_details;
            loop_fd_cancellation_details: LOOP
                FETCH cursor_fd_cancellation_details INTO _trn_air_passenger_id;
            
                IF _Done THEN
                    LEAVE loop_fd_cancellation_details;
                END IF;
                
                update trn_eticket_dtl set can_id = _can_id where Tid = _tid_ref and pass_uid = _trn_air_passenger_id;
            
                set _Done = 0;
            END LOOP loop_fd_cancellation_details;
        CLOSE cursor_fd_cancellation_details;


-- 4. ledger entries for agent, distributor and company

    set _tid = _tid_ref;

    if(_tid > 0) then
        set _Done = 0;
        OPEN cursor_credit_limit;
            loop_credit_limit: LOOP
                FETCH cursor_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
                    _partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type, _mobile;
            
                IF _Done THEN
                    LEAVE loop_credit_limit;
                END IF;
              
                set _amount = _credit_added * -1;
                
                select balance_credit into _last_bal from if_corporates_dtls where user_id = _user_id for update;
                update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
                
                INSERT INTO if_corporate_credit_limit_log 
                    (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
                    VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),CONCAT(_Remarks, ' refund'),_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid, _mobile);
             
             
             
             
                set _Done = 0;
            END LOOP loop_credit_limit;
        CLOSE cursor_credit_limit;
        
        
        set _Done = 0;
        OPEN cursor_supplier_credit_limit;
            loop_credit_limit: LOOP
                FETCH cursor_supplier_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
                    _partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type, _mobile;

                IF _Done THEN
                    LEAVE loop_credit_limit;
                END IF;

                set _amount = _credit_added * -1;

                select wallet_balance into _last_bal from fixed_departure_supplier_regisration where uid = _supplier_id for update;
                update fixed_departure_supplier_regisration set wallet_balance = wallet_balance + _amount  where  uid= _supplier_id;

                INSERT INTO fixed_departure_supplier_ledger
                    (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
                    VALUES (_supplier_id,_last_bal,_amount,_updated_by,_partnerid,now(),CONCAT(_Remarks, ' refund'),_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid, _mobile);




                set _Done = 0;
            END LOOP loop_credit_limit;
        CLOSE cursor_credit_limit;
      end if;
        
-- 5. update fixed departure tables with refund amount

    update fixed_departure_cancellation_master set cancellation_status = 'REFUNDED', refund_amount = _refund_amount, refund_date = current_date() where can_id = _fd_can_id;


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_flight_transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_flight_transaction`(t_tr_air TINYINT(1), t_user_id INTEGER(10), t_user_type CHAR(1), p_pnrno CHAR(10), p_origin CHAR(10), p_destin CHAR(10), p_journey_type CHAR(1), p_total_basefare INTEGER(11), p_travlogy_total_basefare INTEGER(11), p_tax1 INTEGER(5), p_tax2 INTEGER(5), deladd_cityname VARCHAR(100), deladd_statename VARCHAR(100), deladd_postelcode VARCHAR(25), deladd_countryname VARCHAR(100), deladd_firstname VARCHAR(150), deladd_lastname VARCHAR(150), deladd_phonenum VARCHAR(20), deladd_address TEXT, deladd_housenum VARCHAR(101), deladd_streetname VARCHAR(49), air_eticket CHAR(1), currency_code VARCHAR(5), t_webservices VARCHAR(20), t_auto_eticket CHAR, _adults TINYINT(4), _child TINYINT(4), _infant TINYINT(4), deladd_landline VARCHAR(50), deladd_mobile VARCHAR(20), email varchar(100), OUT tranid INTEGER(11))
    DETERMINISTIC
BEGIN







insert into `trn_tranction` (Trans_Date,User_ID,User_Type,webservices,auto_eticket) values (now(),t_user_id,t_user_type,t_webservices,t_auto_eticket);



SELECT LAST_INSERT_ID() into tranid;







insert into `trn_air_pnr_details` (Tid,PNR_No,Origin,Destination,Journey_Type,TotalBaseFare,TravlogyTotalBaseFare,Tax1,Tax2,Created_Date,Eticket,currency_code,adults,child,infant) values (tranid,p_pnrno,p_origin,p_destin,p_journey_type,p_total_basefare,p_travlogy_total_basefare,p_tax1,p_tax2,now(),air_eticket,currency_code,_adults,_child,_infant);



insert into `trn_delivery_address_dtls` (Tid,City_Name,State_Name,Postal_Code,Country_Name,First_name,Last_name,Phone_num,Address,House_Num,Street_Name,land_line,mobile, email) values (tranid,deladd_cityname,deladd_statename,deladd_postelcode,deladd_countryname,deladd_firstname,deladd_lastname,deladd_phonenum,deladd_address,deladd_housenum,deladd_streetname,deladd_landline,deladd_mobile,email);







set tranid=tranid;



COMMIT;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_intl_transaction_v1` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_intl_transaction_v1`(_Webservice VARCHAR(20), _User_ID INTEGER(10), _User_Type CHAR(1), _Enc_Transid VARCHAR(16), _Status VARCHAR(11), _Tr_Type CHAR(1), _Payement_Mode VARCHAR(20), _partnerid VARCHAR(20), _ipaddr VARCHAR(20), _transCharge INTEGER(11), _subPSAid INTEGER(11), _auto_eticket CHAR(1), _priceflag CHAR(1), OUT _Tranid INTEGER(11))
    DETERMINISTIC
BEGIN
insert into `trn_tranction`
(Trans_Date,User_ID,User_Type,Enc_TransId,Status,Tr_type,webservices,payment_mode,partnerid,auto_eticket,priceflag,request_ipaddress,
transaction_charges,Sub_Psa_ID) values
(now(),_User_ID ,_User_Type,_Enc_Transid,_Status,_Tr_Type,_Webservice,_Payement_Mode,_Partnerid,
_auto_eticket,_priceflag,_ipaddr,_transCharge,_subPSAid);

SELECT LAST_INSERT_ID() into _Tranid;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_offline_transactions` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_offline_transactions`(_Webservice VARCHAR(20), _User_ID INTEGER(10), _User_Type CHAR(1), _Enc_Transid VARCHAR(16), _Status VARCHAR(11), _Tr_Type CHAR(2), _Payement_Mode VARCHAR(20), _partnerid VARCHAR(20), _ipaddr VARCHAR(100), _transCharge INTEGER(11), _login_id VARCHAR(20), _eticketflag VARCHAR(1), OUT _Tranid INTEGER(11))
    DETERMINISTIC
BEGIN
  declare _reference_no_code varchar(30);
  insert into `trn_tranction`
  (Trans_Date,User_ID,User_Type,Enc_TransId,Status,Tr_type,webservices,payment_mode,partnerid,auto_eticket,priceflag,request_ipaddress,transaction_charges,user,eticket_flag,Login_Id) values
  (now(),_User_ID ,_User_Type,_Enc_Transid,_Status,_Tr_Type,_Webservice,_Payement_Mode,_Partnerid,'N','N',_ipaddr,_transCharge,_login_id,_eticketflag,_login_id);
  SELECT LAST_INSERT_ID() into _Tranid;

  set _reference_no_code = DATE_FORMAT(now(), "%d%m%Y-%h%i%s");
    
  if(_Tr_Type = '17') then
    set _reference_no_code = concat('GRC', '-', _reference_no_code, '-', _Tranid);
  elseif(_Tr_Type = '18') then
    set _reference_no_code = concat('GMT', '-', _reference_no_code, '-', _Tranid);
  elseif(_Tr_Type = '4') then
    set _reference_no_code = concat('GBS', '-', _reference_no_code, '-', _Tranid);
  elseif(_Tr_Type = '2') then
    set _reference_no_code = concat('GHT', '-', _reference_no_code, '-', _Tranid);
  elseif(_Tr_Type = '19') then
    set _reference_no_code = concat('GPG', '-', _reference_no_code, '-', _Tranid);
  elseif(_Tr_Type = '21') then
    set _reference_no_code = concat('GAP', '-', _reference_no_code, '-', _Tranid);
  else
    set _reference_no_code = concat('A',_Tranid);
  end if;
  update trn_tranction set ref_id = _reference_no_code where tid = _Tranid;
commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_package_category_master` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_package_category_master`(_caregory_description VARCHAR(200), _domestic_international VARCHAR(10), OUT category_id INTEGER(11))
    DETERMINISTIC
BEGIN
insert ignore into package_category_master(caregory_description,domestic_international)
values(_caregory_description,_domestic_international);

SELECT LAST_INSERT_ID() into category_id;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_package_hotel_info` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_package_hotel_info`(_description VARCHAR(200), _row INTEGER(11), _coloum INTEGER(11), _dealid INTEGER(11), OUT Info_id INTEGER(11))
    DETERMINISTIC
BEGIN

insert into package_hotel_info(description,h_row,h_coloum,deal_id)
values(_description,_row,_coloum,_dealid);

SELECT LAST_INSERT_ID() into Info_id;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_package_hotel_info_detail` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_package_hotel_info_detail`(_description TEXT, _Info_id INTEGER(11), OUT Infodetail_id INTEGER(11))
    DETERMINISTIC
BEGIN
insert into package_hotel_info_detail(h_description,Info_id)
values(_description,_Info_id);

SELECT LAST_INSERT_ID() into Infodetail_id;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_package_itinerary_subelement_master` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_package_itinerary_subelement_master`(_heading VARCHAR(200), _description TEXT, _dayindicator INTEGER(11), _image VARCHAR(100), OUT uid INTEGER(11))
    DETERMINISTIC
BEGIN
insert into package_itinerary_subelement_master(heading,description,dayindicator, image)
values(_heading,_description,_dayindicator, _image);

SELECT LAST_INSERT_ID() into uid;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_package_itineraty_master` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_package_itineraty_master`(_dayheading VARCHAR(200), _dealid INTEGER(11), OUT uid INTEGER(11))
    DETERMINISTIC
BEGIN

insert into package_itineraty_master(dayheading,dealid)
values(_dayheading,_dealid);

SELECT LAST_INSERT_ID() into uid;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_package_master` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_package_master`(_Packagename VARCHAR(200), _highlightoftour TEXT, _valid_from VARCHAR(20), _valid_to VARCHAR(20), _packagestartfrom VARCHAR(100), _packageendsat VARCHAR(100), _days TINYINT(4), _night TINYINT(4), _priceonwards DOUBLE(15,2), _categoryId INTEGER(11), _imagename VARCHAR(60), OUT dealid INTEGER(11))
    DETERMINISTIC
    COMMENT 'Create by Nitesh date 29-05-2015  QUERY for insert in package ma'
BEGIN
insert into package_master( packagename,highlightoftour,valid_from,valid_to,packagestartfrom,packageendsat,days,nights,priceonwards,imagename)
values(_Packagename,_highlightoftour,_valid_from,_valid_to,_packagestartfrom,_packageendsat,_days,_night,_priceonwards,_imagename);

SELECT LAST_INSERT_ID() into dealid;

insert into package_category_map set category_id = _categoryId, dealid = dealid;

COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_tnc_highlight_header` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_tnc_highlight_header`(_Dealid INTEGER(11), _Heading VARCHAR(45), OUT HeadId INTEGER(11))
    DETERMINISTIC
    COMMENT 'Created by Vincent date 29-08-2021  QUERY for insert in package tnc highlight'
BEGIN
insert into package_tnc_highlight_heading(dealid,heading)
values(_dealid,_Heading);

SELECT LAST_INSERT_ID() into HeadId;

COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_transaction_agent` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_transaction_agent`(t_tr_air TINYINT(1), t_user_id INTEGER(10), t_user_type CHAR(1), p_pnrno CHAR(10), p_origin CHAR(10), p_destin CHAR(10), p_journey_type CHAR(1), p_total_basefare INTEGER(11), p_travlogy_total_basefare INTEGER(11), p_tax1 INTEGER(5), p_tax2 INTEGER(5), deladd_cityname VARCHAR(100), deladd_statename VARCHAR(100), deladd_postelcode VARCHAR(25), deladd_countryname VARCHAR(100), deladd_firstname VARCHAR(150), deladd_lastname VARCHAR(150), deladd_phonenum VARCHAR(20), deladd_address TEXT, deladd_housenum VARCHAR(101), deladd_streetname VARCHAR(49), air_eticket CHAR(1), currency_code VARCHAR(5), t_webservices VARCHAR(20), t_auto_eticket CHAR, _adults TINYINT(4), _child TINYINT(4), _infant TINYINT(4), deladd_landline VARCHAR(50), deladd_mobile VARCHAR(20), OUT tranid INTEGER(11))
    DETERMINISTIC
BEGIN







insert into `trn_tranction` (Trans_Date,Tr_Air,User_ID,User_Type,webservices,auto_eticket) values (now(),t_tr_air,t_user_id,t_user_type,t_webservices,t_auto_eticket);



SELECT LAST_INSERT_ID() into tranid;







insert into `trn_air_pnr_details` (Tid,PNR_No,Origin,Destination,Journey_Type,TotalBaseFare,TravlogyTotalBaseFare,Tax1,Tax2,Created_Date,Eticket,currency_code,adults,child,infant) values (tranid,p_pnrno,p_origin,p_destin,p_journey_type,p_total_basefare,p_travlogy_total_basefare,p_tax1,p_tax2,now(),air_eticket,currency_code,_adults,_child,_infant);



insert into `trn_delivery_address_dtls` (Tid,City_Name,State_Name,Postal_Code,Country_Name,First_name,Last_name,Phone_num,Address,House_Num,Street_Name,land_line,mobile) values (tranid,deladd_cityname,deladd_statename,deladd_postelcode,deladd_countryname,deladd_firstname,deladd_lastname,deladd_phonenum,deladd_address,deladd_housenum,deladd_streetname,deladd_landline,deladd_mobile);






set tranid=tranid;



COMMIT;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_transaction_topup_incentive` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_transaction_topup_incentive`(t_user_type CHAR(1), t_user_id INTEGER(10), t_payment_mode VARCHAR(20), t_partnerid VARCHAR(20), t_req_ipaddress VARCHAR(20), t_topup_amount INTEGER(11), t_sfees INTEGER(11), t_netfees INTEGER(11), t_enc_transid VARCHAR(20), t_incentive INTEGER(11), OUT tranid INTEGER(11))
    DETERMINISTIC
BEGIN
INSERT INTO `trn_tranction` (User_Type,User_ID,payment_mode,Tr_type,partnerid,request_ipaddress,Trans_Date,Enc_TransId) VALUES (t_user_type,t_user_id,t_payment_mode,'10',t_partnerid,t_req_ipaddress,NOW(),t_enc_transid);
SELECT LAST_INSERT_ID() INTO tranid;
INSERT INTO `trn_topup_amount` (Tid,topup_amount,sfees,netfees,topupdate,incentive) VALUES (tranid,t_topup_amount,t_sfees,t_netfees,NOW(),t_incentive);
SET tranid=tranid;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_transaction_topup_incentive_gst` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_transaction_topup_incentive_gst`(t_user_type CHAR(1), t_user_id INTEGER(10), t_payment_mode VARCHAR(20), t_partnerid VARCHAR(20), t_req_ipaddress VARCHAR(20), t_topup_amount DOUBLE(15,2), t_sfees DOUBLE(15,2), t_netfees DOUBLE(15,2), t_enc_transid VARCHAR(20), t_incentive DOUBLE(15,2), _sgst DOUBLE(15,2), _cgst DOUBLE(15,2), _gateway_fee DOUBLE(15,2), OUT tranid INTEGER(11))
    DETERMINISTIC
BEGIN
INSERT INTO `trn_tranction` (User_Type,User_ID,payment_mode,Tr_type,partnerid,request_ipaddress,Trans_Date,Enc_TransId) VALUES (t_user_type,t_user_id,t_payment_mode,'10',t_partnerid,t_req_ipaddress,NOW(),t_enc_transid);
SELECT LAST_INSERT_ID() INTO tranid;
INSERT INTO `trn_topup_amount` (Tid,topup_amount,sfees,netfees,topupdate,incentive,sgst,cgst,gateway_fee)
VALUES (tranid,t_topup_amount,t_sfees,t_netfees,NOW(),t_incentive,_sgst,_cgst,_gateway_fee);
SET tranid=tranid;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_transaction_topup_incentive_gst_dmt` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insert_transaction_topup_incentive_gst_dmt`(t_user_type CHAR(1), t_user_id INTEGER(10), t_payment_mode VARCHAR(20), t_partnerid VARCHAR(20), t_req_ipaddress VARCHAR(20), t_topup_amount DOUBLE(15,2), t_sfees DOUBLE(15,2), t_netfees DOUBLE(15,2), t_enc_transid VARCHAR(20), t_incentive DOUBLE(15,2), _sgst DOUBLE(15,2), _cgst DOUBLE(15,2), _gateway_fee DOUBLE(15,2), _dmt_nondmt CHAR(10), OUT tranid INTEGER(11))
    DETERMINISTIC
BEGIN
INSERT INTO `trn_tranction` (User_Type,User_ID,payment_mode,Tr_type,partnerid,request_ipaddress,Trans_Date,Enc_TransId) VALUES (t_user_type,t_user_id,t_payment_mode,'10',t_partnerid,t_req_ipaddress,NOW(),t_enc_transid);
SELECT LAST_INSERT_ID() INTO tranid;
INSERT INTO `trn_topup_amount` (Tid,topup_amount,sfees,netfees,topupdate,incentive,sgst,cgst,gateway_fee,dmt_nondmt)
VALUES (tranid,t_topup_amount,t_sfees,t_netfees,NOW(),t_incentive,_sgst,_cgst,_gateway_fee,_dmt_nondmt);
SET tranid=tranid;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insurance_partial_refund_transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `insurance_partial_refund_transaction`(_tid int, _seat_id int, _company_cancellation_charge_per_seat decimal(12,2), _suppler_refunded_amount  decimal(12,2),  _company_id int, OUT refund_bal DOUBLE(15,2))
    DETERMINISTIC
BEGIN
	declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done, _agent_id, _distributor_id, 
		_agent_partner_id, _reference_no, _no_of_seats, _count int;
	declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile, _agent_name,_userType,paymentMode varchar(100);
	declare _balance_credit,_credit_added, _amount, _last_bal, _supplier_invoice_amount,
		_seat_offered_price, _supplier_charge, _company_charge, _distributor_charge, _distributor_tds, _agent_charge, _agent_tds, _seat_booking_amount decimal(12, 2);
  
        
	if(_tid > 0) then
		SELECT User_ID into _agent_id FROM trn_tranction where Tid = _tid;
		SELECT User_Type into _userType FROM trn_tranction where Tid = _tid;
		SELECT payment_mode into paymentMode FROM trn_tranction where Tid = _tid;



		SELECT distributor_id, agent_partner_id into _distributor_id, _agent_partner_id 
			FROM if_agent_distributor_mapping where agent_id = _agent_id;
            
		select reference_no, supplier_invoice_amount, no_of_seats into _reference_no, _supplier_invoice_amount, _no_of_seats 
			from insurance_transaction_helper where tid_ref = _tid;

		SELECT Corp_Name into _agent_name FROM if_corporates_dtls where User_ID = _agent_id;
    
		set _updated_by = _agent_name;
		set _partnerid = _agent_partner_id;
		set _virtual_transaction = 'N';
		set _deposit_req_id = 0;
		set _transaction_type = 'GBS';
			
		-- 1. single seat cancellation
		if(_seat_id > 0) then
			update insurance_passenger set is_cancelled = 1 where seat_index = _seat_id and tid_ref = _tid;

			select count(*) into _count from insurance_passenger where tid_ref = _tid and is_cancelled = 0;

			if(_count = 0) then
				update insurance_transaction_helper set is_cancelled = 1, status_text = 'Cancelled', status = 3 where tid_ref = _tid;
			end if;


			SELECT seat_offered_price, seat_booking_amount, supplier_charge, company_charge, distributor_charge, distributor_tds, agent_charge, agent_tds, phone_no 
				into _seat_offered_price,_seat_booking_amount, _supplier_charge, _company_charge, _distributor_charge, _distributor_tds, _agent_charge, _agent_tds, _mobile
				FROM insurance_passengerr where tid_ref = _tid;
			
            set refund_bal= _seat_booking_amount - (_seat_offered_price - _suppler_refunded_amount - _company_cancellation_charge_per_seat);
			
			if(( _userType ="S" || _userType="C" ) && paymentMode="Corporate") then 
				-- BUS_AGENT 'BSA' bus ticket price reversal (+)
				set _amount = refund_bal;
				if(_amount <> 0) then
				set _type = 'BSAC';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against commission/charge refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_AGENT_CREDIT 'BSAC'  bus ticket commission price reversal (-)

				set _amount = _agent_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSA';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against commission/charge refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_AGENT 'BSA' bus ticket commission tds price reversal (+)

				set _amount = _agent_tds;
				if(_amount <> 0) then
					set _type = 'BSAC';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against TDS refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;	
				-- BUS_DISTRIBUTOR_CREDIT 'BSB'

				set _amount = _distributor_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSD';
					set _receiver_id = _distributor_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against commission/charge refund');
					set _user_id = _distributor_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_DISTRIBUTOR_DEBIT 'BSD'

				set _amount = _distributor_tds;
				if(_amount <> 0) then
					set _type = 'BSB';
					set _receiver_id = _distributor_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against TDS refund');
					set _user_id = _distributor_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;

				-- BUS_COMPANY_CREDIT 'BSE'

				set _amount = _company_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSV';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against commission/charge refund');
					set _user_id = _company_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_COMPANY_DEBIT 'BSV'

				set _amount = _supplier_charge;
				if(_amount <> 0) then
					set _type = 'BSE';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against supplier charge refund');
					set _user_id = _company_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _company_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks, _virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
			end if;
		-- 2. all seat cancellation
		else

			select IFNULL(supplier_invoice_amount, 0), IFNULL(supplier_charge,0), IFNULL(company_charge,0), IFNULL(distributor_charge +distributor_tds ,0), IFNULL(agent_charge +agent_tds ,0), 
			IFNULL((booking_amount + commission - supplier_commission),0), IFNULL(distributor_tds,0),  IFNULL(agent_tds,0)
			into _seat_offered_price, _supplier_charge, _company_charge, _distributor_charge, _agent_charge, 
			_seat_booking_amount, _distributor_tds, _agent_tds
			from insurance_transaction_helper where tid_ref = _tid;

			SELECT phone_no into _mobile FROM insurance_passenger where tid_ref = _tid limit 1;
			set refund_bal= _seat_booking_amount - (_seat_offered_price - _suppler_refunded_amount) - (_company_cancellation_charge_per_seat * _no_of_seats);
				
            if(( _userType ="S" || _userType="C" ) && paymentMode="Corporate") then  
				-- BUS_AGENT 'BSA' bus ticket price reversal (+)
				set _amount = refund_bal;
				if(_amount <> 0) then
					set _type = 'BSAC';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against ticket price refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;	
				-- BUS_AGENT_CREDIT 'BSAC'  bus ticket commission price reversal (-)

				set _amount = _agent_charge * -1;
				if(_amount <> 0) then
				set _type = 'BSA';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against agent commission/charge refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_AGENT 'BSA' bus ticket commission tds price reversal (+)

				set _amount = _agent_tds;
				if(_amount <> 0) then
					set _type = 'BSAC';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against agent TDS refund');
					set _user_id = _agent_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
				-- BUS_DISTRIBUTOR_CREDIT 'BSB'

				set _amount = _distributor_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSD';
					set _receiver_id = _distributor_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against distributor commission/charge refund');
					set _user_id = _distributor_id;

				
					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;

				-- BUS_DISTRIBUTOR_DEBIT 'BSD'

				set _amount = _distributor_tds;
				if(_amount <> 0) then
					set _type = 'BSB';
					set _receiver_id = _distributor_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against distributor TDS refund');
					set _user_id = _distributor_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;

				-- BUS_COMPANY_CREDIT 'BSE'

				set _amount = _company_charge * -1;
				if(_amount <> 0) then
					set _type = 'BSV';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against company commission/charge refund');
					set _user_id = _company_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;

				-- BUS_COMPANY_DEBIT 'BSV'

				set _amount = _supplier_charge;
				if(_amount <> 0) then
					set _type = 'BSE';
					set _receiver_id = _agent_id;
					set _sender_id = _company_id;
					set _Remarks = CONCAT('Reference No : ', _reference_no, ' against supplier charge refund');
					set _user_id = _company_id;

					select balance_credit into _last_bal from if_corporates_dtls where user_id= _company_id for update;
					update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;

					INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks, _virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
				end if;
			end if;
			update insurance_passenger set is_cancelled = 1 where tid_ref = _tid;
			update insurance_transaction_helper set is_cancelled = 1, status_text = 'Cancelled', status = 3, refund_amount = refund_bal, is_refunded = 1 where tid_ref = _tid;
		end if;
	end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ins_price_request` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `ins_price_request`(_sessionid VARCHAR(30), _req_obj TEXT, _webservices VARCHAR(20), _carrier VARCHAR(5), _origin VARCHAR(50), _destination VARCHAR(50), _NoOfAdults TINYINT(1), _NoofChilds TINYINT(1), _NoofInfant TINYINT(1))
    DETERMINISTIC
BEGIN



insert into price_request_web
(session_id,req_obj,webservices,query_date,carrier,origin,destination,
NoOfAdults,NoofChilds,NoofInfant)
values
(session_id,_req_obj,_webservices,now(),_carrier,_origin,_destination,_NoOfAdults,_NoofChilds,_NoofInfant);


END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ins_price_response` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `ins_price_response`(_sessionid VARCHAR(50), _res_obj LONGBLOB)
    DETERMINISTIC
BEGIN



     INSERT INTO `price_response_web`(SESSION_ID,RES_OBJ) VALUES ( _sessionid ,_res_obj); 



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `irctcpg_refund_transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `irctcpg_refund_transaction`(_tid int,  OUT _ledgerIds varchar(500))
    DETERMINISTIC
BEGIN
	declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done int;
	declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile varchar(100);
	declare _balance_credit,_credit_added, _amount, _last_bal decimal(12, 2);

	DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
		partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile 
        from if_corporate_credit_limit_log 
        where tid = _tid;
	DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
     set _ledgerIds = 0;
    if(_tid > 0) then
		set _Done = 0;
		OPEN cursor_credit_limit;
			loop_credit_limit: LOOP
				FETCH cursor_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
					_partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type, _mobile;
			
				IF _Done THEN
					LEAVE loop_credit_limit;
				END IF;
              
				set _amount = _credit_added * -1;
                
                select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
				update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
                
                if(_type = 'ISA') then
					set _type = 'ISAC';
                elseif(_type = 'ISB') then
					set _type = 'ISD';
				elseif(_type = 'ISE') then
					set _type = 'ISV';
				elseif(_type = 'ISAC') then
					set _type = 'ISA';
                elseif(_type = 'ISD') then
					set _type = 'ISB';
				elseif(_type = 'ISV') then
					set _type = 'ISE';
                end if;
		
				INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),CONCAT(_Remarks, ' failed/refund'),_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid, _mobile);
			 
              set _ledgerIds = concat(_ledgerIds, '|', last_insert_id());
             
				set _Done = 0;
			END LOOP loop_credit_limit;
		CLOSE cursor_credit_limit;
      end if; 
	
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `irctc_revert_process_refund` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `irctc_revert_process_refund`(_upload_type varchar(20), _date DATE)
    DETERMINISTIC
BEGIN
	declare _refunded_ledger_ids varchar(5000);
	declare _ledger_id varchar(100);

	declare  _count, _user_id, _id ,_done, inc int(10);
	declare _credit_added, _balance_credit, _new_balance_credit, _ledger_balance_credit, _new_ledger_balance_credit decimal(12, 2);

	DEClARE cursor_pax CURSOR FOR SELECT id, balance_credit  FROM if_corporate_credit_limit_log where user_id = _user_id and id > _ledger_id;
	DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;

	SELECT refunded_ledger_ids into _refunded_ledger_ids  FROM irctc_upload_file_process_log where `date` = _date and upload_type = _upload_type;


	set _count = 1+ LENGTH(_refunded_ledger_ids)
				- LENGTH( REPLACE ( _refunded_ledger_ids, "|", "") );
                
				
	set inc = 1;      
	WHILE inc <= _count DO

		set _ledger_id = SUBSTRING_INDEX(SUBSTRING_INDEX(_refunded_ledger_ids, '|', inc), '|', -1);

		SELECT user_id, credit_added  into _user_id, _credit_added  FROM if_corporate_credit_limit_log where id = _ledger_id;

		set _credit_added = _credit_added * -1;


		SELECT balance_credit into _balance_credit FROM if_corporates_dtls where User_ID = _user_id;

		set _new_balance_credit = _balance_credit+ _credit_added;

		update if_corporates_dtls set balance_credit = _new_balance_credit where User_ID = _user_id;

		delete from if_corporate_credit_limit_log where id = _ledger_id;

		set _done = 0;
		OPEN cursor_pax;
		  loop_pax: LOOP
		  FETCH cursor_pax INTO _id, _ledger_balance_credit;

		  IF _done THEN
			LEAVE loop_pax;
		  END IF;
		  
		 set _new_ledger_balance_credit = _ledger_balance_credit + _credit_added;
		  update if_corporate_credit_limit_log set balance_credit = _new_ledger_balance_credit where  id = _id;
		  
		  set _done = 0;
		  END LOOP loop_pax;
		CLOSE cursor_pax;

		SET inc = inc + 1;
	  END WHILE;

	update irctc_transaction_helper set is_processed = 0, processed_remark = null, processed_date= null  where is_processed = 1 and date(created) = _date;
	delete from irctc_upload_file_process_log where `date` = _date and upload_type = _upload_type;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `recharge_refund_transaction` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `recharge_refund_transaction`(_tid int)
    DETERMINISTIC
BEGIN
  declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done int;
  declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by, _mobile varchar(100);
  declare _balance_credit,_credit_added, _amount, _last_bal decimal(12, 2);
              
  DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
    partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, mobile 
        from if_corporate_credit_limit_log 
        where tid = _tid;
  DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
	if(_tid > 0) then
	  set _Done = 0;
	  OPEN cursor_credit_limit;
		loop_credit_limit: LOOP
		  FETCH cursor_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
			_partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type, _mobile;
		
		  IF _Done THEN
			LEAVE loop_credit_limit;
		  END IF;
		  
		  set _amount = _credit_added * -1;
		  
		  select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
		  update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
		  
		  if(_type = 'RCA') then
			set _type = 'RCAC';
		  elseif(_type = 'RCB') then
			set _type = 'RCD';
		  elseif(_type = 'RCE') then
			set _type = 'RCV';
		  elseif(_type = 'RCAC') then
			set _type = 'RCA';
		  elseif(_type = 'RCD') then
			set _type = 'RCB';
		  elseif(_type = 'RCV') then
			set _type = 'RCE';
		  end if;
	  
		  INSERT INTO if_corporate_credit_limit_log 
			(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid, mobile)
			VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),CONCAT(_Remarks, ' refund'),_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid,_mobile);
		 
		  set _Done = 0;
		END LOOP loop_credit_limit;
	  CLOSE cursor_credit_limit;
	end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `reverse_dmt_transaction_log` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `reverse_dmt_transaction_log`(reference_no varchar(100))
    DETERMINISTIC
BEGIN
	declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done int;
	declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by varchar(100);
	declare _balance_credit,_credit_added, _amount, _last_bal decimal(12, 2);

	DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
		partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type 
        from if_corporate_credit_limit_log 
        where Remarks = (select CONCAT("Serial No : ", serialno, " | Reference No : ", referenceno, " | Acknowledgement No : ", ackno) 
							from dmttransactions 
							where referenceno = reference_no);
	DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
		set _Done = 0;
		OPEN cursor_credit_limit;
			loop_credit_limit: LOOP
				FETCH cursor_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
					_partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type;
			
				IF _Done THEN
					LEAVE loop_credit_limit;
				END IF;
                
              
				set _amount = _credit_added * -1;
                
                select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
				update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
                
                if(_type = 'MTA') then
					set _type = 'MTAC';
                elseif(_type = 'MTB') then
					set _type = 'MTD';
				elseif(_type = 'MTE') then
					set _type = 'MTV';
				elseif(_type = 'MTAC') then
					set _type = 'MTA';
                elseif(_type = 'MTD') then
					set _type = 'MTB';
				elseif(_type = 'MTV') then
					set _type = 'MTE';
                end if;
		
				INSERT INTO if_corporate_credit_limit_log 
					(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description)
					VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),_Remarks,_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund');
			 
				set _Done = 0;
			END LOOP loop_credit_limit;
		CLOSE cursor_credit_limit;
      
	
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `reverse_recharge_transaction_log` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `reverse_recharge_transaction_log`(reference_no varchar(100))
    DETERMINISTIC
BEGIN
  declare _id, _user_id, _sender_id,_receiver_id, _deposit_req_id, _partnerid, _Done, _tid_ref, _tid int;
  declare _Remarks, _virtual_transaction, _transaction_type, _trx_username, _type, _updated_by varchar(100);
  declare _balance_credit,_credit_added, _amount, _last_bal decimal(12, 2);
              
  DECLARE cursor_credit_limit CURSOR FOR select id, user_id,balance_credit,credit_added,updated_by,
    partnerid,Remarks,virtual_transaction,transaction_type,trx_username,sender_id,receiver_id,type, tid 
        from if_corporate_credit_limit_log 
        where tid = _tid_ref;
  DECLARE CONTINUE HANDLER FOR SQLSTATE '02000' SET _Done = 1;
    
  set _tid_ref = (select tid_ref from recharge_transaction_helper a where a.reference_no = reference_no);
    
	if(_tid_ref > 0) then
	  set _Done = 0;
	  OPEN cursor_credit_limit;
		loop_credit_limit: LOOP
		  FETCH cursor_credit_limit INTO _id, _user_id,_balance_credit,_credit_added,_updated_by,
			_partnerid,_Remarks,_virtual_transaction,_transaction_type,_trx_username,_sender_id,_receiver_id,_type, _tid;
		
		  IF _Done THEN
			LEAVE loop_credit_limit;
		  END IF;
		  
		  set _amount = _credit_added * -1;
		  
		  select balance_credit into _last_bal from if_corporates_dtls where user_id= _user_id for update;
		  update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
		  
		  if(_type = 'RCA') then
			set _type = 'RCAC';
		  elseif(_type = 'RCB') then
			set _type = 'RCD';
		  elseif(_type = 'RCE') then
			set _type = 'RCV';
		  elseif(_type = 'RCAC') then
			set _type = 'RCA';
		  elseif(_type = 'RCD') then
			set _type = 'RCB';
		  elseif(_type = 'RCV') then
			set _type = 'RCE';
		  end if;
	  
		  INSERT INTO if_corporate_credit_limit_log 
			(user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,virtual_transaction, deposit_req_id,transaction_type,trx_username,sender_id,receiver_id,type,description, tid)
			VALUES (_user_id,_last_bal,_amount,_updated_by,_partnerid,now(),CONCAT(_Remarks, ' refund'),_virtual_transaction, _deposit_req_id,_transaction_type,_trx_username,_sender_id,_receiver_id,_type,'refund', _tid);
		 
		  set _Done = 0;
		END LOOP loop_credit_limit;
	  CLOSE cursor_credit_limit;
	end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `save_pan_application` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `save_pan_application`(_application_type varchar(10), token_id varchar(100), appliType varchar(10), 
category varchar(10), title int,
lastName varchar(50), firstName varchar(50), middleName varchar(50), dob varchar(50), gender varchar(20), consent varchar(20), nameOnPanCard varchar(50), 
knownByOtherName varchar(10), otherTitle varchar(10), otherLastName varchar(50), otherFirstName varchar(50), otherMiddleName varchar(50), 
tokenNo varchar(100), nameAsPerAadhar varchar(50), applnMode varchar(20), created_at datetime,
singleParent varchar(10), fatherLastName varchar(50), fatherFirstName varchar(50), fatherMiddleName varchar(50), motherLastName varchar(50), 
motherFirstName varchar(50), motherMiddleName varchar(50), parentNamePrint varchar(10), reEnterFatherLastName varchar(50), reEnterFatherFirstName varchar(50), 
reEnterFatherMiddleName varchar(50), reEnterMotherLastName varchar(50), reEnterMotherFirstName varchar(50), reEnterMotherMiddleName varchar(50), 
phyPanIsReq varchar(10), addrForCommunication varchar(10), isdCode varchar(5), stdCode varchar(10), telOrMobNo varchar(20), emailId varchar(50), 
place varchar(50), date varchar(50), raValue varchar(10), raTitle varchar(10), raLastName varchar(50), raFirstName varchar(50), raMiddleName varchar(50), 
salary varchar(10), otherSource varchar(10), businessProf varchar(10), businessPrfCode varchar(10), noIncome varchar(10), housePro varchar(10), 
capitalGains varchar(10), flatNo varchar(10), nameOfPremises varchar(50), road varchar(50), area varchar(50), town varchar(50), countryName varchar(50), 
state varchar(50), pinCode varchar(10), zipCode varchar(10), officeName varchar(50), rflatNo varchar(10), rnameOfPremises varchar(50), rroad varchar(50),  
rarea varchar(50), rtown varchar(50), rcountryName varchar(50), rstate varchar(50), rpinCode varchar(10), rzipCode varchar(10), raFlatNo varchar(10), 
raNameOfPremises varchar(50), raRoad varchar(50), raArea varchar(50), raTown varchar(50), raCountryName varchar(50), raState varchar(50), raPinCode varchar(10), 
raZipCode varchar(10), out out_token int)
    DETERMINISTIC
BEGIN
	
    if(_application_type = 'A' or _application_type = 'AA') then
    
		insert into `travlogy_productiondb`.`pa_application_dto` (`appliType`, `category`, `title`, `lastName`, `firstName`, `middleName`, `dob`, `gender`, `consent`, `nameOnPanCard`,
        `knownByOtherName`, `otherTitle`, `otherLastName`, `otherFirstName`, `otherMiddleName`, `tokenNo`, `nameAsPerAadhar`, `applnMode`, `created_at`) 
        values (appliType, category, title, lastName, firstName, middleName, dob, gender, consent, nameOnPanCard, knownByOtherName, otherTitle,
        otherLastName, otherFirstName, otherMiddleName, tokenNo, nameAsPerAadhar, applnMode, created_at);
        
        SELECT LAST_INSERT_ID() into out_token;
        
        INSERT INTO `travlogy_productiondb`.`pa_parent_details` (`token_number`, `singleParent`, `fatherLastName`, `fatherFirstName`, `fatherMiddleName`,
		`motherLastName`, `motherFirstName`, `motherMiddleName`, `parentNamePrint`, `reEnterFatherLastName`, `reEnterFatherFirstName`, 
        `reEnterFatherMiddleName`, `reEnterMotherLastName`, `reEnterMotherFirstName`, `reEnterMotherMiddleName`) 
        VALUES (out_token, singleParent, fatherLastName, fatherFirstName, fatherMiddleName, motherLastName, motherFirstName, motherMiddleName,
        parentNamePrint, reEnterFatherLastName, reEnterFatherFirstName, reEnterFatherMiddleName, reEnterMotherLastName, reEnterMotherFirstName, 
        reEnterMotherMiddleName);
        
        INSERT INTO `travlogy_productiondb`.`pa_other_details` (`token_number`, `phyPanIsReq`, `addrForCommunication`, `isdCode`, `stdCode`, `telOrMobNo`,
        `emailId`, `place`, `date`, `raValue`, `raTitle`, `raLastName`, `raFirstName`, `raMiddleName`)
        VALUES (out_token, phyPanIsReq, addrForCommunication, isdCode, stdCode, telOrMobNo, emailId, place, date, raValue, raTitle, raLastName,
        raFirstName, raMiddleName);
        
        INSERT INTO `travlogy_productiondb`.`pa_od_source_of_income` (`token_number`, `salary`, `otherSource`, `businessProf`, `businessPrfCode`, 
        `noIncome`, `housePro`, `capitalGains`) 
        VALUES (out_token, salary, otherSource, businessProf, businessPrfCode, noIncome, housePro, capitalGains);
        
        INSERT INTO `travlogy_productiondb`.`pa_od_office_address` (`token_number`, `flatNo`, `nameOfPremises`, `road`, `area`, `town`, `countryName`,
        `state`, `pinCode`, `zipCode`, `officeName`)
        VALUES (out_token, flatNo, nameOfPremises, road, area, town, countryName, state, pinCode, zipCode, officeName);
        
        INSERT INTO `travlogy_productiondb`.`pa_od_residence_address` (`token_number`, `rflatNo`, `rnameOfPremises`, `rroad`, `rarea`, `rtown`, `rcountryName`,
        `rstate`, `rpinCode`, `rzipCode`) 
        VALUES (out_token, rflatNo, rnameOfPremises, rroad, rarea, rtown, rcountryName, rstate, rpinCode, rzipCode);
        
        INSERT INTO `travlogy_productiondb`.`pa_od_ra_address` (`token_number`, `raFlatNo`, `raNameOfPremises`, `raRoad`, `raArea`, `raTown`, `raCountryName`,
        `raState`, `raPinCode`, `raZipCode`)
        VALUES (out_token, raFlatNo, raNameOfPremises, raRoad, raArea, raTown, raCountryName, raState, raPinCode, raZipCode);
        
        update `travlogy_productiondb`.`pa_application_dto` set `tokenNo` = out_token where id = out_token;
        
    else
    
		update `travlogy_productiondb`.`pa_application_dto` set `appliType` = appliType, `category` = category, `title` = title, 
        `lastName` = lastName, `firstName` = firstName, `middleName` = middleName, `dob` = dob, `gender` = gender, `consent` = consent, 
        `nameOnPanCard` = nameOnPanCard, `knownByOtherName` = knownByOtherName, `otherTitle` = otherTitle, `otherLastName` = otherLastName, 
        `otherFirstName` = otherFirstName, `otherMiddleName` = otherMiddleName, `nameAsPerAadhar` = nameAsPerAadhar, `applnMode` = applnMode, 
        `created_at` = created_at where `tokenNo` = token_id;
        
        update `travlogy_productiondb`.`pa_parent_details` set `singleParent` = singleParent, `fatherLastName` = fatherLastName, 
        `fatherFirstName` = fatherFirstName, `fatherMiddleName` = fatherMiddleName, `motherLastName` = motherLastName, 
        `motherFirstName` = motherFirstName, `motherMiddleName` = motherMiddleName, `parentNamePrint` = parentNamePrint, 
        `reEnterFatherLastName` = reEnterFatherLastName, `reEnterFatherFirstName` = reEnterFatherFirstName, `reEnterFatherMiddleName`= reEnterFatherMiddleName, 
        `reEnterMotherLastName` = reEnterMotherLastName, `reEnterMotherFirstName` = reEnterMotherFirstName, `reEnterMotherMiddleName` = reEnterMotherMiddleName 
        where `token_number` = token_id;
        
        update `travlogy_productiondb`.`pa_other_details` set `phyPanIsReq` = phyPanIsReq, `addrForCommunication` = addrForCommunication, 
        `isdCode` = isdCode, `stdCode` = stdCode, `telOrMobNo` = telOrMobNo, `emailId` = emailId, `place` = place, `date` = date, `raValue` = raValue, 
        `raTitle` = raTitle, `raLastName` = raLastName, `raFirstName` = raFirstName, `raMiddleName` = raMiddleName
        where `token_number` = token_id;
        
        update `travlogy_productiondb`.`pa_od_source_of_income` set `salary` = salary, `otherSource` = otherSource, `businessProf` = businessProf, 
        `businessPrfCode` = businessPrfCode, `noIncome` = noIncome, `housePro` = housePro, `capitalGains` = capitalGains 
        where `token_number` = token_id;
        
        update `travlogy_productiondb`.`pa_od_office_address` set `flatNo` = flatNo, `nameOfPremises` = nameOfPremises, `road` = road, 
        `area` = area, `town` = town, `countryName` = countryName, `state` = state, `pinCode` = pinCode, `zipCode` = zipCode, `officeName` = officeName
        where `token_number` = token_id;
        
        update `travlogy_productiondb`.`pa_od_residence_address` set `rflatNo` = rflatNo, `rnameOfPremises` = rnameOfPremises, `rroad` = rroad, 
        `rarea` = rarea, `rtown` = rtown, `rcountryName` = rcountryName, `rstate` = rstate, `rpinCode` = rpinCode, `rzipCode` = rzipCode 
        where `token_number` = token_id;
        
        update `travlogy_productiondb`.`pa_od_ra_address` set `raFlatNo` = raFlatNo, `raNameOfPremises` = raNameOfPremises, `raRoad` = raRoad, 
        `raArea` = raArea, `raTown` = raTown, `raCountryName` = raCountryName, `raState` = raState, `raPinCode` = raPinCode, `raZipCode` = raZipCode
        where `token_number` = token_id;
        
        select token_id into out_token;
        
    end if;
    commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sel_price_response` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `sel_price_response`(_sessionid VARCHAR(50))
    DETERMINISTIC
BEGIN



     select * from price_response_web where SESSION_ID= _sessionid;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_fd_wallet` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `update_fd_wallet`(_user_id INTEGER(11), _amount DOUBLE(15,2), OUT last_bal DOUBLE(15,2))
    DETERMINISTIC
BEGIN

START TRANSACTION;

      select wallet_balance into last_bal from fixed_departure_supplier_regisration where uid= _user_id for update;
       update fixed_departure_supplier_regisration set wallet_balance = wallet_balance + _amount where  uid= _user_id;
       set last_bal=last_bal;
commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `Update_Package_Master` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `Update_Package_Master`(_packagename TEXT, _highlightoftour TEXT, _valid_from TEXT, _valid_to TEXT, _packagestartfrom TEXT, _packageendsat TEXT, _days TEXT, _priceonwards TEXT, _dealid INTEGER(11))
    DETERMINISTIC
BEGIN
update package_master set packagename=_packagename,highlightoftour=_highlightoftour,
valid_from=_valid_from,valid_to=_valid_to,packagestartfrom=_packagestartfrom,
packageendsat=_packageendsat,days=_days,priceonwards=_priceonwards
where dealid=_dealid;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_pnr` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `update_pnr`(_tid int, _gds_pnr varchar(20), _airline_pnr varchar(20), _ticket_no varchar(100), _journey_type varchar(1), _published_fare decimal(12, 2), _offered_fare decimal(12,2))
    DETERMINISTIC
BEGIN
	declare _counter, _total_psgr, _flight_uid, _passenger_flight_uid int(10);
    
    declare _passenger_data, _passenger_eticket_no varchar(100);

	update trn_air_fare_dtls set published_fare = _published_fare, offered_fare = _offered_fare where Type_of_Fare= _journey_type and Tid = _tid;

	update trn_air_pnr_details set PNR_No = _gds_pnr where Journey_Type= _journey_type and  Tid = _tid;
	update trn_air_flight_details set confirmationid = _airline_pnr, pnr_number = _gds_pnr, airline_pnr = _airline_pnr where Tid = _tid and journey_type = _journey_type;

	select UID  into _flight_uid from trn_air_flight_details where Tid = _tid and journey_type = _journey_type limit 1;
	set _total_psgr = (length(_ticket_no) - length(replace(_ticket_no, '|', ''))) + 1;
	set _counter = 1;

	WHILE 
	_counter <=_total_psgr  DO 
    
	set _passenger_data = split_str(_ticket_no, '|', _counter);

	set _passenger_flight_uid = split_str(_passenger_data, '^', 1);
	set _passenger_eticket_no = split_str(_passenger_data, '^', 2);
    
	insert into trn_eticket_dtl(flight_uid, pass_uid, Tid, eticket_no) values(_flight_uid, _passenger_flight_uid, _tid, _passenger_eticket_no);
	 
     set _counter = _counter + 1;
	END WHILE;

	
	
	
	update trn_tranction set Status = 'SuccessTkd' where Tid = _tid;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_pnr1` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `update_pnr1`(_tid int, _gds_pnr varchar(20), _airline_pnr varchar(20), _ticket_no varchar(100), _journey_type varchar(1), _published_fare decimal(12, 2), _offered_fare decimal(12,2))
    DETERMINISTIC
BEGIN
	declare _counter, _total_psgr, _flight_uid, _passenger_flight_uid int(10);
    
    declare _passenger_data, _passenger_eticket_no varchar(100);

	update trn_air_fare_dtls set published_fare = _published_fare, offered_fare = _offered_fare where Type_of_Fare= _journey_type and Tid = _tid;

	update trn_air_pnr_details set PNR_No = _gds_pnr where Journey_Type= _journey_type and  Tid = _tid;
	update trn_air_flight_details set confirmationid = _airline_pnr, pnr_number = _gds_pnr, airline_pnr = _airline_pnr where Tid = _tid and journey_type = _journey_type;

	select UID  into _flight_uid from trn_air_flight_details where Tid = _tid and journey_type = _journey_type limit 1;
	set _total_psgr = (length(_ticket_no) - length(replace(_ticket_no, '|', ''))) + 1;
	set _counter = 1;

	WHILE 
	_counter <=_total_psgr  DO 
    
	set _passenger_data = split_str(_ticket_no, '|', _counter);

	set _passenger_flight_uid = split_str(_passenger_data, '^', 1);
	set _passenger_eticket_no = split_str(_passenger_data, '^', 2);
    
	insert into trn_eticket_dtl(flight_uid, pass_uid, Tid, eticket_no) values(_flight_uid, _passenger_flight_uid, _tid, _passenger_eticket_no);
	 
     set _counter = _counter + 1;
	END WHILE;

	
	
	
	update trn_tranction set Status = 'SuccessTkd' where Tid = _tid;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_sd_userCreditLimit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `update_sd_userCreditLimit`(_user_id INTEGER(11), _amount DOUBLE(15,2), _walletType VARCHAR(10), _userName VARCHAR(100), _partnerid INTEGER(11), _a_message TEXT, admin_message TEXT, _userCorpName VARCHAR(100), _cashType VARCHAR(10), _adminId INTEGER(11), _adminCorpName VARCHAR(100), _adminUserName VARCHAR(200), _adminPartnerId INTEGER(11), OUT last_bal DOUBLE(15,2), OUT admin_last_bal DOUBLE(15,2))
    DETERMINISTIC
BEGIN


 




      if(_walletType='NonDMT') THEN
            select balance_credit into last_bal from if_corporates_dtls where user_id= _user_id for update;
            update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
            set last_bal=last_bal;


            INSERT INTO if_corporate_credit_limit_log
            (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,email_sent,psa_id,tid,transaction_type,trx_username)
            VALUES (_user_id,last_bal,_amount,_userName,_partnerid,now(),_a_message,'Y',_adminId,0,_cashType,_adminCorpName) ;


    
    
    
    


             select balance_credit into admin_last_bal from if_corporates_dtls where user_id= _adminId for update;
             update if_corporates_dtls set balance_credit = balance_credit - _amount ,last_login = now() where  user_id= _adminId;
             set admin_last_bal=admin_last_bal;


             INSERT INTO if_corporate_credit_limit_log
             (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,email_sent,psa_id,tid,transaction_type,trx_username)
             VALUES (_adminId,admin_last_bal,-_amount,_adminUserName,_adminPartnerId,now(),admin_message,'Y',_adminId,0,_cashType,_userCorpName) ;


      ELSEIF (_walletType='DMT') THEN
            select balance_credit_dmt into last_bal from if_corporates_dtls where user_id= _user_id for update;
            update if_corporates_dtls set balance_credit_dmt = balance_credit_dmt + _amount ,last_login = now() where  user_id= _user_id;
            set last_bal=last_bal;
            
             INSERT INTO if_corporate_credit_limit_log_dmt
            (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,email_sent,psa_id,tid,transaction_type,trx_username)
            VALUES (_user_id,last_bal,_amount,_userName,_partnerid,now(),_a_message,'Y',_adminId,0,_cashType,_adminCorpName) ;


             select balance_credit_dmt into admin_last_bal from if_corporates_dtls where user_id= _adminId for update;
             update if_corporates_dtls set balance_credit_dmt = balance_credit_dmt - _amount ,last_login = now() where  user_id= _adminId;
             set admin_last_bal=admin_last_bal;


             INSERT INTO if_corporate_credit_limit_log_dmt
             (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,email_sent,psa_id,tid,transaction_type,trx_username)
             VALUES (_adminId,admin_last_bal,-_amount,_adminUserName,_adminPartnerId,now(),admin_message,'Y',_adminId,0,_cashType,_userCorpName) ;

      ELSEIF (_walletType='IRCTC') THEN
            select balance_credit_irctc into last_bal from if_corporates_dtls where user_id= _user_id for update;
            update if_corporates_dtls set balance_credit_irctc = balance_credit_irctc + _amount ,last_login = now() where  user_id= _user_id;
            set last_bal=last_bal;
            
            INSERT INTO if_corporate_credit_limit_log_irctc
            (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,email_sent,psa_id,tid,transaction_type,trx_username)
             VALUES (_user_id,last_bal,_amount,_userName,_partnerid,now(),_a_message,'Y',_adminId,0,_cashType,_adminCorpName) ;


             select balance_credit_irctc into admin_last_bal from if_corporates_dtls where user_id= _adminId for update;
             update if_corporates_dtls set balance_credit_irctc = balance_credit_irctc - _amount ,last_login = now() where  user_id= _adminId;
             set admin_last_bal=admin_last_bal;


             INSERT INTO if_corporate_credit_limit_log_irctc
             (user_id,balance_credit,credit_added,updated_by,partnerid,created_datetime,Remarks,email_sent,psa_id,tid,transaction_type,trx_username)
             VALUES (_adminId,admin_last_bal,-_amount,_adminUserName,_adminPartnerId,now(),admin_message,'Y',_adminId,0,_cashType,_userCorpName) ;

      END IF;
      
  
      
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_userCreditLimit` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `update_userCreditLimit`(_user_id INTEGER(11), _amount DOUBLE(15,2), OUT last_bal DOUBLE(15,2))
    DETERMINISTIC
BEGIN

START TRANSACTION;

      select balance_credit into last_bal from if_corporates_dtls where user_id= _user_id for update;
       update if_corporates_dtls set balance_credit = balance_credit + _amount ,last_login = now() where  user_id= _user_id;
set last_bal=last_bal;
commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_userCreditLimit_dmt` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `update_userCreditLimit_dmt`(_user_id INTEGER(11), _amount DOUBLE(15,2), OUT last_bal DOUBLE(15,2))
    DETERMINISTIC
BEGIN

START TRANSACTION;

      select balance_credit_dmt into last_bal from if_corporates_dtls where user_id= _user_id for update;
       update if_corporates_dtls set balance_credit_dmt = balance_credit_dmt + _amount ,last_login = now() where  user_id= _user_id;
set last_bal=last_bal;
commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_userCreditLimit_irctc` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `update_userCreditLimit_irctc`(_user_id INTEGER(11), _amount DOUBLE(15,2), OUT last_bal DOUBLE(15,2))
    DETERMINISTIC
BEGIN

START TRANSACTION;

      select balance_credit_irctc into last_bal from if_corporates_dtls where user_id= _user_id for update;
       update if_corporates_dtls set balance_credit_irctc = balance_credit_irctc + _amount ,last_login = now() where  user_id= _user_id;
set last_bal=last_bal;
commit;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_arzoo_fare_calculate_agent` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_arzoo_fare_calculate_agent`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11))
    DETERMINISTIC
BEGIN
     SET @cls1 = concat('%' , _Cls,'%');
     select * from air_fare_details_corp where
            (Origin= _Org or Origin='') and
            (Destination =  _Dest or Destination='')
            and
            ( _StartDate BETWEEN Start_Date and End_Date or Start_Date='' )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
            and (Class like @cls1  or Class='' )
            and ( now()  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( User_ID = _client_id )
            and domestic_international_flag = 'D'
            and (Carrier =  _CarrierID ) ;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_intl_travlogy_fare_calculate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_intl_travlogy_fare_calculate`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
    DETERMINISTIC
BEGIN
     SET @org1 = concat('%' , _Org,'%');
     SET @dest1 = concat('%' , _Dest,'%');
     SET @Cls1 = concat('%' , _Cls,'%');
     select * from air_fare_details_corp_codeshare where
            (Origin =_Org or Origin='' or Origin like @org1) and
            (Destination =  _Dest or Destination='' or Destination like @dest1) and
            (origin_exception not like @org1 or origin_exception='') and
            (destination_exception not like @dest1 or destination_exception='')
            and
            (
               ( Start_Date = '' and End_Date = '' ) or
               ( _StartDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' ) or
               ( _StartDate >= Start_Date and Start_Date != ''  and End_Date = '') or
               ( _EndDate <= End_Date and End_Date != ''  and Start_Date = '')
            )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
             and
            ( _EndTime BETWEEN Start_Time and End_Time or End_Time='' )
            and (class like @Cls1  or class='' )
            and (Class_Exception not like @Cls1  or Class_Exception='' )
            and ( _td  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( User_ID = _client_id )
            and (Carrier =  _CarrierID or Carrier =  '')
            and (domestic_international_flag = 'I')  order by p_discount_basic;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_intl_travlogy_fare_calculate_agent` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_intl_travlogy_fare_calculate_agent`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
    DETERMINISTIC
BEGIN
     SET @org1 = concat('%' , _Org,'%');
     SET @dest1 = concat('%' , _Dest,'%');
     SET @Cls1 = concat('%' , _Cls,'%');
     select * from air_fare_details_corp where
            (Origin =_Org or Origin='' or Origin like @org1) and
            (Destination =  _Dest or Destination='' or Destination like @dest1) and
            (origin_exception not like @org1 or origin_exception='') and
            (destination_exception not like @dest1 or destination_exception='')
            and
            (
               ( Start_Date = '' and End_Date = '' ) or
               (( _StartDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' ) and
               ( _EndDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' )) or
               ( _StartDate >= Start_Date and Start_Date != ''  and End_Date = '') or
               ( _EndDate <= End_Date and End_Date != ''  and Start_Date = '')
            )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
             and
            ( _EndTime BETWEEN Start_Time and End_Time or End_Time='' )
            and (class like @Cls1  or class='' )
            and (Class_Exception not like @Cls1  or Class_Exception='' )
            and ( _td  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( User_ID = _client_id )
            and (Carrier =  _CarrierID or Carrier =  '')
            and (domestic_international_flag = 'I')  order by p_discount_basic;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_intl_travlogy_fare_calculate_agent_codeshare` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_intl_travlogy_fare_calculate_agent_codeshare`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
    DETERMINISTIC
BEGIN
     SET @org1 = concat('%' , _Org,'%');
     SET @dest1 = concat('%' , _Dest,'%');
     SET @Cls1 = concat('%' , _Cls,'%');
     select * from air_fare_details_corp_codeshare where
            (Origin =_Org or Origin='' or Origin like @org1) and
            (Destination =  _Dest or Destination='' or Destination like @dest1) and
            (origin_exception not like @org1 or origin_exception='') and
            (destination_exception not like @dest1 or destination_exception='')
            and
            (
               ( Start_Date = '' and End_Date = '' ) or
               ( _StartDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' ) or
               ( _StartDate >= Start_Date and Start_Date != ''  and End_Date = '') or
               ( _EndDate <= End_Date and End_Date != ''  and Start_Date = '')
            )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
             and
            ( _EndTime BETWEEN Start_Time and End_Time or End_Time='' )
            and (class like @Cls1  or class='' )
            and (Class_Exception not like @Cls1  or Class_Exception='' )
            and ( _td  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( User_ID = _client_id )
            and (Carrier =  _CarrierID or Carrier =  '')
            and (domestic_international_flag in ('I','C'))  order by p_discount_basic;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_intl_travlogy_fare_calculate_codeshare` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_intl_travlogy_fare_calculate_codeshare`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
    DETERMINISTIC
BEGIN
     SET @org1 = concat('%' , _Org,'%');
     SET @dest1 = concat('%' , _Dest,'%');
     SET @Cls1 = concat('%' , _Cls,'%');
     select * from air_fare_details_codeshare where
            (Origin =_Org or Origin='' or Origin like @org1) and
            (Destination =  _Dest or Destination='' or Destination like @dest1) and
            (origin_exception not like @org1 or origin_exception='') and
            (destination_exception not like @dest1 or destination_exception='')
            and
            (
               ( Start_Date = '' and End_Date = '' ) or
               ( _StartDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' ) or
               ( _StartDate >= Start_Date and Start_Date != ''  and End_Date = '') or
               ( _EndDate <= End_Date and End_Date != ''  and Start_Date = '')
            )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
             and
            ( _EndTime BETWEEN Start_Time and End_Time or End_Time='' )
            and (class like @Cls1  or class='' )
            and (Class_Exception not like @Cls1  or Class_Exception='' )
            and ( _td  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( client_id = _client_id )
            and (Carrier =  _CarrierID or Carrier =  '')
            and (domestic_international_flag in ('I','C') ) order by p_discount_basic;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_partner_commission_calculate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_partner_commission_calculate`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls CHAR(100), _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _dom_int_flag CHAR(1))
    DETERMINISTIC
BEGIN
     SET @cls1 = concat('%' , _Cls,'%');
     
     select * from prtn_client_commission_mst_new where
            (Origin= _Org or Origin='') and
            (Destination =  _Dest or Destination='')
            and
            ( _StartDate BETWEEN Start_Date and End_Date or Start_Date='' )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
            and (Class like @cls1  or Class='' )
            and ( now()  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( client_id = _client_id )
            and domestic_international_flag = _dom_int_flag
            and (Carrier =  _CarrierID ) ;
            
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_partner_commission_calculate_intl` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_partner_commission_calculate_intl`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls CHAR(100), _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _dom_int_flag CHAR(1), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
    DETERMINISTIC
BEGIN
     SET @cls1 = concat('%' , _Cls,'%');
     SET @org1 = concat('%' , _Org,'%');
     SET @dest1 = concat('%' , _Dest,'%');
     select * from prtn_client_commission_mst_new where
          
          
         
          
         
            (
               ( Start_Date = '' and End_Date = '' ) or
             (( _StartDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' ) and
               ( _EndDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' )) or
               ( _StartDate >= Start_Date and Start_Date != ''  and End_Date = '') or
               ( _EndDate <= End_Date and End_Date != ''  and Start_Date = '')
            )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
             and
            ( _EndTime BETWEEN Start_Time and End_Time or End_Time='' )
   
   
            and ( _td  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( client_id = _client_id )
            and (Carrier =  _CarrierID or Carrier =  '')
            and domestic_international_flag = _dom_int_flag;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_partner_commission_intl_codeshare` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_partner_commission_intl_codeshare`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls CHAR(100), _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _dom_int_flag CHAR(1), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
    DETERMINISTIC
BEGIN
     SET @cls1 = concat('%' , _Cls,'%');
     SET @org1 = concat('%' , _Org,'%');
     SET @dest1 = concat('%' , _Dest,'%');
     select * from prtn_client_commission_mst_new_codeshare where
          
          
          
          
          
            (
               ( Start_Date = '' and End_Date = '' ) or
             (( _StartDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' ) and
               ( _EndDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' )) or
               ( _StartDate >= Start_Date and Start_Date != ''  and End_Date = '') or
               ( _EndDate <= End_Date and End_Date != ''  and Start_Date = '')
            )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
             and
            ( _EndTime BETWEEN Start_Time and End_Time or End_Time='' )
  
  
            and ( _td  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( client_id = _client_id )
            and (Carrier =  _CarrierID or Carrier =  '')
            and domestic_international_flag in (_dom_int_flag);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_soto_travlogy_fare_calculate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_soto_travlogy_fare_calculate`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
BEGIN

      SET @org1 = concat('%' , _Org,'%');
     SET @dest1 = concat('%' , _Dest,'%');
     SET @Cls1 = concat('%' , _Cls,'%');
     select * from travlogy_productiondb.air_fare_details where
            (Origin =_Org or Origin='' or Origin like @org1) and
            (Destination =  _Dest or Destination='' or Destination like @dest1) and
            (origin_exception not like @org1 or origin_exception='') and
            (destination_exception not like @dest1 or destination_exception='')
            and
            (
               ( Start_Date = '' and End_Date = '' ) or
               ( _StartDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' ) or
               ( _StartDate >= Start_Date and Start_Date != ''  and End_Date = '') or
               ( _EndDate <= End_Date and End_Date != ''  and Start_Date = '')
            )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
             and
            ( _EndTime BETWEEN Start_Time and End_Time or End_Time='' )
            and (class like @Cls1  or class='' )
            and (Class_Exception not like @Cls1  or Class_Exception='' )
            and ( _td  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( client_id = _client_id )
            and (Carrier =  _CarrierID or Carrier =  '')
            and (domestic_international_flag = 'S' ) order by p_discount_basic;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_soto_travlogy_fare_calculate_agent` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_soto_travlogy_fare_calculate_agent`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
    DETERMINISTIC
BEGIN

     SET @org1 = CONCAT('%' , _Org,'%');
     SET @dest1 = CONCAT('%' , _Dest,'%');
     SET @Cls1 = CONCAT('%' , _Cls,'%');

     SELECT * FROM air_fare_details_corp WHERE
          
        
        
        
       
            (
               ( Start_Date = '' AND End_Date = '' ) OR

               ( _StartDate BETWEEN Start_Date AND End_Date AND Start_Date != '' AND End_Date != '' ) OR

               ( _StartDate >= Start_Date AND Start_Date != ''  AND End_Date = '') OR

               ( _EndDate <= End_Date AND End_Date != ''  AND Start_Date = '')
            )
            AND
            ( _StartTime BETWEEN Start_Time AND End_Time OR Start_Time='' )
             AND
            ( _EndTime BETWEEN Start_Time AND End_Time OR End_Time='' )

            AND (class LIKE @Cls1  OR class='' )

            AND (Class_Exception NOT LIKE @Cls1  OR Class_Exception='' )

            AND ( _td  BETWEEN   Valid_From AND Valid_To )
            AND ( flightNo = _flightNo OR flightNo = '0')
            AND ( (_flightNo BETWEEN flightno_from AND flightno_to) OR (flightno_from = 0 AND flightno_to = 0))
            AND ( User_ID = _client_id )
            AND (Carrier =  _CarrierID OR Carrier =  '')
            AND (domestic_international_flag = 'S')  ORDER BY p_discount_basic;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_soto_travlogy_fare_calculate_agent_codeshare` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_soto_travlogy_fare_calculate_agent_codeshare`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
    DETERMINISTIC
BEGIN

     SET @org1 = CONCAT('%' , _Org,'%');
     SET @dest1 = CONCAT('%' , _Dest,'%');
     SET @Cls1 = CONCAT('%' , _Cls,'%');

     SELECT * FROM air_fare_details_corp_codeshare WHERE
         
        
        
        
        
            (
               ( Start_Date = '' AND End_Date = '' ) OR

               ( _StartDate BETWEEN Start_Date AND End_Date AND Start_Date != '' AND End_Date != '' ) OR

               ( _StartDate >= Start_Date AND Start_Date != ''  AND End_Date = '') OR

               ( _EndDate <= End_Date AND End_Date != ''  AND Start_Date = '')
            )
            AND
            ( _StartTime BETWEEN Start_Time AND End_Time OR Start_Time='' )
             AND
            ( _EndTime BETWEEN Start_Time AND End_Time OR End_Time='' )

            AND (class LIKE @Cls1  OR class='' )

            AND (Class_Exception NOT LIKE @Cls1  OR Class_Exception='' )

            AND ( _td  BETWEEN   Valid_From AND Valid_To )
            AND ( flightNo = _flightNo OR flightNo = '0')
            AND ( (_flightNo BETWEEN flightno_from AND flightno_to) OR (flightno_from = 0 AND flightno_to = 0))
            AND ( User_ID = _client_id )
            AND (Carrier =  _CarrierID OR Carrier =  '')
            AND (domestic_international_flag = 'S')  ORDER BY p_discount_basic;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_soto_travlogy_fare_calculate_codeshare` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_soto_travlogy_fare_calculate_codeshare`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11), _EndDate VARCHAR(20), _EndTime VARCHAR(10))
BEGIN

      SET @org1 = concat('%' , _Org,'%');
     SET @dest1 = concat('%' , _Dest,'%');
     SET @Cls1 = concat('%' , _Cls,'%');
     select * from travlogy_productiondb.air_fare_details_codeshare where
            (Origin =_Org or Origin='' or Origin like @org1) and
            (Destination =  _Dest or Destination='' or Destination like @dest1) and
            (origin_exception not like @org1 or origin_exception='') and
            (destination_exception not like @dest1 or destination_exception='')
            and
            (
               ( Start_Date = '' and End_Date = '' ) or
               ( _StartDate BETWEEN Start_Date and End_Date and Start_Date != '' and End_Date != '' ) or
               ( _StartDate >= Start_Date and Start_Date != ''  and End_Date = '') or
               ( _EndDate <= End_Date and End_Date != ''  and Start_Date = '')
            )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
             and
            ( _EndTime BETWEEN Start_Time and End_Time or End_Time='' )
            and (class like @Cls1  or class='' )
            and (Class_Exception not like @Cls1  or Class_Exception='' )
            and ( _td  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( client_id = _client_id )
            and (Carrier =  _CarrierID or Carrier =  '')
            and (domestic_international_flag = 'S' ) order by p_discount_basic;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_travlogy_fare_calculate` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_travlogy_fare_calculate`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11))
    DETERMINISTIC
BEGIN
     SET @cls1 = concat('%' , _Cls,'%');
     select * from air_fare_details where
            (Origin= _Org or Origin='') and
            (Destination =  _Dest or Destination='')
            and
            ( _StartDate BETWEEN Start_Date and End_Date or Start_Date='' )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
            and (Class like @cls1  or Class='' )
            and ( now()  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( client_id = _client_id )
            and domestic_international_flag = 'D'
            and (Carrier =  _CarrierID ) ;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `webconnect_travlogy_fare_calculate_agent` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `webconnect_travlogy_fare_calculate_agent`(_Org TEXT, _Dest TEXT, _StartDate VARCHAR(20), _StartTime VARCHAR(10), _Cls TEXT, _td VARCHAR(20), _CarrierID CHAR(5), _flightNo VARCHAR(10), _client_id INTEGER(11))
    DETERMINISTIC
BEGIN
     SET @cls1 = concat('%' , _Cls,'%');
     select * from air_fare_details_corp where
            (Origin= _Org or Origin='') and
            (Destination =  _Dest or Destination='')
            and
            ( _StartDate BETWEEN Start_Date and End_Date or Start_Date='' )
            and
            ( _StartTime BETWEEN Start_Time and End_Time or Start_Time='' )
            and (Class like @cls1  or Class='' )
            and ( now()  BETWEEN   Valid_From and Valid_To )
            and ( flightNo = _flightNo or flightNo = '0')
            and ( (_flightNo between flightno_from and flightno_to) or (flightno_from = 0 and flightno_to = 0))
            and ( User_ID = _client_id )
            and domestic_international_flag = 'D'
            and (Carrier =  _CarrierID ) ;



END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `commission_master`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `commission_master` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `commission_master`;

--
-- Table structure for table `air_fare_details`
--

DROP TABLE IF EXISTS `air_fare_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_fare_details` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `flightNo` varchar(20) DEFAULT NULL,
  `flightno_from` int DEFAULT '0',
  `flightno_to` int DEFAULT '0',
  `Class` text,
  `P_Discount` double(5,2) NOT NULL DEFAULT '0.00',
  `p_discount_basic` double(15,2) NOT NULL DEFAULT '0.00',
  `p_discount_gross` double(15,2) NOT NULL DEFAULT '0.00',
  `A_Discount` int NOT NULL DEFAULT '0',
  `A_Amount` int NOT NULL DEFAULT '0',
  `Valid_From` varchar(20) DEFAULT NULL,
  `Valid_To` varchar(20) DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `client_id` int DEFAULT '1001',
  `discount_on` char(1) DEFAULT 'B' COMMENT 'B=Base Fare & G=Gross Fare (Base Fare + Taxes)',
  `p_p_discount` double(15,2) DEFAULT '0.00',
  `p_a_discount` double(15,2) DEFAULT '0.00',
  `p_a_amount` double(15,2) DEFAULT '0.00',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `C_Id` bigint DEFAULT '0',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `C_Id` (`C_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=98820 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_fare_details_codeshare`
--

DROP TABLE IF EXISTS `air_fare_details_codeshare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_fare_details_codeshare` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `flightNo` varchar(20) DEFAULT NULL,
  `flightno_from` int DEFAULT '0',
  `flightno_to` int DEFAULT '0',
  `Class` text,
  `P_Discount` double(5,2) NOT NULL DEFAULT '0.00',
  `p_discount_basic` double(15,2) NOT NULL DEFAULT '0.00',
  `p_discount_gross` double(15,2) NOT NULL DEFAULT '0.00',
  `A_Discount` int NOT NULL DEFAULT '0',
  `A_Amount` int NOT NULL DEFAULT '0',
  `Valid_From` varchar(20) DEFAULT NULL,
  `Valid_To` varchar(20) DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `client_id` int DEFAULT '1001',
  `discount_on` char(1) DEFAULT 'B' COMMENT 'B=Base Fare & G=Gross Fare (Base Fare + Taxes)',
  `p_p_discount` double(15,2) DEFAULT '0.00',
  `p_a_discount` double(15,2) DEFAULT '0.00',
  `p_a_amount` double(15,2) DEFAULT '0.00',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `C_Id` bigint DEFAULT '0',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `p_discount_basic_codeshare` double(15,2) DEFAULT '0.00',
  `p_discount_gross_codeshare` double(15,2) DEFAULT '0.00',
  `A_Discount_codeshare` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `client_id` (`client_id`,`domestic_international_flag`,`Carrier`,`flightNo`,`Valid_From`,`Valid_To`),
  KEY `C_Id` (`C_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_fare_details_corp`
--

DROP TABLE IF EXISTS `air_fare_details_corp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_fare_details_corp` (
  `User_ID` int NOT NULL,
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `flightNo` varchar(20) DEFAULT '0',
  `flightno_from` int DEFAULT '0',
  `flightno_to` int DEFAULT '0',
  `Class` text,
  `P_Discount` double(15,3) NOT NULL DEFAULT '0.000',
  `p_discount_basic` double(15,2) NOT NULL DEFAULT '0.00',
  `p_discount_gross` double(15,2) NOT NULL DEFAULT '0.00',
  `A_Discount` int NOT NULL DEFAULT '0',
  `A_Amount` int NOT NULL DEFAULT '0',
  `Valid_From` varchar(20) DEFAULT NULL,
  `Valid_To` varchar(20) DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `discount_on` char(1) DEFAULT 'B' COMMENT 'B=Base Fare & G=Gross Fare',
  `p_p_discount` double(15,2) DEFAULT '0.00',
  `p_a_discount` double(15,2) DEFAULT '0.00',
  `p_a_amount` double(15,2) DEFAULT '0.00',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `C_Id` bigint DEFAULT '0',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `C_Id` (`C_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_fare_details_corp_codeshare`
--

DROP TABLE IF EXISTS `air_fare_details_corp_codeshare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_fare_details_corp_codeshare` (
  `User_ID` int NOT NULL,
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `flightNo` varchar(20) DEFAULT '0',
  `flightno_from` int DEFAULT '0',
  `flightno_to` int DEFAULT '0',
  `Class` text,
  `P_Discount` double(15,3) NOT NULL DEFAULT '0.000',
  `p_discount_basic` double(15,2) NOT NULL DEFAULT '0.00',
  `p_discount_gross` double(15,2) NOT NULL DEFAULT '0.00',
  `A_Discount` int NOT NULL DEFAULT '0',
  `A_Amount` int NOT NULL DEFAULT '0',
  `Valid_From` varchar(20) DEFAULT NULL,
  `Valid_To` varchar(20) DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `discount_on` char(1) DEFAULT 'B' COMMENT 'B=Base Fare & G=Gross Fare',
  `p_p_discount` double(15,2) DEFAULT '0.00',
  `p_a_discount` double(15,2) DEFAULT '0.00',
  `p_a_amount` double(15,2) DEFAULT '0.00',
  `domestic_international_flag` char(1) DEFAULT 'D',
  `C_Id` bigint DEFAULT '0',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `p_discount_basic_codeshare` double(15,2) DEFAULT '0.00',
  `p_discount_gross_codeshare` double(15,2) DEFAULT '0.00',
  `A_Discount_codeshare` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `User_ID` (`User_ID`,`domestic_international_flag`,`Carrier`,`flightNo`,`Valid_From`,`Valid_To`),
  KEY `C_Id` (`C_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ipadd_list`
--

DROP TABLE IF EXISTS `ipadd_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `ipadd_list` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `IP_Address` varchar(20) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`uid`),
  UNIQUE KEY `uid` (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_client_commission_mst_new`
--

DROP TABLE IF EXISTS `prtn_client_commission_mst_new`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_client_commission_mst_new` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Client_Id` varchar(20) NOT NULL,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `FlightNo` int DEFAULT NULL,
  `Flightno_From` int DEFAULT '0',
  `Flightno_To` int DEFAULT '0',
  `Class` varchar(100) DEFAULT NULL,
  `Commission_On` char(1) DEFAULT 'B' COMMENT 'B=On Basefare , G =On Grossfare , A=Actual',
  `P_Commission` double(15,3) DEFAULT '0.000',
  `p_commission_basic` double(15,3) NOT NULL DEFAULT '0.000',
  `p_commission_gross` double(15,3) NOT NULL DEFAULT '0.000',
  `A_Commission` double(15,3) DEFAULT '0.000',
  `A_Amount` int DEFAULT NULL,
  `Valid_From` datetime DEFAULT NULL,
  `Valid_To` datetime DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Trans_Type` char(1) DEFAULT '1',
  `commission_on_transcharge` double(15,3) DEFAULT '0.000',
  `domestic_international_flag` char(1) NOT NULL DEFAULT 'D' COMMENT 'it shows domestic or international',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `g_id` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `statusFlag` (`statusFlag`),
  KEY `Client_Id` (`Client_Id`,`g_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `prtn_client_commission_mst_new_codeshare`
--

DROP TABLE IF EXISTS `prtn_client_commission_mst_new_codeshare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `prtn_client_commission_mst_new_codeshare` (
  `U_Id` int NOT NULL AUTO_INCREMENT,
  `Client_Id` varchar(20) NOT NULL,
  `Start_Date` varchar(20) DEFAULT NULL,
  `End_Date` varchar(20) DEFAULT NULL,
  `Start_Time` varchar(20) DEFAULT NULL,
  `End_Time` varchar(20) DEFAULT NULL,
  `Origin` text,
  `Destination` text,
  `Carrier` char(5) DEFAULT NULL,
  `FlightNo` int DEFAULT NULL,
  `Flightno_From` int DEFAULT '0',
  `Flightno_To` int DEFAULT '0',
  `Class` varchar(100) DEFAULT NULL,
  `Commission_On` char(1) DEFAULT 'B' COMMENT 'B=On Basefare , G =On Grossfare , A=Actual',
  `P_Commission` double(15,3) DEFAULT '0.000',
  `p_commission_basic` double(15,3) NOT NULL DEFAULT '0.000',
  `p_commission_gross` double(15,3) NOT NULL DEFAULT '0.000',
  `A_Commission` double(15,3) DEFAULT '0.000',
  `A_Amount` int DEFAULT NULL,
  `Valid_From` datetime DEFAULT NULL,
  `Valid_To` datetime DEFAULT NULL,
  `Activate` char(1) DEFAULT 'T',
  `created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `Trans_Type` char(1) DEFAULT '1',
  `commission_on_transcharge` double(15,3) DEFAULT '0.000',
  `domestic_international_flag` char(1) NOT NULL DEFAULT 'D' COMMENT 'it shows domestic or international',
  `Class_Exception` text,
  `origin_exception` text,
  `destination_exception` text,
  `statusFlag` char(1) NOT NULL DEFAULT 'E',
  `dataTimeModification` datetime NOT NULL DEFAULT '2010-01-01 00:00:00',
  `g_id` int DEFAULT '0',
  `p_commission_basic_codeshare` double(15,3) DEFAULT '0.000',
  `p_commission_gross_codeshare` double(15,3) DEFAULT '0.000',
  `A_Commission_codeshare` int DEFAULT '0',
  `commissiontype` char(1) DEFAULT 'P' COMMENT 'P =Fix Percentage / V = Veriable',
  `dsa_share` double(15,2) DEFAULT '0.00',
  `our_share` double(15,2) DEFAULT '0.00',
  PRIMARY KEY (`U_Id`),
  KEY `statusFlag` (`statusFlag`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` varchar(36) NOT NULL DEFAULT '',
  `user_name` varchar(20) DEFAULT NULL,
  `user_password` varchar(30) DEFAULT NULL,
  `user_hash` varchar(32) DEFAULT NULL,
  `first_name` varchar(30) DEFAULT NULL,
  `last_name` varchar(30) DEFAULT NULL,
  `reports_to_id` varchar(36) DEFAULT NULL,
  `is_admin` char(3) DEFAULT '0',
  `receive_notifications` char(1) DEFAULT '1',
  `description` text,
  `date_entered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `modified_user_id` varchar(36) DEFAULT NULL,
  `created_by` varchar(36) DEFAULT NULL,
  `title` varchar(50) DEFAULT NULL,
  `department` varchar(50) DEFAULT NULL,
  `phone_home` varchar(50) DEFAULT NULL,
  `phone_mobile` varchar(50) DEFAULT NULL,
  `phone_work` varchar(50) DEFAULT NULL,
  `phone_other` varchar(50) DEFAULT NULL,
  `phone_fax` varchar(50) DEFAULT NULL,
  `email1` varchar(100) DEFAULT NULL,
  `email2` varchar(100) DEFAULT NULL,
  `status` varchar(25) DEFAULT NULL,
  `address_street` varchar(150) DEFAULT NULL,
  `address_city` varchar(100) DEFAULT NULL,
  `address_state` varchar(100) DEFAULT NULL,
  `address_country` varchar(25) DEFAULT NULL,
  `address_postalcode` varchar(9) DEFAULT NULL,
  `user_preferences` text,
  `deleted` tinyint(1) NOT NULL DEFAULT '0',
  `portal_only` tinyint(1) DEFAULT '0',
  `employee_status` varchar(25) DEFAULT NULL,
  `messenger_id` varchar(25) DEFAULT NULL,
  `messenger_type` varchar(25) DEFAULT NULL,
  `is_group` tinyint(1) DEFAULT '0',
  `user_role` varchar(20) DEFAULT 'user',
  `marketing` char(3) DEFAULT 'N',
  `show_cancellation` char(1) DEFAULT 'N',
  `show_refund` char(1) DEFAULT 'N',
  `new_franchisee_update` char(1) DEFAULT 'N',
  `sales_representative_id` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_name` (`user_name`),
  KEY `user_password` (`user_password`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'commission_master'
--

--
-- Dumping routines for database 'commission_master'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `addCommDiscForDsaWLCodeShare_tbo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `addCommDiscForDsaWLCodeShare_tbo`(Client_Id VARCHAR(20), Start_Date VARCHAR(20), End_Date VARCHAR(20), Start_Time VARCHAR(20), End_Time VARCHAR(20), Origin VARCHAR(20), Destination VARCHAR(20), Carrier VARCHAR(20), FlightNo INTEGER(11), Flightno_From INTEGER(11), Flightno_To INTEGER(11), Class TEXT, Commission_On DOUBLE(15,2), P_Commission DOUBLE(15,3), A_Commission DOUBLE(15,3), A_Amount INTEGER(4), Valid_From DATETIME, Valid_To DATETIME, Activate CHAR(1), Trans_Type CHAR(1), commission_on_transcharge DOUBLE(15,3), domestic_international_flag CHAR(1), Class_Exception TEXT, origin_exception TEXT, destination_exception TEXT, psaModule CHAR(1), commissiontype CHAR(1), dsa_share DOUBLE(15,2), our_share DOUBLE(15,2), OUT cid INTEGER(11))
    DETERMINISTIC
BEGIN
DECLARE tmp1 integer(11);
DECLARE tmp2 integer(11);
DECLARE Sys_date DATETIME;
insert into `prtn_client_commission_mst_new_codeshare`(Client_Id ,
  Start_Date ,
  End_Date ,
  Start_Time,
  End_Time,
  Origin,
  Destination,
  Carrier,
  FlightNo,
  Flightno_From ,
  Flightno_To,
  Class,
  p_commission_gross_codeshare,
  p_commission_basic_codeshare,
  A_Commission_codeshare,
  A_Amount,
  Valid_From,
  Valid_To ,
  Activate,
  created_date,
  Trans_Type,
  commission_on_transcharge ,
  domestic_international_flag,
  Class_Exception,
  origin_exception,
  destination_exception,dataTimeModification
  ,commissiontype,dsa_share,our_share)
VALUES(Client_Id ,
  Start_Date ,
  End_Date ,
  Start_Time,
  End_Time,
  Origin,
  Destination,
  Carrier,
  FlightNo,
  Flightno_From ,
  Flightno_To,
  Class,
  Commission_On,
  P_Commission,
  A_Commission,
  A_Amount,
  Valid_From,
  Valid_To ,
  Activate,
  now(),
  Trans_Type,
  commission_on_transcharge ,
  domestic_international_flag,
  Class_Exception,
  origin_exception,
  destination_exception,now()
  ,commissiontype,dsa_share,our_share);
SELECT LAST_INSERT_ID() into cid;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `addCommDiscForDsaWL_tbo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`tripbouquetadmin`@`%` PROCEDURE `addCommDiscForDsaWL_tbo`(Client_Id VARCHAR(20), Start_Date VARCHAR(20), End_Date VARCHAR(20), Start_Time VARCHAR(20), End_Time VARCHAR(20), Origin TEXT, Destination TEXT, Carrier VARCHAR(20), FlightNo INTEGER(11), Flightno_From INTEGER(4), Flightno_To INTEGER(5), Class TEXT, Commission_On DOUBLE(15,2), P_Commission DOUBLE(15,3), A_Commission DOUBLE(15,3), A_Amount INTEGER(4), Valid_From DATETIME, Valid_To DATETIME, Activate CHAR(1), Trans_Type CHAR(1), commission_on_transcharge DOUBLE(15,3), domestic_international_flag CHAR(1), Class_Exception TEXT, origin_exception TEXT, destination_exception TEXT, psaModule CHAR(1), commissiontype CHAR(1), dsa_share DOUBLE(15,2), our_share DOUBLE(15,2), OUT cid INTEGER(11))
    DETERMINISTIC
BEGIN
DECLARE tmp1 integer(11);
DECLARE tmp2 integer(11);
DECLARE Sys_date DATETIME;
insert into `prtn_client_commission_mst_new`(Client_Id ,
  Start_Date ,
  End_Date ,
  Start_Time,
  End_Time,
  Origin,
  Destination,
  Carrier,
  FlightNo,
  Flightno_From ,
  Flightno_To,
  Class,
  p_commission_gross,
  p_commission_basic,
  A_Commission,
  A_Amount,
  Valid_From,
  Valid_To ,
  Activate,
  created_date,
  Trans_Type,
  commission_on_transcharge ,
  domestic_international_flag,
  Class_Exception,
  origin_exception,
  destination_exception,dataTimeModification
  ,commissiontype,dsa_share,our_share)
VALUES(Client_Id ,
  Start_Date ,
  End_Date ,
  Start_Time,
  End_Time,
  Origin,
  Destination,
  Carrier,
  FlightNo,
  Flightno_From ,
  Flightno_To,
  Class,
  Commission_On,
  P_Commission,
  A_Commission,
  A_Amount,
  Valid_From,
  Valid_To ,
  Activate,
  now(),
  Trans_Type,
  commission_on_transcharge ,
  domestic_international_flag,
  Class_Exception,
  origin_exception,
  destination_exception,now(),
  commissiontype,dsa_share,our_share);
SELECT LAST_INSERT_ID() into cid;
COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `travlogy_productioncache`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `travlogy_productioncache` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `travlogy_productioncache`;

--
-- Table structure for table `air_avail_cache`
--

DROP TABLE IF EXISTS `air_avail_cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_avail_cache` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `origin` varchar(50) DEFAULT NULL,
  `destination` varchar(10) DEFAULT NULL,
  `travel_date` varchar(100) DEFAULT NULL,
  `query_date` varchar(20) DEFAULT NULL,
  `validate_date` datetime DEFAULT NULL,
  `response_object` longtext,
  `eticket` char(1) DEFAULT 'F',
  `currency_code` varchar(20) DEFAULT 'Rs',
  `webservices` varchar(20) DEFAULT 'abacus',
  `sessionid` varchar(100) DEFAULT ' ',
  `cur_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `preffered_class` char(2) DEFAULT 'E',
  `adults` varchar(2) DEFAULT '0',
  `childs` varchar(2) DEFAULT '0',
  `infants` varchar(2) DEFAULT '0',
  `return_date` varchar(20) DEFAULT NULL,
  `preffered_airline` varchar(100) DEFAULT 'All',
  `partnerid` varchar(20) DEFAULT ' ',
  `userid` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`uid`),
  KEY `origin` (`origin`,`destination`,`travel_date`,`validate_date`,`currency_code`,`webservices`),
  KEY `sessionid` (`sessionid`)
) ENGINE=InnoDB AUTO_INCREMENT=1320 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_compressed_response`
--

DROP TABLE IF EXISTS `air_compressed_response`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_compressed_response` (
  `UID` int NOT NULL AUTO_INCREMENT,
  `session_id` varchar(50) DEFAULT NULL,
  `resp_obj` longtext,
  `valid_date` datetime DEFAULT NULL,
  `webservices` varchar(20) DEFAULT ' ',
  PRIMARY KEY (`UID`),
  KEY `session_id` (`session_id`),
  KEY `session_id1` (`session_id`,`webservices`)
) ENGINE=InnoDB AUTO_INCREMENT=2859 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_farerule_request`
--

DROP TABLE IF EXISTS `air_farerule_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_farerule_request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `origin` varchar(20) DEFAULT NULL,
  `destination` varchar(20) DEFAULT NULL,
  `carrier` varchar(3) DEFAULT NULL,
  `flightno` varchar(5) DEFAULT NULL,
  `travel_date` varchar(20) DEFAULT NULL,
  `created_date` varchar(20) DEFAULT NULL,
  `status` int DEFAULT '0',
  `request_string` text,
  `adults` tinyint DEFAULT '0',
  `child` tinyint DEFAULT '0',
  `infants` tinyint DEFAULT '0',
  `webservice` varchar(20) DEFAULT ' ',
  `SESSION_ID` varchar(50) DEFAULT ' ',
  PRIMARY KEY (`id`),
  KEY `status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `air_farerule_response`
--

DROP TABLE IF EXISTS `air_farerule_response`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `air_farerule_response` (
  `id` int NOT NULL AUTO_INCREMENT,
  `origin` varchar(20) DEFAULT NULL,
  `destination` varchar(20) DEFAULT NULL,
  `carrier` varchar(3) DEFAULT NULL,
  `flightno` varchar(5) DEFAULT NULL,
  `travel_date` varchar(20) DEFAULT NULL,
  `created_date` varchar(20) DEFAULT NULL,
  `status` int DEFAULT '0',
  `request_string` longtext,
  `adults` tinyint DEFAULT '0',
  `child` tinyint DEFAULT '0',
  `infants` tinyint DEFAULT '0',
  `webservice` varchar(20) DEFAULT ' ',
  `SESSION_ID` varchar(50) DEFAULT ' ',
  PRIMARY KEY (`id`),
  KEY `status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `airfarecalender`
--

DROP TABLE IF EXISTS `airfarecalender`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `airfarecalender` (
  `id` int NOT NULL AUTO_INCREMENT,
  `partnerid` int NOT NULL,
  `origin` varchar(4) DEFAULT NULL,
  `destination` varchar(4) DEFAULT ' ',
  `travelDate` varchar(20) NOT NULL,
  `carrier` varchar(5) NOT NULL,
  `flightNumber` int DEFAULT NULL,
  `fare` double(10,2) NOT NULL DEFAULT '0.00',
  `actualfare` varchar(20) DEFAULT ' ',
  `insertdate` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `partnerid` (`partnerid`,`origin`,`travelDate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `airfarecalender_request`
--

DROP TABLE IF EXISTS `airfarecalender_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `airfarecalender_request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `origin` varchar(4) DEFAULT NULL,
  `destination` varchar(4) DEFAULT ' ',
  `travelDate` varchar(20) NOT NULL,
  `status` char(1) NOT NULL DEFAULT 'N',
  `created_datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_datetime` varchar(20) NOT NULL DEFAULT ' ',
  `booking_class` varchar(10) DEFAULT 'E' COMMENT 'E = Economy , B = Business',
  `sessionid` varchar(20) DEFAULT ' ',
  PRIMARY KEY (`id`),
  KEY `partnerid` (`origin`,`travelDate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `airfarecalenderhit`
--

DROP TABLE IF EXISTS `airfarecalenderhit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `airfarecalenderhit` (
  `id` int NOT NULL AUTO_INCREMENT,
  `origin` varchar(20) DEFAULT NULL,
  `destination` varchar(20) DEFAULT NULL,
  `traveldate` varchar(20) DEFAULT NULL,
  `searchOpt` varchar(20) DEFAULT NULL,
  `created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `availrequest_web`
--

DROP TABLE IF EXISTS `availrequest_web`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `availrequest_web` (
  `REQ_ID` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(50) DEFAULT NULL,
  `REQ_OBJ` text,
  `STATUS` tinyint(1) DEFAULT '0',
  `Origin` varchar(5) DEFAULT NULL,
  `Destination` varchar(5) DEFAULT NULL,
  `query_date` datetime DEFAULT NULL,
  `travel_date` datetime DEFAULT NULL,
  `webservices` varchar(20) DEFAULT 'abacus',
  `galileo_separate_queue` char(1) DEFAULT '0',
  PRIMARY KEY (`REQ_ID`),
  KEY `STATUS` (`STATUS`,`SESSION_ID`),
  KEY `SESSION_ID` (`SESSION_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=1167 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `availrequest_webconnect`
--

DROP TABLE IF EXISTS `availrequest_webconnect`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `availrequest_webconnect` (
  `REQ_ID` int NOT NULL AUTO_INCREMENT,
  `Origin` varchar(5) DEFAULT NULL,
  `Destination` varchar(5) DEFAULT NULL,
  `depart_date` varchar(20) DEFAULT NULL,
  `return_date` varchar(20) DEFAULT NULL,
  `trip` varchar(1) DEFAULT 'O',
  `query_date` datetime DEFAULT NULL,
  `requested_ipaddress` varchar(20) DEFAULT NULL,
  `client_id` varchar(20) DEFAULT NULL,
  `client_password` varchar(50) DEFAULT NULL,
  `client_type` varchar(20) DEFAULT NULL,
  `REQ_OBJ` varchar(1000) DEFAULT NULL,
  `error_desc` varchar(500) DEFAULT NULL,
  `searchFrom` varchar(20) DEFAULT 'web',
  PRIMARY KEY (`REQ_ID`),
  KEY `client_id` (`client_id`,`client_type`,`query_date`)
) ENGINE=InnoDB AUTO_INCREMENT=772 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_queue_request`
--

DROP TABLE IF EXISTS `bus_queue_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_queue_request` (
  `REQ_ID` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(50) DEFAULT NULL,
  `REQ_OBJ` text,
  `STATUS` tinyint(1) DEFAULT '0',
  `query_date` datetime DEFAULT NULL,
  `travel_date` datetime DEFAULT NULL,
  `webservices` varchar(20) DEFAULT 'abacus',
  `request_type` varchar(45) DEFAULT ' ',
  PRIMARY KEY (`REQ_ID`),
  KEY `STATUS` (`STATUS`,`SESSION_ID`),
  KEY `SESSION_ID` (`SESSION_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=161 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bus_queue_response`
--

DROP TABLE IF EXISTS `bus_queue_response`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `bus_queue_response` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `travel_date` varchar(100) DEFAULT NULL,
  `query_date` varchar(20) DEFAULT NULL,
  `validate_date` datetime DEFAULT NULL,
  `response_object` longtext,
  `webservices` varchar(20) DEFAULT 'abacus',
  `sessionid` varchar(100) DEFAULT ' ',
  `cur_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `adults` varchar(2) DEFAULT '0',
  `partnerid` varchar(20) DEFAULT ' ',
  `userid` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`uid`),
  KEY `origin` (`travel_date`,`validate_date`,`webservices`),
  KEY `sessionid` (`sessionid`)
) ENGINE=InnoDB AUTO_INCREMENT=161 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cache_block_mst`
--

DROP TABLE IF EXISTS `cache_block_mst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_block_mst` (
  `id` int NOT NULL AUTO_INCREMENT,
  `airV` varchar(5) NOT NULL,
  `cacheBlock` varchar(5) NOT NULL,
  `fromDay` int NOT NULL,
  `toDay` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_queue_request`
--

DROP TABLE IF EXISTS `hotel_queue_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_queue_request` (
  `REQ_ID` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(50) DEFAULT NULL,
  `REQ_OBJ` text,
  `STATUS` tinyint(1) DEFAULT '0',
  `query_date` datetime DEFAULT NULL,
  `travel_date` datetime DEFAULT NULL,
  `webservices` varchar(20) DEFAULT 'abacus',
  `request_type` varchar(45) DEFAULT ' ',
  PRIMARY KEY (`REQ_ID`),
  KEY `STATUS` (`STATUS`,`SESSION_ID`),
  KEY `SESSION_ID` (`SESSION_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=527 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hotel_queue_response`
--

DROP TABLE IF EXISTS `hotel_queue_response`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_queue_response` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `travel_date` varchar(100) DEFAULT NULL,
  `query_date` varchar(20) DEFAULT NULL,
  `validate_date` datetime DEFAULT NULL,
  `response_object` longtext,
  `webservices` varchar(20) DEFAULT 'abacus',
  `sessionid` varchar(100) DEFAULT ' ',
  `cur_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `adults` varchar(2) DEFAULT '0',
  `partnerid` varchar(20) DEFAULT ' ',
  `userid` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`uid`),
  KEY `origin` (`travel_date`,`validate_date`,`webservices`),
  KEY `sessionid` (`sessionid`)
) ENGINE=InnoDB AUTO_INCREMENT=525 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `insurance_queue_request`
--

DROP TABLE IF EXISTS `insurance_queue_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_queue_request` (
  `REQ_ID` int NOT NULL AUTO_INCREMENT,
  `SESSION_ID` varchar(50) DEFAULT NULL,
  `REQ_OBJ` text,
  `STATUS` tinyint(1) DEFAULT '0',
  `query_date` datetime DEFAULT NULL,
  `travel_date` datetime DEFAULT NULL,
  `webservices` varchar(20) DEFAULT 'abacus',
  `request_type` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`REQ_ID`),
  KEY `STATUS` (`STATUS`,`SESSION_ID`),
  KEY `SESSION_ID` (`SESSION_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=3083 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `insurance_queue_response`
--

DROP TABLE IF EXISTS `insurance_queue_response`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_queue_response` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `travel_date` varchar(100) DEFAULT NULL,
  `query_date` varchar(20) DEFAULT NULL,
  `validate_date` datetime DEFAULT NULL,
  `response_object` longtext,
  `webservices` varchar(20) DEFAULT 'abacus',
  `sessionid` varchar(100) DEFAULT ' ',
  `cur_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `adults` varchar(2) DEFAULT '0',
  `partnerid` varchar(20) DEFAULT ' ',
  `userid` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`uid`),
  KEY `origin` (`travel_date`,`validate_date`,`webservices`),
  KEY `sessionid` (`sessionid`)
) ENGINE=InnoDB AUTO_INCREMENT=3582 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kafila_avail_cache`
--

DROP TABLE IF EXISTS `kafila_avail_cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kafila_avail_cache` (
  `uid` int NOT NULL AUTO_INCREMENT,
  `session_id` varchar(50) DEFAULT NULL,
  `response` longtext,
  `created_datetime` text,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pnrrequest_web`
--

DROP TABLE IF EXISTS `pnrrequest_web`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pnrrequest_web` (
  `REQ_ID` int NOT NULL AUTO_INCREMENT,
  `Tid` int DEFAULT NULL,
  `Journey_Type` char(20) DEFAULT NULL,
  `webservice` varchar(20) NOT NULL,
  `origin` varchar(20) DEFAULT NULL,
  `destination` varchar(20) DEFAULT NULL,
  `status` int DEFAULT NULL,
  `querydate` datetime DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`REQ_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tbo_session_master`
--

DROP TABLE IF EXISTS `tbo_session_master`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tbo_session_master` (
  `uid` int unsigned NOT NULL AUTO_INCREMENT,
  `tokenid` varchar(200) DEFAULT NULL,
  `MemberId` int DEFAULT NULL,
  `AgencyId` int DEFAULT NULL,
  `webservice` varchar(200) DEFAULT NULL,
  `valid_till` date DEFAULT NULL,
  `active` varchar(200) DEFAULT NULL,
  `auth_response` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'travlogy_productioncache'
--

--
-- Dumping routines for database 'travlogy_productioncache'
--

--
-- Current Database: `tripbouquet_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tripbouquet_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `tripbouquet_db`;

--
-- Dumping events for database 'tripbouquet_db'
--

--
-- Dumping routines for database 'tripbouquet_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-09 10:37:52
