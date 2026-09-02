# 📝 QA Testing Guide: App Speed & Refresh Check

> **For**: QA & Testing Team  
> **Topic**: Easy Testing Checklist for Recent Speed & Performance Updates  

---

## 💡 What Was Updated? (In Simple Words)

We updated the apps and website to make them **much faster and smoother**:
1. **Instant Screen Opening**: Once a screen or list loads information for the first time, coming back to it later will open **instantly** without waiting for loading spinners.
2. **Faster Reports**: Large web reports (like *All Customers* and *Consumption Reports*) now load quickly with page numbers (Page 1, 2, 3...) so the browser doesn't freeze.
3. **Smart Data Refresh**: Information stays fresh, but the app avoids fetching the same data over and over unnecessarily.

---

## 🎯 The 4 Main Rules QA Needs to Check

Whenever you test any screen, keep these 4 golden rules in mind:

| Rule | What to Do | What Should Happen |
| :--- | :--- | :--- |
| **1. First View Check** | Open a screen for the first time. | Information loads correctly and completely. |
| **2. Instant Return Check** | Leave the screen and come right back to it. | The screen opens **instantly** with zero lag or loading spinner. |
| **3. Refresh Check** | Pull down to refresh (or click Refresh / Search). | The app fetches brand-new information from the server. |
| **4. Logout Check** | Log out of Account A and log in to Account B. | Account B sees **only** their own data (no old data left over from Account A). |

---

## 📋 Simple Step-by-Step QA Checklist

---

### 1. 📱 Salesman App

* [ ] **Customer List & Vacation Badges**:
  1. Open the Customer List screen.
  2. Check if customer names and vacation badges show accurately.
  3. Go to another tab (e.g. Orders or Profile) and come back to Customer List.
  4. **Expected**: Screen opens immediately with no delay.

* [ ] **Product Selection (Order Creation)**:
  1. Open the Product catalog when placing an order.
  2. Go back to Home, then open Product catalog again.
  3. **Expected**: Products load instantly the second time.
  4. Pull down on the product list to refresh.
  5. **Expected**: List refreshes with fresh products.

* [ ] **Building & Location Dropdowns in Search**:
  1. Open Advanced Search and pick a Route.
  2. Tap Building or Location dropdown to see the options.
  3. Close search and open it again for the same route.
  4. **Expected**: Dropdown options open instantly without re-loading.

---

### 2. 💼 Sales Executive App

* [ ] **Building & Location Filters**:
  1. Pick a Region and Route; view the loaded Buildings and Locations.
  2. Switch tabs and come back to the same Region and Route.
  3. **Expected**: Buildings and locations show instantly.

* [ ] **Salesman List**:
  1. Select a Region and open the Salesman dropdown.
  2. Select a salesman, switch screens, and return.
  3. **Expected**: Salesman list opens immediately without loading lag.

---

### 3. 💻 Admin Web Portal & Reports

* [ ] **Customer Reports (All Customers, Existing Customers, Consumption Report)**:
  1. Go to **Reports -> All Customers Report**.
  2. Pick a date range and click **Search**.
  3. Click through pages (Page 1, Page 2, Page 3).
  4. **Expected**: Reports load smoothly page-by-page without freezing the browser.

* [ ] **Filter Popups (Executive & Salesman Names)**:
  1. Open any report filter popup and pick a Region/Route.
  2. Close the filter popup and open it again.
  3. **Expected**: Filter options appear instantly.

* [ ] **Sidebar Navigation**:
  1. Click between **Reports**, **Products Price**, and **Route Management**.
  2. **Expected**: Switching back and forth is smooth and doesn't get stuck on white screens.

---

### 4. 🎧 Customer Care Web

* [ ] **Pending Tasks Tabs**:
  1. Open the Pending Tasks page.
  2. Click through the tabs (*Delivery Pending*, *Complaint Pending*, *General Calls*).
  3. **Expected**: Tab switching feels super fast and responsive.

* [ ] **Customer Lookup Modal**:
  1. Search for a customer using Phone Number or Customer ID.
  2. Open the customer detail window, then close it.
  3. Search and open the same customer again.
  4. **Expected**: Detail window pops up instantly the second time.

---

### 5. 🏬 Store Operator & Driver Apps

* [ ] **Store Operator Sales Executive Dropdown**:
  1. Open Store Operator transfer/dispatch screen.
  2. Tap Sales Executive dropdown list.
  3. Close and re-open.
  4. **Expected**: List opens fast and remembers the options.

* [ ] **Store Operator Stock Transfer Logs**:
  1. Open **Stock Transfer Log** screen.
  2. Switch between **Pending**, **Approved**, and **Rejected** tabs.
  3. **Expected**: Tabs switch instantly with zero lag or extra network waiting time.

* [ ] **Driver Details**:
  1. Open Driver app home / store driver selection.
  2. **Expected**: Loads cleanly without long loading delays.

---

### 6. 🔒 Session Security & Logout Test (VERY IMPORTANT)

* [ ] **Logout & Account Switch Safety**:
  1. Log in as **User A** (e.g. Salesman for Region 1).
  2. Look at customer lists, products, and reports.
  3. **Log out** of User A.
  4. Log in as **User B** (e.g. Salesman for Region 2).
  5. Check customer lists and products.
  6. **MUST PASS**: User B must see **ONLY Region 2 data**. User A's data must be completely cleared upon logout.

---

## 📌 How QA Should Report Issues

If any test fails, please share:
1. **App Name** (Salesman, Admin Web, Customer Care, etc.)
2. **Screen Name** (e.g., Customer Search, Pending Tasks tab)
3. **What Happened** (e.g., "Screen didn't open when returning", or "Data showed old user details after logout")
