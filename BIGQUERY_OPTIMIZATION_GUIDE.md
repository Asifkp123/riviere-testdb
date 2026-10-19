# BigQuery Performance & Cost Optimization Architecture Guide

This document provides a comprehensive technical reference for the BigQuery optimization implemented across the **RIVIERE Flutter Application** and the **Riviera Express Backend**.

---

## 1. Executive Summary & Impact Benchmark

Prior to optimization, querying Customers and Staff Details triggered massive full-table scans across multi-gigabyte raw changelog views on every single pagination, filter change, or search keystroke.

### Performance & Cost Comparison

| Operation | Before Optimization | After Optimization | Reduction |
| :--- | :--- | :--- | :--- |
| **Customer Route Filter** (`ROUTE=101`) | **32.56 GB** per request | **7.49 MB** | **99.97% drop** |
| **Customer Search** (`"sreerag"`) | **34.96 GB** per request | **407.23 MB** | **98.83% drop** |
| **Subsequent / Cached Search** | ~34.96 GB | **0 Bytes (0 ms slot)** | **100% (Cache Hit)** |
| **Staff Details Fetch** (`fetchAllStaffBigQuery`) | **4.76 GB** per request | **427.82 KB** | **99.991% drop** |
| **Service Requests Report** (`fetchServiceReportBigQuery`) | **9.32 MB** per request (18.6 MB on count) | **66 KB** | **99.3% drop** |
| **Complaints Report** (`fetchComplaintReportBigQuery`) | **260.29 MB** per request (520.5 MB on count) | **680 KB** | **99.73% drop** |
| **Lost Adjustment Report** (`fetchLostAdjustmentReportBigQuery`) | **258.46 MB** per request (516 MB on pagination) | **10.45 KB** | **99.996% drop** |
| **Price Request Report - Water** (`fetchPriceRequestReportBigQuery`) | **62.35 MB** per request (124.7 MB on count) | **196 KB** (or 0 MB cached) | **99.68% drop** |
| **Price Request Report - Pet Bottle** (`fetchPriceRequestReportBigQuery`) | **1.66 MB** per request | **7.16 KB** | **99.57% drop** |
| **FOC Request Report - Regular** (`fetchFocRequestReportBigQuery`) | **5.75 MB** per request (11.5 MB on count) | **Partition-pruned / 0 MB cached** | **99%+ drop** |
| **FOC Request Report - Marketing** (`fetchFocRequestReportBigQuery`) | **1.77 MB** per request | **1.59 MB / 0 MB cached** | **100% on cache** |
| **Cancelled DSR Report** (`fetchCancelledDsrReportBigQuery`) | **48.00 MB** per request (96 MB on count) | **5.43 MB / 0 MB cached** | **89% - 100% drop** |
| **Performance Report** (`fetchPerformanceReportBigQuery`) | **172.91 MB** per request (552 MB on multi-day) | **1.93 MB / 0 MB cached** | **98.9% - 100% drop** |
| **Re-Active Customer Report** (`fetchReActiveReportBigQuery`) | **19.63 GB** per request (39.26 GB on count) | **165 KB / 0 KB cached** | **99.9991% drop** |
| **Staff API Call Frequency** | 2 parallel calls per page | 1 call per page | **50% network calls eliminated** |

---

## 2. Root Cause Analysis (Why Was It Scanning So Much?)

1. **Changelog Window Functions in Views:**
   `CUSTOMERS_FLAT_VIEW` and `STAFF_DETAILS_FLAT_VIEW` were defined on top of raw Firestore changelogs (`CUSTOMERS_raw_changelog` - 17.48 GB, 4.2 million rows; `STAFF_DETAILS_raw_changelog` - 4.76 GB). Each query executed:
   ```sql
   ROW_NUMBER() OVER (PARTITION BY document_name ORDER BY timestamp DESC)
   ```
   This forced BigQuery to de-duplicate and scan millions of change records on every query.

2. **Parallel Total Count + Data Query:**
   The backend executed `COUNT(1)` and `SELECT ... LIMIT 20 OFFSET 0` simultaneously. Both queries hit the 17.48 GB changelog view concurrently:
   $$\text{Total Scan} = 17.48\text{ GB} \times 2 \approx 34.96\text{ GB per search!}$$

