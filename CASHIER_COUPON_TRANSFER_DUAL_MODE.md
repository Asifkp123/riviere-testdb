# Coupon Transfer Dual Mode: Serialized vs Bulk Quantity (Store Manager & Cashier)

## 📌 Overview
This document provides instructions for switching and managing **Serialized Coupon Transfer** and **Bulk Quantity Transfer** modes across **Store Manager** and **Cashier** modules in Riviere.

Both modules support dual-mode operation:
1. **Serialized Transfer Mode**:
   - **Store Manager**: Transfers specific coupon book ranges (start book & end book numbers) to cashiers. Verifies inventory in `COUPON_INVENTORY_BATCHES` and creates serialized records in `COUPONBOOKS` and `COUPON_BOOK_TRANSFERS`.
   - **Cashier**: Scans / enters serialized book barcodes to issue coupons to salesmen/executives (*Loading*) or return books (*Unloading*).
2. **Bulk Quantity Transfer Mode**:
   - Transfers coupons strictly by numeric quantity without tracking book or leaf serial numbers. Updates stock counts in `STOCKS`.

---

## 🔘 Current Configuration Status
* **Store Manager UI**: **OFF / Disabled (Clicks Blocked)**. Classic Bulk Quantity flow is active; Serialized tab is rendered at 0.45 opacity with a lock icon.
* **Cashier UI**: **OFF / Disabled (Clicks Blocked)**. Classic Bulk Quantity flow is active; Serialized tab is rendered at 0.45 opacity with a lock icon.

---

## 🎛️ How to Turn Serialized Mode ON / OFF (Developer Guide)

### 1. Store Manager Web
**File**: [`lib/Modules/store manager (Web)/views/CouponTransfer/CouponTrasnferScreen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/store%20manager%20%28Web%29/views/CouponTransfer/CouponTrasnferScreen.dart#L263-L305)

#### 🟢 TO TURN ON (Active / Clickable):
```dart
// Serialized option: Enabled
Expanded(
  child: GestureDetector(
    onTap: () {
      if (!isSerializedTransfer) {
        setState(() {
          isSerializedTransfer = true;
        });
      }
    },
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isSerializedTransfer ? blue3F9D : greyF3F3,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.qr_code_scanner,
              size: 18,
              color: isSerializedTransfer ? Colors.white : grey5454,
            ),
            const SizedBox(width: 8),
            Text(
              'Serialized Transfer (By Book Range)',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: isSerializedTransfer ? Colors.white : grey5454,
              ),
            ),
          ],
        ),
      ),
    ),
  ),
),
```

#### 🔴 TO TURN OFF (Disabled / Clicks Blocked with Lock Icon):
```dart
// Serialized option: Clicks blocked & UI disabled
Expanded(
  child: Opacity(
    opacity: 0.45,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isSerializedTransfer ? blue3F9D : greyF3F3,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.qr_code_scanner,
              size: 18,
              color: isSerializedTransfer ? Colors.white : grey5454,
            ),
            const SizedBox(width: 8),
            Text(
              'Serialized Transfer (By Book Range)',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: isSerializedTransfer ? Colors.white : grey5454,
              ),
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.lock_outline_rounded,
              size: 14,
              color: grey5454,
            ),
          ],
        ),
      ),
    ),
  ),
),
```

---

### 2. Cashier Web
**File**: [`lib/Modules/Cashier(Web)/Views/CashierCouponTransferPage.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Cashier(Web)/Views/CashierCouponTransferPage.dart#L2045-L2090)

#### 🟢 TO TURN ON (Active / Clickable):
```dart
// Serialized option: Enabled
Expanded(
  child: InkWell(
    borderRadius: BorderRadius.circular(8),
    onTap: () {
      if (!isSerializedTransfer) {
        setState(() {
          isSerializedTransfer = true;
        });
      }
    },
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isSerializedTransfer ? blue3F9D : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        boxShadow: isSerializedTransfer
            ? [
                BoxShadow(
                  color: blue3F9D.withValues(alpha: 0.25),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.qr_code_scanner,
            size: 18,
            color: isSerializedTransfer ? Colors.white : const Color(0xFF64748B),
          ),
          const SizedBox(width: 8),
          Text(
            'Book Scan / Serialized',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: isSerializedTransfer ? Colors.white : const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    ),
  ),
),
```

#### 🔴 TO TURN OFF (Disabled / Clicks Blocked with Lock Icon):
```dart
// Serialized option: Clicks blocked & UI disabled
Expanded(
  child: Opacity(
    opacity: 0.45,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isSerializedTransfer ? blue3F9D : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.qr_code_scanner,
            size: 18,
            color: Color(0xFF94A3B8),
          ),
          SizedBox(width: 8),
          Text(
            'Book Scan / Serialized',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF94A3B8),
            ),
          ),
          SizedBox(width: 6),
          Icon(
            Icons.lock_outline_rounded,
            size: 14,
            color: Color(0xFF94A3B8),
          ),
        ],
      ),
    ),
  ),
),
```

---

## 🏷️ Default Initial Tab Selection
To change which tab opens first when the screen is navigated to:
- **Default to Bulk**: `bool isSerializedTransfer = false;` (Line 28 in `CashierCouponTransferPage.dart` / Line 25 in `CouponTrasnferScreen.dart`).
- **Default to Serialized**: Change declaration to `bool isSerializedTransfer = true;`.

---

## 📂 Relevant Files
1. [`lib/Modules/store manager (Web)/views/CouponTransfer/CouponTrasnferScreen.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/store%20manager%20%28Web%29/views/CouponTransfer/CouponTrasnferScreen.dart)
2. [`lib/Modules/Cashier(Web)/Views/CashierCouponTransferPage.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Cashier(Web)/Views/CashierCouponTransferPage.dart)
3. [`lib/Modules/store manager (Web)/Controllers/store_manager_web_controller.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/store%20manager%20%28Web%29/Controllers/store_manager_web_controller.dart)
4. [`lib/Modules/Cashier(Web)/Controllers/casher_controller.dart`](file:///Users/asifkp/StudioProjects/riviere/lib/Modules/Cashier(Web)/Controllers/casher_controller.dart)
5. [`FIRESTORE_OPTIMIZATION_REVERSAL_GUIDE.md`](file:///Users/asifkp/StudioProjects/riviere/FIRESTORE_OPTIMIZATION_REVERSAL_GUIDE.md)
