# Customer Care (Web) — Complete Implementation Documentation (`ex_khaleel` Branch)

This document provides a complete technical analysis of all code changes introduced on the `ex_khaleel` Git branch compared to `master` (`c665a423e`).

---

## 1. Git Overview & Changed Files Summary

- **Base Branch (`master`):** `c665a423e08937a13dc868f8ece195d77c766a73`
- **Target Branch (`ex_khaleel`):** `1013b5c79`
- **Total Diff Stats:** `10 files changed, 1889 insertions(+), 73 deletions(-)`

### Added Files (`A`)
| File | Purpose |
| :--- | :--- |
| `lib/utils/form_clipboard_helper.dart` | Shared JSON-based clipboard copy/paste helper (`FormClipboardHelper`) and reusable `CopyButton` widget. |
| `lib/Modules/Customer Care (Web)/Widgets/save_draft_button.dart` | Reusable outlined `SaveDraftButton` widget with loading indicator for Customer Care forms. |

### Modified Files (`M`)
| File | Summary of Changes |
| :--- | :--- |
| `lib/Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart` | Added Firestore draft load/save/delete methods and loading/saving state flags for Shift Location, Raise a Ticket, Phone Order, and Service Request; added `deletePhoneOrderDraft` call on phone order submission. |
| `lib/Modules/Customer Care (Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart` | Integrated `CopyButton`, `Ctrl+V`/`Cmd+V` paste (`FormClipboardHelper`), `SaveDraftButton`, auto-load draft on init, `_hasUserEdited` race-condition guard, `_clearAndClose()` state cleanup, and draft deletion on successful submit. |
| `lib/Modules/Customer Care (Web)/Widgets/raise_a_ticket_for_customer.dart` | Integrated `SaveDraftButton`, auto-load draft on init, `_hasUserEdited` guard, form reset on cancel, and draft deletion on successful ticket submission. |
| `lib/Modules/Customer Care (Web)/views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart` | Integrated `SaveDraftButton`, auto-load draft on init (when `!isEdit && !isReassign`), `_hasUserEdited` guard, and `_clearAndClose()` cleanup. |
| `lib/Modules/Customer Care (Web)/Widgets/serviceRequestForCustomerCare.dart` | Integrated `SaveDraftButton`, auto-load draft on init (when `requestId.isEmpty && !isReassign`), `_hasUserEdited` guard, `_clearAndClose()` cleanup, initial assignment state reset, and draft deletion on successful submit. |
| `lib/Modules/Customer Care (Web)/Widgets/showDialogs/addNewCustomer.dart` | Integrated `CopyButton` and `Ctrl+V`/`Cmd+V` paste via `FormClipboardHelper`. |
| `lib/Modules/Customer Care (Web)/views/newConnectionScreen.dart` | Integrated `CopyButton` and `Ctrl+V`/`Cmd+V` paste via `FormClipboardHelper`. |
| `lib/main.dart` | Uncommented `home: const SplashScreen(), /// CUSTOMER CARE` and removed/commented duplicate `StockTransferReportPage()` / `SplashScreenFleetManager()` test comment. |

---

## 2. Feature 1: Customer Care Copy & Paste (Clipboard Helper)

### 2.1 `lib/utils/form_clipboard_helper.dart`

Contains two public classes: `FormClipboardHelper` and `CopyButton`.

#### `FormClipboardHelper`
Provides structured JSON clipboard serialization so copied fields from one form can be pasted back into the same form type without overwriting uncopied/empty fields.

- **`copyFields({required BuildContext context, required String formType, required Map<String, String> Function() readFields})`**
  1. Invokes `readFields()` and filters out entries where `value.trim().isEmpty`.
  2. Returns early if `fields` is empty.
  3. Encodes payload as JSON:
     ```json
     {
       "type": "<formType>",
       "fields": {
         "<fieldKey>": "<fieldValue>"
       }
     }
     ```
  4. Writes JSON string to system clipboard via `Clipboard.setData(ClipboardData(text: payload))`.
  5. Displays a `SnackBar` (`Copied <N> field(s) to clipboard`, 2s duration, floating bottom-right on `kIsWeb`).

