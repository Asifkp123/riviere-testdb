# 🧪 QA Test Cases: Firestore Optimization & Performance Plan

> **Document Target**: Quality Assurance (QA) & Testing Team  
> **Project**: Riviere Mobile & Web Apps  
> **Feature Scope**: App-Wide Firestore Optimization, Response Caching, & BigQuery Report Migration  

---

## 📌 Executive Summary for QA

During recent performance optimizations, several high-volume Firestore query paths were updated with **in-memory caching**, **stateful lifecycle hooks**, and **backend BigQuery migrations**. 

The goals of QA testing for these changes are:
1. **Initial Data Accuracy**: Data must load correctly on the first view.
2. **Cache Integrity & Latency Reduction**: Subsequent navigation to cached screens must load instantly without duplicate Firestore calls or screen flickers.
3. **Data Freshness / Force Refresh**: Explicit pull-to-refresh, page reload, or filter changes must fetch fresh data.
4. **Session Cleanliness**: Logging out or switching accounts must clear cached data without cross-user leakage.

---

## 📋 Summary of Test Case Suite

| Test Case ID | Target Module | Test Suite Name | Priority |
| :--- | :--- | :--- | :--- |
| **TC-SALES-01** | Salesman | Route Vacation Status Caching | High |
| **TC-SALES-02** | Salesman | Product Catalog (`getAllProducts`) Instant Load | High |
| **TC-SALES-03** | Salesman | Customer Advanced Search Autocomplete Caching | Medium |
| **TC-EXEC-01** | Sales Executive | Route Buildings & Location Caching | Medium |
| **TC-EXEC-02** | Sales Executive | Salesman by Region Filter & Coupons Caching | Medium |
| **TC-EXEC-03** | Sales Executive | Cancelled Deliveries Dropdown Autocomplete | Medium |
| **TC-ADMIN-01** | Admin (Web) | BigQuery Reports (All Customers, Existing Customers, Consumption) | High |
| **TC-ADMIN-02** | Admin (Web) | Executive & Salesman Name Dropdown Caching | Medium |
| **TC-ADMIN-03** | Admin (Web) | Products Price Category & Route Details Caching | Medium |
| **TC-ADMIN-04** | Admin (Web) | Report Screen & Dashboard Navigation Retention | High |
| **TC-CC-01** | Customer Care (Web) | Pending Tasks Filtering & Tab Switching | High |
| **TC-CC-02** | Customer Care (Web) | Customer Profile Lookup Caching (Phone & Customer ID) | High |
| **TC-STORE-01** | Store Operator | Sales Executives Cache & Force Refresh | Medium |
| **TC-DRV-01** | Driver & Sales Mgr | Driver Details & Sales Manager Home Delivery Progress Counter | Medium |
| **TC-REG-01** | Core / System | Session Logout & Multi-User Cache Cleanup | Critical |

---

## 📑 Detailed QA Test Cases

---

### 1. Salesman Module Test Cases

#### **TC-SALES-01: Route Vacation Status Caching**
* **Target Method**: `_updateRouteVacationStatus()` in `salesManProvider.dart`
* **Pre-conditions**: Logged in as a Salesman with active assigned route.
* **Test Steps**:
  1. Open the Salesman Customer List / Delivery Route screen.
  2. Verify all customer vacation badges/statuses display correctly.
  3. Navigate away to another tab (e.g. Orders or Profile).
  4. Return back to the Customer List screen.
* **Expected Result**:
  - Initial load correctly fetches and tags vacation status.
  - Second load opens instantly without loading spinners or lag.
  - Vacation status remains accurate across navigation.
* **Pass/Fail Criteria**: Pass if zero screen flicker occurs and data matches database state.

#### **TC-SALES-02: Product Catalog (`getAllProducts`) Instant Load**
* **Target Method**: `getAllProducts()` in `salesManProvider.dart`
* **Pre-conditions**: Salesman account logged in.
* **Test Steps**:
  1. Open the Salesman Product Selection / Order creation screen.
  2. Note the initial load time of products (Accessories, Pet Bottles, 5-Gallon).
  3. Navigate to Home, then re-open the Product Selection screen.
  4. Trigger an explicit pull-to-refresh on the product list.
