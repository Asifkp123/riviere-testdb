/**
 * Delete Algolia records for a specific REGION_ID by fetching matching
 * Document IDs from Firestore and batch-deleting them in Algolia.
 * 
 * Works out-of-the-box with Node.js (No npm packages or Firestore composite indexes required).
 */

const PROJECT_ID = 'riviere-a1ff4';
const FIREBASE_API_KEY = 'AIzaSyBF5Lbjln0YHVhgVFjJXWx-JmyuWMGjoo0';

const ALGOLIA_APP_ID = 'KAB6856A75';
const ALGOLIA_ADMIN_KEY = '9095907925ff124878b626483dac8329';
const ALGOLIA_INDEX = 'coupon issue report admin report';

// Filters
const TARGET_REGION_ID = '1756891204994000';
const END_DATE = '2026-08-01T23:59:59Z'; // Set to null to delete all dates for this region
const END_MILLIS = END_DATE ? new Date(END_DATE).getTime() : null;

// ============================================================================

async function fetchFirestoreDocIds() {
  console.log(`\n======================================================`);
  console.log(`1️⃣ Fetching documents from Firestore collection: "STOCK_TRANSFER"`);
  console.log(`   - REGION_ID:  "${TARGET_REGION_ID}"`);
  console.log(`   - Before Date: ${END_DATE || 'ALL DATES'}`);
  console.log(`======================================================`);

  const url = `https://firestore.googleapis.com/v1/projects/${PROJECT_ID}/databases/(default)/documents:runQuery?key=${FIREBASE_API_KEY}`;

  // Single field filter (Avoids requiring composite index in Firestore)
  const queryPayload = {
    structuredQuery: {
      from: [{ collectionId: 'STOCK_TRANSFER' }],
      where: {
        fieldFilter: {
          field: { fieldPath: 'REGION_ID' },
          op: 'EQUAL',
          value: { stringValue: TARGET_REGION_ID }
        }
      },
      select: {
        fields: [
          { fieldPath: '__name__' },
          { fieldPath: 'ADDED_DATE_MILLIS' }
        ]
      }
    }
  };

  const response = await fetch(url, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(queryPayload)
  });

  if (!response.ok) {
    const errText = await response.text();
    throw new Error(`Firestore query failed (${response.status}): ${errText}`);
  }

  const results = await response.json();
  const docIds = [];

  for (const item of results) {
    if (item.document && item.document.name) {
      const docPath = item.document.name;
      const docId = docPath.split('/').pop();

      // Date filter applied in-memory if field exists
      if (END_MILLIS && item.document.fields && item.document.fields.ADDED_DATE_MILLIS) {
        const millis = parseInt(item.document.fields.ADDED_DATE_MILLIS.integerValue || item.document.fields.ADDED_DATE_MILLIS.doubleValue || 0);
        if (millis > END_MILLIS) {
          continue; // skip records after the end date
        }
      }

      if (docId) {
        docIds.push(docId);
      }
    }
  }

  return docIds;
}

async function batchDeleteFromAlgolia(docIds) {
  console.log(`\n======================================================`);
  console.log(`2️⃣ Deleting ${docIds.length} records from Algolia Index: "${ALGOLIA_INDEX}"`);
  console.log(`======================================================\n`);

  const BATCH_SIZE = 1000;
  let deletedCount = 0;

  for (let i = 0; i < docIds.length; i += BATCH_SIZE) {
    const chunk = docIds.slice(i, i + BATCH_SIZE);

    const requests = chunk.map(id => ({
      action: 'deleteObject',
      body: { objectID: id }
    }));

    const batchUrl = `https://${ALGOLIA_APP_ID}.algolia.net/1/indexes/${encodeURIComponent(ALGOLIA_INDEX)}/batch`;

    const response = await fetch(batchUrl, {
      method: 'POST',
      headers: {
        'X-Algolia-Application-Id': ALGOLIA_APP_ID,
        'X-Algolia-API-Key': ALGOLIA_ADMIN_KEY,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ requests })
    });

    const result = await response.json();

    if (!response.ok) {
      console.error(`❌ Batch delete failed for chunk ${i} - ${i + chunk.length}:`, result);
      throw new Error(`Algolia error: ${result.message || JSON.stringify(result)}`);
    }

    deletedCount += chunk.length;
    console.log(`   ✅ Processed batch ${Math.ceil(deletedCount / BATCH_SIZE)}: ${deletedCount} / ${docIds.length} deleted (Task ID: ${result.taskID})`);
  }

  console.log(`\n======================================================`);
  console.log(`🎉 COMPLETED SUCCESSFULLY!`);
  console.log(`📄 Total Documents Deleted from Algolia: ${deletedCount}`);
  console.log(`======================================================\n`);
}

async function run() {
  try {
    const docIds = await fetchFirestoreDocIds();
    console.log(`\n📊 Found ${docIds.length} matching documents in Firestore.`);

    if (docIds.length === 0) {
      console.log('ℹ️ No matching records found to delete.');
      return;
    }

    await batchDeleteFromAlgolia(docIds);
  } catch (err) {
    console.error('\n❌ Error:', err.message || err);
  }
}

run();
