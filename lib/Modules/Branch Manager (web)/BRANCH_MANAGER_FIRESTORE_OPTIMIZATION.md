# 🔥 Branch Manager Module — Firestore Read/Write Optimization Guide

> **Date**: 2026-08-13
> **Module**: `lib/Modules/Branch Manager (web)/`
> **Main Controller/Provider**: `Providers/branch_manager_provider.dart` (16,654 lines)
> **Total Firestore Operations**: ~283 direct Firestore references
> **Module Files**: 8 controllers in `Branch Controller/`, 1 massive provider in `Providers/`, 23 view files in `views/`

---

## 📑 Table of Contents

1. [Summary Dashboard](#-summary-dashboard)
2. [Dashboard / Home Screen (`views/DashboardScreen/`, `views/HomeScreen/`)](#-section-1-dashboard--home-screen)
3. [Store / Inventory Section (`views/Store/`)](#-section-2-store--inventory-section)
4. [CRM &amp; Customer Care Section (`views/CRM/`, `customer_detailsscreen.dart`)](#-section-3-crm--customer-care-section)
5. [Accounts &amp; Cashier Settlement (`views/Accounts/`)](#-section-4-accounts--cashier-settlement)
6. [Service Agreements Section (`serviceAgreement_*.dart`)](#-section-5-service-agreements-section)
7. [Sales &amp; Phone Orders Screen (`views/sales/`, `phoneorders_branch.dart`)](#-section-6-sales--phone-orders-screen)
8. [Global / Cross-Screen Issues](#-section-7-global--cross-screen-issues)
9. [Quick Win Checklist](#-quick-win-checklist)
10. [Architecture Recommendations](#-architecture-recommendations)

---

## 📊 Summary Dashboard

| Category / Area                  | Primary Issue                                    | Est. Docs Affected    | Severity  | Fix Priority |
| -------------------------------- | ------------------------------------------------ | --------------------- | --------- | ------------ |
| **Dashboard Metrics**      | 5 Parallel`.count()` Queries per metric tab    | Hundreds per call     | 🔴 High   | P0           |
| **Store & Inventory**      | N Subcollection Reads (`STOCKS/{id}/PRODUCTS`) | N × 20 products      | 🔴 High   | P0           |
| **CRM / Activity Logs**    | Unbounded`.get()` without pagination limit     | Thousands             | 🔴 High   | P1           |
| **Regions & Routes**       | Repeated`REGIONS` and `ROUTES` fetches       | 10-50 per fetch       | 🟡 Medium | P2           |
| **Staff & Stock Transfer** | Multiple direct collection scans                 | Hundreds              | 🟡 Medium | P2           |
| **Service Agreements**     | Client-side filtering after full snapshot load   | Hundreds to Thousands | 🟡 Medium | P2           |

---

## 🏠 Section 1: Dashboard / Home Screen

**View Files**:

- `views/DashboardScreen/`
- `views/HomeScreen/`
  **Controller File**: `Providers/branch_manager_provider.dart`
  **Key Functions**: `fetchBranchPhoneOrdersCounts()`, `fetchBranchTicketCounts()`, `fetchBranchShiftLocationCounts()`

### Issue D1: 5 Parallel `.count()` Queries Executed Repeatedly for Metrics

**Line**: 1813–1843, 2070–2085, 2120–2130
**Severity**: 🔴 High

```dart
// ❌ CURRENT: 5 separate count queries fired simultaneously for Phone Orders metrics
final results = await Future.wait([
  collection.where('REGION_ID', isEqualTo: regionID).where("CALL_TYPE", isEqualTo: 'PHONEORDER').where("PHONE_ORDER_STATUS", isEqualTo: 'COMPLETED').count().get(),
  collection.where('REGION_ID', isEqualTo: regionID).where("CALL_TYPE", isEqualTo: 'PHONEORDER').where("PHONE_ORDER_STATUS", isEqualTo: 'PENDING').count().get(),
  collection.where('REGION_ID', isEqualTo: regionID).where("CALL_TYPE", isEqualTo: 'PHONEORDER').where("PHONE_ORDER_STATUS", isEqualTo: 'CANCELLED').count().get(),
  collection.where('REGION_ID', isEqualTo: regionID).where("CALL_TYPE", isEqualTo: 'PHONEORDER').where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled').count().get(),
  collection.where('REGION_ID', isEqualTo: regionID).where("CALL_TYPE", isEqualTo: 'PHONEORDER').count().get(),
]);
```

**Impact**:
Every time the dashboard metrics or tabs update, 5 separate network queries are sent for Phone Orders, 3-5 for Tickets, and 3 for Shift Locations. While `.count()` is cheaper than document fetches, 13+ parallel queries on every dashboard rebuild burn unnecessary index lookups and network round-trips.

**Fix**:
Store aggregated counter metrics inside a single summary document (e.g., `DASHBOARD_COUNTERS/{regionId}`) updated via Cloud Functions, OR combine status queries where possible.

```dart
// ✅ OPTIMIZED: Read 1 aggregated dashboard counters document instead of 13+ count queries
final doc = await db.collection("DASHBOARD_COUNTERS").doc(regionID).get();
final data = doc.data() ?? {};

phoneOrdersBranchDeliveredCount = data['PHONEORDER_COMPLETED'] ?? 0;
phoneOrdersBranchPendingCount = data['PHONEORDER_PENDING'] ?? 0;
phoneOrdersBranchCancelledCount = data['PHONEORDER_CANCELLED'] ?? 0;
phoneOrdersBranchRecheduledCount = data['PHONEORDER_RESCHEDULED'] ?? 0;
totalBranchPhoneOrders = data['PHONEORDER_TOTAL'] ?? 0;
```

---

## 📦 Section 2: Store / Inventory Section

**View Files**: `views/Store/`
**Controller File**: `Providers/branch_manager_provider.dart`
**Key Functions**: `_setupProductsSubscriptionGM()`, `fetchWarehouseStock()`, `_setupProductsSubscriptionRoute()`

### Issue S1: Multi-Warehouse Subcollection Iteration (N Queries in Loop)

**Line**: 3946–3958
**Severity**: 🔴 High

```dart
// ❌ CURRENT: Fetches warehouse list, then iterates to issue 1 subcollection query per warehouse
for (var warehouseDoc in warehousesSnapshot.docs) {
  productQueries.add(
    db.collection("STOCKS").doc(warehouseDoc.id).collection("PRODUCTS").get(),
  );
}
List<QuerySnapshot> allProductsSnapshots = await Future.wait(productQueries);
```

**Impact**:
If a region has 10 warehouses/routes, opening the store screen triggers 1 main collection read + 10 subcollection reads, downloading all product documents across every warehouse simultaneously.

**Fix**:
Use a `collectionGroup("PRODUCTS")` query filtered by region or active warehouse IDs, or cache warehouse stock locally.

```dart
// ✅ OPTIMIZED: Single Collection Group query for all warehouse products in the region
final querySnapshot = await db
    .collectionGroup("PRODUCTS")
    .where("REGION_ID", isEqualTo: selectedRegionIdForSalesAndStock)
    .get();
```

---

### Issue S2: Missing Cache for Frequently Viewed Stock Items

**Line**: 3875–3879, 4225–4227
**Severity**: 🟡 Medium

`_setupProductsSubscription()` and `_setupProductsSubscriptionRoute()` reload `STOCKS/{id}/PRODUCTS` every time a tab or route dropdown selection changes, clearing and re-building `petBottlesData`, `accessoriesData`, and `othersData`.

**Fix**:
Cache stock data per route/warehouse in memory with a 5-minute TTL.

```dart
Map<String, Map<String, dynamic>> _stockCache = {};
DateTime? _stockCacheTime;

Future<void> fetchStockWithCache(String stockId) async {
  if (_stockCache.containsKey(stockId) && 
      _stockCacheTime != null && 
      DateTime.now().difference(_stockCacheTime!) < Duration(minutes: 5)) {
    _populateStockDataFromCache(_stockCache[stockId]!);
    return;
  }
  // Fetch from Firestore and update cache...
}
```

---

## 👥 Section 3: CRM & Customer Care Section

**View Files**:

- `views/CRM/`
- `views/customer_detailsscreen.dart`
  **Controller File**: `Providers/branch_manager_provider.dart`
  **Key Functions**: `fetchBranchInitalActivities()`, `fetchMoreBranchActivities()`

### Issue C1: Unbounded Queries in Activity Log Fetching

**Line**: 443–496, 553–560
**Severity**: 🔴 High

```dart
// ❌ CURRENT: Fetches initial branch activities with no hard upper cap on total documents
final value1 = await query.get();
```

**Impact**:
When opening the CRM / Activity Screen, all matching `CUSTOMER_CARE_LOGS` are retrieved into memory at once. Over time, as logs grow into thousands of records, this screen will experience slow load times and huge read costs.

**Fix**:
Enforce explicit `.limit(20)` pagination on all log queries.

```dart
// ✅ OPTIMIZED: Strictly limit initial activity query size
Query query = db.collection("CUSTOMER_CARE_LOGS")
    .where("REGION_ID", isEqualTo: regionId)
    .orderBy("CREATED_AT", descending: true)
    .limit(20);

final snapshot = await query.get();
```

---

## 💰 Section 4: Accounts & Cashier Settlement

**View Files**: `views/Accounts/`
**Controller File**: `Providers/branch_manager_provider.dart`
**Key Functions**: `fetchCashierSettlement()`, settlement queries

### Issue A1: Direct Queries on Settlement Collections Without Date Boundary

**Line**: 2893
**Severity**: 🟡 Medium

Settlement records (`CASHIER_SETTLEMENT`) are fetched without strict default date boundaries, loading historical settlements into memory.

**Fix**:
Default all account/settlement views to filter by the current month or selected date range before calling `.get()`.

```dart
// ✅ OPTIMIZED: Always attach date range constraints
Query query = db.collection('CASHIER_SETTLEMENT')
    .where('REGION_ID', isEqualTo: regionId)
    .where('DATE', isGreaterThanOrEqualTo: startOfMonth)
    .where('DATE', isLessThanOrEqualTo: endOfMonth);
```

---

## 📄 Section 5: Service Agreements Section

**View Files**:

- `views/serviceAgreement_tabBar.dart`
- `views/serviceAgreement_with_cancel.dart`
- `views/serviceAgreement_with_extra.dart`
- `views/serviceAgreement_with_lost.dart`
- `views/serviceAgreement_with_return.dart`
- `views/serviceAgreements_with_new.dart`
  **Controller File**: `Providers/branch_manager_provider.dart`

### Issue SA1: Client-Side Filtering After Snapshot Retrieval

**Severity**: 🟡 Medium

Service agreements for Cancelled, Extra, Lost, Return, and New tabs fetch broad agreement snapshots and perform filtering in Dart memory (`.where(...)` in Dart) rather than pushing filters down to Firestore queries.

**Fix**:
Move tab-specific filters directly into the Firestore query (`.where("AGREEMENT_STATUS", isEqualTo: tabStatus)`).

---

## 📑 Section 6: Sales & Phone Orders Screen

**View Files**:

- `views/sales/`
- `views/phoneorders_branch.dart`
  **Controller File**: `Providers/branch_manager_provider.dart`

### Issue S1: Un-debounced Search Queries on Phone Orders

**Line**: 2492–2544
**Severity**: 🟡 Medium

When searching phone orders by customer name or phone number, queries trigger on typing without a debounce delay.

**Fix**:
Add a 400ms debounce timer to the search input text controller before executing `query.get()`.

---

## 🌐 Section 7: Global / Cross-Screen Issues

### Issue G1: Repeated Fetch of `REGIONS` and `ROUTES`

**Line**: 391–407 (`fetchRegions`), 2175 (`REGIONS` in reports), 416–435 (`fetchRoutes`)
**Severity**: 🟡 Medium

`REGIONS` and `ROUTES` are fetched multiple times across different sub-providers and screen initializers instead of relying on a single shared memory cache.

**Fix**:
Share the global region/route cache created for the Admin module with the Branch Manager module.

---

## ✅ Quick Win Checklist

| # | Screen / Section      | Issue Description                             | Recommended Fix                             | Est. Savings              | Status |
| - | --------------------- | --------------------------------------------- | ------------------------------------------- | ------------------------- | ------ |
| 1 | Dashboard Metrics     | 13+ parallel`.count()` calls on tab refresh | Single`DASHBOARD_COUNTERS` doc            | ~90% query reduction      | ⬜     |
| 2 | Store / Inventory     | N warehouse subcollection reads in loop       | `collectionGroup("PRODUCTS")`             | N queries → 1 query      | ⬜     |
| 3 | Store / Inventory     | Re-fetching product stock on tab toggle       | Implement 5-min memory cache                | Significant read savings  | ⬜     |
| 4 | CRM / Activities      | Unbounded`.get()` on `CUSTOMER_CARE_LOGS` | Add`.limit(20)` to initial query          | Bounded reads             | ⬜     |
| 5 | Accounts / Settlement | Settlement queries without date limits        | Add default current-month filter            | Reduced doc payload       | ⬜     |
| 6 | Service Agreements    | Memory filtering for tabs                     | Move status filter to Firestore`.where()` | Lower memory & read size  | ⬜     |
| 7 | Phone Orders          | Search query triggers on every keystroke      | Add 400ms debounce timer                    | Prevents rapid fire reads | ⬜     |
| 8 | Global                | Multiple`REGIONS` / `ROUTES` fetches      | Shared singleton memory cache               | Deduplicated reads        | ⬜     |

---

## 🏗️ Architecture Recommendations

1. **Shared Cache Manager**:
   Reuse `FirestoreCache` across both Admin (Web) and Branch Manager (Web) modules for static data like `REGIONS`, `ROUTES`, `PRODUCT_CATEGORIES`, and `PRODUCTS`.
2. **Server-Side Aggregations for Dashboard**:
   Instead of calculating total, completed, pending, and cancelled counts on the client via multiple queries, use Firebase Cloud Functions to maintain a real-time counter document per region.
3. **Enforce Hard Limits on All List Views**:
   Ensure every list screen (`CUSTOMER_CARE_LOGS`, `STOCK_TRANSFER`, `CASHIER_SETTLEMENT`) has a mandatory `.limit(20)` or `.limit(50)` on initial load.