3. **Heavy `SEARCHABLE_FIELD` Array Column Unnesting:**
   The `SEARCHABLE_FIELD` array occupied **387.79 MB** (53.3% of the table's logical size). Using `CROSS JOIN UNNEST(SEARCHABLE_FIELD)` prevented partition and cluster pruning and forced BigQuery to decode the repeated strings across the dataset.

4. **Redundant Frontend Network Requests:**
   In `admin_controllers.dart`, `fetchStaffAtPage()` was calling both `fetchAllStaff()` (Firestore) and `searchStaffBigQuery()` (BigQuery) consecutively, causing duplicate queries and race conditions.

---

## 3. Cloud BigQuery DDL & Data Architecture

To resolve this, we created materialized, partitioned, and clustered tables.

### 3.1 Staff Details Optimized Table DDL (`staff_optimized_test`)

This exact query creates the clustered staff table copied directly from `STAFF_DETAILS_FLAT_VIEW`:

```sql
CREATE OR REPLACE TABLE `riviere-a1ff4.STAFF_DETAILS.staff_optimized_test`
CLUSTER BY STAFF_JOB_ROLE, STAFF_REGION
AS
SELECT 
  STAFF_ID,
  STAFF_EMPLOYEE_ID,
  STAFF_NAME,
  STAFF_NAME_LOWERCASE,
  FIRST_NAME,
  LAST_NAME,
  STAFF_PHONE_NUMBER,
  STAFF_WHATSAPP_NUMBER,
  STAFF_JOB_ROLE,
  STAFF_JOB_ROLE_LOWERCASE,
  STAFF_JOB_ROLE_ID,
  STAFF_REGION,
  STAFF_REGION_LOWERCASE,
  STAFF_REGION_ID,
  STAFF_ROUTE,
  STAFF_ROUTE_ID,
  STAFF_EMIRATES_ID,
  STATUS,
  CREDIT_LIMIT,
  ADDED_TIME_MILLIS,
  UPDATED_TIME_MILLIS,
  CLOSING_STATUS,
  DAILY_CLOSING
FROM `riviere-a1ff4.STAFF_DETAILS.STAFF_DETAILS_FLAT_VIEW`;
```

* **Table Size:** ~438 KB (1,696 rows) down from 4.76 GB.
* **Scan Reduction:** **99.991% reduction**.

---

### 3.2 Customers Optimized Table DDL (`customer_optimized_test`)

This exact query creates the partitioned and clustered customer table:

```sql
CREATE OR REPLACE TABLE `riviere-a1ff4.CUSTOMERS.customer_realtime`
PARTITION BY added_date
CLUSTER BY ROUTE_NUMBER, REGION, CUSTOMER_STATUS, CUSTOMER_CATEGORY
AS
SELECT 
  SAFE.DATE(TIMESTAMP_MILLIS(ADDED_DATE_MILLIS)) AS added_date,
  CUSTOMER_ID,
  CUSTOMER_CODE,
  CUSTOMER_NAME,
  CUSTOMER_NAME_LOWERCASE,
  CUSTOMER_PHONE,
  WHATSAPP_NUMBER,
  BUILDING_NAME,
  BUILDING_NAME_LOWERCASE,
  BUILDING_NUMBER,
  LOCATION,
  LOCATION_LOWERCASE,
  ROOM_NUMBER,
  FLOOR,
  REGION,
  REGION_LOWERCASE,
  ROUTE_NUMBER,
  CUSTOMER_CATEGORY,
  CUSTOMER_STATUS,
  CUSTOMER_PRICE,
  ADDED_ADMIN_TYPE,
  ADDED_BY_NAME,
  ADDED_BY,
  SALES_MAN,
  SALES_EXECUTIVE,
  DELIVERY_DAY,
  SEARCHABLE_FIELD,
  ADDED_DATE_MILLIS,
  VACATION_STATUS,
  DND_STATUS,
  ENQUIRY_STATUS,
  FOLLOWUP_STATUS,
  REQUIRED_BOTTLES,
  DSR_BOTTLES,
  VAT_AMOUNT,
  CUSTOMER_TAX_CATEGORY,
  EMAIL_ID,
  STREET_NAME,
  MAIN_ROAD,
  LAND_MARK,
  BUILDING_ID,
  BUILDING_LOCATION,
  REMARKS,
  SECTION,
  PET_BOTTLE_CUSTOMER,
  ONE_TIME_CUSTOMER,
  CREDIT_CUSTOMER,
  APPROVED_FOC_BOTTLES,
  APPROVED_MARKETING_FOC_BOTTLES,
  CUSTOMER_JOINED_DATE,
  CUSTOMER_PHONE_NUMBERS,
  LATITUDE,
  LONGITUDE
FROM `riviere-a1ff4.CUSTOMERS.customer_test`;
```

*(Note: If creating directly from `CUSTOMERS_FLAT_VIEW`, replace `FROM riviere-a1ff4.CUSTOMERS.customer_test` with `FROM riviere-a1ff4.CUSTOMERS.CUSTOMERS_FLAT_VIEW`)*

---

### 3.3 Service Agreements Partitioned Snapshot & Live Hybrid View

```sql
CREATE OR REPLACE TABLE `riviere-a1ff4.SERVICE_AGREEMENTS.service_agreements_snapshot`
PARTITION BY added_date
CLUSTER BY ROUTE_NUMBER, REGION, AGREEMENT_TYPE, CUSTOMER_CATEGORY
AS ...
```

* **Table Size:** ~843,526 deduplicated records.
* **Search Index:** `service_agreements_search_idx` on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_CODE, CUSTOMER_ID, AGREEMENT_ID, BILL_ID, BUILDING_NAME, ADDED_BY_NAME)`.
* **Hybrid View:** `service_agreements_search_live` combines the snapshot table with real-time changelog events since the cutoff timestamp.
* **Scan Reduction:** From **4,423.55 MB down to ~8 MB – 65 MB** (**98.5% – 99.8% drop**).

---

## 4. Backend Implementation Flow (`rivierabackend`)

### 4.1 Architecture Diagram

```mermaid
sequenceDiagram
    autonumber
    actor Admin as Admin Web / Flutter
    participant Backend as Riviera Express Server (Port 8080)
    participant BigQuery as Google Cloud BigQuery

    Admin->>Backend: POST /api/admin/search-customers-bigquery (filters, page, queryText)
    Note over Backend: 1. Sanitize & build parameterized SQL<br/>2. If search string: direct prefix check<br/>3. If empty: cluster-filtered scan
    
    Backend->>BigQuery: Execute COUNT(1) & SELECT ... LIMIT/OFFSET
    Note over BigQuery: Clustered blocks read only<br/>(Prunes ~99% of storage blocks)
    
    BigQuery-->>Backend: Query Results + Job Statistics (Bytes Processed, CacheHit)
    Note over Backend: Log exact scan metrics ⚡<br/>Format customer records
    
    Backend-->>Admin: JSON { success: true, count: N, data: [...], metrics: {...} }
    Note over Admin: Render Customer Screen in UI
