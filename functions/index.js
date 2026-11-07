// //const {
// //  handleDocumentWrite,
// //  resolveExportConfig,
// //  toTrackerConfig,
// //} = require("@firebase-function-kits/firestore-bigquery-export/lib");
// //const {
// //  FirestoreBigQueryEventHistoryTracker,
// //} = require("@firebaseextensions/firestore-bigquery-change-tracker");
// //const {onDocumentWritten} = require("firebase-functions/v2/firestore");
// //const {initializeApp, getApps} = require("firebase-admin/app");
// //
// ///**
// // * Factory function to create a Firestore -> BigQuery sync trigger.
// // * Allows effortless scaling to any number of Firestore collections.
// // *
// // * @param {object} options
// // * @param {string} options.collectionPath Firestore collection or wildcard path.
// // * @param {string} options.datasetId BigQuery target dataset.
// // * @param {string} options.tableId BigQuery table prefix.
// // * @param {string} [options.region] Cloud Function region
// // *     (defaults to us-west1).
// // * @param {string} [options.viewType] View type ("view", etc.).
// // * @return {Function} Configured Cloud Function trigger.
// // */
// //function createBigQuerySyncTrigger({
// //  collectionPath,
// //  datasetId,
// //  tableId,
// //  region = process.env.DATABASE_REGION || "us-west1",
// //  viewType = "view",
// //}) {
// //  let ctx;
// //
// //  /**
// //   * Resolves and caches the tracker context for this specific instance.
// //   * @return {object} Context object containing tracker and config.
// //   */
// //  function getContext() {
// //    if (ctx) {
// //      return ctx;
// //    }
// //    if (getApps().length === 0) {
// //      initializeApp();
// //    }
// //    const config = resolveExportConfig({
// //      collectionPath,
// //      datasetId,
// //      tableId,
// //      datasetLocation: process.env.DATASET_LOCATION || "us",
// //      bqProjectId: process.env.BIGQUERY_PROJECT_ID || "riviere-a1ff4",
// //      projectId: "riviere-a1ff4",
// //      databaseId: "(default)",
// //      wildcardIds: collectionPath.includes("{"),
// //      excludeOldData: false,
// //      useNewSnapshotQuerySyntax: false,
// //      viewType,
// //      logLevel: process.env.LOG_LEVEL || "info",
// //      partitioning: {granularity: "NONE"},
// //      clustering: null,
// //    });
// //
// //    const tracker = new FirestoreBigQueryEventHistoryTracker(
// //        toTrackerConfig(config),
// //    );
// //
// //    ctx = {
// //      tracker,
// //      config,
// //      ensureInitialized: async () => {},
// //      enqueue: async () => {},
// //    };
// //    return ctx;
// //  }
// //
// //  const documentPattern = collectionPath.includes("{") ?
// //    collectionPath :
// //    `${collectionPath}/{documentId}`;
// //
// //  return onDocumentWritten(
// //      {
// //        region,
// //        document: documentPattern,
// //        database: "(default)",
// //      },
// //      async (event) => {
// //        const startTime = Date.now();
// //        const docId = event.params ?
// //          Object.values(event.params).join("/") :
// //          "unknown";
// //        const hasBefore = Boolean(
// //            event.data && event.data.before && event.data.before.exists,
// //        );
// //        const hasAfter = Boolean(
// //            event.data && event.data.after && event.data.after.exists,
// //        );
// //        const opType = !hasBefore ?
// //          "CREATE" :
// //          (!hasAfter ? "DELETE" : "UPDATE");
// //
// //        console.log(
// //            `🚀 [BigQuerySync:${tableId}] START: ` +
// //            `eventId=${event.id} op=${opType} doc=${docId}`,
// //        );
// //
// //        try {
// //          const result = await handleDocumentWrite(event, getContext());
// //          const durationMs = Date.now() - startTime;
// //          console.log(
// //              `✅ [BigQuerySync:${tableId}] END SUCCESS: ` +
// //              `eventId=${event.id} doc=${docId} (${durationMs}ms)`,
// //          );
// //          return result;
// //        } catch (error) {
// //          const durationMs = Date.now() - startTime;
// //          console.error(
// //              `❌ [BigQuerySync:${tableId}] END ERROR: ` +
// //              `eventId=${event.id} doc=${docId} (${durationMs}ms) -`,
// //              error,
// //          );
// //          throw error;
// //        }
// //      },
// //  );
// //}
// //
// //// ============================================================================
// //// INSTANCE EXPORTS
// //// Add future collection sync triggers below with 4 lines each.
// //// ============================================================================
// //
// ///**
// // * 1. CUSTOMERS SYNC
// // * Target Table: riviere-a1ff4.CUSTOMERS.customer_realtime_raw_changelog
// // */
// //exports.customer_fsexportbigquery = createBigQuerySyncTrigger({
// //  collectionPath: process.env.CUSTOMERS_COLLECTION_PATH || "CUSTOMERS",
// //  datasetId: process.env.CUSTOMERS_DATASET_ID || "CUSTOMERS",
// //  tableId: process.env.CUSTOMERS_TABLE_ID || "customer_realtime",
// //  region: "us-west1",
// //});
// //
// ///**
// // * 2. STAFF DETAILS SYNC
// // * Target Table: riviere-a1ff4.STAFF_DETAILS.staff_optimized_raw_changelog
// // */
// //exports.staff_fsexportbigquery = createBigQuerySyncTrigger({
// //  collectionPath: process.env.STAFF_COLLECTION_PATH || "STAFF_DETAILS",
// //  datasetId: process.env.STAFF_DATASET_ID || "STAFF_DETAILS",
// //  tableId: process.env.STAFF_TABLE_ID || "staff_optimized",
// //  region: "us-west1",
// //});
// //
// //module.exports = {
// //  createBigQuerySyncTrigger,
// //  customer_fsexportbigquery: exports.customer_fsexportbigquery,
// //  staff_fsexportbigquery: exports.staff_fsexportbigquery,
// //};




