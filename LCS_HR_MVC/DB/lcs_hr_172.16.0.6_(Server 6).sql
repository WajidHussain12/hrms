/*
SQLyog Ultimate v13.1.1 (64 bit)
MySQL - 5.5.47-log : Database - lcs_hr
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`lcs_hr` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `lcs_hr`;

/*Table structure for table `dropoff_jan_2026` */

DROP TABLE IF EXISTS `dropoff_jan_2026`;

CREATE TABLE `dropoff_jan_2026` (
  `StationId` varchar(5) DEFAULT NULL,
  `CourierId` varchar(5) DEFAULT NULL,
  `citycode` varchar(9) DEFAULT NULL,
  `Total_CN` bigint(21) NOT NULL DEFAULT '0',
  `Paid_Incentive` bigint(22) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `dropoff_jan_2026_all_pakistan` */

DROP TABLE IF EXISTS `dropoff_jan_2026_all_pakistan`;

CREATE TABLE `dropoff_jan_2026_all_pakistan` (
  `StationId` varchar(5) DEFAULT NULL,
  `CourierId` varchar(5) DEFAULT NULL,
  `citycode` varchar(9) DEFAULT NULL,
  `Total_CN` bigint(21) NOT NULL DEFAULT '0',
  `Paid_Incentive` bigint(22) NOT NULL DEFAULT '0'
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

/*Table structure for table `hr_city_test` */

DROP TABLE IF EXISTS `hr_city_test`;

CREATE TABLE `hr_city_test` (
  `Code` varchar(3) NOT NULL,
  `ProvCode` varchar(3) NOT NULL,
  `CountryCode` varchar(3) NOT NULL,
  `RZoneCode` varchar(3) NOT NULL,
  `FullName` varchar(45) NOT NULL,
  `ShortName` varchar(10) NOT NULL,
  `station_id` varchar(5) NOT NULL,
  `BranchLocation` int(11) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `CityType` varchar(20) DEFAULT 'Allied',
  PRIMARY KEY (`Code`),
  KEY `fk_city_Province_idx` (`ProvCode`),
  KEY `fk_city_Country_idx` (`CountryCode`),
  KEY `fk_city_RZone_idx` (`RZoneCode`)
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

/*Table structure for table `hr_employeepersonaldetail` */

DROP TABLE IF EXISTS `hr_employeepersonaldetail`;

CREATE TABLE `hr_employeepersonaldetail` (
  `EMP_NO` varchar(14) NOT NULL,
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
  `BLOOD_GRP` varchar(20) DEFAULT NULL,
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
  `IsExecutive` bit(1) DEFAULT b'0',
  `IsFiler` bit(1) DEFAULT b'0',
  PRIMARY KEY (`EMP_NO`),
  KEY `fkCountryCode_idx` (`P_COUNTRY_CODE`),
  KEY `fkpCityCode_idx` (`P_CITY_CODE`),
  KEY `fktCountryCode_idx` (`T_CITY_CODE`),
  KEY `fktCountryCode_idx1` (`T_COUNTRY_CODE`),
  KEY `fkbCityCode_idx` (`BIRTH_CITY_CODE`),
  KEY `fkbCountryCode` (`BIRTH_COUNTRY_CODE`),
  KEY `FK_hr_employeepersonaldetail_replace` (`emp_replace`),
  KEY `APPOINT_DATE` (`APPOINT_DATE`),
  KEY `LEFT_DATE` (`LEFT_DATE`)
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

/*Table structure for table `temp_soa` */

DROP TABLE IF EXISTS `temp_soa`;

CREATE TABLE `temp_soa` (
  `cn_number` text
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