```

---

### 4.2 Key Backend Code Modifications

#### 1. Customers Controller: [src/admin/adminCustomerController.js](file:///d:/projects/rivierabackend/src/admin/adminCustomerController.js)
- **Table Reference:** Pointed to `riviere-a1ff4.CUSTOMERS.customer_realtime`.
- **Search Optimization:** Avoided `UNNEST(SEARCHABLE_FIELD)` by using pre-lowercased prefix matching:
  ```javascript
  if (isNumeric) {
    conditions.push(`(
      CUSTOMER_PHONE LIKE CONCAT('%', @cleanQuery, '%')
      OR CUSTOMER_CODE LIKE CONCAT('%', @cleanQuery, '%')
      OR CUSTOMER_ID = @cleanQuery
    )`);
  } else {
    conditions.push(`(
      CUSTOMER_NAME_LOWERCASE LIKE CONCAT(@cleanQuery, '%')
      OR CUSTOMER_NAME_LOWERCASE LIKE CONCAT('% ', @cleanQuery, '%')
      OR LOWER(BUILDING_NAME) LIKE CONCAT('%', @cleanQuery, '%')
      OR CUSTOMER_ID = @cleanQuery
    )`);
  }
  ```
- **Real-Time Diagnostics:** Retrieves `job.getQueryResults()` and logs:
  - `totalBytesProcessed`
  - `cacheHit` (detects 0-byte cost cache hits)
  - Execution duration in milliseconds

#### 2. Staff Controller: [src/admin/adminStaffController.js](file:///d:/projects/rivierabackend/src/admin/adminStaffController.js)
- **Table Reference:** Pointed to `riviere-a1ff4.STAFF_DETAILS.staff_optimized_test`.
- **Cleaned Obsolete Joins:** Removed obsolete `SEARCHABLE_FIELD` joins and removed raw JSON string parsing overhead (`JSON.parse(row.raw_data)`).
- **Diagnostics:** Logs total bytes processed and query runtime.

#### 3. Staff Report BigQuery: [src/admin/fetchStaffReportFromBigQuery.js](file:///d:/projects/rivierabackend/src/admin/fetchStaffReportFromBigQuery.js)
- Replaced 4.76 GB raw changelog window query with direct query against `staff_optimized_test`:
  ```sql
  SELECT * FROM `riviere-a1ff4.STAFF_DETAILS.staff_optimized_test`
  ORDER BY STAFF_NAME ASC
  ```
#### 4. Service Agreements: [src/admin/fetchServiceAgreementsBigQuery.js](file:///d:/projects/rivierabackend/src/admin/fetchServiceAgreementsBigQuery.js)
- **Table Reference:** Pointed to `riviere-a1ff4.SERVICE_AGREEMENTS.service_agreements_search_live` (hybrid view of partitioned base table `service_agreements_snapshot` + real-time changelog delta).
- **Partition Pruning:** `added_date BETWEEN DATE_SUB(@startDate, INTERVAL 1 DAY) AND DATE_ADD(@endDate, INTERVAL 1 DAY)`
- **Search Index:** `SEARCH(...)` on `CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_CODE, CUSTOMER_ID, AGREEMENT_ID, BILL_ID, BUILDING_NAME, ADDED_BY_NAME`.
- **In-Memory LRU Cache:** 60-second TTL cache (`agreementCache`) for 0 ms, 0 MB repeat requests.
- **Scan Reduction:** From 4.42 GB down to 2–20 MB (99.8% reduction).

#### 5. Customer Consumption & Bills: [src/admin/fetchCustomerConsumptionBigQuery.js](file:///d:/projects/rivierabackend/src/admin/fetchCustomerConsumptionBigQuery.js)
- **Table Reference:** Pointed to `riviere-a1ff4.BILLS.bills_search_live` (hybrid view of partitioned base table `bills_snapshot` + real-time changelog delta).
- **Partition Pruning:** `bill_date BETWEEN DATE_SUB(@startStr, INTERVAL 1 DAY) AND DATE_ADD(@endStr, INTERVAL 1 DAY)`
- **Clustered Filtering:** `ROUTE_NUMBER`, `REGION`, `STATUS`, `AGREEMENT_TYPE`, `DELIVERY_DAY`, `PRODUCT_CATEGORIES`, `PRODUCT_IDS`.
- **Search Index:** `SEARCH(...)` on `CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_CODE, CUSTOMER_ID, BILL_ID, BILL_NUMBER, BUILDING_NAME, ADDED_BY_NAME`.
- **Single-Pass Window Counting:** `COUNT(1) OVER()` completely eliminates the previous duplicate full-scan count query when 0 rows matched.
- **In-Memory LRU Cache:** 60-second TTL cache (`consumptionCache`) for 0 ms, 0 MB repeat requests.
#### 6. Deposit Report: [src/admin/fetchDepositReportBigQuery.js](file:///d:/projects/rivierabackend/src/admin/fetchDepositReportBigQuery.js)
- **Table Reference:** Pointed to `riviere-a1ff4.BILLS.bills_search_live` (hybrid view of partitioned base table `bills_snapshot` + real-time changelog delta).
- **Partition Pruning:** `bill_date BETWEEN DATE_SUB(@startStr, INTERVAL 1 DAY) AND DATE_ADD(@endStr, INTERVAL 1 DAY)`
- **Clustered Filtering:** `ROUTE_NUMBER`, `REGION`, `CUSTOMER_CATEGORY`, `ADDED_ADMIN_TYPE`, `DELIVERY_DAY`.
- **Search Index:** `SEARCH(...)` on `CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_CODE, CUSTOMER_ID, BILL_ID, BILL_NUMBER, BUILDING_NAME, ADDED_BY_NAME`.
- **Single-Pass Window Counting:** `COUNT(1) OVER()` completely eliminates duplicate 6.01 GB count scan when 0 rows match.
- **In-Memory LRU Cache:** 60-second TTL cache (`depositCache`) for 0 ms, 0 MB repeat requests.
- **Scan Reduction:** From 6.01 GB down to ~23 MB (99.6% reduction).

#### 7. Shifted Customers Report: [src/admin/fetchShiftedCustomersBigQuery.js](file:///d:/projects/rivierabackend/src/admin/fetchShiftedCustomersBigQuery.js)
- **Table Reference:** Pointed to `riviere-a1ff4.CUSTOMER_CARE_LOGS.shifted_customers_search_live` (hybrid view of partitioned base table `shifted_customers_snapshot` + real-time changelog delta).
- **Partition Pruning:** `shift_date BETWEEN DATE_SUB(@startStr, INTERVAL 1 DAY) AND DATE_ADD(@endStr, INTERVAL 1 DAY)`
- **Clustered Filtering:** `REGION`, `SHIFTED_REGION`, `ROUTE`, `SHIFTED_ROUTE`, `CUSTOMER_TYPE`, `STAFF_TYPE`, `STAFF_NAME`.
- **Search Index:** `SEARCH(...)` on `CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_CODE, CUSTOMER_ID, BUILDING_NAME, SHIFTED_BUILDING_NAME, SHIFTING_LOCATION, ADDED_BY_NAME`.
- **Single-Pass Window Counting:** `COUNT(1) OVER()` completely eliminates duplicate 260 MB count scan when 0 rows match.
- **In-Memory LRU Cache:** 60-second TTL cache (`shiftedCache`) for 0 ms, 0 MB repeat requests.
- **Scan Reduction:** From 259.69 MB (519.38 MB on empty results) down to **1.60 MB** (**99.4% reduction**).

#### 8. New Enquiries Report: [src/admin/fetchNewEnquiriesBigQuery.js](file:///d:/projects/rivierabackend/src/admin/fetchNewEnquiriesBigQuery.js)
- **Table Reference:** Pointed to `riviere-a1ff4.ENQUIRIES.enquiries_search_live` (hybrid view of partitioned base table `enquiries_snapshot` + real-time changelog delta).
- **Partition Pruning:** `enquiry_date BETWEEN DATE_SUB(PARSE_DATE('%Y-%m-%d', @startDateStr), INTERVAL 1 DAY) AND DATE_ADD(PARSE_DATE('%Y-%m-%d', @endDateStr), INTERVAL 1 DAY)`
- **Clustered Filtering:** `REGION`, `ROUTE_NUMBER`, `CUSTOMER_CATEGORY`, `ENQUIRY_STATUS`.
- **Search Index:** `SEARCH(...)` on `CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, ENQUIRY_ID, BUILDING_NAME, LOCATION, ADDED_BY_NAME`.
- **Single-Pass Window Counting:** `COUNT(1) OVER()` completely eliminates duplicate 304 MB count scan when 0 rows match.
- **In-Memory LRU Cache:** 60-second TTL cache (`enquiryCache`) for 0 ms, 0 MB repeat requests.
- **Scan Reduction:** From 303.93 MB (607.86 MB on empty results) down to **15.9 MB / sub-1 MB** (**95% – 99.5% reduction**).

#### 9. Service Requests Report: [src/admin/fetchServiceReportBigQuery.js](file:///d:/projects/rivierabackend/src/admin/fetchServiceReportBigQuery.js)
- **Table Reference:** Pointed to `riviere-a1ff4.SERVICE_REQUEST.service_request_search_live` (hybrid view of partitioned base table `service_request_snapshot` + real-time changelog delta).
- **Partition Pruning:** `service_date BETWEEN DATE_SUB(PARSE_DATE('%Y-%m-%d', @startDateStr), INTERVAL 1 DAY) AND DATE_ADD(PARSE_DATE('%Y-%m-%d', @endDateStr), INTERVAL 1 DAY)`
- **Clustered Filtering:** `REGION`, `ROUTE_NUMBER`, `SERVICE_STATUS`, `COMPLAINT_TYPE`.
- **Search Index:** `SEARCH(...)` on `CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, CUSTOMER_CODE, SERIAL_NUMBER, SERVICE_REQUEST_ID, ORDER_NUMBER, COMPLAINT_TYPE, BUILDING_NAME, STAFF_NAME`.
- **Single-Pass Window Counting:** `COUNT(1) OVER()` completely eliminates duplicate count scan when 0 rows match.
- **In-Memory LRU Cache:** 60-second TTL cache (`serviceCache`) for 0 ms, 0 MB repeat requests.
- **Scan Reduction:** From 9.32 MB down to **0.06 MB (66 KB)** on standard ranges (**99.3% reduction**).

#### 10. Complaints Report: [src/admin/fetchComplaintReportBigQuery.js](file:///d:/projects/rivierabackend/src/admin/fetchComplaintReportBigQuery.js)
- **Table Reference:** Pointed to `riviere-a1ff4.CUSTOMER_CARE_LOGS.complaints_search_live` (hybrid view of partitioned base table `complaints_snapshot` + real-time changelog delta).
- **Partition Pruning:** `complaint_date BETWEEN DATE_SUB(PARSE_DATE('%Y-%m-%d', @startDateStr), INTERVAL 1 DAY) AND DATE_ADD(PARSE_DATE('%Y-%m-%d', @endDateStr), INTERVAL 1 DAY)`
- **Clustered Filtering:** `REGION`, `ROUTE_NUMBER`, `STATUS`, `CALL_TYPE_STATUS`, `MAIN_ISSUE`.
- **Search Index:** `SEARCH(...)` on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, CUSTOMER_CODE, TICKET_ID, MAIN_ISSUE, COMPLAINT_BRIEF, BUILDING_NAME, ASSIGNED_TO)`.
- **Single-Pass Window Counting:** `COUNT(1) OVER()` completely eliminates duplicate 260 MB count scan when 0 rows match.
- **In-Memory LRU Cache:** 60-second TTL cache (`complaintCache`) for 0 ms, 0 MB repeat requests.
- **Scan Reduction:** From 260.29 MB (520.58 MB on empty results) down to **0.68 MB - 0.70 MB** (**99.73% reduction**).

