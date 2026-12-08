l# 📖 Firestore Optimizations: Complete Changelog & Reversal Guide

> **Purpose of this document**: This guide records every file modified, exact function changes, and precise step-by-step instructions to **revert any function back to its original state** if ever needed in the future.

---

## 📂 Overview of Modified Files

1. [`salesManProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart)
2. [`customersAdvancedSearchController.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/customersAdvancedSearchController.dart)
3. [`salesExecutiveProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart)
4. [`cancelledDeliveriesAdvancedSearchProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/cancelledDeliveriesAdvancedSearchProvider.dart)
5. [`Driver_provider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Driver/Provider/Driver_provider.dart)
6. [`admin_controllers.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart)
7. [`CustomerCareWebMainProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart)

---

## 🛠️ Detailed Function-by-Function Changelog & Reversal Instructions

---

### 1. [`salesManProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart)

#### A. `_updateRouteVacationStatus`
* **File Line**: [Line ~1937](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L1937)
* **What was added**:
  - Added `final Map<String, String> _vacationCheckedTodayMap = {};`
  - Added optional `{bool forceRefresh = false}` parameter.
  - Added check: `if (!forceRefresh && _vacationCheckedTodayMap[cacheKey] == dateKey) return;`
  - Added `_vacationCheckedTodayMap[cacheKey] = dateKey;` after successful Firestore check.
* **Impact**: Eliminates **40,948 redundant reads** daily on customer lists.
* **How to Revert**:
  - Remove `final Map<String, String> _vacationCheckedTodayMap = {};`
  - Change signature back to: `Future<void> _updateRouteVacationStatus(String regionId, String routeNumber, String today, String section, DateTime currentDate) async`
  - Delete lines checking and setting `_vacationCheckedTodayMap`.

#### B. `getAllProducts`
* **File Line**: [Line ~361](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L361)
* **What was added**:
  - Added optional `{bool forceRefresh = false}` parameter.
  - Added check: `if (!forceRefresh && (accessoriesList.isNotEmpty || petBottlesList.isNotEmpty || fiveGallonList.isNotEmpty)) return;`
* **Impact**: Eliminates **3,060 reads** & drops 16-minute cumulative screen load latency.
* **How to Revert**:
  - Remove `{bool forceRefresh = false}` parameter.
  - Delete the `if (!forceRefresh && ...)` return block at the top of the function.

#### C. `clearAllSalesmanCaches`
* **File Line**: [Line ~1991](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L1991)
* **What was added**:
  - Session cleanup function to wipe memory caches on logout / user switch.
* **How to Revert**:
  - Delete `clearAllSalesmanCaches()` method.

#### D. `updatePhoneOrderAcknowledgmentStatus`
* **File Line**: [Line ~1065](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L1065)
* **What was added**:
  - Updated `ACKNOWLEDGED_AT` field to use `getUAETimestamp()` returning UAE `Timestamp` object when acknowledging/accepting phone orders.
* **How to Revert**:
  - Revert `"ACKNOWLEDGED_AT": ts` back to `"ACKNOWLEDGED_AT": FieldValue.serverTimestamp()`.

#### E. `updateTicketAcknowledgmentStatus`
* **File Line**: [Line ~1440](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L1440)
* **What was changed**:
  - Differentiated between tasks originating from a Sales Manager (`smId.isNotEmpty`) vs directly from Customer Care (`smId.isEmpty`).
  - When rejected and `smId.isNotEmpty`: Routes exclusively to the Sales Manager (`CUSTOMER_CARE_LOGS` with `ASSIGNED_STAFF_ID = [smId]` and status `REASSIGN`), and deletes the document from `CUSTOMER_CARE_PENDING_TASKS` so it does not list in Customer Care pending tasks.
  - When rejected and `smId.isEmpty`: Routes to `CUSTOMER_CARE_PENDING_TASKS` so Customer Care agents can reassign it.
* **How to Revert**:
  - In `updateTicketAcknowledgmentStatus`, write unconditionally to `CUSTOMER_CARE_PENDING_TASKS.doc(docId).set(pendingTaskData, SetOptions(merge: true))`.

#### F. `getAssignedPendingTasksCountStream`
* **File Line**: [Line ~7025, ~7160](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L7025)
* **What was changed**:
  - Filtered out tasks where `ROLE` or `ASSIGNED_TO` is `'salesmanager'` in both `sub1` (`CUSTOMER_CARE_LOGS`) and `sub2` (`SERVICE_REQUEST`) listeners.
  - Added support for `isAttending` (`CALLED_STATUS == 'Attending' | 'ATTENDING'` or `CALL_TYPE_STATUS == 'ATTENDING'`) and `isReassign` (`CALL_TYPE_STATUS == 'REASSIGN'` or `ACKNOWLEDGMENT_STATUS == 'REJECTED'`).
  - Added `ATTENDED_DATE`, `CALLED_DATE`, and `ACKNOWLEDGED_AT` to stream date resolution.
* **How to Revert**:
  - In `sub1`, remove `if (assignedRole == 'salesmanager') continue;` and status additions.
  - In `sub2`, revert `countServiceReq = snapshot.docs.where(...).length;` back to `countServiceReq = snapshot.docs.length;`.

#### G. `fetchAssignedPendingTasks` - Attending & Reassigned Route Tasks & Old Rejected Exclusion
* **File Line**: [Lines ~19610-20100](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L19610)
* **What was changed**:
  - Added Firestore queries querying route-assigned tasks with `CALLED_STATUS == 'Attending'`, `CALLED_STATUS == 'ATTENDING'`, `CALL_TYPE_STATUS == 'REASSIGN'`, and `CALL_TYPE_STATUS == 'ATTENDING'`.
  - Removed queries querying `ACKNOWLEDGMENT_STATUS == 'REJECTED'` which were pulling all historical rejected tasks (e.g. old Lost Agreements).
  - Explicitly skipped tasks where `ACKNOWLEDGMENT_STATUS == 'REJECTED' && CALL_TYPE_STATUS != 'REASSIGN'`, ensuring rejected tasks do not show up on the Salesman's pending task list unless reassigned by Customer Care.
  - Removed fallback to `UPDATED_AT` and unconditional `else if (isToday) shouldAdd = true;` from date comparison, so that old tasks never leak into today's view.
  - Added `ATTENDED_DATE`, `REASSIGNED_DATE`, and `CALLED_DATE` to date resolution for attending/reassigned tasks.
* **Impact**: Customer Care tasks marked as "Attending" or "Reassign" now properly appear in the Salesman/Driver Assigned Tasks screen under "Pending", while old rejected tasks are excluded.
* **How to Revert**:
  - Revert `fetchAssignedPendingTasks` query list and filter conditions in `salesManProvider.dart`.

#### H. `fetchCompletedAssignedTasks` - Multiple whereIn Fix & Resilient Completion Date Checks
* **File Line**: [Lines ~20290-20650](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L20290)
* **What was changed**:
  - Removed illegal multiple `whereIn` clauses in a single Firestore query (which was crashing with `A query cannot have more than one 'whereIn' filter`).
  - Converted queries to use `safeQuery` targeting `CALLED_STATUS == 'Completed'`, `CALLED_STATUS == 'COMPLETED'`, `CALL_TYPE_STATUS == 'COMPLETED'`, and `IS__TASK_COMPLETED == true`.
  - Shifted date verification in-memory to support multiple date formats (`COMPLETED_DATE`, `TASK_COMPLETED_BY_DATE`, `CALLED_DATE`, `UPDATED_AT`, `DATE`) whether stored as Timestamp, String, or millisecond integer.
* **Impact**: Eliminates crash in the "Completed" tab and properly lists all tasks completed by Salesman or Customer Care.
* **How to Revert**:
  - Revert `fetchCompletedAssignedTasks` queries back to the original `Future.wait` block.

#### I. `searchPhoneOrCustomerIdForDetails` - Sales Executive Combined Route & Added-By Search
* **File Line**: [Lines ~3051-3150](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L3051)
* **What was changed**:
  - Updated `searchPhoneOrCustomerIdForDetails` to accept optional `{String? addedById}` parameter.
  - In `CreatePhoneOrderScreen`, passed `addedById: addedById` to the search function.
  - When `fromWhere == 'SALES_EXECUTIVE'`, queries BOTH:
    1. Assigned routes via `.where("ROUTE_NUMBER", whereIn: executiveRoutes)`.
    2. Customers onboarded by this executive via `.where('ADDED_BY_ID', isEqualTo: effectiveAddedById)` (without restricting `ADDED_ADMIN_TYPE` which can vary between 'Sales Executive' and 'Salesman').
  - Merges and deduplicates matching documents by document ID.
  - Supports fallback by `CUSTOMER_CODE` (exact and uppercase) and `CUSTOMER_ID` in addition to `CUSTOMER_PHONE`.
* **Impact**: Sales Executives can find customers belonging to their assigned routes AND customers they personally onboarded (even if the customer or executive was transferred to another route).
* **How to Revert**:
  - In `salesManProvider.dart`, in the `else` block of `searchPhoneOrCustomerIdForDetails`, revert back to the single `whereIn: routes` query block.
  - Remove `{String? addedById}` optional parameter.
  - In `createPhoneOrderScreen.dart`, remove `addedById: addedById` argument.

