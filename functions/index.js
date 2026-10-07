const {
  handleDocumentWrite,
  resolveExportConfig,
  toTrackerConfig,
} = require("@firebase-function-kits/firestore-bigquery-export/lib");
const {
  FirestoreBigQueryEventHistoryTracker,
} = require("@firebaseextensions/firestore-bigquery-change-tracker");
const {onDocumentWritten} = require("firebase-functions/v2/firestore");
const {initializeApp, getApps} = require("firebase-admin/app");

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
 * @return {Function} Configured Cloud Function trigger.
 */
function createBigQuerySyncTrigger({
  collectionPath,
  datasetId,
  tableId,
  region = process.env.DATABASE_REGION || "us-west1",
  viewType = "view",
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
      partitioning: {granularity: "NONE"},
      clustering: null,
    });

    const tracker = new FirestoreBigQueryEventHistoryTracker(
        toTrackerConfig(config),
    );

    ctx = {
      tracker,
      config,
      ensureInitialized: async () => {},
      enqueue: async () => {},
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
        return handleDocumentWrite(event, getContext());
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

module.exports = {
  createBigQuerySyncTrigger,
  customer_fsexportbigquery: exports.customer_fsexportbigquery,
};