// const {
//   handleDocumentWrite,
//   resolveExportConfig,
//   toTrackerConfig,
// } = require("@firebase-function-kits/firestore-bigquery-export/lib");
// const {
//   FirestoreBigQueryEventHistoryTracker,
// } = require("@firebaseextensions/firestore-bigquery-change-tracker");
// const {onDocumentWritten} = require("firebase-functions/v2/firestore");
// const {initializeApp, getApps} = require("firebase-admin/app");

// /**
//  * Factory function to create a Firestore -> BigQuery sync trigger.
//  * Allows effortless scaling to any number of Firestore collections.
//  *
//  * @param {object} options
//  * @param {string} options.collectionPath Firestore collection or wildcard path.
//  * @param {string} options.datasetId BigQuery target dataset.
//  * @param {string} options.tableId BigQuery table prefix.
//  * @param {string} [options.region] Cloud Function region
//  *     (defaults to us-west1).
//  * @param {string} [options.viewType] View type ("view", etc.).
//  * @param {object} [options.partitioning] Partition config
//  *     (defaults to no partitioning).
//  * @param {Array|null} [options.clustering] Cluster fields
//  *     (defaults to null).
//  * @return {Function} Configured Cloud Function trigger.
//  */
// function createBigQuerySyncTrigger({
//   collectionPath,
//   datasetId,
//   tableId,
//   region = process.env.DATABASE_REGION || "us-west1",
//   viewType = "view",
//   partitioning = {granularity: "NONE"},
//   clustering = null,
// }) {
//   let ctx;

//   /**
//    * Resolves and caches the tracker context for this specific instance.
//    * @return {object} Context object containing tracker and config.
//    */
//   function getContext() {
//     if (ctx) {
//       return ctx;
//     }
//     if (getApps().length === 0) {
//       initializeApp();
//     }
//     const config = resolveExportConfig({
//       collectionPath,
//       datasetId,
//       tableId,
//       datasetLocation: process.env.DATASET_LOCATION || "us",
//       bqProjectId: process.env.BIGQUERY_PROJECT_ID || "riviere-a1ff4",
//       projectId: "riviere-a1ff4",
//       databaseId: "(default)",
//       wildcardIds: collectionPath.includes("{"),
//       excludeOldData: false,
//       useNewSnapshotQuerySyntax: false,
//       viewType,
//       logLevel: process.env.LOG_LEVEL || "info",
//       partitioning,
//       clustering,
//     });

//     const tracker = new FirestoreBigQueryEventHistoryTracker(
//         toTrackerConfig(config),
//     );

//     ctx = {
//       tracker,
//       config,
//       ensureInitialized: async () => {},
//       enqueue: async () => {},
//     };
//     return ctx;
//   }

//   const documentPattern = collectionPath.includes("{") ?
//     collectionPath :
//     `${collectionPath}/{documentId}`;

//   return onDocumentWritten(
//       {
//         region,
//         document: documentPattern,
//         database: "(default)",
//       },
//       async (event) => {
//         const startTime = Date.now();
//         const docId = event.params ?
//           Object.values(event.params).join("/") :
//           "unknown";
//         const hasBefore = Boolean(
//             event.data && event.data.before && event.data.before.exists,
//         );
//         const hasAfter = Boolean(
//             event.data && event.data.after && event.data.after.exists,
//         );
//         const opType = !hasBefore ?
//           "CREATE" :
//           (!hasAfter ? "DELETE" : "UPDATE");

