const {
  resolveExportConfig,
  toTrackerConfig,
} = require("@firebase-function-kits/firestore-bigquery-export/lib");
const {
  FirestoreBigQueryEventHistoryTracker,
  ChangeType,
} = require("@firebaseextensions/firestore-bigquery-change-tracker");
const {initializeApp, getApps} = require("firebase-admin/app");
const {getFirestore} = require("firebase-admin/firestore");

const PROJECT_ID = "riviere-a1ff4";
const COLLECTION = "COUPON_STOCKS";
const BATCH_SIZE = 200;

async function main() {
  if (getApps().length === 0) {
    initializeApp({projectId: PROJECT_ID});
  }
  const db = getFirestore();

  const config = resolveExportConfig({
    collectionPath: COLLECTION,
    datasetId: "COUPON_STOCKS",
    tableId: "coupon_stocks",
    datasetLocation: "us",
    bqProjectId: PROJECT_ID,
    projectId: PROJECT_ID,
    databaseId: "(default)",
    wildcardIds: false,
    excludeOldData: false,
    useNewSnapshotQuerySyntax: false,
    viewType: "view",
    logLevel: "info",
    partitioning: {
      granularity: "DAY",
      field: "ADDED_DATE",
      fieldType: "TIMESTAMP",
    },
    clustering: ["document_id", "timestamp"],
  });

  const tracker = new FirestoreBigQueryEventHistoryTracker(
      toTrackerConfig(config),
  );

  let last = null;
  let total = 0;

  while (true) {
    let q = db.collection(COLLECTION)
        .orderBy("__name__")
        .limit(BATCH_SIZE);
    if (last) q = q.startAfter(last);

    const snap = await q.get();
    if (snap.empty) break;

    const events = snap.docs.map((doc) => ({
      timestamp: new Date().toISOString(),
      operation: ChangeType ? ChangeType.IMPORT : 3,
      documentName:
        `projects/${PROJECT_ID}/databases/(default)/documents/` +
        `${COLLECTION}/${doc.id}`,
      documentId: doc.id,
      pathParams: {documentId: doc.id},
      eventId: `backfill-${doc.id}-${Date.now()}`,
      data: doc.data(),
    }));

    await tracker.record(events);
    total += snap.size;
    last = snap.docs[snap.docs.length - 1];
    console.log(`✅ ${total} documents BigQuery-send`);
  }

  console.log(`🎉 completed. total: ${total}`);
  process.exit(0);
}

main().catch((e) => {
  console.error("❌ ERROR:", e);
  process.exit(1);
});