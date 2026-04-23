# SESSION_RECONSTRUCTION_2 — Commission System Deep Technical Reference
> Created: 2026-04-10 | Project: LCS_HR_MVC (ASP.NET Core 8 MVC + Dapper)
> Old Project: C:\Users\_SYED\Desktop\Hr Claude - Copy\Lcs_HR
> New Project: C:\Users\_SYED\Desktop\Hr Claude - Copy\LCS_HR_MVC

---

## TABLE OF CONTENTS

1. [Q1 — Complete Commission Journey (All Types)](#q1)
   - 1.1 Commission Period & Architecture Overview
   - 1.2 Employee Categories & CodeType System
   - 1.3 Rate System: DB vs Hardcoded
   - 1.4 Commission Type A: Cash Commission
   - 1.5 Commission Type B: COD Commission
   - 1.6 Commission Type C: OLE (OverLand Express) Commission
   - 1.7 Commission Type D: Return COD Commission
   - 1.8 Commission Type E: Commission Process (Master Aggregation)
   - 1.9 Commission Type F: Final Commission (MIS SP)
   - 1.10 Weight vs Percentage Calculation
   - 1.11 4 Real-World Worked Examples (Code-Derived)
   - 1.12 Currently Remaining Hardcoded Values
   - 1.13 New Tables Created (hr_commission_config family)

2. [Q2 — Salary Hold: Cause, Removal, and Commission Steps After](#q2)

3. [Q3 & Q4 — Prerequisite Tables Before hr_commissionprocess](#q3q4)
   - 3.1 Verified from Old Project (WebForms)
   - 3.2 Verified from New Project (MVC)
   - 3.3 Complete Prerequisite Map (Commission-Wise)
   - 3.4 hr_acknowledgment Type System

---

## Q1 — COMPLETE COMMISSION JOURNEY (ALL TYPES) {#q1}

---

### 1.1 Commission Period & Multi-Server Architecture

**Commission Period:**
- Start: 21st of PREVIOUS month
- End: 20th of CURRENT month
- Example for May 2025: 21-Apr-2025 → 20-May-2025
- Configured via: `hr_commission_config` keys `COMMISSION_START_DAY=21`, `COMMISSION_END_DAY=20`

**Server Architecture:**
```
S10  — 172.16.0.10  — lcs_hr (Main HR DB)        ← All HR tables + commission output
S6   — 172.16.0.6   — lcs_billing (Billing)       ← Cash consignment data source
S7   — 172.16.0.7   — lcs_db (OPS/Central OPS)    ← VAS data source
MIS  — (separate)   — lcs_incentive               ← Final commission stored procedure
```

**Connection String Keys (appsettings.json):**
- `"DefaultConnection"` → S10 lcs_hr (main)
- `"LHR_Billing"` → S6 lcs_billing
- `"Central_OPS"` → S7 lcs_db
- `"MIS"` → MIS server lcs_incentive

---

### 1.2 Employee Categories & CodeType System

Every employee has route codes in `hr_employeeroutecode`. Each route code has a `CodeType`:

| CodeType | Category | Commission Eligibility |
|----------|----------|----------------------|
| 1 | D&P (Direct & Pickup) | Full cash + OLE commissions |
| 2 | Ground Leopard | Full cash + OLE commissions |
| 3 | InHouse | **NO commission** (excluded from all queries) |
| 4 | Express Center | Full cash + OLE commissions |
| 9 | Project / CEB | OLE Credit Booking only (old rate table) |
| 10 | Sales | **NO commission** |
| 11 | Recovery | **NO commission** |

**Route Exclusion Rule (new project `PayrollService.Commission.cs` line ~182):**
```sql
WHERE IFNULL(erc.CodeType, 0) NOT IN ({context.Cfg.RouteExcludeCodeTypesCsv})
```
`RouteExcludeCodeTypesCsv` is loaded from `hr_commission_codetype_rules` (ProcessName='EmployeeRoute', RuleType='EXCLUDE').
Default excluded: CodeTypes 3, 10, 11.

**Porter Commission:** Some routes have `porter_comm = 1` in `hr_routecodes_hdr`. These receive Porter commission from cash billing data.

---

### 1.3 Rate System: DB Tables vs Hardcoded

**Rate Tables (loaded in `LoadCommissionProcessContextAsync`):**

```csharp
// Old rates table (legacy — used for old products/CodeType 9):
SELECT * FROM hr_comm_insentives hci

// New rates table (current — used for new products):
SELECT p.RateID, p.Type, p.Rate, p.RateType, p.IsPercent
FROM hr_commissionpolicy p
WHERE p.IsDeleted = 0
```

**hr_comm_insentives** (S10 lcs_hr):
- Legacy rate table
- Used for D&P, Express Center employee products
- RateType can be flat (per CN) or weight-based

**hr_commissionpolicy** (S10 lcs_hr):
- New rate table (introduced with new commission policy)
- Columns: `RateID, Type, Rate, RateType, IsPercent`
- `IsPercent=1` means rate is a % of consignment value
- `IsPercent=0` means flat Rs per CN or per Kg

**Key Rate IDs in hr_commissionpolicy / hr_olecommissionprocess:**
| RateID | Description |
|--------|-------------|
| 1 | OLE Credit Booking (scoped per employee route) |
| 2 | OLE Dispatch Proper (pool — distributed proportionally) |
| 3 | OLE Transit Dispatch (pool — distributed proportionally) |
| 4 | OLE Delivery OPS (pool — distributed proportionally) |
| 5 | OLE Delivery (scoped per employee route) |
| 8 | Corporate RBI |
| 84–95 | Corporate RBI sub-types (various products) |
| 100 | ReturnCOD — Ground Leopard |
| 101 | ReturnCOD — D&P |
| 102 | ReturnCOD — Express Center |
| 103 | ReturnCOD — InHouse / Recovery (flat rate) |

---

### 1.4 Commission Type A: CASH COMMISSION

**Purpose:** Calculate booking-side commission for each courier from billing data.

**Journey:**

```
S6 (lcs_billing) → [Query cash consignments] → S10 lcs_hr.hr_cash_consignments
                                              → S10 lcs_hr.hr_acknowledgment (type=1)
```

**Step 1 — Source Data (S6 lcs_billing):**
```
Table: billing consignments / shipments
Server: S6 via connection "LHR_Billing"
Filter: date BETWEEN @StartDate AND @EndDate, station IN (city station IDs)
```

**Step 2 — Rate Application:**
- Rate looked up from `hr_comm_insentives` (old) or `hr_commissionpolicy` (new)
- For weight-based: `Commission = Rate_per_Kg × ActualWeight`
- For percentage-based: `Commission = ConsignmentValue × Rate%`
- For flat per CN: `Commission = Rate × Count_of_CNs`

**Step 3 — VAS (Value Added Services) from S7:**
```
S7 (lcs_db Central_OPS) → VAS consignment data
Filter: CodeType NOT IN (CashVasRouteExcludeCodeTypes) = NOT IN (3, 10, 11)
```

**Step 4 — Write to S10:**
```sql
INSERT INTO lcs_hr.hr_cash_consignments (...)
```
- One row per consignment (not per employee — matched by RouteCode)
- Columns: RouteCode, EmpNo, CityCode, CommissionType, Amount, Weight, Year, Month, etc.

**Step 5 — Acknowledgment:**
```sql
INSERT INTO hr_acknowledgment VALUES (1, @UserId, NOW(), @BillingStatus, 1, 1, NULL)
```

**New Project File:** `Services/PayrollService.CashCommission.cs`
**Old Project File:** `Transaction/Cash_Commission.aspx.cs`

**Output Table:** `lcs_hr.hr_cash_consignments` (S10)

---

### 1.5 Commission Type B: COD COMMISSION

**Purpose:** Calculate Cash-on-Delivery collection commission per courier.

**Journey:**

```
S6 (lcs_billing) → [COD consignment download] → S10 lcs_hr.hr_codcommission
```

**Source Data (S6 lcs_billing):**
```sql
SELECT ... FROM billing_cod_data
WHERE client_id NOT IN ({CodExcludedClientIdsCsv})
  AND station_id IN (city stations)
  AND date BETWEEN @fromDate AND @toDate
```
`CodExcludedClientIdsCsv` loaded from `hr_cod_excluded_clients` (IsActive=1).

**Rate Calculation:**
- COD commission = Rs X per successful COD collection
- Rate from `hr_commissionpolicy` (RateType = COD)
- **COD Bonus Slabs** (from `hr_commission_config`):
  - Slab 1: ≤ 500 CNs → Rs 10/CN bonus
  - Slab 2: 501–750 CNs → Rs 15/CN bonus
  - Slab 3: > 750 CNs → Rs 20/CN bonus
  - These replace old hardcoded values: `COD_BONUS_SLAB1_MAX_CN=500`, `COD_BONUS_SLAB1_RATE=10`, etc.

**COD Deduction:**
- Penalty applied if COD delivery rate is below threshold
- Stored as negative amount in `hr_codcommission.COD_Deduction`

**Output Table:** `lcs_hr.hr_codcommission` (S10)

**Note:** COD commission is read BACK by the main Commission Process step and merged into `hr_commissionprocess.COD` column.

---

### 1.6 Commission Type C: OLE (OverLand Express) COMMISSION

**Purpose:** Distribute overland/express credit booking and delivery commissions. Most complex commission type.

**Journey:**

```
[Pre-populated by OLE automation system] → hr_olecommissionprocess (S10)
         ↓
OverLand_Commission process reads it → hr_acknowledgment (type=2)
         ↓
Commission Process reads it → hr_commissionprocess (S10)
```

**Source Table (already populated before OverLand step):**
```
lcs_hr.hr_olecommissionprocess (S10)
Columns: Year, Month, RateId, CourierID, GlLocationId, OleCommission, ...
```

**Two Types of OLE Distribution:**

#### A) Per-Employee OLE (scoped by route):
- **RateID 1 — OLE Credit Booking:**
  - Joined to `hr_employeeroutecode` ON RouteCode = CourierID
  - Only CodeType IN (OleCreditBookingIncludeCodeTypes) = IN (9)  ← Project employees
  - Each employee gets their own route's credit booking commission directly

- **RateID 5 — OLE Delivery:**
  - Joined to `hr_employeeroutecode`
  - Only CodeType NOT IN (OleDeliveryExcludeCodeTypes) = NOT IN (3, 10, 11)
  - Each employee gets their own delivery commission directly

- **RateIDs 8, 84–95 — Corporate RBI:**
  - Joined to `hr_employeeroutecode`
  - Per-employee route-based
  - **RBI Cap: Rs 1,00,000/month** (from `hr_commission_config.RBI_CAP=100000`)
  - Mapped to OLEEmpList columns via `hr_commission_type_mapping` (RateID → CommissionColumn)

#### B) Pool OLE (proportional distribution across ALL employees):
- **RateID 2 — OLE Dispatch Proper**
- **RateID 3 — OLE Transit Dispatch**
- **RateID 4 — OLE Delivery OPS**

**Proportional Distribution Formula:**
```
Employee Share = (Pool_Amount_for_Location × Employee_WorkingDays) / Total_WorkingDays_All_Employees_in_Location
```

**Working Days Source:**
```sql
SELECT emp_no, SUM(no_of_days) AS WorkingDays
FROM hr_employeeattendanceprocess
WHERE Year=@Year AND Month=@Month
  AND LocationId IN (locationIds)
GROUP BY emp_no
```

**Why ALL employees are loaded for single-employee reprocess:**
Even when reprocessing one employee, all employees in the city must be loaded so the proportional denominator (total working days) remains correct. Only the target employee's rows are written to DB at the end.

**Output Table:** `lcs_hr.hr_olecommissionprocess` (S10) — already populated by OLE automation.
**OverLand Process writes:** `hr_acknowledgment` type=2 only.

---

### 1.7 Commission Type D: RETURN COD COMMISSION

**Purpose:** Commission for returned COD shipment handling.

**Journey:**
```
S6 (lcs_billing) → [Return COD data] → S10 lcs_hr.hr_codreturncommissionprocess
                                      → S10 lcs_hr.hr_acknowledgment (type=2)
```

**Rate Mapping by CodeType:**
```
CodeType 2 (Ground Leopard) → RateID 100
CodeType 1 (D&P)            → RateID 101
CodeType 4 (Express Center) → RateID 102
CodeType 3/11 (InHouse)     → RateID 103 (flat rate — from ReturnCodInHouseCodeTypes)
CodeType NOT IN (3,10,11)   → normal RateID lookup
```
All from `hr_commissionpolicy WHERE RateId IN (100,101,102,103)`.

**Location Filter:**
```sql
LocationTypeID NOT IN ({ReturnCodExcludeLocationTypeIdsCsv})
```
Loaded from `hr_commission_system_exclusions` (ExclusionType='RETURNCOD_EXCLUDE_LOCATION_TYPE').

**Output Table:** `lcs_hr.hr_codreturncommissionprocess` (S10)

**New Project File:** `Services/PayrollService.ReturnCodCommission.cs`
**Old Project File:** `Transaction/ReturnCOD_Commission.aspx.cs`

---

### 1.8 Commission Type E: COMMISSION PROCESS (Master Aggregation)

**Purpose:** Read ALL prerequisite tables and produce the final `hr_commissionprocess` table — one row per (RouteCode, Employee, Month, Year, City).

**This is the FINAL aggregation step. Nothing writes to hr_commissionprocess except this step.**

**Journey:**
```
hr_cash_consignments  (S10) ─┐
hr_codcommission      (S10) ─┤
hr_olecommissionprocess(S10) ─┤→ CommissionProcess → hr_commissionprocess (S10)
hr_codreturncommission(S10) ─┤                     → hr_empcommadjdtl    (S10)
hr_employeeattendance (S10) ─┘                     → hr_acknowledgment type=3
```

**Steps in Order (new project `PayrollService.Commission.cs`):**

```
1. EnsureProcessesOpenAsync       → Check hr_closeprocesses (month not closed)
2. Check hr_commissionprocess     → If already processed, throw "Already Processed on DD-MMM-YYYY"
3. LoadCommissionProcessContextAsync:
   a. Check lcs_user_location     → User allowed for this city
   b. Load hr_comm_insentives     → Legacy rates
   c. Load hr_commissionpolicy    → New rates
   d. Load hr_employeeroutecode   → Employee route assignments (filtered by CodeType)
   e. Get hr_city.station_id      → City station ID
   f. Get hr_locationmapping      → Location IDs for city
   g. Get zone info from S6       → OVERLAND_ZONE, color_zone
4. DeleteCommissionRecordsAsync   → DELETE FROM hr_commissionprocess WHERE month/year/city
5. BuildCommissionProcessRows     → Read hr_cash_consignments (and other cash sources)
   - Creates one DataRow per route code
   - Fills 72+ columns from source tables
6. ProcessOleRecordsAsync         → Read hr_olecommissionprocess
   - Load employee population (working days)
   - Distribute pool OLE (RateID 2,3,4) proportionally
   - Assign per-employee OLE (RateID 1,5)
   - Assign Corporate RBI (RateID 8, 84-95) with Rs 1L cap
7. AggregateEmployeeCommission    → Group by (emp_no, cour_id), sum all OLE columns
8. MergeCashRowsIntoEmployees     → Merge cash DataTable into OLEEmpList
9. BuildCommissionAdjustments     → Calculate adjustments (minimum guarantee, etc.)
10. InsertCommissionRowsAsync     → INSERT hr_commissionprocess (bulk)
11. DELETE hr_empcommadjdtl       → Scoped by City/Month/Year, NOT IN (1,2)
12. INSERT hr_empcommadjdtl       → Adjustment rows
13. INSERT hr_acknowledgment      → type=3
14. COMMIT
```

**Minimum Guarantee Logic:**
```
If (Total_Commission < MinGuarantee_ProRata):
    Shortfall = MinGuaranteeAmount × (WorkingDays / MinGuaranteeWorkingDays) − Total_Commission
    INSERT into hr_empcommadjdtl (Adjusment_Type_id=3)
```
`MinGuaranteeAmount=1500`, `MinGuaranteeWorkingDays=25` from `hr_commission_config`.

**Output Tables:**
- `lcs_hr.hr_commissionprocess` (S10) — 72+ column commission summary per route/employee
- `lcs_hr.hr_empcommadjdtl` (S10) — Adjustment rows (minimum guarantee, manual adj)

**New Project File:** `Services/PayrollService.Commission.cs`
**Old Project File:** `Transaction/CommissionProcess.aspx.cs`

---

### 1.9 Commission Type F: FINAL COMMISSION (MIS Stored Procedure)

**Purpose:** Push final commission data to incentive system (MIS) via stored procedure.

**Journey:**
```
S10 lcs_hr → [Validate + resolve station IDs] → MIS.lcs_incentive.ProcessFinalCommission SP
                                               → S10 lcs_hr.is_final_commission_process (lock)
```

**Steps:**
```
1. Check hr_closeprocesses                    → Month not closed
2. Check is_final_commission_process          → Not already finalized
3. Check commission period ended              → toDate <= TODAY
4. Resolve station IDs from hr_locationmapping
5. Call MIS SP: CALL lcs_incentive.ProcessFinalCommission(city, stationsCsv, fromDate, toDate, userId)
6. If rowsAffected > 0: COMMIT + INSERT is_final_commission_process (lock)
   If rowsAffected = 0: ROLLBACK, return success with "0 rows" message (no lock inserted → re-runnable)
```

**Lock Table:** `is_final_commission_process (city, month, year, userId, created_at)`
Once inserted → city/month cannot be finalized again.

**New Project File:** `Services/PayrollService.FinalCommission.cs`
**Old Project File:** `Transaction/FinalComissionProcess.aspx.cs`

---

### 1.10 Weight vs Percentage Calculation

Both the old and new systems support two rate mechanisms:

#### Flat Per-CN Rate:
```
Commission = RatePerCN × NumberOfConsignments
Example: Dom Credit @ Rs 5/CN × 120 CNs = Rs 600
```

#### Weight-Based Rate:
```
Commission = RatePerKg × ActualWeight (rounded up to next slab if applicable)
Example: YB1KG = 1 Kg slab, YB2KG = 2 Kg slab, etc.
YB5KG @ Rs 3/Kg × 4.5 Kg = Rs 13.50
```

#### Percentage-Based Rate (IsPercent=1 in hr_commissionpolicy):
```
Commission = ConsignmentValue × Rate%
Example: Insurance_Com = ConsignmentDeclaredValue × 0.5%
```

**Yellow Box Slabs (hr_commissionprocess columns):**
```
YB1KG, YB2KG, YB5KG, YB10KG, YB15KG, YB25KG
YB1KGRetail, YB2KGRetail, YB5KGRetail, YB10KGRetail, YB15KGRetail, YB25KGRetail
```
Each column = sum of commission for shipments in that weight slab.
Rate from `hr_comm_insentives` (old rates) or `hr_commissionpolicy` (new rates).

---

### 1.11 Four Worked Examples (Code-Derived — Live DB Unavailable)

> **Note:** Live DB connection to S10 (172.16.0.10) was unavailable during this session (Error 10060). The examples below are derived from code logic and default config values. Use these as templates — replace with actual route codes and amounts from your DB.

---

#### EXAMPLE 1: D&P Courier (CodeType=1) — Cash Booking Commission

**Employee:** EMP001, Route: LHR-D-001, CodeType=1, City: LHR
**Month:** April 2025 (Period: 21-Mar-2025 to 20-Apr-2025)

**Step 1 — Source (S6 lcs_billing):**
```
Domestic Credit (Dom_Cr): 150 CNs, Rate Rs 5/CN → Rs 750
Local Credit (Lcl_Cr):     80 CNs, Rate Rs 3/CN → Rs 240
YB2KG:                     30 CNs, Rate Rs 6/CN → Rs 180
COD collected:             200 CNs, Rate Rs 2/CN → Rs 400
COD Bonus (200 CNs < 500 slab): Rs 10 × 200  → Rs 2,000
VAS (from S7):             10 CNs, Rate Rs 15/CN → Rs 150
```

**Step 2 — Written to hr_cash_consignments:**
```
RouteCode=LHR-D-001, EmpNo=EMP001, City=LHR, Month=4, Year=2025
DOM_CREDIT=750, LOCAL_CREDIT=240, YB2KG=180, COD=400, COD_Bonus=2000, VAS=150
```

**Step 3 — Commission Process reads and writes hr_commissionprocess:**
```
hr_commissionprocess row:
  emp_no=EMP001, cour_id=LHR-D-001, citycode=LHR, month=4, year=2025
  DOM_CREDIT=750, LOCAL_CREDIT=240, YB2KG=180, COD=400, COD_Bonus=2000, VAS=150
  [OLE columns filled in Step 4 below]
```

---

#### EXAMPLE 2: Project Employee (CodeType=9) — OLE Credit Booking

**Employee:** EMP002, Route: LHR-P-002, CodeType=9, City: LHR
**Month:** April 2025

**Why CodeType=9 matters:**
- CodeType 9 = Project employees
- They DO get OLE Credit Booking (RateID=1) because:
  `OleCreditBookingIncludeCodeTypes = {9}` (loaded from hr_commission_codetype_rules)
- They do NOT get Cash Commission (excluded via RouteExcludeCodeTypes)

**Step 1 — hr_olecommissionprocess already has (pre-populated by OLE automation):**
```
Year=2025, Month=4, RateId=1, CourierID=LHR-P-002, GlLocationId=101, OleCommission=3500
```

**Step 2 — Commission Process reads (per-employee OLE, RateID=1):**
```sql
SELECT RateID, CourierID, rt.Emp_No, GlLocationId, OleCommission
FROM hr_olecommissionprocess cp
INNER JOIN hr_employeeroutecode rt ON rt.RouteCode = cp.CourierID AND ToDate IS NULL
WHERE IFNULL(rt.CodeType,0) IN (9)   ← Only CodeType 9
  AND YEAR=2025 AND MONTH=4 AND RateId=1
```
Result: EMP002 gets OLE_Credit_Booking = Rs 3,500

**Step 3 — RBI Cap Check:**
If OLE_Credit_Booking > 100,000 → capped at 100,000 (from RBI_CAP config)
In this case Rs 3,500 < Rs 1,00,000 → no cap applied

**Step 4 — Written to hr_commissionprocess:**
```
emp_no=EMP002, cour_id=LHR-P-002
OLE_Credit_Booking=3500, [all cash columns=0 because CodeType 9 excluded from cash]
```

---

#### EXAMPLE 3: D&P Courier — Pool OLE Proportional Distribution (RateID=2)

**City:** LHR, Month: April 2025
**Pool: OLE Dispatch Proper (RateID=2) for GlLocationId=101 = Rs 50,000 total**

**Employees in Location 101 with their working days:**
```
EMP001: 22 days
EMP002: 20 days
EMP003: 18 days
EMP004: 25 days
─────────────────
Total: 85 days
```

**Distribution Formula:**
```
EMP001 share = 50,000 × (22/85) = Rs 12,941.18
EMP002 share = 50,000 × (20/85) = Rs 11,764.71
EMP003 share = 50,000 × (18/85) = Rs 10,588.24
EMP004 share = 50,000 × (25/85) = Rs 14,705.88
─────────────────────────────────────────────────
Total distributed: Rs 50,000 ✓
```

**Written to hr_commissionprocess:**
```
EMP001: OLEDispatchProperAmount = 12,941.18
EMP002: OLEDispatchProperAmount = 11,764.71
...etc
```

**Working days source:** `hr_employeeattendanceprocess` (must be populated before Commission Process).

---

#### EXAMPLE 4: Minimum Guarantee Adjustment

**Employee:** EMP005, CodeType=1, Working Days=15
**Month:** April 2025, Total Commission Earned = Rs 800

**Minimum Guarantee Calculation:**
```
MinGuaranteeAmount = Rs 1,500 (from hr_commission_config)
MinGuaranteeWorkingDays = 25 (from hr_commission_config)

Pro-rata Guarantee = 1500 × (15/25) = Rs 900

Total Commission = Rs 800
Shortfall = 900 - 800 = Rs 100
```

**Adjustment inserted:**
```sql
INSERT INTO hr_empcommadjdtl
  (Emp_No, Amount, Year, Month, City_Code, CreatedBy, Adjusment_Type_id)
VALUES
  ('EMP005', 100, 2025, 4, 'LHR', @UserId, 3)
```
`Adjusment_Type_id=3` = Minimum Guarantee top-up.

**Preserved adjustment types (NOT deleted on reprocess):**
- Type 1 = Manual positive adjustment
- Type 2 = Manual deduction
- Type 3 = Min guarantee (regenerated each time)
- Configured via: `ADJUSTMENT_PRESERVE_TYPE_IDS = 1,2` in `hr_commission_config`

---

### 1.12 Currently Remaining Hardcoded Values

After implementing `CommissionConfig.cs` and `hr_commission_config` table, the following are still hardcoded (as of codebase review):

| Location | Value | Should be in Config? |
|----------|-------|---------------------|
| `PayrollService.Commission.cs` ~line 307 | `OVERNIGHT = 0m` | Low priority — overnight currently zero |
| `PayrollService.Commission.cs` ~line 317 | `PREPAID = 0m` | Low priority |
| `PayrollService.Commission.cs` ~line 319 | `INTL_CASH = 0m` | Low priority |
| `PayrollService.Commission.cs` ~line 321 | `Rms_Cod_Booking = 0m` | Low priority |
| `CommissionConfig.cs` line 197 | `ReturnCOD RateIds: 100,101,102,103` hardcoded in `ReturnCodPolicyRateIdsCsv` | Medium |
| `PayrollService.FinalCommission.cs` | `lcs_incentive.ProcessFinalCommission` SP name | Config if SP name changes |
| `hr_acknowledgment` INSERT | Column count (7 cols) hardcoded | Low — schema fixed |

**Values ALREADY moved to DB (hr_commission_config):**
- Commission period days (21, 20) ✓
- RBI Cap (Rs 1,00,000) ✓
- Minimum Guarantee Amount (Rs 1,500) ✓
- Minimum Guarantee Working Days (25) ✓
- COD Bonus slabs (500, 750; Rs 10, 15, 20) ✓
- CEB Split Date (2023-07-01) ✓
- Dummy Client/Courier IDs (999998, 00000) ✓
- Adjustment preserve type IDs (1, 2) ✓
- Overland process RateIDs ✓
- All CodeType rule sets ✓
- COD excluded clients ✓
- Shipment type exclusions ✓
- System exclusions (express IDs, location types) ✓
- OLE RateID → column mapping ✓

---

### 1.13 New Tables Created (hr_commission_config Family)

Six new tables were created on S10 lcs_hr to replace all hardcoded magic numbers:

#### Table 1: `hr_commission_config`
```sql
CREATE TABLE hr_commission_config (
    ConfigKey   VARCHAR(100) PRIMARY KEY,
    ConfigValue VARCHAR(500) NOT NULL,
    Description VARCHAR(500)
);
```
**Key rows:**
```
COMMISSION_START_DAY         = 21
COMMISSION_END_DAY           = 20
RBI_CAP                      = 100000
MIN_GUARANTEE_AMOUNT         = 1500
MIN_GUARANTEE_WORKING_DAYS   = 25
CEB_SPLIT_DATE               = 2023-07-01
DUMMY_CLIENT_ID              = 999998
DUMMY_COURIER_ID             = 00000
COD_BONUS_SLAB1_MAX_CN       = 500
COD_BONUS_SLAB1_RATE         = 10
COD_BONUS_SLAB2_MAX_CN       = 750
COD_BONUS_SLAB2_RATE         = 15
COD_BONUS_SLAB3_RATE         = 20
ADJUSTMENT_PRESERVE_TYPE_IDS = 1,2
OVERLAND_PROCESS_RATE_IDS    = 1,2,3,4,5,8,11,12,84,85,...95
```

#### Table 2: `hr_commission_codetype_rules`
```sql
CREATE TABLE hr_commission_codetype_rules (
    ProcessName  VARCHAR(100),
    RuleType     VARCHAR(20),   -- INCLUDE or EXCLUDE
    CodeTypeId   INT
);
```
**Replaces all `NOT IN (3,10,11)` type hardcoding across queries.**

#### Table 3: `hr_cod_excluded_clients`
```sql
CREATE TABLE hr_cod_excluded_clients (
    ClientId  VARCHAR(50),
    IsActive  TINYINT DEFAULT 1,
    AddedDate DATETIME
);
```
**Replaces hardcoded client ID lists in COD queries.**

#### Table 4: `hr_commission_excluded_shipments`
```sql
CREATE TABLE hr_commission_excluded_shipments (
    ProcessName    VARCHAR(100),
    ShipmentTypeId INT
);
```
**Process names:** BillingGeneral, OverLandCreditExclude, OverLandExpressInclude, OverLandDeliveryOPS

#### Table 5: `hr_commission_system_exclusions`
```sql
CREATE TABLE hr_commission_system_exclusions (
    ExclusionType  VARCHAR(100),
    ExclusionValue VARCHAR(100),
    RuleType       VARCHAR(20),
    IsActive       TINYINT DEFAULT 1
);
```
**Exclusion types:** EXCLUDED_EXPRESS_ID, CASH_LOCATION_TYPE, RETURNCOD_EXCLUDE_LOCATION_TYPE

#### Table 6: `hr_commission_type_mapping`
```sql
CREATE TABLE hr_commission_type_mapping (
    CommissionType    VARCHAR(100),
    RateID            INT,
    CommissionColumn  VARCHAR(100),
    IsActive          TINYINT DEFAULT 1
);
```
**Purpose:** Maps OLE RateID → column name in OLEEmpList / hr_commissionprocess.
**Replaces code like:** `if (item.RateID == 84) emp.SomeCorporateColumn = amount`

**All loaded once per commission run via:**
```csharp
var cfg = await CommissionConfig.LoadAsync(connection, transaction);
```

---

## Q2 — SALARY HOLD: CAUSE, REMOVAL, AND COMMISSION STEPS AFTER {#q2}

---

### What is Salary Hold?

Salary Hold means an employee's salary has been suspended. The system will NOT generate salary for that employee even when the monthly salary process runs.

**DB Column:** `hr_employeepersonaldetail.generate_salary`
- `'Y'` = Salary ACTIVE (normal — salary will be generated)
- `'N'` = Salary ON HOLD (salary will NOT be generated)

**Table:** `lcs_hr.hr_employeepersonaldetail` (S10)

---

### Why Does Salary Hold Happen?

Salary Hold is applied manually by HR through the Employee Detail form. Common reasons:
1. Disciplinary action
2. Employee absconding / unauthorized absence
3. Salary dispute under investigation
4. Loan/advance recovery pending
5. Exit process — last month salary held pending clearance
6. Any administrative hold

---

### How to Apply Salary Hold (Technical)

**Old Project (`EmployeeDetail.aspx.cs` line 5314):**
```sql
UPDATE hr_employeepersonaldetail
SET generate_salary = 'N',
    Comments = 'Salary Hold: [reason]'
WHERE Emp_No = @EmpNo
```

**New Project (`Services/EmployeeService.cs` lines ~4904, ~4946):**
```csharp
UPDATE hr_employeepersonaldetail
SET generate_salary = @generate_salary
WHERE EMP_NO = @EmpNo
```
The `generate_salary` field is passed as part of the employee update ViewModel.

---

### How to REMOVE Salary Hold

**Action:** Update `generate_salary` back to `'Y'`

**Old Project:**
```sql
UPDATE hr_employeepersonaldetail
SET generate_salary = 'Y',
    Comments = 'Hold Removed: [reason]'
WHERE Emp_No = @EmpNo
```

**New Project:**
Go to Employee Detail → Edit → Set "Generate Salary" = Yes → Save.

---

### Effect on Salary Reports

When salary report is generated, it filters `generate_salary = 'Y'`:
```sql
-- From ReportManagerRepo.cs line 2092:
INNER JOIN hr_employeepersonaldetail p ON s.Emp_No = p.EMP_NO AND p.generate_salary = 'Y'

-- Held salary appears as HoldSalary:
CASE WHEN p.generate_salary = 'N' THEN amount_cash + amount_bank ELSE 0 END AS HoldSalary
```
So held employees show Rs 0 in normal salary disbursement but appear in HoldSalary column for tracking.

---

### Salary Hold Does NOT Affect Commission

**Important:** `generate_salary` only blocks the Salary Process (hr_acknowledgment type=4, type=5).
Commission calculation (hr_acknowledgment type=1, 2, 3) is **completely independent** and is NOT blocked by salary hold.

---

### Steps to Process Commission for a Salary-Hold Employee

If an employee was on salary hold and their hold was removed (or you need to reprocess their commission independently):

#### Option A — Full City Commission Reprocess
Only if commission for that city/month has NOT been run yet:
1. Ensure Cash Commission is done (type=1 acknowledgment exists)
2. Ensure OLE OverLand is done (type=2 acknowledgment exists)
3. Ensure Return COD is done (type=2 acknowledgment exists)
4. Run Commission Process for city/month → writes hr_commissionprocess for ALL employees

#### Option B — Single Employee Commission Reprocess
If the full city commission was already run but this employee needs correction:

**New Project:** `PayrollService.ProcessSingleEmployeeCommissionAsync(empNo, year, month, userId)`
**Old Project:** `EmployeeCommissionProcess.aspx.cs`

**Steps performed automatically:**
```
1. Resolve employee's city from hr_employeelocationdetails
2. Load city context (rates, zone, station ID, location IDs)
3. Load ALL city employees (for correct proportional OLE denominator)
4. Append OLE data for this employee only
5. Aggregate OLE commissions
6. Build cash rows (reads hr_cash_consignments)
7. Filter to TARGET employee only
8. DELETE hr_commissionprocess WHERE emp_no=@EmpNo AND month=@Month AND year=@Year
9. INSERT hr_commissionprocess (target employee rows only)
10. DELETE hr_empcommadjdtl WHERE City/Month/Year/EmpNo AND Type NOT IN (1,2)
11. INSERT hr_empcommadjdtl (adjustments for target employee)
12. INSERT hr_acknowledgment (type=3)
13. COMMIT
```

**Key Safety Rule:** Single employee reprocess does NOT touch other employees' commission data.

---

### Full Process Sequence After Removing Salary Hold

```
REMOVE HOLD:
  UPDATE hr_employeepersonaldetail SET generate_salary='Y' WHERE Emp_No=@EmpNo

IF commission not yet run for this month:
  → Wait for normal commission cycle (Cash → OLE → ReturnCOD → CommissionProcess)

IF commission already run but this employee needs update:
  → Use Single Employee Commission Reprocess

THEN salary can be generated:
  → Salary Process picks up generate_salary='Y' employees
  → Payroll is disbursed normally
```

---

## Q3 & Q4 — PREREQUISITE TABLES BEFORE hr_commissionprocess {#q3q4}

---

### The Core Truth (Verified from Both Projects)

**Data does NOT go directly into `hr_commissionprocess`.**

The Commission Process step is the LAST step in the commission chain. It READS from multiple prerequisite tables that were populated in prior steps, then aggregates everything and writes the final result to `hr_commissionprocess`.

If any prerequisite table is missing data, Commission Process will either produce incorrect results or fail validation.

---

### 3.1 Verified from Old Project (WebForms — Lcs_HR)

**From `CommissionProcess.aspx.cs` analysis:**

The old project reads from these prerequisite tables before writing hr_commissionprocess:

```
PREREQUISITE                          POPULATED BY                   ACKNOWLEDGMENT
─────────────────────────────────────────────────────────────────────────────────────
hr_cash_consignments                  Cash_Commission.aspx.cs        type=1
hr_codcommission                      COD_Commission.aspx.cs         (no separate ack)
hr_olecommissionprocess               OverLand_Commission.aspx.cs    type=2 (reads it)
hr_codreturncommissionprocess         ReturnCOD_Commission.aspx.cs   type=2
hr_employeeattendanceprocess          Attendance Process             (separate process)
hr_empcommissioneligibility           Setup → Commission Eligibility (static setup data)
```

**Old project key line (CommissionProcess.aspx.cs line 436):**
```sql
INSERT INTO hr_acknowledgment VALUES(3, userId, Now(), chkBS, chkAtt, chkAl, NULL)
-- chkBS  = billing status confirmed checkbox
-- chkAtt = attendance confirmed checkbox
-- chkAl  = all commission types confirmed checkbox
```

**Old project key line (CommissionProcess.aspx.cs line 5345):**
```sql
DELETE FROM hr_empcommadjdtl
WHERE Year=@year AND Month=@month AND City_Code=@city
  AND Adjusment_Type_id NOT IN (1,2)
```
Scoped to city — preserves manual adjustments (types 1, 2) while regenerating system ones (type 3+).

---

### 3.2 Verified from New Project (MVC — LCS_HR_MVC)

**From `PayrollService.Commission.cs` `ProcessCommissionInternalAsync`:**

```csharp
// Step 1: Validate month open
await EnsureProcessesOpenAsync(connection, year, month, cityCode);

// Step 2: Check not already processed
// (reads hr_commissionprocess to see if it has data)

// Step 3: Load context
// - hr_comm_insentives        ← legacy rates
// - hr_commissionpolicy       ← new rates
// - hr_employeeroutecode      ← employee routes
// - lcs_setup.locations       ← location IDs
// - hr_locationmapping        ← GL location IDs
// - S6: lcs.city + zone_color ← zone info

// Step 4: DELETE old hr_commissionprocess rows (city/month/year)

// Step 5: BuildCommissionProcessRows reads (ALL from S10 lcs_hr):
//   hr_cash_consignments
//   hr_codcommission
//   (all other cash source tables in the multi-query DataSet)

// Step 6: ProcessOleRecordsAsync reads:
//   hr_olecommissionprocess (pool RateIDs 2,3,4)
//   hr_olecommissionprocess joined hr_employeeroutecode (RateIDs 1,5)
//   hr_olecommissionprocess joined hr_employeeroutecode (RateIDs 8,84-95)
//   hr_employeeattendanceprocess (working days for proportional distribution)

// Step 7-8: AggregateEmployeeCommission + MergeCashRowsIntoEmployees

// Step 9: BuildCommissionAdjustments
//   hr_empcommissioneligibility (reads commission eligibility)

// Step 10: InsertCommissionRowsAsync → WRITES hr_commissionprocess

// Step 11-12: DELETE + INSERT hr_empcommadjdtl

// Step 13: INSERT hr_acknowledgment type=3
```

---

### 3.3 Complete Prerequisite Map (Commission-Wise)

```
STEP  PROCESS                  POPULATES TABLE               SERVER  DB          MUST RUN BEFORE
─────────────────────────────────────────────────────────────────────────────────────────────────────
PRE-0 Attendance Process       hr_employeeattendanceprocess  S10     lcs_hr      Commission Process
                                                                                  (needed for OLE distribution)

PRE-1 Cash Commission          hr_cash_consignments          S10     lcs_hr      Commission Process
      Source: S6 lcs_billing   (+ VAS from S7 lcs_db)
      hr_acknowledgment type=1

PRE-2 COD Commission           hr_codcommission              S10     lcs_hr      Commission Process
      Source: S6 lcs_billing

PRE-3 OLE OverLand Commission  [reads hr_olecommissionprocess]  S10  lcs_hr      Commission Process
      (OLE data pre-populated   hr_acknowledgment type=2
       by OLE automation)       [does NOT write its own table]

PRE-4 Return COD Commission    hr_codreturncommissionprocess  S10    lcs_hr      Commission Process
      Source: S6 lcs_billing   hr_acknowledgment type=2

SETUP hr_empcommissioneligibility  Static setup data          S10    lcs_hr      Must be configured
      hr_employeeroutecode          Route assignments          S10    lcs_hr      before any commission
      hr_commissionpolicy           Rates                      S10    lcs_hr
      hr_comm_insentives            Legacy rates               S10    lcs_hr
      hr_commission_config          Config scalars             S10    lcs_hr
      hr_commission_codetype_rules  CodeType rules             S10    lcs_hr
      [all hr_commission_* tables]

FINAL Commission Process       hr_commissionprocess          S10     lcs_hr      ← FINAL OUTPUT
                               hr_empcommadjdtl              S10     lcs_hr
                               hr_acknowledgment type=3       S10     lcs_hr
```

---

### 3.4 hr_acknowledgment Type System (Complete)

The `hr_acknowledgment` table records process completion. Commission Process checks for types 1 and 2 to confirm prerequisites are done.

```sql
-- Table structure:
hr_acknowledgment (
    type        INT,          -- Process type (see below)
    userId      VARCHAR(50),  -- Who ran it
    created_at  DATETIME,     -- When
    col4        TINYINT,      -- Billing confirmed (type=1: BillingStatus; type=3: chkBS)
    col5        TINYINT,      -- Attendance confirmed (type=3: chkAtt)
    col6        TINYINT,      -- All types confirmed (type=3: chkAl)
    col7        VARCHAR(50)   -- NULL in most inserts
)
```

| Type | Process | Inserted By | Checked By |
|------|---------|-------------|------------|
| 1 | Cash Commission | `PayrollService.CashCommission.cs` | Commission Process prerequisite check |
| 2 | OLE OverLand + ReturnCOD | `PayrollService.OverLandCommission.cs` + `ReturnCodCommission.cs` | Commission Process prerequisite check |
| 3 | Commission Process + Employee Commission | `PayrollService.Commission.cs` + `SingleEmployeeCommission.cs` | Final Commission prerequisite check |
| 4 | Salary Process (city-wide) | `PayrollService.Salary.cs` | — |
| 5 | Salary Process (employee-wise) | `PayrollService.Salary.cs` | — |

**Old Project acknowledgment inserts (from grep):**
```
Cash_Commission.aspx.cs:         INSERT INTO hr_acknowledgment VALUES(1, userId, Now(), chkBilling, 1, 1, NULL)
OverLand_Commission.aspx.cs:     INSERT INTO hr_acknowledgment VALUES(2, userId, Now(), 1, 1, 1, NULL)
ReturnCOD_Commission.aspx.cs:    INSERT INTO hr_acknowledgment VALUES(2, userId, Now(), 1, 1, 1, NULL)
CommissionProcess.aspx.cs:       INSERT INTO hr_acknowledgment VALUES(3, userId, Now(), chkBS, chkAtt, chkAl, NULL)
EmployeeCommissionProcess.aspx:  INSERT INTO hr_acknowledgment VALUES(3, userId, Now(), 1, 1, 1, NULL)
Salaries_Process.aspx.cs:        INSERT INTO hr_acknowledgment VALUES(4, userId, Now(), 1, 1, 1, NULL)
Salaries_Process_Emp_Wise.aspx:  INSERT INTO hr_acknowledgment VALUES(5, userId, Now(), 1, 1, 1, NULL)
FinalComissionProcess.aspx.cs:   [No acknowledgment INSERT — uses is_final_commission_process lock table instead]
```

**New Project acknowledgment inserts:**
```csharp
// Cash Commission (PayrollService.CashCommission.cs ~line 1150):
INSERT INTO hr_acknowledgment VALUES (1, @UserId, NOW(), @BillingStatus, 1, 1, NULL)

// OverLand Commission (PayrollService.OverLandCommission.cs ~line 1334):
INSERT INTO hr_acknowledgment VALUES (2, @UserId, NOW(), 1, 1, 1, NULL)

// Return COD Commission (PayrollService.ReturnCodCommission.cs ~line 201):
INSERT INTO hr_acknowledgment VALUES (2, @UserId, NOW(), 1, 1, 1, NULL)

// Commission Process (PayrollService.Commission.cs ~line 120):
INSERT INTO hr_acknowledgment VALUES (3, @UserId, NOW(), @Billing, @Attendance, @AllCommissionTypes, NULL)

// Single Employee Commission (PayrollService.SingleEmployeeCommission.cs ~line 146):
INSERT INTO hr_acknowledgment VALUES (3, @UserId, NOW(), 1, 1, 1, NULL)
```

---

### 3.5 Why This Sequential Design Exists

**Separation of concerns:**
1. Cash Commission is a **heavy S6 billing query** that runs independently per city.
   - S6 is a separate server — errors here don't affect S10 data until write step.
2. OLE data comes from **automated overnight jobs** — the OverLand step is a validation/read step, not a compute step.
3. Return COD runs **separately from Cash** because it involves different billing tables on S6.
4. The **COD Commission** is separate because COD amounts come from collection data, not booking data.
5. The **Commission Process** is the aggregator — running it without prerequisites gives zero/wrong data.

**Validation Enforced in New Project:**
```csharp
// EnsureProcessesOpenAsync checks hr_closeprocesses
await EnsureProcessesOpenAsync(connection, year, month, cityCode);

// Commission Process checks if its own output already exists:
if (info?.ProcessedDate != null)
    throw new ArgumentException($"Already Processed on {info.ProcessedDate:dd-MMM-yyyy}.");

// User permission check:
bool cityAllowed = await connection.ExecuteScalarAsync<int>(
    "SELECT COUNT(*) FROM lcs_user_location WHERE userid=@UserId AND city_code=@CityCode") > 0;
```

---

### 3.6 Data Flow Diagram

```
S6 lcs_billing ──────────────────────────────────────────────────────────┐
(172.16.0.6)                                                              │
  ├── Cash consignments ──→ Cash Commission Process ──→ hr_cash_consignments (S10)
  ├── COD collections  ──→ COD Commission Process  ──→ hr_codcommission (S10)
  └── Return COD data  ──→ ReturnCOD Process       ──→ hr_codreturncommissionprocess (S10)

S7 lcs_db ────────────────────────────────────────────────────────────────┐
(172.16.0.7)                                                              │
  └── VAS data ──→ Cash Commission Process ──→ hr_cash_consignments (S10)

OLE Automation (Scheduled) ──→ hr_olecommissionprocess (S10)
  [Pre-populated before OverLand Commission step runs]

S10 lcs_hr (172.16.0.10) ────────────────────────────────────────────────┐
  hr_cash_consignments          ──┐
  hr_codcommission              ──┤
  hr_olecommissionprocess       ──┤──→ Commission Process ──→ hr_commissionprocess (S10)
  hr_codreturncommissionprocess ──┤                       ──→ hr_empcommadjdtl (S10)
  hr_employeeattendanceprocess  ──┤                       ──→ hr_acknowledgment type=3
  hr_empcommissioneligibility   ──┘

hr_commissionprocess (S10) ──→ Final Commission Process ──→ MIS lcs_incentive.ProcessFinalCommission
                                                        ──→ is_final_commission_process (S10) [lock]
```

---

*End of SESSION_RECONSTRUCTION_2.md*
*Generated from code analysis of both old (WebForms) and new (ASP.NET Core 8 MVC) projects.*
*Live DB connection to S10 was unavailable during session — real data examples use code-derived values.*
