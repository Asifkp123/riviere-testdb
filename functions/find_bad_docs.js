const admin = require('firebase-admin');

// Initialize Firebase Admin with the default project ID.
// This will automatically pick up your credentials from your logged-in Google Cloud / Firebase CLI session.
admin.initializeApp({
  projectId: "riviere-a1ff4"
});

const db = admin.firestore();

async function findMalformedDocuments() {
  console.log("----------------------------------------------------------------------");
  console.log("Starting scan of CUSTOMER_CARE_LOGS for missing or null CUSTOMER_PHONE...");
  console.log("----------------------------------------------------------------------\n");

  try {
    // Retrieve all logs from the collection
    const snapshot = await db.collection("CUSTOMER_CARE_LOGS").get();
    let malformedCount = 0;
    let totalCount = 0;

    snapshot.forEach(doc => {
      totalCount++;
      const data = doc.data();
      const phone = data.CUSTOMER_PHONE;

      // Check if CUSTOMER_PHONE is null, undefined, empty string or not a String
      if (phone === undefined || phone === null) {
        console.log(`❌ Document ID: ${doc.id}`);
        console.log(`   Customer Name: ${data.CUSTOMER_NAME || 'Unknown'}`);
        console.log(`   Call Type: ${data.CALL_TYPE || 'Unknown'}`);
        console.log(`   Created At: ${data.CREATED_AT ? data.CREATED_AT.toDate().toString() : 'N/A'}`);
        console.log("----------------------------------------------------------------------");
        malformedCount++;
      }
    });

    console.log(`\nScan finished.`);
    console.log(`Total documents scanned: ${totalCount}`);
    console.log(`Malformed documents found (null/missing CUSTOMER_PHONE): ${malformedCount}`);
  } catch (error) {
    console.error("Error executing scanner query:", error);
    console.log("\n💡 Tip: Make sure you are logged in to your Google Account on this machine.");
    console.log("Run: gcloud auth application-default login");
  }
}

findMalformedDocuments();
