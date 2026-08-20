import 'package:cloud_firestore/cloud_firestore.dart';

/// Helper to check if a value is an actual selection (not empty, null, or placeholder)
bool isActualSelection(String? value, String placeholder) {
  if (value == null) return false;
  final trimmed = value.trim();
  if (trimmed.isEmpty) return false;
  if (trimmed.toLowerCase() == placeholder.trim().toLowerCase()) return false;
  return true;
}

/// Progress state model to provide UI feedback during bulk operations
class BulkChangeProgressModel {
  final int totalCustomers;
  final int processedCustomers;
  final int successfulCustomers;
  final int failedCustomers;
  final String currentStep;
  final bool isUpdating;
  final String
      status; // 'PROCESSING', 'COMPLETED', 'PARTIALLY_FAILED', 'FAILED'
  final String? errorMessage;
  final String? successMessage;

  BulkChangeProgressModel({
    this.totalCustomers = 0,
    this.processedCustomers = 0,
    this.successfulCustomers = 0,
    this.failedCustomers = 0,
    this.currentStep = '',
    this.isUpdating = false,
    this.status = 'IDLE',
    this.errorMessage,
    this.successMessage,
  });

  double get progressPercentage =>
      totalCustomers > 0 ? (processedCustomers / totalCustomers) : 0.0;

  BulkChangeProgressModel copyWith({
    int? totalCustomers,
    int? processedCustomers,
    int? successfulCustomers,
    int? failedCustomers,
    String? currentStep,
    bool? isUpdating,
    String? status,
    String? errorMessage,
    String? successMessage,
  }) {
    return BulkChangeProgressModel(
      totalCustomers: totalCustomers ?? this.totalCustomers,
      processedCustomers: processedCustomers ?? this.processedCustomers,
      successfulCustomers: successfulCustomers ?? this.successfulCustomers,
      failedCustomers: failedCustomers ?? this.failedCustomers,
      currentStep: currentStep ?? this.currentStep,
      isUpdating: isUpdating ?? this.isUpdating,
      status: status ?? this.status,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }
}

/// Data model representing a master BULK_CHANGE summary document
class BulkChangeNewModel {
  final String bulkChangeId;
  final String addedByName;
  final String addedByPhone;
  final DateTime addedTime;
  final int changedCustomers;
  final int selectedCustomers;
  final String status;
  final DateTime changedDate;

  // FROM snapshot
  final String fromRegion;
  final String fromRoute;
  final String fromLocation;
  final String fromBuilding;
  final String fromBuildingNumber;
  final List<dynamic> fromServiceDay;
  final String fromSalesExecutive;
  final String fromSalesMan;
  final String fromCustomerPrice;
  final String fromFoc;
  final String fromMfoc;
  final String fromCustomerStatus;
  final String fromCustomerCategory;
  final String fromCustomerType;
  final String fromVatCategory;
  final String fromSection;

  // TO snapshot
  final String toRegion;
  final String toRoute;
  final String toLocation;
  final String toBuilding;
  final String toBuildingNumber;
  final List<dynamic> toServiceDay;
  final String toSalesExecutive;
  final String toSalesMan;
  final String toCustomerPrice;
  final String toFoc;
  final String toMfoc;
  final String toCustomerStatus;
  final String toCustomerCategory;
  final String toCustomerType;
  final String toVatCategory;
  final String toSection;

  BulkChangeNewModel({
    required this.bulkChangeId,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedTime,
    required this.changedCustomers,
    this.selectedCustomers = 0,
    this.status = 'COMPLETED',
    required this.changedDate,
    required this.fromRegion,
    required this.fromRoute,
    required this.fromLocation,
    required this.fromBuilding,
    required this.fromBuildingNumber,
    required this.fromServiceDay,
    required this.fromSalesExecutive,
    required this.fromSalesMan,
    required this.fromCustomerPrice,
    required this.fromFoc,
    required this.fromMfoc,
    required this.fromCustomerStatus,
    required this.fromCustomerCategory,
    required this.fromCustomerType,
    required this.fromVatCategory,
    required this.fromSection,
    required this.toRegion,
    required this.toRoute,
    required this.toLocation,
    required this.toBuilding,
    required this.toBuildingNumber,
    required this.toServiceDay,
    required this.toSalesExecutive,
    required this.toSalesMan,
    required this.toCustomerPrice,
    required this.toFoc,
    required this.toMfoc,
    required this.toCustomerStatus,
    required this.toCustomerCategory,
    required this.toCustomerType,
    required this.toVatCategory,
    required this.toSection,
  });

