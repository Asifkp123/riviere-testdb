# STRICT FIRESTORE & APPLICATION DEVELOPMENT RULES

> [!IMPORTANT]
> ALL AI ASSISTANTS AND DEVELOPERS WORKING ON THIS REPOSITORY MUST STRICTLY FOLLOW THESE RULES BEFORE MAKING ANY CODE EDITS OR OPTIMIZATIONS.

---

## 🛑 MANDATORY RULE 1: DO NOT ALTER FIRESTORE FETCH METHODS
- **NO STREAM TO ONE-SHOT CONVERSIONS**: NEVER convert a real-time Firestore stream (`.snapshots().listen(...)`) into a one-shot fetch (`.get()`).
- **NO ONE-SHOT TO STREAM CONVERSIONS**: NEVER convert a `.get()` query into a `.snapshots().listen(...)` stream unless explicitly requested by the user.
- **PRESERVE SUBSCRIBER FLOW**: Real-time multi-user features (Stock Transfers, Live Notifications, Active Order tracking) depend on continuous streaming. Never block or bypass active listeners.

---

## 🛑 MANDATORY RULE 2: DO NOT CACHE LIVE TRANSACTIONAL DATA
- **LIVE MULTI-USER DATA**: Stock Transfers (`STOCK_TRANSFER`), Bills/Financials (`BILLS`), Daily Closings, and Real-Time Notifications are active across multiple devices.
- **NO IN-MEMORY CACHING ON LIVE DATA**: NEVER add in-memory caching (`Map`, `_cachedMap`, or early `return` checks) to functions loading transactional or stock transfer data. They must fetch live data every time.
- **ONLY CACHE STATIC MASTER DATA**: In-memory caching is STRICTLY RESTRICTED to static reference lists (e.g., Job Roles, Customer Types, Suppliers, Product Categories, Region dropdowns).

---

## 🛑 MANDATORY RULE 3: CACHE INVALIDATION REQUIREMENTS
- Whenever in-memory caching is added to static master data, an explicit cache clearing helper (e.g., `clearSupplierCache()`, `clearJobRolesCache()`) MUST be implemented and called on every write, update, or delete operation.

---

## 🛑 MANDATORY RULE 4: QUERY CLAUSE & PARAMETER INTEGRITY
- **NO UNAUTHORIZED FILTERS**: Never add `.limit(...)` or additional `.where(...)` filter clauses to existing Firestore queries unless explicitly authorized by the user.
- **PRESERVE CREDENTIAL CONTRACTS**: Never change parameter signatures, credential resolution, or SharedPreferences key contracts (e.g., `staffRegionId`, `staffRoutes`) when resolving queries.

---

## 🛑 MANDATORY RULE 5: VERIFICATION BEFORE EDITING
- Before performing any optimization or refactoring, check the code against this rulebook.
- Keep `FIRESTORE_OPTIMIZATION_REVERSAL_GUIDE.md` updated with exact line-by-line reversal steps for all approved modifications.