//         console.log(
//             `🚀 [BigQuerySync:${tableId}] START: ` +
//             `eventId=${event.id} op=${opType} doc=${docId}`,
//         );

//         try {
//           const result = await handleDocumentWrite(event, getContext());
//           const durationMs = Date.now() - startTime;
//           console.log(
//               `✅ [BigQuerySync:${tableId}] END SUCCESS: ` +
//               `eventId=${event.id} doc=${docId} (${durationMs}ms)`,
//           );
//           return result;
//         } catch (error) {
//           const durationMs = Date.now() - startTime;
//           console.error(
//               `❌ [BigQuerySync:${tableId}] END ERROR: ` +
//               `eventId=${event.id} doc=${docId} (${durationMs}ms) -`,
//               error,
//           );
//           throw error;
//         }
//       },
//   );
// }

// // ============================================================================
// // INSTANCE EXPORTS
// // Add future collection sync triggers below with 4 lines each.
// // ============================================================================

// /**
//  * 1. CUSTOMERS SYNC
//  * Target Table: riviere-a1ff4.CUSTOMERS.customer_realtime_raw_changelog
//  */
// exports.customer_fsexportbigquery = createBigQuerySyncTrigger({
//   collectionPath: process.env.CUSTOMERS_COLLECTION_PATH || "CUSTOMERS",
//   datasetId: process.env.CUSTOMERS_DATASET_ID || "CUSTOMERS",
//   tableId: process.env.CUSTOMERS_TABLE_ID || "customer_realtime",
//   region: "us-west1",
// });

// /**
//  * 2. STAFF DETAILS SYNC
//  * Target Table: riviere-a1ff4.STAFF_DETAILS.staff_optimized_raw_changelog
//  */
// exports.staff_fsexportbigquery = createBigQuerySyncTrigger({
//   collectionPath: process.env.STAFF_COLLECTION_PATH || "STAFF_DETAILS",
//   datasetId: process.env.STAFF_DATASET_ID || "STAFF_DETAILS",
//   tableId: process.env.STAFF_TABLE_ID || "staff_optimized",
//   region: "us-west1",
// });

// /**
//  * 3. COUPON STOCKS SYNC
//  * Collection  : COUPON_STOCKS
//  * Target Table: riviere-a1ff4.COUPON_STOCKS.coupon_stocks_raw_changelog
//  * Partition   : ADDED_DATE (DAY)
//  * Cluster     : COUPONS, PENDING_COUPONS
//  */
// exports.coupon_stocks_fsexportbigquery = createBigQuerySyncTrigger({
//   collectionPath: process.env.COUPON_STOCKS_COLLECTION_PATH || "COUPON_STOCKS",
//   datasetId: process.env.COUPON_STOCKS_DATASET_ID || "COUPON_STOCKS",
//   tableId: process.env.COUPON_STOCKS_TABLE_ID || "coupon_stocks",
//   region: "us-west1",
//   partitioning: {
//     granularity: "DAY",
//     field: "ADDED_DATE",
//     fieldType: "TIMESTAMP",
//   },
//   clustering: ["COUPONS", "PENDING_COUPONS"],
// });

// module.exports = {
//   createBigQuerySyncTrigger,
//   customer_fsexportbigquery: exports.customer_fsexportbigquery,
//   staff_fsexportbigquery: exports.staff_fsexportbigquery,
//   coupon_stocks_fsexportbigquery: exports.coupon_stocks_fsexportbigquery,
// };









/// new code  ............


/// new code  ............

const { onDocumentWritten } = require("firebase-functions/v2/firestore");
const { initializeApp, getApps } = require("firebase-admin/app");

// ===== MERGED FROM FRIEND'S CODE: lazy loading =====
let exportLib;
let trackerLib;

/**
 * Lazy loads the Firebase Function Kit export library.
 * @return {object} Library exports.
 */
function getExportLib() {
  if (!exportLib) {
    exportLib = require(
      "@firebase-function-kits/firestore-bigquery-export/lib",
    );
  }
  return exportLib;
}

/**
 * Lazy loads the BigQuery event history tracker library.
 * @return {object} Library exports.
 */
function getTrackerLib() {
  if (!trackerLib) {
    trackerLib = require(
      "@firebaseextensions/firestore-bigquery-change-tracker",
    );
  }
  return trackerLib;
}
// ===== END MERGED =====