  factory BulkChangeNewModel.fromMap(Map<String, dynamic> map) {
    return BulkChangeNewModel(
      bulkChangeId: _s(map['BULK_CHANGE_ID']),
      addedByName: _s(map['ADDED_BY_NAME']),
      addedByPhone: _s(map['ADDED_BY_PHONE']),
      addedTime: _d(map['ADDED_TIME']),
      changedCustomers: _i(map['CHANGED_CUSTOMERS']),
      selectedCustomers: _i(map['SELECTED_CUSTOMERS']),
      status: _s(map['STATUS']).isNotEmpty ? _s(map['STATUS']) : 'COMPLETED',
      changedDate: _d(map['CHANGED_DATE']),
      fromRegion: _s(map['from']?['REGION']),
      fromRoute: _s(map['from']?['ROUTE']),
      fromLocation: _s(map['from']?['LOCATION']),
      fromBuilding: _s(map['from']?['BUILDING']),
      fromBuildingNumber: _s(map['from']?['BUILDING_NUMBER']),
      fromServiceDay: (map['from']?['DELIVERY_DAY'] as List<dynamic>?) ?? [],
      fromSalesExecutive: _s(map['from']?['SALES_EXECUTIVE']),
      fromSalesMan: _s(map['from']?['SALES_MAN']),
      fromCustomerPrice: _s(map['from']?['CUSTOMER_PRICE']),
      fromFoc: _s(map['from']?['FOC']),
      fromMfoc: _s(map['from']?['MFOC']),
      fromCustomerStatus: _s(map['from']?['CUSTOMER_STATUS']),
      fromCustomerCategory: _s(map['from']?['CUSTOMER_CATEGORY']),
      fromCustomerType: _s(map['from']?['CUSTOMER_TYPE']),
      fromVatCategory: _s(map['from']?['CUSTOMER_VAT_CATEGORY']),
      fromSection: _s(map['from']?['SECTION']),
      toRegion: _s(map['to']?['REGION']),
      toRoute: _s(map['to']?['ROUTE']),
      toLocation: _s(map['to']?['LOCATION']),
      toBuilding: _s(map['to']?['BUILDING']),
      toBuildingNumber: _s(map['to']?['BUILDING_NUMBER']),
      toServiceDay: (map['to']?['DELIVERY_DAY'] as List<dynamic>?) ?? [],
      toSalesExecutive: _s(map['to']?['SALES_EXECUTIVE']),
      toSalesMan: _s(map['to']?['SALES_MAN']),
      toCustomerPrice: _s(map['to']?['CUSTOMER_PRICE']),
      toFoc: _s(map['to']?['FOC']),
      toMfoc: _s(map['to']?['MFOC']),
      toCustomerStatus: _s(map['to']?['CUSTOMER_STATUS']),
      toCustomerCategory: _s(map['to']?['CUSTOMER_CATEGORY']),
      toCustomerType: _s(map['to']?['CUSTOMER_TYPE']),
      toVatCategory: _s(map['to']?['CUSTOMER_VAT_CATEGORY']),
      toSection: _s(map['to']?['SECTION']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'BULK_CHANGE_ID': bulkChangeId,
      'ADDED_BY_NAME': addedByName,
      'ADDED_BY_PHONE': addedByPhone,
      'ADDED_TIME': addedTime.millisecondsSinceEpoch,
      'CHANGED_CUSTOMERS': changedCustomers,
      'SELECTED_CUSTOMERS': selectedCustomers,
      'STATUS': status,
      'CHANGED_DATE': changedDate.millisecondsSinceEpoch,
      'FROM': 'BULK_CHANGE',
      'from': {
        'REGION': fromRegion,
        'ROUTE': fromRoute,
        'LOCATION': fromLocation,
        'BUILDING': fromBuilding,
        'BUILDING_NUMBER': fromBuildingNumber,
        'DELIVERY_DAY': fromServiceDay,
        'SECTION': fromSection,
        'SALES_EXECUTIVE': fromSalesExecutive,
        'SALES_MAN': fromSalesMan,
        'CUSTOMER_PRICE': double.tryParse(fromCustomerPrice),
        'CUSTOMER_STATUS': fromCustomerStatus,
        'CUSTOMER_VAT_CATEGORY': fromVatCategory,
        'CUSTOMER_CATEGORY': fromCustomerCategory,
        'CUSTOMER_TYPE': fromCustomerType,
        'FOC': fromFoc,
        'MFOC': fromMfoc,
      },
      'to': {
        'REGION': toRegion,
        'ROUTE': toRoute,
        'LOCATION': toLocation,
        'BUILDING': toBuilding,
        'BUILDING_NUMBER': toBuildingNumber,
        'DELIVERY_DAY': toServiceDay,
        'SECTION': toSection,
        'SALES_EXECUTIVE': toSalesExecutive,
        'SALES_MAN': toSalesMan,
        'CUSTOMER_PRICE': double.tryParse(toCustomerPrice),
        'CUSTOMER_STATUS': toCustomerStatus,
        'CUSTOMER_VAT_CATEGORY': toVatCategory,
        'CUSTOMER_CATEGORY': toCustomerCategory,
        'CUSTOMER_TYPE': toCustomerType,
        'FOC': toFoc,
        'MFOC': toMfoc,
      },
    };
  }

  static String _s(dynamic val) => val?.toString() ?? '';
  static int _i(dynamic val) {
    if (val is int) return val;
    if (val is double) return val.toInt();
    if (val is String) return int.tryParse(val) ?? 0;
    return 0;
  }

  static DateTime _d(dynamic val) {
    if (val is Timestamp) return val.toDate();
    if (val is int) return DateTime.fromMillisecondsSinceEpoch(val);
    if (val is String) {
      final parsed = DateTime.tryParse(val);
      if (parsed != null) return parsed;
      final intVal = int.tryParse(val);
      if (intVal != null) return DateTime.fromMillisecondsSinceEpoch(intVal);
    }
    return DateTime.now();
  }
}
