# `salesman-current-status-coupon-display` Branch Guide

> **Branch:** `fix/salesman-current-status-coupon-display`  
> **Base Commit:** `658a3313f26aee70670d10a695a576af36ccbca2` (`feat: add customer care web main provider...`)  
> **Head Commit:** `4efa4296a744d121cf63d81d01f924ac9a2b8b85` (`coupon issue report`)  
> **Total Commits on this Branch:** 5 commits  

This document details **only** the work performed on `fix/salesman-current-status-coupon-display` so you can replicate it onto any other branch cleanly without bringing in unrelated commits.

---

## 📌 Summary of Features & Fixes on this Branch

1. **Salesman Current Status Coupon Inventory Sync**:
   - Fixed missing / 0 coupon count on salesman mobile home/status screen.
   - Synchronized salesman's `STOCKS` collection upon approving coupon stock transfers.
   - Added `RefreshIndicator` and automatic coupon refresh after closing the coupon listing view.
   - Corrected rejected phone order status flow (`CANCELLED` / `ACCEPTED`) so orders do not hang in `REASSIGN`.
2. **Store Manager & Cashier Coupon Stock Transfer Matching**:
   - Corrected `sameCouponMatches` filter in `store_manager_web_controller.dart` and `casher_controller.dart` so multiple books belonging to the same coupon master are properly grouped, preventing duplicate assignments and docId collisions.
3. **Coupon-Bundled Products Edit & Universal Stock Sync**:
   - Admin Web can now edit bundled products (`COUPON_PRODUCTS`) in-place via pencil icon dialog without deleting and re-creating.
   - Updated `updateStock` so all stock holders in the region receive coupon product definitions regardless of role name casing or custom titles.
4. **Multi-Tier Legacy Sold Coupon Books Import (Web Admin)**:
   - Added **Import Sold Books (Excel)** button in Admin Web Coupons screen.
   - Implemented a 3-tier fallback parser:
     - **Tier 1:** `package:excel` (supports standard `.xlsx`).
     - **Tier 2:** Direct OpenXML ZIP extraction (`ZipDecoder` + `XmlDocument`) to reliably read modern Microsoft Excel 365 files that crash `package:excel: 2.1.0`.
     - **Tier 3:** CSV decoder (`CsvToListConverter` and regex line-by-line fallback).
   - Dynamic header detection for `bookNumber`, `couponId`, `couponName`, `leafnumbers`.
   - Strips trailing decimals (`1003.0` $\to$ `1003`) and parses comma/semicolon/newline leaf barcodes.
   - Automatic series name resolution for purely numeric leaf barcodes (`11033`) via coupon master metadata (`SERIES_NAME` / `SERIAL_NUMBER`) or coupon name (`TSAA`).
   - Ingests into `COUPONBOOKS` with `status: 'SOLD'`, `salesStatus: true`, and history subcollection audit logs.
5. **Field Leaf Barcode Scanning & Redemption (Pure Numeric Barcodes)**:
   - Updated barcode regex in `salesExecutiveProvider.dart` to `r'^([A-Z]*)(\d+)$'` to accept barcodes without leading letters (`11033`).
   - Relaxed customer ownership checks for legacy bearer coupon books.
6. **Invalid Coupon Scan Audit Logs & Cashier Web Audit Dashboard**:
   - Persists failed/invalid leaf scans to Firestore `INVALID_COUPON_LOGS` with staff, route, region, and leaf metadata.
   - Streamed in real-time to Google BigQuery changelog table via `invalid_coupon_logs_fsexportbigquery` Cloud Function trigger.
   - Cashier Web Screen `invalidCouponLogsScreen.dart` queries BigQuery exclusively via Cloud Run backend with zero Firestore fallback.
   - Filter dialog simplified to: Date Range, Region, Route, and Staff Role (`SALESMAN`, `SALES EXECUTIVE`, `DRIVER`, `CASHIER`).
   - Centered pagination, 12-hour AM/PM UAE Time (`06-11-2026 04:45 PM`), and Excel export.

---

## 🗂️ The 5 Commits on this Branch