- **`pasteFields({required BuildContext context, required String formType, required Map<String, void Function(String value)> fieldSetters})`**
  1. Reads `Clipboard.kTextPlain` via `Clipboard.getData(...)`.
  2. Parses JSON safely (`try/catch`), returning early on invalid JSON or non-map payloads.
  3. Validates `decoded['type'] == formType` to prevent cross-form paste mismatches.
  4. Iterates `fieldSetters`; for each key present in `decoded['fields']` with a non-empty `String` value, invokes `setter(val)`.
  5. Runs silently without showing a snackbar on paste.

#### `CopyButton` (StatelessWidget)
Reusable outlined pill button wrapped in `Tooltip` and `InkWell(canRequestFocus: false)`.

- **Constructor parameters & defaults:**
  - `required VoidCallback onTap`
  - `String label = 'Copy'`
  - `String tooltip = 'Copy filled fields'`
  - `IconData icon = Icons.copy`
  - `Color color = const Color(0xFF3F9DD1)`
  - `Color backgroundColor = Colors.white`
  - `double borderRadius = 8`
  - `EdgeInsetsGeometry padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 6)`
  - `double fontSize = 10`
  - `double iconSize = 14`

---

### 2.2 Forms Using `FormClipboardHelper` & `CopyButton`

All three forms bind `Ctrl + V` (`LogicalKeyboardKey.keyV, control: true`) and `Cmd + V` (`LogicalKeyboardKey.keyV, meta: true`) using `CallbackShortcuts`.

#### A. Shift Customer Dialog (`ShiftCustomer_showDialogue.dart`)
- **Payload Type:** `'riviere_shift_customer_form'`
- **UI Placement:** Header `Row` next to the close (`Icons.cancel`) icon. Wrapped in `CallbackShortcuts` + `Focus(focusNode: _dialogFocusNode, autofocus: true)`.
- **Helper:** `_readAutoText(autoController, fallbackController)` reads from autocomplete controller first, falling back to the standard controller.
- **Copied / Pasted Fields (12):**
  - `customerMessage` -> `provider.messageController`
  - `route` -> `provider.routeController` + `provider.setRoute(v, provider.routeID)`
  - `location` -> `salesExPro.enquiryCustomerLocationCt` + triggers `provider.getBuildingsByRegion(selectedRegion, v.trim())` on paste
  - `buildingLocation` -> `mapPro.shiftLocationController` + `mapPro.locationTextAdd(v)` on paste
  - `streetName` -> `provider.streetNameForShiftCustomerController`
  - `landmark` -> `provider.landmarkShiftCustomerController`
  - `buildingName` -> `provider.buildingNameShiftCustomerController` & `provider.buildingNameAutoController`
  - `buildingNumber` -> `provider.buildingNumberShiftCustomerController` & `provider.buildingNumberAutoController`
  - `floorNumber` -> `provider.floorNumberShiftCustomerController`
  - `roomNumber` -> `provider.roomNumberShiftCustomerController`
  - `bottlesCarried` -> `provider.bottlesCarriedShiftCustomerController`
  - `bottlesNeeded` -> `provider.bottlesNeededShiftCustomerController`

#### B. Add New Customer (`addNewCustomer.dart`)
- **Payload Type:** `'riviere_add_new_customer_form'`
- **UI Placement:** Tab bar `Row` (aligned right via `Spacer()`). Wrapped in `CallbackShortcuts`.
- **Copied / Pasted Fields (24):**
  - `customerMessage` (`log.customerMsgController`), `customerName`, `route` (also calls `log.setRoute(v, log.routeID)`), `location`, `buildingName`, `buildingNumber`, `buildingLocation` (`log.customerBuildingLocation`), `floorNumber`, `roomNumber`, `email`, `streetName`, `landmark` (`log.landMarkController`), `noOfDispenser`, `weeklyConsumption`, `previousAmount`, `currentSupplier`, `authorityName`, `authorityNumber`, `designation`, `trnNumber`, `creditLimit`, `effectiveDate` (`_effectiveDateController`), `remarks` (`log.remarkController`).