/**
 * Factory function to create a Firestore -> BigQuery sync trigger.
 * Allows effortless scaling to any number of Firestore collections.
 *
 * @param {object} options
 * @param {string} options.collectionPath Firestore collection or wildcard path.
 * @param {string} options.datasetId BigQuery target dataset.
 * @param {string} options.tableId BigQuery table prefix.
 * @param {string} [options.region] Cloud Function region
 *     (defaults to us-west1).
 * @param {string} [options.viewType] View type ("view", etc.).
 * @param {object} [options.partitioning] Partition config
 *     (defaults to DAY on timestamp).
 * @param {Array|null} [options.clustering] Cluster fields
 *     (defaults to ["document_id"]).
 * @return {Function} Configured Cloud Function trigger.
 */
function createBigQuerySyncTrigger({
  collectionPath,
  datasetId,
  tableId,
  region = process.env.DATABASE_REGION || "us-west1",
  viewType = "view",
  // ===== MERGED FROM FRIEND'S CODE: default partitioning/clustering =====
  partitioning = {
    granularity: "DAY",
    bigqueryColumnName: "timestamp",
  },
  clustering = ["document_id"],
  // ===== END MERGED =====
}) {
  let ctx;

  /**
   * Resolves and caches the tracker context for this specific instance.
   * @return {object} Context object containing tracker and config.
   */
  function getContext() {
    if (ctx) {
      return ctx;
    }
    if (getApps().length === 0) {
      initializeApp();
    }
    // ===== MERGED FROM FRIEND'S CODE: lazy loaded libs =====
    const { resolveExportConfig, toTrackerConfig } = getExportLib();
    const { FirestoreBigQueryEventHistoryTracker } = getTrackerLib();
    // ===== END MERGED =====

    const config = resolveExportConfig({
      collectionPath,
      datasetId,
      tableId,
      datasetLocation: process.env.DATASET_LOCATION || "us",
      bqProjectId: process.env.BIGQUERY_PROJECT_ID || "riviere-a1ff4",
      projectId: "riviere-a1ff4",
      databaseId: "(default)",
      wildcardIds: collectionPath.includes("{"),
      excludeOldData: false,
      useNewSnapshotQuerySyntax: false,
      viewType,
      logLevel: process.env.LOG_LEVEL || "info",
      partitioning,
      clustering,
    });

    const tracker = new FirestoreBigQueryEventHistoryTracker(
      toTrackerConfig(config),
    );

    ctx = {
      tracker,
      config,
      ensureInitialized: async () => { },
      enqueue: async () => { },
    };
    return ctx;
  }

  const documentPattern = collectionPath.includes("{") ?
    collectionPath :
    `${collectionPath}/{documentId}`;

  return onDocumentWritten(
    {
      region,
      document: documentPattern,
      database: "(default)",
    },
    async (event) => {
      const startTime = Date.now();
      const docId = event.params ?
        Object.values(event.params).join("/") :
        "unknown";
      const hasBefore = Boolean(
        event.data && event.data.before && event.data.before.exists,
      );
      const hasAfter = Boolean(
        event.data && event.data.after && event.data.after.exists,
      );
      const opType = !hasBefore ?
        "CREATE" :
        (!hasAfter ? "DELETE" : "UPDATE");

      console.log(
        `🚀 [BigQuerySync:${tableId}] START: ` +
        `eventId=${event.id} op=${opType} doc=${docId}`,
      );

      try {
        // ===== MERGED FROM FRIEND'S CODE: lazy loaded handler =====const { handleDocumentWrite } = getExportLib();// ===== END MERGED =====
        const result = await handleDocumentWrite(event, getContext());
        const durationMs = Date.now() - startTime;
        console.log(
          `✅ [BigQuerySync:${tableId}] END SUCCESS: ` +
          `eventId=${event.id} doc=${docId} (${durationMs}ms)`,
        );
        return result;
      } catch (error) {
        const durationMs = Date.now() - startTime;
        console.error(
          `❌ [BigQuerySync:${tableId}] END ERROR: ` +
          `eventId=${event.id} doc=${docId} (${durationMs}ms) -`,
          error,
        );
        throw error;
      }
    },
  );
}

// ============================================================================
// INSTANCE EXPORTS
// Add future collection sync triggers below with 4 lines each.
// ============================================================================

/**
 * 1. CUSTOMERS SYNC
 * Target Table: riviere-a1ff4.CUSTOMERS.customer_realtime_raw_changelog
 */
exports.customer_fsexportbigquery = createBigQuerySyncTrigger({
  collectionPath: process.env.CUSTOMERS_COLLECTION_PATH || "CUSTOMERS",
  datasetId: process.env.CUSTOMERS_DATASET_ID || "CUSTOMERS",
  tableId: process.env.CUSTOMERS_TABLE_ID || "customer_realtime",
  region: "us-west1",
});

/**
 * 2. STAFF DETAILS SYNC
 * Target Table: riviere-a1ff4.STAFF_DETAILS.staff_optimized_raw_changelog
 */