* **Expected Result**:
  - Initial load renders complete list of products and categories.
  - Re-entry to the screen opens products **instantly (<100ms)** without refetching.
  - Pull-to-refresh forces a fresh fetch and updates products if changed in admin.

#### **TC-SALES-03: Customer Advanced Search Dropdowns**
* **Target Method**: `fetchBuildingsRouteWise`, `fetchLocationRouteWise`, etc. in `customersAdvancedSearchController.dart`
* **Pre-conditions**: Open Customer Advanced Search modal.
* **Test Steps**:
  1. Select a Route and tap the **Building** or **Location** dropdown.
  2. Note that dropdown options populate.
  3. Close the dropdown and select the same Route again.
  4. Change to a different Route.
* **Expected Result**:
  - Re-selecting the same route loads dropdown options instantaneously from cache.
  - Changing to a different route fetches and displays the new route's specific buildings/locations.

---

### 2. Sales Executive Module Test Cases

#### **TC-EXEC-01: Route Buildings & Location Caching**
* **Target Method**: `fetchBuildings()`, `fetchLocation()` in `salesExecutiveProvider.dart`
* **Pre-conditions**: Logged in as Sales Executive.
* **Test Steps**:
  1. Open target route assignment or sales entry view.
  2. Select Region and Route; view loaded Buildings and Locations.
  3. Switch tabs and navigate back to the same Region and Route.
* **Expected Result**:
  - Building and Location lists render instantly from memory cache.
  - No empty white screen or duplicate request latency.

#### **TC-EXEC-02: Salesman by Region & Staff Coupons Caching**
* **Target Method**: `fetchSalesmanByRegion()`, `getStaffCoupons()` in `salesExecutiveProvider.dart`
* **Pre-conditions**: Sales Executive creating stock or transfer entries.
* **Test Steps**:
  1. Select Region and check the **Salesman** dropdown list.
  2. Open Staff Coupons view for a specific staff member.
  3. Re-select the same staff member or region.
* **Expected Result**:
  - Previously fetched salesman names and staff coupons load immediately without reloading state.

---

### 3. Admin (Web) & Reports Module Test Cases

#### **TC-ADMIN-01: BigQuery Migration for Heavy Reports**
* **Target Screens**: `allCustomersScreen.dart`, `existing_customers_screen.dart`, `customer_consumption_report_new.dart`
* **Pre-conditions**: Logged in as Admin on Web.
* **Test Steps**:
  1. Navigate to **Reports -> All Customers Report**.
  2. Apply Date Range and Region Filters; click **Generate Report / Search**.
  3. Navigate to **Existing Customers Report** and **Customer Consumption Report**.
  4. Perform pagination (Next Page, Previous Page, Page Size change).
* **Expected Result**:
  - Reports render quickly via backend BigQuery endpoint without loading thousands of Firestore documents client-side.
  - Pagination and search filters return accurate rows without app crash or browser freeze.

#### **TC-ADMIN-02: Executive & Salesman Filter Dropdowns**
* **Target Method**: `fetchAndAddSalesExecutiveNames()`, `fetchAndAddSalesManNames()` in `admin_controllers.dart`
* **Pre-conditions**: Admin Reports filter modal open.
* **Test Steps**:
  1. Select Region and Route in report filter popup.
  2. Observe populated Executive and Salesman name lists.
  3. Toggle filter modal closed and re-open for the same Region & Route.
* **Expected Result**:
  - Filter dropdowns populate instantly from cache on re-open.
  - Changing Region or Route updates lists to match new selection.

#### **TC-ADMIN-03: Products Price Category & Route Details**
* **Target Method**: `getProductsPriceByCategory()`, `getRouteDetails()` in `admin_controllers.dart`
* **Pre-conditions**: Admin portal open.
* **Test Steps**:
  1. Open **Products Price Management** tab.
  2. Switch to **Route Management** tab.
  3. Return to **Products Price Management** tab.
* **Expected Result**:
  - Price categories and route details load correctly.
  - Tab toggling does not trigger repeated network loading spinners.

#### **TC-ADMIN-04: Report Screen & Dashboard Navigation Retention**
* **Target Screens**: `reportsDashboardScreen.dart`, `ReportScreenBM.dart`, `companyAdjustmentReportScreen.dart`
* **Pre-conditions**: Admin or Branch Manager Web logged in.
* **Test Steps**:
  1. Open Reports Dashboard and apply specific date/category filters.
  2. Navigate to another sidebar menu item (e.g. Staff Management).
  3. Return to Reports Dashboard.