#### C. New Connection Screen (`newConnectionScreen.dart`)
- **Payload Type:** `'riviere_new_connection_form'`
- **UI Placement:** Top header `Row` before the close button. Wrapped in `CallbackShortcuts`.
- **Copied / Pasted Fields (23):**
  - `customerMessage` (`log.messageController`), `customerName`, `whatsAppNumber`, `route` (also calls `log.setRoute(v, log.routeID)`), `location`, `buildingName`, `buildingNumber`, `buildingLocation` (`log.customerBuildingLocation`), `floorNumber`, `roomNumber`, `email`, `streetName`, `landmark` (`log.landMarkController`), `noOfDispenser`, `weeklyConsumption`, `previousAmount`, `currentSupplier`, `authorityName`, `authorityNumber`, `designation`, `trnNumber`, `creditLimit`, `remarks` (`log.remarkController`).

---

## 3. Feature 2: Customer Care Draft System

### 3.1 Reusable UI Widget: `SaveDraftButton` (`save_draft_button.dart`)

- Outlined button (`82 x 28` default) styled with `blue3F9D` border/text/icon and `whiteFFFF` background.
- Displays a `14x14` `CircularProgressIndicator` when `isLoading == true` and disables `onTap`.
- Displays `Icons.save_outlined` + `label` (default `'Draft'`) inside a `FittedBox`.

---

### 3.2 Firestore Operations (`CustomerCareWebMainProvider.dart`)

All four Customer Care draft flows share a single Firestore collection and composite document ID pattern:

- **Collection:** `'CUSTOMER_CARE_DRAFTS'` (`_shiftCustomerDraftsCollection`)
- **Document ID Format:** `_draftDocId(page, cusId)` -> `'${page}_${cusId.trim()}'`
  - `SHIFT_LOCATION_<cusId>`
  - `RAISE_TICKET_<cusId>`
  - `PHONE_ORDER_<cusId>`
  - `SERVICE_REQUEST_<cusId>`
- **Operations Used:**
  - **Load:** `db.collection('CUSTOMER_CARE_DRAFTS').doc(docId).get()` (one-shot `.get()`, validates `doc.exists`, `customerId`, and `page` match).
  - **Save:** `db.collection('CUSTOMER_CARE_DRAFTS').doc(docId).set(draftData)` (includes `updatedAt: FieldValue.serverTimestamp()`).
  - **Delete:** `db.collection('CUSTOMER_CARE_DRAFTS').doc(docId).delete()` (called automatically after successful form submission).

---

### 3.3 Provider Methods & State Flags (`CustomerCareWebMainProvider`)

#### 1. Shift Customer Draft (`page: 'SHIFT_LOCATION'`)
- **Flags:** `isShiftDraftLoading`, `isSavingShiftDraft`
- **Methods:**
  - `loadShiftCustomerDraft(String cusId, BuildContext context, {required bool Function() shouldAbort})`
  - `_applyShiftCustomerDraftData(Map<String, dynamic> data, BuildContext context)`
  - `saveShiftCustomerDraft(String cusId, BuildContext context, {required String fallbackRegion, required String buildingName, required String buildingNumber})`
  - `deleteShiftCustomerDraft(String cusId)`