exports.staff_fsexportbigquery = createBigQuerySyncTrigger({
  collectionPath: process.env.STAFF_COLLECTION_PATH || "STAFF_DETAILS",
  datasetId: process.env.STAFF_DATASET_ID || "STAFF_DETAILS",
  tableId: process.env.STAFF_TABLE_ID || "staff_optimized",
  region: "us-west1",
});


const { getFirestore, FieldValue } = require("firebase-admin/firestore");

/**
 * Lazily gets Firestore database instance
 */
function getDb() {
  const app = getApps().length === 0 ? initializeApp() : getApps()[0];
  return getFirestore(app);
}

/**
 * Helper to check if a phone order is stuck or in an invalid status for older APKs
 */
function isPhoneOrderStuck(data) {
  if (!data) return false;
  const callTypeStatus = String(data.CALL_TYPE_STATUS || "").toUpperCase();
  const phoneOrderStatus = String(data.PHONE_ORDER_STATUS || "").toUpperCase();
  const ackStatus = String(data.ACKNOWLEDGMENT_STATUS || "").toUpperCase();
  const isCompleted = data.IS__TASK_COMPLETED === true;

  if (isCompleted && phoneOrderStatus === "CANCELLED" && ackStatus !== "REJECTED") {
    return false;
  }

  return (
    phoneOrderStatus === "REASSIGN" ||
    callTypeStatus === "REASSIGN" ||
    ackStatus === "REJECTED"
  );
}

/**
 * Normalizes and fixes stuck phone orders across collections
 */
async function applyPhoneOrderAutoFix(docId, data) {
  const db = getDb();
  const activeLogId = String(data.ACTIVE_LOG_ID || "");
  const phoneOrderId = String(data.PHONE_ORDER_ID || docId);

  const now = new Date();
  let cancelledDate = String(data.CANCELLED_DATE || "");
  if (!cancelledDate || cancelledDate === "null") {
    const pad = (n) => String(n).padStart(2, "0");
    const dateStr = String(data.DATE || "");
    const baseDate =
      dateStr && dateStr !== "null"
        ? dateStr
        : `${now.getFullYear()}-${pad(now.getMonth() + 1)}-${pad(now.getDate())}`;
    cancelledDate = `${baseDate} ${pad(now.getHours())}:${pad(now.getMinutes())}:${pad(now.getSeconds())}`;
  } else if (cancelledDate.length === 10) {
    cancelledDate = `${cancelledDate} 12:00:00`;
  }

  const phoneOrderUpdateData = {
    PHONE_ORDER_STATUS: "CANCELLED",
    STATUS: "CANCELLED",
    DELIVERY_STATUS: "CANCELLED",
    CALL_TYPE_STATUS: "CANCELLED",
    ACKNOWLEDGMENT_STATUS: "ACCEPTED",
    CANCELLED_ORDER_STATUS: data.CANCELLATION_TYPE || "Cancelled",
    CANCELLED_DATE: cancelledDate,
    IS__TASK_COMPLETED: true,
    APK_FIXED_AT: FieldValue.serverTimestamp(),
  };

  const careLogUpdateData = {
    CALL_TYPE_STATUS: "CANCELLED",
    STATUS: "CANCELLED",
    PHONE_ORDER_STATUS: "CANCELLED",
    DELIVERY_STATUS: "CANCELLED",
    ACKNOWLEDGMENT_STATUS: "ACCEPTED",
    CALLED_STATUS: "Completed",
    IS__TASK_COMPLETED: true,
    APK_FIXED_AT: FieldValue.serverTimestamp(),
  };

  const batch = db.batch();

  // 1. In PHONE_ORDERS
  const targetPhoneOrderIds = new Set([phoneOrderId, docId]);
  if (activeLogId) targetPhoneOrderIds.add(activeLogId);

  for (const id of targetPhoneOrderIds) {
    if (id) {
      batch.set(db.collection("PHONE_ORDERS").doc(id), phoneOrderUpdateData, { merge: true });
    }
  }

  // 2. In CUSTOMER_CARE_LOGS & CUSTOMER_LOGS
  const targetLogIds = new Set([docId]);
  if (activeLogId) targetLogIds.add(activeLogId);
  if (phoneOrderId) targetLogIds.add(phoneOrderId);

  for (const id of targetLogIds) {
    if (id) {
      batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(id), careLogUpdateData, { merge: true });
      batch.set(db.collection("CUSTOMER_LOGS").doc(id), careLogUpdateData, { merge: true });
      batch.delete(db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id));
    }
  }

  await batch.commit();
  console.log(`[phone_order_auto_fix] ✅ Fixed Order #${data.ORDER_NUMBER || docId} (${docId})`);
}

