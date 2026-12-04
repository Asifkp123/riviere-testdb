# `khaleel` Branch Changes & `master` Comparison Documentation

This document provides a complete, commit-by-commit and file-by-file technical analysis of the `khaleel` branch compared to `master`, intended as a safe reference for integrating `khaleel` changes into `master`.

---

## 1. Branch Topology & Divergence Summary

- **Current Branch (`khaleel`):** `1345c60662f84ad4659c2437ae09022351632ad3` (up to date with `origin/khaleel`)
- **Comparison Branch (`master`):** `f85ce4038c4ad7ca97efb7da8e7c6ea54db0f921` (up to date with `origin/master`)
- **Merge Base (`git merge-base master khaleel`):** `c665a423e08937a13dc868f8ece195d77c766a73`
- **Commits in `khaleel` not in `master` (`master..khaleel`):** **28 commits**
- **Commits in `master` not in `khaleel` (`khaleel..master`):** **39 commits** (including merge commits, cherry-picked/re-applied commits from `khaleel`, and independent feature/fix commits on `master`)
- **Net Tip-to-Tip Diff (`git diff --stat master..khaleel`):** `63 files changed, 6910 insertions(+), 4161 deletions(-)`

### Why `git diff master..khaleel` Shows 63 Files
Because `master` and `khaleel` diverged at `c665a423e` and both branches received commits afterward:
1. **12 files** were modified **only on `khaleel`** since `c665a423e` (3 added, 9 modified) — these are clean `khaleel` additions/edits with no competing edits on `master`.
2. **16 files** were touched on **both `khaleel` and `master`** since `c665a423e` and **still differ between HEADs** — these are the **merge conflict / overwrite-risk files**.
3. **32 files** were touched by **both branches** via identical cherry-picked/merged commits and are already **identical** between `master` HEAD and `khaleel` HEAD.
4. **35 files** in `git diff master..khaleel` were modified **only on `master`** after `c665a423e` (so they appear as reverse diffs/deletions in `master..khaleel`, e.g., `shortage_excess_excel_service.dart`, `sales_details_screen.dart`, `AgreementOtpVerification_Salesman.dart`, `api_urls.dart`). **These must NOT be overwritten when merging `khaleel` into `master`.**

---

## 2. All Commits in `khaleel` Not in `master` (`git log master..khaleel`)

Listed from newest (`HEAD`) to oldest (just after merge-base `c665a423e`):

