/**
 * Cleanup script for CUSTOMER_CARE_PENDING_TASKS collection.
 * 
 * Purpose:
 *   Deletes all documents before 10 days.
 *   STRICTLY PROTECTS all documents from the last 10 days.
 * 
 * Usage:
 *   1. Dry Run (Preview):
 *      node cleanup_pending_tasks.js --all
 * 
 *   2. Live Run (Delete all before 10 days):
 *      node cleanup_pending_tasks.js --all --live
 */

let initializeApp, getApps, getFirestore;
try {
  ({ initializeApp, getApps } = require('firebase-admin/app'));
  ({ getFirestore } = require('firebase-admin/firestore'));
} catch (_) {
  ({ initializeApp, getApps } = require('./functions/node_modules/firebase-admin/lib/app'));
  ({ getFirestore } = require('./functions/node_modules/firebase-admin/lib/firestore'));
}

if (!getApps().length) {
  initializeApp({
    projectId: 'riviere-a1ff4',
  });
}

const db = getFirestore();

// Parse CLI arguments
const args = process.argv.slice(2);
const isLive = args.includes('--live') || args.includes('--delete');
const dryRun = !isLive;
const deleteAllBeforeDays = args.includes('--all') || args.includes('--all-before-days');

const daysArg = args.find(a => a.startsWith('--days='));
const cutoffDays = daysArg ? parseInt(daysArg.split('=')[1], 10) : 10;

function parseDate(data, docId) {
  const raw = data.CREATED_AT ||
    data.TASK_COMPLETED_BY_DATE ||
    data.COMPLETED_DATE ||
    data.COMPLETED_BY_DATE ||
    data.ATTENDED_DATE ||
    data.CALLED_DATE ||
    data.CANCELLED_DATE ||
    data.CANCELLED_DATE_MILLIS ||
    data.EFFECTIVE_DATE ||
    data.ADDED_DATE ||
    data.DATE ||
    data.SHIFTING_DATE ||
    data.RESCHEDULED_DATE ||
    data.UPDATED_AT;

  if (raw) {
    if (typeof raw.toDate === 'function') return raw.toDate();
    if (raw instanceof Date) return raw;
    if (typeof raw === 'number') {
      return raw > 100000000000000 ? new Date(Math.floor(raw / 1000)) : new Date(raw);
    }
    if (typeof raw === 'string') {
      const parts = raw.split('-');
      if (parts.length === 3 && parts[2].length === 4) {
        return new Date(parseInt(parts[2], 10), parseInt(parts[1], 10) - 1, parseInt(parts[0], 10));
      }
      const d = new Date(raw);
      if (!isNaN(d.getTime())) return d;
    }
  }

  // Check docId: 16 digits (microseconds) or 13 digits (milliseconds)
  const cleanId = (docId || '').replace(/^[A-Za-z_]+/, '').split('_')[0];
  if (/^1[6-8]\d{14}$/.test(cleanId)) return new Date(Math.floor(parseInt(cleanId, 10) / 1000));
  if (/^1[6-8]\d{11}$/.test(cleanId)) return new Date(parseInt(cleanId, 10));

  return null;
}

function resolveCallType(data) {
  if (data.CALL_TYPE) return data.CALL_TYPE;
  if (data.SHIFTING_LOCATION || data.SHIFTED_ROUTE || data.SHIFTED_STATUS) return 'SHIFT_LOCATION';
  if (data.PHONE_ORDER_DATA || data.PHONE_ORDER_STATUS || data.ORDER_NUMBER) return 'PHONEORDER';
  if (data.PRODUCT_RETURN_DATA || data.RETURN_STATUS) return 'PRODUCT RETURN';
  if (data.COMPLAINT_STATUS || data.COMPLAINT_BRIEF) return 'TICKET';
  if (data.SERVICE_REQUEST_DATA || data.REQUEST_STATUS) return 'SERVICE_REQUEST';
  return 'OTHER_PAST_TASK';
}

