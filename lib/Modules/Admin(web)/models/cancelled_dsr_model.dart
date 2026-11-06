import 'package:cloud_firestore/cloud_firestore.dart';

class CancelledDsrReportModel {
  int? serialNo;

  final DateTime cancelledDate;
  final String region;
  final String route;
  final String customerCode;
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String location;
  final String buildingName;
  final String buildingNumber;
  final String room;
  final List<dynamic> serviceDay;
  final String cancelledType;
  final String cancelledReason;
  final String cancelledStaff;
  final String cancelledStaffType;
  final String followUpStaff;
  final String followUpRemark;

  CancelledDsrReportModel({
    required this.cancelledDate,
    required this.region,
    required this.route,
    required this.customerCode,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.location,
    required this.buildingName,
    required this.buildingNumber,
    required this.room,
    required this.serviceDay,
    required this.cancelledType,
    required this.cancelledReason,
    required this.cancelledStaff,
    this.cancelledStaffType = '-',
    required this.followUpStaff,
    required this.followUpRemark,
    this.serialNo,
  });

  factory CancelledDsrReportModel.fromMap(Map<String, dynamic> map) {
    final idStr = _str(map['CUSTOMER_ID']);
    final rawCode = _str(map['CUSTOMER_CODE']);
    final effectiveCode = (rawCode == '-' || rawCode.trim().isEmpty) ? idStr : rawCode;

    final rawCancelledType = _str(map['CANCELLED_TYPE'] ?? map['CANCELLATION_TYPE'] ?? map['cancelledType']);
    String effectiveCancelledType = rawCancelledType;
    if (effectiveCancelledType == '-' || effectiveCancelledType.trim().isEmpty) {
      final reasonLower = _str(map['CANCELLED_REASON']).toLowerCase();
      const unavailableReasons = [
        'call is not answered', 'switch off', 'door closed',
        'gated community', 'building with no access', 'shift location',
        'not available', 'wrong number', 'bottle loss'
      ];
      if (unavailableReasons.any((r) => reasonLower.contains(r))) {
        effectiveCancelledType = 'Customer Unavailable';
      } else if (reasonLower.isNotEmpty && reasonLower != '-') {
        effectiveCancelledType = 'Customer Cancelled';
      }
    }

    return CancelledDsrReportModel(
      cancelledDate: _date(map['CANCELLED_DATE']),
      region: _str(map['REGION']),
      route: _str(map['ROUTE']),
      customerCode: effectiveCode,
      customerId: idStr,
      customerName: _str(map['CUSTOMER_NAME']),
      customerPhone: _str(map['CUSTOMER_PHONE']),
      location: _str(map['LOCATION']),
      buildingName: _str(map['BUILDING_NAME']),
      buildingNumber: _str(map['BUILDING_NUMBER']),
      room: _str(map['ROOM']),
      serviceDay: _parseList(map['SERVICE_DAY']),
      cancelledType: effectiveCancelledType,
      cancelledReason: _str(map['CANCELLED_REASON']),
      cancelledStaff: _str(map['CANCELLED_STAFF']),
      cancelledStaffType: _str(map['CANCELLED_STAFF_TYPE'] ?? map['CANCELLED_STAFF_ROLE'] ?? map['staffType'] ?? map['staffRole']),
      followUpStaff: _str(map['FOLLOWUP_STAFF']),
      followUpRemark: _str(map['FOLLOWUP_REMARK']),
    );
  }

  static String _str(dynamic v) => v?.toString() ?? '-';

  static List<dynamic> _parseList(dynamic v) {
    if (v == null) return [];
    if (v is List) return v;
    if (v is String) {
      if (v.isEmpty) return [];
      return v.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    }
    return [v.toString()];
  }

  static DateTime _date(dynamic v) {
    if (v is Timestamp) return v.toDate().toLocal();
    if (v is int) return DateTime.fromMillisecondsSinceEpoch(v).toLocal();
    if (v is Map) {
      final sec = v['_seconds'];
      if (sec is int) {
        final nano = v['_nanoseconds'] is int ? v['_nanoseconds'] as int : 0;
        return DateTime.fromMillisecondsSinceEpoch(sec * 1000 + (nano ~/ 1000000)).toLocal();
      }
    }
    if (v is String) {
      final parsed = DateTime.tryParse(v);
      if (parsed != null) return parsed.toLocal();
    }
    return DateTime.now();
  }
}