/**
 * 3. AUTO-FIX FOR PHONE_ORDERS
 * Trigger: Firestore write on PHONE_ORDERS/{phoneOrderId}
 */
exports.phone_order_auto_fix = onDocumentWritten(
  {
    region: "us-west1",
    document: "PHONE_ORDERS/{phoneOrderId}",
  },
  async (event) => {
    const snap = event.data?.after;
    if (!snap || !snap.exists) return null;
    const data = snap.data();
    if (!isPhoneOrderStuck(data)) return null;

    const docId = event.params.phoneOrderId;
    console.log(`[phone_order_auto_fix] Triggered for PHONE_ORDERS/${docId}`);
    await applyPhoneOrderAutoFix(docId, data);
    return null;
  }
);

/**
 * 4. AUTO-FIX FOR CUSTOMER_CARE_LOGS
 * Trigger: Firestore write on CUSTOMER_CARE_LOGS/{logId}
 */
exports.care_log_auto_fix = onDocumentWritten(
  {
    region: "us-west1",
    document: "CUSTOMER_CARE_LOGS/{logId}",
  },
  async (event) => {
    const snap = event.data?.after;
    if (!snap || !snap.exists) return null;
    const data = snap.data();
    if (!data) return null;
    if (String(data.CALL_TYPE || "").toUpperCase() !== "PHONEORDER") {
      return null;
    }
    if (!isPhoneOrderStuck(data)) return null;

    const docId = event.params.logId;
    console.log(`[care_log_auto_fix] Triggered for CUSTOMER_CARE_LOGS/${docId}`);
    await applyPhoneOrderAutoFix(docId, data);
    return null;
  }
);

const {onSchedule} = require("firebase-functions/v2/scheduler");

/**
 * 5. PERIODIC SWEEP (Every 5 minutes)
 * Automatically sweeps Firestore to fix any orders created in the past or missed
 */
exports.scheduled_phone_order_sweep = onSchedule(
  {
    schedule: "every 5 minutes",
    region: "us-west1",
    timeZone: "Asia/Dubai",
  },
  async () => {
    const db = getDb();
    const [careLogsSnap, phoneOrdersReassignSnap, phoneOrdersRejectedSnap] = await Promise.all([
      db.collection("CUSTOMER_CARE_LOGS")
        .where("CALL_TYPE", "==", "PHONEORDER")
        .where("CALL_TYPE_STATUS", "==", "REASSIGN")
        .get(),
      db.collection("PHONE_ORDERS")
        .where("PHONE_ORDER_STATUS", "==", "REASSIGN")
        .get(),
      db.collection("PHONE_ORDERS")
        .where("ACKNOWLEDGMENT_STATUS", "==", "REJECTED")
        .get(),
    ]);

    const stuckMap = new Map();
    careLogsSnap.docs.forEach((doc) => {
      const data = doc.data();
      if (isPhoneOrderStuck(data)) stuckMap.set(doc.id, data);
    });
    phoneOrdersReassignSnap.docs.forEach((doc) => {
      const data = doc.data();
      if (isPhoneOrderStuck(data)) stuckMap.set(doc.id, data);
    });
    phoneOrdersRejectedSnap.docs.forEach((doc) => {
      const data = doc.data();
      if (isPhoneOrderStuck(data)) stuckMap.set(doc.id, data);
    });

    if (stuckMap.size === 0) return;
    console.log(`[scheduled_phone_order_sweep] Found ${stuckMap.size} stuck order(s). Fixing...`);

    for (const [docId, data] of stuckMap.entries()) {
      try {
        await applyPhoneOrderAutoFix(docId, data);
      } catch (err) {
        console.error(`[scheduled_phone_order_sweep] Error fixing ${docId}:`, err.message);
      }
    }
  }
);

/**
 * 3. COUPON STOCKS SYNC
 * Collection  : COUPON_STOCKS
 * Target Table: riviere-a1ff4.COUPON_STOCKS.coupon_stocks_raw_changelog
 */
exports.coupon_stocks_fsexportbigquery = createBigQuerySyncTrigger({
  collectionPath: process.env.COUPON_STOCKS_COLLECTION_PATH || "COUPON_STOCKS",
  datasetId: process.env.COUPON_STOCKS_DATASET_ID || "COUPON_STOCKS",
  tableId: process.env.COUPON_STOCKS_TABLE_ID || "coupon_stocks",
  region: "us-west1",
  partitioning: {granularity: "NONE"},
  clustering: ["document_id", "timestamp"],
});

/**
 * 4. INVALID COUPON LOGS SYNC
 * Collection  : INVALID_COUPON_LOGS
 * Target Table: riviere-a1ff4.INVALID_COUPON_LOGS.invalid_coupon_logs_raw_changelog
 */