| # | Commit | Date | Author | Message | `git cherry` Status vs `master` |
| :-: | :--- | :--- | :--- | :--- | :--- |
| 1 | `1345c6066` | 2026-12-03 17:17:26 | khaleel | `feat: set background color to whiteFFFF for customer care popup menus` | `+` Unique to `khaleel` |
| 2 | `1595ea818` | 2026-12-03 17:15:08 | khaleel | `feat: add updatedAt timestamp to customer care dropdown subtitles` | `+` Unique to `khaleel` |
| 3 | `fbc64b2ae` | 2026-12-03 17:06:02 | khaleel | `refactor: support page-specific customer care drafts and effective date logic` | `+` Unique to `khaleel` |
| 4 | `124fa3093` | 2026-12-03 16:18:08 | khaleel | `feat: add draft content validation and tab-specific draft filtering for customer care web` | `+` Unique to `khaleel` |
| 5 | `47fdd8679` | 2026-12-03 14:50:45 | khaleel | `refactor: expand customer care state restoration and form population logic` | `+` Unique to `khaleel` |
| 6 | `10c360e53` | 2026-12-03 11:01:29 | khaleel | `refactor: add form data clearing and draft persistence for customer care modules` | `+` Unique to `khaleel` |
| 7 | `de69f7e4a` | 2026-12-03 10:34:30 | khaleel | `fix: tie new connection drafts to customer ID instead of staff ID` | `+` Unique to `khaleel` |
| 8 | `f1f08b429` | 2026-12-02 17:32:14 | khaleel | `refactor: switch active backend URL to cloud function and comment out admin splash screen` | `+` (Equivalent commit `66e521c35` exists on `master`, `master` later changed `api_urls.dart` / `main.dart`) |
| 9 | `4c9a134f4` | 2026-12-02 14:47:12 | khaleel | `feat: add inhand products column and enrichment for service agreement reports` | `+` (Equivalent commit `0eeba211a` exists on `master`) |
| 10 | `bbdbeb241` | 2026-12-02 17:24:56 | Afnithack | `afnithack` | `-` Already in `master` |
| 11 | `24144e376` | 2026-12-02 17:35:48 | Sufeer-hub | `Add replacement bottle count handling and enhance ticket completion logic` | `-` Already in `master` (`718b76de0`) |
| 12 | `bf5dd3c72` | 2026-12-02 15:43:14 | Sufeer-hub | `Refactor ActivityLogTaskDetailsScreen and ActivityLogTaskCard to enhance channel icon handling and improve date formatting logic` | `-` Already in `master` (`f3fad7b32`) |
| 13 | `85eafe90d` | 2026-12-02 14:08:49 | Sufeer-hub | `Refactor ActivityLogTaskDetailsScreen to improve date formatting and streamline data handling` | `-` Already in `master` (`78445abb3`) |
| 14 | `c77092744` | 2026-12-02 11:18:55 | Sufeer-hub | `Enhance task reassignment logic by adding admin type and user details to ticket data` | `-` Already in `master` (`3c477522a`) |
| 15 | `29a6d936` | 2026-12-01 17:23:03 | Afnithack | `afnithack` | `+` (1-line `main.dart` diff; `a495adeb9`/`f50e5bcca` on `master`) |
| 16 | `e1a6d6471` | 2026-12-02 17:38:02 | hiba | `changes` | `+` (Partially overlaps `master` commits `698d746ee`, `a54d5ca4c`, `99e233274`, `e5891c7ad`) |
| 17 | `81ce63a66` | 2026-12-02 09:39:13 | khaleel | `fix: remove premature navigation pop before showing snackbar in customer care dialogs` | `+` Unique to `khaleel` |
| 18 | `4414d114d` | 2026-12-01 18:17:25 | khaleel | `feat: add draft load, save, and delete support for return product feature` | `+` Unique to `khaleel` |
| 19 | `5f5c7a976` | 2026-12-01 17:48:41 | khaleel | `feat: add draft save and load functionality for new connection screen` | `+` Unique to `khaleel` |
| 20 | `2007841ec` | 2026-12-01 16:06:40 | khaleel | `refactor: support multiple drafts and staff-based filtering for add customer feature` | `+` Unique to `khaleel` |
| 21 | `8fd7b367b` | 2026-12-01 15:47:39 | khaleel | `feat: add draft dropdown menu and manual draft loading support for customer creation` | `+` Unique to `khaleel` |
| 22 | `2a41bc34b` | 2026-12-01 14:56:04 | khaleel | `refactor: improve customer draft restoration and state update logic in customer care web module` | `+` Unique to `khaleel` |
| 23 | `a36076039` | 2026-12-01 14:38:26 | khaleel | `feat: add draft save and load functionality for new customer creation` | `+` Unique to `khaleel` |
| 24 | `e14903ac0` | 2026-12-01 14:30:53 | khaleel | `feat: add draft save and load functionality for other call customer care form` | `+` Unique to `khaleel` |
| 25 | `21c2ce817` | 2026-12-01 17:23:03 | Afnithack | `afnithack` | `+` (Cashier/main.dart changes; `master` has newer cashier changes) |
| 26 | `243205ae4` | 2026-12-01 17:56:07 | Sufeer-hub | `hey khaleel` | `-` Already in `master` (`eb1380f30`) |
| 27 | `a665659c4` | 2026-12-01 12:27:14 | khaleel | `feat: add draft save and load support for shift customer care form` | `+` Unique to `khaleel` |
| 28 | `97e8e717a` | 2026-12-01 12:13:03 | khaleel | `docs: add complete customer care implementation documentation` | `+` Unique to `khaleel` |

---

## 3. Core Architecture & Implementation Logic (`khaleel` Unique Features)

### 3.1 Form Clipboard Copy & Paste System
- **Helper (`lib/utils/form_clipboard_helper.dart`):**
  - `FormClipboardHelper.copyFields(...)`: Collects non-empty form field key-value pairs, serializes them as `{"type": "<formType>", "fields": {...}}` JSON, writes to `Clipboard`, and shows a floating web `SnackBar` (`Copied N field(s) to clipboard`).
  - `FormClipboardHelper.pasteFields(...)`: Reads plain-text clipboard, safely decodes JSON, verifies `decoded['type'] == formType` to prevent cross-form paste mismatches, and invokes each matching `fieldSetters` callback for non-empty string values while leaving uncopied fields untouched.
  - `CopyButton`: Reusable outlined pill widget (`Tooltip` + `InkWell(canRequestFocus: false)`).
