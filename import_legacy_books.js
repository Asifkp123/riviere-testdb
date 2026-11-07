/**
 * Import Legacy / Client-Provided Sold Coupon Books into Firestore COUPONBOOKS collection.
 * 
 * Usage:
 *   node import_legacy_books.js [optional_path_to_csv]
 * 
 * Default file: albarsha_coupon_books_template.csv
 */

const fs = require('fs');
const path = require('path');
const https = require('https');

const PROJECT_ID = 'riviere-a1ff4';
const FIREBASE_API_KEY = 'AIzaSyBF5Lbjln0YHVhgVFjJXWx-JmyuWMGjoo0';

const inputFilePath = process.argv[2] || path.join(__dirname, 'albarsha_coupon_books_template.csv');

function parseCSV(content) {
  const lines = content.split(/\r?\n/).filter(line => line.trim().length > 0);
  if (lines.length < 2) return [];

  const headers = lines[0].split(',').map(h => h.trim());
  const rows = [];

  for (let i = 1; i < lines.length; i++) {
    const line = lines[i];
    // Match fields respecting quotes
    const regex = /(?:,|\n|^)("(?:(?:"")*[^"]*)*"|[^",\n]*|(?:\n|$))/g;
    const matches = [];
    let match;
    while ((match = regex.exec(line)) !== null && matches.length < headers.length) {
      let val = match[1] || '';
      if (val.startsWith('"') && val.endsWith('"')) {
        val = val.substring(1, val.length - 1).replace(/""/g, '"');
      }
      matches.push(val.trim());
      if (regex.lastIndex >= line.length) break;
    }

    if (matches.length >= 4) {
      rows.push({
        bookNumber: parseInt(matches[0], 10) || 0,
        couponId: matches[1],
        couponName: matches[2],
        leafnumbers: matches[3].split(',').map(l => l.trim().toUpperCase()).filter(l => l.length > 0)
      });
    }
  }
  return rows;
}

function sendFirestoreCommit(writes) {
  return new Promise((resolve, reject) => {
    const url = `https://firestore.googleapis.com/v1/projects/${PROJECT_ID}/databases/(default)/documents:commit?key=${FIREBASE_API_KEY}`;
    const payload = JSON.stringify({ writes });

    const req = https.request(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Content-Length': Buffer.byteLength(payload)
      }
    }, res => {
      let body = '';
      res.on('data', chunk => body += chunk);
      res.on('end', () => {
        if (res.statusCode >= 200 && res.statusCode < 300) {
          resolve(JSON.parse(body || '{}'));
        } else {
          reject(new Error(`Firestore error ${res.statusCode}: ${body}`));
        }
      });
    });

    req.on('error', reject);
    req.write(payload);
    req.end();
  });
}

async function run() {
  console.log(`\n======================================================`);
  console.log(`🚀 IMPORTING LEGACY SOLD COUPON BOOKS INTO FIRESTORE`);
  console.log(`   Source file: ${inputFilePath}`);
  console.log(`======================================================\n`);

  if (!fs.existsSync(inputFilePath)) {
    console.error(`❌ Error: File not found at "${inputFilePath}"`);
    process.exit(1);
  }

  const content = fs.readFileSync(inputFilePath, 'utf8');
  const rows = parseCSV(content);

  if (rows.length === 0) {
    console.error(`❌ Error: No valid rows found in CSV file.`);
    process.exit(1);
  }

  console.log(`📋 Found ${rows.length} coupon books to import.\n`);

  const BATCH_SIZE = 200; // 200 books = 400 writes (well under Firestore's 500 limit)
  let totalImported = 0;

  for (let i = 0; i < rows.length; i += BATCH_SIZE) {
    const chunk = rows.slice(i, i + BATCH_SIZE);
    const writes = [];

    for (const book of chunk) {
      const match = /^([A-Z]+)/.exec(book.leafnumbers[0] || '');
      let seriesName = match ? match[1] : '';
      if (!seriesName && book.couponName) {
        const firstWord = book.couponName.split(/\s+/)[0].toUpperCase();
        if (firstWord !== 'COUPON' && /^[A-Z]+$/.test(firstWord)) {
          seriesName = firstWord;
        }
      }
      const bookId = seriesName ? `${seriesName}${book.bookNumber}` : `${book.bookNumber}`;
      const docId = `${book.couponId}_${bookId}`;
      const historyId = `${Date.now()}_${totalImported}`;

      const mainDocPath = `projects/${PROJECT_ID}/databases/(default)/documents/COUPONBOOKS/${docId}`;
      const historyDocPath = `${mainDocPath}/history/${historyId}`;

      // 1. COUPONBOOKS main document
      writes.push({
        update: {
          name: mainDocPath,
          fields: {
            bookId: { stringValue: bookId },
            bookNumber: { integerValue: book.bookNumber.toString() },
            seriesName: { stringValue: seriesName },
            couponId: { stringValue: book.couponId },
            couponName: { stringValue: book.couponName },
            leafnumbers: { arrayValue: { values: book.leafnumbers.map(l => ({ stringValue: l })) } },
            leafNumbers: { arrayValue: { values: book.leafnumbers.map(l => ({ stringValue: l })) } },
            firstLeafNumber: { stringValue: book.leafnumbers[0] || '' },
            lastLeafNumber: { stringValue: book.leafnumbers[book.leafnumbers.length - 1] || '' },
            totalLeafCount: { integerValue: book.leafnumbers.length.toString() },
            pendingCount: { integerValue: book.leafnumbers.length.toString() },
            useCount: { integerValue: '0' },
            useCompleted: { booleanValue: false },
            salesStatus: { booleanValue: true },
            status: { stringValue: 'SOLD' },
            currentHolderType: { stringValue: 'CUSTOMER' },
            currentHolderId: { stringValue: '' },
            currentHolderName: { stringValue: 'Legacy Bearer / Client Sold' },
            regionName: { stringValue: 'Al Barsha' },
            redeemedLeafs: { mapValue: { fields: {} } },
            isLegacyImport: { booleanValue: true }
          }
        }
      });

      // 2. History subcollection record
      writes.push({
        update: {
          name: historyDocPath,
          fields: {
            id: { stringValue: historyId },
            action: { stringValue: 'LEGACY_CLIENT_SOLD_IMPORT' },
            fromHolderType: { stringValue: 'CLIENT_HISTORICAL_RECORD' },
            toHolderType: { stringValue: 'CUSTOMER' },
            unredeemedLeafCount: { integerValue: book.leafnumbers.length.toString() }
          }
        }
      });
    }

    try {
      await sendFirestoreCommit(writes);
      totalImported += chunk.length;
      console.log(`   ✅ Imported books ${i + 1} to ${i + chunk.length} of ${rows.length}...`);
    } catch (err) {
      console.error(`   ❌ Failed to commit chunk:`, err.message);
    }
  }

  console.log(`\n🎉 DONE! Successfully imported ${totalImported} sold coupon books into COUPONBOOKS collection.\n`);
}

run().catch(err => {
  console.error("Fatal error:", err);
  process.exit(1);
});

