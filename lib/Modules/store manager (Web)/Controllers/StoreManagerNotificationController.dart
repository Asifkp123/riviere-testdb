import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Cashier(Web)/models/staff.dart';
import '../../Salesman/models/ticketPendingModel.dart';
import '../modal/damgeReportModel.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:universal_html/html.dart' as html;

class StoreManagerNotificationProvider extends ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  List<Map<String, dynamic>> _notifications = [];
  List<Map<String, dynamic>> _adminNotifications = [];
  List<Map<String, dynamic>> _allNotifications = [];
  bool _isLoading = true;
  String? _error;

  List<Map<String, dynamic>> get notifications => _notifications;
  List<Map<String, dynamic>> get adminNotifications => _adminNotifications;
  List<Map<String, dynamic>> get allNotifications => _allNotifications;
  bool get isLoading => _isLoading;
  String? get error => _error;

  StoreManagerNotificationProvider() {
    fetchNotifications();
    fetchAdminNotifications();
  }

  Future<void> fetchNotifications() async {
    try {
      _isLoading = true;
      notifyListeners();

      // Fetching notifications with index-resilient fallback
      QuerySnapshot<Map<String, dynamic>> snapshot;
      try {
        snapshot = await FirebaseFirestore.instance
            .collection('NOTIFICATIONS')
            .where("TYPE", isEqualTo: "LOW_STOCK")
            .orderBy("NOTIFICATION_ADDED_TIME", descending: true)
            .limit(100)
            .get();
      } catch (queryErr) {
        // Fallback without orderBy in case composite index is not yet created
        snapshot = await FirebaseFirestore.instance
            .collection('NOTIFICATIONS')
            .where("TYPE", isEqualTo: "LOW_STOCK")
            .limit(100)
            .get();
      }

      _notifications = snapshot.docs.map((doc) => doc.data()).toList();
      _notifications.sort((a, b) {
        DateTime dateA = (a['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
            DateTime.fromMillisecondsSinceEpoch(0);
        DateTime dateB = (b['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
            DateTime.fromMillisecondsSinceEpoch(0);
        return dateB.compareTo(dateA);
      });
      _error = null;
      _combineAllNotifications();
    } catch (e) {
      print("Error fetching notifications: $e");
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchLowStockProducts() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? savedRegionId = prefs.getString('staffRegionId');

    if (savedRegionId == null) return;

    final stocksSnapshot = await FirebaseFirestore.instance
        .collection('STOCKS')
        .where("REGION_ID", isEqualTo: savedRegionId)
        .where("TYPE", isEqualTo: "WAREHOUSE")
        .get();

    for (var stockDoc in stocksSnapshot.docs) {
      final productsSnapshot =
          await stockDoc.reference.collection('PRODUCTS').get();

      final List<Map<String, dynamic>> products = [];

      for (var productDoc in productsSnapshot.docs) {
        products.add({
          "id": productDoc.id,
          "data": productDoc.data(),
        });
      }

      final results = await compute(_checkLowStockProducts, products);

      final List<Future<void>> updates = [];

      for (var result in results) {
        final docRef =
            stockDoc.reference.collection('PRODUCTS').doc(result['id']);

        updates.add(docRef.update({'PREVIOUS_STOCK': result['stock']}));

        addNotificationsToFireStore(result['data'], savedRegionId);
      }

      if (updates.isNotEmpty) {
        await Future.wait(updates);
      }
    }
  }

  List<Map<String, dynamic>> _checkLowStockProducts(
      List<Map<String, dynamic>> products) {
    final List<Map<String, dynamic>> results = [];

    for (var product in products) {
      final data = product['data'];

      final stock = data['STOCK'];
      final minimumStock = data['MINIMUM_STOCK'];
      final previousStock = data['PREVIOUS_STOCK'] ?? 0;

      if (stock != null && minimumStock != null && stock < minimumStock) {
        if (previousStock != stock) {
          results.add({
            "id": product['id'],
            "stock": stock,
            "data": data,
          });
        }
      }
    }

    return results;
  }

  void addNotificationsToFireStore(
      Map<String, dynamic> data, String? regionId) {
    DateTime now = DateTime.now();
    String id = now.millisecondsSinceEpoch.toString();
    Map<String, dynamic> notificationData = {
      'ID': id,
      'TYPE': "LOW_STOCK",
      'STATUS': "NEW",
      'NOTIFICATION_ADDED_TIME': DateTime.now(),
      'NAME': data['NAME'],
      'PRODUCT_CATEGORY_ID': data['PRODUCT_CATEGORY_ID'],
      'PRODUCT_CATEGORY_NAME': data['PRODUCT_CATEGORY_NAME'],
      'PRODUCT_ID': data['PRODUCT_ID'],
      'PRODUCT_IMAGE': data['PRODUCT_IMAGE'],
      'MINIMUM_STOCK': data['MINIMUM_STOCK'],
      'STOCK': data['STOCK'],
      'REGION_ID': regionId,
    };
    FirebaseFirestore.instance
        .collection('NOTIFICATIONS')
        .doc(id)
        .set(notificationData);
    fetchNotifications();
  }

  Future<Stream<int>> listenNotificationCount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedRegionId = prefs.getString('staffRegionId');
    return FirebaseFirestore.instance
        .collection('NOTIFICATIONS')
        .where("REGION_ID", isEqualTo: savedRegionId)
        .where("TYPE", isEqualTo: "LOW_STOCK")
        .where("STATUS", isEqualTo: "NEW")
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  Future<void> changeNotificationStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedRegionId = prefs.getString('staffRegionId');
    if (savedRegionId == null) return;
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection('NOTIFICATIONS')
        .where("REGION_ID", isEqualTo: savedRegionId)
        .where("TYPE", isEqualTo: "LOW_STOCK")
        .where("STATUS", isEqualTo: "NEW")
        .get();
    for (var doc in querySnapshot.docs) {
      await doc.reference.update({"STATUS": "READ"});
    }
  }

  Future<void> fetchAdminNotifications() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedRegionId = prefs.getString('staffRegionId');

      if (savedRegionId == null) return;

      QuerySnapshot<Map<String, dynamic>> snapshot;
      try {
        snapshot = await FirebaseFirestore.instance
            .collection('NOTIFICATIONS')
            .where('NOTIFICATION_ADDED_BY', isEqualTo: 'ADMIN')
            // .where('NOTIFICATION_JOB_ROLE', isEqualTo: 'Store Manager')
            .where('NOTIFICATION_REGION_ID', arrayContains: savedRegionId)
            .orderBy('NOTIFICATION_ADDED_TIME', descending: true)
            .get();
      } catch (queryErr) {
        // Fallback without orderBy in case composite index is not yet created
        snapshot = await FirebaseFirestore.instance
            .collection('NOTIFICATIONS')
            .where('NOTIFICATION_ADDED_BY', isEqualTo: 'ADMIN')
            .where('NOTIFICATION_REGION_ID', arrayContains: savedRegionId)
            .get();
      }

      _adminNotifications = snapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['type'] = 'admin';
        return data;
      }).toList();

      _combineAllNotifications();
    } catch (e) {
      print("Error fetching admin notifications: $e");
    }
  }

  void _combineAllNotifications() {
    _allNotifications.clear();

    for (var notification in _notifications) {
      Map<String, dynamic> stockNotification = Map.from(notification);
      stockNotification['type'] = 'stock';
      _allNotifications.add(stockNotification);
    }

    _allNotifications.addAll(_adminNotifications);
    _allNotifications.sort((a, b) {
      DateTime dateA, dateB;

      if (a['type'] == 'stock') {
        dateA = (a['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
            DateTime.now();
      } else {
        dateA = (a['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
            DateTime.now();
      }

      if (b['type'] == 'stock') {
        dateB = (b['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
            DateTime.now();
      } else {
        dateB = (b['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ??
            DateTime.now();
      }

      return dateB.compareTo(dateA);
    });
  }

  /// Damage Report all funtoins.................

  int _selectedTabIndex = 0;
  int get selectedTabIndex => _selectedTabIndex;

  void setSelectedTab(int index) {
    _selectedTabIndex = index;
    clearFilters();
    notifyListeners();
  }

  bool _isLoadingRoutes = false;
  bool _isLoadingStaff = false;
  bool _isLoadingDamageData = false;

  bool get isLoadingRoutes => _isLoadingRoutes;
  bool get isLoadingStaff => _isLoadingStaff;
  bool get isLoadingDamageData => _isLoadingDamageData;

  List<RouteModel> _routes = [];
  List<StaffModel> _staffList = [];
  List<VehicleDamageModel> _vehicleDamageList = [];
  List<CustomerDamageModel> _customerDamageList = [];

  List<RouteModel> get routes => _routes;
  List<StaffModel> get staffList => _staffList;
  List<VehicleDamageModel> get vehicleDamageList => _vehicleDamageList;
  List<CustomerDamageModel> get customerDamageList => _customerDamageList;

  RouteModel? _selectedRoute;
  StaffModel? _selectedStaff;
  String _selectedCategory = 'All';
  DateTime? _selectedDate;

  RouteModel? get selectedRoute => _selectedRoute;
  StaffModel? get selectedStaff => _selectedStaff;
  String get selectedCategory => _selectedCategory;
  DateTime? get selectedDate => _selectedDate;
  final List<String> categoryOptions = [
    'All',
    'Vehicle Damage',
    'Customer Damage'
  ];

  Future<void> fetchRoutes() async {
    try {
      _isLoadingRoutes = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('staffRegionId');
print('Fetching routes for regionId: $regionId');
      if (regionId == null || regionId.isEmpty) {
        _routes = [];
        _isLoadingRoutes = false;
        notifyListeners();
        return;
      }

      QuerySnapshot snapshot = await db
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      _routes = snapshot.docs
          .map((doc) => RouteModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      _isLoadingRoutes = false;
      notifyListeners();
    } catch (e) {
      print('Error fetching routes: $e');
      _routes = [];
      _isLoadingRoutes = false;
      notifyListeners();
    }
  }

  Future<void> fetchStaff() async {
    try {
      _isLoadingStaff = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('staffRegionId');

      if (regionId == null || regionId.isEmpty) {
        _staffList = [];
        _isLoadingStaff = false;
        notifyListeners();
        return;
      }

      QuerySnapshot snapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .get();

      _staffList = snapshot.docs
          .map((doc) => StaffModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      _isLoadingStaff = false;
      notifyListeners();
    } catch (e) {
      print('Error fetching staff: $e');
      _staffList = [];
      _isLoadingStaff = false;
      notifyListeners();
    }
  }

  void setSelectedRoute(RouteModel? route) {
    _selectedRoute = route;
    fetchDamageData();
  }

  void setSelectedStaff(StaffModel? staff) {
    _selectedStaff = staff;
    fetchDamageData();
  }

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    fetchDamageData();
  }
  DateTime? startDate;
  DateTime? endDate;
  void setSelectedDate(DateTime? date) {
    _selectedDate = date;
    fetchDamageData();
  }

  void clearFilters() {
    _selectedRoute = null;
    _selectedStaff = null;
    _selectedCategory = 'All';
    _selectedDate = null;
    selectedReason = null;
    startDate=null;
    endDate=null;
    notifyListeners();
    fetchDamageData();
  }

  List<ComplaintProductModel> complaintReasonProducts = [];
  bool isFetchingComplaintProducts = false;
  String? selectedReason;

  Future<void> fetchComplaintReasonProducts() async {
    isFetchingComplaintProducts = true;
    notifyListeners();
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('PRODUCTS')
          .where('PRODUCT_CATEGORY_NAME', isEqualTo: 'Five Gallon Filled Damage Bottle')
          .get();
      complaintReasonProducts = snapshot.docs
          .map((doc) => ComplaintProductModel.fromMap(doc.data()))
          .toList();
    } catch (e) {
      debugPrint('fetchComplaintReasonProducts error: $e');
    }
    isFetchingComplaintProducts = false;
    notifyListeners();
  }

  void setSelectedReason(String? reason) {
    selectedReason = reason;
    fetchDamageData();
  }
  Future<void> fetchDamageData() async {
    try {
      _isLoadingDamageData = true;
      _vehicleDamageList = [];
      _customerDamageList = [];
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('staffRegionId');

      if (regionId == null || regionId.isEmpty) {
        _isLoadingDamageData = false;
        notifyListeners();
        return;
      }

      if (_selectedTabIndex == 0) {
        await fetchRouteBasedDamage(regionId);
      } else {
        await fetchExecutiveBasedDamage(regionId);
      }

      _isLoadingDamageData = false;
      notifyListeners();
    } catch (e) {
      print('Error fetching damage data: $e');
      _isLoadingDamageData = false;
      notifyListeners();
    }
  }

  Future<void> fetchRouteBasedDamage(String regionId) async {
    Query query = db.collection('MARK_DAMAGE');

    query = query.where('REGION_ID', isEqualTo: regionId);

    if (_selectedRoute != null) {
      query =
          query.where('ROUTE_NUMBER', arrayContains: _selectedRoute!.routeNo);
    }
    if (startDate != null&&endDate!=null) {
      String startOfDay = "${startDate!.year}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')} 00:00:00";

      String endOfDay = "${endDate!.year}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')} 23:59:59";

      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThan: endOfDay);
    }

    QuerySnapshot snapshot = await query.get();

    for (var doc in snapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      if (data.containsKey('DAMAGE_ITEMS') && !data.containsKey('FROM')) {
        if (_selectedCategory == 'All' ||
            _selectedCategory == 'Vehicle Damage') {
          final damageItems = data['DAMAGE_ITEMS'] as List? ?? [];
          if (selectedReason == null || selectedReason!.isEmpty) {
            _vehicleDamageList.add(VehicleDamageModel.fromJson(data));
          } else {
            final filteredItems = damageItems
                .where((item) => item['productName'] == selectedReason)
                .toList();
            if (filteredItems.isNotEmpty) {
              final filteredData = Map<String, dynamic>.from(data);
              filteredData['DAMAGE_ITEMS'] = filteredItems;
              _vehicleDamageList.add(VehicleDamageModel.fromJson(filteredData));
            }
          }
        }
      } else if (data.containsKey('FROM')) {
        String fromValue = data['FROM'] ?? '';
        if (fromValue == 'SALESMAN_REPLACE') {
          if (_selectedCategory == 'All' ||
              _selectedCategory == 'Customer Damage') {
            final damageItems = data['DAMAGE_ITEMS'] as List? ?? [];
            if (selectedReason == null || selectedReason!.isEmpty) {
              _customerDamageList.add(CustomerDamageModel.fromJson(data));
            } else {
              final filteredItems = damageItems
                  .where((item) => item['productName'] == selectedReason)
                  .toList();
              if (filteredItems.isNotEmpty) {
                final filteredData = Map<String, dynamic>.from(data);
                filteredData['DAMAGE_ITEMS'] = filteredItems;
                _customerDamageList.add(CustomerDamageModel.fromJson(filteredData));
              }
            }
          }
        }
      }
    }
  }

  Future<void> fetchExecutiveBasedDamage(String regionId) async {
    Query query = db.collection('MARK_DAMAGE');
    query = query.where('REGION_ID', isEqualTo: regionId);
    if (_selectedStaff != null) {
      query = query.where('ADDED_BY', isEqualTo: _selectedStaff!.staffId);
    } else {
      query = query.where('ADDED_BY_TYPE', isEqualTo: 'Sales Executive');
    }

    if (_selectedDate != null) {
      String startOfDay = "${startDate!.year}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')} 00:00:00";

      String endOfDay = "${endDate!.year}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')} 23:59:59";
      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThan: endOfDay);
    }

    QuerySnapshot snapshot = await query.get();

    for (var doc in snapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      if (data.containsKey('DAMAGE_ITEMS') && !data.containsKey('FROM')) {
        if (_selectedCategory == 'All' ||
            _selectedCategory == 'Vehicle Damage') {
          _vehicleDamageList.add(VehicleDamageModel.fromJson(data));
        }
      } else if (data.containsKey('FROM')) {
        String fromValue = data['FROM'] ?? '';
        if (fromValue == 'SALES_EXECUTIVE_REPLACE') {
          if (_selectedCategory == 'All' ||
              _selectedCategory == 'Customer Damage') {
            final damageItems = data['DAMAGE_ITEMS'] as List? ?? [];
            if (selectedReason == null || selectedReason!.isEmpty) {
              _customerDamageList.add(CustomerDamageModel.fromJson(data));
            } else {
              final filteredItems = damageItems
                  .where((item) => item['productName'] == selectedReason)
                  .toList();
              if (filteredItems.isNotEmpty) {
                final filteredData = Map<String, dynamic>.from(data);
                filteredData['DAMAGE_ITEMS'] = filteredItems;
                _customerDamageList.add(CustomerDamageModel.fromJson(filteredData));
              }
            }
          }
        }
      }
    }
  }

  bool _isDownloadingExcel = false;
  bool get isDownloadingExcel => _isDownloadingExcel;

  Future<void> exportDamageToExcel(
    List<VehicleDamageModel> vehicleDamageList,
    List<CustomerDamageModel> customerDamageList,
    int selectedTabIndex, {
    BuildContext? context,
  }) async {
    if (_isDownloadingExcel) return;

    if (vehicleDamageList.isEmpty && customerDamageList.isEmpty) {
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No damage records found to export"),
            backgroundColor: Colors.orange,
          ),
        );
      }
      return;
    }

    _isDownloadingExcel = true;
    notifyListeners();

    try {
      final excel = Excel.createExcel();
      final Sheet sheet = excel['Sheet1'];

      final bool isVehicleCategory = _selectedCategory == 'Vehicle Damage';
      final routeStaffHeader = selectedTabIndex == 0 ? 'Route' : 'Staff';

      final List<String> headers = [
        'SL No',
        'Date & Time',
        routeStaffHeader,
        if (!isVehicleCategory) 'Customer Name',
        if (!isVehicleCategory) 'Customer Code',
        'Type',
        'Damage Items',
        'Quantity',
        'Remark Added Date',
        'Remark Added By',
        'Area of Damage',
        'MFD Date',
        'Condition',
        'Water %',
      ];

      for (int i = 0; i < headers.length; i++) {
        sheet
            .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
            .value = headers[i];
      }

      int rowIdx = 1;
      int slNo = 1;

      for (final damage in vehicleDamageList) {
        final dateStr = DateFormat('dd/MM/yyyy hh:mm a').format(damage.addedDate);
        final routeStaff = selectedTabIndex == 0
            ? (damage.routeNumber.isNotEmpty ? damage.routeNumber[0] : '-')
            : (damage.addedByName ?? 'Executive');
        final itemNames = damage.damageItems.isNotEmpty
            ? damage.damageItems
                .map((i) =>
                    'Filled 5 Gallon Bottles - ${i.productName.replaceAll('Filled Damage Bottle - ', '')}')
                .join(', ')
            : '-';
        final itemQtys = damage.damageItems.isNotEmpty
            ? damage.damageItems.map((i) => i.quantity.toString()).join(', ')
            : '-';

        String formattedRemarkDate = '-';
        if (damage.remarkAddedDate != null && damage.remarkAddedDate!.isNotEmpty) {
          final parsed = DateTime.tryParse(damage.remarkAddedDate!);
          if (parsed != null) {
            formattedRemarkDate = DateFormat('dd/MM/yyyy hh:mm a').format(parsed);
          } else {
            formattedRemarkDate = damage.remarkAddedDate!;
          }
        }

        final customerCode = damage.customerData.customerCode.trim().isNotEmpty &&
                damage.customerData.customerCode != '-'
            ? damage.customerData.customerCode
            : (damage.customerData.customerId.trim().isNotEmpty
                ? damage.customerData.customerId
                : '-');
        final customerName = damage.customerData.customerName.trim().isNotEmpty
            ? damage.customerData.customerName
            : '-';

        int colIdx = 0;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = slNo;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = dateStr;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = routeStaff;
        if (!isVehicleCategory) {
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = customerName;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = customerCode;
        }
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = 'Vehicle Damage';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = itemNames;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = itemQtys;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = formattedRemarkDate;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.remarkAddedName ?? '-';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.areaOfDamage?.isNotEmpty == true ? damage.areaOfDamage! : '-';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.mfdDateOfBottle?.isNotEmpty == true ? damage.mfdDateOfBottle! : '-';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.conditionOfBottle?.isNotEmpty == true ? damage.conditionOfBottle! : '-';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.waterPercentage?.isNotEmpty == true ? damage.waterPercentage! : '-';

        rowIdx++;
        slNo++;
      }

      for (final damage in customerDamageList) {
        final dateStr = DateFormat('dd/MM/yyyy hh:mm a').format(damage.addedDate);
        final routeStaff = selectedTabIndex == 0
            ? (damage.routeNumber.isNotEmpty ? damage.routeNumber[0] : '-')
            : (damage.addedByName ?? 'Executive');

        String formattedRemarkDate = '-';
        if (damage.remarkAddedDate != null && damage.remarkAddedDate!.isNotEmpty) {
          final parsed = DateTime.tryParse(damage.remarkAddedDate!);
          if (parsed != null) {
            formattedRemarkDate = DateFormat('dd/MM/yyyy hh:mm a').format(parsed);
          } else {
            formattedRemarkDate = damage.remarkAddedDate!;
          }
        }

        final itemNames = damage.damageItems.isNotEmpty
            ? 'Filled 5 Gallon Bottles - ${damage.damageItems.map((e) => e['productName'] ?? '').where((n) => (n as String).isNotEmpty).join(', ')}'
            : 'Filled 5 Gallon Bottles';

        final customerCode = damage.customerData.customerCode.trim().isNotEmpty &&
                damage.customerData.customerCode != '-'
            ? damage.customerData.customerCode
            : (damage.customerData.customerId.trim().isNotEmpty
                ? damage.customerData.customerId
                : '-');
        final customerName = damage.customerData.customerName.trim().isNotEmpty
            ? damage.customerData.customerName
            : '-';

        int colIdx = 0;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = slNo;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = dateStr;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = routeStaff;
        if (!isVehicleCategory) {
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = customerName;
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = customerCode;
        }
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = 'Customer Damage';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = itemNames;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.filledFiveGallonBottle.toString();
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = formattedRemarkDate;
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.remarkAddedName ?? '-';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.areaOfDamage?.isNotEmpty == true ? damage.areaOfDamage! : '-';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.mfdDateOfBottle?.isNotEmpty == true ? damage.mfdDateOfBottle! : '-';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.conditionOfBottle?.isNotEmpty == true ? damage.conditionOfBottle! : '-';
        sheet.cell(CellIndex.indexByColumnRow(columnIndex: colIdx++, rowIndex: rowIdx)).value = damage.waterPercentage?.isNotEmpty == true ? damage.waterPercentage! : '-';

        rowIdx++;
        slNo++;
      }

      for (int i = 0; i < headers.length; i++) {
        sheet.setColWidth(i, 20);
      }

      final bytes = excel.encode();
      if (bytes != null) {
        String dateSuffix = '';
        if (startDate != null && endDate != null) {
          if (startDate!.year == endDate!.year &&
              startDate!.month == endDate!.month &&
              startDate!.day == endDate!.day) {
            dateSuffix = "_${DateFormat('dd-MM-yyyy').format(startDate!)}";
          } else {
            dateSuffix =
                "_${DateFormat('dd-MM-yyyy').format(startDate!)}_to_${DateFormat('dd-MM-yyyy').format(endDate!)}";
          }
        } else if (startDate != null) {
          dateSuffix = "_${DateFormat('dd-MM-yyyy').format(startDate!)}";
        }
        final fileName = "store_operator_damage_report$dateSuffix.xlsx";
        if (kIsWeb) {
          final blob = html.Blob(
            [bytes],
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          );
          final url = html.Url.createObjectUrlFromBlob(blob);
          html.AnchorElement(href: url)
            ..setAttribute("download", fileName)
            ..click();
          html.Url.revokeObjectUrl(url);
        } else {
          final dir = await getApplicationDocumentsDirectory();
          final file = File('${dir.path}/$fileName');
          await file.writeAsBytes(bytes);
        }

        if (context != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Damage Report Excel downloaded successfully"),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e, st) {
      debugPrint("Error exporting damage report: $e\n$st");
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to export Excel: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingExcel = false;
      notifyListeners();
    }
  }

  Future<void> exportDamageToPdf(
    List<VehicleDamageModel> vehicleDamageList,
    List<CustomerDamageModel> customerDamageList,
    int selectedTabIndex,
  ) async {
    final pdf = pw.Document();

    // Build all rows
    final List<List<String>> rows = [];

    for (int i = 0; i < vehicleDamageList.length; i++) {
      final damage = vehicleDamageList[i];
      final dateStr = DateFormat('dd/MM/yyyy hh:mm a').format(damage.addedDate);
      final routeStaff = selectedTabIndex == 0
          ? (damage.routeNumber.isNotEmpty ? damage.routeNumber[0] : '-')
          : (damage.addedByName ?? 'Executive');
      final itemNames = damage.damageItems
          .map((item) =>
              'Filled 5 Gallon Bottles - ${item.productName.replaceAll('Filled Damage Bottle - ', '')}')
          .join('\n');
      final itemQtys =
          damage.damageItems.map((item) => item.quantity.toString()).join('\n');

      rows.add([
        (i + 1).toString(),
        dateStr,
        routeStaff,
        'Vehicle Damage',
        itemNames,
        itemQtys,
      ]);
    }

    for (int i = 0; i < customerDamageList.length; i++) {
      final damage = customerDamageList[i];
      final dateStr = DateFormat('dd/MM/yyyy hh:mm a').format(damage.addedDate);
      final routeStaff = selectedTabIndex == 0
          ? (damage.routeNumber.isNotEmpty ? damage.routeNumber[0] : '-')
          : (damage.addedByName ?? 'Executive');

      rows.add([
        (vehicleDamageList.length + i + 1).toString(),
        dateStr,
        routeStaff,
        'Customer Damage',
        'Filled 5 Gallon Bottles',
        damage.filledFiveGallonBottle.toString(),
      ]);
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        build: (context) => [
          pw.Text('Damage Report',
              style:
                  pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 12),
          pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey400),
            columnWidths: {
              0: const pw.FixedColumnWidth(35),
              1: const pw.FixedColumnWidth(90),
              2: const pw.FixedColumnWidth(80),
              3: const pw.FixedColumnWidth(90),
              4: const pw.FlexColumnWidth(),
              5: const pw.FixedColumnWidth(50),
            },
            children: [
              // Header row
              pw.TableRow(
                decoration:
                    const pw.BoxDecoration(color: PdfColors.blueGrey700),
                children: [
                  'SL No',
                  'Date & Time',
                  selectedTabIndex == 0 ? 'Route' : 'Staff',
                  'Type',
                  'Damage Items',
                  'Quantity',
                ]
                    .map((h) => pw.Padding(
                          padding: const pw.EdgeInsets.all(6),
                          child: pw.Text(h,
                              style: pw.TextStyle(
                                  color: PdfColors.white,
                                  fontWeight: pw.FontWeight.bold,
                                  fontSize: 10)),
                        ))
                    .toList(),
              ),
              // Data rows
              ...rows.map((row) => pw.TableRow(
                    children: row
                        .map((cell) => pw.Padding(
                              padding: const pw.EdgeInsets.all(6),
                              child: pw.Text(cell,
                                  style: const pw.TextStyle(fontSize: 9)),
                            ))
                        .toList(),
                  )),
            ],
          ),
        ],
      ),
    );

    // final bytes = await pdf.save();
    // final blob = html.Blob([bytes]);
    // final url = html.Url.createObjectUrlFromBlob(blob);
    //
    // html.AnchorElement(href: url)
    //   ..setAttribute(
    //     "download",
    //     "Damage_Report_${DateTime.now().millisecondsSinceEpoch}.pdf",
    //   )
    //   ..click();
    //
    // html.Url.revokeObjectUrl(url);
  }

  Map<String, bool> isSavingRemarkMap = {};

  Future<bool> updateDamageRemark(
    String docId, {
    String remark = '',
    required String areaOfDamage,
    required String mfdDateOfBottle,
    required String conditionOfBottle,
    required String waterPercentage,
  }) async {
    isSavingRemarkMap[docId] = true;
    notifyListeners();
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String managerName = prefs.getString('staffName') ??
          prefs.getString('STAFF_NAME') ??
          prefs.getString('staffFirstName') ??
          '';
      final remarkDateStr =
          DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now());

      await db.collection('MARK_DAMAGE').doc(docId).update({
        'STORE_MANAGER_NAME': managerName,
        'REMARK_ADDED_BY_NAME': managerName,
        'DAMAGE_REMARK': remark,
        'REMARK_ADDED_DATE': remarkDateStr,
        'AREA_OF_DAMAGE': areaOfDamage,
        'MFD_DATE_OF_BOTTLE': mfdDateOfBottle,
        'CONDITION_OF_BOTTLE': conditionOfBottle,
        'WATER_PERCENTAGE': waterPercentage,
      });

      await fetchDamageData();
      return true;
    } catch (e) {
      debugPrint('Error updating damage remark: $e');
      return false;
    } finally {
      isSavingRemarkMap[docId] = false;
      notifyListeners();
    }
  }

  Future<void> initialize() async {
    await fetchRoutes();
    await fetchStaff();
    await fetchComplaintReasonProducts();
    await fetchDamageData();
  }
}

