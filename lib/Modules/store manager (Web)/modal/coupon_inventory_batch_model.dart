import 'package:cloud_firestore/cloud_firestore.dart';

class CouponInventoryBatchModel {
  final String batchId;
  final String seriesName;
  final String couponId;
  final String couponName;
  final int startBook;
  final int endBook;
  final int totalBooks;
  final int availableStartBook;
  final int leafCount;
  final String firstLeafNumber;
  final String lastLeafNumber;
  final String regionId;
  final String regionName;
  final String addedById;
  final String addedByName;
  final DateTime? createdAt;
  final String status; // 'ACTIVE', 'EXHAUSTED'

  CouponInventoryBatchModel({
    required this.batchId,
    required this.seriesName,
    required this.couponId,
    required this.couponName,
    required this.startBook,
    required this.endBook,
    required this.totalBooks,
    required this.availableStartBook,
    required this.leafCount,
    required this.firstLeafNumber,
    required this.lastLeafNumber,
    required this.regionId,
    required this.regionName,
    required this.addedById,
    required this.addedByName,
    this.createdAt,
    this.status = 'ACTIVE',
  });

  factory CouponInventoryBatchModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    DateTime? parsedDate;
    final rawDate = data['createdAt'] ?? data['CREATED_AT'] ?? data['ADDED_DATE'];
    if (rawDate is Timestamp) {
      parsedDate = rawDate.toDate();
    } else if (rawDate is String) {
      parsedDate = DateTime.tryParse(rawDate);
    }

    return CouponInventoryBatchModel(
      batchId: doc.id,
      seriesName: (data['seriesName'] ?? data['SERIES_NAME'] ?? '').toString(),
      couponId: (data['couponId'] ?? data['COUPON_ID'] ?? '').toString(),
      couponName: (data['couponName'] ?? data['COUPON_NAME'] ?? '').toString(),
      startBook: (data['startBook'] ?? data['START_BOOK'] ?? 0) is int
          ? (data['startBook'] ?? data['START_BOOK'] ?? 0)
          : int.tryParse((data['startBook'] ?? data['START_BOOK'] ?? '0').toString()) ?? 0,
      endBook: (data['endBook'] ?? data['END_BOOK'] ?? 0) is int
          ? (data['endBook'] ?? data['END_BOOK'] ?? 0)
          : int.tryParse((data['endBook'] ?? data['END_BOOK'] ?? '0').toString()) ?? 0,
      totalBooks: (data['totalBooks'] ?? data['TOTAL_BOOKS'] ?? 0) is int
          ? (data['totalBooks'] ?? data['TOTAL_BOOKS'] ?? 0)
          : int.tryParse((data['totalBooks'] ?? data['TOTAL_BOOKS'] ?? '0').toString()) ?? 0,
      availableStartBook: (data['availableStartBook'] ?? data['AVAILABLE_START_BOOK'] ?? 0) is int
          ? (data['availableStartBook'] ?? data['AVAILABLE_START_BOOK'] ?? 0)
          : int.tryParse((data['availableStartBook'] ?? data['AVAILABLE_START_BOOK'] ?? '0').toString()) ?? 0,
      leafCount: (data['leafCount'] ?? data['LEAF_COUNT'] ?? 11) is int
          ? (data['leafCount'] ?? data['LEAF_COUNT'] ?? 11)
          : int.tryParse((data['leafCount'] ?? data['LEAF_COUNT'] ?? '11').toString()) ?? 11,
      firstLeafNumber: (data['firstLeafNumber'] ?? data['FIRST_LEAF_NUMBER'] ?? '').toString(),
      lastLeafNumber: (data['lastLeafNumber'] ?? data['LAST_LEAF_NUMBER'] ?? '').toString(),
      regionId: (data['regionId'] ?? data['REGION_ID'] ?? '').toString(),
      regionName: (data['regionName'] ?? data['REGION_NAME'] ?? '').toString(),
      addedById: (data['addedById'] ?? data['ADDED_BY_ID'] ?? '').toString(),
      addedByName: (data['addedByName'] ?? data['ADDED_BY_NAME'] ?? '').toString(),
      createdAt: parsedDate,
      status: (data['status'] ?? data['STATUS'] ?? 'ACTIVE').toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'batchId': batchId,
      'seriesName': seriesName.toUpperCase().trim(),
      'couponId': couponId,
      'couponName': couponName,
      'startBook': startBook,
      'endBook': endBook,
      'totalBooks': totalBooks,
      'availableStartBook': availableStartBook,
      'leafCount': leafCount,
      'firstLeafNumber': firstLeafNumber,
      'lastLeafNumber': lastLeafNumber,
      'regionId': regionId,
      'regionName': regionName,
      'addedById': addedById,
      'addedByName': addedByName,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
      'status': status,
    };
  }
}