async function runCleanup() {
  const now = new Date();
  const cutoffDate = new Date(now.getTime() - (cutoffDays * 24 * 60 * 60 * 1000));

  console.log(`\n======================================================`);
  console.log(`🧹 CUSTOMER_CARE_PENDING_TASKS CLEANUP`);
  console.log(`======================================================`);
  console.log(` Mode:        ${dryRun ? '🔍 DRY RUN (Simulated, No Deletions)' : '⚠️ LIVE DELETION'}`);
  console.log(` Target:      ${deleteAllBeforeDays ? 'ALL documents before ' + cutoffDays + ' days' : 'Only closed documents before ' + cutoffDays + ' days'}`);
  console.log(` Cutoff:      Tasks older than ${cutoffDays} days (Before ${cutoffDate.toISOString()})`);
  console.log(` Kept:        ALL documents from the last ${cutoffDays} days`);
  console.log(`======================================================\n`);

  console.log(`Fetching documents from "CUSTOMER_CARE_PENDING_TASKS"...`);
  const snapshot = await db.collection('CUSTOMER_CARE_PENDING_TASKS').get();
  console.log(`Total documents found in collection: ${snapshot.size}\n`);

  let eligibleCount = 0;
  let skippedRecentCount = 0;
  let skippedActiveCount = 0;
  let skippedUnknownCount = 0;
  let deletedCount = 0;

  const batchSize = 400;
  let batch = db.batch();
  let currentBatchOps = 0;

  const deletedByCallType = {};

  for (const doc of snapshot.docs) {
    const data = doc.data();

    // 1. Extract date
    const docDate = parseDate(data, doc.id);
    if (!docDate) {
      skippedUnknownCount++;
      continue;
    }

    // 2. Check if recent (within last 10 days) -> KEEP
    if (docDate > cutoffDate) {
      skippedRecentCount++;
      continue;
    }

    // 3. If NOT deleteAllBeforeDays, only delete closed tasks
    if (!deleteAllBeforeDays) {
      const calledStatus = (data.CALLED_STATUS || '').toString().trim().toUpperCase();
      const mainStatus = (data.STATUS || data.CALL_TYPE_STATUS || '').toString().trim().toUpperCase();
      const phoneStatus = (data.PHONE_ORDER_STATUS || '').toString().trim().toUpperCase();
      const complaintStatus = (data.COMPLAINT_STATUS || '').toString().trim().toUpperCase();
      const reqStatus = (data.REQUEST_STATUS || '').toString().trim().toUpperCase();
      const shiftedStatus = (data.SHIFTED_STATUS || '').toString().trim().toUpperCase();
      const returnStatus = (data.RETURN_STATUS || '').toString().trim().toUpperCase();

      const isActive =
        calledStatus === 'PENDING' || calledStatus === 'ATTENDING' ||
        mainStatus === 'PENDING' || mainStatus === 'ATTENDING' || mainStatus === 'OPEN' || mainStatus === 'ASSIGNED' ||
        phoneStatus === 'PENDING' || phoneStatus === 'CONFIRMED' || phoneStatus === 'ASSIGNED' || phoneStatus === 'ACKNOWLEDGED' ||
        complaintStatus === 'PENDING' || complaintStatus === 'OPEN' || complaintStatus === 'IN_PROGRESS' || reqStatus === 'PENDING';

      if (isActive) {
        skippedActiveCount++;
        continue;
      }
    }

    // Older than cutoffDays -> Eligible for deletion
    eligibleCount++;
    const callType = resolveCallType(data);
    deletedByCallType[callType] = (deletedByCallType[callType] || 0) + 1;

    if (!dryRun) {
      batch.delete(doc.ref);
      currentBatchOps++;

      if (currentBatchOps >= batchSize) {
        await batch.commit();
        deletedCount += currentBatchOps;
        console.log(`  Committed batch: ${deletedCount} documents deleted...`);
        batch = db.batch();
        currentBatchOps = 0;
      }
    }
  }

  // Commit remaining
  if (!dryRun && currentBatchOps > 0) {
    await batch.commit();
    deletedCount += currentBatchOps;
  }

  console.log(`\n======================================================`);
  console.log(`📊 CLEANUP SUMMARY`);
  console.log(`======================================================`);
  console.log(` Total Scanned:                 ${snapshot.size}`);
  console.log(` 🛡️  Preserved (Last ${cutoffDays} Days):      ${skippedRecentCount}`);
  if (!deleteAllBeforeDays) {
    console.log(` 🛡️  Preserved (Active/Pending):      ${skippedActiveCount}`);
  }
  console.log(` ----------------------------------------------------`);
  console.log(` 🎯 Eligible for Deletion:       ${eligibleCount}`);
  if (dryRun) {
    console.log(` 💡 Dry Run Complete: 0 documents deleted.`);
    console.log(`    To delete these ${eligibleCount} documents, run:`);
    console.log(`    node cleanup_pending_tasks.js --all --live`);
  } else {
    console.log(` ✅ Successfully Deleted:        ${deletedCount} documents.`);
  }

  if (Object.keys(deletedByCallType).length > 0) {
    console.log(`\n Breakdown of Deleted Tasks:`);
    for (const [type, count] of Object.entries(deletedByCallType)) {
      console.log(`   - ${type}: ${count}`);
    }
  }
  console.log(`======================================================\n`);
}

runCleanup().catch(err => {
  console.error("Fatal error during cleanup:", err);
  process.exit(1);
});
