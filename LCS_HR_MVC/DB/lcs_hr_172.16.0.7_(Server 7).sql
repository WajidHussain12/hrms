/*
SQLyog Ultimate v13.1.1 (64 bit)
MySQL - 8.0.18-commercial : Database - lcs_hr
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`lcs_hr` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `lcs_hr`;

/*Table structure for table `couriercodetype` */

DROP TABLE IF EXISTS `couriercodetype`;

CREATE TABLE `couriercodetype` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) NOT NULL,
  `CreatedBy` int(11) NOT NULL DEFAULT '1',
  `CreatedDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `IsDeleted` bit(1) NOT NULL DEFAULT b'0',
  `OrderID` int(11) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;

/*Table structure for table `hr_cash_consignments11111` */

DROP TABLE IF EXISTS `hr_cash_consignments11111`;

CREATE TABLE `hr_cash_consignments11111` (
  `Billing_Type` varchar(50) DEFAULT NULL,
  `cn_number` varchar(50) DEFAULT NULL,
  `Station_id` varchar(10) DEFAULT NULL,
  `Station` varchar(50) DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `no_of_peices` int(11) DEFAULT NULL,
  `weight` decimal(10,2) DEFAULT NULL,
  `Weight_KG` decimal(10,2) DEFAULT NULL,
  `Weight_Type` varchar(50) DEFAULT NULL,
  `Weight_Bucket` varchar(50) DEFAULT NULL,
  `shipment_id` int(11) DEFAULT NULL,
  `shipment_type` varchar(50) DEFAULT NULL,
  `dest_City_id` varchar(10) DEFAULT NULL,
  `Overnight_Zone` varchar(50) DEFAULT NULL,
  `Overland_Zone` varchar(50) DEFAULT NULL,
  `Destination` varchar(50) DEFAULT NULL,
  `Dest_P` varchar(50) DEFAULT NULL,
  `vendor_id` int(11) DEFAULT NULL,
  `vendor_name` varchar(200) DEFAULT NULL,
  `Leopard_id` int(11) DEFAULT NULL,
  `Leopard_Name` varchar(50) DEFAULT NULL,
  `express_id` int(11) DEFAULT NULL,
  `express_name` varchar(50) DEFAULT NULL,
  `remarks` text,
  `client_id` varchar(11) DEFAULT NULL,
  `company_id` varchar(11) DEFAULT NULL,
  `activity_date` date DEFAULT NULL,
  `rate` decimal(10,2) DEFAULT NULL,
  `dec_value` decimal(12,2) DEFAULT NULL,
  `Insurance_Rate` varchar(10) DEFAULT NULL,
  `Insurance_Premium_Amt` decimal(10,2) DEFAULT NULL,
  `Gross_Amount` decimal(10,2) DEFAULT NULL,
  `STATUS` varchar(20) DEFAULT NULL,
  `Criteria` varchar(20) DEFAULT NULL,
  `Commission_Rate` varchar(15) DEFAULT NULL,
  `BaseCommission` decimal(10,2) DEFAULT NULL,
  `MTDWeight_Bucket` varchar(50) DEFAULT NULL,
  `MTDCommission` decimal(10,2) DEFAULT NULL,
  `InsuranceCommission` decimal(10,2) DEFAULT NULL,
  `VASCommission_Rate` int(11) DEFAULT NULL,
  `VASAmount` int(11) DEFAULT NULL,
  `VASShipment` int(11) DEFAULT NULL,
  `VASCommission` int(11) DEFAULT NULL,
  `mtd_Amount` decimal(10,2) DEFAULT NULL,
  `TotalCommission` decimal(10,2) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_city` */

DROP TABLE IF EXISTS `hr_city`;

CREATE TABLE `hr_city` (
  `Code` varchar(9) DEFAULT NULL,
  `ProvCode` varchar(9) DEFAULT NULL,
  `CountryCode` varchar(9) DEFAULT NULL,
  `RZoneCode` varchar(9) DEFAULT NULL,
  `FullName` varchar(135) DEFAULT NULL,
  `ShortName` varchar(30) DEFAULT NULL,
  `station_id` varchar(15) DEFAULT NULL,
  `BranchLocation` int(11) DEFAULT NULL,
  `CreatedBy` varchar(9) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(9) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `CityType` varchar(60) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_commissionpolicy` */

DROP TABLE IF EXISTS `hr_commissionpolicy`;

CREATE TABLE `hr_commissionpolicy` (
  `RateID` int(11) NOT NULL AUTO_INCREMENT,
  `ProductId` int(11) DEFAULT NULL,
  `Type` varchar(50) DEFAULT NULL,
  `Rate` decimal(12,2) DEFAULT NULL,
  `RateType` int(11) DEFAULT NULL,
  `CreatedBy` int(11) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int(11) DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  `Comments` varchar(250) DEFAULT NULL,
  `IsPercent` bit(1) DEFAULT b'0',
  PRIMARY KEY (`RateID`)
) ENGINE=InnoDB AUTO_INCREMENT=105 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_country` */

DROP TABLE IF EXISTS `hr_country`;

CREATE TABLE `hr_country` (
  `Code` varchar(3) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `ShortName` varchar(10) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_empcommadjdtl_test` */

DROP TABLE IF EXISTS `hr_empcommadjdtl_test`;

CREATE TABLE `hr_empcommadjdtl_test` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `Year` int(11) NOT NULL,
  `Month` int(11) NOT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Amount` decimal(12,2) NOT NULL,
  `CreatedBy` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedBy` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  `City_Code` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `comment` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Adjusment_Type_id` int(11) DEFAULT '0',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=69853 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeelocationdetails` */

DROP TABLE IF EXISTS `hr_employeelocationdetails`;

CREATE TABLE `hr_employeelocationdetails` (
  `Code` int(11) NOT NULL AUTO_INCREMENT,
  `Emp_No` varchar(14) NOT NULL,
  `LocationId` int(11) NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(100) DEFAULT NULL,
  `CreatedBy` int(11) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` int(11) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`Code`),
  KEY `fkEmpDepDetCode` (`LocationId`),
  KEY `fk_hr_employeedepartmentdetails_employee` (`Emp_No`)
) ENGINE=InnoDB AUTO_INCREMENT=38079 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeepersonaldetail` */

DROP TABLE IF EXISTS `hr_employeepersonaldetail`;

CREATE TABLE `hr_employeepersonaldetail` (
  `EMP_NO` varchar(14) CHARACTER SET latin1 NOT NULL,
  `APPOINT_DATE` datetime NOT NULL,
  `LEFT_DATE` datetime DEFAULT NULL,
  `NAME` varchar(45) CHARACTER SET latin1 NOT NULL,
  `F_NAME` varchar(45) CHARACTER SET latin1 NOT NULL,
  `MARITAL_STATUS` varchar(1) CHARACTER SET latin1 NOT NULL,
  `GENDER` varchar(1) CHARACTER SET latin1 NOT NULL,
  `P_ADDRESS_1` varchar(250) CHARACTER SET latin1 DEFAULT NULL,
  `P_ADDRESS_2` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `P_COUNTRY_CODE` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `P_CITY_CODE` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `P_PHONE` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `T_ADDRESS_1` varchar(250) CHARACTER SET latin1 DEFAULT NULL,
  `T_ADDRESS_2` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `T_CITY_CODE` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `T_COUNTRY_CODE` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `T_PHONE` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `CELL_CONTACT_1` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CELL_CONTACT_2` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `EMERG_CONTACT_1` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `EMERG_CONTACT_2` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `RELIGION` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `NATIONALITY` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `NIC_NO` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `BLOOD_GRP` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `NTN_NO` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `EOBI_NO` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `BIRTH_DATE` datetime DEFAULT NULL,
  `BIRTH_COUNTRY_CODE` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `BIRTH_CITY_CODE` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `EMP_STATUS` varchar(1) CHARACTER SET latin1 NOT NULL,
  `MOTHER_TONGUE` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `MARRIAGE_DATE` datetime DEFAULT NULL,
  `RETIREMENT_DATE` datetime DEFAULT NULL,
  `EMAIL_ADD` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `MARK_OF_ID` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `PASSPORT_NO` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `PAYROLL_START_DATE` datetime DEFAULT NULL,
  `EMPLOYEE_TYPE` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `Comments` varchar(300) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `photo` longblob,
  `attandanceid` bigint(20) DEFAULT NULL,
  `emp_glcode` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `dual_job_approve` varchar(2) CHARACTER SET latin1 NOT NULL DEFAULT 'NA',
  `generate_salary` varchar(1) CHARACTER SET latin1 NOT NULL,
  `emp_replace` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_WalletNumber` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `IsConfirmed` bit(1) DEFAULT b'0',
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home',
  `JobTypeId` int(11) DEFAULT '0',
  `ThirdPartyID` int(11) DEFAULT '0',
  `IsExecutive` bit(1) DEFAULT b'0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeepersonaldetail_old` */

DROP TABLE IF EXISTS `hr_employeepersonaldetail_old`;

