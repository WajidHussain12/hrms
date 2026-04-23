/*
SQLyog Ultimate v13.1.1 (64 bit)
MySQL - 8.0.27-commercial : Database - lcs_hr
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

/*Table structure for table ` is_final_commission_process` */

DROP TABLE IF EXISTS ` is_final_commission_process`;

CREATE TABLE ` is_final_commission_process` (
  `ID` bigint NOT NULL AUTO_INCREMENT,
  `CityID` varchar(3) NOT NULL,
  `Month` int NOT NULL,
  `Year` int NOT NULL,
  `CreatedBy` int NOT NULL,
  `CreatedDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `adjusment_policy` */

DROP TABLE IF EXISTS `adjusment_policy`;

CREATE TABLE `adjusment_policy` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Adjusment` varchar(150) DEFAULT NULL,
  `Remarks` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `allemps` */

DROP TABLE IF EXISTS `allemps`;

CREATE TABLE `allemps` (
  `EMP_NO` varchar(14) NOT NULL,
  KEY `ALL_EMP` (`EMP_NO`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `allot_multiple_locations` */

DROP TABLE IF EXISTS `allot_multiple_locations`;

CREATE TABLE `allot_multiple_locations` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Emp_no` varchar(14) NOT NULL,
  `LocationId` int NOT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT CURRENT_TIMESTAMP,
  `UpdateBy` int DEFAULT NULL,
  `Updateddate` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `composite` (`Emp_no`,`LocationId`)
) ENGINE=InnoDB AUTO_INCREMENT=97476 DEFAULT CHARSET=latin1;

/*Table structure for table `asif_data_sept_oct` */

DROP TABLE IF EXISTS `asif_data_sept_oct`;

CREATE TABLE `asif_data_sept_oct` (
  `cn_ar` text,
  `origin_city_id` bigint DEFAULT NULL,
  `RC_date` date DEFAULT NULL,
  `status_code` text,
  `cour_id` text,
  `cour_name` text,
  `clnt_id` text,
  `company_id` bigint DEFAULT NULL,
  `shipment_name` text,
  `brand_name` text,
  `shipment_address` text,
  `emp_no` text,
  `employee_name` text,
  `courier_type` text,
  `Category` text,
  `Subcategory` text,
  `Rate_per_Shipment_Rs` double DEFAULT NULL,
  `Project_Staff` double DEFAULT NULL,
  `Retail_Staff` double DEFAULT NULL,
  `Pickup_Leopard` double DEFAULT NULL,
  `Pickup_Backend` double DEFAULT NULL,
  `OPS_Backend` double DEFAULT NULL,
  `BM_Sup_Mngr` double DEFAULT NULL,
  `CITY_NAME` text,
  `ZONE_NAME` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `audit_trail_hr_advance_salary` */

DROP TABLE IF EXISTS `audit_trail_hr_advance_salary`;

CREATE TABLE `audit_trail_hr_advance_salary` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(6) DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(1) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `approvedby` varchar(3) DEFAULT NULL,
  `approveddate` datetime DEFAULT NULL,
  `lPrintDate` datetime DEFAULT NULL,
  `Code_new` varchar(6) DEFAULT NULL,
  `emp_no_new` varchar(14) DEFAULT NULL,
  `Year_new` int DEFAULT NULL,
  `Month_new` int DEFAULT NULL,
  `Amount_new` decimal(10,2) DEFAULT NULL,
  `status_new` varchar(1) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `approvedby_new` varchar(3) DEFAULT NULL,
  `approveddate_new` datetime DEFAULT NULL,
  `lPrintDate_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=281530 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_advance_salary';

/*Table structure for table `audit_trail_hr_codcommission` */

DROP TABLE IF EXISTS `audit_trail_hr_codcommission`;

CREATE TABLE `audit_trail_hr_codcommission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `Cour_id` varchar(5) DEFAULT NULL,
  `City` varchar(45) DEFAULT NULL,
  `Commission` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `year_new` int DEFAULT NULL,
  `month_new` int DEFAULT NULL,
  `Cour_id_new` varchar(5) DEFAULT NULL,
  `City_new` varchar(45) DEFAULT NULL,
  `Commission_new` int DEFAULT NULL,
  `CreatedDate_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=576454 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_codcommission';

/*Table structure for table `audit_trail_hr_commissionprocess` */

DROP TABLE IF EXISTS `audit_trail_hr_commissionprocess`;

CREATE TABLE `audit_trail_hr_commissionprocess` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `citycode` varchar(3) DEFAULT NULL,
  `Cour_id` varchar(5) DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `DOM_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_DLD` int DEFAULT NULL,
  `PMCL` int DEFAULT NULL,
  `INTL_CREDIT` decimal(8,2) DEFAULT NULL,
  `Porter` int DEFAULT NULL,
  `COD` int DEFAULT NULL,
  `OVERNIGHT` decimal(8,2) DEFAULT NULL,
  `YB1KG` decimal(8,2) DEFAULT NULL,
  `YB2KG` decimal(8,2) DEFAULT NULL,
  `YB5KG` decimal(8,2) DEFAULT NULL,
  `YB10KG` decimal(8,2) DEFAULT NULL,
  `YB25KG` decimal(8,2) DEFAULT NULL,
  `FLAYER` decimal(8,2) DEFAULT NULL,
  `DETAIN` decimal(8,2) DEFAULT NULL,
  `OVERLAND` decimal(8,2) DEFAULT NULL,
  `PREPAID` decimal(8,2) DEFAULT NULL,
  `LOVELINE` decimal(8,2) DEFAULT NULL,
  `INTL_CASH` decimal(8,2) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `Year_new` int DEFAULT NULL,
  `Month_new` int DEFAULT NULL,
  `citycode_new` varchar(3) DEFAULT NULL,
  `Cour_id_new` varchar(5) DEFAULT NULL,
  `emp_no_new` varchar(14) DEFAULT NULL,
  `DOM_CREDIT_new` decimal(8,2) DEFAULT NULL,
  `LOCAL_CREDIT_new` decimal(8,2) DEFAULT NULL,
  `LOCAL_DLD_new` int DEFAULT NULL,
  `PMCL_new` int DEFAULT NULL,
  `INTL_CREDIT_new` decimal(8,2) DEFAULT NULL,
  `Porter_new` int DEFAULT NULL,
  `COD_new` int DEFAULT NULL,
  `OVERNIGHT_new` decimal(8,2) DEFAULT NULL,
  `YB1KG_new` decimal(8,2) DEFAULT NULL,
  `YB2KG_new` decimal(8,2) DEFAULT NULL,
  `YB5KG_new` decimal(8,2) DEFAULT NULL,
  `YB10KG_new` decimal(8,2) DEFAULT NULL,
  `YB25KG_new` decimal(8,2) DEFAULT NULL,
  `FLAYER_new` decimal(8,2) DEFAULT NULL,
  `DETAIN_new` decimal(8,2) DEFAULT NULL,
  `OVERLAND_new` decimal(8,2) DEFAULT NULL,
  `PREPAID_new` decimal(8,2) DEFAULT NULL,
  `LOVELINE_new` decimal(8,2) DEFAULT NULL,
  `INTL_CASH_new` decimal(8,2) DEFAULT NULL,
  `CreatedDate_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1558995 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_commissionprocess';

/*Table structure for table `audit_trail_hr_employee_extras_fixed` */

DROP TABLE IF EXISTS `audit_trail_hr_employee_extras_fixed`;

CREATE TABLE `audit_trail_hr_employee_extras_fixed` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(6) DEFAULT NULL,
  `Emp_no` varchar(14) DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `Code_new` varchar(6) DEFAULT NULL,
  `Emp_no_new` varchar(14) DEFAULT NULL,
  `FromDate_new` datetime DEFAULT NULL,
  `ToDate_new` datetime DEFAULT NULL,
  `Amount_new` decimal(10,2) DEFAULT NULL,
  `Comments_new` varchar(45) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4347 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_employee_extras_fixed';

/*Table structure for table `audit_trail_hr_employee_parttime` */

DROP TABLE IF EXISTS `audit_trail_hr_employee_parttime`;

CREATE TABLE `audit_trail_hr_employee_parttime` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(6) DEFAULT NULL,
  `Emp_no` varchar(14) DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `Code_new` varchar(6) DEFAULT NULL,
  `Emp_no_new` varchar(14) DEFAULT NULL,
  `FromDate_new` datetime DEFAULT NULL,
  `ToDate_new` datetime DEFAULT NULL,
  `Amount_new` decimal(10,2) DEFAULT NULL,
  `Comments_new` varchar(45) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2146 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_employee_parttime';

/*Table structure for table `audit_trail_hr_employeead_details` */

DROP TABLE IF EXISTS `audit_trail_hr_employeead_details`;

CREATE TABLE `audit_trail_hr_employeead_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(6) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `AD_Code` varchar(6) DEFAULT NULL,
  `EffectiveFrom` datetime DEFAULT NULL,
  `EffectiveTo` datetime DEFAULT NULL,
  `AD_Year` int DEFAULT NULL,
  `Current_Flag` varchar(10) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `Code_new` varchar(6) DEFAULT NULL,
  `Emp_No_new` varchar(14) DEFAULT NULL,
  `AD_Code_new` varchar(6) DEFAULT NULL,
  `EffectiveFrom_new` datetime DEFAULT NULL,
  `EffectiveTo_new` datetime DEFAULT NULL,
  `AD_Year_new` int DEFAULT NULL,
  `Current_Flag_new` varchar(10) DEFAULT NULL,
  `Comments_new` varchar(45) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19404 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_employeead_details';

/*Table structure for table `audit_trail_hr_employeeextras` */

DROP TABLE IF EXISTS `audit_trail_hr_employeeextras`;

CREATE TABLE `audit_trail_hr_employeeextras` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(6) DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `Extra_type` varchar(3) DEFAULT NULL,
  `Value` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(260) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_by` datetime DEFAULT NULL,
  `Code_new` varchar(6) DEFAULT NULL,
  `emp_no_new` varchar(14) DEFAULT NULL,
  `Year_new` int DEFAULT NULL,
  `Month_new` int DEFAULT NULL,
  `Extra_type_new` varchar(3) DEFAULT NULL,
  `Value_new` decimal(10,2) DEFAULT NULL,
  `Comments_new` varchar(260) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_by_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4424872 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_employeeextras';

/*Table structure for table `audit_trail_hr_employeefueldetails` */

DROP TABLE IF EXISTS `audit_trail_hr_employeefueldetails`;

CREATE TABLE `audit_trail_hr_employeefueldetails` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(6) DEFAULT NULL,
  `Fcode` varchar(3) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `Fuel_Pday` decimal(7,2) DEFAULT NULL,
  `Fuel_Mode` varchar(2) DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `Code_new` varchar(6) DEFAULT NULL,
  `Fcode_new` varchar(3) DEFAULT NULL,
  `Emp_No_new` varchar(14) DEFAULT NULL,
  `Fuel_Pday_new` decimal(7,2) DEFAULT NULL,
  `Fuel_Mode_new` varchar(2) DEFAULT NULL,
  `FromDate_new` datetime DEFAULT NULL,
  `ToDate_new` datetime DEFAULT NULL,
  `Comments_new` varchar(45) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=37155 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_employeefueldetails';

/*Table structure for table `audit_trail_hr_employeeloandeduction` */

DROP TABLE IF EXISTS `audit_trail_hr_employeeloandeduction`;

CREATE TABLE `audit_trail_hr_employeeloandeduction` (
  `id` int NOT NULL AUTO_INCREMENT,
  `LDed_No` varchar(10) DEFAULT NULL,
  `LD_No` varchar(10) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `LoanCode` varchar(10) DEFAULT NULL,
  `DeductionDate` datetime DEFAULT NULL,
  `DeductionAmount` decimal(20,2) DEFAULT NULL,
  `Balance` decimal(20,2) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `LDed_No_new` varchar(10) DEFAULT NULL,
  `LD_No_new` varchar(10) DEFAULT NULL,
  `Emp_No_new` varchar(14) DEFAULT NULL,
  `LoanCode_new` varchar(10) DEFAULT NULL,
  `DeductionDate_new` datetime DEFAULT NULL,
  `DeductionAmount_new` decimal(20,2) DEFAULT NULL,
  `Balance_new` decimal(20,2) DEFAULT NULL,
  `Comments_new` varchar(45) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27837 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_employeeloandeduction';

/*Table structure for table `audit_trail_hr_employeeloandisbursed` */

DROP TABLE IF EXISTS `audit_trail_hr_employeeloandisbursed`;

CREATE TABLE `audit_trail_hr_employeeloandisbursed` (
  `id` int NOT NULL AUTO_INCREMENT,
  `LD_No` varchar(10) DEFAULT NULL,
  `LR_No` varchar(10) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `LoanCode` varchar(3) DEFAULT NULL,
  `DisbursedDate` datetime DEFAULT NULL,
  `Reason` varchar(45) DEFAULT NULL,
  `DisbursedAmount` decimal(20,2) DEFAULT NULL,
  `DeductionInstallments` int DEFAULT NULL,
  `DeductionStartDate` datetime DEFAULT NULL,
  `AppAuth_PersonName` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `LD_No_new` varchar(10) DEFAULT NULL,
  `LR_No_new` varchar(10) DEFAULT NULL,
  `Emp_No_new` varchar(14) DEFAULT NULL,
  `LoanCode_new` varchar(3) DEFAULT NULL,
  `DisbursedDate_new` datetime DEFAULT NULL,
  `Reason_new` varchar(45) DEFAULT NULL,
  `DisbursedAmount_new` decimal(20,2) DEFAULT NULL,
  `DeductionInstallments_new` int DEFAULT NULL,
  `DeductionStartDate_new` datetime DEFAULT NULL,
  `AppAuth_PersonName_new` varchar(45) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6672 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_employeeloandisbursed';

/*Table structure for table `audit_trail_hr_employeeloanrequest` */

DROP TABLE IF EXISTS `audit_trail_hr_employeeloanrequest`;

CREATE TABLE `audit_trail_hr_employeeloanrequest` (
  `id` int NOT NULL AUTO_INCREMENT,
  `LR_No` varchar(10) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `LoanCode` varchar(10) DEFAULT NULL,
  `RequestDate` datetime DEFAULT NULL,
  `Reason` varchar(45) DEFAULT NULL,
  `RequestAmount` decimal(20,2) DEFAULT NULL,
  `RequestInstallments` int DEFAULT NULL,
  `AppAuth_PersonName` varchar(45) DEFAULT NULL,
  `Status` varchar(1) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `LR_No_new` varchar(10) DEFAULT NULL,
  `Emp_No_new` varchar(14) DEFAULT NULL,
  `LoanCode_new` varchar(10) DEFAULT NULL,
  `RequestDate_new` datetime DEFAULT NULL,
  `Reason_new` varchar(45) DEFAULT NULL,
  `RequestAmount_new` decimal(20,2) DEFAULT NULL,
  `RequestInstallments_new` int DEFAULT NULL,
  `AppAuth_PersonName_new` varchar(45) DEFAULT NULL,
  `Status_new` varchar(1) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31829 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_employeeloanrequest';

/*Table structure for table `audit_trail_hr_employeesalarydetails` */

DROP TABLE IF EXISTS `audit_trail_hr_employeesalarydetails`;

CREATE TABLE `audit_trail_hr_employeesalarydetails` (
  `id` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(6) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `SalaryAmount` decimal(10,0) DEFAULT NULL,
  `EffectiveFrom` datetime DEFAULT NULL,
  `EffectiveTo` datetime DEFAULT NULL,
  `SalaryYear` int DEFAULT NULL,
  `IncrementAmount` decimal(10,0) DEFAULT NULL,
  `Current_Flag` varchar(10) DEFAULT NULL,
  `AmtCash` decimal(20,3) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `Code_new` varchar(6) DEFAULT NULL,
  `Emp_No_new` varchar(14) DEFAULT NULL,
  `SalaryAmount_new` decimal(10,0) DEFAULT NULL,
  `EffectiveFrom_new` datetime DEFAULT NULL,
  `EffectiveTo_new` datetime DEFAULT NULL,
  `SalaryYear_new` int DEFAULT NULL,
  `IncrementAmount_new` decimal(10,0) DEFAULT NULL,
  `Current_Flag_new` varchar(10) DEFAULT NULL,
  `AmtCash_new` decimal(20,3) DEFAULT NULL,
  `Comments_new` varchar(45) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9470 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_employeesalarydetails';

/*Table structure for table `audit_trail_hr_increment` */

DROP TABLE IF EXISTS `audit_trail_hr_increment`;

CREATE TABLE `audit_trail_hr_increment` (
  `trail_id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(8) DEFAULT NULL,
  `ID` varchar(14) DEFAULT NULL,
  `flag` varchar(1) DEFAULT NULL,
  `Type` varchar(1) DEFAULT NULL,
  `City_id` varchar(3) DEFAULT NULL,
  `fromDate` datetime DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(200) DEFAULT NULL,
  `IncStatusId` int DEFAULT '1',
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `code_new` varchar(8) DEFAULT NULL,
  `ID_new` varchar(14) DEFAULT NULL,
  `flag_new` varchar(1) DEFAULT NULL,
  `Type_new` varchar(1) DEFAULT NULL,
  `City_id_new` varchar(3) DEFAULT NULL,
  `fromDate_new` datetime DEFAULT NULL,
  `Amount_new` decimal(10,2) DEFAULT NULL,
  `Comments_new` varchar(200) DEFAULT NULL,
  `IncStatusId_new` int DEFAULT '1',
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`trail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10357 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_increment';

/*Table structure for table `audit_trail_hr_penalty_fine` */

DROP TABLE IF EXISTS `audit_trail_hr_penalty_fine`;

CREATE TABLE `audit_trail_hr_penalty_fine` (
  `trail_id` int NOT NULL AUTO_INCREMENT,
  `ID` varchar(6) DEFAULT NULL,
  `code` varchar(14) DEFAULT NULL,
  `city_id` varchar(3) DEFAULT NULL,
  `flag` varchar(1) DEFAULT NULL,
  `Type` varchar(2) DEFAULT NULL,
  `FineDate` datetime DEFAULT NULL,
  `Remarks` varchar(200) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `ID_new` varchar(6) DEFAULT NULL,
  `code_new` varchar(14) DEFAULT NULL,
  `city_id_new` varchar(3) DEFAULT NULL,
  `flag_new` varchar(1) DEFAULT NULL,
  `Type_new` varchar(2) DEFAULT NULL,
  `FineDate_new` datetime DEFAULT NULL,
  `Remarks_new` varchar(200) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `amount_new` decimal(10,2) DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`trail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=772128 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_penalty_fine';

/*Table structure for table `audit_trail_hr_salaryprocessed_dtl` */

DROP TABLE IF EXISTS `audit_trail_hr_salaryprocessed_dtl`;

CREATE TABLE `audit_trail_hr_salaryprocessed_dtl` (
  `trail_id` int NOT NULL AUTO_INCREMENT,
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `Description` varchar(300) DEFAULT NULL,
  `Amount` decimal(10,4) DEFAULT NULL,
  `Deduction_Type` varchar(2) DEFAULT NULL,
  `type` varchar(1) DEFAULT NULL,
  `Allow_Code` varchar(45) DEFAULT NULL,
  `glcode` varchar(45) DEFAULT NULL,
  `SalaryYear_new` int DEFAULT NULL,
  `SalaryMonth_new` int DEFAULT NULL,
  `emp_no_new` varchar(14) DEFAULT NULL,
  `Description_new` varchar(300) DEFAULT NULL,
  `Amount_new` decimal(12,4) DEFAULT NULL,
  `Deduction_Type_new` varchar(2) DEFAULT NULL,
  `type_new` varchar(1) DEFAULT NULL,
  `Allow_Code_new` varchar(45) DEFAULT NULL,
  `glcode_new` varchar(45) DEFAULT NULL,
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`trail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_salaryprocessed_dtl';

/*Table structure for table `audit_trail_hr_salaryprocessed_hdr` */

DROP TABLE IF EXISTS `audit_trail_hr_salaryprocessed_hdr`;

CREATE TABLE `audit_trail_hr_salaryprocessed_hdr` (
  `trail_id` int NOT NULL AUTO_INCREMENT,
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `Dept` varchar(4) DEFAULT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,4) DEFAULT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,4) DEFAULT NULL,
  `OT_Amount` decimal(10,4) DEFAULT NULL,
  `PT_Amount` decimal(10,4) DEFAULT NULL,
  `extra_hours` decimal(10,4) DEFAULT NULL,
  `extra_hours_amt` decimal(10,4) DEFAULT NULL,
  `extra_days` decimal(10,4) DEFAULT NULL,
  `extra_days_amt` decimal(12,4) DEFAULT NULL,
  `extra_fuel` decimal(10,4) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,4) DEFAULT NULL,
  `Extra_amount` decimal(10,4) DEFAULT NULL,
  `Fuel_pday` decimal(10,4) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(12,4) DEFAULT NULL,
  `CommAmount` decimal(10,4) DEFAULT NULL,
  `Allowances` decimal(10,4) DEFAULT NULL,
  `deductions` decimal(10,4) DEFAULT NULL,
  `Loan` decimal(10,4) DEFAULT NULL,
  `loan_balance` decimal(12,4) DEFAULT NULL,
  `Advance` decimal(18,4) DEFAULT NULL,
  `Tax` decimal(10,4) DEFAULT NULL,
  `GrossPay` decimal(12,4) DEFAULT NULL,
  `Total_Deduction` decimal(10,4) DEFAULT NULL,
  `NetPay` decimal(12,4) DEFAULT NULL,
  `CashPayment` decimal(10,4) DEFAULT NULL,
  `amount_bank` decimal(12,4) DEFAULT NULL,
  `amount_cash` decimal(12,4) DEFAULT NULL,
  `Payment_Mode` varchar(100) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `IsPrint` tinyint(1) DEFAULT '0',
  `IsPaid` tinyint(1) DEFAULT '0',
  `createdStation` int DEFAULT NULL,
  `CreatedLocation` int DEFAULT NULL,
  `Type` varchar(1) DEFAULT NULL,
  `IsViewable` tinyint(1) DEFAULT '0',
  `IsProcessed` tinyint(1) DEFAULT '0',
  `error` varchar(40) DEFAULT NULL,
  `isShiftedtoarrears` tinyint(1) DEFAULT '0',
  `Arrears` decimal(10,2) DEFAULT NULL,
  `dupCount` int DEFAULT NULL,
  `IsReverse` tinyint(1) DEFAULT '0',
  `Pvtype` varchar(5) DEFAULT NULL,
  `IsReprocessed` tinyint(1) DEFAULT '0',
  `IsCPVMade` tinyint(1) DEFAULT '0',
  `IsBPVMade` tinyint(1) DEFAULT '0',
  `CPVCount` tinyint(1) DEFAULT '0',
  `SalaryYear_new` int DEFAULT NULL,
  `SalaryMonth_new` int DEFAULT NULL,
  `Emp_No_new` varchar(14) DEFAULT NULL,
  `Dept_new` varchar(4) DEFAULT NULL,
  `SalaryProcessedDate_new` datetime DEFAULT NULL,
  `BasicSalary_new` decimal(10,4) DEFAULT NULL,
  `WorkedDays_new` int DEFAULT NULL,
  `currentsalary_new` decimal(10,4) DEFAULT NULL,
  `AbsentDays_new` int DEFAULT NULL,
  `RAbsentDays_new` int DEFAULT NULL,
  `Absent_amt_new` decimal(10,4) DEFAULT NULL,
  `OT_Amount_new` decimal(10,4) DEFAULT NULL,
  `PT_Amount_new` decimal(10,4) DEFAULT NULL,
  `extra_hours_new` decimal(10,4) DEFAULT NULL,
  `extra_hours_amt_new` decimal(10,4) DEFAULT NULL,
  `extra_days_new` decimal(10,4) DEFAULT NULL,
  `extra_days_amt_new` decimal(12,4) DEFAULT NULL,
  `extra_fuel_new` decimal(10,4) DEFAULT NULL,
  `extra_fuel_amt_new` decimal(10,4) DEFAULT NULL,
  `Extra_amount_new` decimal(10,4) DEFAULT NULL,
  `Fuel_pday_new` decimal(10,4) DEFAULT NULL,
  `Fuel_days_new` int DEFAULT NULL,
  `Fuel_Amount_new` decimal(12,4) DEFAULT NULL,
  `CommAmount_new` decimal(10,4) DEFAULT NULL,
  `Allowances_new` decimal(10,4) DEFAULT NULL,
  `deductions_new` decimal(10,4) DEFAULT NULL,
  `Loan_new` decimal(10,4) DEFAULT NULL,
  `loan_balance_new` decimal(12,4) DEFAULT NULL,
  `Advance_new` decimal(10,4) DEFAULT NULL,
  `Tax_new` decimal(10,4) DEFAULT NULL,
  `GrossPay_new` decimal(12,4) DEFAULT NULL,
  `Total_Deduction_new` decimal(10,4) DEFAULT NULL,
  `NetPay_new` decimal(12,4) DEFAULT NULL,
  `CashPayment_new` decimal(10,4) DEFAULT NULL,
  `amount_bank_new` decimal(12,4) DEFAULT NULL,
  `amount_cash_new` decimal(12,4) DEFAULT NULL,
  `Payment_Mode_new` varchar(100) DEFAULT NULL,
  `Comments_new` varchar(45) DEFAULT NULL,
  `CreatedBy_new` varchar(3) DEFAULT NULL,
  `Created_Date_new` datetime DEFAULT NULL,
  `UpdatedBy_new` varchar(3) DEFAULT NULL,
  `Updated_Date_new` datetime DEFAULT NULL,
  `IsPrint_new` tinyint(1) DEFAULT '0',
  `IsPaid_new` tinyint(1) DEFAULT '0',
  `createdStation_new` int DEFAULT NULL,
  `CreatedLocation_new` int DEFAULT NULL,
  `Type_new` varchar(1) DEFAULT NULL,
  `IsViewable_new` tinyint(1) DEFAULT '0',
  `IsProcessed_new` tinyint(1) DEFAULT '0',
  `error_new` varchar(40) DEFAULT NULL,
  `isShiftedtoarrears_new` tinyint(1) DEFAULT '0',
  `Arrears_new` decimal(10,2) DEFAULT NULL,
  `dupCount_new` int DEFAULT NULL,
  `IsReverse_new` tinyint(1) DEFAULT '0',
  `Pvtype_new` varchar(5) DEFAULT NULL,
  `IsReprocessed_new` tinyint(1) DEFAULT '0',
  `IsCPVMade_new` tinyint(1) DEFAULT '0',
  `IsBPVMade_new` tinyint(1) DEFAULT '0',
  `CPVCount_new` tinyint(1) DEFAULT '0',
  `updated_dates` datetime DEFAULT NULL,
  `entrytype` varchar(25) DEFAULT NULL,
  PRIMARY KEY (`trail_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2147483647 DEFAULT CHARSET=utf8mb3 CONNECTION='mysql://testing:1234@192.168.0.11:3306/audit/audit_trail_hr_salaryprocessed_hdr';

/*Table structure for table `audittrail` */

DROP TABLE IF EXISTS `audittrail`;

CREATE TABLE `audittrail` (
  `TableName` varchar(250) DEFAULT NULL,
  `Values` text,
  `Date` datetime DEFAULT NULL,
  `OptType` varchar(1) DEFAULT NULL,
  `TblPk` varchar(500) DEFAULT NULL,
  `UserID` varchar(3) DEFAULT NULL,
  `UserName` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Table structure for table `backup_hr_employeead_details` */

DROP TABLE IF EXISTS `backup_hr_employeead_details`;

CREATE TABLE `backup_hr_employeead_details` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `AD_Code` varchar(6) NOT NULL,
  `EffectiveFrom` datetime DEFAULT NULL,
  `EffectiveTo` datetime DEFAULT NULL,
  `AD_Year` int DEFAULT NULL,
  `Current_Flag` varchar(10) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `bicommissiondata` */

DROP TABLE IF EXISTS `bicommissiondata`;

CREATE TABLE `bicommissiondata` (
  `IncentiveType` varchar(50) DEFAULT NULL,
  `IncentiveDescription` varchar(150) NOT NULL,
  `StationID` varchar(5) NOT NULL,
  `CourierID` varchar(6) DEFAULT NULL,
  `EMPNo` varchar(14) NOT NULL,
  `IncentiveAmount` decimal(12,2) NOT NULL,
  `month` int NOT NULL,
  `year` int NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `calendar` */

DROP TABLE IF EXISTS `calendar`;

CREATE TABLE `calendar` (
  `DATE` date DEFAULT NULL,
  `EmpNo` varchar(14) DEFAULT NULL,
  KEY `emp` (`EmpNo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `calendar_dates` */

DROP TABLE IF EXISTS `calendar_dates`;

CREATE TABLE `calendar_dates` (
  `date` date NOT NULL,
  PRIMARY KEY (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `checktimeinout` */

DROP TABLE IF EXISTS `checktimeinout`;

CREATE TABLE `checktimeinout` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `DRecID` int NOT NULL,
  `IDCardNo` varchar(14) NOT NULL,
  `isPass` bit(1) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `TimeStamp` varchar(100) NOT NULL,
  `CreatedOn` datetime NOT NULL,
  `PunchTime` datetime NOT NULL,
  `Location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`DRecID`,`IDCardNo`,`TimeStamp`,`CreatedOn`,`PunchTime`),
  KEY `ID` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=307188815 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `checktimeinout_20260317_backup` */

DROP TABLE IF EXISTS `checktimeinout_20260317_backup`;

CREATE TABLE `checktimeinout_20260317_backup` (
  `ID` int NOT NULL DEFAULT '0',
  `DRecID` int NOT NULL,
  `IDCardNo` varchar(14) NOT NULL,
  `isPass` bit(1) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `TimeStamp` varchar(100) NOT NULL,
  `CreatedOn` datetime NOT NULL,
  `PunchTime` datetime NOT NULL,
  `Location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `checktimeinout_backup_20251127` */

DROP TABLE IF EXISTS `checktimeinout_backup_20251127`;

CREATE TABLE `checktimeinout_backup_20251127` (
  `ID` int NOT NULL DEFAULT '0',
  `DRecID` int NOT NULL,
  `IDCardNo` varchar(14) NOT NULL,
  `isPass` bit(1) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `TimeStamp` varchar(100) NOT NULL,
  `CreatedOn` datetime NOT NULL,
  `PunchTime` datetime NOT NULL,
  `Location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `checktimeinout_backup_20251128` */

DROP TABLE IF EXISTS `checktimeinout_backup_20251128`;

CREATE TABLE `checktimeinout_backup_20251128` (
  `ID` int NOT NULL DEFAULT '0',
  `DRecID` int NOT NULL,
  `IDCardNo` varchar(14) NOT NULL,
  `isPass` bit(1) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `TimeStamp` varchar(100) NOT NULL,
  `CreatedOn` datetime NOT NULL,
  `PunchTime` datetime NOT NULL,
  `Location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `checktimeinout_backup_20251217` */

DROP TABLE IF EXISTS `checktimeinout_backup_20251217`;

CREATE TABLE `checktimeinout_backup_20251217` (
  `ID` int NOT NULL DEFAULT '0',
  `DRecID` int NOT NULL,
  `IDCardNo` varchar(14) NOT NULL,
  `isPass` bit(1) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `TimeStamp` varchar(100) NOT NULL,
  `CreatedOn` datetime NOT NULL,
  `PunchTime` datetime NOT NULL,
  `Location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `clients` */

DROP TABLE IF EXISTS `clients`;

CREATE TABLE `clients` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Station_id` varchar(7) DEFAULT NULL,
  `ClientId` varchar(7) DEFAULT NULL,
  `ClientName` varchar(150) DEFAULT NULL,
  `Industryid` int DEFAULT NULL,
  `Industry` varchar(150) DEFAULT NULL,
  `ParentCode` varchar(50) DEFAULT NULL,
  `ParentName` varchar(150) DEFAULT NULL,
  `Type` varchar(50) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `Index_1` (`ClientId`),
  KEY `Index_2` (`Station_id`)
) ENGINE=InnoDB AUTO_INCREMENT=68455 DEFAULT CHARSET=latin1;

/*Table structure for table `cod_bhund_feb_2026` */

DROP TABLE IF EXISTS `cod_bhund_feb_2026`;

CREATE TABLE `cod_bhund_feb_2026` (
  `cn_number` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `consignment_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `consignment_phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `consignment_address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `shipment_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brand_name` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipment_phone` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipment_address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `collect_amount` float DEFAULT '0',
  `book_date` datetime DEFAULT NULL,
  `activity` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_sms_send` tinyint(1) NOT NULL DEFAULT '0',
  `dest_city_id` int unsigned DEFAULT NULL,
  `origin_city_id` int unsigned DEFAULT NULL,
  `shipment_type_id` int unsigned DEFAULT NULL,
  `booked_packet_no_piece` int unsigned DEFAULT NULL,
  `booked_packet_weight` int unsigned DEFAULT NULL,
  `company_id` int unsigned DEFAULT NULL,
  `Booked_Packet_Id` double DEFAULT NULL,
  `client_id` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_location` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `vendor_flg` tinyint(1) DEFAULT NULL,
  `order_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_cn` varchar(13) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `sysdate_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `lut` double DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `cod_bhund_feb_2026_count` */

DROP TABLE IF EXISTS `cod_bhund_feb_2026_count`;

CREATE TABLE `cod_bhund_feb_2026_count` (
  `Arivl_Dest` varchar(5) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `cn_count` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `cod_bhund_feb_com_2026` */

DROP TABLE IF EXISTS `cod_bhund_feb_com_2026`;

CREATE TABLE `cod_bhund_feb_com_2026` (
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `CnCount` bigint NOT NULL DEFAULT '0',
  `CODAmt` bigint NOT NULL DEFAULT '0',
  `Bonus` decimal(27,4) DEFAULT NULL,
  `Deduction` decimal(27,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `cod_prepaid_commission` */

DROP TABLE IF EXISTS `cod_prepaid_commission`;

CREATE TABLE `cod_prepaid_commission` (
  `CN` varchar(15) DEFAULT NULL,
  `CourierID` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `StationID` varchar(5) DEFAULT NULL,
  `Courier_Date` date DEFAULT NULL,
  `IsMatch` bit(1) DEFAULT b'0',
  `Created_Date` datetime DEFAULT CURRENT_TIMESTAMP,
  `IncentiveProcessDate` datetime DEFAULT NULL,
  `Created_By` int DEFAULT NULL,
  UNIQUE KEY `UniqueKey` (`CN`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `cod_returnshipments` */

DROP TABLE IF EXISTS `cod_returnshipments`;

CREATE TABLE `cod_returnshipments` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `Arvl_Dest` varchar(7) DEFAULT NULL,
  `CourierID` varchar(7) DEFAULT NULL,
  `AC` int DEFAULT '0',
  `PN` int DEFAULT '0',
  `RN` int DEFAULT '0',
  `NR` int DEFAULT '0',
  `IT` int DEFAULT '0',
  `DW` int DEFAULT '0',
  `DR` int DEFAULT '0',
  `DS` int DEFAULT '0',
  `DV` int DEFAULT '0',
  `RT_Packet` int DEFAULT '0',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=152356 DEFAULT CHARSET=latin1;

/*Table structure for table `cod_returnshipments_new1` */

DROP TABLE IF EXISTS `cod_returnshipments_new1`;

CREATE TABLE `cod_returnshipments_new1` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `Arvl_Dest` varchar(7) DEFAULT NULL,
  `CourierID` varchar(7) DEFAULT NULL,
  `AC` int DEFAULT '0',
  `PN` int DEFAULT '0',
  `RN` int DEFAULT '0',
  `NR` int DEFAULT '0',
  `IT` int DEFAULT '0',
  `DW` int DEFAULT '0',
  `DR` int DEFAULT '0',
  `DS` int DEFAULT '0',
  `DV` int DEFAULT '0',
  `RT_Packet` int DEFAULT '0',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `cod_returnshipments_test` */

DROP TABLE IF EXISTS `cod_returnshipments_test`;

CREATE TABLE `cod_returnshipments_test` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `Arvl_Dest` varchar(7) DEFAULT NULL,
  `CourierID` varchar(7) DEFAULT NULL,
  `AC` int DEFAULT '0',
  `PN` int DEFAULT '0',
  `RN` int DEFAULT '0',
  `NR` int DEFAULT '0',
  `IT` int DEFAULT '0',
  `DW` int DEFAULT '0',
  `DR` int DEFAULT '0',
  `DS` int DEFAULT '0',
  `DV` int DEFAULT '0',
  `RT_Packet` int DEFAULT '0',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=55270 DEFAULT CHARSET=latin1;

/*Table structure for table `cod_upfront_nov` */

DROP TABLE IF EXISTS `cod_upfront_nov`;

CREATE TABLE `cod_upfront_nov` (
  `id` double NOT NULL DEFAULT '0',
  `CN_NUMBER` varchar(15) NOT NULL,
  `SHORT_CN` varchar(13) NOT NULL,
  `Arvl_Origin` varchar(5) DEFAULT NULL,
  `ARVL_DEST` varchar(5) NOT NULL,
  `PCS` decimal(5,0) DEFAULT NULL,
  `WEIGHT` decimal(8,0) DEFAULT NULL,
  `COURIER_ID` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(35) DEFAULT NULL,
  `COUR_DATE` date DEFAULT NULL,
  `Cour_Time` varchar(10) DEFAULT NULL,
  `Cod_Amount` varchar(10) DEFAULT NULL,
  `Upfront_Amount` varchar(10) DEFAULT NULL,
  `REMARKS` varchar(100) DEFAULT NULL,
  `USER_ID` varchar(6) DEFAULT NULL,
  `ACTIVITY_DATE` date DEFAULT NULL,
  `ACTIVITY_TIME` varchar(8) DEFAULT NULL,
  `SysDate_Time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY `idx_cn_dest_date` (`CN_NUMBER`,`ARVL_DEST`,`COUR_DATE`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `cod_upfront_oct` */

DROP TABLE IF EXISTS `cod_upfront_oct`;

CREATE TABLE `cod_upfront_oct` (
  `id` double NOT NULL DEFAULT '0',
  `CN_NUMBER` varchar(15) NOT NULL,
  `SHORT_CN` varchar(13) NOT NULL,
  `Arvl_Origin` varchar(5) DEFAULT NULL,
  `ARVL_DEST` varchar(5) NOT NULL,
  `PCS` decimal(5,0) DEFAULT NULL,
  `WEIGHT` decimal(8,0) DEFAULT NULL,
  `COURIER_ID` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(35) DEFAULT NULL,
  `COUR_DATE` date DEFAULT NULL,
  `Cour_Time` varchar(10) DEFAULT NULL,
  `Cod_Amount` varchar(10) DEFAULT NULL,
  `Upfront_Amount` varchar(10) DEFAULT NULL,
  `REMARKS` varchar(100) DEFAULT NULL,
  `USER_ID` varchar(6) DEFAULT NULL,
  `ACTIVITY_DATE` date DEFAULT NULL,
  `ACTIVITY_TIME` varchar(8) DEFAULT NULL,
  `SysDate_Time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `cod_variance_jan` */

DROP TABLE IF EXISTS `cod_variance_jan`;

CREATE TABLE `cod_variance_jan` (
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `CnCount_2026` decimal(32,0) DEFAULT NULL,
  `CnCount_old` decimal(32,0) DEFAULT NULL,
  `Variance` decimal(33,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `couriercodetype` */

DROP TABLE IF EXISTS `couriercodetype`;

CREATE TABLE `couriercodetype` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) NOT NULL,
  `CreatedBy` int NOT NULL DEFAULT '1',
  `CreatedDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `IsDeleted` bit(1) NOT NULL DEFAULT b'0',
  `OrderID` int DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `creditsaledata` */

DROP TABLE IF EXISTS `creditsaledata`;

CREATE TABLE `creditsaledata` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `billing_date` date DEFAULT NULL,
  `Station_id` varchar(6) DEFAULT NULL,
  `Station` varchar(50) DEFAULT NULL,
  `Leopards_ID` varchar(7) DEFAULT NULL,
  `Leopards_Name` varchar(100) DEFAULT NULL,
  `client_id` varchar(7) DEFAULT NULL,
  `CLNT_NAME` varchar(100) DEFAULT NULL,
  `ACNT_OPEN_DATE` date DEFAULT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `shipment_type` varchar(50) DEFAULT NULL,
  `Weight_Slab` varchar(50) DEFAULT NULL,
  `Shipments` int DEFAULT NULL,
  `Weight` decimal(18,2) DEFAULT NULL,
  `Courier_Charges` decimal(18,2) DEFAULT NULL,
  `Fuel_Amount` decimal(18,2) DEFAULT NULL,
  `Insurance_Amount` decimal(18,2) DEFAULT NULL,
  `Revenue` decimal(18,2) DEFAULT NULL,
  `CreatedBy` int DEFAULT '130',
  `CreatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `1stIndex` (`billing_date`) COMMENT 'indexing',
  KEY `Index_2` (`Station_id`),
  KEY `Index_3` (`Leopards_ID`),
  KEY `Index_4` (`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8511332 DEFAULT CHARSET=latin1;

/*Table structure for table `definehierarchy` */

DROP TABLE IF EXISTS `definehierarchy`;

CREATE TABLE `definehierarchy` (
  `Emp_no` varchar(14) NOT NULL,
  `email` varchar(50) DEFAULT NULL,
  `Cell` varchar(15) DEFAULT NULL,
  `ReportToEmpNo` varchar(14) NOT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `ModifiedBy` int DEFAULT NULL,
  `ModifiedDate` datetime DEFAULT NULL,
  UNIQUE KEY `Emp_no_2` (`Emp_no`),
  KEY `Emp_no` (`Emp_no`) COMMENT 'Emp_no',
  KEY `ReportToEmpNo` (`ReportToEmpNo`) COMMENT 'ReportToEmpNo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Table structure for table `definehierarchy_old` */

DROP TABLE IF EXISTS `definehierarchy_old`;

CREATE TABLE `definehierarchy_old` (
  `Emp_no` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Cell` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `ReportToEmpNo` varchar(14) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `ModifiedBy` int DEFAULT NULL,
  `ModifiedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `diff_hr_salaryprocessed_dtl` */

DROP TABLE IF EXISTS `diff_hr_salaryprocessed_dtl`;

CREATE TABLE `diff_hr_salaryprocessed_dtl` (
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `Description` varchar(300) DEFAULT NULL,
  `Amount` decimal(10,3) DEFAULT NULL,
  `Deduction_Type` varchar(2) DEFAULT NULL,
  `type` varchar(1) NOT NULL,
  `Allow_Code` varchar(50) DEFAULT NULL,
  `glcode` varchar(50) DEFAULT NULL,
  KEY `FK_emp_no` (`emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `diff_hr_salaryprocessed_hdr` */

DROP TABLE IF EXISTS `diff_hr_salaryprocessed_hdr`;

CREATE TABLE `diff_hr_salaryprocessed_hdr` (
  `SalaryYear` int NOT NULL,
  `SalaryMonth` int NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Dept` varchar(4) NOT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,2) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,2) NOT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,2) NOT NULL,
  `OT_Amount` decimal(10,2) DEFAULT NULL,
  `PT_Amount` decimal(10,2) DEFAULT NULL,
  `extra_hours` decimal(10,2) DEFAULT NULL,
  `extra_hours_amt` decimal(10,2) DEFAULT NULL,
  `extra_days` decimal(10,2) DEFAULT NULL,
  `extra_days_amt` decimal(10,2) DEFAULT NULL,
  `extra_fuel` decimal(10,2) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,2) DEFAULT NULL,
  `Extra_amount` decimal(10,2) DEFAULT NULL,
  `Fuel_pday` decimal(10,2) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(10,2) DEFAULT NULL,
  `CommAmount` decimal(10,2) DEFAULT NULL,
  `Allowances` decimal(10,2) DEFAULT NULL,
  `deductions` decimal(10,2) DEFAULT NULL,
  `Loan` decimal(10,2) DEFAULT NULL,
  `loan_balance` decimal(10,2) DEFAULT NULL,
  `Advance` decimal(10,2) DEFAULT NULL,
  `Tax` decimal(10,2) DEFAULT NULL,
  `GrossPay` decimal(10,2) DEFAULT NULL,
  `Total_Deduction` decimal(10,2) DEFAULT NULL,
  `NetPay` decimal(10,2) DEFAULT NULL,
  `CashPayment` decimal(10,2) DEFAULT NULL,
  `amount_bank` decimal(10,2) NOT NULL,
  `amount_cash` decimal(10,2) NOT NULL,
  `Payment_Mode` varchar(100) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `IsPrint` tinyint(1) NOT NULL DEFAULT '0',
  `IsPaid` tinyint(1) NOT NULL DEFAULT '0',
  `createdStation` int DEFAULT NULL,
  `CreatedLocation` int DEFAULT NULL,
  `Type` varchar(1) DEFAULT NULL,
  `IsViewable` tinyint(1) NOT NULL DEFAULT '0',
  `IsProcessed` tinyint(1) NOT NULL DEFAULT '0',
  `error` varchar(40) DEFAULT NULL,
  `isShiftedtoarrears` tinyint(1) NOT NULL DEFAULT '0',
  `Arrears` decimal(10,2) DEFAULT NULL,
  `dupCount` int DEFAULT NULL,
  `IsReverse` tinyint(1) NOT NULL DEFAULT '0',
  `Pvtype` varchar(5) DEFAULT NULL,
  `IsReprocessed` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`SalaryYear`,`SalaryMonth`,`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `dropoff_jan_2026` */

DROP TABLE IF EXISTS `dropoff_jan_2026`;

CREATE TABLE `dropoff_jan_2026` (
  `StationId` varchar(5) DEFAULT NULL,
  `CourierId` varchar(5) DEFAULT NULL,
  `citycode` varchar(9) DEFAULT NULL,
  `Total_CN` bigint NOT NULL DEFAULT '0',
  `Paid_Incentive` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `dropoff_jan_2026_all_pakistan` */

DROP TABLE IF EXISTS `dropoff_jan_2026_all_pakistan`;

CREATE TABLE `dropoff_jan_2026_all_pakistan` (
  `StationId` varchar(5) DEFAULT NULL,
  `CourierId` varchar(5) DEFAULT NULL,
  `citycode` varchar(9) DEFAULT NULL,
  `Total_CN` bigint NOT NULL DEFAULT '0',
  `Paid_Incentive` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `ecom_bank_transaction_detail_01_31` */

DROP TABLE IF EXISTS `ecom_bank_transaction_detail_01_31`;

CREATE TABLE `ecom_bank_transaction_detail_01_31` (
  `id` int unsigned NOT NULL DEFAULT '0',
  `bank_transaction_import_id` int DEFAULT NULL,
  `admin_user_id` int DEFAULT NULL,
  `booking_id` int DEFAULT NULL,
  `branch_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `branch_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `deposit_slip_no` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `date_collection` char(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `date_credit` char(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `payment_mode` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `instrument_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `origin_description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `cn_short` int NOT NULL,
  `is_verified` tinyint(1) DEFAULT '0',
  `verified_by` int DEFAULT '0',
  `verified_at` datetime DEFAULT NULL,
  `is_valid` tinyint(1) DEFAULT NULL,
  `is_duplicate` tinyint(1) DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `batch_no` int DEFAULT '1',
  `payment_received` bit(1) NOT NULL DEFAULT b'0',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Table structure for table `ecom_bank_transaction_detail_0621_0720` */

DROP TABLE IF EXISTS `ecom_bank_transaction_detail_0621_0720`;

CREATE TABLE `ecom_bank_transaction_detail_0621_0720` (
  `id` int unsigned NOT NULL DEFAULT '0',
  `bank_transaction_import_id` int DEFAULT NULL,
  `admin_user_id` int DEFAULT NULL,
  `booking_id` int DEFAULT NULL,
  `branch_code` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `branch_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `deposit_slip_no` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `date_collection` char(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `date_credit` char(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `payment_mode` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `instrument_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `origin_description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `cn_short` bigint NOT NULL,
  `is_verified` tinyint(1) DEFAULT '0',
  `verified_by` int DEFAULT '0',
  `verified_at` datetime DEFAULT NULL,
  `is_valid` tinyint(1) DEFAULT NULL,
  `is_duplicate` tinyint(1) DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `batch_no` int DEFAULT '1',
  `payment_received` bit(1) NOT NULL DEFAULT b'0',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Table structure for table `emp33758` */

DROP TABLE IF EXISTS `emp33758`;

CREATE TABLE `emp33758` (
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `emp_no` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Description` varchar(300) CHARACTER SET latin1 DEFAULT NULL,
  `Amount` decimal(12,4) DEFAULT NULL,
  `Deduction_Type` varchar(2) CHARACTER SET latin1 DEFAULT NULL,
  `type` varchar(1) CHARACTER SET latin1 NOT NULL,
  `Allow_Code` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `glcode` varchar(45) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `emp36842` */

DROP TABLE IF EXISTS `emp36842`;

CREATE TABLE `emp36842` (
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `emp_no` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Description` varchar(300) CHARACTER SET latin1 DEFAULT NULL,
  `Amount` decimal(12,4) DEFAULT NULL,
  `Deduction_Type` varchar(2) CHARACTER SET latin1 DEFAULT NULL,
  `type` varchar(1) CHARACTER SET latin1 NOT NULL,
  `Allow_Code` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `glcode` varchar(45) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `emp41939` */

DROP TABLE IF EXISTS `emp41939`;

CREATE TABLE `emp41939` (
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `emp_no` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Description` varchar(300) CHARACTER SET latin1 DEFAULT NULL,
  `Amount` decimal(12,4) DEFAULT NULL,
  `Deduction_Type` varchar(2) CHARACTER SET latin1 DEFAULT NULL,
  `type` varchar(1) CHARACTER SET latin1 NOT NULL,
  `Allow_Code` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `glcode` varchar(45) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `fayy_lmd` */

DROP TABLE IF EXISTS `fayy_lmd`;

CREATE TABLE `fayy_lmd` (
  `Code` int NOT NULL DEFAULT '0',
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `LocationId` int NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `febmobile` */

DROP TABLE IF EXISTS `febmobile`;

CREATE TABLE `febmobile` (
  `Id` int NOT NULL DEFAULT '0',
  `EmpNo` varchar(14) NOT NULL,
  `Lat` varchar(250) NOT NULL,
  `Long` varchar(250) NOT NULL,
  `CheckType` char(1) NOT NULL,
  `IsWFH` bit(1) NOT NULL,
  `MarkedBy` varchar(14) NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ViaProcedure` int DEFAULT NULL,
  `AttendenceDate` date DEFAULT NULL,
  KEY `emp_number` (`EmpNo`),
  KEY `date` (`AttendenceDate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `first_attempt_incentivce_validate_by_kashif_hanif_03_march` */

DROP TABLE IF EXISTS `first_attempt_incentivce_validate_by_kashif_hanif_03_march`;

CREATE TABLE `first_attempt_incentivce_validate_by_kashif_hanif_03_march` (
  `arvl_dest` bigint DEFAULT NULL,
  `courier_id` bigint DEFAULT NULL,
  `arvl_dest.1` double DEFAULT NULL,
  `courier_id.1` double DEFAULT NULL,
  `total_ac_jul` double DEFAULT NULL,
  `total_assign_1st_jul` double DEFAULT NULL,
  `total_dv_jul` double DEFAULT NULL,
  `total_dv_1st_assign_jul` double DEFAULT NULL,
  `total_ac_aug` double DEFAULT NULL,
  `total_assign_1st_aug` double DEFAULT NULL,
  `total_dv_aug` double DEFAULT NULL,
  `total_dv_1st_assign_aug` double DEFAULT NULL,
  `total_ac_sep` double DEFAULT NULL,
  `total_assign_1st_sep` double DEFAULT NULL,
  `total_dv_sep` double DEFAULT NULL,
  `total_dv_1st_assign_sep` double DEFAULT NULL,
  `total_ac_oct` double DEFAULT NULL,
  `total_assign_1st_oct` double DEFAULT NULL,
  `total_dv_oct` double DEFAULT NULL,
  `total_dv_1st_assign_oct` double DEFAULT NULL,
  `total_ac_nov` double DEFAULT NULL,
  `total_assign_1st_nov` double DEFAULT NULL,
  `total_dv_nov` double DEFAULT NULL,
  `total_dv_1st_assign_nov` double DEFAULT NULL,
  `total_ac_dec` double DEFAULT NULL,
  `total_assign_1st_dec` double DEFAULT NULL,
  `total_dv_dec` double DEFAULT NULL,
  `total_dv_1st_assign_dec` double DEFAULT NULL,
  `total_ac_jan` double DEFAULT NULL,
  `total_assign_1st_jan` double DEFAULT NULL,
  `total_dv_jan` double DEFAULT NULL,
  `total_dv_1st_assign_jan` double DEFAULT NULL,
  `total_dv` double DEFAULT NULL,
  `Total_ac` double DEFAULT NULL,
  `target_derived_from` text,
  `is_eligible` text,
  `target` double DEFAULT NULL,
  `forced_target` double DEFAULT NULL,
  `total_jan` double DEFAULT NULL,
  `total_dv_jan.1` double DEFAULT NULL,
  `total_assign_1st_jan.1` double DEFAULT NULL,
  `total_dv_1st_assign_jan.1` double DEFAULT NULL,
  `achievement` double DEFAULT NULL,
  `Overall_Score` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `first_attempt_incentivce_validate_by_kashif_hanif_28_feb` */

DROP TABLE IF EXISTS `first_attempt_incentivce_validate_by_kashif_hanif_28_feb`;

CREATE TABLE `first_attempt_incentivce_validate_by_kashif_hanif_28_feb` (
  `arvl_dest` bigint DEFAULT NULL,
  `courier_id` bigint DEFAULT NULL,
  `arvl_dest_a` double DEFAULT NULL,
  `courier_id_a` double DEFAULT NULL,
  `total_ac_jul` text,
  `total_assign_1st_jul` text,
  `total_dv_jul` text,
  `total_dv_1st_assign_jul` text,
  `total_ac_aug` text,
  `total_assign_1st_aug` text,
  `total_dv_aug` text,
  `total_dv_1st_assign_aug` text,
  `total_ac_sep` text,
  `total_assign_1st_sep` text,
  `total_dv_sep` text,
  `total_dv_1st_assign_sep` text,
  `total_ac_oct` text,
  `total_assign_1st_oct` text,
  `total_dv_oct` text,
  `total_dv_1st_assign_oct` text,
  `total_ac_nov` text,
  `total_assign_1st_nov` text,
  `total_dv_nov` text,
  `total_dv_1st_assign_nov` text,
  `total_ac_dec` text,
  `total_assign_1st_dec` text,
  `total_dv_dec` text,
  `total_dv_1st_assign_dec` text,
  `total_ac_jan` text,
  `total_assign_1st_jan` text,
  `total_dv_jan` text,
  `total_dv_1st_assign_jan` text,
  `numer` text,
  `denom` text,
  `First Assigned` text,
  `First Delivered` text,
  `Average` text,
  `Target/ Basline` text,
  `Type` text,
  `target_derived_from` text,
  `Target No` text,
  `is_eligible` text,
  `target` double DEFAULT NULL,
  `forced_target` double DEFAULT NULL,
  `total_jan` double DEFAULT NULL,
  `total_dv_jan.1` double DEFAULT NULL,
  `total_assign_1st_jan.1` double DEFAULT NULL,
  `total_dv_1st_assign_jan.1` double DEFAULT NULL,
  `achievement` double DEFAULT NULL,
  `score` bigint DEFAULT NULL,
  `negative_score` double DEFAULT NULL,
  `improvisation` double DEFAULT NULL,
  `asad` text,
  `score123` double DEFAULT NULL,
  `score1234` text,
  `Overall_Score` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `gl_errorlog` */

DROP TABLE IF EXISTS `gl_errorlog`;

CREATE TABLE `gl_errorlog` (
  `ErrorID` mediumint unsigned NOT NULL,
  `LogDateTime` datetime NOT NULL,
  `Source` varchar(45) DEFAULT NULL,
  `Message` varchar(1000) DEFAULT NULL,
  `TargetSite` varchar(500) DEFAULT NULL,
  `StackTrace` varchar(5000) DEFAULT NULL,
  `RequestURL` varchar(100) DEFAULT NULL,
  `UserAgent` varchar(10000) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `UserIP` varchar(20) DEFAULT NULL,
  `UserAuthentication` varchar(300) DEFAULT NULL,
  `UserName` varchar(50) DEFAULT NULL,
  `UserLocation` varchar(6) DEFAULT NULL,
  PRIMARY KEY (`ErrorID`),
  UNIQUE KEY `ErrorID_UNIQUE` (`ErrorID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `gl_location` */

DROP TABLE IF EXISTS `gl_location`;

CREATE TABLE `gl_location` (
  `LOC_CODE` varchar(6) NOT NULL,
  `DESCR` varchar(30) DEFAULT NULL,
  `createdby` varchar(3) NOT NULL,
  `createddate` datetime NOT NULL,
  `updatedby` varchar(3) NOT NULL,
  `updateddate` datetime NOT NULL,
  PRIMARY KEY (`LOC_CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hammad_final_incentive` */

DROP TABLE IF EXISTS `hammad_final_incentive`;

CREATE TABLE `hammad_final_incentive` (
  `arvl_dest` bigint DEFAULT NULL,
  `courier_id` bigint DEFAULT NULL,
  `total_jan` bigint DEFAULT NULL,
  `total_dv_jan` bigint DEFAULT NULL,
  `total_assign_1st_jan` bigint DEFAULT NULL,
  `total_dv_1st_assign_jan` bigint DEFAULT NULL,
  `distinct_shipments` bigint DEFAULT NULL,
  `distinct_dv_shipments` bigint DEFAULT NULL,
  `achievement` double DEFAULT NULL,
  `assigning_slab` text,
  `bonus` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hangfire_aggregatedcounter` */

DROP TABLE IF EXISTS `hangfire_aggregatedcounter`;

CREATE TABLE `hangfire_aggregatedcounter` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Value` int NOT NULL,
  `ExpireAt` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Hangfire_CounterAggregated_Key` (`Key`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_counter` */

DROP TABLE IF EXISTS `hangfire_counter`;

CREATE TABLE `hangfire_counter` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Value` int NOT NULL,
  `ExpireAt` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Hangfire_Counter_Key` (`Key`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_distributedlock` */

DROP TABLE IF EXISTS `hangfire_distributedlock`;

CREATE TABLE `hangfire_distributedlock` (
  `Resource` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `CreatedAt` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_hash` */

DROP TABLE IF EXISTS `hangfire_hash`;

CREATE TABLE `hangfire_hash` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Field` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Value` longtext,
  `ExpireAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Hangfire_Hash_Key_Field` (`Key`,`Field`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_job` */

DROP TABLE IF EXISTS `hangfire_job`;

CREATE TABLE `hangfire_job` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `StateId` int DEFAULT NULL,
  `StateName` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `InvocationData` longtext NOT NULL,
  `Arguments` longtext NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `ExpireAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Hangfire_Job_StateName` (`StateName`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_jobparameter` */

DROP TABLE IF EXISTS `hangfire_jobparameter`;

CREATE TABLE `hangfire_jobparameter` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `JobId` int NOT NULL,
  `Name` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Value` longtext,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Hangfire_JobParameter_JobId_Name` (`JobId`,`Name`),
  KEY `FK_Hangfire_JobParameter_Job` (`JobId`),
  CONSTRAINT `FK_Hangfire_JobParameter_Job` FOREIGN KEY (`JobId`) REFERENCES `hangfire_job` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_jobqueue` */

DROP TABLE IF EXISTS `hangfire_jobqueue`;

CREATE TABLE `hangfire_jobqueue` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `JobId` int NOT NULL,
  `FetchedAt` datetime(6) DEFAULT NULL,
  `Queue` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `FetchToken` varchar(36) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Hangfire_JobQueue_QueueAndFetchedAt` (`Queue`,`FetchedAt`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_jobstate` */

DROP TABLE IF EXISTS `hangfire_jobstate`;

CREATE TABLE `hangfire_jobstate` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `JobId` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `Name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Reason` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Data` longtext,
  PRIMARY KEY (`Id`),
  KEY `FK_Hangfire_JobState_Job` (`JobId`),
  CONSTRAINT `FK_Hangfire_JobState_Job` FOREIGN KEY (`JobId`) REFERENCES `hangfire_job` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_list` */

DROP TABLE IF EXISTS `hangfire_list`;

CREATE TABLE `hangfire_list` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Value` longtext,
  `ExpireAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_server` */

DROP TABLE IF EXISTS `hangfire_server`;

CREATE TABLE `hangfire_server` (
  `Id` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Data` longtext NOT NULL,
  `LastHeartbeat` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_set` */

DROP TABLE IF EXISTS `hangfire_set`;

CREATE TABLE `hangfire_set` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Key` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Value` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Score` float NOT NULL,
  `ExpireAt` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Hangfire_Set_Key_Value` (`Key`,`Value`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hangfire_state` */

DROP TABLE IF EXISTS `hangfire_state`;

CREATE TABLE `hangfire_state` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `JobId` int NOT NULL,
  `Name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Reason` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `Data` longtext,
  PRIMARY KEY (`Id`),
  KEY `FK_Hangfire_HangFire_State_Job` (`JobId`),
  CONSTRAINT `FK_Hangfire_HangFire_State_Job` FOREIGN KEY (`JobId`) REFERENCES `hangfire_job` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=154 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hr_acknowledgment` */

DROP TABLE IF EXISTS `hr_acknowledgment`;

CREATE TABLE `hr_acknowledgment` (
  `ScreenID` int NOT NULL,
  `UserID` int NOT NULL,
  `CreatedDate` datetime NOT NULL,
  `IsBillingConfirm` bit(1) DEFAULT NULL,
  `IsAttendanceProcessed` bit(1) DEFAULT NULL,
  `AllCommProcessed` bit(1) DEFAULT NULL,
  `OneTimeActivity` bit(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_advance_salary` */

DROP TABLE IF EXISTS `hr_advance_salary`;

CREATE TABLE `hr_advance_salary` (
  `Code` varchar(6) NOT NULL,
  `emp_no` varchar(14) NOT NULL,
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(1) NOT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `approvedby` varchar(3) DEFAULT NULL,
  `approveddate` datetime DEFAULT NULL,
  `lPrintDate` datetime DEFAULT NULL,
  PRIMARY KEY (`Code`),
  KEY `FK_EMP` (`emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_advance_salary_log` */

DROP TABLE IF EXISTS `hr_advance_salary_log`;

CREATE TABLE `hr_advance_salary_log` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `emp_no` varchar(14) NOT NULL,
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(500) NOT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_EMP` (`emp_no`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_all_cod_consignment` */

DROP TABLE IF EXISTS `hr_all_cod_consignment`;

CREATE TABLE `hr_all_cod_consignment` (
  `CN_Number` varchar(15) DEFAULT NULL,
  `Arivl_Dest` varchar(5) DEFAULT NULL,
  `Cour_id` varchar(5) DEFAULT NULL,
  `Cour_Date` date DEFAULT NULL,
  `Cour_Time` varchar(10) DEFAULT NULL,
  `Activity_Date` varchar(100) DEFAULT NULL,
  `STATUS` varchar(10) DEFAULT NULL,
  `Company_Id` varchar(50) DEFAULT NULL,
  `Order_Id` varchar(100) DEFAULT NULL,
  `Client_Id` varchar(20) DEFAULT NULL,
  `Remarks` varchar(100) DEFAULT NULL,
  `YEAR` int DEFAULT NULL,
  `MONTH` int DEFAULT NULL,
  `createdBy` varchar(3) DEFAULT NULL,
  KEY `index1` (`CN_Number`),
  KEY `index2` (`Cour_id`),
  KEY `index3` (`Cour_Date`),
  KEY `idx_hr_cod_kpi` (`YEAR`,`MONTH`,`Arivl_Dest`,`STATUS`,`Cour_id`,`Remarks`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_all_cod_consignment_hist` */

DROP TABLE IF EXISTS `hr_all_cod_consignment_hist`;

CREATE TABLE `hr_all_cod_consignment_hist` (
  `CN_Number` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `Arivl_Dest` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Date` date DEFAULT NULL,
  `Cour_Time` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Activity_Date` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `STATUS` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Company_Id` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Order_Id` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Client_Id` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Remarks` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `YEAR` int DEFAULT NULL,
  `MONTH` int DEFAULT NULL,
  `createdBy` varchar(3) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_all_cod_consignment_hist1` */

DROP TABLE IF EXISTS `hr_all_cod_consignment_hist1`;

CREATE TABLE `hr_all_cod_consignment_hist1` (
  `CN_Number` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `Arivl_Dest` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Date` date DEFAULT NULL,
  `Cour_Time` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Activity_Date` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `STATUS` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Company_Id` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Order_Id` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Client_Id` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Remarks` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `YEAR` int DEFAULT NULL,
  `MONTH` int DEFAULT NULL,
  `createdBy` varchar(3) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_all_cod_consignment_new` */

DROP TABLE IF EXISTS `hr_all_cod_consignment_new`;

CREATE TABLE `hr_all_cod_consignment_new` (
  `CN_Number` varchar(15) DEFAULT NULL,
  `Arivl_Dest` varchar(5) DEFAULT NULL,
  `Cour_id` varchar(5) DEFAULT NULL,
  `Cour_Date` date DEFAULT NULL,
  `Cour_Time` varchar(10) DEFAULT NULL,
  `Activity_Date` varchar(100) DEFAULT NULL,
  `STATUS` varchar(10) DEFAULT NULL,
  `Company_Id` varchar(50) DEFAULT NULL,
  `Order_Id` varchar(100) DEFAULT NULL,
  `Client_Id` varchar(20) DEFAULT NULL,
  `Remarks` varchar(100) DEFAULT NULL,
  `YEAR` int DEFAULT NULL,
  `MONTH` int DEFAULT NULL,
  `createdBy` varchar(3) DEFAULT NULL,
  KEY `index1` (`CN_Number`),
  KEY `index2` (`Cour_id`),
  KEY `index3` (`Cour_Date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_all_cod_consignment_new1` */

DROP TABLE IF EXISTS `hr_all_cod_consignment_new1`;

CREATE TABLE `hr_all_cod_consignment_new1` (
  `CN_Number` varchar(15) DEFAULT NULL,
  `Arivl_Dest` varchar(5) DEFAULT NULL,
  `Cour_id` varchar(5) DEFAULT NULL,
  `Cour_Date` date DEFAULT NULL,
  `Cour_Time` varchar(10) DEFAULT NULL,
  `Activity_Date` varchar(100) DEFAULT NULL,
  `STATUS` varchar(10) DEFAULT NULL,
  `Company_Id` varchar(50) DEFAULT NULL,
  `Order_Id` varchar(100) DEFAULT NULL,
  `Client_Id` varchar(20) DEFAULT NULL,
  `Remarks` varchar(100) DEFAULT NULL,
  `YEAR` int DEFAULT NULL,
  `MONTH` int DEFAULT NULL,
  `createdBy` varchar(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_all_cod_consignment_stag` */

DROP TABLE IF EXISTS `hr_all_cod_consignment_stag`;

CREATE TABLE `hr_all_cod_consignment_stag` (
  `CN_Number` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `Arivl_Dest` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Date` date DEFAULT NULL,
  `Cour_Time` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Activity_Date` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `STATUS` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Company_Id` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Order_Id` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Client_Id` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Remarks` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `YEAR` int DEFAULT NULL,
  `MONTH` int DEFAULT NULL,
  `createdBy` varchar(3) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_all_cod_consignment_u` */

DROP TABLE IF EXISTS `hr_all_cod_consignment_u`;

CREATE TABLE `hr_all_cod_consignment_u` (
  `CN_Number` varchar(15) DEFAULT NULL,
  `Arivl_Dest` varchar(5) DEFAULT NULL,
  `Cour_id` varchar(5) DEFAULT NULL,
  `Cour_Date` date DEFAULT NULL,
  `Cour_Time` varchar(10) DEFAULT NULL,
  `Activity_Date` varchar(100) DEFAULT NULL,
  `STATUS` varchar(10) DEFAULT NULL,
  `Company_Id` varchar(50) DEFAULT NULL,
  `Order_Id` varchar(100) DEFAULT NULL,
  `Client_Id` varchar(20) DEFAULT NULL,
  `Remarks` varchar(100) DEFAULT NULL,
  `YEAR` int DEFAULT NULL,
  `MONTH` int DEFAULT NULL,
  `createdBy` varchar(3) DEFAULT NULL,
  KEY `index1` (`CN_Number`),
  KEY `index2` (`Cour_id`),
  KEY `index3` (`Cour_Date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_allow_ded_details` */

DROP TABLE IF EXISTS `hr_allow_ded_details`;

CREATE TABLE `hr_allow_ded_details` (
  `Code` varchar(6) NOT NULL,
  `FullName` varchar(45) DEFAULT NULL,
  `ShortName` varchar(10) DEFAULT NULL,
  `Type` varchar(1) NOT NULL,
  `Pct_Amount` decimal(10,2) DEFAULT NULL,
  `Fix_Amount` decimal(10,2) DEFAULT NULL,
  `exclude_absent` varchar(1) NOT NULL,
  `EmpWise_Flag` varchar(3) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `GlCode` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_assetstructure` */

DROP TABLE IF EXISTS `hr_assetstructure`;

CREATE TABLE `hr_assetstructure` (
  `Code` varchar(6) NOT NULL,
  `Description` varchar(100) NOT NULL,
  `Prop1` varchar(50) DEFAULT NULL,
  `Prop2` varchar(50) DEFAULT NULL,
  `Prop3` varchar(50) DEFAULT NULL,
  `Prop4` varchar(50) DEFAULT NULL,
  `Prop5` varchar(50) DEFAULT NULL,
  `Prop6` varchar(50) DEFAULT NULL,
  `Prop7` varchar(50) DEFAULT NULL,
  `Prop8` varchar(50) DEFAULT NULL,
  `Prop9` varchar(50) DEFAULT NULL,
  `Prop10` varchar(255) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `FK_AssetStructure_lcs_users_userID` (`UpdatedBy`),
  KEY `FK_AssetStructureCreatedBy` (`CreatedBy`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='For defining structure attributes';

/*Table structure for table `hr_attendanceprocedure` */

DROP TABLE IF EXISTS `hr_attendanceprocedure`;

CREATE TABLE `hr_attendanceprocedure` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Via` varchar(50) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_attendancerules` */

DROP TABLE IF EXISTS `hr_attendancerules`;

CREATE TABLE `hr_attendancerules` (
  `RuleCode` varchar(6) NOT NULL,
  `LeaveName` varchar(45) NOT NULL,
  `MinUnit` double DEFAULT NULL,
  `Unit` double DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`RuleCode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_bank_glcode` */

DROP TABLE IF EXISTS `hr_bank_glcode`;

CREATE TABLE `hr_bank_glcode` (
  `Code` varchar(3) NOT NULL,
  `City` varchar(3) NOT NULL,
  `bank_glcode` varchar(14) NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `FK_hr_bank_glcode_hr_city_Code` (`City`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_bonus` */

DROP TABLE IF EXISTS `hr_bonus`;

CREATE TABLE `hr_bonus` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Emp_No` varchar(14) NOT NULL,
  `BMonth` int NOT NULL,
  `BYear` int NOT NULL,
  `BasicSalary` decimal(10,2) NOT NULL,
  `BonusRating` int NOT NULL,
  `BonusAmount` decimal(10,2) NOT NULL,
  `Mode` varchar(1) NOT NULL,
  `CreatedBy` varchar(45) NOT NULL,
  `CreatedDate` datetime NOT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Emp_No_UNIQUE` (`Emp_No`)
) ENGINE=InnoDB AUTO_INCREMENT=3550 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hr_bonus_2016` */

DROP TABLE IF EXISTS `hr_bonus_2016`;

CREATE TABLE `hr_bonus_2016` (
  `City` varchar(200) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `FatherName` varchar(50) NOT NULL,
  `Designation` varchar(100) DEFAULT NULL,
  `NIC_NO` varchar(15) NOT NULL,
  `Department` varchar(200) NOT NULL,
  `workingMonths` int NOT NULL,
  `workingYears` int NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `Leaves` int NOT NULL,
  `Leave_Encashment` decimal(10,2) NOT NULL,
  `Bonus` decimal(10,2) NOT NULL,
  `Total_Amount` decimal(10,2) NOT NULL,
  `Mode` varchar(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cash_consignments` */

DROP TABLE IF EXISTS `hr_cash_consignments`;

CREATE TABLE `hr_cash_consignments` (
  `Billing_Type` varchar(15) DEFAULT NULL,
  `cn_number` varchar(15) NOT NULL,
  `Station_id` varchar(5) NOT NULL DEFAULT '',
  `Station` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `Weight_KG` decimal(10,2) DEFAULT NULL,
  `Weight_Type` varchar(15) DEFAULT NULL,
  `Weight_Bucket` varchar(20) DEFAULT NULL,
  `Shipment_id` varchar(5) DEFAULT NULL,
  `shipment_type` varchar(50) DEFAULT NULL,
  `dest_City_id` varchar(5) DEFAULT NULL,
  `Overnight_Zone` varchar(1) DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `Destination` varchar(50) DEFAULT NULL,
  `Dest_P` varchar(5) DEFAULT NULL,
  `vendor_id` int DEFAULT NULL,
  `vendor_name` varchar(200) DEFAULT NULL,
  `cour_id` varchar(5) DEFAULT NULL,
  `cour_Name` varchar(200) DEFAULT NULL,
  `express_id` int DEFAULT NULL,
  `express_name` varchar(150) DEFAULT NULL,
  `remarks` varchar(800) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `company_id` varchar(10) DEFAULT NULL,
  `activity_date` datetime DEFAULT NULL,
  `rate` decimal(12,2) NOT NULL,
  `dec_value` decimal(12,2) DEFAULT NULL,
  `Insurance_Rate` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Insurance_Premium_Amt` decimal(12,2) DEFAULT '0.00',
  `Gross_Amount` decimal(12,2) NOT NULL,
  `status` varchar(5) DEFAULT NULL,
  `Criteria` varchar(20) DEFAULT NULL,
  `Commission_Rate` varchar(5) DEFAULT NULL,
  `BaseCommission` decimal(12,2) DEFAULT NULL,
  `MTDWeight_Bucket` varchar(30) DEFAULT NULL,
  `MTDCommission` int DEFAULT NULL,
  `InsuranceCommission` decimal(10,2) DEFAULT NULL,
  `VASCommission_Rate` int DEFAULT NULL,
  `VASAmount` int DEFAULT NULL,
  `VASShipment` int DEFAULT NULL,
  `VASCommission` int DEFAULT NULL,
  `mtd_Amount` decimal(12,2) DEFAULT NULL,
  `TotalCommission` decimal(12,2) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`cn_number`),
  KEY `CITY` (`Station_id`,`billing_date`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=101;

/*Table structure for table `hr_cash_consignments11111` */

DROP TABLE IF EXISTS `hr_cash_consignments11111`;

CREATE TABLE `hr_cash_consignments11111` (
  `Billing_Type` varchar(50) DEFAULT NULL,
  `cn_number` varchar(50) DEFAULT NULL,
  `Station_id` varchar(10) DEFAULT NULL,
  `Station` varchar(50) DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `no_of_peices` int DEFAULT NULL,
  `weight` decimal(10,2) DEFAULT NULL,
  `Weight_KG` decimal(10,2) DEFAULT NULL,
  `Weight_Type` varchar(50) DEFAULT NULL,
  `Weight_Bucket` varchar(50) DEFAULT NULL,
  `shipment_id` int DEFAULT NULL,
  `shipment_type` varchar(50) DEFAULT NULL,
  `dest_City_id` varchar(10) DEFAULT NULL,
  `Overnight_Zone` varchar(50) DEFAULT NULL,
  `Overland_Zone` varchar(50) DEFAULT NULL,
  `Destination` varchar(50) DEFAULT NULL,
  `Dest_P` varchar(50) DEFAULT NULL,
  `vendor_id` int DEFAULT NULL,
  `vendor_name` varchar(200) DEFAULT NULL,
  `Leopard_id` int DEFAULT NULL,
  `Leopard_Name` varchar(50) DEFAULT NULL,
  `express_id` int DEFAULT NULL,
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
  `VASCommission_Rate` int DEFAULT NULL,
  `VASAmount` int DEFAULT NULL,
  `VASShipment` int DEFAULT NULL,
  `VASCommission` int DEFAULT NULL,
  `mtd_Amount` decimal(10,2) DEFAULT NULL,
  `TotalCommission` decimal(10,2) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cash_consignments_03` */

DROP TABLE IF EXISTS `hr_cash_consignments_03`;

CREATE TABLE `hr_cash_consignments_03` (
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `rate` decimal(12,2) NOT NULL,
  `Net_Amt` decimal(12,2) DEFAULT '0.00',
  `dec_value` decimal(12,2) DEFAULT '0.00',
  `Insurance_Rate` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Insurance_Premium_Amt` decimal(12,2) DEFAULT '0.00',
  `amount` decimal(12,2) NOT NULL,
  `Insurance_Comm` decimal(12,2) DEFAULT '0.00',
  `Shipment_id` varchar(2) CHARACTER SET latin1 NOT NULL,
  `Shipment` varchar(3) CHARACTER SET latin1 NOT NULL,
  `dest_City_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `Overnight_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `Overland_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_cash_consignments_26_28` */

DROP TABLE IF EXISTS `hr_cash_consignments_26_28`;

CREATE TABLE `hr_cash_consignments_26_28` (
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `rate` decimal(12,2) NOT NULL,
  `Net_Amt` decimal(12,2) DEFAULT '0.00',
  `dec_value` decimal(12,2) DEFAULT '0.00',
  `Insurance_Rate` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Insurance_Premium_Amt` decimal(12,2) DEFAULT '0.00',
  `amount` decimal(12,2) NOT NULL,
  `Insurance_Comm` decimal(12,2) DEFAULT '0.00',
  `Shipment_id` varchar(2) CHARACTER SET latin1 NOT NULL,
  `Shipment` varchar(3) CHARACTER SET latin1 NOT NULL,
  `dest_City_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `Overnight_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `Overland_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_cash_consignments__rwp_cn` */

DROP TABLE IF EXISTS `hr_cash_consignments__rwp_cn`;

CREATE TABLE `hr_cash_consignments__rwp_cn` (
  `Billing_Type` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `Station` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `Weight_KG` decimal(10,2) DEFAULT NULL,
  `Weight_Type` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `Weight_Bucket` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Shipment_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `shipment_type` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `dest_City_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Overnight_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `Overland_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `Destination` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Dest_P` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `vendor_id` int DEFAULT NULL,
  `vendor_name` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `cour_Name` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `express_id` int DEFAULT NULL,
  `express_name` varchar(150) CHARACTER SET latin1 DEFAULT NULL,
  `remarks` varchar(800) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `company_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `activity_date` datetime DEFAULT NULL,
  `rate` decimal(12,2) NOT NULL,
  `dec_value` decimal(12,2) DEFAULT NULL,
  `Insurance_Rate` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Insurance_Premium_Amt` decimal(12,2) DEFAULT '0.00',
  `Gross_Amount` decimal(12,2) NOT NULL,
  `status` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Criteria` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Commission_Rate` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `BaseCommission` decimal(12,2) DEFAULT NULL,
  `MTDWeight_Bucket` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `MTDCommission` int DEFAULT NULL,
  `InsuranceCommission` decimal(10,2) DEFAULT NULL,
  `VASCommission_Rate` int DEFAULT NULL,
  `VASAmount` int DEFAULT NULL,
  `VASShipment` int DEFAULT NULL,
  `VASCommission` int DEFAULT NULL,
  `mtd_Amount` decimal(12,2) DEFAULT NULL,
  `TotalCommission` decimal(12,2) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_cash_consignments_dump` */

DROP TABLE IF EXISTS `hr_cash_consignments_dump`;

CREATE TABLE `hr_cash_consignments_dump` (
  `Billing_Type` varchar(15) DEFAULT NULL,
  `cn_number` varchar(15) NOT NULL DEFAULT '',
  `Station_id` varchar(5) NOT NULL DEFAULT '',
  `Station` varchar(50) DEFAULT NULL,
  `billing_date` date NOT NULL DEFAULT '0000-00-00',
  `no_of_peices` int NOT NULL,
  `weight` double(10,2) NOT NULL,
  `Weight_KG` double(10,2) DEFAULT NULL,
  `Weight_Type` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '',
  `Weight_Bucket` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '',
  `shipment_id` bigint DEFAULT NULL,
  `shipment_type` varchar(50) DEFAULT NULL,
  `dest_City_id` varchar(5) DEFAULT NULL,
  `Overnight_Zone` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `Destination` varchar(50) DEFAULT NULL,
  `Dest_P` varchar(5) DEFAULT NULL,
  `vendor_id` int unsigned DEFAULT NULL,
  `vendor_name` varchar(150) DEFAULT NULL,
  `Leopard_id` varchar(5) DEFAULT NULL,
  `Leopard_Name` varchar(50) DEFAULT NULL,
  `express_id` int DEFAULT NULL,
  `express_name` varchar(150) DEFAULT NULL,
  `remarks` varchar(500) DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `company_id` varchar(10) DEFAULT NULL,
  `activity_date` date DEFAULT NULL,
  `rate` decimal(12,2) NOT NULL,
  `dec_value` double(12,2) DEFAULT NULL,
  `Insurance_Rate` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Insurance_Premium_Amt` double(12,2) DEFAULT NULL,
  `Gross_Amount` double(12,2) NOT NULL DEFAULT '0.00',
  `STATUS` varchar(5) DEFAULT NULL,
  `Criteria` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Commission_Rate` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `BaseCommission` double(12,2) DEFAULT NULL,
  `MTDWeight_Bucket` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `MTDCommission` int NOT NULL,
  `InsuranceCommission` double(10,2) DEFAULT NULL,
  `VASCommission_Rate` int NOT NULL,
  `VASAmount` decimal(10,0) DEFAULT NULL,
  `VASShipment` bigint DEFAULT NULL,
  `VASCommission` bigint DEFAULT NULL,
  `mtd_Amount` double(12,2) DEFAULT NULL,
  `TotalCommission` double(12,2) DEFAULT NULL,
  PRIMARY KEY (`cn_number`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cash_consignments_dump_feb` */

DROP TABLE IF EXISTS `hr_cash_consignments_dump_feb`;

CREATE TABLE `hr_cash_consignments_dump_feb` (
  `Billing_Type` varchar(15) DEFAULT NULL,
  `cn_number` varchar(15) NOT NULL DEFAULT '',
  `Station_id` varchar(5) NOT NULL DEFAULT '',
  `Station` varchar(50) DEFAULT NULL,
  `billing_date` date NOT NULL DEFAULT '0000-00-00',
  `no_of_peices` int NOT NULL,
  `weight` double(10,2) NOT NULL,
  `Weight_KG` double(10,2) DEFAULT NULL,
  `Weight_Type` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '',
  `Weight_Bucket` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '',
  `shipment_id` bigint DEFAULT NULL,
  `shipment_type` varchar(50) DEFAULT NULL,
  `dest_City_id` varchar(5) DEFAULT NULL,
  `Overnight_Zone` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `Destination` varchar(50) DEFAULT NULL,
  `Dest_P` varchar(5) DEFAULT NULL,
  `vendor_id` int unsigned DEFAULT NULL,
  `vendor_name` varchar(150) DEFAULT NULL,
  `Leopard_id` varchar(5) DEFAULT NULL,
  `Leopard_Name` varchar(50) DEFAULT NULL,
  `express_id` int DEFAULT NULL,
  `express_name` varchar(150) DEFAULT NULL,
  `remarks` varchar(500) DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `company_id` varchar(10) DEFAULT NULL,
  `activity_date` date DEFAULT NULL,
  `rate` decimal(12,2) NOT NULL,
  `dec_value` double(12,2) DEFAULT NULL,
  `Insurance_Rate` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Insurance_Premium_Amt` double(12,2) DEFAULT NULL,
  `Gross_Amount` double(12,2) NOT NULL DEFAULT '0.00',
  `STATUS` varchar(5) DEFAULT NULL,
  `Criteria` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Commission_Rate` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `BaseCommission` double(12,2) DEFAULT NULL,
  `MTDWeight_Bucket` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `MTDCommission` int NOT NULL,
  `InsuranceCommission` double(10,2) DEFAULT NULL,
  `VASCommission_Rate` int NOT NULL,
  `VASAmount` decimal(10,0) DEFAULT NULL,
  `VASShipment` bigint DEFAULT NULL,
  `VASCommission` bigint DEFAULT NULL,
  `mtd_Amount` double(12,2) DEFAULT NULL,
  `TotalCommission` double(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cash_consignments_dump_jan` */

DROP TABLE IF EXISTS `hr_cash_consignments_dump_jan`;

CREATE TABLE `hr_cash_consignments_dump_jan` (
  `Billing_Type` varchar(15) DEFAULT NULL,
  `cn_number` varchar(15) NOT NULL DEFAULT '',
  `Station_id` varchar(5) NOT NULL DEFAULT '',
  `Station` varchar(50) DEFAULT NULL,
  `billing_date` date NOT NULL DEFAULT '0000-00-00',
  `no_of_peices` int NOT NULL,
  `weight` double(10,2) NOT NULL,
  `Weight_KG` double(10,2) DEFAULT NULL,
  `Weight_Type` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '',
  `Weight_Bucket` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '',
  `shipment_id` bigint DEFAULT NULL,
  `shipment_type` varchar(50) DEFAULT NULL,
  `dest_City_id` varchar(5) DEFAULT NULL,
  `Overnight_Zone` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `Destination` varchar(50) DEFAULT NULL,
  `Dest_P` varchar(5) DEFAULT NULL,
  `vendor_id` int unsigned DEFAULT NULL,
  `vendor_name` varchar(150) DEFAULT NULL,
  `Leopard_id` varchar(5) DEFAULT NULL,
  `Leopard_Name` varchar(50) DEFAULT NULL,
  `express_id` int DEFAULT NULL,
  `express_name` varchar(150) DEFAULT NULL,
  `remarks` varchar(500) DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `company_id` varchar(10) DEFAULT NULL,
  `activity_date` date DEFAULT NULL,
  `rate` decimal(12,2) NOT NULL,
  `dec_value` double(12,2) DEFAULT NULL,
  `Insurance_Rate` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Insurance_Premium_Amt` double(12,2) DEFAULT NULL,
  `Gross_Amount` double(12,2) NOT NULL DEFAULT '0.00',
  `STATUS` varchar(5) DEFAULT NULL,
  `Criteria` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Commission_Rate` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `BaseCommission` double(12,2) DEFAULT NULL,
  `MTDWeight_Bucket` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `MTDCommission` int NOT NULL,
  `InsuranceCommission` double(10,2) DEFAULT NULL,
  `VASCommission_Rate` int NOT NULL,
  `VASAmount` decimal(10,0) DEFAULT NULL,
  `VASShipment` bigint DEFAULT NULL,
  `VASCommission` bigint DEFAULT NULL,
  `mtd_Amount` double(12,2) DEFAULT NULL,
  `TotalCommission` double(12,2) DEFAULT NULL,
  PRIMARY KEY (`cn_number`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cash_consignments_dump_lhe` */

DROP TABLE IF EXISTS `hr_cash_consignments_dump_lhe`;

CREATE TABLE `hr_cash_consignments_dump_lhe` (
  `Billing_Type` varchar(10) DEFAULT NULL,
  `cn_number` varchar(60) NOT NULL DEFAULT '',
  `Station_id` varchar(5) DEFAULT NULL,
  `Station` varchar(50) DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `no_of_peices` int DEFAULT NULL,
  `weight` double DEFAULT NULL,
  `Weight_KG` double DEFAULT NULL,
  `Weight_Type` varchar(7) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Weight_Bucket` varchar(13) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `shipment_id` bigint DEFAULT NULL,
  `shipment_type` varchar(45) DEFAULT NULL,
  `dest_City_id` varchar(5) DEFAULT NULL,
  `Overnight_Zone` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `Destination` varchar(50) DEFAULT NULL,
  `Dest_P` varchar(1) DEFAULT NULL,
  `vendor_id` int unsigned DEFAULT '0',
  `vendor_name` varchar(150) DEFAULT NULL,
  `Leopard_id` varchar(5) DEFAULT NULL,
  `Leopard_Name` varchar(50) DEFAULT NULL,
  `express_id` varchar(60) DEFAULT NULL,
  `express_name` varchar(150) DEFAULT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `client_id` varchar(6) DEFAULT NULL,
  `company_id` varchar(30) DEFAULT NULL,
  `activity_date` date DEFAULT NULL,
  `rate` decimal(18,2) DEFAULT NULL,
  `dec_value` double NOT NULL DEFAULT '0',
  `Insurance_Rate` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Insurance_Premium_Amt` double NOT NULL DEFAULT '0',
  `Gross_Amount` double DEFAULT NULL,
  `STATUS` varchar(2) DEFAULT NULL,
  `Criteria` varchar(12) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Commission_Rate` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `BaseCommission` double DEFAULT NULL,
  `MTDWeight_Bucket` varchar(13) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `MTDCommission` int NOT NULL DEFAULT '0',
  `InsuranceCommission` double DEFAULT NULL,
  `VASCommission_Rate` int NOT NULL DEFAULT '0',
  `VASAmount` decimal(32,0) DEFAULT NULL,
  `VASShipment` bigint DEFAULT NULL,
  `VASCommission` bigint DEFAULT NULL,
  `mtd_Amount` double DEFAULT NULL,
  `TotalCommission` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cash_consignments_dump_nov` */

DROP TABLE IF EXISTS `hr_cash_consignments_dump_nov`;

CREATE TABLE `hr_cash_consignments_dump_nov` (
  `Billing_Type` varchar(15) DEFAULT NULL,
  `cn_number` varchar(15) NOT NULL DEFAULT '',
  `Station_id` varchar(5) NOT NULL DEFAULT '',
  `Station` varchar(50) DEFAULT NULL,
  `billing_date` date NOT NULL DEFAULT '0000-00-00',
  `no_of_peices` int NOT NULL,
  `weight` double(10,2) NOT NULL,
  `Weight_KG` double(10,2) DEFAULT NULL,
  `Weight_Type` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '',
  `Weight_Bucket` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT '',
  `shipment_id` bigint DEFAULT NULL,
  `shipment_type` varchar(50) DEFAULT NULL,
  `dest_City_id` varchar(5) DEFAULT NULL,
  `Overnight_Zone` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `Destination` varchar(50) DEFAULT NULL,
  `Dest_P` varchar(5) DEFAULT NULL,
  `vendor_id` int unsigned DEFAULT NULL,
  `vendor_name` varchar(150) DEFAULT NULL,
  `Leopard_id` varchar(5) DEFAULT NULL,
  `Leopard_Name` varchar(50) DEFAULT NULL,
  `express_id` int DEFAULT NULL,
  `express_name` varchar(150) DEFAULT NULL,
  `remarks` varchar(500) DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `company_id` varchar(10) DEFAULT NULL,
  `activity_date` date DEFAULT NULL,
  `rate` decimal(12,2) NOT NULL,
  `dec_value` double(12,2) DEFAULT NULL,
  `Insurance_Rate` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Insurance_Premium_Amt` double(12,2) DEFAULT NULL,
  `Gross_Amount` double(12,2) NOT NULL DEFAULT '0.00',
  `STATUS` varchar(5) DEFAULT NULL,
  `Criteria` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `Commission_Rate` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `BaseCommission` double(12,2) DEFAULT NULL,
  `MTDWeight_Bucket` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `MTDCommission` int NOT NULL,
  `InsuranceCommission` double(10,2) DEFAULT NULL,
  `VASCommission_Rate` int NOT NULL,
  `VASAmount` decimal(10,0) DEFAULT NULL,
  `VASShipment` bigint DEFAULT NULL,
  `VASCommission` bigint DEFAULT NULL,
  `mtd_Amount` double(12,2) DEFAULT NULL,
  `TotalCommission` double(12,2) DEFAULT NULL,
  PRIMARY KEY (`cn_number`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cash_consignments_hist` */

DROP TABLE IF EXISTS `hr_cash_consignments_hist`;

CREATE TABLE `hr_cash_consignments_hist` (
  `cn_number` varchar(15) NOT NULL,
  `Station_id` varchar(5) NOT NULL DEFAULT '',
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `Shipment_id` varchar(2) NOT NULL,
  `Shipment` varchar(3) NOT NULL,
  `dest_City_id` varchar(5) NOT NULL,
  `Overnight_Zone` varchar(1) DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `cour_id` varchar(5) NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cash_consignments_stag` */

DROP TABLE IF EXISTS `hr_cash_consignments_stag`;

CREATE TABLE `hr_cash_consignments_stag` (
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `rate` decimal(12,2) NOT NULL,
  `Net_Amt` decimal(12,2) DEFAULT '0.00',
  `dec_value` decimal(12,2) DEFAULT '0.00',
  `Insurance_Rate` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Insurance_Premium_Amt` decimal(12,2) DEFAULT '0.00',
  `amount` decimal(12,2) NOT NULL,
  `Insurance_Comm` decimal(12,2) DEFAULT '0.00',
  `Shipment_id` varchar(2) CHARACTER SET latin1 NOT NULL,
  `Shipment` varchar(3) CHARACTER SET latin1 NOT NULL,
  `dest_City_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `Overnight_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `Overland_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_cash_consignments_temp` */

DROP TABLE IF EXISTS `hr_cash_consignments_temp`;

CREATE TABLE `hr_cash_consignments_temp` (
  `cn_number` varchar(15) NOT NULL,
  `Station_id` varchar(5) NOT NULL DEFAULT '',
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `Shipment_id` varchar(2) NOT NULL,
  `Shipment` varchar(3) NOT NULL,
  `dest_City_id` varchar(5) NOT NULL,
  `Overnight_Zone` varchar(1) DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `cour_id` varchar(5) NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cash_consignments_test_isl` */

DROP TABLE IF EXISTS `hr_cash_consignments_test_isl`;

CREATE TABLE `hr_cash_consignments_test_isl` (
  `Billing_Type` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `cn_number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Station_id` varchar(5) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `Station` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `Weight_KG` decimal(10,2) DEFAULT NULL,
  `Weight_Type` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `Weight_Bucket` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Shipment_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `shipment_type` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `dest_City_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Overnight_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `Overland_Zone` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `Destination` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Dest_P` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `vendor_id` int DEFAULT NULL,
  `vendor_name` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `cour_Name` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `express_id` int DEFAULT NULL,
  `express_name` varchar(150) CHARACTER SET latin1 DEFAULT NULL,
  `remarks` varchar(800) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `company_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `activity_date` datetime DEFAULT NULL,
  `rate` decimal(12,2) NOT NULL,
  `dec_value` decimal(12,2) DEFAULT NULL,
  `Insurance_Rate` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Insurance_Premium_Amt` decimal(12,2) DEFAULT '0.00',
  `Gross_Amount` decimal(12,2) NOT NULL,
  `status` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Criteria` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Commission_Rate` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `BaseCommission` decimal(12,2) DEFAULT NULL,
  `MTDWeight_Bucket` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `MTDCommission` int DEFAULT NULL,
  `InsuranceCommission` decimal(10,2) DEFAULT NULL,
  `VASCommission_Rate` int DEFAULT NULL,
  `VASAmount` int DEFAULT NULL,
  `VASShipment` int DEFAULT NULL,
  `VASCommission` int DEFAULT NULL,
  `mtd_Amount` decimal(12,2) DEFAULT NULL,
  `TotalCommission` decimal(12,2) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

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
  `BranchLocation` int DEFAULT NULL,
  `CreatedBy` varchar(9) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(9) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `CityType` varchar(60) DEFAULT NULL,
  KEY `idx_station_id` (`station_id`)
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
  `BranchLocation` int DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `CityType` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT 'Allied',
  PRIMARY KEY (`Code`),
  KEY `fk_city_Province_idx` (`ProvCode`),
  KEY `fk_city_Country_idx` (`CountryCode`),
  KEY `fk_city_RZone_idx` (`RZoneCode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_closeprocesses` */

DROP TABLE IF EXISTS `hr_closeprocesses`;

CREATE TABLE `hr_closeprocesses` (
  `City` varchar(3) NOT NULL,
  `year` int NOT NULL,
  `Month` int NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`City`,`year`,`Month`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_cod_consignments` */

DROP TABLE IF EXISTS `hr_cod_consignments`;

CREATE TABLE `hr_cod_consignments` (
  `Cyear` int DEFAULT NULL,
  `CMonth` int DEFAULT NULL,
  `CN_Number` varchar(15) NOT NULL,
  `Arivl_Dest` varchar(5) NOT NULL DEFAULT '',
  `Cour_id` varchar(5) NOT NULL,
  `Cour_date` date DEFAULT NULL,
  `Delivery_date` date NOT NULL,
  `Delivery_time` varchar(10) DEFAULT NULL,
  `Peices` int DEFAULT NULL,
  `Weight` decimal(10,2) DEFAULT NULL,
  `Reason` varchar(50) DEFAULT NULL,
  `Receiver_Name` varchar(60) DEFAULT NULL,
  `BH_Remarks` varchar(15) DEFAULT NULL,
  `CN_Type` varchar(10) DEFAULT NULL,
  `CN_STATUS` varchar(10) DEFAULT NULL,
  `Cr_Amount` decimal(10,2) DEFAULT NULL,
  `Cr_Entry_Date` datetime DEFAULT NULL,
  `Cr_Depositslip` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cr_Mode` varchar(5) DEFAULT NULL,
  `DateDif` int DEFAULT '0',
  `IsPrepaid` bit(1) DEFAULT b'0',
  `ComAmnt` decimal(10,2) DEFAULT '0.00',
  `Remarks` varchar(100) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  PRIMARY KEY (`CN_Number`),
  KEY `delivery` (`Delivery_date`),
  KEY `entry` (`Cr_Entry_Date`),
  KEY `cdate` (`Cour_date`),
  KEY `station` (`Arivl_Dest`),
  KEY `idx_year_month_dest` (`Cyear`,`CMonth`,`Arivl_Dest`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=101;

/*Table structure for table `hr_cod_consignments_bhund_feb2026` */

DROP TABLE IF EXISTS `hr_cod_consignments_bhund_feb2026`;

CREATE TABLE `hr_cod_consignments_bhund_feb2026` (
  `Cyear` int DEFAULT NULL,
  `CMonth` int DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Arivl_Dest` varchar(5) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `Cour_date` date DEFAULT NULL,
  `Delivery_date` date NOT NULL,
  `Delivery_time` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Peices` int DEFAULT NULL,
  `Weight` decimal(10,2) DEFAULT NULL,
  `Reason` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Receiver_Name` varchar(60) CHARACTER SET latin1 DEFAULT NULL,
  `BH_Remarks` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Type` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `CN_STATUS` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Cr_Amount` decimal(10,2) DEFAULT NULL,
  `Cr_Entry_Date` datetime DEFAULT NULL,
  `Cr_Depositslip` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cr_Mode` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `DateDif` int DEFAULT '0',
  `IsPrepaid` bit(1) DEFAULT b'0',
  `ComAmnt` decimal(10,2) DEFAULT '0.00',
  `Remarks` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_cod_consignments_hist` */

DROP TABLE IF EXISTS `hr_cod_consignments_hist`;

CREATE TABLE `hr_cod_consignments_hist` (
  `Cyear` int DEFAULT NULL,
  `CMonth` int DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Arivl_Dest` varchar(5) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `Cour_date` date DEFAULT NULL,
  `Delivery_date` date NOT NULL,
  `Delivery_time` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Peices` int DEFAULT NULL,
  `Weight` decimal(10,2) DEFAULT NULL,
  `Reason` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Receiver_Name` varchar(60) CHARACTER SET latin1 DEFAULT NULL,
  `BH_Remarks` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Type` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `CN_STATUS` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Cr_Amount` decimal(10,2) DEFAULT NULL,
  `Cr_Entry_Date` datetime DEFAULT NULL,
  `Cr_Depositslip` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cr_Mode` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `DateDif` int DEFAULT '0',
  `IsPrepaid` bit(1) DEFAULT b'0',
  `ComAmnt` decimal(10,2) DEFAULT '0.00',
  `Remarks` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_cod_consignments_new` */

DROP TABLE IF EXISTS `hr_cod_consignments_new`;

CREATE TABLE `hr_cod_consignments_new` (
  `Cyear` int DEFAULT NULL,
  `CMonth` int DEFAULT NULL,
  `CN_Number` varchar(15) NOT NULL,
  `Arivl_Dest` varchar(5) NOT NULL DEFAULT '',
  `Cour_id` varchar(5) NOT NULL,
  `Cour_date` date DEFAULT NULL,
  `Delivery_date` date NOT NULL,
  `Delivery_time` varchar(10) DEFAULT NULL,
  `Peices` int DEFAULT NULL,
  `Weight` decimal(10,2) DEFAULT NULL,
  `Reason` varchar(50) DEFAULT NULL,
  `Receiver_Name` varchar(60) DEFAULT NULL,
  `BH_Remarks` varchar(15) DEFAULT NULL,
  `CN_Type` varchar(10) DEFAULT NULL,
  `CN_STATUS` varchar(10) DEFAULT NULL,
  `Cr_Amount` decimal(10,2) DEFAULT NULL,
  `Cr_Entry_Date` datetime DEFAULT NULL,
  `Cr_Depositslip` varchar(30) DEFAULT NULL,
  `Cr_Mode` varchar(5) DEFAULT NULL,
  `DateDif` int DEFAULT '0',
  `IsPrepaid` bit(1) DEFAULT b'0',
  `ComAmnt` decimal(10,2) DEFAULT '0.00',
  `Remarks` varchar(100) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  PRIMARY KEY (`CN_Number`),
  KEY `delivery` (`Delivery_date`),
  KEY `entry` (`Cr_Entry_Date`),
  KEY `cdate` (`Cour_date`),
  KEY `station` (`Arivl_Dest`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=101;

/*Table structure for table `hr_cod_consignments_new1` */

DROP TABLE IF EXISTS `hr_cod_consignments_new1`;

CREATE TABLE `hr_cod_consignments_new1` (
  `Cyear` int DEFAULT NULL,
  `CMonth` int DEFAULT NULL,
  `CN_Number` varchar(15) NOT NULL,
  `Arivl_Dest` varchar(5) NOT NULL DEFAULT '',
  `Cour_id` varchar(5) NOT NULL,
  `Cour_date` date DEFAULT NULL,
  `Delivery_date` date NOT NULL,
  `Delivery_time` varchar(10) DEFAULT NULL,
  `Peices` int DEFAULT NULL,
  `Weight` decimal(10,2) DEFAULT NULL,
  `Reason` varchar(50) DEFAULT NULL,
  `Receiver_Name` varchar(60) DEFAULT NULL,
  `BH_Remarks` varchar(15) DEFAULT NULL,
  `CN_Type` varchar(10) DEFAULT NULL,
  `CN_STATUS` varchar(10) DEFAULT NULL,
  `Cr_Amount` decimal(10,2) DEFAULT NULL,
  `Cr_Entry_Date` datetime DEFAULT NULL,
  `Cr_Depositslip` varchar(30) DEFAULT NULL,
  `Cr_Mode` varchar(5) DEFAULT NULL,
  `DateDif` int DEFAULT '0',
  `IsPrepaid` bit(1) DEFAULT b'0',
  `ComAmnt` decimal(10,2) DEFAULT '0.00',
  `Remarks` varchar(100) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  PRIMARY KEY (`CN_Number`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=101;

/*Table structure for table `hr_cod_consignments_old` */

DROP TABLE IF EXISTS `hr_cod_consignments_old`;

CREATE TABLE `hr_cod_consignments_old` (
  `Cyear` int DEFAULT NULL,
  `CMonth` int DEFAULT NULL,
  `CN_Number` varchar(15) NOT NULL,
  `Arivl_Dest` varchar(5) NOT NULL DEFAULT '',
  `Cour_id` varchar(5) NOT NULL,
  `Cour_date` date DEFAULT NULL,
  `Delivery_date` date NOT NULL,
  `Delivery_time` varchar(10) DEFAULT NULL,
  `Peices` int DEFAULT NULL,
  `Weight` decimal(10,2) DEFAULT NULL,
  `Reason` varchar(50) DEFAULT NULL,
  `Receiver_Name` varchar(60) DEFAULT NULL,
  `BH_Remarks` varchar(15) DEFAULT NULL,
  `CN_Type` varchar(10) DEFAULT NULL,
  `CN_STATUS` varchar(10) DEFAULT NULL,
  `Cr_Amount` decimal(10,2) DEFAULT NULL,
  `Cr_Entry_Date` datetime DEFAULT NULL,
  `Cr_Depositslip` varchar(30) DEFAULT NULL,
  `Cr_Mode` varchar(5) DEFAULT NULL,
  `DateDif` int DEFAULT '0',
  `IsPrepaid` bit(1) DEFAULT b'0',
  `ComAmnt` decimal(10,2) DEFAULT '0.00',
  `CreatedDate` datetime DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  PRIMARY KEY (`CN_Number`),
  KEY `delivery` (`Delivery_date`),
  KEY `entry` (`Cr_Entry_Date`),
  KEY `cdate` (`Cour_date`),
  KEY `station` (`Arivl_Dest`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=101;

/*Table structure for table `hr_cod_consignments_stag` */

DROP TABLE IF EXISTS `hr_cod_consignments_stag`;

CREATE TABLE `hr_cod_consignments_stag` (
  `Cyear` int DEFAULT NULL,
  `CMonth` int DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 NOT NULL,
  `Arivl_Dest` varchar(5) CHARACTER SET latin1 NOT NULL DEFAULT '',
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `Cour_date` date DEFAULT NULL,
  `Delivery_date` date NOT NULL,
  `Delivery_time` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Peices` int DEFAULT NULL,
  `Weight` decimal(10,2) DEFAULT NULL,
  `Reason` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Receiver_Name` varchar(60) CHARACTER SET latin1 DEFAULT NULL,
  `BH_Remarks` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Type` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `CN_STATUS` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Cr_Amount` decimal(10,2) DEFAULT NULL,
  `Cr_Entry_Date` datetime DEFAULT NULL,
  `Cr_Depositslip` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `Cr_Mode` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `DateDif` int DEFAULT '0',
  `IsPrepaid` bit(1) DEFAULT b'0',
  `ComAmnt` decimal(10,2) DEFAULT '0.00',
  `Remarks` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission` */

DROP TABLE IF EXISTS `hr_codcommission`;

CREATE TABLE `hr_codcommission` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) NOT NULL,
  `City` varchar(45) NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`year`,`month`,`Cour_id`,`City`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_codcommission_2026` */

DROP TABLE IF EXISTS `hr_codcommission_2026`;

CREATE TABLE `hr_codcommission_2026` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_backup_feb2026` */

DROP TABLE IF EXISTS `hr_codcommission_backup_feb2026`;

CREATE TABLE `hr_codcommission_backup_feb2026` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_backup_till_jan2026` */

DROP TABLE IF EXISTS `hr_codcommission_backup_till_jan2026`;

CREATE TABLE `hr_codcommission_backup_till_jan2026` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_bhund_feb_2026` */

DROP TABLE IF EXISTS `hr_codcommission_bhund_feb_2026`;

CREATE TABLE `hr_codcommission_bhund_feb_2026` (
  `Code` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `cn_count` bigint NOT NULL DEFAULT '0',
  `HubId` int DEFAULT NULL,
  `FullName` varchar(135) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_cod_bonus_dump` */

DROP TABLE IF EXISTS `hr_codcommission_cod_bonus_dump`;

CREATE TABLE `hr_codcommission_cod_bonus_dump` (
  `year` int,
  `month` int,
  `Cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `City` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `CnCount` bigint NOT NULL DEFAULT '0',
  `ARVL_DEST` int DEFAULT NULL,
  `CODBonus` double DEFAULT NULL,
  `CODDeduction` double DEFAULT NULL,
  `CreatedBy` int NOT NULL DEFAULT '0',
  `CreatedDate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_cod_bonus_dump_hammad_lahore` */

DROP TABLE IF EXISTS `hr_codcommission_cod_bonus_dump_hammad_lahore`;

CREATE TABLE `hr_codcommission_cod_bonus_dump_hammad_lahore` (
  `year` int,
  `month` int,
  `Cour_id` varchar(5) CHARACTER SET utf8 DEFAULT NULL,
  `City` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `CnCount` bigint NOT NULL DEFAULT '0',
  `arvl_dest` bigint DEFAULT NULL,
  `CODBonus` double DEFAULT NULL,
  `CODDeduction` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `CreatedDate` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_cod_bonus_dump_hammad_march` */

DROP TABLE IF EXISTS `hr_codcommission_cod_bonus_dump_hammad_march`;

CREATE TABLE `hr_codcommission_cod_bonus_dump_hammad_march` (
  `year` int,
  `month` int,
  `Cour_id` varchar(5) CHARACTER SET utf8 DEFAULT NULL,
  `City` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `CnCount` bigint NOT NULL DEFAULT '0',
  `arvl_dest` bigint DEFAULT NULL,
  `CODBonus` double DEFAULT NULL,
  `CODDeduction` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `CreatedDate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_cod_bonus_dump_moazzam` */

DROP TABLE IF EXISTS `hr_codcommission_cod_bonus_dump_moazzam`;

CREATE TABLE `hr_codcommission_cod_bonus_dump_moazzam` (
  `year` int,
  `month` int,
  `Cour_id` varchar(5) CHARACTER SET utf8 DEFAULT NULL,
  `City` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `CnCount` bigint NOT NULL DEFAULT '0',
  `arvl_dest` bigint DEFAULT NULL,
  `CODBonus` double DEFAULT NULL,
  `CODDeduction` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `CreatedDate` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_cod_bonus_dump_moazzam_feb` */

DROP TABLE IF EXISTS `hr_codcommission_cod_bonus_dump_moazzam_feb`;

CREATE TABLE `hr_codcommission_cod_bonus_dump_moazzam_feb` (
  `year` int,
  `month` int,
  `Cour_id` varchar(5) CHARACTER SET utf8 DEFAULT NULL,
  `City` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `CnCount` bigint NOT NULL DEFAULT '0',
  `arvl_dest` bigint DEFAULT NULL,
  `CODBonus` double DEFAULT NULL,
  `CODDeduction` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `CreatedDate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_cod_bonus_feb_2026` */

DROP TABLE IF EXISTS `hr_codcommission_cod_bonus_feb_2026`;

CREATE TABLE `hr_codcommission_cod_bonus_feb_2026` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_dump` */

DROP TABLE IF EXISTS `hr_codcommission_dump`;

CREATE TABLE `hr_codcommission_dump` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_first_attempt_feb_2026` */

DROP TABLE IF EXISTS `hr_codcommission_first_attempt_feb_2026`;

CREATE TABLE `hr_codcommission_first_attempt_feb_2026` (
  `year` int,
  `month` int,
  `Cour_id` varchar(5) CHARACTER SET latin1,
  `City` varchar(45) CHARACTER SET latin1,
  `CnCount` int DEFAULT '0',
  `Commission` int DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_hammad_feb` */

DROP TABLE IF EXISTS `hr_codcommission_hammad_feb`;

CREATE TABLE `hr_codcommission_hammad_feb` (
  `year` int,
  `month` int,
  `Cour_id` varchar(5) CHARACTER SET utf8 DEFAULT NULL,
  `City` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `CnCount` bigint NOT NULL DEFAULT '0',
  `arvl_dest` bigint DEFAULT NULL,
  `CODBonus` double DEFAULT NULL,
  `CODDeduction` double DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `CreatedDate` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_hammad_march` */

DROP TABLE IF EXISTS `hr_codcommission_hammad_march`;

CREATE TABLE `hr_codcommission_hammad_march` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_jan` */

DROP TABLE IF EXISTS `hr_codcommission_jan`;

CREATE TABLE `hr_codcommission_jan` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_log` */

DROP TABLE IF EXISTS `hr_codcommission_log`;

CREATE TABLE `hr_codcommission_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `city` varchar(45) DEFAULT NULL,
  `station_id` int DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `rows_inserted` int DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `error_message` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=231 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_moazzam` */

DROP TABLE IF EXISTS `hr_codcommission_moazzam`;

CREATE TABLE `hr_codcommission_moazzam` (
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `CnCount_old` decimal(32,0) DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `deduction` double DEFAULT NULL,
  `bonus` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_moazzam_final` */

DROP TABLE IF EXISTS `hr_codcommission_moazzam_final`;

CREATE TABLE `hr_codcommission_moazzam_final` (
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `CnCount_old` decimal(32,0) DEFAULT NULL,
  `rate` double DEFAULT NULL,
  `deduction` double DEFAULT NULL,
  `bonus` double DEFAULT NULL,
  `CODAmount` decimal(34,0) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_oct` */

DROP TABLE IF EXISTS `hr_codcommission_oct`;

CREATE TABLE `hr_codcommission_oct` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codcommission_test` */

DROP TABLE IF EXISTS `hr_codcommission_test`;

CREATE TABLE `hr_codcommission_test` (
  `year` int NOT NULL,
  `month` int NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 NOT NULL,
  `City` varchar(45) CHARACTER SET latin1 NOT NULL,
  `CnCount` int NOT NULL DEFAULT '0',
  `Commission` int NOT NULL DEFAULT '0',
  `CODBonus` decimal(12,2) DEFAULT '0.00',
  `CODDeduction` decimal(12,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codreturn_consignments` */

DROP TABLE IF EXISTS `hr_codreturn_consignments`;

CREATE TABLE `hr_codreturn_consignments` (
  `Station_id` varchar(5) DEFAULT NULL,
  `HubName` varchar(50) DEFAULT NULL,
  `COUR_DATE` date DEFAULT NULL,
  `COUR_Time` varchar(10) DEFAULT NULL,
  `CN_NUMBER` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `COURIER_ID` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `CodeTypeId` int DEFAULT NULL,
  `CodeType` varchar(50) DEFAULT NULL,
  `book_date` date DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `company_id` int DEFAULT NULL,
  `shipment_name` varchar(150) DEFAULT NULL,
  `brand_name` varchar(100) DEFAULT NULL,
  `shipment_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `consignment_name` varchar(100) DEFAULT NULL,
  `consignment_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `return_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `return_location` varchar(20) DEFAULT NULL,
  `STATUS` varchar(5) DEFAULT NULL,
  `DELIVERY_DATE` date DEFAULT NULL,
  `DELIVERY_TIME` varchar(10) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `RatePerShipment` decimal(10,2) DEFAULT NULL,
  `OpsInc` decimal(10,2) DEFAULT NULL,
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`CN_NUMBER`,`Year`,`Month`),
  KEY `Year` (`Year`),
  KEY `Month` (`Month`),
  KEY `Station_id` (`Station_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codreturn_consignments_rwp_cn` */

DROP TABLE IF EXISTS `hr_codreturn_consignments_rwp_cn`;

CREATE TABLE `hr_codreturn_consignments_rwp_cn` (
  `Station_id` varchar(5) DEFAULT NULL,
  `HubName` varchar(50) DEFAULT NULL,
  `COUR_DATE` date DEFAULT NULL,
  `COUR_Time` varchar(10) DEFAULT NULL,
  `CN_NUMBER` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `COURIER_ID` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `CodeTypeId` int DEFAULT NULL,
  `CodeType` varchar(50) DEFAULT NULL,
  `book_date` date DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `company_id` int DEFAULT NULL,
  `shipment_name` varchar(150) DEFAULT NULL,
  `brand_name` varchar(100) DEFAULT NULL,
  `shipment_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `consignment_name` varchar(100) DEFAULT NULL,
  `consignment_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `return_address` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `return_location` varchar(20) DEFAULT NULL,
  `STATUS` varchar(5) DEFAULT NULL,
  `DELIVERY_DATE` date DEFAULT NULL,
  `DELIVERY_TIME` varchar(10) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `RatePerShipment` decimal(10,2) DEFAULT NULL,
  `OpsInc` decimal(10,2) DEFAULT NULL,
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codreturncommission` */

DROP TABLE IF EXISTS `hr_codreturncommission`;

CREATE TABLE `hr_codreturncommission` (
  `StationId` varchar(5) DEFAULT NULL,
  `CourierId` varchar(6) DEFAULT NULL,
  `Courier_Name` varchar(45) DEFAULT NULL,
  `No_Of_Shipment` int DEFAULT NULL,
  `No_Of_Pieces` int DEFAULT NULL,
  `TotalCommission` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `ComYear` int DEFAULT NULL,
  `ComMonth` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  KEY `idx_year_month_station` (`ComYear`,`ComMonth`,`StationId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_codreturncommission_rwp_cn` */

DROP TABLE IF EXISTS `hr_codreturncommission_rwp_cn`;

CREATE TABLE `hr_codreturncommission_rwp_cn` (
  `StationId` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Courier_Name` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `No_Of_Shipment` int DEFAULT NULL,
  `No_Of_Pieces` int DEFAULT NULL,
  `TotalCommission` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `ComYear` int DEFAULT NULL,
  `ComMonth` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_codreturncommissionprocess` */

DROP TABLE IF EXISTS `hr_codreturncommissionprocess`;

CREATE TABLE `hr_codreturncommissionprocess` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `GlLocationId` int DEFAULT NULL,
  `CourierID` varchar(6) DEFAULT NULL,
  `RateId` int DEFAULT NULL,
  `OleCommission` decimal(12,2) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  KEY `idx_year_month_loc` (`Year`,`Month`,`GlLocationId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_comm_insentives` */

DROP TABLE IF EXISTS `hr_comm_insentives`;

CREATE TABLE `hr_comm_insentives` (
  `Code` varchar(3) NOT NULL,
  `city` varchar(3) NOT NULL,
  `Fromdate` datetime NOT NULL,
  `Todate` datetime DEFAULT NULL,
  `CR_DOM` decimal(4,2) NOT NULL,
  `CR_LCL` decimal(4,2) NOT NULL,
  `CR_BANK` decimal(4,2) NOT NULL,
  `CR_BULK` decimal(4,2) NOT NULL,
  `CZ_ON_500_LCL` decimal(4,2) NOT NULL,
  `CZ_ON_500_SAME` decimal(4,2) NOT NULL,
  `CZ_ON_500_OTHER` decimal(4,2) NOT NULL,
  `CZ_ON_KG_LCL` decimal(4,2) NOT NULL,
  `CZ_ON_KG_SAME` decimal(4,2) NOT NULL,
  `CZ_ON_KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_ON_AKG_LCL` decimal(4,2) NOT NULL,
  `CZ_ON_AKG_SAME` decimal(4,2) NOT NULL,
  `CZ_ON_AKG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_1KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_1KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_1KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_A1KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_A1KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_A1KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_2KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_2KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_2KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_A2KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_A2KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_A2KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_5KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_5KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_5KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_A5KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_A5KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_A5KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_10KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_10KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_10KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_A10KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_A10KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_A10KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_25KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_25KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_25KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_YB_A25KG_LCL` decimal(4,2) NOT NULL,
  `CZ_YB_A25KG_SAME` decimal(4,2) NOT NULL,
  `CZ_YB_A25KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_FL_500_LCL` decimal(4,2) NOT NULL,
  `CZ_FL_500_SAME` decimal(4,2) NOT NULL,
  `CZ_FL_500_OTHER` decimal(4,2) NOT NULL,
  `CZ_FL_KG_LCL` decimal(4,2) NOT NULL,
  `CZ_FL_KG_SAME` decimal(4,2) NOT NULL,
  `CZ_FL_KG_OTHER` decimal(4,2) NOT NULL,
  `CZ_FL_AKG_LCL` decimal(4,2) NOT NULL,
  `CZ_FL_AKG_SAME` decimal(4,2) NOT NULL,
  `CZ_FL_AKG_OTHER` decimal(4,2) NOT NULL,
  `CZ_EC_5KG_ALL` decimal(4,2) NOT NULL,
  `CZ_EC_AKG_ALL` decimal(4,2) NOT NULL,
  `CZ_OL_ZONEA` decimal(4,2) NOT NULL,
  `CZ_OL_ZONEB` decimal(4,2) NOT NULL,
  `CZ_PP_500_LCL` decimal(4,2) NOT NULL,
  `CZ_PP_250_OTHER` decimal(4,2) NOT NULL,
  `CZ_PP_500_OTHER` decimal(4,2) NOT NULL,
  `CZ_LL_ALL` decimal(4,2) NOT NULL,
  `CZ_LL_ALL_FIX` decimal(4,2) NOT NULL,
  `CZ_INT_ALL` decimal(4,2) NOT NULL,
  `CZ_INT_ALL_FIX` decimal(4,2) NOT NULL,
  `MofaOTO` decimal(4,2) NOT NULL,
  `MofaOTD` decimal(4,2) NOT NULL,
  `CZ_YB_15KG_LCL` decimal(4,2) DEFAULT NULL,
  `CZ_YB_15KG_SAME` decimal(4,2) DEFAULT NULL,
  `CZ_YB_15KG_OTHER` decimal(4,2) DEFAULT NULL,
  `CZ_YB_A15KG_LCL` decimal(4,2) DEFAULT NULL,
  `CZ_YB_A15KG_SAME` decimal(4,2) DEFAULT NULL,
  `CZ_YB_A15KG_OTHER` decimal(4,2) DEFAULT NULL,
  `Rms_Cod_Booking` decimal(4,2) DEFAULT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=16384;

/*Table structure for table `hr_comm_rates` */

DROP TABLE IF EXISTS `hr_comm_rates`;

CREATE TABLE `hr_comm_rates` (
  `Code` varchar(3) NOT NULL,
  `Citycode` varchar(3) NOT NULL,
  `DOM_Cash` decimal(5,2) NOT NULL,
  `DOM_Credit` decimal(5,2) NOT NULL,
  `LCL_Cash` decimal(5,2) NOT NULL,
  `LCL_Credit` decimal(5,2) NOT NULL,
  `LCL_DLD` decimal(5,2) NOT NULL,
  `PMCL` decimal(5,2) NOT NULL,
  `INTL` decimal(5,2) NOT NULL,
  `Porter` decimal(5,2) NOT NULL,
  `COD` decimal(5,2) NOT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`,`Citycode`),
  KEY `FK_hr_comm_rates_hr_city_Code` (`Citycode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_commission_automation_log` */

DROP TABLE IF EXISTS `hr_commission_automation_log`;

CREATE TABLE `hr_commission_automation_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `job_run_id` varchar(50) NOT NULL,
  `triggered_by` varchar(100) DEFAULT NULL,
  `triggered_by_user_id` varchar(20) DEFAULT NULL,
  `year` smallint NOT NULL,
  `month` tinyint NOT NULL,
  `commission_type` varchar(50) NOT NULL,
  `city_code` varchar(20) NOT NULL,
  `city_name` varchar(100) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `progress_pct` tinyint NOT NULL DEFAULT '0',
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `error_message` text,
  `retry_count` tinyint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `processed_count` int NOT NULL DEFAULT '0',
  `total_count` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_run` (`job_run_id`),
  KEY `idx_period` (`year`,`month`)
) ENGINE=InnoDB AUTO_INCREMENT=1153 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_commission_execution_history` */

DROP TABLE IF EXISTS `hr_commission_execution_history`;

CREATE TABLE `hr_commission_execution_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `execution_source` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Manual',
  `job_run_id` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `year` int NOT NULL,
  `month` int NOT NULL,
  `city_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `city_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `commission_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `triggered_by` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `triggered_by_user_id` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Completed',
  `rows_processed` int NOT NULL DEFAULT '0',
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `duration_ms` int DEFAULT NULL,
  `error_message` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_ym` (`year`,`month`),
  KEY `idx_city_type` (`city_code`,`commission_type`),
  KEY `idx_source` (`execution_source`),
  KEY `idx_created` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2681 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

/*Table structure for table `hr_commissionpolicy` */

DROP TABLE IF EXISTS `hr_commissionpolicy`;

CREATE TABLE `hr_commissionpolicy` (
  `RateID` int NOT NULL AUTO_INCREMENT,
  `ProductId` int DEFAULT NULL,
  `Type` varchar(50) DEFAULT NULL,
  `Rate` decimal(12,2) DEFAULT NULL,
  `RateType` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  `Comments` varchar(250) DEFAULT NULL,
  `IsPercent` bit(1) DEFAULT b'0',
  PRIMARY KEY (`RateID`)
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_commissionprocess` */

DROP TABLE IF EXISTS `hr_commissionprocess`;

CREATE TABLE `hr_commissionprocess` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `citycode` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `emp_no` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `DOM_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_DLD` decimal(8,2) DEFAULT NULL,
  `PMCL` int DEFAULT NULL,
  `DomesticDelivery` decimal(8,2) DEFAULT NULL,
  `INTL_CREDIT` decimal(8,2) DEFAULT NULL,
  `Porter` int DEFAULT NULL,
  `COD` decimal(8,2) DEFAULT NULL,
  `OVERNIGHT` decimal(8,2) DEFAULT NULL,
  `YB1KG` decimal(8,2) DEFAULT NULL,
  `YB2KG` decimal(8,2) DEFAULT NULL,
  `YB5KG` decimal(8,2) DEFAULT NULL,
  `YB10KG` decimal(8,2) DEFAULT NULL,
  `YB15KG` decimal(8,2) DEFAULT '0.00',
  `YB25KG` decimal(8,2) DEFAULT NULL,
  `FLAYER` decimal(8,2) DEFAULT NULL,
  `DETAIN` decimal(8,2) DEFAULT NULL,
  `OVERLAND` decimal(8,2) DEFAULT NULL,
  `PREPAID` decimal(8,2) DEFAULT NULL,
  `LOVELINE` decimal(8,2) DEFAULT NULL,
  `INTL_CASH` decimal(8,2) DEFAULT NULL,
  `OLE_Credit_Booking` decimal(8,2) DEFAULT '0.00',
  `OLE_Dispatch_Proper` decimal(8,2) DEFAULT '0.00',
  `OLE_Transit_Dispatch` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery_OPS` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTO` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTD` decimal(8,2) DEFAULT '0.00',
  `Rms_Cod_Booking` decimal(8,2) DEFAULT NULL,
  `AllInOne` decimal(8,2) DEFAULT NULL,
  `DocumnetCare` decimal(8,2) DEFAULT NULL,
  `MTD` decimal(8,2) DEFAULT NULL,
  `VAS` decimal(8,2) DEFAULT NULL,
  `IntlDox` decimal(8,2) DEFAULT NULL,
  `IntlEconomy` decimal(8,2) DEFAULT NULL,
  `IntlParcel` decimal(8,2) DEFAULT NULL,
  `ONUpto1kg` decimal(8,2) DEFAULT NULL,
  `ONAbove1kg` decimal(8,2) DEFAULT NULL,
  `ONUpto1kgRetailCOD` decimal(8,2) DEFAULT NULL,
  `ONAbove1kgRetailCOD` decimal(8,2) DEFAULT NULL,
  `EconomyRetail` decimal(8,2) DEFAULT NULL,
  `YB1KGRetail` decimal(8,2) DEFAULT NULL,
  `YB2KGRetail` decimal(8,2) DEFAULT NULL,
  `YB5KGRetail` decimal(8,2) DEFAULT NULL,
  `YB10KGRetail` decimal(8,2) DEFAULT NULL,
  `YB15KGRetail` decimal(8,2) DEFAULT NULL,
  `YB25KGRetail` decimal(8,2) DEFAULT NULL,
  `MyCollect` decimal(8,2) DEFAULT NULL,
  `Attestation` decimal(8,2) DEFAULT NULL,
  `CEB_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CEB_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `Cor_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `Cor_Ole_Booking` decimal(8,2) DEFAULT '0.00',
  `CEB_Upto_2KG_Exis` decimal(8,2) DEFAULT NULL,
  `CEB_Upto_2KG_New` decimal(8,2) DEFAULT NULL,
  `CEB_Above_2Kg_Exis` decimal(8,2) DEFAULT NULL,
  `CEB_Above_2Kg_New` decimal(8,2) DEFAULT NULL,
  `ECON_Credit_Booking_Exis` decimal(8,2) DEFAULT NULL,
  `ECON_Credit_Booking_New` decimal(8,2) DEFAULT NULL,
  `OLE_CORP_Booking_Exis` decimal(8,2) DEFAULT NULL,
  `OLE_CORP_Booking_New` decimal(8,2) DEFAULT NULL,
  `Project_Local_Exis` decimal(8,2) DEFAULT NULL,
  `Project_Local_New` decimal(8,2) DEFAULT NULL,
  `Project_Domestic_Exis` decimal(8,2) DEFAULT NULL,
  `Project_Domestic_New` decimal(8,2) DEFAULT NULL,
  `CASH_EXP_BKG_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_EXP_BKG_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Leop_BOX_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `CASH_OLE_Booking` decimal(8,2) DEFAULT '0.00',
  `Insurance_Com` decimal(8,2) DEFAULT '0.00',
  `Retail_Deduction` decimal(8,2) DEFAULT '0.00',
  `Credit_Debit_Card` decimal(8,2) DEFAULT '0.00',
  `ECommerce_Zero_COD` decimal(8,2) DEFAULT '0.00',
  `Passport` decimal(8,2) DEFAULT '0.00',
  `CNIC_Card` decimal(8,2) DEFAULT '0.00',
  `Return_E_Com` decimal(8,2) DEFAULT '0.00',
  `Pickup_Leopard` decimal(8,2) DEFAULT '0.00',
  `COD_Bonus` decimal(8,2) DEFAULT '0.00',
  `COD_Deduction` decimal(8,2) DEFAULT '0.00',
  `SOA` decimal(8,2) DEFAULT '0.00',
  `Utility_Bill` decimal(8,2) DEFAULT '0.00',
  `General_Light_Delivery` decimal(8,2) DEFAULT '0.00',
  `General_Heavy_Delivery` decimal(8,2) DEFAULT '0.00',
  `MTD_Delivery` decimal(8,2) DEFAULT '0.00',
  `Giftwifts_Delivery` decimal(8,2) DEFAULT '0.00',
  `Ecom_overall_SR_Bonus` decimal(8,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  KEY `idx_year_month_city` (`Year`,`Month`,`citycode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_commissionprocess_copy` */

DROP TABLE IF EXISTS `hr_commissionprocess_copy`;

CREATE TABLE `hr_commissionprocess_copy` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `citycode` varchar(3) NOT NULL,
  `Cour_id` varchar(5) DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `DOM_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_DLD` decimal(8,2) DEFAULT NULL,
  `PMCL` int DEFAULT NULL,
  `DomesticDelivery` decimal(8,2) DEFAULT NULL,
  `INTL_CREDIT` decimal(8,2) DEFAULT NULL,
  `Porter` int DEFAULT NULL,
  `COD` decimal(8,2) DEFAULT NULL,
  `OVERNIGHT` decimal(8,2) DEFAULT NULL,
  `YB1KG` decimal(8,2) DEFAULT NULL,
  `YB2KG` decimal(8,2) DEFAULT NULL,
  `YB5KG` decimal(8,2) DEFAULT NULL,
  `YB10KG` decimal(8,2) DEFAULT NULL,
  `YB15KG` decimal(8,2) DEFAULT '0.00',
  `YB25KG` decimal(8,2) DEFAULT NULL,
  `FLAYER` decimal(8,2) DEFAULT NULL,
  `DETAIN` decimal(8,2) DEFAULT NULL,
  `OVERLAND` decimal(8,2) DEFAULT NULL,
  `PREPAID` decimal(8,2) DEFAULT NULL,
  `LOVELINE` decimal(8,2) DEFAULT NULL,
  `INTL_CASH` decimal(8,2) DEFAULT NULL,
  `OLE_Credit_Booking` decimal(8,2) DEFAULT '0.00',
  `OLE_Dispatch_Proper` decimal(8,2) DEFAULT '0.00',
  `OLE_Transit_Dispatch` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery_OPS` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTO` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTD` decimal(8,2) DEFAULT '0.00',
  `Rms_Cod_Booking` decimal(8,2) DEFAULT '0.00',
  `CEB_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CEB_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `Cor_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `Cor_Ole_Booking` decimal(8,2) DEFAULT '0.00',
  `CASH_EXP_BKG_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_EXP_BKG_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Leop_BOX_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `CASH_OLE_Booking` decimal(8,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  KEY `FK_emp` (`emp_no`),
  KEY `FK_hr_commissionprocess_citycode` (`citycode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=171;

/*Table structure for table `hr_commissionprocess_isl_jan` */

DROP TABLE IF EXISTS `hr_commissionprocess_isl_jan`;

CREATE TABLE `hr_commissionprocess_isl_jan` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `citycode` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `emp_no` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `DOM_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_DLD` decimal(8,2) DEFAULT NULL,
  `PMCL` int DEFAULT NULL,
  `DomesticDelivery` decimal(8,2) DEFAULT NULL,
  `INTL_CREDIT` decimal(8,2) DEFAULT NULL,
  `Porter` int DEFAULT NULL,
  `COD` decimal(8,2) DEFAULT NULL,
  `OVERNIGHT` decimal(8,2) DEFAULT NULL,
  `YB1KG` decimal(8,2) DEFAULT NULL,
  `YB2KG` decimal(8,2) DEFAULT NULL,
  `YB5KG` decimal(8,2) DEFAULT NULL,
  `YB10KG` decimal(8,2) DEFAULT NULL,
  `YB15KG` decimal(8,2) DEFAULT '0.00',
  `YB25KG` decimal(8,2) DEFAULT NULL,
  `FLAYER` decimal(8,2) DEFAULT NULL,
  `DETAIN` decimal(8,2) DEFAULT NULL,
  `OVERLAND` decimal(8,2) DEFAULT NULL,
  `PREPAID` decimal(8,2) DEFAULT NULL,
  `LOVELINE` decimal(8,2) DEFAULT NULL,
  `INTL_CASH` decimal(8,2) DEFAULT NULL,
  `OLE_Credit_Booking` decimal(8,2) DEFAULT '0.00',
  `OLE_Dispatch_Proper` decimal(8,2) DEFAULT '0.00',
  `OLE_Transit_Dispatch` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery_OPS` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTO` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTD` decimal(8,2) DEFAULT '0.00',
  `Rms_Cod_Booking` decimal(8,2) DEFAULT NULL,
  `AllInOne` decimal(8,2) DEFAULT NULL,
  `DocumnetCare` decimal(8,2) DEFAULT NULL,
  `MTD` decimal(8,2) DEFAULT NULL,
  `VAS` decimal(8,2) DEFAULT NULL,
  `IntlDox` decimal(8,2) DEFAULT NULL,
  `IntlEconomy` decimal(8,2) DEFAULT NULL,
  `IntlParcel` decimal(8,2) DEFAULT NULL,
  `ONUpto1kg` decimal(8,2) DEFAULT NULL,
  `ONAbove1kg` decimal(8,2) DEFAULT NULL,
  `ONUpto1kgRetailCOD` decimal(8,2) DEFAULT NULL,
  `ONAbove1kgRetailCOD` decimal(8,2) DEFAULT NULL,
  `EconomyRetail` decimal(8,2) DEFAULT NULL,
  `YB1KGRetail` decimal(8,2) DEFAULT NULL,
  `YB2KGRetail` decimal(8,2) DEFAULT NULL,
  `YB5KGRetail` decimal(8,2) DEFAULT NULL,
  `YB10KGRetail` decimal(8,2) DEFAULT NULL,
  `YB15KGRetail` decimal(8,2) DEFAULT NULL,
  `YB25KGRetail` decimal(8,2) DEFAULT NULL,
  `MyCollect` decimal(8,2) DEFAULT NULL,
  `Attestation` decimal(8,2) DEFAULT NULL,
  `CEB_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CEB_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `Cor_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `Cor_Ole_Booking` decimal(8,2) DEFAULT '0.00',
  `CEB_Upto_2KG_Exis` decimal(8,2) DEFAULT NULL,
  `CEB_Upto_2KG_New` decimal(8,2) DEFAULT NULL,
  `CEB_Above_2Kg_Exis` decimal(8,2) DEFAULT NULL,
  `CEB_Above_2Kg_New` decimal(8,2) DEFAULT NULL,
  `ECON_Credit_Booking_Exis` decimal(8,2) DEFAULT NULL,
  `ECON_Credit_Booking_New` decimal(8,2) DEFAULT NULL,
  `OLE_CORP_Booking_Exis` decimal(8,2) DEFAULT NULL,
  `OLE_CORP_Booking_New` decimal(8,2) DEFAULT NULL,
  `Project_Local_Exis` decimal(8,2) DEFAULT NULL,
  `Project_Local_New` decimal(8,2) DEFAULT NULL,
  `Project_Domestic_Exis` decimal(8,2) DEFAULT NULL,
  `Project_Domestic_New` decimal(8,2) DEFAULT NULL,
  `CASH_EXP_BKG_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_EXP_BKG_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Leop_BOX_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `CASH_OLE_Booking` decimal(8,2) DEFAULT '0.00',
  `Insurance_Com` decimal(8,2) DEFAULT '0.00',
  `Retail_Deduction` decimal(8,2) DEFAULT '0.00',
  `Credit_Debit_Card` decimal(8,2) DEFAULT '0.00',
  `ECommerce_Zero_COD` decimal(8,2) DEFAULT '0.00',
  `Passport` decimal(8,2) DEFAULT '0.00',
  `CNIC_Card` decimal(8,2) DEFAULT '0.00',
  `Return_E_Com` decimal(8,2) DEFAULT '0.00',
  `Pickup_Leopard` decimal(8,2) DEFAULT '0.00',
  `COD_Bonus` decimal(8,2) DEFAULT '0.00',
  `COD_Deduction` decimal(8,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_commissionprocess_march_4131` */

DROP TABLE IF EXISTS `hr_commissionprocess_march_4131`;

CREATE TABLE `hr_commissionprocess_march_4131` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `citycode` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `emp_no` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `DOM_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_DLD` decimal(8,2) DEFAULT NULL,
  `PMCL` int DEFAULT NULL,
  `DomesticDelivery` decimal(8,2) DEFAULT NULL,
  `INTL_CREDIT` decimal(8,2) DEFAULT NULL,
  `Porter` int DEFAULT NULL,
  `COD` decimal(8,2) DEFAULT NULL,
  `OVERNIGHT` decimal(8,2) DEFAULT NULL,
  `YB1KG` decimal(8,2) DEFAULT NULL,
  `YB2KG` decimal(8,2) DEFAULT NULL,
  `YB5KG` decimal(8,2) DEFAULT NULL,
  `YB10KG` decimal(8,2) DEFAULT NULL,
  `YB15KG` decimal(8,2) DEFAULT '0.00',
  `YB25KG` decimal(8,2) DEFAULT NULL,
  `FLAYER` decimal(8,2) DEFAULT NULL,
  `DETAIN` decimal(8,2) DEFAULT NULL,
  `OVERLAND` decimal(8,2) DEFAULT NULL,
  `PREPAID` decimal(8,2) DEFAULT NULL,
  `LOVELINE` decimal(8,2) DEFAULT NULL,
  `INTL_CASH` decimal(8,2) DEFAULT NULL,
  `OLE_Credit_Booking` decimal(8,2) DEFAULT '0.00',
  `OLE_Dispatch_Proper` decimal(8,2) DEFAULT '0.00',
  `OLE_Transit_Dispatch` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery_OPS` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTO` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTD` decimal(8,2) DEFAULT '0.00',
  `Rms_Cod_Booking` decimal(8,2) DEFAULT NULL,
  `AllInOne` decimal(8,2) DEFAULT NULL,
  `DocumnetCare` decimal(8,2) DEFAULT NULL,
  `MTD` decimal(8,2) DEFAULT NULL,
  `VAS` decimal(8,2) DEFAULT NULL,
  `IntlDox` decimal(8,2) DEFAULT NULL,
  `IntlEconomy` decimal(8,2) DEFAULT NULL,
  `IntlParcel` decimal(8,2) DEFAULT NULL,
  `ONUpto1kg` decimal(8,2) DEFAULT NULL,
  `ONAbove1kg` decimal(8,2) DEFAULT NULL,
  `ONUpto1kgRetailCOD` decimal(8,2) DEFAULT NULL,
  `ONAbove1kgRetailCOD` decimal(8,2) DEFAULT NULL,
  `EconomyRetail` decimal(8,2) DEFAULT NULL,
  `YB1KGRetail` decimal(8,2) DEFAULT NULL,
  `YB2KGRetail` decimal(8,2) DEFAULT NULL,
  `YB5KGRetail` decimal(8,2) DEFAULT NULL,
  `YB10KGRetail` decimal(8,2) DEFAULT NULL,
  `YB15KGRetail` decimal(8,2) DEFAULT NULL,
  `YB25KGRetail` decimal(8,2) DEFAULT NULL,
  `MyCollect` decimal(8,2) DEFAULT NULL,
  `Attestation` decimal(8,2) DEFAULT NULL,
  `CEB_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CEB_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `Cor_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `Cor_Ole_Booking` decimal(8,2) DEFAULT '0.00',
  `CEB_Upto_2KG_Exis` decimal(8,2) DEFAULT NULL,
  `CEB_Upto_2KG_New` decimal(8,2) DEFAULT NULL,
  `CEB_Above_2Kg_Exis` decimal(8,2) DEFAULT NULL,
  `CEB_Above_2Kg_New` decimal(8,2) DEFAULT NULL,
  `ECON_Credit_Booking_Exis` decimal(8,2) DEFAULT NULL,
  `ECON_Credit_Booking_New` decimal(8,2) DEFAULT NULL,
  `OLE_CORP_Booking_Exis` decimal(8,2) DEFAULT NULL,
  `OLE_CORP_Booking_New` decimal(8,2) DEFAULT NULL,
  `Project_Local_Exis` decimal(8,2) DEFAULT NULL,
  `Project_Local_New` decimal(8,2) DEFAULT NULL,
  `Project_Domestic_Exis` decimal(8,2) DEFAULT NULL,
  `Project_Domestic_New` decimal(8,2) DEFAULT NULL,
  `CASH_EXP_BKG_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_EXP_BKG_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Leop_BOX_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `CASH_OLE_Booking` decimal(8,2) DEFAULT '0.00',
  `Insurance_Com` decimal(8,2) DEFAULT '0.00',
  `Retail_Deduction` decimal(8,2) DEFAULT '0.00',
  `Credit_Debit_Card` decimal(8,2) DEFAULT '0.00',
  `ECommerce_Zero_COD` decimal(8,2) DEFAULT '0.00',
  `Passport` decimal(8,2) DEFAULT '0.00',
  `CNIC_Card` decimal(8,2) DEFAULT '0.00',
  `Return_E_Com` decimal(8,2) DEFAULT '0.00',
  `Pickup_Leopard` decimal(8,2) DEFAULT '0.00',
  `COD_Bonus` decimal(8,2) DEFAULT '0.00',
  `COD_Deduction` decimal(8,2) DEFAULT '0.00',
  `SOA` decimal(8,2) DEFAULT '0.00',
  `Utility_Bill` decimal(8,2) DEFAULT '0.00',
  `General_Light_Delivery` decimal(8,2) DEFAULT '0.00',
  `General_Heavy_Delivery` decimal(8,2) DEFAULT '0.00',
  `MTD_Delivery` decimal(8,2) DEFAULT '0.00',
  `Giftwifts_Delivery` decimal(8,2) DEFAULT '0.00',
  `Ecom_overall_SR_Bonus` decimal(8,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_commissionprocess_old` */

DROP TABLE IF EXISTS `hr_commissionprocess_old`;

CREATE TABLE `hr_commissionprocess_old` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `citycode` varchar(3) NOT NULL,
  `Cour_id` varchar(5) DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `DOM_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_CREDIT` decimal(8,2) DEFAULT NULL,
  `LOCAL_DLD` decimal(8,2) DEFAULT NULL,
  `PMCL` int DEFAULT NULL,
  `DomesticDelivery` decimal(8,2) DEFAULT NULL,
  `INTL_CREDIT` decimal(8,2) DEFAULT NULL,
  `Porter` int DEFAULT NULL,
  `COD` decimal(8,2) DEFAULT NULL,
  `OVERNIGHT` decimal(8,2) DEFAULT NULL,
  `YB1KG` decimal(8,2) DEFAULT NULL,
  `YB2KG` decimal(8,2) DEFAULT NULL,
  `YB5KG` decimal(8,2) DEFAULT NULL,
  `YB10KG` decimal(8,2) DEFAULT NULL,
  `YB15KG` decimal(8,2) DEFAULT '0.00',
  `YB25KG` decimal(8,2) DEFAULT NULL,
  `FLAYER` decimal(8,2) DEFAULT NULL,
  `DETAIN` decimal(8,2) DEFAULT NULL,
  `OVERLAND` decimal(8,2) DEFAULT NULL,
  `PREPAID` decimal(8,2) DEFAULT NULL,
  `LOVELINE` decimal(8,2) DEFAULT NULL,
  `INTL_CASH` decimal(8,2) DEFAULT NULL,
  `OLE_Credit_Booking` decimal(8,2) DEFAULT '0.00',
  `OLE_Dispatch_Proper` decimal(8,2) DEFAULT '0.00',
  `OLE_Transit_Dispatch` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery_OPS` decimal(8,2) DEFAULT '0.00',
  `OLE_Delivery` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTO` decimal(8,2) DEFAULT '0.00',
  `MOFA_OTD` decimal(8,2) DEFAULT '0.00',
  `Rms_Cod_Booking` decimal(8,2) DEFAULT NULL,
  `CEB_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CEB_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `Cor_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `Cor_Ole_Booking` decimal(8,2) DEFAULT '0.00',
  `CASH_EXP_BKG_UpTo_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_EXP_BKG_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Leop_BOX_Above_2Kg` decimal(8,2) DEFAULT '0.00',
  `CASH_Economy_Booking` decimal(8,2) DEFAULT '0.00',
  `CASH_OLE_Booking` decimal(8,2) DEFAULT '0.00',
  `Insurance_Com` decimal(8,2) DEFAULT '0.00',
  `Retail_Deduction` decimal(8,2) DEFAULT '0.00',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  KEY `FK_emp` (`emp_no`),
  KEY `FK_hr_commissionprocess_citycode` (`citycode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=171;

/*Table structure for table `hr_companyassets` */

DROP TABLE IF EXISTS `hr_companyassets`;

CREATE TABLE `hr_companyassets` (
  `Code` varchar(10) NOT NULL,
  `Name` varchar(45) DEFAULT NULL,
  `Type` varchar(45) DEFAULT NULL COMMENT 'Asset Type e.g Real estate ,Office, Vehicle,Telecommunication,IT Equipment, Other',
  `MakeDesc` varchar(45) DEFAULT NULL COMMENT 'e.g brand - Lenovo',
  `Regis_No` varchar(45) DEFAULT NULL,
  `Model_No` varchar(45) DEFAULT NULL,
  `Horse_Power` int DEFAULT NULL COMMENT 'Incase asset is Genrator , Vehicle etc',
  `Engine_No` varchar(45) DEFAULT NULL,
  `Chasis_No` varchar(45) DEFAULT NULL,
  `IEM_No` varchar(45) DEFAULT NULL,
  `Amount` decimal(20,2) DEFAULT NULL COMMENT 'Asset worth , Rs. 1500',
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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

/*Table structure for table `hr_courier_incentive_dump` */

DROP TABLE IF EXISTS `hr_courier_incentive_dump`;

CREATE TABLE `hr_courier_incentive_dump` (
  `Billing_Type` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cn_number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Station_id` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Station` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Zone` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Delivery_Date` date DEFAULT NULL,
  `Delivery_Time` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Client_id` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Client_Name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Shipment_id` bigint DEFAULT NULL,
  `Shipment_type` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `No_of_peices` bigint DEFAULT NULL,
  `Weight` bigint DEFAULT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Name` varchar(35) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Status` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Receiver_Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Reason` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Emp_Name` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `APPOINT_DATE` datetime DEFAULT NULL,
  `LEFT_DATE` datetime DEFAULT NULL,
  `CodeType` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cnic_No` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Arvl_Via` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `Category` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cnic_delivery` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Delivery_Via` varchar(6) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `IncentivePayable` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `IncentiveRate` int DEFAULT NULL,
  `Final_Incentive` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_courier_incentive_dump_isl_feb` */

DROP TABLE IF EXISTS `hr_courier_incentive_dump_isl_feb`;

CREATE TABLE `hr_courier_incentive_dump_isl_feb` (
  `Billing_Type` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cn_number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Station_id` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Station` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Zone` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Delivery_Date` date DEFAULT NULL,
  `Delivery_Time` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Client_id` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Client_Name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `Shipment_id` bigint DEFAULT NULL,
  `Shipment_type` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `No_of_peices` bigint DEFAULT NULL,
  `Weight` bigint DEFAULT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Name` varchar(35) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `STATUS` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `Receiver_Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Reason` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Emp_Name` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `APPOINT_DATE` datetime DEFAULT NULL,
  `LEFT_DATE` datetime DEFAULT NULL,
  `CodeType` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cnic_No` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Arvl_Via` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `Category` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cnic_delivery` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Delivery_Via` varchar(6) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `IncentivePayable` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `IncentiveRate` int DEFAULT NULL,
  `Final_Incentive` int DEFAULT NULL,
  `QueryTime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_credit_consignments` */

DROP TABLE IF EXISTS `hr_credit_consignments`;

CREATE TABLE `hr_credit_consignments` (
  `cn_number` varchar(15) NOT NULL,
  `Station_id` varchar(5) NOT NULL DEFAULT '',
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `Shipment_id` varchar(2) NOT NULL,
  `Shipment` varchar(3) NOT NULL,
  `dest_City_id` varchar(5) NOT NULL,
  `Overnight_Zone` varchar(1) DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `cour_id` varchar(5) NOT NULL,
  PRIMARY KEY (`cn_number`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=101;

/*Table structure for table `hr_department` */

DROP TABLE IF EXISTS `hr_department`;

CREATE TABLE `hr_department` (
  `Code` varchar(4) NOT NULL,
  `FullName` varchar(45) NOT NULL,
  `ShortName` varchar(10) NOT NULL,
  `city_id` varchar(3) NOT NULL DEFAULT '001',
  `ParentID` int DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `Courier_Dept` varchar(1) DEFAULT 'N',
  PRIMARY KEY (`Code`),
  KEY `hr_dept_city_idx` (`city_id`),
  KEY `fk_department_city_idx` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_department_copy` */

DROP TABLE IF EXISTS `hr_department_copy`;

CREATE TABLE `hr_department_copy` (
  `Code` varchar(4) NOT NULL,
  `FullName` varchar(45) NOT NULL,
  `ShortName` varchar(10) NOT NULL,
  `city_id` varchar(3) NOT NULL DEFAULT '001',
  `ParentID` int DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `Courier_Dept` varchar(1) DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_department_strength` */

DROP TABLE IF EXISTS `hr_department_strength`;

CREATE TABLE `hr_department_strength` (
  `CityID` varchar(5) NOT NULL,
  `DeptID` int NOT NULL DEFAULT '0',
  `SubDeptID` int NOT NULL DEFAULT '0',
  `value` int NOT NULL DEFAULT '0',
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  KEY `FK_hr_department_strength_dept` (`DeptID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_department_strength_rasikh` */

DROP TABLE IF EXISTS `hr_department_strength_rasikh`;

CREATE TABLE `hr_department_strength_rasikh` (
  `CityID` varchar(5) NOT NULL,
  `DeptID` int NOT NULL DEFAULT '0',
  `SubDeptID` int NOT NULL DEFAULT '0',
  `value` int NOT NULL DEFAULT '0',
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_deptsalaryprocessstatus` */

DROP TABLE IF EXISTS `hr_deptsalaryprocessstatus`;

CREATE TABLE `hr_deptsalaryprocessstatus` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `month` int NOT NULL,
  `year` int NOT NULL,
  `Dept` varchar(5) NOT NULL,
  `IsCommission` tinyint(1) NOT NULL,
  `IsNonCommission` tinyint(1) NOT NULL,
  `cityID` varchar(4) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=126869 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hr_designationmapping` */

DROP TABLE IF EXISTS `hr_designationmapping`;

CREATE TABLE `hr_designationmapping` (
  `PDeptId` int DEFAULT NULL,
  `SDeptId` int DEFAULT NULL,
  `DesignationId` int DEFAULT NULL,
  KEY `indx` (`PDeptId`,`DesignationId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_docs` */

DROP TABLE IF EXISTS `hr_docs`;

CREATE TABLE `hr_docs` (
  `Emp_no` varchar(14) NOT NULL COMMENT 'Employee ID reference',
  `DocFlag` varchar(2) NOT NULL COMMENT 'Document Type i-e (Ex=Experince,ED=Education,ME=Medica,PA=Promotion OR Award SC=ShowCause)',
  `SNo` varchar(10) NOT NULL,
  `Doc` longblob NOT NULL,
  `Ext` varchar(5) NOT NULL COMMENT 'File Extension',
  PRIMARY KEY (`Emp_no`,`DocFlag`,`SNo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='Employees documents records e.g Medical,educational etc..';

/*Table structure for table `hr_empcommadjdtl` */

DROP TABLE IF EXISTS `hr_empcommadjdtl`;

CREATE TABLE `hr_empcommadjdtl` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Amount` decimal(12,2) NOT NULL,
  `CreatedBy` varchar(11) NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedBy` varchar(11) DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  `City_Code` varchar(3) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `Adjusment_Type_id` int DEFAULT '0',
  PRIMARY KEY (`Id`),
  KEY `index_Emp` (`Year`,`Month`,`Emp_No`)
) ENGINE=InnoDB AUTO_INCREMENT=95407 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_empcommadjdtl_feb` */

DROP TABLE IF EXISTS `hr_empcommadjdtl_feb`;

CREATE TABLE `hr_empcommadjdtl_feb` (
  `YEAR` int DEFAULT NULL,
  `MONTH` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1,
  `Adjustment_Amount` double(19,2) DEFAULT NULL,
  `CN_Count` bigint NOT NULL DEFAULT '0',
  `City_Code` varchar(9) CHARACTER SET latin1 DEFAULT NULL,
  `COMMENT` varchar(15) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Adjusment_Type_id` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_empcommadjdtl_test` */

DROP TABLE IF EXISTS `hr_empcommadjdtl_test`;

CREATE TABLE `hr_empcommadjdtl_test` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Amount` decimal(12,2) NOT NULL,
  `CreatedBy` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdatedBy` varchar(11) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  `City_Code` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `comment` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Adjusment_Type_id` int DEFAULT '0',
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=70883 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_empcommissioneligibility` */

DROP TABLE IF EXISTS `hr_empcommissioneligibility`;

CREATE TABLE `hr_empcommissioneligibility` (
  `Emp_no` varchar(14) DEFAULT NULL,
  `CommissionId` int DEFAULT NULL,
  `IsEligible` bit(1) DEFAULT b'0',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  UNIQUE KEY `uni` (`Emp_no`,`CommissionId`),
  KEY `CommissionId` (`CommissionId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_empcompanydetails` */

DROP TABLE IF EXISTS `hr_empcompanydetails`;

CREATE TABLE `hr_empcompanydetails` (
  `Code` int NOT NULL AUTO_INCREMENT,
  `Emp_No` varchar(14) NOT NULL,
  `CompanyId` int NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`Code`),
  KEY `fkEmpDepDetCode` (`CompanyId`),
  KEY `fk_hr_employeedepartmentdetails_employee` (`Emp_No`)
) ENGINE=InnoDB AUTO_INCREMENT=19119 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employee_extras_fixed` */

DROP TABLE IF EXISTS `hr_employee_extras_fixed`;

CREATE TABLE `hr_employee_extras_fixed` (
  `Code` varchar(6) NOT NULL,
  `Emp_no` varchar(14) NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Extra_TypeID` int DEFAULT '0',
  `Amount` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`Code`,`Emp_no`),
  KEY `FK_hr_employee_extras_hr_employeepersonaldetail_EMP_NO` (`Emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=569;

/*Table structure for table `hr_employee_extrasdays_fixed` */

DROP TABLE IF EXISTS `hr_employee_extrasdays_fixed`;

CREATE TABLE `hr_employee_extrasdays_fixed` (
  `Code` varchar(3) NOT NULL,
  `City_id` varchar(3) NOT NULL,
  `Value` int NOT NULL,
  `createdby` varchar(3) NOT NULL,
  `Created_date` datetime NOT NULL,
  `Updatedby` varchar(3) NOT NULL,
  `Updated_date` datetime NOT NULL,
  PRIMARY KEY (`Code`,`City_id`),
  KEY `FK_hr_employee_extrasdays_fixed_hr_city_Code` (`City_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employee_parttime` */

DROP TABLE IF EXISTS `hr_employee_parttime`;

CREATE TABLE `hr_employee_parttime` (
  `Code` varchar(6) NOT NULL,
  `Emp_no` varchar(14) NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`Code`,`Emp_no`),
  KEY `FK_PT_Emp_no` (`Emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeead_details` */

DROP TABLE IF EXISTS `hr_employeead_details`;

CREATE TABLE `hr_employeead_details` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `AD_Code` varchar(6) NOT NULL,
  `EffectiveFrom` datetime DEFAULT NULL,
  `EffectiveTo` datetime DEFAULT NULL,
  `AD_Year` int DEFAULT NULL,
  `Current_Flag` varchar(10) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `IsFixedAllownce` bit(1) DEFAULT b'1',
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_AD_Code_AdDetail_idx` (`Code`),
  KEY `fk_hr_employeead_details` (`Emp_No`),
  KEY `fk_hr_employeead_details_adCode_idx` (`AD_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeead_details_backk` */

DROP TABLE IF EXISTS `hr_employeead_details_backk`;

CREATE TABLE `hr_employeead_details_backk` (
  `Code` varchar(6) CHARACTER SET latin1 NOT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `AD_Code` varchar(6) CHARACTER SET latin1 NOT NULL,
  `EffectiveFrom` datetime DEFAULT NULL,
  `EffectiveTo` datetime DEFAULT NULL,
  `AD_Year` int DEFAULT NULL,
  `Current_Flag` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Comments` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `IsFixedAllownce` bit(1) DEFAULT b'1',
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeeassets` */

DROP TABLE IF EXISTS `hr_employeeassets`;

CREATE TABLE `hr_employeeassets` (
  `Code` varchar(6) NOT NULL,
  `asset_code` varchar(10) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `FromDate` datetime NOT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(45) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_hr_employeeassets_emp_idx` (`Emp_No`),
  KEY `FK_HR_companyassets` (`asset_code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeattandenceadjust` */

DROP TABLE IF EXISTS `hr_employeeattandenceadjust`;

CREATE TABLE `hr_employeeattandenceadjust` (
  `emp_no` varchar(14) NOT NULL,
  `adjustmentDate` datetime NOT NULL,
  `adjustmentType` varchar(3) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `reason` varchar(100) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`emp_no`,`adjustmentDate`),
  KEY `idx_monthYear` (`month`,`year`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeattendance` */

DROP TABLE IF EXISTS `hr_employeeattendance`;

CREATE TABLE `hr_employeeattendance` (
  `emp_no` varchar(14) NOT NULL,
  `CHECKTIME` datetime NOT NULL,
  `Month` int DEFAULT NULL,
  `Year` int DEFAULT NULL,
  `Day` int DEFAULT NULL,
  `CHECKTYPE` varchar(1) DEFAULT 'I',
  `City` varchar(60) DEFAULT NULL,
  `USERID` bigint NOT NULL,
  `Status` varchar(1) DEFAULT 'N',
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `LONGITUDE` varchar(250) DEFAULT NULL,
  `LATITUDE` varchar(250) DEFAULT NULL,
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home',
  UNIQUE KEY `UK_hr_employeeattendance` (`emp_no`,`CHECKTIME`,`CHECKTYPE`),
  KEY `index_tbl` (`Month`,`Year`),
  KEY `index_checktime` (`CHECKTIME`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeattendance_20260317_backup` */

DROP TABLE IF EXISTS `hr_employeeattendance_20260317_backup`;

CREATE TABLE `hr_employeeattendance_20260317_backup` (
  `emp_no` varchar(14) CHARACTER SET latin1 NOT NULL,
  `CHECKTIME` datetime NOT NULL,
  `Month` int DEFAULT NULL,
  `Year` int DEFAULT NULL,
  `Day` int DEFAULT NULL,
  `CHECKTYPE` varchar(1) CHARACTER SET latin1 DEFAULT 'I',
  `City` varchar(60) CHARACTER SET latin1 DEFAULT NULL,
  `USERID` bigint NOT NULL,
  `Status` varchar(1) CHARACTER SET latin1 DEFAULT 'N',
  `CreatedBy` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `LONGITUDE` varchar(250) CHARACTER SET latin1 DEFAULT NULL,
  `LATITUDE` varchar(250) CHARACTER SET latin1 DEFAULT NULL,
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeeattendance_46633` */

DROP TABLE IF EXISTS `hr_employeeattendance_46633`;

CREATE TABLE `hr_employeeattendance_46633` (
  `emp_no` varchar(14) CHARACTER SET latin1 NOT NULL,
  `CHECKTIME` datetime NOT NULL,
  `Month` int DEFAULT NULL,
  `Year` int DEFAULT NULL,
  `Day` int DEFAULT NULL,
  `CHECKTYPE` varchar(1) CHARACTER SET latin1 DEFAULT 'I',
  `City` varchar(60) CHARACTER SET latin1 DEFAULT NULL,
  `USERID` bigint NOT NULL,
  `Status` varchar(1) CHARACTER SET latin1 DEFAULT 'N',
  `CreatedBy` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `LONGITUDE` varchar(250) CHARACTER SET latin1 DEFAULT NULL,
  `LATITUDE` varchar(250) CHARACTER SET latin1 DEFAULT NULL,
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeeattendance_new` */

DROP TABLE IF EXISTS `hr_employeeattendance_new`;

CREATE TABLE `hr_employeeattendance_new` (
  `emp_no` varchar(14) CHARACTER SET latin1 NOT NULL,
  `CHECKTIME` datetime NOT NULL,
  `Month` int DEFAULT NULL,
  `Year` int DEFAULT NULL,
  `Day` int DEFAULT NULL,
  `CHECKTYPE` varchar(1) CHARACTER SET latin1 DEFAULT 'I',
  `City` varchar(60) CHARACTER SET latin1 DEFAULT NULL,
  `USERID` bigint NOT NULL,
  `Status` varchar(1) CHARACTER SET latin1 DEFAULT 'N',
  `CreatedBy` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `LONGITUDE` varchar(250) CHARACTER SET latin1 DEFAULT NULL,
  `LATITUDE` varchar(250) CHARACTER SET latin1 DEFAULT NULL,
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeeattendance_temp` */

DROP TABLE IF EXISTS `hr_employeeattendance_temp`;

CREATE TABLE `hr_employeeattendance_temp` (
  `emp_no` varchar(14) NOT NULL,
  `CHECKTIME` datetime NOT NULL,
  `Month` int DEFAULT NULL,
  `Year` int DEFAULT NULL,
  `Day` int DEFAULT NULL,
  `CHECKTYPE` varchar(1) DEFAULT 'I',
  `City` varchar(60) DEFAULT NULL,
  `USERID` bigint NOT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  UNIQUE KEY `Key_Abc` (`emp_no`,`CHECKTIME`,`CHECKTYPE`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=68;

/*Table structure for table `hr_employeeattendanceprocess` */

DROP TABLE IF EXISTS `hr_employeeattendanceprocess`;

CREATE TABLE `hr_employeeattendanceprocess` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `emp_no` varchar(14) NOT NULL,
  `city` varchar(3) NOT NULL,
  `Absents` int DEFAULT NULL,
  `Sundays` int DEFAULT NULL,
  `Holidays` int DEFAULT NULL,
  `Leaves` int DEFAULT NULL,
  `Late` int DEFAULT NULL,
  `HalfDay` int DEFAULT NULL,
  `AvgHrs` decimal(18,4) DEFAULT '0.0000',
  `ruleAbsents` int DEFAULT NULL,
  `Notout` int DEFAULT NULL,
  `Early` int DEFAULT NULL,
  `adjustmentLate` int DEFAULT NULL,
  `adjustmentAbsent` int DEFAULT NULL,
  `adjustmentRAbsent` int DEFAULT NULL,
  `Total_Ex_Hrs` double(12,2) DEFAULT '0.00',
  `Ext_Hrs` double(12,2) DEFAULT '0.00',
  `Ext_Days` int DEFAULT '0',
  `Missing_TimeIN` int DEFAULT '0',
  `Consective_Late` int DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  PRIMARY KEY (`Year`,`Month`,`emp_no`),
  KEY `fk_hr_attendanceprocess_Emp_No_idx` (`emp_no`),
  KEY `fk_attendenceprocess_city` (`city`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeattendanceprocess_new` */

DROP TABLE IF EXISTS `hr_employeeattendanceprocess_new`;

CREATE TABLE `hr_employeeattendanceprocess_new` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `emp_no` varchar(14) CHARACTER SET latin1 NOT NULL,
  `city` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Absents` int DEFAULT NULL,
  `Sundays` int DEFAULT NULL,
  `Holidays` int DEFAULT NULL,
  `Leaves` int DEFAULT NULL,
  `Late` int DEFAULT NULL,
  `HalfDay` int DEFAULT NULL,
  `AvgHrs` decimal(18,4) DEFAULT '0.0000',
  `ruleAbsents` int DEFAULT NULL,
  `Notout` int DEFAULT NULL,
  `Early` int DEFAULT NULL,
  `adjustmentLate` int DEFAULT NULL,
  `adjustmentAbsent` int DEFAULT NULL,
  `adjustmentRAbsent` int DEFAULT NULL,
  `Total_Ex_Hrs` double(12,2) DEFAULT '0.00',
  `Ext_Hrs` double(12,2) DEFAULT '0.00',
  `Ext_Days` int DEFAULT '0',
  `Missing_TimeIN` int DEFAULT '0',
  `Consective_Late` int DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeeattendanceprocess_test` */

DROP TABLE IF EXISTS `hr_employeeattendanceprocess_test`;

CREATE TABLE `hr_employeeattendanceprocess_test` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `emp_no` varchar(14) CHARACTER SET latin1 NOT NULL,
  `city` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Absents` int DEFAULT NULL,
  `Sundays` int DEFAULT NULL,
  `Holidays` int DEFAULT NULL,
  `Leaves` int DEFAULT NULL,
  `Late` int DEFAULT NULL,
  `HalfDay` int DEFAULT NULL,
  `AvgHrs` decimal(18,4) DEFAULT '0.0000',
  `ruleAbsents` int DEFAULT NULL,
  `Notout` int DEFAULT NULL,
  `Early` int DEFAULT NULL,
  `adjustmentLate` int DEFAULT NULL,
  `adjustmentAbsent` int DEFAULT NULL,
  `adjustmentRAbsent` int DEFAULT NULL,
  `Total_Ex_Hrs` double(12,2) DEFAULT '0.00',
  `Ext_Hrs` double(12,2) DEFAULT '0.00',
  `Ext_Days` int DEFAULT '0',
  `Missing_TimeIN` int DEFAULT '0',
  `Consective_Late` int DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeebankdetails` */

DROP TABLE IF EXISTS `hr_employeebankdetails`;

CREATE TABLE `hr_employeebankdetails` (
  `CODE` varchar(6) NOT NULL DEFAULT '',
  `Emp_No` varchar(14) NOT NULL,
  `AccountNo` varchar(30) NOT NULL,
  `BankName` varchar(45) NOT NULL,
  `BranchCode` varchar(10) NOT NULL,
  `BankLocation` varchar(45) NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Emp_No`,`AccountNo`,`CODE`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeecommissiondetails` */

DROP TABLE IF EXISTS `hr_employeecommissiondetails`;

CREATE TABLE `hr_employeecommissiondetails` (
  `Code` varchar(6) NOT NULL,
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `citycode` varchar(3) NOT NULL,
  `cour_id` varchar(5) NOT NULL,
  `CommType` varchar(1) NOT NULL,
  `Quantity` decimal(20,2) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `Amount` decimal(20,2) NOT NULL,
  `Reason` varchar(45) DEFAULT NULL,
  `status` varchar(1) NOT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Year`,`Month`,`Emp_No`,`CommType`,`rate`),
  KEY `fk_hr_employeecommissiondetails_employee` (`Emp_No`),
  KEY `FK_hr_employeecommissiondetails_hr_city_Code` (`citycode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeecontracts` */

DROP TABLE IF EXISTS `hr_employeecontracts`;

CREATE TABLE `hr_employeecontracts` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `ContractType` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_hr_employeecontracts_emp_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeedepartmentdetails` */

DROP TABLE IF EXISTS `hr_employeedepartmentdetails`;

CREATE TABLE `hr_employeedepartmentdetails` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `DeptCode` int NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(10) DEFAULT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(10) DEFAULT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fkEmpDepDetCode` (`DeptCode`),
  KEY `fk_hr_employeedepartmentdetails_employee` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeedepartmentdetails_today` */

DROP TABLE IF EXISTS `hr_employeedepartmentdetails_today`;

CREATE TABLE `hr_employeedepartmentdetails_today` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `DeptCode` int NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeedivisiondetails` */

DROP TABLE IF EXISTS `hr_employeedivisiondetails`;

CREATE TABLE `hr_employeedivisiondetails` (
  `Code` int NOT NULL AUTO_INCREMENT,
  `Emp_No` varchar(14) NOT NULL,
  `Divisionid` int NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(10) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(10) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`Code`),
  KEY `fkEmpDepDetCode` (`Divisionid`),
  KEY `fk_hr_employeedepartmentdetails_employee` (`Emp_No`)
) ENGINE=InnoDB AUTO_INCREMENT=31994 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeeducation` */

DROP TABLE IF EXISTS `hr_employeeeducation`;

CREATE TABLE `hr_employeeeducation` (
  `Emp_No` varchar(14) NOT NULL,
  `sno` varchar(6) NOT NULL,
  `DegreeTitle` varchar(45) DEFAULT NULL,
  `Area` varchar(45) DEFAULT NULL,
  `InstitutionName` varchar(45) DEFAULT NULL,
  `InstitutionType` varchar(45) DEFAULT NULL,
  `CountryCode` varchar(3) DEFAULT NULL,
  `CityCode` varchar(3) DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Grade` varchar(15) DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`Emp_No`,`sno`),
  KEY `empEduCityCode_idx` (`CityCode`),
  KEY `empEduCountryCode_idx` (`CountryCode`),
  KEY `fk_hr_employeeeducation_emp_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeexperience` */

DROP TABLE IF EXISTS `hr_employeeexperience`;

CREATE TABLE `hr_employeeexperience` (
  `Emp_No` varchar(14) NOT NULL,
  `sno` varchar(6) NOT NULL,
  `OrganizationName` varchar(45) NOT NULL,
  `Designation` varchar(45) NOT NULL,
  `FromDate` datetime NOT NULL,
  `ToDate` datetime NOT NULL,
  `ReasonForLeaving` varchar(45) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`Emp_No`,`sno`),
  KEY `fk_hr_employeeexperience_employee_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeextras` */

DROP TABLE IF EXISTS `hr_employeeextras`;

CREATE TABLE `hr_employeeextras` (
  `Code` varchar(7) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `emp_no` varchar(14) NOT NULL,
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Extra_type` varchar(3) NOT NULL,
  `Value` decimal(10,2) NOT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `ExtraDaysFuelAmount` decimal(10,2) DEFAULT NULL,
  `ExtraAmountValue` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(260) DEFAULT NULL,
  `STATUS` int DEFAULT '0',
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_by` datetime DEFAULT NULL,
  PRIMARY KEY (`Code`),
  KEY `emp_no` (`emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeextras_test` */

DROP TABLE IF EXISTS `hr_employeeextras_test`;

CREATE TABLE `hr_employeeextras_test` (
  `Code` varchar(7) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `emp_no` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Extra_type` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Value` decimal(10,2) NOT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `ExtraDaysFuelAmount` decimal(10,2) DEFAULT NULL,
  `ExtraAmountValue` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(260) CHARACTER SET latin1 DEFAULT NULL,
  `STATUS` int DEFAULT '0',
  `CreatedBy` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `Updated_by` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeefueldetails` */

DROP TABLE IF EXISTS `hr_employeefueldetails`;

CREATE TABLE `hr_employeefueldetails` (
  `Code` varchar(6) NOT NULL,
  `Fcode` varchar(3) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Fuel_Pday` decimal(7,2) NOT NULL,
  `Fuel_Mode` varchar(2) NOT NULL,
  `FromDate` datetime NOT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_hr_employeefueldetails_emp_idx` (`Emp_No`),
  KEY `fk_fcode_fcode_idx` (`Fcode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeejobdetails` */

DROP TABLE IF EXISTS `hr_employeejobdetails`;

CREATE TABLE `hr_employeejobdetails` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `JobCode` varchar(3) NOT NULL,
  `EffectiveFrom` datetime DEFAULT NULL,
  `EffectiveTo` datetime DEFAULT NULL,
  `ChangeType` varchar(10) DEFAULT NULL,
  `Current_Flag` varchar(10) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(10) DEFAULT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(10) DEFAULT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_jobCode_jobs_idx` (`JobCode`),
  KEY `fk_hr_employeejobdetails_employee` (`Emp_No`),
  KEY `EffectiveTo` (`EffectiveTo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeleaverequest` */

DROP TABLE IF EXISTS `hr_employeeleaverequest`;

CREATE TABLE `hr_employeeleaverequest` (
  `ELReq_No` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `LeaveCode` varchar(6) NOT NULL,
  `RuleCode` varchar(6) DEFAULT NULL,
  `RequestDate` datetime DEFAULT NULL,
  `LeaveFromDate` datetime DEFAULT NULL,
  `LeaveToDate` datetime DEFAULT NULL,
  `Reason` varchar(255) DEFAULT NULL,
  `AppAuth_PersonName` varchar(45) DEFAULT NULL,
  `Status` varchar(15) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`ELReq_No`),
  UNIQUE KEY `singleEntry` (`Emp_No`,`LeaveFromDate`),
  KEY `fk_hr_EmployeeLeaveRequest_PersonalDetails_idx` (`Emp_No`),
  KEY `fk_hr_employeeleaverequest_leavCode_idx` (`LeaveCode`),
  KEY `LeaveFromDate` (`LeaveFromDate`),
  KEY `LeaveToDate` (`LeaveToDate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeleaverequest_ghulam` */

DROP TABLE IF EXISTS `hr_employeeleaverequest_ghulam`;

CREATE TABLE `hr_employeeleaverequest_ghulam` (
  `ELReq_No` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `LeaveCode` varchar(6) NOT NULL,
  `RuleCode` varchar(6) DEFAULT NULL,
  `RequestDate` datetime DEFAULT NULL,
  `LeaveFromDate` datetime DEFAULT NULL,
  `LeaveToDate` datetime DEFAULT NULL,
  `Reason` varchar(255) DEFAULT NULL,
  `AppAuth_PersonName` varchar(45) DEFAULT NULL,
  `Status` varchar(15) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`ELReq_No`),
  UNIQUE KEY `singleEntry` (`Emp_No`,`LeaveFromDate`),
  KEY `fk_hr_EmployeeLeaveRequest_PersonalDetails_idx` (`Emp_No`),
  KEY `fk_hr_employeeleaverequest_leavCode_idx` (`LeaveCode`),
  KEY `LeaveFromDate` (`LeaveFromDate`),
  KEY `LeaveToDate` (`LeaveToDate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeloandeduction` */

DROP TABLE IF EXISTS `hr_employeeloandeduction`;

CREATE TABLE `hr_employeeloandeduction` (
  `LDed_No` varchar(10) NOT NULL,
  `LD_No` varchar(10) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `LoanCode` varchar(10) NOT NULL,
  `DeductionDate` datetime DEFAULT NULL,
  `DeductionAmount` decimal(20,2) DEFAULT NULL,
  `Balance` decimal(20,2) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`LDed_No`),
  KEY `fk_hr_employeeloandeduction_employee_idx` (`Emp_No`),
  KEY `fk_hr_employeeloandeduction_loancode_loanType_idx` (`LoanCode`),
  KEY `fk_hr_employeeloandeduction_loanRequest_idx` (`LD_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeloandeduction_test` */

DROP TABLE IF EXISTS `hr_employeeloandeduction_test`;

CREATE TABLE `hr_employeeloandeduction_test` (
  `LDed_No` varchar(10) CHARACTER SET latin1 NOT NULL,
  `LD_No` varchar(10) CHARACTER SET latin1 NOT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `LoanCode` varchar(10) CHARACTER SET latin1 NOT NULL,
  `DeductionDate` datetime DEFAULT NULL,
  `DeductionAmount` decimal(20,2) DEFAULT NULL,
  `Balance` decimal(20,2) DEFAULT NULL,
  `Comments` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeeloandisbursed` */

DROP TABLE IF EXISTS `hr_employeeloandisbursed`;

CREATE TABLE `hr_employeeloandisbursed` (
  `LD_No` varchar(10) NOT NULL,
  `LR_No` varchar(10) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `LoanCode` varchar(3) NOT NULL,
  `DisbursedDate` datetime DEFAULT NULL,
  `Reason` varchar(45) DEFAULT NULL,
  `DisbursedAmount` decimal(20,2) DEFAULT NULL,
  `DeductionInstallments` int DEFAULT NULL,
  `DeductionStartDate` datetime DEFAULT NULL,
  `AppAuth_PersonName` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`LD_No`),
  KEY `fk_hr_employeeloandisbursed_employee_idx` (`Emp_No`),
  KEY `fk_hrloanDisloanCode_loanTypes_idx` (`LoanCode`),
  KEY `fk_lrno_idx` (`LR_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeloanrequest` */

DROP TABLE IF EXISTS `hr_employeeloanrequest`;

CREATE TABLE `hr_employeeloanrequest` (
  `LR_No` varchar(10) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `LoanCode` varchar(10) NOT NULL,
  `RequestDate` datetime DEFAULT NULL,
  `Reason` varchar(45) DEFAULT NULL,
  `RequestAmount` decimal(20,2) DEFAULT NULL,
  `RequestInstallments` int DEFAULT NULL,
  `AppAuth_PersonName` varchar(45) DEFAULT NULL,
  `StartDate` datetime DEFAULT NULL,
  `Status` varchar(1) NOT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`LR_No`),
  KEY `fk_hr_employeeloanrequest_employee_idx` (`Emp_No`),
  KEY `fk_loanCode_LoanType_idx` (`LoanCode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeelocationdetails` */

DROP TABLE IF EXISTS `hr_employeelocationdetails`;

CREATE TABLE `hr_employeelocationdetails` (
  `Code` int NOT NULL AUTO_INCREMENT,
  `Emp_No` varchar(14) NOT NULL,
  `LocationId` int NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(100) DEFAULT NULL,
  `CreatedBy` varchar(10) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(10) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`Code`),
  KEY `fkEmpDepDetCode` (`LocationId`),
  KEY `fk_hr_employeedepartmentdetails_employee` (`Emp_No`)
) ENGINE=InnoDB AUTO_INCREMENT=55667 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeelocationdetails_rwl_isl` */

DROP TABLE IF EXISTS `hr_employeelocationdetails_rwl_isl`;

CREATE TABLE `hr_employeelocationdetails_rwl_isl` (
  `Code` int NOT NULL DEFAULT '0',
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `LocationId` int NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeemedical` */

DROP TABLE IF EXISTS `hr_employeemedical`;

CREATE TABLE `hr_employeemedical` (
  `Emp_No` varchar(14) NOT NULL,
  `sno` varchar(6) NOT NULL,
  `DiseaseName` varchar(45) DEFAULT NULL,
  `DiagnosticDetail` varchar(200) DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Checkup_HospitalName` varchar(45) DEFAULT NULL,
  `Checkup_DoctorName` varchar(45) DEFAULT NULL,
  `TreatmentDetail` varchar(200) DEFAULT NULL,
  `CurrentSituation` varchar(200) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Emp_No`,`sno`),
  KEY `fk_hr_employeemedical_employee_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeemedicalsurvey` */

DROP TABLE IF EXISTS `hr_employeemedicalsurvey`;

CREATE TABLE `hr_employeemedicalsurvey` (
  `Emp_No` varchar(14) DEFAULT NULL,
  `PolicyRequiredFor` varchar(1) DEFAULT NULL COMMENT 'Single/Family',
  `Name` varchar(100) DEFAULT NULL,
  `Relation` varchar(20) DEFAULT NULL,
  `NIC` varchar(20) DEFAULT NULL,
  `Gender` varchar(1) DEFAULT NULL,
  `DOB` date DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeovertimedetails` */

DROP TABLE IF EXISTS `hr_employeeovertimedetails`;

CREATE TABLE `hr_employeeovertimedetails` (
  `Code` varchar(10) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Date` datetime DEFAULT NULL,
  `Duration` varchar(5) DEFAULT NULL,
  `Unit` varchar(1) DEFAULT NULL,
  `TotalAmount` decimal(10,0) DEFAULT NULL,
  `Reason` varchar(45) DEFAULT NULL,
  `AppAuth_PersonName` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_hr_employeeovertimedetails_employee_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeepaystructure` */

DROP TABLE IF EXISTS `hr_employeepaystructure`;

CREATE TABLE `hr_employeepaystructure` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Salary_Flg` varchar(1) DEFAULT NULL,
  `Comm_Flg` varchar(1) DEFAULT NULL,
  `Fuel_Flg` varchar(1) DEFAULT NULL,
  `PayStrucDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_hr_employeepaystructure_employee_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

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
  `CreatedBy` varchar(10) DEFAULT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(10) DEFAULT NULL,
  `Updated_Date` datetime NOT NULL,
  `photo` longblob,
  `attandanceid` bigint DEFAULT NULL,
  `emp_glcode` varchar(14) DEFAULT NULL,
  `dual_job_approve` varchar(2) NOT NULL DEFAULT 'NA',
  `generate_salary` varchar(1) NOT NULL,
  `emp_replace` varchar(14) DEFAULT NULL,
  `Emp_WalletNumber` varchar(45) DEFAULT NULL,
  `IsConfirmed` bit(1) DEFAULT b'0',
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home',
  `JobTypeId` int DEFAULT '0',
  `ThirdPartyID` int DEFAULT '0',
  `IsExecutive` bit(1) DEFAULT b'0',
  `IsFiler` bit(1) DEFAULT b'0',
  `OtherExtraFixed` decimal(10,4) DEFAULT NULL,
  `SalaryAdjustmentExtraFixed` decimal(10,4) DEFAULT NULL,
  `TotalFixedGross` decimal(20,4) DEFAULT NULL,
  `NewBasicSalary` decimal(10,4) DEFAULT NULL,
  `FixGrossSalary` decimal(10,4) DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `IsTemperory` varchar(1) DEFAULT '0',
  PRIMARY KEY (`EMP_NO`),
  KEY `fkCountryCode_idx` (`P_COUNTRY_CODE`),
  KEY `fkpCityCode_idx` (`P_CITY_CODE`),
  KEY `fktCountryCode_idx` (`T_CITY_CODE`),
  KEY `fktCountryCode_idx1` (`T_COUNTRY_CODE`),
  KEY `fkbCityCode_idx` (`BIRTH_CITY_CODE`),
  KEY `fkbCountryCode` (`BIRTH_COUNTRY_CODE`),
  KEY `FK_hr_employeepersonaldetail_replace` (`emp_replace`),
  KEY `APPOINT_DATE` (`APPOINT_DATE`),
  KEY `LEFT_DATE` (`LEFT_DATE`),
  KEY `idx_emp_no` (`EMP_NO`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeepersonaldetail_backup_7_july2025` */

DROP TABLE IF EXISTS `hr_employeepersonaldetail_backup_7_july2025`;

CREATE TABLE `hr_employeepersonaldetail_backup_7_july2025` (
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
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `photo` longblob,
  `attandanceid` bigint DEFAULT NULL,
  `emp_glcode` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `dual_job_approve` varchar(2) CHARACTER SET latin1 NOT NULL DEFAULT 'NA',
  `generate_salary` varchar(1) CHARACTER SET latin1 NOT NULL,
  `emp_replace` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_WalletNumber` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `IsConfirmed` bit(1) DEFAULT b'0',
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home',
  `JobTypeId` int DEFAULT '0',
  `ThirdPartyID` int DEFAULT '0',
  `IsExecutive` bit(1) DEFAULT b'0',
  `IsFiler` bit(1) DEFAULT b'0',
  `OtherExtraFixed` decimal(10,4) DEFAULT NULL,
  `SalaryAdjustmentExtraFixed` decimal(10,4) DEFAULT NULL,
  `TotalFixedGross` decimal(20,4) DEFAULT NULL,
  `NewBasicSalary` decimal(10,4) DEFAULT NULL,
  `FixGrossSalary` decimal(10,4) DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `IsTemperory` bit(1) DEFAULT b'0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeepersonaldetail_backup_8_july2025` */

DROP TABLE IF EXISTS `hr_employeepersonaldetail_backup_8_july2025`;

CREATE TABLE `hr_employeepersonaldetail_backup_8_july2025` (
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
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `photo` longblob,
  `attandanceid` bigint DEFAULT NULL,
  `emp_glcode` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `dual_job_approve` varchar(2) CHARACTER SET latin1 NOT NULL DEFAULT 'NA',
  `generate_salary` varchar(1) CHARACTER SET latin1 NOT NULL,
  `emp_replace` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_WalletNumber` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `IsConfirmed` bit(1) DEFAULT b'0',
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home',
  `JobTypeId` int DEFAULT '0',
  `ThirdPartyID` int DEFAULT '0',
  `IsExecutive` bit(1) DEFAULT b'0',
  `IsFiler` bit(1) DEFAULT b'0',
  `OtherExtraFixed` decimal(10,4) DEFAULT NULL,
  `SalaryAdjustmentExtraFixed` decimal(10,4) DEFAULT NULL,
  `TotalFixedGross` decimal(20,4) DEFAULT NULL,
  `NewBasicSalary` decimal(10,4) DEFAULT NULL,
  `FixGrossSalary` decimal(10,4) DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `IsTemperory` bit(1) DEFAULT b'0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeepersonaldetail_rwp_to_isl` */

DROP TABLE IF EXISTS `hr_employeepersonaldetail_rwp_to_isl`;

CREATE TABLE `hr_employeepersonaldetail_rwp_to_isl` (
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
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `photo` longblob,
  `attandanceid` bigint DEFAULT NULL,
  `emp_glcode` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `dual_job_approve` varchar(2) CHARACTER SET latin1 NOT NULL DEFAULT 'NA',
  `generate_salary` varchar(1) CHARACTER SET latin1 NOT NULL,
  `emp_replace` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_WalletNumber` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `IsConfirmed` bit(1) DEFAULT b'0',
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home',
  `JobTypeId` int DEFAULT '0',
  `ThirdPartyID` int DEFAULT '0',
  `IsExecutive` bit(1) DEFAULT b'0',
  `IsFiler` bit(1) DEFAULT b'0',
  `OtherExtraFixed` decimal(10,4) DEFAULT NULL,
  `SalaryAdjustmentExtraFixed` decimal(10,4) DEFAULT NULL,
  `TotalFixedGross` decimal(20,4) DEFAULT NULL,
  `NewBasicSalary` decimal(10,4) DEFAULT NULL,
  `FixGrossSalary` decimal(10,4) DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `IsTemperory` varchar(1) CHARACTER SET latin1 DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeepersonaldetail_temp_emp_20_feb2026` */

DROP TABLE IF EXISTS `hr_employeepersonaldetail_temp_emp_20_feb2026`;

CREATE TABLE `hr_employeepersonaldetail_temp_emp_20_feb2026` (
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
  `attandanceid` bigint DEFAULT NULL,
  `emp_glcode` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `dual_job_approve` varchar(2) CHARACTER SET latin1 NOT NULL DEFAULT 'NA',
  `generate_salary` varchar(1) CHARACTER SET latin1 NOT NULL,
  `emp_replace` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_WalletNumber` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `IsConfirmed` bit(1) DEFAULT b'0',
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home',
  `JobTypeId` int DEFAULT '0',
  `ThirdPartyID` int DEFAULT '0',
  `IsExecutive` bit(1) DEFAULT b'0',
  `IsFiler` bit(1) DEFAULT b'0',
  `OtherExtraFixed` decimal(10,4) DEFAULT NULL,
  `SalaryAdjustmentExtraFixed` decimal(10,4) DEFAULT NULL,
  `TotalFixedGross` decimal(20,4) DEFAULT NULL,
  `NewBasicSalary` decimal(10,4) DEFAULT NULL,
  `FixGrossSalary` decimal(10,4) DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `IsTemperory` varchar(1) CHARACTER SET latin1 DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeepersonaldetail_test` */

DROP TABLE IF EXISTS `hr_employeepersonaldetail_test`;

CREATE TABLE `hr_employeepersonaldetail_test` (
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
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `photo` longblob,
  `attandanceid` bigint DEFAULT NULL,
  `emp_glcode` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `dual_job_approve` varchar(2) CHARACTER SET latin1 NOT NULL DEFAULT 'NA',
  `generate_salary` varchar(1) CHARACTER SET latin1 NOT NULL,
  `emp_replace` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_WalletNumber` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `IsConfirmed` bit(1) DEFAULT b'0',
  `IsAllowWFH` bit(1) DEFAULT b'0' COMMENT 'Work From Home',
  `JobTypeId` int DEFAULT '0',
  `ThirdPartyID` int DEFAULT '0',
  `IsExecutive` bit(1) DEFAULT b'0',
  `IsFiler` bit(1) DEFAULT b'0',
  `OtherExtraFixed` decimal(10,4) DEFAULT NULL,
  `SalaryAdjustmentExtraFixed` decimal(10,4) DEFAULT NULL,
  `TotalFixedGross` decimal(20,4) DEFAULT NULL,
  `NewBasicSalary` decimal(10,4) DEFAULT NULL,
  `FixGrossSalary` decimal(10,4) DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeepromotionawards` */

DROP TABLE IF EXISTS `hr_employeepromotionawards`;

CREATE TABLE `hr_employeepromotionawards` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `PA_Type` varchar(1) DEFAULT NULL,
  `ReasonForRecognition` varchar(45) DEFAULT NULL,
  `Announcement_Date` datetime DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `Amount` decimal(10,0) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_hr_employeepromotionawards_employee_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeerequest` */

DROP TABLE IF EXISTS `hr_employeerequest`;

CREATE TABLE `hr_employeerequest` (
  `Request_No` varchar(9) NOT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `Request_Date` datetime DEFAULT NULL,
  `IssueType` varchar(6) DEFAULT NULL,
  `IssueDesc` varchar(200) DEFAULT NULL,
  `ConcernAuth_PersonName` varchar(45) DEFAULT NULL,
  `Feedback` varchar(200) DEFAULT NULL,
  `Status` varchar(2) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Request_No`),
  KEY `fk_hr_EmployeeRequest_PersonalDetail_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeroutecode` */

DROP TABLE IF EXISTS `hr_employeeroutecode`;

CREATE TABLE `hr_employeeroutecode` (
  `Code` varchar(10) NOT NULL,
  `RouteCode` varchar(5) NOT NULL,
  `citycode` varchar(3) NOT NULL,
  `LocationId` int DEFAULT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIExclude` bit(1) DEFAULT b'0',
  `CreatedBy` varchar(10) DEFAULT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(10) DEFAULT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `FK_hr_employeeroutecode_route` (`RouteCode`,`citycode`),
  KEY `fk_hr_employeeroutecode_employee_idx` (`Emp_No`,`citycode`),
  KEY `idx_route_city_date` (`RouteCode`,`citycode`,`ToDate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeroutecode_510` */

DROP TABLE IF EXISTS `hr_employeeroutecode_510`;

CREATE TABLE `hr_employeeroutecode_510` (
  `CODE` varchar(10) CHARACTER SET latin1 NOT NULL,
  `RouteCode` varchar(5) CHARACTER SET latin1 NOT NULL,
  `citycode` varchar(3) CHARACTER SET latin1 NOT NULL,
  `LocationId` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIExclude` bit(1) DEFAULT b'0',
  `CreatedBy` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Updated_Date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeeroutecode_dump_march` */

DROP TABLE IF EXISTS `hr_employeeroutecode_dump_march`;

CREATE TABLE `hr_employeeroutecode_dump_march` (
  `Code` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `RouteCode` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `citycode` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `LocationId` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIExclude` bit(1) DEFAULT b'0',
  `CreatedBy` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Updated_Date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeeroutecode_rwp` */

DROP TABLE IF EXISTS `hr_employeeroutecode_rwp`;

CREATE TABLE `hr_employeeroutecode_rwp` (
  `CODE` varchar(10) CHARACTER SET utf8 DEFAULT NULL,
  `RouteCode` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `citycode` int NOT NULL DEFAULT '0',
  `LocationId` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `FromDate` datetime NOT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CodeType` int NOT NULL DEFAULT '0',
  `RBIExclude` varbinary(1) NOT NULL DEFAULT '',
  `CreatedBy` int NOT NULL DEFAULT '0',
  `Created_Date` varchar(19) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `UpdatedBy` int NOT NULL DEFAULT '0',
  `Updated_Date` varchar(19) CHARACTER SET utf8 NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeesalarydetails` */

DROP TABLE IF EXISTS `hr_employeesalarydetails`;

CREATE TABLE `hr_employeesalarydetails` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `SalaryAmount` decimal(10,0) NOT NULL,
  `EffectiveFrom` datetime NOT NULL,
  `EffectiveTo` datetime DEFAULT NULL,
  `SalaryYear` int DEFAULT NULL,
  `IncrementAmount` decimal(10,0) DEFAULT NULL,
  `Current_Flag` varchar(10) DEFAULT NULL,
  `AmtCash` decimal(20,3) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  UNIQUE KEY `uq_emp_no` (`Emp_No`),
  KEY `fk_hr_employeesalarydetails_employee` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeesalarydetails_test` */

DROP TABLE IF EXISTS `hr_employeesalarydetails_test`;

CREATE TABLE `hr_employeesalarydetails_test` (
  `Code` varchar(6) CHARACTER SET latin1 NOT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `SalaryAmount` decimal(10,0) NOT NULL,
  `EffectiveFrom` datetime NOT NULL,
  `EffectiveTo` datetime DEFAULT NULL,
  `SalaryYear` int DEFAULT NULL,
  `IncrementAmount` decimal(10,0) DEFAULT NULL,
  `Current_Flag` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `AmtCash` decimal(20,3) DEFAULT NULL,
  `Comments` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_employeeshifttimings` */

DROP TABLE IF EXISTS `hr_employeeshifttimings`;

CREATE TABLE `hr_employeeshifttimings` (
  `ID` varchar(6) NOT NULL,
  `ShiftCode` varchar(3) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(10) DEFAULT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(10) DEFAULT NULL,
  `Updated_Date` datetime NOT NULL,
  `offDay` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `UK_hr_employeeshifttimings_ID` (`ID`),
  KEY `fk_hr_employeeshifttimings_employee_idx` (`Emp_No`),
  KEY `fk_hr_shifts` (`ShiftCode`),
  KEY `shift_ToDate` (`ToDate`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeshowcause` */

DROP TABLE IF EXISTS `hr_employeeshowcause`;

CREATE TABLE `hr_employeeshowcause` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `Type` varchar(20) DEFAULT NULL,
  `Reason` varchar(400) DEFAULT NULL,
  `IssueDate` datetime DEFAULT NULL,
  `Reply` varchar(400) DEFAULT NULL,
  `ReplyDate` datetime DEFAULT NULL,
  `Comments` varchar(400) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_hr_EmployeeShowCause_emp_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeeterminationdetails` */

DROP TABLE IF EXISTS `hr_employeeterminationdetails`;

CREATE TABLE `hr_employeeterminationdetails` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `TerminationDate` datetime NOT NULL,
  `LeavingReason` varchar(45) NOT NULL,
  `Settlement` varchar(1) NOT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_hr_employeeterminationdetails_empDetail` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeetrainingdetails` */

DROP TABLE IF EXISTS `hr_employeetrainingdetails`;

CREATE TABLE `hr_employeetrainingdetails` (
  `Code` varchar(6) NOT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `Name` varchar(45) DEFAULT NULL,
  `Reason` varchar(45) DEFAULT NULL,
  `InstitutionName` varchar(45) DEFAULT NULL,
  `CityCode` varchar(3) DEFAULT NULL,
  `CountryCode` varchar(3) DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Amount` decimal(20,2) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `flag` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`Code`),
  KEY `fkempTDCity_idx` (`CityCode`),
  KEY `fkempTdCountry_idx` (`CountryCode`),
  KEY `fk_hr_employeetrainingdetails_employee_idx` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_employeetype` */

DROP TABLE IF EXISTS `hr_employeetype`;

CREATE TABLE `hr_employeetype` (
  `Code` varchar(3) NOT NULL,
  `FullName` varchar(45) DEFAULT NULL COMMENT 'Type Description e.g Permanent',
  `ShortName` varchar(10) DEFAULT NULL COMMENT 'Short form e.g P',
  `IsDeleted` bit(1) DEFAULT b'0',
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='For describing types of employee e.g Contract , Permanent et';

/*Table structure for table `hr_extratype` */

DROP TABLE IF EXISTS `hr_extratype`;

CREATE TABLE `hr_extratype` (
  `ETId` int NOT NULL AUTO_INCREMENT,
  `ExtraType` varchar(50) DEFAULT NULL,
  `ShortCode` varchar(20) DEFAULT NULL,
  `ParentId` int DEFAULT NULL,
  `GLID` int DEFAULT NULL,
  `IsTaxable` bit(1) DEFAULT b'0',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  `OrderBy` int DEFAULT NULL,
  PRIMARY KEY (`ETId`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hr_fuel_transaction` */

DROP TABLE IF EXISTS `hr_fuel_transaction`;

CREATE TABLE `hr_fuel_transaction` (
  `TID` int NOT NULL AUTO_INCREMENT,
  `SiteName` varchar(150) DEFAULT NULL,
  `DeliveryDate` date DEFAULT NULL,
  `DTime` varchar(10) DEFAULT NULL,
  `CardNumber` varchar(50) NOT NULL,
  `ReceiptNumber` varchar(50) DEFAULT NULL,
  `AccountNumber` varchar(50) DEFAULT NULL,
  `Quantity` decimal(12,2) DEFAULT '0.00',
  `UnitPrice` decimal(16,4) DEFAULT '0.0000',
  `GrossAmount` decimal(16,2) DEFAULT '0.00',
  `DriverName` varchar(100) DEFAULT NULL,
  `FuelCompany` varchar(50) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`TID`)
) ENGINE=InnoDB AUTO_INCREMENT=457012 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_fuelcarddetail` */

DROP TABLE IF EXISTS `hr_fuelcarddetail`;

CREATE TABLE `hr_fuelcarddetail` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Emp_No` varchar(14) DEFAULT NULL,
  `FuelCardNo` varchar(30) NOT NULL,
  `FuelCardName` varchar(50) DEFAULT NULL,
  `FuelCompanyId` int DEFAULT '0',
  `CardLimit` int DEFAULT '0',
  `FromDate` date DEFAULT NULL,
  `ToDate` date DEFAULT NULL,
  `Comments` varchar(100) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=2697 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_fuelcompany` */

DROP TABLE IF EXISTS `hr_fuelcompany`;

CREATE TABLE `hr_fuelcompany` (
  `CompanyId` int NOT NULL AUTO_INCREMENT,
  `CompanyName` varchar(50) NOT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  `SOrder` int DEFAULT '0',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`CompanyId`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_fuelmode` */

DROP TABLE IF EXISTS `hr_fuelmode`;

CREATE TABLE `hr_fuelmode` (
  `ModeId` varchar(5) NOT NULL,
  `FuelMode` varchar(50) NOT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  `SortID` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`ModeId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_fuelprices` */

DROP TABLE IF EXISTS `hr_fuelprices`;

CREATE TABLE `hr_fuelprices` (
  `Code` varchar(6) NOT NULL,
  `Type` varchar(6) NOT NULL,
  `FromDate` datetime NOT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Price` decimal(20,2) NOT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fkFuelType_hr_fuelprices_idx` (`Type`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_fueltype` */

DROP TABLE IF EXISTS `hr_fueltype`;

CREATE TABLE `hr_fueltype` (
  `Code` varchar(3) NOT NULL,
  `Type` varchar(45) NOT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_gazetted_holidays` */

DROP TABLE IF EXISTS `hr_gazetted_holidays`;

CREATE TABLE `hr_gazetted_holidays` (
  `code` varchar(5) NOT NULL,
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `days` int DEFAULT NULL,
  `Reason` varchar(150) DEFAULT NULL,
  `Holiday_flag` varchar(3) NOT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_incentive_employees` */

DROP TABLE IF EXISTS `hr_incentive_employees`;

CREATE TABLE `hr_incentive_employees` (
  `emp_no` varchar(14) DEFAULT NULL,
  `type` varchar(25) DEFAULT NULL,
  FULLTEXT KEY `type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hr_incentive_overall_sr` */

DROP TABLE IF EXISTS `hr_incentive_overall_sr`;

CREATE TABLE `hr_incentive_overall_sr` (
  `is_eligible` varchar(12) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `Designation` varchar(150) CHARACTER SET latin1,
  `Emp_No` varchar(15) DEFAULT NULL,
  `codetype` double DEFAULT NULL,
  `routecode` double DEFAULT NULL,
  `citycode` double DEFAULT NULL,
  `total_cn` bigint DEFAULT NULL,
  `total_distinct_cn` bigint DEFAULT NULL,
  `total_dv` bigint DEFAULT NULL,
  `achievement_percent` double DEFAULT NULL,
  `slab` text CHARACTER SET latin1,
  `bonus` double DEFAULT NULL,
  `Year` bigint DEFAULT NULL,
  `Month` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_increment` */

DROP TABLE IF EXISTS `hr_increment`;

CREATE TABLE `hr_increment` (
  `code` varchar(8) NOT NULL,
  `ID` varchar(14) DEFAULT NULL,
  `flag` varchar(1) DEFAULT NULL,
  `Type` varchar(1) NOT NULL,
  `City_id` varchar(3) NOT NULL,
  `fromDate` datetime DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(200) DEFAULT NULL,
  `IncStatusId` int DEFAULT '1',
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `Increment` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`code`),
  KEY `FK_hr_increment_city` (`City_id`),
  KEY `ID` (`ID`) COMMENT 'ID'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_increment_34819` */

DROP TABLE IF EXISTS `hr_increment_34819`;

CREATE TABLE `hr_increment_34819` (
  `code` varchar(8) CHARACTER SET latin1 NOT NULL,
  `ID` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `flag` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `Type` varchar(1) CHARACTER SET latin1 NOT NULL,
  `City_id` varchar(3) CHARACTER SET latin1 NOT NULL,
  `fromDate` datetime DEFAULT NULL,
  `Amount` decimal(10,2) DEFAULT NULL,
  `Comments` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `IncStatusId` int DEFAULT '1',
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `Increment` decimal(10,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_incrementstatus` */

DROP TABLE IF EXISTS `hr_incrementstatus`;

CREATE TABLE `hr_incrementstatus` (
  `StatusID` int NOT NULL AUTO_INCREMENT,
  `StatusName` varchar(50) DEFAULT NULL,
  `IsActive` bit(1) DEFAULT b'1',
  PRIMARY KEY (`StatusID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_jobs` */

DROP TABLE IF EXISTS `hr_jobs`;

CREATE TABLE `hr_jobs` (
  `Code` varchar(3) NOT NULL,
  `FullName` varchar(150) NOT NULL,
  `ShortName` varchar(10) NOT NULL,
  `Level` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `IsEligible` int DEFAULT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_jobtype` */

DROP TABLE IF EXISTS `hr_jobtype`;

CREATE TABLE `hr_jobtype` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) DEFAULT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_leave_2018` */

DROP TABLE IF EXISTS `hr_leave_2018`;

CREATE TABLE `hr_leave_2018` (
  `City` varchar(200) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `FatherName` varchar(50) NOT NULL,
  `Designation` varchar(100) DEFAULT NULL,
  `NIC_NO` varchar(15) NOT NULL,
  `Department` varchar(200) NOT NULL,
  `workingMonths` int NOT NULL,
  `workingYears` int NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `Leaves` int NOT NULL,
  `Leave_Encashment` decimal(10,2) NOT NULL,
  `Bonus` decimal(10,2) NOT NULL,
  `Total_Amount` decimal(10,2) NOT NULL,
  `Mode` varchar(1) NOT NULL,
  `CreatedOn` varchar(45) NOT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `ID` int NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Emp_No_UNIQUE` (`Emp_No`)
) ENGINE=InnoDB AUTO_INCREMENT=8056 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hr_leave_encashment` */

DROP TABLE IF EXISTS `hr_leave_encashment`;

CREATE TABLE `hr_leave_encashment` (
  `City` varchar(200) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Appoint_Date` datetime DEFAULT NULL,
  `Name` varchar(100) NOT NULL,
  `FatherName` varchar(50) NOT NULL,
  `Designation` varchar(100) DEFAULT NULL,
  `NIC_NO` varchar(15) NOT NULL,
  `Department` varchar(200) NOT NULL,
  `Leaves` int NOT NULL,
  `BasicSalary` decimal(10,2) DEFAULT '0.00',
  `GrossSalary` decimal(10,2) DEFAULT NULL,
  `Leave_Encashment` decimal(10,2) NOT NULL,
  `Total_Amount` decimal(10,2) NOT NULL,
  `Mode` varchar(1) NOT NULL,
  `CreatedOn` varchar(45) NOT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `ID` int NOT NULL AUTO_INCREMENT,
  `LEMonth` int NOT NULL,
  `LEYear` int NOT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `Emp_No_UNIQUE` (`Emp_No`,`LEMonth`,`LEYear`)
) ENGINE=InnoDB AUTO_INCREMENT=109664 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hr_leave_lhe_zone_2017` */

DROP TABLE IF EXISTS `hr_leave_lhe_zone_2017`;

CREATE TABLE `hr_leave_lhe_zone_2017` (
  `City` varchar(200) NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `FatherName` varchar(50) NOT NULL,
  `Designation` varchar(100) DEFAULT NULL,
  `NIC_NO` varchar(15) NOT NULL,
  `Department` varchar(200) NOT NULL,
  `workingMonths` int NOT NULL,
  `workingYears` int NOT NULL,
  `salary` decimal(10,2) NOT NULL,
  `Leaves` int NOT NULL,
  `Leave_Encashment` decimal(10,2) NOT NULL,
  `Bonus` decimal(10,2) NOT NULL,
  `Total_Amount` decimal(10,2) NOT NULL,
  `Mode` varchar(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_leavestructure` */

DROP TABLE IF EXISTS `hr_leavestructure`;

CREATE TABLE `hr_leavestructure` (
  `Code` varchar(3) NOT NULL,
  `FullName` varchar(45) NOT NULL COMMENT 'Full Description e.g   Annual Leave',
  `ShortName` varchar(10) DEFAULT NULL COMMENT 'Short form e.g   AL',
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Total_Leaves` int DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COMMENT='For defining Leave description , total allow leave,it''s type';

/*Table structure for table `hr_loantypes` */

DROP TABLE IF EXISTS `hr_loantypes`;

CREATE TABLE `hr_loantypes` (
  `Code` varchar(3) NOT NULL,
  `FullName` varchar(45) NOT NULL,
  `ShortName` varchar(10) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_locationmapping` */

DROP TABLE IF EXISTS `hr_locationmapping`;

CREATE TABLE `hr_locationmapping` (
  `GlLocationId` int DEFAULT NULL,
  `BStationId` varchar(5) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_logsalaryprocessed_dtl` */

DROP TABLE IF EXISTS `hr_logsalaryprocessed_dtl`;

CREATE TABLE `hr_logsalaryprocessed_dtl` (
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `Description` varchar(300) DEFAULT NULL,
  `Amount` decimal(10,3) DEFAULT NULL,
  `Deduction_Type` varchar(2) DEFAULT NULL,
  `type` varchar(1) NOT NULL,
  `Allow_Code` varchar(50) DEFAULT NULL,
  `glcode` varchar(50) DEFAULT NULL,
  KEY `FK_emp_no` (`emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_logsalaryprocessed_hdr` */

DROP TABLE IF EXISTS `hr_logsalaryprocessed_hdr`;

CREATE TABLE `hr_logsalaryprocessed_hdr` (
  `SalaryYear` int NOT NULL,
  `SalaryMonth` int NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Dept` varchar(3) NOT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,2) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,2) NOT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,2) NOT NULL,
  `OT_Amount` decimal(10,2) DEFAULT NULL,
  `PT_Amount` decimal(10,2) DEFAULT NULL,
  `extra_hours` decimal(10,2) DEFAULT NULL,
  `extra_hours_amt` decimal(10,2) DEFAULT NULL,
  `extra_days` decimal(10,2) DEFAULT NULL,
  `extra_days_amt` decimal(10,2) DEFAULT NULL,
  `extra_fuel` decimal(10,2) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,2) DEFAULT NULL,
  `Extra_amount` decimal(12,2) DEFAULT NULL,
  `Fuel_pday` decimal(10,2) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(10,2) DEFAULT NULL,
  `CommAmount` decimal(10,2) DEFAULT NULL,
  `Allowances` decimal(10,2) DEFAULT NULL,
  `deductions` decimal(10,2) DEFAULT NULL,
  `Loan` decimal(10,2) DEFAULT NULL,
  `loan_balance` decimal(10,2) DEFAULT NULL,
  `Advance` decimal(10,2) DEFAULT NULL,
  `Tax` decimal(10,2) DEFAULT NULL,
  `GrossPay` decimal(10,2) DEFAULT NULL,
  `Total_Deduction` decimal(10,2) DEFAULT NULL,
  `NetPay` decimal(10,2) DEFAULT NULL,
  `CashPayment` decimal(10,2) DEFAULT NULL,
  `amount_bank` decimal(10,2) NOT NULL,
  `amount_cash` decimal(10,2) NOT NULL,
  `Payment_Mode` varchar(100) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `processcount` int NOT NULL DEFAULT '0',
  `IsPrint` tinyint(1) DEFAULT '0',
  `IsPaid` tinyint(1) DEFAULT '0',
  `createdStation` int DEFAULT NULL,
  `CreatedLocation` int DEFAULT NULL,
  PRIMARY KEY (`SalaryYear`,`SalaryMonth`,`Emp_No`,`processcount`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_mimetypes` */

DROP TABLE IF EXISTS `hr_mimetypes`;

CREATE TABLE `hr_mimetypes` (
  `Extension` varchar(15) NOT NULL,
  `Type` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Extension`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_mobileappattendence` */

DROP TABLE IF EXISTS `hr_mobileappattendence`;

CREATE TABLE `hr_mobileappattendence` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `EmpNo` varchar(14) NOT NULL,
  `Lat` varchar(250) NOT NULL,
  `Long` varchar(250) NOT NULL,
  `CheckType` char(1) NOT NULL,
  `IsWFH` bit(1) NOT NULL,
  `MarkedBy` varchar(14) NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ViaProcedure` int DEFAULT NULL,
  `AttendenceDate` date DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `emp_index` (`EmpNo`),
  KEY `AttendenceDate` (`AttendenceDate`),
  KEY `mobileattendence_composit` (`EmpNo`,`AttendenceDate`)
) ENGINE=InnoDB AUTO_INCREMENT=1136481898 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_mobileappattendence_20260317_backup` */

DROP TABLE IF EXISTS `hr_mobileappattendence_20260317_backup`;

CREATE TABLE `hr_mobileappattendence_20260317_backup` (
  `Id` int NOT NULL DEFAULT '0',
  `EmpNo` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Lat` varchar(250) CHARACTER SET latin1 NOT NULL,
  `Long` varchar(250) CHARACTER SET latin1 NOT NULL,
  `CheckType` char(1) CHARACTER SET latin1 NOT NULL,
  `IsWFH` bit(1) NOT NULL,
  `MarkedBy` varchar(14) CHARACTER SET latin1 NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ViaProcedure` int DEFAULT NULL,
  `AttendenceDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_mobileappattendence_backup_20251127` */

DROP TABLE IF EXISTS `hr_mobileappattendence_backup_20251127`;

CREATE TABLE `hr_mobileappattendence_backup_20251127` (
  `Id` int NOT NULL DEFAULT '0',
  `EmpNo` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Lat` varchar(250) CHARACTER SET latin1 NOT NULL,
  `Long` varchar(250) CHARACTER SET latin1 NOT NULL,
  `CheckType` char(1) CHARACTER SET latin1 NOT NULL,
  `IsWFH` bit(1) NOT NULL,
  `MarkedBy` varchar(14) CHARACTER SET latin1 NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ViaProcedure` int DEFAULT NULL,
  `AttendenceDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_mobileappattendence_backup_20251128` */

DROP TABLE IF EXISTS `hr_mobileappattendence_backup_20251128`;

CREATE TABLE `hr_mobileappattendence_backup_20251128` (
  `Id` int NOT NULL DEFAULT '0',
  `EmpNo` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Lat` varchar(250) CHARACTER SET latin1 NOT NULL,
  `Long` varchar(250) CHARACTER SET latin1 NOT NULL,
  `CheckType` char(1) CHARACTER SET latin1 NOT NULL,
  `IsWFH` bit(1) NOT NULL,
  `MarkedBy` varchar(14) CHARACTER SET latin1 NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ViaProcedure` int DEFAULT NULL,
  `AttendenceDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_mobileappattendence_backup_20251217` */

DROP TABLE IF EXISTS `hr_mobileappattendence_backup_20251217`;

CREATE TABLE `hr_mobileappattendence_backup_20251217` (
  `Id` int NOT NULL DEFAULT '0',
  `EmpNo` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Lat` varchar(250) CHARACTER SET latin1 NOT NULL,
  `Long` varchar(250) CHARACTER SET latin1 NOT NULL,
  `CheckType` char(1) CHARACTER SET latin1 NOT NULL,
  `IsWFH` bit(1) NOT NULL,
  `MarkedBy` varchar(14) CHARACTER SET latin1 NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ViaProcedure` int DEFAULT NULL,
  `AttendenceDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_mobileappattendence_copy` */

DROP TABLE IF EXISTS `hr_mobileappattendence_copy`;

CREATE TABLE `hr_mobileappattendence_copy` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `EmpNo` varchar(14) NOT NULL,
  `Lat` varchar(250) NOT NULL,
  `Long` varchar(250) NOT NULL,
  `CheckType` char(1) NOT NULL,
  `IsWFH` bit(1) NOT NULL,
  `MarkedBy` varchar(14) NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ViaProcedure` int DEFAULT NULL,
  `AttendenceDate` date DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `emp_index` (`EmpNo`)
) ENGINE=InnoDB AUTO_INCREMENT=52636 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_mobileappattendence_temppp` */

DROP TABLE IF EXISTS `hr_mobileappattendence_temppp`;

CREATE TABLE `hr_mobileappattendence_temppp` (
  `Id` int NOT NULL DEFAULT '0',
  `EmpNo` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Lat` varchar(250) CHARACTER SET latin1 NOT NULL,
  `Long` varchar(250) CHARACTER SET latin1 NOT NULL,
  `CheckType` char(1) CHARACTER SET latin1 NOT NULL,
  `IsWFH` bit(1) NOT NULL,
  `MarkedBy` varchar(14) CHARACTER SET latin1 NOT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `ViaProcedure` int DEFAULT NULL,
  `AttendenceDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_mobileapplogs` */

DROP TABLE IF EXISTS `hr_mobileapplogs`;

CREATE TABLE `hr_mobileapplogs` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `EmpNo` varchar(14) NOT NULL,
  `Msg` text NOT NULL,
  `Lat` varchar(250) DEFAULT NULL,
  `Long` varchar(250) DEFAULT NULL,
  `CheckType` char(1) DEFAULT NULL,
  `CreationDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=102441 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_multiplejobs` */

DROP TABLE IF EXISTS `hr_multiplejobs`;

CREATE TABLE `hr_multiplejobs` (
  `code` varchar(6) NOT NULL,
  `emp_no` varchar(14) NOT NULL,
  `Date` datetime NOT NULL,
  `comments` varchar(255) DEFAULT NULL,
  `createdby` varchar(3) NOT NULL,
  `created_by` datetime NOT NULL,
  `updatedby` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`code`),
  KEY `FK_hr_multiplejobs_emp_no` (`emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_ole_vas_incentive_detail` */

DROP TABLE IF EXISTS `hr_ole_vas_incentive_detail`;

CREATE TABLE `hr_ole_vas_incentive_detail` (
  `CN_NUMBER` varchar(15) NOT NULL,
  `SHART_CN` varchar(15) DEFAULT NULL,
  `ARVL_DEST` varchar(5) DEFAULT NULL,
  `Code` varchar(3) DEFAULT NULL,
  `Region` varchar(10) DEFAULT NULL,
  `Zone` varchar(50) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `CityType` varchar(50) DEFAULT NULL,
  `branch_name` varchar(50) DEFAULT NULL,
  `Billing_Type` varchar(50) DEFAULT NULL,
  `Account_No` varchar(20) DEFAULT NULL,
  `Client_Name` varchar(300) DEFAULT NULL,
  `VAS_Account_No` varchar(20) DEFAULT NULL,
  `VAS_Client_Name` varchar(300) DEFAULT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `shipment_type` varchar(150) DEFAULT NULL,
  `PCS` int DEFAULT NULL,
  `no_of_peices` int DEFAULT NULL,
  `OPS_Weight_KG` decimal(20,2) DEFAULT NULL,
  `Billed_Weight` decimal(20,2) DEFAULT NULL,
  `Mtd_Date` date DEFAULT NULL,
  `DELIVERY_DATE` date DEFAULT NULL,
  `DELIVERY_TIME` varchar(10) DEFAULT NULL,
  `RECEIVER_NAME` varchar(150) DEFAULT NULL,
  `REASON` varchar(250) DEFAULT NULL,
  `STATUS` varchar(15) DEFAULT NULL,
  `cnic_no` varchar(15) DEFAULT NULL,
  `ACTIVITY_DATE` date DEFAULT NULL,
  `ACTIVITY_TIME` varchar(10) DEFAULT NULL,
  `attempt_counter` varchar(10) DEFAULT NULL,
  `COURIER_ID` varchar(10) DEFAULT NULL,
  `Cour_Name` varchar(250) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `CodeType` varchar(5) DEFAULT NULL,
  `CourierType` varchar(150) DEFAULT NULL,
  `ARVL_VIA` varchar(5) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `Category` varchar(250) DEFAULT NULL,
  `Incentive` decimal(10,2) DEFAULT NULL,
  `Billing_Remarks` varchar(50) DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`CN_NUMBER`),
  KEY `idx_delivery_arvl` (`DELIVERY_DATE`,`ARVL_DEST`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_olecommission` */

DROP TABLE IF EXISTS `hr_olecommission`;

CREATE TABLE `hr_olecommission` (
  `StationId` varchar(5) DEFAULT NULL,
  `CourierId` varchar(6) DEFAULT NULL,
  `Courier_Name` varchar(45) DEFAULT NULL,
  `No_Of_Shipment` int DEFAULT NULL,
  `No_Of_Pieces` int DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `ComYear` int DEFAULT NULL,
  `ComMonth` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  KEY `idx_year_month_station` (`ComYear`,`ComMonth`,`StationId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_olecommission_feb` */

DROP TABLE IF EXISTS `hr_olecommission_feb`;

CREATE TABLE `hr_olecommission_feb` (
  `StationId` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Courier_Name` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `No_Of_Shipment` int DEFAULT NULL,
  `No_Of_Pieces` int DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `ComYear` int DEFAULT NULL,
  `ComMonth` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_olecommission_feb_4131` */

DROP TABLE IF EXISTS `hr_olecommission_feb_4131`;

CREATE TABLE `hr_olecommission_feb_4131` (
  `StationId` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Courier_Name` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `No_Of_Shipment` int DEFAULT NULL,
  `No_Of_Pieces` int DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `ComYear` int DEFAULT NULL,
  `ComMonth` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_olecommission_march_4131` */

DROP TABLE IF EXISTS `hr_olecommission_march_4131`;

CREATE TABLE `hr_olecommission_march_4131` (
  `StationId` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Courier_Name` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `No_Of_Shipment` int DEFAULT NULL,
  `No_Of_Pieces` int DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `ComYear` int DEFAULT NULL,
  `ComMonth` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_olecommission_rwp_cn` */

DROP TABLE IF EXISTS `hr_olecommission_rwp_cn`;

CREATE TABLE `hr_olecommission_rwp_cn` (
  `StationId` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Courier_Name` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `No_Of_Shipment` int DEFAULT NULL,
  `No_Of_Pieces` int DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `ComYear` int DEFAULT NULL,
  `ComMonth` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_olecommission_rwp_jan` */

DROP TABLE IF EXISTS `hr_olecommission_rwp_jan`;

CREATE TABLE `hr_olecommission_rwp_jan` (
  `StationId` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Courier_Name` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `No_Of_Shipment` int DEFAULT NULL,
  `No_Of_Pieces` int DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `ComYear` int DEFAULT NULL,
  `ComMonth` int DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_olecommissionprocess` */

DROP TABLE IF EXISTS `hr_olecommissionprocess`;

CREATE TABLE `hr_olecommissionprocess` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `GlLocationId` int DEFAULT NULL,
  `CourierID` varchar(6) DEFAULT NULL,
  `RateId` int DEFAULT NULL,
  `OleCommission` decimal(12,2) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  KEY `idx_year_month_rate_loc` (`Year`,`Month`,`RateId`,`GlLocationId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_olecommissionprocess_feb` */

DROP TABLE IF EXISTS `hr_olecommissionprocess_feb`;

CREATE TABLE `hr_olecommissionprocess_feb` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `GlLocationId` int DEFAULT NULL,
  `CourierID` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `RateId` int DEFAULT NULL,
  `OleCommission` decimal(12,2) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_olecommissionprocess_march_4131` */

DROP TABLE IF EXISTS `hr_olecommissionprocess_march_4131`;

CREATE TABLE `hr_olecommissionprocess_march_4131` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `GlLocationId` int DEFAULT NULL,
  `CourierID` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `RateId` int DEFAULT NULL,
  `OleCommission` decimal(12,2) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_parentdepartment` */

DROP TABLE IF EXISTS `hr_parentdepartment`;

CREATE TABLE `hr_parentdepartment` (
  `PDID` int NOT NULL AUTO_INCREMENT,
  `PDName` varchar(350) NOT NULL,
  `ShortName` varchar(5) DEFAULT NULL,
  `CompanyId` int DEFAULT '0',
  `BUID` int DEFAULT NULL COMMENT 'Business Unit ID',
  `IsDeleted` bit(1) DEFAULT b'0',
  `CreatedBy` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`PDID`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_penalty_fine` */

DROP TABLE IF EXISTS `hr_penalty_fine`;

CREATE TABLE `hr_penalty_fine` (
  `ID` varchar(6) NOT NULL,
  `code` varchar(14) DEFAULT NULL,
  `city_id` varchar(3) NOT NULL,
  `flag` varchar(1) DEFAULT NULL,
  `Type` varchar(2) NOT NULL,
  `FineDate` datetime DEFAULT NULL,
  `Remarks` varchar(200) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `FK_hr_penalty_fine_city` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_penalty_fine_for_approval` */

DROP TABLE IF EXISTS `hr_penalty_fine_for_approval`;

CREATE TABLE `hr_penalty_fine_for_approval` (
  `ID` varchar(6) CHARACTER SET latin1 NOT NULL,
  `code` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `city_id` varchar(3) CHARACTER SET latin1 NOT NULL,
  `flag` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `Type` varchar(2) CHARACTER SET latin1 NOT NULL,
  `FineDate` datetime DEFAULT NULL,
  `Remarks` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_penaltytype` */

DROP TABLE IF EXISTS `hr_penaltytype`;

CREATE TABLE `hr_penaltytype` (
  `PTID` int NOT NULL AUTO_INCREMENT,
  `PenaltyType` varchar(150) DEFAULT NULL,
  `ShortCode` varchar(10) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  `OrderBy` int DEFAULT NULL,
  PRIMARY KEY (`PTID`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hr_porter_comm` */

DROP TABLE IF EXISTS `hr_porter_comm`;

CREATE TABLE `hr_porter_comm` (
  `Code` varchar(6) NOT NULL,
  `Emp_no` varchar(14) NOT NULL,
  `City_id` varchar(3) NOT NULL,
  `Flag` varchar(1) NOT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`,`Emp_no`),
  KEY `FK_hr_porter_comm_emp` (`Emp_no`),
  KEY `FK_hr_porter_comm_city` (`City_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_provinces` */

DROP TABLE IF EXISTS `hr_provinces`;

CREATE TABLE `hr_provinces` (
  `Code` varchar(3) NOT NULL,
  `CountryCode` varchar(3) NOT NULL,
  `FullName` varchar(45) NOT NULL,
  `ShortName` varchar(45) NOT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `fk_country_idx` (`CountryCode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_ratetype` */

DROP TABLE IF EXISTS `hr_ratetype`;

CREATE TABLE `hr_ratetype` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail`;

CREATE TABLE `hr_rbi_incentive_detail` (
  `Station_id` varchar(5) DEFAULT NULL,
  `Cour_Id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `ShimpmentType` varchar(20) DEFAULT NULL,
  `WeightSlab` varchar(20) DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `ShipmentCategory` varchar(50) DEFAULT NULL,
  `RBIExclude` varchar(10) DEFAULT NULL,
  KEY `CN_Number` (`CN_Number`),
  KEY `idx_hr_rbi_incentive_year_month` (`year`,`month`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_2` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_2`;

CREATE TABLE `hr_rbi_incentive_detail_2` (
  `Station_id` varchar(5) DEFAULT NULL,
  `Cour_Id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `ShimpmentType` varchar(20) DEFAULT NULL,
  `WeightSlab` varchar(20) DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_20223` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_20223`;

CREATE TABLE `hr_rbi_incentive_detail_20223` (
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_2_old` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_2_old`;

CREATE TABLE `hr_rbi_incentive_detail_2_old` (
  `Station_id` varchar(5) DEFAULT NULL,
  `Cour_Id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `ShimpmentType` varchar(20) DEFAULT NULL,
  `WeightSlab` varchar(20) DEFAULT NULL,
  `CN_Number` varchar(11) DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_49885` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_49885`;

CREATE TABLE `hr_rbi_incentive_detail_49885` (
  `Station_id` varchar(5) DEFAULT NULL,
  `Cour_Id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `ShimpmentType` varchar(20) DEFAULT NULL,
  `WeightSlab` varchar(20) DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `ShipmentCategory` varchar(50) DEFAULT NULL,
  `RBIExclude` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_asif` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_asif`;

CREATE TABLE `hr_rbi_incentive_detail_asif` (
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_dec` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_dec`;

CREATE TABLE `hr_rbi_incentive_detail_dec` (
  `Station_id` varchar(5) DEFAULT NULL,
  `cour_id` varchar(5) DEFAULT NULL,
  `cour_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ShipmentType` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `cn_number` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `CODE` varchar(10) DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(50) DEFAULT NULL,
  `RBIExclude` tinyint DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  KEY `CN_Number` (`cn_number`),
  KEY `idx_hr_rbi_incentive_year_month` (`year`,`month`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_feb` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_feb`;

CREATE TABLE `hr_rbi_incentive_detail_feb` (
  `cn_number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Billing_Type` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `Account_No` varchar(6) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Client_Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ACNT_OPEN_DATE` date DEFAULT NULL,
  `Customer_Category` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Station` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `LeopardsID` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `LeopardsName` varchar(35) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `Service` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Product` varchar(8) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Zoning` varchar(13) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Weight_Slab` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Weight_KG` decimal(14,4) DEFAULT NULL,
  `Amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Fuel_Surcharge_Amount` decimal(9,2) NOT NULL DEFAULT '0.00',
  `Fuel_Factor_Amount` decimal(9,2) NOT NULL DEFAULT '0.00',
  `Insurance` decimal(9,2) NOT NULL DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_feb_2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_feb_2026`;

CREATE TABLE `hr_rbi_incentive_detail_feb_2026` (
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_hist` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_hist`;

CREATE TABLE `hr_rbi_incentive_detail_hist` (
  `Station_id` varchar(5) DEFAULT NULL,
  `Cour_Id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `ShimpmentType` varchar(20) DEFAULT NULL,
  `WeightSlab` varchar(20) DEFAULT NULL,
  `CN_Number` varchar(11) DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_jan_2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_jan_2026`;

CREATE TABLE `hr_rbi_incentive_detail_jan_2026` (
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_jan_31460_2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_jan_31460_2026`;

CREATE TABLE `hr_rbi_incentive_detail_jan_31460_2026` (
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `cour_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `cour_name` varchar(35) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentType` varchar(8) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `WeightSlab` varchar(8) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `cn_number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `ShipmentCategory` varchar(17) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `client_id` varchar(6) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientName` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Total_Amount` decimal(10,2) DEFAULT NULL,
  `Total_Weight` decimal(14,4) DEFAULT NULL,
  `RateID` int NOT NULL DEFAULT '0',
  `OldRateID` int NOT NULL DEFAULT '0',
  `ClientAcntOpen` date DEFAULT NULL,
  `ClientStatus` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `code` varchar(9) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` varchar(6) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `RBIExclude` bit(1) DEFAULT b'0',
  `OldIncentive` decimal(16,5) DEFAULT NULL,
  `NewIncentive` decimal(18,8) DEFAULT NULL,
  `rn` bigint unsigned NOT NULL DEFAULT '0',
  `FinalIncentive` decimal(19,8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_jan_31460feb2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_jan_31460feb2026`;

CREATE TABLE `hr_rbi_incentive_detail_jan_31460feb2026` (
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_new` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_new`;

CREATE TABLE `hr_rbi_incentive_detail_new` (
  `Station_id` varchar(5) DEFAULT NULL,
  `Cour_Id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `ShimpmentType` varchar(20) DEFAULT NULL,
  `WeightSlab` varchar(20) DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_nov` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_nov`;

CREATE TABLE `hr_rbi_incentive_detail_nov` (
  `Station_id` varchar(5) DEFAULT NULL,
  `cour_id` varchar(5) DEFAULT NULL,
  `cour_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ShipmentType` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `cn_number` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `CODE` varchar(10) DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(50) DEFAULT NULL,
  `RBIExclude` tinyint DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  KEY `CN_Number` (`cn_number`),
  KEY `idx_hr_rbi_incentive_year_month` (`year`,`month`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_nov_dec_2025` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_nov_dec_2025`;

CREATE TABLE `hr_rbi_incentive_detail_nov_dec_2025` (
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_old_1` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_old_1`;

CREATE TABLE `hr_rbi_incentive_detail_old_1` (
  `Station_id` varchar(5) DEFAULT NULL,
  `Cour_Id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(50) DEFAULT NULL,
  `ShimpmentType` varchar(20) DEFAULT NULL,
  `WeightSlab` varchar(20) DEFAULT NULL,
  `CN_Number` varchar(11) DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_rwp_cn` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_rwp_cn`;

CREATE TABLE `hr_rbi_incentive_detail_rwp_cn` (
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_detail_rwp_nov` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_rwp_nov`;

CREATE TABLE `hr_rbi_incentive_detail_rwp_nov` (
  `cn_number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Billing_Type` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `Account_No` varchar(6) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Client_Name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ACNT_OPEN_DATE` date DEFAULT NULL,
  `Customer_Category` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Station` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `LeopardsID` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `LeopardsName` varchar(35) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `Service` varchar(45) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Product` varchar(8) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Zoning` varchar(13) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Weight_Slab` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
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
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `ShipmentCategory` varchar(50) DEFAULT NULL,
  `RBIExclude` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_rbi_incentive_detail_testing` */

DROP TABLE IF EXISTS `hr_rbi_incentive_detail_testing`;

CREATE TABLE `hr_rbi_incentive_detail_testing` (
  `Station_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShimpmentType` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentTypeID` int DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Create_By` int DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `ClientStatus` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_variance_dump` */

DROP TABLE IF EXISTS `hr_rbi_incentive_variance_dump`;

CREATE TABLE `hr_rbi_incentive_variance_dump` (
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `cour_name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentType` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Old_Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Old_Weight` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(14,4) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientStatus` varchar(8) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `City_code` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  `Old_New_Incentive` decimal(14,2) DEFAULT NULL,
  `New_New_Incentive` decimal(13,2) DEFAULT NULL,
  `NewFinalIncentive` decimal(14,2) NOT NULL DEFAULT '0.00',
  `VARIANCE` decimal(15,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_rbi_incentive_variance_dump_jan_2026` */

DROP TABLE IF EXISTS `hr_rbi_incentive_variance_dump_jan_2026`;

CREATE TABLE `hr_rbi_incentive_variance_dump_jan_2026` (
  `YEAR` int NOT NULL DEFAULT '0',
  `MONTH` int NOT NULL DEFAULT '0',
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Cour_Id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `cour_name` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ShipmentType` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `WeightSlab` varchar(20) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `CN_Number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `ShipmentCategory` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `client_id` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientName` varchar(200) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `Old_Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Amount` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Old_Weight` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(14,4) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `ClientAcntOpen` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ClientStatus` varchar(8) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `City_code` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `RBIExclude` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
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
  `CountryId` int DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `Region` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_routecodes_dtl` */

DROP TABLE IF EXISTS `hr_routecodes_dtl`;

CREATE TABLE `hr_routecodes_dtl` (
  `RouteCode` varchar(5) NOT NULL,
  `citycode` varchar(3) NOT NULL,
  `sno` varchar(3) NOT NULL,
  `AreaName` varchar(45) NOT NULL,
  `Address_type` varchar(45) NOT NULL,
  `Description` varchar(100) NOT NULL,
  `PostalCode` varchar(10) NOT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`sno`,`RouteCode`,`citycode`),
  KEY `FK_hr_routecodes_dtl` (`RouteCode`,`citycode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_routecodes_hdr` */

DROP TABLE IF EXISTS `hr_routecodes_hdr`;

CREATE TABLE `hr_routecodes_hdr` (
  `RouteCode` varchar(5) NOT NULL,
  `CityCode` varchar(3) NOT NULL,
  `FromDate` datetime DEFAULT NULL,
  `ToDate` datetime DEFAULT NULL,
  `Description` varchar(45) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `Porter_comm` varchar(1) NOT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`RouteCode`,`CityCode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_salary_email_log` */

DROP TABLE IF EXISTS `hr_salary_email_log`;

CREATE TABLE `hr_salary_email_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `emp_no` varchar(14) NOT NULL,
  `salaryYear` varchar(4) NOT NULL,
  `salaryMonth` varchar(2) NOT NULL,
  `isEmailed` int NOT NULL DEFAULT '0',
  `emailOn` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `netSalary` decimal(7,0) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb3;

/*Table structure for table `hr_salarybanks` */

DROP TABLE IF EXISTS `hr_salarybanks`;

CREATE TABLE `hr_salarybanks` (
  `Code` varchar(3) NOT NULL,
  `city_id` varchar(3) NOT NULL,
  `bank_glcode` varchar(14) NOT NULL,
  `bank_desc` varchar(255) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Address` varchar(255) NOT NULL,
  `createdby` varchar(3) NOT NULL,
  `createddate` datetime NOT NULL,
  `updatedby` varchar(3) NOT NULL,
  `updateddate` datetime NOT NULL,
  PRIMARY KEY (`Code`),
  KEY `FK_hr_salarybanks_hr_city_Code` (`city_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_salaryprocessed_dtl` */

DROP TABLE IF EXISTS `hr_salaryprocessed_dtl`;

CREATE TABLE `hr_salaryprocessed_dtl` (
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `Description` varchar(300) DEFAULT NULL,
  `Amount` decimal(12,4) DEFAULT NULL,
  `Deduction_Type` varchar(2) DEFAULT NULL,
  `type` varchar(1) NOT NULL,
  `Allow_Code` varchar(45) DEFAULT NULL,
  `glcode` varchar(45) DEFAULT NULL,
  UNIQUE KEY `unique_row` (`SalaryYear`,`SalaryMonth`,`emp_no`,`Description`,`Amount`,`Deduction_Type`,`type`,`Allow_Code`,`glcode`),
  KEY `FK_emp_no` (`emp_no`),
  KEY `salary_comp` (`SalaryYear`,`SalaryMonth`,`emp_no`,`Deduction_Type`,`type`),
  KEY `type` (`type`),
  KEY `deduction_type` (`Deduction_Type`),
  KEY `description` (`Description`),
  KEY `gl_indx` (`SalaryYear`,`SalaryMonth`,`emp_no`,`glcode`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_salaryprocessed_dtl_old` */

DROP TABLE IF EXISTS `hr_salaryprocessed_dtl_old`;

CREATE TABLE `hr_salaryprocessed_dtl_old` (
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `Description` varchar(300) DEFAULT NULL,
  `Amount` decimal(10,4) DEFAULT NULL,
  `Deduction_Type` varchar(2) DEFAULT NULL,
  `type` varchar(1) NOT NULL,
  `Allow_Code` varchar(45) DEFAULT NULL,
  `glcode` varchar(45) DEFAULT NULL,
  KEY `FK_emp_no` (`emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_salaryprocessed_dtl_temp` */

DROP TABLE IF EXISTS `hr_salaryprocessed_dtl_temp`;

CREATE TABLE `hr_salaryprocessed_dtl_temp` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `Description` varchar(300) DEFAULT NULL,
  `Amount` decimal(10,3) DEFAULT NULL,
  `Deduction_Type` varchar(2) DEFAULT NULL,
  `type` varchar(1) NOT NULL,
  `Allow_Code` varchar(50) DEFAULT NULL,
  `glcode` varchar(50) DEFAULT NULL,
  KEY `FK_emp_no` (`emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_salaryprocessed_dtlaaa` */

DROP TABLE IF EXISTS `hr_salaryprocessed_dtlaaa`;

CREATE TABLE `hr_salaryprocessed_dtlaaa` (
  `SalaryYear` int DEFAULT NULL,
  `SalaryMonth` int DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `Description` varchar(300) DEFAULT NULL,
  `Amount` decimal(10,4) DEFAULT NULL,
  `Deduction_Type` varchar(2) DEFAULT NULL,
  `type` varchar(1) NOT NULL,
  `Allow_Code` varchar(45) DEFAULT NULL,
  `glcode` varchar(45) DEFAULT NULL,
  KEY `FK_emp_noAAA` (`emp_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_salaryprocessed_hdr` */

DROP TABLE IF EXISTS `hr_salaryprocessed_hdr`;

CREATE TABLE `hr_salaryprocessed_hdr` (
  `SalaryYear` int NOT NULL,
  `SalaryMonth` int NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Dept` varchar(4) NOT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,4) NOT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,4) NOT NULL,
  `OT_Amount` decimal(10,4) DEFAULT NULL,
  `PT_Amount` decimal(10,4) DEFAULT NULL,
  `extra_hours` decimal(10,4) DEFAULT NULL,
  `extra_hours_amt` decimal(10,4) DEFAULT NULL,
  `extra_days` decimal(10,4) DEFAULT NULL,
  `extra_days_amt` decimal(12,4) DEFAULT NULL,
  `extra_fuel` decimal(10,4) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,4) DEFAULT NULL,
  `Extra_amount` decimal(12,2) DEFAULT NULL,
  `Extra_Amount_Taxable` decimal(12,4) DEFAULT '0.0000',
  `Fuel_pday` decimal(10,4) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(12,4) DEFAULT NULL,
  `FuelCard_Qty_Usage` decimal(12,2) DEFAULT '0.00',
  `Fuel_Card_Usage` decimal(12,4) DEFAULT '0.0000',
  `CommAmount` decimal(12,4) DEFAULT '0.0000',
  `CODKPIBonus` decimal(12,4) DEFAULT '0.0000',
  `CODKPIDeduction` decimal(12,4) DEFAULT '0.0000',
  `Allowances` decimal(10,4) DEFAULT NULL,
  `deductions` decimal(12,4) DEFAULT NULL,
  `Loan` decimal(12,4) DEFAULT NULL,
  `loan_balance` decimal(12,4) DEFAULT NULL,
  `Advance` decimal(20,4) DEFAULT NULL,
  `Tax` decimal(12,4) DEFAULT NULL,
  `GrossPay` decimal(12,4) DEFAULT NULL,
  `Total_Deduction` decimal(12,4) DEFAULT NULL,
  `NetPay` decimal(12,4) DEFAULT NULL,
  `CashPayment` decimal(10,4) DEFAULT NULL,
  `amount_bank` decimal(12,4) NOT NULL,
  `amount_cash` decimal(12,4) NOT NULL,
  `Payment_Mode` varchar(100) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `IsPrint` tinyint(1) DEFAULT '0',
  `IsPaid` tinyint(1) DEFAULT '0',
  `createdStation` int DEFAULT NULL,
  `CreatedLocation` int DEFAULT NULL,
  `Type` varchar(1) DEFAULT NULL,
  `IsViewable` tinyint(1) NOT NULL DEFAULT '0',
  `IsProcessed` tinyint(1) NOT NULL DEFAULT '0',
  `error` varchar(40) DEFAULT NULL,
  `isShiftedtoarrears` tinyint(1) DEFAULT '0',
  `Arrears` decimal(10,2) DEFAULT NULL,
  `dupCount` int DEFAULT '0',
  `IsReverse` tinyint(1) DEFAULT '0',
  `Pvtype` varchar(5) DEFAULT NULL,
  `IsReprocessed` tinyint(1) DEFAULT '0',
  `IsCPVMade` tinyint(1) DEFAULT '0',
  `IsBPVMade` tinyint(1) DEFAULT '0',
  `CPVCount` tinyint(1) DEFAULT '0',
  `SalaryAdExtraFixed` decimal(10,2) DEFAULT NULL,
  `TotalFixGross` decimal(10,2) DEFAULT NULL,
  `NewBasic` decimal(10,2) DEFAULT NULL,
  `FixGross` decimal(10,2) DEFAULT NULL,
  `PF` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`SalaryYear`,`SalaryMonth`,`Emp_No`),
  KEY `type` (`Type`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_salaryprocessed_hdr_33758` */

DROP TABLE IF EXISTS `hr_salaryprocessed_hdr_33758`;

CREATE TABLE `hr_salaryprocessed_hdr_33758` (
  `SalaryYear` int NOT NULL,
  `SalaryMonth` int NOT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Dept` varchar(4) CHARACTER SET latin1 NOT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,4) NOT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,4) NOT NULL,
  `OT_Amount` decimal(10,4) DEFAULT NULL,
  `PT_Amount` decimal(10,4) DEFAULT NULL,
  `extra_hours` decimal(10,4) DEFAULT NULL,
  `extra_hours_amt` decimal(10,4) DEFAULT NULL,
  `extra_days` decimal(10,4) DEFAULT NULL,
  `extra_days_amt` decimal(12,4) DEFAULT NULL,
  `extra_fuel` decimal(10,4) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,4) DEFAULT NULL,
  `Extra_amount` decimal(12,2) DEFAULT NULL,
  `Extra_Amount_Taxable` decimal(12,4) DEFAULT '0.0000',
  `Fuel_pday` decimal(10,4) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(12,4) DEFAULT NULL,
  `FuelCard_Qty_Usage` decimal(12,2) DEFAULT '0.00',
  `Fuel_Card_Usage` decimal(12,4) DEFAULT '0.0000',
  `CommAmount` decimal(12,4) DEFAULT '0.0000',
  `CODKPIBonus` decimal(12,4) DEFAULT '0.0000',
  `CODKPIDeduction` decimal(12,4) DEFAULT '0.0000',
  `Allowances` decimal(10,4) DEFAULT NULL,
  `deductions` decimal(12,4) DEFAULT NULL,
  `Loan` decimal(12,4) DEFAULT NULL,
  `loan_balance` decimal(12,4) DEFAULT NULL,
  `Advance` decimal(20,4) DEFAULT NULL,
  `Tax` decimal(12,4) DEFAULT NULL,
  `GrossPay` decimal(12,4) DEFAULT NULL,
  `Total_Deduction` decimal(12,4) DEFAULT NULL,
  `NetPay` decimal(12,4) DEFAULT NULL,
  `CashPayment` decimal(10,4) DEFAULT NULL,
  `amount_bank` decimal(12,4) NOT NULL,
  `amount_cash` decimal(12,4) NOT NULL,
  `Payment_Mode` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Comments` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `IsPrint` tinyint(1) DEFAULT '0',
  `IsPaid` tinyint(1) DEFAULT '0',
  `createdStation` int DEFAULT NULL,
  `CreatedLocation` int DEFAULT NULL,
  `Type` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `IsViewable` tinyint(1) NOT NULL DEFAULT '0',
  `IsProcessed` tinyint(1) NOT NULL DEFAULT '0',
  `error` varchar(40) CHARACTER SET latin1 DEFAULT NULL,
  `isShiftedtoarrears` tinyint(1) DEFAULT '0',
  `Arrears` decimal(10,2) DEFAULT NULL,
  `dupCount` int DEFAULT '0',
  `IsReverse` tinyint(1) DEFAULT '0',
  `Pvtype` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `IsReprocessed` tinyint(1) DEFAULT '0',
  `IsCPVMade` tinyint(1) DEFAULT '0',
  `IsBPVMade` tinyint(1) DEFAULT '0',
  `CPVCount` tinyint(1) DEFAULT '0',
  `SalaryAdExtraFixed` decimal(10,2) DEFAULT NULL,
  `TotalFixGross` decimal(10,2) DEFAULT NULL,
  `NewBasic` decimal(10,2) DEFAULT NULL,
  `FixGross` decimal(10,2) DEFAULT NULL,
  `PF` decimal(10,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_salaryprocessed_hdr_36842` */

DROP TABLE IF EXISTS `hr_salaryprocessed_hdr_36842`;

CREATE TABLE `hr_salaryprocessed_hdr_36842` (
  `SalaryYear` int NOT NULL,
  `SalaryMonth` int NOT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Dept` varchar(4) CHARACTER SET latin1 NOT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,4) NOT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,4) NOT NULL,
  `OT_Amount` decimal(10,4) DEFAULT NULL,
  `PT_Amount` decimal(10,4) DEFAULT NULL,
  `extra_hours` decimal(10,4) DEFAULT NULL,
  `extra_hours_amt` decimal(10,4) DEFAULT NULL,
  `extra_days` decimal(10,4) DEFAULT NULL,
  `extra_days_amt` decimal(12,4) DEFAULT NULL,
  `extra_fuel` decimal(10,4) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,4) DEFAULT NULL,
  `Extra_amount` decimal(12,2) DEFAULT NULL,
  `Extra_Amount_Taxable` decimal(12,4) DEFAULT '0.0000',
  `Fuel_pday` decimal(10,4) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(12,4) DEFAULT NULL,
  `FuelCard_Qty_Usage` decimal(12,2) DEFAULT '0.00',
  `Fuel_Card_Usage` decimal(12,4) DEFAULT '0.0000',
  `CommAmount` decimal(12,4) DEFAULT '0.0000',
  `CODKPIBonus` decimal(12,4) DEFAULT '0.0000',
  `CODKPIDeduction` decimal(12,4) DEFAULT '0.0000',
  `Allowances` decimal(10,4) DEFAULT NULL,
  `deductions` decimal(12,4) DEFAULT NULL,
  `Loan` decimal(12,4) DEFAULT NULL,
  `loan_balance` decimal(12,4) DEFAULT NULL,
  `Advance` decimal(20,4) DEFAULT NULL,
  `Tax` decimal(12,4) DEFAULT NULL,
  `GrossPay` decimal(12,4) DEFAULT NULL,
  `Total_Deduction` decimal(12,4) DEFAULT NULL,
  `NetPay` decimal(12,4) DEFAULT NULL,
  `CashPayment` decimal(10,4) DEFAULT NULL,
  `amount_bank` decimal(12,4) NOT NULL,
  `amount_cash` decimal(12,4) NOT NULL,
  `Payment_Mode` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Comments` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `IsPrint` tinyint(1) DEFAULT '0',
  `IsPaid` tinyint(1) DEFAULT '0',
  `createdStation` int DEFAULT NULL,
  `CreatedLocation` int DEFAULT NULL,
  `Type` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `IsViewable` tinyint(1) NOT NULL DEFAULT '0',
  `IsProcessed` tinyint(1) NOT NULL DEFAULT '0',
  `error` varchar(40) CHARACTER SET latin1 DEFAULT NULL,
  `isShiftedtoarrears` tinyint(1) DEFAULT '0',
  `Arrears` decimal(10,2) DEFAULT NULL,
  `dupCount` int DEFAULT '0',
  `IsReverse` tinyint(1) DEFAULT '0',
  `Pvtype` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `IsReprocessed` tinyint(1) DEFAULT '0',
  `IsCPVMade` tinyint(1) DEFAULT '0',
  `IsBPVMade` tinyint(1) DEFAULT '0',
  `CPVCount` tinyint(1) DEFAULT '0',
  `SalaryAdExtraFixed` decimal(10,2) DEFAULT NULL,
  `TotalFixGross` decimal(10,2) DEFAULT NULL,
  `NewBasic` decimal(10,2) DEFAULT NULL,
  `FixGross` decimal(10,2) DEFAULT NULL,
  `PF` decimal(10,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_salaryprocessed_hdr_41939` */

DROP TABLE IF EXISTS `hr_salaryprocessed_hdr_41939`;

CREATE TABLE `hr_salaryprocessed_hdr_41939` (
  `SalaryYear` int NOT NULL,
  `SalaryMonth` int NOT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Dept` varchar(4) CHARACTER SET latin1 NOT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,4) NOT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,4) NOT NULL,
  `OT_Amount` decimal(10,4) DEFAULT NULL,
  `PT_Amount` decimal(10,4) DEFAULT NULL,
  `extra_hours` decimal(10,4) DEFAULT NULL,
  `extra_hours_amt` decimal(10,4) DEFAULT NULL,
  `extra_days` decimal(10,4) DEFAULT NULL,
  `extra_days_amt` decimal(12,4) DEFAULT NULL,
  `extra_fuel` decimal(10,4) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,4) DEFAULT NULL,
  `Extra_amount` decimal(12,2) DEFAULT NULL,
  `Extra_Amount_Taxable` decimal(12,4) DEFAULT '0.0000',
  `Fuel_pday` decimal(10,4) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(12,4) DEFAULT NULL,
  `FuelCard_Qty_Usage` decimal(12,2) DEFAULT '0.00',
  `Fuel_Card_Usage` decimal(12,4) DEFAULT '0.0000',
  `CommAmount` decimal(12,4) DEFAULT '0.0000',
  `CODKPIBonus` decimal(12,4) DEFAULT '0.0000',
  `CODKPIDeduction` decimal(12,4) DEFAULT '0.0000',
  `Allowances` decimal(10,4) DEFAULT NULL,
  `deductions` decimal(12,4) DEFAULT NULL,
  `Loan` decimal(12,4) DEFAULT NULL,
  `loan_balance` decimal(12,4) DEFAULT NULL,
  `Advance` decimal(20,4) DEFAULT NULL,
  `Tax` decimal(12,4) DEFAULT NULL,
  `GrossPay` decimal(12,4) DEFAULT NULL,
  `Total_Deduction` decimal(12,4) DEFAULT NULL,
  `NetPay` decimal(12,4) DEFAULT NULL,
  `CashPayment` decimal(10,4) DEFAULT NULL,
  `amount_bank` decimal(12,4) NOT NULL,
  `amount_cash` decimal(12,4) NOT NULL,
  `Payment_Mode` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Comments` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `IsPrint` tinyint(1) DEFAULT '0',
  `IsPaid` tinyint(1) DEFAULT '0',
  `createdStation` int DEFAULT NULL,
  `CreatedLocation` int DEFAULT NULL,
  `Type` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `IsViewable` tinyint(1) NOT NULL DEFAULT '0',
  `IsProcessed` tinyint(1) NOT NULL DEFAULT '0',
  `error` varchar(40) CHARACTER SET latin1 DEFAULT NULL,
  `isShiftedtoarrears` tinyint(1) DEFAULT '0',
  `Arrears` decimal(10,2) DEFAULT NULL,
  `dupCount` int DEFAULT '0',
  `IsReverse` tinyint(1) DEFAULT '0',
  `Pvtype` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `IsReprocessed` tinyint(1) DEFAULT '0',
  `IsCPVMade` tinyint(1) DEFAULT '0',
  `IsBPVMade` tinyint(1) DEFAULT '0',
  `CPVCount` tinyint(1) DEFAULT '0',
  `SalaryAdExtraFixed` decimal(10,2) DEFAULT NULL,
  `TotalFixGross` decimal(10,2) DEFAULT NULL,
  `NewBasic` decimal(10,2) DEFAULT NULL,
  `FixGross` decimal(10,2) DEFAULT NULL,
  `PF` decimal(10,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_salaryprocessed_hdr_backup` */

DROP TABLE IF EXISTS `hr_salaryprocessed_hdr_backup`;

CREATE TABLE `hr_salaryprocessed_hdr_backup` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Dept` varchar(3) NOT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,2) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,2) NOT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,2) NOT NULL,
  `OT_Amount` decimal(10,2) DEFAULT NULL,
  `PT_Amount` decimal(10,2) DEFAULT NULL,
  `extra_hours` decimal(10,2) DEFAULT NULL,
  `extra_hours_amt` decimal(10,2) DEFAULT NULL,
  `extra_days` decimal(10,2) DEFAULT NULL,
  `extra_days_amt` decimal(10,2) DEFAULT NULL,
  `extra_fuel` decimal(10,2) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,2) DEFAULT NULL,
  `Extra_amount` decimal(10,2) DEFAULT NULL,
  `Fuel_pday` decimal(10,2) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(10,2) DEFAULT NULL,
  `CommAmount` decimal(10,2) DEFAULT NULL,
  `Allowances` decimal(10,2) DEFAULT NULL,
  `deductions` decimal(10,2) DEFAULT NULL,
  `Loan` decimal(10,2) DEFAULT NULL,
  `loan_balance` decimal(10,2) DEFAULT NULL,
  `Advance` decimal(10,2) DEFAULT NULL,
  `Tax` decimal(10,2) DEFAULT NULL,
  `GrossPay` decimal(10,2) DEFAULT NULL,
  `Total_Deduction` decimal(10,2) DEFAULT NULL,
  `NetPay` decimal(10,2) DEFAULT NULL,
  `CashPayment` decimal(10,2) DEFAULT NULL,
  `amount_bank` decimal(10,2) NOT NULL,
  `amount_cash` decimal(10,2) NOT NULL,
  `Payment_Mode` varchar(100) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Year`,`Month`,`Emp_No`),
  KEY `fk_hr_salaryprocessed_hdr_employee_idx` (`Emp_No`),
  KEY `fkSalDeptoDepCode` (`Dept`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_salaryprocessed_hdr_hbl` */

DROP TABLE IF EXISTS `hr_salaryprocessed_hdr_hbl`;

CREATE TABLE `hr_salaryprocessed_hdr_hbl` (
  `SalaryYear` int NOT NULL,
  `SalaryMonth` int NOT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 NOT NULL,
  `Dept` varchar(4) CHARACTER SET latin1 NOT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,4) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,4) NOT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,4) NOT NULL,
  `OT_Amount` decimal(10,4) DEFAULT NULL,
  `PT_Amount` decimal(10,4) DEFAULT NULL,
  `extra_hours` decimal(10,4) DEFAULT NULL,
  `extra_hours_amt` decimal(10,4) DEFAULT NULL,
  `extra_days` decimal(10,4) DEFAULT NULL,
  `extra_days_amt` decimal(12,4) DEFAULT NULL,
  `extra_fuel` decimal(10,4) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,4) DEFAULT NULL,
  `Extra_amount` decimal(12,2) DEFAULT NULL,
  `Extra_Amount_Taxable` decimal(12,4) DEFAULT '0.0000',
  `Fuel_pday` decimal(10,4) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(12,4) DEFAULT NULL,
  `FuelCard_Qty_Usage` decimal(12,2) DEFAULT '0.00',
  `Fuel_Card_Usage` decimal(12,4) DEFAULT '0.0000',
  `CommAmount` decimal(12,4) DEFAULT '0.0000',
  `CODKPIBonus` decimal(12,4) DEFAULT '0.0000',
  `CODKPIDeduction` decimal(12,4) DEFAULT '0.0000',
  `Allowances` decimal(10,4) DEFAULT NULL,
  `deductions` decimal(12,4) DEFAULT NULL,
  `Loan` decimal(12,4) DEFAULT NULL,
  `loan_balance` decimal(12,4) DEFAULT NULL,
  `Advance` decimal(20,4) DEFAULT NULL,
  `Tax` decimal(12,4) DEFAULT NULL,
  `GrossPay` decimal(12,4) DEFAULT NULL,
  `Total_Deduction` decimal(12,4) DEFAULT NULL,
  `NetPay` decimal(12,4) DEFAULT NULL,
  `CashPayment` decimal(10,4) DEFAULT NULL,
  `amount_bank` decimal(12,4) NOT NULL,
  `amount_cash` decimal(12,4) NOT NULL,
  `Payment_Mode` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Comments` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `CreatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) CHARACTER SET latin1 NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `IsPrint` tinyint(1) DEFAULT '0',
  `IsPaid` tinyint(1) DEFAULT '0',
  `createdStation` int DEFAULT NULL,
  `CreatedLocation` int DEFAULT NULL,
  `Type` varchar(1) CHARACTER SET latin1 DEFAULT NULL,
  `IsViewable` tinyint(1) NOT NULL DEFAULT '0',
  `IsProcessed` tinyint(1) NOT NULL DEFAULT '0',
  `error` varchar(40) CHARACTER SET latin1 DEFAULT NULL,
  `isShiftedtoarrears` tinyint(1) DEFAULT '0',
  `Arrears` decimal(10,2) DEFAULT NULL,
  `dupCount` int DEFAULT '0',
  `IsReverse` tinyint(1) DEFAULT '0',
  `Pvtype` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `IsReprocessed` tinyint(1) DEFAULT '0',
  `IsCPVMade` tinyint(1) DEFAULT '0',
  `IsBPVMade` tinyint(1) DEFAULT '0',
  `CPVCount` tinyint(1) DEFAULT '0',
  `SalaryAdExtraFixed` decimal(10,2) DEFAULT NULL,
  `TotalFixGross` decimal(10,2) DEFAULT NULL,
  `NewBasic` decimal(10,2) DEFAULT NULL,
  `FixGross` decimal(10,2) DEFAULT NULL,
  `PF` decimal(10,2) DEFAULT '0.00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_salaryprocessed_hdr_temp` */

DROP TABLE IF EXISTS `hr_salaryprocessed_hdr_temp`;

CREATE TABLE `hr_salaryprocessed_hdr_temp` (
  `Year` int NOT NULL,
  `Month` int NOT NULL,
  `Emp_No` varchar(14) NOT NULL,
  `Dept` varchar(3) NOT NULL,
  `SalaryProcessedDate` datetime DEFAULT NULL,
  `BasicSalary` decimal(10,2) DEFAULT NULL,
  `WorkedDays` int DEFAULT NULL,
  `currentsalary` decimal(10,2) NOT NULL,
  `AbsentDays` int DEFAULT NULL,
  `RAbsentDays` int DEFAULT NULL,
  `Absent_amt` decimal(10,2) NOT NULL,
  `OT_Amount` decimal(10,2) DEFAULT NULL,
  `PT_Amount` decimal(10,2) DEFAULT NULL,
  `extra_hours` decimal(10,2) DEFAULT NULL,
  `extra_hours_amt` decimal(10,2) DEFAULT NULL,
  `extra_days` decimal(10,2) DEFAULT NULL,
  `extra_days_amt` decimal(10,2) DEFAULT NULL,
  `extra_fuel` decimal(10,2) DEFAULT NULL,
  `extra_fuel_amt` decimal(10,2) DEFAULT NULL,
  `Extra_amount` decimal(10,2) DEFAULT NULL,
  `Fuel_pday` decimal(10,2) DEFAULT NULL,
  `Fuel_days` int DEFAULT NULL,
  `Fuel_Amount` decimal(10,2) DEFAULT NULL,
  `CommAmount` decimal(10,2) DEFAULT NULL,
  `Allowances` decimal(10,2) DEFAULT NULL,
  `deductions` decimal(10,2) DEFAULT NULL,
  `Loan` decimal(10,2) DEFAULT NULL,
  `loan_balance` decimal(10,2) DEFAULT NULL,
  `Advance` decimal(10,2) DEFAULT NULL,
  `Tax` decimal(10,2) DEFAULT NULL,
  `GrossPay` decimal(10,2) DEFAULT NULL,
  `Total_Deduction` decimal(10,2) DEFAULT NULL,
  `NetPay` decimal(10,2) DEFAULT NULL,
  `CashPayment` decimal(10,2) DEFAULT NULL,
  `amount_bank` decimal(10,2) NOT NULL,
  `amount_cash` decimal(10,2) NOT NULL,
  `Payment_Mode` varchar(100) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `IsPrint` tinyint(1) DEFAULT '0',
  `IsPaid` tinyint(1) DEFAULT '0',
  `createdStation` int DEFAULT NULL,
  `Type` varchar(1) DEFAULT NULL,
  `IsViewable` tinyint(1) NOT NULL DEFAULT '0',
  `IsProcessed` tinyint(1) NOT NULL DEFAULT '0',
  `error` varchar(40) DEFAULT NULL,
  `isShiftedtoarrears` tinyint(1) DEFAULT '0',
  `Arrears` decimal(10,2) DEFAULT NULL,
  `dupCount` int DEFAULT NULL,
  `IsReverse` tinyint(1) DEFAULT '0',
  `Pvtype` varchar(5) DEFAULT NULL,
  `IsReprocessed` tinyint(1) DEFAULT '0',
  `IsCPVMade` tinyint(1) DEFAULT '0',
  `IsBPVMade` tinyint(1) DEFAULT '0',
  `CPVCount` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`Year`,`Month`,`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_salaryvouchers_status` */

DROP TABLE IF EXISTS `hr_salaryvouchers_status`;

CREATE TABLE `hr_salaryvouchers_status` (
  `year` int DEFAULT NULL,
  `month` int DEFAULT NULL,
  `emp_no` varchar(14) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` text NOT NULL,
  KEY `Index_1` (`emp_no`),
  KEY `Index_2` (`year`),
  KEY `Index_3` (`month`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_screen` */

DROP TABLE IF EXISTS `hr_screen`;

CREATE TABLE `hr_screen` (
  `ScreenID` int NOT NULL AUTO_INCREMENT,
  `ScreenName` varchar(150) DEFAULT NULL,
  `ShortName` varchar(5) DEFAULT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`ScreenID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_shiftdetails` */

DROP TABLE IF EXISTS `hr_shiftdetails`;

CREATE TABLE `hr_shiftdetails` (
  `Code` varchar(3) NOT NULL,
  `Name` varchar(45) NOT NULL,
  `Start_Time` time DEFAULT NULL,
  `End_Time` time DEFAULT NULL,
  `Grace_Time_IN` time DEFAULT NULL,
  `Grace_Time_OUT` time DEFAULT NULL,
  `Begin_IN` time DEFAULT NULL,
  `End_IN` time DEFAULT NULL,
  `Begin_OUT` time DEFAULT NULL,
  `End_OUT` time DEFAULT NULL,
  `OT_Start_Time` time DEFAULT NULL,
  `Active` varchar(1) NOT NULL,
  `NightShift` varchar(1) DEFAULT 'N',
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  `TotalHours` double DEFAULT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_subdepartment` */

DROP TABLE IF EXISTS `hr_subdepartment`;

CREATE TABLE `hr_subdepartment` (
  `SDID` int NOT NULL AUTO_INCREMENT,
  `FullName` varchar(45) NOT NULL,
  `ShortName` varchar(10) NOT NULL,
  `ParentID` int DEFAULT NULL,
  `CreatedBy` varchar(3) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `UpdatedBy` varchar(3) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  `Courier_Dept` varchar(1) DEFAULT 'N',
  `IsDeleted` bit(1) DEFAULT b'0',
  PRIMARY KEY (`SDID`)
) ENGINE=InnoDB AUTO_INCREMENT=146 DEFAULT CHARSET=latin1;

/*Table structure for table `hr_tax_dtl` */

DROP TABLE IF EXISTS `hr_tax_dtl`;

CREATE TABLE `hr_tax_dtl` (
  `TaxCode` varchar(3) NOT NULL,
  `sno` int NOT NULL,
  `LimitFrom` decimal(10,0) DEFAULT NULL,
  `LimitTo` decimal(10,0) DEFAULT NULL,
  `Pct_Amount` decimal(10,2) DEFAULT NULL,
  `Fix_Amount` decimal(10,0) DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`TaxCode`,`sno`),
  KEY `fk_tax_idx` (`TaxCode`),
  CONSTRAINT `fk_tax` FOREIGN KEY (`TaxCode`) REFERENCES `hr_tax_hdr` (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_tax_hdr` */

DROP TABLE IF EXISTS `hr_tax_hdr`;

CREATE TABLE `hr_tax_hdr` (
  `Code` varchar(3) NOT NULL,
  `TaxYear` int NOT NULL,
  `DateFrom` datetime DEFAULT NULL,
  `DateTo` datetime DEFAULT NULL,
  `Comments` varchar(45) DEFAULT NULL,
  `CreatedBy` varchar(3) NOT NULL,
  `Created_Date` datetime NOT NULL,
  `UpdatedBy` varchar(3) NOT NULL,
  `Updated_Date` datetime NOT NULL,
  PRIMARY KEY (`Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `hr_vas_incentive_detail` */

DROP TABLE IF EXISTS `hr_vas_incentive_detail`;

CREATE TABLE `hr_vas_incentive_detail` (
  `Billing_Type` varchar(15) DEFAULT NULL,
  `Cn_number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Station` varchar(50) NOT NULL,
  `Zone` varchar(20) NOT NULL,
  `Delivery_Date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `Delivery_Time` varchar(8) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '00:00:00',
  `Client_id` int DEFAULT NULL,
  `Client_Name` varchar(200) DEFAULT NULL,
  `Shipment_id` varchar(5) DEFAULT NULL,
  `Shipment_type` varchar(50) DEFAULT NULL,
  `No_of_peices` int NOT NULL,
  `Weight` decimal(10,2) NOT NULL,
  `Cour_id` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(200) DEFAULT NULL,
  `Status` varchar(5) DEFAULT NULL,
  `Receiver_Name` varchar(100) DEFAULT NULL,
  `Reason` varchar(50) DEFAULT NULL,
  `Emp_No` varchar(14) DEFAULT NULL,
  `Emp_Name` varchar(45) DEFAULT NULL,
  `APPOINT_DATE` datetime DEFAULT NULL,
  `LEFT_DATE` datetime DEFAULT NULL,
  `CodeType` varchar(50) DEFAULT NULL,
  `Cnic_No` varchar(20) DEFAULT NULL,
  `Arvl_Via` varchar(20) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `Category` varchar(100) DEFAULT NULL,
  `Cnic_delivery` varchar(20) DEFAULT NULL,
  `Delivery_Via` varchar(30) DEFAULT NULL,
  `IncentivePayable` varchar(10) DEFAULT NULL,
  `IncentiveRate` decimal(10,2) NOT NULL,
  `Final_Incentive` decimal(10,2) NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AVG_ROW_LENGTH=101;

/*Table structure for table `hr_vas_incentive_detail_rwp_cn` */

DROP TABLE IF EXISTS `hr_vas_incentive_detail_rwp_cn`;

CREATE TABLE `hr_vas_incentive_detail_rwp_cn` (
  `Billing_Type` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `Cn_number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Station` varchar(50) CHARACTER SET latin1 NOT NULL,
  `Zone` varchar(20) CHARACTER SET latin1 NOT NULL,
  `Delivery_Date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `Delivery_Time` varchar(8) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '00:00:00',
  `Client_id` int DEFAULT NULL,
  `Client_Name` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `Shipment_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Shipment_type` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `No_of_peices` int NOT NULL,
  `Weight` decimal(10,2) NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `Status` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Receiver_Name` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Reason` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_Name` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `APPOINT_DATE` datetime DEFAULT NULL,
  `LEFT_DATE` datetime DEFAULT NULL,
  `CodeType` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Cnic_No` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Arvl_Via` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `Category` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Cnic_delivery` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Delivery_Via` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `IncentivePayable` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `IncentiveRate` decimal(10,2) NOT NULL,
  `Final_Incentive` decimal(10,2) NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hr_vas_incentive_detail_test_isl` */

DROP TABLE IF EXISTS `hr_vas_incentive_detail_test_isl`;

CREATE TABLE `hr_vas_incentive_detail_test_isl` (
  `Billing_Type` varchar(15) CHARACTER SET latin1 DEFAULT NULL,
  `Cn_number` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Station_id` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `Station` varchar(50) CHARACTER SET latin1 NOT NULL,
  `Zone` varchar(20) CHARACTER SET latin1 NOT NULL,
  `Delivery_Date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `Delivery_Time` varchar(8) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT '00:00:00',
  `Client_id` int DEFAULT NULL,
  `Client_Name` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `Shipment_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Shipment_type` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `No_of_peices` int NOT NULL,
  `Weight` decimal(10,2) NOT NULL,
  `Cour_id` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Cour_Name` varchar(200) CHARACTER SET latin1 DEFAULT NULL,
  `Status` varchar(5) CHARACTER SET latin1 DEFAULT NULL,
  `Receiver_Name` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Reason` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_Name` varchar(45) CHARACTER SET latin1 DEFAULT NULL,
  `APPOINT_DATE` datetime DEFAULT NULL,
  `LEFT_DATE` datetime DEFAULT NULL,
  `CodeType` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Cnic_No` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Arvl_Via` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `Category` varchar(100) CHARACTER SET latin1 DEFAULT NULL,
  `Cnic_delivery` varchar(20) CHARACTER SET latin1 DEFAULT NULL,
  `Delivery_Via` varchar(30) CHARACTER SET latin1 DEFAULT NULL,
  `IncentivePayable` varchar(10) CHARACTER SET latin1 DEFAULT NULL,
  `IncentiveRate` decimal(10,2) NOT NULL,
  `Final_Incentive` decimal(10,2) NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hrms_allownce_code_type` */

DROP TABLE IF EXISTS `hrms_allownce_code_type`;

CREATE TABLE `hrms_allownce_code_type` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code` varchar(100) NOT NULL,
  `IDeleted` bit(1) NOT NULL DEFAULT b'0',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hrms_allownces_dedcution_detail` */

DROP TABLE IF EXISTS `hrms_allownces_dedcution_detail`;

CREATE TABLE `hrms_allownces_dedcution_detail` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Type_ID` int NOT NULL,
  `AD_Code` varchar(50) NOT NULL,
  `FullName` varchar(255) NOT NULL,
  `Tax_Flag` tinyint NOT NULL DEFAULT '0',
  `PaymentMode` varchar(50) DEFAULT NULL,
  `Over_Time_Flag` tinyint NOT NULL DEFAULT '0',
  `Exclude_Absent` tinyint NOT NULL DEFAULT '0',
  `PaySlip_Visiable` tinyint NOT NULL DEFAULT '1',
  `RateID` varchar(50) DEFAULT NULL,
  `Comments` varchar(500) DEFAULT NULL,
  `Created_By` varchar(50) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `Is_Active` tinyint NOT NULL DEFAULT '1',
  `Updated_By` varchar(50) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `idx_add_type` (`Type_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `hrms_allownces_deduction_code` */

DROP TABLE IF EXISTS `hrms_allownces_deduction_code`;

CREATE TABLE `hrms_allownces_deduction_code` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Code_ID` int NOT NULL,
  `Code_Type` varchar(100) DEFAULT NULL,
  `Description` varchar(255) NOT NULL,
  `Created_By` varchar(50) DEFAULT NULL,
  `Created_Date` datetime DEFAULT NULL,
  `Updated_By` varchar(50) DEFAULT NULL,
  `Updated_Date` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `idx_adc_code_id` (`Code_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `incentive_dump_quetta` */

DROP TABLE IF EXISTS `incentive_dump_quetta`;

CREATE TABLE `incentive_dump_quetta` (
  `Station_id` int DEFAULT NULL,
  `cour_id` int DEFAULT NULL,
  `cour_name` varchar(200) DEFAULT NULL,
  `ShipmentType` varchar(50) DEFAULT NULL,
  `WeightSlab` varchar(50) DEFAULT NULL,
  `cn_number` varchar(50) DEFAULT NULL,
  `shipment_type_id` int DEFAULT NULL,
  `ShipmentCategory` varchar(100) DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `ClientName` varchar(200) DEFAULT NULL,
  `Total_Amount` decimal(12,2) DEFAULT NULL,
  `Total_Weight` decimal(12,2) DEFAULT NULL,
  `RateID` int DEFAULT NULL,
  `OldRateID` int DEFAULT NULL,
  `ClientAcntOpen` datetime DEFAULT NULL,
  `ClientStatus` varchar(50) DEFAULT NULL,
  `CODE` varchar(10) DEFAULT NULL,
  `CodeType` int DEFAULT NULL,
  `RBIClinetID` int DEFAULT NULL,
  `Emp_No` varchar(50) DEFAULT NULL,
  `RBIExclude` tinyint DEFAULT NULL,
  `OldIncentive` decimal(12,2) DEFAULT NULL,
  `NewIncentive` decimal(12,2) DEFAULT NULL,
  `FinalIncentive` decimal(12,2) DEFAULT NULL,
  KEY `CN_Number` (`cn_number`),
  KEY `Emp_No` (`Emp_No`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `is_final_commission_process` */

DROP TABLE IF EXISTS `is_final_commission_process`;

CREATE TABLE `is_final_commission_process` (
  `id` int NOT NULL AUTO_INCREMENT,
  `city` varchar(20) NOT NULL,
  `month` tinyint NOT NULL,
  `year` smallint NOT NULL,
  `userId` varchar(50) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_fcp_period` (`city`,`month`,`year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `lcs_company` */

DROP TABLE IF EXISTS `lcs_company`;

CREATE TABLE `lcs_company` (
  `ID` varchar(3) NOT NULL,
  `name` varchar(60) NOT NULL,
  `address` varchar(60) DEFAULT NULL,
  `telephone` varchar(45) DEFAULT NULL,
  `fax` varchar(45) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  `url` varchar(45) DEFAULT NULL,
  `strno` varchar(20) DEFAULT NULL,
  `ntnno` varchar(20) DEFAULT NULL,
  `active` varchar(1) NOT NULL,
  `fiscalyear` varchar(9) NOT NULL,
  `date_start` date NOT NULL,
  `date_end` date DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `lcs_menu` */

DROP TABLE IF EXISTS `lcs_menu`;

CREATE TABLE `lcs_menu` (
  `MenuID` varchar(3) NOT NULL,
  `Description` varchar(45) NOT NULL,
  `url` varchar(60) NOT NULL,
  `active` char(1) NOT NULL,
  `sort` smallint NOT NULL,
  PRIMARY KEY (`MenuID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `lcs_roles_privileges` */

DROP TABLE IF EXISTS `lcs_roles_privileges`;

CREATE TABLE `lcs_roles_privileges` (
  `ID` varchar(6) NOT NULL,
  `RoleID` varchar(3) NOT NULL,
  `MenuID` varchar(3) NOT NULL,
  `SubMenuID` varchar(3) NOT NULL,
  `SubmenudetID` varchar(3) NOT NULL,
  `can_View` bit(1) NOT NULL,
  `can_Insert` bit(1) NOT NULL,
  `can_Update` bit(1) NOT NULL,
  `can_Delete` bit(1) NOT NULL,
  `is_Admin` bit(1) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `menu_submenu_idx` (`MenuID`,`SubMenuID`),
  KEY `role_idx` (`RoleID`),
  KEY `menuSubMenuDetail_idx` (`MenuID`,`SubMenuID`,`SubmenudetID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `lcs_submenu` */

DROP TABLE IF EXISTS `lcs_submenu`;

CREATE TABLE `lcs_submenu` (
  `MenuID` varchar(3) NOT NULL,
  `SubmenuID` varchar(3) NOT NULL,
  `Description` varchar(45) NOT NULL,
  `url` varchar(60) NOT NULL,
  `active` char(1) NOT NULL,
  `sort` smallint NOT NULL,
  PRIMARY KEY (`MenuID`,`SubmenuID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `lcs_submenu_det` */

DROP TABLE IF EXISTS `lcs_submenu_det`;

CREATE TABLE `lcs_submenu_det` (
  `MenuID` varchar(3) NOT NULL,
  `SubMenuID` varchar(3) NOT NULL,
  `SubMenuDetID` varchar(3) NOT NULL,
  `Description` varchar(45) NOT NULL,
  `url` varchar(100) NOT NULL,
  `active` varchar(1) NOT NULL,
  `sort` smallint NOT NULL,
  PRIMARY KEY (`MenuID`,`SubMenuID`,`SubMenuDetID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `lcs_user_location` */

DROP TABLE IF EXISTS `lcs_user_location`;

CREATE TABLE `lcs_user_location` (
  `userid` varchar(3) NOT NULL,
  `city_code` varchar(3) NOT NULL,
  PRIMARY KEY (`userid`,`city_code`),
  KEY `user_idx` (`userid`),
  KEY `loc_code_idx` (`city_code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `lcs_users` */

DROP TABLE IF EXISTS `lcs_users`;

CREATE TABLE `lcs_users` (
  `userID` varchar(3) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(100) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `job_desc` varchar(30) DEFAULT NULL,
  `signature` longblob,
  `photo` longblob,
  `active` varchar(1) NOT NULL,
  `createdby` varchar(3) NOT NULL,
  `createddate` datetime NOT NULL,
  `updatedby` varchar(3) NOT NULL,
  `updateddate` datetime NOT NULL,
  `Expiry_date` datetime DEFAULT NULL,
  `user_role` varchar(3) NOT NULL,
  `Loc_Code` varchar(3) NOT NULL,
  `amt_limit` int NOT NULL,
  PRIMARY KEY (`userID`),
  KEY `roleid_idx` (`user_role`),
  KEY `location_idx` (`Loc_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `lcs_users_roles` */

DROP TABLE IF EXISTS `lcs_users_roles`;

CREATE TABLE `lcs_users_roles` (
  `RoleID` varchar(3) NOT NULL,
  `Description` varchar(45) NOT NULL,
  `remarks` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`RoleID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `march_data_final` */

DROP TABLE IF EXISTS `march_data_final`;

CREATE TABLE `march_data_final` (
  `Emp_No` double DEFAULT NULL,
  `codetype` double DEFAULT NULL,
  `routecode` double DEFAULT NULL,
  `citycode` double DEFAULT NULL,
  `total_cn` bigint DEFAULT NULL,
  `total_distinct_cn` bigint DEFAULT NULL,
  `total_dv` bigint DEFAULT NULL,
  `achievement_percent` double DEFAULT NULL,
  `slab` text,
  `bonus` double DEFAULT NULL,
  `Year` bigint DEFAULT NULL,
  `Month` bigint DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `march_incentive_first_attempt_data_28march` */

DROP TABLE IF EXISTS `march_incentive_first_attempt_data_28march`;

CREATE TABLE `march_incentive_first_attempt_data_28march` (
  `arvl_dest` bigint DEFAULT NULL,
  `courier_id` bigint DEFAULT NULL,
  `arvl_dest.1` double DEFAULT NULL,
  `courier_id.1` double DEFAULT NULL,
  `total_ac_jul` double DEFAULT NULL,
  `total_assign_1st_jul` double DEFAULT NULL,
  `total_dv_jul` double DEFAULT NULL,
  `total_dv_1st_assign_jul` double DEFAULT NULL,
  `total_ac_aug` double DEFAULT NULL,
  `total_assign_1st_aug` double DEFAULT NULL,
  `total_dv_aug` double DEFAULT NULL,
  `total_dv_1st_assign_aug` double DEFAULT NULL,
  `total_ac_sep` double DEFAULT NULL,
  `total_assign_1st_sep` double DEFAULT NULL,
  `total_dv_sep` double DEFAULT NULL,
  `total_dv_1st_assign_sep` double DEFAULT NULL,
  `total_ac_oct` double DEFAULT NULL,
  `total_assign_1st_oct` double DEFAULT NULL,
  `total_dv_oct` double DEFAULT NULL,
  `total_dv_1st_assign_oct` double DEFAULT NULL,
  `total_ac_nov` double DEFAULT NULL,
  `total_assign_1st_nov` double DEFAULT NULL,
  `total_dv_nov` double DEFAULT NULL,
  `total_dv_1st_assign_nov` double DEFAULT NULL,
  `total_ac_dec` double DEFAULT NULL,
  `total_assign_1st_dec` double DEFAULT NULL,
  `total_dv_dec` double DEFAULT NULL,
  `total_dv_1st_assign_dec` double DEFAULT NULL,
  `total_ac_jan` double DEFAULT NULL,
  `total_assign_1st_jan` double DEFAULT NULL,
  `total_dv_jan` double DEFAULT NULL,
  `total_dv_1st_assign_jan` double DEFAULT NULL,
  `total_ac_feb` double DEFAULT NULL,
  `total_assign_1st_feb` double DEFAULT NULL,
  `total_dv_feb` double DEFAULT NULL,
  `total_dv_1st_assign_feb` double DEFAULT NULL,
  `numer` double DEFAULT NULL,
  `denom` double DEFAULT NULL,
  `target_derived_from` text,
  `is_eligible` text,
  `target` double DEFAULT NULL,
  `forced_target` double DEFAULT NULL,
  `total_MARCH` double DEFAULT NULL,
  `total_dv_MARCH` double DEFAULT NULL,
  `total_assign_1st_MARCH` double DEFAULT NULL,
  `total_dv_1st_assign_MARCH` double DEFAULT NULL,
  `achievement` double DEFAULT NULL,
  `x` text,
  `y` text,
  `Overall_Score` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `ole_bhund` */

DROP TABLE IF EXISTS `ole_bhund`;

CREATE TABLE `ole_bhund` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `GlLocationId` int DEFAULT NULL,
  `RateId` int DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1,
  `LocationName` varchar(250) CHARACTER SET utf8 DEFAULT NULL,
  `City` varchar(135) CHARACTER SET latin1 DEFAULT NULL,
  `Zone` varchar(45) CHARACTER SET latin1,
  `Commission_Type` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Ole_Generate` decimal(34,2) DEFAULT NULL,
  `Ole_Paid` decimal(30,2) DEFAULT NULL,
  `Total_Records` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `ole_bhund2` */

DROP TABLE IF EXISTS `ole_bhund2`;

CREATE TABLE `ole_bhund2` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `GlLocationId` int DEFAULT NULL,
  `RateId` int DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1,
  `LocationName` varchar(250) CHARACTER SET utf8 DEFAULT NULL,
  `City` varchar(135) CHARACTER SET latin1 DEFAULT NULL,
  `Zone` varchar(45) CHARACTER SET latin1,
  `Commission_Type` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Ole_Generate` decimal(34,2) DEFAULT NULL,
  `Ole_Paid` decimal(30,2) DEFAULT NULL,
  `Total_Records` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `ole_new_bhund` */

DROP TABLE IF EXISTS `ole_new_bhund`;

CREATE TABLE `ole_new_bhund` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `GlLocationId` int DEFAULT NULL,
  `RateId` int DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1,
  `LocationName` varchar(250) CHARACTER SET utf8 DEFAULT NULL,
  `City` varchar(135) CHARACTER SET latin1 DEFAULT NULL,
  `Zone` varchar(45) CHARACTER SET latin1,
  `Commission_Type` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `Ole_Generate` decimal(34,2) DEFAULT NULL,
  `Ole_Paid` decimal(8,2) DEFAULT '0.00',
  `Total_Records` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `ole_new_bhund_final` */

DROP TABLE IF EXISTS `ole_new_bhund_final`;

CREATE TABLE `ole_new_bhund_final` (
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `GlLocationId` int DEFAULT NULL,
  `RateId` int DEFAULT NULL,
  `CourierId` varchar(6) CHARACTER SET latin1 DEFAULT NULL,
  `Emp_No` varchar(14) CHARACTER SET latin1,
  `Ole_Generate` decimal(12,2) DEFAULT NULL,
  `Ole_Paid` decimal(8,2) DEFAULT '0.00',
  `LocationName` varchar(250) CHARACTER SET utf8 DEFAULT NULL,
  `City` varchar(135) CHARACTER SET latin1 DEFAULT NULL,
  `Zone` varchar(45) CHARACTER SET latin1,
  `Commission_Type` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `cnt` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `online_leave_request_mobile` */

DROP TABLE IF EXISTS `online_leave_request_mobile`;

CREATE TABLE `online_leave_request_mobile` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `SubmitByEmpNo` int DEFAULT NULL COMMENT 'Who Submit the leave.',
  `SubmitForEmpNo` int DEFAULT NULL COMMENT 'For whom submit the leave.',
  `LeaveTypeName` varchar(50) DEFAULT NULL,
  `LeaveTypeId` int DEFAULT NULL,
  `LeaveCategoryName` varchar(50) DEFAULT NULL,
  `LeaveCategoryId` int DEFAULT NULL,
  `LeaveFromDate` datetime DEFAULT NULL,
  `LeaveToDate` datetime DEFAULT NULL,
  `NoOfLeaveDays` int DEFAULT NULL,
  `LeaveReason` varchar(255) DEFAULT NULL,
  `LeaveApprovedBy` int DEFAULT NULL,
  `IsLeaveRead` bit(1) DEFAULT b'0',
  `IsSentNotification` bit(1) DEFAULT b'0',
  `LeaveStatusName` varchar(50) DEFAULT NULL,
  `LeaveStatusId` int DEFAULT NULL,
  `IsActive` bit(1) DEFAULT b'0',
  `IsDeleted` bit(1) DEFAULT b'0',
  `CreatedDate` datetime DEFAULT CURRENT_TIMESTAMP,
  `UpdatedDate` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `singleEntry` (`SubmitForEmpNo`,`LeaveFromDate`) COMMENT 'Composite key for emp number and date',
  KEY `KeySubmitBy` (`SubmitByEmpNo`),
  KEY `KeySubmitFor` (`SubmitForEmpNo`),
  KEY `KeyApprovedBy` (`LeaveApprovedBy`)
) ENGINE=InnoDB AUTO_INCREMENT=4810 DEFAULT CHARSET=latin1;

/*Table structure for table `pf_eligibility` */

DROP TABLE IF EXISTS `pf_eligibility`;

CREATE TABLE `pf_eligibility` (
  `employee_code` varchar(20) NOT NULL,
  `city_code` varchar(20) DEFAULT NULL,
  `is_pf_applicable` tinyint(1) DEFAULT NULL,
  `profit_indicator` tinyint(1) DEFAULT NULL,
  `from_date` date DEFAULT NULL,
  `to_date` date DEFAULT NULL,
  `CreatedBy` varchar(15) DEFAULT NULL,
  `Created_Date` date DEFAULT NULL,
  `UpdatedBy` varchar(15) DEFAULT NULL,
  `Updated_Date` date DEFAULT NULL,
  PRIMARY KEY (`employee_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `pf_ledger` */

DROP TABLE IF EXISTS `pf_ledger`;

CREATE TABLE `pf_ledger` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `employee_code` varchar(20) DEFAULT NULL,
  `city_code` varchar(20) DEFAULT NULL,
  `transaction_date` date DEFAULT NULL,
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `description` varchar(100) DEFAULT NULL,
  `gl_code` varchar(20) DEFAULT NULL,
  `profit_rate` decimal(5,2) DEFAULT NULL,
  `credit` decimal(10,2) DEFAULT NULL,
  `balance` decimal(10,2) DEFAULT NULL,
  `transaction_type_Id` int DEFAULT NULL,
  `CreatedBy` varchar(20) DEFAULT NULL,
  `Created_Date` date DEFAULT NULL,
  `UpdatedBy` varchar(20) DEFAULT NULL,
  `Updated_Date` date DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `rms_cod_booking_dropship_feb_2026` */

DROP TABLE IF EXISTS `rms_cod_booking_dropship_feb_2026`;

CREATE TABLE `rms_cod_booking_dropship_feb_2026` (
  `Billing_Type` varchar(10) DEFAULT NULL,
  `cn_number` varchar(60) NOT NULL DEFAULT '',
  `Station_id` varchar(5) DEFAULT NULL,
  `Station` varchar(50) DEFAULT NULL,
  `billing_date` date DEFAULT NULL,
  `no_of_peices` int DEFAULT NULL,
  `weight` double DEFAULT NULL,
  `Weight_KG` double DEFAULT NULL,
  `Weight_Type` varchar(7) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Weight_Bucket` varchar(13) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `shipment_id` bigint DEFAULT NULL,
  `shipment_type` varchar(45) DEFAULT NULL,
  `dest_City_id` varchar(5) DEFAULT NULL,
  `Overnight_Zone` varchar(45) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `Destination` varchar(50) DEFAULT NULL,
  `Dest_P` varchar(1) DEFAULT NULL,
  `vendor_id` int unsigned DEFAULT '0',
  `vendor_name` varchar(150) DEFAULT NULL,
  `Leopard_id` varchar(5) DEFAULT NULL,
  `Leopard_Name` varchar(50) DEFAULT NULL,
  `express_id` varchar(60) DEFAULT NULL,
  `express_name` varchar(150) DEFAULT NULL,
  `remarks` varchar(200) DEFAULT NULL,
  `client_id` varchar(6) DEFAULT NULL,
  `company_id` varchar(30) DEFAULT NULL,
  `activity_date` date DEFAULT NULL,
  `rate` decimal(18,2) DEFAULT NULL,
  `dec_value` double NOT NULL DEFAULT '0',
  `Insurance_Rate` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `Insurance_Premium_Amt` double NOT NULL DEFAULT '0',
  `Gross_Amount` double DEFAULT NULL,
  `STATUS` varchar(2) DEFAULT NULL,
  `Criteria` varchar(12) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `Commission_Rate` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `BaseCommission` double DEFAULT NULL,
  `MTDWeight_Bucket` varchar(13) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `MTDCommission` int NOT NULL DEFAULT '0',
  `InsuranceCommission` double DEFAULT NULL,
  `VASCommission_Rate` int NOT NULL DEFAULT '0',
  `VASAmount` decimal(32,0) DEFAULT NULL,
  `VASShipment` bigint DEFAULT NULL,
  `VASCommission` bigint DEFAULT NULL,
  `mtd_Amount` double DEFAULT NULL,
  `TotalCommission` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `shipment_codes` */

DROP TABLE IF EXISTS `shipment_codes`;

CREATE TABLE `shipment_codes` (
  `ShipmentTypeId` int NOT NULL,
  `ShipmentType` varchar(45) DEFAULT NULL,
  `code` varchar(3) NOT NULL,
  `IsActive` bit(1) DEFAULT b'1',
  `Product` varchar(50) DEFAULT NULL,
  `ProductId` int DEFAULT NULL,
  PRIMARY KEY (`ShipmentTypeId`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `takenleaves` */

DROP TABLE IF EXISTS `takenleaves`;

CREATE TABLE `takenleaves` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Year` int NOT NULL,
  `Emp_no` varchar(50) NOT NULL,
  `LeaveDate` date NOT NULL,
  `RequestDate` datetime DEFAULT NULL,
  `IsApproved` tinyint NOT NULL DEFAULT '1',
  `IsDeducted` tinyint NOT NULL DEFAULT '1',
  `IsTaken` tinyint NOT NULL DEFAULT '1',
  `Comments` varchar(500) DEFAULT NULL,
  `CreatedBy` varchar(50) DEFAULT NULL,
  `UpdatedBy` varchar(50) DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `idx_taken_emp_year` (`Emp_no`,`Year`),
  KEY `idx_taken_date` (`LeaveDate`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `temp2` */

DROP TABLE IF EXISTS `temp2`;

CREATE TABLE `temp2` (
  `cn_number` varchar(15) NOT NULL,
  `Station_id` varchar(5) NOT NULL DEFAULT '',
  `billing_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `no_of_peices` int NOT NULL,
  `weight` decimal(10,2) NOT NULL,
  `rate` decimal(10,2) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `Shipment_id` varchar(2) NOT NULL,
  `Shipment` varchar(3) NOT NULL,
  `dest_City_id` varchar(5) NOT NULL,
  `Overnight_Zone` varchar(1) DEFAULT NULL,
  `Overland_Zone` varchar(1) DEFAULT NULL,
  `cour_id` varchar(5) NOT NULL,
  `CreatedDate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `temp_cn` */

DROP TABLE IF EXISTS `temp_cn`;

CREATE TABLE `temp_cn` (
  `cn` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `temp_rbi` */

DROP TABLE IF EXISTS `temp_rbi`;

CREATE TABLE `temp_rbi` (
  `EmpNo` varchar(14) DEFAULT NULL,
  `RBIAmt` decimal(10,2) DEFAULT '0.00',
  `Comments` varchar(150) DEFAULT NULL,
  `Month` int DEFAULT NULL,
  `Year` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `tempemp` */

DROP TABLE IF EXISTS `tempemp`;

CREATE TABLE `tempemp` (
  `Emp_No` varchar(14) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `tempempfinallist` */

DROP TABLE IF EXISTS `tempempfinallist`;

CREATE TABLE `tempempfinallist` (
  `EmpNo` varchar(10) DEFAULT NULL,
  `OldShift` varchar(20) DEFAULT NULL,
  `NewShift` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `tempsalarydata` */

DROP TABLE IF EXISTS `tempsalarydata`;

CREATE TABLE `tempsalarydata` (
  `Emp_No` varchar(14) DEFAULT NULL,
  `FixGross` decimal(10,2) DEFAULT NULL,
  `Basic` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `thirdparty` */

DROP TABLE IF EXISTS `thirdparty`;

CREATE TABLE `thirdparty` (
  `TPId` int NOT NULL AUTO_INCREMENT,
  `TPName` varchar(150) DEFAULT NULL,
  `NIC` int DEFAULT NULL,
  `Email` varchar(50) DEFAULT NULL,
  `Cell` int DEFAULT NULL,
  `IsDeleted` bit(1) DEFAULT b'0',
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  `UpdatedBy` int DEFAULT NULL,
  `UpdatedDate` datetime DEFAULT NULL,
  `SOrderBy` int DEFAULT NULL,
  PRIMARY KEY (`TPId`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Table structure for table `totalleaves` */

DROP TABLE IF EXISTS `totalleaves`;

CREATE TABLE `totalleaves` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Year` int NOT NULL,
  `Emp_No` varchar(50) NOT NULL,
  `RemainingLeaves` int NOT NULL DEFAULT '0',
  `DeductedLeaves` int NOT NULL DEFAULT '0',
  `IsActive` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `uq_total_emp_year` (`Emp_No`,`Year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `transaction_type` */

DROP TABLE IF EXISTS `transaction_type`;

CREATE TABLE `transaction_type` (
  `transaction_type_Id` int NOT NULL,
  `transaction_type` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`transaction_type_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `upfront_to_be_remove` */

DROP TABLE IF EXISTS `upfront_to_be_remove`;

CREATE TABLE `upfront_to_be_remove` (
  `CN_NUMBER` varchar(15) NOT NULL,
  `ARVL_DEST` varchar(5) NOT NULL,
  `City` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `COURIER_ID` varchar(5) DEFAULT NULL,
  `Cour_Name` varchar(35) DEFAULT NULL,
  `DELIVERY_DATE` date DEFAULT NULL,
  `DELIVERY_TIME` varchar(10) DEFAULT NULL,
  `RECEIVER_NAME` varchar(50) DEFAULT NULL,
  `REASON` varchar(50) DEFAULT NULL,
  `STATUS` varchar(15) NOT NULL,
  `BH_REMARKS` varchar(10) DEFAULT NULL,
  `Cod_Amount` varchar(10) DEFAULT NULL,
  `Upfront_Amount` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `ustar_cloud_attendance` */

DROP TABLE IF EXISTS `ustar_cloud_attendance`;

CREATE TABLE `ustar_cloud_attendance` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `personId` varchar(14) DEFAULT NULL,
  `personNo` varchar(14) DEFAULT NULL,
  `name` varchar(250) DEFAULT NULL,
  `depNames` varchar(250) DEFAULT NULL,
  `roleNames` varchar(250) DEFAULT NULL,
  `atDate` date DEFAULT NULL,
  `timeIntervalName` varchar(100) DEFAULT NULL,
  `planSignInDatetime` datetime DEFAULT NULL,
  `planSignOutDatetime` datetime DEFAULT NULL,
  `planTimeIntervalSecond` bigint DEFAULT NULL,
  `realSignInTime` datetime DEFAULT NULL,
  `signInStatus` int DEFAULT NULL,
  `realSignOutTime` datetime DEFAULT NULL,
  `signOutStatus` int DEFAULT NULL,
  `realWorkTimeSecond` bigint DEFAULT NULL,
  `normalWorkSecond` bigint DEFAULT NULL,
  `realLateSecond` bigint DEFAULT NULL,
  `realLeaveEarlySecond` bigint DEFAULT NULL,
  `realAbsenteeismSecond` bigint DEFAULT NULL,
  `workDayOverWorkSecond` bigint DEFAULT NULL,
  `restDayOverWorkSecond` bigint DEFAULT NULL,
  `holidayOverWorkSecond` bigint DEFAULT NULL,
  `dateType` int DEFAULT NULL,
  `signInStart` datetime DEFAULT NULL,
  `signInEnd` datetime DEFAULT NULL,
  `SyncDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `UpdateDate` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY `ID` (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Table structure for table `weightdelivery` */

DROP TABLE IF EXISTS `weightdelivery`;

CREATE TABLE `weightdelivery` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `delivery_date` date DEFAULT NULL,
  `COURIER_ID` varchar(6) DEFAULT NULL,
  `Cour_Name` varchar(100) DEFAULT NULL,
  `ARVL_DEST` varchar(6) DEFAULT NULL,
  `CITY_NAME` varchar(50) DEFAULT NULL,
  `MonthYear` varchar(25) DEFAULT NULL,
  `Delivery_Type` varchar(50) DEFAULT NULL,
  `Shipment_0_to_500_gm` int DEFAULT NULL,
  `Shipment_500to1Kg` int DEFAULT NULL,
  `Shipment_1to2kg` int DEFAULT NULL,
  `Shipment_2to3kg` int DEFAULT NULL,
  `Shipment_3to10kg` int DEFAULT NULL,
  `Shipment_Above10kg` int DEFAULT NULL,
  `Weight_0_to_500_gm` decimal(10,0) DEFAULT NULL,
  `Weight_500to1Kg` decimal(10,0) DEFAULT NULL,
  `Weight_1to2kg` decimal(10,0) DEFAULT NULL,
  `Weight_2to3kg` decimal(10,0) DEFAULT NULL,
  `Weight_3to10kg` decimal(10,0) DEFAULT NULL,
  `Weight_Above10kg` decimal(10,0) DEFAULT NULL,
  `CreatedBy` int DEFAULT NULL,
  `CreatedDate` datetime DEFAULT NULL,
  PRIMARY KEY (`ID`),
  KEY `index_1` (`COURIER_ID`),
  KEY `index_2` (`delivery_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1376044 DEFAULT CHARSET=latin1;

/* Trigger structure for table `hr_advance_salary` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_advance_salary_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_advance_salary_insert` AFTER INSERT ON `hr_advance_salary` FOR EACH ROW BEGIN
	INSERT INTO `audit_trail_hr_advance_salary` (`Code_new`,`emp_no_new`,`Year_new`,`Month_new`,`Amount_new`,`status_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,`approvedby_new`,`approveddate_new`,`lPrintDate_new`,`updated_dates`,`entrytype`) VALUES (NEW.Code,NEW.emp_no,NEW.Year,NEW.Month,NEW.Amount,NEW.status,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,NEW.approvedby,NEW.approveddate,NEW.lPrintDate,NOW(),'Inserted');
    END */$$


DELIMITER ;

/* Trigger structure for table `hr_advance_salary` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_advance_salary_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_advance_salary_update` BEFORE UPDATE ON `hr_advance_salary` FOR EACH ROW BEGIN
	INSERT INTO `audit_trail_hr_advance_salary` (`Code`,`emp_no`,`Year`,`Month`,`Amount`,`status`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,`approvedby`,`approveddate`,`lPrintDate`,`Code_new`,`emp_no_new`,`Year_new`,`Month_new`,`Amount_new`,`status_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,`approvedby_new`,`approveddate_new`,`lPrintDate_new`,`updated_dates`,`entrytype`) VALUES (OLD.Code,OLD.emp_no,OLD.Year,OLD.Month,OLD.Amount,OLD.status,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,OLD.approvedby,OLD.approveddate,OLD.lPrintDate,NEW.Code,NEW.emp_no,NEW.Year,NEW.Month,NEW.Amount,NEW.status,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,NEW.approvedby,NEW.approveddate,NEW.lPrintDate,NOW(),'Updated');
    END */$$


DELIMITER ;

/* Trigger structure for table `hr_advance_salary` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_advance_salary_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_advance_salary_delete` BEFORE DELETE ON `hr_advance_salary` FOR EACH ROW BEGIN
    	INSERT INTO `audit_trail_hr_advance_salary` (`Code`,`emp_no`,`Year`,`Month`,`Amount`,`status`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,`approvedby`,`approveddate`,`lPrintDate`,`updated_dates`,`entrytype`) VALUES (OLD.Code,OLD.emp_no,OLD.Year,OLD.Month,OLD.Amount,OLD.status,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,OLD.approvedby,OLD.approveddate,OLD.lPrintDate,NOW(),'Deleted');
    END */$$


DELIMITER ;

/* Trigger structure for table `hr_codcommission` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_codcommission_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_codcommission_insert` AFTER INSERT ON `hr_codcommission` FOR EACH ROW BEGIN
    INSERT INTO `audit_trail_hr_codcommission` (`year_new`,`month_new`,`Cour_id_new`,`City_new`,`Commission_new`,`CreatedDate_new`,`updated_dates`,`entrytype`) VALUES (NEW.year,NEW.month,NEW.Cour_id,NEW.City,NEW.Commission,NEW.CreatedDate,NOW(),'Inserted');
    END */$$


DELIMITER ;

/* Trigger structure for table `hr_codcommission` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_codcommission_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_codcommission_update` BEFORE UPDATE ON `hr_codcommission` FOR EACH ROW BEGIN
INSERT INTO `audit_trail_hr_codcommission` (`year`,`month`,`Cour_id`,`City`,`Commission`,`CreatedDate`,`year_new`,`month_new`,`Cour_id_new`,`City_new`,`Commission_new`,`CreatedDate_new`,`updated_dates`,`entrytype`) VALUES (OLD.year,OLD.month,OLD.Cour_id,OLD.City,OLD.Commission,OLD.CreatedDate,NEW.year,NEW.month,NEW.Cour_id,NEW.City,NEW.Commission,NEW.CreatedDate,NOW(),'Updated');
    END */$$


DELIMITER ;

/* Trigger structure for table `hr_codcommission` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_codcommission_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_codcommission_delete` BEFORE DELETE ON `hr_codcommission` FOR EACH ROW BEGIN
INSERT INTO `audit_trail_hr_codcommission` (`year`,`month`,`Cour_id`,`City`,`Commission`,`CreatedDate`,`updated_dates`,`entrytype`) VALUES (OLD.year,OLD.month,OLD.Cour_id,OLD.City,OLD.Commission,OLD.CreatedDate,NOW(),'Deleted');
    END */$$


DELIMITER ;

/* Trigger structure for table `hr_commissionprocess_old` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_commissionprocess_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_commissionprocess_insert` AFTER INSERT ON `hr_commissionprocess_old` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_commissionprocess` (`Year_new`,`Month_new`,`citycode_new`,`Cour_id_new`,`emp_no_new`,`DOM_CREDIT_new`,`LOCAL_CREDIT_new`,`LOCAL_DLD_new`,`PMCL_new`,`INTL_CREDIT_new`,`Porter_new`,`COD_new`,`OVERNIGHT_new`,`YB1KG_new`,`YB2KG_new`,`YB5KG_new`,`YB10KG_new`,`YB25KG_new`,`FLAYER_new`,`DETAIN_new`,`OVERLAND_new`,`PREPAID_new`,`LOVELINE_new`,`INTL_CASH_new`,`CreatedDate_new`,`updated_dates`,`entrytype`) VALUES
(NEW.Year,NEW.Month,NEW.citycode,NEW.Cour_id,NEW.emp_no,NEW.DOM_CREDIT,NEW.LOCAL_CREDIT,NEW.LOCAL_DLD,NEW.PMCL,NEW.INTL_CREDIT,NEW.Porter,NEW.COD,NEW.OVERNIGHT,NEW.YB1KG,NEW.YB2KG,NEW.YB5KG,NEW.YB10KG,NEW.YB25KG,NEW.FLAYER,NEW.DETAIN,NEW.OVERLAND,NEW.PREPAID,NEW.LOVELINE,NEW.INTL_CASH,NEW.CreatedDate
,NOW(),'Inserted');

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_commissionprocess_old` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_commissionprocess_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_commissionprocess_update` BEFORE UPDATE ON `hr_commissionprocess_old` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_commissionprocess` (`Year`,`Month`,`citycode`,`Cour_id`,`emp_no`,`DOM_CREDIT`,`LOCAL_CREDIT`,`LOCAL_DLD`,`PMCL`,`INTL_CREDIT`,`Porter`,`COD`,`OVERNIGHT`,`YB1KG`,`YB2KG`,`YB5KG`,`YB10KG`,`YB25KG`,`FLAYER`,`DETAIN`,`OVERLAND`,`PREPAID`,`LOVELINE`,`INTL_CASH`,`CreatedDate`,`Year_new`,`Month_new`,`citycode_new`,`Cour_id_new`,`emp_no_new`,`DOM_CREDIT_new`,`LOCAL_CREDIT_new`,`LOCAL_DLD_new`,`PMCL_new`,`INTL_CREDIT_new`,`Porter_new`,`COD_new`,`OVERNIGHT_new`,`YB1KG_new`,`YB2KG_new`,`YB5KG_new`,`YB10KG_new`,`YB25KG_new`,`FLAYER_new`,`DETAIN_new`,`OVERLAND_new`,`PREPAID_new`,`LOVELINE_new`,`INTL_CASH_new`,`CreatedDate_new`,`updated_dates`,`entrytype`) VALUES
(OLD.Year,OLD.Month,OLD.citycode,OLD.Cour_id,OLD.emp_no,OLD.DOM_CREDIT,OLD.LOCAL_CREDIT,OLD.LOCAL_DLD,OLD.PMCL,OLD.INTL_CREDIT,OLD.Porter,OLD.COD,OLD.OVERNIGHT,OLD.YB1KG,OLD.YB2KG,OLD.YB5KG,OLD.YB10KG,OLD.YB25KG,OLD.FLAYER,OLD.DETAIN,OLD.OVERLAND,OLD.PREPAID,OLD.LOVELINE,OLD.INTL_CASH,OLD.CreatedDate,
NEW.Year,NEW.Month,NEW.citycode,NEW.Cour_id,NEW.emp_no,NEW.DOM_CREDIT,NEW.LOCAL_CREDIT,NEW.LOCAL_DLD,NEW.PMCL,NEW.INTL_CREDIT,NEW.Porter,NEW.COD,NEW.OVERNIGHT,NEW.YB1KG,NEW.YB2KG,NEW.YB5KG,NEW.YB10KG,NEW.YB25KG,NEW.FLAYER,NEW.DETAIN,NEW.OVERLAND,NEW.PREPAID,NEW.LOVELINE,NEW.INTL_CASH,NEW.CreatedDate
,NOW(),'Updated');

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_commissionprocess_old` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_commissionprocess_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_commissionprocess_delete` BEFORE DELETE ON `hr_commissionprocess_old` FOR EACH ROW BEGIN


INSERT INTO `audit_trail_hr_commissionprocess` (`Year`,`Month`,`citycode`,`Cour_id`,`emp_no`,`DOM_CREDIT`,`LOCAL_CREDIT`,`LOCAL_DLD`,`PMCL`,`INTL_CREDIT`,`Porter`,`COD`,`OVERNIGHT`,`YB1KG`,`YB2KG`,`YB5KG`,`YB10KG`,`YB25KG`,`FLAYER`,`DETAIN`,`OVERLAND`,`PREPAID`,`LOVELINE`,`INTL_CASH`,`CreatedDate`,`updated_dates`,`entrytype`) VALUES
(OLD.Year,OLD.Month,OLD.citycode,OLD.Cour_id,OLD.emp_no,OLD.DOM_CREDIT,OLD.LOCAL_CREDIT,OLD.LOCAL_DLD,OLD.PMCL,OLD.INTL_CREDIT,OLD.Porter,OLD.COD,OLD.OVERNIGHT,OLD.YB1KG,OLD.YB2KG,OLD.YB5KG,OLD.YB10KG,OLD.YB25KG,OLD.FLAYER,OLD.DETAIN,OLD.OVERLAND,OLD.PREPAID,OLD.LOVELINE,OLD.INTL_CASH,OLD.CreatedDate
,NOW(),'Deleted');

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employee_extras_fixed` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employee_extras_fixed_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employee_extras_fixed_insert` AFTER INSERT ON `hr_employee_extras_fixed` FOR EACH ROW BEGIN

    INSERT INTO `audit_trail_hr_employee_extras_fixed` (`Code_new`,`Emp_no_new`,`FromDate_new`,`ToDate_new`,`Amount_new`,`Comments_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,`updated_dates`,`entrytype`) VALUES (NEW.Code,NEW.Emp_no,NEW.FromDate,NEW.ToDate,NEW.Amount,NEW.Comments,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,NOW(),'Inserted');

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employee_extras_fixed` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employee_extras_fixed_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employee_extras_fixed_update` BEFORE UPDATE ON `hr_employee_extras_fixed` FOR EACH ROW BEGIN

INSERT INTO `lcs_hr`.`audit_trail_hr_employee_extras_fixed` (
  `Code`,`Emp_no`,`FromDate`,`ToDate`,`Amount`,`Comments`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,
  `Code_new`,`Emp_no_new`,`FromDate_new`,`ToDate_new`,`Amount_new`,`Comments_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,
  `updated_dates`,`entrytype`
) VALUES (OLD.Code,OLD.Emp_no,OLD.FromDate,OLD.ToDate,OLD.Amount,OLD.Comments,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date
,NEW.Code,NEW.Emp_no,NEW.FromDate,NEW.ToDate,NEW.Amount,NEW.Comments,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date
,NOW(),'Updated'
);



    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employee_extras_fixed` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employee_extras_fixed_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employee_extras_fixed_delete` BEFORE DELETE ON `hr_employee_extras_fixed` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_employee_extras_fixed` (
  `Code`,`Emp_no`,`FromDate`,`ToDate`,`Amount`,`Comments`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,
  `updated_dates`,`entrytype`
) VALUES (OLD.Code,OLD.Emp_no,OLD.FromDate,OLD.ToDate,OLD.Amount,OLD.Comments,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,NOW(),'Deleted'
);

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeeextras` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeeextras_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeeextras_insert` AFTER INSERT ON `hr_employeeextras` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_employeeextras` (`Code_new`,`emp_no_new`,`Year_new`,`Month_new`,`Extra_type_new`,`Value_new`,`Comments_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_by_new`,
  `updated_dates`,`entrytype`
)
VALUES
(NEW.Code,NEW.emp_no,NEW.Year,NEW.Month,NEW.Extra_type,NEW.Value,NEW.Comments,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_by,
 NOW(),'Inserted'
);

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeeextras` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeeextras_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeeextras_update` BEFORE UPDATE ON `hr_employeeextras` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_employeeextras` (`Code`,`emp_no`,`Year`,`Month`,`Extra_type`,`Value`,`Comments`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_by`,
  `Code_new`,`emp_no_new`,`Year_new`,`Month_new`,`Extra_type_new`,`Value_new`,`Comments_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_by_new`,
  `updated_dates`,`entrytype`
)
VALUES
(OLD.Code,OLD.emp_no,OLD.Year,OLD.Month,OLD.Extra_type,OLD.Value,OLD.Comments,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_by,
 NEW.Code,NEW.emp_no,NEW.Year,NEW.Month,NEW.Extra_type,NEW.Value,NEW.Comments,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_by,
 NOW(),'Updated'
);



    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeeextras` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeeextras_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeeextras_delete` BEFORE DELETE ON `hr_employeeextras` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_employeeextras` (`Code`,`emp_no`,`Year`,`Month`,`Extra_type`,`Value`,`Comments`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_by`,
  `updated_dates`,`entrytype`
)
VALUES
(OLD.Code,OLD.emp_no,OLD.Year,OLD.Month,OLD.Extra_type,OLD.Value,OLD.Comments,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_by,
 NOW(),'Deleted'
);

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeefueldetails` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeefueldetails_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeefueldetails_insert` AFTER INSERT ON `hr_employeefueldetails` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_employeefueldetails` (
  `Code_new`,`Fcode_new`,`Emp_No_new`,`Fuel_Pday_new`,`Fuel_Mode_new`,`FromDate_new`,`ToDate_new`,`Comments_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,
  `updated_dates`,`entrytype`
)
VALUES
(  NEW.Code,NEW.Fcode,NEW.Emp_No,NEW.Fuel_Pday,NEW.Fuel_Mode,NEW.FromDate,NEW.ToDate,NEW.Comments,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,
   NOW(),'Inserted'
);



    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeefueldetails` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeefueldetails_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeefueldetails_update` BEFORE UPDATE ON `hr_employeefueldetails` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_employeefueldetails` (
  `Code`,`Fcode`,`Emp_No`,`Fuel_Pday`,`Fuel_Mode`,`FromDate`,`ToDate`,`Comments`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,
  `Code_new`,`Fcode_new`,`Emp_No_new`,`Fuel_Pday_new`,`Fuel_Mode_new`,`FromDate_new`,`ToDate_new`,`Comments_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,
  `updated_dates`,`entrytype`
)
VALUES
(  OLD.Code,OLD.Fcode,OLD.Emp_No,OLD.Fuel_Pday,OLD.Fuel_Mode,OLD.FromDate,OLD.ToDate,OLD.Comments,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,
   NEW.Code,NEW.Fcode,NEW.Emp_No,NEW.Fuel_Pday,NEW.Fuel_Mode,NEW.FromDate,NEW.ToDate,NEW.Comments,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,
   NOW(),'Updated'
);



    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeefueldetails` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeefueldetails_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeefueldetails_delete` BEFORE DELETE ON `hr_employeefueldetails` FOR EACH ROW BEGIN


INSERT INTO `audit_trail_hr_employeefueldetails` (
  `Code`,`Fcode`,`Emp_No`,`Fuel_Pday`,`Fuel_Mode`,`FromDate`,`ToDate`,`Comments`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,
  `updated_dates`,`entrytype`
)
VALUES
(  OLD.Code,OLD.Fcode,OLD.Emp_No,OLD.Fuel_Pday,OLD.Fuel_Mode,OLD.FromDate,OLD.ToDate,OLD.Comments,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,
   NOW(),'Deleted'
);


    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeeloandeduction` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeeloandeduction_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeeloandeduction_update` BEFORE UPDATE ON `hr_employeeloandeduction` FOR EACH ROW BEGIN


INSERT INTO `audit_trail_hr_employeeloandeduction` (
  `LDed_No`,`LD_No`,`Emp_No`,`LoanCode`,`DeductionDate`,`DeductionAmount`,`Balance`,`Comments`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,
  `LDed_No_new`,`LD_No_new`,`Emp_No_new`,`LoanCode_new`,`DeductionDate_new`,`DeductionAmount_new`,`Balance_new`,`Comments_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,
  `updated_dates`,`entrytype`
) VALUES (
   OLD.LDed_No,OLD.LD_No,OLD.Emp_No,OLD.LoanCode,OLD.DeductionDate,OLD.DeductionAmount,OLD.Balance,OLD.Comments,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,
   NEW.LDed_No,NEW.LD_No,NEW.Emp_No,NEW.LoanCode,NEW.DeductionDate,NEW.DeductionAmount,NEW.Balance,NEW.Comments,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,
   NOW(),'Updated'
);

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeeloandisbursed` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeeloandisbursed_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeeloandisbursed_insert` AFTER INSERT ON `hr_employeeloandisbursed` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_employeeloandisbursed` (
  `LD_No_new`,`LR_No_new`,`Emp_No_new`,`LoanCode_new`,`DisbursedDate_new`,`Reason_new`,`DisbursedAmount_new`,`DeductionInstallments_new`,`DeductionStartDate_new`,`AppAuth_PersonName_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,
  `updated_dates`,`entrytype`
)
VALUES
  (NEW.LD_No,NEW.LR_No,NEW.Emp_No,NEW.LoanCode,NEW.DisbursedDate,NEW.Reason,NEW.DisbursedAmount,NEW.DeductionInstallments,NEW.DeductionStartDate,NEW.AppAuth_PersonName,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,
 NOW(),'Inserted'
);

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeeloandisbursed` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeeloandisbursed_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeeloandisbursed_update` BEFORE UPDATE ON `hr_employeeloandisbursed` FOR EACH ROW BEGIN


INSERT INTO `audit_trail_hr_employeeloandisbursed` (
  `LD_No`,`LR_No`,`Emp_No`,`LoanCode`,`DisbursedDate`,`Reason`,`DisbursedAmount`,`DeductionInstallments`,`DeductionStartDate`,`AppAuth_PersonName`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,
  `LD_No_new`,`LR_No_new`,`Emp_No_new`,`LoanCode_new`,`DisbursedDate_new`,`Reason_new`,`DisbursedAmount_new`,`DeductionInstallments_new`,`DeductionStartDate_new`,`AppAuth_PersonName_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,
  `updated_dates`,`entrytype`
)
VALUES
  (OLD.LD_No,OLD.LR_No,OLD.Emp_No,OLD.LoanCode,OLD.DisbursedDate,OLD.Reason,OLD.DisbursedAmount,OLD.DeductionInstallments,OLD.DeductionStartDate,OLD.AppAuth_PersonName,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,
   NEW.LD_No,NEW.LR_No,NEW.Emp_No,NEW.LoanCode,NEW.DisbursedDate,NEW.Reason,NEW.DisbursedAmount,NEW.DeductionInstallments,NEW.DeductionStartDate,NEW.AppAuth_PersonName,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,
   NOW(),'Updated'
  );

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeeloanrequest` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeeloanrequest_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeeloanrequest_insert` AFTER INSERT ON `hr_employeeloanrequest` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_employeeloanrequest` (
`LR_No_new`,`Emp_No_new`,`LoanCode_new`,`RequestDate_new`,`Reason_new`,`RequestAmount_new`,`RequestInstallments_new`,`AppAuth_PersonName_new`,`Status_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,
  `updated_dates`,`entrytype`
)
VALUES
(NEW.LR_No,NEW.Emp_No,NEW.LoanCode,NEW.RequestDate,NEW.Reason,NEW.RequestAmount,NEW.RequestInstallments,NEW.AppAuth_PersonName,NEW.Status,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,
NOW(),'Inserted'
);

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeeloanrequest` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_employeeloanrequest_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_employeeloanrequest_update` BEFORE UPDATE ON `hr_employeeloanrequest` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_employeeloanrequest` (
  `LR_No`,`Emp_No`,`LoanCode`,`RequestDate`,`Reason`,`RequestAmount`,`RequestInstallments`,`AppAuth_PersonName`,`Status`,`CreatedBy`,`Created_Date`,`UpdatedBy`,
  `Updated_Date`,`LR_No_new`,`Emp_No_new`,`LoanCode_new`,`RequestDate_new`,`Reason_new`,`RequestAmount_new`,`RequestInstallments_new`,`AppAuth_PersonName_new`,`Status_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,
  `updated_dates`,`entrytype`
)
VALUES
(OLD.LR_No,OLD.Emp_No,OLD.LoanCode,OLD.RequestDate,OLD.Reason,OLD.RequestAmount,OLD.RequestInstallments,OLD.AppAuth_PersonName,OLD.Status,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,
NEW.LR_No,NEW.Emp_No,NEW.LoanCode,NEW.RequestDate,NEW.Reason,NEW.RequestAmount,NEW.RequestInstallments,NEW.AppAuth_PersonName,NEW.Status,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,
NOW(),'Updated'
);

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeepersonaldetail` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `AddLmsRoleByDefault` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `AddLmsRoleByDefault` AFTER INSERT ON `hr_employeepersonaldetail` FOR EACH ROW BEGIN
    INSERT INTO hum_leopards.`user_role_mapping` (EmpNo, RoleId, IsActive, CreationDate) 
    VALUES (NEW.EMP_NO, 22, 1, NOW());
END */$$


DELIMITER ;

/* Trigger structure for table `hr_employeepersonaldetail` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `AddVoiceOfEmpRoleByDefault` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `AddVoiceOfEmpRoleByDefault` AFTER INSERT ON `hr_employeepersonaldetail` FOR EACH ROW BEGIN
    INSERT INTO hum_leopards.`user_role_mapping` (EmpNo, RoleId, IsActive, CreationDate) 
    VALUES (NEW.EMP_NO, 30, 1, NOW());    
END */$$


DELIMITER ;

/* Trigger structure for table `hr_penalty_fine` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_penalty_fine_insert` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_penalty_fine_insert` AFTER INSERT ON `hr_penalty_fine` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_penalty_fine` (
  `ID_new`,`code_new`,`city_id_new`,`flag_new`,`Type_new`,`FineDate_new`,`Remarks_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,`amount_new`,
  `updated_dates`,`entrytype`
)
VALUES
  (NEW.ID,NEW.code,NEW.city_id,NEW.flag,NEW.Type,NEW.FineDate,NEW.Remarks,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,NEW.amount,
NOW(),'Inserted'
);

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_penalty_fine` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_penalty_fine_update` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_penalty_fine_update` BEFORE UPDATE ON `hr_penalty_fine` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_penalty_fine` (
  `ID`,`code`,`city_id`,`flag`,`Type`,`FineDate`,`Remarks`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,`amount`,
  `ID_new`,`code_new`,`city_id_new`,`flag_new`,`Type_new`,`FineDate_new`,`Remarks_new`,`CreatedBy_new`,`Created_Date_new`,`UpdatedBy_new`,`Updated_Date_new`,`amount_new`,
  `updated_dates`,`entrytype`
)
VALUES
  (OLD.ID,OLD.code,OLD.city_id,OLD.flag,OLD.Type,OLD.FineDate,OLD.Remarks,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,OLD.amount,
   NEW.ID,NEW.code,NEW.city_id,NEW.flag,NEW.Type,NEW.FineDate,NEW.Remarks,NEW.CreatedBy,NEW.Created_Date,NEW.UpdatedBy,NEW.Updated_Date,NEW.amount,
NOW(),'Updated'
);

    END */$$


DELIMITER ;

/* Trigger structure for table `hr_penalty_fine` */

DELIMITER $$

/*!50003 DROP TRIGGER*//*!50032 IF EXISTS */ /*!50003 `audit_trail_hr_penalty_fine_delete` */$$

/*!50003 CREATE */ /*!50017 DEFINER = 'root'@'%' */ /*!50003 TRIGGER `audit_trail_hr_penalty_fine_delete` BEFORE DELETE ON `hr_penalty_fine` FOR EACH ROW BEGIN

INSERT INTO `audit_trail_hr_penalty_fine` (
  `ID`,`code`,`city_id`,`flag`,`Type`,`FineDate`,`Remarks`,`CreatedBy`,`Created_Date`,`UpdatedBy`,`Updated_Date`,`amount`,
  `updated_dates`,`entrytype`
)
VALUES
  (OLD.ID,OLD.code,OLD.city_id,OLD.flag,OLD.Type,OLD.FineDate,OLD.Remarks,OLD.CreatedBy,OLD.Created_Date,OLD.UpdatedBy,OLD.Updated_Date,OLD.amount,
   NOW(),'Deleted'
);

    END */$$


DELIMITER ;

/* Function  structure for function  `CalculateCommission` */

/*!50003 DROP FUNCTION IF EXISTS `CalculateCommission` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `CalculateCommission`(dom_cash DECIMAL(10,2), dom_credit DECIMAL(10,2), local_cash DECIMAL(10,2), local_credit DECIMAL(10,2), dld DECIMAL(10,2), pmcl DECIMAL(10,2), Porter DECIMAL(10,2), cod DECIMAL(10,2)) RETURNS decimal(10,2)
BEGIN


  


RETURN (
  SELECT (IFNULL(dom_cash,0) * 1)+(IFNULL(dom_credit,0) * 1)+(IFNULL(local_cash,0) *(0.5))+(IFNULL(local_credit,0) * (0.5))+(IFNULL(dld,0) * (0.5))+(IFNULL(pmcl,0) * (0.5))+(IFNULL(Porter,0))+(IFNULL(cod,0)));
END */$$
DELIMITER ;

/* Function  structure for function  `cast_to_bit` */

/*!50003 DROP FUNCTION IF EXISTS `cast_to_bit` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `cast_to_bit`(N INT) RETURNS bit(1)
BEGIN
    RETURN N;
END */$$
DELIMITER ;

/* Function  structure for function  `CCFindLevel` */

/*!50003 DROP FUNCTION IF EXISTS `CCFindLevel` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `CCFindLevel`(CostID varchar(9)) RETURNS int
BEGIN
        if Substring(CostID,5, 5) <>'00000' then RETURN 3;
        elseif Substring(CostID,3, 2)<>'00'then  RETURN 2;        
        else RETURN 1; end if;
        
        
        
RETURN -1;
END */$$
DELIMITER ;

/* Function  structure for function  `CheckDepreciationStatus` */

/*!50003 DROP FUNCTION IF EXISTS `CheckDepreciationStatus` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `CheckDepreciationStatus`(
_accountID varchar(14)
) RETURNS int
BEGIN
declare depreciationResult int  default -1;
declare openingBalance decimal default 0;
declare ledgerSummary decimal default 0;
declare totalSum decimal default 0;
declare depreciationAmount decimal default 0;
declare rate decimal default 0;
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
            
select Amount into depreciationAmount from  gl_depreciation where glcode=_accountID;
select rate_yearly into rate from  gl_depreciation where glcode=_accountID;
set totalSum=  openingBalance+ledgerSummary +((Amount*(rate/100))/12);
 IF totalSum<depreciationAmount THEN SET depreciationResult = 1;
    ELSEIF totalSum=depreciationAmount  THEN SET depreciationResult = 2;
    ELSE SET depreciationResult = 3;
    END IF;
          
RETURN depreciationResult;
END */$$
DELIMITER ;

/* Function  structure for function  `count_Holiday` */

/*!50003 DROP FUNCTION IF EXISTS `count_Holiday` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `count_Holiday`(startDate DATE, endDate DATE, wd INT,isGazette INT) RETURNS int
BEGIN
IF(isGazette=0)
THEN
RETURN ROUND((
      (UNIX_TIMESTAMP(endDate) - UNIX_TIMESTAMP(startDate) ) /(24*60*60)
      -7+WEEKDAY(startDate)-WEEKDAY(endDate)
    )/7)

+ IF(WEEKDAY(startDate) <= wd, 1, 0)
+ IF(WEEKDAY(endDate) >= wd, 1, 0);

 
ELSEIF(isGazette=1)
THEN

 RETURN (SELECT DATEDIFF(DATE(g.ToDate),DATE(g.FromDate))+1 
FROM hr_gazetted_holidays g 
WHERE DATE(g.FromDate) <= endDate
AND DATE(g.ToDate) >= startDate ORDER BY g.code DESC LIMIT 1 );


ELSE



RETURN (SELECT DATEDIFF(DATE(g.ToDate),DATE(g.FromDate))+1 
FROM hr_gazetted_holidays g 
WHERE DATE(g.FromDate) <= endDate
AND DATE(g.ToDate) >= startDate ORDER BY g.code DESC LIMIT 1 );


END IF;
END */$$
DELIMITER ;

/* Function  structure for function  `EmployeeExitsTillDate` */

/*!50003 DROP FUNCTION IF EXISTS `EmployeeExitsTillDate` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `EmployeeExitsTillDate`(_date DATETIME, _deptID VARCHAR(3), _emp_no VARCHAR(14)) RETURNS int
BEGIN

RETURN ( SELECT
  EXISTS (SELECT
      1
    FROM hr_employeedepartmentdetails detDet
      INNER JOIN hr_department hd
        ON detDet.DeptCode = hd.Code
    WHERE _date BETWEEN detDet.FromDate AND IFNULL(detDet.ToDate, NOW()) AND detDet.DeptCode = _deptID
    AND detDet.emp_no = _emp_no) EmpExists);


END */$$
DELIMITER ;

/* Function  structure for function  `FindLevel` */

/*!50003 DROP FUNCTION IF EXISTS `FindLevel` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `FindLevel`(_accountID varchar(14)) RETURNS int
BEGIN
        if Substring(_accountID,10, 5) <>'00000' then RETURN 5;
        elseif Substring(_accountID,6, 4)<>'0000'then  RETURN 4;
        elseif  Substring(_accountID,4, 2) <>'00' then RETURN  3;
        elseif Substring(_accountID,2, 2) <> '00'then RETURN 2;
        else RETURN 1; end if;
        
        
        
RETURN -1;
END */$$
DELIMITER ;

/* Function  structure for function  `FixGrossSalary` */

/*!50003 DROP FUNCTION IF EXISTS `FixGrossSalary` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `FixGrossSalary`(employeeNo VARCHAR(14)) RETURNS decimal(10,0)
    READS SQL DATA
    COMMENT 'This function will fetch Fix Gross salary of employee.'
BEGIN
    DECLARE FGrossSalary DECIMAL(10,2);

    SET FGrossSalary = 0.00;

    SELECT `GetCurrentSalary`(employeeNo, NOW()) 
        + IFNULL((SELECT SUM(`Fix_Amount`) 
                  FROM `hr_allow_ded_details` ad
                  INNER JOIN `hr_employeead_details` ead 
                  ON ead.AD_Code = ad.Code
                  WHERE ead.Emp_no = employeeNo 
                    AND ead.EffectiveTo IS NULL  
                    AND ad.Type = 'A'  
                    AND ead.AD_Code NOT IN ('000061','007234','008083','008143','009177','009178','009421','011934','013147','013148','013149','013150','013151')
                 ), 0.00) 
        + IFNULL((SELECT Amount 
                  FROM hr_employee_parttime 
                  WHERE Emp_no = employeeNo 
                    AND TODate IS NULL 
                  LIMIT 1
                 ), 0.00)
    INTO FGrossSalary;

    RETURN FGrossSalary;
END */$$
DELIMITER ;

/* Function  structure for function  `fn_get_emp_attendance_summary` */

/*!50003 DROP FUNCTION IF EXISTS `fn_get_emp_attendance_summary` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`erpapp`@`%` FUNCTION `fn_get_emp_attendance_summary`(
    p_EmpNo VARCHAR(50),
    p_date DATE
) RETURNS json
    READS SQL DATA
    DETERMINISTIC
BEGIN
    DECLARE attendance INT DEFAULT 0;
    DECLARE isTimeOut INT DEFAULT 0;
    DECLARE timeIn VARCHAR(8) DEFAULT NULL;
    DECLARE timeOut VARCHAR(8) DEFAULT NULL;

    -- Attendance (CheckType = 'I')
    SELECT 
        COUNT(CASE WHEN CheckType = 'I' THEN 1 END),
        COUNT(CASE WHEN CheckType = 'O' THEN 1 END),
        TIME_FORMAT(MIN(CASE WHEN CheckType = 'I' THEN CreationDate END), '%H:%i:%s'),
        TIME_FORMAT(MAX(CASE WHEN CheckType = 'O' THEN CreationDate END), '%H:%i:%s')
    INTO attendance, isTimeOut, timeIn, timeOut
    FROM lcs_hr.hr_mobileappattendence
    WHERE EmpNo = p_EmpNo
      AND DATE(CreationDate) = p_date;

    RETURN JSON_OBJECT(
        'Attendance', IF(attendance > 0, 1, 0),
        'IsTimeOut', IF(isTimeOut > 0, 1, 0),
        'TimeIn', timeIn,
        'TimeOut', timeOut
    );
END */$$
DELIMITER ;

/* Function  structure for function  `GetAvailableEmpNo` */

/*!50003 DROP FUNCTION IF EXISTS `GetAvailableEmpNo` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetAvailableEmpNo`() RETURNS varchar(14) CHARSET latin1
BEGIN
  RETURN (SELECT
      IFNULL((SELECT
          CONVERT(LPAD(perDet.emp_no + 1, 14, '0'), char)
        FROM hr_employeepersonaldetail perDet
        WHERE (SELECT
            he.emp_no
          FROM hr_employeepersonaldetail he
          WHERE he.emp_no > perDet.emp_no
          ORDER BY he.emp_no LIMIT 1) - perDet.emp_no > 1 LIMIT 1), (SELECT
          LPAD(IFNULL(MAX(empPerDet.emp_no), '0') + 1, 14, '0')
        FROM hr_employeepersonaldetail empPerDet LIMIT 1)) empNo);

END */$$
DELIMITER ;

/* Function  structure for function  `GetCurrentSalary` */

/*!50003 DROP FUNCTION IF EXISTS `GetCurrentSalary` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetCurrentSalary`(employeeNo VARCHAR(14), _date DATETIME) RETURNS decimal(10,0)
    COMMENT 'This function will fetch current salary of employee.'
BEGIN
declare CurrentSalary decimal(10,2);
declare basicSalary decimal(10,2);
declare incrAmount decimal(10,2);
declare decrAmount decimal(10,2);

  SET CurrentSalary=0.00;
  SET basicSalary=0.00;
  SET incrAmount=0.00;
  SET decrAmount=0.00;


SELECT IFNULL((
  CASE 
    WHEN _date<=he.EffectiveFrom  THEN he.SalaryAmount
    WHEN _date>he.EffectiveFrom  THEN he.IncrementAmount
    ELSE 0
  END 
  ),0)  INTO basicSalary FROM hr_employeesalarydetails he
where he.emp_no=employeeNo LIMIT 1;

SELECT IFNULL(SUM(IFNULL( inc.Amount,0)),0) INTO incrAmount FROM hr_increment inc
  WHERE TRIM(inc.ID)=employeeNo and fromDate<=_date AND inc.Type='I' and inc.IncStatusId=2;

  SELECT IFNULL(SUM(IFNULL( inc.Amount,0)),0) INTO decrAmount FROM hr_increment inc
  WHERE TRIM(inc.ID)=employeeNo and fromDate<=_date AND inc.Type='D' AND inc.IncStatusId=2;

SELECT (IFNULL(basicSalary,0)+ IFNULL(incrAmount,0))- IFNULL(decrAmount,0)  INTO CurrentSalary;

RETURN CurrentSalary;
END */$$
DELIMITER ;

/* Function  structure for function  `GetCurrentSalary1` */

/*!50003 DROP FUNCTION IF EXISTS `GetCurrentSalary1` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetCurrentSalary1`(employeeNo VARCHAR(14), _date DATETIME) RETURNS decimal(10,2)
    READS SQL DATA
    DETERMINISTIC
    COMMENT 'This function fetches the current salary of an employee.'
BEGIN
    DECLARE CurrentSalary DECIMAL(10,2);
    DECLARE basicSalary DECIMAL(10,2);
    DECLARE incrAmount DECIMAL(10,2);
    DECLARE decrAmount DECIMAL(10,2);

    -- Initialize variables
    SET CurrentSalary = 0.00;
    SET basicSalary = 0.00;
    SET incrAmount = 0.00;
    SET decrAmount = 0.00;

    -- Fetch basic salary based on EffectiveFrom date
    SELECT 
        IFNULL(
            CASE 
                WHEN _date <= he.EffectiveFrom THEN he.SalaryAmount
                ELSE he.IncrementAmount
            END,
            0
        )
    INTO basicSalary
    FROM hr_employeesalarydetails he
    WHERE he.emp_no = employeeNo;

    -- Calculate total increment and decrement amounts in a single query
    SELECT 
        IFNULL(SUM(CASE WHEN inc.Type = 'I' AND inc.IncStatusId = 2 THEN inc.Amount ELSE 0 END), 0) AS TotalIncrement,
        IFNULL(SUM(CASE WHEN inc.Type = 'D' AND inc.IncStatusId = 2 THEN inc.Amount ELSE 0 END), 0) AS TotalDecrement
    INTO incrAmount, decrAmount
    FROM hr_increment inc
    WHERE TRIM(inc.ID) = employeeNo AND fromDate <= _date;

    -- Calculate current salary
    SET CurrentSalary = (IFNULL(basicSalary, 0) + IFNULL(incrAmount, 0)) - IFNULL(decrAmount, 0);

    RETURN CurrentSalary;
END */$$
DELIMITER ;

/* Function  structure for function  `GetCurruntEmployeeDesignation` */

/*!50003 DROP FUNCTION IF EXISTS `GetCurruntEmployeeDesignation` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetCurruntEmployeeDesignation`(varEmpNO VARCHAR(14)) RETURNS varchar(255) CHARSET utf8mb3
BEGIN

RETURN (SELECT CONCAT(jobDet.Code ,'|',job.FullName)
    FROM
        hr_employeejobdetails  jobDet  INNER JOIN hr_jobs job ON jobDet.JobCode = job.Code  
    WHERE
        jobDet.Emp_No=varEmpNO Order by Date(jobDet.Created_Date) Desc Limit 1);
END */$$
DELIMITER ;

/* Function  structure for function  `GetDateFormatted` */

/*!50003 DROP FUNCTION IF EXISTS `GetDateFormatted` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetDateFormatted`(frmDate DATETIME) RETURNS varchar(255) CHARSET latin1
BEGIN

return DATE_FORMAT(frmDate,'%d/%m/%Y');
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpCityCode` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpCityCode` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpCityCode`(empNo varchar(14)) RETURNS varchar(3) CHARSET utf8mb3
BEGIN


  RETURN (SELECT
      perDet.P_CITY_CODE
    FROM hr_employeepersonaldetail perDet
    WHERE perDet.emp_no = empNo LIMIT 1);
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpCode` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpCode` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpCode`(_empNo varchar(14)) RETURNS varchar(15) CHARSET latin1
BEGIN

declare emp_Code varchar(15)  default '';
declare emp_CityCode varchar(3)  default '';

SELECT 
concat( dep.city_id,ed.DeptCode ,right(ed.Emp_No,5))  emp_Code into emp_Code
FROM
    hr_employeedepartmentdetails ed inner join hr_department dep on ed.DeptCode=dep.code
WHERE
    CURDATE() BETWEEN DATE_FORMAT(ed.FromDate, '%YY-%mm-%ee') AND IFNULL(todate, '2099-12-30')
and ed.Emp_No=_empNo ORDER BY ed.Created_Date DESC LIMIT 1;

RETURN emp_Code;
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpCurrentDepartmentCode` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpCurrentDepartmentCode` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpCurrentDepartmentCode`(employeeNo VARCHAR(14)) RETURNS varchar(3) CHARSET latin1
    COMMENT 'Employee''s current department Code (To Date is null)'
BEGIN

  RETURN (SELECT
      dep.SDID
    FROM hr_employeedepartmentdetails depDet
      INNER JOIN `hr_subdepartment` dep
        ON depDet.DeptCode = dep.SDID
    WHERE depDet.ToDate IS NULL
    AND depDet.emp_no = employeeNo LIMIT 1);

END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpCurrentDepartmentName` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpCurrentDepartmentName` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpCurrentDepartmentName`(employeeNo varchar(14)) RETURNS varchar(255) CHARSET latin1
    COMMENT 'Employee''s current department name (To Date is NULLl )'
BEGIN

  RETURN (SELECT
      dep.FullName
    FROM hr_employeedepartmentdetails depDet
      INNER JOIN `hr_subdepartment` dep
        ON depDet.DeptCode = dep.SDID
    WHERE depDet.ToDate IS NULL
    AND depDet.emp_no = employeeNo LIMIT 1);


END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpCurrentDesignationCode` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpCurrentDesignationCode` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpCurrentDesignationCode`(empNo VARCHAR(14), currentDate DATETIME) RETURNS varchar(255) CHARSET latin1
    COMMENT 'Emp Current Designation code A/C current Date (Status <> ''I'')'
BEGIN

  RETURN (SELECT
      jobs.Code
    FROM hr_jobs jobs,
         (SELECT
             jobsDet.JobCode
           FROM hr_employeejobdetails jobsDet
             INNER JOIN hr_employeepersonaldetail perDet
               ON jobsDet.emp_no = perDet.emp_no
           WHERE jobsDet.EffectiveFrom <= currentDate AND jobsDet.emp_no = empNo
           AND perDet.EMP_STATUS <> 'I' AND perDet.APPOINT_DATE <= currentDate
           ORDER BY jobsDet.Code DESC LIMIT 1) t
    WHERE t.JobCode = jobs.Code LIMIT 1);
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpCurrentDesignationName` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpCurrentDesignationName` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpCurrentDesignationName`(empNo varchar(14), currentDate datetime) RETURNS varchar(255) CHARSET latin1
    COMMENT 'Emp Current DesignationName A/C current Date (Status <> ''I'')'
BEGIN

  RETURN (SELECT
      jobs.FullName
    FROM hr_jobs jobs,
         (SELECT
             jobsDet.JobCode
           FROM hr_employeejobdetails jobsDet
             INNER JOIN hr_employeepersonaldetail perDet
               ON jobsDet.emp_no = perDet.emp_no
           WHERE jobsDet.EffectiveFrom <= currentDate AND jobsDet.emp_no = empNo
           AND perDet.EMP_STATUS <> 'I' AND perDet.APPOINT_DATE <= currentDate
           ORDER BY jobsDet.Code DESC LIMIT 1) t
    WHERE t.JobCode = jobs.Code LIMIT 1);
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpCurruntDepartment` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpCurruntDepartment` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpCurruntDepartment`(varEmp_no varchar(14)) RETURNS varchar(255) CHARSET utf8mb3
    COMMENT '(deptCode+DeptFullName) (To date IS NULL)'
BEGIN

  RETURN (SELECT
      CONCAT(empDep.SDID, '|', empDep.FullName)
    FROM hr_employeedepartmentdetails depDet
      LEFT JOIN `hr_subdepartment` empDep
        ON depDet.DeptCode = empDep.SDID
    WHERE  depDet.Emp_No = varEmp_no Order By Date(depDet.Created_Date) Desc Limit 1);


END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpCurruntDesignationCode` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpCurruntDesignationCode` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpCurruntDesignationCode`(varEmpNO varchar(14)) RETURNS varchar(255) CHARSET utf8mb3
    COMMENT 'Emp Current Designation Code (ToDate is NULL)'
BEGIN

  RETURN (SELECT
      jobDet.Code
    FROM hr_employeejobdetails jobDet
      INNER JOIN hr_jobs job
        ON jobDet.JobCode = job.Code
    WHERE jobDet.EffectiveTo IS NULL AND jobDet.emp_no = varEmpNO);
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpCurruntDesignationName` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpCurruntDesignationName` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpCurruntDesignationName`(varEmpNO varchar(14)) RETURNS varchar(255) CHARSET utf8mb3
    COMMENT 'Emp Current DesignationName (ToDate is NULL)'
BEGIN

  RETURN (SELECT
      job.FullName
    FROM hr_employeejobdetails jobDet
      INNER JOIN hr_jobs job
        ON jobDet.JobCode = job.Code
    WHERE jobDet.EffectiveTo IS NULL AND jobDet.emp_no = varEmpNO);
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpDepartmentCode` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpDepartmentCode` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpDepartmentCode`(emp_no varchar(14), currentDate date) RETURNS varchar(3) CHARSET latin1
    COMMENT 'Emp Current DeptCode  A/C CurrentDate (Status <>''I'')'
BEGIN

  RETURN (SELECT
      dept.sdid
    FROM `hr_subdepartment` dept,
         (SELECT
             deptDet.DeptCode
           FROM hr_employeedepartmentdetails deptDet
             INNER JOIN hr_employeepersonaldetail perDet
               ON deptDet.emp_no = perDet.emp_no
           WHERE deptDet.FromDate <= currentDate AND deptDet.emp_no = emp_no
           AND perDet.EMP_STATUS = 'A' AND perDet.APPOINT_DATE <= currentDate
           ORDER BY deptDet.Code DESC LIMIT 1) t
    WHERE t.DeptCode = dept.sdid LIMIT 1);
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpDepartmentCodeAll` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpDepartmentCodeAll` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpDepartmentCodeAll`(emp_no varchar(14), currentDate date) RETURNS varchar(3) CHARSET latin1
    COMMENT 'Emp Current Dept A/C Current Date (All Employee)'
BEGIN

  RETURN (SELECT
      dept.sdid
    FROM `hr_subdepartment` dept,
         (SELECT
             deptDet.DeptCode
           FROM hr_employeedepartmentdetails deptDet
             INNER JOIN hr_employeepersonaldetail perDet
               ON deptDet.emp_no = perDet.emp_no
           WHERE deptDet.FromDate <= currentDate AND deptDet.emp_no = emp_no
           AND perDet.APPOINT_DATE <= currentDate
           ORDER BY deptDet.Code DESC LIMIT 1) t
    WHERE t.DeptCode = dept.sdid LIMIT 1);
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpDepartmentName` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpDepartmentName` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpDepartmentName`(emp_no varchar(14), currentDate date) RETURNS varchar(45) CHARSET latin1
    COMMENT 'Emp Current Dept A/C currentDate (Status <>''I'')'
BEGIN

  RETURN (SELECT
      dept.FullName deptName
    FROM `hr_subdepartment` dept,
         (SELECT
             deptDet.DeptCode
           FROM hr_employeedepartmentdetails deptDet
             INNER JOIN hr_employeepersonaldetail perDet
               ON deptDet.emp_no = perDet.emp_no
           WHERE deptDet.FromDate <= currentDate AND deptDet.emp_no = emp_no
           AND perDet.EMP_STATUS <> 'I' AND perDet.APPOINT_DATE <= currentDate
           ORDER BY deptDet.Code DESC LIMIT 1) t
    WHERE t.DeptCode = dept.SDID LIMIT 1);
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpDepartmentNameAll` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpDepartmentNameAll` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpDepartmentNameAll`(emp_no varchar(14), currentDate date) RETURNS varchar(45) CHARSET latin1
    COMMENT 'Emp Current Dept Name A/C currentDate (All Employees)'
BEGIN

  RETURN (SELECT
      dept.FullName deptName
    FROM `hr_subdepartment` dept ,
         (SELECT
             deptDet.DeptCode
           FROM hr_employeedepartmentdetails deptDet
             INNER JOIN hr_employeepersonaldetail perDet
               ON deptDet.emp_no = perDet.emp_no and deptDet.ToDate is null
           WHERE deptDet.FromDate <= currentDate AND deptDet.emp_no = emp_no AND perDet.APPOINT_DATE <= currentDate
           ORDER BY deptDet.Code DESC LIMIT 1) t
    WHERE t.DeptCode = dept.SDID LIMIT 1);
END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpFuel` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpFuel` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpFuel`(employeeNo VARCHAR(14)) RETURNS decimal(10,0)
    COMMENT 'This function will fetch employee Fuel Amount.'
BEGIN
    DECLARE fuelAmount DECIMAL(10,2);
      SET fuelAmount=0.00;
      SET @row = 0;
      SET @noOfDaysInMonth = (SELECT DAY(LAST_DAY(NOW())));
SET @minDate = (SELECT DATE_FORMAT((SELECT DATE_ADD(DATE_ADD(LAST_DAY(NOW()),INTERVAL 1 DAY),INTERVAL - 1 MONTH)),'%Y-%m-%d'))
,@maxdt = (SELECT DATE_FORMAT((SELECT LAST_DAY(NOW())),'%Y-%m-%d'));


              
SET @noOfSundaysInMonth = (SELECT COUNT(*) FROM (SELECT DATE_ADD(@minDate, INTERVAL `ROW` DAY) AS DATE,
(`ROW`+1)  AS DAYOFMONTH FROM
 (
SELECT (@row := (@row + 1)) AS `ROW` FROM 
(SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 3 
        UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6) t1,
(SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 3 
        UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6) t2, 
(SELECT (@row:=-1)) t3 LIMIT 31
) b
WHERE 
DATE_ADD(@minDate, INTERVAL `ROW` DAY)
BETWEEN @minDate AND @maxdt
AND
DAYOFWEEK(DATE_ADD(@minDate, INTERVAL `ROW` DAY))=1) AS ab);
SET @gazetedHolidays = (SELECT IF(COUNT( (SELECT SUM(days) FROM `hr_gazetted_holidays` WHERE `Year` = YEAR(NOW()) AND `Month` = MONTH(NOW()))) > 0, 
(SELECT SUM(days) FROM `hr_gazetted_holidays` WHERE `Year` = YEAR(NOW()) AND `Month` = MONTH(NOW())), 0) AS `Days`);

SET @FuelDays = @noOfDaysInMonth - (@noOfSundaysInMonth+@gazetedHolidays);



SELECT 
  IFNULL((SELECT `Fuel_Pday` FROM `hr_employeefueldetails` WHERE Emp_no = employeeNo AND Fuel_Mode = 'FA' AND TODate IS NULL LIMIT 1),0.00) 
  +IFNULL((SELECT `Fuel_Pday` FROM `hr_employeefueldetails` WHERE Emp_no = employeeNo 
AND Fuel_Mode = 'PD' AND TODate IS NULL LIMIT 1),0.00) * @FuelDays *  
IFNULL((SELECT Price FROM `hr_fuelprices` WHERE TYPE = (SELECT `Fcode` FROM `hr_employeefueldetails` 
WHERE Emp_no = employeeNo AND TODate IS NULL LIMIT 1) AND ToDate IS NULL),0)

+ IFNULL((SELECT `Fuel_Pday` FROM `hr_employeefueldetails` WHERE Emp_no = employeeNo
AND Fuel_Mode = 'FL' AND TODate IS NULL LIMIT 1),0.00)   * IFNULL((SELECT Price FROM `hr_fuelprices` WHERE TYPE = (SELECT `Fcode` FROM `hr_employeefueldetails` 
WHERE Emp_no = employeeNo AND TODate IS NULL LIMIT 1) AND ToDate IS NULL),0)

    
    
 INTO fuelAmount;


RETURN fuelAmount;


    END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpJobDetail` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpJobDetail` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpJobDetail`(empDet VARCHAR(14)) RETURNS varchar(45) CHARSET latin1
    COMMENT 'Emp Designation Name (ToDate is NULL)'
BEGIN

  RETURN (SELECT
      empJob.FullName
    FROM hr_employeejobdetails jobDet
      INNER JOIN hr_jobs empJob
        ON jobDet.JobCode = empJob.Code
    WHERE jobDet.emp_no = empDet
    AND jobDet.EffectiveTo IS NULL
    LIMIT 1);

END */$$
DELIMITER ;

/* Function  structure for function  `GetEmpJobDetailWithDate` */

/*!50003 DROP FUNCTION IF EXISTS `GetEmpJobDetailWithDate` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetEmpJobDetailWithDate`(currentDate DATETIME, emp_no VARCHAR(14)) RETURNS varchar(45) CHARSET latin1
    COMMENT 'Get''s Employees closest to the Date Passed (For All Employees)'
BEGIN

RETURN (
  SELECT
  jobs.FullName
FROM hr_jobs  jobs,
     (SELECT
         jobDet.JobCode
       FROM hr_employeejobdetails  jobDet
         INNER JOIN hr_employeepersonaldetail perDet
           ON jobDet.emp_no = perDet.emp_no
       WHERE jobDet.EffectiveFrom <= currentDate AND jobDet.emp_no = emp_no
       AND perDet.APPOINT_DATE <= currentDate
       ORDER BY jobDet.Code DESC LIMIT 1) t
WHERE t.JobCode = jobs.Code LIMIT 1
  );
END */$$
DELIMITER ;

/* Function  structure for function  `GetErrorID` */

/*!50003 DROP FUNCTION IF EXISTS `GetErrorID` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetErrorID`() RETURNS mediumint
BEGIN
DECLARE ErrorID MEDIUMINT(20) DEFAULT 1;
SELECT COUNT(*)+1 INTO ErrorID FROM gl_errorlog;
RETURN ErrorID;
END */$$
DELIMITER ;

/* Function  structure for function  `GetGrossSalary` */

/*!50003 DROP FUNCTION IF EXISTS `GetGrossSalary` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetGrossSalary`(employeeNo VARCHAR(14)) RETURNS decimal(10,0)
    COMMENT 'This function will fetch Gross salary of employee.'
BEGIN
DECLARE GrossSalary DECIMAL(10,2);


  SET GrossSalary=0.00;
 
SET @noOfDaysInMonth = (SELECT DAY(LAST_DAY(NOW())));
SET @minDate = DATE_FORMAT((SELECT DATE_ADD(DATE_ADD(LAST_DAY(NOW()),INTERVAL 1 DAY),INTERVAL - 1 MONTH)),'%Y-%m-%d')
,@maxdt = DATE_FORMAT((SELECT LAST_DAY(NOW())),'%Y-%m-%d');

SET @noOfSundaysInMonth = (SELECT COUNT(*) FROM (SELECT DATE_ADD(@minDate, INTERVAL `ROW` DAY) AS DATE,
(`ROW`+1)  AS DAYOFMONTH FROM
 (
SELECT (@row := @row + 1) AS `ROW` FROM 
(SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 3 
        UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6) t1,
(SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 3 
        UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6) t2, 
(SELECT (@row:=-1)) t3 LIMIT 31
) b
WHERE 
DATE_ADD(@minDate, INTERVAL `ROW` DAY)
BETWEEN @minDate AND @maxdt
AND
DAYOFWEEK(DATE_ADD(@minDate, INTERVAL `ROW` DAY))=1) AS ab);

SET @gazetedHolidays = IFNULL((SELECT SUM(days) FROM `hr_gazetted_holidays` WHERE `Year` = YEAR(NOW()) AND `Month` = MONTH(NOW())),0);

SET @FuelDays = @noOfDaysInMonth - (@noOfSundaysInMonth+@gazetedHolidays);

 SELECT `GetCurrentSalary`(employeeNo,NOW()) 
 +IFNULL((SELECT SUM(`Fix_Amount`) FROM `hr_allow_ded_details` ad
INNER JOIN  `hr_employeead_details` ead ON ead.AD_Code = ad.Code
WHERE ead.Emp_no = employeeNo AND ead.EffectiveTo IS NULL
 ),0.00) 
 +  IFNULL((SELECT `Fuel_Pday` FROM `hr_employeefueldetails` WHERE Emp_no = employeeNo AND Fuel_Mode = 'FA' AND TODate IS NULL LIMIT 1),0.00) 
 + IFNULL((SELECT Amount FROM hr_employee_parttime WHERE Emp_no = employeeNo AND TODate IS NULL LIMIT 1),0.00) 
 + IFNULL((SELECT  SUM(Amount) Amount  FROM hr_employeecommissiondetails WHERE 
    Emp_No=employeeNo AND YEAR=YEAR(CURRENT_DATE()) AND MONTH=MONTH(CURRENT_DATE()) GROUP BY CommType),0.00) 
  +IFNULL((SELECT `Fuel_Pday` FROM `hr_employeefueldetails` WHERE Emp_no = employeeNo 
AND Fuel_Mode = 'PD' AND TODate IS NULL LIMIT 1),0.00) * @FuelDays *  
IFNULL((SELECT Price FROM `hr_fuelprices` WHERE TYPE = (SELECT `Fcode` FROM `hr_employeefueldetails` 
WHERE Emp_no = employeeNo AND TODate IS NULL LIMIT 1) AND ToDate IS NULL),0)

+ IFNULL((SELECT `Fuel_Pday` FROM `hr_employeefueldetails` WHERE Emp_no = employeeNo
AND Fuel_Mode = 'FL' AND TODate IS NULL LIMIT 1),0.00)   * IFNULL((SELECT Price FROM `hr_fuelprices` WHERE TYPE = (SELECT `Fcode` FROM `hr_employeefueldetails` 
WHERE Emp_no = employeeNo AND TODate IS NULL LIMIT 1) AND ToDate IS NULL),0)

    
    
 INTO `GrossSalary`;


RETURN GrossSalary;
END */$$
DELIMITER ;

/* Function  structure for function  `GetOtherFixedExtras` */

/*!50003 DROP FUNCTION IF EXISTS `GetOtherFixedExtras` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetOtherFixedExtras`(empno VARCHAR(14)) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE otherFixedExtras DECIMAL(10, 2);

    SELECT COALESCE(SUM(a.Amount), 0) 
    INTO otherFixedExtras
    FROM hr_employee_extras_fixed a
    WHERE a.Emp_no = empno 
      AND a.Extra_TypeID != 33 
       AND a.ToDate IS NULL;

    RETURN otherFixedExtras;
END */$$
DELIMITER ;

/* Function  structure for function  `GetRoutCode` */

/*!50003 DROP FUNCTION IF EXISTS `GetRoutCode` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetRoutCode`(_empNo VARCHAR(14)) RETURNS varchar(100) CHARSET latin1
    COMMENT 'Comma Seperated RouteCodes of Emp(To Date is NULL)'
BEGIN

  RETURN (SELECT
      IFNULL(GROUP_CONCAT(empRoutes.RouteCode SEPARATOR ','), '1')
    FROM hr_employeeroutecode empRoutes
    WHERE empRoutes.emp_no = _empNo  AND IFNULL(empRoutes.CodeType,0) NOT IN (10,11)  AND empRoutes.ToDate IS NULL
     
    GROUP BY empRoutes.emp_no
    ORDER BY empRoutes.Code ASC);
END */$$
DELIMITER ;

/* Function  structure for function  `GetRouteCodeWithName` */

/*!50003 DROP FUNCTION IF EXISTS `GetRouteCodeWithName` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetRouteCodeWithName`(_empNo VARCHAR(14)) RETURNS varchar(100) CHARSET latin1
    COMMENT 'Comma Seperated RouteCodes of Emp With EmpName (To Date is NULL)'
BEGIN
	

    RETURN(
    SELECT 
    LEFT(CONCAT(perDet.Name,GROUP_CONCAT(IF(ISNULL(empRoutes.ToDate),
    CONCAT(IF(ISNULL(empRoutes.ToDate), 
	CONCAT(IF(ISNULL(empRoutes.RouteCode), '', ' ('), 
    IFNULL(empRoutes.RouteCode, ''), 
    IF(ISNULL(empRoutes.RouteCode), '', ')')), '')),'')SEPARATOR '')),99) route
       
    FROM hr_employeepersonaldetail perDet 
    LEFT JOIN hr_employeeroutecode empRoutes ON perDet.emp_no = empRoutes.emp_no AND IFNULL(empRoutes.CodeType,0) NOT IN (10,11)
    WHERE perDet.emp_no = _empNo);
END */$$
DELIMITER ;

/* Function  structure for function  `GetSize` */

/*!50003 DROP FUNCTION IF EXISTS `GetSize` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetSize`(dataSize BIGINT(21)) RETURNS varchar(255) CHARSET latin1
BEGIN

RETURN (SELECT    
  (CASE 
  WHEN  dataSize>(1000*1000*1000) AND dataSize<=(1000*1000*1000*1000) THEN CONCAT(ROUND((dataSize/(1000*1000*1000)),2),' GB')
  WHEN  dataSize>(1000*1000) AND dataSize<=(1000*1000*1000) THEN CONCAT(ROUND((dataSize/(1000*1000)),2),' MB')
  WHEN  dataSize>0 AND dataSize<=(1000*1000) THEN CONCAT(ROUND((dataSize/1000),2),' KB') 
  
  END
  )DATA_length);
END */$$
DELIMITER ;

/* Function  structure for function  `GetUserName` */

/*!50003 DROP FUNCTION IF EXISTS `GetUserName` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetUserName`(userid VARCHAR(3)) RETURNS varchar(255) CHARSET latin1
    COMMENT 'UserName'
BEGIN

RETURN (SELECT lu.username FROM lcs_users lu WHERE lu.userID=userid);
END */$$
DELIMITER ;

/* Function  structure for function  `GetUserNameWithLoc` */

/*!50003 DROP FUNCTION IF EXISTS `GetUserNameWithLoc` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GetUserNameWithLoc`(userid VARCHAR(3)) RETURNS varchar(255) CHARSET latin1
    COMMENT 'UserName + CityName (Concatenated)'
BEGIN

RETURN (SELECT CONCAT(lu.Name,' - ',city.FullName) FROM lcs_users lu 
  INNER JOIN hr_city city ON lu.Loc_Code = city.Code
  WHERE lu.userID=userid);
END */$$
DELIMITER ;

/* Function  structure for function  `GrossSalaryWithFixAllownce` */

/*!50003 DROP FUNCTION IF EXISTS `GrossSalaryWithFixAllownce` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GrossSalaryWithFixAllownce`(employeeNo VARCHAR(14)) RETURNS decimal(10,0)
    READS SQL DATA
    COMMENT 'This function will fetch Fix Gross salary of employee.'
BEGIN
    DECLARE FGrossSalary DECIMAL(10,2);

    SET FGrossSalary = 0.00;

    SELECT `GetCurrentSalary`(employeeNo, NOW()) 
        + IFNULL((SELECT SUM(`Fix_Amount`) 
                  FROM `hr_allow_ded_details` ad
                  INNER JOIN `hr_employeead_details` ead ON ead.AD_Code = ad.Code
                  WHERE ead.Emp_no = employeeNo 
                    AND ead.EffectiveTo IS NULL  
                    AND ad.Type = 'A'  
                    AND ead.IsFixedAllownce = 1
                    AND ead.AD_Code NOT IN ('000061','007234','008083','008143','009177','009178','009421','011934','013147','013148','013149','013150','013151')
                 ), 0.00) 
        + IFNULL((SELECT Amount 
                  FROM hr_employee_parttime 
                  WHERE Emp_no = employeeNo 
                    AND TODate IS NULL 
                  LIMIT 1
                 ), 0.00)
    INTO FGrossSalary;

    RETURN FGrossSalary;
END */$$
DELIMITER ;

/* Function  structure for function  `GrossSalaryWithFixAllownce_Inc` */

/*!50003 DROP FUNCTION IF EXISTS `GrossSalaryWithFixAllownce_Inc` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `GrossSalaryWithFixAllownce_Inc`(employeeNo VARCHAR(14)) RETURNS decimal(10,0)
    READS SQL DATA
    COMMENT 'This function will fetch Fix Gross salary of employee.'
BEGIN
    DECLARE FGrossSalary DECIMAL(10,2);
    DECLARE NewBasicSalary DECIMAL(10,2);

    SET FGrossSalary = 0.00;
    
    -- Get the new basic salary from hr_employeepersonaldetail
    SELECT NewBasicSalary 
    INTO NewBasicSalary 
    FROM hr_employeepersonaldetail 
    WHERE Emp_no = employeeNo;

    -- Calculate the total gross salary by adding allowances to the new basic salary
    SELECT NewBasicSalary
        + IFNULL((SELECT SUM(`Fix_Amount`) 
                  FROM `hr_allow_ded_details` ad
                  INNER JOIN `hr_employeead_details` ead ON ead.AD_Code = ad.Code
                  WHERE ead.Emp_no = employeeNo 
                    AND ead.EffectiveTo IS NULL  
                    AND ad.Type = 'A'  
                    AND ead.IsFixedAllownce = 1
                    AND ead.AD_Code NOT IN ('000061','007234','008083','008143','009177','009178','009421','011934','013147','013148','013149','013150','013151')
                 ), 0.00) 
        + IFNULL((SELECT Amount 
                  FROM hr_employee_parttime 
                  WHERE Emp_no = employeeNo 
                    AND TODate IS NULL 
                  LIMIT 1
                 ), 0.00)
    INTO FGrossSalary;

    RETURN FGrossSalary;
END */$$
DELIMITER ;

/* Function  structure for function  `HasChild` */

/*!50003 DROP FUNCTION IF EXISTS `HasChild` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `HasChild`(accCode VARCHAR(14) ) RETURNS int
BEGIN
IF FindLevel(accCode)=5 OR FindLevel(accCode)=1 THEN
RETURN 0; 
ELSEIF(FindLevel(accCode)=4)  THEN
		IF(SELECT COUNT(*) FROM gl_chart_of_acc WHERE FindLevel(GLcode)=5 AND SUBSTRING(GLcode,1,9)=SUBSTRING(accCode,1,9))>0  THEN
        RETURN 1;
        ELSE
        RETURN 0;END IF;
ELSEIF(FindLevel(accCode)=3)  THEN
		IF(SELECT COUNT(*) FROM gl_chart_of_acc WHERE FindLevel(GLcode)=4 AND SUBSTRING(GLcode,1,5)=SUBSTRING(accCode,1,5))>0  THEN
        RETURN 1;
        ELSE
        RETURN 0;END IF;
ELSEIF(FindLevel(accCode)=2)  THEN
		IF(SELECT COUNT(*) FROM gl_chart_of_acc WHERE FindLevel(GLcode)=3 AND SUBSTRING(GLcode,1,3)=SUBSTRING(accCode,1,3))>0  THEN
        RETURN 1;
        ELSE
        RETURN 0;END IF;        

    END IF;
RETURN 1;
END */$$
DELIMITER ;

/* Function  structure for function  `NewBasic` */

/*!50003 DROP FUNCTION IF EXISTS `NewBasic` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `NewBasic`(employeeNo VARCHAR(14), _date DATETIME) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE basicSalary DECIMAL(10,2);

    -- Query to get the latest NewBasic salary based on the processed date
    SELECT sp.`NewBasic`
    INTO basicSalary
    FROM `hr_salaryprocessed_hdr` sp
    WHERE sp.`emp_no` = employeeNo
    ORDER BY 1 DESC -- Assuming `processed_date` is the date column
    LIMIT 1;

    -- If NewBasic is NULL or 0, get the value from Basic instead
    IF basicSalary IS NULL OR basicSalary = 0 THEN
        SELECT sp.`Basicsalary`
        INTO basicSalary
        FROM `hr_salaryprocessed_hdr` sp
        WHERE sp.`emp_no` = employeeNo
        ORDER BY 1 DESC -- Assuming `processed_date` is the date column
        LIMIT 1;
    END IF;

    -- Return the basic salary rounded to the nearest whole number
    RETURN ROUND(basicSalary, 0);
END */$$
DELIMITER ;

/* Function  structure for function  `NewBasicSalary` */

/*!50003 DROP FUNCTION IF EXISTS `NewBasicSalary` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `NewBasicSalary`(empno VARCHAR(14), _date DATETIME) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE fixGross DECIMAL(10, 2);
    -- DECLARE currentSalary DECIMAL(10, 2);
   --  DECLARE station DECIMAL(10, 2);
    DECLARE newBasicSalary DECIMAL(10, 2);

    -- Initialize variables
    SET fixGross = 0.00;
    -- SET currentSalary = 0.00;
    -- SET station = 0.00;
    SET newBasicSalary = 0.00;

    -- Get the fixed gross salary
    -- SET fixGross = FixGrossSalary(empno);
    -- we use totalFixedGorss
     SET fixGross = TotalFixedGross(empno);

    -- Get the current salary
    -- SET currentSalary = GetCurrentSalary(empno, _date);

    -- Get the station amount
    -- SET station = SalaryAdjustmentExtraFixed(empno);

    -- Calculate the new basic salary based on the fixed gross salary
    IF fixGross >= 40000 THEN
        -- SET newBasicSalary = currentSalary + (station * 0.65);
         SET newBasicSalary = fixGross * 0.65;
    ELSE
        -- SET newBasicSalary = currentSalary + (station * 0.80);
         SET newBasicSalary = fixGross * 0.80;
    END IF;

    RETURN newBasicSalary;
END */$$
DELIMITER ;

/* Function  structure for function  `NewBasicSalaryStaging` */

/*!50003 DROP FUNCTION IF EXISTS `NewBasicSalaryStaging` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `NewBasicSalaryStaging`(empno VARCHAR(14), _date DATETIME) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE fixGross DECIMAL(10, 2);
    DECLARE currentSalary DECIMAL(10, 2);
    DECLARE station DECIMAL(10, 2);
    DECLARE newBasicSalary DECIMAL(10, 2);

    -- Initialize variables
    SET fixGross = 0.00;
    SET currentSalary = 0.00;
    SET station = 0.00;
    SET newBasicSalary = 0.00;

    -- Get the fixed gross salary
    SET fixGross = FixGrossSalary(empno);

    -- Get the current salary
    SET currentSalary = GetCurrentSalary(empno, _date);

    -- Get the station amount
    SET station = SalaryAdjustmentExtraFixed(empno);

    -- Calculate the new basic salary based on the fixed gross salary
    IF fixGross >= 40000 THEN
        SET newBasicSalary = currentSalary + (station * 0.65);
    ELSE
        SET newBasicSalary = currentSalary + (station * 0.80);
    END IF;

    RETURN newBasicSalary;
END */$$
DELIMITER ;

/* Function  structure for function  `NewBasic_exec` */

/*!50003 DROP FUNCTION IF EXISTS `NewBasic_exec` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `NewBasic_exec`(employeeNo VARCHAR(14), _date DATETIME) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE basicSalary DECIMAL(10,2);

    -- Handle case when no row is returned and set a default value
    DECLARE EXIT HANDLER FOR NOT FOUND
    BEGIN
        SET basicSalary = 0.00;  -- Default value if no row is found
        RETURN basicSalary;
    END;

    -- Try to get NewBasic
    SELECT sp.`NewBasic`
    INTO basicSalary
    FROM `hr_salaryprocessed_hdr` sp
    WHERE sp.`emp_no` = employeeNo 
      AND sp.salaryyear = 2024 
      AND sp.salarymonth = 9
    ORDER BY 1 DESC
    LIMIT 1;

    -- If NewBasic is NULL or 0, fallback to Basic
    IF basicSalary IS NULL OR basicSalary = 0 THEN
        SELECT sp.`Basic`
        INTO basicSalary
        FROM `hr_salaryprocessed_hdr` sp
        WHERE sp.`emp_no` = employeeNo 
          AND sp.salaryyear = 2024 
          AND sp.salarymonth = 9
        ORDER BY 1 DESC
        LIMIT 1;
    END IF;

    -- If still NULL, set a default value
    IF basicSalary IS NULL THEN
        SET basicSalary = 0.00;  -- Ensure we always return a value
    END IF;

    -- Return rounded value
    RETURN ROUND(basicSalary, 0);
END */$$
DELIMITER ;

/* Function  structure for function  `oldPF` */

/*!50003 DROP FUNCTION IF EXISTS `oldPF` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `oldPF`(empno VARCHAR(14), _date DATE) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE CurrentSalary DECIMAL(10,2);
    DECLARE basicSalary DECIMAL(10,2);
    DECLARE incrAmount DECIMAL(10,2);
    DECLARE decrAmount DECIMAL(10,2);

    -- Initialize variables
    SET CurrentSalary = 0.00;
    SET basicSalary = 0.00;
    SET incrAmount = 0.00;
    SET decrAmount = 0.00;

    -- Calculate basic salary based on _date and EffectiveFrom
    SELECT IFNULL((
        CASE 
            WHEN _date <= he.EffectiveFrom THEN he.SalaryAmount
            WHEN _date > he.EffectiveFrom THEN he.IncrementAmount
            ELSE 0
        END 
    ), 0) INTO basicSalary
    FROM hr_employeesalarydetails he
    WHERE he.emp_no = empno
    LIMIT 1;

    -- Calculate the total increment amount
    SELECT IFNULL(SUM(IFNULL(inc.Amount, 0)), 0) INTO incrAmount
    FROM hr_increment inc
    WHERE TRIM(inc.ID) = empno 
      AND inc.fromDate <= _date 
      AND inc.Type = 'I' 
      AND inc.IncStatusId = 2;

    -- Calculate the total decrement amount
    SELECT IFNULL(SUM(IFNULL(inc.Amount, 0)), 0) INTO decrAmount
    FROM hr_increment inc
    WHERE TRIM(inc.ID) = empno 
      AND inc.fromDate <= _date 
      AND inc.Type = 'D' 
      AND inc.IncStatusId = 2;

    -- Calculate CurrentSalary as basicSalary + incrAmount - decrAmount
    SET CurrentSalary = (IFNULL(basicSalary, 0) + IFNULL(incrAmount, 0)) - IFNULL(decrAmount, 0);

	
    -- Return CurrentSalary
    RETURN CurrentSalary * 0.0833;
END */$$
DELIMITER ;

/* Function  structure for function  `SalaryAdjustmentExtraFixed` */

/*!50003 DROP FUNCTION IF EXISTS `SalaryAdjustmentExtraFixed` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `SalaryAdjustmentExtraFixed`(empno VARCHAR(14)) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE station DECIMAL(10, 2);

    SELECT COALESCE(SUM(a.Amount), 0) 
    INTO station
    FROM hr_employee_extras_fixed a
    WHERE a.Emp_no = empno
      AND a.Extra_TypeID = 33 
     AND a.ToDate IS NULL;

    RETURN station;
END */$$
DELIMITER ;

/* Function  structure for function  `SPLIT_STR` */

/*!50003 DROP FUNCTION IF EXISTS `SPLIT_STR` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `SPLIT_STR`(str TEXT, splitter VARCHAR(255)) RETURNS int
    COMMENT 'Find Occurences of "splitter string" in Str'
RETURN ROUND((CHAR_LENGTH(str)- CHAR_LENGTH(REPLACE(str, splitter, ""))) / CHAR_LENGTH(splitter))+1 */$$
DELIMITER ;

/* Function  structure for function  `TotalEmployeesTillDate` */

/*!50003 DROP FUNCTION IF EXISTS `TotalEmployeesTillDate` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `TotalEmployeesTillDate`(_date DATE, _deptID VARCHAR(3)) RETURNS int
    COMMENT 'Fetching Total No of Employees in the department till the date.'
BEGIN
  DECLARE TotalEmps INT DEFAULT 0;
  SELECT
    COUNT(*) TotalEmployees INTO TotalEmps
  FROM hr_employeedepartmentdetails detDet
    INNER JOIN hr_department hd
      ON detDet.DeptCode = hd.Code
  WHERE _date BETWEEN detDet.FromDate AND IFNULL(detDet.ToDate, NOW()) AND detDet.DeptCode = _deptID;
  RETURN TotalEmps;
END */$$
DELIMITER ;

/* Function  structure for function  `TotalFixedGross` */

/*!50003 DROP FUNCTION IF EXISTS `TotalFixedGross` */;
DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` FUNCTION `TotalFixedGross`(empno VARCHAR(14)) RETURNS decimal(10,2)
    DETERMINISTIC
BEGIN
    DECLARE totalFixedGross DECIMAL(10, 2);

    SELECT 
        (
            COALESCE(
                (SELECT SUM(a.Amount) 
                 FROM hr_employee_extras_fixed a 
                 WHERE a.Emp_no = hr.Emp_No AND a.Extra_TypeID = 33 
                  AND a.ToDate IS NULL
                 ), 
                0
            ) 
            + 
            COALESCE(
                FixGrossSalary(hr.Emp_No), 
                0
            )
        ) AS TotalAmount
    INTO totalFixedGross
    FROM 
        hr_employeepersonaldetail hr
    WHERE 
        hr.Emp_No = empno;

    RETURN totalFixedGross;
END */$$
DELIMITER ;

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

/* Procedure structure for procedure `AttNew` */

/*!50003 DROP PROCEDURE IF EXISTS  `AttNew` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `AttNew`(
    IN pZoneId VARCHAR(100),
    IN pCityId VARCHAR(100),
    IN pDeptId INT,
    IN pSubDeptId INT,
    IN pEmpNo VARCHAR(100),
    IN pfromDate VARCHAR(20),
    IN ptoDate VARCHAR(20),
    IN VP INT,
    IN pUserID VARCHAR(50)
)
BEGIN
    SET @query = '';

    -- Build the dynamic query
    SET @query = CONCAT(
        'WITH RECURSIVE calendar AS (
            SELECT STR_TO_DATE(''', pfromDate, ''', ''%d/%m/%Y'') AS cal_date
            UNION ALL
            SELECT DATE_ADD(cal_date, INTERVAL 1 DAY)
            FROM calendar
            WHERE cal_date < STR_TO_DATE(''', ptoDate, ''', ''%d/%m/%Y'')
        )
        SELECT DISTINCT
            p.EMP_NO AS ID,
            p.NAME AS Name,
            p.NIC_NO AS CNIC,
            p.CELL_CONTACT_1 AS Cell_No,
            rz.FullName AS Zone,
            pd.PDName AS Department,
            d.FullName As SubDepartment,
            c.FullName AS Location,
            shift.Name AS `Shift_Timing`,
            shift.TotalHours AS `Shift_Hours`,
            DATE_FORMAT(p.APPOINT_DATE, ''%d-%b-%Y'') AS `Joining_Date`,
            DATE_FORMAT(cal.cal_date, ''%a %b %d, %Y'') AS `Date`,
            MIN(DATE_FORMAT(ma_in.CreationDate, ''%h:%i %p'')) AS `Time_In`,
            MAX(DATE_FORMAT(ma_out.CreationDate, ''%h:%i %p'')) AS `Time_Out`,
            Day(LAST_DAY(Cal.Cal_Date)) AS Days_In_Month,

            -- Hours Worked Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND MAX(ma_out.CreationDate) IS NOT NULL THEN
                    TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate))
                ELSE NULL
            END AS `Hours_Worked`,

          

            -- Half Day Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND TIME(MIN(ma_in.CreationDate)) > ADDTIME(shift.Start_Time, ''02:00:00'') THEN 1
                WHEN MAX(ma_out.CreationDate) IS NOT NULL AND TIME(MAX(ma_out.CreationDate)) < SUBTIME(shift.End_Time, ''02:00:00'') THEN 1
                ELSE 0
            END AS `Half_Day`,

            -- Early Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND TIME(MIN(ma_in.CreationDate)) < ''09:15:00'' THEN 1
                ELSE 0
            END AS `Early_Come`,
		
			  -- Late Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND TIME(MIN(ma_in.CreationDate)) > ''09:15:00'' THEN 1
                ELSE 0
            END AS `Late_Comming`,
		
			 CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND TIME(MIN(ma_in.CreationDate)) < ''05:00:00'' THEN 1
                ELSE 0
            END AS `Early_Go`,
		
            -- Overtime Calculation
  CASE
    WHEN MIN(ma_in.CreationDate) IS NOT NULL AND MAX(ma_out.CreationDate) IS NOT NULL THEN
        CASE
            WHEN TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate)) > SEC_TO_TIME(shift.TotalHours * 3600) THEN
                TIME_TO_SEC(
                    TIMEDIFF(
                        TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate)),
                        SEC_TO_TIME(shift.TotalHours * 3600)
                    )
                )
            ELSE 0
        END
    ELSE 0
END AS `ExtraHrsInSeconds`,
CASE
    WHEN MIN(ma_in.CreationDate) IS NOT NULL AND MAX(ma_out.CreationDate) IS NOT NULL THEN
        CASE
            WHEN TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate)) > SEC_TO_TIME(shift.TotalHours * 3600) THEN
                TIME_TO_SEC(
                    TIMEDIFF(
                        TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate)),
                        SEC_TO_TIME(shift.TotalHours * 3600)
                    )
                ) / 3600
            ELSE 0
        END
    ELSE 0
END AS `ExtraHrsInHours`,


            -- Absent Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NULL AND MAX(ma_out.CreationDate) IS NULL THEN 1
                ELSE 0
            END AS `Absent`,

            -- Sunday Calculation
            CASE
                WHEN DAYNAME(cal.cal_date) = ''Sunday'' THEN 1
                ELSE 0
            END AS `Is_Sunday`,

            -- Missing TimeIn Calculation
            CASE
                WHEN DAYNAME(cal.cal_date) != ''Sunday'' AND MIN(ma_in.CreationDate) IS NULL THEN 1
                ELSE 0
            END AS `Missing_TimeIn`,

            -- Missing TimeOut Calculation
            CASE
                WHEN DAYNAME(cal.cal_date) != ''Sunday'' AND MAX(ma_out.CreationDate) IS NULL THEN 1
                ELSE 0
            END AS `Missing_TimeOut`,
            
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL OR MAX(ma_out.CreationDate) IS NOT NULL THEN 1
                ELSE 0
            END AS `Present`

        FROM 
            calendar cal
            CROSS JOIN lcs_hr.hr_employeepersonaldetail p
            LEFT JOIN lcs_hr.hr_mobileappattendence ma_in 
                ON p.EMP_NO = ma_in.EmpNo 
                AND ma_in.CheckType = ''I'' 
                AND DATE(ma_in.CreationDate) = cal.cal_date
            LEFT JOIN lcs_hr.hr_mobileappattendence ma_out 
                ON p.EMP_NO = ma_out.EmpNo 
                AND ma_out.CheckType = ''O'' 
                AND DATE(ma_out.CreationDate) = cal.cal_date
            LEFT JOIN (
                SELECT DISTINCT 
                    hr_employeeshifttimings.Emp_No,
                    hr_shiftdetails.TotalHours,
                    hr_shiftdetails.Name,
                    hr_shiftdetails.Start_Time,
                    hr_shiftdetails.End_Time
                FROM 
                    hr_employeeshifttimings
                    JOIN hr_shiftdetails 
                        ON hr_employeeshifttimings.ShiftCode = hr_shiftdetails.Code
            ) shift ON shift.Emp_No = p.EMP_NO
            INNER JOIN lcs_hr.hr_city c ON c.Code = p.P_CITY_CODE
            INNER JOIN lcs_hr.hr_regionalzones rz ON rz.Code = c.RZoneCode
            INNER JOIN lcs_hr.hr_employeedepartmentdetails ed 
                ON p.EMP_NO = ed.Emp_No 
            INNER JOIN lcs_hr.hr_subdepartment d ON ed.DeptCode = d.SDID
            INNER JOIN lcs_hr.hr_parentdepartment pd ON pd.PDID = d.ParentID
            
            WHERE P.LEFT_DATE IS NULL
 '
    );

    -- Filters
    IF (pZoneId <> '') THEN
        SET @query = CONCAT(@query, ' AND rz.Code = ''', pZoneId, ''' ');
    END IF;

    IF (pCityId <> '') THEN
        SET @query = CONCAT(@query, ' AND c.Code = ''', pCityId, ''' ');
    END IF;

    IF (pDeptId <> 0) THEN
        SET @query = CONCAT(@query, ' AND pd.PDID = ', pDeptId, ' ');
    END IF;

    IF (pSubDeptId <> 0) THEN
        SET @query = CONCAT(@query, ' AND d.SDID = ', pSubDeptId, ' ');
    END IF;

    IF (pEmpNo <> '') THEN
        SET @query = CONCAT(@query, ' AND p.EMP_NO = ''', pEmpNo, ''' ');
    END IF;

    IF (VP <> 0) THEN
        SET @query = CONCAT(@query, ' AND ma_in.ViaProcedure = ', VP, ' ');
    END IF;

    -- Finalizing the query
    SET @query = CONCAT(@query, ' GROUP BY p.EMP_NO, cal.cal_date ORDER BY p.EMP_NO, cal.cal_date');

    -- Execute the dynamic query
    PREPARE sql_query FROM @query;
    EXECUTE sql_query;
    DEALLOCATE PREPARE sql_query;
END */$$
DELIMITER ;

/* Procedure structure for procedure `AttNew1` */

/*!50003 DROP PROCEDURE IF EXISTS  `AttNew1` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `AttNew1`(
    IN pZoneId VARCHAR(100),
    IN pCityId VARCHAR(100),
    IN pDeptId INT,
    IN pSubDeptId INT,
    IN pEmpNo VARCHAR(100),
    IN pfromDate VARCHAR(20),
    IN ptoDate VARCHAR(20),
    IN VP INT,
    IN pUserID VARCHAR(50)
)
BEGIN
    -- Declare variables to handle date conversion
    DECLARE vFromDate DATE;
    DECLARE vToDate DATE;
    DECLARE query_str VARCHAR(1000);
    
    -- Initialize the query string
    SET query_str = 'SELECT 
                        p.EMP_NO AS ID,
                        p.NAME AS NAME,
                        p.NIC_NO AS CNIC,
                        p.CELL_CONTACT_1 AS Cell_No,
                        rz.FullName AS Zone,
                        pd.PDName AS Department,
                        d.FullName AS SubDepartment,
                        c.FullName AS Location,
                        shift.Name AS `Shift_Timing`,
                        shift.TotalHours AS `Shift_Hours`,
                        DATE_FORMAT(p.APPOINT_DATE, "%d-%b-%Y") AS `Joining_Date`,
                        COUNT(DISTINCT cal.date) AS Month_Days,
                        SUM(CASE WHEN ma_in.CreationDate IS NOT NULL OR ma_out.CreationDate IS NOT NULL THEN 1 ELSE 0 END) AS Present_Days,
                        SUM(CASE WHEN ma_in.CreationDate IS NULL AND ma_out.CreationDate IS NULL THEN 1 ELSE 0 END) AS Absents,
                        SUM(CASE WHEN DAYNAME(cal.date) = "Sunday" THEN 1 ELSE 0 END) AS Sundays,
                        SUM(CASE WHEN TIMESTAMPDIFF(SECOND, ma_in.CreationDate, ma_out.CreationDate) / 3600 > shift.TotalHours THEN 1 ELSE 0 END) AS Total_Actual_Extra_Hours,
                        SUM(CASE WHEN TIME(ma_in.CreationDate) > "09:15:00" THEN 1 ELSE 0 END) AS Late_Coming,
                        SUM(CASE WHEN TIME(ma_out.CreationDate) < shift.TotalHours THEN 1 ELSE 0 END) AS Early_Going,
                        SUM(CASE WHEN ma_in.CreationDate IS NULL THEN 1 ELSE 0 END) AS Missing_Time_In,
                        SUM(CASE WHEN ma_out.CreationDate IS NULL THEN 1 ELSE 0 END) AS Missing_Time_Out
                    FROM 
                        lcs_hr.hr_employeepersonaldetail p
                        LEFT JOIN lcs_hr.hr_mobileappattendence ma_in 
                            ON p.EMP_NO = ma_in.EmpNo AND ma_in.CheckType = "I" AND DATE(ma_in.CreationDate) BETWEEN vFromDate AND vToDate
                        LEFT JOIN lcs_hr.hr_mobileappattendence ma_out 
                            ON p.EMP_NO = ma_out.EmpNo AND ma_out.CheckType = "O" AND DATE(ma_out.CreationDate) BETWEEN vFromDate AND vToDate
                        LEFT JOIN (
                            SELECT DISTINCT 
                                hr_employeeshifttimings.Emp_No,
                                hr_shiftdetails.TotalHours,
                                hr_shiftdetails.Name,
                                hr_shiftdetails.Start_Time,
                                hr_shiftdetails.End_Time
                            FROM 
                                hr_employeeshifttimings
                                JOIN hr_shiftdetails 
                                    ON hr_employeeshifttimings.ShiftCode = hr_shiftdetails.Code
                        ) shift ON shift.Emp_No = p.EMP_NO
                        INNER JOIN lcs_hr.hr_city c ON c.Code = p.P_CITY_CODE
                        INNER JOIN lcs_hr.hr_regionalzones rz ON rz.Code = c.RZoneCode
                        INNER JOIN lcs_hr.hr_employeedepartmentdetails ed ON p.EMP_NO = ed.Emp_No AND ed.ToDate IS NULL
                        INNER JOIN lcs_hr.hr_subdepartment d ON ed.DeptCode = d.SDID
                        INNER JOIN lcs_hr.hr_parentdepartment pd ON pd.PDID = d.ParentID
                        LEFT JOIN calendar cal ON cal.date BETWEEN vFromDate AND vToDate
                        WHERE 
                            p.LEFT_DATE IS NULL';
    
    -- Convert input dates to proper date format
    SET vFromDate = STR_TO_DATE(pfromDate, "%d/%m/%Y");
    SET vToDate = STR_TO_DATE(ptoDate, "%d/%m/%Y");

    -- Dynamically append conditions to the query based on input parameters
    IF (pZoneId <> '') THEN
        SET query_str = CONCAT(query_str, ' AND rz.Code = "', pZoneId, '"');
    END IF;

    IF (pCityId <> '') THEN
        SET query_str = CONCAT(query_str, ' AND c.Code = "', pCityId, '"');
    END IF;

    IF (pDeptId <> 0) THEN
        SET query_str = CONCAT(query_str, ' AND pd.PDID = ', pDeptId);
    END IF;

    IF (pSubDeptId <> 0) THEN
        SET query_str = CONCAT(query_str, ' AND d.SDID = ', pSubDeptId);
    END IF;

    IF (pEmpNo <> '') THEN
        SET query_str = CONCAT(query_str, ' AND p.EMP_NO = "', pEmpNo, '"');
    END IF;

    IF (VP <> 0) THEN
        SET query_str = CONCAT(query_str, ' AND ma_in.ViaProcedure = ', VP);
    END IF;

    -- Prepare and execute the dynamic query
   PREPARE sql_query FROM @query;
 EXECUTE sql_query;


END */$$
DELIMITER ;

/* Procedure structure for procedure `AttNewForLeftEmployee` */

/*!50003 DROP PROCEDURE IF EXISTS  `AttNewForLeftEmployee` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `AttNewForLeftEmployee`(
    IN pZoneId VARCHAR(100),
    IN pCityId VARCHAR(100),
    IN pDeptId INT,
    IN pSubDeptId INT,
    IN pEmpNo VARCHAR(100),
    IN pfromDate VARCHAR(20),
    IN ptoDate VARCHAR(20),
    IN VP INT,
    IN pUserID VARCHAR(50)
)
BEGIN
    SET @query = '';

    -- Build the dynamic query
    SET @query = CONCAT(
        'WITH RECURSIVE calendar AS (
            SELECT STR_TO_DATE(''', pfromDate, ''', ''%d/%m/%Y'') AS cal_date
            UNION ALL
            SELECT DATE_ADD(cal_date, INTERVAL 1 DAY)
            FROM calendar
            WHERE cal_date < STR_TO_DATE(''', ptoDate, ''', ''%d/%m/%Y'')
        )
        SELECT DISTINCT
            p.EMP_NO AS ID,
            p.NAME AS Name,
            p.NIC_NO AS CNIC,
            p.CELL_CONTACT_1 AS Cell_No,
            rz.FullName AS Zone,
            pd.PDName AS Department,
            d.FullName As SubDepartment,
            c.FullName AS Location,
            shift.Name AS `Shift_Timing`,
            shift.TotalHours AS `Shift_Hours`,
            DATE_FORMAT(p.APPOINT_DATE, ''%d-%b-%Y'') AS `Joining_Date`,
            DATE_FORMAT(cal.cal_date, ''%a %b %d, %Y'') AS `Date`,
            MIN(DATE_FORMAT(ma_in.CreationDate, ''%h:%i %p'')) AS `Time_In`,
            MAX(DATE_FORMAT(ma_out.CreationDate, ''%h:%i %p'')) AS `Time_Out`,
            Day(LAST_DAY(Cal.Cal_Date)) AS Days_In_Month,

            -- Hours Worked Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND MAX(ma_out.CreationDate) IS NOT NULL THEN
                    TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate))
                ELSE NULL
            END AS `Hours_Worked`,

          

            -- Half Day Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND TIME(MIN(ma_in.CreationDate)) > ADDTIME(shift.Start_Time, ''02:00:00'') THEN 1
                WHEN MAX(ma_out.CreationDate) IS NOT NULL AND TIME(MAX(ma_out.CreationDate)) < SUBTIME(shift.End_Time, ''02:00:00'') THEN 1
                ELSE 0
            END AS `Half_Day`,

            -- Early Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND TIME(MIN(ma_in.CreationDate)) < ''09:15:00'' THEN 1
                ELSE 0
            END AS `Early_Come`,
		
			  -- Late Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND TIME(MIN(ma_in.CreationDate)) > ''09:15:00'' THEN 1
                ELSE 0
            END AS `Late_Comming`,
		
			 CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL AND TIME(MIN(ma_in.CreationDate)) < ''05:00:00'' THEN 1
                ELSE 0
            END AS `Early_Go`,
		
            -- Overtime Calculation
  CASE
    WHEN MIN(ma_in.CreationDate) IS NOT NULL AND MAX(ma_out.CreationDate) IS NOT NULL THEN
        CASE
            WHEN TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate)) > SEC_TO_TIME(shift.TotalHours * 3600) THEN
                TIME_TO_SEC(
                    TIMEDIFF(
                        TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate)),
                        SEC_TO_TIME(shift.TotalHours * 3600)
                    )
                )
            ELSE 0
        END
    ELSE 0
END AS `ExtraHrsInSeconds`,
CASE
    WHEN MIN(ma_in.CreationDate) IS NOT NULL AND MAX(ma_out.CreationDate) IS NOT NULL THEN
        CASE
            WHEN TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate)) > SEC_TO_TIME(shift.TotalHours * 3600) THEN
                TIME_TO_SEC(
                    TIMEDIFF(
                        TIMEDIFF(MAX(ma_out.CreationDate), MIN(ma_in.CreationDate)),
                        SEC_TO_TIME(shift.TotalHours * 3600)
                    )
                ) / 3600
            ELSE 0
        END
    ELSE 0
END AS `ExtraHrsInHours`,


            -- Absent Calculation
            CASE
                WHEN MIN(ma_in.CreationDate) IS NULL AND MAX(ma_out.CreationDate) IS NULL THEN 1
                ELSE 0
            END AS `Absent`,

            -- Sunday Calculation
            CASE
                WHEN DAYNAME(cal.cal_date) = ''Sunday'' THEN 1
                ELSE 0
            END AS `Is_Sunday`,

            -- Missing TimeIn Calculation
            CASE
                WHEN DAYNAME(cal.cal_date) != ''Sunday'' AND MIN(ma_in.CreationDate) IS NULL THEN 1
                ELSE 0
            END AS `Missing_TimeIn`,

            -- Missing TimeOut Calculation
            CASE
                WHEN DAYNAME(cal.cal_date) != ''Sunday'' AND MAX(ma_out.CreationDate) IS NULL THEN 1
                ELSE 0
            END AS `Missing_TimeOut`,
            
            CASE
                WHEN MIN(ma_in.CreationDate) IS NOT NULL OR MAX(ma_out.CreationDate) IS NOT NULL THEN 1
                ELSE 0
            END AS `Present`

        FROM 
            calendar cal
            CROSS JOIN lcs_hr.hr_employeepersonaldetail p
            LEFT JOIN lcs_hr.hr_mobileappattendence ma_in 
                ON p.EMP_NO = ma_in.EmpNo 
                AND ma_in.CheckType = ''I'' 
                AND DATE(ma_in.CreationDate) = cal.cal_date
            LEFT JOIN lcs_hr.hr_mobileappattendence ma_out 
                ON p.EMP_NO = ma_out.EmpNo 
                AND ma_out.CheckType = ''O'' 
                AND DATE(ma_out.CreationDate) = cal.cal_date
            LEFT JOIN (
                SELECT DISTINCT 
                    hr_employeeshifttimings.Emp_No,
                    hr_shiftdetails.TotalHours,
                    hr_shiftdetails.Name,
                    hr_shiftdetails.Start_Time,
                    hr_shiftdetails.End_Time
                FROM 
                    hr_employeeshifttimings
                    JOIN hr_shiftdetails 
                        ON hr_employeeshifttimings.ShiftCode = hr_shiftdetails.Code
            ) shift ON shift.Emp_No = p.EMP_NO
            INNER JOIN lcs_hr.hr_city c ON c.Code = p.P_CITY_CODE
            INNER JOIN lcs_hr.hr_regionalzones rz ON rz.Code = c.RZoneCode
            INNER JOIN lcs_hr.hr_employeedepartmentdetails ed 
                ON p.EMP_NO = ed.Emp_No 
            INNER JOIN lcs_hr.hr_subdepartment d ON ed.DeptCode = d.SDID
            INNER JOIN lcs_hr.hr_parentdepartment pd ON pd.PDID = d.ParentID
            
            WHERE P.LEFT_DATE IS NOT NULL
 '
    );

    -- Filters
    IF (pZoneId <> '') THEN
        SET @query = CONCAT(@query, ' AND rz.Code = ''', pZoneId, ''' ');
    END IF;

    IF (pCityId <> '') THEN
        SET @query = CONCAT(@query, ' AND c.Code = ''', pCityId, ''' ');
    END IF;

    IF (pDeptId <> 0) THEN
        SET @query = CONCAT(@query, ' AND pd.PDID = ', pDeptId, ' ');
    END IF;

    IF (pSubDeptId <> 0) THEN
        SET @query = CONCAT(@query, ' AND d.SDID = ', pSubDeptId, ' ');
    END IF;

    IF (pEmpNo <> '') THEN
        SET @query = CONCAT(@query, ' AND p.EMP_NO = ''', pEmpNo, ''' ');
    END IF;

    IF (VP <> 0) THEN
        SET @query = CONCAT(@query, ' AND ma_in.ViaProcedure = ', VP, ' ');
    END IF;

    -- Finalizing the query
    SET @query = CONCAT(@query, ' GROUP BY p.EMP_NO, cal.cal_date ORDER BY p.EMP_NO, cal.cal_date');

    -- Execute the dynamic query
    PREPARE sql_query FROM @query;
    EXECUTE sql_query;
    DEALLOCATE PREPARE sql_query;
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

/* Procedure structure for procedure `delete_hr_closeprocesses_loop` */

/*!50003 DROP PROCEDURE IF EXISTS  `delete_hr_closeprocesses_loop` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`erpapp`@`%` PROCEDURE `delete_hr_closeprocesses_loop`()
BEGIN
    WHILE TRUE DO
    
        DELETE FROM `hr_closeprocesses`
        WHERE `year` = 2026
        AND `Month` = 2;

        DO SLEEP(20);

    END WHILE;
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

/* Procedure structure for procedure `GetEmployeeExtrasFixed` */

/*!50003 DROP PROCEDURE IF EXISTS  `GetEmployeeExtrasFixed` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `GetEmployeeExtrasFixed`(IN empno VARCHAR(14))
BEGIN
    SELECT * 
    FROM hr_employee_extras_fixed a
    WHERE a.Extra_TypeID = 33 
    AND a.Emp_no = empno;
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

/* Procedure structure for procedure `GetRecoveryPersonByStationId` */

/*!50003 DROP PROCEDURE IF EXISTS  `GetRecoveryPersonByStationId` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `GetRecoveryPersonByStationId`(
	IN station_id INT
	)
BEGIN
	
				
		    SELECT 
		    c.FullName AS City,
		    c.station_id,
		    a.EMP_NO,
		    a.NAME,
		    j.FullName Designation
		    
		     FROM lcs_hr.hr_employeepersonaldetail a 
		     INNER JOIN lcs_hr.hr_city c ON a.P_CITY_CODE=c.Code
		    INNER JOIN lcs_hr.hr_employeejobdetails jd ON a.EMP_NO = jd.Emp_No AND jd.EffectiveTo IS NULL
		    INNER JOIN lcs_hr.hr_jobs j ON jd.JobCode=j.Code
		WHERE 
		1=1
		AND a.LEFT_DATE IS NULL    
		AND c.station_id=station_id
		AND j.Code IN 
		(
		-- Recovery
		   80,116,122,218,382,389,418,456,563,607,608,629
		) ;

	END */$$
DELIMITER ;

/* Procedure structure for procedure `GetSalesPersonByStationId` */

/*!50003 DROP PROCEDURE IF EXISTS  `GetSalesPersonByStationId` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `GetSalesPersonByStationId`(
	IN station_id INT
	)
BEGIN
	
				
		    SELECT 
		    c.FullName AS City,
		    c.station_id,
		    a.EMP_NO,
		    a.NAME,
		    j.FullName Designation
		    
		     FROM lcs_hr.hr_employeepersonaldetail a 
		     INNER JOIN lcs_hr.hr_city c ON a.P_CITY_CODE=c.Code
		    INNER JOIN lcs_hr.hr_employeejobdetails jd ON a.EMP_NO = jd.Emp_No AND jd.EffectiveTo IS NULL
		    INNER JOIN lcs_hr.hr_jobs j ON jd.JobCode=j.Code
		WHERE 
		1=1
		AND a.LEFT_DATE IS NULL    
		AND c.station_id=station_id
		AND j.Code IN 
		(
		-- Sales
		9,19,63,79,80,169,172,173,174,194,234,240,299,300,302,393,423,424,447,448,461,471,501,534,553,561,562,575,596,608,626,633,635,681
		) ;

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

/* Procedure structure for procedure `InsertCodReturnShipments` */

/*!50003 DROP PROCEDURE IF EXISTS  `InsertCodReturnShipments` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `InsertCodReturnShipments`(
    IN p_year INT, 
    IN p_month INT, 
    IN p_arivalDest VARCHAR(50),
    IN p_courierId INT,
    IN p_ac VARCHAR(255),
    IN p_pn VARCHAR(255),
    IN p_rn VARCHAR(255),
    IN p_nr VARCHAR(255),
    IN p_dv DECIMAL(10,2),
    IN p_createdBy VARCHAR(255),
    IN p_createdDate DATETIME
)
BEGIN
    INSERT INTO `lcs_hr`.`cod_returnshipments`
    VALUES (p_year, p_month, p_arivalDest, p_courierId, p_ac, p_pn, p_rn, p_nr, 0, 0, 0, 0, p_dv, 0, p_createdBy, p_createdDate);
END */$$
DELIMITER ;

/* Procedure structure for procedure `InsertHRAllCodConsignment` */

/*!50003 DROP PROCEDURE IF EXISTS  `InsertHRAllCodConsignment` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `InsertHRAllCodConsignment`(
    IN p_CN_Number VARCHAR(50),
    IN p_Arivl_Dest VARCHAR(50),
    IN p_Cour_id INT,
    IN p_Cour_Date DATE,
    IN p_Cour_Time TIME,
    IN p_Activity_Date DATE,
    IN p_STATUS VARCHAR(50),
    IN p_Company_Id INT,
    IN p_Order_Id INT,
    IN p_Client_Id INT,
    IN p_YEAR INT,
    IN p_MONTH INT,
    IN p_createdBy VARCHAR(255)
)
BEGIN
    INSERT INTO `lcs_hr`.`hr_all_cod_consignment`
    (CN_Number, Arivl_Dest, Cour_id, Cour_Date, Cour_Time, Activity_Date, STATUS, Company_Id, Order_Id, Client_Id, YEAR, MONTH, createdBy)
    VALUES
    (p_CN_Number, p_Arivl_Dest, p_Cour_id, p_Cour_Date, p_Cour_Time, p_Activity_Date, p_STATUS, p_Company_Id, p_Order_Id, p_Client_Id, p_YEAR, p_MONTH, p_createdBy);
END */$$
DELIMITER ;

/* Procedure structure for procedure `InsertHRCodConsignments` */

/*!50003 DROP PROCEDURE IF EXISTS  `InsertHRCodConsignments` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `InsertHRCodConsignments`(
    IN p_year INT, 
    IN p_month INT, 
    IN p_cn VARCHAR(50),
    IN p_arivalDest VARCHAR(50),
    IN p_courierId INT,
    IN p_courierDate DATE,
    IN p_deliveryDate DATE,
    IN p_deliveryTime TIME,
    IN p_NoOfPieces INT,
    IN p_weight DECIMAL(10,2),
    IN p_reason VARCHAR(255),
    IN p_receiver VARCHAR(255),
    IN p_BH_RMK VARCHAR(255),
    IN p_cnType VARCHAR(50),
    IN p_cnStatus VARCHAR(50),
    IN p_cr_Amount DECIMAL(10,2),
    IN p_cr_EntryDate DATE,
    IN p_cr_DepositSlip VARCHAR(255),
    IN p_cr_Mode VARCHAR(50),
    IN p_dateDif INT,
    IN p_isPrepaid BOOLEAN,
    IN p_createdDate DATETIME,
    IN p_createdBy VARCHAR(255)
)
BEGIN
    INSERT INTO `lcs_hr`.`hr_cod_consignments`
    VALUES (
        p_year, p_month, p_cn, p_arivalDest, p_courierId, p_courierDate, p_deliveryDate, p_deliveryTime, 
        p_NoOfPieces, p_weight, p_reason, p_receiver, p_BH_RMK, p_cnType, p_cnStatus, p_cr_Amount, 
        p_cr_EntryDate, p_cr_DepositSlip, p_cr_Mode, p_dateDif, p_isPrepaid, 0, NULL, p_createdDate, p_createdBy
    );
END */$$
DELIMITER ;

/* Procedure structure for procedure `Insert_hr_penalty_fine_CarryForward` */

/*!50003 DROP PROCEDURE IF EXISTS  `Insert_hr_penalty_fine_CarryForward` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`erpapp`@`%` PROCEDURE `Insert_hr_penalty_fine_CarryForward`(
    IN p_emp_No VARCHAR(50),
    IN p_city INT,
    IN p_amt DECIMAL(15,2),
    IN p_fineDate DATE,
    IN p_createdBy VARCHAR(50),
    IN p_createdDate DATETIME
)
BEGIN
    DECLARE v_CID VARCHAR(6);

    -- Step 1: Delete old record if it exists
    DELETE FROM hr_penalty_fine
    WHERE CODE = p_emp_No
      AND Remarks = 'Carry Forward'
      AND DATE(FineDate) = p_fineDate;

    -- Step 2: Generate new CID (max ID + 1, padded to 6 digits)
    SELECT RIGHT(CONCAT('000000', COALESCE(MAX(ID), 0) + 1), 6)
    INTO v_CID
    FROM hr_penalty_fine;

    -- Step 3: Insert new record
    INSERT INTO hr_penalty_fine
    VALUES (
        v_CID,        -- ID
        p_emp_No,     -- CODE
        p_city,       -- city_id
        'E',          -- fixed value
        1,            -- fixed value
        p_fineDate,   -- FineDate
        'Carry Forward', -- Remarks
        p_createdBy,  -- CreatedBy
        p_createdDate,-- CreatedDate
        NULL,         -- UpdatedBy
        NULL,         -- UpdatedDate
        p_amt         -- Amount
    );
END */$$
DELIMITER ;

/* Procedure structure for procedure `Insert_hr_salaryprocessed_dtl` */

/*!50003 DROP PROCEDURE IF EXISTS  `Insert_hr_salaryprocessed_dtl` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`erpapp`@`%` PROCEDURE `Insert_hr_salaryprocessed_dtl`(
    IN pSalaryYear INT,
    IN pSalaryMonth INT,
    IN pEmp_No VARCHAR(42),
    IN pDescription VARCHAR(900),
    IN pAmount DECIMAL(14,2),
    IN pDeduction_Type VARCHAR(6),
    IN pType VARCHAR(3),
    IN pAllow_Code VARCHAR(135),
    IN pGlCode VARCHAR(135)
)
BEGIN
    -- First delete existing record with same identifiers
    DELETE FROM lcs_hr.hr_salaryprocessed_dtl
    WHERE SalaryYear = pSalaryYear
      AND SalaryMonth = pSalaryMonth
      AND emp_no = pEmp_No
and Allow_Code = pAllow_Code   
      ;
      

    -- Then insert new record
    INSERT INTO lcs_hr.hr_salaryprocessed_dtl (
        SalaryYear,
        SalaryMonth,
        emp_no,
        Description,
        Amount,
        Deduction_Type,
        TYPE,
        Allow_Code,
        glcode
    )
    VALUES (
        pSalaryYear,
        pSalaryMonth,
        pEmp_No,
        pDescription,
        pAmount,
        pDeduction_Type,
        pType,
        pAllow_Code,
        pGlCode
    );
END */$$
DELIMITER ;

/* Procedure structure for procedure `Killing` */

/*!50003 DROP PROCEDURE IF EXISTS  `Killing` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `Killing`()
BEGIN

DECLARE KilledIDs LONGTEXT;

SET KilledIDs = '';

SET @v_counter = 0;

SET @a = (SELECT CONCAT('KILL ', id, ';') AS id FROM INFORMATION_SCHEMA.PROCESSLIST WHERE command = 'Sleep' LIMIT 1);

SET KilledIDs = CONCAT(KilledIDs, ' ', @a);



WHILE @a IS NOT NULL DO

	PREPARE sql_query FROM @a;

	EXECUTE sql_query;    

    SET @a = (SELECT CONCAT('KILL ', id, ';') AS id FROM INFORMATION_SCHEMA.PROCESSLIST WHERE command = 'Sleep' LIMIT 1);	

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

/* Procedure structure for procedure `proc_get_hum_leopards_user_role_mapping_sync` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_get_hum_leopards_user_role_mapping_sync` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `proc_get_hum_leopards_user_role_mapping_sync`(
  IN sys_date_From DATETIME,
  IN sys_date_To DATETIME
)
BEGIN
  SELECT
    a.EmpNo,
    r.RouteCode,
    c.station_id,
    -- ro.RoleName,
     r.LocationId
  FROM
    hum_leopards.user_role_mapping a
    INNER JOIN lcs_hr.hr_employeeroutecode r
      ON a.EmpNo = r.Emp_No
    INNER JOIN lcs_hr.hr_city c
      ON r.citycode = c.Code
    INNER JOIN hum_leopards.roles ro
      ON a.RoleId = ro.RoleId
  WHERE a.RoleId = 12
    AND a.IsActive = 1
    AND r.ToDate IS NULL
/*    
     r.fromDate >= '2025-01-30 00:00:00'
    OR (
      ToDate BETWEEN sys_date_From
      AND sys_date_To
    ) 
    */
    ;
    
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
                WHERE Created_Date >= '2025-08-01 00:00:00'
		OR (Updated_Date BETWEEN sys_date_From AND sys_date_To);
END */$$
DELIMITER ;

/* Procedure structure for procedure `proc_get_lcs_hr_hr_employeeroutecode_sync` */

/*!50003 DROP PROCEDURE IF EXISTS  `proc_get_lcs_hr_hr_employeeroutecode_sync` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `proc_get_lcs_hr_hr_employeeroutecode_sync`(IN sys_date_From DATETIME,IN sys_date_To DATETIME)
BEGIN
                SELECT CODE,RouteCode,citycode,LocationId,Emp_No,FromDate,ToDate,Comments,
	CodeType,RBIExclude,CreatedBy,Created_Date,UpdatedBy,Updated_Date
                FROM lcs_hr.hr_employeeroutecode
                     WHERE 
			Created_Date >= '2025-07-21 00:00:00'
		    OR (Updated_Date BETWEEN sys_date_From AND sys_date_To);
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

/* Procedure structure for procedure `sp_cash_adjustment_current_month` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_cash_adjustment_current_month` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`erpapp`@`%` PROCEDURE `sp_cash_adjustment_current_month`()
BEGIN

    SELECT 
YEAR(CURDATE())AS YEAR,
MONTH(CURDATE()) AS MONTH,
t.Emp_No AS Emp_No,
-- t.Station_id,
-- t.cour_id,
SUM(t.Adjustment) AS Adjustment_Amount,
COUNT(t.CN_Number) AS CN_Count,
t.City_Code,
'Cash Adjustment' AS COMMENT,
2 as Adjusment_Type_id
  FROM (

SELECT  
distinct
c.cn_number,
c.billing_date,
c.Station_id,
c.Station,
c.cour_id,
d.Leopard_id,
c.no_of_peices,
c.weight AS Old_Weight,
d.weight AS New_Weight,
c.Weight_KG AS Old_Weight_KG,
d.Weight_KG AS New_Weight_KG,
c.Weight_Bucket AS Old_Weight_Bucket,
d.Weight_Bucket AS New_Weight_Bucket,
c.Shipment_id AS Old_Shipment_id,
d.shipment_id AS New_Shipment_id,
c.shipment_type AS Old_shipment_type,
d.shipment_type AS New_shipment_type,
c.Insurance_Rate AS Old_Insurance_Rate,
d.Insurance_Rate AS New_Insurance_Rate,
c.Insurance_Premium_Amt AS Old_Insurance_Premium_Amt,
d.Insurance_Premium_Amt AS New_Insurance_Premium_Amt,
c.Gross_Amount AS Old_Gross_Amount,
d.Gross_Amount AS New_Gross_Amount,
c.status AS Old_status,
d.Station AS New_status,
ci.CODE AS City_Code,
r.Emp_No,
c.Commission_Rate AS Old_Commission_Rate,
d.Commission_Rate AS New_Commission_Rate,
c.BaseCommission AS Old_BaseCommission,
d.BaseCommission AS New_BaseCommission,
c.TotalCommission AS Old_TotalCommission,
d.TotalCommission AS New_TotalCommission,

  (d.TotalCommission-c.TotalCommission) AS Commission_Variance, 
  
      (d.TotalCommission-c.TotalCommission) AS Adjustment
 FROM lcs_hr.hr_cash_consignments c
 -- INNER JOIN lcs_hr.hr_cash_consignments_dump d
  INNER JOIN lcs_hr.hr_cash_consignments_dump_jan d
 ON c.cn_number = d.cn_number
 LEFT JOIN lcs_hr.hr_city ci ON c.Station_id = ci.station_id 
 LEFT JOIN lcs_hr.hr_employeeroutecode r ON ci.Code = r.citycode AND c.cour_id = r.RouteCode AND r.ToDate IS NULL
WHERE 1=1 
 AND c.billing_date BETWEEN '2025-12-21' AND '2026-01-20'
 -- AND c.Station_id = 00789
    AND r.Emp_No IS NOT NULL
   -- AND (d.TotalCommission-c.TotalCommission)<0  
   AND (
        (d.TotalCommission-c.TotalCommission) > 0
     OR (d.TotalCommission-c.TotalCommission) < 0
    )


      ) t
    GROUP BY t.Emp_No
    
  ;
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
    SELECT *, 
    IF((CurrentMonth - PreviousMonth) < 5000, (CurrentMonth - PreviousMonth), 0) AS `Friction<5000`,
    IF((CurrentMonth - PreviousMonth) > 5000, (CurrentMonth - PreviousMonth), 0) AS `Friction>5000`,
    '''' AS Remarks 
    FROM (
        SELECT z.`FullName` AS Zone, c.`FullName` AS City, p.`EMP_NO`, p.`NAME`, pd.`PDName` AS P_Dept, d.FullName AS Sub_Department,
        Cour_id,
        IFNULL(SUM(CommAmountMonth1), 0) AS PreviousMonth,
        IFNULL(SUM(CommAmountMonth2), 0) AS CurrentMonth
        FROM `lcs_hr`.`hr_employeepersonaldetail` p
        LEFT JOIN lcs_hr.hr_employeedepartmentdetails ed ON p.EMP_NO = ed.Emp_No AND ed.ToDate IS NULL
        LEFT JOIN lcs_hr.`hr_subdepartment` d ON ed.DeptCode = d.SDID
        INNER JOIN lcs_hr.`hr_parentdepartment` pd ON pd.`PDID` = d.`ParentID`
        INNER JOIN `hr_city` c ON c.`Code` = p.`P_CITY_CODE`
        INNER JOIN lcs_hr.`hr_regionalzones` z ON z.`Code` = c.`RZoneCode`
        INNER JOIN (
            SELECT
                tbl.Emp_no AS Emp_no,
                tbl.Commyear AS Commyear,
                tbl.CommMonth AS CommMonth,
                tbl.CityId AS CityId,
                tbl.CommAmountMonth1,
                tbl.CommAmountMonth2,
                tbl.Cour_id AS Cour_id
            FROM (
                SELECT
                    sd.emp_no AS Emp_no,
                    sd.Year AS Commyear,
                    sd.Month AS CommMonth,
                    sd.citycode AS CityId,

                    IFNULL(
                        IF(
                            STR_TO_DATE(CONCAT(sd.Year, "-", sd.Month, "-01"), "%Y-%m-%d") = STR_TO_DATE(''', pFirstmonth, ''', "%Y-%m-%d"),     
                            IFNULL(SUM(
                                sd.DOM_CREDIT + sd.LOCAL_CREDIT + sd.LOCAL_DLD + sd.DomesticDelivery +
                                sd.INTL_CREDIT + sd.COD + sd.OVERNIGHT + sd.YB1KG + sd.YB2KG + sd.YB5KG +
                                sd.YB10KG + sd.YB15KG + sd.YB25KG + sd.FLAYER + sd.DETAIN + sd.OVERLAND +
                                sd.PREPAID + sd.LOVELINE + sd.INTL_CASH + sd.OLE_Credit_Booking + 
                                sd.OLE_Dispatch_Proper + sd.OLE_Transit_Dispatch + sd.OLE_Delivery_OPS + 
                                sd.OLE_Delivery + sd.MOFA_OTO + sd.MOFA_OTD + sd.Rms_Cod_Booking +
                                
				IFNULL(sd.AllInOne, 0) + IFNULL(sd.DocumnetCare, 0) + IFNULL(sd.MTD, 0) + 
				IFNULL(sd.VAS, 0) + IFNULL(sd.IntlDox, 0) + IFNULL(sd.IntlEconomy, 0) + 
				IFNULL(sd.IntlParcel, 0) + IFNULL(sd.ONUpto1kg, 0) + IFNULL(sd.ONAbove1kg, 0) + 
				IFNULL(sd.ONUpto1kgRetailCOD, 0) + IFNULL(sd.ONAbove1kgRetailCOD, 0) + 
				IFNULL(sd.EconomyRetail, 0) + IFNULL(sd.YB1KGRetail, 0) + IFNULL(sd.YB2KGRetail, 0) + 
				IFNULL(sd.YB5KGRetail, 0) + IFNULL(sd.YB10KGRetail, 0) + IFNULL(sd.YB15KGRetail, 0) + 
				IFNULL(sd.YB25KGRetail, 0) + IFNULL(sd.MyCollect, 0) + IFNULL(sd.Attestation, 0) +

                                
                                sd.CEB_UpTo_2Kg + sd.CEB_Above_2Kg + sd.Cor_Economy_Booking +
                                sd.Cor_Ole_Booking + 
                                
				IFNULL(sd.CEB_Upto_2KG_Exis, 0) + 
				IFNULL(sd.CEB_Upto_2KG_New, 0) + 
				IFNULL(sd.CEB_Above_2Kg_Exis, 0) + 
				IFNULL(sd.CEB_Above_2Kg_New, 0) + 
				IFNULL(sd.ECON_Credit_Booking_Exis, 0) + 
				IFNULL(sd.ECON_Credit_Booking_New, 0) + 
				IFNULL(sd.OLE_CORP_Booking_Exis, 0) + 
				IFNULL(sd.OLE_CORP_Booking_New, 0) + 
				IFNULL(sd.Project_Local_Exis, 0) + 
				IFNULL(sd.Project_Local_New, 0) + 
				IFNULL(sd.Project_Domestic_Exis, 0) + 
				IFNULL(sd.Project_Domestic_New, 0) +

                                
                                sd.CASH_EXP_BKG_UpTo_2Kg + sd.CASH_EXP_BKG_Above_2Kg +
                                sd.CASH_Leop_BOX_Above_2Kg + sd.CASH_Economy_Booking + sd.CASH_OLE_Booking +
                                
                                IFNULL(sd.Credit_Debit_Card, 0) + IFNULL(sd.ECommerce_Zero_COD, 0) +
                                IFNULL(sd.Passport, 0) + IFNULL(sd.CNIC_Card, 0) +
                                IFNULL(sd.Return_E_Com, 0) + IFNULL(sd.Pickup_Leopard, 0) +
                                sd.COD_Bonus - 
                                sd.COD_Deduction +
                                sd.SOA + sd.Utility_Bill + sd.General_Light_Delivery + sd.General_Heavy_Delivery +
                                sd.MTD_Delivery + sd.Giftwifts_Delivery + sd.Ecom_overall_SR_Bonus
                                
                            ), 0.00), 0.00
                        ), 0.00
                    ) AS CommAmountMonth1,

                    IFNULL(
                        IF(
                            STR_TO_DATE(CONCAT(sd.Year, "-", sd.Month, "-01"), "%Y-%m-%d") = STR_TO_DATE(''', pSecMonth, ''', "%Y-%m-%d"),
                            IFNULL(SUM(
                                sd.DOM_CREDIT + sd.LOCAL_CREDIT + sd.LOCAL_DLD + sd.DomesticDelivery +
                                sd.INTL_CREDIT + sd.COD + sd.OVERNIGHT + sd.YB1KG + sd.YB2KG + sd.YB5KG +
                                sd.YB10KG + sd.YB15KG + sd.YB25KG + sd.FLAYER + sd.DETAIN + sd.OVERLAND +
                                sd.PREPAID + sd.LOVELINE + sd.INTL_CASH + sd.OLE_Credit_Booking + 
                                sd.OLE_Dispatch_Proper + sd.OLE_Transit_Dispatch + sd.OLE_Delivery_OPS + 
                                sd.OLE_Delivery + sd.MOFA_OTO + sd.MOFA_OTD + sd.Rms_Cod_Booking +
                                
                                IFNULL(sd.AllInOne, 0) + IFNULL(sd.DocumnetCare, 0) + IFNULL(sd.MTD, 0) + 
				IFNULL(sd.VAS, 0) + IFNULL(sd.IntlDox, 0) + IFNULL(sd.IntlEconomy, 0) + 
				IFNULL(sd.IntlParcel, 0) + IFNULL(sd.ONUpto1kg, 0) + IFNULL(sd.ONAbove1kg, 0) + 
				IFNULL(sd.ONUpto1kgRetailCOD, 0) + IFNULL(sd.ONAbove1kgRetailCOD, 0) + 
				IFNULL(sd.EconomyRetail, 0) + IFNULL(sd.YB1KGRetail, 0) + IFNULL(sd.YB2KGRetail, 0) + 
				IFNULL(sd.YB5KGRetail, 0) + IFNULL(sd.YB10KGRetail, 0) + IFNULL(sd.YB15KGRetail, 0) + 
				IFNULL(sd.YB25KGRetail, 0) + IFNULL(sd.MyCollect, 0) + IFNULL(sd.Attestation, 0) +
                                
                                sd.CEB_UpTo_2Kg + sd.CEB_Above_2Kg + sd.Cor_Economy_Booking +
                                sd.Cor_Ole_Booking + 
                                
                                IFNULL(sd.CEB_Upto_2KG_Exis, 0) + 
				IFNULL(sd.CEB_Upto_2KG_New, 0) + 
				IFNULL(sd.CEB_Above_2Kg_Exis, 0) + 
				IFNULL(sd.CEB_Above_2Kg_New, 0) + 
				IFNULL(sd.ECON_Credit_Booking_Exis, 0) + 
				IFNULL(sd.ECON_Credit_Booking_New, 0) + 
				IFNULL(sd.OLE_CORP_Booking_Exis, 0) + 
				IFNULL(sd.OLE_CORP_Booking_New, 0) + 
				IFNULL(sd.Project_Local_Exis, 0) + 
				IFNULL(sd.Project_Local_New, 0) + 
				IFNULL(sd.Project_Domestic_Exis, 0) + 
				IFNULL(sd.Project_Domestic_New, 0) +
                                
                                sd.CASH_EXP_BKG_UpTo_2Kg + sd.CASH_EXP_BKG_Above_2Kg +
                                sd.CASH_Leop_BOX_Above_2Kg + sd.CASH_Economy_Booking + sd.CASH_OLE_Booking +
                                
                                    IFNULL(sd.Credit_Debit_Card, 0) + IFNULL(sd.ECommerce_Zero_COD, 0) +
                                IFNULL(sd.Passport, 0) + IFNULL(sd.CNIC_Card, 0) +
                                IFNULL(sd.Return_E_Com, 0) + IFNULL(sd.Pickup_Leopard, 0) +
                                sd.COD_Bonus - 
                                sd.COD_Deduction +
                                sd.SOA + sd.Utility_Bill + sd.General_Light_Delivery + sd.General_Heavy_Delivery +
                                sd.MTD_Delivery + sd.Giftwifts_Delivery + sd.Ecom_overall_SR_Bonus
                                
                            ), 0.00), 0.00
                        ), 0.00
                    ) AS CommAmountMonth2,

                    GROUP_CONCAT(`sd`.`Cour_id` SEPARATOR '','') AS `Cour_id`
                FROM lcs_hr.hr_commissionprocess sd
                WHERE 
                    (sd.Year = YEAR(STR_TO_DATE(''', pFirstmonth, ''', "%Y-%m-%d")) AND sd.Month = MONTH(STR_TO_DATE(''', pFirstmonth, ''', "%Y-%m-%d")))
                    OR
                    (sd.Year = YEAR(STR_TO_DATE(''', pSecMonth, ''', "%Y-%m-%d")) AND sd.Month = MONTH(STR_TO_DATE(''', pSecMonth, ''', "%Y-%m-%d")))
                GROUP BY sd.emp_no, sd.Month, sd.Year
            ) tbl
        ) ad ON ad.Emp_no = p.`EMP_NO` AND p.`IsExecutive` = ', pIsExecutive, ' ');

    IF (pzone <> '') THEN
        SET @query = CONCAT(@query, ' AND z.`Code` = ''', pzone, ''' ');
    ELSE
        SET @query = CONCAT(@query, ' AND z.`Code` IN (SELECT `CODE` FROM `hr_regionalzones` WHERE `CODE` IN 
            (SELECT `RZoneCode` FROM `hr_city` WHERE `CODE` IN  
            (SELECT `city_code` FROM `lcs_user_location` WHERE `userid` = ''', pUserID, '''))) ');
    END IF;

    IF (pcity <> '') THEN
        SET @query = CONCAT(@query, ' AND c.`Code` = ''', pcity, ''' ');
    ELSE
        SET @query = CONCAT(@query, ' AND c.`Code` IN (SELECT `city_code` FROM `lcs_user_location` WHERE `userid` = ''', pUserID, ''') ');
    END IF;

    IF (Pdept <> 0) THEN
        SET @query = CONCAT(@query, ' AND pd.`PDID` = ', Pdept, ' ');
    END IF;

    IF (Sdept <> 0) THEN
        SET @query = CONCAT(@query, ' AND d.SDID = ', Sdept, ' ');
    END IF;

    SET @query = CONCAT(@query, ' GROUP BY p.`EMP_NO`) AS xb WHERE (xb.CurrentMonth <> 0 OR xb.PreviousMonth <> 0) ');

 
 
 PREPARE sql_query FROM @query;
 EXECUTE sql_query;
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_getcommissiondatatwomonths_Staging` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_getcommissiondatatwomonths_Staging` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `sp_getcommissiondatatwomonths_Staging`(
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
    SELECT *, 
    IF((CurrentMonth - PreviousMonth) < 5000, (CurrentMonth - PreviousMonth), 0) AS `Friction<5000`,
    IF((CurrentMonth - PreviousMonth) > 5000, (CurrentMonth - PreviousMonth), 0) AS `Friction>5000`,
    '''' AS Remarks 
    FROM (
        SELECT z.`FullName` AS Zone, c.`FullName` AS City, p.`EMP_NO`, p.`NAME`, pd.`PDName` AS P_Dept, d.FullName AS Sub_Department,
        Cour_id,
        IFNULL(SUM(CommAmountMonth1), 0) AS PreviousMonth,
        IFNULL(SUM(CommAmountMonth2), 0) AS CurrentMonth
        FROM `lcs_hr`.`hr_employeepersonaldetail` p
        LEFT JOIN lcs_hr.hr_employeedepartmentdetails ed ON p.EMP_NO = ed.Emp_No AND ed.ToDate IS NULL
        LEFT JOIN lcs_hr.`hr_subdepartment` d ON ed.DeptCode = d.SDID
        INNER JOIN lcs_hr.`hr_parentdepartment` pd ON pd.`PDID` = d.`ParentID`
        INNER JOIN `hr_city` c ON c.`Code` = p.`P_CITY_CODE`
        INNER JOIN lcs_hr.`hr_regionalzones` z ON z.`Code` = c.`RZoneCode`
        INNER JOIN (
            SELECT
                tbl.Emp_no AS Emp_no,
                tbl.Commyear AS Commyear,
                tbl.CommMonth AS CommMonth,
                tbl.CityId AS CityId,
                tbl.CommAmountMonth1,
                tbl.CommAmountMonth2,
                tbl.Cour_id AS Cour_id
            FROM (
                SELECT
                    sd.emp_no AS Emp_no,
                    sd.Year AS Commyear,
                    sd.Month AS CommMonth,
                    sd.citycode AS CityId,

                    IFNULL(
                        IF(
                            STR_TO_DATE(CONCAT(sd.Year, "-", sd.Month, "-01"), "%Y-%m-%d") = STR_TO_DATE(''', pFirstmonth, ''', "%Y-%m-%d"),     
                            IFNULL(SUM(
                                sd.DOM_CREDIT + sd.LOCAL_CREDIT + sd.LOCAL_DLD + sd.DomesticDelivery +
                                sd.INTL_CREDIT + sd.COD + sd.OVERNIGHT + sd.YB1KG + sd.YB2KG + sd.YB5KG +
                                sd.YB10KG + sd.YB15KG + sd.YB25KG + sd.FLAYER + sd.DETAIN + sd.OVERLAND +
                                sd.PREPAID + sd.LOVELINE + sd.INTL_CASH + sd.OLE_Credit_Booking + 
                                sd.OLE_Dispatch_Proper + sd.OLE_Transit_Dispatch + sd.OLE_Delivery_OPS + 
                                sd.OLE_Delivery + sd.MOFA_OTO + sd.MOFA_OTD + sd.Rms_Cod_Booking +
                                
				IFNULL(sd.AllInOne, 0) + IFNULL(sd.DocumnetCare, 0) + IFNULL(sd.MTD, 0) + 
				IFNULL(sd.VAS, 0) + IFNULL(sd.IntlDox, 0) + IFNULL(sd.IntlEconomy, 0) + 
				IFNULL(sd.IntlParcel, 0) + IFNULL(sd.ONUpto1kg, 0) + IFNULL(sd.ONAbove1kg, 0) + 
				IFNULL(sd.ONUpto1kgRetailCOD, 0) + IFNULL(sd.ONAbove1kgRetailCOD, 0) + 
				IFNULL(sd.EconomyRetail, 0) + IFNULL(sd.YB1KGRetail, 0) + IFNULL(sd.YB2KGRetail, 0) + 
				IFNULL(sd.YB5KGRetail, 0) + IFNULL(sd.YB10KGRetail, 0) + IFNULL(sd.YB15KGRetail, 0) + 
				IFNULL(sd.YB25KGRetail, 0) + IFNULL(sd.MyCollect, 0) + IFNULL(sd.Attestation, 0) +

                                
                                sd.CEB_UpTo_2Kg + sd.CEB_Above_2Kg + sd.Cor_Economy_Booking +
                                sd.Cor_Ole_Booking + 
                                
				IFNULL(sd.CEB_Upto_2KG_Exis, 0) + 
				IFNULL(sd.CEB_Upto_2KG_New, 0) + 
				IFNULL(sd.CEB_Above_2Kg_Exis, 0) + 
				IFNULL(sd.CEB_Above_2Kg_New, 0) + 
				IFNULL(sd.ECON_Credit_Booking_Exis, 0) + 
				IFNULL(sd.ECON_Credit_Booking_New, 0) + 
				IFNULL(sd.OLE_CORP_Booking_Exis, 0) + 
				IFNULL(sd.OLE_CORP_Booking_New, 0) + 
				IFNULL(sd.Project_Local_Exis, 0) + 
				IFNULL(sd.Project_Local_New, 0) + 
				IFNULL(sd.Project_Domestic_Exis, 0) + 
				IFNULL(sd.Project_Domestic_New, 0) +

                                
                                sd.CASH_EXP_BKG_UpTo_2Kg + sd.CASH_EXP_BKG_Above_2Kg +
                                sd.CASH_Leop_BOX_Above_2Kg + sd.CASH_Economy_Booking + sd.CASH_OLE_Booking +
                                
                                IFNULL(sd.Credit_Debit_Card, 0) + IFNULL(sd.ECommerce_Zero_COD, 0) +
                                IFNULL(sd.Passport, 0) + IFNULL(sd.CNIC_Card, 0) +
                                IFNULL(sd.Return_E_Com, 0) + FNULL(sd.Pickup_Leopard, 0) 
                            ), 0.00), 0.00
                        ), 0.00
                    ) AS CommAmountMonth1,

                    IFNULL(
                        IF(
                            STR_TO_DATE(CONCAT(sd.Year, "-", sd.Month, "-01"), "%Y-%m-%d") = STR_TO_DATE(''', pSecMonth, ''', "%Y-%m-%d"),
                            IFNULL(SUM(
                                sd.DOM_CREDIT + sd.LOCAL_CREDIT + sd.LOCAL_DLD + sd.DomesticDelivery +
                                sd.INTL_CREDIT + sd.COD + sd.OVERNIGHT + sd.YB1KG + sd.YB2KG + sd.YB5KG +
                                sd.YB10KG + sd.YB15KG + sd.YB25KG + sd.FLAYER + sd.DETAIN + sd.OVERLAND +
                                sd.PREPAID + sd.LOVELINE + sd.INTL_CASH + sd.OLE_Credit_Booking + 
                                sd.OLE_Dispatch_Proper + sd.OLE_Transit_Dispatch + sd.OLE_Delivery_OPS + 
                                sd.OLE_Delivery + sd.MOFA_OTO + sd.MOFA_OTD + sd.Rms_Cod_Booking +
                                
                                IFNULL(sd.AllInOne, 0) + IFNULL(sd.DocumnetCare, 0) + IFNULL(sd.MTD, 0) + 
				IFNULL(sd.VAS, 0) + IFNULL(sd.IntlDox, 0) + IFNULL(sd.IntlEconomy, 0) + 
				IFNULL(sd.IntlParcel, 0) + IFNULL(sd.ONUpto1kg, 0) + IFNULL(sd.ONAbove1kg, 0) + 
				IFNULL(sd.ONUpto1kgRetailCOD, 0) + IFNULL(sd.ONAbove1kgRetailCOD, 0) + 
				IFNULL(sd.EconomyRetail, 0) + IFNULL(sd.YB1KGRetail, 0) + IFNULL(sd.YB2KGRetail, 0) + 
				IFNULL(sd.YB5KGRetail, 0) + IFNULL(sd.YB10KGRetail, 0) + IFNULL(sd.YB15KGRetail, 0) + 
				IFNULL(sd.YB25KGRetail, 0) + IFNULL(sd.MyCollect, 0) + IFNULL(sd.Attestation, 0) +
                                
                                sd.CEB_UpTo_2Kg + sd.CEB_Above_2Kg + sd.Cor_Economy_Booking +
                                sd.Cor_Ole_Booking + 
                                
                                IFNULL(sd.CEB_Upto_2KG_Exis, 0) + 
				IFNULL(sd.CEB_Upto_2KG_New, 0) + 
				IFNULL(sd.CEB_Above_2Kg_Exis, 0) + 
				IFNULL(sd.CEB_Above_2Kg_New, 0) + 
				IFNULL(sd.ECON_Credit_Booking_Exis, 0) + 
				IFNULL(sd.ECON_Credit_Booking_New, 0) + 
				IFNULL(sd.OLE_CORP_Booking_Exis, 0) + 
				IFNULL(sd.OLE_CORP_Booking_New, 0) + 
				IFNULL(sd.Project_Local_Exis, 0) + 
				IFNULL(sd.Project_Local_New, 0) + 
				IFNULL(sd.Project_Domestic_Exis, 0) + 
				IFNULL(sd.Project_Domestic_New, 0) +
                                
                                sd.CASH_EXP_BKG_UpTo_2Kg + sd.CASH_EXP_BKG_Above_2Kg +
                                sd.CASH_Leop_BOX_Above_2Kg + sd.CASH_Economy_Booking + sd.CASH_OLE_Booking +
                                
                                   IFNULL(sd.Credit_Debit_Card, 0) + IFNULL(sd.ECommerce_Zero_COD, 0) +
                                IFNULL(sd.Passport, 0) + IFNULL(sd.CNIC_Card, 0) +
                                IFNULL(sd.Return_E_Com, 0) + FNULL(sd.Pickup_Leopard, 0) 
                            ), 0.00), 0.00
                        ), 0.00
                    ) AS CommAmountMonth2,

                    GROUP_CONCAT(`sd`.`Cour_id` SEPARATOR '','') AS `Cour_id`
                FROM lcs_hr.hr_commissionprocess sd
                WHERE 
                    (sd.Year = YEAR(STR_TO_DATE(''', pFirstmonth, ''', "%Y-%m-%d")) AND sd.Month = MONTH(STR_TO_DATE(''', pFirstmonth, ''', "%Y-%m-%d")))
                    OR
                    (sd.Year = YEAR(STR_TO_DATE(''', pSecMonth, ''', "%Y-%m-%d")) AND sd.Month = MONTH(STR_TO_DATE(''', pSecMonth, ''', "%Y-%m-%d")))
                GROUP BY sd.emp_no, sd.Month, sd.Year
            ) tbl
        ) ad ON ad.Emp_no = p.`EMP_NO` AND p.`IsExecutive` = ', pIsExecutive, ' ');

    IF (pzone <> '') THEN
        SET @query = CONCAT(@query, ' AND z.`Code` = ''', pzone, ''' ');
    ELSE
        SET @query = CONCAT(@query, ' AND z.`Code` IN (SELECT `CODE` FROM `hr_regionalzones` WHERE `CODE` IN 
            (SELECT `RZoneCode` FROM `hr_city` WHERE `CODE` IN  
            (SELECT `city_code` FROM `lcs_user_location` WHERE `userid` = ''', pUserID, '''))) ');
    END IF;

    IF (pcity <> '') THEN
        SET @query = CONCAT(@query, ' AND c.`Code` = ''', pcity, ''' ');
    ELSE
        SET @query = CONCAT(@query, ' AND c.`Code` IN (SELECT `city_code` FROM `lcs_user_location` WHERE `userid` = ''', pUserID, ''') ');
    END IF;

    IF (Pdept <> 0) THEN
        SET @query = CONCAT(@query, ' AND pd.`PDID` = ', Pdept, ' ');
    END IF;

    IF (Sdept <> 0) THEN
        SET @query = CONCAT(@query, ' AND d.SDID = ', Sdept, ' ');
    END IF;

    SET @query = CONCAT(@query, ' GROUP BY p.`EMP_NO`) AS xb WHERE (xb.CurrentMonth <> 0 OR xb.PreviousMonth <> 0) ');

 
 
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

/* Procedure structure for procedure `Sp_InsertOrUpdate_EmployeeLoanRequest` */

/*!50003 DROP PROCEDURE IF EXISTS  `Sp_InsertOrUpdate_EmployeeLoanRequest` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`erpapp`@`%` PROCEDURE `Sp_InsertOrUpdate_EmployeeLoanRequest`(
    IN p_LR_No VARCHAR(50),
    IN p_Emp_No VARCHAR(50),
    IN p_LoanCode VARCHAR(50),
    IN p_RequestDate DATE,
    IN p_Reason TEXT,
    IN p_RequestAmount DECIMAL(10,2),
    IN p_RequestInstallments INT,
    IN p_AppAuth_PersonName VARCHAR(100),
    IN p_StartDate DATE,
    IN p_Status VARCHAR(1),
    IN p_CreatedBy VARCHAR(50),
    IN p_Created_Date DATETIME,
    IN p_UpdatedBy VARCHAR(50),
    IN p_Updated_Date DATETIME
)
BEGIN
    IF p_Status = 'P' THEN
        INSERT INTO hr_employeeloanrequest (
            LR_No, Emp_No, LoanCode, RequestDate, Reason, RequestAmount, RequestInstallments, 
            AppAuth_PersonName, StartDate, `Status`, CreatedBy, Created_Date, UpdatedBy, Updated_Date
        )
        VALUES (
            p_LR_No, p_Emp_No, p_LoanCode, p_RequestDate, p_Reason, p_RequestAmount, p_RequestInstallments, 
            p_AppAuth_PersonName, p_StartDate, p_Status, p_CreatedBy, p_Created_Date, p_UpdatedBy, p_Updated_Date
        );
    ELSE
        UPDATE hr_employeeloanrequest
        SET 
            Emp_No = p_Emp_No,
            LoanCode = p_LoanCode,
            RequestDate = p_RequestDate,
            Reason = p_Reason,
            RequestAmount = p_RequestAmount,
            RequestInstallments = p_RequestInstallments,
            AppAuth_PersonName = p_AppAuth_PersonName,
            StartDate = p_StartDate,
            `Status` = p_Status,
            UpdatedBy = p_UpdatedBy,
            Updated_Date = p_Updated_Date
        WHERE LR_No = p_LR_No;
    END IF;
END */$$
DELIMITER ;

/* Procedure structure for procedure `Sp_Insert_EmployeeLoanDisbursed` */

/*!50003 DROP PROCEDURE IF EXISTS  `Sp_Insert_EmployeeLoanDisbursed` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`erpapp`@`%` PROCEDURE `Sp_Insert_EmployeeLoanDisbursed`(
    IN p_LD_No VARCHAR(50),
    IN p_LR_No VARCHAR(50),
    IN p_Emp_No VARCHAR(50),
    IN p_LoanCode VARCHAR(50),
    IN p_DisbursedDate DATE,
    IN p_Reason TEXT,
    IN p_DisbursedAmount DECIMAL(10,2),
    IN p_DeductionInstallments INT,
    IN p_DeductionStartDate DATE,
    IN p_AppAuth_PersonName VARCHAR(100),
    IN p_CreatedBy VARCHAR(50),
    IN p_Created_Date DATETIME,
    IN p_UpdatedBy VARCHAR(50),
    IN p_Updated_Date DATETIME
)
BEGIN
	 IF p_LD_No IS NOT NULL THEN
        INSERT INTO hr_employeeloandisbursed (
            LD_No ,LR_No, Emp_No, LoanCode, DisbursedDate, Reason, DisbursedAmount, DeductionInstallments, DeductionStartDate,
            AppAuth_PersonName, CreatedBy, Created_Date, UpdatedBy, Updated_Date
        )
        VALUES (
            p_LD_No, p_LR_No, p_Emp_No, p_LoanCode, p_DisbursedDate, p_Reason, p_DisbursedAmount, p_DeductionInstallments, p_DeductionStartDate,
            p_AppAuth_PersonName, p_CreatedBy, p_Created_Date, p_UpdatedBy, p_Updated_Date
        );
    
    END IF;
END */$$
DELIMITER ;

/* Procedure structure for procedure `sp_rbi_adjustment_current_month` */

/*!50003 DROP PROCEDURE IF EXISTS  `sp_rbi_adjustment_current_month` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`erpapp`@`%` PROCEDURE `sp_rbi_adjustment_current_month`()
BEGIN

    SELECT 
YEAR(CURDATE())AS YEAR,
MONTH(CURDATE()) AS MONTH,
t.Old_Emp_No AS Emp_No,
SUM(t.Adjustment) AS Adjustment_Amount,
COUNT(t.CN_Number) AS CN_Count,
t.City_Code,
'RBI Adjustment' AS COMMENT,
1 AS Adjusment_Type_id
  FROM (

SELECT 
distinct
    a.CN_Number,
    a.Station_id,
    a.Cour_Id,
    a.client_id,
    a.ClientName,
    a.ClientAcntOpen,
    a.ShipmentTypeID,
    a.ShimpmentType,
    a.ShipmentCategory,
    a.WeightSlab,
    a.Total_Amount,
    a.Total_Weight,

    b.CODE AS City_Code,
    a.CodeType,
    a.RBIClinetID,
    a.Emp_No AS Old_Emp_No,
    b.Emp_No AS New_Emp_No,
    a.RBIExclude,

    a.OldRateID AS Old_Rate_Old_ID,
    a.RateID AS New_Rate_Old_ID,
    b.OldRateID AS New_Rate_Old_ID_2,   -- renamed to avoid duplicate alias
    b.RateID AS New_Rate_New_ID,

    a.FinalIncentive AS Old_FinalIncentive,
    b.OldIncentive AS New_Old_Incentive,
    b.FinalIncentive AS New_FinalIncentive,

    (b.FinalIncentive-a.FinalIncentive) AS Commission_Variance,   -- ✅ correct calculation

    CASE
        WHEN a.Emp_No = b.Emp_No THEN 'No'
        ELSE 'Yes'
    END AS Emp_Change,
    (b.FinalIncentive-a.FinalIncentive) AS Adjustment

FROM lcs_hr.hr_rbi_incentive_detail a
INNER JOIN lcs_hr.hr_rbi_incentive_detail_dec b 
        ON a.CN_Number = b.cn_number

WHERE 1=1
-- AND a.CN_Number IN ('SL0126996060')
--    AND a.Total_Amount <> b.Total_Amount
    -- AND a.Emp_No = b.Emp_No
    AND a.Emp_No IS NOT NULL
   
    -- AND (b.FinalIncentive-a.FinalIncentive)<0
    AND (
        (b.FinalIncentive - a.FinalIncentive) > 0
     OR (b.FinalIncentive - a.FinalIncentive) < 0
    )

    
    ) t
    GROUP BY t.Old_Emp_No
    
     ;

END */$$
DELIMITER ;

/* Procedure structure for procedure `SP_UpdateDuplicateDVStatus` */

/*!50003 DROP PROCEDURE IF EXISTS  `SP_UpdateDuplicateDVStatus` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `SP_UpdateDuplicateDVStatus`(
    IN pYear INT,
    IN pMonth INT,
    IN pStations VARCHAR(1000),
    IN FromDate DATE,
    IN ToDate DATE
)
BEGIN

    /* ===============================
       VARIABLE ASSIGNMENT
    =============================== */
    SET @year     = pYear;
    SET @month    = pMonth;
    SET @stations = pStations;

    /* ===============================
       UPDATE FROM COD PREPAID
    =============================== */
    UPDATE hr_all_cod_consignment c
    INNER JOIN cod_prepaid_commission p
            ON p.CN = c.CN_Number
    SET c.Remarks = 'Exclude From KPI'
    WHERE c.MONTH = @month
      AND c.YEAR  = @year
and	FIND_IN_SET(c.`Arivl_Dest`, pStations)

      ;

    /* ===============================
       UPDATE FROM COD UPFRONT
    =============================== */
    UPDATE hr_all_cod_consignment c
    INNER JOIN cod_upfront_nov n
            ON n.CN_Number = c.CN_Number
    SET c.Remarks = 'Exclude From KPI'
    WHERE c.MONTH = @month
      AND c.YEAR  = @year
	AND FIND_IN_SET(c.`Arivl_Dest`, pStations) 
      ;

END */$$
DELIMITER ;

/* Procedure structure for procedure `UpdateCodCommissionRemarks` */

/*!50003 DROP PROCEDURE IF EXISTS  `UpdateCodCommissionRemarks` */;

DELIMITER $$

/*!50003 CREATE DEFINER=`root`@`%` PROCEDURE `UpdateCodCommissionRemarks`(
    IN FromDate DATE,
    IN ToDate   DATE,
    IN StationsID VARCHAR(1000)
)
BEGIN

    /* ==========================================
       UPDATE FROM COD PREPAID COMMISSION
    ========================================== */
    UPDATE hr_cod_consignments c
    INNER JOIN cod_prepaid_commission p
            ON p.CN = c.CN_Number
    SET 
        c.Remarks = 'CN Commission Paid',
        p.IsMatch = TRUE,
        p.IncentiveProcessDate = NOW()
    WHERE 
        c.Cour_date BETWEEN FromDate AND ToDate
         AND FIND_IN_SET(c.Arivl_Dest, StationsID)
        ;

    /* ==========================================
       UPDATE FROM COD UPFRONT
    ========================================== */
    UPDATE hr_cod_consignments c
    INNER JOIN cod_upfront_nov n
            ON n.CN_Number = c.CN_Number
    SET 
        c.Remarks = 'CN Commission Paid'
    WHERE 
        c.Cour_date BETWEEN FromDate AND ToDate
         AND FIND_IN_SET(c.Arivl_Dest, StationsID)
        ;

END */$$
DELIMITER ;

/*Table structure for table `getcommissiondatatwomonths` */

DROP TABLE IF EXISTS `getcommissiondatatwomonths`;

/*!50001 DROP VIEW IF EXISTS `getcommissiondatatwomonths` */;
/*!50001 DROP TABLE IF EXISTS `getcommissiondatatwomonths` */;

/*!50001 CREATE TABLE  `getcommissiondatatwomonths`(
 `Emp_no` varchar(14) ,
 `Commyear` int ,
 `CommMonth` int ,
 `CityId` varchar(3) ,
 `CommAmount` decimal(57,2) ,
 `Cour_id` text 
)*/;

/*Table structure for table `getincrementdatalasttwomonths` */

DROP TABLE IF EXISTS `getincrementdatalasttwomonths`;

/*!50001 DROP VIEW IF EXISTS `getincrementdatalasttwomonths` */;
/*!50001 DROP TABLE IF EXISTS `getincrementdatalasttwomonths` */;

/*!50001 CREATE TABLE  `getincrementdatalasttwomonths`(
 `DeptCode` int ,
 `IncrementAmt` decimal(32,2) ,
 `incMonth` int ,
 `incYear` int 
)*/;

/*Table structure for table `getsalarydatalasttwomonths` */

DROP TABLE IF EXISTS `getsalarydatalasttwomonths`;

/*!50001 DROP VIEW IF EXISTS `getsalarydatalasttwomonths` */;
/*!50001 DROP TABLE IF EXISTS `getsalarydatalasttwomonths` */;

/*!50001 CREATE TABLE  `getsalarydatalasttwomonths`(
 `Emp_no` varchar(14) ,
 `Salaryyear` int ,
 `Salarymonth` int ,
 `Dept` varchar(4) ,
 `currentsalary` decimal(10,4) ,
 `Allowances` decimal(10,4) ,
 `GrossPay` decimal(12,4) 
)*/;

/*Table structure for table `v_getuserprivileges` */

DROP TABLE IF EXISTS `v_getuserprivileges`;

/*!50001 DROP VIEW IF EXISTS `v_getuserprivileges` */;
/*!50001 DROP TABLE IF EXISTS `v_getuserprivileges` */;

/*!50001 CREATE TABLE  `v_getuserprivileges`(
 `ID` varchar(6) ,
 `RoleID` varchar(3) ,
 `MenuID` varchar(3) ,
 `SubMenuID` varchar(3) ,
 `SubmenudetID` varchar(3) ,
 `PageLocation` varchar(137) ,
 `can_View` bit(1) ,
 `can_Insert` bit(1) ,
 `can_Update` bit(1) ,
 `can_Delete` bit(1) 
)*/;

/*Table structure for table `v_getusers` */

DROP TABLE IF EXISTS `v_getusers`;

/*!50001 DROP VIEW IF EXISTS `v_getusers` */;
/*!50001 DROP TABLE IF EXISTS `v_getusers` */;

/*!50001 CREATE TABLE  `v_getusers`(
 `userID` varchar(3) ,
 `username` varchar(20) ,
 `password` varchar(100) ,
 `Name` varchar(50) ,
 `job_desc` varchar(30) ,
 `signature` longblob ,
 `photo` longblob ,
 `active` varchar(1) ,
 `Expiry_date` datetime ,
 `user_role` varchar(3) ,
 `roleDescription` varchar(45) ,
 `Loc_Code` varchar(3) ,
 `locDescription` varchar(135) ,
 `amt_limit` int 
)*/;

/*Table structure for table `vw_hr_employeepersonaldetail` */

DROP TABLE IF EXISTS `vw_hr_employeepersonaldetail`;

/*!50001 DROP VIEW IF EXISTS `vw_hr_employeepersonaldetail` */;
/*!50001 DROP TABLE IF EXISTS `vw_hr_employeepersonaldetail` */;

/*!50001 CREATE TABLE  `vw_hr_employeepersonaldetail`(
 `Emp_no` varchar(14) ,
 `Name` varchar(45) ,
 `Appoint_date` datetime ,
 `Left_date` datetime ,
 `P_city_code` varchar(3) 
)*/;

/*View structure for view getcommissiondatatwomonths */

/*!50001 DROP TABLE IF EXISTS `getcommissiondatatwomonths` */;
/*!50001 DROP VIEW IF EXISTS `getcommissiondatatwomonths` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `getcommissiondatatwomonths` AS select `tbl`.`Emp_no` AS `Emp_no`,`tbl`.`Commyear` AS `Commyear`,`tbl`.`CommMonth` AS `CommMonth`,`tbl`.`CityId` AS `CityId`,`tbl`.`CommAmount` AS `CommAmount`,`tbl`.`Cour_id` AS `Cour_id` from (select `sd`.`emp_no` AS `Emp_no`,`sd`.`Year` AS `Commyear`,`sd`.`Month` AS `CommMonth`,`sd`.`citycode` AS `CityId`,ifnull((sum(((((((((((((((((((((((((((`sd`.`DOM_CREDIT` + `sd`.`LOCAL_CREDIT`) + `sd`.`LOCAL_DLD`) + `sd`.`DomesticDelivery`) + `sd`.`INTL_CREDIT`) + `sd`.`COD`) + `sd`.`OVERNIGHT`) + `sd`.`YB1KG`) + `sd`.`YB2KG`) + `sd`.`YB5KG`) + `sd`.`YB10KG`) + `sd`.`YB15KG`) + `sd`.`YB25KG`) + `sd`.`FLAYER`) + `sd`.`DETAIN`) + `sd`.`OVERLAND`) + `sd`.`PREPAID`) + `sd`.`LOVELINE`) + `sd`.`INTL_CASH`) + `sd`.`OLE_Credit_Booking`) + `sd`.`OLE_Dispatch_Proper`) + `sd`.`OLE_Transit_Dispatch`) + `sd`.`OLE_Delivery_OPS`) + `sd`.`OLE_Delivery`) + `sd`.`MOFA_OTO`) + `sd`.`MOFA_OTD`) + `sd`.`Rms_Cod_Booking`)) + (select ifnull(sum(`hr_empcommadjdtl`.`Amount`),0) from `hr_empcommadjdtl` where ((`hr_empcommadjdtl`.`Year` = `sd`.`Year`) and (`hr_empcommadjdtl`.`Month` = `sd`.`Month`) and (`hr_empcommadjdtl`.`Emp_No` = `sd`.`emp_no`)))),0) AS `CommAmount`,group_concat(`sd`.`Cour_id` separator ',') AS `Cour_id` from `hr_commissionprocess` `sd` where ((`sd`.`Year` in (year((cast(now() as date) - interval 1 month)),2020)) and (`sd`.`Month` in (month((cast(now() as date) - interval 1 month)),month((cast(now() as date) - interval 2 month))))) group by `sd`.`emp_no`,`sd`.`Month`,`sd`.`Year`) `tbl` where (`tbl`.`CommAmount` <> 0) */;

/*View structure for view getincrementdatalasttwomonths */

/*!50001 DROP TABLE IF EXISTS `getincrementdatalasttwomonths` */;
/*!50001 DROP VIEW IF EXISTS `getincrementdatalasttwomonths` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `getincrementdatalasttwomonths` AS select `d`.`DeptCode` AS `DeptCode`,sum(`inc`.`Amount`) AS `IncrementAmt`,month(`inc`.`fromDate`) AS `incMonth`,year(`inc`.`fromDate`) AS `incYear` from (`hr_increment` `inc` join `hr_employeedepartmentdetails` `d` on(((`inc`.`ID` = `d`.`Emp_No`) and (`inc`.`Type` = 'I') and (month(`inc`.`fromDate`) in (month((cast(now() as date) - interval 2 month)),month((cast(now() as date) - interval 1 month)))) and (year(`inc`.`fromDate`) in (year((cast(now() as date) - interval 1 month)),2020))))) group by `d`.`DeptCode` order by `incMonth` */;

/*View structure for view getsalarydatalasttwomonths */

/*!50001 DROP TABLE IF EXISTS `getsalarydatalasttwomonths` */;
/*!50001 DROP VIEW IF EXISTS `getsalarydatalasttwomonths` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `getsalarydatalasttwomonths` AS select `sd`.`Emp_No` AS `Emp_no`,`sd`.`SalaryYear` AS `Salaryyear`,`sd`.`SalaryMonth` AS `Salarymonth`,`sd`.`Dept` AS `Dept`,`sd`.`currentsalary` AS `currentsalary`,`sd`.`Allowances` AS `Allowances`,`sd`.`GrossPay` AS `GrossPay` from `hr_salaryprocessed_hdr` `sd` where ((`sd`.`SalaryYear` = year((cast(now() as date) - interval 1 month))) and (`sd`.`SalaryMonth` in (month((cast(now() as date) - interval 2 month)),month((cast(now() as date) - interval 1 month)),month((cast(now() as date) - interval 0 month))))) */;

/*View structure for view v_getuserprivileges */

/*!50001 DROP TABLE IF EXISTS `v_getuserprivileges` */;
/*!50001 DROP VIEW IF EXISTS `v_getuserprivileges` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `v_getuserprivileges` AS select `t1`.`ID` AS `ID`,`t1`.`RoleID` AS `RoleID`,`t1`.`MenuID` AS `MenuID`,`t1`.`SubMenuID` AS `SubMenuID`,`t1`.`SubmenudetID` AS `SubmenudetID`,concat(`t2`.`Description`,'/',`t3`.`Description`,'/',`t4`.`Description`) AS `PageLocation`,`t1`.`can_View` AS `can_View`,`t1`.`can_Insert` AS `can_Insert`,`t1`.`can_Update` AS `can_Update`,`t1`.`can_Delete` AS `can_Delete` from (((`lcs_roles_privileges` `t1` left join `lcs_menu` `t2` on((`t1`.`MenuID` = `t2`.`MenuID`))) join `lcs_submenu` `t3` on(((`t1`.`SubMenuID` = `t3`.`SubmenuID`) and (`t1`.`MenuID` = `t2`.`MenuID`)))) join `lcs_submenu_det` `t4` on(((`t4`.`SubMenuDetID` = `t1`.`SubmenudetID`) and (`t1`.`SubMenuID` = `t3`.`SubmenuID`) and (`t1`.`MenuID` = `t2`.`MenuID`)))) order by `t1`.`ID` */;

/*View structure for view v_getusers */

/*!50001 DROP TABLE IF EXISTS `v_getusers` */;
/*!50001 DROP VIEW IF EXISTS `v_getusers` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `v_getusers` AS select `t1`.`userID` AS `userID`,`t1`.`username` AS `username`,`t1`.`password` AS `password`,`t1`.`Name` AS `Name`,`t1`.`job_desc` AS `job_desc`,`t1`.`signature` AS `signature`,`t1`.`photo` AS `photo`,`t1`.`active` AS `active`,`t1`.`Expiry_date` AS `Expiry_date`,`t1`.`user_role` AS `user_role`,`t3`.`Description` AS `roleDescription`,`t1`.`Loc_Code` AS `Loc_Code`,`t2`.`FullName` AS `locDescription`,`t1`.`amt_limit` AS `amt_limit` from ((`lcs_users` `t1` join `hr_city` `t2` on((`t1`.`Loc_Code` = `t2`.`Code`))) join `lcs_users_roles` `t3` on((`t1`.`user_role` = `t3`.`RoleID`))) */;

/*View structure for view vw_hr_employeepersonaldetail */

/*!50001 DROP TABLE IF EXISTS `vw_hr_employeepersonaldetail` */;
/*!50001 DROP VIEW IF EXISTS `vw_hr_employeepersonaldetail` */;

/*!50001 CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`%` SQL SECURITY DEFINER VIEW `vw_hr_employeepersonaldetail` AS select `hr_employeepersonaldetail`.`EMP_NO` AS `Emp_no`,`hr_employeepersonaldetail`.`NAME` AS `Name`,`hr_employeepersonaldetail`.`APPOINT_DATE` AS `Appoint_date`,`hr_employeepersonaldetail`.`LEFT_DATE` AS `Left_date`,`hr_employeepersonaldetail`.`P_CITY_CODE` AS `P_city_code` from `hr_employeepersonaldetail` */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
