import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class RaiseTicketModelAdmin {
  int serialNo;
  String ticketId;
  String orderNumber;
  String customerId;
  String customerCode;
  String customerName;
  String customerPhone;
  String customerPhoneNumbers;
  String customerWhatsapp;
  String customerEmail;
  String customerCategory;
  String customerStatus;
  String dndStatus;
  int dsr;
  double customerPrice;
  dynamic deliveryDay;
  String customerMessage;
  String remarks;

  // Location / Address Details
  String region;
  String regionId;
  String route;
  String assignedRoute;
  String buildingName;
  String buildingNumber;
  String floor;
  String roomNumber;
  String customerLocation;
  String customerStreet;
  String customerMainRoad;
  String landMark;

  // Complaint / Ticket Details
  String mainIssue;
  String subIssue;
  String subDetailIssue;
  String complaintBrief;
  int replacementBottleCount;
  String complaintImageUrl;
  Uint8List? complaintImageBytes;
  String selectedChannel;
  bool urgentOrder;

  // Added By / Creator Details
  String fromWhere;
  String addedAdminType;
  String addedBy;
  String orderByName;
  String orderByDesignation;
  String orderById;
  String orderByPhone;
  DateTime dateTime; // Created date & time

  // Assignment Details
  String assignedTo;
  List<String> assignedStaffName;
  List<String> assignedStaffId;
  List<String> assignedExecutiveStaffName;
  List<String> assignedExecutiveStaffId;

  // Delivery / Resolution & Acknowledgment Status Details
  String ticketStatus;
  DateTime? deliveryDate;
  String deliveryTime;
  String acknowledgmentStatus;
  String acknowledgedBy;
  String acknowledgedAt;
  String acknowledgedStaffName;
  String rejectedBy;
  String rejectedAt;
  String rejectedStaffName;
  String rejectionRemark;
  String completedBy;
  String completedByName;
  String completedByDesignation;
  DateTime? completedByDate;
  String completionRemark;

  // Cancelled Status Details
  String cancelReason;
  String cancelType;
  String cancelledByName;
  String cancelledByDesignation;
  DateTime? cancelledDate;

  // Rescheduled Status Details
  String rescheduledRemark;
  DateTime? rescheduledDate;
  String rescheduledByName;
  String rescheduledByDesignation;
  DateTime? rescheduledActionDate;

  RaiseTicketModelAdmin(
    this.serialNo,
    this.ticketId,
    this.orderNumber,
    this.customerId,
    this.customerCode,
    this.customerName,
    this.customerPhone,
    this.ticketStatus,
    this.region,
    this.regionId,
    this.route,
    this.assignedRoute,
    this.buildingName,
    this.buildingNumber,
    this.floor,
    this.roomNumber,
    this.mainIssue,
    this.subIssue,
    this.complaintBrief,
    this.dateTime, {
    this.customerPhoneNumbers = '',
    this.customerWhatsapp = '',
    this.customerEmail = '',
    this.customerCategory = '',
    this.customerStatus = '',
    this.dndStatus = '',
    this.dsr = 0,
    this.customerPrice = 0.0,
    this.deliveryDay = const [],
    this.customerMessage = '',
    this.remarks = '',
    this.customerLocation = '',
    this.customerStreet = '',
    this.customerMainRoad = '',
    this.landMark = '',
    this.subDetailIssue = '',
    this.replacementBottleCount = 0,
    this.complaintImageUrl = '',
    this.complaintImageBytes,
    this.selectedChannel = '',
    this.urgentOrder = false,
    this.fromWhere = '',
    this.addedAdminType = '',
    this.addedBy = '',
    this.orderByName = '',
    this.orderByDesignation = '',
    this.orderById = '',
    this.orderByPhone = '',
    this.assignedTo = '',
    this.assignedStaffName = const [],
    this.assignedStaffId = const [],
    this.assignedExecutiveStaffName = const [],
    this.assignedExecutiveStaffId = const [],
    this.deliveryDate,
    this.deliveryTime = '',
    this.acknowledgmentStatus = '',
    this.acknowledgedBy = '',
    this.acknowledgedAt = '',
    this.acknowledgedStaffName = '',
    this.rejectedBy = '',
    this.rejectedAt = '',
    this.rejectedStaffName = '',
    this.rejectionRemark = '',
    this.completedBy = '',
    this.completedByName = '',
    this.completedByDesignation = '',
    this.completedByDate,
    this.completionRemark = '',
    this.cancelReason = '',
    this.cancelType = '',
    this.cancelledByName = '',
    this.cancelledByDesignation = '',
    this.cancelledDate,
    this.rescheduledRemark = '',
    this.rescheduledDate,
    this.rescheduledByName = '',
    this.rescheduledByDesignation = '',
    this.rescheduledActionDate,
  });

  /// Creator Source Identification across all channels
  String get creatorSource {
    final from = fromWhere.trim().toUpperCase();
    final adminType = addedAdminType.trim().toUpperCase();
    final desig = orderByDesignation.trim().toUpperCase();
    final name = orderByName.trim().toUpperCase();

    if (from == 'CUSTOMER' ||
        from == 'CUSTOMER_APP' ||
        from == 'APP' ||
        adminType == 'CUSTOMER' ||
        adminType == 'APP' ||
        name == 'CUSTOMER') {
      return 'Customer App';
    }
    if (from == 'CUSTOMER_CARE' ||
        adminType == 'CUSTOMER CARE' ||
        desig == 'CUSTOMER CARE') {
      return 'Customer Care';
    }
    if (from == 'SALESMAN' || desig == 'SALESMAN' || desig == 'SALES MAN') {
      return 'Salesman';
    }
    if (from == 'DRIVER' || desig == 'DRIVER') {
      return 'Driver';
    }
    if (from == 'SALES EXECUTIVE' ||
        from == 'SALES_EXECUTIVE' ||
        desig == 'SALES EXECUTIVE') {
      return 'Sales Executive';
    }
    if (orderByDesignation.isNotEmpty && orderByDesignation != '-') {
      return orderByDesignation;
    }
    if (addedAdminType.isNotEmpty && addedAdminType != '-') {
      return addedAdminType;
    }
    if (fromWhere.isNotEmpty && fromWhere != '-') {
      return fromWhere;
    }
    return 'Customer Care';
  }

  String get creatorDisplay {
    final source = creatorSource;
    final name = orderByName.isNotEmpty ? orderByName : addedBy;
    if (name.isNotEmpty &&
        name != '-' &&
        name.toLowerCase() != source.toLowerCase()) {
      return '$source ($name)';
    }
    return source;
  }

  /// Returns Customer Code if available, otherwise falls back to Customer ID
  String get displayCustomerCodeOrId {
    final code = customerCode.trim();
    if (code.isNotEmpty && code != '-' && code.toLowerCase() != 'null') {
      return code;
    }
    final id = customerId.trim();
    if (id.isNotEmpty && id != '-' && id.toLowerCase() != 'null') {
      return id;
    }
    return '-';
  }

  /// Label for the displayed code/ID
  String get customerCodeOrIdLabel => 'Customer ID';

  /// Formatted delivery time with AM/PM
  String get formattedDeliveryTime => formatTimeString(deliveryTime);

  /// Helper to format any time string into 12-hour AM/PM format
  static String formatTimeString(String timeStr) {
    if (timeStr.isEmpty || timeStr == '-') return '-';
    final trimmed = timeStr.trim();
    if (trimmed.toUpperCase().contains('AM') || trimmed.toUpperCase().contains('PM')) {
      return trimmed;
    }
    for (final fmt in ['HH:mm:ss', 'HH:mm', 'H:mm']) {
      try {
        final parsed = DateFormat(fmt).parse(trimmed);
        return DateFormat('hh:mm a').format(parsed);
      } catch (_) {}
    }
    return trimmed;
  }

  /// ✅ Factory from Firestore Map / Document Snapshot
  factory RaiseTicketModelAdmin.fromMap(Map<String, dynamic> map,
      {int serialNo = 0, String? docId}) {
    try {
      final DateTime createdAt = _parseDate(map['CREATED_AT'] ??
          map['ADDED_DATE'] ??
          map['DATE'] ??
          map['ADDED_BY_DATE']);
      final double customerPrice =
          _parseDouble(map['CUSTOMER_PRICE'] ?? map['PRICE']);
      final int dsr =
          _parseInt(map['DSR_BOTTLES'] ?? map['DSR_BOTTLE'] ?? map['DSR']);
      final int bottleCount = _parseInt(map['REPLACEMENT_BOTTLE_COUNT'] ??
          map['BOTTLE_QUANTITY'] ??
          map['REQUIRED_BOTTLES']);

      // Parse Image
      Uint8List? imgBytes;
      final rawImg = map['image'] ??
          map['photo'] ??
          map['TRANSACTION_IMAGE'] ??
          map['DOCUMENT_IMAGE'];
      if (rawImg != null) {
        try {
          if (rawImg is Blob) {
            imgBytes = rawImg.bytes;
          } else if (rawImg is Uint8List) {
            imgBytes = rawImg;
          } else if (rawImg is List) {
            imgBytes = Uint8List.fromList(List<int>.from(rawImg));
          }
        } catch (e) {
          debugPrint('Error parsing image in RaiseTicketModelAdmin: $e');
        }
      }

      // Parse assigned staff names
      List<String> assignedNames = [];
      if (map['ASSIGNED_STAFF_NAME'] is List) {
        assignedNames = (map['ASSIGNED_STAFF_NAME'] as List)
            .map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (map['ASSIGNED_STAFF_NAME'] != null) {
        assignedNames = [map['ASSIGNED_STAFF_NAME'].toString()];
      } else if (map['STAFF_NAME'] != null) {
        assignedNames = [map['STAFF_NAME'].toString()];
      }

      // Parse assigned staff IDs
      List<String> assignedIds = [];
      if (map['ASSIGNED_STAFF_ID'] is List) {
        assignedIds = (map['ASSIGNED_STAFF_ID'] as List)
            .map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (map['ASSIGNED_STAFF_ID'] != null) {
        assignedIds = [map['ASSIGNED_STAFF_ID'].toString()];
      }

      // Parse assigned executive staff names
      List<String> assignedExecNames = [];
      if (map['ASSIGNED_EXECUTIVE_STAFF_NAME'] is List) {
        assignedExecNames = (map['ASSIGNED_EXECUTIVE_STAFF_NAME'] as List)
            .map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (map['ASSIGNED_EXECUTIVE_STAFF_NAME'] != null) {
        assignedExecNames = [map['ASSIGNED_EXECUTIVE_STAFF_NAME'].toString()];
      } else if (map['ASSIGNED_EXECUTIVE_NAME'] != null) {
        assignedExecNames = [map['ASSIGNED_EXECUTIVE_NAME'].toString()];
      } else if (map['ASSIGNED_EXECUTIVE_STAFF'] is List) {
        assignedExecNames = (map['ASSIGNED_EXECUTIVE_STAFF'] as List)
            .map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList();
      }

      // Parse assigned executive staff IDs
      List<String> assignedExecIds = [];
      if (map['ASSIGNED_EXECUTIVE_STAFF_ID'] is List) {
        assignedExecIds = (map['ASSIGNED_EXECUTIVE_STAFF_ID'] as List)
            .map((e) => e.toString())
            .where((e) => e.isNotEmpty)
            .toList();
      } else if (map['ASSIGNED_EXECUTIVE_STAFF_ID'] != null) {
        assignedExecIds = [map['ASSIGNED_EXECUTIVE_STAFF_ID'].toString()];
      }

      // Ticket status normalization
      String rawStatus = (map['COMPLAINT_STATUS'] ??
              map['CALL_TYPE_STATUS'] ??
              map['STATUS'] ??
              map['CALLED_STATUS'] ??
              map['PHONE_ORDER_STATUS'] ??
              'PENDING')
          .toString()
          .trim();
      if (rawStatus.isEmpty) rawStatus = 'PENDING';

      // Ticket ID normalization
      String idVal = (map['TICKET_ID'] ??
              map['DOC_ID'] ??
              map['ID'] ??
              map['CUSTOMER_CARE_ID'] ??
              map['CUSTOMER_LOGS_ID'] ??
              docId ??
              '')
          .toString()
          .trim();

      String orderNum = (map['ORDER_NUMBER'] ??
              map['TICKET_ID'] ??
              map['COMPLAINT_ID'] ??
              idVal)
          .toString()
          .trim();

      return RaiseTicketModelAdmin(
        serialNo,
        idVal,
        orderNum,
        (map['CUSTOMER_ID'] ?? '').toString(),
        (map['CUSTOMER_CODE'] ??
                map['CUSTOMER_NUMBER'] ??
                map['CUST_CODE'] ??
                '')
            .toString(),
        (map['CUSTOMER_NAME'] ?? '').toString(),
        (map['CUSTOMER_PHONE'] ?? map['PHONE'] ?? '').toString(),
        rawStatus,
        (map['REGION'] ?? '').toString(),
        (map['REGION_ID'] ?? '').toString(),
        (map['ROUTE_NUMBER'] ?? map['ROUTE'] ?? '').toString(),
        (map['ASSIGNED_ROUTE'] ??
                map['ROUTE_NUMBER'] ??
                map['ROUTE'] ??
                '')
            .toString(),
        (map['BUILDING_NAME'] ?? '').toString(),
        (map['BUILDING_NUMBER'] ?? '').toString(),
        (map['FLOOR'] ?? map['CUSTOMER_FLOOR_NO'] ?? '').toString(),
        (map['ROOM_NUMBER'] ?? map['CUSTOMER_ROOM_NO'] ?? '').toString(),
        (map['MAIN_ISSUE'] ??
                map['COMPLAINT_TYPES'] ??
                map['ISSUE'] ??
                '')
            .toString(),
        (map['SUB_ISSUE'] ?? '').toString(),
        (map['COMPLAINT_BRIEF'] ??
                map['COMPLAINT_DETAILS'] ??
                map['REMARKS'] ??
                '')
            .toString(),
        createdAt,
        customerPhoneNumbers: (map['CUSTOMER_PHONE_NUMBERS'] ??
                map['PHONE_NUMBERS'] ??
                '')
            .toString(),
        customerWhatsapp: (map['WHATSAPP_NUMBER'] ??
                map['CUSTOMER_WHATSAP'] ??
                map['WHATSAPP'] ??
                '')
            .toString(),
        customerEmail: (map['EMAIL_ID'] ?? map['EMAIL'] ?? '').toString(),
        customerCategory: (map['CUSTOMER_CATEGORY'] ??
                map['CUSTOMER_TYPE'] ??
                '')
            .toString(),
        customerStatus: (map['CUSTOMER_STATUS'] ?? '').toString(),
        dndStatus: (map['DND_STATUS'] ?? '').toString(),
        dsr: dsr,
        customerPrice: customerPrice,
        deliveryDay: map['DELIVERY_DAY'] ?? map['SERVICE_DAY'] ?? [],
        customerMessage: (map['CUSTOMER_MESSAGE'] ??
                map['REMARKS'] ??
                map['remark'] ??
                '')
            .toString(),
        remarks: (map['REMARKS'] ?? '').toString(),
        customerLocation: (map['LOCATION'] ??
                map['CUSTOMER_LOCATION'] ??
                '')
            .toString(),
        customerStreet: (map['STREET_NAME'] ?? '').toString(),
        customerMainRoad: (map['MAIN_ROAD'] ?? '').toString(),
        landMark: (map['LAND_MARK'] ?? '').toString(),
        subDetailIssue: (map['SUB_DETAILS_ISSUE'] ??
                map['SUB_DETAIL_ISSUE'] ??
                '')
            .toString(),
        replacementBottleCount: bottleCount,
        complaintImageUrl: (map['COMPLAINT_IMAGE'] ??
                map['DOCUMENT_IMAGE'] ??
                '')
            .toString(),
        complaintImageBytes: imgBytes,
        selectedChannel: (map['SELECTED_CHANNEL'] ?? '').toString(),
        urgentOrder: map['URGENT_ORDER'] == 'Yes' ||
            map['URGENT_ORDER'] == true ||
            map['IS_URGENT'] == true,
        fromWhere: (map['FROM_WHERE'] ?? '').toString(),
        addedAdminType: (map['ADDED_ADMIN_TYPE'] ??
                map['ROLE'] ??
                '')
            .toString(),
        addedBy: (map['ADDED_BY_NAME'] ?? map['ADDED_BY'] ?? '').toString(),
        orderByName: (map['ORDER_BY_NAME'] ??
                map['ADDED_BY_NAME'] ??
                map['AGENT_NAME'] ??
                map['FORWARDED_BY_NAME'] ??
                '')
            .toString(),
        orderByDesignation: (map['ORDER_BY_DESIGNATION'] ??
                map['ADDED_ADMIN_TYPE'] ??
                map['ROLE'] ??
                '')
            .toString(),
        orderById: (map['ORDER_BY_ID'] ??
                map['FORWARDED_BY_ID'] ??
                map['ADDED_BY_ID'] ??
                '')
            .toString(),
        orderByPhone: (map['ORDER_BY_PHONE'] ?? '').toString(),
        assignedTo: (map['ASSIGNED_TO'] ?? '').toString(),
        assignedStaffName: assignedNames,
        assignedStaffId: assignedIds,
        assignedExecutiveStaffName: assignedExecNames,
        assignedExecutiveStaffId: assignedExecIds,
        deliveryDate: _parseNullableDate(map['EFFECTIVE_DATE'] ??
            map['DELIVERY_DATE'] ??
            map['PHONE_ORDER_DELIVERY_DATE']),
        deliveryTime: (map['DELIVERY_TIME'] ?? map['TIME'] ?? '').toString(),
        acknowledgmentStatus:
            (map['ACKNOWLEDGMENT_STATUS'] ?? '').toString(),
        acknowledgedBy: (map['ACKNOWLEDGED_BY'] ?? '').toString(),
        acknowledgedAt: _parseString(map['ACKNOWLEDGED_AT']),
        acknowledgedStaffName:
            (map['ACKNOWLEDGED_STAFF_NAME'] ?? '').toString(),
        rejectedBy: (map['REJECTED_BY'] ?? '').toString(),
        rejectedAt: _parseString(map['REJECTED_AT']),
        rejectedStaffName: (map['REJECTED_STAFF_NAME'] ?? '').toString(),
        rejectionRemark: (map['REJECTION_REMARK'] ?? '').toString(),
        completedBy: (map['COMPLETED_BY'] ?? '').toString(),
        completedByName: (map['COMPLETED_BY_NAME'] ??
                map['COMPLETED_BY'] ??
                '')
            .toString(),
        completedByDesignation:
            (map['COMPLETED_BY_DESIGNATION'] ?? '').toString(),
        completedByDate: _parseNullableDate(map['COMPLETED_BY_DATE'] ??
            map['COMPLETED_TIME']),
        completionRemark: (map['CUSTOMER_CARE_COMPLETION_REMARK'] ??
                map['COMPLETION_REMARK'] ??
                '')
            .toString(),
        cancelReason: (map['CANCEL_REASON'] ??
                map['CANCELLATION_REASON'] ??
                map['REASON'] ??
                '')
            .toString(),
        cancelType: (map['CANCELLATION_TYPE'] ?? '').toString(),
        cancelledByName: (map['CANCELLED_BY_NAME'] ??
                map['CANCELLED_BY'] ??
                '')
            .toString(),
        cancelledByDesignation:
            (map['CANCELLED_BY_DESIGNATION'] ?? '').toString(),
        cancelledDate: _parseNullableDate(map['CANCELLED_DATE']),
        rescheduledRemark: (map['PHONE_ORDER_RESCHEDULED_REMARK'] ??
                map['RESCHEDULE_REMARK'] ??
                '')
            .toString(),
        rescheduledDate: _parseNullableDate(
            map['PHONE_ORDER_RESCHEDULED_DATE_TIME'] ??
                map['PHONE_ORDER_SCHEDULED_DATE'] ??
                map['POSTPONED_TIME'] ??
                map['RESCHEDULED_DATE']),
        rescheduledByName: (map['RESCHEDULED_BY_NAME'] ??
                map['RESCHEDULED_BY'] ??
                '')
            .toString(),
        rescheduledByDesignation:
            (map['RESCHEDULED_BY_DESIGNATION'] ?? '').toString(),
        rescheduledActionDate: _parseNullableDate(
            map['RESCHEDULED_DATE'] ?? map['RESCHEDULED_BY_DATE']),
      );
    } catch (e, st) {
      debugPrint('Error parsing RaiseTicketModelAdmin: $e\n$st');
      return RaiseTicketModelAdmin(
        serialNo,
        '',
        '',
        '',
        '',
        '',
        '',
        'PENDING',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        '',
        DateTime.now(),
      );
    }
  }

  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty || trimmed == '-' || trimmed.toLowerCase() == 'null') {
        return DateTime.now();
      }
      final dt = DateTime.tryParse(trimmed);
      if (dt != null) return dt;
      for (final fmt in [
        'dd-MM-yyyy hh:mm a',
        'dd/MM/yyyy hh:mm a',
        'dd-MM-yyyy h:mm a',
        'dd/MM/yyyy h:mm a',
        'dd-MM-yyyy HH:mm:ss',
        'dd/MM/yyyy HH:mm:ss',
        'dd-MM-yyyy',
        'dd/MM/yyyy',
        'yyyy-MM-dd HH:mm:ss',
        'yyyy-MM-dd',
      ]) {
        try {
          return DateFormat(fmt).parse(trimmed);
        } catch (_) {}
      }
      final intVal = int.tryParse(trimmed);
      if (intVal != null) return DateTime.fromMillisecondsSinceEpoch(intVal);
    }
    return DateTime.now();
  }

  static DateTime? _parseNullableDate(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    if (value is String) {
      final trimmed = value.trim();
      if (trimmed.isEmpty || trimmed == '-' || trimmed.toLowerCase() == 'null') {
        return null;
      }
      final dt = DateTime.tryParse(trimmed);
      if (dt != null) return dt;
      for (final fmt in [
        'dd-MM-yyyy hh:mm a',
        'dd/MM/yyyy hh:mm a',
        'dd-MM-yyyy h:mm a',
        'dd/MM/yyyy h:mm a',
        'dd-MM-yyyy HH:mm:ss',
        'dd/MM/yyyy HH:mm:ss',
        'dd-MM-yyyy',
        'dd/MM/yyyy',
        'yyyy-MM-dd HH:mm:ss',
        'yyyy-MM-dd',
      ]) {
        try {
          return DateFormat(fmt).parse(trimmed);
        } catch (_) {}
      }
      final intVal = int.tryParse(trimmed);
      if (intVal != null) return DateTime.fromMillisecondsSinceEpoch(intVal);
    }
    return null;
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString()) ?? 0;
  }

  static String _parseString(dynamic value) {
    if (value == null) return '';
    if (value is Timestamp) {
      return DateFormat('dd/MM/yyyy hh:mm a').format(value.toDate());
    }
    if (value is DateTime) {
      return DateFormat('dd/MM/yyyy hh:mm a').format(value);
    }
    return value.toString();
  }
}
