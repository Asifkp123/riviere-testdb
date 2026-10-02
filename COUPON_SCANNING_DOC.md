# Coupon Scanning & Lifecycle Tracking Feature Documentation

**Branch:** `feature/coupon-scanning`  
**Date Initiated:** September 17, 2026  

---

## 1. Executive Summary & Objective
Implement end-to-end coupon book & leaf tracking via scanning/serial numbering:
- Inventory ingestion with serial range tracking (Book Number Start to End).
- Serialized transfers from Warehouse/Store Manager $\rightarrow$ Cashier $\rightarrow$ Salesman / Driver / Sales Executive.
- Individual coupon book and leaf lifecycle history (Issued $\rightarrow$ In-Transit $\rightarrow$ In-Hand $\rightarrow$ Sold to Customer $\rightarrow$ Leaf Scanned / Redeemed).
- Leaf-level validation to prevent double redemption or fraudulent coupon usage.

---

## 2. Current State Analysis (Existing System)

### A. How Coupons are Managed
| Area | Current Implementation | Limitation |
| :--- | :--- | :--- |
| **Master Creation** | Created in Admin (`COUPONS` collection) with `SERIAL_NUMBER` (series/prefix), `LEAF_COUNT`, `PRICE`, etc. | Purely master metadata; does not represent tangible inventory units. |
| **Inventory & Transfers** | Handled in Store Manager Web & Cashier Web via `STOCK_TRANSFER` (`TRANSFER_TYPE: "COUPON_TRANSFER"`). | Handled strictly as numeric quantities (e.g. quantity = 10 books). No individual book/leaf identity. |
| **Customer Storage** | Stored on Customer document under `COUPONS` field as aggregate numbers: `TOTAL_LEAF`, `CURRENT_STOCK`. | Only aggregate numbers. No link to which book or leaf serial was assigned. |
| **Redemption** | Salesman/Driver/Customer Care decrements customer `CURRENT_STOCK` and writes `COUPON_DETAILS` in bill. | No leaf validation. Cannot trace leaf origin, counterfeit, or duplicate redemption. |
| **Scanning UI** | "Scan Barcode and Redeem" button exists in Sales Executive Phone Order screen (`sales_details_screen.dart`), but `onPressed: () {}` is empty. | No scanner integration or barcode parsing logic implemented yet. |

### B. Summary of Specific Inquiries
- **How transfers are done & in which module?**
  - Store Manager Web $\rightarrow$ Cashier: `CouponTransferScreen.dart` writes to `STOCK_TRANSFER`.
  - Cashier Web $\rightarrow$ Salesman/Driver: `casher_controller.dart` (`submitCouponTransfer`) records loading/unloading quantities.
- **Can we get history of coupon books currently?**
  - **No.** Only bulk quantity transfer logs exist. No individual book serial records exist.
- **Can we get coupon leaf history / used or unused status?**
  - **No.** Currently only a counter (`CURRENT_STOCK` vs `TOTAL_LEAF`) is decremented on redemption. Individual leafs have no identity or lifecycle status.

---

## 3. Barcode & Leaf Number Calculation Logic

### A. Numbering Format
* **Series Prefix:** 2 or more letters (e.g., `AA`, `AB`)
* **Book ID / Barcode:** Series + Numeric Book Number (e.g., `AA34503`)
* **Leaf ID / Barcode:** Series + Numeric Leaf Number (e.g., `AA379523`)
* **Leaf Count ($L$):** Defined on the Series / Master Coupon (e.g., $L = 11$)

### B. Formulas
Given Book Number $N$ and Leaf Count $L$:
$$\text{Last Leaf Numeric} = N \times L$$
$$\text{First Leaf Numeric} = (N \times L) - L + 1 = (N - 1) \times L + 1$$
$$\text{Leaf Range} = [\text{Series} + \text{First Leaf Numeric}] \quad\text{to}\quad [\text{Series} + \text{Last Leaf Numeric}]$$

**Verified Proof (from physical book AA34503 with 11 leaves):**
* $N = 34503$, $L = 11$
* $\text{Last Leaf} = 34503 \times 11 = 379533 \implies \mathbf{AA379533}$
* $\text{First Leaf} = 379533 - 11 + 1 = 379523 \implies \mathbf{AA379523}$
* Leaves in book: `AA379523` through `AA379533` (Exactly 11 leaves).

