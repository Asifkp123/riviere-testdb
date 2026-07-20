import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

enum ClearanceType { stock, sale }

class MasterClearanceService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String _getCustomTimestamp() {
    DateTime now = DateTime.now();
    String formatted = DateFormat("MMMM d, yyyy 'at' h:mm:ss a").format(now);
    return "$formatted UTC+5:30";
  }

  Future<void> runClearance({
    required ClearanceType type,
    required bool isRouteMode,
    required String targetId,
    required String routeNumber,
    required String regionId,
    required DateTime selectedDate,
    Function(String status, double progress)? onProgress,
  }) async {
    WriteBatch batch = _db.batch();

    /// 🔹 START & END OF DAY (TIMESTAMP FIX)
    DateTime startOfDay = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
    );

    DateTime endOfDay = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      23,
      59,
      59,
    );

    try {
      onProgress?.call("Checking stock record...", 0.05);
      QuerySnapshot stockQuery = await _db
          .collection('STOCKS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE_ID", isEqualTo: targetId)
          .limit(1)
          .get();

      if (stockQuery.docs.isEmpty) throw "Stock record not found.";
      DocumentReference stockRef = stockQuery.docs.first.reference;

      if (type == ClearanceType.stock) {
        onProgress?.call("Clearing basic stock properties...", 0.15);
        batch.set(stockRef, {
          'EMPTY_FIVE_GALLON_BOTTLE_STOCK': 0,
          'FILLED_FIVE_GALLON_BOTTLE_STOCK': 0,
          'TOTAL_FILLED_STOCK': 0,
        }, SetOptions(merge: true));

        onProgress?.call("Fetching product stocks...", 0.3);
        QuerySnapshot prodSnap =
        await stockRef.collection('PRODUCTS').get();

        int prodCount = prodSnap.docs.length;
        int processed = 0;
        for (var doc in prodSnap.docs) {
          final data = doc.data() as Map<String, dynamic>;

          if (!data.containsKey('COUPON_ID')) {
            batch.set(doc.reference, {
              'TOTAL_STOCK': 0,
              'STOCK': 0,
              'MINIMUM_STOCK': 0,
            }, SetOptions(merge: true));
          }
          processed++;
          onProgress?.call(
            "Processing product $processed/$prodCount...",
            0.3 + 0.5 * (processed / (prodCount > 0 ? prodCount : 1)),
          );
        }
      } else {
        onProgress?.call("Fetching Bills...", 0.1);
        /// ---------------- BILLS ----------------
        Query billQ = _db
            .collection('BILLS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
            .where('ADDED_BY_DATE',
            isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

        billQ = isRouteMode
            ? billQ.where('ADDED_BY_DESIGNATION',
            whereIn: ['DRIVER', 'SALESMAN']).where('ROUTE_NUMBER', isEqualTo: routeNumber)
            : billQ.where('ADDED_BY_ID', isEqualTo: targetId);

        final billSnap = await billQ.get();

        onProgress?.call("Fetching Stock Transfers (To)...", 0.2);
        /// ------------- STOCK_TRANSFER MAIN (TO) -------------
        Query mainTo = _db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
            .where('ADDED_DATE',
            isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

        mainTo = isRouteMode
            ? mainTo.where('TRANSFER_TO_ROUTE_ID', isEqualTo: targetId)
            : mainTo.where('TRANSFER_TO_EXECUTIVE_ID',
            isEqualTo: targetId);

        final mainToSnap = await mainTo.get();

        onProgress?.call("Fetching Stock Transfers (By)...", 0.3);
        /// ------------- STOCK_TRANSFER MAIN (BY) -------------
        Query mainBy = _db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
            .where('ADDED_DATE',
            isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

        mainBy = isRouteMode
            ? mainBy.where('ADDED_BY_TYPE',
            isEqualTo: 'Driver', )
            .where('ROUTE_NUMBER', arrayContains: [routeNumber])
            : mainBy.where('ADDED_BY', isEqualTo: targetId);

        final mainBySnap = await mainBy.get();

        onProgress?.call("Fetching Sub Stock Transfers (By)...", 0.4);
        /// ----------- STOCK_TRANSFER SUB COLLECTION (BY) ----------
        Query subBy = stockRef
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
            .where('ADDED_BY_DATE',
            isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

        subBy = isRouteMode
            ? mainBy.where('ADDED_BY_TYPE',
          isEqualTo: 'Driver', )
            .where('ROUTE_NUMBER', arrayContains: [routeNumber])
            : mainBy.where('ADDED_BY', isEqualTo: targetId);

        final subBySnap = await subBy.get();

        onProgress?.call("Fetching Sub Stock Transfers (To)...", 0.5);
        /// ----------- STOCK_TRANSFER SUB COLLECTION (TO) ----------
        Query subTo = stockRef
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
            .where('ADDED_BY_DATE',
            isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

        subTo = isRouteMode
            ? subTo.where('TRANSFER_TO_ROUTE_ID', isEqualTo: targetId)
            : subTo.where('TRANSFER_TO_EXECUTIVE_ID',
            isEqualTo: targetId);

        final subToSnap = await subTo.get();

        onProgress?.call("Fetching Service Agreements...", 0.6);
        /// ---------------- SERVICE AGREEMENTS ----------------
        Query svcQ = _db
            .collection('SERVICE_AGREEMENTS')
            .where('REGION_ID', isEqualTo: regionId)
            .where('ADDED_BY_DATE',
            isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
            .where('ADDED_BY_DATE',
            isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));

        svcQ = isRouteMode
            ? svcQ.where('ROUTE_NUMBER', isEqualTo: routeNumber)
            : svcQ.where('ADDED_BY_ID', isEqualTo: targetId);

        final svcSnap = await svcQ.get();

        int totalDocs = billSnap.docs.length +
            mainToSnap.docs.length +
            mainBySnap.docs.length +
            subBySnap.docs.length +
            subToSnap.docs.length +
            svcSnap.docs.length;

        int totalDeleted = 0;

        void addToBatch(String label, QuerySnapshot snap) {
          for (var doc in snap.docs) {
            batch.delete(doc.reference);
            totalDeleted++;
            double progress = 0.6 + 0.3 * (totalDeleted / (totalDocs > 0 ? totalDocs : 1));
            onProgress?.call(
              "Preparing $label deletion ($totalDeleted/$totalDocs)...",
              progress,
            );
          }
        }

        addToBatch("Bills", billSnap);
        addToBatch("Main ST (To)", mainToSnap);
        addToBatch("Main ST (By)", mainBySnap);
        addToBatch("Sub ST (By)", subBySnap);
        addToBatch("Sub ST (To)", subToSnap);
        addToBatch("Service Agreements", svcSnap);
      }

      onProgress?.call("Committing database changes...", 0.95);
      await batch.commit();
      onProgress?.call("Clearance Completed Successfully!", 1.0);
    } catch (e) {
      print("Clearance Failed: $e");
      throw "Clearance Failed: $e";
    }
  }
}
