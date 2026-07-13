import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../modalClass/modalClass.dart';

class SalesmanProvider_SalesManager with ChangeNotifier {
  //salesmen homescreen
  final FirebaseFirestore db = FirebaseFirestore.instance;
  /// customer home screen tabs
  String _selectedSalesMenCategory = "Pending";
  String get selectedSalesMenCategory => _selectedSalesMenCategory;

  final int _selectedSalesMenPageIndex = 0;
  int get selectedSalesMenPageIndex => _selectedSalesMenPageIndex;

  void setSalesMenCategory(String categoryn) {
    _selectedSalesMenCategory = categoryn;
    notifyListeners();
  }

  //pending List Card dropdown
  bool _isFloorListVisible1 = false;
  bool _isOrderListVisible2 = false;
  void _toggleOrderList() {
    _isOrderListVisible = !_isOrderListVisible;
  }

  void _toggleFloorList() {
    (_isFloorListVisible = !_isFloorListVisible);
  }

/********************* next ****************/
  String selectedCategory3 = "Customers";

  void onCategorySelected3(String category) {
    selectedCategory2 = category;
  }

  String selectedCategory2 = "Pending";

  void onCategorySelected(String category) {
    selectedCategory2 = category;
  }

  String _selectedCategory = "Dashboard"; // Default value

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify the UI of the change
  }

  String _selectedForsalesExeCustCategory = "My Referrals"; // Default value

  String get selectedForsalesExeCustCategory =>
      _selectedForsalesExeCustCategory;

  void selectForsalesExeCustCategory(String category) {
    _selectedForsalesExeCustCategory = category;
    notifyListeners(); // Notify the UI of the change
  }

  List<bool> _isExpandedList = List.filled(10, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];

  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  bool? isUpdateDeliveryTime;
  bool? is220mlselected;
  bool? is300mlselected;
  bool? is500mlselected;
  bool? showServiveAgreementUpdate;
  bool? isShowSearchList;
  void showSearchList() {
    isShowSearchList = true;
    notifyListeners();
  }

  void showEditButton() {
    isUpdateDeliveryTime = true;
    notifyListeners();
  }

  void showServiceAgreementUpdate() {
    showServiveAgreementUpdate = true;
    notifyListeners();
  }

  void select200ml() {
    is220mlselected = true;
    notifyListeners();
  }

  void unSelect200ml() {
    is220mlselected = false;
    notifyListeners();
  }

  void unSelect300ml() {
    is300mlselected = false;
    notifyListeners();
  }

  void unSelect500ml() {
    is500mlselected = false;
    notifyListeners();
  }

  void unSelect1L() {
    is1Lselected = false;
    notifyListeners();
  }

  void select300ml() {
    is300mlselected = true;
    notifyListeners();
  }

  void select500ml() {
    is500mlselected = true;
    notifyListeners();
  }

  void select1L() {
    is1Lselected = true;
    notifyListeners();
  }

  bool? is1Lselected;

  int _sale500mlCount = 1;

  int get sales500mlCount => _sale500mlCount;
  void increment500mlSale() {
    _sale500mlCount++;
    notifyListeners();
  }

  void decrement500mlSale() {
    if (_sale500mlCount > 0) {
      _sale500mlCount--;
      notifyListeners();
    }
  }

  int _sale220mlCount = 1;

  int get sales220mlCount => _sale220mlCount;
  void increment220mlSale() {
    _sale220mlCount++;
    notifyListeners();
  }

  void decrement220mlSale() {
    if (_sale220mlCount > 0) {
      _sale220mlCount--;
      notifyListeners();
    }
  }

  int _sale300mlCount = 1;

  int get sales300mlCount => _sale300mlCount;
  void increment300mlSale() {
    _sale300mlCount++;
    notifyListeners();
  }

  void decrement300mlSale() {
    if (_sale300mlCount > 0) {
      _sale300mlCount--;
      notifyListeners();
    }
  }

  int _sale1LCount = 1;

  int get sales1LCount => _sale1LCount;
  void increment1LSale() {
    _sale1LCount++;
    notifyListeners();
  }

  void decrement1LSale() {
    if (_sale1LCount > 0) {
      _sale1LCount--;
      notifyListeners();
    }
  }

  //linear progress

  bool _isFloorListVisible = false;
  bool _isOrderListVisible = false;

  bool get isFloorListVisible => _isFloorListVisible;
  bool get isOrderListVisible => _isOrderListVisible;

  void toggleFloorListVisibility() {
    _isFloorListVisible = !_isFloorListVisible;
    notifyListeners();
  }

  void toggleOrderListVisibility() {
    _isOrderListVisible = !_isOrderListVisible;
    notifyListeners();
  }

  // void toggleMode() {
  //   _selectedMode = _selectedMode == "Expand" ? "Compact" : "Expand";
  //   notifyListeners();
  // }

  int _saleCount = 5;

  int get saleCount => _saleCount;

  void incrementSale() {
    _saleCount++;
    notifyListeners();
  }

  void decrementSale() {
    if (_saleCount > 0) {
      _saleCount--;
      notifyListeners();
    }
  }

  int _facilityCount = 0;

  int get facilityCount => _facilityCount;

  void incrementfacility() {
    _facilityCount++;
    notifyListeners();
  }

  void decrementfacility() {
    if (_facilityCount > 0) {
      _facilityCount--;
      notifyListeners();
    }
  }

  DateTime _selectedDate = DateTime.now(); // Default to current date

  // Getter
  DateTime get selectedDate => _selectedDate;

  // Method to update the date
  void updateDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesReportFromDate; // Default to current date
  DateTime? _selectedSalesReportToDate;
  // Getter
  DateTime? get selectedSalesReportFromDate => _selectedSalesReportFromDate;
  DateTime? get selectedSalesReportToDate => _selectedSalesReportToDate;

  // Method to update the date
  void salesReportFromDate(DateTime? date) {
    _selectedSalesReportFromDate = date;
    notifyListeners();
  }

  void salesReportToDate(DateTime date) {
    _selectedSalesReportToDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesDetailsFromDate; // Default to current date

  // Getter
  DateTime? get selectedSalesDetailsFromDate => _selectedSalesDetailsFromDate;

  // Method to update the date
  void salesDetailsFromDate(DateTime? date) {
    _selectedSalesDetailsFromDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesDetailsToDate; // Default to current date

  DateTime? _selectedfromDate; // Default to current date

  // Getter
  DateTime? get selectedfromDate => _selectedfromDate;

  // Method to update the date
  void fromDate(DateTime? date) {
    _selectedfromDate = date;
    notifyListeners();
  }

  DateTime? _selectedToDate; // Default to current date

  // Getter
  DateTime? get selectedToDate => _selectedToDate;

  // Method to update the date
  void toDate(DateTime? date) {
    _selectedToDate = date;
    notifyListeners();
  }

  // Progress bars
  List<ProgressBarItem> _progressBars = [
    ProgressBarItem(percentage1: 50, percentage2: 30, percentage3: 20),
    ProgressBarItem(percentage1: 40, percentage2: 35, percentage3: 25),
    ProgressBarItem(percentage1: 60, percentage2: 20, percentage3: 20),
    ProgressBarItem(percentage1: 70, percentage2: 15, percentage3: 15),
    // ProgressBarItem(percentage1: 80, percentage2: 10, percentage3: 10),
  ];

  List<ProgressBarItem> get progressBars => _progressBars;

  void updateProgressBar(int index, ProgressBarItem item) {
    if (index >= 0 && index < _progressBars.length) {
      _progressBars[index] = item;
      notifyListeners();
    }
  }

  void addProgressBar(ProgressBarItem item) {
    _progressBars.add(item);
    notifyListeners();
  }

  void removeProgressBar(int index) {
    if (index >= 0 && index < _progressBars.length) {
      _progressBars.removeAt(index);
      notifyListeners();
    }
  }

  DateTime? selectedFromDateSalesManager;
  DateTime? selectedToDateSalesManager;

  Future<void> selectFromDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmanProvider_SalesManager>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedFromDateSalesManager,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedFromDateSalesManager) {
      dateProvider.salesManagerFromDate(picked); // Update the date via provider
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmanProvider_SalesManager>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDateSalesManager,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedToDateSalesManager) {
      dateProvider.salesManagerToDate(picked); // Update the date via provider
    }
  }

  void salesManagerFromDate(DateTime? date) {
    selectedFromDateSalesManager = date;
    notifyListeners();
  }

  void salesManagerToDate(DateTime? date) {
    selectedToDateSalesManager = date;
    notifyListeners();
  }
  double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  List<CustomerDetailsSalesManager> customersRefferalListSalesManager = [];
  Future<void> getCustomersDetailsReferralsSalesManager(String addedRegion, String addedName, String addedType) async {
    try {
      var snapshot = await db
          .collection("CUSTOMERS")
          .orderBy("CUSTOMER_ID", descending: true)
          .where('REGION', isEqualTo: addedRegion)
          .where('ADDED_BY_NAME', isEqualTo: addedName)
          .where('ADDED_ADMIN_TYPE', isEqualTo: addedType)
          .get();

      if (snapshot.docs.isNotEmpty) {
        print("Found ${snapshot.docs.length} customers.");
      ;
        customersRefferalListSalesManager.clear();

        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();
          print("Customer: ${data["CUSTOMER_NAME"]}, Phone: ${data["CUSTOMER_PHONE"]}");
          customersRefferalListSalesManager.add(CustomerDetailsSalesManager(
            customerId: data["CUSTOMER_ID"],
            customerCategoryName: data["CUSTOMER_CATEGORY"],
            customerCategoryId: data["CUSTOMER_CATEGORY_ID"],
            customerRoute: data["ROUTE"],
            customerName: data["CUSTOMER_NAME"],
            customerBachelor: data["BACHELOR"],
            existingCustomer: data["EXISTING_CUSTOMER"],
            customerMobileNumber: data["CUSTOMER_PHONE"],
            customerWhatsappNumber: data["WHATSAPP_NUMBER"],
            customerEmail: data["EMAIL"],
            customerLocation: data["LOCATION"],
            customerBuildingName: data["BUILDING_NAME"],
            customerBuildingNumber: data["BUILDING_NUMBER"],
            customerDeliveryDate: data["DELIVERY_DATE"],
            customerFloorNumber: data["FLOOR"],
            customerRoomNumber: data["ROOM"],
            customerBuildingLocation: data["BUILDING_LOCATION"],
            customerLatitude: _parseDouble(data["LATITUDE"]) ?? 0.0,
            customerLongitude: _parseDouble(data["LONGITUDE"]) ?? 0.0,
            customerStreetName: data["STREET_NAME"],
            customerMainRoad: data["MAIN_RODE"],
            customerLandmark: data["LANDMARK"],
            companyPhoneNumber: data["COMPANY_PHONE_NUMBER"],
            authorityName: data["AUTHORITY_NAME"],
            designation: data["DESIGNATION"],
            shopPhoneNumber: data["SHOP_PHONE_NUMBER"],
          ));

        }

        notifyListeners();
      } else {
        print("No customers found for the given criteria.");
      }
    } catch (e) {
      print("Error fetching customers1111: ${e.toString()}");
    }
  }

  ///for route
  final Set<int> _openDropdownIndices = {};

  Set<int> get openDropdownIndices => _openDropdownIndices;

  void toggleDropdown(int index) {
    if (_openDropdownIndices.contains(index)) {
      _openDropdownIndices.remove(index);
    } else {
      _openDropdownIndices.add(index);
    }
    notifyListeners();
  }

  bool isDropdownOpen(int index) {
    return _openDropdownIndices.contains(index);
  }

  ///for main
  int? expandedCardIndex;

  void toggleExpandedCard(int index) {
    if (expandedCardIndex == index) {
      expandedCardIndex = null; // Close the expanded card
    } else {
      expandedCardIndex = index; // Expand the selected card
    }
    notifyListeners();
  }

  bool isCardExpanded(int index) {
    return expandedCardIndex == index;
  }

  /// whatsApp Navigation Function

  Future<void> launchWhatsApp() async {
    try {
      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=917034756547");

      if (!await launchUrl(whatsappUri,
          mode: LaunchMode.externalNonBrowserApplication)) {
        // If WhatsApp app fails, try web version
        final Uri webWhatsappUri = Uri.parse('https://wa.me/917034756547');
        if (!await launchUrl(webWhatsappUri,
            mode: LaunchMode.externalApplication)) {
          throw 'Erorr';
        }
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  /// phone Navigation

  Future<void> launchPhoneDialer() async {
    try {
      final Uri phoneUri = Uri.parse("tel:+917994152461");
      if (!await launchUrl(phoneUri, mode: LaunchMode.externalApplication)) {
        throw 'Error launching phone dialer';
      }
    } catch (e) {
      print('Error:$e');
    }
  }

  /// Method to launch Google

  Future<void> launchGoogleMaps() async {
    const String googleMapsUrl = "https://www.google.com/maps";

    if (await canLaunch(googleMapsUrl)) {
      await launch(googleMapsUrl);
    } else {
      throw "Could not open the map.";
    }
  }
  Future<void> fetchTodayDeliveriesCount(String regionId,String routeNumber,DateTime startDate, DateTime endDate) async {

    totalCustomersCount=0;
    completedCustomersCount=0;
    cancelledCustomersCount=0;
    totalBottlesCount=0;
    totalCompletedBottlesCount=0;
    totalCancelledBottlesCount=0;
    totalPendingBottlesCount=0;
    totalPhoneOrders=0;
    completedPhoneOrders=0;
    cancelledPhoneOrders=0;

    String today = DateFormat('EEEE').format(startDate);
    final startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    final results = await Future.wait([
      db.collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where("DELIVERY_DAY", arrayContains: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .count()
          .get(),
      db.collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where("DELIVERY_DAY", arrayContains: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .aggregate(sum('DSR_BOTTLES'))
          .get(),

      // Query 3: Get customers for today
      db.collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .where("DELIVERY_DAY", arrayContains: today)
          .get(),

      // Query 4: Get bills for date range
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .get(),

      // Query 5: Get completed bottles count
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("STATUS", isEqualTo: "COMPLETED")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
          .get(),

      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("STATUS", isEqualTo: "CANCELLED")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .get(),

      // Query 7: Get cancelled bottles count
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("STATUS", isEqualTo: "CANCELLED")
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .aggregate(sum('DSR_BOTTLES'))
          .get(),
      db.collection("PHONE_ORDERS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .count()
          .get(),
      db.collection("PHONE_ORDERS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where("PHONE_ORDER_STATUS", isEqualTo: "COMPLETED")
          .count()
          .get(),
      db.collection("PHONE_ORDERS")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where("PHONE_ORDER_STATUS", isEqualTo: "CANCELLED")
          .count()
          .get(),

    ]);

    // Extract results with proper casting
    final customersCount = results[0] as AggregateQuerySnapshot;
    final totalBottleQuery = results[1] as AggregateQuerySnapshot;
    final querySnapshot = results[2] as QuerySnapshot;
    final billQuerySnapshot = results[3] as QuerySnapshot;
    final billCompletedBottleQuery = results[4] as AggregateQuerySnapshot;
    final cancelBillQuerySnapshot = results[5] as QuerySnapshot;
    final cancelBillCancelledBottleQuery = results[6] as AggregateQuerySnapshot;
    final totalPhoneOrderCount = results[7] as AggregateQuerySnapshot;
    final completedPhoneOrderCount = results[8] as AggregateQuerySnapshot;
    final cancelledPhoneOrderCount = results[9] as AggregateQuerySnapshot;
    totalPhoneOrders=totalPhoneOrderCount.count??0;
    completedPhoneOrders=completedPhoneOrderCount.count??0;
    cancelledPhoneOrders=cancelledPhoneOrderCount.count??0;
    // Process results
    totalCustomersCount = customersCount.count ?? 0;
    totalBottlesCount = totalBottleQuery.getSum('DSR_BOTTLES') ?? 0;

    List<Map<String, dynamic>> rawData = querySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      data['id'] = doc.id;
      return data;
    }).toList();

    // Helper map of rawData by customer ID
    final Map<String, Map<String, dynamic>> rawDataMap = {
      for (final item in rawData) (item['CUSTOMER_ID'] ?? '').toString(): item
    };

    // Add any completed billed customer to rawData if missing
    for (final doc in billQuerySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      if (!rawDataMap.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles = data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        final newItem = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
        rawDataMap[customerId] = newItem;
        rawData.add(newItem);
      }
    }

    // Add any cancelled billed customer to rawData if missing
    for (final doc in cancelBillQuerySnapshot.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final customerId = (data['CUSTOMER_ID'] ?? '').toString();
      if (customerId.isEmpty) continue;
      if (!rawDataMap.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        final dsrBottles = data['DSR_BOTTLES'] ?? data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        final newItem = {
          'id': customerId,
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
          'DSR_BOTTLES': dsrBottles,
        };
        rawDataMap[customerId] = newItem;
        rawData.add(newItem);
      }
    }

    totalCustomersCount = rawData.length;
    totalBottlesCount = rawData.fold<num>(0, (p, e) {
      final value = e['DSR_BOTTLES'];
      if (value is int) return p + value;
      if (value is double) return p + value;
      if (value is num) return p + value;
      return p;
    }).toDouble();

    List<String> billCustomerIds = billQuerySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      return (data["CUSTOMER_ID"] ?? "").toString();
    }).where((id) => id.isNotEmpty).toList();

    List<Map<String, dynamic>> filteredCustomers = rawData
        .where((customerData) => billCustomerIds.contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    /// cancelled
    List<Map<String, dynamic>> cancelRawData = List.from(rawData);

    List<String> cancelBillCustomerIds = cancelBillQuerySnapshot.docs.map((doc) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      return (data["CUSTOMER_ID"] ?? "").toString();
    }).where((id) => id.isNotEmpty).toList();

    List<Map<String, dynamic>> cancelFilteredCustomers = cancelRawData
        .where((customerData) => cancelBillCustomerIds.contains((customerData["CUSTOMER_ID"] ?? "").toString()))
        .toList();

    completedCustomersCount = filteredCustomers.length;
    totalCompletedBottlesCount = billCompletedBottleQuery.getSum('FILLED_FIVE_GALLON_BOTTLE') ?? 0;
    cancelledCustomersCount = cancelFilteredCustomers.length;
    totalCancelledBottlesCount = cancelBillCancelledBottleQuery.getSum('DSR_BOTTLES') ?? 0;

    totalPendingBottlesCount = rawData
        .where((e) =>
            !billCustomerIds.contains((e['CUSTOMER_ID'] ?? e['id'] ?? '').toString()) &&
            !cancelBillCustomerIds.contains((e['CUSTOMER_ID'] ?? e['id'] ?? '').toString()))
        .fold<double>(0.0, (p, e) {
      try {
        final value = e['DSR_BOTTLES'];
        if (value is num) return p + value.toDouble();
        if (value is String) return p + (double.tryParse(value) ?? 0.0);
      } catch (err) {
        print("Error parsing pending DSR_BOTTLES: $err");
      }
      return p;
    });

    notifyListeners();
    await fetchTodayOverViewForSalesMan(regionId,routeNumber,startDate,endDate);
    await fetchPetBottlesOverviewForSalesMan(regionId,routeNumber, selectedDate: startDate);

  }
  List<int>totalProgressItems=[];
  List<int>deliveredProgressItems=[];
  List<int>pendingProgressItems=[];
  List<int>cancelledProgressItems=[];
  int totalCustomersCount=0;
  int completedCustomersCount=0;
  int cancelledCustomersCount=0;
  double totalBottlesCount=0;
  double totalCompletedBottlesCount=0;
  double totalCancelledBottlesCount=0;
  double totalPendingBottlesCount=0;
  int totalPhoneOrders=0;
  int completedPhoneOrders=0;
  int cancelledPhoneOrders=0;
  int totalCancelledBottles=0;
  int totalBuildings = 0;
  int totalCancelledBuildings = 0;
  int totalDeliveredBuilding = 0;
  int totalPendingBuilding = 0;
  fetchTodayOverViewForSalesMan(String regionId,String routeNumber,DateTime startDate, DateTime endDate) async {
    totalCancelledBottles=0;

    totalBuildings = 0;
    totalCancelledBuildings = 0;
    totalPendingBuilding = 0;
    totalDeliveredBuilding = 0;
    totalPendingBottlesCount = 0;
    String today = DateFormat('EEEE').format(startDate);
    final startDateStr = "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    final endDateStr = "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    final results = await Future.wait([
      db.collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where("DELIVERY_DAY", arrayContains: today)
          .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .get(),
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where("STATUS", isEqualTo: "COMPLETED")
          .get(),
      db.collection("BILLS")
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startDateStr)
          .where('ADDED_BY_DATE', isLessThanOrEqualTo: endDateStr)
          .where("REGION_ID", isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNumber)
          .where("STATUS", isEqualTo: "CANCELLED")
          .get(),

    ]);

    final customersQuery = results[0];
    final completedBillsQuery = results[1];
    final cancelledBillsQuery = results[2];

    // Build a unified map of customer data
    final Map<String, Map<String, dynamic>> allCustData = {};
    for (final doc in customersQuery.docs) {
      final data = doc.data() as Map<String, dynamic>;
      allCustData[doc.id] = data;
    }

    for (final doc in completedBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!allCustData.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        allCustData[customerId] = {
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
        };
      }
    }
    for (final doc in cancelledBillsQuery.docs) {
      final data = doc.data() as Map<String, dynamic>?;
      if (data == null) continue;
      final customerId = data['CUSTOMER_ID'] as String?;
      if (customerId == null || customerId.isEmpty) continue;
      if (!allCustData.containsKey(customerId)) {
        final buildingId = data['BUILDING_ID'] as String? ?? '';
        final buildingName = data['BUILDING_NAME'] as String? ?? '';
        allCustData[customerId] = {
          'CUSTOMER_ID': customerId,
          'BUILDING_ID': buildingId,
          'BUILDING_NAME': buildingName,
        };
      }
    }

    final Set<String> uniqueBuildings = {};
    for (final data in allCustData.values) {
      final bid = data['BUILDING_ID'] as String?;
      if (bid != null && bid.isNotEmpty) {
        if (!uniqueBuildings.contains(bid)) {
          uniqueBuildings.add(bid);
          totalBuildings++;
        }
      }
    }

// Track unique completed building IDs
    final Set<String> uniqueCompletedBuildings = {};


    for (final doc in completedBillsQuery.docs) {
      final bid = doc.data()['BUILDING_ID'] as String?;
      if (bid != null && bid.isNotEmpty) {
        if (!uniqueCompletedBuildings.contains(bid)) {
          uniqueCompletedBuildings.add(bid);
          totalDeliveredBuilding++;
        }
      }
    }
    final Set<String> uniqueCancelledBuildings = {};


    for (final doc in cancelledBillsQuery.docs) {
      final bid = doc.data()['BUILDING_ID'] as String?;
      if (bid != null && bid.isNotEmpty) {
        if (!uniqueCancelledBuildings.contains(bid)) {
          uniqueCancelledBuildings.add(bid);
          totalCancelledBuildings++;
        }
      }
    }

    final Set<String> completedCustomerIds = completedBillsQuery.docs
        .map((doc) => (doc.data()['CUSTOMER_ID'] ?? '').toString())
        .where((id) => id.isNotEmpty)
        .toSet();

    final Set<String> cancelledCustomerIds = cancelledBillsQuery.docs
        .map((doc) => (doc.data()['CUSTOMER_ID'] ?? '').toString())
        .where((id) => id.isNotEmpty && !completedCustomerIds.contains(id))
        .toSet();

    totalDeliveredBuilding=totalDeliveredBuilding+totalCancelledBuildings;
    totalPendingBuilding=totalBuildings-totalDeliveredBuilding;
    totalProgressItems=[
      totalCustomersCount,
      totalBottlesCount.toInt(),
      totalPhoneOrders,
      totalPetBottles
    ];
    cancelledProgressItems=[
      cancelledCustomersCount,
      totalCancelledBottlesCount.toInt(),
      cancelledPhoneOrders,
      0
    ];
    deliveredProgressItems=[
      completedCustomersCount,
      totalCompletedBottlesCount.toInt(),
      completedPhoneOrders,0
    ];
    final pendingCustomers = totalCustomersCount - (completedCustomersCount + cancelledCustomersCount);
    
    final pendingBottles = allCustData.values
        .where((e) =>
            !completedCustomerIds.contains((e['CUSTOMER_ID'] ?? e['id'] ?? '').toString()) &&
            !cancelledCustomerIds.contains((e['CUSTOMER_ID'] ?? e['id'] ?? '').toString()))
        .fold<int>(0, (p, e) {
      try {
        final value = e['DSR_BOTTLES'];
        if (value is int) return p + value;
        if (value is double) return p + value.toInt();
        if (value is String) return p + (int.tryParse(value) ?? 0);
      } catch (err) {
        print("Error parsing pending DSR_BOTTLES: $err");
      }
      return p;
    });
    totalPendingBottlesCount = pendingBottles.toDouble();
    
    final pendingPhone = totalPhoneOrders - (completedPhoneOrders + cancelledPhoneOrders);

    pendingProgressItems = [
      pendingCustomers < 0 ? 0 : pendingCustomers,
      pendingBottles < 0 ? 0 : pendingBottles,
      pendingPhone < 0 ? 0 : pendingPhone,
      0
    ];
    print(pendingProgressItems.length);
    print(cancelledProgressItems.length);
    print(deliveredProgressItems.length);
    print("ert6y7u8io");
    notifyListeners();
  }
  int totalPetBottles = 0;
  fetchPetBottlesOverviewForSalesMan(String regionId,String routeNumber, {DateTime? selectedDate}) async {
    totalPetBottles = 0;
    final String today = DateFormat('EEEE').format(selectedDate ?? DateTime.now());
    final querySnap = await db
        .collection('CUSTOMERS')
        .where('REGION_ID', isEqualTo: regionId)
        .where('ROUTE_NUMBER', isEqualTo: routeNumber)
        .where('DELIVERY_DAY', arrayContains: today)
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
        .get();
    if (querySnap.docs.isEmpty) return 0;
    for (final doc in querySnap.docs) {
      final productsRaw = doc.data()['PRODUCTS'];
      if (productsRaw is! Map) continue;               // skip if malformed
      final products = Map<String, dynamic>.from(productsRaw);
      totalPetBottles += products.values
          .where((p) =>
      (p['CATEGORY'] as String).trim() == 'Pet Bottles' &&
          (p['PLAN'] as String).trim() == 'Weekly')
          .map((p) => p['QUANTITY'] as num? ?? 0)
          .fold<int>(0, (total, q) => total + q.toInt());
    }

    notifyListeners();
  }

}

// Progress bar item class
class ProgressBarItem {
  final double percentage1;
  final double percentage2;
  final double percentage3;

  ProgressBarItem({
    required this.percentage1,
    required this.percentage2,
    required this.percentage3,
  });
}