| # | Commit Hash | Message | Scope |
| :-: | :--- | :--- | :--- |
| **1** | `569d017ef` | `coupon issue report` | Salesman Current Status UI, driver coupons provider, stock transfer sync, phone order cancellation. |
| **2** | `e89a8ac3f` | `coupon issue report` | Store Manager & Cashier coupon transfer matching and occupied docIds. |
| **3** | `83eb393ac` | `coupon issue report` | Coupon bundled product edit dialog (Admin Web), regional stock sync, sales details view fixes. |
| **4** | `a122d9ac6` | `coupon issue report` | Added "Import Sold Books (Excel)" button in Admin Web Coupons screen. |
| **5** | `4efa4296a` | `coupon issue report` | Robust 3-tier Excel 365/ZIP/CSV importer, numeric leaf barcode support, relaxed customer check in SE. |

---

## 🚀 How to Apply to Another Branch

### Method 1: Git Cherry-Pick (Recommended)

To bring all 5 commits onto your target branch in one command:

```bash
# 1. Check out your target branch
git checkout <your-target-branch>

# 2. Cherry-pick the 5 commits from salesman-current-status-coupon-display
git cherry-pick 569d017ef e89a8ac3f 83eb393ac a122d9ac6 4efa4296a

# 3. If any file has conflicts, resolve them, then:
# git add <resolved-file>
# git cherry-pick --continue
```

---

### Method 2: Single Combined Patch File

You can create a single clean `.patch` containing only this branch's changes and apply it directly:

```bash
# 1. From the riviere directory, generate the patch from the branch base:
git diff 658a3313f 4efa4296a > coupon_fixes.patch

# 2. Check out your target branch:
git checkout <your-target-branch>

# 3. Apply the patch:
git apply --reject --whitespace=fix coupon_fixes.patch
```

---

### Method 3: Manual Code Changes (File by File)

If you prefer applying only specific files manually, here is the exact list of modified files and key changes:

---

#### 1. `lib/Modules/Admin(web)/controllers/admin_controllers.dart`
* **Imports added at top**:
  ```dart
  import 'package:archive/archive.dart' show ZipDecoder, ArchiveFile;
  import 'package:xml/xml.dart';
  import 'package:csv/csv.dart' show CsvToListConverter;
  ```
* **State variable**:
  ```dart
  bool isImportingLegacyBooks = false;
  ```
* **Key functions modified**:
  - `startCouponEdit()`: Preloads `_selectedCouponProducts` from existing coupon data.
  - `addCoupon()`: Saves modified bundled products in Edit Mode.
  - `updateSelectedCouponProduct()`: Updates product price in coupon creator.
  - `updateStock()`: Removed `where("TYPE", whereIn: allowedTypes)` so coupon product definitions update for all regional stock holders.
  - `importLegacySoldCouponBooksExcel(BuildContext context)`: The 3-tier Excel 365, ZIP, and CSV importer.

---

#### 2. `lib/Modules/Admin(web)/views/couponsScreen/couponsScreen.dart`
* **Added "Import Sold Books (Excel)" button**:
  ```dart
  PrimaryButtonWithIcon_Widget(
    label: 'Import Sold Books (Excel)',
    icon: Icons.upload_file,
    onTap: () => adminPro.importLegacySoldCouponBooksExcel(context),
  )
  ```

---

#### 3. `lib/Modules/Admin(web)/views/couponsScreen/addCouponScreen.dart`
* **Added bundled product edit button & dialog**:
  - `_SelectedProductTile`: Added edit pencil icon next to the delete button.
  - `_EditCouponProductDialog`: Dialog allowing user to edit price in-place.

---

#### 4. `lib/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart`
* **Converted to `StatefulWidget`**:
  ```dart
  class CurrentStatusScreen extends StatefulWidget {
    final String userId;
    const CurrentStatusScreen({super.key, required this.userId});
    @override
    State<CurrentStatusScreen> createState() => _CurrentStatusScreenState();
  }

  class _CurrentStatusScreenState extends State<CurrentStatusScreen> {
    @override
    void initState() {
      super.initState();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Provider.of<DriverProvider>(context, listen: false)
              .getStaffCoupons(widget.userId);
        }
      });
    }
  ```
* **Wrapped `ListView` in `RefreshIndicator`** to refresh driver and salesman coupons on pull down.
* **On returning from `SalesmanCouponListingPage`**, added:
  ```dart
  if (mounted) {
    Provider.of<DriverProvider>(context, listen: false).getStaffCoupons(widget.userId);
  }
  ```

---

