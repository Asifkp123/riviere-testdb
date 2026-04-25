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
      QuerySnapshot stockQuery = await _db
          .collection('STOCKS')
          .where("REGION_ID", isEqualTo: regionId)
          .where("TYPE_ID", isEqualTo: targetId)
          .limit(1)
          .get();

      if (stockQuery.docs.isEmpty) throw "Stock record not found.";
      DocumentReference stockRef = stockQuery.docs.first.reference;

      if (type == ClearanceType.stock) {
        batch.set(stockRef, {
          'EMPTY_FIVE_GALLON_BOTTLE_STOCK': 0,
          'FILLED_FIVE_GALLON_BOTTLE_STOCK': 0,
          'TOTAL_FILLED_STOCK': 0,
        }, SetOptions(merge: true));

        QuerySnapshot prodSnap =
        await stockRef.collection('PRODUCTS').get();

        for (var doc in prodSnap.docs) {
          final data = doc.data() as Map<String, dynamic>;

          if (!data.containsKey('COUPON_ID')) {
            batch.set(doc.reference, {
              'TOTAL_STOCK': 0,
              'STOCK': 0,
              'MINIMUM_STOCK': 0,
            }, SetOptions(merge: true));
          }
        }
      } else {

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

        await _addDeleteToBatch(billQ, batch, "BILLS");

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

        await _addDeleteToBatch(mainTo, batch, "Main ST (To)");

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

        await _addDeleteToBatch(mainBy, batch, "Main ST (By)");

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

        await _addDeleteToBatch(subBy, batch, "Sub ST (By)");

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

        await _addDeleteToBatch(subTo, batch, "Sub ST (To)");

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

        await _addDeleteToBatch(svcQ, batch, "SERVICE_AGREEMENTS");
      }

      await batch.commit();
    } catch (e) {
     print("Clearance Failed: $e");
      throw "Clearance Failed: $e";
    }
  }

  Future<void> _addDeleteToBatch(
      Query query, WriteBatch batch, String label) async {

    final snap = await query.get();

    print("[$label] Found ${snap.docs.length} docs");

    for (var doc in snap.docs) {
      batch.delete(doc.reference);
    }
  }
}