- **Keyboard Shortcuts:** All three clipboard-enabled forms wrap their `Scaffold` in `CallbackShortcuts` binding `Ctrl+V` and `Cmd+V` (`LogicalKeyboardKey.keyV` with `control: true` / `meta: true`) to `_pasteFormFields(...)`.
- **Integrated Forms:**
  1. `ShiftCustomer_showDialogue.dart` (`'riviere_shift_customer_form'`, 12 fields)
  2. `addNewCustomer.dart` (`'riviere_add_new_customer_form'`, 23 fields including `effectiveDate`)
  3. `newConnectionScreen.dart` (`'riviere_new_connection_form'`, 23 fields including `whatsAppNumber`)

### 3.2 Customer Care Draft System (`CUSTOMER_CARE_DRAFTS`)
- **UI Widget (`lib/Modules/Customer Care (Web)/Widgets/save_draft_button.dart`):**
  - `SaveDraftButton`: Outlined `82x28` button (`blue3F9D` border/icon/text, `whiteFFFF` fill) showing a `14x14` `CircularProgressIndicator` while saving (`isLoading == true`).
- **Firestore Collection & Document ID Convention (`CustomerCareWebMainProvider`):**
  - Collection: `'CUSTOMER_CARE_DRAFTS'` (`_shiftCustomerDraftsCollection`).
  - **Customer-scoped single-draft flows** (`_draftDocId(page, cusId)` -> `'${page}_${cusId.trim()}'`):
    - `SHIFT_LOCATION_<cusId>`
    - `RAISE_TICKET_<cusId>`
    - `PHONE_ORDER_<cusId>`
    - `SERVICE_REQUEST_<cusId>`
    - `OTHER_CALL_<cusId>`
    - `RETURN_PRODUCT_<cusId>`
    - `NEW_CONNECTION_<cusId>` (fixed in `de69f7e4a` so New Connection drafts are tied to `ActivityLogsProvider.selectedCustomerID` rather than `staffId`).
  - **Staff-scoped multi-draft flows** (`NEW_CUSTOMER` & `EXISTING_CUSTOMER` in `addNewCustomer.dart`):
    - Resolved via `_resolveStaffIdForDraft()` from `SharedPreferences` (`id` / `staffId` / `STAFF_ID`).
    - Supports multiple saved drafts per staff member (`_activeAddCustomerDraftDocId`), queried via `fetchAddCustomerDraftsList(page: currentPage)` and selected manually from the `"Drafts"` `PopupMenuButton` dropdown (with `whiteFFFF` background and `dd/MM/yyyy hh:mm a` `updatedAt` subtitle).
- **Content Validation (`_hasAnyNonEmptyDraftValue`):**
  - Before writing to Firestore, each `save*Draft` method checks whether at least one meaningful field, selection, date, product, or image is populated; otherwise it returns `_emptyDraftValidationMessage` without writing an empty draft.
- **Image Persistence (`_encodeDraftImage` / `_decodeDraftImage`):**
  - Compresses `Uint8List` images (when needed) and stores them in Firestore as `Blob` (`cloud_firestore`), decoding both `Blob` and `List<int>` back to `Uint8List` on restore.
- **Race-Condition Guard (`_hasUserEdited`):**
  - Every draft-enabled screen tracks `_hasUserEdited` (set on `Form.onChanged`, date pickers, checkboxes, dropdowns, and `_saveDraft`).
  - `load*Draft(..., shouldAbort: () => !mounted || _hasUserEdited)` aborts applying Firestore draft data if the user already started editing or closed the dialog before the async fetch completed.
- **State Cleanup & Auto-Delete on Submit:**
  - Dedicated clearing helpers in `CustomerCareWebMainProvider`: `clearShiftCustomerSharedFields()`, `clearRaisaTicketFormData()`, `clearPhoneOrderFormData()`, `clearServiceRequestFormData()`, `clearCallOtherFormData()`, `clearReturnProductFormData()`, and expanded `cleardata()`.
  - Each form calls `delete*Draft(...)` automatically upon successful submission.