### C. Deriving Parent Book from Any Scanned Leaf
Given any scanned Leaf ID (e.g. `AA379523`):
* Extract Series: `AA`
* Extract Leaf Number $X$: $379523$
$$\text{Book Number } N = \left\lfloor\frac{X - 1}{L}\right\rfloor + 1 = \left\lfloor\frac{379522}{11}\right\rfloor + 1 = 34502 + 1 = \mathbf{34503}$$
$$\text{Leaf Index within Book} = ((X - 1) \bmod L) + 1 = (379522 \bmod 11) + 1 = \mathbf{1}\text{ (First Leaf)}$$
$$\text{Parent Book ID} = \mathbf{AA34503}$$

---

## 4. Finalized Database Architecture

### A. `COUPON_SERIES` Collection
* **Doc ID:** `seriesId` (e.g. `AA`)
* **Fields:**
  * `name`: String (e.g. `AA`)
  * `active`: bool
  * `withproduct`: bool
  * `leafCount`: int (e.g. 11)
  * `createdById`: String
  * `createdByName`: String
  * `createdAt`: Timestamp

### B. `COUPONBOOKS` Collection
* **Doc ID:** `bookId` (e.g. `AA34503`)
* **Fields:**
  * `bookId`: String (`AA34503`)
  * `bookNumber`: int (`34503`)
  * `seriesName`: String (`AA`)
  * `couponId`: String (Master Coupon ID)
  * `couponName`: String (e.g. "AED 70 - 11 Coupons")
  * `totalLeafCount`: int (11)
  * `useCount`: int (0)
  * `pendingCount`: int (11)
  * `useCompleted`: bool (false)
  * `firstLeafNumber`: String (`AA379523`)
  * `lastLeafNumber`: String (`AA379533`)
  * `regionId`: String
  * `regionName`: String
  * `couponBookPrice`: double (70.0)
  * `leafPrice`: double
  * `currentHolderType`: String (`"WAREHOUSE"` | `"CASHIER"` | `"SALESMAN"` | `"CUSTOMER"`)
  * `currentHolderId`: String
  * `currentHolderName`: String
  * `salesStatus`: bool (false until sold to customer)
  * `customerDetails`: Map `{ customerId, customerName, customerPhone, route }` (populated upon sale)
  * `saleDetails`: Map `{ staffId, staffName, date, billId }` (populated upon sale)
  * `createdAt`: Timestamp

#### Subcollection: `COUPONBOOKS/{bookId}/leafs`
* **Doc ID:** `leafId` (e.g. `AA379523`)
* **Fields:**
  * `leafId`: String (`AA379523`)
  * `leafNumber`: int (`379523`)
  * `leafIndex`: int (1 to 11)
  * `bookId`: String (`AA34503`)
  * `seriesName`: String (`AA`)
  * `couponId`: String
  * `status`: String (`"UNUSED"` | `"USED"` | `"CANCELLED"`)
  * `leafPrice`: double
  * `customerId`: String (customer ID once book is sold)
  * `customerName`: String
  * `redeemedAt`: Timestamp?
  * `redeemedByStaffId`: String?
  * `redeemedByStaffName`: String?
  * `billId`: String? (Bill in which leaf was redeemed)

#### Subcollection: `COUPONBOOKS/{bookId}/history`
* **Doc ID:** Auto ID / Timestamp
* **Fields:**
  * `action`: String (`"CREATED"` | `"TRANSFERRED"` | `"SOLD_TO_CUSTOMER"` | `"LEAF_REDEEMED"`)
  * `fromHolderType`: String
  * `fromHolderId`: String
  * `toHolderType`: String
  * `toHolderId`: String
  * `performedById`: String
  * `performedByName`: String
  * `timestamp`: Timestamp

### C. `COUPON_BOOK_TRANSFERS` Collection
* **Doc ID:** `transferId`
* **Fields:**
  * `transferId`: String
  * `fromType`: String (`"WAREHOUSE"` | `"CASHIER"`)
  * `fromId`: String
  * `toType`: String (`"CASHIER"` | `"SALESMAN"`)
  * `toId`: String
  * `seriesName`: String
  * `couponId`: String
  * `startBookNumber`: int
  * `endBookNumber`: int
  * `totalBooks`: int
  * `bookIds`: List<String>
  * `status`: String (`"Pending"` | `"Approved"` | `"Rejected"`)
  * `createdAt`: Timestamp

---

