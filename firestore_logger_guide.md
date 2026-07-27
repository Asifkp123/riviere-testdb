# 🔍 Firestore Logger — Integration Guide

> Non-blocking Firestore operation tracking with a real-time web portal

## Architecture

```mermaid
flowchart LR
    A["Your Function\n(fetchBillDetails)"] --> B["FirestoreLogger\nstartSession()"]
    B --> C["Track Operations\ntrackRead / trackWrite\ntrackQuery / trackUpdate"]
    C --> D["session.end()"]
    D --> E["Queue\n(batched, non-blocking)"]
    E -->|"fire & forget"| F["Firestore\nFIRESTORE_LOGS"]
    F --> G["Web Portal\n(real-time listener)"]
```

---

## Files Created

| File | Purpose |
|------|---------|
| [firestore_logger.dart](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/lib/Services/firestore_logger.dart) | Dart singleton service — tracks all Firestore ops |
| [firestore_logs.html](file:///Users/ktmohammedsaliq/Desktop/Spine/riviere/public/firestore_logs.html) | Web portal — beautiful real-time log viewer |

---

## How to Use

### 1️⃣ Set Global Context (once in main.dart or after login)

Call this once when the user logs in so every log inherits global user and app info automatically (`platform` is auto-detected internally as `'web'` or `'mobile'`):

```dart
import 'package:riviere/Services/firestore_logger.dart';

// In main.dart or after successful user login:
FirestoreLogger.I.setGlobalContext(
  userId: loginUserId,
  userName: userName,
  userRole: 'Sales Executive',
  route: currentRoute,
  region: userRegion,
  appVersion: '53.53',
);
```

### 2️⃣ Set Local Context (per Provider, Controller, or Screen)

Call this in your state providers or screen lifecycle methods to attach screen and module context:

```dart
// In SalesExecutiveProvider initialization:
FirestoreLogger.I.setLocalContext(
  moduleName: 'SalesExecutive',
  screenName: 'DashboardScreen',
  location: currentLocation,
  building: currentBuilding,
);
```

### 3️⃣ Add to Any Function (Session-Based Tracking)

Start a session with `startSession(functionName: '...')`, track operations as they happen, and finish with `session.end()`:

```dart
Future<void> fetchBillDetails(String billId) async {
  final session = FirestoreLogger.I.startSession(
    functionName: 'fetchBillDetails',
    customTag: 'bill-$billId',
  );

  try {
    DocumentSnapshot billDoc = await FirebaseFirestore.instance
        .collection('BILLS')
        .doc(billId)
        .get();
    session.trackRead('BILLS', billId);

    if (billDoc.exists) {
      _billData = billDoc.data() as Map<String, dynamic>?;
    }
  } catch (e) {
    session.trackError(e.toString());
  } finally {
    session.end(); // non-blocking, fire-and-forget
  }
}
```

### 4️⃣ Tracking Different Operation Types

```dart
// READ - document .get()
session.trackRead('CUSTOMERS', customerId);

// QUERY - .where().get()
session.trackQuery('BILLS', 'where STATUS == PENDING');

// WRITE - .set() / .add()
session.trackWrite('ENQUIRIES', newDocId);

// UPDATE - .update()
session.trackUpdate('CUSTOMERS', customerId);

// DELETE - .delete()
session.trackDelete('TEMP_DATA', tempId);

// BATCH WRITE
session.trackBatchWrite('STOCK', 5);

// LISTEN - snapshot listener
session.trackListen('NOTIFICATIONS', 'where userId == xyz');
```

---

## ⚡ Key Design Decisions

> [!IMPORTANT]
> **Nothing is awaited. Nothing blocks.** The logger uses a batched queue that flushes every 5 seconds. Even `session.end()` is fire-and-forget.

- **All fields are optional** — pass only what you have
- **Global context** fills in user/role/route automatically
- **Batched writes** — logs are queued and written in Firestore batches (up to 20 at a time)
- **Error resilience** — if a batch fails, entries are re-queued
- **Zero overhead** — set `FirestoreLogger.I.enabled = false` to disable completely

---

## 🌐 Web Portal Features

Open the portal at: `public/firestore_logs.html` (can also be deployed to Firebase Hosting)

| Feature | Description |
|---------|-------------|
| **Real-time updates** | Live Firestore listener, updates instantly |
| **7 stats cards** | Total logs, reads, writes, updates, deletes, queries, errors |
| **Filters** | Search, user, module, status, role, date range |
| **Sortable columns** | Click any column header to sort |
| **Detail modal** | Click any row for full breakdown with operations timeline |
| **CSV export** | Export filtered logs to CSV |
| **Clear old logs** | Delete logs older than N days |
| **Responsive** | Works on desktop, tablet, and mobile |
| **Dark theme** | Premium glassmorphism design |

---

## 📊 Data Stored Per Log Entry

| Field | Type | Description |
|-------|------|-------------|
| `id` | String | Auto-generated unique ID |
| `functionName` | String | Name of the function |
| `moduleName` | String? | Module/provider name |
| `startTime` | Timestamp | When function started |
| `endTime` | Timestamp? | When function ended |
| `durationMs` | int | Duration in milliseconds |
| `userId` | String? | Firebase auth user ID |
| `userName` | String? | Display name |
| `userRole` | String? | User role (Sales Executive, etc) |
| `loggedInRole` | String? | Role used for login |
| `route` | String? | Current route/salesman route |
| `location` | String? | Current location |
| `building` | String? | Current building |
| `jobRole` | String? | Job designation |
| `region` | String? | Region/branch |
| `platform` | String | 'web' or 'mobile' |
| `appVersion` | String? | App version string |
| `deviceInfo` | String? | Device model/OS |
| `screenName` | String? | Current screen name |
| `customTag` | String? | Any custom identifier |
| `reads` | int | Firestore read count |
| `writes` | int | Firestore write count |
| `updates` | int | Firestore update count |
| `deletes` | int | Firestore delete count |
| `queries` | int | Firestore query count |
| `batchWrites` | int | Batch write count |
| `listens` | int | Snapshot listener count |
| `totalOperations` | int | Sum of all operations |
| `collectionsAccessed` | List | Collections touched |
| `operations` | List | Detailed timeline of each op |
| `hasError` | bool | Whether an error occurred |
| `errorMessage` | String? | Error description |
| `status` | String | 'running' / 'completed' / 'error' |

---

## Example: Full Integration in SalesExecutiveProvider

```dart
Future<void> fetchEnquiries(String userId, String enquiryStatus, ...) async {
  final session = FirestoreLogger.I.startSession(
    functionName: 'fetchEnquiries',
    moduleName: 'SalesExecutive',
    customTag: 'status-$enquiryStatus',
  );

  try {
    QuerySnapshot snap = await db.collection('ENQUIRIES')
        .where('SALES_EXECUTIVE_ID', isEqualTo: userId)
        .where('STATUS', isEqualTo: enquiryStatus)
        .get();
    session.trackQuery('ENQUIRIES', 'SE=$userId, STATUS=$enquiryStatus');

    for (var doc in snap.docs) {
      // processing...
    }
    session.trackRead('ENQUIRIES'); // counted the docs read
  } catch (e) {
    session.trackError(e.toString());
  }

  session.end();
}
```
