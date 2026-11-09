import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class InvalidCouponLogModel {
  int? slNo;
  final String id;
  final String scannedBarcode;
  final String serialNumber;
  final int bookNumber;
  final String bookId;
  final String couponId;
  final String couponName;
  final String series;
  final String reason;
  final String whoScanned;
  final String staffId;
  final String staffName;
  final String staffRole;
  final String route;
  final String region;
  final String regionId;
  final String customerId;
  final String customerName;
  final String fromWhere;
  final DateTime? createdAt;
  final String dateFormatted;
  final String date;

  InvalidCouponLogModel({
    this.slNo,
    required this.id,
    required this.scannedBarcode,
    required this.serialNumber,
    required this.bookNumber,
    required this.bookId,
    required this.couponId,
    required this.couponName,
    required this.series,
    required this.reason,
    required this.whoScanned,
    required this.staffId,
    required this.staffName,
    required this.staffRole,
    required this.route,
    required this.region,
    required this.regionId,
    required this.customerId,
    required this.customerName,
    required this.fromWhere,
    this.createdAt,
    required this.dateFormatted,
    required this.date,
  });

  factory InvalidCouponLogModel.fromMap(Map<String, dynamic> map, {String? docId}) {
    DateTime? parseDate(dynamic val) {
      if (val == null) return null;
      if (val is Timestamp) return val.toDate();
      if (val is DateTime) return val;
      if (val is Map && val['value'] != null) {
        final d = DateTime.tryParse(val['value'].toString());
        if (d != null) return d;
      }
      if (val is num) {
        final ms = val < 10000000000 ? val * 1000 : val;
        return DateTime.fromMillisecondsSinceEpoch(ms.toInt(), isUtc: true);
      }
      if (val is String) {
        final d = DateTime.tryParse(val);
        if (d != null) return d;
      }
      return null;
    }

    final id = docId ?? (map['id'] ?? '').toString();
    final created = parseDate(map['createdAt']) ?? parseDate(map['dateMillis']) ?? parseDate(map['timestamp']);
    
    // Always convert to UAE Time (UTC+4) without seconds in 12-hour format: dd-MM-yyyy hh:mm a
    DateTime? uaeTime;
    if (created != null) {
      uaeTime = created.toUtc().add(const Duration(hours: 4));
    }

    String formattedStr = '';
    if (uaeTime != null) {
      formattedStr = DateFormat('dd-MM-yyyy hh:mm a').format(uaeTime);
    } else if ((map['dateFormatted'] ?? '').toString().isNotEmpty) {
      final str = (map['dateFormatted'] ?? '').toString();
      final parsed = DateTime.tryParse(str);
      if (parsed != null) {
        formattedStr = DateFormat('dd-MM-yyyy hh:mm a').format(parsed.toUtc().add(const Duration(hours: 4)));
      } else {
        formattedStr = (str.length >= 19 && str[16] == ':') ? str.substring(0, 16) : str;
      }
    } else {
      formattedStr = (map['date'] ?? '').toString();
    }

    final dateStr = uaeTime != null
        ? "${uaeTime.year}-${uaeTime.month.toString().padLeft(2, '0')}-${uaeTime.day.toString().padLeft(2, '0')}"
        : (map['date'] ?? '').toString();

    return InvalidCouponLogModel(
      id: id,
      scannedBarcode: (map['scannedBarcode'] ?? '').toString(),
      serialNumber: (map['serialNumber'] ?? '').toString(),
      bookNumber: (map['bookNumber'] as num?)?.toInt() ?? 0,
      bookId: (map['bookId'] ?? '').toString(),
      couponId: (map['couponId'] ?? '').toString(),
      couponName: (map['couponName'] ?? '').toString(),
      series: (map['series'] ?? '').toString(),
      reason: (map['reason'] ?? 'Invalid coupon').toString(),
      whoScanned: (map['whoScanned'] ?? map['staffName'] ?? map['staffId'] ?? '').toString(),
      staffId: (map['staffId'] ?? '').toString(),
      staffName: (map['staffName'] ?? '').toString(),
      staffRole: ((map['staffRole'] ?? map['fromWhere'] ?? '').toString().toUpperCase() == 'SALES')
          ? 'SALESMAN'
          : (map['staffRole'] ?? map['fromWhere'] ?? '').toString(),
      route: (map['route'] ?? map['routeNumber'] ?? '').toString(),
      region: (map['region'] ?? '').toString(),
      regionId: (map['regionId'] ?? '').toString(),
      customerId: (map['customerId'] ?? '').toString(),
      customerName: (map['customerName'] ?? '').toString(),
      fromWhere: (map['fromWhere'] ?? '').toString(),
      createdAt: created,
      dateFormatted: formattedStr,
      date: dateStr,
    );
  }

  factory InvalidCouponLogModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return InvalidCouponLogModel.fromMap(data, docId: doc.id);
  }
}