- **Stored Fields:**
  - `customerId`, `page`, `customerMessage`, `isSameBuilding`, `regionName`, `regionId`, `route`, `routeId`, `location`, `buildingLocation`, `mapAddress`, `latitude`, `longitude`, `streetName`, `landmark`, `buildingName`, `buildingNumber`, `sectionNo`, `floorNumber`, `roomNumber`, `bottlesCarried`, `shiftingDate` (ISO-8601), `bottlesNeeded`, `deliveryDays` (`List<String>`), `deliveryDayText`, `isOrderDetailsVisible`, `selectedJobRoleId`, `selectedJobRoleName`, `selectedAgents` (`Callbackmodel.toJson()`), `selectedExecutive` (`Callbackmodel.toJson()`), `selectedPhoneOrderRouteId`, `updatedAt`.
- **Restore Behavior:** Restores region selection & triggers `getRoutesByRegionCCForRoute`, `salesExPro.fetchLocation`, `getBuildingsByRegion`, `mapPro.setLocationAndAddress` / `setSelectedAddress`, `setSectionNo`, `setShiftingDate`, `toggleOrderDetailsVisible`, job role selection in `fetchShiftLocationJobRolesList`, and `Callbackmodel.fromJson` lists.

#### 2. Raise a Ticket Draft (`page: 'RAISE_TICKET'`)
- **Flags:** `isRaiseTicketDraftLoading`, `isSavingRaiseTicketDraft`
- **Methods:**
  - `loadRaiseTicketDraft(String cusId, {required bool Function() shouldAbort})`
  - `_applyRaiseTicketDraftData(Map<String, dynamic> data)`
  - `saveRaiseTicketDraft(String cusId)`
  - `deleteRaiseTicketDraft(String cusId)`
- **Stored Fields:**
  - `customerId`, `page`, `customerMessage`, `complaintBrief`, `deliveryDate` (ISO-8601), `chosenComplaint`, `chosenComplaintId`, `selectedSubOption`, `subDetailComplaint`, `bottleQuantity`, `otherComplaintText`, `selectedJobRoleId`, `selectedJobRoleName`, `selectedAgents`, `selectedExecutive`, `selectedPhoneOrderRouteId`, `updatedAt`.
- **Restore Behavior:** Restores complaint hierarchy (`updateComplaintSelection`, `updateSubOptionSelection`, `updateSubOptionDetailSelection`), `updateBottleQuantity`, `updateOtherComplaintText`, `updateDate`, and job role selection in `fetchRaiseTicketJobRolesList`.

#### 3. Phone Order Draft (`page: 'PHONE_ORDER'`)
- **Flags:** `isPhoneOrderDraftLoading`, `isSavingPhoneOrderDraft`
- **Methods:**
  - `loadPhoneOrderDraft(String cusId, {required bool Function() shouldAbort})`
  - `_applyPhoneOrderDraftData(Map<String, dynamic> data)`
  - `savePhoneOrderDraft(String cusId)`
  - `deletePhoneOrderDraft(String cusId)`
- **Stored Fields:**
  - `customerId`, `page`, `customerMessage`, `deliveryDate` (ISO-8601), `isUrgentOrderSelected`, `products` (`List<Map>` with `productName`, `productId`, `quantity`, `proQuantityText`), `selectedJobRoleId`, `selectedJobRoleName`, `selectedAgents`, `selectedExecutive`, `selectedPhoneOrderRouteId`, `updatedAt`.
- **Restore Behavior:** Restores urgent order toggle, matches products by `productName` or `productID` in `selectedProductsForCC` and updates `selectedProducts[idx].proQuantity.text` + `updateQuantity(idx, qtyVal)`, and restores job role selection in `fetchPhoneOrderJobRolesList`.
- **Auto-Delete:** `addCustomerPhoneOrder(...)` calls `await deletePhoneOrderDraft(customerId);` before `clearPhoneOrder()`.