### D. `COUPON_INVENTORY_BATCHES` Collection
* **Doc ID:** `batchId` (e.g. `BATCH_AA_100_100000`)
* **Fields:**
  * `batchId`: String
  * `seriesName`: String (e.g. `AA`)
  * `couponId`: String
  * `couponName`: String
  * `startBook`: int
  * `endBook`: int
  * `totalBooks`: int
  * `availableStartBook`: int
  * `leafCount`: int
  * `firstLeafNumber`: String
  * `lastLeafNumber`: String
  * `regionId`: String
  * `regionName`: String
  * `addedById`: String
  * `addedByName`: String
  * `status`: String (`"ACTIVE"` | `"EXHAUSTED"`)
  * `createdAt`: Timestamp

---

## 5. Non-Negotiable Constraints & Safety Rules
1. **Zero Disruption to Existing Billing:**
   - Do NOT modify or replace existing bill generation, payment logic, or `BILLS` collection schemas.
   - Coupon scanning and book tracking must be pure additive layers.
2. **Follow Repository & Firestore Rules:**
   - Strictly adhere to `AGENTS.md`: No converting fetch methods (stream vs get), no caching transactional queries, no unauthorized query alterations.

---

## 6. Implementation Progress & Change Log
- **2026-09-17:**
  - Created feature branch `feature/coupon-scanning`.
  - Audited codebase across Admin, Store Manager, Cashier, Salesman, and Customer Care modules.
  - Formulated and verified continuous leaf numbering mathematics ($L \times B$ and parent derivation).
  - Created `CouponSeriesModel` for `COUPON_SERIES` collection.
  - Implemented `AdminProvider` series methods (`fetchCouponSeries`, `addNewCouponSeries`, cache invalidation).
  - Integrated Coupon Series Dropdown and "+ Add New Series" dialog in Admin `addCouponScreen.dart` with automatic leaf count population.
  - Created `CouponInventoryBatchModel` and `CouponBookModel` for `COUPON_INVENTORY_BATCHES`, `COUPONBOOKS`, `leafs`, and `COUPON_BOOK_TRANSFERS`.
  - Added range overlap checking ($O(1)$ read collision detection) and batch inward in `StoreManagerWebProvider`.
  - Implemented Store Manager -> Cashier Serialized Transfer UI in `CouponTrasnferScreen.dart` with dual-mode switch (Serialized Range vs Quantity) and live leaf preview cards.
  - Added Serialized Book Range Inward entry in Store Manager Web (`InventoryInStoreMangerWeb` via `ExpandableCouponInventoryCard`):
    - Expandable card per coupon with Series & Leaf count badges.
    - Start Book # and End Book # inputs with dynamic calculation of Total Books and Leaf Serial Range.
    - Auto-populates quantity and creates inward batch in `COUPON_INVENTORY_BATCHES` with overlap prevention during `addInventory`.
  - Added batch creation of `COUPONBOOKS` documents and their subcollection `leafs` in `submitSerializedCouponTransferToCashier`.
  - Implemented Cashier -> Salesman Serialized Transfer in `CashierCouponTransferPage.dart` and `casher_controller.dart` (`submitSerializedCouponTransferToStaff`), with book range validation, ownership verification, and ledger logging in `COUPON_BOOK_TRANSFERS` & `STOCK_TRANSFER`.
  - Updated `salesExecutiveProvider.dart` on bill completion to mark scanned coupon books as `status: 'SOLD'`, bound to customer ID/name.
  - Implemented Leaf Barcode Scanning modal and Leaf Burning in `sales_details_screen.dart`:
    - Scans or enters leaf barcode (e.g., `AA379523`).
    - Reverse calculates parent book ($N = \lfloor(X - 1)/L\rfloor + 1 = 34503$).
    - Verifies book exists in `COUPONBOOKS`, has been sold to customer, and leaf is unused in `COUPONBOOKS/{id}/leafs/{leafId}`.
    - Increments the sale item's redeemed coupon quantity.
    - On bill confirmation (`handleSale`), automatically burns the leaf in `COUPONBOOKS/{id}/leafs/{leafId}`, updates parent book `useCount`/`pendingCount`, and writes audit log to `coupon_redemptions`.
  - Reconciled `CouponModel` with `serialNumber` and `couponPrice` getter across `SalesManager/modalClass/coupenModel.dart` and `store manager (Web)/modal/couponModel.dart`.
