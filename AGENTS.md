# REPOSITORY RULES & CODING CONSTRAINTS

## 🛑 MANDATORY FIRESTORE & DATA FETCHING RULES

1. **NO CONVERTING FETCH METHODS**:
   - NEVER convert a live stream (`.snapshots().listen(...)`) to a one-shot fetch (`.get()`).
   - NEVER convert a one-shot fetch (`.get()`) to a `.snapshots().listen(...)` stream.

2. **NO CACHING ON LIVE TRANSACTIONAL DATA**:
   - Do NOT add in-memory caching to active transactional queries (Stock Transfers `STOCK_TRANSFER`, Bills `BILLS`, Daily Closing). These MUST stay live without early `return` cache checks.
   - In-memory caching is allowed ONLY for static master reference lists (e.g., Job Roles, Customer Types, Suppliers, Product Categories, Region dropdowns).

3. **MANDATORY CACHE INVALIDATION**:
   - Every cached static master data query MUST have an explicit invalidation helper (`clearXxxCache()`) triggered on writes/deletes.

4. **NO UNAUTHORIZED QUERY ALTERATIONS**:
   - Do NOT add extra `.where()` or `.limit()` clauses unless requested by the user.
   - Do NOT change parameter signatures or credential resolution logic.

5. **REVERSAL GUIDE MAINTENANCE**:
   - Keep `FIRESTORE_OPTIMIZATION_REVERSAL_GUIDE.md` updated for all approved changes.