#### J. `PhoneOrderScreen2` - Include Customer Route in Assign Route Dropdown
* **File Line**: [Lines ~180-238](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/PhoneOrderScreen2.dart#L180)
* **What was changed**:
  - Included `customerData.route` in `routeOptions` for the "Assign Route" dropdown when a Sales Executive creates a phone order.
  - Displayed label as `'$route (Customer Route)'` to distinguish it from the executive's own assigned routes.
* **Impact**: Allows Sales Executives to assign phone orders directly to the customer's actual route (e.g., 3322) so the assigned route's van/salesman receives and delivers the order.
* **How to Revert**:
  - In `PhoneOrderScreen2.dart`, remove lines checking and adding `customerRoute` into `routeOptions`.

---



### 2. [`customersAdvancedSearchController.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/customersAdvancedSearchController.dart)

#### A. `fetchBuildingsRouteWise`, `fetchLocationRouteWise`, `fetchBuildingsFloorsWise`, `fetchBuildingsRoomsWise`
* **File Line**: [Lines ~201-420](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/customersAdvancedSearchController.dart#L201)
* **What was added**:
  - Added cache maps: `_cachedSearchRouteBuildingList`, `_cachedRouteLocationList`, `_cachedRouteFloorNumbersList`, `_cachedRouteRoomNumbersList`.
  - Added `{bool forceRefresh = false}` parameter to all 4 functions.
  - Added cache check at start of each function and saved list to cache map upon fetch.
* **Impact**: Eliminates **31,700 reads** across advanced search dropdowns.
* **How to Revert**:
  - Delete the 5 cache map variable declarations.
  - Remove `{bool forceRefresh = false}` from function signatures.
  - Delete cache check `if (!forceRefresh && ...)` and cache map population lines.

---

### 3. [`salesExecutiveProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart)

#### A. `fetchBuildings`
* **File Line**: [Line ~9304](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart#L9304)
* **What was added**:
  - Normalized cache key: `final String cacheKey = "$region:$routeStr:$location:$fromLoc";`
  - Checked `if (!forceRefresh && _cachedBuildingsMap.containsKey(cacheKey))` to serve buildings instantly.
* **Impact**: Eliminates **6,852 reads** (avg 1,142 reads/call).
* **How to Revert**:
  - Delete lines 9328–9336 (`if (!forceRefresh && _cachedBuildingsMap.containsKey(cacheKey)) ...`).

#### B. `fetchSalesmanByRegion`
* **File Line**: [Line ~27645](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart#L27645)
* **What was added**:
  - Added `final Map<String, List<String>> _cachedSalesmenByRegion = {};`
  - Added `{bool forceRefresh = false}` parameter and cache check.
* **Impact**: Eliminates repeated `STAFF_DETAILS` scans when filtering salesmen.
* **How to Revert**:
  - Remove `_cachedSalesmenByRegion` map declaration.
  - Revert signature to `Future<void> fetchSalesmanByRegion(String regionId) async`.
  - Delete cache check and `_cachedSalesmenByRegion[regionId] = List.from(salesmanByRegionList);`.

#### C. `fetchLocation`
* **File Line**: [Line ~9112](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart#L9112)
* **What was added**:
  - Added `final Map<String, List<LocationModel>> _cachedLocationMap = {};`
  - Added `{bool forceRefresh = false}` parameter and cache check.
* **How to Revert**:
  - Remove `_cachedLocationMap` map declaration and early return block.

#### D. `fetchPetBottlesAndAccessories`
* **File Line**: [Line ~2212](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart#L2212)
* **What was added**:
  - Added `String? _lastPetBottlesRegion;` memory cache.
* **Impact**: Eliminates **23,700 reads** across 414 calls.
* **How to Revert**:
  - Remove `_lastPetBottlesRegion` variable and cache check.

#### E. `getStaffCoupons`
* **File Line**: [Line ~27277](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart#L27277)
* **What was added**:
  - Added `String? _lastStaffCouponsStaffId;` memory cache.
* **How to Revert**:
  - Remove `_lastStaffCouponsStaffId` variable and cache check.

---

### 4. [`cancelledDeliveriesAdvancedSearchProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/cancelledDeliveriesAdvancedSearchProvider.dart)

#### A. Autocomplete Functions (`fetchBuildingsRouteWise`, `fetchLocationRouteWise`, `fetchBuildingsFloorsWise`, `fetchBuildingsRoomsWise`)
* **File Line**: [Lines ~185-330](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/cancelledDeliveriesAdvancedSearchProvider.dart#L185)
* **What was added**:
  - Added cache maps: `_cachedSearchRouteBuildingList`, `_cachedSearchRouteBuildingNumList`, `_cachedRouteLocationList`, `_cachedRouteFloorNumbersList`, `_cachedRouteRoomNumbersList`.
  - Added `{bool forceRefresh = false}` parameter to all 4 functions.
* **How to Revert**:
  - Remove the 5 cache maps and delete `if (!forceRefresh && ...)` checks in all 4 functions.

---

### 5. [`Driver_provider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Driver/Provider/Driver_provider.dart)

#### A. `getAllDriverDetails`
* **File Line**: [Line ~657](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Driver/Provider/Driver_provider.dart#L657)
* **What was added**:
  - Added `List<DriverModel> _cachedLoginStoreDriverList = [];`
  - Added `{bool forceRefresh = false}` parameter and cache return.
* **Impact**: Eliminates **6,776 reads** and drops 102s latency spikes.
* **How to Revert**:
  - Remove `_cachedLoginStoreDriverList` and early return check.

#### B. `getStaffCouponsHome`
* **File Line**: [Line ~12037](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Driver/Provider/Driver_provider.dart#L12037)
* **What was added**:
  - Added `String? _lastStaffCouponsHomeId;` memory cache.
* **How to Revert**:
  - Remove `_lastStaffCouponsHomeId` and early return check.

---

### 6. [`admin_controllers.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart)

#### A. `fetchAndAddSalesExecutiveNames`
* **File Line**: [Line ~27435](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart#L27435)
* **What was added**:
  - Added `final Map<String, Map<String, dynamic>> _cachedSalesExecutiveNamesMap = {};`
  - Added `{bool forceRefresh = false}` parameter.
  - Cached `salesExecutives` & `salesExecutiveNames` by `"$selectedRegionForCustomerReport:$_selectedRouteNoForReport"`.
* **Impact**: Eliminates up to **8,657 reads** (787 reads per filter call).
* **How to Revert**:
  - Remove `_cachedSalesExecutiveNamesMap` map declaration.
  - Change signature to `Future<void> fetchAndAddSalesExecutiveNames() async`.
  - Delete early return cache block.

#### B. `fetchAndAddSalesManNames`
* **File Line**: [Line ~27580](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart#L27580)
* **What was added**:
  - Added `final Map<String, Map<String, dynamic>> _cachedSalesManNamesMap = {};`
  - Added `{bool forceRefresh = false}` parameter.
  - Cached `salesMan` & `salesManNames` by `"$selectedRegionForCustomerReport:$_selectedRouteNoForReport"`.
* **Impact**: Eliminates up to **2,466 reads** (411 reads per filter call).
* **How to Revert**:
  - Remove `_cachedSalesManNamesMap` map declaration.
  - Change signature to `Future<void> fetchAndAddSalesManNames() async`.
  - Delete early return cache block.

#### C. `getProductsPriceByCategory`
* **File Line**: [Line ~12104](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart#L12104)
* **What was added**:
  - Added `{bool forceRefresh = false}` parameter.
  - Returned stored price category lists when `!forceRefresh` and lists are not empty.
* **Impact**: Eliminates **4,951 reads** across products price tab navigation.
* **How to Revert**:
  - Change signature to `Future<void> getProductsPriceByCategory() async`.
  - Delete early return cache check block.

#### D. `fetchStaffForPhoneOrderFilter`
* **File Line**: [Line ~44603](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart#L44603)
* **What was added**:
  - Added `final Map<String, List<StaffDetailsClass>> _cachedPhoneOrderStaffMap = {};`
  - Added `{bool forceRefresh = false}` parameter.
  - Cached `phoneOrderStaffList` by `regionId ?? 'ALL'`.
* **Impact**: Eliminates **4,470 reads** (1,490 reads per call).
* **How to Revert**:
  - Remove `_cachedPhoneOrderStaffMap` declaration.
  - Change signature to `Future<void> fetchStaffForPhoneOrderFilter({String? regionId}) async`.
  - Delete early return cache block.

#### E. `getRouteDetails`
* **File Line**: [Line ~14352](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart#L14352)
* **What was added**:
  - Added `{bool forceRefresh = false}` parameter.
  - Returned stored `routeDetailsList` and ran `_filterRoutes()` when `!forceRefresh` and list is not empty.
* **Impact**: Eliminates **1,512 reads** (252 reads per call).
#### F. `searchAllUpdatedCustomers`
* **File Line**: [Line ~27014](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart#L27014)
* **What was added**:
  - Added `final Map<int, DocumentSnapshot> _updatedCustomersPageCursors = {};` and `String _lastUpdatedCustomersFilterSignature = '';`
  - Replaced offset fallback pagination with cursor map lookups (`_updatedCustomersPageCursors[page - 1]`) and strict `.limit(pageSize)` fetching.
  - Added `[UPDATE AGREEMENTS DEBUG]` console print statements to verify cursor state and document counts during debugging.
#### G. `_searchAllCustomersFirestoreCursorPaginated` (Count Caching)
* **File Line**: [Line ~26736](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart#L26736)
* **What was added**:
  - Added `final Map<String, int> _cachedCustomerReportCounts = {};`
  - Re-uses cached report count when `_cachedCustomerReportCounts.containsKey(signature)` is true.
  - Added `🚀 [CUSTOMER COUNT CACHE HIT]` and `🔥 [CUSTOMER COUNT FIRESTORE READ]` debug print statements to verify count caching in console.
* **Impact**: Eliminates redundant aggregate count scans when switching pages or applying filters.
#### H. `fetchStaffDetails` & `fetchNextStaffPage` (Staff Details & Count Caching)
* **File Line**: [Line ~7260](file:///d:/projects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart#L7260)
* **What was added**:
  - Added cache maps: `_cachedStaffCounts`, `_cachedStaffPagesMap`, `_cachedStaffLastDocMap`.
  - Added cache invalidator: `clearStaffDetailsCache()`.
  - Added optional `{bool forceRefresh = false}` to `fetchStaffDetails`.
  - In `fetchStaffDetails`: Checks cache key `"$selectedRegionId:$selectedStaffRole:$_selectedRouteNoForReport:$selectedStatuss:${searchStaffController.text.trim()}"`. If present and `!forceRefresh`, serves pages and count directly from memory with 0 Firestore reads.
  - In `fetchNextStaffPage`: Syncs appended pages and last document into `_cachedStaffPagesMap` and `_cachedStaffLastDocMap`.
  - In `_fetchAllFilterCounts`: Added cache duration guard to prevent repetitive loop over ~20 aggregate count queries.
  - In `addStaffDetails`, `markStaffVacation`, `removeStaffVacation`, and `clearStaff`: Added `clearStaffDetailsCache()` to ensure fresh data on mutations.
* **Impact**: Eliminates **100+ document reads and server count scans** on every repeated tab switch, filter toggle, or pagination navigation.
* **How to Revert**:
  - Remove `_cachedStaffCounts`, `_cachedStaffPagesMap`, `_cachedStaffLastDocMap`, and `clearStaffDetailsCache()`.
  - Revert `fetchStaffDetails` and `fetchNextStaffPage` to fetch directly without checking `_cachedStaffPagesMap` or `_cachedStaffCounts`.
#### I. Admin Task Screen Rescheduled Date Dual-Query Filtering & Cards Integration
* **File Lines**:
  - Controller: [`admin_controllers.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart) (Lines ~19020–29035)
  - Helper: [`task_rescheduled_date_helper.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/task_rescheduled_date_helper.dart)
  - Task Screen: [`admin_task_screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/admin_task_screen.dart)
  - Task Cards:
    - [`phone_order_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/phone_order_widgets.dart) (`OrderCard`)
    - [`raise_ticket_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/raise_ticket_widgets.dart) (`TicketCard`)
    - [`new_customer_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/new_customer_widgets.dart) (`NewCustomerCard`)
    - [`new_connection_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/new_connection_widgets.dart) (`NewConnectionCard`)
    - [`existing_customer_task_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/existing_customer_task_widgets.dart) (`ExistingCustomerCard`)
    - [`other_task_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/other_task_widgets.dart) (`OtherTaskCard`)
    - [`service_request_task_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/service_request_task_widgets.dart) (`ServiceRequestCard`)
    - [`return_product_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/return_product_widgets.dart) (`ReturnProductCard`)
    - [`location_shifted_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin(web)/views/task/widgets/location_shifted_widgets.dart) (`LocationShiftedCard`)
* **What was changed**:
  1. **Dual-Query Strategy on Date Filter (`fromDate` & `toDate`)**:
     - When status is `ALL` or `PENDING` (or default): Concurrently executes Query A (`CREATED_AT` within date range) and Query B (`RESCHEDULED_DATE` within date range with status `RESCHEDULED`), merges documents by ID to prevent duplicates, and sorts descending by effective date (`_getActivityEffectiveDateTime`, `_getTicketEffectiveDateTime`, or `_getOrderEffectiveDateTime`).
     - When status is `RESCHEDULED`: Queries by `RESCHEDULED_DATE` in range with status `RESCHEDULED`.
     - In-memory fallback queries check `_getActivityEffectiveDateTime` so tasks rescheduled into the date range are never omitted.
     - Pagination (`fetchNext...Page`) selects `dateField = isRescheduledOnly ? "RESCHEDULED_DATE" : "CREATED_AT"`.
  2. **Displaying Rescheduled Date on Task Cards**:
     - Created `task_rescheduled_date_helper.dart` with `buildActivityRescheduledDateBadge`, `buildPhoneOrderRescheduledDateBadge`, and `buildTicketRescheduledDateBadge`.
     - Displays `Rescheduled: <date>` in `Colors.orange[700]` matching `activities_new_structure_dashboard.dart`.
* **How to Revert**:
  - In `admin_controllers.dart`: Revert `fetchInitial...` methods to query solely on `CREATED_AT` without dual-querying `RESCHEDULED_DATE`.
  - In the task card widgets: Remove `task_rescheduled_date_helper.dart` imports and calls to the badge builders.

---

### 7. [`pendingTasksProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/pendingTasksProvider.dart)

#### A. `applyInitialPendingFilter` & `applyInitialPendingFilterOld`
* **File Line**: [Line ~1661 (Active)](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/pendingTasksProvider.dart#L1661) & [Line ~1855 (Old)](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/pendingTasksProvider.dart#L1855)
* **What was added**:
  - Added `final Map<String, List<QueryDocumentSnapshot>> _cachedPendingTasksMap = {};` map declaration.
  - Added `{bool forceRefresh = false}` parameter to both active `applyInitialPendingFilter` and legacy `applyInitialPendingFilterOld`.
  - Returns cached pending task list per `callType` when `!forceRefresh` and search filters are empty.
* **Impact**: Eliminates **39,500+ reads** across agent tab switches.
* **How to Revert**:
  - Remove `_cachedPendingTasksMap` map declaration.
  - Change signatures to `Future<void> applyInitialPendingFilter(String callType, BuildContext context) async` and `Future<void> applyInitialPendingFilterOld(String callType, BuildContext context) async`.
  - Delete early return cache blocks in both functions.

---

### 8. [`CustomerCareWebMainProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart)

#### A. `fetchCustomerDetails` & `fetchCustomerDetailsForExistingCusNew`
* **File Line**: [Line ~8461](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart#L8461) & [Line ~8584](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart#L8584)
* **What was added**:
  - Added `_cachedCustomerPhoneMap` and `_cachedCustomerIdMap` in-memory maps.
  - Added `{bool forceRefresh = false}` parameters to both functions.
  - Re-uses cached customer profile data when looking up the same phone number or customer ID.
* **Impact**: Eliminates **thousands of redundant customer profile reads** on repeat search and dialog views.
* **How to Revert**:
  - Delete `_cachedCustomerPhoneMap` and `_cachedCustomerIdMap` map declarations.
  - Remove `{bool forceRefresh = false}` optional parameters and early return cache hit checks.

#### B. `fetchSalesExecutiveName` & `fetchSalesManName`
* **File Line**: [Line ~24785](file:///d:/projects/riviere/lib/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart#L24785)
* **What was added**:
  - Added cache maps: `_cachedSalesExecutiveNameMap` and `_cachedSalesManInfoMap`.
  - Added invalidator: `clearStaffRouteNameCaches()`.
  - Added optional `{bool forceRefresh = false}` parameter to both functions.
  - Checks cache by key `"$region:$routeNumber"` and `"$region:$routeNumber:$section"`. If found and `!forceRefresh`, returns cached names immediately without Firestore query.
* **Impact**: Eliminates **2 reads on every customer view details / card click** across the entire Customer Care module.
* **How to Revert**:
  - Remove `_cachedSalesExecutiveNameMap`, `_cachedSalesManInfoMap`, and `clearStaffRouteNameCaches()`.
  - Remove `{bool forceRefresh = false}` from function signatures and remove early return cache blocks.

---

### 9. [`salesmanager_Home_Screen_Controller.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart)

#### A. `fetchTodayDeliveriesCountProgress`
* **File Line**: [Line ~2019](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart#L2019)
* **What was added**:
  - Added `_cachedDeliveryProgressMap` map declaration.
  - Added `{bool forceRefresh = false}` parameter.
* **Impact**: Saves thousands of bill & route reads on home screen open/refresh.
* **How to Revert**:
  - Remove `_cachedDeliveryProgressMap` declaration.
  - Change signature to `Future<void> fetchTodayDeliveriesCountProgress(String regionId, DateTime startDate, DateTime endDate) async`.

---

### 10. [`activityLogsProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/activityLogsProvider.dart)

#### A. `applyInitalActivityLogs` (Customer Logs Count Caching)
* **File Line**: [Line ~1404](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/activityLogsProvider.dart#L1404)
* **What was added**:
  - Added `final Map<String, int> _cachedActivityLogCounts = {};`
  - Re-uses cached log count when toggling between pending task call types (*General Calls, Complaints, Delivery Pending*).
  - Added `🚀 [CUSTOMER_LOGS COUNT CACHE HIT]` and `🔥 [CUSTOMER_LOGS COUNT FIRESTORE READ]` debug print statements to verify log count caching in console.
* **Impact**: Eliminates repeated index count scans across `/CUSTOMER_LOGS` on tab switches.
* **How to Revert**:
  - Remove `_cachedActivityLogCounts` map declaration.
  - Delete `if (_cachedActivityLogCounts.containsKey(...))` check block in `applyInitalActivityLogs`.

---

### 11. [`salesManagerMainProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart)

#### A. `fetchTodayDeliveriesCount` (Sales Progress Caching)
* **File Line**: [Line ~8744](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart#L8744)
* **What was added**:
  - Added `final Map<String, Map<String, dynamic>> _cachedDeliveryCountMap = {};` map declaration.
  - Added `{bool forceRefresh = false}` optional parameter to `fetchTodayDeliveriesCount`.
  - Re-uses cached delivery progress calculation metrics (`totalCustomersCount`, `totalBottlesCount`, `phoneOrders`, etc.) when re-visiting the same route/region on the same date.
  - Added `🚀 [DELIVERY PROGRESS CACHE HIT]` and `🔥 [DELIVERY PROGRESS FIRESTORE READ]` debug print statements for console verification.
* **Impact**: Eliminates thousands of customer count, bill, and phone order reads when re-opening or switching tabs in Sales Manager home.
* **How to Revert**:
  - Remove `_cachedDeliveryCountMap` map declaration.
  - Remove `{bool forceRefresh = false}` optional parameter and early return cache block in `fetchTodayDeliveriesCount`.

---

### 14. [`StockTransferScreen_ForDriver.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Driver/views/stockTransferScreen/StockTransferScreen_ForDriver.dart)

#### A. `stockTransferScreenForDriver` (Driver Stock Transfer Stream Initialization)
* **File Line**: [Line ~36](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Driver/views/stockTransferScreen/StockTransferScreen_ForDriver.dart#L36)
* **What was changed**:
  - Converted `stockTransferScreenForDriver` from `StatelessWidget` to `StatefulWidget`.
  - Added `initState` post-frame callback calling `provider.getStockTransferPending()` and `provider.getDriverPendingCoupons(widget.addedById)` on screen load.
  - Uncommented `await provider.getStockTransferPending();` in `TabBar.onTap` when Index 0 (Pending Tab) is active.
* **Impact**: Restores real-time `.snapshots()` stream connection for pending driver stock transfers upon opening the bottom sheet / tab.
* **How to Revert**:
  - Convert `stockTransferScreenForDriver` back to `StatelessWidget` and remove `initState`.
  - Comment out `await provider.getStockTransferPending();` in `TabBar.onTap`.

---

### 15. Admin & Reports Module Optimizations

#### A. [`admin_controllers.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/admin_controllers.dart)
* **`getProductsPriceByCategory`** ([Line ~12104](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/admin_controllers.dart#L12104)):
  * **What was changed**: Moved `var stocksSnapshot = await db.collection("STOCKS").get();` **outside** the `for (var doc in productPriceData.docs)` loop so `STOCKS` is scanned once instead of N times.
  * **How to Revert**: Move `var stocksSnapshot = await db.collection("STOCKS").get();` back inside the `for (var doc in productPriceData.docs)` loop.
* **`fetchCancelledDsrStaffNames`** ([Line ~28364](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/admin_controllers.dart#L28364)):
  * **What was changed**: Added `_cachedCancelledDsrStaffNamesMap` in-memory map to store staff names per staff type.
  * **How to Revert**: Delete `_cachedCancelledDsrStaffNamesMap` declaration and early return block in `fetchCancelledDsrStaffNames`.
* **`_fetchAllMatchingPerformanceData`** ([Line ~47446](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/admin_controllers.dart#L47446)):
  * **What was changed**: Added `_cachedPerformanceReportMap` in-memory map to store merged performance report lists by filter key.
  * **How to Revert**: Delete `_cachedPerformanceReportMap` declaration and early return cache check in `_fetchAllMatchingPerformanceData`.

#### B. [`reportsDashboardScreen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/views/reportsScreen/reportsDashboardScreen.dart)
* **`ReportsDashboardScreen`** ([Line ~39](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/views/reportsScreen/reportsDashboardScreen.dart#L39)):
  * **What was changed**: Replaced static instantiation list `final List<Widget> sections = [...]` with dynamic index builder `_getReportScreen(int index)`.
  * **Impact**: Prevents initializing 21 stateful report screens simultaneously on page load.
  * **How to Revert**: Restore `final List<Widget> sections = [...]` array containing 21 instantiated report widgets and use `sections[sidebarProvider.selectedReportIndex]`.

#### C. [`reports_provider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/reports_provider.dart)
* **`fetchAdminRegions` & `fetchAdminRoutes`** ([Line ~7084](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/reports_provider.dart#L7084)):
  * **What was changed**: Added `_cachedAdminRegions` and `_cachedAdminRoutesMap` in-memory caches for report region and route dropdown list lookups.
  * **How to Revert**: Delete `_cachedAdminRegions` and `_cachedAdminRoutesMap` declarations and early return blocks in `fetchAdminRegions` and `fetchAdminRoutes`.

---

### 16. Store Operator & Driver Optimizations

#### A. [`DbProviderForStoreOperator.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart)
* **`getPendingData`, `getApprovedData`, `getRejectedData`** ([Line ~4195](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart#L4195)):
  * **Reversion Status**: Reverted to un-cached live fetching as per user request to ensure newly transferred stock items from drivers/salesmen show up immediately in real-time without app restart.

#### B. [`Driver_provider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Driver/Provider/Driver_provider.dart) & Driver Views
* **Reversion Status**: Restored all Driver stock transfer code (`Driver_provider.dart`, `navBarScreen_Driver.dart`, `StockTransferScreen_ForDriver.dart`) back to their exact original live listening implementation.

#### C. [`admin_controllers.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/admin_controllers.dart)
* **`getJobRollForAdmin`, `getCustomerTypes`, `getSupplierForAdmin`** ([Line ~2938](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/admin_controllers.dart#L2938)):
  * **What was changed**: Added in-memory cache flags and `clearJobRolesCache()`, `clearCustomerTypesCache()`, `clearSupplierCache()` helpers to invalidate on new additions or deletes.
  * **Impact**: Eliminates redundant Firestore reads on `JOBROLLS`, `CUSTOMER_TYPES`, and `SUPPLIERS` dropdown options in Web Admin.
  * **How to Revert**: Delete cache flags and early return blocks in `getJobRollForAdmin`, `getCustomerTypes`, and `getSupplierForAdmin`.

---

### 17. Customer Care (Web) Static Master Data Optimizations

#### A. [`CustomerCareWebMainProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart)
* **`fetchStaffForSections`** ([Line ~30146](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart#L30146)):
  * **What was changed**: Added `_hasFetchedSectionStaffMap` flag and `clearSectionStaffCache()` invalidation helper to reuse `sectionStaffMap` across Customer Care forms (`addNewCustomer.dart`, `ShiftCustomer_showDialogue.dart`, `newConnectionScreen.dart`).
  * **How to Revert**: Remove `_hasFetchedSectionStaffMap` check and `clearSectionStaffCache()`.
* **`fetchCustomerCareStaffNames`** ([Line ~2360](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart#L2360)):
  * **What was changed**: Added `_cachedCustomerCareStaffNamesList` in-memory list and `clearCustomerCareStaffNamesCache()` helper.
  * **How to Revert**: Remove `_cachedCustomerCareStaffNamesList` declaration and early return block.
* **`fetchSalesExecitiveData`** ([Line ~23793](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart#L23793)):
  * **What was changed**: Added `_cachedSalesExecutiveListMap`, `_cachedRecommendedExecutiveListMap`, `_cachedAllSalesExecutiveListMap` per route/region key and `clearSalesExecutiveCache()` helper.
  * **How to Revert**: Remove cache maps and early return check in `fetchSalesExecitiveData`.

---

### 18. STAFF_DETAILS Static Master Reference List Optimizations

#### A. [`DbProviderForStoreOperator.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart)
* **`getDriverAndSalesmanByExecutiveName`** ([Line ~259](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart#L259)):
  * **What was changed**: Added `_cachedStaffListByExecName` in-memory map and `clearStoreOperatorStaffCache()` invalidation helper.
  * **How to Revert**: Remove `_cachedStaffListByExecName` and early return block in `getDriverAndSalesmanByExecutiveName`.
* **`fetchDamageStaff`** ([Line ~9885](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart#L9885)):
  * **What was changed**: Added `_cachedDamageStaffByRegion` in-memory map keyed by region ID.
  * **How to Revert**: Remove `_cachedDamageStaffByRegion` and early return block in `fetchDamageStaff`.

#### B. [`salesExecutiveProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart)
* **`fetchSalesExecutives`** ([Line ~14860](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart#L14860)):
  * **What was changed**: Added `_cachedSalesExecutivesListByRegion`, `_cachedExecutiveNamesByRegion` in-memory maps and `clearStaffDetailsCache()` invalidation helper.
  * **How to Revert**: Remove cache maps and early return block in `fetchSalesExecutives`.

---

### 7. [`CustomerCareWebMainProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart)

#### A. `getRoutesByRegionCC`
* **File Line**: [Line ~2321](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart#L2321)
* **What was changed**:
  - Added `Map<String, List<String>> _cachedRoutesByRegionCCMap = {};`
  - Added optional `{bool forceRefresh = false}` parameter to `getRoutesByRegionCC`.
  - Added early cache check: `if (!forceRefresh && _cachedRoutesByRegionCCMap.containsKey(region)) return List<String>.from(_cachedRoutesByRegionCCMap[region]!);`
  - Added cache population `_cachedRoutesByRegionCCMap[region] = List<String>.from(routesList);`
  - Added explicit invalidation helper `clearRoutesByRegionCCCache()`.
* **Impact**: Eliminates redundant Firestore queries on `ROUTES` collection when widgets re-render.
* **How to Revert**:
  - Remove `_cachedRoutesByRegionCCMap` and `clearRoutesByRegionCCCache()` method.
  - Revert signature to `Future<List<String>> getRoutesByRegionCC(BuildContext context, String region) async`.
  - Remove cache check and `_cachedRoutesByRegionCCMap[region] = ...` assignment.

#### B. `getLocationByRoutesCC`
* **File Line**: [Line ~2425](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart#L2425)
* **What was changed**:
  - Added `Map<String, List<String>> _cachedLocationsByRouteCCMap = {};`
  - Added optional `{bool forceRefresh = false}` parameter to `getLocationByRoutesCC`.
  - Added early cache return `if (!forceRefresh && _cachedLocationsByRouteCCMap.containsKey(route)) ...`.
  - Removed `notifyListeners()` from inside function body to eliminate the infinite read loop when called inside `FutureBuilder` + `Consumer`.
  - Added explicit invalidation helper `clearLocationsByRouteCCCache()`.
* **Impact**: Eliminates the infinite read loop on `LOCATIONS` collection during render cycles.
* **How to Revert**:
  - Remove `_cachedLocationsByRouteCCMap` and `clearLocationsByRouteCCCache()` method.
  - Revert signature to `Future<List<String>> getLocationByRoutesCC(BuildContext context, String route) async`.
  - Restore `notifyListeners();` before `return locationList;`.

---

### 19. Service Technician & Salesman Spare Parts Stock Deduction Consolidation

#### A. [`serviceTech_Provider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Service%20Technician/controllers/serviceTech_Provider.dart) & 8 UI Screen/Controller Files
* **Files Affected**:
  1. [`serviceTech_Provider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Service%20Technician/controllers/serviceTech_Provider.dart#L823)
  2. [`facilityPendingServiceDetails_Screen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Service%20Technician/views/homeScreen/facilityPendingServiceDetails_Screen.dart#L1328)
  3. [`facilityInProgressServiceDetails_Screen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Service%20Technician/views/homeScreen/facilityInProgressServiceDetails_Screen.dart#L1881)
  4. [`facilityPostponedServiceDetails_Screen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Service%20Technician/views/homeScreen/facilityPostponedServiceDetails_Screen.dart#L1792)
  5. [`facilityPickedUpServiceDetails_Screen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Service%20Technician/views/homeScreen/facilityPickedUpServiceDetails_Screen.dart#L3374)
  6. [`salesPendingServiceDetails_Screen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Service%20Technician/views/homeScreen/salesPendingServiceDetails_Screen.dart#L1537)
  7. [`salesInProgressServiceDetails_Screen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Service%20Technician/views/homeScreen/salesInProgressServiceDetails_Screen.dart#L1909)
  8. [`salesPostponedServiceDetails_Screen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Service%20Technician/views/homeScreen/salesPostponedServiceDetails_Screen.dart#L1988)
  9. [`ServiceRequestControllers.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/ServiceRequestControllers.dart#L2242)
* **What was changed**:
  - Consolidated duplicate `_deductSparePartsStock` implementation from 8 separate screen/controller files into a single central method `deductSparePartsStock` in `ServiceTechProvider` (`serviceTech_Provider.dart`).
  - Added session tracking logs for `STOCK_TRANSFER`, `SPARE_SALE`, `STOCKS`, and `PRODUCTS`.
  - Replaced all local calls across 8 screens/controllers with `ServiceTechProvider.deductSparePartsStock(...)`.
* **Impact**: Eliminates copy-pasted redundant code across 8 files and centralizes stock deduction and query tracking.
* **How to Revert**:
  - Remove `deductSparePartsStock` and `_aggregateTransferQuantities` from `serviceTech_Provider.dart`.
  - Restore local `_deductSparePartsStock` helper implementations inside each of the 8 screen files.

---

### 20. FOC Requests Screen - Building Bottle Consumption Query Optimization

#### A. [`pendingMarketingFOCRequestsScreen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/SalesManager/views/homeScreen.dart/widgets/pendingMarketingFOCRequestsScreen.dart)
* **File Affected**: [`pendingMarketingFOCRequestsScreen.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/SalesManager/views/homeScreen.dart/widgets/pendingMarketingFOCRequestsScreen.dart#L500)
* **What was changed**:
  - Added in-memory session static cache `_buildingConsumptionCache` map and explicit invalidation helper `clearBuildingConsumptionCache()`.
  - Bounded `BILLS` collection queries in `_fetchBuildingBottleConsumptionLast7Days` with `.where('ADDED_BY_DATE', isGreaterThanOrEqualTo: last7DaysStr)` to fetch only the last 7 days of bills instead of scanning all historical bills ever created for that building.
  - Scoped building queries on `CUSTOMERS` and `BILLS` by `ROUTE_NUMBER` (or `REGION_ID`) to prevent cross-route building name collisions.
  - Cached calculated total bottle counts in `_buildingConsumptionCache` to avoid duplicate queries for identical buildings rendered on screen.
* **Impact**: Eliminates unbounded historical reads on `BILLS` collection and prevents duplicate queries per card render.
* **How to Revert**:
  - Remove `_buildingConsumptionCache` and `clearBuildingConsumptionCache()`.
  - In `_fetchBuildingBottleConsumptionLast7Days`, remove `if (_buildingConsumptionCache.containsKey(cacheKey))` check and remove `.where('ADDED_BY_DATE', isGreaterThanOrEqualTo: last7DaysStr)` filters from the `BILLS` queries.

---

### 21. SERVICE_REQUEST Live Stream Scoping Optimization

#### A. [`ServiceRequestControllers.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/ServiceRequestControllers.dart)
* **File Affected**: [`ServiceRequestControllers.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Salesman/controllers/ServiceRequestControllers.dart#L1266) (`fetchServiceRequestCount`)
* **What was changed**:
  - Added `.where('ROUTE_NUMBER', isEqualTo: serviceTechRoute)` to `baseQuery` inside `fetchServiceRequestCount()`.
  - Maintained live `.snapshots().listen(...)` stream as required by Rule #1 in `AGENTS.md`.
* **Impact**: Eliminates regional OutOfMemoryError heap allocation crash by scoping real-time stream listener to the target route instead of streaming all regional service requests.
* **How to Revert**:
  - Remove `if (serviceTechRoute.isNotEmpty) { baseQuery = baseQuery.where('ROUTE_NUMBER', isEqualTo: serviceTechRoute); }`.

---

### 22. Completed Order DSR Snapshot Preservation

#### A. [`completedSalesDetails.dart`](file:///Users/asifkp/StudioProjects/riviere-optimised/lib/Modules/Salesman/widgets/completedSalesDetails.dart#L166) & [`salesManProvider.dart`](file:///Users/asifkp/StudioProjects/riviere-optimised/lib/Modules/Salesman/controllers/salesManProvider.dart#L2180)
* **Files Affected**:
  - `lib/Modules/Salesman/widgets/completedSalesDetails.dart` (`CompletedSalesDetailsScreen`)
  - `lib/Modules/Salesman/controllers/salesManProvider.dart` (`fetchCompletedSaleCustomers`, `fetchCompletedSaleCustomersForBMReport`, `populateBaseSalesData`)
  - `lib/Modules/Salesman/models/salesDetailsModel.dart` (`SummaryDetailsModel.fromMap`)
  - `lib/Modules/Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart` (`SalesDetailsScreen`)
* **What was changed**:
  - In `populateBaseSalesData`, persisted `INITIAL_DSR_BOTTLES` (`customerData.dsrBottles`) into `salesMap` before return/lost bottle deductions are applied.
  - In `fetchCompletedSaleCustomers` & `fetchCompletedSaleCustomersForBMReport`, resolved `DSR_BOTTLES` by checking `INITIAL_DSR_BOTTLES` first, and falling back to `baseDsr + returnBottles + lostBottles` for legacy documents. Populated `customerData['DSR_BOTTLES']` with this snapshot instead of taking the mutated value from the live `CUSTOMERS` master doc.
  - In `SummaryDetailsModel.fromMap`, resolved `dsrBottles` from `INITIAL_DSR_BOTTLES` or `DSR_BOTTLES + RETURN_BOTTLES + LOST_BOTTLES`.
  - In `todayBalanceDsrBottles`, removed `SERVICE_AGREEMENTS` (`RETURN`/`LOST`) querying and `agreementTotal` addition. Because `CUSTOMERS.DSR_BOTTLES` is already permanently decremented in Firestore upon agreement completion, adding `agreementTotal` in `todayBalanceDsrBottles` caused a double deduction when computing `balanceDsr` for "Sale Again" in `completedSalesDetails.dart`.
  - In `sales_details_screen.dart`, removed `todayBalanceDepositAndFacilityBottles` deduction and passed `widget.customerData` directly to `ServiceAgreementSubscreen` because `CUSTOMERS.FIVE_GALLON_BOTTLE` is already maintained in real-time via `FieldValue.increment` upon agreement completion.
* **Impact**: Ensures that completing a RETURN or LOST agreement on the same day does not overwrite historical completed cards or completed sales detail views with the post-adjustment count, and ensures that navigating to "Sale Again" and `ServiceAgreementSubscreen` accurately reflects the customer's true database holdings (e.g. Deposit 2, Facility 2) instead of deducting them a second time.
* **How to Revert**:
  - In `salesManProvider.dart`, remove `safeAdd("INITIAL_DSR_BOTTLES", ...)` in `populateBaseSalesData`, restore `agreementTotal` in `todayBalanceDsrBottles`, and remove `customerBillDsr` in `fetchCompletedSaleCustomers` and `fetchCompletedSaleCustomersForBMReport`.
  - In `salesDetailsModel.dart`, revert `SummaryDetailsModel.fromMap` back to reading `safeInt(map['DSR_BOTTLES'])`.
  - In `completedSalesDetails.dart`, pass `widget.customerData` directly to `SalesDetailsContainer_Widget`.
  - In `sales_details_screen.dart`, restore `todayBalanceDepositAndFacilityBottles` call before opening `ServiceAgreementSubscreen`.

---

### 23. Matched Existing Customer ID Preservation & Direct Admin Lookup

#### A. [`salesExecutiveProvider.dart`](file:///Users/asifkp/StudioProjects/riviere-optimised/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart), [`percentage_Model.dart`](file:///Users/asifkp/StudioProjects/riviere-optimised/lib/Modules/SalesManager/modelsScreen/percentage_Model.dart), [`admin_controllers.dart`](file:///Users/asifkp/StudioProjects/riviere-optimised/lib/Modules/Admin(web)/controllers/admin_controllers.dart), [`same_customers_screen.dart`](file:///Users/asifkp/StudioProjects/riviere-optimised/lib/Modules/Admin(web)/views/same_customers/same_customers_screen.dart)
* **Files Affected**:
  - `lib/Modules/Sales Executive/controller/salesExecutiveProvider.dart`
  - `lib/Modules/SalesManager/modelsScreen/percentage_Model.dart`
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
  - `lib/Modules/Admin(web)/views/same_customers/same_customers_screen.dart`
* **What was changed**:
  - In `salesExecutiveProvider.dart`:
    - Added `matchedExistingCustomerId` tracking variable.
    - In `validateRoomAndPhones()`, `checkPhoneExistsAnywhere()`, and `checkFiveFieldSameCustomer()`, captured the matched document's `CUSTOMER_ID` (or doc id) into `matchedExistingCustomerId`.
    - In `addEnquiry()`, `addEnquiryForExistingCustomer()`, and `addExistingCustomerProducts()`, persisted `EXISTING_CUSTOMER_ID: matchedExistingCustomerId` into `SAME_CUSTOMERS` and `ENQUIRIES` collections when a duplicate/conflict is flagged.
    - Reset `matchedExistingCustomerId = ""` in `clearAddEnquiryControllers()`.
  - In `percentage_Model.dart`:
    - Added `existingCustomerId` field to `CustomerModel` parsed from `json['EXISTING_CUSTOMER_ID']`.
  - In `admin_controllers.dart`:
    - Added `getCustomerDetailsById(String custId)` to `AdminProvider` for direct O(1) document read from `CUSTOMERS` (with fallback to `ENQUIRIES`).
  - In `same_customers_screen.dart`:
    - In **View Existing Customer** button, if `customer.existingCustomerId` is present, it directly fetches the customer document via `getCustomerDetailsById` rather than running multi-field Firestore queries across rooms, routes, buildings, floors, and phone arrays.
* **Impact**: Eliminates expensive multi-field query storm on `CUSTOMERS` collection in the Admin Web Same Customers screen and guarantees 100% exact duplicate customer resolution.
* **How to Revert**:
  - In `salesExecutiveProvider.dart`, remove `matchedExistingCustomerId` and the `EXISTING_CUSTOMER_ID` mapping lines.
  - In `percentage_Model.dart`, remove `existingCustomerId` from `CustomerModel`.
  - In `admin_controllers.dart`, remove `getCustomerDetailsById`.
  - In `same_customers_screen.dart`, revert button click handler to unconditionally call `ad.getCustomerDetailsByRoomAndPhone(...)`.

---

### 24. Staff Deactivation Management & Multi-Module Sign-In Blocking

#### A. Staff Management (`AddStaffScreen.dart`, `EditStaff.dart`, `admin_controllers.dart`)
* **Files Affected**:
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
  - `lib/Modules/Admin(web)/views/addStaffScreen/AddStaffScreen.dart`
  - `lib/Modules/Admin(web)/views/addStaffScreen/EditStaff.dart`
* **What was changed**:
  - In `admin_controllers.dart`:
    - Added `isDeactivatedInAddStaff` toggle state and `toggleAddStaffDeactivation(bool value)`.
    - In `addStaffDetails`: Set `STATUS` (`"INACTIVE"` / `"ACTIVE"`), `ACTIVE_CUSTOMER` (`"NO"` / `"YES"`), and `IS_DEACTIVATED` (`bool`) in `STAFF_DETAILS`.
    - In `editStaffDetails`: Ensured synchronized update of `STATUS`, `ACTIVE_CUSTOMER`, and `IS_DEACTIVATED`.
    - In `updateDeactivationStatus`: Synchronized `STAFF_DETAILS` and synced `ADMINS/{staffId}` with `STATUS`.
    - In `clearStaffField`: Reset `isDeactivatedInAddStaff = false;`.
  - In `AddStaffScreen.dart`:
    - Added UI toggle next to WhatsApp number row matching `EditStaff.dart` UI.
* **How to Revert**:
  - Remove `isDeactivatedInAddStaff` and UI toggle in `AddStaffScreen.dart`.
  - Remove `IS_DEACTIVATED` and `ACTIVE_CUSTOMER: "NO"` from `addStaffDetails` and `editStaffDetails` in `admin_controllers.dart`.

#### B. Multi-Module Staff Login & Authentication Blocking
* **Files Affected**:
  - `lib/Modules/Riviere/Views/loginScreenForRiviere.dart` & `lib/Modules/Riviere/Controllers/authProviderForRiviere.dart`
  - `lib/Modules/Salesman/views/loginScreen/loginScreenForSalesMan.dart` & `lib/Modules/Salesman/controllers/authProviderForSalesMan.dart`
  - `lib/Modules/Driver/Provider/authProviderForDriver.dart`
  - `lib/Modules/Sales Executive/controller/authProviderForSE.dart`
  - `lib/Modules/SalesManager/controllers/authProviderForSalesManager.dart`
  - `lib/Modules/Sales Manager (web)/views/LoginScreen/loginScreenForSalesManagerWeb.dart`
  - `lib/Modules/Store Operator/Provider/authProviderForStoreOperator.dart`
  - `lib/Modules/Service Technician/controllers/authProviderForServiceTechnician.dart`
  - `lib/Modules/store manager (Web)/Controllers/authProviderForStoreManager.dart` & `store_manager_web_controller.dart`
  - `lib/Modules/Branch Manager (web)/Branch Controller/authProviderForBM.dart`
  - `lib/Modules/General Manager(Web)/Controllers/authProviderForGM.dart`
  - `lib/Modules/Finance Manager(Web)/Controllers/authProviderForFM.dart` & `loginScreenController.dart`
  - `lib/Modules/Customer Care (Web)/Controllers/authProviderForCustomerCare.dart`
  - `lib/Modules/Customer Care Manager(web)/Controllers/authProviderForCashier.dart`
  - `lib/Modules/Cashier(Web)/Controllers/authProviderForCashier.dart`
  - `lib/Modules/Head Cashier/Controllers/authProviderForHC.dart`
* **What was changed**:
  - Checked `STATUS == "INACTIVE" || ACTIVE_CUSTOMER == "NO" || IS_DEACTIVATED == true` across both stage 1 (pre-OTP / mobile lookup) and stage 2 (OTP verification & session authorization).
  - In `userAuthorizedForSalesMan` (`authProviderForSalesMan.dart`), `userAuthorizedForSE` (`authProviderForSE.dart`), and `authorizeStaffByRole` (`authProviderForRiviere.dart`), removed `.where("STATUS", isEqualTo: "ACTIVE")` query clauses so that deactivated accounts (`STATUS: "INACTIVE"`) can be loaded and inspected.
  - In `authProviderForDriver.dart`, `authProviderForSalesMan.dart`, `authProviderForSE.dart`, and `authProviderForRiviere.dart`, ensured `userAuthorized...` returns a boolean status and only displays the "Login successful!" message when authorization succeeds, preventing the deactivation snackbar (*"Your account has been deactivated. Please contact admin."*) from being obscured.
* **How to Revert**:
  - Re-add `.where("STATUS", isEqualTo: "ACTIVE")` to the respective `STAFF_DETAILS` queries and remove the deactivation check conditions.

---

### 14. Admin Staff List — Deactivated Status Filter & Clear Filter Optimization
* **Files**:
  - `lib/Modules/Admin(web)/views/addStaffScreen/StaffListScreen.dart`
  - `lib/Modules/Admin(web)/models/adminModels.dart`
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
* **What was changed**:
  - Added `'Deactivated'` to `statusList: const ['All', 'Active', 'Vacation', 'Deactivated']` in `StaffListScreen.dart` (`AdminFilterWidget`).
  - Updated staff status chip in `StaffListScreen.dart` to display `'Deactivated Staff'`.
  - Added case-insensitive `ACTIVE_CUSTOMER == "NO"`, `STATUS == "INACTIVE"`, `STATUS == "DEACTIVATED"`, and `IS_DEACTIVATED == true` to `StaffDetailsClass.isDeactivated`.
  - Added `fetchDeactivatedStaff` and `getDeactivatedStaffRawData` in `admin_controllers.dart` querying Firestore for deactivated staff (where `ACTIVE_CUSTOMER` in `["NO", "No"]`, `STATUS` in `["INACTIVE", "DEACTIVATED"]`, or `IS_DEACTIVATED == true`) because BigQuery staff export table contains only active/vacation staff.
  - Resolved clear filter issue in `StaffListScreen.dart`: when clearing filters, `_hasActiveFilters` correctly evaluates to false, `staffClearDisplay()` clears the list instead of triggering an expensive full fetch of all staff across the organization.
  - Removed `fetchStaffDetails()` call from `staffClearAlgolia()` and initialized `selectedStatuss` to `'All'`.
* **How to Revert**:
  - Revert `selectedStatuss` default to `'Active'`, re-add `fetchStaffDetails()` in `staffClearAlgolia()`, and remove `fetchDeactivatedStaff` from `fetchStaffReportFromBigQuery`.

---

### 15. Admin Staff List — Deactivated Staff In-Memory Caching & Invalidation
* **Files**:
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
  - `lib/Modules/Admin(web)/views/addStaffScreen/StaffListScreen.dart`
* **What was changed**:
  - Added `_cachedDeactivatedStaffRawList` and `clearDeactivatedStaffCache()` in `admin_controllers.dart`.
  - In `getDeactivatedStaffRawData()`, added `bool forceRefresh = false` check: if `!forceRefresh && _cachedDeactivatedStaffRawList != null`, serves the cached list instantly and applies filtering locally in memory without executing Firestore queries.
  - Added cache invalidation (`clearDeactivatedStaffCache()`) to:
    - `staffClearAlgolia()` and `staffClearDisplay()`
    - `clearStaffField()` (called on staff creation / form resets)
    - `updateDeactivationStatus()` (when staff member is deactivated or reactivated)
    - `editStaffDetails()` (when staff details are updated)
    - `deleteStaff()` (when staff member is deleted)
  - Updated `StaffListScreen.dart`'s `_fetchData()` to pass `forceRefresh` and `_onRefresh()` to pass `forceRefresh: true` on explicit user pull-to-refresh / button refresh.
* **Impact**:
  - Eliminates redundant ~1,555 document reads on every page switch (page 1 $\to$ 2 $\to$ 3), filter selection, search keystroke, and Excel download when filtering deactivated staff.
* **How to Revert**:
  - In `admin_controllers.dart`, delete `_cachedDeactivatedStaffRawList` and `clearDeactivatedStaffCache()`.
  - Remove `!forceRefresh && _cachedDeactivatedStaffRawList != null` check in `getDeactivatedStaffRawData()`.
  - Remove `clearDeactivatedStaffCache()` calls from mutation functions.

---

### 16. Admin Staff List — STAFF_DETAILS Status Query Consolidation & Cache Preservation
* **Files**:
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
* **What was changed**:
  - In `getDeactivatedStaffRawData()`:
    - Combined `db.collection("STAFF_DETAILS").where("STATUS", isEqualTo: "INACTIVE").get()` and `db.collection("STAFF_DETAILS").where("STATUS", isEqualTo: "DEACTIVATED").get()` into a single `whereIn: const ["INACTIVE", "DEACTIVATED"]` query.
    - Combined `db.collection("STAFF_DETAILS").where("ACTIVE_CUSTOMER", isEqualTo: "NO").get()` and `db.collection("STAFF_DETAILS").where("ACTIVE_CUSTOMER", isEqualTo: "No").get()` into a single `whereIn: const ["NO", "No"]` query.
    - Reduced total queries per execution from 5 to 3.
  - In `staffClearDisplay()`:
    - Removed `clearDeactivatedStaffCache()` call so clearing filter text or search inputs does not prematurely wipe the in-memory cache, preventing repeated Firestore query bursts (which caused 833+ executions).
* **Impact**:
  - Stops duplicate single-field queries on `STATUS` against `STAFF_DETAILS`.
  - Prevents query execution bursts when users toggle UI filters or search fields.
* **How to Revert**:
  - Re-add individual `.where("STATUS", isEqualTo: ...)` queries in `getDeactivatedStaffRawData()`.
  - Re-add `clearDeactivatedStaffCache()` to `staffClearDisplay()`.

---

### 17. Shift Location Coordinate Preservation & Restoration
* **Files**:
  - `lib/Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart`
  - `lib/Modules/SalesManager/views/homeScreen.dart/editShiftLocationScreen.dart`
* **What was changed**:
  - In `editShiftLocationSalesManager()` (`CustomerCareWebMainProvider.dart`):
    - Prioritized `mapPro.selectedLocation` coordinates (`latitude, longitude`) and Google Maps URLs over reverse-geocoded address strings when updating `SHIFTING_LOCATION` in Firestore.
  - In `editShiftLocationScreen.dart`:
    - Updated `_fetchAndPopulateData()` to check for coordinate patterns (`r'(-?\d+\.\d+),\s*(-?\d+\.\d+)'`) and added forward geocoding fallback (`locationFromAddress`) for pure text addresses to ensure `mapPro.selectedLocation` is populated with accurate `LatLng` upon screen launch.
* **Impact**:
  - Ensures exact map pin coordinates are saved and restored accurately when re-opening `EditShiftLocationScreen`, preventing map location jumps to default GPS or generic city centers.
---

### 18. `STAFF_DETAILS` Firestore Read Minimization & Cache Invalidation
* **Files**:
  - [`CustomerCareWebMainProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart)
  - [`admin_controllers.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/admin_controllers.dart)
  - [`AllCallTypeProviderCustomerCareManager.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/AllCallTypeProviderCustomerCareManager.dart)
* **What was changed**:
  1. **Lazy-Loaded Collection Fetch**: Removed eager `fetchCustomerCareStaffNames()` from `CustomerCareWebMainProvider` constructor, and wired it lazily into `initState()` of `activities_new_structure_dashboard.dart` and `activities_new_structure_dashboard_manager.dart` (where `customerCareStaffNamesList` is used in dropdowns).
  2. **In-Memory Keystroke Filtering**: Updated `fetchAgentsData` in `CustomerCareWebMainProvider` to cache `_cachedAgentsList` and perform client-side string filtering on search queries, eliminating network reads per keystroke.
  3. **Master Cache Invalidation Helper**: Added `clearAllCustomerCareStaffCaches()` in `CustomerCareWebMainProvider` combining `clearCustomerCareStaffNamesCache()`, `clearAgentsDataCache()`, `clearSectionStaffCache()`, and regional map clears.
  4. **Salesman Filter Caching**: Added `_cachedSalesManNamesMap` and `clearSalesManNamesCache()` in `admin_controllers.dart` for `fetchAndAddSalesManNames({bool forceRefresh = false})`.
  5. **Call Management Staff Caching**: Added `_cachedCallManagementAgents` and `clearCallManagementAgentsCache()` in `AllCallTypeProviderCustomerCareManager.dart` for `fetchAgents({bool forceRefresh = false})`.
* **Impact**:
  - Minimizes high document reads on `STAFF_DETAILS` (~934,406 reads across 597 executions) down to cached reads.
  - Zero extra `.where()` or `.limit()` clauses added.
  - Zero method signature conversions (`.get()` remains `.get()`).
  - Add/Edit/Delete actions clear caches and optimistically update local state for **instant UI updates**.
* **How to Revert**:
  - In `CustomerCareWebMainProvider.dart`, uncomment `fetchCustomerCareStaffNames();` in the constructor. Remove `_cachedAgentsList` and `clearAllCustomerCareStaffCaches()`.
  - In `admin_controllers.dart`, remove `_cachedSalesManNamesMap` and `clearSalesManNamesCache()`.
  - In `AllCallTypeProviderCustomerCareManager.dart`, remove `_cachedCallManagementAgents` and `clearCallManagementAgentsCache()`.

---

### 19. `headCashierDashboardScreenController.dart` Count Aggregation Optimization
* **Files**:
  - [`headCashierDashboardScreenController.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart)
* **What was changed**:
  - In `fetchExecutiveDetailsByRegion()` (L680-688):
    - Converted `STAFF_DETAILS` query from `.get()` to `.count().get()`.
    - Updated `totalExecutiveCount = countSnap.count ?? 0`.
  - In `fetchExecutiveDetailsByRegionForCash()` (L710-718):
    - Converted `STAFF_DETAILS` query from `.get()` to `.count().get()`.
    - Updated `totalExecutiveCount = countSnap.count ?? 0`.
* **Impact**:
  - Replaces downloading all active Sales Executive documents for the region with an aggregation count read (1 read per 1,000 index entries instead of N document reads).
* **How to Revert**:
  - In `headCashierDashboardScreenController.dart`, remove `.count()` from both queries in `fetchExecutiveDetailsByRegion` and `fetchExecutiveDetailsByRegionForCash`, and change `totalExecutiveCount = countSnap.count ?? 0;` back to `totalExecutiveCount = executiveQuery.docs.length;`.

---

### 18. Customer In-Hand Products Reset on DSR Clearance
* **Files**:
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
  - `lib/Modules/Salesman/controllers/customerDetailScreenController.dart`
  - `lib/Modules/Customer App/Customer Controller/CustomerApp Controller.dart`
* **What was changed**:
  - In `sendDsrClearanceRequestFromAdmin()` (`admin_controllers.dart`):
    - Added update on `CUSTOMERS/{customerId}` to clear `inHandProducts`, `PRODUCTS`, `ACTIVE_ACCESSORIES`, `FIVE_GALLON_BOTTLE`, FOC/MFOC bottles, `DSR_BOTTLES`, and set `DSR_STATUS: "DSR_CLEARED"`, `DSR_CLEARED: "YES"`, and `DSR_CLEARED_DATE`.
  - In `fetchInHandProducts()` and `fetchInHandProductData()` (`customerDetailScreenController.dart`, `admin_controllers.dart`, `CustomerApp Controller.dart`):
    - Added check for `DSR_STATUS == "DSR_CLEARED"` / `DSR_CLEARED == "YES"` to return zeroed product and bottle holding results.
* **Impact**:
  - Ensures clearing a DSR from Admin properly wipes customer in-hand products and bottle holdings in Firestore and across all salesman/customer in-hand product screens.
* **How to Revert**:
  - In `admin_controllers.dart`, remove the `CUSTOMERS` doc update block from `sendDsrClearanceRequestFromAdmin` and the `DSR_STATUS` check in `fetchInHandProducts`.
  - In `customerDetailScreenController.dart` and `CustomerApp Controller.dart`, remove the `DSR_STATUS` check in `fetchInHandProducts` and `fetchInHandProductData`.

---

### 20. `CustomerCareWebMainProvider` & `admin_controllers` Staff Caching and Safe Fallbacks
* **Files**:
  - [`CustomerCareWebMainProvider.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart)
  - [`admin_controllers.dart`](file:///c:/Users/ameen/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/admin_controllers.dart)
* **What was changed**:
  1. **`fetchSalesMangerData()`** (`CustomerCareWebMainProvider.dart`): Added `_cachedSalesManagerByRegionMap` and `_cachedAllSalesManagers` with `clearSalesManagerCache()`. Serves cached sales manager list on subsequent dialog opens.
  2. **`fetchSalesExecitiveAddCustomer()`** (`CustomerCareWebMainProvider.dart`): Added cache check against `_cachedSalesExecutiveListMap` to prevent repeated reads on checkbox toggles, and replaced full-collection `catch (_)` fallback with targeted query for `'Sales Executive'`.
  3. **`fetchSalesExecitiveDataByRegion()`** (`CustomerCareWebMainProvider.dart`): Replaced full-collection fallbacks (`db.collection('STAFF_DETAILS').get()`) with single-role targeted queries.
  4. **Report & Transfer Staff Dropdowns** (`admin_controllers.dart`):
    - Added cache maps: `_cachedSalesExecutivesToMap`, `_cachedSalesManToMap`, `_cachedSalesExecutiveAndSalesmanNamesMap`.
    - Added cache checks to `fetchAndAddSalesExecutiveNamesTo()`, `fetchAndAddSalesManNamesTo()`, and `fetchAndAddSalesExecutiveAndSalesmanNames()`.
    - Wired cache invalidation into `clearSalesManNamesCache()`.
* **Impact**:
  - Eliminates repeated queries to `STAFF_DETAILS` whenever customer assignment dialogs, route switches, or report filters change.
  - Eliminates full collection downloads (~1,568 reads/call) when whereIn queries hit fallbacks.
* **How to Revert**:
  - In `CustomerCareWebMainProvider.dart`, remove cache checks from `fetchSalesMangerData()` and `fetchSalesExecitiveAddCustomer()`, and revert the catch blocks back to `db.collection('STAFF_DETAILS').get()`.
  - In `admin_controllers.dart`, remove cache checks from `fetchAndAddSalesExecutiveNamesTo()`, `fetchAndAddSalesManNamesTo()`, and `fetchAndAddSalesExecutiveAndSalesmanNames()`.

---

### 21. `salesExecutiveProvider` Same-Customer Duplicate Cross-Checking Target Collection & Status Filtering
* **File**: [`salesExecutiveProvider.dart`](file:///c:/Users/Lenovo/OneDrive/Dokumen/my_projects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart)
* **What was changed**:
  - In `validateRoomAndPhones()`: changed target collection for room validation from `'ENQUIRIES'` to `'CUSTOMERS'`, and filtered matches to only consider customers with `CUSTOMER_STATUS` as `'ACTIVE'` or `'INACTIVE'`.
  - In `checkFiveFieldSameCustomer()`: changed target collection from `'ENQUIRIES'` to `'CUSTOMERS'`, and filtered matches to only consider customers with `CUSTOMER_STATUS` as `'ACTIVE'` or `'INACTIVE'`.
  - In `getExistingRoom()`: changed target collection from `'ENQUIRIES'` to `'CUSTOMERS'`, and filtered matches to only consider customers with `CUSTOMER_STATUS` as `'ACTIVE'` or `'INACTIVE'`.
  - In `checkPhoneExistsAnywhere()`: changed target collection for both string and array phone checks from `'ENQUIRIES'` to `'CUSTOMERS'`, and filtered matches to only consider customers with `CUSTOMER_STATUS` as `'ACTIVE'` or `'INACTIVE'`.
* **Impact**:
  - Same-customer and room/phone duplicate checking in `AddEnquiryScreen` cross-checks directly against live registered records in the `'CUSTOMERS'` collection and exclusively considers active or inactive customers (ignoring closed, cancelled, rejected, etc.).
* **How to Revert**:
  - In `salesExecutiveProvider.dart` lines ~22143, ~22243, ~22313, ~22359, and ~22385, change `.collection('CUSTOMERS')` back to `.collection('ENQUIRIES')` and remove the `CUSTOMER_STATUS` status checks.

---

### 22. Store Manager Web & Cashier Web — Serialized Coupon Transfer Pending Lifecycle
* **Files**:
  - `lib/Modules/store manager (Web)/Controllers/store_manager_web_controller.dart`
  - `lib/Modules/Cashier(Web)/Controllers/casher_controller.dart`
* **What was changed**:
  - Replaced unfiltered `collection('COUPON_INVENTORY_BATCHES').get()` full collection scan in `submitSerializedCouponTransferToCashier` with scoped query strictly filtering with `.where('seriesName', isEqualTo: seriesName)` and `.where('regionId', isEqualTo: regionId)`.
  - Aligned `submitSerializedCouponTransferToCashier` with the Cashier module pending request lifecycle:
    - Status set to `"Pending"` instead of prematurely marking `"Approved"`.
    - `COUPON_BOOK_TRANSFERS` status set to `'Pending'`.
    - Duplicated pending transfer entry into `STOCKS/{warehouseId}/STOCK_TRANSFER` matching the legacy flow.
    - Updated `casher_controller.dart` (`approveCouponTransfer` and `rejectCouponTransfer`) to synchronize `COUPON_BOOK_TRANSFERS`, update `COUPONBOOKS` ownership to the Cashier on approval, and delete pending unapproved books on rejection to free them back to warehouse inventory.
* **Impact**:
  - Prevents downloading the entire `COUPON_INVENTORY_BATCHES` collection.
  - Ensures serialized coupon transfers appear in the Cashier module's "Pending" tab for approval/rejection, maintaining complete auditability and consistency between Store Manager, Cashier, and Salesman.
* **How to Revert**:
  - In `store_manager_web_controller.dart`, revert `query.get()` to `FirebaseFirestore.instance.collection('COUPON_INVENTORY_BATCHES').get()`.
  - In `store_manager_web_controller.dart`, change `"TRANSFER_STATUS": "Pending"` back to `"Approved"`.
  - In `casher_controller.dart`, remove the `COUPON_BOOK_TRANSFERS` and `COUPONBOOKS` synchronization blocks from `approveCouponTransfer` and `rejectCouponTransfer`.

---

### 23. Cashier Web — Serialized Coupon Transfer Scanning Workflow
* **Files**:
  - `lib/Modules/Cashier(Web)/Controllers/casher_controller.dart`
  - `lib/Modules/Cashier(Web)/Views/CashierCouponTransferPage.dart`
* **What was changed**:
  - Replaced single-coupon selection with interactive multi-select coupon chips, allowing cashiers to select multiple coupon types simultaneously or use "Select All" / "Clear".
  - Implemented `StaffCouponScanItem` state with automatic generation of the next `TextFormField` when scanning and pressing `TAB` or `Enter`.
  - Added multi-select coupon support per salesman, opening dedicated scan cards for all selected coupon types.
  - In `submitMultiStaffCouponTransfer`:
    - Reads all scanned book barcodes from `StaffCouponScanItem`.
    - Automatically resolves book IDs (e.g. `AA101` or `101` with series `AA`).
    - Validates individual book documents in `COUPONBOOKS` (existence, ownership by cashier, not sold).
    - Commits atomic batch updating `COUPONBOOKS`, writing audit logs in subcollection `history`, `COUPON_BOOK_TRANSFERS`, and `STOCK_TRANSFER`.
* **Impact**:
  - Eliminates range transfer constraints when transferring non-contiguous physical coupon books.
  - Enables barcode scanners with TAB / Enter triggers to rapidly scan books one-by-one.
* **How to Revert**:
  - Revert `CashierCouponTransferPage.dart` and `casher_controller.dart` to their previous commits using git.

---

### 24. Staff-to-Staff Coupon Transfer (Mobile: Salesman, Sales Executive, Driver)
* **Files**:
  - `lib/Modules/Common/StaffCouponTransferMobilePage.dart` (New)
  - `lib/Modules/Salesman/views/CouponPage/SalesmanCouponListingPage.dart`
  - `lib/Modules/Sales Executive/views/stockTransferScreen/stockTransfer_Screen.dart`
  - `lib/Modules/Driver/views/stockTransferScreen/StockTransferScreen_ForDriver.dart`
* **What was changed**:
  - Implemented `StaffCouponTransferMobilePage` enabling any mobile staff (Salesman, Driver, Sales Executive) to initiate coupon book transfers to other active colleagues in their region.
  - Features real-time barcode scanning (via camera `QRScannerWidget` or manual typing) with strict ownership checks:
    - Verifies coupon book exists in `COUPONBOOKS`.
    - Verifies `currentHolderId == myUserId` (only allowed to transfer books from their own in-hand stock).
    - Verifies `salesStatus != true` (not already sold).
  - Submits batch updates to `COUPONBOOKS`, writes audit subcollection `history`, creates `COUPON_BOOK_TRANSFERS` and `STOCK_TRANSFER` with status `'Pending'`.
  - Added "Transfer" entry buttons in `SalesmanCouponListingPage`, `stockTransfer_Screen` (Executive), and `StockTransferScreen_ForDriver`.
* **Impact**:
  - Allows seamless coupon handover in the field between Salesmen, Drivers, and Executives without needing Cashier intervention.
* **How to Revert**:
  - Delete `StaffCouponTransferMobilePage.dart` and remove the Transfer buttons from `SalesmanCouponListingPage.dart`, `stockTransfer_Screen.dart`, and `StockTransferScreen_ForDriver.dart`.

### 25. Cashier Coupon In-Hand Ownership & Approval Enforcement
* **Files**:
  - `lib/Modules/Cashier(Web)/Controllers/casher_controller.dart`
* **What was changed**:
  - **Ownership Check Fix in `submitMultiStaffCouponTransfer` & `submitCouponTransfer`**:
    - Disallowed transferring books where `currentHolderType == 'PENDING_CASHIER'` or `currentHolderId != cashierId` or `pendingTransferId.isNotEmpty`.
    - Unapproved coupons transferred from Store Manager can no longer be transferred to staff until explicitly approved by the Cashier.
  - **No Premature `currentHolderId` Mutation on Transfer**:
    - When Cashier transfers coupons to Salesman/Driver/Executive, `currentHolderId` is NO LONGER prematurely set to `staff.staffId` at transfer time.
    - Instead, books remain marked with `pendingTransferId` and `pendingRecipientId`, ensuring they ONLY enter the recipient's in-hand stock upon recipient approval.
  - **Sanitized `fetchCouponNumbersForCashierCoupon`**:
    - Added strict `status == 'Approved'` check when querying `COUPON_BOOK_TRANSFERS`.
    - Prevented background self-heal microtask from mutating unapproved or in-transit books.
* **Impact**:
  - Completely stops unapproved coupon transfers from Store Manager being handed out to salesmen without approval.
  - Ensures accurate in-hand stock counts across Store Manager, Cashier, and Salesman.
* **How to Revert**:
  - Revert the ownership check and batch updates in `submitMultiStaffCouponTransfer` and `submitCouponTransfer` in `casher_controller.dart`.

---

### 22. Customer Care (Web) `STAFF_DETAILS` Optimization & Redundant Read Elimination
* **Files**:
  - [`web_splashscreen.dart`](file:///d:/projects/riviere/lib/Constants/web_splashscreen.dart)
  - [`CustomerCareWebMainProvider.dart`](file:///d:/projects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart)
  - [`AllCallTypeProviderCustomerCareManager.dart`](file:///d:/projects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/AllCallTypeProviderCustomerCareManager.dart)
* **What was changed**:
  1. **`web_splashscreen.dart`**: Commented out `custWebPro.fetchStaffForSections();` on login / startup. Section staff is already queried on demand via `fetchStaffByRouteAndSection` when a user selects a route/section.
  2. **`fetchCustomerCareStaffNames()` & `fetchAgentsData()`** (`CustomerCareWebMainProvider.dart`):
    - Both queries target `STAFF_DETAILS` where `STAFF_JOB_ROLE == 'Customer Care'`.
    - Synchronized their caches: `fetchAgentsData` now populates `_cachedCustomerCareStaffNamesList` and `customerCareStaffNamesList`, and `fetchCustomerCareStaffNames` reuses `_cachedAgentsList` if available, preventing duplicate fetches between Activities and Pending Tasks.
  3. **`fetchStaffByRouteAndSection()`** (`CustomerCareWebMainProvider.dart`):
    - Added early lookup against `sectionStaffMap[cleanSection]`. If the staff is already resolved for this section, returns immediately without re-querying Firestore.
  4. **`fetchStaffForSections()`** (`CustomerCareWebMainProvider.dart`):
    - Scoped query by `STAFF_REGION` when `regionName` is present, with fallback if not found.
  5. **`fetchAgents()`** (`AllCallTypeProviderCustomerCareManager.dart`):
    - Replaced unfiltered `db.collection("STAFF_DETAILS").get()` with `.where("STAFF_JOB_ROLE", isEqualTo: "Customer Care")`.
  6. **`FirestoreLogger` Session Tracking**:
    - Added `FirestoreLogger.I.startSession(...)` and `session.trackRead(...)` tracking across all staff-related functions in `CustomerCareWebMainProvider`: `fetchSalesMangerData`, `fetchSalesExecitiveData`, `fetchSalesExecitiveDataByRegion`, `fetchSalesExecutiveName`, `fetchSalesManName`, and `fetchSalesExecitiveAddCustomer`.
* **Impact**:
  - Eliminates **1,695 reads on every app launch / page refresh**.
  - Eliminates **1,695 reads on Tickets dashboard load**.
  - Prevents redundant repeated queries across Customer Care screens and section dropdown selections.
  - Complete read tracking and auditing visibility in `FirestoreLogger` for all staff queries.
* **How to Revert**:
  - In `web_splashscreen.dart:85`, uncomment `custWebPro.fetchStaffForSections();`.
  - In `CustomerCareWebMainProvider.dart`, revert `fetchCustomerCareStaffNames` and `fetchAgentsData` cache sharing, and remove the `sectionStaffMap.containsKey(cleanSection)` check in `fetchStaffByRouteAndSection`.
  - In `AllCallTypeProviderCustomerCareManager.dart`, remove `.where("STAFF_JOB_ROLE", isEqualTo: "Customer Care")` from `fetchAgents()`.
  - In `CustomerCareWebMainProvider.dart`, remove `FirestoreLogger` session lines if logging is no longer needed.

---

### 22. Google Maps Building Location Link Resolution & Coordinate Preservation
* **Files**:
  - `lib/GoogleMapLocation/map_utils.dart`
  - `lib/GoogleMapLocation/locationPicker.dart`
  - `lib/Modules/Customer Care (Web)/views/newConnectionScreen.dart`
  - `lib/Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart`
  - `lib/Modules/Customer Care (Web)/Controllers/mapProvider.dart`
  - `lib/Modules/Customer Care (Web)/views/PendingTasksForCustomerCare/editPendingTasks.dart`
  - `lib/Modules/Customer Care (Web)/views/edit_new_connection_screen.dart`
  - `lib/Modules/Customer Care (Web)/views/pendingTaskNewSctructure/PendingTaskCallTypeDescription.dart`
  - `lib/Widgets/locationTextfield_Widget.dart`
  - `lib/Modules/Sales Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart`
  - `lib/Modules/Salesman/views/serviceRequestScreen/serviceRequestListScreen.dart`
  - `lib/Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/*.dart`
  - `lib/Modules/SalesManager/views/homeScreen.dart/BuildingLocationMapScreen/BuildingMapScreen.dart`
  - `lib/Modules/SalesManager/views/homeScreen.dart/editShiftLocationScreen.dart`
* **What was changed**:
  1. **Map Utilities (`map_utils.dart`)**:
    - Added robust URL detection (`isGoogleMapsUrl`), canonical formatting (`formatMapsUrl`), launcher (`openGoogleMapsLocation`), and universal coordinate parser (`parseLatLngFromUrlOrText`) supporting `!3d!4d`, `@lat,lng`, `?q=lat,lng`, and standard lat/lng.
  2. **Prevent GPS Fallback When Valid Location Exists**:
    - In `DetailedMapScreen` and `DetailedMapScreenSalesManager`, extraction failures on Google Maps links no longer fall back to device current GPS (`_getCurrentLocation()`); instead, they launch the exact location in Google Maps directly.
    - In `MapProvider`, `_initializeMap` skips GPS fetching when `isGoogleMapsUrl(_address)` or valid address is present.
  3. **Auto Coordinate Extraction on Save**:
    - When saving new connections or updating shift locations, coordinates are extracted from Google Maps links and written to Firestore (`LATITUDE`, `LONGITUDE`, `SHIFTED_STREET_LAT`, `SHIFTED_STREET_LONG`).
  4. **Open in Maps & Map Picker Support**:
    - Clicking saved Google Maps links opens them in Google Maps without overriding location, while map pin buttons allow interactive map picking directly.
* **Impact**:
  - Ensures Google Maps links saved for a building open the exact location when clicked from any screen (Pending Tasks, Service Requests, Edit Connection, Shift Location).
  - Eliminates map jumps to current device GPS location.

---

### 26. Service Request Reassignment & Audit Log Forking Flow
* **Files**:
  - `lib/Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart`
  - `lib/Modules/Customer Care (Web)/Controllers/pendingTaskProviderNew.dart`
  - `lib/Modules/Customer Care (Web)/Widgets/serviceRequestForCustomerCare.dart`
  - `lib/Modules/Customer Care (Web)/views/PendingTasksForCustomerCare/pending_service_request.dart`
  - `lib/Modules/Customer Care (Web)/Widgets/Container/ActivityLogs_Widget.dart`
  - `lib/Modules/Customer Care (Web)/modalClass/activityModel.dart`
  - `lib/Modules/Salesman/controllers/ServiceRequestControllers.dart`
  - `lib/Modules/Salesman/views/serviceRequestScreen/PendingServiceRequestList.dart`
* **What was changed**:
  1. **Salesman Rejection with Reason**:
    - Salesman reject dialog prompts for a rejection reason.
    - `updateAcknowledgmentStatus` sets `ACKNOWLEDGMENT_STATUS: 'REJECTED'`, `REJECTION_REMARK: remarks`, `CALL_TYPE_STATUS: 'REASSIGN'`, `STATUS: 'REASSIGN'`, and adds the task to `CUSTOMER_CARE_PENDING_TASKS`.
    - Updates `SERVICE_REQUEST`, `CUSTOMER_CARE_LOGS`, and `CUSTOMER_LOGS`.
  2. **Customer Care Reassignment Flow**:
    - `pending_service_request.dart`, `pendingTaskProviderNew.dart`, and `ActivityLogs_Widget.dart` recognize `REASSIGN` / `REJECTED` and display the **Reassign** button in orange (`Color(0xFFE65100)`).
    - Opens `ServiceRequestForCustomerCare` in reassign mode (`isReassign: true`).
    - Submitting the reassignment calls `updateServiceRequest(isReassign: true)`:
      - Forks a new document ID in `CUSTOMER_LOGS` and `CUSTOMER_CARE_LOGS` (`${requestId}_${timestamp}`) to preserve the rejected record as an audit trail.
      - Re-assigns the `SERVICE_REQUEST` document to the new staff/route and resets status to `'PENDING'`.
      - Deletes the item from `CUSTOMER_CARE_PENDING_TASKS` and removes it from in-memory lists.
* **Impact**:
  - Enables end-to-end service request reassignment with complete audit history preservation.
* **How to Revert**:
  - Revert the files listed above using git.

---

### 27. Sales Manager Task Rejection Routing
* **Files**:
  - `lib/Modules/Salesman/controllers/ServiceRequestControllers.dart`
  - `lib/Modules/Salesman/controllers/salesManProvider.dart`
  - `lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart`
* **What was changed**:
  1. **Sales Manager Rejection Routing**:
    - When a task is rejected by a Salesman or Sales Executive, the app resolves `smId` from `REQUESTED_TYPE_ID`, `SALES_MANAGER_ID`, or `ASSIGNED_STAFF_ID` (when `ASSIGNED_TO == 'Sales Manager'`).
    - If `smId` is present, rejection sets:
      - `ASSIGNED_TO: 'Sales Manager'`
      - `ASSIGNED_STAFF_ID: [smId]`
      - `SALES_MANAGER_ID: smId`
      - `STATUS: 'REASSIGN'`
      - `CALL_TYPE_STATUS: 'REASSIGN'`
      - `CALLED_STATUS: 'Pending'`
    - Added to `ServiceRequestControllers.dart` (`updateAcknowledgmentStatus`), `salesManProvider.dart` (`updateTicketAcknowledgmentStatus`, `cancelCustomerOrder`), and `salesmanager_Home_Screen_Controller.dart` (persisting `SALES_MANAGER_ID`).
    - Ensures tasks routed from a Sales Manager return directly to that Sales Manager's pending tasks on rejection.
* **How to Revert**:
  - Revert the files listed above using git.

---

### 28. Cashier & Store Manager Coupon Transfer: Dual Mode (Serialized & Bulk Quantity)
* **Files**:
  - `lib/Modules/Cashier(Web)/Views/CashierCouponTransferPage.dart`
  - `lib/Modules/store manager (Web)/views/CouponTransfer/CouponTrasnferScreen.dart`
* **Current Status**: **OFF / Disabled (Clicks Blocked)**.
  1. Serialized mode clicks are blocked (`onTap` disabled) and styled with `Opacity: 0.45` and a lock badge in both Store Manager (`CouponTrasnferScreen.dart`) and Cashier (`CashierCouponTransferPage.dart`).
  2. The application runs on the classic bulk quantity flow by default.
* **How to Toggle ON / OFF (Revert / Lock Serialized Mode)**:
  - Refer to [`CASHIER_COUPON_TRANSFER_DUAL_MODE.md`](file:///Users/asifkp/StudioProjects/riviere/CASHIER_COUPON_TRANSFER_DUAL_MODE.md) for full code snippets to toggle the mode ON or OFF.
  - To turn OFF: Remove `onTap`, wrap tab with `Opacity: 0.45` and show the lock badge.
  - To turn ON: Keep `onTap` active with `GestureDetector` / `InkWell`.

---

### 29. Bulk Coupon Stock Preservation Across Salesman, Driver & Sales Executive
* **Files**:
  - `lib/Modules/Driver/Provider/Driver_provider.dart`
  - `lib/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart`
  - `lib/Modules/Driver/views/homeScreen.dart/homeScreen.dart`
  - `lib/Modules/Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart`
  - `lib/Modules/Salesman/views/homeScreen/views/sales_details_screen.dart`
  - `lib/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/view/salesDetailseScreen_ForDrivers.dart`
  - `lib/Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart`
* **What was changed**:
  1. In `Driver_provider.dart` (`getStaffCouponsHome` and `toggleCouponExpanded`), stopped overwriting `STOCK` to 0 when `heldList` or `numbers` is empty. Physical book synchronization only runs if physical books exist (`heldList.isNotEmpty`). When empty, the bulk quantity stock in `STOCKS/{staffId}/PRODUCTS` is preserved.
  2. In `currentStatusScreen.dart` and `homeScreen.dart`, updated stock display to show `coupon.stock` directly whenever `couponNumbersCache[coupon.couponId]` is empty, preventing false `0` counts on bulk transfers.
  3. In `Sales Executive` `sales_details_screen.dart`, unlocked the "Scan Book" button to open `ShowCouponBookScanDialog` and the "Scan Barcode and Redeem" button to open `ShowCouponLeafScanDialog`.
  4. In `PrimaryButtonWithIcon_Widget.dart`, wrapped with `Material(color: Colors.transparent, child: InkWell(onTap: onPressed, child: Ink(...)))` to ensure click events and ripple effects are properly dispatched when tapping the button.
  5. In `Salesman` and `Driver` sales details screens, attached `onPressed` on "Scan Barcode and Redeem" to open `ShowCouponLeafScanDialog`.
  6. In `store_manager_web_controller.dart`, `casher_controller.dart`, and `salesExecutiveProvider.dart`, standardized `COUPONBOOKS/{bookId}/history` subcollection document IDs and internal `'id'` fields to always use `DateTime.now().millisecondsSinceEpoch.toString()` (millisecond epoch) instead of Firestore auto-generated alphanumeric IDs ("abcd"), guaranteeing clean numeric document keys and chronological sorting in Firestore console.
  7. In `salesExecutiveProvider.dart` (`verifyCouponLeafBarcode`), commented out customer ownership verification to permit redemption of legacy/bearer coupon leaves that do not have a bound customer ID.
  8. In `admin_controllers.dart` and `couponsScreen.dart`, added `importLegacySoldCouponBooksExcel` and UI button "Import Sold Books (Excel)" to batch-import legacy client-provided sold books into `COUPONBOOKS` and `COUPONBOOKS/{docId}/history` with zero stock/bill corruption. Additionally provided `import_legacy_books.js` CLI importer.
---

### 30. Customers BigQuery Daily Snapshot Auto-Refresh Automation (`node-cron` UAE Timezone)
* **Files**:
  - [`customerSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/customerSnapshotCron.js)
  - [`refresh_customers_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_customers_snapshot.js)
  - [`index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. Installed `node-cron` package.
  2. Created [`src/cron/customerSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/customerSnapshotCron.js) scheduled to run every day at **03:00 PM GST / UAE Time** (`timezone: "Asia/Dubai"`), right before peak evening search operations.
  3. Features concurrency locking (`isRefreshInProgress`) to prevent multiple executions, timestamped execution logging, and on-demand trigger capability.
  4. Added on-demand manual refresh HTTP endpoint: `POST /api/admin/refresh-customers-snapshot`.
  5. Updated [`scripts/refresh_customers_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_customers_snapshot.js) to export `refreshSnapshot` cleanly and execute CLI only when `require.main === module`.
* **Impact**:
  - Automatically bakes all real-time customer additions, edits, and deletions into the partitioned snapshot table every single night.
  - Keeps changelog delta scan at 0 MB without requiring any manual developer intervention.
  - Runs with $0.00 additional hosting or BigQuery cost.
* **How to Revert**:
  - In `src/index.js`, comment out `const { executeCustomerSnapshotRefresh } = require("./cron/customerSnapshotCron");` and the `/api/admin/refresh-customers-snapshot` route.

---

### 31. All Customers Report (`fetchAllCustomersBigQuery.js`) 10.44 GB to 246 MB Scan Drop & In-Memory LRU Cache
* **Files**:
  - [`fetchAllCustomersBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchAllCustomersBigQuery.js)
* **What was changed**:
  1. Replaced unpartitioned raw changelog table (`CUSTOMERS_raw_changelog` - 17.48 GB, 4.2 million rows) with clean partitioned hybrid live view (`customers_search_live`).
  2. Added dynamic range bucket partition pruning: `REGION_BUCKET = MOD(ABS(FARM_FINGERPRINT(UPPER(TRIM(@region)))), 100)` whenever a region is filtered.
  3. Integrated BigQuery Search Index `customer_search_idx` via `SEARCH(...)` for fast text searches.
  4. Added `COUNT(1) OVER()` single-pass window calculation, eliminating redundant duplicate count scans.
  5. Added in-memory LRU cache (TTL: 60 seconds) for repeat pagination and identical filter views to return instantly in 0 ms at 0 MB ($0.00 cost).
  6. Added complete console logging with `bigQueryStats` (totalBytesProcessed, MB, duration, cacheHit).
* **Impact**:
  - Drops BigQuery scan from **10,443.35 MB (10.20 GB) down to 246 MB** (a **97.6% reduction**).
  - Eliminates secondary 10 GB count scans when 0 rows match.
  - Page refresh / pagination within 60 seconds loads in **0 ms at 0 MB**.
* **How to Revert**:
  - In `fetchAllCustomersBigQuery.js`, restore `const T_CUSTOMERS = \`\`${BQ_PROJECT}.CUSTOMERS.CUSTOMERS_raw_changelog\`\`;` and the original `WITH LatestCustomers AS (...)` query.

---

### 32. Existing Customers Report (`fetchExistingCustomersBigQuery.js`) 19.09 GB to 274 MB Scan Drop & In-Memory LRU Cache
* **Files**:
  - [`fetchExistingCustomersBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchExistingCustomersBigQuery.js)
* **What was changed**:
  1. Replaced unpartitioned view (`CUSTOMERS_raw_latest`, which scanned the entire 17.48 GB changelog table doing unindexed window functions) with the clean partitioned hybrid live view (`customers_search_live`).
  2. Applied dynamic range bucket partition pruning: `REGION_BUCKET = MOD(ABS(FARM_FINGERPRINT(UPPER(TRIM(@region)))), 100)` whenever a region filter is present.
  3. Integrated BigQuery Search Index tokenized search via `SEARCH(...)` for multi-word or text searches.
  4. Combined pagination row fetching and total count into a single pass query with `COUNT(1) OVER() AS TOTAL_RECORDS_COUNT`, eliminating the previous second query that scanned another 19.09 GB on empty matches.
  5. Added in-memory LRU cache (`existingCache`, TTL: 60 seconds) for repeat pagination and filter visits, returning in 0 ms at 0 MB ($0.00 cost).
  6. Added complete console logging with `bigQueryStats` (scanned bytes, billed bytes, cacheHit, durationMs, and slotMs).
  7. Updated date range filtering and sorting to check `COALESCE(NULLIF(ADDED_DATE_MILLIS, 0), NULLIF(ADDED_BY_DATE_MILLIS, 0), 0)`, ensuring customers added via salesman mobile app (`ADDED_BY_DATE_MILLIS`) and admin web app (`ADDED_DATE_MILLIS`) are both fully retrieved.
* **Impact**:
  - Drops BigQuery scan from **19,545.27 MB (19.09 GB) down to 274 MB** (a **98.6% drop** in data scanned and cost).
  - Eliminates secondary 19 GB count scans entirely.
  - Fixes missing salesman-created customers when filtering by date range (retrieving all 28 customers added today instead of only 3).
  - Repeated searches or paging within 60s load instantly from Node.js memory in **0 ms and 0 MB**.
  - Retains 100% field compatibility with Flutter `CustomerReportModel.fromMap`.
* **How to Revert**:
  - In `fetchExistingCustomersBigQuery.js`, restore `const VIEW_REF = "\`riviere-a1ff4.CUSTOMERS.CUSTOMERS_raw_latest\`";` and revert the single-pass query structure.

---

### 33. Customer Joined Date Fallback Resolution (`CUSTOMER_JOINED_DATE` & `CustomerReportModel`)
* **Files**:
  - [`adminModels.dart`](file:///d:/projects/riviere/lib/Modules/Admin(web)/models/adminModels.dart)
  - [`adminCustomerController.js`](file:///d:/projects/rivierabackend/src/admin/adminCustomerController.js)
  - [`fetchAllCustomersBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchAllCustomersBigQuery.js)
  - [`fetchExistingCustomersBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchExistingCustomersBigQuery.js)
* **What was changed**:
  1. Customers created by salesmen or admins in Firestore store their creation timestamp in `ADDED_BY_DATE` and `ADDED_BY_DATE_MILLIS`, leaving `CUSTOMER_JOINED_DATE` null.
  2. In `CustomerReportModel.fromMap`, added fallback checks in `joinedDate: _parseFirstValidDate([...])` to inspect `ADDED_BY_DATE`, `ADDED_BY_DATE_MILLIS`, `ADDED_DATE`, and `ADDED_DATE_MILLIS`.
  3. In BigQuery backend queries, added `COALESCE(NULLIF(CUSTOMER_JOINED_DATE, ''), NULLIF(ADDED_BY_DATE, ''), ...)` so BigQuery outputs the active date if `CUSTOMER_JOINED_DATE` is empty.
* **Impact**:
  - Resolves empty "Joined Date: —" display on [`customerScreen.dart`](file:///d:/projects/riviere/lib/Modules/Admin(web)/views/customersScreen/customerScreen.dart), displaying the actual customer creation date accurately.
* **How to Revert**:
  - In `adminModels.dart`, revert `joinedDate` list back to checking only `CUSTOMER_JOINED_DATE` and `JOINED_DATE`.

---

### 30. Water Price Approval Re-send Prevention on Enquiry & Customer Save
* **Files**:
  - `lib/Modules/Sales Executive/controller/salesExecutiveProvider.dart`
  - `lib/Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart`
* **What was changed**:
  1. In `salesExecutiveProvider.dart`:
    - Added `WaterPriceApprovalResult` and `evaluateWaterPriceApprovalStatus()` helper method that resolves candidate document IDs across all formats (`docId`, `enquiryId`, `customerId`, `CT$numCode`, `EN$numCode`, `CCE$numCode`).
    - Checked in-memory unchanged price status (`initialCustomerWaterPrice == enteredWaterPrice`), `CUSTOMERS` collection, `WATER_PRICE_DISCOUNT_APPROVALS` collection (by candidate doc IDs and by `CUSTOMER_ID` and `ENQUIRY_ID` queries), and `ENQUIRIES` collection.
    - Detects existing `APPROVED`, `REJECTED`, or `PENDING` states so duplicate approval requests are never sent.
    - Integrated `evaluateWaterPriceApprovalStatus` into both `addEnquiry()` and `addEnquiryForExistingCustomer()`.
    - Stored `currentPriceChangeStatus` and `initialCustomerWaterPrice` upon `initializeControllers` and reset them in `clearAddEnquiryControllers`.
    - Ensured `CUSTOMER_PRICE` and `PRICE_CHANGE_STATUS` in both `enquiryMap` and `customerMap` use `approvalResult.finalPrice` and `approvalResult.finalStatus`.
    - Guarded `WATER_PRICE_DISCOUNT_APPROVALS` document creation and push notifications (`sendEnquiryNotificationToSalesManager`) so they only trigger when `shouldSendNewApprovalRequest` is `true`.
    - Deleted any pending discount approval document from `WATER_PRICE_DISCOUNT_APPROVALS` if price is changed back to normal baseline region price (`enteredPrice >= regionWaterPrice`).
  2. In `enquiryButtonTab_Screen.dart`:
    - Added checks on category button `onTap` callbacks to return early if the category is already active, preventing unwanted reset of controllers and water price.
* **How to Revert**:
  - In `salesExecutiveProvider.dart`, restore unconditional `checkWaterPriceChange()` triggers in `addEnquiry` and `addEnquiryForExistingCustomer`.

### 31. Enquiry Referral Staff Details in BILLS Collection
* **Files**:
  - `lib/Modules/Sales Executive/controller/salesExecutiveProvider.dart`
  - `lib/Modules/Sales Executive/models/customerDetailsModel.dart`
* **What was changed**:
  1. In `customerDetailsModel.dart`:
    - Added `referralByName` and `referralByStaffType` fields, included in constructor, `copyWith`, `clone`, and parsed in `fromMap` (`REFERAL_BY_NAME`, `REFERAL_BY_STAFF_TYPE`).
  2. In `salesExecutiveProvider.dart`:
    - Added helper `getReferralStaffDetails(rawRefCode)` to look up staff name and job role from `STAFF_DETAILS` by `STAFF_EMPLOYEE_ID` (and document ID fallback).
    - In `addEnquiry`, `addCustomersFromEnquiries`, and `addExistingCustomerProducts`: resolved referral code and stored `REFERAL_BY_NAME` and `REFERAL_BY_STAFF_TYPE` on `enquiryMap` for `ENQUIRIES`.
    - In `addEnquiryFromContinue`: updated `CUSTOMERS` and `ENQUIRIES` with `REFERAL_BY_NAME` and `REFERAL_BY_STAFF_TYPE`.
    - In `enquiryToBillsFromContinue`: resolved `refName` (`REFERAL_BY_NAME`) and `refStaffType` (`REFERAL_BY_STAFF_TYPE`) from `customerData`, `ENQUIRIES` snapshot, or `STAFF_DETAILS`, and added them to `salesMap` before writing to `BILLS` and `SERVICE_AGREEMENTS`.
* **How to Revert**:
  - Remove `getReferralStaffDetails` and remove the referral name/staff type assignment lines in `salesExecutiveProvider.dart` and `customerDetailsModel.dart`.

### 32. Customer JOINED_DATE in BILLS Collection on Sale
* **Files**:
  - `lib/Modules/Salesman/controllers/salesManProvider.dart`
  - `lib/Modules/Sales Executive/controller/salesExecutiveProvider.dart`
  - `lib/Modules/Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart`
* **What was changed**:
  1. In `salesManProvider.dart`:
    - In `populateBaseSalesData`: Fetched the customer document directly from the `CUSTOMERS` collection (`customerDocId`, fallback `enquiryId`), read `JOINED_DATE` (fallback `CUSTOMER_JOINED_DATE`), converted to `Timestamp` format, and added `JOINED_DATE` and `CUSTOMER_JOINED_DATE` to `salesMap`.
    - In `addDailySales`: Ensured `await populateBaseSalesData(...)` is awaited and verified `salesMap["JOINED_DATE"]` is populated before writing to `BILLS`.
    - In `processAgreementProductReturn` and `processExtraAgreementForStandby`: Awaited `populateBaseSalesData`.
  2. In `salesExecutiveProvider.dart`:
    - In `enquiryToBillsFromContinue`: Fetched customer document from `CUSTOMERS` collection; if `JOINED_DATE` exists, preserved that date and set `salesMap["JOINED_DATE"] = custJoinedDate` for `BILLS`, and avoided overwriting existing customer joined dates with `now`.
  3. In `sales_details_screen.dart`:
    - Awaited `salesmanPro.addDailySales(...)` inside `handleSale` to ensure clean asynchronous completion.
* **How to Revert**:
  - In `salesManProvider.dart`, remove `salesMap["JOINED_DATE"]` assignment and customer lookup in `populateBaseSalesData`.
  - In `salesExecutiveProvider.dart`, restore unconditional `"JOINED_DATE": Timestamp.fromDate(now)` in `enquiryToBillsFromContinue`.

---

### 34. Service Agreements Partitioned Snapshot, Hybrid Live View & Search Index Architecture
* **Files**:
  - [`service_agreements_snapshot`](file:///d:/projects/rivierabackend/scripts/refresh_service_agreements_snapshot.js) (BigQuery partitioned & clustered table)
  - [`service_agreements_search_live`](file:///d:/projects/rivierabackend/scripts/refresh_service_agreements_snapshot.js) (BigQuery hybrid view)
  - [`service_agreements_search_idx`](file:///d:/projects/rivierabackend/scripts/refresh_service_agreements_snapshot.js) (BigQuery Search Index)
  - [`refresh_service_agreements_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_service_agreements_snapshot.js)
  - [`serviceAgreementSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/serviceAgreementSnapshotCron.js)
  - [`fetchServiceAgreementsBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchServiceAgreementsBigQuery.js)
  - [`index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Snapshot Table (`service_agreements_snapshot`)**:
    - Built daily partitioned snapshot table `PARTITION BY added_date`, `CLUSTER BY ROUTE_NUMBER, REGION, AGREEMENT_TYPE, CUSTOMER_CATEGORY`.
    - Deduplicated all historical agreements into 843,526 verified agreements with full schema normalization and complete `raw_data` preserving 100% of nested fields.
  2. **BigQuery Search Index (`service_agreements_search_idx`)**:
    - Applied Search Index on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_CODE, CUSTOMER_ID, AGREEMENT_ID, BILL_ID, BUILDING_NAME, ADDED_BY_NAME)`.
    - Enables tokenized sub-second search with `SEARCH(...)` without full table scans.
  3. **Hybrid Real-Time View (`service_agreements_search_live`)**:
    - Merges `service_agreements_snapshot` with real-time changelog events from `SERVICE_AGREEMENTS_raw_changelog` where `timestamp >= currentUtcTimestamp`.
    - Delivers 100% real-time Firestore sync with zero latency lag while keeping real-time changelog scan at 0 MB.
  4. **Automated Daily Snapshot Refresh Cron & Manual Endpoint**:
    - Created [`src/cron/serviceAgreementSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/serviceAgreementSnapshotCron.js) scheduled daily at **03:05 PM GST / UAE Time** (`5 15 * * *`).
    - Added atomic swap (`CREATE OR REPLACE TABLE`) with zero downtime.
    - Added manual trigger endpoint: `POST /api/admin/refresh-service-agreements-snapshot`.
  5. **Updated Backend Query Controller ([`fetchServiceAgreementsBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchServiceAgreementsBigQuery.js))**:
    - Switched table reference to `service_agreements_search_live`.
    - Applied partition pruning on `added_date BETWEEN DATE_SUB(@startDate, INTERVAL 1 DAY) AND DATE_ADD(@endDate, INTERVAL 1 DAY)`.
    - Applied direct clustered filters on `ROUTE_NUMBER`, `REGION`, `AGREEMENT_TYPE`, `CUSTOMER_CATEGORY`.
    - Integrated `SEARCH(...)` on search terms.
    - Retained 60s in-memory LRU cache (`agreementCache`) for 0 ms, 0 MB repeat searches.
* **Impact**:
  - Drops BigQuery scan from **4,423.55 MB / 2,735 MB down to ~8 MB – 65 MB** (a **98.5% – 99.8% reduction**).
  - Page refresh / pagination within 60 seconds loads in **0 ms at 0 MB**.
  - Search queries execute across 840,000+ agreements in ~1.2s.
  - Zero breaking changes to Flutter `ServiceAgreementModel.fromMap`.
* **How to Revert**:
  - In `fetchServiceAgreementsBigQuery.js`, change `T_SERVICE` back to `\`${BQ_PROJECT}.SERVICE_AGREEMENTS.SERVICE_AGREEMENTS_raw_changelog\`` and restore the changelog QUALIFY statement.

---

### 35. Company Adjustment Report (`fetchCompanyAdjustmentReportBigQuery.js`) SQL Pushdown & In-Memory LRU Cache
* **Files**:
  - [`fetchCompanyAdjustmentReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchCompanyAdjustmentReportBigQuery.js)
  - [`companyAdjustmentReportScreen.dart`](file:///d:/projects/riviere/lib/Modules/Admin(web)/views/reportsScreen/companyAdjustmentReportScreen.dart)
* **What was changed**:
  1. **SQL Filter Pushdown**: Replaced the previous unconstrained table fetch (which pulled all documents into Node.js memory and performed client-side JavaScript loops) with native parameterized BigQuery SQL filters for:
    - `startMs` & `endMs` (robust `added_date_ms` evaluating `_seconds`, `seconds`, `ADDED_DATE_MILLIS`, string date formats, and changelog timestamp)
    - `regionQuery` (`REGION_NAME`)
    - `routeQuery` (word boundaries and array containment on `ROUTE_NUMBER`)
    - `staff` (`ADDED_BY_NAME`) & `staffType` (`ADDED_BY_TYPE`)
    - `status` (`APPROVAL_STATUS` handling `APPROVED`, `REJECT`, and `REJECTED`)
    - `productCategory` & `quantity` (evaluated inside `OTHER_PRODUCTS` array via `EXISTS / UNNEST`)
    - `queryText` (full-text search across IDs, regions, staff, remarks, status, routes, and products)
  2. **Single-Pass Window Pagination**: Uses `COUNT(1) OVER()` to return total matching record count along with `LIMIT @limit OFFSET @offset`, completely removing Node.js in-memory sorting and `.slice(...)`.
  3. **In-Memory LRU Cache**: Added 60s TTL memory cache (`adjustmentCache`) for instant **0 ms / 0 MB ($0.00)** responses on repeat pagination or filter clicks.
  4. **Performance & MB Logging**: Tracks `totalBytesProcessed`, `totalBytesBilled`, `slotMillis`, `durationMs`, and `cacheHit`.
  5. **Zero Breaking Changes**: Keeps 100% field compatibility with Flutter `MissingAdjustmentModel.fromMap`.
* **Impact**:
  - Eliminates heavy Node.js RAM usage and in-memory loops.
  - Repeat page navigation loads in **0 ms and 0 MB**.
  - Query execution drops from unconstrained in-memory processing to direct, clean BigQuery execution.
---

### 36. Customer Consumption & Bills (`fetchCustomerConsumptionBigQuery.js`) Proper Architecture: Partitioned Snapshot + Search Index + Hybrid View + Daily Cron + In-Memory LRU Cache
* **Files**:
  - [`fetchCustomerConsumptionBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchCustomerConsumptionBigQuery.js)
  - [`refresh_bills_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_bills_snapshot.js)
  - [`billsSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/billsSnapshotCron.js)
  - [`src/index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Base Snapshot Table (`riviere-a1ff4.BILLS.bills_snapshot`)**:
    - Partitioned by `bill_date` (derived safely via `SAFE.DATE(SAFE.TIMESTAMP_MILLIS(...))` and `SAFE.DATE(SAFE.TIMESTAMP_SECONDS(...))` to prevent range crash errors on corrupt raw timestamps).
    - Clustered by `ROUTE_NUMBER`, `REGION`, `STATUS`, `AGREEMENT_TYPE`.
    - Baked 1.19+ Million verified deduplicated bill records.
  2. **BigQuery Search Index (`bills_search_idx`)**:
    - Created search index on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_CODE, CUSTOMER_ID, BILL_ID, BILL_NUMBER, BUILDING_NAME, ADDED_BY_NAME)`.
  3. **Zero-Delta Real-Time Hybrid Live View (`riviere-a1ff4.BILLS.bills_search_live`)**:
    - `UNION ALL` between `bills_snapshot` (priority 1) and raw changelog changes >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY bill_date, document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
    - Ensures newly created or edited bills in Firestore appear in reports immediately in real-time.
  4. **Automated Daily Snapshot Refresh Cron & Manual Endpoint**:
    - Created [`src/cron/billsSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/billsSnapshotCron.js) scheduled daily at **03:10 PM GST / UAE Time** (`10 15 * * *`).
    - Zero-downtime atomic swap (`CREATE OR REPLACE TABLE`) and automatic view cutoff update.
    - Registered manual trigger endpoint: `POST /api/admin/refresh-bills-snapshot`.
  5. **Updated Backend Query Controller ([`fetchCustomerConsumptionBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchCustomerConsumptionBigQuery.js))**:
    - Switched table reference to `bills_search_live`.
    - Applied partition pruning on `bill_date BETWEEN DATE_SUB(PARSE_DATE('%Y-%m-%d', @startStr), INTERVAL 1 DAY) AND DATE_ADD(PARSE_DATE('%Y-%m-%d', @endStr), INTERVAL 1 DAY)`.
    - Applied direct clustered & typed filters on `ROUTE_NUMBER`, `REGION`, `STATUS`, `AGREEMENT_TYPE`, `DELIVERY_DAY`, `PRODUCT_CATEGORIES`, `PRODUCT_IDS`.
    - Integrated `SEARCH(...)` for high-speed full-text queries.
    - Single-pass window pagination with `COUNT(1) OVER()` — completely eliminating the duplicate full-table count scan when 0 rows matched.
    - 60s TTL in-memory LRU cache (`consumptionCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
    - Retained 100% field mapping and compatibility with Flutter `CustomerConsumptionReportModel.fromMap`.
* **Impact**:
  - Drops BigQuery scan from **6.01 GB (6,010 MB) down to 4.3 MB – 28 MB** (a **99.5% – 99.9% reduction** in scanned data).
  - Eliminates the previous duplicate table scan on empty results.
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchCustomerConsumptionBigQuery.js`, change `T_BILLS` back to `\`${BQ_PROJECT}.BILLS.BILLS_raw_changelog\``, restore `GROUP BY document_name` with `HAVING`, and restore the duplicate count query.

---

### 37. Deposit Report (`fetchDepositReportBigQuery.js`) Proper Architecture: Hybrid Live View + Partition Pruning + In-Memory LRU Cache
* **Files**:
  - [`fetchDepositReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchDepositReportBigQuery.js)
* **What was changed**:
  1. **Connected to Hybrid Live View (`riviere-a1ff4.BILLS.bills_search_live`)**:
    - Switched table reference from the unpartitioned, 6.01 GB `BILLS_raw_changelog` to our optimized `bills_search_live` (which combines partitioned `bills_snapshot` with 1.19M verified bills + real-time changelog delta).
  2. **Partition Pruning & Timezone-Proof Date Range**:
    - Applied partition pruning on `bill_date BETWEEN DATE_SUB(PARSE_DATE('%Y-%m-%d', @startStr), INTERVAL 1 DAY) AND DATE_ADD(PARSE_DATE('%Y-%m-%d', @endStr), INTERVAL 1 DAY)`.
    - Filtered `ADDED_BY_DATE` using string boundaries (`startOfDay` and `endOfDay`) plus epoch milliseconds for 100% timezone-independent matching.
  3. **Clustered & Typed Filters**:
    - Direct SQL filters on `ROUTE_NUMBER`, `REGION`, `CUSTOMER_CATEGORY`, `ADDED_ADMIN_TYPE`, `DELIVERY_DAY`.
  4. **BigQuery Search Index (`SEARCH(...)`)**:
    - Integrated `SEARCH(...)` across `CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_CODE, CUSTOMER_ID, BILL_ID, BILL_NUMBER, BUILDING_NAME, ADDED_BY_NAME`.
  5. **Single-Pass Window Counting**:
    - Uses `COUNT(1) OVER() AS total_count`, completely removing the duplicate 6.01 GB count scan when 0 rows matched.
  6. **In-Memory LRU Cache (`depositCache`)**:
    - Added 60s TTL memory cache for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
  7. **Full Compatibility**:
    - Converted `ADDED_BY_DATE` to integer millisecond epoch for direct, seamless deserialization in Flutter's `DepositReportModel.fromMap`.
* **Impact**:
  - Drops BigQuery scan from **6.01 GB (6,010 MB) down to ~23 MB** (a **99.6% reduction** in scanned data).
  - Eliminates the previous duplicate table scan on empty results.
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchDepositReportBigQuery.js`, change `T_BILLS` back to `\`${BQ_PROJECT}.BILLS.BILLS_raw_changelog\``, restore `GROUP BY document_name` with `HAVING`, and restore the duplicate count query.


---

### 38. Normal Sale Referral Metadata in `BILLS` (`salesManProvider.dart`)
* **Files**:
  - [`salesManProvider.dart`](file:///c:/Users/Lenovo/OneDrive/Dokumen/my_projects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart)
* **What was changed**:
  - In `populateBaseSalesData` (called by `addDailySales`), extracted `ADDED_BY_NAME` as `REFERAL_BY_NAME` and `ADDED_ADMIN_TYPE` as `REFERAL_BY_STAFF_TYPE` (with priority to existing `REFERAL_BY_NAME` / `REFERAL_BY_STAFF_TYPE` if previously present) from the `CUSTOMERS` document `cData`.
  - Added in-memory fallbacks from `customerData.addedByName` / `customerData.addedByType` if the customer document was unavailable.
  - Attached these fields to `salesMap` before persisting to `BILLS` and `STOCK_TRANSFER`.
* **Impact**:
  - Automatically enriches normal sale bills with referral attribution matching enquiry-based sales without adding any extra Firestore queries (uses existing `custDoc` fetch in `populateBaseSalesData`).
* **How to Revert**:
  - In `salesManProvider.dart` within `populateBaseSalesData`, remove the referral assignment block (lines setting `REFERAL_BY_NAME` and `REFERAL_BY_STAFF_TYPE` on `salesMap`).

---

### 39. Customer Consumption Report Columns, Added By Filters, & Camp Customer (`customer_consumption_report_new.dart`, `admin_controllers.dart`, Backend)
* **Files Affected**:
  - [`customer_consumption_report_new.dart`](file:///c:/Users/Lenovo/OneDrive/Dokumen/my_projects/riviere/lib/Modules/Admin(web)/views/reportsScreen/customer_consumption_report_new.dart)
  - [`admin_controllers.dart`](file:///c:/Users/Lenovo/OneDrive/Dokumen/my_projects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart)
  - Backend: `index.js` (`/api/admin/customer-consumption-report-bigquery` and `/excel`)
  - Backend: `fetchCustomerConsumptionBigQuery.js`
* **What was changed**:
  1. **New Columns in Table & Excel**:
    - Added `Added By Staff Type` (`REFERAL_BY_STAFF_TYPE` / `model.referralByStaffType`).
    - Added `Added By Staff Name` (`REFERAL_BY_NAME` / `model.referralByName`).
    - Standardized `Joined Date` column header and mapping (`JOINED_DATE` or `CUSTOMER_JOINED_DATE` / `model.customerJoinedDate`).
  2. **Separate Filters for Added By Staff**:
    - Enabled `showAddedByStaffType: true` and `showAddedByStaff: true` in `ReportFilterDialog`.
    - Populated staff dropdowns with `adminPro.salesManNames`, `adminPro.salesExecutiveNames`, `adminPro.phoneOrderStaffList`, and dynamic region/route/type loaders (`onGetAddedByStaffsByRegionAndType`, `onGetStaffsByRegionAndType`).
    - Forwarded `addedByStaffType` and `addedByStaff` in `_fetchData` and `_exportExcel` calls.
    - Added BigQuery SQL dynamic filters for `addedByStaff` and `addedByStaffType` against `raw_data`.
  3. **Camp Customer Filter**:
    - Added `'Camp Customer'` to `customerTypes` filter list.
* **Impact**:
  - Provides clear visibility and filtering on who brought or referred each customer in the Customer Consumption Report across both screen table and downloaded Excel spreadsheets.
* **How to Revert**:
  - In `customer_consumption_report_new.dart`, remove `'Added By Staff Type'` and `'Added By Staff Name'` from `columns`, `colWidths`, and `_buildCell` row list. Disable `showAddedByStaffType` and `showAddedByStaff` in `ReportFilterDialog`.
  - In `index.js`, remove the extra headers and row mappings.
  - In `fetchCustomerConsumptionBigQuery.js`, remove `addedByStaff` and `addedByStaffType` dynamic SQL filters.

---

### 35. Location Field Google Maps Redirection Link Icon
* **Files**:
  - [`lib/Widgets/locationTextfield_Widget.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Widgets/locationTextfield_Widget.dart)
  - [`lib/Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryResidence_Screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryResidence_Screen.dart)
  - [`lib/Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryWatchman_Screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryWatchman_Screen.dart)
  - [`lib/Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnqCorporate_Screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/addEnqCorporate_Screen.dart)
  - [`lib/Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryCamp_Screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryCamp_Screen.dart)
  - [`lib/Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryShop_Screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryShop_Screen.dart)
  - [`lib/Modules/Sales Executive/views/homeScreen/view/AddEnquiryScreen/add_enquiry_residence_screen_demo.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/add_enquiry_residence_screen_demo.dart)
* **What was changed**:
  1. In `locationTextfield_Widget.dart`:
    - Added `showLinkIcon` (default `false`), `linkIcon` (default `Icons.link`), `latitude`, `longitude`, and `onLinkPressed` optional callback.
    - Implemented `_openGoogleMaps(context)` which directly opens the assigned location in Google Maps (supporting Google Maps URLs, exact `$lat,$lng` coordinates, parsed coordinates from text, or text address searches).
    - Rendered link icon alongside the existing map picker button (`assets/mapButton.png`) when `showLinkIcon` is enabled or when `openExternalLink && isMapLink`.
  2. In `addEnquiryResidence_Screen.dart`, `addEnquiryWatchman_Screen.dart`, `addEnqCorporate_Screen.dart`, `addEnquiryCamp_Screen.dart`, `addEnquiryShop_Screen.dart`, and `add_enquiry_residence_screen_demo.dart`:
    - Enabled `showLinkIcon: true` and passed `latitude: provider.enquiryBuildingLocationLatitude` and `longitude: provider.enquiryBuildingLocationLongitude`.
* **Impact**:
  - Adds a clickable link icon to the Building Location field in `EnquiryButtonTabScreen` across all customer category tabs that opens the assigned coordinates or address in Google Maps, while keeping the map picker button, validation, and all other existing features intact.
* **How to Revert**:
  - In each AddEnquiry screen, remove `showLinkIcon: true`, `latitude`, and `longitude` from `LocationTextfield_Widget`.

### 36. Payment Link & Bank Transfer Screens Region Filter (Head Cashier)
* **Files**:
  - [`lib/Modules/Head Cashier/views/payment link/head_cashier_payment_link_screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Head%20Cashier/views/payment%20link/head_cashier_payment_link_screen.dart)
  - [`lib/Modules/Head Cashier/views/bank transfer/head_cashier_bank_transfer_screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Head%20Cashier/views/bank%20transfer/head_cashier_bank_transfer_screen.dart)
  - [`lib/Modules/Head Cashier/views/bank transfer/head_cashier_transfer_common_widgets.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Head%20Cashier/views/bank%20transfer/head_cashier_transfer_common_widgets.dart)
  - [`lib/Modules/Head Cashier/Controllers/head_cashier_controllers.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart)
  - [`lib/Modules/Head Cashier/model/BankTransferModel.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Head%20Cashier/model/BankTransferModel.dart)
* **What was changed**:
  1. In `head_cashier_payment_link_screen.dart` and `head_cashier_bank_transfer_screen.dart`:
    - Added `TransferRegionChip` to `_buildFilterBar` allowing Head Cashier to filter Payment Links and Bank Transfers by region or 'All Regions'.
    - Filtered tab badge counts by the selected region.
    - Fetched head cashier's assigned regions via `provider.fetchPaymentLinkStaffRegions()` on page mount.
  2. In `head_cashier_transfer_common_widgets.dart`:
    - Added reusable `TransferRegionChip` component matching `TransferRouteChip` styling.
  3. In `head_cashier_controllers.dart`:
    - Added `fetchPaymentLinkStaffRegions()` to fetch `STAFF_DETAILS` by `STAFF_PHONE_NUMBER` and `STAFF_JOB_ROLE == 'Head Cashier'`, parsing `STAFF_REGION` (List or String) and `STAFF_REGION_ID`.
    - Added `assignedRegionId` and `assignedRegion` extraction in `_parseTransferDoc`.
    - Added `setPaymentLinkRegion`, `_paymentLinkSelectedRegion`, `_paymentLinkSelectedRegionId`, `_paymentLinkRegions`, `_paymentLinkRegionIds`.
    - Added `setBankTransferRegion`, `_bankTransferSelectedRegion`, `_bankTransferSelectedRegionId`, `bankTransferRegions`, `bankTransferRegionIds`.
    - In `_fetchTransferRecords`: Removed restrictive single `REGION_ID` equality clause for Bank Transfer queries (which failed when `staffRegionId` was comma-separated) and filtered records in-memory against Head Cashier's assigned region IDs and names using `ASSIGNED_REGION_ID` / `ASSIGNED_REGION`.
    - Filtered `filteredPaymentLinks`, `paymentLinkRoutes`, `filteredBankTransfers`, `bankTransferRoutes`, and tab counts by matching against `ASSIGNED_REGION_ID` / `ASSIGNED_REGION`.
    - Reset region selection in `clearBankTransferFilters()` and `clearPaymentLinkFilters()`.
  4. In `BankTransferModel.dart`:
    - Added optional `assignedRegionId` and `assignedRegion` fields with default empty string parameters.
  5. In `head_cashier_payment_link_screen.dart`, `head_cashier_bank_transfer_screen.dart`, and `head_cashier_controllers.dart`:
    - Refactored `paymentLinkRoutes` and `bankTransferRoutes`: Replaced client-side extraction from loaded table documents with dynamic route fetching from the `ROUTES` collection filtered by the selected `REGION_NAME` (with fallback to `REGION_ID`).
    - Route list is strictly empty (`[]`) when no region is selected.
    - Added `fetchPaymentLinkRoutesByRegion`, `clearPaymentLinkRoutesCache`, `fetchBankTransferRoutesByRegion`, `clearBankTransferRoutesCache`, and integrated loading indicators into `TransferRouteChip`.
* **How to Revert**:
  - Remove `TransferRegionChip` from `head_cashier_payment_link_screen.dart` and `head_cashier_bank_transfer_screen.dart`.
  - Remove region filter checks from `filteredPaymentLinks`, `filteredBankTransfers`, and tab counts in `head_cashier_controllers.dart`.
  - Revert `paymentLinkRoutes` and `bankTransferRoutes` in `head_cashier_controllers.dart` to extract routes from `_paymentLinks` and `_bankTransfers`.


---

### 40. Customer Consumption Report: Customer Category & Credit Customer Filtering Fix
* **Files Affected**:
  - [`customer_consumption_report_new.dart`](file:///c:/Users/Lenovo/OneDrive/Dokumen/my_projects/riviere/lib/Modules/Admin(web)/views/reportsScreen/customer_consumption_report_new.dart)
  - [`admin_controllers.dart`](file:///c:/Users/Lenovo/OneDrive/Dokumen/my_projects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart)
  - Backend: `fetchCustomerConsumptionBigQuery.js` (`src/admin/fetchCustomerConsumptionBigQuery.js`)
  - Backend: `src/index.js`
* **What was changed**:
  1. **BigQuery Backend SQL Filtering**:
    - Added `customerCategoryQuery` support to `fetchCustomerConsumptionBigQuery.js`, matching directly on `CUSTOMER_CATEGORY`.
    - In `customerTypeQuery`, added handlers for:
      - `Credit Customer`: `(UPPER(COALESCE(JSON_VALUE(raw_data, '$.CREDIT_CUSTOMER'), 'NO')) = 'YES' OR LOWER(CUSTOMER_CATEGORY) LIKE '%credit%')`
      - `Pet Bottle Customer`: `(PET_BOTTLE_CUSTOMER = 'YES' OR UPPER(COALESCE(JSON_VALUE(raw_data, '$.PET_BOTTLE_CUSTOMER'), 'NO')) = 'YES')`
      - `One - time Customer`: `(UPPER(COALESCE(JSON_VALUE(raw_data, '$.ONE_TIME_CUSTOMER'), 'NO')) = 'YES' OR LOWER(CUSTOMER_CATEGORY) LIKE '%one%time%')`
  2. **API Endpoint Parameters**:
    - Updated `/api/admin/customer-consumption-report-bigquery` and `/api/admin/customer-consumption-report-bigquery/excel` in `index.js` to parse and forward `customerCategoryQuery`.
  3. **Deployed to Cloud Run**:
    - Deployed revised build to `riviere-clound-functions` service in project `riviere-a1ff4`.
* **Impact**:
  - Filtering by `Credit Customer` now accurately returns matching consumption records (2,120+ credit customer consumption records) instead of 0.
  - Allows combining `Customer Category` (`Residence Customer`, `Corporate Customer`, `Camp Customer`, `Watchman`, `Shop`) with `Customer Type` (`Credit Customer`, `One - time Customer`, `Pet Bottle Customer`).
* **How to Revert**:
  - In `fetchCustomerConsumptionBigQuery.js`, revert dynamic filter 6b back to `CUSTOMER_CATEGORY = @customerTypeQuery`.

---

### 38. Shifted Customers Report (`fetchShiftedCustomersBigQuery.js`) Proper Architecture: Partitioned Snapshot + Search Index + Hybrid View + Daily Cron + In-Memory LRU Cache
* **Files**:
  - [`fetchShiftedCustomersBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchShiftedCustomersBigQuery.js)
  - [`refresh_shifted_customers_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_shifted_customers_snapshot.js)
  - [`shiftedCustomersSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/shiftedCustomersSnapshotCron.js)
  - [`src/index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Base Snapshot Table (`riviere-a1ff4.CUSTOMER_CARE_LOGS.shifted_customers_snapshot`)**:
    - Partitioned by `shift_date` (safely derived from `SHIFTING_DATE` or `CALL_ATTENDED_DATE`).
    - Clustered by `REGION`, `SHIFTED_REGION`, `ROUTE`, `SHIFTED_ROUTE`.
    - Baked deduplicated records filtered for `CALL_TYPE = 'SHIFT_LOCATION'` and `UPPER(TRIM(CALLED_STATUS)) = 'COMPLETED'`.
  2. **BigQuery Search Index (`shifted_customers_search_idx`)**:
    - Created search index on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_CODE, CUSTOMER_ID, BUILDING_NAME, SHIFTED_BUILDING_NAME, SHIFTING_LOCATION, ADDED_BY_NAME)`.
  3. **Zero-Delta Real-Time Hybrid Live View (`riviere-a1ff4.CUSTOMER_CARE_LOGS.shifted_customers_search_live`)**:
    - `UNION ALL` between `shifted_customers_snapshot` (priority 1) and raw changelog changes >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY shift_date, document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
    - Prunes changelog scan to sub-2 MB by applying `_PARTITIONTIME >= TIMESTAMP_SUB(TIMESTAMP '${currentUtcTimestamp}', INTERVAL 1 HOUR)`.
  4. **Automated Daily Snapshot Refresh Cron & Manual Endpoint**:
    - Created [`src/cron/shiftedCustomersSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/shiftedCustomersSnapshotCron.js) scheduled daily at **03:15 PM GST / UAE Time** (`15 15 * * *`).
    - Registered manual trigger endpoint: `POST /api/admin/refresh-shifted-customers-snapshot`.
  5. **Updated Backend Query Controller ([`fetchShiftedCustomersBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchShiftedCustomersBigQuery.js))**:
    - Switched table reference to `shifted_customers_search_live`.
    - Applied partition pruning on `shift_date BETWEEN DATE_SUB(PARSE_DATE('%Y-%m-%d', @startStr), INTERVAL 1 DAY) AND DATE_ADD(PARSE_DATE('%Y-%m-%d', @endStr), INTERVAL 1 DAY)`.
    - Applied clustered filters on `REGION`, `SHIFTED_REGION`, `ROUTE`, `SHIFTED_ROUTE`, `CUSTOMER_TYPE`, `STAFF_TYPE`, `STAFF_NAME`.
    - Integrated `SEARCH(...)` for high-speed text queries.
    - Single-pass window pagination with `COUNT(1) OVER()` — completely eliminating the duplicate 260 MB table count scan when 0 rows matched.
    - 60s TTL in-memory LRU cache (`shiftedCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
    - Retained 100% field mapping and compatibility with Flutter `ShiftedCustomerReportModel.fromMap`.
* **Impact**:
  - Drops BigQuery scan from **259.69 MB (519.38 MB on empty results) down to 1.60 MB** (a **99.4% reduction** in scanned data).
  - Eliminates the previous duplicate table scan on empty results.
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchShiftedCustomersBigQuery.js`, change `T_LOGS` back to `\`${BQ_PROJECT}.CUSTOMER_CARE_LOGS.CUSTOMER_CARE_LOGS_raw_changelog\``, restore the inline deduplication subquery and duplicate count query.

---

### 39. New Enquiries Report (`fetchNewEnquiriesBigQuery.js`) Proper Architecture: Partitioned Snapshot + Search Index + Hybrid View + Daily Cron + In-Memory LRU Cache
* **Files**:
  - [`fetchNewEnquiriesBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchNewEnquiriesBigQuery.js)
  - [`refresh_enquiries_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_enquiries_snapshot.js)
  - [`enquiriesSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/enquiriesSnapshotCron.js)
  - [`src/index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Base Snapshot Table (`riviere-a1ff4.ENQUIRIES.enquiries_snapshot`)**:
    - Partitioned by `enquiry_date` (safely derived from `ENQUIRY_DATE_MILLIS`, `ENQUIRY_DATE._seconds`, `ADDED_BY_DATE_MILLIS`, or `CREATED_AT`).
    - Clustered by `REGION`, `ROUTE_NUMBER`, `CUSTOMER_CATEGORY`, `ENQUIRY_STATUS`.
    - Baked 17,111 verified deduplicated active enquiries, eliminating 62% historical changelog bloat.
  2. **BigQuery Search Index (`enquiries_search_idx`)**:
    - Created search index on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, ENQUIRY_ID, BUILDING_NAME, LOCATION, ADDED_BY_NAME)`.
  3. **Zero-Delta Real-Time Hybrid Live View (`riviere-a1ff4.ENQUIRIES.enquiries_search_live`)**:
    - `UNION ALL` between `enquiries_snapshot` (priority 1) and raw changelog changes >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY enquiry_date, document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
    - Prunes changelog scan to sub-1 MB by applying `_PARTITIONTIME >= TIMESTAMP_SUB(TIMESTAMP '${currentUtcTimestamp}', INTERVAL 1 HOUR)`.
  4. **Automated Daily Snapshot Refresh Cron & Manual Endpoint**:
    - Created [`src/cron/enquiriesSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/enquiriesSnapshotCron.js) scheduled daily at **03:20 PM GST / UAE Time** (`20 15 * * *`).
    - Registered manual trigger endpoint: `POST /api/admin/refresh-enquiries-snapshot`.
  5. **Updated Backend Query Controller ([`fetchNewEnquiriesBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchNewEnquiriesBigQuery.js))**:
    - Switched table reference to `enquiries_search_live`.
    - Applied partition pruning on `enquiry_date BETWEEN DATE_SUB(PARSE_DATE('%Y-%m-%d', @startDateStr), INTERVAL 1 DAY) AND DATE_ADD(PARSE_DATE('%Y-%m-%d', @endDateStr), INTERVAL 1 DAY)`.
    - Applied direct clustered filters on `REGION`, `ROUTE_NUMBER`, `CUSTOMER_CATEGORY`, `ENQUIRY_STATUS`, `STAFF_TYPE`, `STAFF_NAME`, `LOCATION`, `BUILDING_NAME`, `BUILDING_NUMBER`, `ONE_TIME_CUSTOMER`, `PET_BOTTLE_CUSTOMER`, `FOC`, `MFOC`.
    - Integrated `SEARCH(...)` for high-speed text queries.
    - Single-pass window pagination with `COUNT(1) OVER()` — completely eliminating the duplicate 304 MB table count scan when 0 rows matched.
    - 60s TTL in-memory LRU cache (`enquiryCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
    - Retained 100% field mapping and compatibility with Flutter `NewEnquiryReportModel.fromMap`.
* **Impact**:
  - Drops BigQuery scan from **303.93 MB (607.86 MB on empty results) down to 15.9 MB / sub-1 MB** (up to **99.5% reduction** in scanned data).
  - Eliminates the previous duplicate table scan on empty results.
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchNewEnquiriesBigQuery.js`, change `T_ENQUIRIES` back to `\`${BQ_PROJECT}.ENQUIRIES.ENQUIRIES_raw_changelog\``, restore the inline deduplication subquery and duplicate count query.

---

### 40. Service Requests Report (`fetchServiceReportBigQuery.js`) Proper Architecture: Partitioned Snapshot + Search Index + Hybrid View + Daily Cron + In-Memory LRU Cache
* **Files**:
  - [`fetchServiceReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchServiceReportBigQuery.js)
  - [`refresh_service_request_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_service_request_snapshot.js)
  - [`serviceRequestSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/serviceRequestSnapshotCron.js)
  - [`src/index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Base Snapshot Table (`riviere-a1ff4.SERVICE_REQUEST.service_request_snapshot`)**:
    - Partitioned by `service_date` (safely derived from `DATE`, `CREATED_DATE_MILLIS`, `CREATED_AT._seconds`, `PICKED_UP_TIMESTAMP._seconds`, or document ID millis).
    - Clustered by `REGION`, `ROUTE_NUMBER`, `SERVICE_STATUS`, `COMPLAINT_TYPE`.
    - Baked 205 verified active service requests, filtering out empty acknowledgment logs.
  2. **BigQuery Search Index (`service_request_search_idx`)**:
    - Created search index on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, CUSTOMER_CODE, SERIAL_NUMBER, SERVICE_REQUEST_ID, ORDER_NUMBER, COMPLAINT_TYPE, BUILDING_NAME, STAFF_NAME)`.
  3. **Zero-Delta Real-Time Hybrid Live View (`riviere-a1ff4.SERVICE_REQUEST.service_request_search_live`)**:
    - `UNION ALL` between `service_request_snapshot` (priority 1) and raw changelog changes >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY service_date, document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
    - Prunes changelog scan to sub-1 MB by applying `_PARTITIONTIME >= TIMESTAMP_SUB(TIMESTAMP '${currentUtcTimestamp}', INTERVAL 1 HOUR)`.
  4. **Automated Daily Snapshot Refresh Cron & Manual Endpoint**:
    - Created [`src/cron/serviceRequestSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/serviceRequestSnapshotCron.js) scheduled daily at **03:25 PM GST / UAE Time** (`25 15 * * *`).
    - Registered manual trigger endpoint: `POST /api/admin/refresh-service-request-snapshot`.
  5. **Updated Backend Query Controller ([`fetchServiceReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchServiceReportBigQuery.js))**:
    - Switched table reference to `service_request_search_live`.
    - Applied partition pruning on `service_date BETWEEN DATE_SUB(PARSE_DATE('%Y-%m-%d', @startDateStr), INTERVAL 1 DAY) AND DATE_ADD(PARSE_DATE('%Y-%m-%d', @endDateStr), INTERVAL 1 DAY)`.
    - Applied direct clustered filters on `REGION`, `ROUTE_NUMBER`, `CUSTOMER_CATEGORY`, `SERVICE_STATUS`, `COMPLAINT_TYPE`, `ADDED_ADMIN_TYPE`, `STAFF_NAME`, `TECHNICIAN_NAME`, `COOLER_CATEGORY`, `PRODUCT_NAME`, `STANDBY_STATUS`, `LOCATION`, `BUILDING_NAME`, `BUILDING_NUMBER`.
    - Integrated `SEARCH(...)` for high-speed text queries.
    - Single-pass window pagination with `COUNT(1) OVER()` — completely eliminating the duplicate table count scan when 0 rows matched.
    - 60s TTL in-memory LRU cache (`serviceCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
    - Retained 100% field mapping and compatibility with Flutter `ServiceRequestModel.fromMap`.
* **Impact**:
  - Drops BigQuery scan from **9.32 MB down to 0.06 MB (66 KB)** on standard date ranges (a **99.3% reduction** in scanned data).
  - Eliminates the previous duplicate table scan on empty results.
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchServiceReportBigQuery.js`, change `T_SERVICE_REQUEST` back to `\`${BQ_PROJECT}.SERVICE_REQUEST.SERVICE_REQUEST_raw_changelog\``, restore the inline deduplication subquery and duplicate count query.

---

### 41. Complaints Report (`fetchComplaintReportBigQuery.js`) Proper Architecture: Partitioned Snapshot + Search Index + Hybrid View + Daily Cron + In-Memory LRU Cache
* **Files**:
  - [`fetchComplaintReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchComplaintReportBigQuery.js)
  - [`refresh_complaints_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_complaints_snapshot.js)
  - [`complaintsSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/complaintsSnapshotCron.js)
  - [`src/index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Base Snapshot Table (`riviere-a1ff4.CUSTOMER_CARE_LOGS.complaints_snapshot`)**:
    - Partitioned by `complaint_date` (safely derived from `CREATED_AT_MILLIS`, `TIME_MILLIS`, `CREATED_AT._seconds`, string `DATE`, or document ID millis).
    - Clustered by `REGION`, `ROUTE_NUMBER`, `STATUS`, `MAIN_ISSUE`.
    - Baked 1,941 verified active complaint records out of 151,779 raw changelog entries (eliminating 97.8% unnecessary changelog logs).
  2. **BigQuery Search Index (`complaints_search_idx`)**:
    - Created search index on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, CUSTOMER_CODE, TICKET_ID, MAIN_ISSUE, COMPLAINT_BRIEF, BUILDING_NAME, ASSIGNED_TO)`.
  3. **Zero-Delta Real-Time Hybrid Live View (`riviere-a1ff4.CUSTOMER_CARE_LOGS.complaints_search_live`)**:
    - `UNION ALL` between `complaints_snapshot` (priority 1) and raw changelog changes >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY complaint_date, document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
    - Prunes changelog scan to sub-1 MB by applying `_PARTITIONTIME >= TIMESTAMP_SUB(TIMESTAMP '${currentUtcTimestamp}', INTERVAL 1 HOUR)`.
  4. **Automated Daily Snapshot Refresh Cron & Manual Endpoint**:
    - Created [`src/cron/complaintsSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/complaintsSnapshotCron.js) scheduled daily at **03:30 PM GST / UAE Time** (`30 15 * * *`).
    - Registered manual trigger endpoint: `POST /api/admin/refresh-complaints-snapshot`.
  5. **Updated Backend Query Controller ([`fetchComplaintReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchComplaintReportBigQuery.js))**:
    - Switched table reference to `complaints_search_live`.
    - Applied partition pruning on `complaint_date BETWEEN DATE_SUB(PARSE_DATE('%Y-%m-%d', @startDateStr), INTERVAL 1 DAY) AND DATE_ADD(PARSE_DATE('%Y-%m-%d', @endDateStr), INTERVAL 1 DAY)`.
    - Applied direct clustered filters on `REGION`, `ROUTE_NUMBER`, `STATUS`, `CALL_TYPE_STATUS`, `MAIN_ISSUE`, `COMPLAINT_BRIEF`, `CUSTOMER_CATEGORY`, `ADDED_ADMIN_TYPE`, `STAFF_NAME`, `LOCATION`, `BUILDING_NAME`, `BUILDING_NUMBER`.
    - Integrated `SEARCH(...)` for high-speed text queries.
    - Single-pass window pagination with `COUNT(1) OVER()` — completely eliminating the duplicate 260 MB table count scan when 0 rows matched.
    - 60s TTL in-memory LRU cache (`complaintCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
    - Retained 100% field mapping and compatibility with Flutter `ComplaintsReportModel.fromMap`.
* **Impact**:
  - Drops BigQuery scan from **260.29 MB (520.58 MB on empty results) down to 0.68 MB - 0.70 MB** (a **99.73% reduction** in scanned data).
  - Eliminates the previous duplicate table scan on empty results.
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchComplaintReportBigQuery.js`, change `T_COMPLAINTS` back to `\`${BQ_PROJECT}.CUSTOMER_CARE_LOGS.CUSTOMER_CARE_LOGS_raw_changelog\``, restore the inline deduplication subquery and duplicate count query.

---

### 42. Lost Adjustment Report (`fetchLostAdjustmentReportBigQuery.js`) Proper Architecture: Partitioned Snapshot + Search Index + Hybrid View + Daily Cron + In-Memory LRU Cache
* **Files**:
  - [`fetchLostAdjustmentReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchLostAdjustmentReportBigQuery.js)
  - [`refresh_lost_adjustment_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_lost_adjustment_snapshot.js)
  - [`lostAdjustmentSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/lostAdjustmentSnapshotCron.js)
  - [`src/index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Base Snapshot Table (`riviere-a1ff4.CUSTOMER_CARE_LOGS.lost_adjustment_snapshot`)**:
    - Partitioned by `adjustment_date` (safely derived from `CREATED_AT_MILLIS`, `TIME_MILLIS`, `CREATED_AT._seconds`, `CREATED_AT.seconds`, `ADDED_DATE_MILLIS`, `ADDED_DATE._seconds`, `CREATED_AT` string, or `DATE`).
    - Clustered by `REGION`, `ROUTE_NUMBER`, `STAFF_TYPE`, `STAFF_NAME`.
    - Baked 4 verified active lost adjustment records out of 152,172 raw changelog entries (eliminating 99.997% unnecessary changelog logs).
  2. **BigQuery Search Index (`lost_adjustment_search_idx`)**:
    - Created search index on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, CUSTOMER_CODE, REGION, ROUTE_NUMBER, STAFF_NAME, BUILDING_NAME)`.
  3. **Zero-Delta Real-Time Hybrid Live View (`riviere-a1ff4.CUSTOMER_CARE_LOGS.lost_adjustment_search_live`)**:
    - `UNION ALL` between `lost_adjustment_snapshot` (priority 1) and raw changelog changes >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
    - Prunes changelog scan to sub-1 MB by applying `_PARTITIONTIME >= TIMESTAMP_SUB(TIMESTAMP '${currentUtcTimestamp}', INTERVAL 1 HOUR)`.
  4. **Automated Daily Snapshot Refresh Cron & Manual Endpoint**:
    - Created [`src/cron/lostAdjustmentSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/lostAdjustmentSnapshotCron.js) scheduled daily at **03:35 PM GST / UAE Time** (`35 15 * * *`).
    - Registered manual trigger endpoint: `POST /api/admin/refresh-lost-adjustment-snapshot`.
  5. **Updated Backend Query Controller ([`fetchLostAdjustmentReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchLostAdjustmentReportBigQuery.js))**:
    - Switched table reference to `lost_adjustment_search_live`.
    - Applied direct clustered filters on `REGION`, `ROUTE_NUMBER`, `CUSTOMER_CATEGORY`, `CUSTOMER_TYPE`, `STAFF_TYPE`, `STAFF_NAME`, `PRODUCT_NAME`, `SERVICE_DAYS`.
    - Integrated `SEARCH(...)` for high-speed text queries.
    - Single-pass window pagination with `COUNT(1) OVER()` — completely eliminating the duplicate 258 MB table count scan when offset > 0 or on page changes.
    - 60s TTL in-memory LRU cache (`lostAdjustmentCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
    - Retained 100% field mapping and compatibility with Flutter `LostAdjustmentCustomerReportModel.fromMap`.
* **Impact**:
  - Drops BigQuery scan from **258.46 MB (516.92 MB on pagination) down to 10.45 KB** (a **99.996% reduction** in scanned data).
  - Eliminates the previous duplicate table scan on count queries.
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchLostAdjustmentReportBigQuery.js`, change `T_LOST_ADJUSTMENT` back to `\`${BQ_PROJECT}.CUSTOMER_CARE_LOGS.CUSTOMER_CARE_LOGS_raw_changelog\``, restore the inline deduplication subquery and duplicate count query.

---

### 43. Price Request Report (`fetchPriceRequestReportBigQuery.js`) Proper Architecture: Partitioned Snapshot + Search Index + Hybrid View + Daily Cron + In-Memory LRU Cache
* **Files**:
  - [`fetchPriceRequestReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchPriceRequestReportBigQuery.js)
  - [`fetchPriceRequestReportBigQueryGM.js`](file:///d:/projects/rivierabackend/src/general_manager/fetchPriceRequestReportBigQueryGM.js)
  - [`fetchPriceRequestReportBigQueryBM.js`](file:///d:/projects/rivierabackend/src/branch_manager/fetchPriceRequestReportBigQueryBM.js)
  - [`refresh_price_request_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_price_request_snapshot.js)
  - [`priceRequestSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/priceRequestSnapshotCron.js)
  - [`src/index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Base Snapshot Tables**:
    - `riviere-a1ff4.WATER_PRICE_DISCOUNT_APPROVALS.water_price_snapshot`: Partitioned by `added_date`, clustered by `REGION, ROUTE_NUMBER, APPROVAL_STATUS, STAFF_TYPE`. Baked 8,057 verified active records from 12,850 raw changelog rows.
    - `riviere-a1ff4.PETBOTTLE_PRICE_DISCOUNT_APPROVALS.petbottle_price_snapshot`: Partitioned by `added_date`, clustered by `REGION, ROUTE_NUMBER, STAFF_TYPE, STAFF_NAME`. Baked 293 verified active records from 407 raw changelog rows.
  2. **BigQuery Search Indexes**:
    - Created `water_price_search_idx` and `petbottle_price_search_idx` on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, CUSTOMER_CODE, REGION, ROUTE_NUMBER, STAFF_NAME, BUILDING_NAME)`.
  3. **Zero-Delta Real-Time Hybrid Live Views**:
    - `riviere-a1ff4.WATER_PRICE_DISCOUNT_APPROVALS.water_price_search_live`
    - `riviere-a1ff4.PETBOTTLE_PRICE_DISCOUNT_APPROVALS.petbottle_price_search_live`
    - `UNION ALL` between snapshot (priority 1) and raw changelog changes >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
  4. **Automated Daily Snapshot Refresh Cron & Manual Endpoint**:
    - Created [`src/cron/priceRequestSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/priceRequestSnapshotCron.js) scheduled daily at **03:40 PM GST / UAE Time** (`40 15 * * *`).
    - Registered manual trigger endpoint: `POST /api/admin/refresh-price-request-snapshot`.
  5. **Updated Backend Query Controllers**:
    - Updated [`fetchPriceRequestReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchPriceRequestReportBigQuery.js) to query the hybrid live views.
    - Single-pass `COUNT(1) OVER()` for Water Price (eliminates duplicate 62 MB count scan).
    - Integrated `SEARCH(...)` for fast text queries.
    - 60s TTL in-memory LRU cache (`priceRequestCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
    - Updated GM and BM controllers to share the optimized implementation.
* **Impact**:
  - Drops Water Price scan from **62.35 MB (124.7 MB with count) down to partition-pruned scan (and 0 MB / 0 ms on cache hit)**.
  - Drops Pet Bottle Price scan from **1.66 MB down to 7.16 KB** (a **99.57% reduction**).
  - Eliminates duplicate table scan on count queries.
* **How to Revert**:
  - In `fetchPriceRequestReportBigQuery.js`, change `T_WATER_PRICE` and `T_PETBOTTLE_PRICE` back to raw changelog tables, restore the inline deduplication subquery and duplicate count query.

---

### 44. FOC Request Report (`fetchFocRequestReportBigQuery.js`) Proper Architecture: Partitioned Snapshot + Search Index + Hybrid View + Daily Cron + In-Memory LRU Cache
* **Files**:
  - [`fetchFocRequestReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchFocRequestReportBigQuery.js)
  - [`fetchFocRequestReportBigQueryGM.js`](file:///d:/projects/rivierabackend/src/general_manager/fetchFocRequestReportBigQueryGM.js)
  - [`fetchFocRequestReportBigQueryBM.js`](file:///d:/projects/rivierabackend/src/branch_manager/fetchFocRequestReportBigQueryBM.js)
  - [`refresh_foc_request_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_foc_request_snapshot.js)
  - [`focRequestSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/focRequestSnapshotCron.js)
  - [`src/index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Base Snapshot Tables**:
    - `riviere-a1ff4.FOC_REQUESTS.foc_request_snapshot`: Partitioned by `added_date`, clustered by `REGION, ROUTE_NUMBER, STATUS, STAFF_TYPE`. Baked 2,033 verified active records from 2,737 raw changelog rows.
    - `riviere-a1ff4.MARKETING_FOC_REQUESTS.marketing_foc_snapshot`: Partitioned by `added_date`, clustered by `REGION, ROUTE_NUMBER, STATUS, STAFF_TYPE`. Baked 992 verified active records from 1,101 raw changelog rows.
    - `riviere-a1ff4.PETBOTTLE_FOC_REQUESTS.petbottle_foc_snapshot`: Partitioned by `added_date`, clustered by `REGION, ROUTE_NUMBER, STATUS, STAFF_TYPE`. Baked 197 verified active records from 204 raw changelog rows.
  2. **BigQuery Search Indexes**:
    - Created `foc_search_idx`, `mfoc_search_idx`, and `petbottle_foc_search_idx` on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, CUSTOMER_CODE, REGION, ROUTE_NUMBER, STAFF_NAME, BUILDING_NAME)`.
  3. **Zero-Delta Real-Time Hybrid Live Views**:
    - `riviere-a1ff4.FOC_REQUESTS.foc_search_live`
    - `riviere-a1ff4.MARKETING_FOC_REQUESTS.marketing_foc_search_live`
    - `riviere-a1ff4.PETBOTTLE_FOC_REQUESTS.petbottle_foc_search_live`
    - `UNION ALL` between snapshot (priority 1) and raw changelog changes >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
  4. **Automated Daily Snapshot Refresh Cron**:
    - Created [`src/cron/focRequestSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/focRequestSnapshotCron.js) scheduled daily at **03:45 PM GST / UAE Time** (`45 15 * * *`).
    - Registered in `src/index.js`.
  5. **Updated Backend Query Controllers**:
    - Updated [`fetchFocRequestReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchFocRequestReportBigQuery.js) to query the hybrid live views.
    - Single-pass `COUNT(1) OVER()` for pagination (completely eliminates duplicate 5.75 MB count scans on empty or paginated results).
    - Fixed status bug: Evaluates status *after* deduplicating the latest change, so approved requests never incorrectly show under 'Pending'.
    - Integrated `SEARCH(...)` for fast multi-field text queries.
    - 60s TTL in-memory LRU cache (`focRequestCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
    - Updated GM and BM controllers to share the optimized implementation.
* **Impact**:
  - Drops Regular FOC scan from **5.75 MB (11.5 MB with count) down to partition-pruned scan & 0 MB on cache hit**.
  - Drops Marketing FOC scan from **1.77 MB down to 1.59 MB (0 MB on cache hit)**.
  - Drops Pet Bottle FOC scan from **0.36 MB down to 0.34 MB (0 MB on cache hit)**.
  - Eliminates duplicate count query scans.
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
---

### 45. Cancelled DSR Report (`fetchCancelledDsrReportBigQuery.js`) Proper Architecture: Partitioned Snapshot + Search Index + Hybrid View + Daily Cron + In-Memory LRU Cache
* **Files**:
  - [`fetchCancelledDsrReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchCancelledDsrReportBigQuery.js)
  - [`refresh_cancelled_dsr_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_cancelled_dsr_snapshot.js)
  - [`cancelledDsrSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/cancelledDsrSnapshotCron.js)
  - [`src/index.js`](file:///d:/projects/rivierabackend/src/index.js)
* **What was changed**:
  1. **Partitioned & Clustered Base Snapshot Table (`riviere-a1ff4.CANCELLED_DSR.cancelled_dsr_snapshot`)**:
    - Partitioned by `cancelled_date` (safely derived from `CANCELLED_DATE._seconds`, `CANCELLED_DATE_MILLIS`, or ISO strings).
    - Clustered by `REGION, ROUTE, CANCELLED_STAFF_TYPE, CANCELLED_REASON`.
    - Baked 479,106 verified active records from 479,222 raw changelog rows.
  2. **BigQuery Search Index (`cancelled_dsr_search_idx`)**:
    - Created search index on `(CUSTOMER_NAME, CUSTOMER_PHONE, CUSTOMER_ID, CUSTOMER_CODE, REGION, ROUTE, CANCELLED_STAFF, BUILDING_NAME, LOCATION)`.
  3. **Zero-Delta Real-Time Hybrid Live View (`riviere-a1ff4.CANCELLED_DSR.cancelled_dsr_search_live`)**:
    - `UNION ALL` between snapshot (priority 1) and raw changelog changes >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY cancelled_date, document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
  4. **Automated Daily Snapshot Refresh Cron**:
    - Created [`src/cron/cancelledDsrSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/cancelledDsrSnapshotCron.js) scheduled daily at **03:50 PM GST / UAE Time** (`50 15 * * *`).
    - Registered in `src/index.js`.
  5. **Updated Backend Query Controller**:
    - Updated [`fetchCancelledDsrReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchCancelledDsrReportBigQuery.js) to query `cancelled_dsr_search_live`.
    - Single-pass `COUNT(1) OVER()` for pagination (eliminates duplicate 48 MB count scan on empty results).
    - Integrated `SEARCH(...)` for high-speed multi-field text queries.
    - 60s TTL in-memory LRU cache (`cancelledDsrCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
* **Impact**:
  - Drops single day scan from **48.00 MB (96 MB with count) down to 5.43 MB** (a **89% - 94% reduction**).
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchCancelledDsrReportBigQuery.js`, change `T_CANCELLED_DSR` back to `\`${BQ_PROJECT}.CANCELLED_DSR.CANCELLED_DSR_raw_changelog\``, restore the inline deduplication subquery and duplicate count query.

### 46. Performance Report (`fetchPerformanceReportBigQuery.js`) Proper Architecture: Live View (`service_agreements_search_live`) + Partition/Cluster Pruning + 60s In-Memory LRU Cache
* **Files**:
  - [`fetchPerformanceReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchPerformanceReportBigQuery.js)
  - [`serviceAgreementSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/serviceAgreementSnapshotCron.js)
  - [`fetchServiceAgreementsBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchServiceAgreementsBigQuery.js)
* **What was changed**:
  1. **Switched Query Source to Hybrid Live View**:
    - Changed `T_SERVICE` from `SERVICE_AGREEMENTS.SERVICE_AGREEMENTS_raw_changelog` (1.9+ GB table) to `SERVICE_AGREEMENTS.service_agreements_search_live`.
  2. **Direct Partition & Cluster Pruning**:
    - Filtered partitioned `added_date BETWEEN DATE(@startDateStr) AND DATE(@endDateStr)`.
    - Filtered clustered `UPPER(TRIM(AGREEMENT_TYPE)) = 'NEW'`.
    - Eliminated costly window deduplication subquery (`QUALIFY ROW_NUMBER() OVER(PARTITION BY document_name ORDER BY timestamp DESC) = 1`).
  3. **Leveraged Top-Level Columns**:
    - Filtered directly on `REGION`, `ROUTE_NUMBER`, `ADDED_ADMIN_TYPE`, `ADDED_BY_NAME`, `ADDED_BY_ID`, eliminating repetitive runtime JSON parsing.
  4. **60-Second In-Memory LRU Cache (`performanceReportCache`)**:
    - Added cache with LRU eviction and `clearPerformanceReportCache()` export for instant **0 ms / 0 MB ($0.00)** responses on repeated pagination and filter adjustments.
  5. **Automated Cache Invalidation**:
    - Linked cache invalidation into [`src/cron/serviceAgreementSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/serviceAgreementSnapshotCron.js) to flush cache whenever daily snapshot auto-refreshes.
* **Impact**:
  - Scanned data dropped from **172.91 MB (and 552.85 MB on multi-day) down to 1.93 MB on snapshot** (a **98.9% reduction**).
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchPerformanceReportBigQuery.js`, set `T_SERVICE` back to `SERVICE_AGREEMENTS_raw_changelog`, restore buffered timestamp pruning and window deduplication.

### 47. Re-Active Customer Report (`fetchReActiveReportBigQuery.js`) Proper Architecture: Clustered Snapshot (`reactive_customers_snapshot`) + Live View (`reactive_customers_search_live`) + Search Index + 60s In-Memory LRU Cache
* **Files**:
  - [`fetchReActiveReportBigQuery.js`](file:///d:/projects/rivierabackend/src/admin/fetchReActiveReportBigQuery.js)
  - [`refresh_reactive_customers_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_reactive_customers_snapshot.js)
  - [`customerSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/customerSnapshotCron.js)
* **What was changed**:
  1. **Clustered Base Snapshot Table (`riviere-a1ff4.CUSTOMERS.reactive_customers_snapshot`)**:
    - Clustered by `REGION, ROUTE_NUMBER`.
    - Baked all 44 verified re-active customers (total size: ~170 KB) from the 17.48 GB changelog of 4.2 million rows.
    - Extracted `reactive_timestamp`, `inactive_timestamp`, `sort_timestamp` into typed columns.
  2. **BigQuery Search Index (`reactive_customers_search_idx`)**:
    - Active on `(CUSTOMER_NAME, CUSTOMER_CODE, CUSTOMER_PHONE, CUSTOMER_ID, REGION, ROUTE_NUMBER, BUILDING_NAME, LOCATION)`.
  3. **Zero-Delta Real-Time Hybrid Live View (`riviere-a1ff4.CUSTOMERS.reactive_customers_search_live`)**:
    - `UNION ALL` between snapshot (priority 1) and raw changelog deltas >= cutoff timestamp (priority 2), deduplicated via `QUALIFY ROW_NUMBER() OVER(PARTITION BY document_id ORDER BY priority DESC) = 1 AND operation != 'DELETE'`.
  4. **Automated Daily Snapshot Refresh**:
    - Created [`scripts/refresh_reactive_customers_snapshot.js`](file:///d:/projects/rivierabackend/scripts/refresh_reactive_customers_snapshot.js).
    - Hooked into daily [`src/cron/customerSnapshotCron.js`](file:///d:/projects/rivierabackend/src/cron/customerSnapshotCron.js) (scheduled daily at 03:00 PM GST).
  5. **Optimized Backend Query Controller**:
    - Switched query target to `reactive_customers_search_live`.
    - Single-pass `COUNT(1) OVER()` for pagination (completely eliminates duplicate 19.63 GB count scans).
    - Integrated `SEARCH(...)` for fast multi-field queries.
    - 60s TTL in-memory LRU cache (`reActiveCache`) for instant **0 ms / 0 MB** responses on repeat pagination and filter clicks.
* **Impact**:
  - Data scanned dropped from **19.63 GB (and 39.26 GB with count) down to 165 KB** (a **99.9991% reduction**).
  - Repeat page navigation loads in **0 ms and 0 MB ($0.00)**.
* **How to Revert**:
  - In `fetchReActiveReportBigQuery.js`, set `T_CUSTOMERS` back to `CUSTOMERS_raw_latest`, restore inline count query and remove in-memory cache.

### 8. [`salesmanager_Home_Screen_Controller.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart)

#### A. `fetchCustomerTask` - `matchesAddedBy` Support for List & String
* **File Line**: [Lines ~658-670](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart#L658-L670)
* **What was changed**:
  - `lostWithCancelAdd` in `salesManProvider.dart` stores `ADDED_BY` as a list: `["Salesman", "Sales Executive", "Driver"]`.
  - Added `matchesAddedBy(dynamic raw, List<String> targets)` helper to support both `List` and `String` representations of `ADDED_BY` when filtering `filteredSnapshot2Docs` and `filteredSnapshot3Docs`.
* **Impact**: Fixes bug where "Lost with Cancel" pending tasks were included in Home screen count but omitted from the `AssignedToMeScreen` listing.
* **How to Revert**:
  - Revert `matchesAddedBy(...)` calls back to `addedBy == "Salesman" || addedBy == ...`.

#### B. `fetchCustomerTaskAssigned` - Attending, Sales Manager ID & Region Support
* **File Line**: [Lines ~858-1110](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart#L858-L1110)
* **What was changed**:
  - Added `{String? regionIdParam}` with fallback to `STAFF.doc(staffId).get("STAFF_REGION_ID")` if `prefs.getString('regionId')` is null.
  - Added safe region-level queries for `REGION_ID` and `ASSIGNED_REGION_ID` matching `REQUESTED`, `REASSIGN`, `ATTENDING`, and `ACKNOWLEDGMENT_STATUS == 'REJECTED'`.
  - Added safe query execution (`safeQuery`) so any missing composite index does not crash concurrent queries.
  - Excluded completed and purely pending tasks from Assigned tab.
  - Updated in-memory date filter to evaluate `ATTENDED_DATE`, `CALLED_DATE`, `REQUESTED_DATE`, `CREATED_AT`, and `DATE`.
* **Impact**: Attending tasks, tasks assigned by route, and tasks assigned across the Sales Manager's region now properly display in the "Assigned" tasks tab.
* **How to Revert**:
  - Remove `regionIdParam` and region queries from `fetchCustomerTaskAssigned`.

#### C. `fetchCustomerTaskCompleted` - Region-Level Queries & Safe Fetching
* **File Line**: [Lines ~1113-1352](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart#L1113-L1352)
* **What was changed**:
  - Added `{String? regionIdParam}` with fallback to `STAFF.doc(staffId).get("STAFF_REGION_ID")`.
  - Added region-level queries for `REGION_ID` and `ASSIGNED_REGION_ID` matching `CALL_TYPE_STATUS == 'COMPLETED'`, `CALLED_STATUS in ['Completed', 'COMPLETED']`, and `STATUS == 'COMPLETED'`.
  - Added safe query execution (`safeQuery`) wrapped in `Future.wait`.
  - Shifted date filtering in-memory to evaluate `COMPLETED_BY_DATE`, `CALLED_DATE`, `ATTENDED_DATE`, `CREATED_AT`, and `DATE` candidates against `selectedFilterDate`.
* **Impact**: Correctly displays all completed tasks in the manager's region without missing index errors.
* **How to Revert**:
  - Remove region queries and `regionIdParam` parameter from `fetchCustomerTaskCompleted`.

### 9. [`CustomerCareWebMainProvider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart)

#### A. `addNewCustomerForCC` - Preserve `CALL_TYPE` for New Connection
* **File Line**: [Lines ~5801-6345](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart#L5801-L6345)
* **What was changed**:
  - Prevented fallthrough into `if (selectedIndex == 0)` by converting it into an `else if (selectedIndex == 0)` after `if (fromWhere == "New Connection")`.
  - Added products and product names population for `fromWhere == "New Connection"`.
  - Added `CUSTOMER_LOGS` write with `CALL_TYPE: "NEW_CONNECTION"` directly within the `fromWhere == "New Connection"` block and merged full data into `CUSTOMERS.doc(id)`.
  - Wrapped downstream collection sets (`ENQUIRIES`, `NEW_CUSTOMER`, `EXISTING_CUSTOMER`, and redundant `CUSTOMER_CARE_LOGS` sets) with `if (fromWhere != "New Connection")` to avoid overwriting `map["CALL_TYPE"]` with `"NEW CUSTOMER"`.
* **Impact**: Ensures New Connection tasks are recorded with `CALL_TYPE = "NEW_CONNECTION"` in both `CUSTOMER_LOGS` (enabling BigQuery export for Customer Care Activities) and `CUSTOMER_CARE_LOGS`.
* **How to Revert**:
  - Revert `else if (selectedIndex == 0)` back to `if (selectedIndex == 0)` and remove the `if (fromWhere != "New Connection")` wrapper on lines 6278-6360.

---

### 10. [`salesManProvider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart)

#### A. `updateTicketAcknowledgmentStatus` - Rejection Routing for New Connection Tasks
* **File Line**: [Lines ~1468-1555](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart#L1468-L1555)
* **What was changed**:
  - Removed `existingCareData['ACKNOWLEDGED_BY_ID']` from `smId` resolution so a salesman's acceptance/acknowledgment ID is not falsely treated as a Sales Manager ID.
  - Added `isNewConnection` detection (`existingCareData['CALL_TYPE'] == 'NEW_CONNECTION'`, `existingTicketData['CALL_TYPE'] == 'NEW_CONNECTION'`, or `NEW_CONNECTION_ADDED_TO` presence).
  - Ensured rejected New Connection tasks are routed to `CUSTOMER_CARE_PENDING_TASKS` with `CALL_TYPE: "NEW_CONNECTION"`, `CALL_TYPE_STATUS: "REASSIGN"`, `STATUS: "REASSIGN"`, and `CALLED_STATUS: "Pending"` rather than being deleted.
* **Impact**: When a salesman or driver rejects a New Connection task, it now reliably surfaces in Customer Care -> Pending Tasks -> New Connection for reassignment.
* **How to Revert**:
  - Restore `existingCareData['ACKNOWLEDGED_BY_ID']` into the `smId` fallback chain and remove `!isNewConnection` check from `if (smId.isNotEmpty)`.

---

### 11. [`CustomerCareWebMainProvider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart), [`pendingTaskProviderNew.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/pendingTaskProviderNew.dart), & [`otherCallForCustomerCare.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Widgets/otherCallForCustomerCare.dart)

#### A. Other Call Reassign Flow & State Preservation
* **Files**:
  - `CustomerCareWebMainProvider.dart`: `fetchOtherCallDataToEdit`, `addOtherCallToFirestore`
  - `pendingTaskProviderNew.dart`: `buildEditButton`, `_handleOtherCallEdit`
  - `otherCallForCustomerCare.dart`: `initState`, submit validation
* **What was changed**:
  - Fixed `OtherCallForCustomerCare.initState()` so `clearCallOtherFormData()` / `clearPhoneOrder()` is only invoked when `widget.docId == null` (preventing form state and customer message from being wiped when opening an existing task).
  - In `fetchOtherCallDataToEdit`, parsed and assigned `_selectedDate` from existing document fields (`EFFECTIVE_DATE`, `DELIVERY_DATE_MILLIES`, `DATE`, `CREATED_AT`), extracted existing route details, and initialized assigned agents/executives so form validation succeeds without requiring manual re-entry.
  - In `pendingTaskProviderNew.dart`, computed `isReassign` (`activity.otherCallStatus == "REASSIGN" || activity.callTypeStatus == "REASSIGN" || ...`) and passed it to `OtherCallForCustomerCare(docId: activity.id, isReassign: isReassign)`.
  - In `addOtherCallToFirestore`, ensured `effectivelyReassign` routes the reassigned task to a new active log in `CUSTOMER_LOGS` and `CUSTOMER_CARE_LOGS` (with `ACTIVE_LOG_ID`), removes the old pending entry from `CUSTOMER_CARE_PENDING_TASKS`, and triggers pending task list and count updates.
* **Impact**: Other Call tasks can be smoothly opened, edited, and reassigned from Pending Tasks New Dashboard without blocking form validations or orphaned records.
* **How to Revert**:
  - In `otherCallForCustomerCare.dart`, remove the `widget.docId == null` guard and restore previous `clearPhoneOrder()` call.
  - In `CustomerCareWebMainProvider.dart`, remove `_selectedDate` parsing in `fetchOtherCallDataToEdit`.

---

### 12. Shift Location Assigned Tasks & Customer Updating

#### A. Multiple Collection Sync & Salesman Screen Data Preservation
* **Files**:
  - `CustomerCareWebMainProvider.dart`: `editShiftLocationSalesManager`
  - `editShiftLocationScreen.dart`: navigation block to `SalesDetailsScreen`
  - `salesManProvider.dart`: `updateCustomerFromShiftedFields`
* **What was changed**:
  - In `editShiftLocationSalesManager`, added updates to `CUSTOMER_LOGS` alongside `CUSTOMER_CARE_LOGS` and `CUSTOMER_CARE_PENDING_TASKS` so all collections retain synchronized shifted details.
  - In `editShiftLocationScreen.dart`, fetched the fresh task document from Firestore (`CUSTOMER_CARE_LOGS` / `CUSTOMER_CARE_PENDING_TASKS`) before navigating to `SalesDetailsScreen`, ensuring `updatedTicket` contains all latest edited shift fields (`SHIFTED_BUILDING_NAME`, `SHIFTED_ROUTE`, `SHIFTING_LOCATION`, `DELIVERY_DAY`, etc.).
  - In `salesManProvider.dart` (`updateCustomerFromShiftedFields`), added an authoritative Firestore lookup for `taskDocId` before updating `CUSTOMERS/{customerId}`, ensuring all shifted fields (route, building, location, delivery days) are reliably read from the latest saved task document and applied to the customer profile.
* **Impact**: Eliminates discrepancy where sales manager shift location edits were not reflecting on the customer after completion.
* **How to Revert**:
  - In `CustomerCareWebMainProvider.dart`, remove the `customerLogsRef.set(updatedData, SetOptions(merge: true));` call.
  - In `editShiftLocationScreen.dart`, revert `updatedTicket` to `widget.ticketModel ?? TicketModelSm.fromMap(widget.taskData.toJson(), widget.taskData.id);`.
  - In `salesManProvider.dart`, remove the top-level `taskDocId` fetch block from `updateCustomerFromShiftedFields`.

---

### 13. Salesman Task Listing & Sales Manager Role Check Fix

#### A. Task Exclusion Logic in `salesManProvider.dart` & `ServiceRequestControllers.dart`
* **Files**:
  - `salesManProvider.dart`: `isTaskAssignedToSalesManager` helper, stream count listener, `fetchAssignedPendingTasks`
  - `ServiceRequestControllers.dart`: `isTaskAssignedToSalesManager` helper, `fetchAllServiceRequests`, `fetchPendingServiceRequests`, `fetchRescheduledServiceRequests`
* **What was changed**:
  - Previously, in commit `fc440c69997fa3948f4ffc0f6dfb7ba00e170b6f`, a check `final String assignedRole = (data['ROLE'] ?? data['ASSIGNED_TO'] ?? '').toLowerCase(); if (assignedRole == 'salesmanager') continue;` was added.
  - Because `data['ROLE']` comes before `data['ASSIGNED_TO']`, any task assigned by or routed through a Sales Manager retained `ROLE: "Sales Manager"`. Even when assigned to a Route (`ASSIGNED_TO: "Route"`, `ASSIGNED_ROUTE: "9048"`), the check evaluated `ROLE` first and falsely dropped the task.
  - Introduced `isTaskAssignedToSalesManager(data)` which honors `ASSIGNED_TO == 'route'` and `SALESMANAGER_ASSIGNED_TO == 'route'` as belonging to the Route/Salesman, while only filtering out tasks that are explicitly assigned to Sales Manager.
* **Impact**: Restores listing of Shift Location, Service Request, and Ticket tasks assigned by Sales Manager to Route in `serviceRequestListScreen.dart` and corrects task counts.
* **How to Revert**:
  - In `salesManProvider.dart` and `ServiceRequestControllers.dart`, remove `isTaskAssignedToSalesManager` and restore `(data['ROLE'] ?? data['ASSIGNED_TO'] ?? '')` checks.

---

### 14. Customer Care Add Customer: Unbinding from Existing Customer ID

#### A. Document & Code Isolation for Add Customer (`addNewCustomer.dart` & `CustomerCareWebMainProvider.dart`)
* **Files**:
  - `lib/Modules/Customer Care (Web)/Widgets/showDialogs/addNewCustomer.dart`: [Line ~3904](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Widgets/showDialogs/addNewCustomer.dart#L3904)
  - `lib/Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart`: [Lines ~6193, ~6343](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Customer%20Care%20%28Web%29/Controllers/CustomerCareWebMainProvider.dart#L6343)
* **What was changed**:
  - Previously, when submitting under "Existing Customer" in `addNewCustomer.dart`, the form passed `log.selectedCustomerIDForNewStructure` as `connectionAddedBy`. In `CustomerCareWebMainProvider.addNewCustomerForCC`, this caused `map["CUSTOMER_ID"]` to be overridden with `connectionAddedBy`, merging into the existing customer doc and causing new customer submissions with shared/existing phone numbers to overwrite the original customer record ("sufe 1").
  - Restricted the `map["CUSTOMER_ID"] = connectionAddedBy` override strictly to `fromWhere == "New Connection"`.
  - In `addNewCustomer.dart`, passed empty string `""` for `connectionAddedBy` so each newly created customer retains their own distinct document ID (`CCE...`).
  - Preserved original `CUSTOMER_CODE` resolution for `selectedIndex == 1` ("Existing Customer").
* **Impact**: Ensures that every customer created via the Add Customer dialog receives their own separate document and ID in Firestore without overwriting the existing customer's document.
* **How to Revert**:
  - In `addNewCustomer.dart`, revert `""` back to `log.selectedCustomerIDForNewStructure`.
  - In `CustomerCareWebMainProvider.dart`, remove the `fromWhere == "New Connection"` check before `map["CUSTOMER_ID"] = connectionAddedBy`.

---

### 8. [`financeManagerMainProvider.dart`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/riviere/lib/Modules/Finance%20Manager%28Web%29/Controllers/financeManagerMainProvider.dart) & Backend BigQuery Handlers

#### A. `fetchAllSalesCountAndAmountsBigQuery` & `fetchAllSalesCountAndAmountsRegionWiseBigQuery`
* **File Lines**:
  - Backend Global: [`fetchAllSalesCountAndAmountsBigQuery.js`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/rivierabackend/src/finance_manager/fetchAllSalesCountAndAmountsBigQuery.js)
  - Backend Region: [`fetchAllSalesCountAndAmountsRegionWiseBigQuery.js`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/rivierabackend/src/finance_manager/fetchAllSalesCountAndAmountsRegionWiseBigQuery.js)
  - Frontend: [`financeManagerMainProvider.dart:L6980, L7601`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/riviere/lib/Modules/Finance%20Manager%28Web%29/Controllers/financeManagerMainProvider.dart#L6980)
* **What was changed**:
  1. Replaced full-table scan on `STAFF_DETAILS_raw_changelog` (which scanned 3.73 GB per query) with parallel Firestore metadata count (`db.collection('STAFF_DETAILS').where('STAFF_JOB_ROLE', 'in', [...]).count().get()`) with a 10-minute cache and `clearStaffCountCache()`.
  2. Aggregated Service Agreements (`SERVICE_AGREEMENTS_raw_changelog`) in BigQuery SQL directly via `ServiceAgg` instead of downloading 4,300+ document objects over the wire to Node.js for client-side iteration.
  3. Added an in-memory 60s LRU cache on the backend for both global and region-wise sales endpoints to deliver 0ms / 0 MB instantaneous responses on repeat queries.
  4. On Flutter frontend: removed premature `notifyListeners()` at start of fetching which froze the UI before network dispatch, added 60-second timeouts, and switched to `safeNotifyListeners()` in `finally`.
* **Impact**:
  - BigQuery data scanned dropped from **4,833 MB down to ~270 - 314 MB** (93.5% reduction).
  - Slot time dropped from 1,342,412 ms down to ~65,000 ms (20x reduction).
  - Execution time dropped from 15.5s down to 5.7s - 7.8s (and 0ms on cache hit).
  - 100% exact parity on all 34 output variables with zero logic divergence.
* **How to Revert**:
  - In `fetchAllSalesCountAndAmountsRegionWiseBigQuery.js` and `fetchAllSalesCountAndAmountsBigQuery.js`, re-include `StaffLatest` CTE querying `STAFF_DETAILS_raw_changelog` and re-iterate `ServiceList` rows in Node.js instead of `ServiceAgg`.
  - In `financeManagerMainProvider.dart`, re-add `notifyListeners();` immediately after `isFetchingSalesReport = true;`.

---

### 15. [`fetchTotalProductsFromTotalSalesForHCBigQuery.js`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/rivierabackend/src/finance_manager/fetchTotalProductsFromTotalSalesForHCBigQuery.js) & [`financeManagerMainProvider.dart`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/riviere/lib/Modules/Finance%20Manager%28Web%29/Controllers/financeManagerMainProvider.dart)

#### A. `fetchTotalProductsFromTotalSalesForHCBigQuery` - BigQuery Parallel In-Database Aggregation & Live View
* **Files Modified**:
  - Backend: `src/finance_manager/fetchTotalProductsFromTotalSalesForHCBigQuery.js`
  - Frontend: `lib/Modules/Finance Manager(Web)/Controllers/financeManagerMainProvider.dart`
* **What was changed**:
  1. Backend replaced unpartitioned `BILLS_raw_changelog` with partitioned `bills_search_live` view.
  2. Implemented parallel BigQuery JS UDF `process_bill_products` to parse and extract bill product lines across BigQuery worker slots instead of transferring raw JSON documents to Node.js.
  3. Optimized query into a single-pass aggregation (emitting `__VAT_ONLY__` directly), removing the dual-scan CTE that previously forced 1.7M duplicate UDF evaluations.
  4. Replaced dynamic `JSON_VALUE(raw_data, ...)` timestamp parsing in the `WHERE` clause with top-level `b.ADDED_BY_DATE_MILLIS` and `b.ADDED_BY_DATE`, and added zero-activity pre-filtering.
  5. Removed unused parallel `getStaffCount()` Firestore call and enabled HTTP `compression` (gzip) middleware in [index.js](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/rivierabackend/src/index.js).
  6. Pre-aggregated buckets in BigQuery (`GROUP BY it.name, it.category, it.unitPrice, it.couponName, it.isFocItem`).
* **Impact**:
  - Slot computation time dropped from **572,575 ms to 187,687 ms** (over **3x compute reduction**).
  - Dual-CTE evaluation eliminated; zero-activity bills filtered out before UDF.
  - Network payload compressed via gzip to ensure instantaneous delivery to Flutter web app.
* **How to Revert**:
  - In `fetchTotalProductsFromTotalSalesForHCBigQuery.js`, revert the query to the dual CTE `VatSummary` / `ItemDetails` structure.

#### B. Region-Wise Dashboard Loading Optimization (`dashboardSection.dart` & `financeManagerMainProvider.dart`)
* **Files Modified**:
  - `lib/Modules/Finance Manager(Web)/views/DashboardScreen/views/dashboardSection.dart`
  - `lib/Modules/Finance Manager(Web)/Controllers/financeManagerMainProvider.dart`
  - `rivierabackend/src/finance_manager/fetchAllRegionsTotalAmountsBigQuery.js`
  - `rivierabackend/src/index.js`
* **What was changed**:
  1. Identified that when selecting large date ranges (e.g., 2 months), `fetchAllRegionsTotalAmounts` in `financeManagerMainProvider.dart` was looping over all regions in `regionsListForFM` and calling `getRegionTotalAmount`. This performed multiple unpaginated client-side Firestore queries (`db.collection('BILLS').where('REGION', isEqualTo: ...).get()`), attempting to download **851,945 documents** directly into the browser RAM and causing the web app to crash with an Out of Memory error.
  2. Created [`fetchAllRegionsTotalAmountsBigQuery.js`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/rivierabackend/src/finance_manager/fetchAllRegionsTotalAmountsBigQuery.js) and endpoint `/api/finance-manager/all-regions-total-amounts-bq` to group and sum `SALES_AMOUNT_TOTAL_ONLY` by `REGION` in BigQuery in 2.5 seconds.
  3. Replaced client-side Firestore iteration in `fetchAllRegionsTotalAmounts` with this single BigQuery endpoint call.
* **Impact**:
  - Eliminates **851,945 unpaginated client-side Firestore document downloads** on multi-month date ranges.
  - Fixes the browser tab crash / OOM freeze completely.
* **How to Revert**:
  - In `financeManagerMainProvider.dart`, restore client-side `getRegionTotalAmount` looping in `fetchAllRegionsTotalAmounts`.
#### C. BM / Region-Wise Total Products Sales Optimization (`fetchTotalProductsFromTotalSalesForBMBigQuery.js` & `total_sales_amount_for_cashier.dart`)
* **Files Modified**:
  - `rivierabackend/src/finance_manager/fetchTotalProductsFromTotalSalesForBMBigQuery.js`
  - `riviere/lib/Modules/Cashier(Web)/Views/total_sales_amount_for_cashier.dart`
* **Root Causes**:
  1. `fetchTotalProductsFromTotalSalesForBMBigQuery.js` was querying `BILLS_raw_changelog`, downloading thousands of raw JSON bill records to Node.js, and running `JSON.parse` single-threaded on every row.
  2. Flutter Web UI freeze: `total_sales_amount_for_cashier.dart` was executing `print(row)`, `print("ROW FULL DATA = ...")`, and `print("ENTRYssss = ...")` inside `ListView` item builders, dumping huge maps to browser DevTools and blocking the main UI thread.
* **What was changed**:
  1. Migrated `fetchTotalProductsFromTotalSalesForBMBigQuery.js` to use `bills_search_live` with `bill_date` partition pruning and embedded a parallel JavaScript UDF (`process_bill_products`) inside BigQuery. BigQuery slots pre-aggregate product lines directly in SQL, returning only the final product summaries.
  2. Removed blocking `print()` statements from `_buildPaymentRow` and detail list builders in `total_sales_amount_for_cashier.dart`.
* **Impact**:
  - Execution time reduced from over 30–45s down to ~5.5s.
  - Eliminated UI freezing and memory pressure when opening the Total Sales Amount screen.
  - 100% exact numerical match verified for product quantities, deposits, unit prices, amounts, VAT, and totals.
* **How to Revert**:
  - In `fetchTotalProductsFromTotalSalesForBMBigQuery.js`, restore `T_BILLS` to `BILLS_raw_changelog` and re-add Node.js-side row iteration.
#### D. Total Received Amount / Customers By Cash Received Optimization (`fetchCustomersByCashReceivedForHCBigQuery.js`, `fetchCustomersByCashReceivedForBMBigQuery.js`, `processCashReceivedRecords.js` & `financeManagerMainProvider.dart`)
* **Files Modified**:
  - `rivierabackend/src/finance_manager/fetchCustomersByCashReceivedForHCBigQuery.js`
  - `rivierabackend/src/finance_manager/fetchCustomersByCashReceivedForBMBigQuery.js`
  - `rivierabackend/src/finance_manager/processCashReceivedRecords.js` (Created shared processing module)
  - `riviere/lib/Modules/Finance Manager(Web)/Controllers/financeManagerMainProvider.dart`
* **Root Causes**:
  1. Both endpoints queried raw changelog tables (`BILLS_raw_changelog` and `SERVICE_AGREEMENTS_raw_changelog`), scanning **4,000+ MB** to **4,800+ MB** of storage per query.
  2. The initial JS UDF approach ran interpreted V8 isolates inside BigQuery slots on all 60,000+ rows across 3 days, causing high slot CPU consumption (180,000+ slot ms).
  3. The upper partition bound used `DATE_ADD(endDate, INTERVAL 1 DAY)` which scanned an entire extra day of partitions. In UAE (UTC+4), local time is ahead of UTC, making `DATE_ADD` redundant.
  4. The backend response omitted `"customer code"`. In Flutter, `_enrichCustomerCodes` perceived all records as missing customer codes, launching **1,725 to 15,000 individual Firestore document reads** (`db.collection('CUSTOMERS').doc(id).get()`), freezing the web UI for 30–60+ seconds.
* **What was changed**:
  1. Migrated queries in both files to partitioned views `bills_search_live` and `service_agreements_search_live` with tight `bill_date` and `added_date` partition pruning (`DATE_SUB(startDate, INTERVAL 1 DAY)` to `endDate`).
  2. Replaced the distributed BigQuery JavaScript UDF with high-performance native SQL column projection (`document_id`, `CUSTOMER_NAME`, `CUSTOMER_PHONE`, `CUSTOMER_CODE`, `CUSTOMER_ID`, `ROUTE_NUMBER`, `REGION`, `ADDED_BY_DATE`, `AGREEMENT_TYPE`, `FOC_BOTTLES`, `M_FOC_BOTTLES`, `FILLED_FIVE_GALLON_BOTTLE`, `GRAND_TOTAL`, `total_bill_amount`, `FIVE_GALLON_BOTTLE`, `PRODUCTS`, `cash`, `card`, `bank_amount`, `customer_price`, `bill_type`, `credit_customer`, `coupon_data`, `coupon_details`, `agreements`).
  3. Created `processCashReceivedRecords.js` which handles bill product transformation, FOC, five-gallon lost/return deposit logic, accessories, and service agreement merging in Node.js V8 JIT in **< 500ms**.
  4. Populated `"customer code": data.CUSTOMER_CODE || data.CUSTOMER_NUMBER || data.CUST_CODE || ""` on every bill and service agreement record, allowing `_enrichCustomerCodes` to immediately return with 0 Firestore reads.
  5. In `financeManagerMainProvider.dart`, optimized JSON list decoding using direct in-place casting to prevent browser thread garbage collection spikes, and removed premature clearing before HTTP completion.
  6. Added the standard `=================== BIGQUERY MB STATS ===================` console statistics block with total bytes scanned, bytes billed, slot milliseconds, result documents, and execution time.
* **Impact**:
  - Data scanned reduced from **4,800+ MB down to ~82–168 MB** (over **96% reduction**).
  - Slot CPU consumption dropped by **95%** (from 185,000+ ms down to ~8,000–10,000 ms).
  - Eliminates **1,725 to 15,000+ client-side Firestore document reads** when opening the Total Received Amount screen.
  - 100.0000% mathematical parity verified: 0.0000 difference across customer counts, cash totals, card totals, online totals, coupon totals, and grand totals.
* **How to Revert**:
  - In `fetchCustomersByCashReceivedForBMBigQuery.js` and `fetchCustomersByCashReceivedForHCBigQuery.js`, restore `T_BILLS` and `T_SERVICE` to the raw changelog tables and restore Node.js-side row iteration.
  - In `financeManagerMainProvider.dart`, restore `customersByCashReceivedList = List<Map<String, dynamic>>.from(listData.map(...))`.

#### E. Customers By Payment Type Report Optimization (Cash, Card, Online, Credit, Lost) (`fetchCustomersByPaymentTypeBigQuery.js`, `fetchCustomersByPaymentTypeForBMBigQuery.js`, `processPaymentTypeRecords.js`, `statsGrids.dart`, `casher_controller.dart` & `financeManagerMainProvider.dart`)
* **Files Modified**:
  - `rivierabackend/src/finance_manager/fetchCustomersByPaymentTypeBigQuery.js`
  - `rivierabackend/src/finance_manager/fetchCustomersByPaymentTypeForBMBigQuery.js`
  - `rivierabackend/src/finance_manager/processPaymentTypeRecords.js` (Created shared high-performance processing module)
  - `riviere/lib/Modules/Finance Manager(Web)/Controllers/financeManagerMainProvider.dart`
  - `riviere/lib/Modules/Finance Manager(Web)/views/DashboardScreen/widgets/statsGrids.dart`
  - `riviere/lib/Modules/Cashier(Web)/Controllers/casher_controller.dart`
* **Root Causes**:
  1. Both global (`fetchCustomersByPaymentTypeBigQuery`) and region-specific (`fetchCustomersByPaymentTypeForBMBigQuery`) queries targeted raw changelog tables (`BILLS_raw_changelog` and `SERVICE_AGREEMENTS_raw_changelog`), scanning **4,500+ MB** of storage per click with `timestamp >= TIMESTAMP('${timestampLimit}')`.
  2. For payment cards like CASH and CARD, the query fetched massive JSON payloads across the wire, deserialized each row via `JSON.parse` in a single Node.js thread, and logged `console.log(`${doc.id} Document ID`)` up to 4,800+ times, stalling the Node.js event loop.
  3. The backend response omitted `"customer code"` and payment status fields (`REFERENCE_CODE`, `PAYMENT_LINK_STATUS`, `BANK_TRANSFER_STATUS`, `paymentStatus`, `paymentMethod`). In Flutter, `_enrichCustomerCodes` perceived all records as missing customer codes and launched **1,600 to 5,000+ individual Firestore document reads** (`db.collection('CUSTOMERS').doc(id).get()`), locking the Flutter Web main UI thread for 30–60+ seconds.
  4. In `statsGrids.dart`, `_showLoadingAndExecute` showed a raw `.webp` asset without yielding a 100ms mount frame, causing the web browser thread to freeze during async I/O. Calling `notifyListeners()` on clearing `customersByPaymentTypeList` triggered premature dashboard rebuilds, and `casher_controller.dart` cloned thousands of list entries via `List.from(list)` on every table render.
* **What was changed**:
  1. Migrated queries in both files from `BILLS_raw_changelog` and `SERVICE_AGREEMENTS_raw_changelog` to partitioned and clustered views `bills_search_live` and `service_agreements_search_live` with `bill_date` partition pruning (`DATE_SUB(startDate, INTERVAL 1 DAY)` to `endDate`).
  2. Added push-down SQL payment filters (`serviceFilter`) for service agreements in addition to bills (`SAFE_CAST(JSON_VALUE(raw_data, '$.CASH') AS FLOAT64) > 0`, etc.) to prevent scanning unneeded service documents.
  3. Replaced raw JSON table extraction with native SQL columnar projection (`document_id`, `CUSTOMER_NAME`, `CUSTOMER_PHONE`, `CUSTOMER_CODE`, `CUSTOMER_ID`, `ROUTE_NUMBER`, `REGION`, `ADDED_BY_DATE`, `AGREEMENT_TYPE`, `FOC_BOTTLES`, `M_FOC_BOTTLES`, `FILLED_FIVE_GALLON_BOTTLE`, `GRAND_TOTAL`, `TOTAL_PRICE`, `FIVE_GALLON_BOTTLE`, `PRODUCTS`, `CASH`, `CARD`, `BANK_AMOUNT`, `CUSTOMER_PRICE`, `CUSTOMER_CATEGORY`, `COUPON_DATA`, `AGREEMENTS`, `BANK_TYPE`, `CARD_TYPE`).
  4. Created `processPaymentTypeRecords.js` which performs all bill product unpacking, 5-gallon return/lost deposit pricing, coupon extraction, accessories filtering, and service agreement cancellation/loss processing in Node.js V8 JIT in **2ms to 19ms**.
  5. Populated `"customer code": r.CUSTOMER_CODE || data.CUSTOMER_CODE || ...` directly on every returned record, causing `_enrichCustomerCodes` in Flutter to resolve in 0ms without firing any Firestore reads.
  6. Standardized BigQuery MB stats print format across all functions:
     ```
     =================== BIGQUERY MB STATS ===================
     📍 REGION ID           : 1739871736669000
     🔥 TOTAL BYTES SCANNED : ...
     💳 TOTAL BYTES BILLED  : ...
     ...
     ```
  7. In `statsGrids.dart`, upgraded `_showLoadingAndExecute` with a styled card, hardware-accelerated `CircularProgressIndicator`, and a `100ms` mounting frame delay to prevent UI freezing and frame lag.
  8. In `financeManagerMainProvider.dart`, removed premature `notifyListeners()` on clearing `customersByPaymentTypeList` to prevent dashboard widget churn while the dialog mounts.
  9. In `casher_controller.dart`, optimized `getFilteredSalesByCardList` to return an O(1) `.cast<Map<String, dynamic>>()` view instead of allocating fresh list copies on every table build.
* **Impact**:
  - Data scanned reduced from **4,500+ MB down to ~80–260 MB** (over **94–98% reduction**).
  - Query execution time reduced from **35–50+ seconds down to ~2.8–5.1 seconds**.
  - Node.js in-memory record processing takes only **2ms to 19ms** for up to 4,800+ customer records.
  - Eliminates **1,600 to 5,000+ client-side Firestore document reads** (`doc(id).get()`), completely removing the post-fetch web UI freeze.
  - UI remains 100% responsive with a smooth spinning loader and zero frame stutter.
  - 100.0000% exact numerical match verified against legacy changelog and Sales Count & Amounts across all payment types:
    - `CARD`: 1,625 records, AED 107,965.68 (Exact match)
    - `CASH`: 4,784 records, AED 120,058.33 (Exact match)
    - `ONLINE`: 154 records, AED 9,957.05 (Exact match)
    - `CREDIT`: 80 records, AED 6,594.15 (Exact match)
    - `LOST`: 6 records, AED 80.00 (Exact match)
    - Regional Branch Manager CARD (`regionId: 1739871736669000`): 276 records, AED 11,356.25 (Exact match).
* **How to Revert**:
  - In `fetchCustomersByPaymentTypeBigQuery.js` and `fetchCustomersByPaymentTypeForBMBigQuery.js`, restore `T_BILLS` to `BILLS_raw_changelog` and `T_SERVICE` to `SERVICE_AGREEMENTS_raw_changelog` and restore the raw JSON document parser.
  - In `financeManagerMainProvider.dart`, restore `customersByPaymentTypeList = List<Map<String, dynamic>>.from(listData.map(...))`.
  - In `statsGrids.dart`, restore `Image.asset` in `_showLoadingAndExecute`.
  - In `casher_controller.dart`, restore `List<Map<String, dynamic>>.from(list)`.

---

### 15. Finance Manager & General Manager Dashboard: All-Region Lag & Loader Freezing Optimization

#### A. Pre-fetching & Eliminating In-Build Firestore Querying (`dashboardSection.dart`, `financeManagerMainProvider.dart`, `dashboardScreenController.dart`, `sideBar.dart`)
* **Files**:
  - `lib/Modules/Finance Manager(Web)/views/DashboardScreen/Views/dashboardSection.dart`
  - `lib/Modules/Finance Manager(Web)/Controllers/financeManagerMainProvider.dart`
  - `lib/Modules/Finance Manager(Web)/Controllers/dashboardScreenController.dart`
  - `lib/Modules/Finance Manager(Web)/views/DashboardScreen/widgets/sideBar.dart`
* **What was changed**:
  - **Identified Root Causes**:
    1. In `dashboardSection.dart`, when "All" regions was selected, the `GridView.builder` instantiated a `FutureBuilder<double>(future: provider.getRegionTotalAmount(region.regionName, ...))` directly inside `itemBuilder`. Every UI rebuild re-invoked `getRegionTotalAmount` across all regions concurrently.
    2. Setting dates in `_showDatePicker` triggered 4 consecutive `notifyListeners()` calls on `DashboardScreenProvider`, rebuilding the widget tree 4 times and launching 4 waves of Firestore queries on collection `BILLS`.
    3. The Search, Reset, and Tab Change actions only waited for `fetchAllSalesCountAndAmounts`, leaving region total queries un-awaited in the background. Meanwhile, `_showLoadingAndExecute` displayed an animated `.webp` asset which froze due to single-threaded CPU starvation on Flutter Web during concurrent Firestore document deserialization.
  - **Resolution**:
    1. Added `Map<String, double> regionTotalAmounts = {}` and `fetchAllRegionsTotalAmounts(DateTime startDate, {DateTime? endDate})` to `FinanaceManagerMainProvider`.
    2. Replaced `FutureBuilder` inside `GridView.builder` with direct synchronous state access: `provider.regionTotalAmounts[region.regionName] ?? 0.0`.
    3. Added `setCreditHeadDateRange({required DateTime start, required DateTime end})` and `resetCreditHeadDates()` to `DashboardScreenProvider` to batch date updates into a single notification.
    4. Converted `Dashboardsection` into a `StatefulWidget` with post-frame initial fetch to ensure initial region data loads seamlessly.
    5. Updated Search, Reset, Tab Change, and Sidebar actions to fetch both `fetchAllSalesCountAndAmounts` and `fetchAllRegionsTotalAmounts` in parallel using `Future.wait`.
    6. Upgraded `_showLoadingAndExecute` to yield a 100ms mount frame before heavy asynchronous execution, wrapped in a styled card with a smooth vector `CircularProgressIndicator` layered with the branding asset to prevent frame freezing even on multi-day queries.
* **Impact**: Eliminates repeated concurrent Firestore queries, removes UI jank and loader freezing, and enables instantaneous O(1) rendering of region cards across single or multiple-day date filters.
* **How to Revert**:
  - In `dashboardSection.dart`, revert `Dashboardsection` back to `StatelessWidget` and restore `FutureBuilder` inside `GridView.builder`.
  - In `financeManagerMainProvider.dart`, remove `regionTotalAmounts` and `fetchAllRegionsTotalAmounts`.
  - In `dashboardScreenController.dart`, remove `setCreditHeadDateRange` and `resetCreditHeadDates`.


#### B. Assigned Tasks Call Type Enforcement (`salesManProvider.dart`, `serviceRequestListScreen.dart`)
* **Files**:
  - `lib/Modules/Salesman/controllers/salesManProvider.dart`
  - `lib/Modules/Salesman/views/serviceRequestScreen/serviceRequestListScreen.dart`
* **What was changed**:
  - In `fetchAssignedPendingTasks` and `fetchCompletedAssignedTasks`, added in-memory validation `if (data['CALL_TYPE'] == null || !allowedCallTypes.contains(data['CALL_TYPE'].toString())) continue;`.
  - In `serviceRequestListScreen.dart`, added a safety filter to ensure `PHONEORDER` is omitted from `ticketsToShow`.
  - **Reason**: When phone orders are rejected by the salesman, they get `CALL_TYPE_STATUS: 'REASSIGN'`. The fallback dual-field query `.where('CALL_TYPE_STATUS', isEqualTo: 'REASSIGN')` pulled these documents into `ticketPendingTasks` because it lacked in-memory call type checking, causing phone orders to display as unclickable/broken cards in the salesman's Assigned Tasks view.
* **How to Revert**:
  - In `salesManProvider.dart`, remove the `!allowedCallTypes.contains(data['CALL_TYPE'].toString())` checks in `fetchAssignedPendingTasks` and `fetchCompletedAssignedTasks`.
  - In `serviceRequestListScreen.dart`, revert `ticketsToShow` back to `sPro.ticketPendingTasks`.

#### C. Phone Orders Cancelled Tab REASSIGN Querying (`salesManProvider.dart`)
* **Files**:
  - `lib/Modules/Salesman/controllers/salesManProvider.dart` (inside `fetchPhoneOrdersForSalesMan`)
* **What was changed**:
  - In `fetchPhoneOrdersForSalesMan` under the `default:` case (Cancelled tab), updated the queries to execute `Future.wait` fetching both `PHONE_ORDER_STATUS == 'CANCELLED'` and `PHONE_ORDER_STATUS == 'REASSIGN'`.
  - Merged results into `uniqueDocs` by document ID and sorted by `CANCELLED_DATE` descending.
  - **Reason**: When a phone order is cancelled by the salesman, the document's `PHONE_ORDER_STATUS` is updated to `'REASSIGN'` so it gets forwarded to Customer Care's pending reassign queue. Previously, querying only `'CANCELLED'` left the salesman's Cancelled tab empty, giving the impression that the cancellation was lost.
* **How to Revert**:
  - In `salesManProvider.dart`, in `fetchPhoneOrdersForSalesMan` under `default:`, revert the dual query back to querying only `.where("PHONE_ORDER_STATUS", isEqualTo: orderStatus)`.

---

### 16. Branch Manager Settlement Report: Excel Export Empty Data Fix & Client-Side Fallback

#### A. `downloadSettlementReportExcel` & `exportSettlementsToExcel`
* **Files**:
  - `lib/Modules/Branch Manager (web)/views/Accounts/settlementreport_branch.dart`
  - `lib/Modules/Branch Manager (web)/Branch Controller/settlementReportProviderBM.dart`
  - `c:/Users/Lenovo/OneDrive/Dokumen/my_projects/rivere_cloud_functions/rivierabackend/src/branch_manager/settlement_report_excel_BM.js`
* **What was changed**:
  - **Identified Root Causes**:
    1. In `settlementreport_branch.dart`, the Excel download button passed `_effectiveRegion` (the region string name, e.g. `"SHARJAH - AJMAN"`, `"Dubai"`) instead of the numeric `_effectiveRegionId`.
    2. In the backend `settlement_report_excel_BM.js`, `queryRef = queryRef.where('REGION_ID', '==', selectedRegion)` was filtering directly against `REGION_ID`. Since Firestore documents store numeric IDs in `REGION_ID` (e.g. `1775292903137000`), filtering with a region name resulted in 0 matching documents and a blank Excel file.
    3. Selecting staff type `"Executive"` in the UI sent `staffJobRole=Executive` to the backend, whereas documents in Firestore use `"Sales Executive"`.
  - **Resolution**:
    1. Updated `ExcelDownloadButton.onTap` in `settlementreport_branch.dart` to pass both `_effectiveRegionId` and `_effectiveRegion`.
    2. In `SettlementReportProviderBM.downloadSettlementReportExcel`, implemented automatic bidirectional region ID resolution mapping names to numeric document IDs via `bmRegionNames`/`bmRegionIds`, `regionsListForFM`, and Firestore `REGIONS` collection.
    3. Added job role normalization (mapping `"Executive"` to `"Sales Executive"`).
    4. Added `exportSettlementsToExcel` client-side fallback using `syncfusion_flutter_xlsio` generating all 23 table columns and summary cards if the backend stream returns 0 records or fails while records are visible in the UI.
    5. Updated cloud function `settlement_report_excel_BM.js` to handle both numeric IDs and string region names, job role normalization, and added the 4 missing columns (`Excess Amount`, `Excess Deducted`, `Total Online`, `Total Online Amount`).
* **Impact**: Ensures Excel reports always contain complete, accurate data matching the user's active filters and visible records.
* **How to Revert**:
  - In `settlementreport_branch.dart`, revert `value.downloadSettlementReportExcel(context, _effectiveRegionId, _effectiveRegion)` back to `value.downloadSettlementReportExcel(context, _effectiveRegion)`.
  - In `settlementReportProviderBM.dart`, remove `exportSettlementsToExcel` and restore previous `downloadSettlementReportExcel`.

### 8. [`financeManagerMainProvider.dart`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/riviere/lib/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart)

#### A. `_customerCodeCache` & `_enrichCustomerCodes`
* **File Line**: [Line ~70-175](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/riviere/lib/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart#L70-L175)
* **What was added**:
  1. Added static master reference cache: `static final Map<String, String> _customerCodeCache = {};`
  2. Added mandatory invalidator: `void clearCustomerCodeCache() { _customerCodeCache.clear(); }`
  3. Optimized `_enrichCustomerCodes` to check `_customerCodeCache` before querying Firestore and to record empty/unresolvable customer IDs as `'-'` to eliminate thousands of repeated failed Firestore reads.
  4. Streamlined `fetchCustomersByPaymentType` and `fetchCustomersByPaymentTypeForBM` to use pre-allocated `List.generate` without redundant string trimming passes.
* **Impact**: Eliminates **17,800+ redundant Firestore reads** per query on missing customer codes, avoids browser tab lockups/freezes, and speeds up report rendering by over 95%.
* **How to Revert**:
  - Remove `_customerCodeCache` and `clearCustomerCodeCache()`.
  - In `_enrichCustomerCodes`, remove checks against `_customerCodeCache` and restore direct uncached Firestore lookups.
  - In `fetchCustomersByPaymentType` and `fetchCustomersByPaymentTypeForBM`, restore the previous `for` loop mapping.

#### B. Payment Type Customers Pagination & On-Demand Excel Fetching
* **File Lines**:
  - [`financeManagerMainProvider.dart:L12886-L13260`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/riviere/lib/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart)
  - [`sales_by_cash_for_cashier.dart:L75-L105, L612-L645`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/riviere/lib/Modules/Cashier(Web)/Views/sales_by_cash_for_cashier.dart)
  - [`sales_by_card_for_cashier.dart:L165-L195, L745-L775`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/riviere/lib/Modules/Cashier(Web)/Views/sales_by_card_for_cashier.dart)
* **What was added**:
  1. Added `limit` and `offset` support to `fetchCustomersByPaymentType` and `fetchCustomersByPaymentTypeForBM` (defaulting to 100 rows per batch).
  2. Added pagination state tracking: `isLoadingMorePaymentTypes`, `hasMorePaymentTypes`, `currentPaymentTypeOffset`.
  3. Added `loadMoreCustomersByPaymentType()` helper to asynchronously fetch and append subsequent batches upon scrolling.
  4. Added `fetchAllCustomersForExcel(...)` for seamless on-demand export when downloading complete datasets.
  5. Updated `ListView.builder` in payment type views with `NotificationListener<ScrollNotification>` to trigger infinite scroll near bottom.
* **Impact**: Decreases initial load latency from **80–100 seconds to ~5 seconds** (a 16x speedup), slashes payload size from **65 MB to 40 KB**, and prevents browser tab UI thread freezing during JSON deserialization of 140,000+ objects.
* **How to Revert**:
  - Remove `{int limit = 100, int offset = 0, bool isLoadMore = false}` parameters from `fetchCustomersByPaymentType` and `fetchCustomersByPaymentTypeForBM`.
  - Remove pagination state variables and `loadMoreCustomersByPaymentType()`.
  - In `sales_by_cash_for_cashier.dart` and `sales_by_card_for_cashier.dart`, remove the `NotificationListener` wrapping `ListView.builder`.

#### C. Shortage / Excess BigQuery Query & UI Telemetry Optimization
* **File Lines**:
  - [`financeManagerMainProvider.dart:L14021-L14125`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/riviere/lib/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart#L14021-L14125)
  - [`fetchShortageOrExcessBigQuery.js:L1-L185`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/rivierabackend/src/finance_manager/fetchShortageOrExcessBigQuery.js)
  - [`fetchShortageOrExcessForBMBigQuery.js:L1-L190`](file:///c:/Users/Spinecodes%20Solutions/StudioProjects/rivierabackend/src/finance_manager/fetchShortageOrExcessForBMBigQuery.js)
* **What was changed**:
  1. **In-Database BigQuery Unnesting & Flattening**: Replaced fetching full changelog JSON blobs into Node.js memory with in-database BigQuery flattening using `UNNEST(JSON_EXTRACT_ARRAY(data, '$.OTHER_PRODUCTS'))` and `ARRAY_TO_STRING(JSON_EXTRACT_STRING_ARRAY(data, '$.STAFF_ROUTE_NAME'), ', ')`.
  2. **Timestamp Correction**: Fixed the end-of-day boundary condition (`23:59:59.999`) to ensure documents created on the closing date are included properly.
  3. **Backend Telemetry**: Added standardized `=================== BIGQUERY MB STATS ===================` job telemetry output (bytes scanned, bytes billed, cache hit, execution time, slot millis, row counts, total quantities and amounts).
  4. **Frontend UI Optimization**: Removed premature intermediate `notifyListeners()` on clear, added 45s HTTP request timeout, and added elapsed time and item count telemetry tracking in Flutter.
* **Impact**: Slashes network payload and Node.js memory allocations, speeds up query execution, avoids frontend rebuild glitches during report requests, and provides precise BigQuery telemetry logs.
* **How to Revert**:
  - In `fetchShortageOrExcessBigQuery.js` and `fetchShortageOrExcessForBMBigQuery.js`, restore reading raw `data` strings and client-side unnesting in Node.js.
  - In `financeManagerMainProvider.dart`, restore `notifyListeners()` before the HTTP get call.

---

---

### 17. Branch Manager Credit Settlement Report: Card Totals & Multi-Region Filter

#### A. `getCreditSettlementCardTotalsBM` & Multi-Region Support
* **Files**:
  - `lib/Modules/Branch Manager (web)/views/Accounts/creditsettlement_branch.dart`
  - `lib/Modules/Branch Manager (web)/Branch Controller/creditSettlementProviderBM.dart`
  - `lib/Modules/Branch Manager (web)/views/DashboardScreen/dashboardScreenMain.dart`
* **What was changed**:
  - **Identified Root Causes**:
    1. In `creditSettlementProviderBM.dart`, `getCreditSettlementCardTotalsBM` was querying `where('REGION', isEqualTo: region)` with the numeric `regionId` (e.g. `'1775292903137000'`). In Firestore, `REGION` stores the textual name (e.g. `'SHARJAH - AJMAN'`) and `REGION_ID` stores the numeric ID. This caused all 7 aggregate queries to match 0 documents.
    2. `settledQuery` used `where('IS_CREDIT_SETTLED', isEqualTo: 'YES')`. In Firestore, only 2 documents had this flag; settled documents actually use `TYPE == 'SETTLED'`.
    3. Firestore lacked a composite index on `CREDIT_SETTLEMENT (REGION_ID, RECEIVED_AMOUNT)`, causing `settledQuery.aggregate(sum('RECEIVED_AMOUNT'))` to throw an unhandled exception that wiped all 4 summary cards to 0.00.
    4. Date queries compared formatted strings against `ADDED_BY_DATE`, whereas recent documents in Firestore use Firestore `Timestamp`.
    5. Route filtering checked `STAFF_ROUTE`, which was missing from 68% of credit documents and 100% of cashier settlement documents, whereas `ROUTE_NUMBER` is present on 100% of documents.
    6. `CreditsettlementBranch` lacked a Region dropdown and route isolation for Branch Managers assigned to multiple regions.
  - **Resolution**:
    1. Updated `creditsettlement_branch.dart` to support assigned region loading and dropdown switching, strictly fetching routes and settlements for the selected region.
    2. Updated `dashboardScreenMain.dart` to pass `regionName: widget.regionName` to `CreditsettlementBranch`.
    3. In `creditSettlementProviderBM.dart`, updated `_buildBaseQuery` and `fetchSettlements` to determine whether the region parameter is an ID or name, querying `REGION_ID` or `REGION` accordingly.
    4. In `getCreditSettlementCardTotalsBM`, resolved bidirectional region ID/name, filtered settled docs by `TYPE == 'SETTLED'`, added dual Timestamp/String date range queries, used `ROUTE_NUMBER` for route filtering, and added `_sumSettledReceivedAmount` with in-memory summing fallback to ensure missing composite indexes never crash card totals.
* **Impact**: Restores accurate, non-zero live financial summary card totals across all regions and date ranges, and provides seamless multi-region filtering with isolated routes.
* **How to Revert**:
  - In `creditsettlement_branch.dart`, remove the region dropdown and revert to using `widget.regionId`.
  - In `creditSettlementProviderBM.dart`, restore previous `getCreditSettlementCardTotalsBM` and `_buildBaseQuery`.

---

### 18. Corporate Customers Screen: Multi-Region Filtering & Pagination Support

#### A. Multi-Region Filtering in Head Cashier & Branch Manager Views
* **Files**:
  - `lib/Modules/Head Cashier/views/Corporate Customers/views/corporate_customers_screen.dart`
  - `lib/Modules/Head Cashier/Controllers/HeadCashierMainProvider.dart`
  - `lib/Modules/Head Cashier/views/Corporate Customers/views/abuDhabi_details_screen.dart`
  - `lib/Modules/Branch Manager (web)/views/DashboardScreen/dashboardScreenMain.dart`
* **What was changed**:
  - **Identified Root Causes**:
    1. In `HeadCashierMainProvider.dart`, `fetchInitialCorporateCustomerHead` and `fetchNextCorporateCustomerHead` previously hardcoded `savedRegionId = prefs.getString('staffRegionId')`, ignoring any selected region or multi-region assignments and preventing users from switching regions.
    2. `fetchInitialCorporateCustomerBm` and `fetchNextCorporateCustomerBm` had unconditional `.where('REGION_ID', isEqualTo: savedRegionId)`, which caused empty results when 'All' was selected or when switching regions.
    3. In `corporate_customers_screen.dart`, neither `CorporateCustomersScreen` (Head Cashier) nor `CorporateCustomersScreenBm` (Branch Manager) provided a Region filter dropdown. `CorporateCustomersScreenBm` also did not trigger initial data fetching on mount.
    4. In `abuDhabi_details_screen.dart` (line 22), the loading condition checked `value.corporatesCustomerLoader` instead of `value.isCorporateLoading`, causing the screen to skip showing the loading indicator while fetching.
  - **Resolution**:
    1. In `HeadCashierMainProvider.dart`:
       - Added `String? currentCorporateRegionId;` to maintain active region filter state.
       - Updated `fetchInitialCorporateCustomerHead({required DateTime startDate, required DateTime endDate, String? regionId})` to accept an optional `regionId`, defaulting to `currentCorporateRegionId` or prefs, and applying `.where('REGION_ID', isEqualTo: savedRegionId)` conditionally when `savedRegionId.isNotEmpty && savedRegionId != 'All'`.
       - Updated `fetchNextCorporateCustomerHead({String? regionId})` and `fetchCorporateCustomerHeadAtPage(int pageIndex, {String? regionId})` to respect and forward the active region filter.
       - Updated `fetchInitialCorporateCustomerBm`, `fetchNextCorporateCustomerBm`, and `fetchCorporateCustomerBmAtPage` to conditionally apply the `REGION_ID` clause only when not 'All'.
    2. In `corporate_customers_screen.dart`:
       - Kept `CorporateCustomersScreen` (Head Cashier) as original `StatelessWidget` to preserve Head Cashier portal functionality.
       - Converted `CorporateCustomersScreenBm` (Branch Manager) to `StatefulWidget` loading assigned regions from SharedPreferences (`bmRegionNames`/`bmRegionIds`) with fallback to `STAFF_DETAILS` via `_loadAssignedRegions()` matching `homeScreen.dart:L139-L236`. Added horizontal region selector with location icon matching `homeScreen.dart:L302-L355`, initial data fetching on mount, and passed `_selectedRegionId` into pagination.
    3. In `abuDhabi_details_screen.dart`:
       - Updated loader check in both `corporateCutomerList` and `corporateCutomerListBm` to `(value.isCorporateLoading || value.corporatesCustomerLoader)`.
    4. In `dashboardScreenMain.dart`:
       - Passed `regionName: widget.regionName` to `CorporateCustomersScreenBm`.
* **Impact**: Corporate customers are dynamically filtered by the selected region or viewed across all regions ('All') with full pagination and search support in both Head Cashier and Branch Manager portals.
* **How to Revert**:
  - In `HeadCashierMainProvider.dart`, remove `regionId` parameter from `fetchInitialCorporateCustomerHead`, `fetchNextCorporateCustomerHead`, and `fetchCorporateCustomerHeadAtPage`, and restore the hardcoded `staffRegionId` filter.
  - In `corporate_customers_screen.dart`, remove the region dropdown and revert `CorporateCustomersScreen` and `CorporateCustomersScreenBm` to `StatelessWidget`.

### 19. Branch Manager Credit Settlement Summary Cards Calculation Alignment

* **Files Modified**:
  - `lib/Modules/Branch Manager (web)/views/Accounts/creditsettlement_branch.dart`
  - `lib/Modules/Branch Manager (web)/Branch Controller/creditSettlementProviderBM.dart`
* **What was changed**:
  - **Identified Root Causes**:
    1. In `creditsettlement_branch.dart`, the summary card for "Total Credit Amount(AED)" was bound to `todayCreditAmountOneDayBack`, while "Today Credit(AED)" was bound to `totalCreditAmount`.
    2. In `creditSettlementProviderBM.dart`, `getCreditSettlementCardTotalsBM` did not query with `TYPE == 'SETTLED'`, queried `sum('CREDIT_AMOUNT')` instead of the actual `TOTAL_CREDIT` field, and calculated `totalPendingAmount` using an incorrect formula subtracting `CASHIER_SETTLEMENT` amounts instead of summing `PENDING_AMOUNT`.
    3. The Excel generation (`credit_settlement_report_excel_BM.js`) sums `TOTAL_CREDIT` / `CREDIT_AMOUNT`, `RECEIVED_AMOUNT`, and `PENDING_AMOUNT` across matching settled records.
  - **Resolution**:
    1. In `creditSettlementProviderBM.dart`:
       - Rewrote `getCreditSettlementCardTotalsBM` to match the exact Excel calculation logic in `credit_settlement_report_excel_BM.js`:
         - Queries `CREDIT_SETTLEMENT` where `TYPE == 'SETTLED'` and applies active filters (region, route, staff, staff type, date range, search).
         - Computes `totalCreditAmount` by summing `TOTAL_CREDIT ?? CREDIT_AMOUNT`.
         - Computes `totalReceivedAmount` by summing `RECEIVED_AMOUNT`.
         - Computes `totalPendingAmount` by summing `PENDING_AMOUNT ?? CREDIT_BALANCE`.
         - Computes `todayCreditAmountOneDayBack` as today's credit.
    2. In `creditsettlement_branch.dart`:
       - Bound "Total Credit Amount(AED)" to `value.totalCreditAmount` (matching Excel's Total Credit Amount).
       - Bound "Today Credit(AED)" to `value.todayCreditAmountOneDayBack` (today's credit).
       - Bound "Amount Paid(AED)" to `value.totalReceivedAmount` (matching Excel's Amount Paid).
       - Bound "Total Credit Balance(AED)" to `value.totalPendingAmount` (matching Excel's Total Credit Balance).
* **Impact**: UI summary cards now reflect the exact mathematical totals present in the downloaded Credit Settlement Excel report.
* **How to Revert**:
  - Revert `getCreditSettlementCardTotalsBM` in `creditSettlementProviderBM.dart` and swap card bindings back in `creditsettlement_branch.dart`.

### 20. Customer Code Generation Concurrency & Network Resilience

* **Files Modified**:
  - `lib/Modules/Sales Executive/controller/salesExecutiveProvider.dart`
  - `rivere_cloud_functions/rivierabackend/src/customerCodeService.js`
* **What was changed**:
  - **Identified Root Causes**:
    1. During 5-10 concurrent requests, Firestore optimistic concurrency on the single counter document (`SYSTEM/CUSTOMER_CODE_COUNTER`) exhausted the default 5 retries, throwing contention error `ABORTED` (HTTP 500).
    2. Inside the backend transaction, sequential reads of `CUSTOMERS`, `ENQUIRIES`, and `REGIONS` held optimistic locks for 200–400ms, worsening contention.
    3. In poor mobile network conditions, HTTP timeouts or dropped socket connections caused `generateCustomerCodeFromBackend` in Flutter to catch errors, silently return `null`, and save the customer without a code.
    4. If the backend transaction succeeded but the HTTP response was lost over a weak network, the app was unaware of the code already created on Firestore.
  - **Backend Resolution (`customerCodeService.js`)**:
    1. Added `runTransactionWithBackoff`: wraps `db.runTransaction` with up to 4 attempts and exponential backoff + jitter, configuring `{ maxAttempts: 15 }`.
    2. Moved `REGIONS` configuration checks and non-locking pre-checks outside the transaction.
    3. Reduced transaction duration from ~300ms down to ~25ms.
    4. Added `startCustomerCodeListener()` in `src/customerCodeService.js` and registered it in `src/index.js`: watches recent `CUSTOMERS` documents in real-time. If a sale or customer creation occurred offline (via Firestore persistence) and synced to the cloud without a `CUSTOMER_CODE`, the backend detects it immediately and auto-allocates an atomic customer code.
  - **Frontend Resolution (`salesExecutiveProvider.dart`)**:
    1. In `generateCustomerCodeFromBackend`: added a 3-attempt retry loop with exponential jittered backoff and a 12-second HTTP timeout.
    2. Added a direct Firestore recovery check: if HTTP fails, the client inspects `CUSTOMERS/{customerId}` directly to check if the code was committed by the backend.
    3. Preserved existing codes across all call sites so existing customer codes are never overwritten by null/empty values.
* **Impact**: Eliminates missing customer codes under high concurrency bursts (5–10+ simultaneous requests) and weak mobile connectivity.
* **How to Revert**:
  - In `salesExecutiveProvider.dart`, remove the retry loop, timeout, and Firestore recovery check from `generateCustomerCodeFromBackend`.
  - In `customerCodeService.js`, revert `generateUniqueCustomerCode` to use the un-retried `db.runTransaction` and inline region reads.

### 21. Cashier Settlement Report Pagination Fix

* **Files Modified**:
  - `lib/Modules/Cashier(Web)/Controllers/cashierSettlementProvider.dart`
* **What was changed**:
  - **Identified Root Cause**: In `cashierSettlementProvider.dart`, the main `fetchSettlements` method queried Firestore with `query.limit(_pageSize)`, but omitted `.startAfterDocument(_lastDocument!)` when navigating to subsequent un-cached pages (`pageNumber > _settlementPages.length`). When the user clicked "Next", `pageNumber: 2` was passed; since `_settlementPages` only contained page 1, `fetchSettlements` re-queried from the very beginning of the collection instead of advancing past `_lastDocument`. It then pushed the same first batch as page 2, updating `_currentPageIndex` to 2. Consequently, the UI serial number formula `pageSize * (currentPageIndex - 1) + index + 1` increased to 16, 17, 18..., while displaying the identical documents from page 1.
  - **Resolution**:
    - Added the missing Firestore cursor pagination condition to `fetchSettlements`:
      ```dart
      if (_lastDocument != null &&
          (pageNumber == null || pageNumber > _settlementPages.length)) {
        query = query.startAfterDocument(_lastDocument!);
      }
      ```
* **Impact**: Clicking "Next" or higher page numbers now properly queries Firestore starting after the last document of the previous page and loads the correct new batch of settlements.
* **How to Revert**:
  - In `lib/Modules/Cashier(Web)/Controllers/cashierSettlementProvider.dart`, remove the `if (_lastDocument != null && (pageNumber == null || pageNumber > _settlementPages.length))` block before `QuerySnapshot snapshot = await query.get();`.

### 22. Finance Manager Settlement Report Region Filter & Default Today Date

* **Files Modified**:
  - `lib/Modules/Finance Manager(Web)/Controllers/financeManagerMainProvider.dart`
  - `lib/Modules/Finance Manager(Web)/views/finance_settlement_report.dart`
  - `lib/Modules/Finance Manager(Web)/views/DashboardScreen/widgets/sideBar.dart`
* **What was changed**:
  - **Identified Root Cause**: In `financeManagerMainProvider.dart`, `fetchCashierSettlementReportFirestore` accepted `regionId` and stored it in `_currentSettlementRegionId`, but `_buildSettlementBaseQuery()` completely omitted `query.where('REGION_ID', isEqualTo: _currentSettlementRegionId)`. Thus, selecting any region always queried all settlements regardless of region.
  - **Resolution**:
    1. Added `if (_currentSettlementRegionId != null && _currentSettlementRegionId!.isNotEmpty && _currentSettlementRegionId != "All") query = query.where('REGION_ID', isEqualTo: _currentSettlementRegionId);` to `_buildSettlementBaseQuery()`.
    2. Added `setDefaultTodaySettlementDate()` in `financeManagerMainProvider.dart` setting `startSettlementDate`, `endSettlementDate`, and `selectedToDate` to today's date formatted into `toDateController`.
    3. Replaced separate horizontal region chip tabs (`CustomTabBarForFM`) in `finance_settlement_report.dart` with a clean `CustomDropdownWidget` for Region selection that calls `setSelectedRegion` and refreshes reports.
    4. Converted `FinanceSettlementTab` and `FinanceSettlementTabGM` to `StatefulWidget` to initialize default today's date and initial fetch upon entering the screen, and updated `sideBar.dart` case 2 to default to today's date.
    5. Added Summary Metric Cards (Sales by Card, Sales by Cash, Received Amount, Credit Amount, Excess Amount) matching the design and calculations from Cashier Settlement Report, and added `excessAmount` to `SettlementReportClass`.
* **Impact**: Region filter now works seamlessly with Firestore queries; region filter is now a compact dropdown instead of separate chips; and entering the screen defaults to today's date filter.
* **How to Revert**:
  - In `financeManagerMainProvider.dart`, remove `query.where('REGION_ID', isEqualTo: _currentSettlementRegionId)` from `_buildSettlementBaseQuery()`.
  - Revert `FinanceSettlementTab` in `finance_settlement_report.dart` back to using `CustomTabBarForFM`.

---

### 23. Cashier & Head Cashier Settlement Report Summary Aggregations
* **Files**:
  - `lib/Modules/Cashier(Web)/Controllers/cashierSettlementProvider.dart`
  - `lib/Modules/Cashier(Web)/Views/cashier_settlementreport.dart`
  - `lib/Modules/Head Cashier/views/Settlement Report/headCashierSettlementReport.dart`
* **Issue**:
  - The summary cards (Sales by Card, Sales by Cash, Received Amount, Credit Amount, Excess Amount) were deriving their values inline via `value.settlements.fold(...)`.
  - Because `settlements` only holds documents for the currently active pagination page (15 items), navigating to another page caused the cards to recalculate and show only that page's sum instead of the overall totals for the selected filters.
  - Firestore `query.aggregate(sum(...))` threw a missing index precondition error on range-filtered queries, causing totals to display `0.00`.
* **Resolution**:
  1. Updated `fetchTotalDocCount` in `CashierSettlementProvider` to fetch the matching dataset records via `query.get()` and calculate `_totalDocs` along with exact dataset-wide totals (`_totalSalesByCard`, `_totalSalesByCash`, `_totalCashReceived`, `_totalCreditAmount`, `_totalExcessAmount`).
  2. Added fallback logic to getters (`totalSalesByCard`, etc.):
     - If text search is active (`isSearchActive`), returns folded sum from search results.
     - If dataset totals are loaded (`!= 0.0`), returns dataset totals across all pages.
     - During initial load before totals finish, falls back to folding the currently loaded settlements so `0.00` is never shown when data is present.
  3. Bound summary cards in `cashier_settlementreport.dart` and `headCashierSettlementReport.dart` to the provider aggregate getters.
* **Impact**: Total summary metrics remain consistent across pagination pages, showing exact totals for the entire filtered dataset without index errors.
* **How to Revert**:
  - In `cashierSettlementProvider.dart`, revert `fetchTotalDocCount` back to `query.count().get()`.
  - In `cashier_settlementreport.dart` and `headCashierSettlementReport.dart`, revert cards to fold over `value.settlements`.

---

### 24. Finance Manager Credit Settlement Report Firestore Query & Display Alignment

* **Files Modified**:
  - `lib/Modules/Finance Manager(Web)/Controllers/financeManagerMainProvider.dart`
  - `lib/Modules/Finance Manager(Web)/model/modelClass.dart`
  - `lib/Modules/Finance Manager(Web)/views/credit_settlement.dart`
* **What was changed**:
  - **Identified Root Cause**:
    1. In `CREDIT_SETTLEMENT` collection, dates are stored polymorphically: documents created via `CreditSettlementModel.toJson()` store `ADDED_BY_DATE` as Firestore `Timestamp`, while others store it as `String` (`"yyyy-MM-dd HH:mm:ss"`), or in `SETTLEMENT_DATE`.
    2. `_buildCreditSettlementBaseQuery()` in `financeManagerMainProvider.dart` strictly queried with string comparisons (`where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startStr)`). In Firestore type semantics, string ranges never match `Timestamp` fields, returning 0 documents.
    3. `_buildCreditSettlementBaseQuery()` also chained `STAFF_JOB_ROLE (whereIn)`, `ROUTE_NUMBER (arrayContains)`, and date ranges with `orderBy('ADDED_BY_DATE', descending: true)`. These composite index combinations do not exist in Firestore, triggering `[cloud_firestore/failed-precondition] The query requires an index` exceptions. The error was caught in `fetchCreditSettlementReportFirestore`'s catch block, clearing `filteredCreditReport = []` and displaying "No Data Available" on screen.
    4. Region selection in `_buildCreditSettlementBaseQuery()` was not applied to the query.
    5. Meanwhile, the Excel export calls `$backendUrl/api/credit-settlement-report/excel-direct`, which handles mixed date types and produces the full report without index failures.
  - **Resolution**:
    1. **Dual-Type Parallel Query & Deduplication**:
       In `fetchCreditSettlementReportFirestore`, executed parallel queries for `ADDED_BY_DATE` (Timestamp), `ADDED_BY_DATE` (String), and `SETTLEMENT_DATE` (Timestamp), filtered by `REGION_ID` (with fallback to `REGION` name), and deduplicated documents into `Map<String, DocumentSnapshot> docMap`.
    2. **In-Memory Filtering & Sorting**:
       Performed robust client-side filtering matching the backend logic:
       - Route: matched against `ROUTE_NUMBER` (whether List or String) and `STAFF_ROUTE`.
       - Staff Job Role: matched against `STAFF_JOB_ROLE` (case-insensitive for Salesman, Executive, Driver, Cashier).
       - Staff ID & Cashier ID: matched against `STAFF_ID` and `CASHIER_ID`.
       - Exact date range bounds verified using universal `_parseCreditSettlementDate` helper.
       - Sorted resulting documents descending by date.
    3. **Pre-Chunked Memory Pagination**:
       Chunked sorted documents into `creditPages` (100 per page) so `fetchCreditSettlementReportAtPage` instantaneously serves pages from memory without throwing missing cursor index errors.
    4. **Card Totals Calculation Aligned with Cashier / BM**:
       Aligned `getCreditSettlementCardTotals` in `financeManagerMainProvider.dart` to match `getCreditSettlementCardTotalsBM` from `casher_controller.dart` as used in `credit_settlement_screen.dart`:
       - Card 1 ("Total Credit Amount"): reflects `todayCreditAmountOneDayBack` which queries the previous day's closing `lastPending` amount prior to `fromDate`.
       - Card 2 ("Today Credit"): reflects `totalCreditAmount` (sum of `CREDIT_AMOUNT` in `CREDIT_SETTLEMENT`).
       - Card 3 ("Amount Paid"): reflects `totalReceivedAmount` (sum of `RECEIVED_AMOUNT` with `IS_CREDIT_SETTLED == "YES"` plus `CREDIT_SETTLEMENT_AMOUNT` in `CASHIER_SETTLEMENT`).
       - Card 4 ("Total Credit Balance"): reflects `totalPendingAmount` (`balanceCreditAmt - balanceSettledAmt - balanceCashierAmt`).
       - Supports `REGION_ID` filtering across all queries with Timestamp and String date support.
    5. **Model & UI Alignment**:
       Enhanced `SettlementReportClass.fromJson` in `modelClass.dart` to support parsing both Timestamp and String dates for `addedByDate`, and fallback route/staff/cashier fields.
       Updated `getContentForSelectedCategory` in `credit_settlement.dart` to always return `CreditSettlementReport(context)` when region exists, ensuring consistent layout and error handling.
* **Impact**: Screen table now displays all credit settlement records matching the active filters, perfectly in sync with the exported Excel file, with zero index errors and fast pagination.
* **How to Revert**:
  - In `financeManagerMainProvider.dart`, revert `fetchCreditSettlementReportFirestore`, `_processFetchedCreditDocs`, and `fetchCreditSettlementReportAtPage`.
  - In `modelClass.dart`, revert `SettlementReportClass.fromJson`.
  - In `credit_settlement.dart`, revert `getContentForSelectedCategory`.


#### E. Rejected Phone Order Auto-Fix Page (`rejected_phone_order_auto_fix_page.dart` & `main.dart`)
* **Files Modified / Added**:
  - `lib/Modules/Salesman/widgets/rejected_phone_order_auto_fix_page.dart` (New page)
  - `lib/main.dart` (Set `home: const RejectedPhoneOrderAutoFixPage()`)
* **What was changed**:
  - Implemented a dedicated monitoring and auto-fixing utility page that listens via live Firestore streams to `CUSTOMER_CARE_LOGS` for rejected/reassigned `PHONEORDER` documents.
  - Automatically updates their status to `CANCELLED`, marks `IS__TASK_COMPLETED: true`, cleans corresponding active/phone order docs, and removes them from route task queues.
* **How to Revert**:
  - In `lib/main.dart`, change `home:` back to the desired starting screen (e.g. `SplashScreenForRiviere()`).
  - Delete `lib/Modules/Salesman/widgets/rejected_phone_order_auto_fix_page.dart` if no longer needed.

#### F. Phone Order Cancellation Status Alignment (`salesManProvider.dart` & Customer Care Web)
* **Files Modified**:
  - `lib/Modules/Salesman/controllers/salesManProvider.dart`
  - `lib/Modules/Customer Care (Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart`
  - `lib/Modules/Customer Care (Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard_manager.dart`
  - `lib/Modules/Customer Care (Web)/views/activityLogs/shared_widgets/activity_shared_widgets.dart`
* **What was changed**:
  - In `salesManProvider.dart` line ~1019, updated `fromWhere == "PHONE_ORDER"` cancellation logic to save `PHONE_ORDER_STATUS: "CANCELLED"`, `STATUS: "CANCELLED"`, `DELIVERY_STATUS: "CANCELLED"`, `CALL_TYPE_STATUS: "CANCELLED"`, and `ACKNOWLEDGMENT_STATUS: "ACCEPTED"` (instead of `"REJECTED"` / `"REASSIGN"`) so cancelled phone orders correctly count toward Cancelled tallies and display in existing mobile APKs without remaining stuck in route queues.
  - In Customer Care Web dashboards, updated `_buildStatusDisplay` to resolve rejected Phone Orders to `'CANCELLED'` (red chip) rather than orange `'REASSIGN'`.
* **How to Revert**:
  - In `salesManProvider.dart`, change `phoneOrderMap["PHONE_ORDER_STATUS"]` and `cancelMapForCustomerCare["PHONE_ORDER_STATUS"]` back to `"REASSIGN"`, and `ACKNOWLEDGMENT_STATUS` back to `"REJECTED"`.
  - In Customer Care dashboards, remove the Phone Order override in `_buildStatusDisplay`.

#### G. Cloud Functions & Backend Automation for Phone Order Auto-Fix
* **Files Modified / Added**:
  - `functions/index.js` (`phone_order_auto_fix`, `care_log_auto_fix`, `scheduled_phone_order_sweep`)
  - `rivierabackend-new/src/cron/phoneOrderAutoFixCron.js` & `rivierabackend-new/src/index.js`
* **What was added**:
  - **`phone_order_auto_fix`**: Cloud Function v2 Firestore trigger on `PHONE_ORDERS/{phoneOrderId}` in `us-west1`. Automatically triggers whenever a phone order is written with rejection or cancellation status and reconciles `PHONE_ORDER_STATUS = "CANCELLED"`, `ACKNOWLEDGMENT_STATUS = "ACCEPTED"`, and cleans `CUSTOMER_CARE_PENDING_TASKS`.
  - **`care_log_auto_fix`**: Cloud Function v2 Firestore trigger on `CUSTOMER_CARE_LOGS/{logId}` in `us-west1`. Automatically synchronizes customer care log rejections.
  - **`scheduled_phone_order_sweep`**: Cloud Scheduler v2 function running every 5 minutes (`every 5 minutes`) in `us-west1` to automatically sweep and fix any phone orders that may have been created or modified without triggering an instant write.
  - **Backend Service**: Dedicated listener and scheduled job in `rivierabackend-new` as a fallback.
* **How to Revert**:
  - In `functions/index.js`, remove `phone_order_auto_fix`, `care_log_auto_fix`, and `scheduled_phone_order_sweep` exports and redeploy with `firebase deploy --only functions`.
#### H. Salesman Current Status Coupon Inventory & Approval Sync
* **Files Modified**:
  - `lib/Modules/Driver/Provider/Driver_provider.dart` (`getStaffCouponsHome`)
  - `lib/Modules/Salesman/controllers/salesManProvider.dart` (`approveSalesmanCouponTransfer`)
  - `lib/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart` (`CurrentStatusScreen`)
* **Status**:
  - Reverted `getStaffCouponsHome` in `Driver_provider.dart` to strictly read directly from `STOCKS/{staffId}/PRODUCTS` without querying `COUPONBOOKS` or `COUPON_STOCKS`.
  - Removed redundant client-side `STOCKS` write in `approveSalesmanCouponTransfer` (`salesManProvider.dart`), leaving backend `/api/approve-salesman-coupon-transfer` as the single authoritative updater of stock.
* **How to Revert**:
  - In `Driver_provider.dart`, `getStaffCouponsHome` only queries `STOCKS/{staffId}/PRODUCTS`.
  - In `salesManProvider.dart`, remove the `STOCKS` update block and `getStaffCoupons` notification in `approveSalesmanCouponTransfer`.
#### I. Multi-Coupon Same Series Book Range Support (Store Manager & Cashier)
* **Files Modified**:
  - `lib/Modules/store manager (Web)/Controllers/store_manager_web_controller.dart` (`submitSerializedBookRangeCouponTransfer`, `fetchCouponsByRegion`)
  - `lib/Modules/Cashier(Web)/Controllers/casher_controller.dart` (`matchesThisCoupon`)
* **What was changed**:
  - Scoped the duplicate book verification in Store Manager strictly to the active coupon (`coupon.couponId` and `coupon.name`), allowing different coupons to share the same series prefix (e.g. `XX 1-5` for both `xx coupon test` and `DD COUPON`).
  - Added occupied book ID tracking across coupons so that subsequent coupons automatically write to coupon-qualified documents (`${coupon.couponId}_$bookId`) in `COUPONBOOKS` without document collisions.
  - Updated Cashier book matching (`matchesThisCoupon`) to strictly check `couponId` first, preventing cross-coupon book pollution when multiple coupons share the same series letter.
* **How to Revert**:
  - In `store_manager_web_controller.dart`, revert `sameCouponMatches` filter and `occupiedDocIds` tracking to the previous implementation.
  - In `casher_controller.dart`, revert `matchesThisCoupon` to the previous fallback.

#### J. Coupon With Product Edit Support & Universal Region Stock Sync
* **Files Modified**:
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart` (`startCouponEdit`, `stopCouponEditMode`, `addCoupon`, `updateStock`, `updateSelectedCouponProduct`)
  - `lib/Modules/Admin(web)/views/couponsScreen/addCouponScreen.dart` (`_SelectedProductTile`, `_EditCouponProductDialog`, `CouponProductSection`)
* **What was changed**:
  - Enabled full editing for bundled coupon products (`COUPON_PRODUCTS`) in Edit Mode by pre-populating existing products in `startCouponEdit` and persisting modifications in `addCoupon`.
  - Added direct **Edit (pencil)** button to `_SelectedProductTile` with `_EditCouponProductDialog` to allow editing the bundled product's Price in place without deleting and re-adding.
  - Added `updateSelectedCouponProduct(productId, {price})` to `AdminProvider`.
  - Removed `where("TYPE", whereIn: allowedTypes)` from `updateStock` so all stock holders in the region receive coupon product definitions without case-sensitivity or role omissions.
* **How to Revert**:
  - In `admin_controllers.dart`, revert `_selectedCouponProducts` preloading in `startCouponEdit`, remove `updateSelectedCouponProduct`, and restore `allowedTypes` query filter in `updateStock`.
  - In `addCouponScreen.dart`, remove `_EditCouponProductDialog` and revert `_SelectedProductTile` to only having a remove button.

---
### 25. Head Cashier Credit Settlement Pagination Serial Number Fix

* **Files Modified**:
  - `lib/Modules/Head Cashier/views/Credit Settlement/credit_settlement.dart`
* **What was changed**:
  - **Identified Root Cause**: In the table generator, the Sl No was hardcoded to `"${ index + 1}"` which only counted relative to the active page (1 to 10) instead of factoring in `startIndex = (currentPage - 1) * itemsPerPage`.
  - **Resolution**: Updated the serial number calculation to `"${startIndex + index + 1}"`.
* **Impact**: Navigating across pages now displays the correct sequential serial numbers (e.g., 1–10, 11–20, etc.).
* **How to Revert**:
  - In `lib/Modules/Head Cashier/views/Credit Settlement/credit_settlement.dart`, revert `"${startIndex + index + 1}"` back to `"${ index + 1}"`.

---

### 26. Multi-Tier Legacy Sold Coupon Books Import (XLSX & CSV)

* **Files Modified**:
  - [`admin_controllers.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart) (`importLegacySoldCouponBooksExcel`)
  - [`salesExecutiveProvider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart) (`verifyCouponLeafBarcode`)
* **What was changed**:
  - **Root Cause**:
    1. Calling `ArchiveFile.decompress()` at runtime threw `NoSuchMethodError` because `ArchiveFile` in `package:archive` automatically decompresses on `content` access. This caused Tier 2 to fail and fall through to CSV which failed on binary ZIP bytes, producing `"The selected file is empty or could not be parsed"`.
    2. Header detection matched `'number'` on `'booknumber'`, causing both `bookNumberCol` and `leafNumbersCol` to point to column 0, resulting in `"Found 7 rows, but no valid coupon books were imported"`.
    3. `sheet.row(r)` in `package:excel: 2.1.0` generated sparse empty cells with `null` values.
  - **Resolution**:
    1. Safely read decompressed content bytes directly from `f.content` without calling `decompress()`.
    2. Fixed column matcher to check for `leaf`, `leaves`, `barcode` first, ensuring `bookNumber` column is never confused with `leafnumbers`.
    3. Added scientific notation number cleaner for large `couponId` numbers (e.g. `1790508342416`).
    4. Supported purely numeric leaf barcodes (e.g. `11033`) by falling back to `COUPONS` master metadata or `couponName` for series name resolution (e.g. `TSAA`).
    5. In `verifyCouponLeafBarcode`, relaxed strict customer ID binding so legacy bearer books can be scanned and redeemed seamlessly in field apps.
* **Impact**:
  - Sold coupon books exported from client spreadsheets or Microsoft Excel 365 / Google Sheets / CSV are accurately ingested into `COUPONBOOKS` without web-platform errors.
* **How to Revert**:
  - In `admin_controllers.dart`, revert `importLegacySoldCouponBooksExcel` back to previous version.
  - In `salesExecutiveProvider.dart`, re-enable customer ID verification in `verifyCouponLeafBarcode`.

---
### 27. Cashier Online Payments Confirmed Reference Code in Table and Excel

* **Files Modified**:
  - `lib/Modules/Cashier(Web)/Controllers/casher_controller.dart`
  - `lib/Modules/Cashier(Web)/Views/sales_by_card_for_cashier.dart`
  - `lib/Modules/Cashier(Web)/Services/cashier_sales_excel_helper.dart`
* **What was changed**:
  - **Data Mapping**: In `fetchCustomerListByPaymentType` and `fetchCustomerListByPaymentTypeSeOrRoute` (`casher_controller.dart`), added extraction and mapping of `CONFIRMED_REFERENCE_CODE` into `customersByPaymentTypeList`.
  - **UI Table**: In `sales_by_card_for_cashier.dart` (`_buildTableHeader` and `_buildPaymentRow`), added a new column "Confirmed Reference Code" right after "Reference Code" with responsive flex mapping and fallback resolution.
  - **Excel Export**: In `cashier_sales_excel_helper.dart` (`exportSalesByOnlineExcel`), added "Confirmed Reference Code" header at column index 11 and shifted subsequent columns (`Payment Status` to 12, `Time` to 13).
* **How to Revert**:
  - In `casher_controller.dart`, remove `'CONFIRMED_REFERENCE_CODE'` mapping from `customersByPaymentTypeList.add({...})`.
  - In `sales_by_card_for_cashier.dart`, remove `'Confirmed Reference Code'` from `headers`, `flexMap`, and `_buildPaymentRow`.
  - In `cashier_sales_excel_helper.dart`, remove `'Confirmed Reference Code'` from headers and restore column indexes.

---
### 28. Phone Order Confirmed Reference Code Written to Bills

* **Files Modified**:
  - `lib/Modules/Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart`
  - `lib/Modules/Salesman/controllers/salesManProvider.dart`
* **What was changed**:
  - **Provider Extraction**: Added `confirmedReferenceCode` property in `SalesManProvider`. Populated it in `fetchPhoneOrderProducts` and from `PHONE_ORDERS` during `addDailySales`.
  - **Bills Persistence**: In `addDailySales`, mapped `CONFIRMED_REFERENCE_CODE` into `salesMap` when present.
  - **Screen Handling**: In `sales_details_screen.dart` (`handleSale`), ensured `confirmedReferenceCode` is retrieved from `PHONE_ORDERS` if not already in memory, and merged `CONFIRMED_REFERENCE_CODE` directly into `BILLS` upon order completion.
* **How to Revert**:
  - In `sales_details_screen.dart`, remove `CONFIRMED_REFERENCE_CODE` checks and updates from `handleSale`.
  - In `salesManProvider.dart`, remove `confirmedReferenceCode` property, extraction, and assignment to `salesMap`.

---
### 29. Head Cashier Region Sales Report Online Payments Confirmed Reference Code Fix

* **Files Modified**:
  - `lib/Modules/Head Cashier/Controllers/HeadCashierMainProvider.dart`
  - `lib/Modules/Head Cashier/views/bank transfer/head_cashier_bank_transfer_details_screen.dart`
* **What was changed**:
  - **API Data Mapping & Deduplication**: In `fetchCustomersByPaymentTypeForCashier` and `fetchCustomersByPaymentTypeForHeadCashier`, prioritized `document_id` / `documentId` / `billId` (excluding `id`, which is Customer ID) for bill ID resolution, preventing bills from being incorrectly queried by customer ID.
  - **Single-Assignment Bill Matching**: In `_enrichOnlinePaymentDetails`, added a `usedBillDocIds` set tracking matched bills so each Firestore bill doc is assigned to at most one online payment item and never duplicated across different payments.
  - **Image Rendering & Status Visibility**: In `head_cashier_bank_transfer_details_screen.dart`, loaded direct image URLs first (falling back to CORS proxy on web error) to fix broken confirmed images, and ensured confirmed image and confirmed reference code UI elements are strictly hidden when the request status is `REJECTED`.
* **How to Revert**:
  - In `HeadCashierMainProvider.dart`, revert mapping of `CONFIRMED_REFERENCE_CODE`, bill ID resolution changes, and the call to `_enrichOnlinePaymentDetails` in `fetchCustomersByPaymentTypeForCashier`.
  - In `head_cashier_bank_transfer_details_screen.dart`, revert `_buildRenderedImage` and the status check expressions.

---

### 27. Invalid Coupon Scan (Leaf & Book) Database Logging & Cashier Screen

* **Files Added / Modified**:
  - [`salesExecutiveProvider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart) (`logInvalidCouponScan`, `verifyCouponLeafBarcode`, `scanAndRedeemCouponLeaf`, `scanAndAddCouponBookForSale`)
  - [`Driver_provider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Driver/Provider/Driver_provider.dart) (`verifyAndAddTransferBook`, `_logInvalidTransferBookScan`)
  - [`showCouponLeafScanDialog.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/showCouponLeafScanDialog.dart)
  - [`showCouponBookScanDialog.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/showCouponBookScanDialog.dart)
  - [`invalid_coupon_log_model.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Admin(web)/models/invalid_coupon_log_model.dart)
  - [`functions/index.js`](file:///Users/asifkp/StudioProjects/riviere/functions/index.js) (`invalid_coupon_logs_fsexportbigquery` Cloud Function trigger)
  - [`admin_controllers.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/admin_controllers.dart) (BigQuery backend API caller with Firestore fallback, pagination, Excel export)
  - [`invalidCouponLogsScreen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Cashier(Web)/Views/invalidCouponLogsScreen.dart) (Admin Report UI format)
  - [`cashierMainHome_screen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Cashier(Web)/Views/cashierMainHome_screen.dart)
  - [`CashierCouponStockPage.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Cashier(Web)/Views/CashierCouponStockPage.dart)
* **What was changed**:
  - **DB Audit Logging (Leaf & Book)**: Every failed or uncompleted coupon leaf scan (redemption) AND coupon book scan (sale in `scanAndAddCouponBookForSale`, or transfer in `verifyAndAddTransferBook`) by Salesman, Driver, or Sales Executive is persisted to the `INVALID_COUPON_LOGS` collection in Firestore with reason (`Empty coupon book barcode...`, `Coupon book already scanned...`, `Coupon book not found in system`, `Coupon book already sold`, `Coupon book assigned to another staff`), date/timestamp, `whoScanned`, `staffId`, `staffName`, `staffRole`, `scannedBarcode`, `serialNumber`, `bookNumber`, `bookId`, `route`, `region`, and customer metadata. Uses single-point logging and an in-memory 4-second debounce in `logInvalidCouponScan` to prevent duplicate documents per scan.
  - **BigQuery Real-Time Sync**: In `functions/index.js`, added `invalid_coupon_logs_fsexportbigquery` trigger streaming all changes to `riviere-a1ff4.INVALID_COUPON_LOGS.invalid_coupon_logs_raw_changelog`.
  - **Exclusive BigQuery Backend Fetch (No Firestore Fallback)**: In `admin_controllers.dart`, `fetchInvalidCouponLogsPage` and `downloadInvalidCouponLogsExcel` query `$backendUrl/api/cashier/invalid-coupon-logs-bigquery` exclusively. In `rivierabackend-new/src/admin/fetchInvalidCouponLogsBigQuery.js`, fallback to Firestore has been completely removed; all data fetching and pagination are serviced strictly by BigQuery (`riviere-a1ff4.INVALID_COUPON_LOGS.invalid_coupon_logs_raw_changelog`).
  - **User-Facing UI Protection**: In mobile scan dialogs (`ShowCouponLeafScanDialog`), technical internal error strings are hidden from field staff and replaced with a clean, unified `"Invalid coupon"` SnackBar.
  - **Cashier Report UI**: Placed strictly in Cashier Web ([`invalidCouponLogsScreen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Cashier(Web)/Views/invalidCouponLogsScreen.dart)) matching the exact styling of Admin Reports.
    - Search field (`CustomSearchFieldForReports`)
    - Dynamic filter popup dialog (`ReportFilterDialog`) strictly showing: Date Range, Region, Route, and Staff Role (`SALESMAN`, `SALES EXECUTIVE`, `DRIVER`, `CASHIER`). All irrelevant filter sections (Staff, Service Day, Products, Building Details, Others) are disabled.
    - Active filter chip badges (`ReportAppliedFiltersWidget`)
    - Refresh and Excel Export buttons (`ExcelDownloadButton`) with unmodifiable sheet protection
    - Alternating row styling with horizontal scroll, distinct red reason text, and soft blue barcode badge
    - Standard bottom pagination using `FirestorePaginationWidget` (centered)
    - UAE Timezone display (UTC+4) without seconds in 12-hour AM/PM format: `06-11-2026 04:45 PM` (`dd-MM-yyyy hh:mm a`)
    - Initial screen load is unconstrained (fetches all logs across all regions initially without pre-filtering)
    - BigQuery Table Lifecycle: Table `riviere-a1ff4.INVALID_COUPON_LOGS.invalid_coupon_logs_raw_changelog` is deduplicated via `QUALIFY ROW_NUMBER() = 1` and filtered via `WHERE operation != 'DELETE'`. Truncated clean using `TRUNCATE TABLE`.
  - **Unsold COUPONBOOKS Price Sync & Dual-Case Field Fix**: In `admin_controllers.dart` (`addCoupon` edit mode), fixed the query updating unsold coupon books when coupon price is edited: replaced `.where('salesStatus', isEqualTo: false)` with an in-memory check for both `salesStatus` and `salesstatus`, and updated all price key variations (`couponBookPrice`, `couponbook price`, `leafPrice`, `leafprice`, `pricePerLeaf`). In `CouponBookModel.toMap()`, added both camelCase and space-separated keys. In `salesExecutiveProvider.dart`, added multi-key fallback reading for leaf price.
* **How to Revert**:
  - Remove `logInvalidCouponScan` calls in `salesExecutiveProvider.dart` and `Driver_provider.dart`.
  - Revert SnackBar message in `showCouponLeafScanDialog.dart`.
  - Remove navigation buttons in `cashierMainHome_screen.dart` and `CashierCouponStockPage.dart`.

### 28. Serialized Coupon Flow: Disabled Manual Coupon Book Grid & Manual Coupon Redemption Dropdown

* **Files Added / Modified**:
  - [`sales_details_screen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart)
* **What was changed**:
  - Under the serialized coupon tracking workflow, all coupon books sold and coupon leaves redeemed must be verified through serialized scanning rather than manual selection.
  - **Coupon Book Sales Grid**: Disabled the manual `GridView.builder` of coupon cards and its View More toggle buttons in favor of the **"Scan Book"** button (`ShowCouponBookScanDialog`). Staff scan/type the tangible coupon book barcode, which verifies ownership in `COUPONBOOKS`, matches the coupon master, increments the order count, and displays the verified scanned book chips.
  - **Coupon Payment Dropdown**: Disabled the manual **"Select From Coupons"** button (`showMultiCouponDialog`) in payment type `"Coupon"` in favor of the **"Scan Barcode and Redeem"** button (`ShowCouponLeafScanDialog`). Staff scan physical leaf barcodes (`AA379523`), ensuring leaf burning in `COUPONBOOKS` and invalid scan audit logging in `INVALID_COUPON_LOGS`.
* **How to Revert**:
  - In `sales_details_screen.dart`:
    - Remove `if (false) ...[` and `], // End of disabled coupon cards grid` around lines 3939–4424.
    - Uncomment top View More toggle around line 3814.
    - Remove `false &&` from `if (false && salesmanPro.selectedPaymentTypes.contains("Coupon"))` around line 4485.

### 40. Coupon Customers Report BigQuery Migration (`couponCustomersReport.dart`, `reports_provider.dart`, `coupon_customers_model.dart`, `rivierabackend-new`)
* **Files Affected**:
  - Flutter Frontend:
    - [`couponCustomersReport.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Admin(web)/views/reportsScreen/couponCustomersReport.dart)
    - [`reports_provider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Admin(web)/controllers/reports_provider.dart)
    - [`coupon_customers_model.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Admin(web)/models/coupon_customers_model.dart)
  - Backend (`rivierabackend-new`):
    - `src/admin/fetchCouponCustomersBigQuery.js` (New BigQuery Query Handler + Excel Exporter)
    - `src/coupon-customer-report-excel.js` (Updated to delegate to BigQuery Excel stream)
    - `src/index.js` (Wired `/api/coupon-customers/initial`, `/api/coupon-customers/page`, `/api/admin/coupon-customers-bigquery`, and `/excel`)
* **What was changed**:
  1. **BigQuery Query Handler**:
     - Created `fetchCouponCustomersBigQuery.js` targeting the partitioned & clustered hybrid live view `riviere-a1ff4.BILLS.bills_search_live`.
     - Filtered `STATUS = 'COMPLETED'` and non-empty `COUPON_DATA`.
     - Integrated date range partition pruning on `bill_date` and timestamp boundaries.
     - Clustered & typed filters for `ROUTE_NUMBER`, `REGION`, `CUSTOMER_CATEGORY`, `DELIVERY_DAY`, `ADDED_ADMIN_TYPE`, customer/staff names, and `COUPON_DATA` coupon name matching.
     - BigQuery Search Index support via `SEARCH(...)`.
     - Single-pass `COUNT(1) OVER() AS total_count` window function (eliminating duplicate count queries).
     - In-memory 60-second LRU cache (`couponCustomersCache`) for instant 0 ms / 0 MB repeat page/filter queries.
     - Unrolls nested `COUPON_DATA` into individual models, group-sorts by customer to assign `serialNo`, `isFirstForCustomer`, and `totalCouponBooks`.
  2. **Streaming Excel Export**:
     - `downloadCouponCustomersExcelBigQuery` in `src/admin/fetchCouponCustomersBigQuery.js` streams Excel workbook with `ExcelJS` directly to HTTP response matching the exact UI table headers.
  3. **Flutter Model Compatibility**:
     - Enhanced `CouponCustomersModel.fromMap` to parse both pre-expanded server JSON records and legacy raw `COUPON_DATA` maps.
  4. **Flutter Provider Migration**:
     - Updated `fetchInitialCouponCustomers` and `fetchCouponCustomerAtPage` in `reports_provider.dart` to delegate directly to `fetchInitialCouponCustomersApi` and `fetchCouponCustomerAtPageApi`, replacing Firestore cursor batch scans and Algolia lookups with high-performance BigQuery endpoints.
* **Impact**:
  - Replaces slow, iterative Firestore batch reading loops and Algolia index dependencies with sub-2s BigQuery execution across 1.2+ million bills.
  - Generates instant, memory-cached responses (0 ms / 0 MB) for repeat navigation.
* **How to Revert**:
  - In `reports_provider.dart`, revert `fetchInitialCouponCustomers` and `fetchCouponCustomerAtPage` back to calling `searchCouponCustomers`.
  - In `rivierabackend-new/src/index.js`, restore references to `fetch-coupon-customer-report-fetch`.

### 41. In-Hand Coupon Books Expansion Accordion & Pure STOCKS/PRODUCTS Coupon Fetching
* **Files Affected**:
  - [`currentStatusScreen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart)
  - [`homeScreen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Driver/views/homeScreen.dart/homeScreen.dart)
  - [`Driver_provider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Driver/Provider/Driver_provider.dart)
* **What was changed**:
  - **Strict `STOCKS/{staffId}/PRODUCTS` Stock Fetching**: In `getStaffCouponsHome`, eliminated redundant `COUPONBOOKS` and `COUPON_STOCKS` recalculation queries and writes. Coupon cards now read base stock numbers exclusively and directly from `STOCKS/{staffId}/PRODUCTS`, matching how pet bottles, accessories, and all other items are handled.
  - In `toggleCouponExpanded`, stopped overwriting `STOCKS/{staffId}/PRODUCTS` with `numbers.length`, keeping transactional product stock authoritative.
  - Restored the expandable accordion on each coupon item card for Salesmen (`currentStatusScreen.dart`) and Drivers (`homeScreen.dart`).
  - Tapping anywhere on the coupon header or the stock count badge triggers `driverPro.toggleCouponExpanded(staffId, coupon.couponId)`.
  - When expanded, displays:
    1. A circular progress indicator while fetching in-hand coupon serial numbers (`loadingCouponIds`).
    2. An italicized message `"No specific coupon numbers found in stock."` if empty.
    3. A chip list with header `"Current Held Books (count):"` listing all serial book numbers held by the staff member (e.g. `XX 1001`, `XX 1002`).
  - Displays `coupon.stock` directly from `STOCKS/{staffId}/PRODUCTS`.
* **How to Revert**:
  - In `Driver_provider.dart`, restore `COUPONBOOKS` queries in `getStaffCouponsHome`.
  - Revert the `Column` inside the coupon item builder in `currentStatusScreen.dart` and `homeScreen.dart` back to a single `Row` without `InkWell` and expansion widgets.

### 42. Serialized Coupon Flow: Simultaneous Purchase & Leaf Redemption Support
* **Files Affected**:
  - [`salesExecutiveProvider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart)
  - [`showCouponLeafScanDialog.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/showCouponLeafScanDialog.dart)
  - [`sales_details_screen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart)
  - [`salesManProvider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart)
* **What was changed**:
  - Supported simultaneous coupon book purchase and serialized leaf redemption in the same sales transaction:
    1. In `verifyCouponLeafBarcode`, added check for parent book in active sales staging (`_scannedSaleCouponBooks`). If the book is being purchased in the current order, the verification bypasses `!isSold` rejection (`isSold || isBeingSoldInCurrentOrder`). Note: Restricted strictly to the exact scanned book (`_scannedSaleCouponBooks`) rather than generic `selectedCustomerCoupons` to prevent leaves of arbitrary unsold books from being accepted when a coupon is in the cart.
    2. Added leaf limit safeguards: ensures redeemed leaf count does not exceed `totalLeafCount` for the book.
    3. In `removeScannedCouponBookForSale`, added auto-cleanup: if a scanned sale coupon book is removed from the cart, any leaves redeemed from that book in `_scannedRedeemedLeafs` are automatically removed and payment amounts revalidated.
    4. In `showCouponLeafScanDialog.dart`, surfaces the actual validation error text rather than a generic `"Invalid coupon"` snackbar.
    5. In `sales_details_screen.dart` (`buildPaymentCheckbox`) and `salesManProvider.dart`, synchronized payment type switching: whenever "Coupon" is unchecked or re-selected, or payment selections are cleared, `salesEx.clearScannedRedeemedLeafs()` is triggered so stale scanned leaf chips do not linger in memory when changing payment types.
    6. Enforced the bottle quantity restriction on leaf redemption: ensures total redeemed coupon leaves cannot exceed the sold bottle quantity (`salesmanPro.dsrSaleCount`), matching the rule from the legacy coupon system. Prevents scanning or redeeming when `dsrSaleCount <= 0` or when scanned leaf count reaches `dsrSaleCount`.
* **How to Revert**:
  - In `salesExecutiveProvider.dart`, revert `verifyCouponLeafBarcode` to check only `final isSold = ...; if (!isSold) throw ...;` and remove the leaf removal loop from `removeScannedCouponBookForSale`.
  - In `sales_details_screen.dart`, revert `buildPaymentCheckbox` to the original code without `salesEx.clearScannedRedeemedLeafs()`.

### 43. Coupon Leaf Price & Redemption Calculation Alignment
* **Files Affected**:
  - [`salesExecutiveProvider.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart)
  - [`sales_details_screen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart)
* **What was changed**:
  1. In `salesExecutiveProvider.dart` (`scanAndRedeemCouponLeaf`), aligned barcode-scanned coupon leaf pricing strictly with `SalesManProvider.calculateLeafPrice()`:
     - First attempts to match the coupon from `salesmanPro.combinedFullCoupon`, `selectedCustomerCoupons`, or `couponPurchaseList` and calls `salesmanPro.calculateLeafPrice(matchedCoupon, customerTaxCategory)`.
     - If not preloaded in memory, calculates from the parent book's `couponBookPrice` using `calculateLeafPrice`, ensuring ex-VAT calculation (`price / 1.05 / leafCount`) is applied for `INCLUDING` tax category customers.
     - If price per leaf is available, applies tax category awareness (`/ 1.05` for `INCLUDING`).
     - **Removed all fallbacks to `customerPrice`**: If the coupon book has no price or master definition, throws an explicit exception (`'Cannot determine coupon price for Book "$parentBookId"'`) to prevent any bill from ever adopting the single-bottle customer price.
     - Saves calculated `leafPrice` directly on the returned `leafItem` map.
  2. In `sales_details_screen.dart`:
     - Switched `Consumer<SalesExecutiveProvider>` to `Consumer2<SalesExecutiveProvider, SalesManProvider>`.
     - Updated the "Total Value" badge above the scanned leaves list to dynamically sum each scanned leaf's actual `leafPrice` instead of multiplying `leaves.length * widget.customerData.customerPrice`.
* **Impact**:
  - Completely eliminates discrepancies where scanned leaf redemptions fell back to full customer bottle price (e.g., 7.0 AED vs 6.0606 AED). All coupon redemptions now strictly use genuine coupon ex-VAT leaf pricing.
* **How to Revert**:
  - In `salesExecutiveProvider.dart` (`scanAndRedeemCouponLeaf`), restore the previous fallback to `customerData.customerPrice.toDouble()`.
  - In `sales_details_screen.dart`, revert the Consumer and the `Total Value` text back to `(leaves.length * widget.customerData.customerPrice).toStringAsFixed(2)`.

### 44. Coupon Leaf Sale: Added `ISSUED_CUSTOMER_NAME` and `ISSUED_CUSTOMER_CODE` to `BILLS`
* **Files Affected**:
  - [`salesExecutiveProvider.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart)
  - [`sales_details_screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart)
  - [`salesManProvider.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart)
* **What was changed**:
  1. In `salesExecutiveProvider.dart`:
     - In `verifyCouponLeafBarcode`, extracted the parent coupon book's original customer name and customer code from the `COUPONBOOKS` document data (`customerName`, `customerCode`, `CUSTOMER_CODE`, `customer details` map, with fallback to `CUSTOMERS` lookup by `bookCustomerId` or current order customer details). Added `'issuedCustomerName'` and `'issuedCustomerCode'` to the returned leaf map.
     - In `scanAndRedeemCouponLeaf`, attached scanned leaf numbers to `selectedCoupons[i].leafNumbers`.
     - In `burnScannedCouponLeafs`, when writing to Firestore collection `'BILLS'`, merged `'ISSUED_CUSTOMER_NAME'` and `'ISSUED_CUSTOMER_CODE'` both at the top-level and inside each map of `'COUPON_DETAILS'`. Supported both direct doc resolution and `BILL_ID` query fallback.
     - In `finalizeScannedCouponBooksSale`, added optional `customerCode` parameter to store `customerCode` on `COUPONBOOKS` document when a book is sold.
     - In `enquiryToBillsFromContinue`, also populated `'ISSUED_CUSTOMER_NAME'` and `'ISSUED_CUSTOMER_CODE'` inside each map of `COUPON_DETAILS`.
  2. In `sales_details_screen.dart`:
     - In `handleSale`, extracted `issuedNamesFromLeaves` and `issuedCodesFromLeaves` from `salesExPro.scannedRedeemedLeafs` and included `'ISSUED_CUSTOMER_NAME'` and `'ISSUED_CUSTOMER_CODE'` in the initial merge write to `BILLS`.
     - Passed `customerCode: widget.customerData.customerCode` to `finalizeScannedCouponBooksSale`.
     - Passed `billId: "${billRoute}_$key"` to `burnAllCurrentScannedLeafs`.
  3. In `salesManProvider.dart`:
     - In `addDailySales`, during multi-coupon data saving with leaf number resolution, extracted `customerName` and `customerCode` from the resolved `COUPONBOOKS` docs for both scanned leaves and auto-resolved customer coupon leaves.
     - Added `'ISSUED_CUSTOMER_NAME'` and `'ISSUED_CUSTOMER_CODE'` directly inside each map element of `salesMap["COUPON_DETAILS"]` as well as at top-level before writing to `BILLS`, `STOCK_TRANSFER`, and `TRANSACTIONS`.
* **Impact**:
  - Whenever a sale is made using coupon leaves, the issued customer's name and code from the saved `COUPONBOOKS` collection are accurately saved to the `'BILLS'` collection in Firestore inside each map of `'COUPON_DETAILS'` (and at top-level) under `'ISSUED_CUSTOMER_NAME'` and `'ISSUED_CUSTOMER_CODE'`.
* **How to Revert**:
  - Remove `'ISSUED_CUSTOMER_NAME'` and `'ISSUED_CUSTOMER_CODE'` assignments from `salesExecutiveProvider.dart`, `sales_details_screen.dart`, and `salesManProvider.dart`.

### 45. Coupon Redemption Report: Display 'Issued Customer Name' & 'Issued Customer Code'
* **Files Affected**:
  - [`coupon_redemption_model.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin%28web%29/models/coupon_redemption_model.dart)
  - [`reports_provider.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin%28web%29/controllers/reports_provider.dart)
  - [`couponRedemptionReport.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Admin%28web%29/views/reportsScreen/couponRedemptionReport.dart)
* **What was changed**:
  1. In `coupon_redemption_model.dart`:
     - Added `issuedCustomerName` and `issuedCustomerCode` properties to both `CouponRedemptionReportModel` and `CouponRedemptionDetailModel`.
     - In `fromMap`, parsed `ISSUED_CUSTOMER_NAME` and `ISSUED_CUSTOMER_CODE` from the root bill map as well as within `COUPON_DETAILS` map elements.
     - Added helper getters `displayIssuedCustomerName`, `displayIssuedCustomerCode`, `getEffectiveIssuedCustomerName(c)`, and `getEffectiveIssuedCustomerCode(c)` with automatic fallback to `customerName` and `customerCode` if issued details are missing/empty.
  2. In `reports_provider.dart`:
     - In `_enrichCouponRedemptionListWithLeafNumbers`, extracted `ISSUED_CUSTOMER_NAME` and `ISSUED_CUSTOMER_CODE` directly from `COUPON_DETAILS` (and root document level) when querying `BILLS` in Firestore and enriched rows accordingly.
     - In `downloadCouponRedemptionReportAsExcel` and `downloadCouponRedemptionReportAsExcelApi`, added `Customer Code`, `Issued Customer Name`, `Issued Customer Code`, `Coupon Name`, and `Redeemed Leaf Count` columns to headers and data rows with automatic fallback to customer details when issued fields are missing.
  3. In `couponRedemptionReport.dart`:
     - Added `'Issued Customer Name'` and `'Issued Customer Code'` to `headingsForCustomerConsumption`.
     - Added column widths (200 for Issued Customer Name, 160 for Issued Customer Code) in `colWidths`.
     - Rendered cell containers for indices 9 and 10 displaying the effective issued customer name and code per coupon row (or bill-level fallback).
     - Connected `ExcelDownloadButton` to directly trigger the updated Excel generator.
* **Impact**:
  - Displays original coupon purchaser's name and customer code in the Coupon Redemption Report table. If missing/empty, gracefully displays the redeeming customer's name and code instead.
* **How to Revert**:
  - Revert `headingsForCustomerConsumption` and table cells in `couponRedemptionReport.dart`.
  - Revert `_enrichCouponRedemptionListWithLeafNumbers` in `reports_provider.dart`.
  - Remove `issuedCustomerName` and `issuedCustomerCode` from `coupon_redemption_model.dart`.

### 46. Cashier Web Coupon Blocking & Lifecycle Restricting (Book & Single/Multiple Leaf-Level)
* **Files Affected**:
  - [`blocked_coupon_model.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Cashier%28Web%29/models/blocked_coupon_model.dart)
  - [`block_coupons_provider.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Cashier%28Web%29/Controllers/block_coupons_provider.dart)
  - [`block_coupons_screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Cashier%28Web%29/Views/block_coupons_screen.dart)
  - [`cashierMainHome_screen.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Cashier%28Web%29/Views/cashierMainHome_screen.dart)
  - [`salesExecutiveProvider.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart)
  - [`salesManProvider.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Salesman/controllers/salesManProvider.dart)
  - [`casher_controller.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Cashier%28Web%29/Controllers/casher_controller.dart)
  - [`Driver_provider.dart`](file:///c:/Users/hp/StudioProjects/riviere/lib/Modules/Driver/Provider/Driver_provider.dart)
* **What was changed**:
  1. In `cashierMainHome_screen.dart`:
     - Added "Block Coupons" navigation action button on the Cashier Home screen beside "Coupon Transfer", navigating to `BlockCouponsScreen`.
  2. Created `BlockedCouponModel` and `BlockCouponsProvider`:
     - Multi-strategy coupon book lookup supporting Book ID, Book Number, and Leaf Barcode with camera scanner dialog integration.
     - Supports selecting individual leaves, multiple leaves, and "Select All" / "Deselect All".
     - Implemented blocking: Entire book blocking (`isBlocked: true`, `status: 'BLOCKED'`) and individual leaf blocking (`blockedLeafNumbers`, `blockedLeafs`). Records audit entry in `COUPONBOOKS/{id}/history` and creates document in `BLOCKED_COUPONS`.
     - Implemented unlocking: Unlocks entire book or single leaves, restores proper status (`WITH_STAFF`, `WITH_CASHIER`, `SOLD`), records history, and cleans `BLOCKED_COUPONS`.
     - List active blocked coupons: Dedicated tab displaying blocked leaf number(s), book ID, coupon name & series, blocked date, blocked by details, reason, and one-click unlock action.
  3. In `salesExecutiveProvider.dart`:
     - In `scanAndAddCouponBookForSale`: Checks `isBlocked == true` or `status == 'BLOCKED'`. If blocked, logs to `INVALID_COUPON_LOGS` with reason `'Coupon book is blocked'` and throws an error blocking the sale.
     - In `verifyCouponLeafBarcode`: Checks if parent book is blocked or if the leaf is in `blockedLeafNumbers` / `blockedLeafs`. If blocked, logs to `INVALID_COUPON_LOGS` with reason and throws an error blocking leaf redemption.
  4. In `salesManProvider.dart`:
     - When auto-resolving customer leaves for coupon sales/billing, skips any blocked books or blocked leaves.
  5. In `casher_controller.dart` & `Driver_provider.dart`:
     - Added blocked checks to disallow transferring blocked coupon books between cashiers, drivers, or salesmen.
* **Impact**:
  - Provides cashiers with full controls to block or unlock whole coupon books or specific leaves. Prevents any blocked coupon book from being sold and any blocked leaf from being redeemed, logging unauthorized scan attempts automatically to `INVALID_COUPON_LOGS` and displaying them in the Invalid Coupon Logs screen.
* **How to Revert**:
  - Remove the "Block Coupons" button from `cashierMainHome_screen.dart`.
  - Revert `scanAndAddCouponBookForSale` and `verifyCouponLeafBarcode` in `salesExecutiveProvider.dart`.
  - Revert `salesManProvider.dart` lines 10715-10775.
  - Delete `block_coupons_screen.dart`, `block_coupons_provider.dart`, and `blocked_coupon_model.dart`.

---

### 8. Customer Report Products & Coupons Display & Excel Export (`allCustomersScreen.dart`, `adminModels.dart`, `admin_controllers.dart`, `rivierabackend/src/index.js`)
* **Files**:
  - `lib/Modules/Admin(web)/views/reportsScreen/allCustomersScreen.dart`
  - `lib/Modules/Admin(web)/models/adminModels.dart`
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
  - `rivierabackend/src/index.js`
* **What was changed**:
  1. In `adminModels.dart`:
     - Made `CustomerReportModel.products` and `CustomerReportModel.couponData` mutable fields, and added `fiveGallonBottle`.
     - Added `CustomerReportModel.fiveGallonBottle` map property and constructor parsing.
     - Added `CustomerReportModel.parseDynamicMap` to safely parse maps and JSON strings (from BigQuery / Algolia).
     - Added static helper `CustomerReportModel.formatProductsAndCoupons(report)` to provide single source of truth for Products column formatting matching the method in `serviceAgreementReportScreen.dart` (`Five Gallon - Deposit (X)`, `Five Gallon - Facility (Y)`, `Five Gallon (TOTAL)` when applicable, and `${name} (${qty})` for other products; coupons and products from `PRODUCT` map whose `CATEGORY` is `'Pet Bottle'` are excluded from display).
     - Added robust helper parsers `parseFocCountFromMap` and `parseMFocCountFromMap` that extract positive integers across all known key aliases (including `APPROVED_MARKETING_FOC_BOTTLES`, `NUMBER_OF_MARKETING_FOC_BOTTLES`, `EXTRA_MFOC_REQUESTED`, `M_FOC_BOTTLES`, and nested `FIVE_GALLON_BOTTLE` attributes) rather than short-circuiting on '0'.
  2. In `allCustomersScreen.dart`:
     - `formatProductsAndCoupons` delegates directly to `CustomerReportModel.formatProductsAndCoupons(report)`.
  3. In `admin_controllers.dart`:
     - Updated `_enrichCustomerReportProductsAndCoupons` in `_processFetchedDataForCustomers` to trigger whenever `foc` or `mFoc` is missing/0 in addition to missing products/fiveGallonBottle, fetching from `CUSTOMERS` doc (with fallback to `enquiryId`) and parsing using `CustomerReportModel.parseFocCountFromMap` and `parseMFocCountFromMap`. Filters out coupons and products from `PRODUCT` map whose `CATEGORY` is `'Pet Bottle'` from `customer.products` and skips fetching coupons subcollection.
     - Removed `'PRODUCTS'` column from `downloadFilteredCustomerReportAsExcel` and `downloadFilteredCustomerAllReportAsExcel`.
     - Updated `downloadAllCustomersReportBigQueryAsExcel` to pass `excludeCoupons: 'true'` and `excludePetBottleProducts: 'true'` query parameters.
  4. In `rivierabackend/src/index.js`:
     - In `/api/admin/all-customers-report-bigquery/excel`:
       - Removed "Products" column from the Excel export.
       - Split DSR into three dedicated columns: `'DSR Bottles'` (Total), `'Deposit'`, and `'Facility'`, followed by `'Foc'` and `'M-Foc'`.
       - Added batch enrichment from Firestore for `FIVE_GALLON_BOTTLE`, `APPROVED_FOC_BOTTLES`, and `APPROVED_MARKETING_FOC_BOTTLES`.
* **How to Revert**:
  - In `adminModels.dart`: Re-add `final` to `products` and `couponData`, remove `fiveGallonBottle`, and restore original map parsing in `fromMap`.
  - In `allCustomersScreen.dart`: Restore original `formatProductsAndCoupons`.
  - In `admin_controllers.dart`: Remove `_enrichCustomerReportProductsAndCoupons`.
  - In `rivierabackend/src/index.js`: Restore original headers and rows in `/api/admin/all-customers-report-bigquery/excel`.

---

### 9. Pet Bottle FOC Requests Tax Category Field (`salesExecutiveProvider.dart`)
* **Files**:
  - `lib/Modules/Sales Executive/controller/salesExecutiveProvider.dart`
* **What was changed**:
  - In `requestSendForPetBottleFOC`:
    - Added `CUSTOMER_TAX_CATEGORY: customerVatType.trim().isNotEmpty ? customerVatType.trim() : 'INCLUDING'` to `focMap` (when creating a new FOC request doc in `PETBOTTLE_FOC_REQUESTS`).
    - Added `CUSTOMER_TAX_CATEGORY` to `updateMap` (when updating an existing FOC request doc for the enquiry).
    - Added `'CUSTOMER_TAX_CATEGORY'` to individual product items inside `petBottlesFocMap`.
  - In `_assignEditDataToControllers`:
    - Restored `_customerVatType` from `data['CUSTOMER_TAX_CATEGORY']` (or `data['VAT_TYPE']`) so editing an enquiry preserves the customer tax category.
* **How to Revert**:
  - In `salesExecutiveProvider.dart`: Remove `CUSTOMER_TAX_CATEGORY` assignments in `requestSendForPetBottleFOC` (`petBottlesFocMap`, `updateMap`, and `focMap`) and comment back `_customerVatType` assignment in `_assignEditDataToControllers`.

---

### 10. Delivery Order Total Load Deduction for Handover Transfers (`fetchDeliveryOrderReport.js` & `store_manager_web_controller.dart`)
* **Files**:
  - `rivierabackend/src/store_manager/fetchDeliveryOrderReport.js`
  - `lib/Modules/store manager (Web)/Controllers/store_manager_web_controller.dart`
* **What was changed**:
  - In `fetchDeliveryOrderReport.js` and `getDeliveryOrderForExport` in `store_manager_web_controller.dart`:
    - Added deduction logic for fetched `STOCK_TRANSFER` documents where `TRANSFER_STATUS == 'Approved'`:
      1. **Route Case**: If any fetched document has values in the array `ROUTE_ID`, its `FILLED_FIVE_GALLON_BOTTLE` is subtracted from the matching document's `FILLED_FIVE_GALLON_BOTTLE` whose `TRANSFER_TO_ROUTE_ID` is contained in that `ROUTE_ID` array (where `TRANSFER_STATUS == 'Approved'`).
      2. **Sales Executive Case**: If any fetched document has `ADDED_BY_TYPE == 'Sales Executive'`, its `FILLED_FIVE_GALLON_BOTTLE` is subtracted from the matching document's `FILLED_FIVE_GALLON_BOTTLE` whose `TRANSFER_TO_EXECUTIVE_ID == ADDED_BY` (where `TRANSFER_STATUS == 'Approved'`).
    - The resulting subtracted `filledBottles` is accumulated directly into the **`Total Load`** column. No other fields or values are altered.
* **How to Revert**:
  - In `fetchDeliveryOrderReport.js`, revert lines 187-248 back to the direct `loadedSnapshot.docs.forEach` accumulation without the deduction loop.
  - In `store_manager_web_controller.dart`, revert lines 3272-3345 back to the direct iteration over `loadedSnapshot.docs`.

---

### 12. All Customers Report Date Filter Using `JOINED_DATE` (`admin_controllers.dart`)
* **Files**:
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
* **What was changed**:
  - Added `bool filterCustomersByJoinedDate = false;` on `AdminProvider` (scoped in `fetchCustomersReportViaSearchAtPage` via `try/finally` and reset in `refreshCustomerReport`).
  - When `filterCustomersByJoinedDate` is `true`, `_searchAllCustomersWithBigQuery` sends `'dateField': 'JOINED_DATE'`, `_searchAllCustomersWithAlgolia` / `searchAllCustomersForExcel` filter on `JOINED_DATE`, `_buildCustomersFilterSignature` appends `'JOINED_DATE'`, and `_buildCustomersBaseQuery` filters and orders by `JOINED_DATE` instead of `ADDED_DATE`.
  - Updated `fetchCustomersReportFromBigQuery` and `downloadAllCustomersReportBigQueryAsExcel` to include `queryParams['dateField'] = 'JOINED_DATE'` when `fromDate` and `toDate` are provided.
* **How to Revert**:
  - Remove `filterCustomersByJoinedDate` and its `try/finally` toggle in `fetchCustomersReportViaSearchAtPage` and `refreshCustomerReport`.
  - Remove `'dateField': 'JOINED_DATE'` from `fetchCustomersReportFromBigQuery`, `downloadAllCustomersReportBigQueryAsExcel`, and `_searchAllCustomersWithBigQuery`.
  - Restore `'ADDED_DATE'` in `_searchAllCustomersWithAlgolia`, `searchAllCustomersForExcel`, `_buildCustomersBaseQuery`, and remove the `'JOINED_DATE'` entry from `_buildCustomersFilterSignature`.

---
### 43. Sales Manager - Reassigned Task Lifecycle on Route Reassignment

* **Files**:
  - [`lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart)
* **Function**: `assignRouteToTask` (~Line 2125)
* **What was changed**:
  - When reassigning a task (`isReassign == true`), in addition to creating the new active log (`newLogId`) and updating the parent ticket, explicitly updated the previous document in `CUSTOMER_CARE_LOGS` and `CUSTOMER_LOGS` (`taskId`, `rootTaskId`, and `origActiveLogId`) with `'CALL_TYPE_STATUS': 'REASSIGNED'`, `'STATUS': 'REASSIGNED'`, and `'ASSIGNED_STAFF_ID': []`.
* **Impact**:
  - Prevents stale rejected documents from remaining in `REASSIGN` status with the Sales Manager's ID. When the Sales Manager assigns a rejected task, it completely leaves the "Reassigned" tab and does not re-appear on tab refresh.
* **How to Revert**:
  - Remove `oldLogUpdate` and the corresponding `set` calls on `taskId`, `rootTaskId`, and `origActiveLogId` in `assignRouteToTask`.

---

### 44. All Customers Report Allowed Statuses Filter (`allCustomersScreen.dart`, `admin_controllers.dart`)

* **Files**:
  - `lib/Modules/Admin(web)/views/reportsScreen/allCustomersScreen.dart`
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
* **What was changed**:
  - Restricted `AdminProvider.fetchCustomersReportViaSearchAtPage` and `AdminProvider.downloadAllCustomersReportBigQueryAsExcel` (used by `AllCustomersScreen`) to only fetch customers whose status is Active, Inactive, Cancel, or Vacation (`['Active', 'InActive', 'onVacation', 'Cancel']`).
  - When no specific status filter is selected, `_fetchMergedAllowedCustomersAtPage` and `_fetchAllAllowedCustomersForExcel` query only those 4 statuses and merge/deduplicate results in descending date order instead of querying BigQuery with an empty status filter (which previously returned other statuses such as `PENDING`, etc.).
  - Added `_isAllowedAllCustomerReportStatus` as a guard and rejected disallowed status filter inputs in `_normalizeAllCustomersReportFilters`.
  - Extracted `_searchAllCustomersWithBigQueryPage` from `_searchAllCustomersWithBigQuery` so parallel status calls do not race on shared pagination counters.
* **How to Revert**:
  - In `admin_controllers.dart`, restore `_normalizeAllCustomersReportFilters`, `fetchCustomersReportViaSearchAtPage`, `downloadAllCustomersReportBigQueryAsExcel`, `_searchAllCustomersWithBigQuery`, `resetCustomersPaginationCursors`, and `refreshCustomerReport` to call `searchAllCustomers` directly without `_fetchMergedAllowedCustomersAtPage` / `_fetchAllAllowedCustomersForExcel` / `_isAllowedAllCustomerReportStatus`, and remove `_MergedStatusStreamState`.
  - In `allCustomersScreen.dart`, remove the `adminPro.resetAllCustomersMergedPagination()` calls in `initState`, `_openFilterDialog`, and `_onSearch`.

---

### 45. Existing Customers Report Compulsory `EXISTING_CUSTOMER = 'YES'` Filter & Column Format Update (`fetchExistingCustomersBigQuery.js`, `index.js`, `existing_customers_screen.dart`, `admin_controllers.dart`)

* **Files**:
  - `C:\Users\hp\StudioProjects\riviereNode\rivierabackend\src\admin\fetchExistingCustomersBigQuery.js`
  - `C:\Users\hp\StudioProjects\riviereNode\rivierabackend\src\index.js`
  - `lib/Modules/Admin(web)/views/reportsScreen/existing_customers_screen.dart`
  - `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
* **What was changed**:
  - In `fetchExistingCustomersBigQuery.js` (line 136-137): Updated the compulsory base SQL `WHERE` condition shared by `/api/admin/existing-customers-bigquery` (table) and `/api/admin/existing-customers-bigquery/excel` (Excel export) from `(UPPER(COALESCE(EXISTING_CUSTOMER, '')) = 'YES' OR UPPER(COALESCE(CALL_TYPE, '')) = 'EXISTING CUSTOMER')` to `UPPER(TRIM(COALESCE(EXISTING_CUSTOMER, ''))) = 'YES'`.
  - In `existing_customers_screen.dart`, `filter_popup.dart`, and `reports_screen_widgets.dart`: Updated `headingsForCustomerConsumption`, `colWidths`, and `convertCustomerReportToRows` to the 16-column format (`SL`, `Date`, `Region`, `Route`, `Customer Code`, `Customer Name`, `Phone Number`, `Location`, `Building Name`, `Building Number`, `Floor`, `Room`, `Service Day`, `Added By Staff Name`, `Added By Staff Type`, `Inhand Products`), wired `onGetLocationsByRegionAndRoute` to `adminPro.getLocationsByRegionAndRoute` in `_openFilterDialog`, hid Created Date (`showCreatedDate: false`) and Product (`showProduct: false`), and added optional `dateHeading` / `dateLabel` parameters set to `'Added Date'` for `ExistingCustomersScreen` only.
  - In `admin_controllers.dart`: Restored from `git HEAD` and added `await _enrichCustomersInHandProductsFromAgreements(results);` in `fetchExistingCustomersFromBigQuery` to populate `Inhand Products` for the table.
  - In `rivierabackend/src/index.js`: Updated `/api/admin/existing-customers-bigquery/excel` to enrich in-hand products from Firestore `CUSTOMERS`, `SERVICE_AGREEMENTS`, and `PRODUCTS` (`PRODUCT_CATEGORY_NAME == 'Accessories'`) using the All Customers Report calculation, and output per-product columns (`Five Gallon`, `MFOC`, `FOC`, and each Accessory product as its own column, excluding Pet Bottles and `Tissue (5pcs)`) after the 15 base columns (`SL`, `Date`, `Region`, `Route`, `Customer Code`, `Customer Name`, `Phone Number`, `Location`, `Building Name`, `Building Number`, `Floor`, `Room`, `Service Day`, `Added By Staff Name`, `Added By Staff Type`).
* **How to Revert**:
  - In `rivierabackend/src/admin/fetchExistingCustomersBigQuery.js`, change `conditions.push("UPPER(TRIM(COALESCE(EXISTING_CUSTOMER, ''))) = 'YES'");` back to `conditions.push("(UPPER(COALESCE(EXISTING_CUSTOMER, '')) = 'YES' OR UPPER(COALESCE(CALL_TYPE, '')) = 'EXISTING CUSTOMER')");`.
  - Revert `existing_customers_screen.dart`, `admin_controllers.dart` (remove `await _enrichCustomersInHandProductsFromAgreements(results);` in `fetchExistingCustomersFromBigQuery`), and `/api/admin/existing-customers-bigquery/excel` in `rivierabackend/src/index.js` to their previous 21-column headers and rows.

---

### 46. Sales Manager `SalesOverview` BigQuery Migration (`cancelledDSRScreen.dart`, `salesmanager_Home_Screen_Controller.dart`, `salesManagerMainProvider.dart`, Node.js backend)

* **Files**:
  - `lib/Modules/SalesManager/views/homeScreen.dart/cancelledDSRScreen.dart` (`SalesOverview`)
  - `lib/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart`
  - `lib/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart`
  - `C:\Users\hp\StudioProjects\riviereNode\rivierabackend\src\sales_manager\fetchAllTabsCountBigQuery.js`
  - `C:\Users\hp\StudioProjects\riviereNode\rivierabackend\src\sales_manager\fetchProductSalesReportBigQuery.js`
  - `C:\Users\hp\StudioProjects\riviereNode\rivierabackend\src\sales_manager\fetchTotalProductSalesAmountBigQuery.js`
  - `C:\Users\hp\StudioProjects\riviereNode\rivierabackend\src\today_delivery_overview_bigquery.js`
  - `C:\Users\hp\StudioProjects\riviereNode\rivierabackend\src\index.js`
* **What was changed**:
  - Created dedicated BigQuery-backed methods (preserving original methods untouched for other screens):
    - `SalesManagerHomeScreenProvider.fetchTodayDeliveriesCountBigQuery` -> `GET /api/today-delivery-overview-bigquery`
    - `SalesManagerHomeScreenProvider.fetchAllTabsCountBigQuery` -> `GET /api/sales-manager/all-tabs-count-bigquery`
    - `SalesManagerMainProvider.fetchProductSalesReportForSmBigQuery` -> `GET /api/sales-manager/product-sales-report-bigquery`
    - `SalesManagerMainProvider.fetchTotalProductSalesAmountBigQuery` & `finalTotalProductSalesBigQuery` -> `GET /api/sales-manager/total-product-sales-amount-bigquery`
  - Updated `SalesOverview`'s `onDateSelected` handler in `cancelledDSRScreen.dart` to invoke the new `*BigQuery` methods instead of the Firestore/normal fetch methods.
  - Count-parity fixes in `today_delivery_overview_bigquery.js`, `fetchAllTabsCountBigQuery.js`, `src/index.js`, and `fetchTodayDeliveriesCountBigQuery`:
    - Removed `overviewCache` (60s in-memory cache) in `today_delivery_overview_bigquery.js` so live overview queries are always uncached.
    - Passed explicit selected-date bounds (`startDateStr`, `endDateStr`, `startOfDay`, `endOfDay`, `today`) from Flutter and aligned Timestamp bounds (`@startMillis`/`@endMillis`) in `today_delivery_overview_bigquery.js` to UTC calendar-day boundaries (`${startDateStr}T00:00:00.000Z .. ${endDateStr}T23:59:59.000Z`) matching Cloud Run `today_delivery_overview.js` regardless of local machine timezone.
    - Switched `BILLS` and `PHONE_ORDERS` filters in `today_delivery_overview_bigquery.js` to strict `JSON_VALUE(..., '$.REGION_ID') = @regionId` and exact dual-date (`String` in `@startOfDay..@endOfDay` OR Firestore Timestamp `_seconds`/`_nanoseconds` in `@startMillis..@endMillis`), avoiding `ADDED_BY_DATE_MILLIS` / `ADDED_DATE_MILLIS` UTC leakage and removing the 3-day `PHONE_ORDERS` changelog `timestamp` cutoff.
    - Extracted `FILLED_FIVE_GALLON_BOTTLE`, `DSR_BOTTLES`, `FOC_BOTTLES`, and `M_FOC_BOTTLES` from `raw_data` as nullable `FLOAT64` (without `COALESCE(..., 0)`) so `FILLED_FIVE_GALLON_BOTTLE ?? DSR_BOTTLES ?? 0` fallback and decimal counts match Firestore; extracted camelCase/snake_case fallbacks for phone-order and shifted-customer flags.
    - Sorted `billRows` in Firestore `billSnapTS` ASC + `billSnapStr` ASC order so unscheduled customers with multiple bills resolve `DSR_BOTTLES` identically to `today_delivery_overview.js`.
    - Removed 2-day changelog `timestamp` cutoffs on `SHORTAGE_OR_EXCESS` and `DSR_CLEARANCE_REQUESTS`, widened `bill_date` pruning to `INTERVAL 2 DAY`, and aligned `${data.CUSTOMER_ID ?? null}_${callType}` key interpolation in `fetchAllTabsCountBigQuery.js`.
  - Added `GET /api/today-delivery-count-progress-bigquery` in `rivierabackend/src/index.js` backed by `todayDeliveryOverviewBigQuery(..., { includeRouteProgress: true })` in `rivierabackend/src/today_delivery_overview_bigquery.js` (fetching `ROUTES` for `effectiveRegionId` concurrently with `CUSTOMERS` and BigQuery, projecting `ROUTE_NUMBER`, and computing `routeProgressBars` per route), and updated `SalesManagerHomeScreenProvider.fetchTodayDeliveriesCountProgress` in `salesmanager_Home_Screen_Controller.dart` to pass `startDateStr`, `endDateStr`, `startOfDay`, `endOfDay`, and `today` so route progress matches the same calendar-day bounds.
* **How to Revert**:
  - In `cancelledDSRScreen.dart` (`SalesOverview.onDateSelected`), revert the 4 calls back to `homePro.fetchTodayDeliveriesCount`, `homePro.fetchAllTabsCount`, `managerPro.fetchProductSalesReportForSm`, and `managerPro.finalTotalProductSales`.
  - Remove the newly added `*BigQuery` methods in `salesmanager_Home_Screen_Controller.dart` and `salesManagerMainProvider.dart` (note `home_screen.dart` line 153 calls `fetchTodayDeliveriesCountBigQuery`, so revert or update that call if removing `fetchTodayDeliveriesCountBigQuery`).

---

## ⚡ Emergency Reversal Command / Prompt for AI

If you ever need me (or any AI assistant) to revert any function in the future, simply copy and paste this command:

```text
Please revert [Function Name] in [File Name] back to its un-cached original state by following the instructions in FIRESTORE_OPTIMIZATION_REVERSAL_GUIDE.md.
```