* **Expected Result**:
  - Active state and previous tab position are preserved cleanly without reset or re-fetching raw data from scratch.

---

### 4. Customer Care (Web) Test Cases

#### **TC-CC-01: Pending Tasks Filtering & Tab Switching**
* **Target Method**: `applyInitialPendingFilter()` in `pendingTasksProvider.dart`
* **Pre-conditions**: Logged in as Customer Care Agent.
* **Test Steps**:
  1. Open Pending Tasks dashboard.
  2. Switch between call type tabs (e.g. `Delivery Pending`, `Complaint Pending`, `General Call`).
  3. Return to previously viewed tab.
  4. Perform an explicit filter search or refresh.
* **Expected Result**:
  - Switching between call type tabs loads cached task items instantly.
  - Explicit search or refresh fetches latest pending tasks from database.

#### **TC-CC-02: Customer Profile Lookup Caching**
* **Target Method**: `fetchCustomerDetails()`, `fetchCustomerDetailsForExistingCusNew()` in `CustomerCareWebMainProvider.dart`
* **Pre-conditions**: Customer Care Web dashboard active.
* **Test Steps**:
  1. Look up a customer profile by Phone Number or Customer ID.
  2. Close customer profile popup.
  3. Re-open the same customer profile.
* **Expected Result**:
  - First lookup fetches profile data.
  - Second lookup opens customer modal **instantaneously** with complete details.

---

### 5. Store Operator Module Test Cases

#### **TC-STORE-01: Sales Executives Dropdown & Force Refresh**
* **Target Method**: `fetchSalesExecutives()` in `DbProviderForStoreOperator.dart`
* **Pre-conditions**: Store Operator account active.
* **Test Steps**:
  1. Open Store Operator dispatch or transfer screen.
  2. Tap **Sales Executive** dropdown to load active executives.
  3. Navigate away and return to the screen.
  4. Trigger force refresh action (if available/required).
* **Expected Result**:
  - Cached sales executive list loads immediately on second view.
  - Force refresh updates list if new sales executive staff details were updated.

---

### 6. Driver & Sales Manager Modules Test Cases

#### **TC-DRV-01: Driver Details & Sales Manager Progress Counter**
* **Target Methods**: `getAllDriverDetails()` in `Driver_provider.dart`, `fetchTodayDeliveriesCountProgress()` in `salesmanager_Home_Screen_Controller.dart`
* **Pre-conditions**: Driver or Sales Manager account active.
* **Test Steps**:
  1. Log in to Sales Manager app; view Today's Delivery Progress widget.
  2. Switch to another app section and return to Home.
  3. Log in as Driver; open Store Driver selection screen.
* **Expected Result**:
  - Delivery progress counters render quickly without screen freeze.
  - Driver selection lists load seamlessly without repeated 100+ second latency spikes.

---

### 7. Regression & Security Test Cases

#### **TC-REG-01: Session Logout & Multi-User Cache Isolation (CRITICAL)**
* **Target Method**: `clearAllSalesmanCaches()` & Provider Reset logic
* **Pre-conditions**: Two different user accounts (User A - Region 1, User B - Region 2).
* **Test Steps**:
  1. Log in as **User A (Region 1)**. Navigate to Products, Customer List, and Reports to populate memory cache.
  2. Log out of **User A**.
  3. Log in as **User B (Region 2)**.
  4. Navigate to Customer List, Products, and Reports.
* **Expected Result**:
  - **ZERO cross-user data leakage**: User B must see ONLY Region 2 data.
  - Logout action must completely wipe in-memory cache maps.
  - Logging back in as User B triggers fresh queries for User B's region.

---

## ✍️ QA Sign-Off Matrix

| Module | Tested By | Date Tested | Status (Pass/Fail) | Notes / Remarks |
| :--- | :--- | :--- | :--- | :--- |
| **Salesman App** | | | | |
| **Sales Executive App** | | | | |
| **Admin Web & Reports** | | | | |
| **Customer Care Web** | | | | |
| **Store Operator** | | | | |
| **Driver & Sales Manager** | | | | |
| **Security & Logout Isolation** | | | | |
