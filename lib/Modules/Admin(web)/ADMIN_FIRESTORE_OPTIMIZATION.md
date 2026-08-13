# 🔥 Admin Module — Firestore Optimization Guide

> **Date**: 2026-08-13
> **Module**: `lib/Modules/Admin(web)/`
> **Main Controller**: `controllers/admin_controllers.dart` (44,384 lines)
> **Total Firestore Operations**: ~2,551
> **Total Reads**: ~289 `.get()` calls
> **Total Writes**: ~607 `.set()` / `.update()` / `.delete()` / `.add()` calls

---

## 📑 Table of Contents

1. [Summary Dashboard](#-summary-dashboard)
2. [Startup / App Init (Constructor)](#-section-1-startup--app-init-constructor)
3. [Region Screen](#-section-2-region-screen)
4. [Staff Screen](#-section-3-staff-screen)
5. [Products Screen](#-section-4-products-screen)
6. [Buildings Screen](#-section-5-buildings-screen)
7. [Customers Screen](#-section-6-customers-screen)
8. [Coupons Screen](#-section-7-coupons-screen)
9. [Reports Screen](#-section-8-reports-screen)
10. [Complaints Section](#-section-9-complaints-section)
11. [Notifications Screen](#-section-10-notifications-screen)
12. [DSR Clearance Screen](#-section-11-dsr-clearance-screen)
13. [Locations &amp; Zones Screen](#-section-12-locations--zones-screen)
14. [Routes Screen](#-section-13-routes-screen)
15. [FOC Request Screen](#-section-14-foc-request-screen)
16. [Offers Screen](#-section-15-offers-screen)
17. [Global / Cross-Screen Issues](#-section-16-global--cross-screen-issues)
18. [Quick Win Checklist](#-quick-win-checklist)
19. [Architecture Recommendations](#-architecture-recommendations)

---

## 📊 Summary Dashboard

| Collection              | Full Scans     | Estimated Docs | Cost per Scan | Fix Priority |
| ----------------------- | -------------- | -------------- | ------------- | ------------ |
| `BUILDINGS`           | 1 (on startup) | ~29,000+       | 29,000 reads  | 🔴 P0        |
| `CUSTOMERS`           | 1 (on startup) | Thousands      | All docs read | 🔴 P0        |
| `PRODUCTS`            | 14+ times      | ~20-50         | 14× cost     | 🔴 P0        |
| `STAFF_DETAILS`       | 8+ times       | Hundreds       | 8× cost      | 🔴 P1        |
| `STOCKS`              | 7+ times       | ~50-100        | 7× cost      | 🔴 P1        |
| `REGIONS`             | 6+ times       | ~5-10          | 6× cost      | 🟡 P2        |
| `BILLS`               | 1 (startup)    | Could be huge  | All docs read | 🟡 P2        |
| `COUPONS`             | 3+ times       | ~20-50         | 3× cost      | 🟡 P3        |
| `CUSTOMER_COMPLAINTS` | 1              | Growing        | Unbounded     | 🟡 P3        |

---

## 🚀 Section 1: Startup / App Init (Constructor)

**File**: `admin_controllers.dart`
**Function**: `_loadEssentialData()`
**Line**: 115
**Triggered**: Every time `AdminProvider()` is created (app launch / login)

### Current Startup Reads

| Order | Function Called                  | Collection                       | Issue                                           |
| ----- | -------------------------------- | -------------------------------- | ----------------------------------------------- |
| 1     | `fetchRegionsFromFirestore()`  | `REGIONS`                      | Full scan                                       |
| 2     | `fetchRegions()`               | `REGIONS`                      | ❌**Duplicate** — same collection again  |
| 3     | `getRegionsForAdmin()`         | `REGIONS`                      | ❌**Triplicate** — same collection again |
| 4     | `fetchJobRoles()`              | `JOB_ROLES`                    | Full scan (OK — small collection)              |
| 5     | `getJobRollForAdmin()`         | Unknown                          | Needs check                                     |
| 6     | `getLocations()`               | `LOCATIONS`                    | Full scan (all locations)                       |
| 7     | `getProductCategories()`       | `PRODUCT_CATEGORIES`           | Full scan (OK — small)                         |
| 8     | `getProductsPriceByCategory()` | `PRODUCTS` + `STOCKS` (N×M) | 🔴**MOST EXPENSIVE**                      |
| 9     | `getAllOffers()`               | `OFFERS`                       | Full scan                                       |
| 10    | `fetchCouponNamesForReport()`  | `COUPONS`                      | Full scan                                       |

### Issues

| #  | Issue                                                          | Severity    | Line          |
| -- | -------------------------------------------------------------- | ----------- | ------------- |
| S1 | `REGIONS` fetched 3 times on startup                         | 🔴 Critical | 121, 127, 128 |
| S2 | `getProductsPriceByCategory()` has N×M loop (see Section 4) | 🔴 Critical | 139           |
| S3 | Too many collections loaded at once — blocks UI               | 🟡 Medium   | 115-148       |

### How to Fix

```dart
// ✅ REPLACE _loadEssentialData() with:
Future<void> _loadEssentialData() async {
  // Step 1: Single REGIONS fetch (replaces 3 separate calls)
  await getRegionsCached();
  
  // Step 2: Small static collections
  await fetchJobRoles();
  
  // Step 3: REMOVE getProductsPriceByCategory() from startup
  // Load it only when user navigates to Products screen
  
  // Step 4: REMOVE getLocations() — load on demand when user
  // opens Locations screen or dropdown
}
```

---

## 🗺️ Section 2: Region Screen

**View File**: `views/addRegionScreen/addRegionScreen.dart`
**Functions**: `addRegionsForAdmin()`, `editRegionForAdmin()`, `deleteRegion()`

### Issue R1: `addRegionsForAdmin()` — PRODUCTS Fetched Twice

**Line**: 2416 and 2470
**Severity**: 🔴 Critical

```dart
// ❌ Line 2416 — First fetch
final productsSnapshot = await db.collection("PRODUCTS").get();

// ... processing ...

// ❌ Line 2470 — EXACT SAME fetch again, 54 lines later!
final snapshot = await db.collection("PRODUCTS").get();
```

**Fix**: Delete the second fetch at line 2470. Reuse `productsSnapshot` variable.

---

### Issue R2: `addRegionsForAdmin()` — Sequential Writes Inside Loop

**Line**: 2475–2493
**Severity**: 🟡 Medium

```dart
// ❌ CURRENT: One network call PER product
for (var element in snapshot.docs) {
  await db.collection("STOCKS").doc(stockDocId)
      .collection("PRODUCTS").doc(element.id)
      .set({...}, SetOptions(merge: true));  // N separate round-trips
}
```

**Fix**: Use `WriteBatch`:

```dart
// ✅ FIX: Batch all writes
final batch = db.batch();
for (var element in productsSnapshot.docs) {
  batch.set(
    db.collection("STOCKS").doc(stockDocId)
        .collection("PRODUCTS").doc(element.id),
    {...}, SetOptions(merge: true),
  );
}
await batch.commit();  // 1 network call
```

---

### Issue R3: `REGIONS` Fetched in 6 Different Functions

**Severity**: 🟡 Medium

| Function                        | Line  | Called From                |
| ------------------------------- | ----- | -------------------------- |
| `fetchRegionsFromFirestore()` | 26173 | Startup, Reports screen    |
| `getAllregions()`             | 695   | Background load            |
| `getRegionsForAdmin()`        | 2600  | Startup, after region edit |
| `fetchRegions()`              | 13565 | Startup                    |
| `getRegion()`                 | 11183 | Products section           |
| `fetchAllRegions()`           | —    | Background load            |

**Fix**: Create ONE cached function, replace all 6:

```dart
List<RegionModel>? _regionsCache;

Future<List<RegionModel>> getRegionsCached({bool force = false}) async {
  if (!force && _regionsCache != null) return _regionsCache!;
  final snapshot = await db.collection('REGIONS').get();
  _regionsCache = snapshot.docs.map((d) => RegionModel.fromMap(d.data())).toList();
  return _regionsCache!;
}

void invalidateRegionsCache() => _regionsCache = null;
```

---

## 👤 Section 3: Staff Screen

**View Files**:

- `views/addStaffScreen/AddStaffScreen.dart` — Add Staff
- `views/addStaffScreen/EditStaff.dart` — Edit Staff
- `views/addStaffScreen/StaffListScreen.dart` — Staff List
- `views/addStaffScreen/tabScreens.dart` — Staff Tabs / Filters

### Issue ST1: `editStaffDetails()` — Duplicate Code Block (Copy-Paste Bug)

**Line**: 9231–9245
**Severity**: 🔴 Critical (wasted reads + upload)

```dart
// ❌ Lines 9226-9235: First block
if (selectedStaffImage != null) {
  finalImageUrl = await uploadStaffImageToFirebase();
} else {
  final staffDoc = await db.collection("STAFF_DETAILS").doc(staffId).get();
  if (staffDoc.exists) { finalImageUrl = staffDoc["STAFF_IMAGE"]; }
}

// ❌ Lines 9237-9245: EXACT SAME BLOCK AGAIN (copy-paste bug!)
if (selectedStaffImage != null) {
  finalImageUrl = await uploadStaffImageToFirebase();
} else {
  final staffDoc = await db.collection("STAFF_DETAILS").doc(staffId).get();
  if (staffDoc.exists) { finalImageUrl = staffDoc["STAFF_IMAGE"]; }
}
```

**Fix**: Delete lines 9237-9245 entirely. The first block is sufficient.

**Savings**: 1 wasted Firestore read + 1 wasted Firebase Storage upload per edit.

---

### Issue ST2: `_getRegionCounts()` + `_getStaffRoleCounts()` — Double Full Scan

**Line**: 7056 and 7086
**Called From**: `_fetchAllFilterCountsOptimized()` at line 7025
**Screen**: Staff List → Filter tabs
**Severity**: 🔴 Critical

```dart
// ❌ CURRENT: Both run IN PARALLEL via Future.wait
await Future.wait([
  _getRegionCounts(),       // Fetches ALL STAFF_DETAILS
  _getStaffRoleCounts(),    // Fetches ALL STAFF_DETAILS AGAIN
  _getTotalCount(),
]);
```

Both functions fetch the ENTIRE `STAFF_DETAILS` collection just to count values.

**Fix**: Single fetch + local counting:

```dart
Future<void> _fetchAllFilterCountsOptimized() async {
  final snapshot = await db.collection("STAFF_DETAILS")
      .select(['STAFF_REGION', 'STAFF_JOB_ROLE', 'STATUS']).get();
  
  regionCounts.clear();
  staffRoleCounts.clear();
  
  for (var doc in snapshot.docs) {
    final data = doc.data();
    final regionId = data['STAFF_REGION']?.toString() ?? '';
    final role = data['STAFF_JOB_ROLE']?.toString() ?? '';
    final status = data['STATUS']?.toString() ?? '';
  
    // Count for region filter
    if ((selectedStaffRole == 'All' || role == selectedStaffRole) &&
        (selectedStatuss == 'All' || status == selectedStatuss)) {
      regionCounts[regionId] = (regionCounts[regionId] ?? 0) + 1;
    }
    // Count for role filter
    if ((selectedRegionId == 'All' || regionId == selectedRegionId) &&
        (selectedStatuss == 'All' || status == selectedStatuss)) {
      staffRoleCounts[role] = (staffRoleCounts[role] ?? 0) + 1;
    }
  }
  staffDocCount = snapshot.docs.length;
}
```

**Savings**: 2 full scans → 1 scan (50% reduction).

---

### Issue ST3: `addStaffDetails()` — Full PRODUCTS Fetch

**Line**: 5517
**Screen**: AddStaffScreen → Save button
**Severity**: 🟡 Medium

```dart
// ❌ Full PRODUCTS + COUPONS fetch when adding a staff member
db.collection('PRODUCTS').get(),
db.collection('COUPONS').where('REGION_ID', isEqualTo: regionId).get(),
```

**Fix**: Use cached products (from global cache). COUPONS with `.where()` is acceptable.

---

### Issue ST4: `uploadBase64Images()` — Bulk Migration in App

**Line**: 17572–17597
**Severity**: 🟡 Medium (but dangerous if accidentally called)

Fetches ALL staff, then sequentially writes to each document. This is a one-time migration task.

**Fix**: Move to a Cloud Function or admin script. Add a guard to prevent accidental re-runs.

---

## 📦 Section 4: Products Screen

**View Files**:

- `views/productsScreen/productsScreen.dart` — Product List
- `views/productsScreen/addProductScreen.dart` — Add Product
- `views/productsScreen/productEditScreen.dart` — Edit Product

### Issue P1: `getProductsPriceByCategory()` — ⚠️ MOST EXPENSIVE FUNCTION

**Line**: 11576–11653
**Called From**: Startup (`_loadEssentialData`)
**Severity**: 🔴 CRITICAL (HIGHEST PRIORITY)

```dart
// ❌ CURRENT CODE:
var productPriceData = await db.collection("PRODUCTS").get();     // Fetch N products

for (var doc in productPriceData.docs) {                          // For EACH product:
  var stocksSnapshot = await db.collection("STOCKS").get();       //   ← FULL STOCKS SCAN!
  WriteBatch batch = db.batch();
  for (var stockDoc in stocksSnapshot.docs) {                     //   Update M stocks
    batch.update(productRefInStock, {...});                        //   N × M writes
  }
  await batch.commit();
}
```

**Cost Calculation**:

- 20 products × 1 STOCKS scan per product = 20 full STOCKS scans
- 20 products × 50 stocks = 1,000 batch writes
- **THIS RUNS ON EVERY APP STARTUP**

**Fix**:

```dart
Future<void> getProductsPriceByCategory() async {
  final productPriceData = await db.collection("PRODUCTS")
      .orderBy('PRODUCT_ID', descending: true).get();
  
  // ✅ Fetch STOCKS ONCE, OUTSIDE the loop
  final stocksSnapshot = await db.collection("STOCKS").get();
  
  WriteBatch batch = db.batch();
  int ops = 0;
  List<WriteBatch> batches = [batch];
  
  for (var doc in productPriceData.docs) {
    final productId = doc.data()['PRODUCT_ID'];
    final priceData = doc.data()['PRODUCT_PRICE'];
  
    for (var stockDoc in stocksSnapshot.docs) {
      if (ops >= 450) {
        batch = db.batch();
        batches.add(batch);
        ops = 0;
      }
      batch.update(
        stockDoc.reference.collection("PRODUCTS").doc(productId),
        {"PRODUCT_PRICE": priceData, "UPDATED_AT": FieldValue.serverTimestamp()},
      );
      ops++;
    }
  }
  
  for (var b in batches) await b.commit();
}
```

**Savings**: N full STOCKS scans → 1 scan. Network calls: N → ceil(N×M / 450).

---

### Issue P2: `updateStocksInBackground()` — Full STOCKS Scan

**Line**: 10634–10676
**Called From**: After adding a product
**Severity**: 🟡 Medium

```dart
// ❌ Fetches ALL stocks, then writes to each
final stockSnapshot = await db.collection("STOCKS").get();
for (String stockDocId in stockDocIds) {
  batch.set(db.collection("STOCKS").doc(stockDocId)
      .collection("PRODUCTS").doc(productId), regionProductData);
}
```

**Fix**: Consider moving to a Cloud Function triggered on PRODUCTS document write.

---

### Issue P3: `editProduct()` — Full STOCKS Scan

**Line**: 11438
**Screen**: productEditScreen → Save button
**Severity**: 🟡 Medium

Same pattern: Fetches all STOCKS just to update product info in each stock's subcollection.

**Fix**: Same as P2 — Cloud Function or cache the stock doc IDs.

---

### Issue P4: `deleteProduct()` — Full STOCKS Scan

**Line**: 11787
**Screen**: Products screen → Delete button
**Severity**: 🟡 Medium

Same pattern.

---

## 🏢 Section 5: Buildings Screen

**View File**: `views/addBuildingScreen/addBuildingScreen.dart`

### Issue B1: `getBuildings()` — 29,000+ Documents Fetched On Startup

**Line**: 14533–14595
**Called From**: `_loadBackgroundData()` (startup, commented out but referenced)
**Severity**: 🔴 CRITICAL

```dart
// ❌ CURRENT: Fetches EVERY building in the database
final QuerySnapshot snapshot = await db.collection("BUILDINGS").get();
// Result: 29,316 documents = 29,316 Firestore reads
```

**Fix**:

```dart
// ✅ Option A: Load by region + paginate
Future<void> getBuildingsByRegion(String regionId, {int limit = 100}) async {
  final snapshot = await db.collection("BUILDINGS")
      .where("REGION_ID", isEqualTo: regionId)
      .orderBy("BUILDING_NAME")
      .limit(limit)
      .get();
  // Process results...
}

// ✅ Option B: Only load when user opens Buildings screen
// Remove from constructor / background loading entirely
```

**Savings**: ~29,000 reads → ~100 reads per page view.

---

### Issue B2: `getBuildingDetailsRoutes()` — Filtered but No Limit

**Line**: 4514
**Screen**: Building details in routes
**Severity**: 🟡 Medium

```dart
// ❌ No limit on results
var datas = await query.orderBy("ADDED_DATE", descending: true).get();
```

**Fix**: Add `.limit(50)` or pagination.

---

## 👥 Section 6: Customers Screen

**View Files**:

- `views/customersScreen/customerScreen.dart` — Customer List
- `views/customersScreen/addCustomerScreen.dart` — Add Customer
- `views/customersScreen/view_exisiting_customer_details.dart` — View Details

### Issue C1: `getCustomers()` — Full Collection Scan

**Line**: 13953–14054
**Severity**: 🔴 Critical

```dart
// ❌ Fetches ALL customers
final QuerySnapshot snapshot = await db.collection("CUSTOMERS").get();
```

**Fix**:

```dart
// ✅ Paginate with filters
Future<void> getCustomers({
  String? regionId,
  String? routeNo,
  int limit = 50,
}) async {
  Query query = db.collection("CUSTOMERS")
      .orderBy("ADDED_DATE", descending: true)
      .limit(limit);
  
  if (regionId != null && regionId.isNotEmpty) {
    query = query.where("REGION", isEqualTo: regionId);
  }
  if (routeNo != null && routeNo.isNotEmpty) {
    query = query.where("ROUTE", isEqualTo: routeNo);
  }
  
  final snapshot = await query.get();
  // Process + store lastDocument for next page...
}
```

---

### Issue C2: `addCustomerComplaint()` — 3 Sequential Writes

**Line**: 15603, 15608, 15617
**Screen**: `view_exisiting_customer_details.dart` → Complaint form
**Severity**: 🟢 Low (easy fix)

```dart
// ❌ CURRENT: 3 separate network calls
await db.collection("CUSTOMER_LOGS").doc(key).set(ticketData, ...);
await db.collection("CUSTOMER_COMPLAINTS").doc(complaintId).set(complaintData, ...);
await db.collection("CUSTOMER_CARE_LOGS").doc(complaintIdSale).set(complaintDataSalesMan, ...);
```

**Fix**:

```dart
// ✅ Batch all 3 writes
final batch = db.batch();
batch.set(db.collection("CUSTOMER_LOGS").doc(key), ticketData, SetOptions(merge: true));
batch.set(db.collection("CUSTOMER_COMPLAINTS").doc(complaintId), complaintData, SetOptions(merge: true));
batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(complaintIdSale), complaintDataSalesMan, SetOptions(merge: true));
await batch.commit();
```

---

## 🎟️ Section 7: Coupons Screen

**View Files**:

- `views/couponsScreen/couponsScreen.dart` — Coupon List
- `views/couponsScreen/addCouponScreen.dart` — Add Coupon
- `views/couponsScreen/rearrangeCouponsScreen.dart` — Reorder Coupons

### Issue CP1: `deleteCouponFromStocks()` — N × M Cascading Reads

**Line**: 31640–31720
**Screen**: Coupons screen → Delete button
**Severity**: 🟡 Medium

```dart
// ❌ CURRENT: For each stock × each targetId = many reads
await Future.wait(stockSnapshot.docs.map((stockDoc) async {
  for (final id in targetIds) {
    final docSnap = await productRef.get();                   // Read
    final querySnap = await productsCollection
        .where("COUPON_ID", isEqualTo: id).get();            // Read
  }
}));
```

**Cost**: `stocks × targetIds × 2` reads.

**Fix**: Use Collection Group Query:

```dart
// ✅ Single query across all STOCKS
for (final id in targetIds) {
  final orphans = await db.collectionGroup("PRODUCTS")
      .where("COUPON_ID", isEqualTo: id).get();
  final batch = db.batch();
  for (final doc in orphans.docs) batch.delete(doc.reference);
  await batch.commit();
}
```

> ⚠️ Requires Collection Group Index on `PRODUCTS.COUPON_ID` in Firebase Console.

---

### Issue CP2: `deleteCouponFromStocks()` — Double STOCKS Fetch

**Line**: 31664 and 31670
**Severity**: 🟡 Medium

```dart
// ❌ If region-specific query returns 0, fetches ALL stocks as fallback
stockSnapshot = await db.collection("STOCKS")
    .where("REGION_ID", isEqualTo: rId).get();

if (stockSnapshot.docs.isEmpty && rId.isNotEmpty) {
  stockSnapshot = await db.collection("STOCKS").get();  // ← Second full scan
}
```

**Fix**: Skip the first filtered query if you'll fall back to full scan anyway, or verify the region ID is valid before querying.

---

### Issue CP3: `fetchCouponNamesForReport()` — Full COUPONS Scan

**Line**: 40216–40232
**Called From**: Startup
**Severity**: 🟢 Low (small collection usually)

This is acceptable if coupons collection is small. Consider caching.

---

## 📊 Section 8: Reports Screen

**View Files**: `views/reportsScreen/` — 24 report screens

### Issue RP1: `fetchFiltersFromBills()` — 3 Full Collection Scans

**Line**: 26258–26340
**Called From**: `_loadBackgroundData()` (startup)
**Severity**: 🟡 Medium

```dart
// ❌ Fetches ALL from 3 collections
final billsSnapshot = await db.collection('BILLS').get();       // Could be huge!
final productsSnapshot = await db.collection('PRODUCTS').get(); // Duplicate
final couponsSnapshot = await db.collection('COUPONS').get();   // Duplicate
```

**Fix**:

1. Use cached PRODUCTS and COUPONS (from global cache)
2. For BILLS: Don't fetch on startup. Load when user opens reports
3. Consider a pre-aggregated `REPORT_FILTERS` document updated by Cloud Function

---

### Issue RP2: `fetchRegionsFromFirestore()` — Redundant Region Fetch

**Line**: 26173
**Screen**: `foc_request_report_screen.dart`, Startup
**Severity**: 🟡 Medium

Already covered in Section 2 Issue R3. Use cached version.

---

### Issue RP3: Search Functions Without `.limit()`

**Line**: 5799–5862
**Screen**: Various search bars across report screens
**Severity**: 🟡 Medium

```dart
// ❌ 5 parallel queries with NO LIMIT
QuerySnapshot keywordSnapshot = await keywordQuery.get();   // Unbounded
QuerySnapshot nameSnapshot = await nameQuery.get();         // Unbounded
QuerySnapshot idSnapshot = await idQuery.get();             // Unbounded
QuerySnapshot codeSnapshot = await codeQuery.get();         // Unbounded
QuerySnapshot phoneSnapshot = await phoneQuery.get();       // Unbounded
```

**Fix**: Add `.limit(20)` to each query.

---

## 🛑 Section 9: Complaints Section

**View File**: `views/ComplaintsCategory/complaintsCategoryScreen.dart`

### Issue CM1: `getCustomerComplaints()` — Full Collection Scan

**Line**: 15637–15756
**Severity**: 🟡 Medium

```dart
// ❌ Fetches ALL complaints
QuerySnapshot snapshot = await db.collection('CUSTOMER_COMPLAINTS').get();
```

**Fix**: Add date range filter + status filter + pagination:

```dart
Future<void> getCustomerComplaints({int limit = 50}) async {
  final snapshot = await db.collection('CUSTOMER_COMPLAINTS')
      .orderBy('ADDED_DATE', descending: true)
      .limit(limit)
      .get();
}
```

---

### Issue CM2: `getComplaintCategory()` — Full Scan

**Line**: 12006
**Severity**: 🟢 Low (small collection)

Acceptable if complaint categories are few. Consider caching.

---

## 🔔 Section 10: Notifications Screen

**View File**: `views/manageNotificationScreen/manageNotificationsScreee.dart`

### Issue NT1: `getNotification()` Called Multiple Times

**Line**: 12872
**Called From**: `manageNotificationsScreee.dart` lines 38, 52, 396
**Severity**: 🟢 Low

Three separate calls to `getNotification()` in the same screen lifecycle.

**Fix**: Call once on `initState`, use the existing data for refresh.

---

## 📋 Section 11: DSR Clearance Screen

**View Files**:

- `views/DSRclearanceForAdmin.dart`
- `views/reportsScreen/DSRClearanceReportScreen.dart`

### Issue DSR1: `fetchInitialDsrClearance()` Called 5+ Times

**Called From**: DSR screen at lines 104, 120, 448, 484, 576 in the view
**Severity**: 🟡 Medium

Multiple triggers (filter changes, region changes, route changes) each call this function.

**Fix**: Debounce filter changes. Only fetch after user stops interacting for 500ms:

```dart
Timer? _dsrDebounce;
void debouncedFetchDsr({String? region, String? route}) {
  _dsrDebounce?.cancel();
  _dsrDebounce = Timer(Duration(milliseconds: 500), () {
    fetchInitialDsrClearance(region: region, route: route);
  });
}
```

---

## 📍 Section 12: Locations & Zones Screen

**View File**: `views/addLocationScreen/addLocationScreen.dart`

### Issue L1: `getLocations()` — Full Collection Scan on Startup

**Line**: 14083
**Severity**: 🟡 Medium

```dart
// ❌ Fetches ALL locations
final QuerySnapshot snapshot = await db.collection("LOCATIONS").get();
```

**Fix**: You already have `fetchInitialLocations()` with pagination at line 3636. **Replace `getLocations()` with the paginated version everywhere.**

---

### Issue L2: `getZonesForAdmin()` — Full Zones Scan

**Line**: 4146
**Severity**: 🟢 Low

Acceptable if zones are few per region. Already filtered by region in some paths.

---

## 🛤️ Section 13: Routes Screen

**View Files**:

- `views/addRoutesScreen/addRoutesScreen.dart`
- `views/routes/route_home_screen_for_admin.dart`

### Issue RT1: `getRouteDetails()` — Full ROUTES Scan

**Line**: 13737
**Severity**: 🟡 Medium

```dart
// ❌ Fetches ALL routes
QuerySnapshot querySnapshot = await db.collection("ROUTES").get();
```

**Fix**: Filter by region:

```dart
Future<void> getRouteDetails({String? regionId}) async {
  Query query = db.collection("ROUTES");
  if (regionId != null) {
    query = query.where("REGION_ID", isEqualTo: regionId);
  }
  final snapshot = await query.get();
}
```

---

### Issue RT2: `deleteRoute()` — Well Structured ✅

**Line**: 14691
**Status**: Already uses `_commitInChunks()` with batch operations. Good pattern.

---

## 📬 Section 14: FOC Request Screen

**View File**: `views/FOC RequestScreen/pendingFOCRequestScreen.dart`

### Issue FOC1: `fetchAllPendingFOCForAdmin()` & `fetchAllApprovedFOCForAdmin()`

**Called From**: Startup + FOC screen
**Severity**: 🟡 Medium

Both called on startup. Move to on-demand loading when user navigates to FOC screen.

---

## 🏷️ Section 15: Offers Screen

**View Files**: `views/offersScreen/`

### Issue OF1: `getAllOffers()` — Full OFFERS Scan on Startup

**Line**: 12412
**Severity**: 🟢 Low

Acceptable if offers are few. Move out of startup if not needed immediately.

---

## 🌐 Section 16: Global / Cross-Screen Issues

### Issue G1: No Caching Layer

**Severity**: 🔴 Critical
**Impact**: Every screen navigation re-fetches data

**Fix**: Create a `FirestoreCache` service:

```dart
class FirestoreCache {
  static final FirestoreCache _instance = FirestoreCache._();
  static FirestoreCache get I => _instance;
  FirestoreCache._();
  
  // Products cache
  List<QueryDocumentSnapshot>? _productsCache;
  DateTime? _productsCacheTime;
  static const _ttl = Duration(minutes: 10);
  
  Future<List<QueryDocumentSnapshot>> getProducts() async {
    if (_productsCache != null && 
        DateTime.now().difference(_productsCacheTime!) < _ttl) {
      return _productsCache!;
    }
    final snap = await FirebaseFirestore.instance.collection("PRODUCTS").get();
    _productsCache = snap.docs;
    _productsCacheTime = DateTime.now();
    return _productsCache!;
  }
  
  void invalidateProducts() {
    _productsCache = null;
    _productsCacheTime = null;
  }
  
  // Repeat for REGIONS, STOCKS, COUPONS, CUSTOMER_TYPES, SUPPLIERS...
}
```

---

### Issue G2: No `.select()` Used Anywhere

**Severity**: 🟡 Medium
**Impact**: Full document data transferred even when only 2-3 fields needed

**Locations to apply `.select()`**:

| Function                        | Line  | Fields Actually Used                             |
| ------------------------------- | ----- | ------------------------------------------------ |
| `_getRegionCounts()`          | 7056  | `STAFF_REGION`, `STAFF_JOB_ROLE`, `STATUS` |
| `_getStaffRoleCounts()`       | 7086  | `STAFF_JOB_ROLE`, `STAFF_REGION`, `STATUS` |
| `_getAvailableFilters()`      | 7364  | `STAFF_JOB_ROLE`                               |
| `fetchRegionsFromFirestore()` | 26180 | `REGION_NAME` only                             |

**Fix**: Add `.select()`:

```dart
// ✅ Only transfer needed fields
final snapshot = await db.collection("STAFF_DETAILS")
    .select(['STAFF_REGION', 'STAFF_JOB_ROLE', 'STATUS'])
    .get();
```

---

### Issue G3: Firestore Persistence Not Enabled

**Severity**: 🟢 Low (easy win)

```dart
// ✅ Add to Firebase initialization
FirebaseFirestore.instance.settings = const Settings(
  persistenceEnabled: true,
  cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
);
```

---

### Issue G4: Use `count()` Instead of Full Scans for Totals

Replace patterns like:

```dart
// ❌
final snapshot = await db.collection("X").get();
total = snapshot.docs.length;
```

With:

```dart
// ✅ count() = 1 read, not N reads
final count = await db.collection("X").count().get();
total = count.count ?? 0;
```

---

## ✅ Quick Win Checklist

Use this checklist to track fixes. Start from the top — items are sorted by impact.

| #  | Screen/Section     | Issue                                      | Fix                            | Est. Savings      | Status |
| -- | ------------------ | ------------------------------------------ | ------------------------------ | ----------------- | ------ |
| 1  | Products (startup) | `getProductsPriceByCategory()` N×M loop | Move STOCKS fetch outside loop | ~90% for function | ⬜     |
| 2  | Buildings          | `getBuildings()` 29K docs                | Lazy load by region + paginate | ~28,900 reads     | ⬜     |
| 3  | Customers          | `getCustomers()` full scan               | Paginate with filters          | Thousands         | ⬜     |
| 4  | Staff Edit         | Duplicate code block lines 9237-9245       | Delete duplicate               | 1 read + 1 upload | ⬜     |
| 5  | Region Add         | PRODUCTS fetched twice (lines 2416, 2470)  | Remove duplicate               | 1 full scan       | ⬜     |
| 6  | Staff Filters      | Double STAFF_DETAILS scan for counts       | Single fetch + local count     | 50% reduction     | ⬜     |
| 7  | Global             | PRODUCTS fetched 14+ times                 | Add cache with TTL             | ~13× reduction   | ⬜     |
| 8  | Global             | REGIONS fetched 6 times                    | Single cached function         | ~5× reduction    | ⬜     |
| 9  | Startup            | 3 REGIONS fetches on init                  | Deduplicate                    | 2 full scans      | ⬜     |
| 10 | Region Add         | Sequential writes in loop                  | Use WriteBatch                 | Faster writes     | ⬜     |
| 11 | Reports            | `fetchFiltersFromBills()` 3 scans        | Cache + lazy load              | 2 full scans      | ⬜     |
| 12 | Customer Detail    | 3 sequential complaint writes              | Use WriteBatch                 | 2 round-trips     | ⬜     |
| 13 | Coupons            | Cascading reads on delete                  | Collection Group Query         | N×M → N reads   | ⬜     |
| 14 | Search             | No`.limit()` on 5 queries                | Add`.limit(20)`              | Bounded reads     | ⬜     |
| 15 | Global             | No`.select()` used                       | Add field selection            | Bandwidth         | ⬜     |
| 16 | Global             | Firestore persistence off                  | Enable persistence             | Free cache        | ⬜     |
| 17 | Startup            | Too many startup fetches                   | Lazy load per screen           | Faster boot       | ⬜     |
| 18 | Locations          | `getLocations()` full scan               | Use existing paginated version | Bounded reads     | ⬜     |
| 19 | Complaints         | Full complaints scan                       | Add date + pagination          | Bounded reads     | ⬜     |
| 20 | DSR                | 5+ fetch calls per filter change           | Debounce                       | ~4× reduction    | ⬜     |

---

## 🏗️ Architecture Recommendations

### 1. Split the 44K-Line Controller

```
controllers/
├── admin_provider.dart              (state only — ~2K lines)
├── services/
│   ├── firestore_cache.dart         (shared cache: PRODUCTS, REGIONS, etc.)
│   ├── staff_service.dart           (STAFF_DETAILS operations)
│   ├── product_service.dart         (PRODUCTS + STOCKS operations)
│   ├── customer_service.dart        (CUSTOMERS operations)
│   ├── building_service.dart        (BUILDINGS — paginated)
│   ├── region_service.dart          (REGIONS — single source)
│   ├── coupon_service.dart          (COUPONS operations)
│   ├── complaint_service.dart       (COMPLAINTS operations)
│   └── report_service.dart          (report queries)
```

### 2. Move Heavy Operations to Cloud Functions

| Operation                                      | Why                         |
| ---------------------------------------------- | --------------------------- |
| `updateStocksInBackground()`                 | Fan-out write to all stocks |
| `uploadBase64Images()`                       | Bulk migration              |
| `getProductsPriceByCategory()` write portion | Cross-collection update     |
| STOCKS sync on product add/edit/delete         | Triggered by PRODUCTS write |

### 3. Use Firestore Data Bundles for Static Data

`REGIONS`, `JOB_ROLES`, `CUSTOMER_TYPES`, `SUPPLIERS` rarely change. Serve from CDN instead of direct reads.

### 4. Consider Algolia/ElasticSearch for Search

Already using Algolia in some places. Extend to all search functions to avoid unbounded Firestore reads.

---

> **Start with items 1–6 from the checklist** — these alone could save **tens of thousands of reads per user session**.