CREATE TABLE `hr_employeepersonaldetail_old` (
  `emp_no` varchar(14) NOT NULL,
  `APPOINT_DATE` datetime NOT NULL,
  `LEFT_DATE` datetime DEFAULT NULL,
  `NAME` varchar(45) NOT NULL,
  `F_NAME` varchar(45) NOT NULL,
  `MARITAL_STATUS` varchar(1) NOT NULL,
  `GENDER` varchar(1) NOT NULL,
  `P_ADDRESS_1` varchar(250) DEFAULT NULL,
  `P_ADDRESS_2` varchar(100) DEFAULT NULL,
  `P_COUNTRY_CODE` varchar(3) DEFAULT NULL,
  `P_CITY_CODE` varchar(3) DEFAULT NULL,
  `P_PHONE` varchar(45) DEFAULT NULL,
  `T_ADDRESS_1` varchar(250) DEFAULT NULL,
  `T_ADDRESS_2` varchar(100) DEFAULT NULL,
  `T_CITY_CODE` varchar(3) DEFAULT NULL,
  `T_COUNTRY_CODE` varchar(3) DEFAULT NULL,
  `T_PHONE` varchar(45) DEFAULT NULL,
  `CELL_CONTACT_1` varchar(20) DEFAULT NULL,
  `CELL_CONTACT_2` varchar(20) DEFAULT NULL,
  `EMERG_CONTACT_1` varchar(20) DEFAULT NULL,
  `EMERG_CONTACT_2` varchar(20) DEFAULT NULL,
  `RELIGION` varchar(30) DEFAULT NULL,
  `NATIONALITY` varchar(45) DEFAULT NULL,
  `NIC_NO` varchar(20) DEFAULT NULL,
  `BLOOD_GRP` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `NTN_NO` varchar(45) DEFAULT NULL,
  `EOBI_NO` varchar(45) DEFAULT NULL,
  `BIRTH_DATE` datetime DEFAULT NULL,
  `BIRTH_COUNTRY_CODE` varchar(3) DEFAULT NULL,
  `BIRTH_CITY_CODE` varchar(3) DEFAULT NULL,
  `EMP_STATUS` varchar(1) NOT NULL,
  `MOTHER_TONGUE` varchar(100) DEFAULT NULL,
  `MARRIAGE_DATE` datetime DEFAULT NULL,
  `RETIREMENT_DATE` datetime DEFAULT NULL,
  `EMAIL_ADD` varchar(45) DEFAULT NULL,
  `MARK_OF_ID` varchar(45) DEFAULT NULL,
  `PASSPORT_NO` varchar(45) DEFAULT NULL,
  `PAYROLL_START_DATE` datetime DEFAULT NULL,
  `EMPLOYEE_TYPE` varchar(3) DEFAULT NULL,
  `Comments` varchar(300) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `photo` longblob,
  `attandanceid` bigint(20) DEFAULT NULL,
  `emp_glcode` varchar(14) DEFAULT NULL,
  `dual_job_approve` varchar(2) NOT NULL DEFAULT 'NA',
  `generate_salary` varchar(1) NOT NULL,
  `emp_replace` varchar(14) DEFAULT NULL,
  `Emp_WalletNumber` varchar(45) DEFAULT NULL,
  `IsConfirmed` bit(1) DEFAULT b'0',
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home',
  `JobTypeId` int(11) DEFAULT '0',
  `ThirdPartyID` int(11) DEFAULT '0',
  `IsExecutive` bit(1) DEFAULT b'0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeroutecode` */

DROP TABLE IF EXISTS `hr_employeeroutecode`;

CREATE TABLE `hr_employeeroutecode` (
  `Code` varchar(10) NOT NULL,
  `RouteCode` varchar(5) NOT NULL,
  `citycode` varchar(3) NOT NULL,
  `LocationId` int(11) DEFAULT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIExclude` bit(1) DEFAULT b'0',
  `CreatedBy` varchar(10) DEFAULT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(10) DEFAULT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `FK_hr_employeeroutecode_route` (`RouteCode`,`citycode`),
  KEY `fk_hr_employeeroutecode_employee_idx` (`Emp_No`,`citycode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_gazetted_holidays` */

DROP TABLE IF EXISTS `hr_gazetted_holidays`;

CREATE TABLE `hr_gazetted_holidays` (
  `code` varchar(5) NOT NULL,
  `Year` int(11) DEFAULT NULL,
  `Month` int(11) DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `days` int(11) DEFAULT NULL,
  `Reason` varchar(150) DEFAULT NULL,
  `Holiday_flag` varchar(3) NOT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_mobileappattendence` */

DROP TABLE IF EXISTS `hr_mobileappattendence`;

CREATE TABLE `hr_mobileappattendence` (
  `Id` int(11) NOT NULL AUTO_INCREMENT,
  `EmpNo` varchar(14) NOT NULL,
  `Lat` varchar(250) NOT NULL,
  `Long` varchar(250) NOT NULL,
  `CheckType` char(1) NOT NULL,
  `IsWFH` bit(1) NOT NULL,
  `MarkedBy` varchar(14) NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ViaProcedure` int(11) DEFAULT NULL,
  `AttendenceDate` date DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `emp_index` (`EmpNo`),
  KEY `AttendenceDate` (`AttendenceDate`),
  KEY `mobileattendence_composit` (`EmpNo`,`AttendenceDate`)
) ENGINE=InnoDB AUTO_INCREMENT=4853 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_olecommissionprocess` */

DROP TABLE IF EXISTS `hr_olecommissionprocess`;

CREATE TABLE `hr_olecommissionprocess` (
  `Year` int(11) DEFAULT NULL,
  `Month` int(11) DEFAULT NULL,
  `GlLocationId` int(11) DEFAULT NULL,
  `CourierID` varchar(6) DEFAULT NULL,
  `RateId` int(11) DEFAULT NULL,
  `OleCommission` decimal(12,2) DEFAULT NULL,
  `CreatedBy` int(11) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_ratetype` */

DROP TABLE IF EXISTS `hr_ratetype`;

CREATE TABLE `hr_ratetype` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_49885` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_49885`;

CREATE TABLE `hr_rbi_incentive_detail_49885` (
  `Station_id` varchar(5) DEFAULT NULL,
  `Cour_Id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `ShimpmentType` varchar(20) DEFAULT NULL,
  `WeightSlab` varchar(20) DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int(11) DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int(11) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `month` int(11) DEFAULT NULL,
  `ClientAcntOpen` varchar(30) DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `ShipmentCategory` varchar(50) DEFAULT NULL,
  `RBIExclude` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_asif` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_asif`;

CREATE TABLE `hr_rbi_incentive_detail_asif` (
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CN_Number` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int(11) DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int(11) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `month` int(11) DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_feb` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_feb`;

CREATE TABLE `hr_rbi_incentive_detail_feb` (
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Billing_Type` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `Account_No` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Client_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ACNT_OPEN_DATE` date DEFAULT NULL,
  `Customer_Category` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `Station` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `LeopardsID` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `LeopardsName` varchar(35) CHARACTER SET latin1 DEFAULT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `Service` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `Product` varchar(8) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Zoning` varchar(13) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Weight_Slab` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Weight_KG` decimal(14,4) DEFAULT NULL,
  `Amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Fuel_Surcharge_Amount` decimal(9,2) NOT NULL DEFAULT '0.00',
  `Fuel_Factor_Amount` decimal(9,2) NOT NULL DEFAULT '0.00',
  `Insurance` decimal(9,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_feb_2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_feb_2026`;

CREATE TABLE `hr_rbi_incentive_detail_feb_2026` (
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int(11) DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int(11) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `month` int(11) DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_jan_2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_jan_2026`;

CREATE TABLE `hr_rbi_incentive_detail_jan_2026` (
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int(11) DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int(11) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `month` int(11) DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_jan_31460` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_jan_31460`;

CREATE TABLE `hr_rbi_incentive_detail_jan_31460` (
  `YEAR` int(4) NOT NULL DEFAULT '0',
  `MONTH` int(1) NOT NULL DEFAULT '0',
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `cour_name` varchar(35) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentType` varchar(8) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `WeightSlab` varchar(8) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `ShipmentCategory` varchar(17) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `client_id` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(10,2) DEFAULT NULL,
  `Total_Weight` decimal(14,4) DEFAULT NULL,
  `RateID` int(2) NOT NULL DEFAULT '0',
  `OldRateID` int(1) NOT NULL DEFAULT '0',
  `ClientAcntOpen` date DEFAULT NULL,
  `ClientStatus` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `code` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1,
  `RBIExclude` bit(1) DEFAULT NULL,
  `OldIncentive` decimal(16,5) DEFAULT NULL,
  `NewIncentive` decimal(18,8) DEFAULT NULL,
  `FinalIncentive` decimal(19,8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_jan_31460_2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_jan_31460_2026`;

CREATE TABLE `hr_rbi_incentive_detail_jan_31460_2026` (
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `cour_name` varchar(35) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentType` varchar(8) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `WeightSlab` varchar(8) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `ShipmentCategory` varchar(17) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `client_id` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(10,2) DEFAULT NULL,
  `Total_Weight` decimal(14,4) DEFAULT NULL,
  `RateID` int(2) NOT NULL DEFAULT '0',
  `OldRateID` int(1) NOT NULL DEFAULT '0',
  `ClientAcntOpen` date DEFAULT NULL,
  `ClientStatus` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `code` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1,
  `RBIExclude` bit(1) DEFAULT b'0',
  `OldIncentive` decimal(16,5) DEFAULT NULL,
  `NewIncentive` decimal(18,8) DEFAULT NULL,
  `rn` bigint(21) unsigned NOT NULL DEFAULT '0',
  `FinalIncentive` decimal(19,8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_jan_dump_2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_jan_dump_2026`;

CREATE TABLE `hr_rbi_incentive_detail_jan_dump_2026` (
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Billing_Type` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `Account_No` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Client_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ACNT_OPEN_DATE` date DEFAULT NULL,
  `Customer_Category` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `Station` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `LeopardsID` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `LeopardsName` varchar(35) CHARACTER SET latin1 DEFAULT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `Service` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `Product` varchar(8) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Zoning` varchar(13) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Weight_Slab` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Weight_KG` decimal(14,4) DEFAULT NULL,
  `Amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Fuel_Surcharge_Amount` decimal(9,2) NOT NULL DEFAULT '0.00',
  `Fuel_Factor_Amount` decimal(9,2) NOT NULL DEFAULT '0.00',
  `Insurance` decimal(9,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_nov` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_nov`;

CREATE TABLE `hr_rbi_incentive_detail_nov` (
  `Station_id` varchar(5) DEFAULT NULL,
  `cour_id` varchar(5) DEFAULT NULL,
  `cour_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ShipmentType` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `cn_number` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `client_id` int(11) DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `ClientAcntOpen` varchar(30) DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `CODE` varchar(10) DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(50) DEFAULT NULL,
  `RBIExclude` tinyint(4) DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `month` int(11) DEFAULT NULL,
  KEY `CN_Number` (`cn_number`),
  KEY `idx_hr_rbi_incentive_year_month` (`year`,`month`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_nov_dec_2025` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_nov_dec_2025`;

CREATE TABLE `hr_rbi_incentive_detail_nov_dec_2025` (
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int(11) DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int(11) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `month` int(11) DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_rwp_nov` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_rwp_nov`;

CREATE TABLE `hr_rbi_incentive_detail_rwp_nov` (
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Billing_Type` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `Account_No` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Client_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ACNT_OPEN_DATE` date DEFAULT NULL,
  `Customer_Category` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `Station` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `LeopardsID` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `LeopardsName` varchar(35) CHARACTER SET latin1 DEFAULT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `Service` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `Product` varchar(8) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Zoning` varchar(13) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Weight_Slab` varchar(10) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Weight_KG` decimal(14,4) DEFAULT NULL,
  `Amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Fuel_Surcharge_Amount` decimal(9,2) NOT NULL DEFAULT '0.00',
  `Fuel_Factor_Amount` decimal(9,2) NOT NULL DEFAULT '0.00',
  `Insurance` decimal(9,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_staging` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_staging`;

CREATE TABLE `hr_rbi_incentive_detail_staging` (
  `Station_id` varchar(5) DEFAULT NULL,
  `Cour_Id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `ShimpmentType` varchar(20) DEFAULT NULL,
  `WeightSlab` varchar(20) DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int(11) DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int(11) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `month` int(11) DEFAULT NULL,
  `ClientAcntOpen` varchar(30) DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `ShipmentCategory` varchar(50) DEFAULT NULL,
  `RBIExclude` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_variance_dump` */

DROP TABLE IF EXISTS `hr_rbi_incentive_variance_dump`;

CREATE TABLE `hr_rbi_incentive_variance_dump` (
  `YEAR` int(4) DEFAULT NULL,
  `MONTH` int(2) DEFAULT NULL,
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `cour_name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `Old_Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Old_Weight` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(14,4) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(8) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `City_code` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Old_New_Incentive` decimal(14,2) DEFAULT NULL,
  `New_New_Incentive` decimal(13,2) DEFAULT NULL,
  `NewFinalIncentive` decimal(14,2) NOT NULL DEFAULT '0.00',
  `VARIANCE` decimal(15,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_variance_dump_jan_2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_variance_dump_jan_2026`;

CREATE TABLE `hr_rbi_incentive_variance_dump_jan_2026` (
  `YEAR` int(4) NOT NULL DEFAULT '0',
  `MONTH` int(2) NOT NULL DEFAULT '0',
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `cour_name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `Old_Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Old_Weight` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(14,4) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(8) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `City_code` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Old_New_Incentive` decimal(14,2) DEFAULT NULL,
  `New_New_Incentive` decimal(13,2) DEFAULT NULL,
  `NewFinalIncentive` decimal(14,2) NOT NULL DEFAULT '0.00',
  `VARIANCE` decimal(15,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_regionalzones` */

DROP TABLE IF EXISTS `hr_regionalzones`;

CREATE TABLE `hr_regionalzones` (
  `Code` varchar(3) NOT NULL,
  `FullName` varchar(45) NOT NULL,
  `ShortName` varchar(45) NOT NULL,
  `CountryId` int(11) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `Region` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `incentive_dump_nov` */

DROP TABLE IF EXISTS `incentive_dump_nov`;

CREATE TABLE `incentive_dump_nov` (
  `Station_id` int(11) DEFAULT NULL,
  `cour_id` int(11) DEFAULT NULL,
  `cour_name` varchar(200) DEFAULT NULL,
  `ShipmentType` varchar(50) DEFAULT NULL,
  `WeightSlab` varchar(50) DEFAULT NULL,
  `cn_number` varchar(50) DEFAULT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `ShipmentCategory` varchar(100) DEFAULT NULL,
  `client_id` int(11) DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `Total_Amount` decimal(18,2) DEFAULT NULL,
  `Total_Weight` decimal(18,3) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `ClientAcntOpen` datetime DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `CODE` varchar(10) DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(50) DEFAULT NULL,
  `RBIExclude` tinyint(4) DEFAULT NULL,
  `OldIncentive` decimal(18,4) DEFAULT NULL,
  `NewIncentive` decimal(18,4) DEFAULT NULL,
  `FinalIncentive` decimal(18,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `incentive_dump_quetta` */

DROP TABLE IF EXISTS `incentive_dump_quetta`;

CREATE TABLE `incentive_dump_quetta` (
  `Station_id` int(11) DEFAULT NULL,
  `cour_id` int(11) DEFAULT NULL,
  `cour_name` varchar(200) DEFAULT NULL,
  `ShipmentType` varchar(50) DEFAULT NULL,
  `WeightSlab` varchar(50) DEFAULT NULL,
  `cn_number` varchar(50) DEFAULT NULL,
  `shipment_type_id` int(11) DEFAULT NULL,
  `ShipmentCategory` varchar(100) DEFAULT NULL,
  `client_id` int(11) DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `Total_Amount` decimal(18,2) DEFAULT NULL,
  `Total_Weight` decimal(18,3) DEFAULT NULL,
  `RateID` int(11) DEFAULT NULL,
  `OldRateID` int(11) DEFAULT NULL,
  `ClientAcntOpen` datetime DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `CODE` varchar(10) DEFAULT NULL,
  `CodeType` int(11) DEFAULT NULL,
  `RBIClinetID` int(11) DEFAULT NULL,
  `Emp_No` varchar(50) DEFAULT NULL,
  `RBIExclude` tinyint(4) DEFAULT NULL,
  `OldIncentive` decimal(18,4) DEFAULT NULL,
  `NewIncentive` decimal(18,4) DEFAULT NULL,
  `FinalIncentive` decimal(18,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `temp_cn` */

DROP TABLE IF EXISTS `temp_cn`;

CREATE TABLE `temp_cn` (
  `cn` varchar(15) NOT NULL,
  KEY `cn` (`cn`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `tempemp` */

DROP TABLE IF EXISTS `tempemp`;

CREATE TABLE `tempemp` (
  `Emp_No` varchar(14) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/* Procedure structure for procedure `attendanceRecord` */

/*!50003 DROP PROCEDURE IF EXISTS  `attendanceRecord` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `attendanceRecord`(IN pZoneId VARCHAR(100),IN pCityId VARCHAR(100),IN pDeptId INT,IN pSubDeptId INT
,IN pEmpNo VARCHAR(100),IN pfromDate VARCHAR(20),IN ptoDate VARCHAR(20),IN VP INT,IN pUserID VARCHAR(50))
BEGIN
	
	
SET @daycount = (SELECT DAY(DATE(STR_TO_DATE(pfromDate, '%d/%m/%Y')))),@totaldays = (SELECT DAY(DATE(STR_TO_DATE(ptoDate, '%d/%m/%Y'))))
 
 ,@query = '';	

SET @query = CONCAT(@query,'SELECT Zone,City,EMP_NO,NAME,PDept,SubDept ');

WHILE @daycount <= @totaldays DO
    SET @query = CONCAT(@query,'
    ,CONCAT(IFNULL(MIN(',@daycount,'I),''''),(CASE WHEN ViaProcedure = 1 AND MIN(',@daycount,'I) IS NOT NULL THEN '' Mob'' WHEN ViaProcedure = 4 AND MIN(',@daycount,'I) IS NOT NULL THEN '' MACH'' ELSE '''' END)
    ,''|'',IFNULL(MAX(',@daycount,'O),''''),(CASE WHEN ViaProcedure = 1 AND MAX(',@daycount,'O) IS NOT NULL THEN '' Mob'' WHEN ViaProcedure = 4 AND MAX(',@daycount,'O) IS NOT NULL THEN '' MACH'' ELSE '''' END)) AS `',@daycount,'I/O` ');
   
    SET @daycount := @daycount + 1;
END WHILE;


   SET @query = CONCAT(@query,' FROM (SELECT  rz.`FullName` AS Zone, c.`FullName` AS City, p.`EMP_NO`,p.`NAME`,pd.PDName AS PDept,d.`FullName` AS SubDept  ,ma.ViaProcedure ');
   SET @daycount = 1;
   
   
  WHILE @daycount <= @totaldays DO
    SET @query = CONCAT(@query,'
,IF((DAY(DATE(ma.`CreationDate`))=',@daycount,') AND ma.`CheckType` = ''I'' ,TIME(ma.`CreationDate`),NULL) AS ',@daycount,'I
,IF((DAY(DATE(ma.`CreationDate`))=',@daycount,') AND ma.`CheckType` = ''O'' ,TIME(ma.`CreationDate`),NULL) AS ',@daycount,'O
    ');
   
    SET @daycount := @daycount + 1;
  END WHILE;

SET @query = CONCAT(@query,' FROM lcs_hr.`hr_employeepersonaldetail` p
LEFT JOIN lcs_hr.`hr_mobileappattendence` ma ON p.`EMP_NO` = ma.`EmpNo`
INNER JOIN `lcs_hr`.`hr_city` c ON c.`Code` = p.`P_CITY_CODE` 
INNER JOIN lcs_hr.`hr_regionalzones` rz ON rz.`Code` =c.`RZoneCode`
INNER JOIN lcs_hr.hr_employeedepartmentdetails ed ON p.EMP_NO = ed.Emp_No  AND ed.ToDate IS NULL
INNER JOIN lcs_hr.hr_subdepartment d ON ed.DeptCode = d.SDID
INNER JOIN lcs_hr.hr_parentdepartment pd ON pd.PDID = d.ParentID
WHERE  p.`LEFT_DATE` IS NULL AND DATE(ma.`CreationDate`) BETWEEN Date(str_to_date(''',pfromDate,''', ''%d/%m/%Y'')) AND Date(str_to_date(''',ptoDate,''', ''%d/%m/%Y'')) ');
IF(pZoneId <> '') THEN
SET @query = CONCAT(@query, ' AND rz.`Code` = ''',pZoneId,''' '  ); 
ELSE
SET @query  = CONCAT(@query , ' AND rz.`Code` IN ( SELECT  `CODE` AS ZID  FROM `hr_regionalzones` WHERE CODE IN 
(SELECT `RZoneCode` FROM `hr_city` WHERE CODE IN  (SELECT CODE FROM hr_city c
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=c.`Code`
WHERE ul.`userid` = ''',pUserID,''' ))) ' ); 
END IF;

IF(pCityId <> '') THEN
SET @query = CONCAT(@query, ' AND c.`Code` = ''',pCityId,''' '  ); 
ELSE
SET @query  = CONCAT(@query , ' AND c.`Code` IN ( SELECT `Code`  FROM hr_city c
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=c.`Code`
WHERE ul.`userid` = ''',pUserID,''') ' );
END IF;


IF(pDeptId <> 0) THEN
SET @query = CONCAT(@query, ' AND pd.`PDID` = ''',pDeptId,''' '  ); 
END IF;

IF(pSubDeptId <> 0) THEN
SET @query = CONCAT(@query, ' AND d.`SDID` = ''',pSubDeptId,''' '  ); 
END IF;

IF(pEmpNo <> '') THEN
SET @query = CONCAT(@query, ' AND ma.`EmpNo` = ''',pEmpNo,''' '  ); 
END IF;


IF(VP <> 0) THEN
SET @query = CONCAT(@query, ' AND ma.`ViaProcedure` = ',VP,' '  ); 
END IF;


SET @query = CONCAT(@query, ' ) AS xb GROUP BY EMP_NO UNION ');

SET @daycount = (SELECT DAY(DATE(STR_TO_DATE(pfromDate, '%d/%m/%Y')))),@totaldays = (SELECT DAY(DATE(STR_TO_DATE(ptoDate, '%d/%m/%Y'))));

SET @query = CONCAT(@query, ' SELECT DISTINCT * FROM ( SELECT rz.`FullName` AS  Zone,c.`FullName` AS City, p.`EMP_NO`,p.`NAME`,pd.PDName AS PDept,d.`FullName` AS SubDept   ');

WHILE @daycount <= @totaldays DO
    SET @query = CONCAT(@query,'
    ,''|'' AS `',@daycount,'I/O` ');
   
    SET @daycount := @daycount + 1;
END WHILE;

SET @query = CONCAT(@query, '
FROM lcs_hr.`hr_employeepersonaldetail` p
LEFT JOIN lcs_hr.`hr_mobileappattendence` ma ON p.`EMP_NO` = ma.`EmpNo`
INNER JOIN `lcs_hr`.`hr_city` c ON c.`Code` = p.`P_CITY_CODE` 
INNER JOIN lcs_hr.`hr_regionalzones` rz ON rz.`Code` =c.`RZoneCode`
INNER JOIN lcs_hr.hr_employeedepartmentdetails ed ON p.EMP_NO = ed.Emp_No  AND ed.ToDate IS NULL
INNER JOIN lcs_hr.hr_subdepartment d ON ed.DeptCode = d.SDID
INNER JOIN lcs_hr.hr_parentdepartment pd ON pd.PDID = d.ParentID
WHERE  p.`LEFT_DATE` IS NULL AND DATE(ma.`CreationDate`) NOT BETWEEN Date(str_to_date(''',pfromDate,''', ''%d/%m/%Y'')) AND Date(str_to_date(''',ptoDate,''', ''%d/%m/%Y''))');

IF(pZoneId <> '') THEN
SET @query = CONCAT(@query, ' AND rz.`Code` = ''',pZoneId,''' '  ); 
ELSE
SET @query  = CONCAT(@query , ' AND rz.`Code` IN ( SELECT  `CODE` AS ZID  FROM `hr_regionalzones` WHERE CODE IN 
(SELECT `RZoneCode` FROM `hr_city` WHERE CODE IN  (SELECT CODE FROM hr_city ct
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=ct.`Code`
WHERE ul.`userid` = ''',pUserID,''' ))) ' ); 
END IF;

IF(pCityId <> '') THEN
SET @query = CONCAT(@query, ' AND c.`Code` = ''',pCityId,''' '  ); 
ELSE
SET @query  = CONCAT(@query , ' AND c.`Code` IN ( SELECT `Code`  FROM hr_city ctt
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=ctt.`Code`
WHERE ul.`userid` = ''',pUserID,''') ' );
END IF;


IF(pDeptId <> 0) THEN
SET @query = CONCAT(@query, ' AND pd.`PDID` = ''',pDeptId,''' '  ); 
END IF;

IF(pSubDeptId <> 0) THEN
SET @query = CONCAT(@query, ' AND d.`SDID` = ''',pSubDeptId,''' '  ); 
END IF;

IF(pEmpNo <> '') THEN
SET @query = CONCAT(@query, ' AND ma.`EmpNo` = ''',pEmpNo,''' '  ); 
END IF;


IF(VP <> 0) THEN
SET @query = CONCAT(@query, ' AND ma.`ViaProcedure` = ',VP,' '  ); 
END IF;
 
 SET @query = CONCAT(@query,'
 
AND p.EMP_NO NOT IN (SELECT p2.`EMP_NO` AS ENO FROM lcs_hr.`hr_employeepersonaldetail` p2
LEFT JOIN lcs_hr.`hr_mobileappattendence` m2 ON p2.`EMP_NO` = m2.`EmpNo`
INNER JOIN `lcs_hr`.`hr_city` c2 ON c2.`Code` = p2.`P_CITY_CODE` 
INNER JOIN lcs_hr.`hr_regionalzones` rz2 ON rz2.`Code` =c2.`RZoneCode`
INNER JOIN lcs_hr.hr_employeedepartmentdetails ed2 ON p2.EMP_NO = ed2.Emp_No  AND ed2.ToDate IS NULL
INNER JOIN lcs_hr.hr_subdepartment d ON ed2.DeptCode = d.SDID
INNER JOIN lcs_hr.hr_parentdepartment pd ON pd.PDID = d.ParentID
WHERE  p2.`LEFT_DATE`  IS NULL AND DATE(m2.`CreationDate`)  BETWEEN Date(str_to_date(''',pfromDate,''', ''%d/%m/%Y'')) AND Date(str_to_date(''',ptoDate,''', ''%d/%m/%Y''))');

IF(pZoneId <> '') THEN
SET @query = CONCAT(@query, ' AND rz.`Code` = ''',pZoneId,''' '  ); 
ELSE
SET @query  = CONCAT(@query , ' AND rz2.`Code` IN ( SELECT  `CODE` AS ZID  FROM `hr_regionalzones` WHERE CODE IN 
(SELECT `RZoneCode` FROM `hr_city` WHERE CODE IN  (SELECT CODE FROM hr_city c
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=c.`Code`
WHERE ul.`userid` = ''',pUserID,''' ))) ' ); 
END IF;

IF(pCityId <> '') THEN
SET @query = CONCAT(@query, ' AND c.`Code` = ''',pCityId,''' '  ); 
ELSE
SET @query  = CONCAT(@query , ' AND c2.`Code` IN ( SELECT `Code`  FROM hr_city c
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=c.`Code`
WHERE ul.`userid` = ''',pUserID,''') ' );
END IF;


IF(pDeptId <> 0) THEN
SET @query = CONCAT(@query, ' AND pd.`PDID` = ''',pDeptId,''' '  ); 
END IF;

IF(pSubDeptId <> 0) THEN
SET @query = CONCAT(@query, ' AND d.`SDID` = ''',pSubDeptId,''' '  ); 
END IF;

IF(pEmpNo <> '') THEN
SET @query = CONCAT(@query, ' AND ma.`EmpNo` = ''',pEmpNo,''' '  ); 
END IF;


IF(VP <> 0) THEN
SET @query = CONCAT(@query, ' AND ma.`ViaProcedure` = ',VP,' '  ); 
END IF;
  SET @query = CONCAT(@query,'
 )  ) AS abc;');


 -- Select @query;
 PREPARE sql_query FROM @query;
 EXECUTE sql_query;

	END */$$
DELIMITER ;

/* Procedure structure for procedure `AuditChanges` */

/*!50003 DROP PROCEDURE IF EXISTS  `AuditChanges` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `AuditChanges`(IN TblName VARCHAR(250), IN Vals TEXT, IN OptType VARCHAR(1), IN TblPk VARCHAR(255), IN UserID VARCHAR(3))
BEGIN

 INSERT INTO audittrail (TableName, `Values`, DATE, OptType, TblPk, UserID, UserName)
    VALUES (TblName, Vals, NOW(), OptType, TblPk, UserID, GetUserNameWithLoc(UserID));

END */$$
DELIMITER ;

/* Procedure structure for procedure `currsorMulti` */

/*!50003 DROP PROCEDURE IF EXISTS  `currsorMulti` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `currsorMulti`()
BEGIN
	
	
DECLARE finished INTEGER DEFAULT 0;
DECLARE sCityID INT;
DECLARE sCityCode VARCHAR(100);

DECLARE dfinished INT; 
DECLARE dCityID INT;
DECLARE dCityCode VARCHAR(100);

DECLARE pID INT;
DECLARE sID INT;


DECLARE curCityData CURSOR FOR SELECT `CODE` FROM hr_city WHERE `CODE` NOT IN ('075',
'076',
'078',
'083',
'084',
'085',
'088',
'101',
'104',
'105',
'106',
'109',
'148',
'149',
'152',
'092'
);

DECLARE CONTINUE HANDLER FOR NOT FOUND SET finished = 1;

OPEN curCityData;

	getCity: LOOP
			FETCH curCityData INTO sCityCode;
			
			
			IF finished = 1 THEN 
				LEAVE getCity;
			END IF;
			
			SET dfinished=0;
			SET dCityID=0;
			SET dCityCode='';

			INNER_BLOCK: BEGIN		
			DECLARE curDestCityData CURSOR FOR SELECT s.parentID,s.SDID FROM hr_subdepartment s WHERE s.sdid IN (123,124);
			
			DECLARE CONTINUE HANDLER FOR NOT FOUND SET dfinished = 1;

			OPEN curDestCityData;
				getdCity: LOOP
				
				FETCH curDestCityData INTO pID,sID;
				IF dfinished = 1 THEN 
					LEAVE getdCity;
				END IF;
				INSERT INTO `hr_department_strength_rasikh`(CityID,  `DeptID` ,`SubDeptID`,`VALUE`,`UpdatedBy`,`Updated_Date`) VALUES(sCityCode,pID,sID,0,125,CURDATE());		
				END LOOP getdCity;
			CLOSE curDestCityData;

			END INNER_BLOCK;

			
			
	END LOOP getCity;
CLOSE curCityData;

	END */$$
DELIMITER ;

/* Procedure structure for procedure `DepreciationCheck` */

/*!50003 DROP PROCEDURE IF EXISTS  `DepreciationCheck` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `DepreciationCheck`(
_accountID VARCHAR(14)
)
BEGIN
DECLARE depreciationResult INT  DEFAULT -1;
DECLARE openingBalance DECIMAL DEFAULT 0;
DECLARE ledgerSummary DECIMAL DEFAULT 0;
DECLARE totalSum DECIMAL DEFAULT 0;
DECLARE depreciationAmount DECIMAL DEFAULT 0;
DECLARE rate DECIMAL DEFAULT 0;
SELECT 
    IFNULL(opBal.debit, 0) debit
INTO openingBalance FROM
    gl_openingbal opBal
WHERE
    opBal.glcode = _accountID;
SELECT 
    IFNULL(SUM(debit), 0) debit
INTO ledgerSummary FROM
    gl_ledger_det
WHERE
    VOUCHER_TYPE = 'DV'
        AND CONCAT(GLNATURE_OF_A_C,
            GLBROAD_CATEGORY,
            GLCONTROL_A_C,
            GLSUB_CONTROL_A_C,
            GLSUBSIDARY_A_C) = _accountID;
            
SELECT Amount INTO depreciationAmount FROM  gl_depreciation WHERE glcode=_accountID;
SELECT rate_yearly INTO rate FROM  gl_depreciation WHERE glcode=_accountID;
SET totalSum=  openingBalance+ledgerSummary +((Amount*(rate/100))/12);
 IF totalSum<depreciationAmount THEN SET depreciationResult = 1;
    ELSEIF totalSum=depreciationAmount  THEN SET depreciationResult = 2;
    ELSE SET depreciationResult = 3;
    END IF;
          
SELECT   depreciationResult;        
END */$$
DELIMITER ;

/* Procedure structure for procedure `Eval` */

/*!50003 DROP PROCEDURE IF EXISTS  `Eval` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `Eval`(IN q TEXT)
BEGIN
SET @s = q;
PREPARE stmt1 FROM @s;
EXECUTE stmt1;
DEALLOCATE PREPARE stmt1; 
END */$$
DELIMITER ;

/* Procedure structure for procedure `GetGriData` */

/*!50003 DROP PROCEDURE IF EXISTS  `GetGriData` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `GetGriData`(
 IN PageIndex INT ,
  IN PageSize INT ,
 OUT RecordCount INT,
 IN sqlQuery VARCHAR(1000),
 IN cond VARCHAR(1000),
 IN tableName VARCHAR(1000)
 )
BEGIN
CALL Eval(sqlQuery);
SET RecordCount=  FOUND_ROWS();
CALL Eval(CONCAT(sqlQuery,' limit ',PageIndex*PageSize ,' , ',PageSize));
END */$$
DELIMITER ;

/* Procedure structure for procedure `Hr_LeaveBulkUploading` */

/*!50003 DROP PROCEDURE IF EXISTS  `Hr_LeaveBulkUploading` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `Hr_LeaveBulkUploading`(
	IN _EmpNo int,
	IN _LeaveCode varchar(20), -- Casual Leave
	IN _RuleCode varchar(20), -- Full Day
	-- IN RequestDate DATETIME,
	IN _LeaveFromDate DATE,
	IN _LeaveToDate DATE,
	IN _Reason VARCHAR(50)
)
BEGIN
	
	SET @CasualTotalLeaves = 8;
	SET @AnnualTotalLeaves = 24;
	SET @GetLeaveCode = (SELECT CODE from lcs_hr.hr_leavestructure WHERE FullName = _LeaveCode);
	SET @GetRuleCode = (SELECT RuleCode from lcs_hr.hr_attendancerules WHERE LeaveName = _RuleCode);

	set @leaveCount = (select datediff(_LeaveToDate,_LeaveFromDate)+1);
	
	-- SELECT CONCAT((SELECT RuleCode FROM lcs_hr.hr_attendancerules WHERE LeaveName = _RuleCode)) AS res;
	
    -- Calculate annual remaining and total leaves
	set @AnnualRemaining = (SELECT 24-SUM(DATEDIFF(e.LeaveToDate, e.leaveFromDate)+1) 
	FROM hr_employeeleaverequest_ghulam e 
	WHERE e.Emp_No = _EmpNo
	AND e.LeaveCode = 1);
	
    -- Calculate casual remaining and total leaves
	set @CasualRemaining = (SELECT 8-SUM(DATEDIFF(e.LeaveToDate, e.leaveFromDate)+1) 
	FROM hr_employeeleaverequest_ghulam e 
	WHERE e.Emp_No = _EmpNo
	AND e.LeaveCode = 2);
          
IF(_LeaveCode = 'Casual Leaves') THEN
  -- SELECT concat(@CasualRemaining) as causal1;
    IF @CasualRemaining <= 0 and @leaveCount > @CasualRemaining THEN
        
        SELECT CONCAT('No Casual Leaves Remaining') AS res; 
        
	 ELSE
	 -- Insert casual leave
		INSERT INTO lcs_hr.hr_employeeleaverequest_ghulam 
        (ELReq_No, Emp_No, LeaveCode, RuleCode, RequestDate, LeaveFromDate, LeaveToDate, Reason, AppAuth_PersonName, STATUS, CreatedBy, Created_Date, UpdatedBy, Updated_Date) 
        
        SELECT 
	(SELECT LPAD(IFNULL(MAX(ELReq_No),0)+1, 6, '0') FROM lcs_hr.hr_employeeleaverequest_ghulam) ELReq_No, 
	 LPAD(_EmpNo, 14, '0') EmpNo, 
	 LPAD(@GetLeaveCode, 3, '0') LeaveCode, 
	 LPAD(@GetRuleCode, 6, '0') RuleCode, 
	 NOW() AS RequestDate, 
	 _LeavefromDate AS LeavefromDate, 
	 _LeavetoDate AS LeavetoDate, 
	 _Reason AS Reason,	 'AppAuth_PersonName_Value' AppAuth_PersonName, 
	 'Status_Value' STATUS, 
	 112 CreatedBy, 
	 NOW() Created_Date, 
	 112 UpdatedBy, 
	 NOW() Updated_Date;
         END IF;
END IF;
IF(_LeaveCode = 'Annual Leaves') THEN
-- SELECT CONCAT('Anual 1 ',LeaveCode ,' ', AnnualRemaining ,' ',AnnualTotalLeaves);
    IF @AnnualRemaining <= 0 AND @leaveCount > @AnnualRemaining THEN
	
        SELECT CONCAT('No Annual Leaves Remaining') as res;
        
	 ELSE
	 -- Insert annual leave
        INSERT INTO lcs_hr.hr_employeeleaverequest_ghulam  
        (ELReq_No, Emp_No, LeaveCode, RuleCode, RequestDate, LeaveFromDate, LeaveToDate, Reason, AppAuth_PersonName, STATUS, CreatedBy, Created_Date, UpdatedBy, Updated_Date) 
        SELECT 
	(SELECT LPAD(IFNULL(MAX(ELReq_No),0)+1, 6, '0') FROM lcs_hr.hr_employeeleaverequest_ghulam) ELReq_No, 
	 LPAD(_EmpNo, 14, '0') EmpNo, 
	 LPAD(@GetLeaveCode, 3, '0') LeaveCode, 
	 LPAD(@GetRuleCode, 6, '0') RuleCode, 
	 NOW() AS RequestDate, 
	 _LeavefromDate AS LeavefromDate, 
	 _LeavetoDate AS LeavetoDate, 
	 _Reason AS Reason,	 'AppAuth_PersonName_Value' AppAuth_PersonName, 
	 'Status_Value' STATUS, 
	 112 CreatedBy, 
	 NOW() Created_Date, 
	 112 UpdatedBy, 
	 NOW() Updated_Date;
   END IF;
END IF;
END */$$
DELIMITER ;

/* Procedure structure for procedure `killing` */

/*!50003 DROP PROCEDURE IF EXISTS  `killing` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `killing`()
BEGIN
DECLARE KilledIDs LONGTEXT;
SET KilledIDs = '';
SET @v_counter = 0;
SET @a = (SELECT CONCAT('KILL ', id, ';') AS id FROM INFORMATION_SCHEMA.PROCESSLIST WHERE command = 'Sleep' LIMIT 1 );
SET KilledIDs = CONCAT(KilledIDs, ' ', @a);

WHILE @a IS NOT NULL DO
	PREPARE sql_query FROM @a;
	EXECUTE sql_query;    
    SET @a = (SELECT CONCAT('KILL ', id, ';') AS id FROM INFORMATION_SCHEMA.PROCESSLIST WHERE command = 'Sleep' LIMIT 1 );	
    IF	@a IS NOT NULL THEN  
    
    SET @v_counter=@v_counter+1;
    END IF;
    IF	@a IS NULL THEN 
		
        SELECT @v_counter AS `Killed Sessions`; 
    END IF;
END WHILE;
END */$$
DELIMITER ;

/* Procedure structure for procedure `LogWriter` */

/*!50003 DROP PROCEDURE IF EXISTS  `LogWriter` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `LogWriter`(
LogDateTime DATETIME ,
_Source VARCHAR(45) ,
Message VARCHAR(1000) ,
TargetSite VARCHAR(500), 
StackTrace VARCHAR(5000), 
RequestURL VARCHAR(100) ,
UserAgent VARCHAR(100) ,
UserIP VARCHAR(20) ,
UserAuthentication VARCHAR(300) ,
UserName VARCHAR(50) ,
UserLocation VARCHAR(6)
)
BEGIN
DECLARE ErrorID MEDIUMINT(20);
SET ErrorID=GetErrorID();
INSERT INTO gl_errorlog
VALUES
(
ErrorID,
LogDateTime,
_Source,
Message,
TargetSite,
StackTrace,
RequestURL,
UserAgent,
UserIP,
UserAuthentication,
UserName,
UserLocation);
END */$$
DELIMITER ;

/* Procedure structure for procedure `proc_AttendanceDeletion` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_AttendanceDeletion` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `proc_AttendanceDeletion`()
BEGIN
  
  
  
  
  


  DELETE
    FROM t1 USING hr_employeeattendance t1, hr_employeeattendance_temp temp
  WHERE t1.emp_no = temp.emp_no
    AND t1.Year = temp.Year
    AND t1.Month = temp.Month
    AND t1.Day = temp.Day;
  TRUNCATE hr_employeeattendance_temp;


END */$$
DELIMITER ;

/* Procedure structure for procedure `proc_get_lcs_hr_employeepersonaldetail_sync` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_get_lcs_hr_employeepersonaldetail_sync` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `proc_get_lcs_hr_employeepersonaldetail_sync`(IN sys_date_From DATETIME,IN sys_date_To DATETIME)
BEGIN
                SELECT EMP_NO,APPOINT_DATE,LEFT_DATE,NAME,F_NAME,MARITAL_STATUS,GENDER,P_ADDRESS_1,P_ADDRESS_2,P_COUNTRY_CODE,
P_CITY_CODE,P_PHONE,T_ADDRESS_1,T_ADDRESS_2,T_CITY_CODE,T_COUNTRY_CODE,T_PHONE,CELL_CONTACT_1,CELL_CONTACT_2,EMERG_CONTACT_1,
EMERG_CONTACT_2,RELIGION,NATIONALITY,NIC_NO,BLOOD_GRP,NTN_NO,EOBI_NO,BIRTH_DATE,BIRTH_COUNTRY_CODE,BIRTH_CITY_CODE,
EMP_STATUS,MOTHER_TONGUE,MARRIAGE_DATE,RETIREMENT_DATE,EMAIL_ADD,MARK_OF_ID,PASSPORT_NO,PAYROLL_START_DATE,EMPLOYEE_TYPE,
Comments,CreatedBy,Created_Date,UpdatedBy,Updated_Date,photo,attandanceid,emp_glcode,dual_job_approve,generate_salary,
                emp_replace,Emp_WalletNumber,IsConfirmed,IsAllowWFH,JobTypeId,ThirdPartyID,IsExecutive
                FROM lcs_hr.hr_employeepersonaldetail
                WHERE Updated_Date BETWEEN sys_date_From AND sys_date_To;
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_BulkAtAdjustment` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_BulkAtAdjustment` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_BulkAtAdjustment`(IN pCityCode VARCHAR(3),IN pYear VARCHAR(4),IN pMonth VARCHAR(2),IN pEmpNo VARCHAR(14))
BEGIN

DELETE FROM hr_employeeattandenceadjust WHERE YEAR = pYear AND MONTH = pMonth AND adjustmentType = 'A' AND emp_no IN (SELECT DISTINCT emp_no FROM hr_employeepersonaldetail WHERE P_CITY_CODE = pCityCode AND LEFT_DATE IS NULL) AND emp_no = pEmpNo;

INSERT INTO hr_employeeattandenceadjust
SELECT xc.emp_no, ddt AS adjusmentdate, 'A' AS adjustmentType, pYear AS YEAR, pMonth AS MONTH , CONCAT('Bulk Adjustment ',pMonth,'-',pYear) AS reason, 
'034' AS createdby, NOW() AS createddate, '034' AS updatedby, NOW() AS updateddate
FROM 
(
	SELECT emp_no, APPOINT_DATE, ddt FROM 
    (
		SELECT emp_no, APPOINT_DATE, 1 AS aa FROM hr_employeepersonaldetail WHERE left_date IS NULL AND P_CITY_CODE = pCityCode AND emp_no = pEmpNo
	) AS xb
    INNER JOIN 
    (
		SELECT a, ddt FROM(
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-01'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-01')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-01')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-02'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-02')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-02')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-03'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-03')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-03')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-04'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-04')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-04')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-05'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-05')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-05')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-06'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-06')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-06')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-07'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-07')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-07')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-08'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-08')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-08')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-09'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-09')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-09')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-10'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-10')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-10')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-11'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-11')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-11')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-12'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-12')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-12')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-13'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-13')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-13')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-14'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-14')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-14')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-15'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-15')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-15')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-16'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-16')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-16')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-17'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-17')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-17')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-18'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-18')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-18')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-19'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-19')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-19')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-20'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-20')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-20')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-21'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-21')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-21')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-22'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-22')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-22')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-23'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-23')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-23')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-24'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-24')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-24')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-25'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-25')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-25')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-26'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-26')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-26')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-27'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-27')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-27')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-28'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-28')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-28')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-29'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-29')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-29')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-30'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-30')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-30')) AS ddt UNION 
			SELECT 1 AS a, DAYOFWEEK(DATE(CONCAT(pYear,'-',pMonth,'-31'))) AS b, (SELECT 1 FROM hr_gazetted_holidays WHERE YEAR = pYear AND MONTH = pMonth AND DATE(CONCAT(pYear,'-',pMonth,'-31')) BETWEEN fromdate AND todate) AS c, DATE(CONCAT(pYear,'-',pMonth,'-31')) AS ddt
        ) AS xd WHERE b <> 1 AND c IS NULL
	) AS xbb ON xb.aa = xbb.a AND xbb.ddt IS NOT NULL WHERE ddt >= APPOINT_DATE
) AS xc 
LEFT JOIN 
(
	SELECT DISTINCT emp_no, DATE(CONCAT(YEAR,'-',MONTH,'-',DAY)) AS dt FROM hr_employeeattendance WHERE MONTH=pMonth AND YEAR=pYear
) ax ON ax.emp_no = xc.emp_no AND xc.ddt = ax.dt 
WHERE ax.dt IS NULL;

END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_BulkRAAdjustment` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_BulkRAAdjustment` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_BulkRAAdjustment`(IN pCityCode VARCHAR(3),IN pYear VARCHAR(4),IN pMonth VARCHAR(2))
BEGIN

DELETE FROM hr_employeeattandenceadjust WHERE YEAR = pYear AND MONTH = pMonth AND adjustmentType = 'RA' AND emp_no IN (SELECT DISTINCT emp_no FROM hr_employeepersonaldetail WHERE P_CITY_CODE = pCityCode AND LEFT_DATE IS NULL);

INSERT INTO hr_employeeattandenceadjust
(SELECT DISTINCT bv.emp_no, DATE(CONCAT(bv.year,'-',bv.month,'-',bv.day)) AS adjustmentDate, 'RA' AS adjustmentType, bv.year, bv.month, 'Bulk Adjustment' AS reason, '034' AS CreatedBy, NOW() AS Created_date, '034' AS UpdatedBy, NOW() AS Updated_date  
 FROM (
SELECT xbb.*, NAME, Begin_IN, Start_Time, Grace_Time_IN, End_IN, Begin_OUT, End_Time, Grace_Time_OUT, End_OUT  
,CASE WHEN (xbb.In_Time > CAST(CONCAT(YEAR,'-',MONTH,'-',DAY, ' ', End_IN) AS DATETIME) || xbb.In_Time IS NULL) THEN 'RA' ELSE 'A' END AS STATUS
FROM (SELECT emp_no, MAX(In_Time) AS In_Time, MAX(Out_Time) AS Out_Time, YEAR, MONTH, DAY FROM (SELECT emp_no, CHECKTIME AS In_Time, NULL AS Out_Time, YEAR, MONTH, DAY FROM hr_employeeattendance WHERE YEAR = pYear AND MONTH = pMonth AND CHECKTYPE = 'I' UNION SELECT emp_no, NULL AS In_Time, CHECKTIME AS Out_Time, YEAR, MONTH, DAY FROM hr_employeeattendance WHERE YEAR = pYear AND MONTH = pMonth AND CHECKTYPE = 'O') AS sdd GROUP BY emp_no, YEAR, MONTH, DAY) AS xbb INNER JOIN hr_employeeshifttimings est ON est.Emp_No = xbb.emp_no AND est.ToDate IS NULL INNER JOIN hr_shiftdetails sd ON est.ShiftCode = sd.Code) AS bv 
INNER JOIN hr_employeepersonaldetail emp ON emp.EMP_NO = bv.emp_no
WHERE bv.status = 'RA' AND P_CITY_CODE = pCityCode AND LEFT_DATE IS NULL);

END */$$
DELIMITER ;

/* Procedure structure for procedure `SP_CHECKLEAVESTATUS` */

/*!50003 DROP PROCEDURE IF EXISTS  `SP_CHECKLEAVESTATUS` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `SP_CHECKLEAVESTATUS`(IN pEMP_NO VARCHAR(20),IN pNIC_NO VARCHAR(20))
BEGIN

SELECT DISTINCT epd.EMP_NO,TRIM(epd.`NIC_NO`) NIC_NO,epd.`NAME`, epd.`APPOINT_DATE`
,IF(DATE(epd.`APPOINT_DATE`) >  DATE(STR_TO_DATE(CONCAT(MONTH(epd.`APPOINT_DATE`),'/15/',YEAR(epd.`APPOINT_DATE`)), '%m/%d/%Y')),DATE_ADD(epd.`APPOINT_DATE`,INTERVAL 1 MONTH),  epd.`APPOINT_DATE`)  AS NEWAPDATE 
,IF(epd.LEFT_DATE IS NOT NULL OR epd.EMP_STATUS = 'I','Left','Working') OnJobStatus
,epd.LEFT_DATE,epd.EMP_STATUS,epd.Isconfirmed
,TIMESTAMPDIFF(MONTH,  IF(DATE(epd.`APPOINT_DATE`) >  DATE(CONCAT(YEAR(epd.`APPOINT_DATE`),'-',MONTH(epd.`APPOINT_DATE`),'-15')),DATE_ADD(epd.`APPOINT_DATE`,INTERVAL 1 MONTH),  epd.`APPOINT_DATE`), CURDATE()) APP_MON_DIFF
,(SELECT `GetGrossSalary`(epd.EMP_NO)) AS currSalary
,Annualqouta.AnnualQoutaMonth
,Annualqouta.AnnualQoutaRemaining 
,Casualqouta.CasualQoutaMonth
,Casualqouta.CasualQoutaRemaining

,CASE 
WHEN Annualqouta.EMP_NO IS NOT NULL OR Casualqouta.EMP_NO IS NOT NULL
THEN 'Y'
ELSE 'N'
END  IsSelectJobLeaveSetting  


FROM 
 
 hr_employeepersonaldetail epd

 
 
 LEFT JOIN  
 (


SELECT emply.EMP_NO
 ,emply.NEWAPDATE
 ,TIMESTAMPDIFF(MONTH, emply.NEWAPDATE, CURDATE()) MONTHDIFF
,IF(emply.`IsConfirmed`=1   ,ls.Total_Leaves,(ls.Total_Leaves/12) *
 TIMESTAMPDIFF(MONTH, emply.NEWAPDATE, CURDATE()) ) AnnualQoutaMonth
,IF(emply.`IsConfirmed`=1 ,(ls.Total_Leaves - 
IFNULL(SUM(DATEDIFF(DATE(elr.LeaveToDate),DATE(elr.LeaveFromDate)) + 1),0)),((ls.Total_Leaves/12) * 
TIMESTAMPDIFF(MONTH, emply.NEWAPDATE, CURDATE())) - IFNULL(SUM(IF(DATE(elr.LeaveToDate) = 
DATE(elr.LeaveFromDate),1,DATEDIFF(DATE(elr.LeaveToDate),DATE(elr.LeaveFromDate)))),0)) AnnualQoutaRemaining
FROM `hr_employeeleaverequest` elr
INNER JOIN hr_leavestructure ls ON elr.LeaveCode=ls.Code
INNER JOIN (

SELECT e.`EMP_NO`,e.`APPOINT_DATE`,e.`IsConfirmed` 
,IF(DATE(e.`APPOINT_DATE`) >  DATE(CONCAT(YEAR(e.`APPOINT_DATE`),'-',MONTH(e.`APPOINT_DATE`),'-15'))
,DATE_ADD(e.`APPOINT_DATE`,INTERVAL 1 MONTH), e.`APPOINT_DATE`)  AS NEWAPDATE

FROM hr_employeepersonaldetail e WHERE EMP_NO = pEMP_NO

) emply ON emply.EMP_NO=elr.EMP_NO
WHERE elr.LeaveCode = '001'  
AND ((emply.`IsConfirmed`=1 ) OR (TIMESTAMPDIFF(MONTH, emply.NEWAPDATE, CURDATE()) > 3 ))

AND  CASE WHEN MONTH(NOW()) >= 7  THEN LeaveFromDate BETWEEN  DATE(CONCAT(YEAR(NOW()),'-07','-01')) AND DATE(CONCAT((YEAR(NOW()) + 1),'-06','-30')) ELSE LeaveFromDate BETWEEN DATE(CONCAT((YEAR(NOW())- 1),'-07','-01')) AND DATE(CONCAT(YEAR(NOW()),'-06','-30')) END
AND  CASE WHEN MONTH(NOW()) >= 7  THEN LeaveToDate   BETWEEN  DATE(CONCAT(YEAR(NOW()),'-07','-01')) AND DATE(CONCAT((YEAR(NOW()) + 1),'-06','-30')) ELSE LeaveToDate   BETWEEN DATE(CONCAT((YEAR(NOW())- 1),'-07','-01')) AND DATE(CONCAT(YEAR(NOW()),'-06','-30')) END




) AS Annualqouta ON Annualqouta.EMP_NO=epd.EMP_NO



 LEFT JOIN  
 (
 
 SELECT emply.EMP_NO,emply.NEWAPDATE,TIMESTAMPDIFF(MONTH, emply.NEWAPDATE, CURDATE()) MONTHDIFF
,ls.Total_Leaves CasualQoutaMonth
,(ls.Total_Leaves - IFNULL(SUM(DATEDIFF(DATE(elr.LeaveToDate),DATE(elr.LeaveFromDate)) + 1),0)) CasualQoutaRemaining

FROM `hr_employeeleaverequest` elr
INNER JOIN hr_leavestructure ls ON elr.LeaveCode=ls.Code
INNER JOIN (

SELECT e.`EMP_NO`,e.`APPOINT_DATE`,e.`IsConfirmed` 
,IF(DATE(e.`APPOINT_DATE`) >  DATE(STR_TO_DATE(CONCAT(MONTH(e.`APPOINT_DATE`),'/15/',YEAR(e.`APPOINT_DATE`)), '%m/%d/%Y'))
,DATE_ADD(e.`APPOINT_DATE`,INTERVAL 1 MONTH),  e.`APPOINT_DATE`)  AS NEWAPDATE

FROM hr_employeepersonaldetail e WHERE EMP_NO = '00000000007842'

) emply ON emply.EMP_NO=elr.EMP_NO

WHERE elr.LeaveCode = '002' 

AND ((emply.`IsConfirmed`=1) OR (TIMESTAMPDIFF(MONTH, emply.NEWAPDATE, CURDATE()) > 3 ))
AND  CASE WHEN MONTH(NOW()) >= 7  THEN LeaveFromDate BETWEEN  DATE(CONCAT(YEAR(NOW()),'-07','-01')) AND DATE(CONCAT((YEAR(NOW()) + 1),'-06','-30')) ELSE LeaveFromDate BETWEEN DATE(CONCAT((YEAR(NOW())- 1),'-07','-01')) AND DATE(CONCAT(YEAR(NOW()),'-06','-30')) END
AND  CASE WHEN MONTH(NOW()) >= 7  THEN LeaveToDate   BETWEEN  DATE(CONCAT(YEAR(NOW()),'-07','-01')) AND DATE(CONCAT((YEAR(NOW()) + 1),'-06','-30')) ELSE LeaveToDate   BETWEEN DATE(CONCAT((YEAR(NOW())- 1),'-07','-01')) AND DATE(CONCAT(YEAR(NOW()),'-06','-30')) END



) AS Casualqouta ON Casualqouta.EMP_NO=epd.EMP_NO
WHERE epd.NIC_NO IS NOT NULL AND TRIM(epd.NIC_NO) <> ''
AND TRIM(epd.NIC_NO)=TRIM(pNIC_NO)
ORDER BY epd.NIC_NO;





	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_GetCodConsignmentDetailWithCom` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_GetCodConsignmentDetailWithCom` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_GetCodConsignmentDetailWithCom`(pYear INT,pMonth INT,stations VARCHAR(1000),hrCity VARCHAR(3),
fromdate VARCHAR(10) , todate VARCHAR(10)
)
BEGIN
SET @year = pYear, @month = pMonth, @stations = stations, @hrCity=hrCity,@fromdate=fromdate , @todate=todate;

DROP TEMPORARY TABLE IF EXISTS Temp_Comm;
CREATE TEMPORARY TABLE Temp_Comm
AS
WITH xb (Cn_Number, Arivl_Dest, Cour_id, Diff) AS 
(SELECT c.Cn_Number, c.Arivl_Dest, c.Cour_id,CASE WHEN c.DateDif > 1 THEN
IF(
(SELECT lcs_hr.count_Holiday(DATE(IF(c.IsPrepaid = 1,c.Cour_date,c.Delivery_date)),DATE_SUB(DATE(IF(c.IsPrepaid = 1,c.Delivery_date,c.Cr_Entry_Date))  , INTERVAL 1 DAY) ,0,1)) > 0
,c.DateDif - (SELECT lcs_hr.count_Holiday(DATE(IF(c.IsPrepaid = 1,c.Cour_date,c.Delivery_date)),DATE_SUB(DATE(IF(c.IsPrepaid = 1,c.Delivery_date,c.Cr_Entry_Date))  , INTERVAL 1 DAY) ,0,1)),

IF(

(SELECT lcs_hr.count_Holiday(DATE(IF(c.IsPrepaid = 1,c.Cour_date,c.Delivery_date)),DATE_SUB(DATE(IF(c.IsPrepaid = 1,c.Delivery_date,c.Cr_Entry_Date))  , INTERVAL 1 DAY) ,0,2)) > 0
,c.DateDif - (SELECT lcs_hr.count_Holiday(DATE(IF(c.IsPrepaid = 1,c.Cour_date,c.Delivery_date)),DATE_SUB(DATE(IF(c.IsPrepaid = 1,c.Delivery_date,c.Cr_Entry_Date))  , INTERVAL 1 DAY) ,0,2)),


IF((SELECT lcs_hr.count_Holiday(DATE(IF(c.IsPrepaid = 1,c.Cour_date,c.Delivery_date)),DATE_SUB(DATE(IF(c.IsPrepaid = 1,c.Delivery_date,c.Cr_Entry_Date))  , INTERVAL 1 DAY) ,6,0)) > 0
,c.DateDif - (SELECT lcs_hr.count_Holiday(DATE(IF(c.IsPrepaid = 1,c.Cour_date,c.Delivery_date)),DATE_SUB(DATE(IF(c.IsPrepaid = 1,c.Delivery_date,c.Cr_Entry_Date))  , INTERVAL 1 DAY) ,6,0))
,IF((SELECT lcs_hr.count_Holiday(DATE(IF(c.IsPrepaid = 1,c.Cour_date,c.Delivery_date)),DATE_SUB(DATE(IF(c.IsPrepaid = 1,c.Delivery_date,c.Cr_Entry_Date))  , INTERVAL 1 DAY) ,5,0)) > 0 AND c.cr_mode = 'B'
,c.DateDif - (SELECT lcs_hr.count_Holiday(DATE(IF(c.IsPrepaid = 1,c.Cour_date,c.Delivery_date)),DATE_SUB(DATE(IF(c.IsPrepaid = 1,c.Delivery_date,c.Cr_Entry_Date))  , INTERVAL 1 DAY) ,5,0))
,c.DateDif))))
ELSE
c.DateDif
END AS Diff
FROM hr_cod_consignments c
WHERE c.Cyear = @year AND c.CMonth = @month AND FIND_IN_SET( c.Arivl_Dest ,@stations)
AND (c.Cr_Entry_Date IS NOT NULL OR c.isprepaid = 1) AND c.Remarks IS NULL),

Dvtab(dvcount,cour_id)AS(SELECT COUNT(cd.CN_Number)dvcount,cd.Cour_id FROM hr_cod_consignments cd
WHERE FIND_IN_SET( cd.Arivl_Dest ,@stations) AND cd.COUR_DATE BETWEEN @fromdate AND @todate AND cd.Remarks IS NULL 
AND cd.CN_STATUS = 'DV' GROUP BY cd.Cour_id),

TotalTab(tcount,cour_id,RT_Packet)AS(SELECT (cd.AC+cd.PN+cd.RN+cd.NR+cd.IT+cd.DW+cd.DR+cd.DS+cd.DV)tcount,cd.CourierID AS Cour_id,cd.RT_Packet FROM cod_returnshipments cd
WHERE FIND_IN_SET( cd.Arvl_Dest ,@stations)   AND  cd.Month = MONTH(@todate) AND cd.year = YEAR(@todate)
GROUP BY cd.CourierID)


SELECT InnerTbl.*,CASE WHEN (SELECT ((SELECT dvcount FROM dvtab cd WHERE 
 cd.COUR_ID =  InnerTbl.Cour_id) / (SELECT (tcount - RT_Packet )
FROM totaltab cd
WHERE cd.COUR_ID =  InnerTbl.Cour_id)) * 100 AS DeliveryPercent) >= (IF ((@hrCity ='001' OR @hrCity = '002' OR @hrCity = '003' OR @hrCity = '080'),85,80) )
THEN (CODAmt/100) * 20 
ELSE 0 END AS Bonus

,CASE WHEN (SELECT ((SELECT dvcount FROM dvtab cd WHERE 
 cd.COUR_ID =  InnerTbl.Cour_id) / (SELECT (tcount - RT_Packet)

FROM totaltab cd
WHERE cd.COUR_ID =  InnerTbl.Cour_id)) * 100 AS DeliveryPercent) < (IF ((@hrCity ='001' OR @hrCity = '002' OR @hrCity = '003' OR @hrCity = '080'),85,80) )
THEN (CODAmt/100) * 20 
ELSE 0 END AS Deduction

FROM (
SELECT  
 xb.CN_Number
,@year AS YEAR
,@month AS MONTH
,xb.Cour_id
,xb.Arivl_Dest,0 AS CODAmt 
FROM  xb  
WHERE xb.Diff <= 1 --  AND xb.Cour_id = '14183'
GROUP BY xb.Cour_id , xb.CN_Number
 ) innerTbl;

DROP TEMPORARY TABLE IF EXISTS Temp_Comm1;
CREATE TEMPORARY TABLE Temp_Comm1 
AS
SELECT  YEAR,MONTH,cour_id,Arivl_Dest,COUNT(*) AS shipcount,CASE WHEN COUNT(CN_Number) <= 500 THEN  10 
WHEN COUNT(CN_Number) > 500 AND COUNT(CN_Number) <= 750 THEN  15
WHEN COUNT(CN_Number) > 750   THEN  20
ELSE 0 END AS CODAmt  FROM temp_comm
GROUP BY cour_id;
 
DROP TEMPORARY TABLE IF EXISTS Temp_Comm2;
CREATE TEMPORARY TABLE Temp_Comm2 
AS
SELECT c.year,c.month,d.cour_id,c.Arivl_Dest,d.cn_number,c.CODAmt
FROM Temp_Comm1 c INNER JOIN temp_comm d
ON c.cour_id=d.cour_id AND c.year=d.year AND c.month=d.month AND c.Arivl_Dest=d.Arivl_Dest;

UPDATE hr_cod_consignments c 
INNER JOIN Temp_Comm2 t ON c.Cyear=t.year AND c.CMonth=t.month AND c.CN_Number=t.CN_Number AND c.Cour_id=t.Cour_id AND c.Arivl_Dest=t.Arivl_Dest
SET c.ComAmnt=t.CODAmt;
 
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_getcommissiondatatwomonths` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_getcommissiondatatwomonths` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_getcommissiondatatwomonths`(
IN pFirstmonth VARCHAR(50),
IN pSecMonth VARCHAR(50),
IN pzone VARCHAR(50),
IN pcity VARCHAR(50),
IN Pdept INT,
IN Sdept INT,
IN pUserID VARCHAR(50),
IN pIsExecutive INT)
BEGIN
SET @query = CONCAT('
SELECT *, IF((CurrentMonth - PreviousMonth) < 5000,(CurrentMonth - PreviousMonth),0)  AS `Friction<5000`,
IF((CurrentMonth - PreviousMonth) > 5000,(CurrentMonth - PreviousMonth),0)  AS `Friction>5000`,
'''' AS Remarks FROM (
SELECT z.`FullName` AS Zone, c.`FullName` AS City, p.`EMP_NO`,p.`NAME` ,pd.`PDName` AS P_Dept ,d.FullName AS Sub_Department
,Cour_id
,IFNULL(SUM(CommAmountMonth1),0) AS PreviousMonth
,IFNULL(SUM(CommAmountMonth2),0) AS CurrentMonth
FROM `lcs_hr`.`hr_employeepersonaldetail` p
LEFT JOIN lcs_hr.hr_employeedepartmentdetails ed ON p.EMP_NO = ed.Emp_No AND ed.ToDate IS NULL
 LEFT JOIN lcs_hr.`hr_subdepartment` d ON ed.DeptCode = d.SDID
 INNER JOIN lcs_hr.`hr_parentdepartment` pd ON pd.`PDID` = d.`ParentID`
INNER JOIN `hr_city` c ON c.`Code` = p.`P_CITY_CODE`  
INNER JOIN lcs_hr.`hr_regionalzones` z ON z.`Code`  = c.`RZoneCode`
INNER JOIN (SELECT
  `tbl`.`Emp_no`     AS `Emp_no`,
  `tbl`.`Commyear`   AS `Commyear`,
  `tbl`.`CommMonth`  AS `CommMonth`,
  `tbl`.`CityId`     AS `CityId`,
  `tbl`.`CommAmountMonth1` ,
  `tbl`.`CommAmountMonth2` ,
  `tbl`.`Cour_id`    AS `Cour_id`
FROM (SELECT
        `sd`.`emp_no`       AS `Emp_no`,
        `sd`.`Year`         AS `Commyear`,
        `sd`.`Month`        AS `CommMonth`,
        `sd`.`citycode`     AS `CityId`,
        
 IFNULL(IF(CONCAT(`sd`.`Year`,''-'', `sd`.`Month`,''-'',''01'') = ''',pFirstmonth,''',     
 IFNULL((SUM((((((((((((((((((((((((((`sd`.`DOM_CREDIT` + `sd`.`LOCAL_CREDIT`) + `sd`.`LOCAL_DLD`) + `sd`.`DomesticDelivery`) + `sd`.`INTL_CREDIT`) + `sd`.`COD`) + `sd`.`OVERNIGHT`) + `sd`.`YB1KG`) + `sd`.`YB2KG`) + `sd`.`YB5KG`) + `sd`.`YB10KG`) + `sd`.`YB15KG`) + `sd`.`YB25KG`) + `sd`.`FLAYER`) + `sd`.`DETAIN`) + `sd`.`OVERLAND`) + `sd`.`PREPAID`) + `sd`.`LOVELINE`) + `sd`.`INTL_CASH`) + `sd`.`OLE_Credit_Booking`) + `sd`.`OLE_Dispatch_Proper`) + `sd`.`OLE_Transit_Dispatch`) + `sd`.`OLE_Delivery_OPS`) + `sd`.`OLE_Delivery`) + `sd`.`MOFA_OTO`) + `sd`.`MOFA_OTD`+`sd`.Rms_Cod_Booking + (`sd`.`CEB_UpTo_2Kg` + `sd`.`CEB_Above_2Kg` + `sd`.`Cor_Economy_Booking`+`sd`.`Cor_Ole_Booking` + `sd`.`CASH_EXP_BKG_UpTo_2Kg` + `sd`.`CASH_EXP_BKG_Above_2Kg` + `sd`.`CASH_Leop_BOX_Above_2Kg` + `sd`.`CASH_Economy_Booking` + `sd`.`CASH_OLE_Booking` ) )) + (SELECT IFNULL(SUM(`lcs_hr`.`hr_empcommadjdtl`.`Amount`),0) FROM `lcs_hr`.`hr_empcommadjdtl` WHERE ((`lcs_hr`.`hr_empcommadjdtl`.`Year` = `sd`.`Year`) AND (`lcs_hr`.`hr_empcommadjdtl`.`Month` = `sd`.`Month`) AND (`lcs_hr`.`hr_empcommadjdtl`.`Emp_No` = `sd`.`emp_no`)))),0 ),0.00),0.00) AS `CommAmountMonth1`,
 
 IFNULL(IF(CONCAT(`sd`.`Year`,''-'', `sd`.`Month`,''-'',''01'') = ''',pSecMonth,''',     
 IFNULL((SUM((((((((((((((((((((((((((`sd`.`DOM_CREDIT` + `sd`.`LOCAL_CREDIT`) + `sd`.`LOCAL_DLD`) + `sd`.`DomesticDelivery`) + `sd`.`INTL_CREDIT`) + `sd`.`COD`) + `sd`.`OVERNIGHT`) + `sd`.`YB1KG`) + `sd`.`YB2KG`) + `sd`.`YB5KG`) + `sd`.`YB10KG`) + `sd`.`YB15KG`) + `sd`.`YB25KG`) + `sd`.`FLAYER`) + `sd`.`DETAIN`) + `sd`.`OVERLAND`) + `sd`.`PREPAID`) + `sd`.`LOVELINE`) + `sd`.`INTL_CASH`) + `sd`.`OLE_Credit_Booking`) + `sd`.`OLE_Dispatch_Proper`) + `sd`.`OLE_Transit_Dispatch`) + `sd`.`OLE_Delivery_OPS`) + `sd`.`OLE_Delivery`) + `sd`.`MOFA_OTO`) + `sd`.`MOFA_OTD`+`sd`.Rms_Cod_Booking + (`sd`.`CEB_UpTo_2Kg` + `sd`.`CEB_Above_2Kg` + `sd`.`Cor_Economy_Booking`+`sd`.`Cor_Ole_Booking` + `sd`.`CASH_EXP_BKG_UpTo_2Kg` + `sd`.`CASH_EXP_BKG_Above_2Kg` + `sd`.`CASH_Leop_BOX_Above_2Kg` + `sd`.`CASH_Economy_Booking` + `sd`.`CASH_OLE_Booking` ) )) + (SELECT IFNULL(SUM(`lcs_hr`.`hr_empcommadjdtl`.`Amount`),0) FROM `lcs_hr`.`hr_empcommadjdtl` WHERE ((`lcs_hr`.`hr_empcommadjdtl`.`Year` = `sd`.`Year`) AND (`lcs_hr`.`hr_empcommadjdtl`.`Month` = `sd`.`Month`) AND (`lcs_hr`.`hr_empcommadjdtl`.`Emp_No` = `sd`.`emp_no`)))),0 ),0.00),0.00) AS `CommAmountMonth2`,       
GROUP_CONCAT(`sd`.`Cour_id` SEPARATOR '','') AS `Cour_id`
FROM `lcs_hr`.`hr_commissionprocess` `sd`
WHERE  (sd.`Year` = YEAR(''',pFirstmonth,''') AND sd.Month = MONTH(''',pFirstmonth,''')) 
 OR (sd.`Year` =YEAR(''',pSecMonth,''') AND sd.Month = MONTH(''',pSecMonth,'''))
GROUP BY `sd`.`emp_no`,`sd`.`Month`,`sd`.`Year`) `tbl`
) AS ad ON ad.Emp_no = p.`EMP_NO` AND p.`IsExecutive` = ',pIsExecutive,'  ');

IF(pzone <>'') THEN
SET @query = CONCAT(@query, ' AND z.`Code`  = ''',pzone,''' '  ); 
ELSE
SET @query  = CONCAT(@query , ' AND z.`Code` IN ( SELECT  `CODE` AS ZID  FROM `hr_regionalzones` WHERE CODE IN 
(SELECT `RZoneCode` FROM `hr_city` WHERE CODE IN  (SELECT CODE FROM hr_city c
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=c.`Code`
WHERE ul.`userid` = ''',pUserID,''' ))) ' ); 
END IF;
IF(pcity <>'') THEN
SET @query = CONCAT(@query, ' AND c.`Code`  = ''',pcity,''' '  ); 
ELSE
SET @query  = CONCAT(@query , ' AND c.`Code` IN ( SELECT `Code`  FROM hr_city c
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=c.`Code`
WHERE ul.`userid` = ''',pUserID,''')' );
END IF;
IF(Pdept <> 0)THEN
SET @query = CONCAT(@query, ' AND pd.`PDID` = ',Pdept,''  );
END IF;
IF(Sdept <> 0) THEN
SET @query = CONCAT(@query, ' AND d.SDID  = ',Sdept,''  ); 
END IF;
SET @query = CONCAT(@query, ' GROUP BY  p.`EMP_NO`) AS xb WHERE (xb.CurrentMonth  || xb.PreviousMonth <> 0) ') ;

 
 
 PREPARE sql_query FROM @query;
 EXECUTE sql_query;
END */$$
DELIMITER ;

/* Procedure structure for procedure `SP_GetCommissionForOddo` */

/*!50003 DROP PROCEDURE IF EXISTS  `SP_GetCommissionForOddo` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `SP_GetCommissionForOddo`(in PMonth int , in Pyear int , in CityID varchar(3))
BEGIN

SET @month=PMonth,@year=Pyear;

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'Domestic Credit' AS commission_name,
c.DOM_CREDIT AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.DOM_CREDIT <> 0  AND c.Month=@month AND c.Year=@year and c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'Local Credit' AS commission_name,
c.LOCAL_CREDIT AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.LOCAL_CREDIT <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'Local Delivery' AS commission_name,
c.LOCAL_DLD AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.LOCAL_DLD <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'Domestic Delivery' AS commission_name,
c.DomesticDelivery AS amount,
c.Month AS 'month',
c.Year  AS 'year'
 FROM lcs_hr.hr_commissionprocess c WHERE c.DomesticDelivery <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID


UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'International Credit' AS commission_name,
c.INTL_CREDIT AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.INTL_CREDIT <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'COD' AS commission_name,
c.COD AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.COD <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'Overnight' AS commission_name,
c.OVERNIGHT AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.OVERNIGHT <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'YB 1KG' AS commission_name,
c.YB1KG AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.YB1KG <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID


UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'YB 1KG' AS commission_name,
c.YB1KG AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.YB1KG <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'YB 2KG' AS commission_name,
c.YB2KG AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.YB2KG <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'YB 5KG' AS commission_name,
c.YB5KG AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.YB5KG <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'YB 10KG' AS commission_name,
c.YB10KG AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.YB10KG <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID


UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'YB 15KG' AS commission_name,
c.YB15KG AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.YB15KG <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'YB 25KG' AS commission_name,
c.YB25KG AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.YB25KG <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'FLAYER' AS commission_name,
c.FLAYER AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.FLAYER <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'DETAIN' AS commission_name,
c.DETAIN AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.DETAIN <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'OVERLAND' AS commission_name,
c.OVERLAND AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.OVERLAND <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID


UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'PREPAID' AS commission_name,
c.PREPAID AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.PREPAID <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'LOVELINE' AS commission_name,
c.LOVELINE AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.LOVELINE <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'INTL CASH' AS commission_name,
c.INTL_CASH AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.INTL_CASH <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'OLE Credit Booking' AS commission_name,
c.OLE_Credit_Booking AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.OLE_Credit_Booking <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'OLE Dispatch Proper' AS commission_name,
c.OLE_Dispatch_Proper AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.OLE_Dispatch_Proper <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'OLE Transit Dispatch' AS commission_name,
c.OLE_Transit_Dispatch AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.OLE_Transit_Dispatch <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'OLE Delivery OPS' AS commission_name,
c.OLE_Delivery_OPS AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.OLE_Delivery_OPS <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'OLE Delivery' AS commission_name,
c.OLE_Delivery AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.OLE_Delivery <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'MOFA OTO' AS commission_name,
c.MOFA_OTO AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.MOFA_OTO <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'MOFA OTD' AS commission_name,
c.MOFA_OTD AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.MOFA_OTD <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'Rms Cod Booking' AS commission_name,
c.Rms_Cod_Booking AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.Rms_Cod_Booking <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'CEB UpTo 2Kg' AS commission_name,
c.CEB_UpTo_2Kg AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.CEB_UpTo_2Kg <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'CEB Above 2Kg' AS commission_name,
c.CEB_Above_2Kg AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.CEB_Above_2Kg <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'Cor Economy Booking' AS commission_name,
c.Cor_Economy_Booking AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.Cor_Economy_Booking <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'Cor Ole Booking' AS commission_name,
c.Cor_Ole_Booking AS amount,
c.Month AS 'month',
c.Year  AS 'year' 
FROM lcs_hr.hr_commissionprocess c WHERE c.Cor_Ole_Booking <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'CASH EXP BKG UpTo 2Kg' AS commission_name,
c.CASH_EXP_BKG_UpTo_2Kg AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.CASH_EXP_BKG_UpTo_2Kg <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'CASH EXP BKG Above 2Kg' AS commission_name,
c.CASH_EXP_BKG_Above_2Kg AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.CASH_EXP_BKG_Above_2Kg <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'CASH Economy Booking' AS commission_name,
c.CASH_Economy_Booking AS amount,
c.Month AS 'month',
c.Year  AS 'year' 
FROM lcs_hr.hr_commissionprocess c WHERE c.CASH_Economy_Booking <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'CASH OLE Booking' AS commission_name,
c.CASH_OLE_Booking AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.CASH_OLE_Booking <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID

UNION ALL

SELECT 
c.emp_no AS emp_code,
c.Cour_id AS emp_route_code,
'Insurance Com' AS commission_name,
c.Insurance_Com AS amount,
c.Month AS 'month',
c.Year  AS 'year'
FROM lcs_hr.hr_commissionprocess c WHERE c.Insurance_Com <> 0  AND c.Month=@month AND c.Year=@year AND c.citycode=CityID; 

	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_getEmpRouteCode` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_getEmpRouteCode` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_getEmpRouteCode`(IN emp_no INT)
BEGIN
			SELECT CAST(r.Emp_No AS UNSIGNED) AS  Emp_No, r.RouteCode AS CourCode , c.station_id AS StationId, LPAD(l.LocationId,5,'0') AS LocationId
FROM lcs_hr.hr_employeeroutecode r
INNER JOIN lcs_hr.hr_employeelocationdetails l ON l.Emp_No = r.Emp_No
INNER JOIN lcs_hr.hr_city c ON c.Code = r.citycode
WHERE r.Emp_No = emp_no
AND r.ToDate IS NULL
AND (r.CodeType IN (1,5,6,10,8,3,9,4,7,2) OR r.CodeType IS NULL) LIMIT 1;

	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_getEmp_CurrSal` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_getEmp_CurrSal` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_getEmp_CurrSal`(IN pDate VARCHAR(10),IN pEmp VARCHAR(14))
BEGIN
SET @dt = '2017-09-16';
	SELECT emp.emp_no, emp.APPOINT_DATE, emp.left_date, emp.Name, emp.NIC_NO, city.FullName AS city , z.FullName AS zone,a.currSalary, a.basic, a.paymode, c.department, b.designation, d.allowances, e.PT, f.EF FROM hr_employeepersonaldetail emp INNER JOIN hr_city city ON city.code = emp.p_city_code INNER JOIN hr_regionalzones z ON city.RZoneCode = z.Code INNER JOIN (SELECT emp_no, currSalary, CASE WHEN basic = 0 THEN currSalary ELSE basic END AS basic, paymode FROM (SELECT he.emp_no,(( CASE WHEN @dt<=he.EffectiveFrom  THEN he.SalaryAmount  WHEN @dt>he.EffectiveFrom THEN he.IncrementAmount ELSE NULL END ) + (SELECT IFNULL(SUM(amount),0) FROM ( SELECT inc.ID AS emp_no, CASE WHEN inc.Type = 'D' THEN SUM(IFNULL( inc.Amount,0)) * (-1) ELSE CASE WHEN inc.Type = 'I' THEN SUM(IFNULL( inc.Amount,0)) END END AS amount FROM hr_increment inc WHERE fromDate<=@dt GROUP BY inc.type, inc.ID ) I WHERE emp_no = he.emp_no )) AS currSalary,  he.AmtCash AS basic, CASE WHEN he.Current_Flag = 'Q' THEN 'Cheque' ELSE CASE WHEN he.Current_Flag = 'B' THEN 'Bank' ELSE 'Cash' END END AS paymode  FROM hr_employeesalarydetails he) sal) a ON emp.emp_no = a.emp_no LEFT JOIN (SELECT ej.emp_no, j.FullName AS designation FROM hr_employeejobdetails ej INNER JOIN hr_jobs j ON ej.JobCode = j.code AND (ej.EffectiveTo IS NULL OR ej.EffectiveTo > @dt)) b ON a.emp_no = b.emp_no LEFT JOIN (SELECT ed.emp_no, d.FullName AS department FROM hr_employeedepartmentdetails ed INNER JOIN hr_department d ON ed.DeptCode = d.Code AND (ed.ToDate IS NULL OR ed.ToDate > @dt)) c ON a.emp_no = c.emp_no LEFT JOIN (SELECT emp_no, SUM(a.amount) AS Allowances FROM (SELECT ea.emp_no, a.Fix_Amount AS Amount FROM hr_employeead_details ea INNER JOIN hr_allow_ded_details a ON ea.ad_code = a.code AND a.Type = 'A' AND (ea.EffectiveTo IS NULL OR ea.EffectiveTo > @dt)) AS a GROUP BY a.emp_no) d ON a.emp_no = d.emp_no LEFT JOIN (SELECT emp_no , Amount AS PT FROM hr_employee_parttime WHERE (todate > @dt OR todate IS NULL)) e ON a.emp_no = e.emp_no LEFT JOIN (SELECT emp_no , SUM(Amount) AS EF FROM hr_employee_extras_fixed WHERE (todate > @dt OR todate IS NULL) GROUP BY emp_no) f ON a.emp_no = f.emp_no WHERE emp.emp_no = pEmp;
    
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_getEmp_Dates` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_getEmp_Dates` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`talha`@`%` PROCEDURE `sp_getEmp_Dates`(IN pYear VARCHAR(4),IN pMonth VARCHAR(2),IN pEmpNo TEXT)
BEGIN

	SET @code = CONCAT('SELECT att.emp_no, GROUP_CONCAT(CONVERT(DATE_FORMAT(STR_TO_DATE(CONCAT(att.Year,''/'',att.Month,''/'',att.Day),''%Y/%m/%d''),''%Y/%m/%d''),CHAR) SEPARATOR ''|'')delDays      FROM hr_employeeattendance att WHERE att.Status=''D'' AND  att.Year=',pYear,' AND att.Month=',pMonth,' AND att.emp_no IN (',pEmpNo,') GROUP BY att.emp_no');
    PREPARE sql_query FROM @code;
	EXECUTE sql_query; 
 
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_GetOffSat` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_GetOffSat` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_GetOffSat`(IN pYear VARCHAR(4),IN pMonth VARCHAR(2),IN pEmpNo VARCHAR(14), IN pCity VARCHAR(3))
BEGIN

SET @Syear = pYear, @Smonth = pMonth, @emp_no = pEmpNo, @City = pCity;

SELECT @dt:= CASE WHEN (SELECT COUNT(1) FROM hr_employeeattendance AS a WHERE YEAR = @Syear AND MONTH = @Smonth AND emp_no IN (@emp_no) AND CHECKTYPE = 'I' AND DATE(CONCAT(YEAR, '-', MONTH, '-', DAY)) = (SELECT CASE WHEN DAYOFWEEK(DATE(CONCAT(@Syear, '-', @Smonth, '-01'))) = 0 THEN DATE(CONCAT(@Syear, '-', @Smonth, '-01')) ELSE DATE_ADD(DATE(CONCAT(@Syear, '-', @Smonth, '-01')), INTERVAL 7 - DAYOFWEEK(DATE(CONCAT(@Syear, '-', @Smonth, '-01'))) DAY) END AS FSat)) = 0 THEN (SELECT CASE WHEN DAYOFWEEK(DATE(CONCAT(@Syear, '-', @Smonth, '-01'))) = 0 THEN DATE(CONCAT(@Syear, '-', @Smonth, '-01')) ELSE DATE_ADD(DATE(CONCAT(@Syear, '-', @Smonth, '-01')), INTERVAL 7 - DAYOFWEEK(DATE(CONCAT(@Syear, '-', @Smonth, '-01'))) DAY) END AS FSat) ELSE DATE_ADD((SELECT CASE WHEN DAYOFWEEK(DATE(CONCAT(@Syear, '-', @Smonth, '-01'))) = 0 THEN DATE(CONCAT(@Syear, '-', @Smonth, '-01')) ELSE DATE_ADD(DATE(CONCAT(@Syear, '-', @Smonth, '-01')), INTERVAL 7 - DAYOFWEEK(DATE(CONCAT(@Syear, '-', @Smonth, '-01'))) DAY) END AS FSat), INTERVAL 7 DAY) END AS dt;

SELECT dt AS FromDate, dt AS ToDate FROM (
SELECT * FROM (SELECT @emp_no AS emp_no, @dt AS dt) AS xb WHERE MONTH(dt) = @Smonth UNION SELECT * FROM (SELECT @emp_no AS emp_no, DATE_ADD(@dt, INTERVAL 14 DAY) AS dt) AS xb WHERE MONTH(dt) = @Smonth UNION SELECT * FROM (SELECT @emp_no AS emp_no, DATE_ADD(@dt, INTERVAL 28 DAY) AS dt) AS xb WHERE MONTH(dt) = @Smonth) AS xxb
UNION 

SELECT FromDate,  ToDate FROM `hr_gazetted_holidays`  WHERE YEAR=@Syear AND MONTH=@Smonth AND Holiday_flag IN ('All',@City);

END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_getsalarydatatwomonths` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_getsalarydatatwomonths` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_getsalarydatatwomonths`(
IN pFirstmonth VARCHAR(50),
IN pSecMonth VARCHAR(50),
IN pzone VARCHAR(50),
IN pcity VARCHAR(50),
IN pdept VARCHAR(50),
IN subDept VARCHAR(50),
IN pUserID VARCHAR(50),
IN pIsExecutive INT

)
BEGIN
SET @query = CONCAT('
SELECT Zone,City,EMP_NO,`NAME` AS Emp_Name,Department
/*, PreviousMonthBasicPay
,PreviousMonthAllowances
,PreviousMonthPT*/
,(PreviousMonthBasicPay+PreviousMonthAllowances+PreviousMonthPT) AS PreviousTotal

 
/*,CurrentMontBasicPay
,CurrentMontAllowances
,CurrentMonthPT*/
,(CurrentMontBasicPay+CurrentMontAllowances+CurrentMonthPT) AS CurrentTotal
,(CurrentMontBasicPay+CurrentMontAllowances+CurrentMonthPT) - (PreviousMonthBasicPay+PreviousMonthAllowances+PreviousMonthPT) AS `Friction on Fixed Gross`
,PreviousMonthGross 
,CurrentMonthGross
,(CurrentMonthGross - PreviousMonthGross) AS `Friction on Total Gross`
,IF(PreviousMonthBasicPay=0,''New Joining'', '''') AS Remarks FROM (
SELECT z.`FullName` AS Zone, c.`FullName` AS City, p.`EMP_NO`,p.`NAME`,d.FullName AS Department
,IFNULL(SUM(BSMonth1),0) AS PreviousMonthBasicPay
,IFNULL(SUM(AllowMonth1),0) AS PreviousMonthAllowances
,IFNULL(SUM(PTMonth1),0) AS PreviousMonthPT
,IFNULL(SUM(GMonth1),0) AS PreviousMonthGross
,IFNULL(SUM(BSMonth2),0) AS   CurrentMontBasicPay
,IFNULL(SUM(AllowMonth2),0) AS CurrentMontAllowances
,IFNULL(SUM(PTMonth2),0) AS CurrentMonthPT
,IFNULL(SUM(GMonth2),0) AS CurrentMonthGross
FROM `lcs_hr`.`hr_employeepersonaldetail` p
LEFT JOIN lcs_hr.hr_employeedepartmentdetails ed ON p.EMP_NO = ed.Emp_No AND ed.ToDate IS NULL
LEFT JOIN lcs_hr.hr_subdepartment d ON ed.DeptCode = d.SDID
LEFT JOIN lcs_hr.`hr_parentdepartment` pd ON pd.PDID = d.ParentID
LEFT JOIN `hr_employeedivisiondetails` dd ON dd.`Emp_No` = p.`emp_no` AND dd.`ToDate` IS NULL

LEFT JOIN `lcs_setup`.`divisions` di ON di.`DivisionID` = dd.`Divisionid`
LEFT JOIN `lcs_setup`.`businessunit` bu ON bu.`BUID` = pd.Buid


INNER JOIN `hr_city` c ON c.`Code` = p.`P_CITY_CODE`  
INNER JOIN lcs_hr.`hr_regionalzones` z ON z.`Code`  = c.`RZoneCode`
INNER JOIN (
SELECT
  `sd`.`Emp_No`        AS `Emp_no`,
  `sd`.`SalaryYear`    AS `Salaryyear`,
  `sd`.`SalaryMonth`   AS `Salarymonth`,
  `sd`.`Dept`          AS `Dept`,
  IFNULL(IF(CONCAT(`sd`.`SalaryYear`,''-'', `sd`.`SalaryMonth`,''-'',''01'') = ''',pFirstmonth,''',`sd`.`currentsalary`,0.00),0.00) AS ''BSMonth1'',
  IFNULL(IF(CONCAT(`sd`.`SalaryYear`,''-'', `sd`.`SalaryMonth`,''-'',''01'') = ''',pSecMonth,''',`sd`.`currentsalary`,0.00),0.00) AS ''BSMonth2'',
  IFNULL(IF(CONCAT(`sd`.`SalaryYear`,''-'', `sd`.`SalaryMonth`,''-'',''01'') = ''',pFirstmonth,''',`sd`.`Allowances`,0.00),0.00) AS ''AllowMonth1'',
  IFNULL(IF(CONCAT(`sd`.`SalaryYear`,''-'', `sd`.`SalaryMonth`,''-'',''01'') = ''',pSecMonth,''',`sd`.`Allowances`,0.00),0.00) AS ''AllowMonth2'',
  IFNULL(IF(CONCAT(`sd`.`SalaryYear`,''-'', `sd`.`SalaryMonth`,''-'',''01'') = ''',pFirstmonth,''',`sd`.`PT_Amount`,0.00),0.00) AS ''PTMonth1'',
   IFNULL(IF(CONCAT(`sd`.`SalaryYear`,''-'', `sd`.`SalaryMonth`,''-'',''01'') = ''',pSecMonth,''',`sd`.`PT_Amount`,0.00),0.00) AS ''PTMonth2'',
   IFNULL(IF(CONCAT(`sd`.`SalaryYear`,''-'', `sd`.`SalaryMonth`,''-'',''01'') = ''',pFirstmonth,''',`sd`.`GrossPay`,0.00),0.00) AS ''GMonth1'',
   IFNULL(IF(CONCAT(`sd`.`SalaryYear`,''-'', `sd`.`SalaryMonth`,''-'',''01'') = ''',pSecMonth,''',`sd`.`GrossPay`,0.00),0.00) AS ''GMonth2''
FROM `hr_salaryprocessed_hdr` `sd`
WHERE (sd.`SalaryYear` = YEAR(''',pFirstmonth,''') AND sd.SalaryMonth = MONTH(''',pFirstmonth,''')) 
 OR (sd.`SalaryYear` =YEAR(''',pSecMonth,''') AND sd.SalaryMonth = MONTH(''',pSecMonth,'''))


) AS ab ON ab.Emp_no = p.`EMP_NO` 
WHERE p.`LEFT_DATE` IS NULL  AND p.IsExecutive = ',pIsExecutive,' ');

IF(pzone <>'') THEN
SET @query = CONCAT(@query, ' AND z.`Code`  = ',pzone,''  ); 
ELSE
SET @query  = CONCAT(@query , ' AND z.`Code` IN ( SELECT  `CODE` AS ZID  FROM `hr_regionalzones` WHERE CODE IN 
(SELECT `RZoneCode` FROM `hr_city` WHERE CODE IN  (SELECT CODE FROM hr_city c
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=c.`Code`
WHERE ul.`userid` = ''',pUserID,''' ))) ' ); 
END IF;
IF(pcity <>'') THEN
SET @query = CONCAT(@query, ' AND c.`Code`  = ',pcity,''  ); 
ELSE
SET @query  = CONCAT(@query , ' AND c.`Code` IN ( SELECT `Code`  FROM hr_city c
INNER JOIN `lcs_user_location` ul ON ul.`city_code`=c.`Code`
WHERE ul.`userid` = ''',pUserID,''') ' );
END IF;

IF(pdept <>0) THEN
SET @query = CONCAT(@query, ' AND pd.`PDID`  = ',pdept,''  ); 
END IF;
IF(subDept<>0)THEN
SET @query = CONCAT(@query, ' AND d.`SDID`  = ',subDept,'' ); 
END IF;

SET @query = CONCAT(@query, ' GROUP BY  p.`EMP_NO`) AS xb ') ;

-- Select @query;
 PREPARE sql_query FROM @query;
 EXECUTE sql_query;
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_getEmployeeSalaryDetail` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_getEmployeeSalaryDetail` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_getEmployeeSalaryDetail`(IN emp_no INT,IN emonth INT,IN eyear INT)
BEGIN
			SET @emp_no = emp_no,@month = emonth,@year = eyear;
		
		SELECT s.SalaryYear AS Salary_Year,
		s.SalaryMonth AS Salary_Month,
		s.Emp_No AS Employee_Number,
		GetRouteCodeWithName(s.emp_no) `NAME`,
		p.APPOINT_DATE,
		GetRoutCode(s.emp_no) route,
		Dept AS Department_Code,
		CONCAT(d.FullName,' (',hc.FullName,')') Department_Name,
		SalaryProcessedDate AS Salary_Processed_Date
		FROM hr_salaryprocessed_hdr s 
		INNER JOIN hr_employeepersonaldetail p ON s.Emp_No=p.EMP_NO
		INNER JOIN hr_subdepartment d ON d.SDID=s.Dept 
		INNER JOIN hr_city hc ON p.P_city_Code = hc.Code 
		WHERE s.Salaryyear=@year AND s.Salarymonth=@month AND s.Emp_No=@Emp_No 
		ORDER BY route ASC;
		
		SELECT 
		currentsalary AS Basic_Salary,
		extra_days_amt AS Extra_Days_Amount,
		extra_fuel_amt AS Extra_Fuel_Amount,
		extra_amount AS Extra_Amount,
		Fuel_Amount,
		CommAmount AS Commission_Amount,
		Allowances,
		CashPayment AS Cash_Payment
		FROM hr_salaryprocessed_hdr s 
		INNER JOIN hr_employeepersonaldetail p ON s.Emp_No=p.EMP_NO
		INNER JOIN hr_subdepartment d ON d.SDID=s.Dept 
		INNER JOIN hr_city hc ON p.P_city_Code = hc.Code 
		WHERE s.Salaryyear=@year AND s.Salarymonth=@month AND s.Emp_No=@Emp_No 
		ORDER BY GetRoutCode(s.emp_no) ASC;

		
		SELECT 
		Absent_amt AS Absent_Amount,
		deductions AS Deductions,
		Loan,
		loan_balance AS Loan_Balance,
		Advance,
		Tax
		FROM hr_salaryprocessed_hdr s 
		INNER JOIN hr_employeepersonaldetail p ON s.Emp_No=p.EMP_NO
		INNER JOIN hr_subdepartment d ON d.SDID=s.Dept 
		INNER JOIN hr_city hc ON p.P_city_Code = hc.Code 
		WHERE s.Salaryyear=@year AND s.Salarymonth=@month AND s.Emp_No=@Emp_No 
		ORDER BY GetRoutCode(s.emp_no) ASC;

		
		SELECT 
		
		
		GrossPay AS Gross_Pay,
		Total_Deduction,
		NetPay AS Net_Pay,
		
		amount_bank AS Amount_Bank,
		
		payment_mode AS Payment_Mode,
		lcs_finance.number_to_words(NetPay) AS Net_Pay_In_Words
		FROM hr_salaryprocessed_hdr s 
		INNER JOIN hr_employeepersonaldetail p ON s.Emp_No=p.EMP_NO
		INNER JOIN hr_subdepartment d ON d.SDID=s.Dept 
		INNER JOIN hr_city hc ON p.P_city_Code = hc.Code 
		WHERE s.Salaryyear=@year AND s.Salarymonth=@month AND s.Emp_No=@Emp_No 
		ORDER BY GetRoutCode(s.emp_no) ASC;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_getSalaryMonthYear` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_getSalaryMonthYear` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_getSalaryMonthYear`(IN EmpNo INT)
BEGIN
					SELECT st.`SalaryMonth`,MONTHNAME(STR_TO_DATE(st.`SalaryMonth`,'%m')) AS SalaryMonthName,st.`SalaryYear`,st.`IsProcessed` FROM `lcs_hr`.`hr_salaryprocessed_hdr` st
WHERE st.`IsProcessed` = 1 AND st.`Emp_No` = LPAD(EmpNo,14,'0')
AND st.`SalaryMonth`=MONTH(NOW()) AND st.`SalaryYear` = YEAR(NOW())

UNION

(SELECT sd.`SalaryMonth`,MONTHNAME(STR_TO_DATE(sd.`SalaryMonth`,'%m')) AS SalaryMonthName,sd.`SalaryYear`,sd.`IsProcessed` FROM `lcs_hr`.`hr_salaryprocessed_hdr` sd
WHERE sd.`IsProcessed` = 1 AND sd.`Emp_No` = LPAD(EmpNo,14,'0')
AND CONCAT(sd.`SalaryYear`,sd.`SalaryMonth`) <> CONCAT(YEAR(NOW()),MONTH(NOW()))
ORDER BY sd.`SalaryYear` DESC,sd.`SalaryMonth` DESC LIMIT 2);
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_getSalaryNotification` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_getSalaryNotification` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_getSalaryNotification`(IN EmpNo INT, IN SalaryMonth INT, IN SalaryYear INT)
BEGIN
		SELECT IF(COUNT(*)=1,1,0) AS Notify FROM `lcs_hr`.`hr_salaryprocessed_hdr` s
		WHERE s.`SalaryMonth`= SalaryMonth AND s.`SalaryYear` = SalaryYear
		AND s.`Emp_No`= LPAD(EmpNo,14,'0')
		AND s.`amount_bank` >= 50000 AND s.`Payment_Mode` = 'Bank'
		AND s.`IsBPVMade` = 1;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_attendancerules` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_attendancerules` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_attendancerules`()
BEGIN
		SELECT r.`RuleCode` AS Id,r.`LeaveName` AS NAME FROM `lcs_hr`.`hr_attendancerules` r;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_changestatus` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_changestatus` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_changestatus`(IN StatusId INT , IN StatusName VARCHAR(50), IN LeaveId INT, IN ApproveBy INT)
BEGIN
		UPDATE lcs_hr.`online_leave_request_mobile` l
		SET l.`LeaveStatusId` = StatusId, l.`LeaveStatusName` = StatusName,l.`UpdatedDate`= NOW(),l.`LeaveApprovedBy`=ApproveBy
		WHERE l.`Id` = LeaveId;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_EmpLeavesSubmitted` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_EmpLeavesSubmitted` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_EmpLeavesSubmitted`(IN EmpNo INT)
BEGIN
		SELECT p.`NAME` AS SubmitForEmp , 
		l.Id , l.SubmitByEmpNo , l.SubmitForEmpNo , r.LeaveName AS LeaveTypeName , l.LeaveTypeId , c.FullName AS LeaveCategoryName , l.LeaveCategoryId , l.LeaveFromDate , l.LeaveToDate ,
l.NoOfLeaveDays , l.LeaveReason , l.LeaveApprovedBy , l.IsLeaveRead , l.IsSentNotification , s.StatusName  AS LeaveStatusName , l.LeaveStatusId,
l.IsActive , l.IsDeleted , l.CreatedDate , l.UpdatedDate
		FROM `lcs_hr`.`online_leave_request_mobile` l
LEFT JOIN lcs_hr.hr_employeepersonaldetail p ON l.`SubmitForEmpNo` = p.`EMP_NO`
INNER JOIN lcs_hr.hr_incrementstatus s ON s.StatusID = l.leavestatusid
INNER JOIN lcs_hr.hr_leavestructure c ON c.Code = l.LeaveCategoryId 
INNER JOIN `lcs_hr`.`hr_attendancerules` r ON r.RuleCode = l.LeaveTypeId
WHERE l.`IsActive` = b'1'
AND l.`SubmitForEmpNo` = EmpNo
AND (DATE(l.`CreatedDate`) >=  IF(MONTH(NOW()) > 6 , DATE_FORMAT(NOW(),'%Y-07-01') , DATE_FORMAT(NOW(),'%Y-07-01') - INTERVAL 1 YEAR ) 
	AND DATE(l.`CreatedDate`) <= DATE(NOW()) )
-- AND DATE(l.`CreatedDate`) BETWEEN DATE(NOW()) - INTERVAL 7 DAY AND DATE(NOW()) 
ORDER BY l.`CreatedDate` DESC;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_EmpRemainingLeaves` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_EmpRemainingLeaves` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_EmpRemainingLeaves`(IN EmpNo INT, IN StartDate VARCHAR(50))
BEGIN
SET @TotalPendingAnnual = (SELECT COUNT(*) AS TotalPendingAnnual FROM lcs_hr.`online_leave_request_mobile` lm 
WHERE lm.`LeaveStatusId` = 1 
AND DATE(lm.`CreatedDate`) BETWEEN StartDate AND DATE(NOW()) 
AND lm.`SubmitForEmpNo` = EmpNo
AND lm.`LeaveCategoryId`=1);
SET @TotalPendingCasual = (SELECT COUNT(*) AS TotalPendingCasual FROM lcs_hr.`online_leave_request_mobile` lm 
WHERE lm.`LeaveStatusId` = 1 
AND DATE(lm.`CreatedDate`) BETWEEN StartDate AND DATE(NOW()) 
AND lm.`SubmitForEmpNo` = EmpNo
AND lm.`LeaveCategoryId`=2);
SET @TotalPendingSick = (SELECT COUNT(*) AS TotalPendingSick FROM lcs_hr.`online_leave_request_mobile` lm 
WHERE lm.`LeaveStatusId` = 1 
AND DATE(lm.`CreatedDate`) BETWEEN StartDate AND DATE(NOW()) 
AND lm.`SubmitForEmpNo` = EmpNo
AND lm.`LeaveCategoryId`=3);
SET @TotalPendingMaternity = (SELECT COUNT(*) AS TotalPendingMaternity FROM lcs_hr.`online_leave_request_mobile` lm 
WHERE lm.`LeaveStatusId` = 1 
AND DATE(lm.`CreatedDate`) BETWEEN StartDate AND DATE(NOW()) 
AND lm.`SubmitForEmpNo` = EmpNo
AND lm.`LeaveCategoryId`=4);


		SELECT
Total_Annual - Avail_Annual -@TotalPendingAnnual AS Remaining_Annual,
IF((Total_Casual - (Avail_Casual+Avail_Sick) - (@TotalPendingSick + @TotalPendingCasual)) < 0 ,0,(Total_Casual - (Avail_Casual+Avail_Sick) - (@TotalPendingSick + @TotalPendingCasual))) AS Remaining_Casual,
Total_Maternity - Avail_Maternity - @TotalPendingMaternity AS Remaining_Maternity,
(Avail_Hajj+Avail_Umrah) AS Other,
Avail_Annual,Avail_Casual,Avail_Sick,Avail_Maternity,Avail_Hajj,Avail_Umrah,Total_Annual,Total_Casual,Total_Sick,Total_Maternity,Total_Hajj,Total_Umrah
FROM (
SELECT
IFNULL(SUM(IF(lr.`LeaveCode`=001,DATEDIFF(lr.`LeaveToDate`,lr.`LeaveFromDate`) + 1,0)),0) AS Avail_Annual,
IFNULL(SUM(IF(lr.`LeaveCode`=002,DATEDIFF(lr.`LeaveToDate`,lr.`LeaveFromDate`) + 1,0)),0) AS Avail_Casual,
IFNULL(SUM(IF(lr.`LeaveCode`=003,DATEDIFF(lr.`LeaveToDate`,lr.`LeaveFromDate`) + 1,0)),0) AS Avail_Sick,
IFNULL(SUM(IF(lr.`LeaveCode`=004,DATEDIFF(lr.`LeaveToDate`,lr.`LeaveFromDate`) + 1,0)),0) AS Avail_Maternity,
IFNULL(SUM(IF(lr.`LeaveCode`=005,DATEDIFF(lr.`LeaveToDate`,lr.`LeaveFromDate`) + 1,0)),0) AS Avail_Hajj,
IFNULL(SUM(IF(lr.`LeaveCode`=006,DATEDIFF(lr.`LeaveToDate`,lr.`LeaveFromDate`) + 1,0)),0) AS Avail_Umrah,
(SELECT ls.`Total_Leaves` FROM `lcs_hr`.`hr_leavestructure` ls WHERE ls.`Code` = 001) AS Total_Annual,
(SELECT ls.`Total_Leaves` FROM `lcs_hr`.`hr_leavestructure` ls WHERE ls.`Code` = 002) AS Total_Casual,
(SELECT ls.`Total_Leaves` FROM `lcs_hr`.`hr_leavestructure` ls WHERE ls.`Code` = 003) AS Total_Sick,
(SELECT ls.`Total_Leaves` FROM `lcs_hr`.`hr_leavestructure` ls WHERE ls.`Code` = 004) AS Total_Maternity,
(SELECT ls.`Total_Leaves` FROM `lcs_hr`.`hr_leavestructure` ls WHERE ls.`Code` = 005) AS Total_Hajj,
(SELECT ls.`Total_Leaves` FROM `lcs_hr`.`hr_leavestructure` ls WHERE ls.`Code` = 006) AS Total_Umrah
		FROM lcs_hr.`hr_employeeleaverequest` lr
		WHERE lr.`Emp_No` = EmpNo
		AND DATE(lr.Created_Date) BETWEEN StartDate AND DATE(NOW())) t;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_EmpReportTo` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_EmpReportTo` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_EmpReportTo`(IN EmpNo INT)
BEGIN
		SELECT h.`ReportToEmpNo`,p.`CELL_CONTACT_1` AS Cell FROM
		lcs_hr.hr_employeepersonaldetail p 
		INNER JOIN lcs_hr.definehierarchy h ON p.EMP_NO=h.Emp_no
		WHERE p.`EMP_NO` = EmpNo;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_incrementstatus` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_incrementstatus` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_incrementstatus`()
BEGIN
		SELECT s.`StatusID` AS Id,s.`StatusName` AS NAME FROM `lcs_hr`.`hr_incrementstatus` s WHERE s.`IsActive` = b'1';
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_leavestructure` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_leavestructure` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_leavestructure`()
BEGIN
		SELECT l.`Code` AS Id, l.`FullName` AS NAME FROM `lcs_hr`.`hr_leavestructure` l
		WHERE l.`Code` IN (001,002,004);
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_submitfor` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_submitfor` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_submitfor`(IN EMPNO INT)
BEGIN
		(SELECT p.`EMP_NO`,p.`NAME` FROM lcs_hr.hr_employeepersonaldetail p 
WHERE p.`LEFT_DATE` IS NULL AND p.`EMP_NO` = EMPNO)
UNION
(SELECT 
p.EMP_NO,
p.NAME
FROM 
lcs_hr.hr_employeepersonaldetail p 
LEFT JOIN lcs_hr.hr_employeeroutecode r ON p.EMP_NO=r.Emp_No  AND r.CodeType IN (10,11) AND  r.ToDate IS NULL
INNER JOIN lcs_hr.definehierarchy h ON p.EMP_NO=h.Emp_no
WHERE 
p.LEFT_DATE IS NULL  AND 

h.ReportToEmpNo IN (EMPNO) GROUP BY p.EMP_NO);
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_submitfor_approval` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_submitfor_approval` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_submitfor_approval`(IN EmpNo INT)
BEGIN
SELECT *  FROM
		
		(SELECT p.`NAME` AS SubmitForEmp , cat.FullName AS LeaveCategoryName , ru.LeaveName AS  LeaveTypeName , s.StatusName AS LeaveStatusName ,
		lr.id , lr.SubmitByEmpNo , lr.SubmitForEmpNo , lr.LeaveTypeId , lr.LeaveCategoryId , lr.LeaveStatusId , lr.LeaveFromDate , lr.LeaveToDate, lr.NoOfLeaveDays,
		lr.LeaveReason , lr.LeaveApprovedBy , lr.IsLeaveRead , lr.IsSentNotification , lr.CreatedDate
		FROM lcs_hr.`online_leave_request_mobile` lr
		INNER JOIN lcs_hr.hr_leavestructure cat ON cat.Code = lr.LeaveCategoryId
INNER JOIN lcs_hr.hr_attendancerules ru ON ru.RuleCode = lr.LeaveTypeId 
INNER JOIN lcs_hr.hr_incrementstatus s ON s.StatusID = lr.LeaveStatusId
LEFT JOIN lcs_hr.hr_employeepersonaldetail p ON lr.`SubmitForEmpNo` = p.`EMP_NO`
WHERE lr.`SubmitForEmpNo` IN (
SELECT 
p.EMP_NO
FROM 
lcs_hr.hr_employeepersonaldetail p 
INNER JOIN lcs_hr.definehierarchy h ON p.EMP_NO=h.Emp_no
WHERE 
p.LEFT_DATE IS NULL  AND 
h.ReportToEmpNo IN (EmpNo) GROUP BY p.EMP_NO)
AND lr.`LeaveStatusId` IN (2,3)
AND lr.`IsActive` = b'1'
AND lr.`IsDeleted` IS NULL
AND DATE(lr.`UpdatedDate`) BETWEEN DATE(NOW()) - INTERVAL 10 DAY AND DATE(NOW())

UNION

SELECT p.`NAME` AS SubmitForEmp , cat.FullName AS LeaveCategoryName , ru.LeaveName AS  LeaveTypeName , s.StatusName AS LeaveStatusName  ,
lr.id , lr.SubmitByEmpNo , lr.SubmitForEmpNo , lr.LeaveTypeId , lr.LeaveCategoryId , lr.LeaveStatusId , lr.LeaveFromDate , lr.LeaveToDate, lr.NoOfLeaveDays,
		lr.LeaveReason , lr.LeaveApprovedBy , lr.IsLeaveRead , lr.IsSentNotification , lr.CreatedDate
FROM lcs_hr.`online_leave_request_mobile` lr
INNER JOIN lcs_hr.hr_leavestructure cat ON cat.Code = lr.LeaveCategoryId
INNER JOIN lcs_hr.hr_attendancerules ru ON ru.RuleCode = lr.LeaveTypeId 
INNER JOIN lcs_hr.hr_incrementstatus s ON s.StatusID = lr.LeaveStatusId
LEFT JOIN lcs_hr.hr_employeepersonaldetail p ON lr.`SubmitForEmpNo` = p.`EMP_NO`
WHERE lr.`SubmitForEmpNo` IN (
SELECT 
p.EMP_NO
FROM 
lcs_hr.hr_employeepersonaldetail p 
INNER JOIN lcs_hr.definehierarchy h ON p.EMP_NO=h.Emp_no
WHERE 
p.LEFT_DATE IS NULL  AND 
h.ReportToEmpNo IN (EmpNo) GROUP BY p.EMP_NO)
AND lr.`LeaveStatusId` = 1
AND lr.`IsActive` = b'1'
AND lr.`IsDeleted` IS NULL) t
ORDER BY t.CreatedDate DESC;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_humleopards_leaveform_tran_approved_leaves` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_humleopards_leaveform_tran_approved_leaves` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_humleopards_leaveform_tran_approved_leaves`(IN LeaveId INT)
BEGIN
INSERT INTO lcs_hr.hr_employeeleaverequest (ELReq_No,Emp_No,LeaveCode,RuleCode,RequestDate,LeaveFromDate,LeaveToDate,Reason,STATUS,CreatedBy,Created_Date,UpdatedBy,Updated_Date)
SELECT 
(SELECT LPAD(MAX(ELReq_No) + 1,6,'0') FROM lcs_hr.hr_employeeleaverequest) AS ELReq_No,
LPAD(m.SubmitForEmpNo,14,'0') AS Emp_No,
LPAD(m.LeaveCategoryId,3,'0') AS LeaveCode ,
LPAD(m.LeaveTypeId,6,'0') AS RuleCode,
m.CreatedDate AS RequestDate,
m.LeaveFromDate,
m.LeaveToDate,
m.LeaveReason AS Reason,
'UP' AS STATUS,
127 AS CreatedBy,
NOW() AS Created_Date,
127 AS UpdatedBy,
NOW() AS Updated_Date
FROM lcs_hr.online_leave_request_mobile m
WHERE m.Id = LeaveId
AND m.LeaveStatusId = 2;	
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_insert_lcs_hr_employeeroutecode_from_erpserver` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_insert_lcs_hr_employeeroutecode_from_erpserver` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_insert_lcs_hr_employeeroutecode_from_erpserver`(IN DataList JSON)
BEGIN
	DECLARE i INT DEFAULT 0;

	WHILE i < JSON_LENGTH(DataList) DO
		
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Code')))<>'null' THEN SET @Code = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Code'))); ELSE SET @Code=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].RouteCode')))<>'null' THEN SET @RouteCode = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].RouteCode'))); ELSE SET @RouteCode=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].citycode')))<>'null' THEN SET @citycode = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].citycode'))); ELSE SET @citycode=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].LocationId')))<>'null' THEN SET @LocationId = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].LocationId'))); ELSE SET @LocationId=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Emp_No')))<>'null' THEN SET @Emp_No = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Emp_No'))); ELSE SET @Emp_No=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].FromDate')))<>'null' THEN SET @FromDate = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].FromDate'))); ELSE SET @FromDate=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].ToDate')))<>'null' THEN SET @ToDate = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].ToDate'))); ELSE SET @ToDate=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Comments')))<>'null' THEN SET @Comments = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Comments'))); ELSE SET @Comments=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CodeType')))<>'null' THEN SET @CodeType = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CodeType'))); ELSE SET @CodeType=NULL; END IF;
SET @IsConfirmed = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].IsConfirmed')));
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CreatedBy')))<>'null' THEN SET @CreatedBy = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CreatedBy'))); ELSE SET @CreatedBy=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Created_Date')))<>'null' THEN SET @Created_Date = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Created_Date'))); ELSE SET @Created_Date=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].UpdatedBy')))<>'null' THEN SET @UpdatedBy = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].UpdatedBy'))); ELSE SET @UpdatedBy=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Updated_Date')))<>'null' THEN SET @Updated_Date = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Updated_Date'))); ELSE SET @Updated_Date=NULL; END IF;


	REPLACE INTO `lcs_hr`.`hr_employeeroutecode` 
	(Code,RouteCode,citycode,LocationId,Emp_No,FromDate,ToDate,Comments,
	CodeType,RBIExclude,CreatedBy,Created_Date,UpdatedBy,Updated_Date) 	
	
	
	VALUES (@Code,@RouteCode,@citycode,@LocationId,@Emp_No,@FromDate,@ToDate,@Comments,@CodeType,
	CASE WHEN @RBIExclude <> 'false' THEN 1 ELSE 0 END,
	@CreatedBy,@Created_Date,@UpdatedBy,@Updated_Date);   
		
                    SELECT i + 1 INTO i;        
		END WHILE;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_insert_lcs_hr_emppersonaldetails_from_erpserver` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_insert_lcs_hr_emppersonaldetails_from_erpserver` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`mergers`@`%` PROCEDURE `sp_insert_lcs_hr_emppersonaldetails_from_erpserver`(IN DataList JSON)
BEGIN
	DECLARE i INT DEFAULT 0;

	WHILE i < JSON_LENGTH(DataList) DO
		
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMP_NO')))<>'null' THEN SET @EMP_NO = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMP_NO'))); ELSE SET @EMP_NO=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].APPOINT_DATE')))<>'null' THEN SET @APPOINT_DATE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].APPOINT_DATE'))); ELSE SET @APPOINT_DATE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].LEFT_DATE')))<>'null' THEN SET @LEFT_DATE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].LEFT_DATE'))); ELSE SET @LEFT_DATE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].NAME')))<>'null' THEN SET @NAME = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].NAME'))); ELSE SET @NAME=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].F_NAME')))<>'null' THEN SET @F_NAME = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].F_NAME'))); ELSE SET @F_NAME=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].MARITAL_STATUS')))<>'null' THEN SET @MARITAL_STATUS = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].MARITAL_STATUS'))); ELSE SET @MARITAL_STATUS=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].GENDER')))<>'null' THEN SET @GENDER = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].GENDER'))); ELSE SET @GENDER=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_ADDRESS_1')))<>'null' THEN SET @P_ADDRESS_1 = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_ADDRESS_1'))); ELSE SET @P_ADDRESS_1=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_ADDRESS_2')))<>'null' THEN SET @P_ADDRESS_2 = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_ADDRESS_2'))); ELSE SET @P_ADDRESS_2=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_COUNTRY_CODE')))<>'null' THEN SET @P_COUNTRY_CODE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_COUNTRY_CODE'))); ELSE SET @P_COUNTRY_CODE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_CITY_CODE')))<>'null' THEN SET @P_CITY_CODE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_CITY_CODE'))); ELSE SET @P_CITY_CODE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_PHONE')))<>'null' THEN SET @P_PHONE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].P_PHONE'))); ELSE SET @P_PHONE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_ADDRESS_1')))<>'null' THEN SET @T_ADDRESS_1 = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_ADDRESS_1'))); ELSE SET @T_ADDRESS_1=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_ADDRESS_2')))<>'null' THEN SET @T_ADDRESS_2 = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_ADDRESS_2'))); ELSE SET @T_ADDRESS_2=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_CITY_CODE')))<>'null' THEN SET @T_CITY_CODE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_CITY_CODE'))); ELSE SET @T_CITY_CODE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_COUNTRY_CODE')))<>'null' THEN SET @T_COUNTRY_CODE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_COUNTRY_CODE'))); ELSE SET @T_COUNTRY_CODE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_PHONE')))<>'null' THEN SET @T_PHONE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].T_PHONE'))); ELSE SET @T_PHONE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CELL_CONTACT_1')))<>'null' THEN SET @CELL_CONTACT_1 = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CELL_CONTACT_1'))); ELSE SET @CELL_CONTACT_1=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CELL_CONTACT_2')))<>'null' THEN SET @CELL_CONTACT_2 = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CELL_CONTACT_2'))); ELSE SET @CELL_CONTACT_2=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMERG_CONTACT_1')))<>'null' THEN SET @EMERG_CONTACT_1 = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMERG_CONTACT_1'))); ELSE SET @EMERG_CONTACT_1=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMERG_CONTACT_2')))<>'null' THEN SET @EMERG_CONTACT_2 = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMERG_CONTACT_2'))); ELSE SET @EMERG_CONTACT_2=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].RELIGION')))<>'null' THEN SET @RELIGION = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].RELIGION'))); ELSE SET @RELIGION=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].NATIONALITY')))<>'null' THEN SET @NATIONALITY = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].NATIONALITY'))); ELSE SET @NATIONALITY=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].NIC_NO')))<>'null' THEN SET @NIC_NO = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].NIC_NO'))); ELSE SET @NIC_NO=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].BLOOD_GRP')))<>'null' THEN SET @BLOOD_GRP = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].BLOOD_GRP'))); ELSE SET @BLOOD_GRP=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].NTN_NO')))<>'null' THEN SET @NTN_NO = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].NTN_NO'))); ELSE SET @NTN_NO=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EOBI_NO')))<>'null' THEN SET @EOBI_NO = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EOBI_NO'))); ELSE SET @EOBI_NO=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].BIRTH_DATE')))<>'null' THEN SET @BIRTH_DATE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].BIRTH_DATE'))); ELSE SET @BIRTH_DATE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].BIRTH_COUNTRY_CODE')))<>'null' THEN SET @BIRTH_COUNTRY_CODE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].BIRTH_COUNTRY_CODE'))); ELSE SET @BIRTH_COUNTRY_CODE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].BIRTH_CITY_CODE')))<>'null' THEN SET @BIRTH_CITY_CODE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].BIRTH_CITY_CODE'))); ELSE SET @BIRTH_CITY_CODE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMP_STATUS')))<>'null' THEN SET @EMP_STATUS = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMP_STATUS'))); ELSE SET @EMP_STATUS=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].MOTHER_TONGUE')))<>'null' THEN SET @MOTHER_TONGUE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].MOTHER_TONGUE'))); ELSE SET @MOTHER_TONGUE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].MARRIAGE_DATE')))<>'null' THEN SET @MARRIAGE_DATE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].MARRIAGE_DATE'))); ELSE SET @MARRIAGE_DATE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].RETIREMENT_DATE')))<>'null' THEN SET @RETIREMENT_DATE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].RETIREMENT_DATE'))); ELSE SET @RETIREMENT_DATE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMAIL_ADD')))<>'null' THEN SET @EMAIL_ADD = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMAIL_ADD'))); ELSE SET @EMAIL_ADD=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].MARK_OF_ID')))<>'null' THEN SET @MARK_OF_ID = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].MARK_OF_ID'))); ELSE SET @MARK_OF_ID=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].PASSPORT_NO')))<>'null' THEN SET @PASSPORT_NO = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].PASSPORT_NO'))); ELSE SET @PASSPORT_NO=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].PAYROLL_START_DATE')))<>'null' THEN SET @PAYROLL_START_DATE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].PAYROLL_START_DATE'))); ELSE SET @PAYROLL_START_DATE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMPLOYEE_TYPE')))<>'null' THEN SET @EMPLOYEE_TYPE = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].EMPLOYEE_TYPE'))); ELSE SET @EMPLOYEE_TYPE=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Comments')))<>'null' THEN SET @Comments = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Comments'))); ELSE SET @Comments=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CreatedBy')))<>'null' THEN SET @CreatedBy = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].CreatedBy'))); ELSE SET @CreatedBy=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Created_Date')))<>'null' THEN SET @Created_Date = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Created_Date'))); ELSE SET @Created_Date=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].UpdatedBy')))<>'null' THEN SET @UpdatedBy = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].UpdatedBy'))); ELSE SET @UpdatedBy=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Updated_Date')))<>'null' THEN SET @Updated_Date = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Updated_Date'))); ELSE SET @Updated_Date=NULL; END IF;
SET @photo = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].photo')));
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].attandanceid')))<>'null' THEN SET @attandanceid = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].attandanceid'))); ELSE SET @attandanceid=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].emp_glcode')))<>'null' THEN SET @emp_glcode = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].emp_glcode'))); ELSE SET @emp_glcode=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].dual_job_approve')))<>'null' THEN SET @dual_job_approve = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].dual_job_approve'))); ELSE SET @dual_job_approve=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].generate_salary')))<>'null' THEN SET @generate_salary = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].generate_salary'))); ELSE SET @generate_salary=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].emp_replace')))<>'null' THEN SET @emp_replace = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].emp_replace'))); ELSE SET @emp_replace=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Emp_WalletNumber')))<>'null' THEN SET @Emp_WalletNumber = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].Emp_WalletNumber'))); ELSE SET @Emp_WalletNumber=NULL; END IF;
SET @IsConfirmed = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].IsConfirmed')));
SET @IsAllowWFH = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].IsAllowWFH')));
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].JobTypeId')))<>'null' THEN SET @JobTypeId = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].JobTypeId'))); ELSE SET @JobTypeId=NULL; END IF;
IF JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].ThirdPartyID')))<>'null' THEN SET @ThirdPartyID = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].ThirdPartyID'))); ELSE SET @ThirdPartyID=NULL; END IF;
SET @IsExecutive = JSON_UNQUOTE(JSON_EXTRACT(DataList,CONCAT('$[',i,'].IsExecutive')));


	REPLACE INTO `lcs_hr`.`hr_employeepersonaldetail` 
	(EMP_NO,APPOINT_DATE,LEFT_DATE,NAME,F_NAME,MARITAL_STATUS,GENDER,P_ADDRESS_1,P_ADDRESS_2,P_COUNTRY_CODE,
	P_CITY_CODE,P_PHONE,T_ADDRESS_1,T_ADDRESS_2,T_CITY_CODE,T_COUNTRY_CODE,T_PHONE,CELL_CONTACT_1,CELL_CONTACT_2,
	EMERG_CONTACT_1,EMERG_CONTACT_2,RELIGION,NATIONALITY,NIC_NO,BLOOD_GRP,NTN_NO,EOBI_NO,BIRTH_DATE,BIRTH_COUNTRY_CODE,
	BIRTH_CITY_CODE,EMP_STATUS,MOTHER_TONGUE,MARRIAGE_DATE,RETIREMENT_DATE,EMAIL_ADD,MARK_OF_ID,PASSPORT_NO,
	PAYROLL_START_DATE,EMPLOYEE_TYPE,Comments,CreatedBy,Created_Date,UpdatedBy,Updated_Date,photo,attandanceid,
	emp_glcode,dual_job_approve,generate_salary,emp_replace,Emp_WalletNumber,IsConfirmed,
	IsAllowWFH,JobTypeId,ThirdPartyID,IsExecutive) 	
	
	
	VALUES (@EMP_NO,@APPOINT_DATE,@LEFT_DATE,@NAME,@F_NAME,@MARITAL_STATUS,@GENDER,@P_ADDRESS_1,@P_ADDRESS_2,@P_COUNTRY_CODE,
	@P_CITY_CODE,@P_PHONE,@T_ADDRESS_1,@T_ADDRESS_2,@T_CITY_CODE,@T_COUNTRY_CODE,@T_PHONE,@CELL_CONTACT_1,@CELL_CONTACT_2,
	@EMERG_CONTACT_1,@EMERG_CONTACT_2,@RELIGION,@NATIONALITY,@NIC_NO,@BLOOD_GRP,@NTN_NO,@EOBI_NO,@BIRTH_DATE,@BIRTH_COUNTRY_CODE,
	@BIRTH_CITY_CODE,@EMP_STATUS,@MOTHER_TONGUE,@MARRIAGE_DATE,@RETIREMENT_DATE,@EMAIL_ADD,@MARK_OF_ID,@PASSPORT_NO,
	@PAYROLL_START_DATE,@EMPLOYEE_TYPE,@Comments,@CreatedBy,@Created_Date,@UpdatedBy,@Updated_Date,@photo,@attandanceid,
	@emp_glcode,@dual_job_approve,@generate_salary,@emp_replace,@Emp_WalletNumber,
	CASE WHEN @IsConfirmed <> 'false' THEN 1 ELSE 0 END,
	CASE WHEN @IsAllowWFH <> 'false' THEN 1 ELSE 0 END,
	@JobTypeId,@ThirdPartyID,
	CASE WHEN @IsExecutive <> 'false' THEN 1 ELSE 0 END);   
		
                    SELECT i + 1 INTO i;        
		END WHILE;
	END */$$
DELIMITER ;

/* Procedure structure for procedure `SP_UpdateDuplicateDVStatus` */

/*!50003 DROP PROCEDURE IF EXISTS  `SP_UpdateDuplicateDVStatus` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `SP_UpdateDuplicateDVStatus`(pYear INT,pMonth INT,stations VARCHAR(1000),FromDate VARCHAR(50),ToDate VARCHAR(50))
BEGIN
SET @year = pYear, @month = pMonth, @stations = stations;
/*
 -- DROP TEMPORARY TABLE IF EXISTS TempTbl;
 CREATE TEMPORARY TABLE TempTbl
  AS

SELECT 
xbb.*
FROM 
(
SELECT c.CN_Number,c.Arivl_Dest,c.Cour_id, c.Cour_Date AS Cour_Date,c.Cour_Time AS Cour_Time , c.STATUS
FROM hr_all_cod_consignment c  
WHERE c.STATUS='DV' AND c.CN_Number IN 
(
SELECT 
xb.CN_Number
FROM
(
SELECT a.CN_Number, COUNT(a.CN_Number) AS _count FROM hr_all_cod_consignment a 
WHERE a.STATUS='DV' AND FIND_IN_SET(a.Arivl_Dest ,@stations) AND a.YEAR=@year AND a.MONTH=@month
GROUP BY a.CN_Number HAVING _count>1) xb
) ) xbb 
 
INNER JOIN 
(
SELECT 
a.CN_NUMBER,
MAX(CONCAT (a.COUR_DATE," ",a.Cour_Time)) maxdate
FROM hr_all_cod_consignment a
WHERE 
FIND_IN_SET(a.Arivl_Dest ,@stations)
AND a.MONTH=@month AND a.YEAR=@year
AND a.STATUS  IN ('DV')
GROUP BY a.CN_NUMBER
) t ON t.CN_NUMBER = xbb.CN_NUMBER AND CONCAT (xbb.COUR_DATE," ",xbb.Cour_Time)=t.maxdate
GROUP BY xbb.CN_Number;



UPDATE hr_all_cod_consignment c  
INNER JOIN TempTbl t ON t.CN_Number=c.CN_Number AND t.Arivl_Dest=c.Arivl_Dest 
AND c.STATUS=t.STATUS
AND c.Cour_id <> t.Cour_id 
AND c.Cour_Date < t.Cour_Date 
AND c.Cour_Time < t.Cour_Time 
SET c.STATUS='X';
*/
UPDATE hr_all_cod_consignment c 
INNER JOIN `cod_prepaid_commission` p ON p.`CN`=c.`CN_Number` AND p.`CourierID`=c.`Cour_id`
AND p.`StationID`=c.`Arivl_Dest` AND p.`Courier_Date`=c.`Cour_Date` AND p.`Courier_Date` BETWEEN FromDate AND ToDate
AND FIND_IN_SET( p.`StationID`,@stations)
SET c.`Remarks`='Exclude From KPI'
WHERE c.`MONTH`=@month AND c.`YEAR`=@year; 

-- DROP TEMPORARY TABLE IF EXISTS TempTbl;

END */$$
DELIMITER ;

/* Procedure structure for procedure `UpdateCodCommissionRemarks` */

/*!50003 DROP PROCEDURE IF EXISTS  `UpdateCodCommissionRemarks` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `UpdateCodCommissionRemarks`(Fromdate VARCHAR(50),ToDate VARCHAR(50),StationsID VARCHAR(1000))
BEGIN

UPDATE `hr_cod_consignments` c 
INNER JOIN `cod_prepaid_commission` p ON p.`CN`=c.`CN_Number` AND p.`CourierID`=c.`Cour_id`
AND p.`StationID`=c.`Arivl_Dest` AND p.`Courier_Date`=c.`Cour_date`  AND p.`Courier_Date` BETWEEN Fromdate AND ToDate
AND FIND_IN_SET(p.`StationID`,StationsID)
SET c.`Remarks`='CN Commission Paid',p.`IsMatch`=TRUE,p.`IncentiveProcessDate`=NOW()
WHERE FIND_IN_SET(c.`Arivl_Dest`,StationsID) AND c.`Cour_date` BETWEEN Fromdate AND ToDate;




	END */$$
DELIMITER ;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