- **Snackbar / Navigation Fix (`81ce63a66`):**
  - Removed premature `Navigator.pop(context)` calls before showing snackbars in `addNewCustomer.dart`, `returnProduct_showDialog.dart`, and `newConnectionScreen.dart`.

---

## 4. File-by-File Change Documentation

### 4.1 Added Files (`A`) — `khaleel` Only (3 Files)

| File | Purpose & Implementation Details |
| :--- | :--- |
| `docs/CUSTOMER_CARE_COMPLETE_DOCUMENTATION.md` | Initial technical documentation covering `ex_khaleel` (Shift, Raise Ticket, Phone Order, Service Request drafts and clipboard copy/paste). |
| `lib/utils/form_clipboard_helper.dart` | Defines `FormClipboardHelper` (`copyFields`, `pasteFields`) and `CopyButton` widget for structured JSON clipboard copy/paste. |
| `lib/Modules/Customer Care (Web)/Widgets/save_draft_button.dart` | Defines reusable `SaveDraftButton` widget with loading state and `blue3F9D` outlined styling. |

### 4.2 Modified Files (`M`) — `khaleel` Only (9 Files, Zero Conflict Risk)

| File | Summary of Changes |
| :--- | :--- |
| `lib/add_customer.dart` | Added `MobileNumberProvider.restoreNumbersFromDraft(...)` to restore up to 4 mobile numbers, WhatsApp selection indexes, manual WhatsApp number, and primary WhatsApp flag from a saved customer draft. |
| `lib/Modules/Customer Care (Web)/Widgets/otherCallForCustomerCare.dart` | Added `_hasUserEdited`, `_loadDraftIfExists()`, `_saveDraft()`, `_clearAndClose()`, `SaveDraftButton` in header, `onChanged` edit tracking, and `deleteOtherCallDraft` on submit. |
| `lib/Modules/Customer Care (Web)/Widgets/serviceRequestForCustomerCare.dart` | Integrated `SaveDraftButton`, `_loadDraftIfExists()` (when `requestId.isEmpty && !isReassign`), `_hasUserEdited` guard, `clearServiceRequestFormData()` on init/close, and `deleteServiceRequestDraft` on submit. |
| `lib/Modules/Customer Care (Web)/Widgets/showDialogs/ShiftCustomer_showDialogue.dart` | Integrated `CopyButton`, `Ctrl+V`/`Cmd+V` paste (`FormClipboardHelper`), `SaveDraftButton`, `clearShiftCustomerSharedFields()` on init, `_loadDraftIfExists()`, `_hasUserEdited` guard, `_clearAndClose()`, and `deleteShiftCustomerDraft` on submit. |
| `lib/Modules/Customer Care (Web)/Widgets/showDialogs/addNewCustomer.dart` | Integrated `CopyButton`, `Ctrl+V`/`Cmd+V` paste, `SaveDraftButton`, `"Drafts"` dropdown menu (`PopupMenuItem` with `whiteFFFF` background, tab-filtered `NEW_CUSTOMER`/`EXISTING_CUSTOMER` drafts, `updatedAt` timestamp subtitle), `_effectiveDateController` restoration, `_clearAndClose()`, and removed premature `Navigator.pop` before snackbar. |
| `lib/Modules/Customer Care (Web)/Widgets/showDialogs/returnProduct_showDialog.dart` | Converted from `StatelessWidget` to `StatefulWidget`; added `_hasUserEdited`, `_loadDraftIfExists()`, `_saveDraft()`, `SaveDraftButton`, `clearReturnProductFormData()` on init/close, `deleteReturnProductDraft` on submit, and removed premature `Navigator.pop` before snackbar. |
| `lib/Modules/Customer Care (Web)/views/ExistingCustomer_Details.dart` | Simplified Other Call dialog trigger to call `value.clearCallOtherFormData()` and `await value.fetchOtherCallJobRoles()` with `context.mounted` check before `showDialog`. |
| `lib/Modules/Customer Care (Web)/views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart` | Integrated `SaveDraftButton`, `_loadDraftIfExists()` (when `!isEdit && !isReassign`), `_hasUserEdited` guard, and `clearPhoneOrderFormData()` on init and `_clearAndClose()`. |
| `lib/Modules/Customer Care (Web)/views/newConnectionScreen.dart` | Integrated `CopyButton`, `Ctrl+V`/`Cmd+V` paste, `SaveDraftButton`, customer-ID-scoped `NEW_CONNECTION` draft auto-load/save, `value` validation on customer type dropdown, `_clearAndClose()`, and removed premature `Navigator.pop` before snackbar. |