exports.invalid_coupon_logs_fsexportbigquery = createBigQuerySyncTrigger({
  collectionPath: process.env.INVALID_COUPON_LOGS_COLLECTION_PATH || "INVALID_COUPON_LOGS",
  datasetId: process.env.INVALID_COUPON_LOGS_DATASET_ID || "INVALID_COUPON_LOGS",
  tableId: process.env.INVALID_COUPON_LOGS_TABLE_ID || "invalid_coupon_logs",
  region: "us-west1",
  partitioning: {granularity: "NONE"},
  clustering: ["document_id", "timestamp"],
});


const { getFirestore, FieldValue } = require("firebase-admin/firestore");

/**
 * Lazily gets Firestore database instance
 */
function getDb() {
  const app = getApps().length === 0 ? initializeApp() : getApps()[0];
  return getFirestore(app);
}

/**
 * Helper to check if a phone order is stuck or in an invalid status for older APKs
 */
function isPhoneOrderStuck(data) {
  if (!data) return false;
  const callTypeStatus = String(data.CALL_TYPE_STATUS || "").toUpperCase();
  const phoneOrderStatus = String(data.PHONE_ORDER_STATUS || "").toUpperCase();
  const ackStatus = String(data.ACKNOWLEDGMENT_STATUS || "").toUpperCase();
  const isCompleted = data.IS__TASK_COMPLETED === true;

  if (isCompleted && phoneOrderStatus === "CANCELLED" && ackStatus !== "REJECTED") {
    return false;
  }

  return (
    phoneOrderStatus === "REASSIGN" ||
    callTypeStatus === "REASSIGN" ||
    ackStatus === "REJECTED"
  );
}

/**
 * Normalizes and fixes stuck phone orders across collections
 */
async function applyPhoneOrderAutoFix(docId, data) {
  const db = getDb();
  const activeLogId = String(data.ACTIVE_LOG_ID || "");
  const phoneOrderId = String(data.PHONE_ORDER_ID || docId);

  const now = new Date();
  let cancelledDate = String(data.CANCELLED_DATE || "");
  if (!cancelledDate || cancelledDate === "null") {
    const pad = (n) => String(n).padStart(2, "0");
    const dateStr = String(data.DATE || "");
    const baseDate =
      dateStr && dateStr !== "null"
        ? dateStr
        : `${now.getFullYear()}-${pad(now.getMonth() + 1)}-${pad(now.getDate())}`;
    cancelledDate = `${baseDate} ${pad(now.getHours())}:${pad(now.getMinutes())}:${pad(now.getSeconds())}`;
  } else if (cancelledDate.length === 10) {
    cancelledDate = `${cancelledDate} 12:00:00`;
  }

  const phoneOrderUpdateData = {
    PHONE_ORDER_STATUS: "CANCELLED",
    STATUS: "CANCELLED",
    DELIVERY_STATUS: "CANCELLED",
    CALL_TYPE_STATUS: "CANCELLED",
    ACKNOWLEDGMENT_STATUS: "ACCEPTED",
    CANCELLED_ORDER_STATUS: data.CANCELLATION_TYPE || "Cancelled",
    CANCELLED_DATE: cancelledDate,
    IS__TASK_COMPLETED: true,
    APK_FIXED_AT: FieldValue.serverTimestamp(),
  };

  const careLogUpdateData = {
    CALL_TYPE_STATUS: "CANCELLED",
    STATUS: "CANCELLED",
    PHONE_ORDER_STATUS: "CANCELLED",
    DELIVERY_STATUS: "CANCELLED",
    ACKNOWLEDGMENT_STATUS: "ACCEPTED",
    CALLED_STATUS: "Completed",
    IS__TASK_COMPLETED: true,
    APK_FIXED_AT: FieldValue.serverTimestamp(),
  };

  const batch = db.batch();

  // 1. In PHONE_ORDERS
  const targetPhoneOrderIds = new Set([phoneOrderId, docId]);
  if (activeLogId) targetPhoneOrderIds.add(activeLogId);

  for (const id of targetPhoneOrderIds) {
    if (id) {
      batch.set(db.collection("PHONE_ORDERS").doc(id), phoneOrderUpdateData, { merge: true });
    }
  }

  // 2. In CUSTOMER_CARE_LOGS & CUSTOMER_LOGS
  const targetLogIds = new Set([docId]);
  if (activeLogId) targetLogIds.add(activeLogId);
  if (phoneOrderId) targetLogIds.add(phoneOrderId);

  for (const id of targetLogIds) {
    if (id) {
      batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(id), careLogUpdateData, { merge: true });
      batch.set(db.collection("CUSTOMER_LOGS").doc(id), careLogUpdateData, { merge: true });
      batch.delete(db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id));
    }
  }

  await batch.commit();
  console.log(`[phone_order_auto_fix] ✅ Fixed Order #${data.ORDER_NUMBER || docId} (${docId})`);
}