#### 5. `lib/Modules/Salesman/controllers/salesManProvider.dart`
* **`acceptCouponStockTransfer()`**:
  - Updates `STOCKS` collection for the salesman (`STOCK_HOLDER_ID == userId`) with `CURRENT_STOCK` increment so coupons appear in current status.
* **`reassignOrRejectCustomerCallForSalesman()`**:
  - Sets `PHONE_ORDER_STATUS: "CANCELLED"`, `DELIVERY_STATUS: "CANCELLED"`, `ACKNOWLEDGMENT_STATUS: "ACCEPTED"`, and `IS__TASK_COMPLETED: true`.

---

#### 6. `lib/Modules/Sales Executive/controller/salesExecutiveProvider.dart`
* **`verifyCouponLeafBarcode()`**:
  - Changed regex:
    ```dart
    // OLD: RegExp(r'^([A-Z]+)(\d+)$')
    // NEW (allows purely numeric barcodes):
    final match = RegExp(r'^([A-Z]*)(\d+)$').firstMatch(leafBarcode);
    ```
  - Commented out customer ownership check (`couponBook.customerId == currentCustomerId`) so legacy bearer books can be scanned and redeemed for any customer.

---

#### 7. `lib/Modules/store manager (Web)/Controllers/store_manager_web_controller.dart`
* **`fetchCouponsForTransfer()`**:
  - Fixed `sameCouponMatches` filter so multiple books belonging to the same coupon master are properly grouped, preventing duplicate assignments and docId collisions.

---

#### 8. `lib/Modules/Cashier(Web)/Controllers/casher_controller.dart`
* **`fetchCouponsForTransfer()`**:
  - Synchronized coupon matching and occupied docIds tracking.

---

#### 9. `lib/Modules/Cashier(Web)/Views/invalidCouponLogsScreen.dart` & `lib/Modules/Admin(web)/models/invalid_coupon_log_model.dart`
* **Invalid Coupon Logs Screen (Cashier Web)**:
  - Accessible strictly from Cashier Web sidebar / home header.
  - Formatted like Admin Reports with search, simplified filter dialog (Date, Region, Route, Staff Role), applied filter chips, and centered pagination.
  - Displays dates in UAE Time (UTC+4) without seconds in 12-hour format: `06-11-2026 04:45 PM` (`dd-MM-yyyy hh:mm a`).
  - Fetches data exclusively from BigQuery via Cloud Run backend (`/api/cashier/invalid-coupon-logs-bigquery`) with no Firestore fallback.
  - Supports Excel export of filtered or full audit results.

---

#### 10. `functions/index.js`
* **`invalid_coupon_logs_fsexportbigquery`**:
  - Cloud Function trigger streaming writes to `riviere-a1ff4.INVALID_COUPON_LOGS.invalid_coupon_logs_raw_changelog`.

---

## 🧪 Verification & Testing Checklist

1. **Legacy Sold Coupon Books Import**:
   - Open Admin Web $\to$ Coupons $\to$ click **Import Sold Books (Excel)**.
   - Select the client `.xlsx` or `.csv` spreadsheet containing rows like:
     - `1003` | `1790508342416` | `TSAA COUPON` | `11033,11032,11030,11027`
   - Verify green SnackBar: *"Successfully imported 6 legacy sold coupon books!"*.
   - Check Firestore `COUPONBOOKS` collection: document `1790508342416_TSAA1003` is created with `status: 'SOLD'` and `currentHolderType: 'CUSTOMER'`.
2. **Salesman Current Status**:
   - Log in as Salesman $\to$ open Current Status dashboard.
   - Verify coupon book count is accurate.
   - Transfer coupon books $\to$ approve transfer $\to$ verify count updates immediately.
3. **Field Scanning & Leaf Redemption**:
   - In Sales Executive or Driver app, scan or type numeric leaf barcode `11033`.
   - Verify leaf validates and redeems successfully without ownership error.
4. **Invalid Coupon Scan Audit Dashboard**:
   - Open Cashier Web $\to$ click **Invalid Coupon Logs** button.
   - Verify initial load displays all scan attempts across all regions without pre-filtering.
   - Verify table displays: Date & Time in 12-hour UAE format (`06-11-2026 04:45 PM`), scanned barcode badge, red reason text, staff name, staff role badge, route, region, book number, and customer name.
   - Test Filter dialog: only Date, Region, Route, and Staff Role are visible.
   - Test Excel download: generates `.xlsx` file cleanly with all columns and formatted dates.
