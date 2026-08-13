# 🔥 General Manager Module — Firestore Read/Write Optimization Guide

> **Date**: 2026-08-13  
> **Module**: `lib/Modules/General Manager(Web)/`  
> **Main Controller**: `Controllers/generalcontroller.dart` (2,278 lines)  
> **Supporting Controllers**: `authProviderForGM.dart`, `dashboardScreenControllerForGM.dart`, `crmController.dart`, `salesControllerGM.dart`, `serviceAgreementControllerGM.dart`, `inventoryControllers.dart`  
> **Module Files**: 7 controllers, 11 view directories

---

## 📑 Table of Contents

1. [Summary Dashboard](#-summary-dashboard)
2. [Architecture Overview & Module Integration](#-architecture-overview--module-integration)
3. [Approvals & Price Discounts Section (`WATER_PRICE_DISCOUNT_APPROVALS`, `PETBOTTLE_PRICE_DISCOUNT_APPROVALS`)](#-section-1-approvals--price-discounts-section)
4. [FOC & Marketing Requests Section (`Views/CRM/`, `Views/Home/`)](#-section-2-foc--marketing-requests-section)
5. [Regions & Routes Lookups (`fetchGMRegions`, `fetchGMRoutes`, `fetchGMFocRoutes`)](#-section-3-regions--routes-lookups)
6. [Authentication & Profile Operations (`authProviderForGM.dart`, `gm_profile_provider.dart`)](#-section-4-authentication--profile-operations)
7. [Cross-Module Data Sharing with Branch Manager & Admin](#-section-5-cross-module-data-sharing-with-branch-manager--admin)
8. [Quick Win Checklist](#-quick-win-checklist)
9. [Architecture Recommendations](#-architecture-recommendations)

---

## 📊 Summary Dashboard

| Area / Feature | Direct Operations | Collections Targeted | Primary Issue | Severity | Fix Priority |
|----------------|-------------------|----------------------|---------------|----------|-------------|
| **Price Discount Approvals** | 2 Queries | `WATER_PRICE_DISCOUNT_APPROVALS`, `PETBOTTLE_...` | In-memory string filtering on search | 🟡 Medium | P1 |
| **FOC & Marketing Reports** | Dynamic Queries | `MARKETING_FOC`, `PET_BOTTLE_FOC`, etc. | Dynamic query building without default `.limit()` | 🟡 Medium | P1 |
| **Regions & Routes** | 3 Queries | `REGIONS`, `ROUTES` | Duplicate collection queries across modules | 🟡 Medium | P2 |
| **Auth & Profile** | 4 Queries | `STAFF_DETAILS`, `LOGINS` | Duplicate document reads during session boot | 🟢 Low | P3 |

---

## 🏗️ Architecture Overview & Module Integration

Unlike the **Admin (Web)** module (which performs ~2,551 operations and 29,000+ document fetches) and the **Branch Manager (Web)** module (which runs 283+ operations including heavy parallel `.count()` queries), the **General Manager (Web)** module is engineered as an **Overview / Executive Monitoring UI**.

It delegates many screen UI states to `dashboardScreenControllerForGM.dart` and relies on `generalcontroller.dart` for executive filtering. However, because it reads from the same underlying Firestore collections, optimizations here focus on **Search Efficiency**, **Pagination Enforcements**, and **Shared Caching** with Admin and Branch Manager modules.

---

## 🏷️ Section 1: Approvals & Price Discounts Section

**View Files**: `Views/Home/`, `Views/Sales/`  
**Controller File**: `Controllers/generalcontroller.dart`  
**Key Functions**: `_fetchGMWaterPriceRequests()`, `_fetchGMPetBottlePriceRequests()`

### Issue A1: In-Memory Search Filtering Over Firestore Paginated Documents

**Line**: 1815–1823 (`_fetchGMWaterPriceRequests`), 1872–1894 (`_fetchGMPetBottlePriceRequests`)  
**Severity**: 🟡 Medium

```dart
// ❌ CURRENT: Paginated documents are fetched from Firestore, then filtered locally in Dart by search text
final snapshot = await query.limit(_pageSize).get();

for (var doc in snapshot.docs) {
  final model = WaterPriceRequestModel.fromMap(doc.id, doc.data());
  if (_gmPriceRequestSearchText.isEmpty ||
      model.customerName.toLowerCase().contains(_gmPriceRequestSearchText.toLowerCase())) {
    gmWaterPriceRequestList.add(model);
  }
}
```

**Impact**:
If 20 documents are fetched per page and 15 do not match the local search string, the UI only displays 5 items while charging 20 Firestore reads. If the user scrolls, pagination (`startAfterDocument`) can become inconsistent due to client-side drops.

**Fix**:
Store normalized lowercase search tokens (`SEARCH_KEYWORDS`: `['john', 'doe', '1234']`) inside approval documents and query directly in Firestore using `whereArrayContains`.

```dart
// ✅ OPTIMIZED: Search directly in Firestore using search tokens
if (_gmPriceRequestSearchText.isNotEmpty) {
  query = query.where('SEARCH_KEYWORDS', arrayContains: _gmPriceRequestSearchText.trim().toLowerCase());
}
```

---

## 🎁 Section 2: FOC & Marketing Requests Section

**View Files**: `Views/CRM/`, `Views/Home/`  
**Controller File**: `Controllers/generalcontroller.dart`  
**Key Functions**: `_buildFOCQuery()`, `fetchGMFOCReport()`

### Issue F1: Dynamic Query Construction Without Default Hard Limits

**Line**: 1578–1594  
**Severity**: 🟡 Medium

```dart
// ❌ CURRENT: Dynamic query helper builds filters but does not set a fallback .limit()
Query _buildFOCQuery(String collection, DateTime? from, DateTime? to, String regionField) {
  Query query = _db.collection(collection);
  if (_gmFocReqRegion != 'Region' && _gmFocReqRegion != 'All') {
    query = query.where(regionField, isEqualTo: _gmFocReqRegion);
  }
  if (from != null) query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: from);
  if (to != null) query = query.where('ADDED_DATE', isLessThanOrEqualTo: to);
  return query.orderBy('ADDED_DATE', descending: true);
}
```

**Impact**:
If date range or region filters are wide (e.g., "All Regions" for 6 months), executing this query retrieves every matching document without capping, creating spikes in read costs for executive reports.

**Fix**:
Enforce a mandatory default limit (e.g., `.limit(50)`) on `_buildFOCQuery()`.

```dart
// ✅ OPTIMIZED: Always enforce a maximum batch limit
return query.orderBy('ADDED_DATE', descending: true).limit(50);
```

---

## 🗺️ Section 3: Regions & Routes Lookups

**View Files**: Across all GM view screens  
**Controller File**: `Controllers/generalcontroller.dart`  
**Key Functions**: `fetchGMRegions()`, `fetchGMRoutes()`, `fetchGMFocRoutes()`

### Issue R1: Separate Firestore Queries for Identical Route Filtering

**Line**: 1526–1549 (`fetchGMRoutes`), 1551–1574 (`fetchGMFocRoutes`)  
**Severity**: 🟡 Medium

```dart
// ❌ CURRENT: Two separate functions execute identical queries on 'ROUTES' for price requests vs FOC requests
Future<void> fetchGMRoutes({String region = 'Region'}) async {
  Query query = _db.collection('ROUTES');
  // ...
}

Future<void> fetchGMFocRoutes({String region = 'Region'}) async {
  Query query = _db.collection('ROUTES'); // ❌ Duplicate query structure!
  // ...
}
```

**Impact**:
When switching between GM tabs, both functions fire independent queries against `ROUTES`, fetching identical route lists twice.

**Fix**:
Consolidate into a single cached `fetchGMRoutes()` call that updates both `_gmPriceReqRouteList` and `_gmFocReqRouteList`.

```dart
// ✅ OPTIMIZED: Fetch routes once and populate both lists
Future<void> fetchSharedGMRoutes({String region = 'Region'}) async {
  final routes = await getRoutesForRegionCached(region);
  _gmPriceReqRouteList = routes;
  _gmFocReqRouteList = routes;
  notifyListeners();
}
```

---

## 🔑 Section 4: Authentication & Profile Operations

**View Files**: `Views/LoginScreen/`, `Views/profile/`  
**Controller Files**: `authProviderForGM.dart`, `gm_profile_provider.dart`

### Issue AU1: Duplicate `STAFF_DETAILS` Reads During Auth & Profile Load

**Line**: 113, 318, 338 in `authProviderForGM.dart`; Line 38, 61 in `gm_profile_provider.dart`  
**Severity**: 🟢 Low

During GM login and profile initialization, `STAFF_DETAILS` is queried multiple times to verify role permissions, check active status, and retrieve profile metadata.

**Fix**:
Pass the authenticated `StaffDetails` object in memory from auth provider to profile provider upon successful login instead of re-querying Firestore.

---

## 🔄 Section 5: Cross-Module Data Sharing with Branch Manager & Admin

To achieve maximum performance across the entire web suite (**Admin**, **Branch Manager**, **General Manager**), data should follow a unified caching layer:

```
                  ┌─────────────────────────────────────────┐
                  │          Global FirestoreCache          │
                  │   (In-Memory Singleton with TTL)        │
                  └────────────────────┬────────────────────┘
                                       │
         ┌─────────────────────────────┼─────────────────────────────┐
         ▼                             ▼                             ▼
┌─────────────────┐           ┌─────────────────┐           ┌─────────────────┐
│   Admin (Web)   │           │ Branch Manager  │           │ General Manager │
│   Controllers   │           │   Providers     │           │   Controllers   │
└─────────────────┘           └─────────────────┘           └─────────────────┘
```

1. **`REGIONS` & `ROUTES`**: Loaded once by `FirestoreCache`, shared across all three modules.
2. **`PRODUCTS`**: Cached globally; invalidations sent only when Admin edits products.
3. **`DASHBOARD_COUNTERS`**: Single counter doc per region used by both Branch Manager and General Manager.

---

## ✅ Quick Win Checklist

| # | Screen / Section | Issue Description | Recommended Fix | Est. Savings | Status |
|---|------------------|-------------------|-----------------|--------------|--------|
| 1 | Approvals | Client-side string filtering on search | Use `SEARCH_KEYWORDS` array-contains in Firestore | Lower read cost per search | ⬜ |
| 2 | FOC Reports | Dynamic queries without limit | Enforce `.limit(50)` on `_buildFOCQuery()` | Bounded reads | ⬜ |
| 3 | Regions / Routes | Duplicate `ROUTES` queries in GM controller | Consolidate `fetchGMRoutes` & `fetchGMFocRoutes` | 50% query reduction | ⬜ |
| 4 | Global | Separate `REGIONS` fetch from Admin module | Reuse global `FirestoreCache` | Deduplicated reads | ⬜ |
| 5 | Auth & Profile | Multiple reads of `STAFF_DETAILS` doc | Pass logged-in staff model in memory | 2-3 reads per login | ⬜ |

---

## 🏗️ Architecture Recommendations

1. **Unify Caching Layer**:
   Connect `generalcontroller.dart` to the global `FirestoreCache` service shared with Admin and Branch Manager.

2. **Standardize Search Tokens**:
   Ensure discount approvals (`WATER_PRICE_DISCOUNT_APPROVALS` & `PETBOTTLE_PRICE_DISCOUNT_APPROVALS`) generate `SEARCH_KEYWORDS` upon creation so GM searches run directly on Firestore indexes.

3. **Mandatory Query Limits**:
   Add a standard default limit (e.g. `.limit(50)`) to all query builders across executive reporting features.
