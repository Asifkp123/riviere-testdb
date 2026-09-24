import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ConsumptionItemSE {
  final String billId;
  final DateTime date;
  final String formattedDate;
  final String formattedTime;
  final String grandTotal;
  final List<Map<String, dynamic>> products; // list of {name, quantity, price}

  ConsumptionItemSE({
    required this.billId,
    required this.date,
    required this.formattedDate,
    required this.formattedTime,
    required this.grandTotal,
    required this.products,
  });
}

class CancelledOrderItemSE {
  final String id;
  final DateTime cancelledDate;
  final String formattedDate;
  final String cancelReason;
  final String executiveResponse;

  CancelledOrderItemSE({
    required this.id,
    required this.cancelledDate,
    required this.formattedDate,
    required this.cancelReason,
    required this.executiveResponse,
  });
}

class ConsumptionHistoryForSEProvider extends ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  DateTime _fromDate = DateTime.now().subtract(const Duration(days: 90));
  DateTime _toDate = DateTime.now();

  bool _isCancelOrderView = false;
  bool _isLoading = false;

  List<ConsumptionItemSE> _consumptionList = [];
  List<CancelledOrderItemSE> _cancelledOrdersList = [];

  DateTime get fromDate => _fromDate;
  DateTime get toDate => _toDate;
  bool get isCancelOrderView => _isCancelOrderView;
  bool get isLoading => _isLoading;
  List<ConsumptionItemSE> get consumptionList => _consumptionList;
  List<CancelledOrderItemSE> get cancelledOrdersList => _cancelledOrdersList;

  void initData(String customerId) {
    _toDate = DateTime.now();
    _fromDate = DateTime.now().subtract(const Duration(days: 90));
    _isCancelOrderView = false;
    fetchData(customerId);
  }

  Future<void> fetchData(String customerId) async {
    _isLoading = true;
    notifyListeners();

    if (_isCancelOrderView) {
      await fetchCancelledOrders(customerId);
    } else {
      await fetchConsumptionHistory(customerId);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchConsumptionHistory(String customerId) async {
    try {
      _consumptionList.clear();
      final cleanCustId = customerId.trim();

      Query query = _db
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: cleanCustId)
          .where("STATUS", isEqualTo: "COMPLETED");

      String fromDateStr =
          "${_fromDate.year}-${_fromDate.month.toString().padLeft(2, '0')}-${_fromDate.day.toString().padLeft(2, '0')} 00:00:00";
      String toDateStr =
          "${_toDate.year}-${_toDate.month.toString().padLeft(2, '0')}-${_toDate.day.toString().padLeft(2, '0')} 23:59:59";

      query = query
          .where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDateStr)
          .where("ADDED_BY_DATE", isLessThanOrEqualTo: toDateStr);

      final snap = await query.orderBy("ADDED_BY_DATE", descending: true).get();

      List<ConsumptionItemSE> items = [];

      for (var doc in snap.docs) {
        final map = doc.data() as Map<String, dynamic>;
        if (map["AGREEMENT_TYPE"]?.toString() == 'RETURN') continue;

        DateTime addedDate = DateTime.now();
        if (map['ADDED_BY_DATE'] is Timestamp) {
          addedDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
        } else if (map['ADDED_BY_DATE'] is String) {
          addedDate = DateTime.tryParse(map['ADDED_BY_DATE']) ?? DateTime.now();
        }

        String formattedDate = DateFormat('dd-MM-yyyy').format(addedDate);
        String formattedTime = DateFormat('hh:mm a').format(addedDate);
        String grandTotal = (map["GRAND_TOTAL"] ?? "0").toString();
        double customerPrice = double.tryParse((map['CUSTOMER_PRICE'] ?? '0').toString()) ?? 0;

        List<Map<String, dynamic>> productList = [];

        // 1. Check FIVE_GALLON_BOTTLE map
        if (map["FIVE_GALLON_BOTTLE"] != null && map["FIVE_GALLON_BOTTLE"] is Map) {
          final fiveGallonMap = Map<String, dynamic>.from(map["FIVE_GALLON_BOTTLE"]);

          // Deposit
          if (fiveGallonMap.containsKey('DEPOSIT') &&
              (double.tryParse(fiveGallonMap['DEPOSIT']?.toString() ?? '0') ?? 0) > 0) {
            double depositQty = double.tryParse(fiveGallonMap['DEPOSIT']?.toString() ?? '0') ?? 0;
            double depositPrice = double.tryParse(fiveGallonMap['DEPOSIT_PRICE']?.toString() ?? '0') ?? 0;
            productList.add({
              'name': 'Five Gallon (Deposit)',
              'quantity': depositQty.toStringAsFixed(0),
              'price': (depositQty * depositPrice).toStringAsFixed(2),
            });
          }

          // Facility
          if (fiveGallonMap.containsKey('FACILITY') &&
              (double.tryParse(fiveGallonMap['FACILITY']?.toString() ?? '0') ?? 0) > 0) {
            double facilityQty = double.tryParse(fiveGallonMap['FACILITY']?.toString() ?? '0') ?? 0;
            productList.add({
              'name': 'Five Gallon (Facility)',
              'quantity': facilityQty.toStringAsFixed(0),
              'price': '0.00',
            });
          }

          // Total count / Water
          if (fiveGallonMap.containsKey('TOTAL_COUNT') &&
              (double.tryParse(fiveGallonMap['TOTAL_COUNT']?.toString() ?? '0') ?? 0) > 0) {
            double totalCount = double.tryParse(fiveGallonMap['TOTAL_COUNT']?.toString() ?? '0') ?? 0;
            double filledCount = double.tryParse(map['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0') ?? totalCount;
            productList.add({
              'name': 'Water',
              'quantity': filledCount.toStringAsFixed(0),
              'price': (customerPrice * totalCount).toStringAsFixed(2),
            });
          }
        } else {
          // Fallback: Use FILLED_FIVE_GALLON_BOTTLE
          String filledCountStr = (map['FILLED_FIVE_GALLON_BOTTLE'] ?? '0').toString();
          double filledCount = double.tryParse(filledCountStr) ?? 0;
          if (filledCount > 0) {
            productList.add({
              'name': 'Water',
              'quantity': filledCount.toStringAsFixed(0),
              'price': (customerPrice * filledCount).toStringAsFixed(2),
            });
          }
        }

        // 2. Add PRODUCTS map (excluding five gallon)
        if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
          final productsMap = Map<String, dynamic>.from(map["PRODUCTS"]);
          productsMap.forEach((pId, pData) {
            if (pData is Map) {
              String pName = (pData['PRODUCT_NAME'] ?? pData['NAME'] ?? '').toString();
              bool isFiveGallon = pName.toUpperCase().contains('FIVE GALLON');
              double qty = double.tryParse((pData['QUANTITY'] ?? '0').toString()) ?? 0;
              double price = double.tryParse((pData['PRICE'] ?? pData['PRODUCT_PRICE'] ?? '0').toString()) ?? 0;
              String plan = (pData['PRODUCT_PLAN'] ?? '').toString();

              if (qty > 0 && !isFiveGallon) {
                productList.add({
                  'name': pName.isNotEmpty ? pName : 'Product',
                  'quantity': qty.toStringAsFixed(0),
                  'price': plan == 'Facility' ? '0.00' : (qty * price).toStringAsFixed(2),
                });
              }
            }
          });
        }

        // 3. Add COUPON_DATA
        if (map["COUPON_DATA"] != null && map["COUPON_DATA"] is Map) {
          final couponMap = Map<String, dynamic>.from(map["COUPON_DATA"]);
          couponMap.forEach((cId, cData) {
            if (cData is Map) {
              String cName = (cData['NAME'] ?? 'Coupon').toString();
              int qty = (cData['QUANTITY'] is int)
                  ? cData['QUANTITY'] as int
                  : (int.tryParse(cData['QUANTITY']?.toString() ?? '0') ?? 0);
              double price = double.tryParse((cData['PRICE'] ?? '0').toString()) ?? 0;

              if (qty > 0) {
                productList.add({
                  'name': cName,
                  'quantity': qty.toString(),
                  'price': (qty * price).toStringAsFixed(2),
                });
              }
            }
          });
        }

        // 4. Add FOC_BOTTLES
        int focBottles = 0;
        if (map["FOC_BOTTLES"] != null) {
          focBottles = (map["FOC_BOTTLES"] is int)
              ? map["FOC_BOTTLES"] as int
              : (int.tryParse(map["FOC_BOTTLES"].toString()) ?? 0);
        }
        if (focBottles > 0) {
          productList.add({
            'name': 'FOC Bottles',
            'quantity': focBottles.toString(),
            'price': '0.00',
          });
        }

        // Fallback row if empty
        if (productList.isEmpty) {
          productList.add({
            'name': 'Water / Goods',
            'quantity': '1',
            'price': grandTotal,
          });
        }

        items.add(ConsumptionItemSE(
          billId: (map["BILL_ID"] ?? doc.id).toString(),
          date: addedDate,
          formattedDate: formattedDate,
          formattedTime: formattedTime,
          grandTotal: grandTotal,
          products: productList,
        ));
      }

      _consumptionList = items;
    } catch (e) {
      debugPrint("Error fetching consumption history in provider: $e");
      _consumptionList = [];
    }
  }

  Future<void> fetchCancelledOrders(String customerId) async {
    try {
      _cancelledOrdersList.clear();
      final cleanCustId = customerId.trim();

      final start = DateTime(_fromDate.year, _fromDate.month, _fromDate.day, 0, 0, 0);
      final end = DateTime(_toDate.year, _toDate.month, _toDate.day, 23, 59, 59);

      Query query = _db
          .collection("CANCELLED_DSR")
          .where("CUSTOMER_ID", isEqualTo: cleanCustId)
          .where("CANCELLED_DATE", isGreaterThanOrEqualTo: start)
          .where("CANCELLED_DATE", isLessThanOrEqualTo: end)
          .orderBy("CANCELLED_DATE", descending: true);

      final snap = await query.get();

      List<CancelledOrderItemSE> items = [];

      for (var doc in snap.docs) {
        final map = doc.data() as Map<String, dynamic>;

        DateTime cDate = DateTime.now();
        if (map['CANCELLED_DATE'] is Timestamp) {
          cDate = (map['CANCELLED_DATE'] as Timestamp).toDate();
        } else if (map['CANCELLED_DATE'] is int) {
          cDate = DateTime.fromMillisecondsSinceEpoch(map['CANCELLED_DATE']);
        } else if (map['CANCELLED_DATE'] is String) {
          cDate = DateTime.tryParse(map['CANCELLED_DATE']) ?? DateTime.now();
        }

        String formattedDate = DateFormat('dd-MM-yyyy').format(cDate);
        String cancelReason = (map['CANCELLED_REASON'] ?? map['REASON'] ?? map['REMARKS'] ?? '-').toString();
        String executiveResponse = (map['FOLLOWUP_REMARK'] ??
                map['FOLLOWUP_REMARKS'] ??
                map['CUSTOMER_RESPONSE'] ??
                map['SALES_EXECUTIVE_REMARK'] ??
                '-')
            .toString();

        items.add(CancelledOrderItemSE(
          id: doc.id,
          cancelledDate: cDate,
          formattedDate: formattedDate,
          cancelReason: cancelReason,
          executiveResponse: executiveResponse,
        ));
      }

      _cancelledOrdersList = items;
    } catch (e) {
      debugPrint("Error fetching cancelled orders in provider: $e");
      _cancelledOrdersList = [];
    }
  }

  void setDateRange(DateTime from, DateTime to, String customerId) {
    _fromDate = from;
    _toDate = to;
    notifyListeners();
    fetchData(customerId);
  }

  void resetToDefault3Months(String customerId) {
    _toDate = DateTime.now();
    _fromDate = DateTime.now().subtract(const Duration(days: 90));
    notifyListeners();
    fetchData(customerId);
  }

  void toggleView(String customerId) {
    _isCancelOrderView = !_isCancelOrderView;
    notifyListeners();
    fetchData(customerId);
  }

  void clearData() {
    _consumptionList.clear();
    _cancelledOrdersList.clear();
    _isLoading = false;
  }
}
