import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Cashier(Web)/models/staff.dart';
import '../modal/damgeReportModel.dart';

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

      // Your fetching logic here
      final snapshot = await FirebaseFirestore.instance
          .collection('NOTIFICATIONS')
          .where("TYPE", isEqualTo: "LOW_STOCK").orderBy("NOTIFICATION_ADDED_TIME", descending: true).limit(100)
          .get();

      _notifications = snapshot.docs.map((doc) => doc.data()).toList();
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


  void addNotificationsToFireStore( Map<String, dynamic> data,String? regionId) {
    DateTime now = DateTime.now();
    String id = now.millisecondsSinceEpoch.toString();
    Map<String, dynamic> notificationData = {
      'ID': id,
      'TYPE':"LOW_STOCK",
      'STATUS':"NEW",
      'NOTIFICATION_ADDED_TIME':DateTime.now(),
      'NAME': data['NAME'],
      'PRODUCT_CATEGORY_ID': data['PRODUCT_CATEGORY_ID'],
      'PRODUCT_CATEGORY_NAME': data['PRODUCT_CATEGORY_NAME'],
      'PRODUCT_ID': data['PRODUCT_ID'],
      'PRODUCT_IMAGE': data['PRODUCT_IMAGE'],
      'MINIMUM_STOCK': data['MINIMUM_STOCK'],
      'STOCK': data['STOCK'],
      'REGION_ID':regionId,
    };
    FirebaseFirestore.instance
        .collection('NOTIFICATIONS').doc(id).set(notificationData);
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

      final snapshot = await FirebaseFirestore.instance
          .collection('NOTIFICATIONS')
          .where('NOTIFICATION_ADDED_BY', isEqualTo: 'ADMIN')
          // .where('NOTIFICATION_JOB_ROLE', isEqualTo: 'Store Manager')
          .where('NOTIFICATION_REGION_ID', arrayContains: savedRegionId)
          .orderBy('NOTIFICATION_ADDED_TIME', descending: true)
          .get();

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
        dateA = (a['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ?? DateTime.now();
      } else {
        dateA = (a['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ?? DateTime.now();
      }

      if (b['type'] == 'stock') {
        dateB = (b['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ?? DateTime.now();
      } else {
        dateB = (b['NOTIFICATION_ADDED_TIME'] as Timestamp?)?.toDate() ?? DateTime.now();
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
  final List<String> categoryOptions = ['All', 'Vehicle Damage', 'Customer Damage'];

  Future<void> fetchRoutes() async {
    try {
      _isLoadingRoutes = true;
      notifyListeners();

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? regionId = prefs.getString('staffRegionId');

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
  void setSelectedDate(DateTime? date) {
    _selectedDate = date;
    fetchDamageData();
  }
  void clearFilters() {
    _selectedRoute = null;
    _selectedStaff = null;
    _selectedCategory = 'All';
    _selectedDate = null;
    notifyListeners();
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
      query = query.where('ROUTE_NUMBER', arrayContains: _selectedRoute!.routeNo);
    }
    if (_selectedDate != null) {
      DateTime startOfDay = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
      );
      DateTime endOfDay = startOfDay.add(Duration(days: 1));

      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThan: endOfDay);
    }

    QuerySnapshot snapshot = await query.get();

    for (var doc in snapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      if (data.containsKey('DAMAGE_ITEMS') && !data.containsKey('FROM')) {
        if (_selectedCategory == 'All' || _selectedCategory == 'Vehicle Damage') {
          _vehicleDamageList.add(VehicleDamageModel.fromJson(data));
        }
      }
      else if (data.containsKey('FROM')) {
        String fromValue = data['FROM'] ?? '';
        if (fromValue == 'SALESMAN_REPLACE') {
          if (_selectedCategory == 'All' || _selectedCategory == 'Customer Damage') {
            _customerDamageList.add(CustomerDamageModel.fromJson(data));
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
      DateTime startOfDay = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
      );
      DateTime endOfDay = startOfDay.add(Duration(days: 1));

      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startOfDay)
          .where('ADDED_DATE', isLessThan: endOfDay);
    }

    QuerySnapshot snapshot = await query.get();

    for (var doc in snapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      if (data.containsKey('DAMAGE_ITEMS') && !data.containsKey('FROM')) {
        if (_selectedCategory == 'All' || _selectedCategory == 'Vehicle Damage') {
          _vehicleDamageList.add(VehicleDamageModel.fromJson(data));
        }
      }
      else if (data.containsKey('FROM')) {
        String fromValue = data['FROM'] ?? '';
        if (fromValue == 'SALES_EXECUTIVE_REPLACE') {
          if (_selectedCategory == 'All' || _selectedCategory == 'Customer Damage') {
            _customerDamageList.add(CustomerDamageModel.fromJson(data));
          }
        }
      }
    }
  }
  Future<void> initialize() async {
    await fetchRoutes();
    await fetchStaff();
    await fetchDamageData();
  }




}