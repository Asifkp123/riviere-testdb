# Customer Search BigQuery Endpoint for `rivierebackend`

This document contains only the code needed for the **Customer Search** endpoint.

---

## 1. Customer Search Controller

**File:** `controllers/adminCustomerController.js` (or add to your existing admin controller)

```javascript
// Import your existing bigquery instance
const bigquery = require('../config/bigquery'); // <-- adjust path to your existing bigquery config

const DATASET_NAME = process.env.BIGQUERY_DATASET || 'firestore_export';
const TABLE_NAME = 'CUSTOMERS';

/**
 * Controller: Search Customers via BigQuery
 * Route: POST /api/admin/search-customers-bigquery
 */
exports.searchCustomersBigQuery = async (req, res) => {
  try {
    const {
      queryText = '',
      region,
      routeNumber,
      customerCategory,
      serviceDay,
      customerStatus,
      buildingName,
      buildingNumber,
      customerLocation,
      staffType,
      salesMan,
      salesExecutive,
      staffId,
      foc,
      mFoc,
      fromPetBottle,
      customerPrice,
      dsrBottles,
      startDate,
      endDate,
      page = 0,
      pageSize = 20,
    } = req.body;

    const pageInt = Math.max(0, parseInt(page, 10) || 0);
    const limitInt = Math.max(1, parseInt(pageSize, 10) || 20);
    const offsetInt = pageInt * limitInt;

    const conditions = [];
    const params = {};

    // 1. Text Search across key customer fields
    if (queryText && queryText.trim().length > 0) {
      const searchPattern = `%${queryText.trim().toLowerCase()}%`;
      conditions.push(`(
        LOWER(CUSTOMER_NAME) LIKE @searchPattern
        OR LOWER(CUSTOMER_CODE) LIKE @searchPattern
        OR LOWER(CUSTOMER_PHONE) LIKE @searchPattern
        OR LOWER(CUSTOMER_ID) LIKE @searchPattern
        OR LOWER(BUILDING_NAME) LIKE @searchPattern
      )`);
      params.searchPattern = searchPattern;
    }

    // 2. Region Filter
    if (region && region !== 'All' && region !== 'Region' && region.trim() !== '') {
      conditions.push(`REGION = @region`);
      params.region = region;
    }

    // 3. Route Filter
    if (routeNumber && routeNumber !== 'All' && routeNumber !== 'Route' && routeNumber.trim() !== '') {
      conditions.push(`ROUTE_NUMBER = @routeNumber`);
      params.routeNumber = routeNumber;
    }

    // 4. Customer Category Filter
    if (customerCategory && customerCategory !== 'All' && customerCategory !== 'Customer Type' && customerCategory.trim() !== '') {
      conditions.push(`CUSTOMER_CATEGORY = @customerCategory`);
      params.customerCategory = customerCategory;
    }

    // 5. Customer Status Filter
    if (customerStatus && customerStatus !== 'All' && customerStatus !== 'Status' && customerStatus.trim() !== '') {
      conditions.push(`CUSTOMER_STATUS = @customerStatus`);
      params.customerStatus = customerStatus;
    }

    // 6. Building Name
    if (buildingName && buildingName.trim() !== '' && buildingName !== 'Building Name' && buildingName !== 'All') {
      conditions.push(`BUILDING_NAME = @buildingName`);
      params.buildingName = buildingName.trim();
    }

    // 7. Building Number
    if (buildingNumber && buildingNumber.trim() !== '' && buildingNumber !== 'Building Number' && buildingNumber !== 'All') {
      conditions.push(`BUILDING_NUMBER = @buildingNumber`);
      params.buildingNumber = buildingNumber.trim();
    }

    // 8. Location
    if (customerLocation && customerLocation !== 'All' && customerLocation !== 'Location' && customerLocation.trim() !== '') {
      conditions.push(`LOCATION = @customerLocation`);
      params.customerLocation = customerLocation;
    }

    // 9. Staff Filters
    if (staffType && staffType !== 'All' && staffType !== 'Staff Type' && staffType.trim() !== '') {
      conditions.push(`ADDED_ADMIN_TYPE = @staffType`);
      params.staffType = staffType;
    }
    if (salesMan && salesMan !== 'All' && salesMan !== 'Sales Man' && salesMan.trim() !== '') {
      conditions.push(`SALES_MAN = @salesMan`);
      params.salesMan = salesMan;
    }
    if (salesExecutive && salesExecutive !== 'All' && salesExecutive !== 'Sales Executive' && salesExecutive.trim() !== '') {
      conditions.push(`SALES_EXECUTIVE = @salesExecutive`);
      params.salesExecutive = salesExecutive;
    }

    // 10. Service Day (Delivery Day array contains)
    if (serviceDay && serviceDay !== 'All' && serviceDay !== 'Service Day' && serviceDay.trim() !== '') {
      conditions.push(`EXISTS (SELECT 1 FROM UNNEST(DELIVERY_DAY) AS day WHERE day = @serviceDay)`);
      params.serviceDay = serviceDay;
    }

    // 11. Date Range
    if (startDate && endDate) {
      conditions.push(`ADDED_DATE >= @startMillis AND ADDED_DATE <= @endMillis`);
      params.startMillis = new Date(startDate).getTime();
      params.endMillis = new Date(endDate).getTime();
    }

    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : '';

    // Step A: Total count query
    const countSql = `
      SELECT COUNT(1) AS total
      FROM \`${bigquery.projectId}.${DATASET_NAME}.${TABLE_NAME}\`
      ${whereClause}
    `;

    // Step B: Paginated records query
    const dataSql = `
      SELECT *
      FROM \`${bigquery.projectId}.${DATASET_NAME}.${TABLE_NAME}\`
      ${whereClause}
      ORDER BY ADDED_DATE DESC
      LIMIT @limitInt OFFSET @offsetInt
    `;

    params.limitInt = limitInt;
    params.offsetInt = offsetInt;

    // Run both queries concurrently
    const [countResult, dataResult] = await Promise.all([
      bigquery.query({ query: countSql, params }),
      bigquery.query({ query: dataSql, params }),
    ]);

    const totalCount = parseInt(countResult[0][0]?.total || 0, 10);
    const rows = dataResult[0] || [];
    const totalPages = Math.ceil(totalCount / limitInt) || 1;

    return res.status(200).json({
      success: true,
      totalCount,
      totalPages,
      currentPage: pageInt,
      data: rows,
    });
  } catch (error) {
    console.error('❌ BigQuery Customer Search Error:', error);
    return res.status(500).json({
      success: false,
      message: 'Failed to search customers via BigQuery',
      error: error.message,
    });
  }
};
```

---

## 2. Route Registration

**File:** `routes/adminRoutes.js` (or your existing route file)

```javascript
const express = require('express');
const router = express.Router();