---

## 5. Possible Merge Conflicts & Divergence Hotspots with `master` (16 Files)

The following **16 files** were modified on **both** `khaleel` and `master` since merge-base `c665a423e` and differ between the two branch tips. Special care is required during merge/cherry-pick:

### 5.1 High-Risk Active Merge Conflicts (Both Branches Edited Overlapping Code)

1. **`lib/Modules/Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart`**
   - **`khaleel` changes:** Added ~2,300+ lines for the 7 Customer Care draft flows (`CUSTOMER_CARE_DRAFTS`), image `Blob` helpers, validation (`_hasAnyNonEmptyDraftValue`), `deletePhoneOrderDraft` in `addCustomerPhoneOrder`, `deleteAddCustomerDraft` in customer creation, and expanded `cleardata()`, `clearRaisaTicketFormData()`, `clearReturnProductFormData()`, `clearServiceRequestFormData()`, `clearPhoneOrderFormData()`, `clearShiftCustomerSharedFields()`.
   - **`master` changes:** Added `ADDED_ADMIN_TYPE` in phone order/ticket/shift location (`3c477522a`, `47e66acf6`), `replacementBottleCount` (`718b76de0`), `SHIFTING_LOCATION` readable address logic (`38930f555`), and **inline ticket validation** (`_showTicketValidationErrors`, `complaintCategoryError`, `bottleCountError`, etc. in `7fd54b176`) which **modifies `clearRaisaTicketFormData()` and `validateForm()`**.
   - **Conflict resolution:** Keep `master`'s `_validationError = ""; _showTicketValidationErrors = false;` inside `clearRaisaTicketFormData()` AND keep all of `khaleel`'s draft methods and clearing logic.

2. **`lib/Modules/Customer Care (Web)/Widgets/raise_a_ticket_for_customer.dart`**
   - **`khaleel` changes:** Added `SaveDraftButton`, `_hasUserEdited`, `_loadDraftIfExists()`, `_saveDraft()`, form reset on cancel, and `deleteRaiseTicketDraft` on submit.
   - **`master` changes:** `7fd54b176` added inline validation error widgets (`showTicketValidationErrors`), `onChanged` callbacks on `messageController` and `briefForTicketsController`, and refactored the submit handler validation.
   - **Conflict resolution:** Merge `onChanged` callbacks so they **both** set `_hasUserEdited = true` and trigger `if (value14.showTicketValidationErrors) setState(() {})`. Also clean up any duplicate lines noted in `docs/CUSTOMER_CARE_COMPLETE_DOCUMENTATION.md` (`import 'dart:async';`, duplicate `_showDialogSnackBar(jobRoleError)`).

3. **`lib/main.dart`**
   - **`khaleel` changes:** Active `home:` is `const SplashScreen(), /// CUSTOMER CARE` (commented out `SplashScreenForGM()`).
   - **`master` changes:** `f85ce4038` / `master` sets `home: SplashScreenForGM()` (or `SplashScreenForAdmin()` in `f85ce4038` / `f1f08b429`).
   - **Conflict resolution:** Choose the intended production/target `home:` widget for `master` after merging.

### 5.2 `master`-Ahead Files (Do NOT Overwrite `master` with `khaleel`'s Older Versions)

These 13 files differ between `master` and `khaleel` because `master` received newer commits **after** `khaleel` branched/cherry-picked. When merging `khaleel` into `master`, **`master`'s version should be kept**:

