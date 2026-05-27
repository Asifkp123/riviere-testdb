const https = require('https');

const token = process.argv[2];
if (!token) {
  console.error("❌ Firebase Auth Token is required!");
  process.exit(1);
}

const projectId = 'riviere-a1ff4';
const docUrl = `https://firestore.googleapis.com/v1/projects/${projectId}/databases/(default)/documents/VERSIONS/CUSTOMER_CARE`;

// 1. Fetch current document from Cloud Firestore REST API
const getOptions = {
  headers: {
    'Authorization': `Bearer ${token}`
  }
};

const getReq = https.get(docUrl, getOptions, (res) => {
  let data = '';
  res.on('data', chunk => data += chunk);
  res.on('end', () => {
    let currentVersion = 0;
    try {
      const doc = JSON.parse(data);
      if (doc.fields && doc.fields.version) {
        currentVersion = parseInt(
          doc.fields.version.integerValue || 
          doc.fields.version.stringValue || 
          '0', 
          10
        );
      }
    } catch (e) {
      // Document doesn't exist yet, starts at 0
    }
    
    const newVersion = currentVersion + 1;
    console.log(`📡 Current Firestore Version: ${currentVersion} ➔ Next Version: ${newVersion}`);
    
    // 2. Write new version back using HTTP PATCH
    const patchData = JSON.stringify({
      fields: {
        version: { integerValue: newVersion }
      }
    });
    
    const patchUrl = new URL(`${docUrl}?updateMask.fieldPaths=version`);
    const patchOptions = {
      hostname: patchUrl.hostname,
      path: `${patchUrl.pathname}${patchUrl.search}`,
      method: 'PATCH',
      headers: {
        'Authorization': `Bearer ${token}`,
        'Content-Type': 'application/json',
        'Content-Length': Buffer.byteLength(patchData)
      }
    };
    
    const patchReq = https.request(patchOptions, (patchRes) => {
      let patchResult = '';
      patchRes.on('data', chunk => patchResult += chunk);
      patchRes.on('end', () => {
        if (patchRes.statusCode === 200) {
          console.log(`✨ Successfully auto-incremented Firestore version to ${newVersion}!`);
          process.exit(0);
        } else {
          console.error(`❌ Failed to update Firestore: Status ${patchRes.statusCode}`, patchResult);
          process.exit(1);
        }
      });
    });
    
    patchReq.on('error', (err) => {
      console.error("❌ Patch request error:", err);
      process.exit(1);
    });
    
    patchReq.write(patchData);
    patchReq.end();
  });
});

getReq.on('error', (err) => {
  console.error("❌ Get request error:", err);
  process.exit(1);
});
