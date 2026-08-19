# 👔 Sales Manager Module Firestore Optimization Guide

This document details the audit, query patterns, and optimization recommendations for the **Sales Manager Module** (`lib/Modules/SalesManager/controllers/`).

---

## 📊 Summary of Identified Optimization Candidates

| # | Function Name | File & Location | Screen / Flow | Primary Bottleneck / Read Waste | Proposed Optimization |
|---|---------------|-----------------|---------------|---------------------------------|-----------------------|
| **1** | `getCustomersDetailsSalesManagerInactive` | [`salesManagerMainProvider.dart:610`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L610) | Inactive Customers Tab | Unpaginated `.get()` downloading all inactive customers across the entire region at once | **Add query pagination (`.limit(10)` & `startAfterDocument`) like active customer list** |
| **2** | `getRouteNumbers` | [`salesManagerMainProvider.dart:2413`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2413) | Filter Dropdown / Route Selector | Unfiltered `ROUTES.get()` full scan downloading all company routes | **Scoped region query `.where('REGION_ID', isEqualTo: regionId)` or cache** |
| **3** | `filterRoutesForSalesExecutive` & `setRoutesForSalesExecutive` | [`salesManagerMainProvider.dart:2277`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2277) & [`2479`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2479) | Sales Executive Dropdown Change | Re-queries `STAFF_DETAILS` by `STAFF_NAME` every time executive changes | **Map from existing executive cache without Firestore queries** |
| **4** | `fetchShiftLocationRequests` & `fetchAssignedShiftLocationRequests` | [`salesManagerMainProvider.dart:2585`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2585) & [`2737`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2737) | Shift Location Request Screen | Unscoped full collection scan on `SHIFT_LOCATION_REQUEST` across all company regions | **Scope query by `.where('REGION_ID', isEqualTo: regionId)`** |
| **5** | `fetchExecutive` | [`salesmanager_Home_Screen_Controller.dart:6153`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart#L6153) | Task Filter Screen | Re-queries `STAFF_DETAILS` for executives on every filter dialog open | **In-memory cache per region** |

---

## 🛠️ Detailed Issue Breakdown & Solutions

---

### 1. `getCustomersDetailsSalesManagerInactive` — Unpaginated Region Scan
- **File**: [`salesManagerMainProvider.dart:610-678`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L610-L678)
- **Active Trigger**: Inactive Customers list tab.
- **Problem**:
  `getCustomersDetailsSalesManager` (Active tab) is properly paginated with `.limit(10)` and `startAfterDocument`. However, `getCustomersDetailsSalesManagerInactive` does not have a limit, pulling every single inactive customer in the region in a single batch.
- **Proposed Fix**:
  Apply identical 10-item pagination with infinite scrolling.

---

### 2. `getRouteNumbers` — Unfiltered Full `ROUTES` Scan
- **File**: [`salesManagerMainProvider.dart:2413-2438`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2413-L2438)
- **Active Trigger**: Route selection dropdown.
- **Problem**:
  Executes `db.collection("ROUTES").get()` without filtering by `REGION_ID`.
- **Proposed Fix**:
  Filter by `.where("REGION_ID", isEqualTo: regionId)` (like `getRouteNumbersForSalesExecutive`), or use in-memory caching.

---

### 3. `filterRoutesForSalesExecutive` & `setRoutesForSalesExecutive` — Redundant Staff Queries
- **File**: [`salesManagerMainProvider.dart:2277-2313`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2277-L2313) & [`2479-2515`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2479-L2515)
- **Active Trigger**: Changing selected Sales Executive in dropdowns.
- **Problem**:
  When selecting a Sales Executive from the dropdown, it makes a Firestore query `where('STAFF_NAME', isEqualTo: name)` to retrieve their assigned routes.
- **Proposed Fix**:
  Store the staff member's `STAFF_ROUTE` list in memory when `getSalesExecutiveNames()` or `getSalesExecutiveName()` runs, eliminating subsequent network queries on dropdown selection.

---

### 4. `fetchShiftLocationRequests` & `fetchAssignedShiftLocationRequests` — Unscoped Company-wide Queries
- **File**: [`salesManagerMainProvider.dart:2585-2637`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2585-L2637) & [`2737-2790`](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L2737-L2790)
- **Active Trigger**: Shift Location Requests tab in Sales Manager.
- **Problem**:
  Queries `SHIFT_LOCATION_REQUEST` with only `where('REQUEST_STATUS', isEqualTo: 'PENDING')`, fetching requests from all company regions and filtering client-side.
- **Proposed Fix**:
  Add `.where('REGION_ID', isEqualTo: regionId)`.