| File | What `master` Has That `khaleel` Lacks |
| :--- | :--- |
| `lib/Modules/Customer Care (Web)/views/activityLogs/widgets/activityLogTaskDetailsScreen.dart` | `9af405fef` (Return Product overview card) & `5bc72c50e` (Vacation overview card & refactored common overview items). |
| `lib/Modules/Customer Care (Web)/modalClass/activityModel.dart` | Removal of `map["ORDER_BY_DESIGNATION"]` fallback in designation parsing. |
| `lib/Modules/Admin(web)/controllers/admin_controllers.dart` | `_buildingFilterCache` / `_getBuildingFilterData`, `selectedSectionFrom` / `selectedSectionTo`, `_cachedPhoneOrderStaffMap`, and `section` field on `salesMan` / `salesManTo` (`f85ce4038` section-based staff filtering). |
| `lib/Modules/Admin(web)/views/reportsScreen/widgets/filter_popup/filter_popup.dart` | `f85ce4038` section-based staff filtering vs `hasStaffType` check. |
| `lib/Modules/Admin(web)/views/reportsScreen/companyAdjustmentReportScreen.dart` | `onGetStaffsByRegionRouteAndType` & `onGetStaffsByRegionAndType` callbacks (`f85ce4038`). |
| `lib/Modules/Admin(web)/views/reportsScreen/complaintsReportScreen.dart` | Section-based staff filtering (`f85ce4038`). |
| `lib/Modules/Admin(web)/views/reportsScreen/couponCustomersReport.dart` | Section-based staff filtering (`f85ce4038`). |
| `lib/Modules/Admin(web)/views/reportsScreen/couponRedemptionReport.dart` | Section-based staff filtering (`f85ce4038`). |
| `lib/Modules/Admin(web)/views/reportsScreen/customer_consumption_report_new.dart` | Section-based staff filtering (`f85ce4038`). |
| `lib/Modules/Admin(web)/views/reportsScreen/existing_customers_screen.dart` | Section-based staff filtering (`f85ce4038`). |
| `lib/Modules/Admin(web)/views/reportsScreen/serviceReportScreen.dart` | Section-based staff filtering (`f85ce4038`). |
| `lib/Modules/Branch Manager (web)/Providers/branch_manager_provider.dart` | `totalSalesByOnlineAmount` and `finalReceivedAmount` calculation (`a54d5ca4c` / `99e233274`). |
| `lib/Modules/Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart` | Newer `master` sales provider updates (`698d746ee` / `a54d5ca4c` / `99e233274`). |

---

## 6. Related Files & Dependencies

- **Firestore Collection:** `CUSTOMER_CARE_DRAFTS` (reads via `.get()`, writes via `.set()`, deletes via `.delete()`).
- **Providers Coupled to Drafts & Clipboard:**
  - `CustomerCareWebMainProvider` (owns all draft CRUD, loading/saving flags, and form-clearing helpers)
  - `MobileNumberProvider` (`lib/add_customer.dart` — `restoreNumbersFromDraft`, `clearAll`)
  - `ActivityLogsProvider` (`selectedCustomerID` for `NEW_CONNECTION` draft key, `clearSelectedCustomer`)
  - `CustomerDetailsProvider` (customer pre-population in Shift Location)
  - `MapProvider` (`shiftLocationController`, `setLocationAndAddress`, `setSelectedAddress`)
  - `SalesExecutiveProvider` (`enquiryCustomerLocationCt`, `fetchLocation`)
  - `DatabaseProvider` (`customerTypeNames`, `selectedCustomerType`)
- **Packages Used:** `cloud_firestore`, `shared_preferences`, `flutter_image_compress`, `fl_country_code_picker`, `intl`, `provider`.

---

## 7. Safe Integration Checklist for Merging `khaleel` into `master`

1. **Merge or Cherry-Pick Strategy:** Because `khaleel` contains 16+ unique Customer Care Draft & Clipboard commits alongside older copies of already-merged commits (`bf5dd3c72`, `24144e376`, `4c9a134f4`, etc.), merging `master` into `khaleel` (or cherry-picking `khaleel`'s unique Customer Care commits onto `master`) is safer than a blind overwrite.
2. **Preserve `master` on the 13 `master`-Ahead Files & 35 `master`-Only Files:** Ensure `master`'s section-based staff filtering (`f85ce4038`), `activityLogTaskDetailsScreen.dart` overview cards (`9af405fef`, `5bc72c50e`), `branch_manager_provider.dart` online sales logic, `api_urls.dart`, and Sales/Cashier/Head Cashier updates are not reverted.
3. **Carefully Merge `CustomerCareWebMainProvider.dart` & `raise_a_ticket_for_customer.dart`:** Combine `master`'s inline ticket validation (`7fd54b176`) with `khaleel`'s draft load/save/delete and `_hasUserEdited` race-condition guards.
4. **Verify `lib/main.dart`:** Confirm the active `home:` route before deploying.
5. **Run `flutter analyze` / `dart analyze`** after merging to verify zero syntax or duplicate-code issues.