- **2026-09-21:**
  - Implemented Coupon Sale Book scanning in `sales_details_screen.dart` and `salesExecutiveProvider.dart`:
    - Created `ShowCouponBookScanDialog` with dual input (camera barcode scanner and text entry).
    - Validates book exists in `COUPONBOOKS`, is held by current staff (`currentHolderId`), is not previously sold, and not duplicated in cart.
    - Matches book's coupon master, selects/increments quantity in `salesManPro.couponsDataList`, updates order totals, and shows chips with removal support.
    - On `handleSale`, invokes `finalizeScannedCouponBooksSale` to mark books as `SOLD`, bind customer details, and record history in `COUPONBOOKS/{bookId}/history`.
  - Activated Leaf Redemption scanning UI in `sales_details_screen.dart`:
    - Fixed condition to show "Scan Barcode and Redeem" button and scanned leaves list when `salesmanPro.selectedPaymentTypes.contains('Coupon')`.
    - Integrated `ShowCouponLeafScanDialog` with continuous leaf math, unused validation, cart sync, and Firestore burning on `handleSale`.
  - Verified with `dart analyze`: **0 compilation errors**.
- **2026-09-29:**
  - Implemented Web & Cross-Platform Camera Barcode Scanning Modal:
    - Created `WebCouponCameraScannerDialog` (`lib/Modules/Common/web_coupon_camera_scanner_dialog.dart`) leveraging `mobile_scanner: ^6.0.11` with official Flutter Web camera stream support.
    - Viewfinder featuring animated scanning reticle laser, camera flip switcher (front/back), dark slate UI, haptic feedback, and error fallback with manual text input.
    - Supports **Single Scan Mode** (auto-dismiss on scan) and **Continuous Multi-Scan Mode** (sequential scanning with live chip preview and batch addition).
    - Barcode cleaning & mathematical parent derivation (`cleanCouponBarcode`): converts leaf barcodes (e.g. `AA379523`) or book barcodes (`AA34503`) to correct series and book number.
  - Integrated Camera Scanning into **Store Manager - Inventory In** (`expandable_coupon_inventory_card.dart`):
    - Added "Scan Camera" auto-workflow in range header: scans Start Book, then immediately prompts to scan End Book.
    - Added camera icon buttons on both Start Book # and End Book # text fields.
  - Integrated Camera Scanning into **Store Manager - Coupon Transfer** (`CouponTrasnferScreen.dart`):
    - Added "Scan Camera" button per range header and camera suffix icons on Start and End Book Number inputs.
  - Integrated Camera Scanning into **Cashier - Coupon Transfer** (`CashierCouponTransferPage.dart`):
    - Added continuous multi-scan "Camera Scan" button to scan multiple coupon books hands-free in sequence into dynamic fields.
    - Added camera scan button to each individual book input row (`#1`, `#2`, ...).
  - Integrated Camera Scanning into **Store Manager - Barcode Scanner Test Page** (`barcode_scanner_test_page.dart`):
    - Added camera scan buttons on START and END coupon test cards.
  - Enhanced **Staff Coupon Transfer** (`StaffCouponTransferMobilePage.dart`):
    - Added web-safe camera scanner trigger using `WebCouponCameraScannerDialog`.

---

## 7. End-to-End Workflow Verification

```
[1. Admin Web]
  Create Coupon Series ("AA", 11 leaves)
  Create Master Coupon with Series "AA"
         │
         ▼
[2. Store Manager Web - Inventory In]
  Inward from Purchase / Production Unit:
  Expand "Book Range" -> Enter Start Book (e.g. 100) & End Book (e.g. 500)
  ==> Overlap check + creates `COUPON_INVENTORY_BATCHES` + `STOCK_TRANSFER`
         │
         ▼
[3. Store Manager Web - Coupon Transfer]
  Transfer Serialized Range (e.g. AA 100 to 150) -> Cashier
  ==> Generates `COUPONBOOKS` & `leafs` subcollections
         │
         ▼
[4. Cashier Web - Coupon Transfer]
  Serialized Transfer (e.g. AA 100 to 120) -> Salesman
  ==> Updates `currentHolderId` in `COUPONBOOKS` + logs `COUPON_BOOK_TRANSFERS`
         │
         ▼
[5. Salesman Mobile App]
  A. Book Sale:
     Salesman scans cover barcode (AA100) -> Added to bill.
     On Bill Save -> Book updated to status: 'SOLD', bound to Customer.
  B. Leaf Redemption:
     "Scan Barcode and Redeem" -> Scans leaf (e.g. AA1100).
     Auto-derives parent book AA100, checks leaf unused.
     On Bill Complete -> Leaf marked USED, redeemed in Firestore.
```



