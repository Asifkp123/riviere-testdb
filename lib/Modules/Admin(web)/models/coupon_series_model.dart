import 'package:cloud_firestore/cloud_firestore.dart';

class CouponSeriesModel {
  final String seriesId;
  final String name;
  final bool active;
  final bool withProduct;
  final int leafCount;
  final String createdById;
  final String createdByName;
  final DateTime? createdAt;

  CouponSeriesModel({
    required this.seriesId,
    required this.name,
    this.active = true,
    this.withProduct = false,
    this.leafCount = 11,
    this.createdById = '',
    this.createdByName = '',
    this.createdAt,
  });

  factory CouponSeriesModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    DateTime? parsedDate;
    final rawDate = data['createdAt'] ?? data['CREATED_AT'];
    if (rawDate is Timestamp) {
      parsedDate = rawDate.toDate();
    } else if (rawDate is String) {
      parsedDate = DateTime.tryParse(rawDate);
    }

    return CouponSeriesModel(
      seriesId: doc.id,
      name: (data['name'] ?? data['NAME'] ?? doc.id).toString(),
      active: (data['active'] ?? data['ACTIVE'] ?? true) == true,
      withProduct: (data['withproduct'] ?? data['withProduct'] ?? data['WITH_PRODUCT'] ?? false) == true,
      leafCount: (data['leafCount'] ?? data['leaf_count'] ?? data['LEAF_COUNT'] ?? 11) is int
          ? (data['leafCount'] ?? data['leaf_count'] ?? data['LEAF_COUNT'] ?? 11)
          : int.tryParse((data['leafCount'] ?? data['leaf_count'] ?? data['LEAF_COUNT'] ?? '11').toString()) ?? 11,
      createdById: (data['createdById'] ?? data['CREATED_BY_ID'] ?? '').toString(),
      createdByName: (data['createdByName'] ?? data['CREATED_BY_NAME'] ?? '').toString(),
      createdAt: parsedDate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name.toUpperCase().trim(),
      'active': active,
      'withproduct': withProduct,
      'leafCount': leafCount,
      'createdById': createdById,
      'createdByName': createdByName,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }
}