/**
 * 3. AUTO-FIX FOR PHONE_ORDERS
 * Trigger: Firestore write on PHONE_ORDERS/{phoneOrderId}
 */
exports.phone_order_auto_fix = onDocumentWritten(
  {
    region: "us-west1",
    document: "PHONE_ORDERS/{phoneOrderId}",
  },
  async (event) => {
    const snap = event.data?.after;
    if (!snap || !snap.exists) return null;
    const data = snap.data();
    if (!isPhoneOrderStuck(data)) return null;

    const docId = event.params.phoneOrderId;
    console.log(`[phone_order_auto_fix] Triggered for PHONE_ORDERS/${docId}`);
    await applyPhoneOrderAutoFix(docId, data);
    return null;
  }
);

/**
 * 4. AUTO-FIX FOR CUSTOMER_CARE_LOGS
 * Trigger: Firestore write on CUSTOMER_CARE_LOGS/{logId}
 */
exports.care_log_auto_fix = onDocumentWritten(
  {
    region: "us-west1",
    document: "CUSTOMER_CARE_LOGS/{logId}",
  },
  async (event) => {
    const snap = event.data?.after;
    if (!snap || !snap.exists) return null;
    const data = snap.data();
    if (!data) return null;
    if (String(data.CALL_TYPE || "").toUpperCase() !== "PHONEORDER") {
      return null;
    }
    if (!isPhoneOrderStuck(data)) return null;

    const docId = event.params.logId;
    console.log(`[care_log_auto_fix] Triggered for CUSTOMER_CARE_LOGS/${docId}`);
    await applyPhoneOrderAutoFix(docId, data);
    return null;
  }
);

const {onSchedule} = require("firebase-functions/v2/scheduler");

/**
 * 5. PERIODIC SWEEP (Every 5 minutes)
 * Automatically sweeps Firestore to fix any orders created in the past or missed
 */
exports.scheduled_phone_order_sweep = onSchedule(
  {
    schedule: "every 5 minutes",
    region: "us-west1",
    timeZone: "Asia/Dubai",
  },
  async () => {
    const db = getDb();
    const [careLogsSnap, phoneOrdersReassignSnap, phoneOrdersRejectedSnap] = await Promise.all([
      db.collection("CUSTOMER_CARE_LOGS")
        .where("CALL_TYPE", "==", "PHONEORDER")
        .where("CALL_TYPE_STATUS", "==", "REASSIGN")
        .get(),
      db.collection("PHONE_ORDERS")
        .where("PHONE_ORDER_STATUS", "==", "REASSIGN")
        .get(),
      db.collection("PHONE_ORDERS")
        .where("ACKNOWLEDGMENT_STATUS", "==", "REJECTED")
        .get(),
    ]);

    const stuckMap = new Map();
    careLogsSnap.docs.forEach((doc) => {
      const data = doc.data();
      if (isPhoneOrderStuck(data)) stuckMap.set(doc.id, data);
    });
    phoneOrdersReassignSnap.docs.forEach((doc) => {
      const data = doc.data();
      if (isPhoneOrderStuck(data)) stuckMap.set(doc.id, data);
    });
    phoneOrdersRejectedSnap.docs.forEach((doc) => {
      const data = doc.data();
      if (isPhoneOrderStuck(data)) stuckMap.set(doc.id, data);
    });

    if (stuckMap.size === 0) return;
    console.log(`[scheduled_phone_order_sweep] Found ${stuckMap.size} stuck order(s). Fixing...`);

    for (const [docId, data] of stuckMap.entries()) {
      try {
        await applyPhoneOrderAutoFix(docId, data);
      } catch (err) {
        console.error(`[scheduled_phone_order_sweep] Error fixing ${docId}:`, err.message);
      }
    }
  }
);

module.exports = {
  createBigQuerySyncTrigger,
  customer_fsexportbigquery: exports.customer_fsexportbigquery,
  staff_fsexportbigquery: exports.staff_fsexportbigquery,
  coupon_stocks_fsexportbigquery: exports.coupon_stocks_fsexportbigquery,
  invalid_coupon_logs_fsexportbigquery: exports.invalid_coupon_logs_fsexportbigquery,
  phone_order_auto_fix: exports.phone_order_auto_fix,
  care_log_auto_fix: exports.care_log_auto_fix,
  scheduled_phone_order_sweep: exports.scheduled_phone_order_sweep,

};