const { searchCustomersBigQuery } = require('../controllers/adminCustomerController');

router.post('/api/admin/search-customers-bigquery', searchCustomersBigQuery);

module.exports = router;
```

---

## 3. Request & Response Specification

### Endpoint: `POST /api/admin/search-customers-bigquery`

#### Request Payload:
```json
{
  "queryText": "test customer",
  "region": "Dubai",
  "routeNumber": "101",
  "customerCategory": "Corporate Customer",
  "serviceDay": "Monday",
  "customerStatus": "ACTIVE",
  "buildingName": "Tower A",
  "buildingNumber": "15",
  "customerLocation": "Al Barsha",
  "staffType": "Sales Man",
  "salesMan": "Mohammed",
  "startDate": "2026-01-01T00:00:00.000Z",
  "endDate": "2026-09-01T23:59:59.999Z",
  "page": 0,
  "pageSize": 20
}
```

#### Success Response (HTTP 200):
```json
{
  "success": true,
  "totalCount": 142,
  "totalPages": 8,
  "currentPage": 0,
  "data": [
    {
      "CUSTOMER_ID": "CUST12345",
      "CUSTOMER_CODE": "RC-101-001",
      "CUSTOMER_NAME": "John Doe",
      "CUSTOMER_PHONE": "0501234567",
      "CUSTOMER_CATEGORY": "Corporate Customer",
      "REGION": "Dubai",
      "ROUTE_NUMBER": "101",
      "BUILDING_NAME": "Tower A",
      "BUILDING_NUMBER": "15",
      "FLOOR": "3",
      "ROOM_NUMBER": "302",
      "CUSTOMER_STATUS": "ACTIVE",
      "DELIVERY_DAY": ["Monday", "Thursday"],
      "ADDED_DATE": 1725700000000
    }
  ]
}
```

#### Error Response (HTTP 500):
```json
{
  "success": false,
  "message": "Failed to search customers via BigQuery",
  "error": "Error details here"
}
```