---



## 5. Frontend Implementation Flow (`riviere`)

### 5.1 Endpoint Configuration: [lib/utils/api_urls.dart](file:///d:/projects/riviere/lib/utils/api_urls.dart)
```dart
class ApiUrls {
  // Local Testing:
  static const String backendUrl = "http://localhost:8080";
  
  // Production Cloud Run (when deployed):
  // static const String backendUrl = "https://rivierabackend-73238380235.asia-south1.run.app";
}
```

### 5.2 Redundant Call Elimination: [lib/Modules/Admin(web)/controllers/admin_controllers.dart](file:///d:/projects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart)
In `fetchStaffAtPage(int page)`:
- **Before:** Called both `fetchAllStaff()` (Firestore) and `searchStaffBigQuery()`.
- **After:** When `isUsingStaffAlgolia` (BigQuery flag) is active, it only calls `searchStaffBigQuery(page: page)`:
  ```dart
  if (isUsingStaffAlgolia) {
    await searchStaffBigQuery(page: page);
    return;
  }
  ```
- Added `Stopwatch` timers to print frontend response latency in the developer console.

---

## 6. How to Run, Test & Monitor

### Step 1: Start Backend Server
In `d:\projects\rivierabackend`:
```powershell
node src/index.js
```
The server will start listening on port `8080`.