#### 4. Service Request Draft (`page: 'SERVICE_REQUEST'`)
- **Flags:** `isServiceRequestDraftLoading`, `isSavingServiceRequestDraft`
- **Methods:**
  - `loadServiceRequestDraft(String cusId, {required bool Function() shouldAbort})`
  - `_applyServiceRequestDraftData(Map<String, dynamic> data)`
  - `saveServiceRequestDraft(String cusId)`
  - `deleteServiceRequestDraft(String cusId)`
- **Stored Fields:**
  - `customerId`, `page`, `customerMessage`, `complaintBrief`, `serviceRequestDate` (ISO-8601), `selectedComplaint`, `isOutsideCooler`, `selectedJobRoleId`, `selectedJobRoleName`, `selectedAgents`, `selectedExecutive`, `selectedPhoneOrderRouteId`, `updatedAt`.
- **Restore Behavior:** Restores `updateServiceRequestDate`, `complaintSelection`, `toggleOutsideCooler`, and job role selection in `jobRollsList`.

---

### 3.4 UI Integration Details Across Draft-Enabled Screens

| Screen / Dialog | Auto-Load Condition | Race-Condition Guard | Draft Save Feedback | Cleanup on Cancel/Close | Auto-Delete on Submit |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `ShiftCustomer_showDialogue` | Always in `initState` post-frame (`_loadDraftIfExists`) | `_hasUserEdited` set on `Form.onChanged`, `Checkbox`, region tap, `_selectDate`, `_saveDraft` | Green floating `SnackBar` (`Draft saved successfully`) / Red error `SnackBar` | `_clearAndClose()` clears `CustomerCareWebMainProvider`, `MapProvider`, `SalesExecutiveProvider` | `await value10.deleteShiftCustomerDraft(cusID)` when `result.success` |
| `RaiseATicketForCustomer` | Always in `initState` post-frame after `clearRaisaTicketFormData()` | `_hasUserEdited` set on message/brief `onChanged`, date pickers, `_saveDraft` | Green floating `SnackBar` / Red error `SnackBar` | Cancel button calls `clearForm()` and `clearPhoneOrder()` | `await value10.deleteRaiseTicketDraft(widget.cusId)` when `result.success` |
| `PhoneOrderPage_CustomerCareWeb` | In `initState` post-frame when `!widget.isEdit && !widget.isReassign` | `_hasUserEdited` set on `Form.onChanged`, message `onChanged`, date pickers, urgent toggle, `_saveDraft` | Green floating `SnackBar` / Red error `SnackBar` | `_clearAndClose()` calls `clearPhoneOrder()` & `clearCustomerMessage()` when `!isEdit && !isReassign` | `await deletePhoneOrderDraft(customerId)` inside `addCustomerPhoneOrder` |
| `ServiceRequestForCustomerCare` | In `initState` post-frame when `widget.requestId.isEmpty && !widget.isReassign` | `_hasUserEdited` set on message/brief `onChanged`, date pickers, dropdown, outside cooler checkbox/tap, `_saveDraft` | Green floating `SnackBar` / Red error `SnackBar` | `_clearAndClose()` resets controllers, `selectedComplaintForComplaintForm`, `isOutsideCooler`, job roles, agents, executives, route, image when `requestId.isEmpty && !isReassign` | `await value34.deleteServiceRequestDraft(cusID)` when `result.success` |

---

## 4. Other Observations in `ex_khaleel`

1. **`lib/main.dart`:**
   - Enabled `home: const SplashScreen(), /// CUSTOMER CARE` as the active home route.
2. **`lib/Modules/Customer Care (Web)/Widgets/raise_a_ticket_for_customer.dart`:**
   - During merge/conflict resolution on `ex_khaleel`, a few lines in `raise_a_ticket_for_customer.dart` were duplicated (e.g., duplicate `import 'dart:async';`, duplicate `_showDialogSnackBar(jobRoleError)` call, and duplicate `customerDoc` fetch / `addTicketToFirestore` blocks inside the submit handler). This is noted here for awareness when reviewing or rebasing the branch.