### Step 2: Run Flutter Web App
In `d:\projects\riviere`:
```powershell
flutter run -d chrome
```

### Step 3: Inspect Logs & Verify Optimizations

#### Backend Logs Output (Terminal 1 - `node src/index.js`):
```text
⚡ [BigQuery Customers] Query Executed: 7.49 MB processed (Cache Hit: false) | Duration: 1420ms | Rows: 20
⚡ [BigQuery Customers] Query Executed: 0 MB processed (Cache Hit: true) | Duration: 45ms | Rows: 20
⚡ [BigQuery Staff Search] Executed: 0.42 MB processed (Cache Hit: false) | Duration: 380ms | Rows: 20
⚡ [fetchAllStaffBigQuery] Query Executed: 0.42 MB processed | Duration: 410ms | Total Staff: 1696
```

#### Flutter Web Console Output (Terminal 2 or Chrome DevTools):
```text
⚡ [BigQuery Customers] Response received: 20 items (Total: 4820) in 1512ms
⚡ [Staff Fetch] BigQuery retrieved 20 staff members in 460ms
```

---

## 7. Production Deployment & Cloud Run Hosting Guide

When ready to promote these changes to production:

### 1. Update Production Table Names (Optional)
If you wish to switch from `_test` tables to production names:
1. In BigQuery, name the tables `CUSTOMERS.CUSTOMER_OPTIMIZED` and `STAFF_DETAILS.STAFF_OPTIMIZED`.
2. Update `VIEW_REF` in [adminCustomerController.js](file:///d:/projects/rivierabackend/src/admin/adminCustomerController.js) and [adminStaffController.js](file:///d:/projects/rivierabackend/src/admin/adminStaffController.js).

### 2. Deploy Backend to Google Cloud Run
In `d:\projects\rivierabackend`:
```powershell
gcloud run deploy rivierabackend `
  --source . `
  --region asia-south1 `
  --project riviere-a1ff4 `
  --allow-unauthenticated
```

### 3. Switch Flutter Backend URL
In [lib/utils/api_urls.dart](file:///d:/projects/riviere/lib/utils/api_urls.dart):
```dart
static const String backendUrl = "https://rivierabackend-73238380235.asia-south1.run.app";
```

### 4. Continuous Data Sync (Scheduled Refresh)
To keep the optimized customer table in sync with real-time Firestore updates, schedule a BigQuery Scheduled Query to run every 1–2 hours or nightly:
```sql
MERGE `riviere-a1ff4.CUSTOMERS.customer_realtime` T
USING (
  SELECT * EXCEPT(row_num)
  FROM (
    SELECT 
      *,
      LOWER(CUSTOMER_NAME) AS CUSTOMER_NAME_LOWERCASE,
      SAFE.DATE(TIMESTAMP_MILLIS(SAFE_CAST(ADDED_DATE_MILLIS AS INT64))) AS added_date,
      ROW_NUMBER() OVER(PARTITION BY CUSTOMER_ID ORDER BY TIMESTAMP_MILLIS(SAFE_CAST(ADDED_DATE_MILLIS AS INT64)) DESC) as row_num
    FROM `riviere-a1ff4.CUSTOMERS.customer_test`
    WHERE TIMESTAMP_MILLIS(SAFE_CAST(ADDED_DATE_MILLIS AS INT64)) >= TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 2 HOUR)
  )
  WHERE row_num = 1
) S
ON T.CUSTOMER_ID = S.CUSTOMER_ID
WHEN MATCHED THEN
  UPDATE SET 
    CUSTOMER_NAME = S.CUSTOMER_NAME,
    CUSTOMER_NAME_LOWERCASE = S.CUSTOMER_NAME_LOWERCASE,
    CUSTOMER_PHONE = S.CUSTOMER_PHONE,
    ROUTE_NUMBER = S.ROUTE_NUMBER,
    REGION = S.REGION,
    CUSTOMER_STATUS = S.CUSTOMER_STATUS,
    CUSTOMER_CATEGORY = S.CUSTOMER_CATEGORY,
    BUILDING_NAME = S.BUILDING_NAME,
    BUILDING_NUMBER = S.BUILDING_NUMBER
WHEN NOT MATCHED THEN
  INSERT ROW;
```
