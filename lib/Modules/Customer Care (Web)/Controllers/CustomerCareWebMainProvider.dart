import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:math' hide log;

import 'package:algoliasearch/algoliasearch.dart';
import 'package:cloud_firestore/cloud_firestore.dart' as firestore;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/mapProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTaskProviderNew.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/modals.dart';
import 'package:riviere/Modules/Salesman/models/ticketPendingModel.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
// import 'dart:html' as html;
import 'package:universal_html/html.dart' as html;

import '../../../Constants/myColors.dart';
import '../../../Models/ComplaintTypeModel.dart';
import '../../../Models/callBackModel.dart';
import '../../../Models/newProductModel.dart';
import '../../../Models/productModel.dart';
import '../../../add_customer.dart';
import '../../../utils/api_urls.dart';
import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Customer App/Models/myOrdersModel.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Sales Executive/models/buildingModel.dart' hide ProductClass;
import '../../SalesManager/modalClass/coupenModel.dart';
import '../../Store Operator/modals/staffDetails.dart';
import '../Widgets/Container/resultContainer.dart';
import '../Widgets/showDialogs/MarkVacation_showDialog.dart';
import '../modalClass/Ticket.dart';
import '../modalClass/activityModel.dart';
import '../modalClass/builidng_model.dart';
import '../modalClass/customerSearch.dart';
import '../modalClass/jobRoles.dart';
import '../modalClass/notificationModel.dart';
import '../modalClass/routeModel.dart';
import '../views/AdvancedSearch.dart';
import 'activityLogsProvider.dart';
import 'customer.dart';
import 'fcm_token_helper.dart';

// Mock DocumentSnapshot class for Algolia compatibility
class MockDocumentSnapshot implements DocumentSnapshot {
  final Map<String, dynamic> _data;

  MockDocumentSnapshot(this._data);

  @override
  Map<String, dynamic> data() => _data;

  @override
  dynamic get(Object field) => _data[field];

  @override
  dynamic operator [](Object field) => _data[field];

  @override
  bool get exists => _data.isNotEmpty;

  @override
  String get id => _data['objectID'] ?? '';

  @override
  DocumentReference get reference => throw UnimplementedError();

  @override
  SnapshotMetadata get metadata => throw UnimplementedError();
}

class CustomerCareWebMainProvider with ChangeNotifier {
  DateTime getUAEDateTime() {
    final now = DateTime.now().toUtc();
    return DateTime(
      now.year,
      now.month,
      now.day,
      now.hour + 4,
      now.minute,
      now.second,
      0,
      0,
    );
  }

  Timestamp getUAETimestamp() {
    return Timestamp.now();
  }

  /// Normalizes a picked calendar date to 08:00 UTC (12:00 PM UAE / 1:30 PM IST)
  /// so the same calendar day is preserved across both India and UAE timezones.
  DateTime? _normalizeCalendarDateForUtc(DateTime? dt) {
    if (dt == null) return null;
    return DateTime.utc(dt.year, dt.month, dt.day, 8, 0, 0);
  }

  /// Checks if a given date (DateTime, Timestamp, or String) is scheduled for today in UAE timezone
  bool isDateScheduledForToday(dynamic dateVal) {
    if (dateVal == null) return true;
    DateTime? dt;
    if (dateVal is DateTime) {
      dt = dateVal;
    } else if (dateVal is Timestamp) {
      dt = dateVal.toDate();
    } else if (dateVal is String) {
      dt = DateTime.tryParse(dateVal);
    }
    if (dt == null) return true;
    final uaeNow = getUAEDateTime();
    return dt.year == uaeNow.year &&
        dt.month == uaeNow.month &&
        dt.day == uaeNow.day;
  }

  bool isOutsideCooler = false;

  void toggleOutsideCooler(bool value) {
    isOutsideCooler = value;
    notifyListeners();
  }
  void clearServiceRequestOut() {

    isOutsideCooler = false;
    notifyListeners();
  }
  bool isReadOnly = false;

  void setReadOnly(bool value) {
    isReadOnly = value;
    notifyListeners();
  }

  bool isNewConnectionNavLoading = false;

  void setNewConnectionNavLoading(bool val) {
    isNewConnectionNavLoading = val;
    notifyListeners();
  }

  void notify() {
    notifyListeners();
  }

  String generateShortOrderNumber([String prefix = '']) {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    final suffix =
        List.generate(5, (index) => chars[random.nextInt(chars.length)]).join();
    return "$prefix$suffix";
  }

  CustomerCareWebMainProvider() {
    locationController.addListener(() {
      _selectedLocations = locationController.text;
    });
    buildingNameController.addListener(() {
      _selectedBuildingName = buildingNameController.text;
      if (buildingNameController.text.isEmpty) {
        _sectionNo = '';
      }
    });
    routeController.addListener(() {
      if (routeController.text.isEmpty) {
        _routeNo = '';
        _routeID = '';
        _selectedRoutes = '';
        clearAssignToSelectionsShiftLocation();
      }
    });
    if (kIsWeb) {
      getCustomerTypes();
      getRegionsForAdmin();
      getRouteDetails();

      /// asif commented
      // getCustomerData();
      // fetchInitialCustomers();
      // getCustomerPhoneOrder();
      // fetchData();
      // getCustomerStatusCounts();

      // getAllProducts("", "");
      getGreetingMessage();
      // fetchAllProducts();
      fetchRegions();
      getOffersForCC();
      getComplaintCategory();
      fetchJobRoles();
      _generateDateRangesForCurrentMonth();
      fetchComplaintTypes();
      getRegionsForAddNewCustomer();
      fetchReturnJobRoles();
      fetchComplaintCategories();
      // fetchCustomerCareStaffNames(); // Optimized: Lazily loaded when needed to minimize startup reads
      // getBuildingsByRegion('');
      // fetchTicketImage();
      initRecentSearches();
    }
  }

  // Helper function to safely parse int from dynamic values
  int _parseToInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) {
      final parsed = int.tryParse(value);
      if (parsed != null) return parsed;
      final parsedDouble = double.tryParse(value);
      if (parsedDouble != null) return parsedDouble.toInt();
    }
    return 0;
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;

// customer message controller...........
//   TextEditingController f = TextEditingController();
  TextEditingController tempCustomerMessageController = TextEditingController();
  TextEditingController tempRemarkController = TextEditingController();
  bool remarkSavedBool = false;

  void setRemarkSavedBool(bool val) {
    remarkSavedBool = val;
    notifyListeners();
  }

  final CustomerFormData customerFormData = CustomerFormData();

  FocusNode get routeFocus => customerFormData.routeFocus;

  List<Map<String, dynamic>> customers = [];

  // for Add Product DropDown.....

  bool _isDropdownVisible = false;

  bool get isDropdownVisible => _isDropdownVisible;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners();
  }

  String selectedSearchType = "";

  void setSearchType(String value) {
    selectedSearchType = value;
    searchController.clear();
    notifyListeners();
  }

  bool _isOrderDetailsVisible = false;

  bool get isOrderDetailsVisible => _isOrderDetailsVisible;

  void toggleOrderDetailsVisible() {
    _isOrderDetailsVisible = !_isOrderDetailsVisible;
    notifyListeners();
  }

  String regionForProductPriceChange = '';

  void updateRegionForProductPriceChange(String region) {
    regionForProductPriceChange = region;
    notifyListeners();
  }

  // Shift Delivery Days
  List<String> selectedShiftDeliveryDays = [];
  final List<String> weekDays = [
    'Sunday',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday'
  ];

  void toggleShiftDeliveryDay(String day) {
    if (selectedShiftDeliveryDays.contains(day)) {
      selectedShiftDeliveryDays.remove(day);
    } else {
      selectedShiftDeliveryDays.add(day);
    }
    notifyListeners();
  }

  void setShiftDeliveryDays(List<String> days) {
    selectedShiftDeliveryDays = List.from(days);
    notifyListeners();
  }

  void clearShiftDeliveryDays() {
    selectedShiftDeliveryDays.clear();
    notifyListeners();
  }

// delivery date picker.....
  DateTime? _selectedDate;

  DateTime? get selectedDate => _selectedDate;

  void updateDate(DateTime newDate) {
    _selectedDate = newDate;
    notifyListeners();
  }

  // payment type radio botton....
  int _radioSelected = 1; // Default selection
  String _radioVal = 'Cash';

  int get radioSelected => _radioSelected;

  String get radioVal => _radioVal;

  void setRadioSelection(int value, String label) {
    _radioSelected = value;
    _radioVal = label;
    if (label != 'Bank Transfer' && label != 'Payment Link') {
      phoneOrderAmountController.clear();
      phoneOrderReferenceCodeController.clear();
      selectedPhoneOrderImage = null;
      compressedImage = null;
    }
    notifyListeners();
  }

  // urgent order..........
  bool isUrgentOrderSelected = false;

  void toggleUrgentOrder() {
    isUrgentOrderSelected = !isUrgentOrderSelected;
    notifyListeners();
  }

  bool showAddOtherProducts = false;
  void toggleAddOtherProducts() {
    showAddOtherProducts = !showAddOtherProducts;
    notifyListeners();
  }

  void resetAddOtherProducts() {
    showAddOtherProducts = false;
    notifyListeners();
  }

  bool showRouteDropdown = false;

  void toggleRouteDropdown(bool value) {
    showRouteDropdown = value;
    notifyListeners();
  }

  bool isSameBuilding = false;

  void toggleSameBuilding(bool value) {
    isSameBuilding = value;
    notifyListeners();
  }

  // Reschedule date picker...........

  DateTime? selectedRescheduleDate;
  TextEditingController rescheduleMessageController = TextEditingController();

  Future<void> selectRescheduleDate(BuildContext context) async {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedRescheduleDate != null &&
              selectedRescheduleDate!.isAfter(DateTime.now())
          ? selectedRescheduleDate!
          : tomorrow,
      firstDate: tomorrow,
      lastDate: DateTime(9999),
    );

    if (picked != null && picked != selectedRescheduleDate) {
      selectedRescheduleDate = picked;
      notifyListeners();
    }
  }

  Future<void> selectCategoryListing() async {
    // thisPage.value = 'listing';
    _selectedCategory = 'All';
    // _currentPage = 1;

    // Execute fetch action for the selected category
    // await executeFetchAction(category, context);

    // Only notify listeners for ChangeNotifier properties, not ValueNotifier
    notifyListeners();
  }

  // Assign to check Box.......

  bool isSalesmanSelected = false;
  bool isSalesManagerSelected = false;
  bool isSalesExecutiveSelected = false;
  bool isBranchManagerSelected = false;
  bool isCallCenterSelected = false;

  void toggleSalesman(bool value) {
    isSalesmanSelected = value;
    notifyListeners();
  }

  void removeProduct(int index) {
    // Implement the logic to remove the product at the given index
    selectedProducts.removeAt(index);
    notifyListeners();
  }

  void toggleSalesManager(bool value) {
    isSalesManagerSelected = value;
    notifyListeners();
  }

  void toggleSalesExecutive(bool value) {
    isSalesExecutiveSelected = value;
    notifyListeners();
  }

  void toggleBranchManager(bool value) {
    isBranchManagerSelected = value;
    notifyListeners();
  }

  void toggleCallCenter(bool value) {
    isCallCenterSelected = value;
    notifyListeners();
  }

  DateTime? selectedServiceRequestDate =
      DateTime.now(); // Initialize with today's date

  void updateServiceRequestDate(DateTime newDate) {
    selectedServiceRequestDate = newDate;
    notifyListeners();
  }

  // Route selection for phone orders//////////////
  List<String> customerCareStaffNamesList = [];
  List<Map<String, dynamic>> phoneOrderRoutesList = [];
  String? selectedPhoneOrderRouteId;

  /// new loader..............
  bool _isLoadingRoutes = false;
  bool _isLoadingSalesManager = false;
  bool _isLoadingSalesExecutive = false;

  bool get isLoadingRoutes => _isLoadingRoutes;
  bool get isLoadingSalesManager => _isLoadingSalesManager;
  bool get isLoadingSalesExecutive => _isLoadingSalesExecutive;

  String? selectedPhoneOrderRegionId;
  String? selectedPhoneOrderRegionName;

  bool routesLoader = false;

  Future<void> fetchRoutesData(BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesData',
    );
    routesLoader = true;
    notifyListeners();
    try {
      QuerySnapshot snapshot = await db.collection("ROUTES").get();
      session.trackRead('ROUTES', 'get', snapshot.docs.length);
      print("📋 Fetched ${snapshot.docs.length} routes from ROUTES collection");

      phoneOrderRoutesList = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>?;

        return {
          'routeId': doc.id,
          'routeName': data?['ROUTE_NAME'] ??
              data?['routeName'] ??
              data?['name'] ??
              'Route ${doc.id}',
          'routeNumber': data?['ROUTE_NO'] ?? doc.id,
          'regionId': data?['REGION_ID'] ?? '',
          'regionName': data?['REGION_NAME'] ?? '',
        };
      }).toList();
      print("📋 Final routes list: ${phoneOrderRoutesList.length} routes");
      routesLoader = false;

      notifyListeners();
    } catch (e) {
      print('❌ Error fetching routes: $e');
      routesLoader = false;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  double getCount(int index) {
    if (index >= 0 && index < selectedProductsForCC.length) {
      return selectedProductsForCC[index].quantity;
    }
    return 1.0;
  }

  List<SelectedProduct> get selectedProducts =>
      selectedProductsForCC; // Ensure they reference the same data
  void increment(int index) {
    if (index >= 0 && index < selectedProductsForCC.length) {
      // Update quantity logic
      selectedProductsForCC[index].quantity += 1.0;
      selectedProductsForCC[index].proQuantity.text =
          getCount(index).toStringAsFixed(1);
      notifyListeners();
    }
  }

  void decrement(int index) {
    if (index >= 0 && index < selectedProductsForCC.length) {
      // Update quantity logic
      if (selectedProductsForCC[index].quantity > 1.0) {
        selectedProductsForCC[index].quantity -= 1.0;
        selectedProductsForCC[index].proQuantity.text =
            getCount(index).toStringAsFixed(1);
        notifyListeners();
      }
    }
  }

  // void updateQuantity(int index, double newQuantity) {
  //   // store the numeric value somewhere if needed
  //   selectedProducts[index].quantity =
  //       newQuantity; // <-- Keep numeric storage separate
  //   notifyListeners();
  // }

  void updateQuantity(int index, double newQuantity) {
    // store the numeric value somewhere if needed
    selectedProducts[index].quantity =
        newQuantity; // <-- Keep numeric storage separate
    notifyListeners();
  }

  void setQuantityToOne(int index) {
    if (index >= 0 && index < selectedProductsForCC.length) {
      selectedProductsForCC[index].quantity = 1.0;
      selectedProductsForCC[index].proQuantity.text = "1.0";
      notifyListeners();
    }
  }

  void setAllQuantitiesToOne() {
    for (var product in selectedProductsForCC) {
      product.quantity = 1.0;
      product.proQuantity.text = "1.0";
    }
    notifyListeners();
  }

  // customer selected Product..........
  // List<SelectedProduct> selectedProducts = [];
  void clearselectedProducts() {
    for (var product in selectedProducts) {
      product.proQuantity.dispose();
    }
    selectedProducts.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    clearselectedProducts();
    disposeReturnControllers();
    super.dispose();
  }

  void clearSelectedImage() {
    selectedServiceImage = null;
    selectedReturnProductImage = null;
    selectedNewConnectionImage = null;
    selectedOtherCallImage = null;
    selectedTicetImage = null;
    selectedShiftLocationImage = null;
    selectedPhoneOrderImage = null;
    compressedImage = null;

    notifyListeners();
  }

  void addProductToOrder(
      String id, String name, String category, AdminProvider adminProvider) {
    String price = '0.0';
    int productIndex = -1;

    if (category == 'Accessories') {
      productIndex = adminProvider.accessoriesNames.indexOf(name);
      if (productIndex != -1 &&
          productIndex < adminProvider.accessoriesLocationPrices.length) {
        price = adminProvider
            .accessoriesLocationPrices[productIndex].dubai.offerPrice;
      }
    } else if (category == 'Pet Bottles') {
      productIndex = adminProvider.petBottlesNames.indexOf(name);
      if (productIndex != -1 &&
          productIndex < adminProvider.petBottlesLocationPrices.length) {
        price = adminProvider
            .petBottlesLocationPrices[productIndex].dubai.offerPrice;
      }
    } else if (category == 'Coupons') {
      price = '0.0';
    }

    int existingIndex = selectedProducts.indexWhere((product) =>
        product.productName == name && product.productCategory == category);

    if (existingIndex != -1) {
      selectedProducts[existingIndex].quantity++;
      // _counters[existingIndex]++;
    } else {
      selectedProducts.add(SelectedProduct(
        productID: id,
        productName: name,
        productCategory: category,
        price: price,
      ));
      // _counters[selectedProducts.length - 1] = 1;
    }

    notifyListeners();
  }

  bool isCoupenProductSelected(String productId) {
    if (productId.isEmpty) return false;

    final selectedIds = selectedProductsForCC.map((e) => e.productID).toList();
    print('Checking productId: $productId against selected: $selectedIds');

    return selectedProductsForCC.any((item) => item.productID == productId);
  }

  Future<void> changePendingTaskStatus(String docId) async {
    await db.collection('CUSTOMER_CARE_LOGS').doc("PHORD$docId").update({
      'CUSTOMER_STATUS': 'COMPLETED',
      'PHONE_ORDER_STATUS': 'COMPLETED',
    });
    notifyListeners();
  }

  /// activities web tab call type list

  int selectedTabIndex = 0;

  final List<Map<String, dynamic>> tabOptions = [
    {
      'label': 'All',
      'Image': 'assets/icons/all.png',
      'tab': 'ALL',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchTicketCounts();
        carePro.fetchInitalActivities("ALL");
        carePro.fetchAllActivitiesCount();
      }, // Replace with actual function
    },
    {
      'label': 'Tickets Raised',
      'Image': 'assets/web/icons/ticketRaiseBlackColor.png',
      'tab': 'TICKET',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchTicketCounts();
        carePro.fetchInitalActivities("TICKET");
        carePro.fetchAllActivitiesTicketRaisedCount();
      }, // Replace with actual function
    },
    {
      'label': 'Phone Orders',
      'Image': 'assets/web/icons/phoneoRDERbLACKcOLOR.png',
      'tab': 'PHONEORDER',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesPhoneOrderCount();
        carePro.fetchInitalActivities("PHONEORDER");
      },
    },
    {
      'label': 'Location Shifted',
      'Image': 'assets/web/icons/locationShiftedBlbColor.jpg',
      'tab': 'SHIFT_LOCATION',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesLocationShiftedCount();
        carePro.fetchInitalActivities("SHIFT_LOCATION");
      },
    },
    {
      'label': 'On vacation',
      'Image': 'assets/web/icons/onVactionBlkColor.jpg',
      'tab': 'MARK VACATION',
      'action': (CustomerCareWebMainProvider carePro) {
        print("ithabeeeeee");
        // carePro.fetchActivityRegions();
        carePro.fetchInitalActivities("MARK VACATION");
      },
    },
    // {
    //   'label': 'Split Account',
    //   'Image': 'assets/web/icons/splitAcountBlkColor.png',
    //   'tab': 'SPLIT_ACCOUNT',
    //   'action': (CustomerCareWebMainProvider carePro) {
    //     carePro.fetchActivityRegions();
    //     carePro.fetchInitalActivities("SPLIT_ACCOUNT");
    //   },
    // },
    {
      'label': 'Return Product',
      'Image': 'assets/icons/return_product_img.png',
      'tab': 'PRODUCT RETURN',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesReturnProductCount();

        carePro.fetchInitalActivities("PRODUCT RETURN");
      },
    },
    {
      'label': 'Other',
      'Image': 'assets/web/icons/otherIconBlkColor.png',
      'tab': 'OTHERCALL',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesOtherCount();
        carePro.fetchInitalActivities("OTHERCALL");
      },
    },
    {
      'label': 'New Connection',
      'Image': 'assets/icons/newCustomerBlkColor.png',
      'tab': 'NEW_CONNECTION',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllNewConnectionCount();

        carePro.fetchInitalActivities("NEW_CONNECTION");
      },
    },
    {
      'label': 'Service Request',
      'Image': 'assets/web/icons/serviceBlKcOLORIcons.jpg',
      'tab': 'SERVICE_REQUEST',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesServiceRequestCount();
        carePro.fetchInitalActivities("SERVICE_REQUEST");
      },
    },
    {
      'label': 'New Customer',
      'Image': 'assets/web/icons/newCusBlkColor.jpg',
      'tab': 'NEW CUSTOMER',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesNewCustomerCount();
        carePro.fetchInitalActivities("NEW CUSTOMER");
      },
    },
    {
      'label': 'Existing Customer',
      'Image': 'assets/web/icons/personBlkColor.jpg',
      'tab': 'EXISTING CUSTOMER',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchInitalActivities("EXISTING CUSTOMER");
      },
    },
  ];

  // selected Product add.........

  bool addCustomerPhoneOrderLoading = false;

  bool phoneOrderLoading = false;

  void togglePhoneOrderLoading(bool value) {
    phoneOrderLoading = value;
    notifyListeners();
  }

  Future<void> addCustomerPhoneOrder(
      bool isEdit,
      String docID,
      String customerId, // ✅ MUST USE THIS
      BuildContext context,
      String routeId,
      int cusDsrBottles,
      {bool isEditDetails = false,
      String customerCode = '',
      String routeNo = '',
      bool isReassign = false,
      String assignedRegion = '',
      String assignedRegionId = ''}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addCustomerPhoneOrder',
    );
    if (!context.mounted) return;

    final sw = Stopwatch()..start();
    print("⏱️ [addCustomerPhoneOrder] START (isEdit: $isEdit, docID: $docID)");

    addCustomerPhoneOrderLoading = true;
    notifyListeners();

    try {
      final activityLogsPro =
          Provider.of<ActivityLogsProvider>(context, listen: false);
      final pendingTasksProvider =
          Provider.of<PendingTasksProvider>(context, listen: false);
      final prefs = await SharedPreferences.getInstance();
      final db = FirebaseFirestore.instance;
      print(
          "⏱️ [addCustomerPhoneOrder] SharedPreferences & setup: ${sw.elapsedMilliseconds} ms");

      final selectedJobRoll = fetchPhoneOrderJobRolesList.firstWhere(
        (role) => role.isJobRollSelected,
        orElse: () => JobRolls(
          isJobRollSelected: false,
          jobRollID: '',
          jobRollName: 'No Role',
        ),
      );

      final designationID = prefs.getString('Designation_id') ?? 'Unknown';
      final forwardedById = prefs.getString('id') ?? 'Unknown';
      final forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      final adminType = prefs.getString('Designation') ?? 'Unknown';

      print(designationID);
      print(selectedJobRoll.jobRollID);
      print("777777777777777777 $isEdit  docID= $docID");

      String now_milli = DateTime.now().millisecondsSinceEpoch.toString();

      final phoneOrderId = isEdit ? docID : "CCE_PHORD$now_milli";
      final now = getUAEDateTime();

      final formattedDate = selectedDate != null
          ? DateFormat('dd/MM/yy').format(selectedDate!)
          : '';

      /// ✅ FIX: USE customerId PARAMETER
      final targetCusId = customerId.isNotEmpty
          ? customerId
          : activityLogsPro.selectedCustomerID;

      final customerDocFuture = db
          .collection('CUSTOMERS')
          .doc(targetCusId)
          .get();

      final oldDocFuture =
          isEdit ? db.collection('PHONE_ORDERS').doc(phoneOrderId).get() : null;

      final customerDoc = await customerDocFuture;
      session.trackRead('CUSTOMERS', 'get', 1);
      final customerData = customerDoc.data() ?? {};
      print(
          "⏱️ [addCustomerPhoneOrder] Customer doc fetched: ${sw.elapsedMilliseconds} ms");

      /// -------- OLD PRODUCTS (FOR EDIT) --------
      Map<String, dynamic> oldProducts = {};
      Map<String, dynamic>? oldDocData;
      if (isEdit && oldDocFuture != null) {
        final oldDoc = await oldDocFuture;
        session.trackRead('PHONE_ORDERS', 'get', 1);
        oldDocData = oldDoc.data();
        oldProducts = (oldDocData?['PRODUCTS'] as Map<String, dynamic>?) ?? {};

        // Also try to get from CUSTOMER_CARE_LOGS if not found in PHONE_ORDERS
        if (oldDocData == null || !oldDoc.exists) {
          final careLogsDoc =
              await db.collection('CUSTOMER_CARE_LOGS').doc(phoneOrderId).get();
          session.trackRead('CUSTOMER_CARE_LOGS', 'get', 1);
          if (careLogsDoc.exists) {
            oldDocData = careLogsDoc.data();
            oldProducts =
                (oldDocData?['PRODUCTS'] as Map<String, dynamic>?) ?? {};
          }
        }
        print(
            "⏱️ [addCustomerPhoneOrder] Edit old doc fetched: ${sw.elapsedMilliseconds} ms");
      }

      /// -------- ASSIGNED REGION & ASSIGNED REGION ID RESOLUTION --------
      String effectiveAssignedRegion = assignedRegion;
      String effectiveAssignedRegionId = assignedRegionId;

      if (effectiveAssignedRegion.isEmpty || effectiveAssignedRegionId.isEmpty) {
        if (selectedJobRoll.jobRollName == 'Route' ||
            (selectedAgents.isEmpty && selectedExecutive.isEmpty)) {
          final assignedRoute = (selectedPhoneOrderRouteId != null &&
                  selectedPhoneOrderRouteId!.isNotEmpty)
              ? selectedPhoneOrderRouteId!
              : (routeNo.isNotEmpty
                  ? routeNo
                  : (customerData['ROUTE_NUMBER']?.toString() ?? ''));

          if (effectiveAssignedRegion.isEmpty &&
              selectedPhoneOrderRegionName != null &&
              selectedPhoneOrderRegionName!.isNotEmpty) {
            effectiveAssignedRegion = selectedPhoneOrderRegionName!;
          }
          if (effectiveAssignedRegionId.isEmpty &&
              selectedPhoneOrderRegionId != null &&
              selectedPhoneOrderRegionId!.isNotEmpty) {
            effectiveAssignedRegionId = selectedPhoneOrderRegionId!;
          }

          if (effectiveAssignedRegion.isEmpty ||
              effectiveAssignedRegionId.isEmpty) {
            final matchedRoute = phoneOrderRoutesList.firstWhere(
              (r) =>
                  r['routeNumber']?.toString() == assignedRoute ||
                  r['routeId']?.toString() == assignedRoute,
              orElse: () => <String, dynamic>{},
            );
            if (matchedRoute.isNotEmpty) {
              if (effectiveAssignedRegion.isEmpty) {
                effectiveAssignedRegion =
                    matchedRoute['regionName']?.toString() ?? '';
              }
              if (effectiveAssignedRegionId.isEmpty) {
                effectiveAssignedRegionId =
                    matchedRoute['regionId']?.toString() ?? '';
              }
            }
          }

          if (effectiveAssignedRegion.isEmpty ||
              effectiveAssignedRegionId.isEmpty) {
            try {
              if (routeId.isNotEmpty) {
                final rDoc = await db.collection('ROUTES').doc(routeId).get();
                session.trackRead('ROUTES', 'get', 1);
                if (rDoc.exists) {
                  final rData = rDoc.data() as Map<String, dynamic>?;
                  if (effectiveAssignedRegion.isEmpty) {
                    effectiveAssignedRegion =
                        rData?['REGION_NAME']?.toString() ?? '';
                  }
                  if (effectiveAssignedRegionId.isEmpty) {
                    effectiveAssignedRegionId =
                        rData?['REGION_ID']?.toString() ?? '';
                  }
                }
              }
              if ((effectiveAssignedRegion.isEmpty ||
                      effectiveAssignedRegionId.isEmpty) &&
                  assignedRoute.isNotEmpty) {
                final q = await db
                    .collection('ROUTES')
                    .where('ROUTE_NO', isEqualTo: assignedRoute)
                    .limit(1)
                    .get();
                session.trackRead('ROUTES', 'get', q.docs.length);
                if (q.docs.isNotEmpty) {
                  final rData = q.docs.first.data() as Map<String, dynamic>?;
                  if (effectiveAssignedRegion.isEmpty) {
                    effectiveAssignedRegion =
                        rData?['REGION_NAME']?.toString() ?? '';
                  }
                  if (effectiveAssignedRegionId.isEmpty) {
                    effectiveAssignedRegionId =
                        rData?['REGION_ID']?.toString() ?? '';
                  }
                }
              }
            } catch (e) {
              print("Error fetching route region in addCustomerPhoneOrder: $e");
            }
          }
        } else {
          // Assigned to staff (Sales Manager / Sales Executive)
          Callbackmodel? targetStaff;
          if (selectedAgents.isNotEmpty) {
            targetStaff = selectedAgents.first;
          } else if (selectedExecutive.isNotEmpty) {
            targetStaff = selectedExecutive.first;
          }

          if (targetStaff != null) {
            if (effectiveAssignedRegion.isEmpty &&
                targetStaff.staffRegion.isNotEmpty) {
              effectiveAssignedRegion = targetStaff.staffRegion;
            }
            if (effectiveAssignedRegionId.isEmpty &&
                targetStaff.staffRegionId.isNotEmpty) {
              effectiveAssignedRegionId = targetStaff.staffRegionId;
            }

            if (effectiveAssignedRegion.isEmpty ||
                effectiveAssignedRegionId.isEmpty) {
              try {
                final staffDoc = await db
                    .collection('STAFF_DETAILS')
                    .doc(targetStaff.agentID)
                    .get();
                session.trackRead('STAFF_DETAILS', 'get', 1);
                if (staffDoc.exists) {
                  final sData = staffDoc.data() as Map<String, dynamic>;
                  if (effectiveAssignedRegion.isEmpty) {
                    if (sData['STAFF_REGION'] is List) {
                      final list = sData['STAFF_REGION'] as List;
                      effectiveAssignedRegion =
                          list.isNotEmpty ? list.first.toString() : '';
                    } else {
                      effectiveAssignedRegion =
                          sData['STAFF_REGION']?.toString() ?? '';
                    }
                  }
                  if (effectiveAssignedRegionId.isEmpty) {
                    if (sData['STAFF_REGION_ID'] is List) {
                      final list = sData['STAFF_REGION_ID'] as List;
                      effectiveAssignedRegionId =
                          list.isNotEmpty ? list.first.toString() : '';
                    } else {
                      effectiveAssignedRegionId =
                          sData['STAFF_REGION_ID']?.toString() ?? '';
                    }
                  }
                }
              } catch (e) {
                print("Error fetching staff region in addCustomerPhoneOrder: $e");
              }
            }
          }
        }
      }

      // Preserve on edit if still empty
      if (isEdit && oldDocData != null) {
        if (effectiveAssignedRegion.isEmpty &&
            oldDocData['ASSIGNED_REGION'] != null) {
          effectiveAssignedRegion = oldDocData['ASSIGNED_REGION'].toString();
        }
        if (effectiveAssignedRegionId.isEmpty &&
            oldDocData['ASSIGNED_REGION_ID'] != null) {
          effectiveAssignedRegionId = oldDocData['ASSIGNED_REGION_ID'].toString();
        }
      }

      // Fallback to customer's own region if not resolved
      if (effectiveAssignedRegion.isEmpty) {
        effectiveAssignedRegion = customerData['REGION']?.toString() ?? '';
      }
      if (effectiveAssignedRegionId.isEmpty) {
        effectiveAssignedRegionId = customerData['REGION_ID']?.toString() ?? '';
      }

      Map<String, Map<String, dynamic>> convertProductsToMap(
          List<SelectedProduct> products) {
        return {
          for (var p in products)
            p.productID!: {
              'NAME': p.productName,
              'PRICE': p.productPrice,
              'TOTAL_PRICE': p.priceForFirebase,
              'CATEGORY': p.productCategory,
              'QUANTITY': p.quantity,
            }
        };
      }

      List<String> convertProductsId(List<SelectedProduct> products) =>
          products.map((p) => p.productID!).toList();
      // -- Calculate Five Gallon Bottles total
      int fiveGallonBottles = selectedProductsForCC
          .where((p) =>
              (p.productName ?? '').toLowerCase().trim() ==
              'filled five gallon bottle')
          .fold(0, (total, product) {
        try {
          return total +
              (double.tryParse(product.proQuantity.text)?.toInt() ?? 0);
        } catch (_) {
          return total;
        }
      });
      // -- Prefixes for search
      Set<String> prefixes = {};
      void addPrefixes(String str) {
        String lowerStr = str.toLowerCase();
        for (int i = 1; i <= lowerStr.length; i++) {
          prefixes.add(lowerStr.substring(0, i));
        }
      }

      final effectiveCusCode = (customerData['CUSTOMER_CODE'] != null &&
              customerData['CUSTOMER_CODE'].toString().isNotEmpty)
          ? customerData['CUSTOMER_CODE'].toString()
          : customerCode;

      // -- Customer Email, WhatsApp, and Salesman
      String emailVal =
          (customerData['EMAIL_ID'] ?? customerData['EMAIL'] ?? '').toString();
      String whatsappVal = (customerData['CUSTOMER_WHATSAP'] ??
              customerData['WHATSAPP_NUMBER'] ??
              '')
          .toString();
      String salesmanVal = (customerData['STAFF_NAME'] ??
              customerData['SALESMAN_NAME'] ??
              customerData['SALESMAN'] ??
              '')
          .toString();

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes(effectiveCusCode);
      addPrefixes(effectiveCusCode.toLowerCase());
      addPrefixes(phoneOrderId.toLowerCase());
      addPrefixes(targetCusId.toLowerCase());

      final newProducts = convertProductsToMap(selectedProductsForCC);

      final Map<String, dynamic> phoneOrderData = {
        'ORDER_NUMBER': isEdit
            ? (oldDocData?['ORDER_NUMBER'] ?? generateShortOrderNumber('PH'))
            : generateShortOrderNumber('PH'),
        'DELIVERY_DATE': formattedDate,
        'EFFECTIVE_DATE': _normalizeCalendarDateForUtc(selectedDate),
        'NOTIFICATION_SENT': isDateScheduledForToday(selectedDate),
        'PHONE_ORDER_PAYMENT_STATUS': "PENDING",
        'DELIVERY_DATE_MILLIES': _normalizeCalendarDateForUtc(selectedDate),
        'ORDER_BY_DATE': selectedDate ?? now,
        'ORDER_BY_DATE_MILLI': (selectedDate ?? now).millisecondsSinceEpoch,
        'PRODUCTS': newProducts,
        'PRODUCTS_IDS': convertProductsId(selectedProductsForCC),
        'GRAND_TOTAL': selectedProductsForCC.fold(
            0.0, (sum, p) => sum + p.priceForFirebase),
        "FIVE_GALLON_BOTTLE": fiveGallonBottles,
        // -- Document/urgent
        'DOCUMENT_IMAGE': '',
        'URGENT_ORDER': isUrgentOrderSelected ? 'Yes' : 'No',
        'PAYMENT_TYPE': _radioVal,
        'CUSTOMER_MESSAGE': messageController.text,
        'REFERENCE_CODE': phoneOrderReferenceCodeController.text.trim().toUpperCase(),
        // -- Assignment
        'ASSIGNED_TO': selectedJobRoll.jobRollName,
        // 'ASSIGNED_ROUTE': (selectedAgents.isEmpty ||selectedExecutive.isEmpty) ? routeId : '',
        'ASSIGNED_STAFF_ID': selectedAgents.isNotEmpty
            ? selectedAgents.map((a) => a.agentID).toList()
            : selectedExecutive.map((a) => a.agentID).toList(),
        "ASSIGNED_STAFF_NAME": selectedJobRoll.jobRollName == 'Route'
            ? []
            : (selectedAgents.isNotEmpty
                ? selectedAgents.map((a) => a.agentName).toList()
                : (selectedExecutive.isNotEmpty
                    ? selectedExecutive.map((a) => a.agentName).toList()
                    : (salesmanVal.isNotEmpty ? [salesmanVal] : []))),
        'ASSIGNED_REGION': effectiveAssignedRegion,
        'ASSIGNED_REGION_ID': effectiveAssignedRegionId,
        'STAFF_NAME': salesmanVal,
        'SALESMAN_NAME': salesmanVal,
        'SALESMAN': salesmanVal,
        'ADDED_ADMIN_TYPE': adminType,
        'ORDER_TIME': now,
        'CALL_TYPE': 'PHONEORDER',
        'CALL_TYPE_STATUS': 'PENDING',
        'PHONE_ORDER_DELIVERY_DATE': _normalizeCalendarDateForUtc(selectedDate),

        // -- Customer details
        'CUSTOMER_ID': targetCusId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'REGION_ID': customerData['REGION_ID'] ?? '',
        'CUSTOMER_PRICE': _parseToInt(customerData['CUSTOMER_PRICE']),
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? [],
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'WHATSAPP_NUMBER': whatsappVal,
        'CUSTOMER_WHATSAP': whatsappVal,
        'EMAIL': emailVal,
        'EMAIL_ID': emailVal,
        'REGION': customerData['REGION'] ?? '-',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'LOCATION': customerData['LOCATION'] ?? '',
        'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '',
        'STREET_NAME': customerData['STREET_NAME'] ?? '',
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'LAND_MARK': customerData['LAND_MARK'] ?? '',
        'CUSTOMER_CODE': effectiveCusCode,

        'ADDED_BY_NAME': forwardedByName,
        'ORDER_BY_NAME': forwardedByName,
        'BOOKING_AGENT': forwardedByName,
        'BOOKING_AGENT_ID': forwardedById,

        'FORWARDED_BY_ID': forwardedById,
        'ID': phoneOrderId,
        'DOC_ID': phoneOrderId,
        'PHONE_ORDER_ID': phoneOrderId,
        'CUSTOMER_STATUS': customerData['CUSTOMER_STATUS'],
        'PHONE_ORDER_STATUS': 'PENDING',
        'CUSTOMER_CARE_ID': phoneOrderId,
        'CUSTOMER_LOGS_ID': phoneOrderId,
        'FROM_WHERE': "CUSTOMER_CARE",
        'DSR_BOTTLES': cusDsrBottles,
        'VIEWED_BY': null,
        'SEARCHABLE_FIELD': prefixes.toList(),
        'SELECTED_CHANNEL': selectedActionLabel,
      };

      if (_radioVal == "Bank Transfer") {
        phoneOrderData['BANK_TRANSFER_AMOUNT'] =
            phoneOrderAmountController.text.isNotEmpty ||
                    phoneOrderAmountController.text != ""
                ? int.parse(phoneOrderAmountController.text)
                : 0;
        if (!isEdit) {
          phoneOrderData['BANK_TRANSFER_STATUS'] = 'PENDING';
        } else {
          phoneOrderData['BANK_TRANSFER_STATUS'] =
              oldDocData?['BANK_TRANSFER_STATUS'] ?? 'PENDING';
        }
      } else if (_radioVal == "Payment Link") {
        phoneOrderData['PAYMENT_LINK_AMOUNT'] =
            phoneOrderAmountController.text.isNotEmpty ||
                    phoneOrderAmountController.text != ""
                ? int.parse(phoneOrderAmountController.text)
                : 0;
        if (!isEdit) {
          phoneOrderData['PAYMENT_LINK_STATUS'] = 'PENDING';
        } else {
          phoneOrderData['PAYMENT_LINK_STATUS'] =
              oldDocData?['PAYMENT_LINK_STATUS'] ?? oldDocData?['BANK_TRANSFER_STATUS'] ?? 'PENDING';
        }
      }

      if (selectedAgents.isEmpty && selectedExecutive.isEmpty) {
        if (selectedPhoneOrderRouteId != null &&
            selectedPhoneOrderRouteId!.isNotEmpty) {
          phoneOrderData['ASSIGNED_ROUTE'] = selectedPhoneOrderRouteId;
        } else {
          phoneOrderData['ASSIGNED_ROUTE'] =
              routeNo.isNotEmpty ? routeNo : routeId;
        }
      } else {
        phoneOrderData['ASSIGNED_ROUTE'] = FieldValue.delete();
      }

      if (isEdit == false) {
        phoneOrderData['CREATED_AT'] = getUAETimestamp();
        phoneOrderData['DATE'] = now.toString().split(' ')[0];

        Timestamp ts = getUAETimestamp();
        DateTime uaeDate = ts.toDate();

        String addedDate = "${uaeDate.year}-"
            "${uaeDate.month.toString().padLeft(2, '0')}-"
            "${uaeDate.day.toString().padLeft(2, '0')} "
            "${uaeDate.hour.toString().padLeft(2, '0')}:"
            "${uaeDate.minute.toString().padLeft(2, '0')}:"
            "${uaeDate.second.toString().padLeft(2, '0')}";

        phoneOrderData['TIME'] = addedDate;
        phoneOrderData['ADDED_DATE'] = selectedDate ?? now;
        phoneOrderData['CALLED_STATUS'] = "Pending";
      } else {
        // When editing, preserve CREATED_AT, DATE, TIME, and ADDED_DATE from original document
        // This is critical for the activities list query which orders by CREATED_AT
        if (oldDocData != null) {
          if (oldDocData!['CREATED_AT'] != null) {
            phoneOrderData['CREATED_AT'] = oldDocData!['CREATED_AT'];
          } else {
            // If CREATED_AT doesn't exist, set it to current time to ensure it appears in queries
            phoneOrderData['CREATED_AT'] = getUAETimestamp();
          }

          if (oldDocData!['DATE'] != null) {
            phoneOrderData['DATE'] = oldDocData!['DATE'];
          }

          if (oldDocData!['TIME'] != null) {
            phoneOrderData['TIME'] = oldDocData!['TIME'];
          }

          if (oldDocData!['ADDED_DATE'] != null) {
            phoneOrderData['ADDED_DATE'] = oldDocData!['ADDED_DATE'];
          }

          // Preserve CALLED_STATUS if it exists
          if (oldDocData!['CALLED_STATUS'] != null) {
            phoneOrderData['CALLED_STATUS'] = oldDocData!['CALLED_STATUS'];
          }
        } else {
          // Fallback: if we couldn't fetch old document, set CREATED_AT to ensure query works
          phoneOrderData['CREATED_AT'] = getUAETimestamp();
        }
      }

      if (compressedImage != null) {
        phoneOrderData['TRANSACTION_IMAGE'] = Blob(compressedImage!);
        phoneOrderData['image'] = Blob(compressedImage!);
        phoneOrderData['photo'] = Blob(compressedImage!);
        phoneOrderData['DOCUMENT_IMAGE'] = Blob(compressedImage!);
        phoneOrderData['PHONE_ORDER_PAYMENT_STATUS'] = "PAID";
        print(
            "⏱️ [addCustomerPhoneOrder] compressedImage present! Size: ${compressedImage!.length} bytes");
      }

      final bool effectivelyReassign = isReassign ||
          (oldDocData != null &&
              (oldDocData['PHONE_ORDER_STATUS'] == 'REASSIGN' ||
                  oldDocData['STATUS'] == 'REASSIGN' ||
                  oldDocData['CALL_TYPE_STATUS'] == 'REASSIGN' ||
                  oldDocData['CALLED_STATUS'] == 'REASSIGN' ||
                  oldDocData['ACKNOWLEDGMENT_STATUS'] == 'REJECTED'));

      final String rootPhoneOrderId = (!isEdit
              ? phoneOrderId
              : (oldDocData?['PHONE_ORDER_ID'] != null &&
                      oldDocData!['PHONE_ORDER_ID'].toString().isNotEmpty)
                  ? oldDocData!['PHONE_ORDER_ID'].toString()
                  : RegExp(r'_\d{10,}$').hasMatch(phoneOrderId)
                      ? phoneOrderId.substring(0, phoneOrderId.lastIndexOf('_'))
                      : phoneOrderId)
          .toString();

      String newLogId = rootPhoneOrderId;
      if (effectivelyReassign) {
        newLogId = "${rootPhoneOrderId}_${DateTime.now().millisecondsSinceEpoch}";
        final String origOrderNumber = (oldDocData?['ORDER_NUMBER'] ?? phoneOrderData['ORDER_NUMBER'] ?? '').toString();

        phoneOrderData['ACTIVE_LOG_ID'] = newLogId;
        phoneOrderData['PHONE_ORDER_ID'] = rootPhoneOrderId;
        phoneOrderData['ID'] = newLogId;
        phoneOrderData['DOC_ID'] = newLogId;
        phoneOrderData['ORDER_NUMBER'] = origOrderNumber;
        phoneOrderData['CALL_TYPE'] = 'PHONEORDER';
        phoneOrderData['CALL_TYPE_STATUS'] = 'PENDING';
        phoneOrderData['STATUS'] = 'PENDING';
        phoneOrderData['PHONE_ORDER_STATUS'] = 'PENDING';
        phoneOrderData['DELIVERY_STATUS'] = 'PENDING';
        phoneOrderData['CALLED_STATUS'] = 'Pending';
        phoneOrderData['ACKNOWLEDGMENT_STATUS'] = 'PENDING';
        phoneOrderData['CREATED_AT'] = getUAETimestamp();
        phoneOrderData['DATE'] = now.toString().split(' ')[0];
        phoneOrderData['TIME'] = now.toString().split(' ')[1];
        phoneOrderData['REJECTION_REMARK'] = FieldValue.delete();
      }

      Map<String, dynamic> fullNewLogData = phoneOrderData;
      if (effectivelyReassign) {
        fullNewLogData = {
          ...?oldDocData,
          ...phoneOrderData,
        };
        fullNewLogData.remove('REJECTION_REMARK');
      }

      final prefixesList = (phoneOrderData['SEARCHABLE_FIELD'] as List?) ?? [];
      print(
          "⏱️ [addCustomerPhoneOrder] SEARCHABLE_FIELD count: ${prefixesList.length}");

      final phoneOrderRef = db.collection('PHONE_ORDERS').doc(rootPhoneOrderId);
      final customerLogRef = effectivelyReassign
          ? db.collection('CUSTOMER_LOGS').doc(newLogId)
          : db.collection('CUSTOMER_LOGS').doc(phoneOrderId);
      final carePendingDoc =
          db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(phoneOrderId);
      final careLogsDoc = effectivelyReassign
          ? db.collection("CUSTOMER_CARE_LOGS").doc(newLogId)
          : db.collection("CUSTOMER_CARE_LOGS").doc(phoneOrderId);

      final List<Future<void>> writeFutures = [
        customerLogRef.set(fullNewLogData, SetOptions(merge: true)),
        phoneOrderRef.set(phoneOrderData, SetOptions(merge: true)),
      ];

      if (effectivelyReassign) {
        writeFutures.add(careLogsDoc.set(fullNewLogData, SetOptions(merge: true)));
        writeFutures.add(carePendingDoc.delete());
        if (phoneOrderId != rootPhoneOrderId) {
          writeFutures.add(db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(rootPhoneOrderId).delete());
        }

        if (selectedJobRoll.jobRollName == 'Customer Care') {
          writeFutures.add(db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(newLogId).set(fullNewLogData, SetOptions(merge: true)));
        }

        // Immediately remove from pending tasks list and cache
        pendingTasksProvider.pendingTaskList.removeWhere((item) =>
            item.id == phoneOrderId ||
            item.id == rootPhoneOrderId ||
            item.phoneOrderId == phoneOrderId ||
            item.phoneOrderId == rootPhoneOrderId);
        pendingTasksProvider.filterpendingTaskList.removeWhere((item) =>
            item.id == phoneOrderId ||
            item.id == rootPhoneOrderId ||
            item.phoneOrderId == phoneOrderId ||
            item.phoneOrderId == rootPhoneOrderId);
        pendingTasksProvider.clearPendingTasksCache();
        pendingTasksProvider.notifyListeners();
      } else if (isEdit) {
        final removedIds =
            oldProducts.keys.toSet().difference(newProducts.keys.toSet());

        for (final pid in removedIds) {
          writeFutures.add(
              phoneOrderRef.update({'PRODUCTS.$pid': FieldValue.delete()}));
          writeFutures.add(
              customerLogRef.update({'PRODUCTS.$pid': FieldValue.delete()}));
          writeFutures.add(
              carePendingDoc.update({'PRODUCTS.$pid': FieldValue.delete()}));
        }

        if (selectedJobRoll.jobRollName != 'Customer Care') {
          writeFutures
              .add(careLogsDoc.set(phoneOrderData, SetOptions(merge: true)));
          writeFutures.add(carePendingDoc.delete());
        } else {
          writeFutures
              .add(carePendingDoc.set(phoneOrderData, SetOptions(merge: true)));
        }
      } else {
        if (selectedJobRoll.jobRollName == 'Customer Care') {
          writeFutures
              .add(carePendingDoc.set(phoneOrderData, SetOptions(merge: true)));
        } else {
          writeFutures
              .add(careLogsDoc.set(phoneOrderData, SetOptions(merge: true)));
        }
      }

      print(
          "⏱️ [addCustomerPhoneOrder] Initiating ${writeFutures.length} parallel Firestore writes: ${sw.elapsedMilliseconds} ms...");

      // Fire writes optimistically in background (Firestore saves to local memory immediately)
      Future.wait(writeFutures).then((_) {
        print(
            "⏱️ [addCustomerPhoneOrder] 💥 Background Firestore writes DONE: ${sw.elapsedMilliseconds} ms");
      }).catchError((e, stackTrace) {
        print("❌ ERROR in background Firestore writes: $e\n$stackTrace");
      });

      List<String> selectedExecIds = selectedExecutive
          .map((e) => e.agentID)
          .where((id) => id.isNotEmpty)
          .toList();
      List<String> selectedManagerIds = selectedAgents
          .map((e) => e.agentID)
          .where((id) => id.isNotEmpty)
          .toList();
      List<String> allSelectedStaffIds =
          {...selectedExecIds, ...selectedManagerIds}.toList();

      final String effectiveRouteNo = (selectedPhoneOrderRouteId != null &&
              selectedPhoneOrderRouteId!.isNotEmpty)
          ? selectedPhoneOrderRouteId!
          : (routeNo.isNotEmpty
              ? routeNo
              : (customerData['ROUTE_NUMBER']?.toString() ??
                  customerData['ROUTE']?.toString() ??
                  ''));

      final String targetRole = selectedJobRoll.jobRollName == 'Sales Executive'
          ? 'Sales Executive'
          : (selectedJobRoll.jobRollName == 'Sales Manager'
              ? 'Sales Manager'
              : 'Driver/Salesman');

      // 🔔 Send notification to Driver and Salesman (or selected Sales Executives & Sales Managers)
      // Only send immediate notification if scheduled for today; future dates are dispatched at 12:00 AM UAE on that day
      if (isDateScheduledForToday(selectedDate)) {
        sendPhoneOrderNotificationToDriverAndSalesman(
          customerId: customerId,
          customerName: (customerData['CUSTOMER_NAME'] ?? '').toString(),
          routeId: routeId,
          routeNo: effectiveRouteNo,
          targetRole: targetRole,
          selectedStaffIds: allSelectedStaffIds,
          fiveGallonBottles: fiveGallonBottles,
          formattedDate: formattedDate,
          forwardedByName: forwardedByName,
        );
      }
      print(
          "⏱️ [addCustomerPhoneOrder] Notification triggered: ${sw.elapsedMilliseconds} ms");

      if (isEdit) {
        final pendingTaskNew =
            Provider.of<PendingTaskProviderNew>(context, listen: false);
        // Non-blocking fetch in background
        pendingTasksProvider.fetchInitalPendingTasks(
            pendingTaskNew.selectedCategory, context);
      }

      activityLogsPro.addActivityLogOptimistically(
          phoneOrderData, effectivelyReassign ? newLogId : phoneOrderId);
      activityLogsPro.fetchLastThreeActivityLogs(customerId);
      if (effectivelyReassign) {
        activityLogsPro.applyInitalActivityLogs("PHONEORDER");
        fetchInitalActivitySearch(selectedCategory.isNotEmpty ? selectedCategory : "Phone Orders");
      }
      print(
          "⏱️ [addCustomerPhoneOrder] activityLogs triggered: ${sw.elapsedMilliseconds} ms");

      await deletePhoneOrderDraft(customerId);
      clearPhoneOrder();
      clearCustomerMessage();
      notifyListeners();
      back(context);
      print(
          "⏱️ [addCustomerPhoneOrder] UI reset & back(context) executed: ${sw.elapsedMilliseconds} ms");

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Phone order saved successfully',
            ),
            backgroundColor: greenC5000,
          ),
        );
      }
    } catch (e, stackTrace) {
      print("❌ ERROR in addCustomerPhoneOrder: $e");
      print("❌ Stack trace: $stackTrace");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save phone order: $e')),
        );
      }
    } finally {
      print(
          "⏱️ [addCustomerPhoneOrder] 🏁 TOTAL EXECUTION TIME (UI DISMISSED): ${sw.elapsedMilliseconds} ms");
      sw.stop();
      addCustomerPhoneOrderLoading = false;
      notifyListeners();
      session.end();
    }
  }

  /// Send notification to Driver, Salesman, or Multiple Selected Sales Executives via Backend API
  Future<void> sendPhoneOrderNotificationToDriverAndSalesman({
    required String customerId,
    required String routeId,
    required String routeNo,
    String customerName = '',
    String targetRole = 'Driver/Salesman',
    List<String>? selectedStaffIds,
    int fiveGallonBottles = 0,
    String formattedDate = '',
    String forwardedByName = 'Customer Care',
  }) async {
    try {
      print(
          "🔔 Calling backend notification endpoint for customer: $customerId ($customerName), route: $routeNo, targetRole: $targetRole, selectedStaffIds: $selectedStaffIds");
      String notificationEndpoint =
          "$backendUrl/api/notifications/send-phone-order";

      final response = await http.post(
        Uri.parse(notificationEndpoint),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "customerId": customerId,
          "customerName": customerName,
          "routeId": routeId,
          "routeNo": routeNo,
          "targetRole": targetRole,
          "selectedStaffIds": selectedStaffIds ?? [],
          "notificationTitle": "New Phone Order Placed",
          "notificationType": "PHONE_ORDER",
          "callType": "PHONE_ORDER",
          "assignedByName": forwardedByName,
          "bottleCount": fiveGallonBottles,
          "deliveryDate": formattedDate,
        }),
      );

      print(
          "✅ Backend Notification response (${response.statusCode}): ${response.body}");
    } catch (e) {
      print("❌ Error calling backend notification endpoint: $e");
    }
  }

  /// Sends FCM Push Notifications via HTTP v1 API to target tokens
  Future<void> sendFcmPushNotification({
    required List<String> fcmList,
    required String customerName,
    required String workLocation,
  }) async {
    print(
        "🔔 Sending FCM notification to Driver & Salesman tokens for route: $workLocation $customerName");

    try {
      const String postUrl =
          'https://fcm.googleapis.com/v1/projects/riviere-a1ff4/messages:send';

      // Get FCM OAuth2 Access Token (Implement getAccessToken() or replace with server key)
      final String accessToken = await getAccessToken();
      if (accessToken.isEmpty) {
        print("⚠️ FCM Access Token is empty. Skipping HTTP push request.");
        return;
      }

      for (final token in fcmList) {
        final Map<String, dynamic> message = {
          "message": {
            "token": token,
            "notification": {
              "title": "New Phone Order Placed",
              "body":
                  "New phone order placed for customer $customerName (Route: $workLocation).",
            },
            "data": {
              "click_action": "FLUTTER_NOTIFICATION_CLICK",
              "screen": "PHONE_ORDER_SCREEN",
              "route_no": workLocation,
              "customer_name": customerName,
            },
            "android": {
              "priority": "high",
            },
            "apns": {
              "payload": {
                "aps": {
                  "content-available": 1,
                }
              }
            }
          }
        };

        final response = await http.post(
          Uri.parse(postUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          },
          body: jsonEncode(message),
        );

        print("FCM status: ${response.statusCode} ${token}");
        print("FCM body: ${response.body}");
      }
    } catch (e) {
      print("❌ Error sending FCM notification: $e");
    }
  }

  /// Helper to fetch OAuth2 Access Token for FCM v1 API
  /// NOTE: Service account credentials have been revoked and removed to adhere to GCP security policies.
  /// Push notifications should be dispatched via Firebase Cloud Functions rather than embedding client-side credentials.
  Future<String> getAccessToken() async {
    return "";
  }

  ///dont remove
  //   Future<void> addCustomerPhoneOrder(
  //     bool isEdit,
  //     String docID,
  //     String customerId,
  //     BuildContext context,
  //     String routeId,
  //     int cusDsrBottles,
  //     ) async {
  //   print(routeId);
  //   print("routeIdrouteId");
  //   if (!context.mounted) return;
  //
  //   addCustomerPhoneOrderLoading = true;
  //   notifyListeners();
  //   try {
  //     // -- Dependencies
  //     final activityLogsPro =
  //     Provider.of<ActivityLogsProvider>(context, listen: false);
  //     final pendingTasksProvider =
  //     Provider.of<PendingTasksProvider>(context, listen: false);
  //     final prefs = await SharedPreferences.getInstance();
  //     final db = FirebaseFirestore.instance;
  //
  //     // -- Job Role
  //     final selectedJobRoll = fetchPhoneOrderJobRolesList.firstWhere(
  //           (role) => role.isJobRollSelected,
  //       orElse: () => JobRolls(
  //           isJobRollSelected: false, jobRollID: '', jobRollName: 'No Role'),
  //     );
  //     final designationID = prefs.getString('Designation_id') ?? 'Unknown';
  //     final forwardedById = prefs.getString('id') ?? 'Unknown';
  //     final forwardedByName = prefs.getString('user_name') ?? 'Unknown';
  //     final adminType = prefs.getString('Designation') ?? 'Unknown';
  //
  //     print(designationID);
  //     print(selectedJobRoll.jobRollID);
  //     print("777777777777777777 $isEdit  docID= $docID");
  //
  //     String now_milli = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //     final phoneOrderId = isEdit ? docID : "CCE_PHORD$now_milli";
  //     final now = DateTime.now();
  //
  //     final formattedDate = selectedDate != null
  //         ? DateFormat('dd/MM/yy').format(selectedDate!)
  //         : '';
  //     final customerDoc = await db
  //         .collection('CUSTOMERS')
  //         .doc(activityLogsPro.selectedCustomerID)
  //         .get();
  //     final customerData = customerDoc.data() ?? {};
  //
  //     // -- Product conversion helpers
  //     Map<String, Map<String, dynamic>> convertProductsToMap(
  //         List<SelectedProduct> products) =>
  //         {
  //           for (var p in products)
  //             p.productID!: {
  //               'NAME': p.productName,
  //               'PRICE': p.productPrice,
  //               'TOTAL_PRICE': p.priceForFirebase,
  //               'CATEGORY': p.productCategory,
  //               'QUANTITY': p.quantity,
  //             }
  //         };
  //     List<String> convertProductsId(List<SelectedProduct> products) =>
  //         products.map((p) => p.productID!).toList();
  //
  //     // -- Calculate Five Gallon Bottles total
  //     int fiveGallonBottles = selectedProductsForCC
  //         .where((p) =>
  //     (p.productName ?? '').toLowerCase().trim() ==
  //         'filled five gallon bottle')
  //         .fold(0, (total, product) {
  //       try {
  //         return total +
  //             (double.tryParse(product.proQuantity.text)?.toInt() ?? 0);
  //       } catch (_) {
  //         return total;
  //       }
  //     });
  //
  //     // -- Prefixes for search
  //     Set<String> prefixes = {};
  //     void addPrefixes(String str) {
  //       for (int i = 1; i <= str.length; i++) {
  //         prefixes.add(str.substring(0, i));
  //       }
  //     }
  //
  //     addPrefixes(
  //         (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
  //     addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
  //     addPrefixes(customerId.toLowerCase());
  //
  //     print(selectedAgents.length);
  //     print(selectedExecutive.length);
  //     print("selectedAgents.length");
  //     print("selectedExecutive.length    ${phoneOrderAmountController.text}");
  //     print(
  //         "selectedProductsForCC.fold(0.0, (sum, p) => sum + p.priceForFirebase)  ${selectedProductsForCC.fold(0.0, (sum, p) => sum + p.priceForFirebase)}");
  //     print(selectedActionLabel);
  //     print("selectedActionLabelselectedActionLabel");
  //     // -- Build phone order data
  //     final Map<String, dynamic> phoneOrderData = {
  //       'DELIVERY_DATE': formattedDate,
  //       'PHONE_ORDER_PAYMENT_STATUS': "PENDING",
  //       'DELIVERY_DATE_MILLIES': selectedDate,
  //       'PRODUCTS': convertProductsToMap(selectedProductsForCC),
  //       'PRODUCTS_IDS': convertProductsId(selectedProductsForCC),
  //       'GRAND_TOTAL': selectedProductsForCC.fold(
  //           0.0, (sum, p) => sum + p.priceForFirebase),
  //       "FIVE_GALLON_BOTTLE": fiveGallonBottles,
  //
  //       // -- Document/urgent
  //       'DOCUMENT_IMAGE': '',
  //       'URGENT_ORDER': isUrgentOrderSelected ? 'Yes' : 'No',
  //       'PAYMENT_TYPE': _radioVal,
  //       'CUSTOMER_MESSAGE': messageController.text,
  //       'BANK_TRANSFER_AMOUNT': phoneOrderAmountController.text.isNotEmpty ||
  //           phoneOrderAmountController.text != ""
  //           ? int.parse(phoneOrderAmountController.text)
  //           : 0,
  //       // 'BANK_TRANSFER_AMOUNT':int.parse(phoneOrderAmountController.text),
  //       // -- Assignment
  //       'ASSIGNED_TO': selectedJobRoll.jobRollName,
  //       // 'ASSIGNED_ROUTE': (selectedAgents.isEmpty ||selectedExecutive.isEmpty) ? routeId : '',
  //       'ASSIGNED_STAFF_ID': selectedAgents.isNotEmpty
  //           ? selectedAgents.map((a) => a.agentID).toList()
  //           : selectedExecutive.map((a) => a.agentID).toList(),
  //       "ASSIGNED_STAFF_NAME": selectedAgents.isNotEmpty
  //           ? selectedAgents.map((a) => a.agentName).toList()
  //           : selectedExecutive.map((a) => a.agentName).toList(),
  //       // -- Admin log
  //       'ADDED_ADMIN_TYPE': adminType,
  //       'ORDER_TIME': now,
  //       'CALL_TYPE': 'PHONEORDER',
  //       'PHONE_ORDER_DELIVERY_DATE': selectedDate,
  //       'CALL_TYPE_STATUS': 'PENDING',
  //
  //       // -- Customer details
  //       'CUSTOMER_ID': activityLogsPro.selectedCustomerID,
  //       'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
  //       'REGION_ID': customerData['REGION_ID'] ?? '',
  //       'CUSTOMER_PRICE': _parseToInt(customerData['CUSTOMER_PRICE']),
  //       'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
  //       'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
  //       'FLOOR': customerData['FLOOR'] ?? '',
  //       'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
  //       'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
  //       'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
  //       'REGION': customerData['REGION'] ?? '-',
  //       'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
  //       'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
  //       'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
  //       'LOCATION': customerData['LOCATION'] ?? '',
  //       'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '',
  //       'STREET_NAME': customerData['STREET_NAME'] ?? '',
  //       'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
  //       'LAND_MARK': customerData['LAND_MARK'] ?? '',
  //
  //       'ADDED_BY_NAME': forwardedByName,
  //       'ORDER_BY_NAME': forwardedByName,
  //
  //       'FORWARDED_BY_ID': forwardedById,
  //       'ID': phoneOrderId,
  //       'PHONE_ORDER_ID': phoneOrderId,
  //       'CUSTOMER_STATUS': 'PENDING',
  //       'PHONE_ORDER_STATUS': 'PENDING',
  //       'CUSTOMER_CARE_ID': phoneOrderId,
  //       'CUSTOMER_LOGS_ID': phoneOrderId,
  //       'FROM_WHERE': "CUSTOMER_CARE",
  //       'DSR_BOTTLES': cusDsrBottles,
  //       'VIEWED_BY': null,
  //       'SEARCHABLE_FIELD': prefixes.toList(),
  //       'SELECTED_CHANNEL': selectedActionLabel,
  //     };
  //
  //     if (selectedAgents.isEmpty && selectedExecutive.isEmpty) {
  //       if (selectedPhoneOrderRouteId != null) {
  //         phoneOrderData['ASSIGNED_ROUTE'] = selectedPhoneOrderRouteId;
  //       } else {
  //         phoneOrderData['ASSIGNED_ROUTE'] = routeId;
  //       }
  //     } else {
  //       phoneOrderData['ASSIGNED_ROUTE'] = FieldValue.delete();
  //     }
  //
  //     if (isEdit == false) {
  //       phoneOrderData['CREATED_AT'] = FieldValue.serverTimestamp();
  //       phoneOrderData['DATE'] = now.toLocal().toString().split(' ')[0];
  //       phoneOrderData['TIME'] = now.toLocal().toString().split(' ')[1];
  //       phoneOrderData['ADDED_DATE'] = now;
  //       phoneOrderData['CALLED_STATUS'] = "Pending";
  //     }
  //
  //     if (compressedImage != null) {
  //       phoneOrderData['TRANSACTION_IMAGE'] = Blob(compressedImage!);
  //       phoneOrderData['PHONE_ORDER_PAYMENT_STATUS'] = "PAID";
  //     }
  //
  //     // --- Firestore Batch Write
  //     WriteBatch batch = db.batch();
  //
  //     // Always write to PHONE_ORDERS and CUSTOMER_LOGS
  //     batch.set(db.collection('CUSTOMER_LOGS').doc(phoneOrderId),
  //         phoneOrderData, SetOptions(merge: true));
  //     batch.set(db.collection('PHONE_ORDERS').doc(phoneOrderId), phoneOrderData,
  //         SetOptions(merge: true));
  //     // Note: CUSTOMER_CARE_PENDING_TASKS/CUSTOMER_CARE_LOGS handled conditionally in handleCareCollections()
  //     print(phoneOrderData);
  //     print("phoneOrderData");
  //
  //     // Additional logic for CUSTOMER_CARE_PENDING_TASKS/CUSTOMER_CARE_LOGS
  //     Future<void> handleCareCollections() async {
  //       final carePendingDoc =
  //       db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(phoneOrderId);
  //       final careLogsDoc =
  //       db.collection("CUSTOMER_CARE_LOGS").doc(phoneOrderId);
  //
  //       if (isEdit) {
  //         print("designationID $designationID");
  //         print("selectedJobRoll.jobRollID ${selectedJobRoll.jobRollID}");
  //         if (designationID != selectedJobRoll.jobRollID) {
  //           print(
  //               "Moving from CUSTOMER_CARE_PENDING_TASKS to CUSTOMER_CARE_LOGS $phoneOrderId");
  //
  //           /// Fetch, move, reset.
  //           final pendingDoc = await carePendingDoc.get();
  //           final pendingData = pendingDoc.data() ?? {};
  //           // await careLogsDoc.set(phoneOrderData, SetOptions(merge: true));
  //           await db.collection("CUSTOMER_CARE_LOGS").doc(phoneOrderId).set(pendingData, SetOptions(merge: true));
  //           carePendingDoc.delete();
  //
  //
  //         } else {
  //           // Same role (Customer Care) - update PENDING_TASKS
  //           print("Updating CUSTOMER_CARE_PENDING_TASKS: $phoneOrderId");
  //           await carePendingDoc.set(phoneOrderData, SetOptions(merge: true));
  //         }
  //       } else {
  //         // New entry - add to appropriate collection based on role
  //         if (designationID == selectedJobRoll.jobRollID) {
  //           print("Adding to CUSTOMER_CARE_PENDING_TASKS: $phoneOrderId");
  //           await carePendingDoc.set(phoneOrderData, SetOptions(merge: true));
  //         } else {
  //           print("Adding to CUSTOMER_CARE_LOGS: $phoneOrderId");
  //           await careLogsDoc.set(phoneOrderData, SetOptions(merge: true));
  //         }
  //       }
  //     }
  //
  //     // -- Commit batch writes
  //     await batch.commit();
  //     await handleCareCollections();
  //
  //     // Provider and log updates (optional - can be made async to speed up)
  //     if (isEdit) {
  //       print(selectedCategory);
  //       print("selectedCategory");
  //       await pendingTasksProvider.fetchInitalPendingTasks(
  //           selectedCategory, context);
  //       // await fetchInitalActivities(selectedCategory);
  //     }
  //     activityLogsPro
  //         .fetchLastThreeActivityLogs(activityLogsPro.selectedCustomerID);
  //
  //     clearPhoneOrder();
  //     clearCustomerMessage();
  //     notifyListeners();
  //     back(context);
  //
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(content: Text('Phone order saved successfully')),
  //       );
  //     }
  //   } catch (e) {
  //     print('Error in addCustomerPhoneOrder: $e');
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(content: Text('Failed to save phone order: $e')));
  //     }
  //   } finally {
  //     addCustomerPhoneOrderLoading = false;
  //     notifyListeners();
  //   }
  // }
  ///
  // void addCustomerPhoneOrder() async {
  //   print("Phone order started");
  //   String phoneOrderId = DateTime.now().millisecondsSinceEpoch.toString();
  //
  //   String formattedDate = _selectedDate != null
  //       ? DateFormat('dd/MM/yy').format(_selectedDate!)
  //       : '';
  //
  //   // seleted products in map..........
  //
  //   // Map<String, Map<String, dynamic>> productsMap = {};
  //   // for (var product in selectedProducts) {
  //   //   productsMap[product.productName] = {
  //   //     'NAME': product.productName,
  //   //     'PRICE': product.productPrice,
  //   //     'TOTAL_PRICE': product.priceForFirebase,
  //   //     'CATEGORY': product.productCategory,
  //   //     'QUANTITY': product.quantity
  //   //   };
  //   // }
  //   Map<String, Map<String, dynamic>> convertProductsToMap(List<SelectedProduct> selectedProducts) {
  //     Map<String, Map<String, dynamic>> productsMap = {};
  //     for (var product in selectedProducts) {
  //       productsMap[product.productName] = {
  //         'NAME': product.productName,
  //         'PRICE': product.productPrice,
  //         'TOTAL_PRICE': product.priceForFirebase,
  //         'CATEGORY': product.productCategory,
  //         'QUANTITY': product.quantity,
  //       };
  //     }
  //     return productsMap;
  //   }
  //
  //   // create assigned list..............
  //
  //   List<String> assignedTo = [];
  //   if (isSalesmanSelected) assignedTo.add('Salesman');
  //   if (isSalesManagerSelected) assignedTo.add('Sales Manager');
  //   if (isSalesExecutiveSelected) assignedTo.add('Sales Executive');
  //   if (isBranchManagerSelected) assignedTo.add('Branch Manager');
  //   if (isCallCenterSelected) assignedTo.add('Call Center');
  //
  //   Map<String, dynamic> phoneOrderData = {
  //     "PHONE_ORDER_ID": phoneOrderId,
  //     "DELIVERY_DATE": formattedDate,
  //     "PRODUCTS": convertProductsToMap(selectedProductsForCC),
  //     // "PRODUCTS": productsMap,
  //     "DOCUMENT_IMAGE": '',
  //     "URGENT_ORDER": isUrgentOrderSelected ? "Yes" : "No",
  //     "PAYMENT_TYPE": _radioVal,
  //     "CUSTOMER_MESSAGE": customerMessageController.text,
  //     "ASSIGN_TO": assignedTo,
  //     "ORDER_TIME": DateTime.now(),
  //     "CALL_TYPE": "PHONEORDER",
  //
  //   };
  //   await FirebaseFirestore.instance
  //       .collection("PHONE_ORDER_CUSTOMER")
  //       .doc(phoneOrderId)
  //       .set(phoneOrderData);
  //   await FirebaseFirestore.instance
  //       .collection("CUSTOMER_CARE_LOGS")
  //       .doc(phoneOrderId)
  //       .set(phoneOrderData);
  //   // clearPhoneOrder();
  //   getCustomerPhoneOrder();
  //   notifyListeners();
  // }

  // clear phone order field..........

  void clearPhoneOrder() {
    print("ðŸ”´ clearPhoneOrder CALLED!");
    print("ðŸ”´ Stack trace:");
    print(StackTrace.current);
    resetPhoneOrderJobRoles();
    for (int i = 0; i < jobRollsList.length; i++) {
      jobRollsList[i].isJobRollSelected = false;
    }
    compressedImage = null;
    messageController.clear();
    _selectedDate = null;

    selectedPhoneOrderImage = null;
    phoneOrderAmountController.clear();
    phoneOrderReferenceCodeController.clear();
    // selectedProducts.clear();
    setAllQuantitiesToOne();
    // _counters = List.generate(10, (index) => 0);
    isUrgentOrderSelected = false;
    _radioSelected = 1;
    _radioVal = 'Cash';
    isSalesmanSelected = false;
    isSalesManagerSelected = false;
    isSalesExecutiveSelected = false;
    isBranchManagerSelected = false;
    isCallCenterSelected = false;
    selectedAgents.clear();
    selectedExecutive.clear();
    selectedAll = false;
    selectSalesExecutiveAll = false;
    selectedPhoneOrderRouteId = null;
    selectedPhoneOrderRegionId = '';
    selectedPhoneOrderRegionName = '';

    // Reset the editing flag
    _isEditingPhoneOrder = false;

    notifyListeners();
  }

  // get phoneOrder Details.........

  List<PhoneOrderDetailsClass> phoneOrderList = [];

  Future<void> getCustomerPhoneOrder() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerPhoneOrder',
    );
    var datas = await FirebaseFirestore.instance
        .collection("PHONE_ORDER_CUSTOMER")
        .get();
    session.trackRead('PHONE_ORDER_CUSTOMER', 'get', datas.docs.length);

    if (datas.docs.isNotEmpty) {
      phoneOrderList.clear();

      for (var element in datas.docs) {
        // print("Data: $element");
        Map<String, dynamic> map = element.data();

        if (map.containsKey("PRODUCTS")) {
          Map<String, dynamic> productsMap = map["PRODUCTS"];

          // Format the timestamp properly
          String formattedDate = "No Date";
          if (map["ORDER_TIME"] != null) {
            DateTime orderTime = map["ORDER_TIME"].toDate();
            formattedDate = DateFormat('dd-MM-yyyy  hh:mm a').format(orderTime);
          }

          productsMap.forEach((key, productData) {
            phoneOrderList.add(
              PhoneOrderDetailsClass(
                productData["NAME"] ?? "No Name",
                productData["PRICE"] != null
                    ? productData["PRICE"].toString()
                    : "0",
                productData["QUANTITY"] != null
                    ? productData["QUANTITY"].toString()
                    : "0",
                formattedDate,
              ),
            );
          });
        }
      }
    }
    notifyListeners();
    session.end();
  }

  TextEditingController trnNumberController = TextEditingController();
  TextEditingController enquiryCustomerStaffPhoneCt = TextEditingController();
  TextEditingController enquiryCustomerFOCBottleCt = TextEditingController();
  TextEditingController enquiryCustomerCurrentSupplierIdCt =
      TextEditingController();
  String _selectedCustomerType = '';
  List<CustomerTypeModel> _customerTypes = [];
  String? enquiryBuildingLocationLatitude;
  String? enquiryBuildingLocationLongitude;
  DateTime? enquiryFollowUpDate;

  String get selectedCustomerType => _selectedCustomerType;

  List<String> get customerTypeNames {
    final list = _customerTypes.map((type) => type.custName).toList();
    if (!list.contains("Camp Customer")) {
      list.add("Camp Customer");
    }
    return list;
  }

  void updateCustomerType(String? customerType) {
    _selectedCustomerType = customerType ?? '';
    print('Updated _selectedCustomerType: $_selectedCustomerType');
    // Validate that _selectedCustomerType is in customerTypeNames
    if (_selectedCustomerType.isNotEmpty &&
        !customerTypeNames.contains(_selectedCustomerType)) {
      _selectedCustomerType = '';
    }
    notifyListeners();
  }

  // List<CustomerTypeModel> _customerTypes = [];
  //
  // List<String> get customerTypeNames =>
  //     _customerTypes.map((type) => type.custName).toList();

  void clearCustomerTypesCache() {
    _customerTypes.clear();
    debugPrint("🧹 [CACHE CLEARED] Customer types cache invalidated in CustomerCareWebMainProvider");
  }

  Future<void> getCustomerTypes({bool forceRefresh = false}) async {
    if (!forceRefresh && _customerTypes.isNotEmpty) {
      debugPrint("⚡ [CACHE HIT] Returning cached customer types in CustomerCareWebMainProvider");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerTypes',
    );
    print("customer care called");
    try {
      final QuerySnapshot snapshot =
          await db.collection("CUSTOMER_TYPES").get();
      session.trackRead('CUSTOMER_TYPES', 'get', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        _customerTypes.clear();

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _customerTypes.add(CustomerTypeModel(
            doc.id,
            data['CUSTOMER_NAME'] ?? '',
          ));
        }

        if (!_customerTypes.any((type) => type.custName == "Camp Customer")) {
          _customerTypes.add(CustomerTypeModel(
            "CAMP_CUSTOMER",
            "Camp Customer",
          ));
        }

        print('Fetched ${_customerTypes.length} customer types');
      } else {
        print('No customer types found in Firestore');
        _customerTypes = [
          CustomerTypeModel("RESIDENCE", "Residence Customer"),
          CustomerTypeModel("WATCHMAN", "Watchman"),
          CustomerTypeModel("CORPORATE", "Corporate Customer"),
          CustomerTypeModel("SHOP", "Shop"),
          CustomerTypeModel("CAMP_CUSTOMER", "Camp Customer"),
        ];
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching customer types: $e');
      _customerTypes = [
        CustomerTypeModel("RESIDENCE", "Residence Customer"),
        CustomerTypeModel("WATCHMAN", "Watchman"),
        CustomerTypeModel("CORPORATE", "Corporate Customer"),
        CustomerTypeModel("SHOP", "Shop"),
        CustomerTypeModel("CAMP_CUSTOMER", "Camp Customer"),
      ];
      notifyListeners();
    } finally {
      session.end();
    }
  }

  void clearSuppliersCache() {
    _suppliersList.clear();
    currentSupplierList.clear();
    filteredCurrentSupplierList.clear();
    supplierNamesList.clear();
    debugPrint("🧹 [CACHE CLEARED] Suppliers cache invalidated in CustomerCareWebMainProvider");
  }

  // Supplier related methods
  Future<void> getSuppliers({bool forceRefresh = false}) async {
    if (!forceRefresh && _suppliersList.isNotEmpty) {
      debugPrint("⚡ [CACHE HIT] Returning cached suppliers in CustomerCareWebMainProvider");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getSuppliers',
    );

    try {
      final QuerySnapshot snapshot = await db.collection("SUPPLIERS").get();
      session.trackRead('SUPPLIERS', 'get', snapshot.docs.length);

      _suppliersList.clear();

      _suppliersList = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        return SupplierModel(
          doc.id,
          data['SUPPLIER_NAME'] ?? '',
        );
      }).toList();
    } catch (e) {
      print('Error fetching suppliers: $e');
      _suppliersList = [];
    } finally {
      session.end();
    }
    notifyListeners();
  }

  List<String> getSupplierNames() {
    return _suppliersList
        .map((supplier) =>
            supplier.SupplierName.trim()) // remove leading/trailing spaces
        .where((name) => name.isNotEmpty) // filter out empty names
        .toList();
  }

  Future<void> fetchSuppliers(String region, {bool forceRefresh = false}) async {
    if (!forceRefresh && currentSupplierList.isNotEmpty) {
      debugPrint("⚡ [CACHE HIT] Returning cached current suppliers in CustomerCareWebMainProvider");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSuppliers',
    );
    print("Fetching suppliers for region: $region");
    try {
      filteredCurrentSupplierList.clear();
      currentSupplierList.clear();

      final QuerySnapshot querySnapshot =
          await db.collection("SUPPLIERS").get();
      session.trackRead('SUPPLIERS', 'get', querySnapshot.docs.length);
      if (querySnapshot.docs.isNotEmpty) {
        currentSupplierList = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return SupplierModel(
            data["SUPPLIER_ID"] ?? "",
            data["SUPPLIER_NAME"] ?? "",
          );
        }).toList();

        // filter out empty or whitespace-only names
        filteredCurrentSupplierList = currentSupplierList
            .where((supplier) => supplier.SupplierName.trim().isNotEmpty)
            .toList();
        print("Suppliers count: ${filteredCurrentSupplierList.length}");
        supplierNamesList = filteredCurrentSupplierList
            .map((supplier) => supplier.SupplierName.trim().toLowerCase())
            .toSet()
            .toList();
        notifyListeners();
      }
    } catch (error) {
      print("Error fetching suppliers: $error");
    } finally {
      session.end();
      notifyListeners();
    }
  }

  setCurrentSupplier(String value, String supplierId) {
    currentSupplierController.text = value;
    enquiryCustomerCurrentSupplierIdCt.text = supplierId;
    notifyListeners();
  }

  String _selectedRoute = '';

  // String get selectedRoute => _selectedRoute;
  void updateRoute(String route) {
    _selectedRoute = route;
    notifyListeners();
  }

  // Future<void> getRoutes() async {
  //   try {
  //     final QuerySnapshot snapshot =
  //     await db.collection("LOCATIONS").get();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       _route.clear();
  //
  //       for (var doc in snapshot.docs) {
  //         final loc = doc.data() as Map<String, dynamic>;
  //         _route.add(LocationsModel(
  //           doc.id,
  //           loc["LOCATION_NAME"].toString(),
  //           loc["LOCATION_REGION"].toString(),
  //           loc["LOCATION_ROUTE"].toString(),
  //         ));
  //       }
  //
  //       print('Fetched ${_route.length} customer types');
  //     } else {
  //       print('No customer types found in Firestore');
  //     }
  //
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error fetching customer types: $e');
  //     _route = [];
  //     notifyListeners();
  //   }
  // }

  TextEditingController customerMsgController = TextEditingController();
  TextEditingController customerTypeController = TextEditingController();
  TextEditingController buildingNumberController = TextEditingController();
  TextEditingController floorController = TextEditingController();
  TextEditingController fiveGallonFacilityController = TextEditingController();
  TextEditingController fiveGallonDepositController = TextEditingController();
  TextEditingController miniDispenserFacilityController =
      TextEditingController();
  TextEditingController miniDispenserSaleController = TextEditingController();
  TextEditingController hotCoolDispenserFacilityController =
      TextEditingController();
  TextEditingController hotCoolDispenserSaleController =
      TextEditingController();
  TextEditingController manualPumpFacilityController = TextEditingController();
  TextEditingController manualPumpSaleController = TextEditingController();
  TextEditingController bottleRackFacilityController = TextEditingController();
  TextEditingController bottleRackSaleController = TextEditingController();
  TextEditingController roomController = TextEditingController();
  TextEditingController customerNameController = TextEditingController();
  TextEditingController customerfocController = TextEditingController();
  TextEditingController buildingLocationController = TextEditingController();
  TextEditingController currentSupplierController = TextEditingController();

  // Supplier related variables
  List<SupplierModel> _suppliersList = [];
  List<SupplierModel> currentSupplierList = [];
  List<SupplierModel> filteredCurrentSupplierList = [];
  List<String> supplierNamesList = [];

  TextEditingController mobileNumberController = TextEditingController();
  TextEditingController whatsAppNumberController = TextEditingController();
  TextEditingController streetNameController = TextEditingController();
  TextEditingController landMarkController = TextEditingController();
  TextEditingController currentWeeklyConsumptionAmountController =
      TextEditingController();
  TextEditingController mainRoadController = TextEditingController();
  TextEditingController weeklyConsumptionController = TextEditingController();
  TextEditingController bottlePriceController = TextEditingController();
  TextEditingController noOfDispenserController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController remarkController = TextEditingController();
  TextEditingController customerBuildingLocation = TextEditingController();
  TextEditingController previousAmountController = TextEditingController();
  TextEditingController currentSupplierNewController = TextEditingController();
  TextEditingController CustomerPriceController = TextEditingController();

  // Corporate customer fields
  TextEditingController companyNameController = TextEditingController();
  TextEditingController authorityNameController = TextEditingController();
  TextEditingController designationController = TextEditingController();
  TextEditingController authorityNumberController = TextEditingController();
  bool isCreditCustomer = false;
  toggleCreditCustomer(bool value) {
    isCreditCustomer = value;
    // Initialize payment mode and term with default values when credit customer is enabled
    if (value && selectedPaymentMode == null) {
      selectedPaymentMode = paymentModeOptions.first;
    }
    if (value && selectedPaymentTerm == null) {
      selectedPaymentTerm = paymentTermOptions.first;
    }
    notifyListeners();
  }

  TextEditingController creditLimitController = TextEditingController();
  List<String> paymentModeOptions = [
    'Cash',
    'Card',
    'Bank Transfer',
  ];

  List<String> firestoreCardTypes = ['NETWORK PAYMENT', 'ADCB MERCHANT'];
  List<String> firestoreOnlineTypes = ['PAYMENT LINK', 'INSTA SHOP', 'BANK TRANSFER'];
  bool _hasFetchedPaymentTypes = false;

  Future<void> fetchPaymentTypesFromFirestore({bool forceRefresh = false}) async {
    if (_hasFetchedPaymentTypes && !forceRefresh) return;
    _hasFetchedPaymentTypes = true;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('PAYMENT_TYPES')
          .doc('PAYMENT_TYPES')
          .get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        if (data['CARD'] != null && data['CARD'] is List) {
          firestoreCardTypes = List<String>.from(data['CARD']);
        }
        if (data['ONLINE'] != null && data['ONLINE'] is List) {
          firestoreOnlineTypes = List<String>.from(data['ONLINE']);
        }
        notifyListeners();
      }
    } catch (e) {
      print("Error fetching PAYMENT_TYPES in CustomerCareWebMainProvider: $e");
    }
  }
  List<String> paymentTermOptions = [
    '1 month',
    '2 months',
    '3 months',
    '4 months',
    '5 months',
    '6 months',
    '7 months',
    '8 months',
    '9 months',
    '10 months',
    '11 months',
    '12 months',
  ];

  bool isSameAsMobile = false;

  void toggleSameAsMobile(bool value) {
    isSameAsMobile = value;
    notifyListeners();
  }

  bool isExistingCustomer = false;
  void toggleExistingCustomer(bool value) {
    isExistingCustomer = value;
    notifyListeners();
  }

  String? customerVatType = 'INCLUDING';

  void setCustomerVatType(String? type) {
    customerVatType = type;
    notifyListeners();
  }

  bool isPetBottleCustomer = false;

  void togglePetBottleCustomer(bool value) {
    isPetBottleCustomer = value;
    notifyListeners();
  }

  bool isBachelor = false;
  void toggleBachelor(bool value) {
    isBachelor = value;
    notifyListeners();
  }

  bool isLandline = false;
  void toggleLandline(bool value) {
    isLandline = value;
    notifyListeners();
  }

  String? selectedPaymentMode;
  String? selectedPaymentTerm;
  void setPaymentMode(String mode) {
    selectedPaymentMode = mode;
    print("✅ Payment Mode set to: $mode");
    notifyListeners();
  }

  void setPaymentTerm(String term) {
    selectedPaymentTerm = term;
    print("✅ Payment Term set to: $term");
    notifyListeners();
  }

  TextEditingController customerServiceDayController = TextEditingController();

  // bool _isDoNotDistrub = false;
  // bool get isDoNotDistrub => _isDoNotDistrub;
  // void toggleDND(bool value) {
  //   _isDoNotDistrub = value;
  //   notifyListeners();
  // }
  double waterPrice = 0; // Example base price
  double enquiryBottlePrice = 0;
  double fiveGallonBottlePrice = 0;

  Future<void> fetchBottlePriceCalculation(String bottleCount) async {
    print("fetchBottlePriceCalculation called with: $bottleCount");
    int requiredBottle =
        bottleCount.isNotEmpty ? int.tryParse(bottleCount) ?? 1 : 1;
    print("dfsdfsd waterPrice=$waterPrice");
    enquiryBottlePrice = waterPrice * requiredBottle;
    bottlePriceController.text = enquiryBottlePrice.toString();

    print("Calculated enquiryBottlePrice: ${bottlePriceController.text}");
    notifyListeners();
  }

  String _isDoNotDisturb = 'no'; // default to 'no'
  String get isDoNotDisturb => _isDoNotDisturb;

  void toggleDND(String value) {
    _isDoNotDisturb = value.toLowerCase() == 'yes' ? 'yes' : 'no';
    notifyListeners();
  }

  bool _isUrgent = false;

  bool get isUrgent => _isUrgent;

  void toggleUrgency(bool value) {
    _isUrgent = value;
    notifyListeners();
  }

  String _selectedPaymentMethod = 'Cash'; // Default method

  String get selectedPaymentMethod => _selectedPaymentMethod;

  void toggleSetPayment(String method) {
    _selectedPaymentMethod = method;
    notifyListeners();
  }

  String _assignedTo = 'Sales Manager'; // Default method

  String get assignedTo => _assignedTo;

  void toggleAssignedTo(String method) {
    print("kjhkjhkhk $_assignedTo");
    _assignedTo = method;
    print(_assignedTo + " fjhdfh");
    notifyListeners();
  }

  String _regionName = ''; // Default method

  String get regionName => _regionName;

  set regionName(String value) => _regionName = value; // Add this setter
  String _regionId = ''; // Store the selected region ID
  String get regionId => _regionId;

  List<String> routesList = [];

  void toggleRegion(String regionName, String regionIdddd) {
    if (_regionName == regionName && _regionId == regionIdddd) {
      return;
    }
    _regionName = regionName;
    _regionId = regionIdddd;
    print("🟢 Region Set: $_regionName ($_regionId)");

    clearSectionStaffCache();
    _sectionNo = '';
    salesmanName = '-';
    salesmanFirstName = '-';
    salesmanPhone = '-';
    updateSectionStaffMapForRegion(regionName);

    // ✅ Do not clear route data unless user actually changes region
    routesList.clear();
    availableRoutes.clear();
    routeController.clear();
    buildingNameController.clear();
    buildingNumberController.clear();
    locationController.clear();
    _selectedLocations = null;
    availableLoc.clear();
    clearLocationsByRouteCCCache();
    _routeNo = '';
    _routeID = '';

    notifyListeners();
  }

  void buildingDataClear() {
    routeController.clear();
    buildingNameController.clear();
    buildingNumberController.clear();
    locationController.clear();
    _selectedLocations = null;
    _routeNo = '';
    _routeID = '';
    notifyListeners();
  }

  void setRoute(String route, routeId) {
    _routeNo = route;
    _routeID = routeId; // keep old if exists
    routeController.text = route;

    print("🟢 Route Set: $_routeNo ($_routeID)");
    notifyListeners();
  }

  String generateRouteId(String routeName) {
    return routeName.replaceAll(' ', '_').toUpperCase();
  }
  // void toggleRegion(String method) {
  //   _regionName = method;
  //   print(_regionName + "ASdasdasdasd");
  //   notifyListeners();
  // }

  List<RegionModel> regionList = [];
  final Map<String, List<RouteModel>> _cachedAvailableRoutesByRegion = {};

  void clearRegionListCache() {
    regionList.clear();
    debugPrint("🧹 [CACHE CLEARED] Region list cache invalidated in CustomerCareWebMainProvider");
  }

  void clearAvailableRoutesCache() {
    _cachedAvailableRoutesByRegion.clear();
    availableRoutes.clear();
    debugPrint("🧹 [CACHE CLEARED] Available routes cache invalidated in CustomerCareWebMainProvider");
  }

  Future<void> getRegionsForAddNewCustomer({bool forceRefresh = false}) async {
    if (!forceRefresh && regionList.isNotEmpty) {
      debugPrint("⚡ [CACHE HIT] Returning cached regions in CustomerCareWebMainProvider");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRegionsForAddNewCustomer',
    );
    try {
      final value = await db.collection("REGIONS").get();
      session.trackRead('REGIONS', 'get', value.docs.length);

      if (value.docs.isNotEmpty) {
        regionList.clear();

        for (var element in value.docs) {
          Map<String, dynamic> reg = element.data();

          regionList.add(
            RegionModel(
              element.id,
              reg["REGION_NAME"]?.toString() ?? "",
              false,
            ),
          );
        }
      }
    } catch (e) {
      print("Error fetching regions: $e");
    } finally {
      session.end();
    }
    notifyListeners();
  }

  Future<void> fetchRoutes(BuildContext context, String selectedRegion) async {
    CustomerCareWebMainProvider pro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    pro.getRoutesByRegionCCForRoute(context, selectedRegion);
  }

  bool routesLoading = false;

  void toggleRoutesLoading(bool value) {
    routesLoading = value;
    notifyListeners();
  }

  Future<void> getRoutesByRegionCCForRoute(
      BuildContext context, String region, {bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedAvailableRoutesByRegion.containsKey(region)) {
      debugPrint("⚡ [CACHE HIT] Returning cached routes for region $region in CustomerCareWebMainProvider");
      availableRoutes = List.from(_cachedAvailableRoutesByRegion[region]!);
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRoutesByRegionCCForRoute',
    );
    try {
      toggleRoutesLoading(true);
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: region) // Use region, not regionName
          .get();
      session.trackRead('ROUTES', 'get', querySnapshot.docs.length);

      print("Found ${querySnapshot.docs.length} routes for region $region");

      availableRoutes = querySnapshot.docs
          .map((doc) =>
              RouteModel.fromFirestore(doc.data() as Map<String, dynamic>))
          .toList();
      _cachedAvailableRoutesByRegion[region] = List.from(availableRoutes);
      // return routes;
      toggleRoutesLoading(false);
    } catch (e) {
      print("Error fetching routes by region: $e");
    } finally {
      session.end();
    }
  }

  Map<String, List<String>> _cachedRoutesByRegionCCMap = {};
  Map<String, List<String>> _cachedLocationsByRouteCCMap = {};

  void clearRoutesByRegionCCCache() {
    _cachedRoutesByRegionCCMap.clear();
  }

  void clearLocationsByRouteCCCache() {
    _cachedLocationsByRouteCCMap.clear();
  }

  Future<List<String>> getRoutesByRegionCC(
      BuildContext context, String region,
      {bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedRoutesByRegionCCMap.containsKey(region)) {
      return List<String>.from(_cachedRoutesByRegionCCMap[region]!);
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRoutesByRegionCC',
    );
    try {
      if (region.isEmpty) {
        print("No region selected, no routes to display");
        return [];
      } else {
        try {
          // Query Firestore for routes matching the region
          final querySnapshot = await db
              .collection("ROUTES")
              .where("REGION_NAME", isEqualTo: region)
              .get();
          session.trackRead('ROUTES', 'get', querySnapshot.docs.length);

          // Process the results
          List<String> routesList = [];

          for (var doc in querySnapshot.docs) {
            // Assuming ROUTE_NO is the field you want to extract
            String routeNo = doc.data()["ROUTE_NO"];
            routesList.add(routeNo);
          }

          _cachedRoutesByRegionCCMap[region] = List<String>.from(routesList);
          print("Routes for region $region: $routesList");
          return routesList;
        } catch (e) {
          print("Error fetching routes for region $region: $e");
          return [];
        }
      }
    } finally {
      session.end();
    }
  }
/////////////////////////////////////////////////////
  List<String>? _cachedCustomerCareStaffNamesList;

  void clearCustomerCareStaffNamesCache() {
    _cachedCustomerCareStaffNamesList = null;
  }

  Future<List<String>> fetchCustomerCareStaffNames({bool forceRefresh = false}) async {
    print(' RKFMRJFMRJFRF ');
    if (!forceRefresh && _cachedCustomerCareStaffNamesList != null && _cachedCustomerCareStaffNamesList!.isNotEmpty) {
      customerCareStaffNamesList = List.from(_cachedCustomerCareStaffNamesList!);
      notifyListeners();
      return customerCareStaffNamesList;
    }
    // Check if _cachedAgentsList already has customer care agents to avoid duplicate reads
    if (!forceRefresh && _cachedAgentsList != null && _cachedAgentsList!.isNotEmpty) {
      final names = _cachedAgentsList!
          .map((a) => a.agentName.trim())
          .where((n) => n.isNotEmpty)
          .toList();
      if (names.isNotEmpty) {
        customerCareStaffNamesList = names;
        _cachedCustomerCareStaffNamesList = List.from(names);
        notifyListeners();
        return customerCareStaffNamesList;
      }
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerCareStaffNames',
    );
    try {
      final querySnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care")
          .get();
      session.trackRead('STAFF_DETAILS', 'get', querySnapshot.docs.length);

      List<String> staffNames = [];
      List<Callbackmodel> loadedAgents = [];

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data != null) {
          final String staffName = (data["STAFF_NAME"] ?? data["NAME"] ?? "").toString().trim();
          if (staffName.isNotEmpty) {
            staffNames.add(staffName);
            loadedAgents.add(Callbackmodel(
              agentName: staffName,
              agentID: doc.id,
              agentPhone: (data["STAFF_PHONE"] ?? data["STAFF_PHONE_NUMBER"] ?? "").toString().trim(),
            ));
          }
        }
      }

      customerCareStaffNamesList = staffNames;
      _cachedCustomerCareStaffNamesList = List.from(staffNames);
      if (_cachedAgentsList == null || _cachedAgentsList!.isEmpty) {
        _cachedAgentsList = loadedAgents;
      }
      notifyListeners();

      print("Fetched Customer Care staff names: $customerCareStaffNamesList");
      return customerCareStaffNamesList;
    } catch (e) {
      print("Error fetching Customer Care staff names: $e");
      return [];
    } finally {
      session.end();
    }
  }

  String _routeNo = "";

  String get routeNo => _routeNo;
  String _routeID = "";
  set routeNo(String value) {
    _routeNo = value;
    notifyListeners();
  }

  String get routeID => _routeID;

  //
  // void setroute(String route) {
  //   _routeNo = route;
  //   notifyListeners();
  // }

  Future<List<String>> getLocationByRoutesCC(
      BuildContext context, String route,
      {bool forceRefresh = false}) async {
    final String cacheKey = "${_regionName}_$route";
    if (!forceRefresh && _cachedLocationsByRouteCCMap.containsKey(cacheKey)) {
      availableLoc = List<String>.from(_cachedLocationsByRouteCCMap[cacheKey]!);
      notifyListeners();
      return availableLoc;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getLocationByRoutesCC',
    );
    try {
      if (route.isEmpty) {
        print("No Routes selected, no Location to display");
        availableLoc = [];
        return [];
      } else {
        try {
          // Query Firestore for routes matching the region
          var querySnapshot = await db
              .collection("LOCATIONS")
              .where("LOCATION_ROUTE", isEqualTo: route)
              .get();
          session.trackRead('LOCATIONS', 'get', querySnapshot.docs.length);

          List<DocumentSnapshot> docs = querySnapshot.docs;
          if (docs.isEmpty) {
            final routeInt = int.tryParse(route);
            if (routeInt != null) {
              final queryInt = await db
                  .collection("LOCATIONS")
                  .where("LOCATION_ROUTE", isEqualTo: routeInt)
                  .get();
              session.trackRead('LOCATIONS', 'get', queryInt.docs.length);
              docs = queryInt.docs;
            }
          }

          // Process the results
          List<String> locationList = [];

          for (var doc in docs) {
            final data = doc.data() as Map<String, dynamic>;
            final locRegion = data["LOCATION_REGION"]?.toString().trim();
            if (_regionName.isNotEmpty &&
                locRegion != null &&
                locRegion.isNotEmpty &&
                locRegion != "-") {
              if (locRegion.toLowerCase() != _regionName.toLowerCase()) {
                continue;
              }
            }
            String location = data["LOCATION_NAME"] ?? "-";
            if (location != "-" &&
                location.trim().isNotEmpty &&
                !locationList.contains(location.trim())) {
              locationList.add(location.trim());
            }
          }

          print("Location for Routesssss $route: $locationList");
          availableLoc = locationList;
          _cachedLocationsByRouteCCMap[cacheKey] = List<String>.from(locationList);
          return locationList;
        } catch (e) {
          print("Error fetching Location for Routes $route: $e");
          availableLoc = [];
          return [];
        }
      }
    } finally {
      session.end();
      notifyListeners();
    }
  }

  Future<List<String>> getLocationByRegionCC(
      BuildContext context, String region) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getLocationByRegionCC',
    );
    try {
      if (region.isEmpty) {
        print("No region selected, no Location to display");
        availableLoc = [];
        notifyListeners();
        return [];
      } else {
        final uri = Uri.parse('$backendUrl/api/admin/fetch-locations-by-region-bigquery');

        final response = await http.post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'region': region,
          }),
        );

        if (response.statusCode == 200) {
          final decoded = jsonDecode(response.body) as Map<String, dynamic>;
          if (decoded['success'] == true && decoded['data'] is List) {
            final List<dynamic> rawList = decoded['data'];

            List<String> locationList = [];
            for (var item in rawList) {
              if (item is Map<String, dynamic>) {
                String location = item["LOCATION_NAME"]?.toString() ?? "-";
                if (location != "-" && location.isNotEmpty) {
                  locationList.add(location);
                }
              } else if (item is String) {
                if (item != "-" && item.isNotEmpty) {
                  locationList.add(item);
                }
              }
            }

            print("Location for Region $region: $locationList");
            availableLoc = locationList;
            notifyListeners();
            return locationList;
          }
        }
        else{
          debugPrint(
              'getLocationByRegionCC failed: ${response.statusCode} ${response.body}');
        }

        print("Failed to fetch locations from BigQuery, status: ${response.statusCode}");
        availableLoc = [];
        notifyListeners();
        return [];
      }
    } catch (e) {
      print("Error fetching Location for Region $region: $e");
      return [];
    } finally {
      session.end();
    }
  }

  Map<String, String> _buildingIdMap = {};
  String _buildingId = "";

  String get buildingId => _buildingId;

  Map<String, String> get buildingIdMap => _buildingIdMap;

  void setBuildingId(String id) {
    _buildingId = id;
    notifyListeners();
  }

  String _buildingName = "";

  String get buildingName => _buildingName;
  void setBuildingRoute(String routeNumber) {
    routeController.text = routeNumber;
    notifyListeners();
  }

  void setBuildingNAme(BuildingModel building) {
    _buildingName = building.buildingName;
    buildingNameController.text = building.buildingName;
    if (building.buildingNumber.isNotEmpty) {
      buildingNumberController.text = building.buildingNumber;
    } else {
      buildingNumberController.clear();
    }
    if (building.buildingLocation.isNotEmpty) {
      customerBuildingLocation.text = building.buildingLocation;
    }
    if (building.latitude != 0 && building.longitude != 0) {
      enquiryBuildingLocationLatitude = building.latitude.toString();
      enquiryBuildingLocationLongitude = building.longitude.toString();
    } else if (building.buildingLocation.isNotEmpty) {
      final parsed = parseLatLngFromUrlOrText(building.buildingLocation);
      if (parsed != null) {
        enquiryBuildingLocationLatitude = parsed.latitude.toString();
        enquiryBuildingLocationLongitude = parsed.longitude.toString();
      }
    }
    notifyListeners();
  }

  Future<List<String>> getBuldingNameByLocationCC(
      BuildContext context, String loc) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getBuldingNameByLocationCC',
    );
    if (loc.isEmpty) {
      print("No Locations selected, no Buldingname to display");
      return [];
    } else {
      try {
        // Query Firestore for routes matching the region
        final querySnapshot = await db
            .collection("BUILDINGS")
            .where("LOCATION", isEqualTo: loc)
            // .where("BUILDING_LOCATION", isEqualTo: loc)
            .get();
        session.trackRead('BUILDINGS', 'get', querySnapshot.docs.length);

        // Process the results

        List<String> buldingNameList = [];
        _buildingIdMap.clear();

        for (var doc in querySnapshot.docs) {
          // Assuming ROUTE_NO is the field you want to extract
          String building = doc.data()["BUILDING_NAME"] ?? "NA";
          String buildingId = doc.id;
          buldingNameList.add(building);
          _buildingIdMap[building] = buildingId; // Store the name-id mapping
        }

        print("building for Location $loc: $buldingNameList");
        print("Building ID map: $_buildingIdMap");
        return buldingNameList;
      } catch (e) {
        print("Error fetching building for Location $loc: $e");
        return [];
      } finally {
        session.end();
      }
    }
  }

  List<BuildingModel> buildingsList = [];
  List<BuildingModel> filteredBuildingsList = [];

  // List<BuildingModel> availablenames = [];

  // Future<List<BuildingModel>> getBuldingNameByLocationCCForNew(
  //   String region,
  //   String route,
  //   String location, {
  //   bool filterByRoute = true,
  // }) async {
  //   final session = FirestoreLogger.I.startSession(
  //     functionName: 'getBuldingNameByLocationCCForNew',
  //   );
  //   try {
  //     final uri = Uri.parse('$backendUrl/api/admin/fetch-building-names-bigquery');
  //
  //     final response = await http.post(
  //       uri,
  //       headers: {'Content-Type': 'application/json'},
  //       body: jsonEncode({
  //         'region': region,
  //         'route': route,
  //         'location': location,
  //         'filterByRoute': filterByRoute,
  //       }),
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final decoded = jsonDecode(response.body) as Map<String, dynamic>;
  //       if (decoded['success'] == true && decoded['data'] is List) {
  //         final List<dynamic> rawList = decoded['data'];
  //
  //         double parseDouble(dynamic value) {
  //           if (value is num) return value.toDouble();
  //           if (value is String) return double.tryParse(value) ?? 0.0;
  //           return 0.0;
  //         }
  //
  //         final List<BuildingModel> tempList = rawList.map((item) {
  //           final data = item as Map<String, dynamic>;
  //           String buildingId = data["BUILDING_ID"]?.toString() ?? "";
  //
  //           return BuildingModel(
  //             buildingId,
  //             data["BUILDING_NAME"] ?? "",
  //             data["BUILDING_NUMBER"] ?? "",
  //             data["ROUTE_NUMBER"] ?? "",
  //             data["BUILDING_LOCATION"] ?? "",
  //             data["LOCATION"] ?? "",
  //             data["DELIVERY_DAY"] is List
  //                 ? data["DELIVERY_DAY"]
  //                 : (data["DELIVERY_DAY"] != null ? [data["DELIVERY_DAY"]] : []),
  //             data["REGION"] ?? "",
  //             data["REGION_ID"] ?? "",
  //             parseDouble(data["LATITUDE"]),
  //             parseDouble(data["LONGITUDE"]),
  //             data["SECTION"] ?? "",
  //           );
  //         }).toList();
  //
  //         buildingsList = tempList;
  //         filteredBuildingsList = tempList;
  //
  //         notifyListeners(); // ✅ only once
  //
  //         return tempList;
  //       }
  //     }
  //
  //     debugPrint("BigQuery fetch failed with status ${response.statusCode}, fallback to Firestore");
  //
  //     // 🔹 Fallback query to Firestore
  //     var query = db.collection("BUILDINGS").where("REGION", isEqualTo: region);
  //
  //     // 🔹 Apply route filter ONLY when true
  //     if (filterByRoute && route.isNotEmpty) {
  //       query = query.where("ROUTE_NUMBER", isEqualTo: route);
  //     }
  //
  //     final QuerySnapshot querySnapshot = await query.get();
  //     session.trackRead('BUILDINGS', 'get', querySnapshot.docs.length);
  //     if (querySnapshot.docs.isEmpty) {
  //       buildingsList = [];
  //       filteredBuildingsList = [];
  //       notifyListeners();
  //       return [];
  //     }
  //     final List<BuildingModel> tempList = querySnapshot.docs.map((doc) {
  //       double parseDouble(dynamic value) {
  //         if (value is num) return value.toDouble();
  //         if (value is String) return double.tryParse(value) ?? 0.0;
  //         return 0.0;
  //       }
  //
  //       final data = doc.data() as Map<String, dynamic>;
  //       String buildingId = data["BUILDING_ID"]?.toString() ?? doc.id;
  //
  //       return BuildingModel(
  //         buildingId,
  //         data["BUILDING_NAME"] ?? "",
  //         data["BUILDING_NUMBER"] ?? "",
  //         data["ROUTE_NUMBER"] ?? "",
  //         data["BUILDING_LOCATION"] ?? "",
  //         data["LOCATION"] ?? "",
  //         data["DELIVERY_DAY"] is List
  //             ? data["DELIVERY_DAY"]
  //             : (data["DELIVERY_DAY"] != null ? [data["DELIVERY_DAY"]] : []),
  //         data["REGION"] ?? "",
  //         data["REGION_ID"] ?? "",
  //         parseDouble(data["LATITUDE"]),
  //         parseDouble(data["LONGITUDE"]),
  //         data["SECTION"] ?? "",
  //       );
  //     }).toList();
  //
  //     buildingsList = tempList;
  //     filteredBuildingsList = tempList;
  //
  //     notifyListeners(); // ✅ only once
  //
  //     return tempList;
  //   } catch (error) {
  //     debugPrint("Error fetching buildings: $error");
  //     return [];
  //   } finally {
  //     session.end();
  //   }
  // }

  Future<List<BuildingModel>> getBuldingNameByLocationCCForNew(
      String region,
      String route,
      String location, {
        bool filterByRoute = true,
      }) async {
    try {
      final uri = Uri.parse('$backendUrl/api/admin/fetch-building-names-bigquery');

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'region': region,
          'route': route,
          'location': location,
          'filterByRoute': filterByRoute,
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true && decoded['data'] is List) {
          final List<dynamic> rawList = decoded['data'];

          double parseDouble(dynamic value) {
            if (value is num) return value.toDouble();
            if (value is String) return double.tryParse(value) ?? 0.0;
            return 0.0;
          }

          final List<BuildingModel> tempList = rawList.map((item) {
            final data = item as Map<String, dynamic>;
            String buildingId = data["BUILDING_ID"]?.toString() ?? "";

            return BuildingModel(
              buildingId,
              data["BUILDING_NAME"] ?? "",
              data["BUILDING_NUMBER"] ?? "",
              data["ROUTE_NUMBER"] ?? "",
              data["BUILDING_LOCATION"] ?? "",
              data["LOCATION"] ?? "",
              data["DELIVERY_DAY"] is List
                  ? data["DELIVERY_DAY"]
                  : (data["DELIVERY_DAY"] != null ? [data["DELIVERY_DAY"]] : []),
              data["REGION"] ?? "",
              data["REGION_ID"] ?? "",
              parseDouble(data["LATITUDE"]),
              parseDouble(data["LONGITUDE"]),
              data["SECTION"] ?? "",
            );
          }).toList();

          buildingsList = tempList;
          filteredBuildingsList = tempList;
          notifyListeners();

          return tempList;
        }
      }

      debugPrint(
          "Building fetch failed with status ${response.statusCode}: ${response.body}");
      buildingsList = [];
      filteredBuildingsList = [];
      notifyListeners();
      return [];
    } catch (error) {
      debugPrint("Error fetching buildings: $error");
      buildingsList = [];
      filteredBuildingsList = [];
      notifyListeners();
      return [];
    }
  }

  DateTime _selectedDeliveryDate = DateTime.now(); // Default to today's date

  DateTime get selectedDeliveryDate => _selectedDeliveryDate;

  void setDeliveryDate(DateTime newDate) {
    _selectedDeliveryDate = newDate;
    notifyListeners();
  }

  String? _selectedRoutes; // Store selected route

  String? get selectedRoutes => _selectedRoutes;
  void changeRoutId(String routeNumber) {
    selectedPhoneOrderRouteId = routeNumber;
    notifyListeners();
  }

  void setRouteSelection(String selection) {
    routeController.text = selection;
    notifyListeners();

    updateSelectedRoutes(selection);
    print("Set route selection1111111111:$selection");
  }

  String? _selectedLocations; // Store selected route

  String? get selectedLocations => _selectedLocations;

  void setLocationSelection(String selection) {
    locationController.text = selection;
    _selectedLocations = selection;
    notifyListeners();
    updateSelectedLocations(selection);
    print("Set location selection:$selection");
  }

  void updateSelectedLocations(String selection) {
    _selectedLocations = selection;

    if (locationController.text != selection) {
      locationController.text = selection;
    }
    notifyListeners();

    print("Set location selection: $selection");
  }

  void updateSelectedRoutes(String selection) {
    _selectedRoutes = selection;

    if (routeController.text != selection) {
      routeController.text = selection;
    }
    notifyListeners();

    print("Set route selection: $selection");
    print(_selectedRoutes);
  }

  ///3
  String? _selectedBuildingName;

  String? get selectedBuildingName => _selectedBuildingName;

  void setBuildingNameSelection(String selection) {
    buildingNameController.text = selection;
    _selectedBuildingName = selection;
    notifyListeners();
    updateSelectedBuildingName(selection);
    print("Set Building name selection:$selection");
  }

  void setBuildingNumberSelection(String selection) {
    buildingNumberController.text = selection;
    notifyListeners();
    print("Set Building name selection:$selection");
  }

  String _sectionNo = "";

  String? get sectionNo => _sectionNo;

  void setSectionNo(String selectedSection) {
    _sectionNo = selectedSection;
    notifyListeners();
  }

  void updateSelectedBuildingName(String selection) {
    _selectedBuildingName = selection;

    if (buildingNameController.text != selection) {
      buildingNameController.text = selection;
    }
    notifyListeners();

    print("Set Building name  selection: $selection");
  }

  final TextEditingController routeController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController buildingNameController = TextEditingController();

  void cleardata() {
    print("SDdssdsd");
    selectedDeliveryDays.clear();
    _selectedDeliveryDays.clear();
    customerDeliveryDayNameController.text = '';
    customerBuildingLocation.clear();
    selectedNewConnectionImage = null;
    compressedImage = null;
    routeController.clear();
    customerNameController.clear();
    noOfDispenserController.clear();
    remarkController.clear();
    weeklyConsumptionController.clear();
    previousAmountController.clear();
    whatsAppNumberController.clear();
    currentSupplierNewController.clear();
    currentSupplierController.clear();
    enquiryCustomerCurrentSupplierIdCt.clear();
    tempRemarkController.clear();
    emailController.clear();
    floorController.clear();
    roomController.clear();
    buildingNumberController.clear();
    locationController.clear();
    availableLoc.clear();
    clearLocationsByRouteCCCache();
    buildingNameController.clear();
    buildingNumberController.clear();
    fiveGallonDepositController.clear();
    fiveGallonFacilityController.clear();
    customerBuildingLocation.clear();
    enquiryBuildingLocationLatitude = null;
    enquiryBuildingLocationLongitude = null;
    streetNameController.clear();
    landMarkController.clear();
    whatsappNumbers.clear(); // Use clear() instead of reassigning
    trnNumberController.clear();
    authorityNameController.clear();
    authorityNumberController.clear();
    designationController.clear();
    customerMsgController.clear();
    creditLimitController.clear();
    _assignedTo = 'Sales Manager';
    _sectionNo = '';
    _selectedBuildingName = '';
    _buildingId = '';
    _regionName = '';
    _regionId = '';
    isBachelor = false;
    isPetBottleCustomer = false;
    isLandline = false;
    isCreditCustomer = false;
    _selectedCustomerType = '';
    _selectedActionIndex = 0;
    selectedProductsForCC.clear();
    couponSelections.clear();
    _isDoNotDisturb = 'no';
    _selectedDeliveryDate = DateTime.now();
    _selectedDate = null;
    enquiryFollowUpDate = null;
    _isUrgent = false;
    isExistingCustomer = false;
    isSameAsMobile = false;
    _selectedPaymentMethod = 'Cash';
    selectedPaymentMode = null;
    selectedPaymentTerm = null;
    customerVatType = 'INCLUDING';
    _selectedRoutes = null;
    _selectedLocations = null;
    _activeAddCustomerDraftDocId = null;
    messageController.clear();
    mainRoadController.clear();
    enquiryCustomerStaffPhoneCt.clear();
    enquiryCustomerFOCBottleCt.clear();
    bottlePriceController.clear();
    mobileNumberController.clear();
    customerMobileNumbers.clear();
    for (var role in jobRollsList) {
      role.isJobRollSelected = false;
    }
    selectedAgents.clear();
    selectedExecutive.clear();
    selectedAll = false;
    selectSalesExecutiveAll = false;
    selectedPhoneOrderRouteId = null;
    selectedPhoneOrderRegionId = '';
    selectedPhoneOrderRegionName = '';
    showRouteDropdown = false;
    notifyListeners(); // Notify widgets of the state change
  }

  void cleardataForServiceRequest() {
    selectedComplaintForComplaintForm = '';
    selectedServiceImage = null;
    jobRollsList.forEach(
      (element) => element.isJobRollSelected = false,
    );
    briefTheComplaintCT.text = '';
    selectedAll = false;
    selectedAgents.clear();
    notifyListeners(); // Notify widgets of the state change
  }

  // List<Map<String, dynamic>> _buildings = [];
  //
  // List<Map<String, dynamic>> get buildings => _buildings;
  //
  // Future<void> fetchBuildings(String region) async {
  //   try {
  //     QuerySnapshot querySnapshot = await db
  //         .collection('BUILDINGS')
  //         .where('REGION', isEqualTo: region)
  //         .get();
  //     _buildings = querySnapshot.docs.map((doc) {
  //       Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //
  //       return {
  //         "route": data.containsKey("ROUTE") ? data["ROUTE"] : "-",
  //         "location": data.containsKey("LOCATION") ? data["LOCATION"] : "-",
  //         "buildingName": data.containsKey("BUILDING_NAME") ? data["BUILDING_NAME"] : "-",
  //       };
  //     }).toList();
  //     print("Fetched Buildings: $_buildings");
  //     notifyListeners();
  //   } catch (e) {
  //     print("Error fetching buildings: $e");
  //   }
  // }

  List<CouponModel> couponsList = [];

  // Future<void> fetchCoupons(String region) async {
  //   try {
  //     QuerySnapshot querySnapshot = await FirebaseFirestore.instance
  //         .collection("COUPONS")
  //         .where("REGION", isEqualTo: region)
  //         .get();
  //
  //     List<CouponModel> couponList = querySnapshot.docs.map((doc) {
  //       return CouponModel.fromJson(doc.data() as Map<String, dynamic>);
  //     }).toList();
  //
  //     coupons = couponList;
  //     notifyListeners(); // Notify UI of changes
  //
  //     // Print selected region and coupon names
  //     print("Coupons available in $region:");
  //     for (var coupon in coupons) {
  //       print(" - ${coupon.name}");
  //     }
  //     // for (var coupon in couponList) {
  //     //   print("Coupon Name: ${coupon.name}");
  //     // }
  //   } catch (e) {
  //     print("Error fetching coupons: $e");
  //   }
  // }
  ///2
  // Future<void> fetchCoupons() async {
  //   try {
  //     QuerySnapshot querySnapshot = await FirebaseFirestore.instance
  //         .collection("COUPONS")
  //         .get();
  //
  //     List<CouponModel> couponList = querySnapshot.docs.map((doc) {
  //       return CouponModel.fromJson(doc.data() as Map<String, dynamic>);
  //     }).toList();
  //
  //     coupons = couponList;
  //     notifyListeners(); // Notify UI of changes
  //
  //     // Print selected region and coupon names
  //     // print("Coupons available in $region:");
  //     for (var coupon in coupons) {
  //       print(" - ${coupon.name}");
  //     }
  //     // for (var coupon in couponList) {
  //     //   print("Coupon Name: ${coupon.name}");
  //     // }
  //   } catch (e) {
  //     print("Error fetching coupons: $e");
  //   }
  // }
  ///3
  Future<void> fetchCoupons() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCoupons',
    );
    try {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection("COUPONS").get();
      session.trackRead('COUPONS', 'get', querySnapshot.docs.length);

      // Filter coupons containing specific bottle-related names
      List<CouponModel> couponList = querySnapshot.docs
          .map(
              (doc) => CouponModel.fromJson(doc.data() as Map<String, dynamic>))
          .where((coupon) {
        // Add conditions to match your specific bottle-related names
        List<String> bottleNames = [
          '28 bottle + Cooler',
          '28 bottle',
          '58 bottle',
          '11 bottle'
        ];
        return bottleNames.any(
            (name) => coupon.name.toLowerCase().contains(name.toLowerCase()));
      }).toList();

      couponsList = couponList;
      notifyListeners(); // Notify UI of changes

      // Print filtered coupon names
    } catch (e) {
      print("Error fetching coupons: $e");
    } finally {
      session.end();
    }
  }

  List<ProductClass> fiveGallonProducts = [];
  List<ProductClass> petBottleProducts = [];
  List<ProductClass> accessoryProducts = [];

  // Separated name lists for dropdown
  List<String> accessoryProductNames = [];
  List<String> petBottleProductNames = [];

  void clearProductsCache() {
    fiveGallonProducts.clear();
    petBottleProducts.clear();
    accessoryProducts.clear();
    accessoryProductNames.clear();
    petBottleProductNames.clear();
    debugPrint("🧹 [CACHE CLEARED] Products cache invalidated in CustomerCareWebMainProvider");
  }

  Future<void> fetchAllProducts({bool forceRefresh = false}) async {
    if (!forceRefresh &&
        (fiveGallonProducts.isNotEmpty ||
            petBottleProducts.isNotEmpty ||
            accessoryProducts.isNotEmpty)) {
      debugPrint("⚡ [CACHE HIT] Returning cached products in CustomerCareWebMainProvider");
      notifyListeners();
      return;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllProducts',
    );
    try {
      // Clear existing lists using a single method
      _clearProductLists();

      // Fetch products from Firestore
      QuerySnapshot querySnapshot = await db.collection("PRODUCTS").get();
      session.trackRead('PRODUCTS', 'get', querySnapshot.docs.length);

      // Process each document
      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> productData = doc.data() as Map<String, dynamic>;

        _processProductDocument(productData);
      }
      // Logging for Five Gallon Products
      // print('--- Five Gallon Products ---');
      // print('Total Five Gallon Products: ${fiveGallonProducts.length}');
      // for (var product in fiveGallonProducts) {
      //   print('Product Name: ${product.productName}');
      //   print('Product Category: ${product.productCategoryName}');
      //   print('---');
      // }

      // // Logging for Pet Bottle Products
      // print('\n--- Pet Bottle Products ---');
      // print('Total Pet Bottle Products: ${petBottleProducts.length}');
      // for (var product in petBottleProducts) {
      //   print('Product Name: ${product.productName}');
      //   print('Product Category: ${product.productCategoryName}');
      //   print('---');
      // }

      // // Logging for Accessory Products
      // print('\n--- Accessory Products ---');
      // print('Total Accessory Products: ${accessoryProducts.length}');
      // for (var product in accessoryProducts) {
      //   print('Product Name: ${product.productName}');
      //   print('Product Category: ${product.productCategoryName}');
      //   print('---');
      // }

      // // Logging for Product Names
      // print('\n--- Product Names ---');
      // print('Accessory Product Names: $accessoryProductNames');
      // print('Pet Bottle Product Names: $petBottleProductNames');
    } catch (e) {
      print('Error fetching products: $e');
    }
    print('1828181818118');
    notifyListeners();
    session.end();
  }

  void _clearProductLists() {
    fiveGallonProducts.clear();
    petBottleProducts.clear();
    accessoryProducts.clear();
    accessoryProductNames.clear();
    petBottleProductNames.clear();
  }

  void _processProductDocument(Map<String, dynamic> productData) {
    // Update dropdown name lists
    final category = productData['PRODUCT_CATEGORY_NAME'] ?? '';
    final name = productData['PRODUCT_NAME'] ?? '';

    // Create ProductClass object
    ProductClass product = ProductClass.fromFirestore(productData);

    // Categorize product
    switch (product.productCategoryName) {
      case "Five Gallon Bottle":
        fiveGallonProducts.add(product);
        break;
      case "Pet Bottles":
        petBottleProducts.add(product);
        petBottleProductNames.add(name);
        break;
      case "Accessories":
        accessoryProducts.add(product);
        accessoryProductNames.add(name);
        break;
    }
  }

  ///---
  // Product count management
  List<int> _productQuantities = List.generate(10, (index) => 0);

  int getProductQuantity(int index) => _productQuantities[index];

  void increaseProductQuantity(int index) {
    _productQuantities[index]++;
    selectedProductsForCC[index].quantity =
        _productQuantities[index].toDouble();
    notifyListeners();
  }

  void decreaseProductQuantity(int index) {
    if (_productQuantities[index] > 0) {
      _productQuantities[index]--;
      selectedProductsForCC[index].quantity =
          _productQuantities[index].toDouble();
      notifyListeners();
    }
  }

// List to store selected products in the cart

  // void addProductForCC(String productName, String category, String? productPlan,
  //     AdminProvider adminProvider) {
  //   String productPrice = '0.0';
  //   int productIndex = -1;
  //
  //   if (category == 'Accessories') {
  //     productIndex = adminProvider.accessoriesNames.indexOf(productName);
  //     if (productIndex != -1 &&
  //         productIndex < adminProvider.accessoriesLocationPrices.length) {
  //       productPrice = adminProvider
  //           .accessoriesLocationPrices[productIndex].dubai.offerPrice;
  //     }
  //   } else if (category == 'Pet Bottles') {
  //     productIndex = adminProvider.petBottlesNames.indexOf(productName);
  //     if (productIndex != -1 &&
  //         productIndex < adminProvider.petBottlesLocationPrices.length) {
  //       productPrice = adminProvider
  //           .petBottlesLocationPrices[productIndex].dubai.offerPrice;
  //     }
  //   } else if (category == 'Coupons') {
  //     productPrice = '0.0';
  //   }
  //
  //   int existingProductIndex = selectedProductsForCC.indexWhere((product) =>
  //       product.productName == productName &&
  //       product.productCategory == category);
  //
  //   if (existingProductIndex != -1) {
  //     selectedProductsForCC[existingProductIndex].quantity++;
  //     _productQuantities[existingProductIndex]++;
  //   } else {
  //     selectedProductsForCC.add(SelectedProduct(
  //       productName: productName,
  //       productCategory: category,
  //       productPlan: productPlan,
  //       price: productPrice,
  //     ));
  //     _productQuantities[selectedProductsForCC.length - 1] = 1;
  //   }
  //
  //   notifyListeners();
  // }

  List<SelectedProduct> selectedProductsForCC = [];

  // void addProductForCC(String productID, String productName, String category,
  //     String region, AdminProvider adminProvider) {
  //   // Find the selected product from the appropriate list
  //   NewProduct? selectedProduct;
  //   switch (category.toLowerCase()) {
  //     case 'coupons':
  //       selectedProduct = couponsListNew.firstWhere(
  //             (product) => product.productName == productName,
  //         orElse: () =>
  //             NewProduct(
  //               productId: '',
  //               productName: '',
  //               productCategoryName: '',
  //               productCategoryId: '',
  //               productImage: '',
  //               productDescription: '',
  //               addedBy: '',
  //               addedByName: '',
  //               addedTime: DateTime.now(),
  //               productPrices: {},
  //             ),
  //       );
  //       break;
  //     case 'accessories':
  //       selectedProduct = accessoriesListNew.firstWhere(
  //             (product) => product.productName == productName,
  //         orElse: () =>
  //             NewProduct(
  //               productId: '',
  //               productName: '',
  //               productCategoryName: '',
  //               productCategoryId: '',
  //               productImage: '',
  //               productDescription: '',
  //               addedBy: '',
  //               addedByName: '',
  //               addedTime: DateTime.now(),
  //               productPrices: {},
  //             ),
  //       );
  //       break;
  //     case 'pet bottles':
  //       selectedProduct = petBottlesListNew.firstWhere(
  //             (product) => product.productName == productName,
  //         orElse: () =>
  //             NewProduct(
  //               productId: '',
  //               productName: '',
  //               productCategoryName: '',
  //               productCategoryId: '',
  //               productImage: '',
  //               productDescription: '',
  //               addedBy: '',
  //               addedByName: '',
  //               addedTime: DateTime.now(),
  //               productPrices: {},
  //             ),
  //       );
  //       break;
  //     case 'five gallon bottle':
  //       selectedProduct = fiveGallonListNew.firstWhere(
  //               (product) => product.productName == productName,
  //           orElse: () =>
  //               NewProduct(
  //                   productId: "",
  //                   productName: productName,
  //                   productCategoryName: "",
  //                   productCategoryId: "",
  //                   productImage: "",
  //                   productDescription: "",
  //                   addedBy: "",
  //                   addedByName: "",
  //                   addedTime: DateTime.now(),
  //                   productPrices: {}
  //               )
  //       );
  //   }
  //
  //   if (selectedProduct!.productId.isNotEmpty) {
  //     // Check if productId already exists in selectedProductsForCC
  //     bool productExists = selectedProductsForCC
  //         .any((item) => item.productID == selectedProduct!.productId);
  //     if (productExists) {
  //       print(
  //           'Product $productName (ID: ${selectedProduct
  //               .productId}) already in selectedProductsForCC');
  //       return;
  //     }
  //
  //     // Get price from productPrices (default to Dubai region for simplicity)
  //     final priceData = selectedProduct!.productPrices[region] ??
  //         ProductPrice(offPrice: 0.0, price: 0.0, offerPrice: 0.0);
  //     print(priceData.price);
  //     print(priceData.offerPrice);
  //     print("priceData.offerPrice");
  //     selectedProduct!.productPrices.forEach((region, priceData) {
  //       print('Region: $region, Price: ${priceData
  //           .price}, Offer Price: ${priceData
  //           .offerPrice}, Off Price: ${priceData.offPrice}');
  //     });
  //     final price = priceData.offerPrice > 0 ? priceData.offerPrice : priceData
  //         .price;
  //
  //     // Create a SelectedProduct instance
  //     final selected = SelectedProduct(
  //       productID: selectedProduct.productId,
  //       productName: selectedProduct.productName,
  //       productCategory: category,
  //       price: "${price.toStringAsFixed(2)} AED",
  //       quantity: 1.0,
  //       offerPrice: priceData.offerPrice > 0
  //           ? "${priceData.offerPrice.toStringAsFixed(2)} AED"
  //           : null,
  //       offerPercentage: priceData.offerPrice > 0 && priceData.price > 0
  //           ? "${(((priceData.price - priceData.offerPrice) / priceData.price) *
  //           100).toStringAsFixed(0)}%"
  //           : null,
  //     );
  //
  //     // Add to selectedProductsForCC list
  //     selectedProductsForCC.add(selected);
  //     notifyListeners();
  //     print(
  //         'Added $productName to selectedProductsForCC: ${selectedProductsForCC
  //             .length} items');
  //   } else {
  //     print('Product $productName not found in $category');
  //   }
  // }
  void ensureFilledFiveGallonSelected({
    required String region,
  }) {
    print("called fivegallon");
    print(region);
    final alreadyExists = selectedProductsForCC.any(
      (e) => e.productName == "Filled Five Gallon Bottle",
    );

    if (alreadyExists) return;

    final product = fiveGallonListNew.firstWhere(
      (p) => p.productName == "Filled Five Gallon Bottle",
    );
    print(region);
    print("region called");
    final priceData = product.productPrices[region] ??
        ProductPrice(price: 0, offerPrice: 0, offPrice: 0);

    selectedProductsForCC.add(
      SelectedProduct(
        productID: product.productId,
        productName: product.productName,
        productCategory: "five gallon bottle",
        price: "${priceData.price.toStringAsFixed(2)} AED",
        quantity: 0,
      ),
    );

    notifyListeners();
  }

  void addProductForCC(
      String productId, String productName, String category, String region) {
    // Find the selected product from the appropriate list
    NewProduct? selectedProduct;
    switch (category.toLowerCase()) {
      case 'accessories':
        selectedProduct = accessoriesListNew.firstWhere(
          (product) => product.productId == productId, // Match by productId
          orElse: () => NewProduct(
            productId: '',
            productName: '',
            productCategoryName: '',
            productCategoryId: '',
            productImage: '',
            productDescription: '',
            addedBy: '',
            addedByName: '',
            addedTime: DateTime.now(),
            productPrices: {},
          ),
        );
        break;
      case 'pet bottles':
        selectedProduct = petBottlesListNew.firstWhere(
          (product) => product.productId == productId,
          orElse: () => NewProduct(
            productId: '',
            productName: '',
            productCategoryName: '',
            productCategoryId: '',
            productImage: '',
            productDescription: '',
            addedBy: '',
            addedByName: '',
            addedTime: DateTime.now(),
            productPrices: {},
          ),
        );
        break;
      case 'five gallon bottle':
        selectedProduct = fiveGallonListNew.firstWhere(
          (product) =>
              product.productId == productId ||
              product.productCategoryName.toLowerCase() ==
                  'five gallon bottle' ||
              product.productName.toLowerCase() ==
                  'filled five gallon bottle',
          orElse: () => NewProduct(
            productId: productId.isNotEmpty
                ? productId
                : 'FIVE_GALLON_BOTTLE_$region',
            productName: productName.isNotEmpty
                ? productName
                : 'Filled Five Gallon Bottle',
            productCategoryName: 'Five Gallon Bottle',
            productCategoryId: '',
            productImage: '',
            productDescription: '',
            addedBy: '',
            addedByName: '',
            addedTime: DateTime.now(),
            productPrices: {},
          ),
        );
        break;
      case 'coupons':
        selectedProduct = couponsListNew.firstWhere(
          (product) => product.productId == productId,
          orElse: () => NewProduct(
            productId: '',
            productName: '',
            productCategoryName: '',
            productCategoryId: '',
            productImage: '',
            productDescription: '',
            addedBy: '',
            addedByName: '',
            addedTime: DateTime.now(),
            productPrices: {},
          ),
        );
        break;
      case 'others':
        selectedProduct = othersListNew.firstWhere(
          (product) => product.productId == productId,
          orElse: () => NewProduct(
            productId: '',
            productName: '',
            productCategoryName: '',
            productCategoryId: '',
            productImage: '',
            productDescription: '',
            addedBy: '',
            addedByName: '',
            addedTime: DateTime.now(),
            productPrices: {},
          ),
        );
        break;
    }

    if (selectedProduct != null && selectedProduct.productId.isNotEmpty) {
      // Store productId in local variable to avoid null safety issues
      final foundProductId = selectedProduct.productId;
      final foundProductName = selectedProduct.productName.isNotEmpty
          ? selectedProduct.productName
          : productName;

      final isFiveGallon = category.toLowerCase() == 'five gallon bottle' ||
          foundProductName.toLowerCase() == 'filled five gallon bottle' ||
          foundProductId.startsWith('FIVE_GALLON_BOTTLE_');

      // Toggle selection
      bool productExists = selectedProductsForCC.any((item) =>
          item.productID == foundProductId ||
          (isFiveGallon &&
              (item.productCategory.toLowerCase() == 'five gallon bottle' ||
                  item.productName.toLowerCase() ==
                      'filled five gallon bottle')) ||
          (foundProductName.isNotEmpty &&
              item.productName.toLowerCase().trim() ==
                  foundProductName.toLowerCase().trim()));
      if (productExists) {
        selectedProductsForCC.removeWhere((item) =>
            item.productID == foundProductId ||
            (isFiveGallon &&
                (item.productCategory.toLowerCase() == 'five gallon bottle' ||
                    item.productName.toLowerCase() ==
                        'filled five gallon bottle')) ||
            (foundProductName.isNotEmpty &&
                item.productName.toLowerCase().trim() ==
                    foundProductName.toLowerCase().trim()));
        print(
            'Removed $productName (ID: $foundProductId) from selectedProductsForCC');
      } else {
        final activeRegion = region.isNotEmpty ? region : regionName;
        // Get price from productPrices with case-insensitive fallback and default fallback
        final priceData = selectedProduct.getPriceForRegion(activeRegion);
        final price = priceData.price;

        final selected = SelectedProduct(
          productID: foundProductId,
          productName: foundProductName,
          productCategory: category,
          price: "${price.toStringAsFixed(2)} AED",
          quantity: 1.0,
          offerPrice: priceData.offerPrice > 0
              ? "${priceData.offerPrice.toStringAsFixed(2)} AED"
              : null,
          offerPercentage: priceData.offerPrice > 0 && priceData.price > 0
              ? "${(((priceData.price - priceData.offerPrice) / priceData.price) * 100).toStringAsFixed(0)}%"
              : null,
        );
        selected.proQuantity.text = "1";

        selectedProductsForCC.add(selected);
        print(
            'Added $productName (ID: $foundProductId) to selectedProductsForCC');
      }
      notifyListeners();
    } else {
      print('⚠️ Product $productName (ID: $productId) not found in $category');
    }
  }

  void addCoupenProductForCC(
    String productId,
    String productName,
    String category,
  ) {
    final selectedProduct = couponsListNewForPhoneOrder.firstWhere(
      (coupon) => coupon.couponId == productId,
      orElse: () => null!,
    );

    if (selectedProduct == null || selectedProduct.couponId.isEmpty) {
      print('Coupon $productName not found in $category');
      return;
    }

    final isAlreadySelected = selectedProductsForCC
        .any((item) => item.productID == selectedProduct.couponId);

    if (isAlreadySelected) {
      selectedProductsForCC
          .removeWhere((item) => item.productID == selectedProduct.couponId);
      print(
          'Removed $productName (ID: ${selectedProduct.couponId}) from selectedProductsForCC');
    } else {
      final price = selectedProduct.couponPrice;
      final offerPrice = selectedProduct.couponOfferPrice;
      final hasOffer = offerPrice < price;

      final selected = SelectedProduct(
        productID: selectedProduct.couponId,
        productName: selectedProduct.name,
        productCategory: category,
        price: '${price.toStringAsFixed(2)} AED',
        quantity: 0.0,
        offerPrice: hasOffer ? '${offerPrice.toStringAsFixed(2)} AED' : null,
        offerPercentage: hasOffer
            ? '${(((price - offerPrice) / price) * 100).toStringAsFixed(0)}%'
            : null,
      );

      selectedProductsForCC.add(selected);
      print(
          'Added $productName (ID: ${selectedProduct.couponId}) to selectedProductsForCC');
    }

    notifyListeners();
  }

  void clearSelectedProducts() {
    print(
        "ðŸ”´ clearSelectedProducts CALLED - About to filter to only Five Gallon Bottle!");
    print(
        "ðŸ”´ Current products: ${selectedProductsForCC.map((e) => e.productName).toList()}");
    print("ðŸ”´ Stack trace:");
    print(StackTrace.current);

    selectedProductsForCC
        .removeWhere((item) => item.productID != '1748939318013');
    isUrgentOrderSelected = false;
    phoneOrderReferenceCodeController.clear();
    notifyListeners();

    print(
        "ðŸ”´ After clear - products left: ${selectedProductsForCC.map((e) => e.productName).toList()}");
  }

  void clearSelectedStaffIDs() {
    selectedExecutive.clear();
    selectedAgents.clear();
    selectedAll = false;
    selectSalesExecutiveAll = false;
    selectedPhoneOrderRouteId = null;
    selectedPhoneOrderRegionId = '';
    selectedPhoneOrderRegionName = '';

    notifyListeners();
  }

  void clearStaffAssignment() {
    selectedExecutive.clear();
    selectedAgents.clear();
    selectedAll = false;
    selectSalesExecutiveAll = false;
    selectedPhoneOrderRouteId = null;
    selectedPhoneOrderRegionId = '';
    selectedPhoneOrderRegionName = '';
    for (var r in jobRollsList) {
      r.isJobRollSelected = false;
    }
    for (var r in fetchOtherCallJobRolesList) {
      r.isJobRollSelected = false;
    }
    for (var r in fetchRaiseTicketJobRolesList) {
      r.isJobRollSelected = false;
    }
    for (var r in fetchPhoneOrderJobRolesList) {
      r.isJobRollSelected = false;
    }
    for (var r in fetchShiftLocationJobRolesList) {
      r.isJobRollSelected = false;
    }
    for (var r in fetchReturnJobRolesList) {
      r.isJobRollSelected = false;
    }
    notifyListeners();
  }

  bool isProductSelected(String productId,
      [String? productName, String? category]) {
    return selectedProductsForCC.any((item) {
      if (item.productID == productId) return true;

      final isItemFiveGallon = item.productCategory.toLowerCase() ==
              'five gallon bottle' ||
          item.productName.toLowerCase() == 'filled five gallon bottle' ||
          item.productID.startsWith('FIVE_GALLON_BOTTLE_');

      final isQueryFiveGallon = (category != null &&
              category.toLowerCase() == 'five gallon bottle') ||
          (productName != null &&
              productName.toLowerCase() == 'filled five gallon bottle') ||
          productId.startsWith('FIVE_GALLON_BOTTLE_');

      if (isItemFiveGallon && isQueryFiveGallon) {
        return true;
      }

      if (productName != null &&
          productName.isNotEmpty &&
          item.productName.toLowerCase().trim() ==
              productName.toLowerCase().trim()) {
        return true;
      }

      return false;
    });
  }

  void updateProductPricesForRegion(String newRegion) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updateProductPricesForRegion',
    );
    // Update prices for all products in selectedProductsForCC
    for (int i = 0; i < selectedProductsForCC.length; i++) {
      SelectedProduct product = selectedProductsForCC[i];

      // Find the original product data based on category
      NewProduct? originalProduct;
      double? waterPrice;

      switch (product.productCategory.toLowerCase()) {
        case 'five gallon bottle':
          // Check if this is a Five Gallon Bottle from FIVE_GALLON_BOTTLE collection
          if (product.productID.isNotEmpty &&
              product.productID.startsWith('FIVE_GALLON_BOTTLE_')) {
            // Fetch price from FIVE_GALLON_BOTTLE collection
            try {
              final fiveGallonDoc = await db
                  .collection('FIVE_GALLON_BOTTLE')
                  .doc(newRegion)
                  .get();
              session.trackRead(
                  'FIVE_GALLON_BOTTLE', 'get', fiveGallonDoc.exists ? 1 : 0);

              if (fiveGallonDoc.exists) {
                final data = fiveGallonDoc.data();
                if (data != null) {
                  final dataMap = data as Map<String, dynamic>;
                  waterPrice = (dataMap['WATER_PRICE'] as num? ?? 0).toDouble();
                  print(
                      '🔵 Fetched WATER_PRICE from FIVE_GALLON_BOTTLE collection: $waterPrice AED for region: $newRegion');
                } else {
                  print('⚠️ Document data is null for region: $newRegion');
                }
              }
            } catch (e) {
              print(
                  '❌ Error fetching Five Gallon Bottle price from FIVE_GALLON_BOTTLE collection: $e');
            }
          } else {
            // Fallback to fiveGallonListNew for products from PRODUCTS collection
            originalProduct = fiveGallonListNew.firstWhere(
              (p) => p.productId == product.productID,
              orElse: () => NewProduct(
                productId: '',
                productName: '',
                productCategoryName: '',
                productCategoryId: '',
                productImage: '',
                productDescription: '',
                addedBy: '',
                addedByName: '',
                addedTime: DateTime.now(),
                productPrices: {},
              ),
            );
          }
          break;
        case 'coupons':
          originalProduct = couponsListNew.firstWhere(
            (p) => p.productId == product.productID,
            orElse: () => NewProduct(
              productId: '',
              productName: '',
              productCategoryName: '',
              productCategoryId: '',
              productImage: '',
              productDescription: '',
              addedBy: '',
              addedByName: '',
              addedTime: DateTime.now(),
              productPrices: {},
            ),
          );
          break;
        case 'accessories':
          originalProduct = accessoriesListNew.firstWhere(
            (p) => p.productId == product.productID,
            orElse: () => NewProduct(
              productId: '',
              productName: '',
              productCategoryName: '',
              productCategoryId: '',
              productImage: '',
              productDescription: '',
              addedBy: '',
              addedByName: '',
              addedTime: DateTime.now(),
              productPrices: {},
            ),
          );
          break;
        case 'pet bottles':
          originalProduct = petBottlesListNew.firstWhere(
            (p) => p.productId == product.productID,
            orElse: () => NewProduct(
              productId: '',
              productName: '',
              productCategoryName: '',
              productCategoryId: '',
              productImage: '',
              productDescription: '',
              addedBy: '',
              addedByName: '',
              addedTime: DateTime.now(),
              productPrices: {},
            ),
          );
          break;
      }

      // Handle Five Gallon Bottle from FIVE_GALLON_BOTTLE collection
      if (product.productCategory.toLowerCase() == 'five gallon bottle' &&
          product.productID.isNotEmpty &&
          product.productID.startsWith('FIVE_GALLON_BOTTLE_') &&
          waterPrice != null) {
        // Update the price in selectedProductsForCC with WATER_PRICE
        final updated = SelectedProduct(
          productID: 'FIVE_GALLON_BOTTLE_$newRegion',
          productName: 'Filled Five Gallon Bottle',
          productCategory: product.productCategory,
          price: "${waterPrice.toStringAsFixed(2)} AED",
          quantity: product.quantity,
          offerPrice: null,
          offerPercentage: null,
        );
        updated.proQuantity.text = product.proQuantity.text.isNotEmpty
            ? product.proQuantity.text
            : (product.quantity > 0 ? "${product.quantity.toInt()}" : "1");
        selectedProductsForCC[i] = updated;


        print(
            '✅ Updated Five Gallon Bottle price for region $newRegion to $waterPrice AED');
      } else if (originalProduct != null &&
          originalProduct.productId.isNotEmpty) {
        // Store in local variable to avoid null safety issues
        final foundOriginalProduct = originalProduct;

        // Get price for new region from PRODUCTS collection with case-insensitive fallback and default fallback
        final priceData = foundOriginalProduct.getPriceForRegion(newRegion);

        print('Updating ${product.productName} price for region $newRegion');
        print(
            'Price data: ${priceData.price}, Offer price: ${priceData.offerPrice}');

        final price = priceData.price;

        // Update the price in selectedProductsForCC
        selectedProductsForCC[i] = SelectedProduct(
          productID: product.productID,
          productName: product.productName,
          productCategory: product.productCategory,
          price: "${price.toStringAsFixed(2)} AED",
          quantity: product.quantity,
          offerPrice: priceData.offerPrice > 0
              ? "${priceData.offerPrice.toStringAsFixed(2)} AED"
              : null,
          offerPercentage: priceData.offerPrice > 0 && priceData.price > 0
              ? "${(((priceData.price - priceData.offerPrice) / priceData.price) * 100).toStringAsFixed(0)}%"
              : null,
        );

        // Also update in selectedProducts if it exists there
        int selectedIndex = selectedProducts
            .indexWhere((p) => p.productID == product.productID);
        if (selectedIndex >= 0) {
          selectedProducts[selectedIndex] = selectedProductsForCC[i];
        }
      }
    }

    notifyListeners();
    session.end();
    print('Updated prices for all products for region: $newRegion');
  }

  void addDefaultFiveGallonBottle(String region) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addDefaultFiveGallonBottle',
    );
    // First, check if a five gallon bottle is already in the list
    int existingBottleIndex = selectedProductsForCC.indexWhere((product) =>
        product.productCategory.toLowerCase() == 'five gallon bottle' ||
        product.productName.toLowerCase() == 'filled five gallon bottle');

    try {
      // Fetch Five Gallon Bottle from FIVE_GALLON_BOTTLE collection
      final fiveGallonDoc =
          await db.collection('FIVE_GALLON_BOTTLE').doc(region).get();
      session.trackRead(
          'FIVE_GALLON_BOTTLE', 'get', fiveGallonDoc.exists ? 1 : 0);

      if (!fiveGallonDoc.exists) {
        print(
            '⚠️ No document found in FIVE_GALLON_BOTTLE collection for region: $region');
        notifyListeners();
        return;
      }

      final data = fiveGallonDoc.data();
      if (data == null) {
        print('⚠️ Document data is null for region: $region');
        notifyListeners();
        return;
      }

      final dataMap = data as Map<String, dynamic>;
      final waterPrice = (dataMap['WATER_PRICE'] as num? ?? 0).toDouble();

      print(
          '🔵 Fetched WATER_PRICE from FIVE_GALLON_BOTTLE collection: $waterPrice AED for region: $region');

      // Fetch the product image from PRODUCTS collection
      String productImageUrl = '';
      try {
        final productsSnapshot = await db
            .collection('PRODUCTS')
            .where('PRODUCT_NAME', isEqualTo: 'Filled Five Gallon Bottle')
            .limit(1)
            .get();
        session.trackRead('PRODUCTS', 'get', productsSnapshot.docs.length);

        if (productsSnapshot.docs.isNotEmpty) {
          final productData = productsSnapshot.docs.first.data();
          productImageUrl = productData['PRODUCT_IMAGE']?.toString() ?? '';
          print(
              "🔵 Found Filled Five Gallon Bottle image in PRODUCTS: $productImageUrl");
        } else {
          print(
              "🔵 ⚠️ Filled Five Gallon Bottle not found in PRODUCTS collection");
        }
      } catch (e) {
        print("🔵 ⚠️ Error fetching product image from PRODUCTS: $e");
      }

      // Recalculate existingBottleIndex after async fetches and deduplicate if needed
      existingBottleIndex = selectedProductsForCC.indexWhere((product) =>
          product.productCategory.toLowerCase() == 'five gallon bottle' ||
          product.productName.toLowerCase() == 'filled five gallon bottle');

      if (existingBottleIndex >= 0) {
        final keep = selectedProductsForCC[existingBottleIndex];
        selectedProductsForCC.removeWhere((p) =>
            (p.productCategory.toLowerCase() == 'five gallon bottle' ||
                p.productName.toLowerCase() == 'filled five gallon bottle') &&
            !identical(p, keep));

        // Bottle exists - update its price based on the new region
        SelectedProduct existingProduct =
            selectedProductsForCC[existingBottleIndex];

        // Update the existing product with new price from FIVE_GALLON_BOTTLE collection
        final updatedProduct = SelectedProduct(
          productID: 'FIVE_GALLON_BOTTLE_$region',
          productName: 'Filled Five Gallon Bottle',
          productCategory: 'Five Gallon Bottle',
          price: "${waterPrice.toStringAsFixed(2)} AED",
          quantity: existingProduct.quantity,
          offerPrice: null,
          offerPercentage: null,
        );
        updatedProduct.proQuantity.text =
            existingProduct.proQuantity.text.isNotEmpty
                ? existingProduct.proQuantity.text
                : (existingProduct.quantity > 0
                    ? "${existingProduct.quantity.toInt()}"
                    : "1");
        selectedProductsForCC[existingBottleIndex] = updatedProduct;


        int fiveGallonListIdx = fiveGallonListNew.indexWhere((p) =>
            p.productCategoryName.toLowerCase() == 'five gallon bottle' ||
            p.productName.toLowerCase() == 'filled five gallon bottle');
        if (fiveGallonListIdx >= 0) {
          fiveGallonListNew[fiveGallonListIdx].productPrices[region] =
              ProductPrice(price: waterPrice, offerPrice: 0.0, offPrice: 0.0);
          fiveGallonListNew[fiveGallonListIdx].productPrices['_default'] =
              ProductPrice(price: waterPrice, offerPrice: 0.0, offPrice: 0.0);
        }

        print(
            '✅ Updated five gallon bottle price for region: $region to $waterPrice AED');
      } else {
        // No bottle in the list yet - add the default bottle
        print('🔵 Adding default five gallon bottle for region: $region');

        // Create a NewProduct entry for Five Gallon Bottle
        final fiveGallonProduct = NewProduct(
          productId: 'FIVE_GALLON_BOTTLE_$region',
          productName: 'Filled Five Gallon Bottle',
          productCategoryName: 'Five Gallon Bottle',
          productCategoryId: '',
          productImage: productImageUrl,
          productDescription: '',
          addedBy: '',
          addedByName: '',
          addedTime: DateTime.now(),
          productPrices: {
            region: ProductPrice(
              price: waterPrice,
              offerPrice: 0.0,
              offPrice: 0.0,
            ),
            '_default': ProductPrice(
              price: waterPrice,
              offerPrice: 0.0,
              offPrice: 0.0,
            ),
          },
        );

        // Add to fiveGallonListNew if not already present (BEFORE calling addProductForCC)
        if (!fiveGallonListNew
            .any((p) => p.productId == fiveGallonProduct.productId)) {
          fiveGallonListNew.add(fiveGallonProduct);
        }

        // Add it directly to selectedProductsForCC (automatically selected)
        if (!selectedProductsForCC.any((p) =>
            p.productCategory.toLowerCase() == 'five gallon bottle' ||
            p.productName.toLowerCase() == 'filled five gallon bottle')) {
          final selectedProduct = SelectedProduct(
            productID: 'FIVE_GALLON_BOTTLE_$region',
            productName: 'Filled Five Gallon Bottle',
            productCategory: 'Five Gallon Bottle',
            price: "${waterPrice.toStringAsFixed(2)} AED",
            quantity: 1.0,
          );
          // Ensure proQuantity controller is initialized
          selectedProduct.proQuantity.text = "1";
          selectedProductsForCC.add(selectedProduct);
          print(
              "🔵 Added Filled Five Gallon Bottle to selectedProductsForCC from addDefaultFiveGallonBottle with price: $waterPrice AED");
        }

        // Find the newly added product in selectedProductsForCC
        int newBottleIndex = selectedProductsForCC.indexWhere((product) =>
            product.productCategory.toLowerCase() == 'five gallon bottle' ||
            product.productName.toLowerCase() == 'filled five gallon bottle');

      }
    } catch (e) {
      print(
          '❌ Error fetching Five Gallon Bottle from FIVE_GALLON_BOTTLE collection: $e');
    } finally {
      session.end();
    }

    notifyListeners();
  }

  // -------------------------------------------------------------
  // Store Inventory Stock Availability Monitoring (Phone Order)
  // -------------------------------------------------------------
  Map<String, int> _storeInventoryStock = {};
  Map<String, int> get storeInventoryStock => _storeInventoryStock;

  bool _isLoadingStoreStock = false;
  bool get isLoadingStoreStock => _isLoadingStoreStock;

  String? _currentStockRegion;
  String? get currentStockRegion => _currentStockRegion;

  StreamSubscription<QuerySnapshot>? _warehouseDocSubscription;
  StreamSubscription<QuerySnapshot>? _warehouseProductsSubscription;

  void listenToStoreInventoryStock({
    required String region,
    String? regionId,
    String? customerId,
    String? routeId,
  }) {
    final trimmedRegion = region.trim();
    if (trimmedRegion.isEmpty && (regionId == null || regionId.trim().isEmpty)) {
      return;
    }

    if (_currentStockRegion != null &&
        _currentStockRegion!.toLowerCase() == trimmedRegion.toLowerCase() &&
        _warehouseDocSubscription != null) {
      return;
    }

    _currentStockRegion = trimmedRegion;
    _isLoadingStoreStock = true;
    _storeInventoryStock.clear();
    notifyListeners();

    _warehouseDocSubscription?.cancel();
    _warehouseProductsSubscription?.cancel();

    // Query STOCKS collection where TYPE == 'WAREHOUSE'
    _warehouseDocSubscription = db
        .collection('STOCKS')
        .where('TYPE', isEqualTo: 'WAREHOUSE')
        .snapshots()
        .listen((warehouseSnapshot) async {
      if (warehouseSnapshot.docs.isEmpty) {
        debugPrint('⚠️ [STORE_STOCK] No WAREHOUSE documents found in STOCKS');
        _storeInventoryStock.clear();
        _isLoadingStoreStock = false;
        notifyListeners();
        return;
      }

      String targetRegionName = trimmedRegion.toLowerCase();
      String targetRegionId = (regionId ?? '').trim().toLowerCase();

      // If regionId was not provided, try to find it from regionList or routes
      if (targetRegionId.isEmpty && regionList.isNotEmpty) {
        for (var r in regionList) {
          if (r.regionName.trim().toLowerCase() == targetRegionName) {
            targetRegionId = r.regionId.trim().toLowerCase();
            break;
          }
        }
      }

      if (targetRegionId.isEmpty && routeId != null && routeId.isNotEmpty && phoneOrderRoutesList.isNotEmpty) {
        final match = phoneOrderRoutesList.firstWhere(
          (r) => r['routeNumber'] == routeId || r['routeId'] == routeId,
          orElse: () => <String, dynamic>{},
        );
        if (match.isNotEmpty && match['regionId'] != null) {
          targetRegionId = match['regionId'].toString().trim().toLowerCase();
        }
      }

      DocumentSnapshot? matchedDoc;
      for (var doc in warehouseSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>? ?? {};
        final rName = (data['REGION_NAME'] ?? '').toString().trim().toLowerCase();
        final rId = (data['REGION_ID'] ?? '').toString().trim().toLowerCase();
        final typeName = (data['TYPE_NAME'] ?? '').toString().trim().toLowerCase();
        final typeId = (data['TYPE_ID'] ?? '').toString().trim().toLowerCase();

        bool match = false;
        if (targetRegionName.isNotEmpty) {
          if (rName == targetRegionName || rId == targetRegionName || typeName == targetRegionName) {
            match = true;
          }
        }
        if (!match && targetRegionId.isNotEmpty) {
          if (rId == targetRegionId || typeId == targetRegionId || rName == targetRegionId) {
            match = true;
          }
        }

        if (match) {
          matchedDoc = doc;
          break;
        }
      }

      // If still not matched and customerId is available, try customer doc
      if (matchedDoc == null && customerId != null && customerId.isNotEmpty) {
        try {
          final custDoc = await db.collection('CUSTOMERS').doc(customerId).get();
          if (custDoc.exists) {
            final custData = custDoc.data() as Map<String, dynamic>? ?? {};
            final cRegion = (custData['REGION'] ?? custData['REGION_NAME'] ?? '').toString().trim().toLowerCase();
            final cRegionId = (custData['REGION_ID'] ?? '').toString().trim().toLowerCase();
            for (var doc in warehouseSnapshot.docs) {
              final data = doc.data() as Map<String, dynamic>? ?? {};
              final rName = (data['REGION_NAME'] ?? '').toString().trim().toLowerCase();
              final rId = (data['REGION_ID'] ?? '').toString().trim().toLowerCase();
              if ((cRegion.isNotEmpty && (rName == cRegion || rId == cRegion)) ||
                  (cRegionId.isNotEmpty && (rId == cRegionId || rName == cRegionId))) {
                matchedDoc = doc;
                break;
              }
            }
          }
        } catch (e) {
          debugPrint('⚠️ [STORE_STOCK] Error resolving customer region: $e');
        }
      }

      if (matchedDoc == null) {
        debugPrint('⚠️ [STORE_STOCK] Warehouse not found for region: $trimmedRegion (id: $regionId)');
        _storeInventoryStock.clear();
        _isLoadingStoreStock = false;
        notifyListeners();
        return;
      }

      final warehouseData = matchedDoc.data() as Map<String, dynamic>? ?? {};
      final filledStock = (warehouseData['FILLED_FIVE_GALLON_BOTTLE_STOCK'] as num?)?.toInt() ?? 0;
      final emptyStock = (warehouseData['EMPTY_FIVE_GALLON_BOTTLE_STOCK'] as num?)?.toInt() ?? 0;
      final filledBottleId = warehouseData['FILLED_FIVE_GALLON_BOTTLE_ID']?.toString().trim() ?? '';
      final emptyBottleId = warehouseData['EMPTY_FIVE_GALLON_BOTTLE_ID']?.toString().trim() ?? '';

      debugPrint('📦 [STORE_STOCK] Connected to warehouse: ${matchedDoc.id} for region: $trimmedRegion. Available filled bottle stock: $filledStock');

      // Subscribe to real-time PRODUCTS subcollection
      await _warehouseProductsSubscription?.cancel();
      _warehouseProductsSubscription = matchedDoc.reference
          .collection('PRODUCTS')
          .snapshots()
          .listen((productsSnapshot) {
        final Map<String, int> stockMap = {};

        for (var pDoc in productsSnapshot.docs) {
          final pData = pDoc.data() as Map<String, dynamic>? ?? {};
          final productId = (pData['PRODUCT_ID'] ?? pDoc.id).toString().trim();
          final productName = (pData['NAME'] ?? pData['PRODUCT_NAME'] ?? '').toString().trim();
          final couponId = (pData['COUPON_ID'] ?? '').toString().trim();
          final itemStock = (pData['STOCK'] as num?)?.toInt() ?? 0;

          if (productId.isNotEmpty) {
            stockMap[productId] = itemStock;
          }
          if (productName.isNotEmpty) {
            stockMap[productName.toLowerCase()] = itemStock;
          }
          if (couponId.isNotEmpty) {
            stockMap[couponId] = itemStock;
          }
        }

        // Ensure 5 Gallon Bottle stock is mapped
        final currentFiveGallon = stockMap['filled five gallon bottle'] ?? 0;
        final effectiveFiveGallon = filledStock > currentFiveGallon ? filledStock : currentFiveGallon;
        stockMap['filled five gallon bottle'] = effectiveFiveGallon;
        if (filledBottleId.isNotEmpty) {
          final idStock = stockMap[filledBottleId] ?? 0;
          stockMap[filledBottleId] = filledStock > idStock ? filledStock : idStock;
        }

        stockMap['empty five gallon bottle'] = emptyStock;
        if (emptyBottleId.isNotEmpty) {
          stockMap[emptyBottleId] = emptyStock;
        }

        _storeInventoryStock = stockMap;
        _isLoadingStoreStock = false;
        notifyListeners();
      }, onError: (e) {
        debugPrint('❌ [STORE_STOCK] Error listening to warehouse products: $e');
        _isLoadingStoreStock = false;
        notifyListeners();
      });
    }, onError: (e) {
      debugPrint('❌ [STORE_STOCK] Error listening to STOCKS: $e');
      _isLoadingStoreStock = false;
      notifyListeners();
    });
  }

  void cancelStoreInventoryStockListener() {
    _warehouseDocSubscription?.cancel();
    _warehouseDocSubscription = null;
    _warehouseProductsSubscription?.cancel();
    _warehouseProductsSubscription = null;
    _currentStockRegion = null;
    _storeInventoryStock.clear();
    _isLoadingStoreStock = false;
  }

  int getProductStock(String? productId, String? productName) {
    if (productId != null && productId.isNotEmpty) {
      final pIdTrim = productId.trim();
      if (_storeInventoryStock.containsKey(pIdTrim)) {
        return _storeInventoryStock[pIdTrim]!;
      }
    }
    if (productName != null && productName.isNotEmpty) {
      final lowerName = productName.trim().toLowerCase();
      if (_storeInventoryStock.containsKey(lowerName)) {
        return _storeInventoryStock[lowerName]!;
      }
      if (lowerName.contains('filled five gallon') || lowerName.contains('5 gallon bottle')) {
        if (_storeInventoryStock.containsKey('filled five gallon bottle')) {
          return _storeInventoryStock['filled five gallon bottle']!;
        }
      }
    }
    return 0;
  }

  bool isProductOutOfStock(String? productId, String? productName) {
    if (_isLoadingStoreStock) return false;
    return getProductStock(productId, productName) <= 0;
  }

  void addCustomerForCC() async {
    String phoneOrderId = DateTime.now().millisecondsSinceEpoch.toString();

    Map<String, Map<String, dynamic>> orderedProducts = {};
    for (var product in selectedProductsForCC) {
      orderedProducts[product.productName] = {
        'PRODUCT_ID': product.productName,
        'NAME': product.productName,
        'PRICE': product.productPrice,
        'PLAN': "",
        'CATEGORY': product.productCategory,
        'QUANTITY': product.quantity
      };
    }

    Map<String, dynamic> phoneOrderDetails = {
      "ORDER_ID": phoneOrderId,
      "PRODUCTS": orderedProducts,
    };

    await FirebaseFirestore.instance
        .collection("CUSTOMERS")
        .doc(phoneOrderId)
        .set(phoneOrderDetails);
    print("Details:  ${phoneOrderDetails}");
    print("---------");

    notifyListeners();
  }

  ///---
  int _bottleCountNewForm = 0;

  int get bottleCount => _bottleCountNewForm;

  void updateBottleCount(int newCount) {
    _bottleCountNewForm = newCount;
    notifyListeners(); // If using Provider
  }

  String selectedPlan = '';

  // Mobile number and WhatsApp data
  List<String> customerMobileNumbers = [];
  Set<int> selectedWhatsAppIndexes = {};
  List<String> whatsappNumbers = [];

  // void updateMobileNumbers(List<String> numbers, Set<int> whatsappIndexes) {
  //   customerMobileNumbers = numbers;fupdateMobileNumbers
  //   selectedWhatsAppIndexes = whatsappIndexes;
  //
  //   // Convert indexes to actual WhatsApp numbers
  //   whatsappNumbers = [];
  //   for (int index in whatsappIndexes) {
  //     if (index < numbers.length) {
  //       whatsappNumbers.add(numbers[index]);
  //     }
  //   }
  //
  //   notifyListeners();
  // }

  updateMobileNumbers(List<String> numbers, Set<int> whatsappIndexes,
      [List<String> manualWhatsappNumbers = const []]) {
    print("entered updateMobileNumbers in $numbers  ");
    print("entered manualWhatsappNumbers in $manualWhatsappNumbers  ");

    if (numbers.isEmpty && mobileNumberController.text.trim().isNotEmpty) {
      customerMobileNumbers = [mobileNumberController.text.trim()];
    } else {
      customerMobileNumbers = List.from(numbers);
      if (customerMobileNumbers.isNotEmpty) {
        mobileNumberController.text = customerMobileNumbers[0];
      }
    }
    selectedWhatsAppIndexes = whatsappIndexes;

    // Convert indexes to actual WhatsApp numbers
    whatsappNumbers = [];
    if (whatsappIndexes.isNotEmpty) {
      int latestIndex = whatsappIndexes.last; // Get the last selected index
      if (latestIndex < customerMobileNumbers.length) {
        whatsappNumbers.add(customerMobileNumbers[latestIndex]);
        whatsAppNumberController.text = customerMobileNumbers[latestIndex];
      }
    }

    // Append manual WhatsApp numbers
    if (whatsappIndexes.isEmpty) {
      final filteredManual =
          manualWhatsappNumbers.where((n) => n.trim().isNotEmpty).toList();
      if (filteredManual.isNotEmpty) {
        whatsappNumbers.addAll(filteredManual);
      } else if (isSameAsMobile && customerMobileNumbers.isNotEmpty) {
        whatsappNumbers.add(customerMobileNumbers[0]);
      } else if (whatsAppNumberController.text.trim().isNotEmpty) {
        whatsappNumbers.add(whatsAppNumberController.text.trim());
      }
    }

    print(
        "eeeeeeeeeeee customerMobileNumbers=$customerMobileNumbers selectedWhatsAppIndexes=$selectedWhatsAppIndexes   whatsappNumbers=$whatsappNumbers");
    notifyListeners();
  }

  Set<String> expandedCustomerIds = {};

  void toggleExpansion(String customerId) {
    if (expandedCustomerIds.contains(customerId)) {
      expandedCustomerIds.remove(customerId);
    } else {
      expandedCustomerIds.add(customerId);
    }
    notifyListeners();
  }

// inside CustomerCareWebMainProvider

  Map<String, bool> _expandedCustomers = {};

  bool isCustomerExpanded(String customerId) {
    return _expandedCustomers[customerId] ?? false;
  }

  void toggleCustomerDropdown(String customerId) {
    _expandedCustomers[customerId] = !(_expandedCustomers[customerId] ?? false);
    notifyListeners();
  }

//   Future<void> addNewCustomerForCC(BuildContext context,String connectionAddedBy,String fromWhere) async {
//     try {
//       String id = "CCE" + DateTime
//           .now()
//           .millisecondsSinceEpoch
//           .toString();
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? userName = prefs.getString('user_name');
//       String? type = prefs.getString('Designation');
//       String formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
//       String input = buildingNumberController.text.trim();
//       num? buildingNumber = int.tryParse(input) ?? double.tryParse(input);
//       Map<String, dynamic> map = Map();
//       // Common fields
//       if(fromWhere =="New Connection") {
//         map["NEW_CONNECTION_ADDED_TO"] = id;
//         map["NEW_CONNECTION_ADDED_BY"] = connectionAddedBy;
//
//         db.collection("CUSTOMERS").doc(connectionAddedBy).set({
//           "CONNECTION_IDS": FieldValue.arrayUnion([id, connectionAddedBy])
//         }, SetOptions(merge: true));
//         db.collection("CUSTOMERS").doc(id).set({
//           "CONNECTION_IDS": FieldValue.arrayUnion([id, connectionAddedBy])
//         }, SetOptions(merge: true));
//       }
//       map["CUSTOMER_ID"] = id;
//       map["CREATED_AT"] = FieldValue.serverTimestamp();
//       map["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
//       map["DATE"] = formattedDate;
//       map["CUSTOMER_STATUS"] = "PENDING";
//       map["CUSTOMER_MESSAGE"] = messageController.text;
//
//       map["CUSTOMER_NAME"] = customerNameController.text;
//
//
// // Add mobile numbers to map
//       String mainNumber = mobileNumberController.text.trim();
//       map["CUSTOMER_PHONE"] = customerMobileNumbers[0];
//       map["CUSTOMER_PHONE_NUMBERS"] = customerMobileNumbers;
//
//       // Handle WhatsApp numbers
//       if (whatsappNumbers.isNotEmpty) {
//         map["WHATSAPP_NUMBER"] = whatsappNumbers;
//       }
//
//       map["EMAIL_ID"] = emailController.text;
//       map["REMARKS"] = remarkController.text;
//       map["ADDED_BY_NAME"] = userName;
//       map["ADDED_ADMIN_TYPE"] = "Customer Care";
//       map["REGION"] = regionName;
//       map["REGION_ID"] = regionId;
//       map["ROUTE_NUMBER"] = _selectedRoutes;
//       map["LOCATION"] = _selectedLocations;
//       // map["BUILDING_LOCATION"] = buildingLocationController.text;
//       // map["BUILDING_LOCATION"] = _selectedLocations;
//       map["STREET_NAME"] = streetNameController.text;
//       map["MAIN_ROAD"] = mainRoadController.text;
//       map["LAND_MARK"] = landMarkController.text;
//       map["BUILDING_NAME"] = _selectedBuildingName;
//       // map["BUILDING_NUMBER"] = buildingNumberController.text;
//       map["BUILDING_NUMBER"] = buildingNumber ?? 0;
//
//       map["BUILDING_ID"] = buildingId;
//       map["FLOOR"] = floorController.text;
//       map["ROOM_NUMBER"] = roomController.text;
//       // map["DND_STATUS"] = isDoNotDistrub;
//       map["DND_STATUS"] = isDoNotDisturb;
//       map["URGENT_ORDER"] = isUrgent;
//       map["PAYMENT_METHOD"] = selectedPaymentMethod;
//       map["ASSIGNED_TO"] = assignedTo;
//       map["DELIVARY_DATE"] = DateFormat('dd-MM-yyyy').format(selectedDeliveryDate);
//
//       map["DELIVERY_DAY"] = DateFormat('EEEE').format(selectedDeliveryDate);
//       map['SEARCHABLE_FIELD'] = [map['CUSTOMER_NAME']?.toLowerCase(), map['CUSTOMER_PHONE'], id];
//       map["BUILDING_LOCATION"] = customerBuildingLocation.text;
//
//       // Handle products differently based on selectedIndex
//       Map<String, Map<String, dynamic>> productsMap = {};
//
//       if (selectedIndex == 0) {
//         // New Customer
//         map["CALL_TYPE"] = "NEW CUSTOMER";
//         map["CUSTOMER_CATEGORY"] = selectedCustomerType;
//         map["CURRENT_SUPPLIER"] = currentSupplierController.text;
//         map["CURRENT_WEEKLY_CONSUMPTION"] =
//             currentWeeklyConsumptionAmountController.text;
//         map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;
//         map["BOTTLE_PRIZE"] = bottlePriceController.text;
//         map["NUMBER_OF_DISPENSER"] = noOfDispenserController.text;
//
//         // Products with only sale quantities
//         for (var product in selectedProductsForCC) {
//           productsMap[product.productName] = {
//             'NAME': product.productName,
//             'PRICE': product.productPrice.toString(),
//             'PLAN': product.productPlan,
//             'TOTAL_PRICE': product.priceForFirebase.toString(),
//             'CATEGORY': product.productCategory,
//             'QUANTITY': product.quantity.toString(),
//           };
//         }
//         // Add the products map to the main map for new customers
//
//         map["PRODUCTS"] = productsMap;
//         // Five Gallon with only sale count
//         map["FIVE_GALLON_BOTTLE"] = {
//           "PRICE": bottlePriceController.text,
//           // "SALE_COUNT": _bottleCount.toString(),
//           "TOTAL_COUNT": _bottleCountNewForm.toString(),
//           "DEPOSIT_COUNT": '',
//           "FACILITY_COUNT": '',
//           "TOTAL_PRICE":
//           (double.tryParse(bottlePriceController.text) ?? 0) *
//               _bottleCountNewForm,
//
//
//         };
//       }
//       else {
//         // Existing Customer
//         map["CUSTOMER_CATEGORY"] = selectedCustomerType;
//
//         DateTime now = DateTime.now();
//         String formattedTime = DateFormat('h:mm a').format(now);
//         map["CALL_TYPE"] = "EXISTING CUSTOMER";
//         map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;
//         map["BOTTLE_PRIZE"] = bottlePriceController.text;
//         map["CUSTOMER_STATUS"] = "PENDING";
//         map["TIME"] = formattedTime;
//         map['SEARCHABLE_FIELD'] = [
//           map['CUSTOMER_NAME']?.toLowerCase(),
//           map['CUSTOMER_PHONE'],
//           id
//         ];
//
//
//         // Five Gallon with deposit and facility counts
//         Map<String, Map<String, dynamic>> saleProductsMap = {};
//         Map<String, Map<String, dynamic>> facilityProductsMap = {};
//         String plan = '';
//         if (miniDispenserSaleController.text.isNotEmpty) {
//           // product.quantity =
//           //     double.tryParse(miniDispenserSaleController.text) ?? 0.0;
//           plan = 'Sale';
//           saleProductsMap['Mini Water Dispenser'] = {
//             'NAME': 'Mini Water Dispenser',
//             'PRICE': '0.0',
//             'PLAN': plan,
//             'TOTAL_PRICE': '0.0',
//             'CATEGORY': 'Accessories',
//             'QUANTITY': miniDispenserSaleController.text,
//           };
//         }
//         ;
//         if (miniDispenserFacilityController.text.isNotEmpty) {
//           // product.quantity =
//           //     double.tryParse(miniDispenserSaleController.text) ?? 0.0;
//           plan = 'Facility';
//           facilityProductsMap['Mini Water Dispenser'] = {
//             'NAME': 'Mini Water Dispenser',
//             'PRICE': '0.0',
//             'PLAN': plan,
//             'TOTAL_PRICE': '0.0',
//             'CATEGORY': 'Accessories',
//             'QUANTITY': miniDispenserFacilityController.text,
//           };
//         }
//         ;
//
//         map["PRODUCTS"] = selectedIndex == 0
//             ? productsMap
//             : selectedIndex == 1 && plan == "Sale"
//             ? saleProductsMap
//             : selectedIndex == 1 && plan == "Facility"
//             ? facilityProductsMap
//             : [];
//
//         map["FIVE_GALLON_BOTTLE"] = {
//           "PRICE": bottlePriceController.text,
//           "SALE_COUNT": _bottleCountNewForm.toString(),
//           "DEPOSIT_COUNT": fiveGallonDepositController.text,
//           "FACILITY_COUNT": fiveGallonFacilityController.text,
//           "TOTAL_COUNT": _bottleCountNewForm +
//               ((double.tryParse(fiveGallonDepositController.text) ?? 0) +
//                   (double.tryParse(fiveGallonFacilityController.text) ?? 0)),
//           "TOTAL_PRICE": ((double.tryParse(bottlePriceController.text) ?? 0) *
//               _bottleCountNewForm)
//               .toString()
//         };
//       }
//
//       // Save to database
// print(selectedIndex.toString()+"asdkasdkaksdkddddd");
// print(fromWhere+"asdkasdkaksdkddddd");
// print(connectionAddedBy+"asdkasdkaksdkddddd");
//       if(selectedIndex == 0){
//          db.collection("ENQUIRIES").doc(id).set(map, SetOptions(merge: true));
//       }else {
//          db.collection("CUSTOMERS").doc(id).set(map, SetOptions(merge: true));
//       }
//
//        db.collection("CUSTOMER_CARE_LOGS").doc(id).set(map, SetOptions(merge: true));
//        db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id).set(map, SetOptions(merge: true));
//
//       debugPrint("Added customer with ID: $id");
//       showGreenSnackbar(context, "Successfully added customer.");
//       _resetFormValues();
//       back(context);
//       notifyListeners();
//     } catch (e) {
//       print("Failed to add the customer: $e");
//     }
//   }
//   Future<void> addNewCustomerForCC(
//       BuildContext context, String connectionAddedBy, String fromWhere) async {
//     try {
//       String id = "CCE" + DateTime.now().millisecondsSinceEpoch.toString();
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? userName = prefs.getString('user_name');
//       String? type = prefs.getString('Designation');
//       String formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
//       String buildingNumber = buildingNumberController.text.trim();
//       // num? buildingNumber = int.tryParse(input) ?? double.tryParse(input);
//       Map<String, dynamic> map = {};
//
//       // Common fields
//       if (fromWhere == "New Connection") {
//         map["NEW_CONNECTION_ADDED_TO"] = id;
//         map["NEW_CONNECTION_ADDED_BY"] = connectionAddedBy;
//
//         // Use a batch for atomic updates to CONNECTION_IDS
//         WriteBatch batch = db.batch();
//         batch.set(
//           db.collection("CUSTOMERS").doc(connectionAddedBy),
//           {"CONNECTION_IDS": FieldValue.arrayUnion([id])},
//           SetOptions(merge: true),
//         );
//         batch.set(
//           db.collection("CUSTOMERS").doc(id),
//           {"CONNECTION_IDS": FieldValue.arrayUnion([connectionAddedBy])},
//           SetOptions(merge: true),
//         );
//         await batch.commit();
//       }
//
//       map["CUSTOMER_ID"] = id;
//       map["CREATED_AT"] = FieldValue.serverTimestamp();
//       map["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
//       map["DATE"] = formattedDate;
//       map["CUSTOMER_STATUS"] = "PENDING";
//       map["CUSTOMER_MESSAGE"] = messageController.text;
//       map["CUSTOMER_NAME"] = customerNameController.text;
//
//       // Add mobile numbers to map
//       String mainNumber = mobileNumberController.text.trim();
//       map["CUSTOMER_PHONE"] = customerMobileNumbers[0];
//       map["CUSTOMER_PHONE_NUMBERS"] = customerMobileNumbers;
//
//       // Handle WhatsApp numbers
//       // if (whatsappNumbers.isNotEmpty) {
//         map["CUSTOMER_PHONE"] = whatsappNumbers[0];
//         map["CUSTOMER_WHATSAPP_NUMBERS"] = whatsappNumbers;
//       // }
//
//       map["EMAIL_ID"] = emailController.text;
//       map["REMARKS"] = remarkController.text;
//       map["ADDED_BY_NAME"] = userName;
//       map["ADDED_ADMIN_TYPE"] = "Customer Care";
//       map["REGION"] = regionName;
//       map["REGION_ID"] = regionId;
//       map["ROUTE_NUMBER"] = _selectedRoutes;
//       map["LOCATION"] = _selectedLocations;
//       map["STREET_NAME"] = streetNameController.text;
//       map["MAIN_ROAD"] = mainRoadController.text;
//       map["LAND_MARK"] = landMarkController.text;
//       map["BUILDING_NAME"] = _selectedBuildingName;
//       map["BUILDING_NUMBER"] = buildingNumber ?? "0";
//       map["BUILDING_ID"] = buildingId;
//       map["FLOOR"] = floorController.text;
//       map["ROOM_NUMBER"] = roomController.text;
//       map["DND_STATUS"] = isDoNotDisturb;
//       map["URGENT_ORDER"] = isUrgent;
//       map["PAYMENT_METHOD"] = selectedPaymentMethod;
//       map["ASSIGNED_TO"] = assignedTo;
//       map["DELIVARY_DATE"] = DateFormat('dd-MM-yyyy').format(selectedDeliveryDate);
//       map["DELIVERY_DAY"] = DateFormat('EEEE').format(selectedDeliveryDate);
//       map['SEARCHABLE_FIELD'] = [
//         map['CUSTOMER_NAME']?.toLowerCase(),
//         map['CUSTOMER_PHONE'],
//         id
//       ];
//       map["BUILDING_LOCATION"] = customerBuildingLocation.text;
//
//       // Handle products differently based on selectedIndex
//       Map<String, Map<String, dynamic>> productsMap = {};
//
//       if (selectedIndex == 0) {
//         // New Customer
//         map["CALL_TYPE"] = "NEW CUSTOMER";
//         map["CUSTOMER_CATEGORY"] = selectedCustomerType;
//         map["CURRENT_SUPPLIER"] = currentSupplierController.text;
//         map["CURRENT_WEEKLY_CONSUMPTION"] =
//             currentWeeklyConsumptionAmountController.text;
//         map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;
//         map["BOTTLE_PRIZE"] = bottlePriceController.text;
//         map["NUMBER_OF_DISPENSER"] = noOfDispenserController.text;
//
//         // Products with only sale quantities
//         // for (var product in selectedProductsForCC) {
//         //   productsMap[product.productName] = {
//         //     'PRODUCT_ID': product.productID,
//         //     'NAME': product.productName,
//         //     'PRICE': product.productPrice.toString(),
//         //     'PLAN': product.productPlan,
//         //     'TOTAL_PRICE': product.priceForFirebase.toString(),
//         //     'CATEGORY': product.productCategory,
//         //     'QUANTITY': product.quantity.toString(),
//         //   };
//         // }
//         // Products with only sale quantities
//         for (var product in selectedProductsForCC) {
//           productsMap[product.productName] = {
//             'PRODUCT_ID': product.productID       ?? '',
//             'NAME':       product.productName     ?? '',
//             'PRICE':      product.productPrice    ?? 0.0, // keep as double
//             'QUANTITY':   product.quantity        ?? 1,   // keep as int
//             'PLAN':       product.productPlan     ?? '',
//             'CATEGORY':   product.productCategory ?? '',
//           };
//         }
//         map["PRODUCTS"] = productsMap;
//         map["FIVE_GALLON_BOTTLE"] = {
//           "PRICE": bottlePriceController.text,
//           "TOTAL_COUNT": _bottleCountNewForm.toString(),
//           "DEPOSIT_COUNT": '',
//           "FACILITY_COUNT": '',
//           "TOTAL_PRICE":
//           (double.tryParse(bottlePriceController.text) ?? 0) * _bottleCountNewForm,
//         };
//       } else {
//         // Existing Customer
//         map["CUSTOMER_CATEGORY"] = selectedCustomerType;
//         DateTime now = DateTime.now();
//         String formattedTime = DateFormat('h:mm a').format(now);
//         map["CALL_TYPE"] = "EXISTING CUSTOMER";
//         map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;
//         map["BOTTLE_PRIZE"] = bottlePriceController.text;
//         map["CUSTOMER_STATUS"] = "PENDING";
//         map["TIME"] = formattedTime;
//         map['SEARCHABLE_FIELD'] = [
//           map['CUSTOMER_NAME']?.toLowerCase(),
//           map['CUSTOMER_PHONE'],
//           id
//         ];
//
//         Map<String, Map<String, dynamic>> saleProductsMap = {};
//         Map<String, Map<String, dynamic>> facilityProductsMap = {};
//         String plan = '';
//
// // 2. Fill them only if thereâ€™s input
//         if (miniDispenserSaleController.text.isNotEmpty) {
//           final qty = int.tryParse(miniDispenserSaleController.text) ?? 0;
//           saleProductsMap['Mini Water Dispenser'] = {
//             'NAME':        'Mini Water Dispenser',
//             'PRICE':       0.0,           // always a double
//             'TOTAL_PRICE': 0.0,           // always a double
//             'PLAN':        'Sale',
//             'CATEGORY':    'Accessories',
//             'QUANTITY':    qty,           // always an int
//           };
//         }
//
//         if (miniDispenserFacilityController.text.isNotEmpty) {
//           final qty = int.tryParse(miniDispenserFacilityController.text) ?? 0;
//           facilityProductsMap['Mini Water Dispenser'] = {
//             'NAME':        'Mini Water Dispenser',
//             'PRICE':       0.0,           // keep numeric
//             'TOTAL_PRICE': 0.0,           // keep numeric
//             'PLAN':        'Facility',
//             'CATEGORY':    'Accessories',
//             'QUANTITY':    qty,           // keep numeric
//           };
//         }
//
//         map["PRODUCTS"] = selectedIndex == 0
//             ? productsMap
//             : selectedIndex == 1 && plan == "Sale"
//             ? saleProductsMap:facilityProductsMap;
//             // : selectedIndex == 1 && plan == "Facility"
//             // ? facilityProductsMap
//             // : [];
//
//         map["FIVE_GALLON_BOTTLE"] = {
//           "DEPOSIT": _bottleCountNewForm,
//           // Should be an int, assuming _bottleCountNewForm is an int
//           "DEPOSIT_PRICE": (double.tryParse(bottlePriceController.text) ??
//               0.0) * (_bottleCountNewForm.toDouble()),
//           // Ensure double
//           "FACILITY": int.tryParse(fiveGallonFacilityController.text) ?? 0,
//           // Convert to int
//           "FACILITY_PRICE": double.tryParse(
//               fiveGallonFacilityController.text) ?? 0.0,
//           // Convert to double
//           "TOTAL_COUNT": (_bottleCountNewForm.toDouble() +
//               (double.tryParse(fiveGallonDepositController.text) ?? 0.0) +
//               (double.tryParse(fiveGallonFacilityController.text) ?? 0.0)),
//           // Ensure double
//           "TOTAL_PRICE": (double.tryParse(bottlePriceController.text) ?? 0.0) *
//               (_bottleCountNewForm.toDouble()),
//           // Ensure double
//         };
//       }
//       // Save to database
//
//       if (selectedIndex == 0) {
//         db.collection("ENQUIRIES").doc(id).set(map, SetOptions(merge: true));
//       } else {
//         db.collection("CUSTOMERS").doc(id).set(map, SetOptions(merge: true));
//       }
//
//       db.collection("CUSTOMER_CARE_LOGS").doc(id).set(map, SetOptions(merge: true));
//       db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id).set(map, SetOptions(merge: true));
//
//       debugPrint("Added customer with ID: $id");
//       showGreenSnackbar(context, "Successfully added customer.");
//       _resetFormValues();
//       back(context);
//       notifyListeners();
//     } catch (e) {
//       print("Failed to add the customer: $e");
//     }
//   }

  bool addNewCustomerForCCloader = false;

  void setAddNewCustomerForCCloader(bool val) {
    addNewCustomerForCCloader = val;
    notifyListeners();
  }

//   Future<void>  addNewCustomerForCC(
//       BuildContext context, String connectionAddedBy, String fromWhere) async {
//     try {
//       addNewCustomerForCCloader=true;
//       notifyListeners();
// // print(fromWhere+"asdkasdkaksdkddddd");
// // print(selectedIndex.toString()+"asdkasdkaksdkddddd2222222222222");
//       String id = "CCE" + DateTime.now().millisecondsSinceEpoch.toString();
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? userName = prefs.getString('user_name');
//       String? type = prefs.getString('Designation');
//       String formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
//       String buildingNumber = buildingNumberController.text.trim();
//       Map<String, dynamic> map = {};
//       final selectedJobRoll = jobRollsList.firstWhere(
//             (role) => role.isJobRollSelected,
//         orElse: () => JobRolls(isJobRollSelected: false, jobRollID: '', jobRollName: 'No Role'),
//       );
//
//       String designationID = prefs.getString('Designation_id') ?? 'Unknown';
//
//       // Common fields
//       if (fromWhere == "New Connection") {
//         // Fetch customer data
//         DocumentSnapshot customerDoc = await db.collection("CUSTOMERS").doc(connectionAddedBy).get();
//         Map<String, dynamic> customerData = customerDoc.data() as Map<String, dynamic>;
//
//         // Add fetched data to map
//         map["NEW_CONNECTION_ADDED_TO"] = id;
//         map["NEW_CONNECTION_ADDED_BY"] = connectionAddedBy;
//         map["ADDED_BY_REGION"] = customerData["REGION"];
//         map["ADDED_BY_ROUTE_NUMBER"] = customerData["ROUTE_NUMBER"];
//         map["ADDED_BY_CUSTOMER_CATEGORY"] = customerData["CUSTOMER_CATEGORY"];
//         map["ADDED_BY_CUSTOMER_NAME"] = customerData["CUSTOMER_NAME"];
//         map["ADDED_BY_BUILDING_NAME"] = customerData["BUILDING_NAME"];
//
//         // Use a batch for atomic updates to CONNECTION_IDS
//         WriteBatch batch = db.batch();
//         batch.set(
//           db.collection("CUSTOMERS").doc(connectionAddedBy),
//           {"CONNECTION_IDS": FieldValue.arrayUnion([id])},
//           SetOptions(merge: true),
//         );
//         batch.set(
//           db.collection("CUSTOMERS").doc(id),
//           {"CONNECTION_IDS": FieldValue.arrayUnion([connectionAddedBy])},
//           SetOptions(merge: true),
//         );
//         await batch.commit();
//
//         print(designationID + selectedJobRoll.jobRollID);
//         print("designationID + selectedJobRoll.jobRollID");
//         if (designationID == selectedJobRoll.jobRollID) {
//           print("added to customer care");
//           db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id).set(map, SetOptions(merge: true));
//         } else {
//           print("added to customer CUSTOMER_CARE_LOGS");
//           db.collection("CUSTOMER_CARE_LOGS").doc(id).set(map, SetOptions(merge: true));
//         }
//       }
//       map["CUSTOMER_ID"] = id;
//       map["CREATED_AT"] = FieldValue.serverTimestamp();
//       map["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
//       map["DATE"] = formattedDate;
//       map["CUSTOMER_STATUS"] = "PENDING";
//       map["CUSTOMER_MESSAGE"] = messageController.text;
//       map["CUSTOMER_NAME"] = customerNameController.text;
//       map["CUSTOMER_NAME_LOWERCASE"] = customerNameController.text.toLowerCase();
//
//       // Add mobile numbers to map
//       String mainNumber = mobileNumberController.text.trim();
//       map["CUSTOMER_PHONE"] = customerMobileNumbers[0];
//       map["CUSTOMER_PHONE_NUMBERS"] = customerMobileNumbers;
//
//       // Handle WhatsApp numbers
//       map["CUSTOMER_WHATSAP"] = whatsappNumbers.isNotEmpty ? whatsappNumbers[0] : mainNumber;
//       map["CUSTOMER_WHATSAPP_NUMBERS"] = whatsappNumbers;
//
//       map["EMAIL_ID"] = emailController.text;
//       map["EMAIL_ID_LOWERCASE"] = emailController.text.toLowerCase();
//       map["REMARKS"] = remarkController.text;
//       map["ADDED_BY_NAME"] = userName;
//       map["ADDED_ADMIN_TYPE"] = "Customer Care";
//       map["REGION"] = regionName;
//       map["REGION_ID"] = regionId;
//       map["ROUTE_NUMBER"] = _selectedRoutes;
//       map["LOCATION"] = _selectedLocations;
//       map["LOCATION_LOWERCASE"] = _selectedLocations!.toLowerCase(); // Add lowercase
//       map["STREET_NAME"] = streetNameController.text;
//       map["STREET_NAME_LOWERCASE"] = streetNameController.text.toLowerCase();
//       map["MAIN_ROAD"] = mainRoadController.text;
//       map["MAIN_ROAD_LOWERCASE"] = mainRoadController.text.toLowerCase();
//       map["LAND_MARK"] = landMarkController.text;
//       map["LAND_MARK_LOWERCASE"] = landMarkController.text.toLowerCase();
//       map["BUILDING_NAME"] = _selectedBuildingName;
//       map["BUILDING_NAME_LOWERCASE"] = _selectedBuildingName!.toLowerCase();
//       map["BUILDING_NUMBER"] = buildingNumber.isEmpty ? "0" : buildingNumber;
//       map["BUILDING_ID"] = buildingId;
//       map["FLOOR"] = floorController.text;
//       map["ROOM_NUMBER"] = roomController.text;
//       map["DND_STATUS"] = isDoNotDisturb;
//       map["URGENT_ORDER"] = isUrgent;
//       map["PAYMENT_METHOD"] = selectedPaymentMethod;
//       map["ASSIGNED_TO"] = selectedJobRoll.jobRollName;
//       map[ 'ASSIGNED_STAFF_ID']=selectedAgents.map((a) => a.agentID).toList();
//
//     map["DELIVARY_DATE"] = DateFormat('dd-MM-yyyy').format(selectedDeliveryDate);
//       map["DELIVERY_DAY"] = DateFormat('EEEE').format(selectedDeliveryDate);
//       map["BUILDING_LOCATION"] = customerBuildingLocation.text;
//       map["BUILDING_LOCATION_LOWERCASE"] = customerBuildingLocation.text.toLowerCase();
//
//       // Add customer category and its lowercase version
//       String customerCategory = selectedCustomerType;
//       map["CUSTOMER_CATEGORY"] = customerCategory;
//       map["CUSTOMER_CATEGORY_LOWERCASE"] = customerCategory.toLowerCase(); // Add lowercase
//
//       // Generate searchable trigrams for multiple fields (using lowercase versions)
//       List<String> searchableFields = [
//         map["CUSTOMER_NAME_LOWERCASE"] ?? '',
//         map["CUSTOMER_PHONE"] ?? '',
//         map["EMAIL_ID_LOWERCASE"] ?? '',
//         map["STREET_NAME_LOWERCASE"] ?? '',
//         map["MAIN_ROAD_LOWERCASE"] ?? '',
//         map["LAND_MARK_LOWERCASE"] ?? '',
//         map["BUILDING_NAME_LOWERCASE"] ?? '',
//         map["BUILDING_LOCATION_LOWERCASE"] ?? '',
//         map["FLOOR"] ?? '',
//         map["ROOM_NUMBER"] ?? '',
//         map["LOCATION_LOWERCASE"] ?? '', // Use lowercase for trigrams
//         map["CUSTOMER_CATEGORY_LOWERCASE"] ?? '', // Use lowercase for trigrams
//         id,
//       ];
//       map["SEARCHABLE_FIELD"] = _generateTrigrams(map["CUSTOMER_NAME_LOWERCASE"],map["CUSTOMER_PHONE"]);
//
//       // Handle products differently based on selectedIndex
//       Map<String, Map<String, dynamic>> productsMap = {};
//
//       if (selectedIndex == 0) {
//         // New Customer
//         map["CALL_TYPE"] = "NEW CUSTOMER";
//         map["CURRENT_SUPPLIER"] = currentSupplierController.text;
//         map["CURRENT_WEEKLY_CONSUMPTION"] = currentWeeklyConsumptionAmountController.text;
//         map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;
//         map["BOTTLE_PRIZE"] = bottlePriceController.text;
//         map["NUMBER_OF_DISPENSER"] = noOfDispenserController.text;
//
//         for (var product in selectedProductsForCC) {
//           productsMap[product.productName] = {
//             'PRODUCT_ID': product.productID ?? '',
//             'NAME': product.productName ?? '',
//             'PRICE': product.productPrice ?? 0.0,
//             'QUANTITY': product.quantity ?? 1,
//             'PLAN': product.productPlan ?? '',
//             'CATEGORY': product.productCategory ?? '',
//           };
//         }
//         map["PRODUCTS"] = productsMap;
//         map["FIVE_GALLON_BOTTLE"] = {
//           "PRICE": bottlePriceController.text,
//           "TOTAL_COUNT": _bottleCountNewForm.toString(),
//           "DEPOSIT_COUNT": '',
//           "FACILITY_COUNT": '',
//           "TOTAL_PRICE": (double.tryParse(bottlePriceController.text) ?? 0) * _bottleCountNewForm,
//         };
//       }
//       else if (selectedIndex == 1){
//         // Existing Customer
//         DateTime now = DateTime.now();
//         String formattedTime = DateFormat('h:mm a').format(now);
//         map["CALL_TYPE"] = "EXISTING CUSTOMER";
//         map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;
//         map["CUSTOMER_PRICE"] = bottlePriceController.text;
//         map["CUSTOMER_STATUS"] = "PENDING";
//         map["TIME"] = formattedTime;
//
//         Map<String, Map<String, dynamic>> saleProductsMap = {};
//         Map<String, Map<String, dynamic>> facilityProductsMap = {};
//         String plan = '';
//
//         if (miniDispenserSaleController.text.isNotEmpty) {
//           final qty = int.tryParse(miniDispenserSaleController.text) ?? 0;
//           saleProductsMap['Mini Water Dispenser'] = {
//             'NAME': 'Mini Water Dispenser',
//             'PRICE': 0.0,
//             'TOTAL_PRICE': 0.0,
//             'PLAN': 'Sale',
//             'CATEGORY': 'Accessories',
//             'QUANTITY': qty,
//           };
//           plan = 'Sale';
//         }
//
//         if (miniDispenserFacilityController.text.isNotEmpty) {
//           final qty = int.tryParse(miniDispenserFacilityController.text) ?? 0;
//           facilityProductsMap['Mini Water Dispenser'] = {
//             'NAME': 'Mini Water Dispenser',
//             'PRICE': 0.0,
//             'TOTAL_PRICE': 0.0,
//             'PLAN': 'Facility',
//             'CATEGORY': 'Accessories',
//             'QUANTITY': qty,
//           };
//           plan = 'Facility';
//         }
//
//         map["PRODUCTS"] = selectedIndex == 0
//             ? productsMap
//             : selectedIndex == 1 && plan == "Sale"
//             ? saleProductsMap
//             : facilityProductsMap;
//
//         map["FIVE_GALLON_BOTTLE"] = {
//           "DEPOSIT": _bottleCountNewForm,
//           "DEPOSIT_PRICE": (double.tryParse(bottlePriceController.text) ?? 0.0) * (_bottleCountNewForm.toDouble()),
//           "FACILITY": int.tryParse(fiveGallonFacilityController.text) ?? 0,
//           "FACILITY_PRICE": double.tryParse(fiveGallonFacilityController.text) ?? 0.0,
//           "TOTAL_COUNT": (_bottleCountNewForm.toDouble() +
//               (double.tryParse(fiveGallonDepositController.text) ?? 0.0) +
//               (double.tryParse(fiveGallonFacilityController.text) ?? 0.0)),
//           "TOTAL_PRICE": (double.tryParse(bottlePriceController.text) ?? 0.0) * (_bottleCountNewForm.toDouble()),
//         };
//       }
//       else if (selectedIndex == -1){
//         // Existing Customer
//         DateTime now = DateTime.now();
//         String formattedTime = DateFormat('h:mm a').format(now);
//         map["CALL_TYPE"] = "NEW_CONNECTION";
//         map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;
//         map["CUSTOMER_PRICE"] = bottlePriceController.text;
//         map["CUSTOMER_STATUS"] = "PENDING";
//         map["TIME"] = formattedTime;
//
//         Map<String, Map<String, dynamic>> saleProductsMap = {};
//         Map<String, Map<String, dynamic>> facilityProductsMap = {};
//         String plan = '';
//
//         if (miniDispenserSaleController.text.isNotEmpty) {
//           final qty = int.tryParse(miniDispenserSaleController.text) ?? 0;
//           saleProductsMap['Mini Water Dispenser'] = {
//             'NAME': 'Mini Water Dispenser',
//             'PRICE': 0.0,
//             'TOTAL_PRICE': 0.0,
//             'PLAN': 'Sale',
//             'CATEGORY': 'Accessories',
//             'QUANTITY': qty,
//           };
//           plan = 'Sale';
//         }
//
//         if (miniDispenserFacilityController.text.isNotEmpty) {
//           final qty = int.tryParse(miniDispenserFacilityController.text) ?? 0;
//           facilityProductsMap['Mini Water Dispenser'] = {
//             'NAME': 'Mini Water Dispenser',
//             'PRICE': 0.0,
//             'TOTAL_PRICE': 0.0,
//             'PLAN': 'Facility',
//             'CATEGORY': 'Accessories',
//             'QUANTITY': qty,
//           };
//           plan = 'Facility';
//         }
//
//         map["PRODUCTS"] = selectedIndex == 0
//             ? productsMap
//             : selectedIndex == 1 && plan == "Sale"
//             ? saleProductsMap
//             : facilityProductsMap;
//
//         map["FIVE_GALLON_BOTTLE"] = {
//           "DEPOSIT": _bottleCountNewForm,
//           "DEPOSIT_PRICE": (double.tryParse(bottlePriceController.text) ?? 0.0) * (_bottleCountNewForm.toDouble()),
//           "FACILITY": int.tryParse(fiveGallonFacilityController.text) ?? 0,
//           "FACILITY_PRICE": double.tryParse(fiveGallonFacilityController.text) ?? 0.0,
//           "TOTAL_COUNT": (_bottleCountNewForm.toDouble() +
//               (double.tryParse(fiveGallonDepositController.text) ?? 0.0) +
//               (double.tryParse(fiveGallonFacilityController.text) ?? 0.0)),
//           "TOTAL_PRICE": (double.tryParse(bottlePriceController.text) ?? 0.0) * (_bottleCountNewForm.toDouble()),
//         };
//         print(customerDataForNewStructireHome.length.toString()+"asdkasdkaksdkddddd2222222222222");
//
//         customerDataForNewStructireHome  = (await fetchCustomerDetailsNewStructure(map["CUSTOMER_PHONE"],context))!;
// print(customerDataForNewStructireHome.length.toString()+"asdkasdkaksdkddddd33333333333");
//
//       }
//
//       // Save to database
//       if (selectedIndex == 0) {
//         db.collection("ENQUIRIES").doc(id).set(map, SetOptions(merge: true));
//       } else {
//         db.collection("CUSTOMERS").doc(id).set(map, SetOptions(merge: true));
//       }
//
//
//       if (designationID == selectedJobRoll.jobRollID) {
//         db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id).set(map, SetOptions(merge: true));
//
//       } else {
//         db.collection("CUSTOMER_CARE_LOGS").doc(id).set(map, SetOptions(merge: true));
//
//       }
//
//
//       debugPrint("Added customer with ID: $id");
//       showGreenSnackbar(context, "Successfully added customer.");
//       _resetFormValues();
//       back(context);
//       notifyListeners();
//     } catch (e) {
//       print("Failed to add the customer: $e");
//     }finally{
//       addNewCustomerForCCloader=false;
//       notifyListeners();
//     }
//   }
//

  void setDeliveryDay(dynamic day) {
    if (day is List) {
      _selectedDeliveryDays = List<String>.from(day);
    } else {
      _selectedDeliveryDays = day != null ? [day.toString()] : [];
    }
    customerDeliveryDayNameController.text = _selectedDeliveryDays.join(', ');
    notifyListeners();
  }

  Future<void> addNewCustomerForCC(
      BuildContext context,
      String? connectionAddedBy,
      String fromWhere,
      List<ExistingProductModel> existingAccessoriesList)
  async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'addNewCustomerForCC',
    );
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
    final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
    try {
      addNewCustomerForCCloader = true;
      notifyListeners();

      final WriteBatch batch = db.batch();

      String id = "CCE" + DateTime.now().millisecondsSinceEpoch.toString();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userName = prefs.getString('user_name');
      String? type = prefs.getString('Designation');
      String? designationID = prefs.getString('Designation_id');
      String formattedDate = DateFormat('dd-MM-yyyy').format(getUAEDateTime());
      String buildingNumber = buildingNumberController.text.trim();

      Map<String, dynamic> map = {};

      final selectedJobRoll = jobRollsList.isNotEmpty
          ? jobRollsList.firstWhere(
              (role) => role.isJobRollSelected,
              orElse: () => JobRolls(
                  isJobRollSelected: false,
                  jobRollID: '',
                  jobRollName: 'No Role'),
            )
          : JobRolls(
              isJobRollSelected: false, jobRollID: '', jobRollName: 'No Role');

      if (compressedImage != null) {
        map['image'] = Blob(compressedImage!);
        print('New connection image added to database');
      }
      print("askmndkjansdkndjkwjndsnass");
      DateTime now = getUAEDateTime();
      String formattedTime = DateFormat('h:mm a').format(now);
      print(selectedExecutive.map((e) => e.agentID));
      print("selectedExecutive.map((e) => e.agentID)");

      map["CUSTOMER_ID"] = id;
      final String orderPrefix =
          (fromWhere == "New Connection" || selectedIndex == -1)
              ? 'NN'
              : (selectedIndex == 1 ? 'EC' : 'NC');
      map["ORDER_NUMBER"] = generateShortOrderNumber(orderPrefix);
      map["SELECTED_CHANNEL"] = selectedActionLabel;
      map["TIME"] = formattedTime;
      map["SECTION"] = sectionNo ?? "";
      map["CREATED_AT"] = getUAETimestamp();
      map["EFFECTIVE_DATE"] = _normalizeCalendarDateForUtc(selectedDeliveryDate);
      map["NOTIFICATION_SENT"] = isDateScheduledForToday(selectedDeliveryDate);
      map["DATE"] = getUAETimestamp();
      map["ADDED_BY_DATE"] = now;
      map["ADDED_DATE"] = now;
      map["ADDED_BY_DATE_MILLIS"] = getUAEDateTime().millisecondsSinceEpoch;
      map["DATE"] = formattedDate;
      map["CUSTOMER_STATUS"] = "PENDING";
      map["CUSTOMER_MESSAGE"] = customerMsgController.text.trim().isNotEmpty
          ? customerMsgController.text.trim()
          : messageController.text.trim();
      map["CUSTOMER_NAME"] = customerNameController.text.trim();
      map["CUSTOMER_NAME_LOWERCASE"] =
          customerNameController.text.trim().toLowerCase();
      map["NAME_SEARCH"] = customerNameController.text.trim().toLowerCase();
      String mainNumber = customerMobileNumbers.isNotEmpty
          ? customerMobileNumbers[0]
          : mobileNumberController.text.trim();

      if (customerMobileNumbers.isEmpty &&
          mobileNumberController.text.trim().isNotEmpty) {
        customerMobileNumbers = [mobileNumberController.text.trim()];
      }

      if (whatsappNumbers.isEmpty) {
        if (!isLandline && isSameAsMobile && customerMobileNumbers.isNotEmpty) {
          whatsappNumbers = [customerMobileNumbers[0]];
        } else if (whatsAppNumberController.text.trim().isNotEmpty) {
          whatsappNumbers = [whatsAppNumberController.text.trim()];
        } else if (!isLandline && customerMobileNumbers.isNotEmpty) {
          whatsappNumbers = [customerMobileNumbers[0]];
        }
      }

      print("Final customerMobileNumbers: $customerMobileNumbers");
      print("Final whatsappNumbers: $whatsappNumbers");

      map["CUSTOMER_PHONE"] =
          customerMobileNumbers.isNotEmpty ? customerMobileNumbers[0] : "";
      map["CUSTOMER_PHONE_NUMBERS"] = customerMobileNumbers;
      map["IS_LANDLINE"] = isLandline;
      if (isLandline) {
        map["LANDLINE"] = map["CUSTOMER_PHONE"];
      } else {
        map["LANDLINE"] = "";
      }
      map["CUSTOMER_WHATSAP"] =
          whatsappNumbers.isNotEmpty ? whatsappNumbers[0] : (isLandline ? "" : mainNumber);
      map["CUSTOMER_WHATSAPP_NUMBERS"] = whatsappNumbers;
      map["WHATSAPP_NUMBER"] = (!isLandline && isSameAsMobile)
          ? (customerMobileNumbers.isNotEmpty ? customerMobileNumbers[0] : "")
          : (whatsappNumbers.isNotEmpty ? whatsappNumbers[0] : "");
      map["EMAIL_ID"] = emailController.text.trim();
      map["EMAIL_ID_LOWERCASE"] = emailController.text.trim().toLowerCase();
      map["REMARKS"] = remarkController.text.trim();
      // map["ADDED_BY_NAME"] = userName ?? "Unknown";
      // map["ADDED_ADMIN_TYPE"] = "Customer Care";
      map["ADDED_ADMIN_TYPE"] = type ?? "Customer Care";
      final String bookingAgent = (userName != null && userName.trim().isNotEmpty)
          ? userName.trim()
          : (prefs.getString('hotelName') ?? prefs.getString('STAFF_NAME') ?? "Unknown");
      final String bookingAgentId = prefs.getString('id') ?? prefs.getString('hotelID') ?? "";
      map["BOOKING_AGENT"] = bookingAgent;
      map["BOOKING_AGENT_ID"] = bookingAgentId;
      map["CUSTOMER_BACHELOR"] = isBachelor ? "YES" : "NO";
      map["CUSTOMER_EXISTING_CUSTOMER"] = isExistingCustomer ? "YES" : "NO";
      map["PET_BOTTLE_CUSTOMER"] = isPetBottleCustomer ? "YES" : "NO";
      map["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";
      map["APPROVED_CREDIT_CUSTOMER"] = "NO";
      if (isCreditCustomer) {
        map["CREDIT_CUSTOMER_STATUS"] = "PENDING";
        map["HEAD_CASHIER_APPROVAL"] = "PENDING";
      }
      map["SAME_AS_MOBILE"] = isSameAsMobile;
      map["CUSTOMER_TAX_CATEGORY"] = customerVatType ?? "";
      map["TRN_NUMBER"] = trnNumberController?.text.trim() ?? "";
      map["VACATION_STATUS"] = "NO";
      map["FOLLOWUP_STATUS"] = "NOT_VIEWED";
      map["REGION"] = regionName ?? "";
      map["REGION_ID"] = regionId ?? "";
      map["ROUTE_ID"] = routeID ?? "";
      map["ROUTE_NUMBER"] = _selectedRoutes ?? "";
      map["ROUTE"] = _selectedRoutes ?? "";
      map["LOCATION"] =
          (_selectedLocations != null && _selectedLocations!.isNotEmpty)
              ? _selectedLocations!
              : locationController.text.trim();
      map["LOCATION_LOWERCASE"] = map["LOCATION"].toString().toLowerCase();
      map["STREET_NAME"] = streetNameController.text.trim();
      map["STREET_NAME_LOWERCASE"] =
          streetNameController.text.trim().toLowerCase();
      map["MAIN_ROAD"] = mainRoadController.text.trim();
      map["MAIN_ROAD_LOWERCASE"] = mainRoadController.text.trim().toLowerCase();
      map["LAND_MARK"] = landMarkController.text.trim();
      map["LAND_MARK_LOWERCASE"] = landMarkController.text.trim().toLowerCase();
      map["BUILDING_NAME"] =
          (_selectedBuildingName != null && _selectedBuildingName!.isNotEmpty)
              ? _selectedBuildingName!
              : buildingNameController.text.trim();
      map["BUILDING_NAME_LOWERCASE"] =
          map["BUILDING_NAME"].toString().toLowerCase();
      map["BUILDING_NAME_SEARCH"] =
          map["BUILDING_NAME"].toString().toLowerCase();
      map["BUILDING_NUMBER"] = buildingNumber.isEmpty ? "0" : buildingNumber;
      map["BUILDING_ID"] = buildingId ?? "";
      map["SECTION"] = sectionNo ?? "";
      map["FLOOR"] = floorController.text.trim().toUpperCase();
      map["ROOM_NUMBER"] = roomController.text.trim().toUpperCase();
      map["DND_STATUS"] = isDoNotDisturb ?? false;
      map["URGENT_ORDER"] = isUrgent ?? false;
      map["PAYMENT_METHOD"] = selectedPaymentMethod ?? "";
      map["ASSIGNED_TO"] = selectedJobRoll.jobRollName;
      if (selectedJobRoll.jobRollName == 'Route') {
        String assignedRoute = '';
        String assignedRouteId = '';
        if (selectedPhoneOrderRouteId != null &&
            selectedPhoneOrderRouteId!.isNotEmpty) {
          assignedRoute = selectedPhoneOrderRouteId!;
          final matchedRoute = phoneOrderRoutesList.firstWhere(
            (r) => r['routeNumber'] == selectedPhoneOrderRouteId,
            orElse: () => <String, dynamic>{},
          );
          if (matchedRoute.isNotEmpty && matchedRoute['routeId'] != null) {
            assignedRouteId = matchedRoute['routeId']!.toString();
          }
        }
        map["ASSIGNED_ROUTE"] = assignedRoute;
        map["ASSIGNED_ROUTE_ID"] = assignedRouteId;
      } else {
        map["ASSIGNED_ROUTE"] = '';
        map["ASSIGNED_ROUTE_ID"] = '';
      }
      map['ASSIGNED_EXECUTIVE_STAFF_ID'] =
          selectedJobRoll.jobRollName == 'Sales Executive'
              ? selectedExecutive.map((a) => a.agentID).toList()
              : [];
      map["ASSIGNED_STAFF_ID"] = selectedAgents.isNotEmpty
          ? selectedAgents.map((a) => a.agentID).toList()
          : selectedExecutive.map((a) => a.agentID).toList();
      map["ASSIGNED_STAFF_NAME"] = selectedAgents.isNotEmpty
          ? selectedAgents.map((a) => a.agentName).toList()
          : selectedExecutive.map((a) => a.agentName).toList();
      if ((enquiryBuildingLocationLatitude == null || enquiryBuildingLocationLatitude!.isEmpty) &&
          customerBuildingLocation.text.isNotEmpty) {
        final parsed = parseLatLngFromUrlOrText(customerBuildingLocation.text);
        if (parsed != null) {
          enquiryBuildingLocationLatitude = parsed.latitude.toString();
          enquiryBuildingLocationLongitude = parsed.longitude.toString();
        }
      }
      map["LATITUDE"] = enquiryBuildingLocationLatitude ?? "";
      map["LONGITUDE"] = enquiryBuildingLocationLongitude ?? "";
      map["CURRENT_SUPPLIER_ID"] =
          enquiryCustomerCurrentSupplierIdCt?.text ?? "";

      map["EFFECTIVE_DATE"] =
          _normalizeCalendarDateForUtc(selectedDeliveryDate ?? getUAEDateTime());
      map["DELIVARY_DATE"] = DateFormat('dd-MM-yyyy')
          .format(selectedDeliveryDate ?? DateTime.now());
      map["DELIVERY_DAYS"] = selectedDeliveryDays;
      map["DELIVERY_DAY"] = selectedDeliveryDays;
      map["BUILDING_LOCATION"] = customerBuildingLocation.text.trim();
      map["BUILDING_LOCATION_LOWERCASE"] =
          customerBuildingLocation.text.trim().toLowerCase();
      String customerCategory = selectedCustomerType ?? "Unknown";
      map["CUSTOMER_CATEGORY"] = customerCategory;
      map["CUSTOMER_CATEGORY_LOWERCASE"] = customerCategory.toLowerCase();
      map["FOLLOW_UP_DATE"] = enquiryFollowUpDate ?? DateTime.now();
      map["FOLLOW_UP_DATE_MILLIS"] =
          (enquiryFollowUpDate ?? DateTime.now()).millisecondsSinceEpoch;

      final bool isCorporate = customerCategory == "Corporate Customer" ||
          customerCategory == "Corporate" ||
          customerCategory == "CORPORATE";
      map["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";
      if (isCorporate) {
        map["AUTHORITY_NAME"] = authorityNameController.text.trim();
        map["DESIGNATION"] = designationController.text.trim();
        map["STAFF_PHONE"] = enquiryCustomerStaffPhoneCt?.text.trim() ?? "";
        if (isCreditCustomer) {
          map["CREDIT_LIMIT"] = creditLimitController.text.trim();
          final paymentMode = selectedPaymentMode ?? paymentModeOptions.first;
          final paymentTerm = selectedPaymentTerm ?? paymentTermOptions.first;
          map["PAYMENT_MODE"] = paymentMode;
          map["PAYMENT_TERM"] = paymentTerm;
          print(
              "💾 Saving Payment Mode: $paymentMode, Payment Term: $paymentTerm");
          print(
              "   (selectedPaymentMode was: ${selectedPaymentMode ?? 'null'}, selectedPaymentTerm was: ${selectedPaymentTerm ?? 'null'})");
        }
      } else if (customerCategory == "Shop") {
        map["AUTHORITY_NAME"] = authorityNameController.text.trim();
        map["DESIGNATION"] = designationController.text.trim();
        map["STAFF_PHONE"] = enquiryCustomerStaffPhoneCt?.text.trim() ?? "";
      } else if (customerCategory == "Watchman") {
        map["NUMBER_OF_FOC_BOTTLES"] =
            int.tryParse(enquiryCustomerFOCBottleCt?.text.trim() ?? "0") ?? 0;
      }
      map["CALLED_STATUS"] = "Pending";
      map["CALL_TYPE_STATUS"] = "PENDING";
      map["DOC_ID"] = id;
      map["id"] = id;
      map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim();
      map["remark"] = remarkController.text.trim();
      map["ENQUIRY_DATE"] = DateTime.now();
      map["ENQUIRY_STATUS"] = "SAVED";
      map["ENQUIRY_ID"] = id;
      map["CUSTOMER_ID"] = id;
      map["ADDED_DATE"] = DateTime.now();

      map["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
      map["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;

      print("convertttt");
      Map<String, Map<String, dynamic>> convertProductsToMap(
          List<SelectedProduct> products) {
        return {
          for (var product in products)
            product.productID ?? 'unknown': {
              'NAME': product.productName ?? '',
              'PRICE': product.productPrice ?? 0.0,
              'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
              'CATEGORY': product.productCategory ?? '',
              'QUANTITY': product.quantity ?? 0,
            }
        };
      }

      map['ORDERED_PRODUCTS'] = convertProductsToMap(selectedProductsForCC);

      // Determine CUSTOMER_CODE for Existing Customer, New Customer, or New Connection
      String customerCode = "";
      if (fromWhere == "New Connection") {
        // Will be updated from fetched document below
      } else if (selectedIndex == 1) {
        // Existing Customer: extract CUSTOMER_CODE from selected customer or connection ID if matched
        if (_selectedIndexNewStructureForSelectionTab >= 0 &&
            _selectedIndexNewStructureForSelectionTab <
                customerDataForNewStructireHome.length) {
          final selectedCus =
              customerDataForNewStructireHome[_selectedIndexNewStructureForSelectionTab];
          final currentPhone = (map["CUSTOMER_PHONE"] ?? '').toString().trim();
          final selPhone = (selectedCus['CUSTOMER_PHONE'] ?? '').toString().trim();
          final selPhones = (selectedCus['CUSTOMER_PHONE_NUMBERS'] is List)
              ? (selectedCus['CUSTOMER_PHONE_NUMBERS'] as List)
                  .map((e) => e.toString().trim())
                  .toList()
              : <String>[];
          final selId = (selectedCus['CUSTOMER_ID'] ?? selectedCus['id'] ?? '')
              .toString()
              .trim();

          final bool isMatch = (connectionAddedBy != null &&
                  connectionAddedBy.isNotEmpty &&
                  connectionAddedBy == selId) ||
              (currentPhone.isNotEmpty &&
                  (selPhone == currentPhone || selPhones.contains(currentPhone)));

          if (isMatch) {
            customerCode = (selectedCus['CUSTOMER_CODE'] ??
                    selectedCus['CUSTOMER_CODE_LEGACY'] ??
                    selectedCus['CUSTOMER_NUMBER'] ??
                    '')
                .toString();
          }
        }
        if (customerCode.isEmpty &&
            connectionAddedBy != null &&
            connectionAddedBy.isNotEmpty) {
          final match = customerDataForNewStructireHome.firstWhere(
            (c) => (c['CUSTOMER_ID'] ?? c['id'] ?? '') == connectionAddedBy,
            orElse: () => <String, dynamic>{},
          );
          if (match.isNotEmpty) {
            customerCode = (match['CUSTOMER_CODE'] ??
                    match['CUSTOMER_CODE_LEGACY'] ??
                    match['CUSTOMER_NUMBER'] ??
                    '')
                .toString();
          }
        }
        if (customerCode.isEmpty &&
            connectionAddedBy != null &&
            connectionAddedBy.isNotEmpty) {
          try {
            DocumentSnapshot doc =
                await db.collection("CUSTOMERS").doc(connectionAddedBy).get();
            if (doc.exists && doc.data() != null) {
              final data = doc.data() as Map<String, dynamic>;
              customerCode = (data['CUSTOMER_CODE'] ??
                      data['CUSTOMER_CODE_LEGACY'] ??
                      data['CUSTOMER_NUMBER'] ??
                      '')
                  .toString();
            }
          } catch (e) {
            print("Error fetching existing customer code: $e");
          }
        }
        if (customerCode.isEmpty &&
            connectionAddedBy != null &&
            connectionAddedBy.isNotEmpty) {
          customerCode = connectionAddedBy;
        }
      } else {
        // New Customer (selectedIndex == 0)
        customerCode = id;
      }

      if (customerCode.isEmpty) {
        customerCode = id;
      }

      map["CUSTOMER_CODE"] = customerCode;

      List<String> searchableFields = [
        map["CUSTOMER_NAME_LOWERCASE"] ?? '',
        map["CUSTOMER_PHONE"] ?? '',
        map["EMAIL_ID_LOWERCASE"] ?? '',
        map["STREET_NAME_LOWERCASE"] ?? '',
        map["MAIN_ROAD_LOWERCASE"] ?? '',
        map["LAND_MARK_LOWERCASE"] ?? '',
        map["BUILDING_NAME_LOWERCASE"] ?? '',
        map["BUILDING_LOCATION_LOWERCASE"] ?? '',
        map["FLOOR"] ?? '',
        map["ROOM_NUMBER"] ?? '',
        map["LOCATION_LOWERCASE"] ?? '',
        map["CUSTOMER_CATEGORY_LOWERCASE"] ?? '',
        id,
      ];
      map["SEARCHABLE_FIELD"] = generateTrigrams(
        map["CUSTOMER_NAME_LOWERCASE"] as String?,
        map["CUSTOMER_PHONE"] as String?,
        map['CUSTOMER_CODE'] as String?,
        map['ORDER_NUMBER'] as String?,
        map["BUILDING_NAME_LOWERCASE"] as String?,
        map["MAIN_ROAD_LOWERCASE"] as String?,
        whatsappNumbers?.isNotEmpty == true ? whatsappNumbers![0] : null,
        map["STREET_NAME_LOWERCASE"] as String?,
        map["REGION"] as String?,
        map["LOCATION"] as String?,
        map["EMAIL_ID_LOWERCASE"] as String?,
        map["CUSTOMER_ID"] as String?,
      );
      print("products");
      Map<String, Map<String, dynamic>> productsMap = {};
      if (fromWhere == "New Connection") {
        if (connectionAddedBy == null || connectionAddedBy.isEmpty) {
          throw Exception("connectionAddedBy is null or empty");
        }
        print('customers');
        DocumentSnapshot customerDoc =
            await db.collection("CUSTOMERS").doc(connectionAddedBy).get();
        session.trackRead('CUSTOMERS', 'get', customerDoc.exists ? 1 : 0);
        if (!customerDoc.exists || customerDoc.data() == null) {
          throw Exception(
              "Customer document for $connectionAddedBy does not exist");
        }

        Map<String, dynamic> customerData =
            customerDoc.data() as Map<String, dynamic>;
        map["CALL_TYPE"] = "NEW_CONNECTION";
        final docCusCode = (customerData["CUSTOMER_CODE"] ??
                customerData["CUSTOMER_CODE_LEGACY"] ??
                customerData["CUSTOMER_NUMBER"] ??
                "")
            .toString();
        map["CUSTOMER_CODE"] = docCusCode.isNotEmpty ? docCusCode : customerCode;
        map["ADDED_BY_CUSTOMER_CODE"] = map["CUSTOMER_CODE"];
        map["REQUIRED_BOTTLES"] = noOfDispenserController.text.trim();

        map["NEW_CONNECTION_ADDED_TO"] = id;
        map["NEW_CONNECTION_ADDED_BY"] = connectionAddedBy;
        map["ADDED_BY_REGION"] = customerData["REGION"] ?? "";
        map["ADDED_BY_ROUTE_NUMBER"] = customerData["ROUTE_NUMBER"] ?? "";
        map["ADDED_BY_CUSTOMER_CATEGORY"] =
            customerData["CUSTOMER_CATEGORY"] ?? "";
        map["ADDED_BY_CUSTOMER_NAME"] = customerData["CUSTOMER_NAME"] ?? "";
        map["ADDED_BY_BUILDING_NAME"] = customerData["BUILDING_NAME"] ?? "";
        map["ADDED_BY_BUILDING_NUMBER"] = customerData["BUILDING_NUMBER"] ?? "";
        map["ADDED_BY_CUSTOMER_PHONE"] = customerData["CUSTOMER_PHONE"] ?? "";
        map["ADDED_BY_FLOOR_NUMBER"] = customerData["FLOOR"] ?? "";
        map["ADDED_BY_ROOM_NUMBER"] = customerData["ROOM_NUMBER"] ?? "";
        map["ADDED_BY_DSR"] = customerData["DSR_BOTTLES"] ?? "";
        map["ADDED_BY_BUILDING_LOCATION"] =
            customerData["BUILDING_LOCATION"] ?? "";
        map["ADDED_BY_SERVICE_DAY"] = customerData["DELIVERY_DAY"] ?? [];
        map['CALL_TYPE_STATUS'] = 'PENDING';
        map['DOC_ID'] = id;
        map['ENQUIRY_STATUS'] = 'SAVED';
        map['ENQUIRY_DATE'] = DateTime.now();
        map['ENQUIRY_ID'] = id;
        map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim().isEmpty
            ? '-'
            : currentSupplierController.text.trim();
        map["CURRENT_PRICE"] = previousAmountController.text.trim();
        map["CUSTOMER_PRICE"] =
            int.tryParse(previousAmountController.text.trim()) ?? 0;
        map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text.trim();
        map["SEARCHABLE_FIELD"] = generateTrigrams(
          map["CUSTOMER_NAME_LOWERCASE"] as String?,
          map["CUSTOMER_PHONE"] as String?,
          map['CUSTOMER_CODE'] as String?,
          map[id.toLowerCase()] as String?,
          map["BUILDING_NAME_LOWERCASE"] as String?,
          map["MAIN_ROAD_LOWERCASE"] as String?,
          whatsappNumbers?.isNotEmpty == true ? whatsappNumbers![0] : null,
          map["STREET_NAME_LOWERCASE"] as String?,
          map["REGION"] as String?,
          map["LOCATION"] as String?,
          map["EMAIL_ID_LOWERCASE"] as String?,
          map["CUSTOMER_ID"] as String?,
        );

        for (var product in selectedProductsForCC) {
          productsMap[product.productName ?? 'unknown'] = {
            'PRODUCT_ID': product.productID ?? '',
            'NAME': product.productName ?? '',
            'PRICE': product.productPrice ?? 0.0,
            'QUANTITY': product.quantity ?? 1,
            'PLAN': product.productPlan ?? '',
            'CATEGORY': product.productCategory ?? '',
          };
        }
        map["PRODUCTS"] = productsMap;
        map["PRODUCT_NAMES"] = selectedProductsForCC
            .map((p) => p.productName ?? '')
            .where((name) => name.isNotEmpty)
            .toSet()
            .toList();

        batch.set(
          db.collection("CUSTOMERS").doc(connectionAddedBy),
          {
            "CONNECTION_IDS": FieldValue.arrayUnion([id])
          },
          SetOptions(merge: true),
        );
        batch.set(
          db.collection("ENQUIRIES").doc(id),
          {
            ...map,
            "CONNECTION_IDS": FieldValue.arrayUnion([connectionAddedBy])
          },
          SetOptions(merge: true),
        );

        print("Completed");
        print(designationID);
        print(selectedJobRoll.jobRollID);
        if (designationID == selectedJobRoll.jobRollID) {
          print("Added to CUSTOMER_CARE_PENDING_TASKS");
          print(id);
          batch.set(
            db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id),
            map,
            SetOptions(merge: true),
          );
        } else {
          print("Added to CUSTOMER_CARE_LOGS");
          batch.set(
            db.collection("CUSTOMER_CARE_LOGS").doc(id),
            map,
            SetOptions(merge: true),
          );
        }

        batch.set(
          db.collection("CUSTOMER_LOGS").doc(id),
          map,
          SetOptions(merge: true),
        );
      } else if (selectedIndex == 0) {
        print(currentSupplierController.text);
        print("currentSupplierController.text");
        map["CALL_TYPE"] = "NEW CUSTOMER";
        map["CURRENT_WEEKLY_CONSUMPTION"] =
            int.tryParse(weeklyConsumptionController.text.trim()) ?? 0;
        map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text.trim();
        map["CURRENT_PRICE"] = previousAmountController.text.trim().isNotEmpty
            ? double.parse(previousAmountController.text.trim())
            : 0;
        map["CUSTOMER_PRICE"] =
            int.tryParse(previousAmountController.text.trim()) ?? 0;
        map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim().isEmpty
            ? '-'
            : currentSupplierController.text.trim();
        map["BOTTLE_PRIZE"] = bottlePriceController.text.trim();
        map["NUMBER_OF_DISPENSER"] = noOfDispenserController.text.trim();
        map["REQUIRED_BOTTLES"] = noOfDispenserController.text.trim();

        map["ENQUIRY_STATUS"] = "SAVED";
        map["ENQUIRY_DATE"] = DateTime.now();
        map["ENQUIRY_ID"] = id;

        for (var product in selectedProductsForCC) {
          productsMap[product.productName ?? 'unknown'] = {
            'PRODUCT_ID': product.productID ?? '',
            'NAME': product.productName ?? '',
            'PRICE': product.productPrice ?? 0.0,
            'QUANTITY': product.quantity ?? 1,
            'PLAN': product.productPlan ?? '',
            'CATEGORY': product.productCategory ?? '',
          };
        }

        print("🔴🔴🔴 CHECKING PET BOTTLE PRODUCTS (NEW CUSTOMER) 🔴🔴🔴");
        print("🔴 isPetBottleCustomer: $isPetBottleCustomer");

        if (isPetBottleCustomer) {
          final salesPro =
              Provider.of<SalesExecutiveProvider>(context, listen: false);
          print(
              "🔵 salesPro.petBottleList.length: ${salesPro.petBottleList.length}");
          print(
              "🔵 Selected products: ${salesPro.petBottleList.where((p) => p.isSelected && p.salesCount > 0).length}");

          for (var petBottle in salesPro.petBottleList
              .where((p) => p.isSelected && p.salesCount > 0)) {
            print(
                "🔵 Adding product: ${petBottle.productName}, Qty: ${petBottle.salesCount}, FOC: ${petBottle.focCount}");
            productsMap[petBottle.productName] = {
              'PRODUCT_ID': petBottle.productId,
              'NAME': petBottle.productName,
              'PRICE': petBottle.price,
              'QUANTITY': petBottle.salesCount,
              'FOC_QUANTITY': petBottle.focCount,
              'APPROVAL_STATUS': petBottle.approvalStatus.isEmpty
                  ? 'PENDING'
                  : petBottle.approvalStatus,
              'FOC_APPROVAL_STATUS': petBottle.focApprovalStatus.isEmpty
                  ? 'PENDING'
                  : petBottle.focApprovalStatus,
              'ORIGINAL_PRICE': petBottle.editedPrice,
              'PLAN': petBottle.plans.isEmpty ? 'One Time' : petBottle.plans,
              'CATEGORY': petBottle.productCategory,
            };
          }
        } else {
          print(
              "🔴 isPetBottleCustomer is FALSE - skipping pet bottle products");
        }

        map["PRODUCTS"] = productsMap;
        List<String> productNamesList = [];

        productNamesList.addAll(
          selectedProductsForCC
              .map((p) => p.productName ?? '')
              .where((name) => name.isNotEmpty),
        );

        productNamesList.addAll(
          existingAccessoriesList
              .where((p) =>
                  p.productSaleQuantity.text.trim().isNotEmpty ||
                  p.productFacilityQuantity.text.trim().isNotEmpty)
              .map((p) => p.productName ?? '')
              .where((name) => name.isNotEmpty),
        );

        map["PRODUCT_NAMES"] = productNamesList.toSet().toList();

        if (selectedCustomerType == "Watchman") {
          map["REQUEST_DATE"] = DateTime.now();
          map["REQUEST_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
          map["NUMBER_OF_BOTTLES"] =
              int.tryParse(customerfocController.text.trim()) ?? 0;
        }
      } else if (selectedIndex == 1) {
        DateTime now = DateTime.now();
        String formattedTime = DateFormat('h:mm a').format(now);
        map["CALL_TYPE"] = "EXISTING CUSTOMER";
        map["EXISTING_CUSTOMER"] = "YES";
        map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text.trim();
        map["CURRENT_PRICE"] = previousAmountController.text.trim();
        map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim().isEmpty
            ? '-'
            : currentSupplierController.text.trim();
        map["CUSTOMER_PRICE"] =
            int.tryParse(bottlePriceController.text.trim()) ?? 0;
        map["CUSTOMER_STATUS"] = "PENDING";
        map["TIME"] = formattedTime;

        final Map<String, Map<String, dynamic>> accessoryProductsMap = {};
        for (var product in existingAccessoriesList) {
          final saleText = product.productSaleQuantity.text.trim();
          final facilityText = product.productFacilityQuantity.text.trim();

          if (saleText.isNotEmpty) {
            accessoryProductsMap['${product.productName}_Sale'] = {
              'PRODUCT_ID': product.productId ?? '',
              'NAME': product.productName ?? '',
              'PRICE': product.price ?? 0.0,
              'QUANTITY': int.tryParse(saleText) ?? 0,
              'PLAN': 'Sale',
              'CATEGORY': product.productCategory ?? '',
            };
          }

          if (facilityText.isNotEmpty) {
            accessoryProductsMap['${product.productName}_Facility'] = {
              'PRODUCT_ID': product.productId ?? '',
              'NAME': product.productName ?? '',
              'PRICE': product.price ?? 0.0,
              'QUANTITY': int.tryParse(facilityText) ?? 0,
              'PLAN': 'Facility',
              'CATEGORY': product.productCategory ?? '',
            };
          }
          productsMap.addAll(accessoryProductsMap);
        }

        final Map<String, dynamic> couponsMap = {};

        for (var selection in couponSelections) {
          final countText = selection.countController.text.trim();
          if (countText.isNotEmpty) {
            couponsMap[selection.coupon.documentId] = {
              'COUPON_ID': selection.coupon.couponId,
              'NAME': selection.coupon.name,
              'PRICE': selection.coupon.couponPrice,
              'OFFER_PRICE': selection.coupon.couponOfferPrice,
              'QUANTITY': int.tryParse(countText) ?? 0,
              'REGION': selection.coupon.region,
            };
          }
        }

        print("🔴🔴🔴 CHECKING PET BOTTLE PRODUCTS 🔴🔴🔴");
        print("🔴 isPetBottleCustomer: $isPetBottleCustomer");

        if (isPetBottleCustomer) {
          final salesPro =
              Provider.of<SalesExecutiveProvider>(context, listen: false);
          print("🔵 isPetBottleCustomer: $isPetBottleCustomer");
          print(
              "🔵 salesPro.petBottleList.length: ${salesPro.petBottleList.length}");
          print(
              "🔵 Selected products: ${salesPro.petBottleList.where((p) => p.isSelected && p.salesCount > 0).length}");

          for (var petBottle in salesPro.petBottleList
              .where((p) => p.isSelected && p.salesCount > 0)) {
            print(
                "🔵 Adding product: ${petBottle.productName}, Qty: ${petBottle.salesCount}, FOC: ${petBottle.focCount}");
            productsMap[petBottle.productName] = {
              'PRODUCT_ID': petBottle.productId,
              'NAME': petBottle.productName,
              'PRICE': petBottle.price,
              'QUANTITY': petBottle.salesCount,
              'FOC_QUANTITY': petBottle.focCount,
              'APPROVAL_STATUS': petBottle.approvalStatus.isEmpty
                  ? 'PENDING'
                  : petBottle.approvalStatus,
              'FOC_APPROVAL_STATUS': petBottle.focApprovalStatus.isEmpty
                  ? 'PENDING'
                  : petBottle.focApprovalStatus,
              'ORIGINAL_PRICE': petBottle.editedPrice,
              'PLAN': petBottle.plans.isEmpty ? 'One Time' : petBottle.plans,
              'CATEGORY': petBottle.productCategory,
            };
          }
        } else {
          print(
              "🔴 isPetBottleCustomer is FALSE - skipping pet bottle products");
        }

        map["COUPONS"] = couponsMap;
        map["PRODUCTS"] = productsMap;
        List<String> productNamesList = [];
        productNamesList.addAll(
          selectedProductsForCC
              .map((p) => p.productName ?? '')
              .where((name) => name.isNotEmpty),
        );
        productNamesList.addAll(
          existingAccessoriesList
              .where((p) =>
                  p.productSaleQuantity.text.trim().isNotEmpty ||
                  p.productFacilityQuantity.text.trim().isNotEmpty)
              .map((p) => p.productName ?? '')
              .where((name) => name.isNotEmpty),
        );
        map["PRODUCT_NAMES"] = productNamesList.toSet().toList();

        map["DND_STATUS"] = "YES";
        map["DSR_BOTTLES"] = (_bottleCountNewForm ?? 0) +
            (int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0);
        double totalFiveGallonPrice =
            (_bottleCountNewForm ?? 0) * (fiveGallonBottlePrice ?? 0.0) +
                (int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0) *
                    (waterPrice ?? 0.0);
        map["FIVE_GALLON_BOTTLE"] = {
          "DEPOSIT": _bottleCountNewForm ?? 0,
          "FACILITY":
              int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0,
          "TOTAL_PRICE": totalFiveGallonPrice,
          "TOTAL_COUNT":
              (int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0) +
                  (_bottleCountNewForm ?? 0),
          "DEPOSIT_PRICE": fiveGallonBottlePrice ?? 0.0,
          "FACILITY_PRICE": waterPrice ?? 0.0,
        };
      } else if (selectedIndex == -1) {
        DateTime now = DateTime.now();
        String formattedTime = DateFormat('h:mm a').format(now);
        map["CALL_TYPE"] = "NEW_CONNECTION";
        map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text.trim();
        map["CURRENT_PRICE"] = previousAmountController.text.trim();
        map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim().isEmpty
            ? '-'
            : currentSupplierController.text.trim();
        map["CUSTOMER_PRICE"] =
            int.tryParse(previousAmountController.text.trim()) ?? 0;
        map["CUSTOMER_STATUS"] = "PENDING";
        map["TIME"] = formattedTime;
        map["REMARKS"] = remarkController.text.trim();

        Map<String, Map<String, dynamic>> saleProductsMap = {};
        Map<String, Map<String, dynamic>> facilityProductsMap = {};
        String plan = '';

        if (miniDispenserSaleController.text.trim().isNotEmpty) {
          final qty =
              int.tryParse(miniDispenserSaleController.text.trim()) ?? 0;
          saleProductsMap['Mini Water Dispenser'] = {
            'NAME': 'Mini Water Dispenser',
            'PRICE': 0.0,
            'TOTAL_PRICE': 0.0,
            'PLAN': 'Sale',
            'CATEGORY': 'Accessories',
            'QUANTITY': qty,
          };
          plan = 'Sale';
        }
        print("minidispensor11111111111111111111");
        if (miniDispenserFacilityController.text.trim().isNotEmpty) {
          final qty =
              int.tryParse(miniDispenserFacilityController.text.trim()) ?? 0;
          facilityProductsMap['Mini Water Dispenser'] = {
            'NAME': 'Mini Water Dispenser',
            'PRICE': 0.0,
            'TOTAL_PRICE': 0.0,
            'PLAN': 'Facility',
            'CATEGORY': 'Accessories',
            'QUANTITY': qty,
          };
          plan = 'Facility';
        }

        map["PRODUCTS"] = selectedIndex == 0
            ? productsMap
            : selectedIndex == 1 && plan == "Sale"
                ? saleProductsMap
                : facilityProductsMap;

        map["FIVE_GALLON_BOTTLE"] = {
          "DEPOSIT": _bottleCountNewForm ?? 0,
          "DEPOSIT_PRICE":
              (double.tryParse(bottlePriceController.text.trim()) ?? 0.0) *
                  (_bottleCountNewForm?.toDouble() ?? 0.0),
          "FACILITY":
              int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0,
          "FACILITY_PRICE":
              double.tryParse(fiveGallonFacilityController.text.trim()) ?? 0.0,
          "TOTAL_COUNT": (_bottleCountNewForm?.toDouble() ?? 0.0) +
              (double.tryParse(fiveGallonDepositController.text.trim()) ??
                  0.0) +
              (double.tryParse(fiveGallonFacilityController.text.trim()) ??
                  0.0),
          "TOTAL_PRICE":
              (double.tryParse(bottlePriceController.text.trim()) ?? 0.0) *
                  (_bottleCountNewForm?.toDouble() ?? 0.0),
        };

        batch.set(
          db.collection("CUSTOMERS").doc(id),
          map,
          SetOptions(merge: true),
        );
        Future.delayed(Duration(milliseconds: 500), () async {
          if (context.mounted) {
            customerDataForNewStructireHome =
                (await fetchCustomerDetailsNewStructure(
                        map["CUSTOMER_PHONE"] ?? '', context)) ??
                    [];
            var newCustomer = customerDataForNewStructireHome
                .where((customer) => customer['CALL_TYPE'] == 'NEW_CONNECTION')
                .toList();
            customerDataForNewStructireHome = newCustomer.isNotEmpty
                ? newCustomer
                : customerDataForNewStructireHome;
            if (fromWhere == "New Connection" &&
                connectionAddedBy != null &&
                connectionAddedBy.isNotEmpty) {
              fetchCustomerAfterAddNewCustomer(connectionAddedBy, context);
            }
            notifyListeners();
          }
        });
      }
      print("mapppp");
      // Ensure CUSTOMER_CODE and SEARCHABLE_FIELD are complete before batch save
      if ((map["CUSTOMER_CODE"] ?? '').toString().isEmpty) {
        map["CUSTOMER_CODE"] = (selectedIndex == 1 &&
                connectionAddedBy != null &&
                connectionAddedBy.isNotEmpty)
            ? connectionAddedBy
            : id;
      }
      map["SEARCHABLE_FIELD"] = generateTrigrams(
        map["CUSTOMER_NAME_LOWERCASE"] as String?,
        map["CUSTOMER_PHONE"] as String?,
        map['CUSTOMER_CODE'] as String?,
        map['ORDER_NUMBER'] as String?,
        map["BUILDING_NAME_LOWERCASE"] as String?,
        map["MAIN_ROAD_LOWERCASE"] as String?,
        whatsappNumbers.isNotEmpty ? whatsappNumbers[0] : null,
        map["STREET_NAME_LOWERCASE"] as String?,
        map["REGION"] as String?,
        map["LOCATION"] as String?,
        map["EMAIL_ID_LOWERCASE"] as String?,
        map["CUSTOMER_ID"] as String?,
      );

      Customer cust = Customer.fromMap(map);

      log("Enquiry Id: $id");
      if (fromWhere != "New Connection") {
        if (selectedIndex == 0) {
          batch.set(
            db.collection("ENQUIRIES").doc(id),
            map,
            SetOptions(merge: true),
          );
          batch.set(
            db.collection("NEW_CUSTOMER").doc(id),
            map,
            SetOptions(merge: true),
          );
          batch.set(
            db.collection("FOC_REQUESTS").doc(id),
            map,
            SetOptions(merge: true),
          );
        } else {
          batch.set(
            db.collection("EXISTING_CUSTOMER").doc(id),
            map,
            SetOptions(merge: true),
          );
          batch.set(
            db.collection("ENQUIRIES").doc(id),
            map,
            SetOptions(merge: true),
          );
        }
        print(selectedIndex);
        print("designationID: $designationID");
        print("selectedJobRoll.jobRollID: ${selectedJobRoll.jobRollID}");
        if (selectedIndex == 0) {
          if (designationID == selectedJobRoll.jobRollID) {
            print("designationID: $designationID");
            print("selectedJobRoll.jobRollID: ${selectedJobRoll.jobRollID}");
            print("Added to CUSTOMER_CARE_PENDING_TASKS");
            batch.set(
              db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id),
              map,
              SetOptions(merge: true),
            );
          } else {
            print("Added to CUSTOMER_CARE_LOGS.............");
            print("Added to CUSTOMER_CARE_LOGS");
            if (connectionAddedBy != null && connectionAddedBy.isNotEmpty) {
              map["CUSTOMER_ID"] = connectionAddedBy;
            }
            map["ROUTE"] = _selectedRoutes ?? "";

            map["CALL_TYPE_STATUS"] = "PENDING";
            map["DOC_ID"] = id;
            map["id"] = id;
            batch.set(
              db.collection("CUSTOMER_CARE_LOGS").doc(id),
              map,
              SetOptions(merge: true),
            );

            batch.set(
              db.collection("CUSTOMER_LOGS").doc(id),
              map,
              SetOptions(merge: true),
            );
          }
        } else {
          if (fromWhere == "New Connection" &&
              connectionAddedBy != null &&
              connectionAddedBy.isNotEmpty) {
            map["CUSTOMER_ID"] = connectionAddedBy;
          }
          map["ROUTE"] = _selectedRoutes ?? "";
          if (designationID == selectedJobRoll.jobRollID) {
            batch.set(
              db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id),
              map,
              SetOptions(merge: true),
            );
          } else {
            batch.set(
              db.collection("CUSTOMER_CARE_LOGS").doc(id),
              map,
              SetOptions(merge: true),
            );
          }
        }
      }
      print(currentSupplierController.text);
      print("currentSupplierController.text");
      batch.set(
        db.collection("CUSTOMER_LOGS").doc(id),
        map,
        SetOptions(merge: true),
      );

      // 🔔 Send push notification for New Connection / New Customer (only if scheduled for today)
      if (isDateScheduledForToday(selectedDeliveryDate)) {
        try {
          String notificationEndpoint =
              "$backendUrl/api/notifications/send-phone-order";

          List<String> targetStaffIds = [];
          if (selectedJobRoll.jobRollName == 'Sales Manager') {
            targetStaffIds = selectedAgents.map((a) => a.agentID).toList();
          } else if (selectedJobRoll.jobRollName == 'Sales Executive') {
            targetStaffIds = selectedExecutive.map((a) => a.agentID).toList();
          }

          final String resolvedRouteNo = (selectedPhoneOrderRouteId != null &&
                  selectedPhoneOrderRouteId!.isNotEmpty)
              ? selectedPhoneOrderRouteId!
              : (_selectedRoutes ??
                  (map["ROUTE_NUMBER"]?.toString() ??
                      map["ROUTE"]?.toString() ??
                      ''));

          final String resolvedRouteId = (map["ROUTE_ID"]?.toString() ??
              map["ROUTE_NUMBER"]?.toString() ??
              resolvedRouteNo);

          final bool isExistingCust = fromWhere == "Existing Customer" ||
              fromWhere == "Existing Connection" ||
              selectedIndex == 1;

          final bool isNewConn = fromWhere == "New Connection" ||
              fromWhere == "NEW_CONNECTION" ||
              (fromWhere != null && fromWhere.toString().toLowerCase().contains("connection") && !isExistingCust);

          final String notifTitle = isExistingCust
              ? "Existing Customer Request"
              : (isNewConn ? "New Connection Request" : "New Customer Request");

          final String callTypeVal = isExistingCust
              ? "EXISTING_CUSTOMER"
              : (isNewConn ? "NEW_CONNECTION" : "NEW_CUSTOMER");

          final String mainIssueVal = isExistingCust
              ? "Existing Customer"
              : (isNewConn ? "New Connection" : "New Customer");

          final payload = {
            "customerId": id,
            "customerName": map["CUSTOMER_NAME"] ?? '',
            "routeNo": resolvedRouteNo,
            "routeId": resolvedRouteId,
            "targetRole": selectedJobRoll.jobRollName == 'Sales Executive'
                ? 'Sales Executive'
                : (selectedJobRoll.jobRollName == 'Sales Manager'
                    ? 'Sales Manager'
                    : 'Driver/Salesman'),
            "selectedStaffIds": targetStaffIds,
            "assignedByName": userName ?? "Customer Care",
            "notificationTitle": notifTitle,
            "notificationType": "TICKET",
            "callType": callTypeVal,
            "mainIssue": mainIssueVal,
          };

          debugPrint(
              "🚀 [addNewCustomerForCC] Posting notification to backend: $notificationEndpoint");
          debugPrint("📦 [addNewCustomerForCC] Payload: ${jsonEncode(payload)}");

          http
              .post(
            Uri.parse(notificationEndpoint),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode(payload),
          )
              .then((response) {
            debugPrint(
                "✅ [addNewCustomerForCC] Backend Response Status: ${response.statusCode}, Body: ${response.body}");
          }).catchError((e) {
            debugPrint(
                "⚠️ [addNewCustomerForCC] Error triggering notification: $e");
          });
        } catch (e) {
          debugPrint("⚠️ [addNewCustomerForCC] Notification block error: $e");
        }
      }

      // Pop the dialog(s) immediately so the UI feels instant
      if (context.mounted) {
        showGreenSnackbar(context, "Successfully added customer.");
        if (fromWhere == "New Connection") {
          back(context);
          back(context);
        } else {
          back(context);
        }
      }

      // 🔥 Fire-and-forget: commit + dependent refresh run in background.
      // UI has already navigated away by this point — do not touch context
      // inside this chain.
      unawaited(
        batch.commit().then((_) {
          debugPrint("Added customer with ID: $id");
          unawaited(deleteAddCustomerDraft(
            page: fromWhere == "New Connection"
                ? 'NEW_CONNECTION'
                : (selectedIndex == 1 ? 'EXISTING_CUSTOMER' : 'NEW_CUSTOMER'),
            cusId: fromWhere == "New Connection" ? connectionAddedBy : null,
          ));
          if (connectionAddedBy != null && connectionAddedBy.isNotEmpty) {
            pro.fetchLastThreeActivityLogs(connectionAddedBy);
          }
        }).catchError((e, st) {
          debugPrint("Failed to save customer $id in background: $e");
          // TODO: Crashlytics / retry queue — the user already saw
          // "Successfully added customer" and left the screen, so this
          // failure needs a durable record, not just a console log.
        }),
      );

      // Not dependent on the write succeeding — safe to run immediately,
      // consistent with the UI already having moved on.
      _resetFormValues();
      clearCustomerMessage();
      mobPro.clearAll();
      notifyListeners();
    } catch (e) {
      // Still catches everything BEFORE batch.commit() is dispatched:
      // missing connectionAddedBy, customerDoc fetch failure,
      // SharedPreferences errors, field-building exceptions, etc.
      print("Failed to add the customer: $e");
      if (context.mounted) {
        showGreenSnackbar(context, "Failed to add customer: $e");
      }
    } finally {
      addNewCustomerForCCloader = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> addExistingCustomerForAdmin(
      BuildContext context,
      String? connectionAddedBy,
      String fromWhere,
      List<ExistingProductModel> existingAccessoriesList) async {
    print("Starting addNewCustomerForCC $connectionAddedBy");
    print(
        "customerMobileNumbers.isNotEmpty?customerMobileNumbers[0]:mobileNumberController.text.trim();");
    print(customerMobileNumbers);
    print('..........................');
    print("${mobileNumberController.text}");
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
    final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
    try {
      addNewCustomerForCCloader = true;
      notifyListeners();

      String id = "CCE" + DateTime.now().millisecondsSinceEpoch.toString();
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userName = prefs.getString('user_name');
      String? type = prefs.getString('Designation');
      String? designationID = prefs.getString('Designation_id');
      String formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
      String buildingNumber = buildingNumberController.text.trim();

      Map<String, dynamic> map = {};

      // Safely get selected job role
      final selectedJobRoll = jobRollsList.isNotEmpty
          ? jobRollsList.firstWhere(
              (role) => role.isJobRollSelected,
              orElse: () => JobRolls(
                  isJobRollSelected: false,
                  jobRollID: '',
                  jobRollName: 'No Role'),
            )
          : JobRolls(
              isJobRollSelected: false, jobRollID: '', jobRollName: 'No Role');

      print("askmndkjansdkndjkwjndsnass");

      print(selectedExecutive.map((e) => e.agentID));
      print("selectedExecutive.map((e) => e.agentID)");
      // 'ASSIGNED_STAFF_ID': selectedAgents.map((a) => a.agentID).toList(),

      map["CUSTOMER_ID"] = id;
      map["SELECTED_CHANNEL"] = selectedActionLabel;

      map["SECTION"] = sectionNo ?? "";
      map["CREATED_AT"] = FieldValue.serverTimestamp();
      map["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
      map["DATE"] = formattedDate;
      map["CUSTOMER_STATUS"] = "PENDING";
      map["CUSTOMER_MESSAGE"] = customerMsgController.text.trim().isNotEmpty
          ? customerMsgController.text.trim()
          : messageController.text.trim();
      map["CUSTOMER_NAME"] = customerNameController.text.trim();
      map["CUSTOMER_NAME_LOWERCASE"] =
          customerNameController.text.trim().toLowerCase();
      // String mainNumber = mobileNumberController.text.trim();
      String mainNumber = customerMobileNumbers.isNotEmpty
          ? customerMobileNumbers[0]
          : mobileNumberController.text.trim();
      print("main number......... $mainNumber");
      map["CUSTOMER_PHONE"] =
          customerMobileNumbers.isNotEmpty ? customerMobileNumbers[0] : "";
      map["CUSTOMER_PHONE_NUMBERS"] = customerMobileNumbers;
      map["IS_LANDLINE"] = isLandline;
      if (isLandline) {
        map["LANDLINE"] = map["CUSTOMER_PHONE"];
      } else {
        map["LANDLINE"] = "";
      }
      map["CUSTOMER_WHATSAP"] =
          whatsappNumbers.isNotEmpty ? whatsappNumbers[0] : mainNumber;
      map["CUSTOMER_WHATSAPP_NUMBERS"] = whatsappNumbers;
      map["EMAIL_ID"] = emailController.text.trim();
      map["EMAIL_ID_LOWERCASE"] = emailController.text.trim().toLowerCase();
      map["REMARKS"] = remarkController.text.trim();
      // map["ADDED_BY_NAME"] = userName ?? "Unknown";
      // map["ADDED_ADMIN_TYPE"] = "Customer Care";
      final String bookingAgent = (userName != null && userName.trim().isNotEmpty)
          ? userName.trim()
          : (prefs.getString('hotelName') ?? prefs.getString('STAFF_NAME') ?? "Unknown");
      final String bookingAgentId = prefs.getString('id') ?? prefs.getString('hotelID') ?? "";
      map["BOOKING_AGENT"] = bookingAgent;
      map["BOOKING_AGENT_ID"] = bookingAgentId;
      map["REGION"] = regionName ?? "";
      map["REGION_ID"] = regionId ?? "";
      map["ROUTE_ID"] = routeID ?? "";
      map["ROUTE_NUMBER"] = _selectedRoutes ?? "";
      map["LOCATION"] =
          (_selectedLocations != null && _selectedLocations!.isNotEmpty)
              ? _selectedLocations!
              : locationController.text.trim();
      map["LOCATION_LOWERCASE"] = map["LOCATION"].toString().toLowerCase();
      map["STREET_NAME"] = streetNameController.text.trim();
      map["STREET_NAME_LOWERCASE"] =
          streetNameController.text.trim().toLowerCase();
      map["MAIN_ROAD"] = mainRoadController.text.trim();
      map["MAIN_ROAD_LOWERCASE"] = mainRoadController.text.trim().toLowerCase();
      map["LAND_MARK"] = landMarkController.text.trim();
      map["LAND_MARK_LOWERCASE"] = landMarkController.text.trim().toLowerCase();
      map["BUILDING_NAME"] =
          (_selectedBuildingName != null && _selectedBuildingName!.isNotEmpty)
              ? _selectedBuildingName!
              : buildingNameController.text.trim();
      map["BUILDING_NAME_LOWERCASE"] =
          map["BUILDING_NAME"].toString().toLowerCase();
      map["BUILDING_NUMBER"] = buildingNumber.isEmpty ? "0" : buildingNumber;
      map["BUILDING_ID"] = buildingId ?? "";
      map["FLOOR"] = floorController.text.trim();
      map["ROOM_NUMBER"] = roomController.text.trim();
      map["DND_STATUS"] = isDoNotDisturb ?? false;
      map["URGENT_ORDER"] = isUrgent ?? false;
      map["PAYMENT_METHOD"] = selectedPaymentMethod ?? "";
      map["ASSIGNED_TO"] = selectedJobRoll.jobRollName;
      // map["ASSIGNED_STAFF_ID"] =selectedAgents.map((a) => a.agentID ?? "").toList();

      // map["ASSIGNED_STAFF_ID"] =selectedExecutive.map((a) => a.agentID ?? "").toList();
      map["ASSIGNED_STAFF_ID"] = selectedAgents.isNotEmpty
          ? selectedAgents.map((a) => a.agentID).toList()
          : selectedExecutive.map((a) => a.agentID).toList();
      map["ASSIGNED_STAFF_NAME"] = selectedAgents.isNotEmpty
          ? selectedAgents.map((a) => a.agentName).toList()
          : selectedExecutive.map((a) => a.agentName).toList();

      map["DELIVARY_DATE"] = DateFormat('dd-MM-yyyy')
          .format(selectedDeliveryDate ?? DateTime.now());
      map["DELIVERY_DAYS"] = selectedDeliveryDays;

      if ((enquiryBuildingLocationLatitude == null || enquiryBuildingLocationLatitude!.isEmpty) &&
          customerBuildingLocation.text.isNotEmpty) {
        final parsed = parseLatLngFromUrlOrText(customerBuildingLocation.text);
        if (parsed != null) {
          enquiryBuildingLocationLatitude = parsed.latitude.toString();
          enquiryBuildingLocationLongitude = parsed.longitude.toString();
        }
      }
      map["LATITUDE"] = enquiryBuildingLocationLatitude ?? "";
      map["LONGITUDE"] = enquiryBuildingLocationLongitude ?? "";
      map["BUILDING_LOCATION"] = customerBuildingLocation.text.trim();
      map["BUILDING_LOCATION_LOWERCASE"] =
          customerBuildingLocation.text.trim().toLowerCase();
      String customerCategory = selectedCustomerType ?? "Unknown";
      map["CUSTOMER_CATEGORY"] = customerCategory;
      map["CUSTOMER_CATEGORY_LOWERCASE"] = customerCategory.toLowerCase();
      map["CALLED_STATUS"] = "Pending";
      map["CALL_TYPE_STATUS"] = "PENDING";
      map["DOC_ID"] = id;
      map["id"] = id;

      print("convertttt");
      // Convert selected products to Firestore-compatible map
      Map<String, Map<String, dynamic>> convertProductsToMap(
          List<SelectedProduct> products) {
        return {
          for (var product in products)
            product.productID ?? 'unknown': {
              'NAME': product.productName ?? '',
              'PRICE': product.productPrice ?? 0.0,
              'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
              'CATEGORY': product.productCategory ?? '',
              'QUANTITY': product.quantity ?? 0,
            }
        };
      }

      map['ORDERED_PRODUCTS'] = convertProductsToMap(selectedProductsForCC);

      // Determine CUSTOMER_CODE for Existing Customer, New Customer, or New Connection
      String adminCustomerCode = "";
      if (fromWhere == "New Connection") {
        // Will be updated from fetched document below
      } else if (selectedIndex == 1) {
        if (_selectedIndexNewStructureForSelectionTab >= 0 &&
            _selectedIndexNewStructureForSelectionTab <
                customerDataForNewStructireHome.length) {
          final selectedCus =
              customerDataForNewStructireHome[_selectedIndexNewStructureForSelectionTab];
          final currentPhone = (map["CUSTOMER_PHONE"] ?? '').toString().trim();
          final selPhone = (selectedCus['CUSTOMER_PHONE'] ?? '').toString().trim();
          final selPhones = (selectedCus['CUSTOMER_PHONE_NUMBERS'] is List)
              ? (selectedCus['CUSTOMER_PHONE_NUMBERS'] as List)
                  .map((e) => e.toString().trim())
                  .toList()
              : <String>[];
          final selId = (selectedCus['CUSTOMER_ID'] ?? selectedCus['id'] ?? '')
              .toString()
              .trim();

          final bool isMatch = (connectionAddedBy != null &&
                  connectionAddedBy.isNotEmpty &&
                  connectionAddedBy == selId) ||
              (currentPhone.isNotEmpty &&
                  (selPhone == currentPhone || selPhones.contains(currentPhone)));

          if (isMatch) {
            adminCustomerCode = (selectedCus['CUSTOMER_CODE'] ??
                    selectedCus['CUSTOMER_CODE_LEGACY'] ??
                    selectedCus['CUSTOMER_NUMBER'] ??
                    '')
                .toString();
          }
        }
        if (adminCustomerCode.isEmpty &&
            connectionAddedBy != null &&
            connectionAddedBy.isNotEmpty) {
          final match = customerDataForNewStructireHome.firstWhere(
            (c) => (c['CUSTOMER_ID'] ?? c['id'] ?? '') == connectionAddedBy,
            orElse: () => <String, dynamic>{},
          );
          if (match.isNotEmpty) {
            adminCustomerCode = (match['CUSTOMER_CODE'] ??
                    match['CUSTOMER_CODE_LEGACY'] ??
                    match['CUSTOMER_NUMBER'] ??
                    '')
                .toString();
          }
        }
        if (adminCustomerCode.isEmpty &&
            connectionAddedBy != null &&
            connectionAddedBy.isNotEmpty) {
          try {
            DocumentSnapshot doc =
                await db.collection("CUSTOMERS").doc(connectionAddedBy).get();
            if (doc.exists && doc.data() != null) {
              final data = doc.data() as Map<String, dynamic>;
              adminCustomerCode = (data['CUSTOMER_CODE'] ??
                      data['CUSTOMER_CODE_LEGACY'] ??
                      data['CUSTOMER_NUMBER'] ??
                      '')
                  .toString();
            }
          } catch (e) {
            print("Error fetching existing customer code: $e");
          }
        }
        if (adminCustomerCode.isEmpty &&
            connectionAddedBy != null &&
            connectionAddedBy.isNotEmpty) {
          adminCustomerCode = connectionAddedBy;
        }
      } else {
        adminCustomerCode = id;
      }

      if (adminCustomerCode.isEmpty) {
        adminCustomerCode = id;
      }

      map["CUSTOMER_CODE"] = adminCustomerCode;

      // Generate searchable fields
      List<String> searchableFields = [
        map["CUSTOMER_NAME_LOWERCASE"] ?? '',
        map["CUSTOMER_PHONE"] ?? '',
        map["EMAIL_ID_LOWERCASE"] ?? '',
        map["STREET_NAME_LOWERCASE"] ?? '',
        map["MAIN_ROAD_LOWERCASE"] ?? '',
        map["LAND_MARK_LOWERCASE"] ?? '',
        map["BUILDING_NAME_LOWERCASE"] ?? '',
        map["BUILDING_LOCATION_LOWERCASE"] ?? '',
        map["FLOOR"] ?? '',
        map["ROOM_NUMBER"] ?? '',
        map["LOCATION_LOWERCASE"] ?? '',
        map["CUSTOMER_CATEGORY_LOWERCASE"] ?? '',
        id,
      ];
      map["SEARCHABLE_FIELD"] = generateTrigrams(
        map["CUSTOMER_NAME_LOWERCASE"] as String?,
        map["CUSTOMER_PHONE"] as String?,
        map["CUSTOMER_CODE"] as String?,
        id as String?,
        map["BUILDING_NAME_LOWERCASE"] as String?,
        map["MAIN_ROAD_LOWERCASE"] as String?,
        whatsappNumbers?.isNotEmpty == true ? whatsappNumbers![0] : null,
        map["STREET_NAME_LOWERCASE"] as String?,
        map["REGION"] as String?,
        map["LOCATION"] as String?,
        map["EMAIL_ID_LOWERCASE"] as String?,
        map["CUSTOMER_ID"] as String?,
      );
      print("products");
      Map<String, Map<String, dynamic>> productsMap = {};
      if (fromWhere == "New Connection") {
        if (connectionAddedBy == null || connectionAddedBy.isEmpty) {
          throw Exception("connectionAddedBy is null or empty");
        }
        print('customers');
        DocumentSnapshot customerDoc =
            await db.collection("CUSTOMERS").doc(connectionAddedBy).get();
        if (!customerDoc.exists || customerDoc.data() == null) {
          throw Exception(
              "Customer document for $connectionAddedBy does not exist");
        }

        Map<String, dynamic> customerData =
            customerDoc.data() as Map<String, dynamic>;
        map["CALL_TYPE"] = "NEW_CONNECTION";

        map["NEW_CONNECTION_ADDED_TO"] = id;
        map["NEW_CONNECTION_ADDED_BY"] = connectionAddedBy;
        map["ADDED_BY_REGION"] = customerData["REGION"] ?? "";
        map["ADDED_BY_ROUTE_NUMBER"] = customerData["ROUTE_NUMBER"] ?? "";
        map["ADDED_BY_CUSTOMER_CATEGORY"] =
            customerData["CUSTOMER_CATEGORY"] ?? "";
        map["ADDED_BY_CUSTOMER_NAME"] = customerData["CUSTOMER_NAME"] ?? "";
        map["ADDED_BY_BUILDING_NAME"] = customerData["BUILDING_NAME"] ?? "";
        map['CALL_TYPE_STATUS'] = 'PENDING';
        map['DOC_ID'] = id;
        map['ENQUIRY_STATUS'] = 'SAVED';
        map['ENQUIRY_DATE'] = DateTime.now();
        map['ENQUIRY_ID'] = id;

        WriteBatch batch = db.batch();
        batch.set(
          db.collection("CUSTOMERS").doc(connectionAddedBy),
          {
            "CONNECTION_IDS": FieldValue.arrayUnion([id])
          },
          SetOptions(merge: true),
        );
        batch.set(
          db.collection("ENQUIRIES").doc(id),
          {
            ...map,
            "CONNECTION_IDS": FieldValue.arrayUnion([connectionAddedBy])
          },
          SetOptions(merge: true),
        );
        await batch.commit();

        print("here111a");
        print(designationID);
        print(selectedJobRoll.jobRollID);
        if (designationID == selectedJobRoll.jobRollID) {
          print("Added to CUSTOMER_CARE_PENDING_TASKS");
          print(id);
          await db
              .collection("CUSTOMER_CARE_PENDING_TASKS")
              .doc(id)
              .set(map, SetOptions(merge: true));
        } else {
          print("Added to CUSTOMER_CARE_LOGS");
          await db
              .collection("CUSTOMER_CARE_LOGS")
              .doc(id)
              .set(map, SetOptions(merge: true));
        }
      }

      if (selectedIndex == 0) {
        map["CALL_TYPE"] = "NEW CUSTOMER";
        map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim();
        map["CURRENT_WEEKLY_CONSUMPTION"] =
            currentWeeklyConsumptionAmountController.text.trim();
        map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text.trim();
        map["CURRENT_PRICE"] = previousAmountController.text.trim();
        map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim();
        map["BOTTLE_PRIZE"] = bottlePriceController.text.trim();
        map["NUMBER_OF_DISPENSER"] = noOfDispenserController.text.trim();

        for (var product in selectedProductsForCC) {
          productsMap[product.productName ?? 'unknown'] = {
            'PRODUCT_ID': product.productID ?? '',
            'NAME': product.productName ?? '',
            'PRICE': product.productPrice ?? 0.0,
            'QUANTITY': product.quantity ?? 1,
            'PLAN': product.productPlan ?? '',
            'CATEGORY': product.productCategory ?? '',
          };
        }
        map["PRODUCTS"] = productsMap;
        map["PRODUCT_NAMES"] = selectedProductsForCC
            .map((p) => p.productName ?? '')
            .where((name) => name.isNotEmpty)
            .toSet()
            .toList();

        if (selectedCustomerType == "Watchman") {
          map["REQUEST_DATE"] = DateTime.now();
          map["REQUEST_DATE_MILLI"] = DateTime.now().millisecondsSinceEpoch;
          map["NUMBER_OF_BOTTLES"] =
              int.tryParse(customerfocController.text.trim()) ?? 0;
        }
      } else if (selectedIndex == 1) {
        DateTime now = DateTime.now();
        String formattedTime = DateFormat('h:mm a').format(now);
        map["CALL_TYPE"] = "EXISTING CUSTOMER";
        map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text.trim();
        map["CURRENT_PRICE"] = previousAmountController.text.trim();
        map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim();
        map["CUSTOMER_PRICE"] =
            int.tryParse(bottlePriceController.text.trim()) ?? 0;
        map["CUSTOMER_STATUS"] = "ACTIVE";
        map["TIME"] = formattedTime;

        final Map<String, Map<String, dynamic>> accessoryProductsMap = {};
        for (var product in existingAccessoriesList) {
          final saleText = product.productSaleQuantity.text.trim();
          final facilityText = product.productFacilityQuantity.text.trim();

          if (saleText.isNotEmpty) {
            accessoryProductsMap['${product.productName}_Sale'] = {
              'PRODUCT_ID': product.productId ?? '',
              'NAME': product.productName ?? '',
              'PRICE': product.price ?? 0.0,
              'QUANTITY': int.tryParse(saleText) ?? 0,
              'PLAN': 'Sale',
              'CATEGORY': product.productCategory ?? '',
            };
          }

          if (facilityText.isNotEmpty) {
            accessoryProductsMap['${product.productName}_Facility'] = {
              'PRODUCT_ID': product.productId ?? '',
              'NAME': product.productName ?? '',
              'PRICE': product.price ?? 0.0,
              'QUANTITY': int.tryParse(facilityText) ?? 0,
              'PLAN': 'Facility',
              'CATEGORY': product.productCategory ?? '',
            };
          }
          productsMap.addAll(accessoryProductsMap);
        }

        final Map<String, dynamic> couponsMap = {};

        for (var selection in couponSelections) {
          final countText = selection.countController.text.trim();
          if (countText.isNotEmpty) {
            couponsMap[selection.coupon.documentId] = {
              'COUPON_ID': selection.coupon.couponId,
              'NAME': selection.coupon.name,
              'PRICE': selection.coupon.couponPrice,
              'OFFER_PRICE': selection.coupon.couponOfferPrice,
              'QUANTITY': int.tryParse(countText) ?? 0,
              'REGION': selection.coupon.region,
            };
          }
        }

        map["COUPONS"] = couponsMap;
        map["PRODUCTS"] = productsMap;
        List<String> productNamesList = [];
        productNamesList.addAll(
          selectedProductsForCC
              .map((p) => p.productName ?? '')
              .where((name) => name.isNotEmpty),
        );
        productNamesList.addAll(
          existingAccessoriesList
              .where((p) =>
                  p.productSaleQuantity.text.trim().isNotEmpty ||
                  p.productFacilityQuantity.text.trim().isNotEmpty)
              .map((p) => p.productName ?? '')
              .where((name) => name.isNotEmpty),
        );
        map["PRODUCT_NAMES"] = productNamesList.toSet().toList();

        map["DND_STATUS"] = "YES";
        map["DSR_BOTTLES"] = (_bottleCountNewForm ?? 0) +
            (int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0);
        double totalFiveGallonPrice =
            (_bottleCountNewForm ?? 0) * (fiveGallonBottlePrice ?? 0.0) +
                (int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0) *
                    (waterPrice ?? 0.0);
        map["FIVE_GALLON_BOTTLE"] = {
          "DEPOSIT": _bottleCountNewForm ?? 0,
          "FACILITY":
              int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0,
          "TOTAL_PRICE": totalFiveGallonPrice,
          "TOTAL_COUNT":
              (int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0) +
                  (_bottleCountNewForm ?? 0),
          "DEPOSIT_PRICE": fiveGallonBottlePrice ?? 0.0,
          "FACILITY_PRICE": waterPrice ?? 0.0,
        };
      } else if (selectedIndex == -1) {
        print("selectedIndexis -1................");
        DateTime now = DateTime.now();
        String formattedTime = DateFormat('h:mm a').format(now);
        map["CALL_TYPE"] = "NEW_CONNECTION";
        map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text.trim();
        map["CURRENT_PRICE"] = previousAmountController.text.trim();
        map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim();
        map["CUSTOMER_PRICE"] =
            int.tryParse(bottlePriceController.text.trim()) ?? 0;
        map["CUSTOMER_STATUS"] = "PENDING";
        map["TIME"] = formattedTime;

        Map<String, Map<String, dynamic>> saleProductsMap = {};
        Map<String, Map<String, dynamic>> facilityProductsMap = {};
        String plan = '';

        if (miniDispenserSaleController.text.trim().isNotEmpty) {
          final qty =
              int.tryParse(miniDispenserSaleController.text.trim()) ?? 0;
          saleProductsMap['Mini Water Dispenser'] = {
            'NAME': 'Mini Water Dispenser',
            'PRICE': 0.0,
            'TOTAL_PRICE': 0.0,
            'PLAN': 'Sale',
            'CATEGORY': 'Accessories',
            'QUANTITY': qty,
          };
          plan = 'Sale';
        }
        print("minidispensor");
        if (miniDispenserFacilityController.text.trim().isNotEmpty) {
          final qty =
              int.tryParse(miniDispenserFacilityController.text.trim()) ?? 0;
          facilityProductsMap['Mini Water Dispenser'] = {
            'NAME': 'Mini Water Dispenser',
            'PRICE': 0.0,
            'TOTAL_PRICE': 0.0,
            'PLAN': 'Facility',
            'CATEGORY': 'Accessories',
            'QUANTITY': qty,
          };
          plan = 'Facility';
        }

        map["PRODUCTS"] = selectedIndex == 0
            ? productsMap
            : selectedIndex == 1 && plan == "Sale"
                ? saleProductsMap
                : facilityProductsMap;

        map["FIVE_GALLON_BOTTLE"] = {
          "DEPOSIT": _bottleCountNewForm ?? 0,
          "DEPOSIT_PRICE":
              (double.tryParse(bottlePriceController.text.trim()) ?? 0.0) *
                  (_bottleCountNewForm?.toDouble() ?? 0.0),
          "FACILITY":
              int.tryParse(fiveGallonFacilityController.text.trim()) ?? 0,
          "FACILITY_PRICE":
              double.tryParse(fiveGallonFacilityController.text.trim()) ?? 0.0,
          "TOTAL_COUNT": (_bottleCountNewForm?.toDouble() ?? 0.0) +
              (double.tryParse(fiveGallonDepositController.text.trim()) ??
                  0.0) +
              (double.tryParse(fiveGallonFacilityController.text.trim()) ??
                  0.0),
          "TOTAL_PRICE":
              (double.tryParse(bottlePriceController.text.trim()) ?? 0.0) *
                  (_bottleCountNewForm?.toDouble() ?? 0.0),
        };

        // Handle image upload for NEW_CONNECTION in addExistingCustomerForAdmin
        if (compressedImage != null) {
          map['image'] = Blob(compressedImage!);
          print(
              'New connection image added to database (addExistingCustomerForAdmin)');
        }

        print("addd");
        await db
            .collection("CUSTOMERS")
            .doc(id)
            .set(map, SetOptions(merge: true));
        Future.delayed(Duration(milliseconds: 500), () async {
          if (context.mounted) {
            customerDataForNewStructireHome =
                (await fetchCustomerDetailsNewStructure(
                        map["CUSTOMER_PHONE"] ?? '', context)) ??
                    [];
            var newCustomer = customerDataForNewStructireHome
                .where((customer) => customer['CALL_TYPE'] == 'NEW_CONNECTION')
                .toList();
            customerDataForNewStructireHome = newCustomer.isNotEmpty
                ? newCustomer
                : customerDataForNewStructireHome;
            notifyListeners();
          }
        });
      }
      print("mapppp");
      Customer cust = Customer.fromMap(map);
      // if (context.mounted) {
      //   await showAutoCloseAlert(context, cust);
      // }

      if (selectedIndex == 0) {
        await db
            .collection("ENQUIRIES")
            .doc(id)
            .set(map, SetOptions(merge: true));
        await db
            .collection("FOC_REQUESTS")
            .doc(id)
            .set(map, SetOptions(merge: true));
      } else {
        await db
            .collection("CUSTOMERS")
            .doc(id)
            .set(map, SetOptions(merge: true));
        await db
            .collection("ENQUIRIES")
            .doc(id)
            .set(map, SetOptions(merge: true));
      }
      print("jobroll");
      print("selectedIndexselectedIndex");
      print(selectedIndex);
      if (selectedIndex == 0) {
        if (designationID == selectedJobRoll.jobRollID) {
          print("Added to CUSTOMER_CARE_PENDING_TASKS");
          await db
              .collection("CUSTOMER_CARE_PENDING_TASKS")
              .doc(id)
              .set(map, SetOptions(merge: true));
        } else {
          print("Added to CUSTOMER_CARE_LOGS.............");
          print("Added to CUSTOMER_CARE_LOGS");
          // map["CUSTOMER_ID"] = connectionAddedBy;
          map["ROUTE"] = _selectedRoutes ?? "";

          map["CALL_TYPE_STATUS"] = "PENDING";
          map["DOC_ID"] = id;
          map["id"] = id;
          await db
              .collection("CUSTOMER_CARE_LOGS")
              .doc(id)
              .set(map, SetOptions(merge: true));

          db
              .collection("CUSTOMER_LOGS")
              .doc(id)
              .set(map, SetOptions(merge: true));
          pro.fetchLastThreeActivityLogs(connectionAddedBy!);
        }
      } else {
        map["CUSTOMER_ID"] = connectionAddedBy;
        map["ROUTE"] = _selectedRoutes ?? "";
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(id)
            .set(map, SetOptions(merge: true));
      }

      db.collection("CUSTOMER_LOGS").doc(id).set(map, SetOptions(merge: true));
      pro.fetchLastThreeActivityLogs(connectionAddedBy!);
      debugPrint("Added customer with ID: $id");
      showGreenSnackbar(context, "Successfully added customer.");
      _resetFormValues();
      clearCustomerMessage();
      mobPro.clearAll();
      back(context);
      notifyListeners();
    } catch (e) {
      print("Failed to add the customer: $e");
      showGreenSnackbar(context, "Failed to add customer: $e");
    } finally {
      addNewCustomerForCCloader = false;
      notifyListeners();
    }
  }

  bool issetSearchLoader = false;

  setSearchLoader() {
    issetSearchLoader = true;
    notifyListeners();
  }

  setSearchLoaderfalse() {
    issetSearchLoader = false;
    notifyListeners();
  }

  Future<void> showAutoCloseAlert(
      BuildContext context, Customer customer) async {
    // Show the dialog and wait for it to build
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        content: SizedBox(
            height: MediaQuery.of(context).size.height / 1.5,
            child: resultContainerWidget(customer: customer)),
      ),
    );

    // Wait for 30 seconds
    await Future.delayed(Duration(seconds: 3));

    // Then dismiss if still visible
    if (context.mounted && Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  StreamSubscription? _fiveGallonSubscription;

  Future<void> fetchFiveGallonBottlePrice(String region) async {
    await _fiveGallonSubscription
        ?.cancel(); // Cancel previous subscription if any
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchFiveGallonBottlePrice',
    );
    _fiveGallonSubscription = db
        .collection("FIVE_GALLON_BOTTLE")
        .doc(region)
        .snapshots()
        .listen((docSnapshot) {
      if (!docSnapshot.metadata.isFromCache) {
        session.trackRead(
          'FIVE_GALLON_BOTTLE',
          'snapshot',
          docSnapshot.exists ? 1 : 0,
        );
      }
      if (!docSnapshot.exists) {
        if (fiveGallonBottlePrice != 0.0 || waterPrice != 0.0) {
          fiveGallonBottlePrice = 0.0;
          waterPrice = 0.0;
          notifyListeners();
        }
        return;
      }
      Map<String, dynamic> map = docSnapshot.data() ?? {};
      final newBottlePrice = (map["BOTTLE_PRICE"] as num? ?? 0).toDouble();
      final newWaterPrice = (map["WATER_PRICE"] as num? ?? 0).toDouble();
      if (fiveGallonBottlePrice != newBottlePrice ||
          waterPrice != newWaterPrice) {
        fiveGallonBottlePrice = newBottlePrice;
        waterPrice = newWaterPrice;
        session.end();
        notifyListeners(); // ✅ only when needed
      }
    }, onError: (e) {
      session.end();
    });
  }

// Helper function to generate trigrams
//   List<String> _generateTrigrams(String text) {
//     text = text.toLowerCase().replaceAll(RegExp(r'\s+'), '');
//     List<String> trigrams = [];
//     for (int i = 0; i <= text.length - 3; i++) {
//       trigrams.add(text.substring(i, i + 3));
//     }
//     return trigrams;
//   }
  List<String> generateTrigrams(
      String? name,
      String? phone,
      String? custCode,
      String? orderId,
      String? buildingName,
      String? mainRoad,
      String? whatsappNumber,
      String? streetName,
      String? region,
      String? locationName,
      String? email,
      String? id) {
    List<String> keywords = [];

    // Helper function to add prefixes for a string
    void addPrefixes(String? input) {
      if (input == null || input.isEmpty) return;
      String lowerCaseInput = input.toLowerCase();
      for (int i = 1; i <= lowerCaseInput.length; i++) {
        keywords.add(lowerCaseInput.substring(0, i));
      }
    }

    // Add prefixes for each input
    addPrefixes(id);
    addPrefixes(name);
    addPrefixes(email);
    addPrefixes(buildingName);
    addPrefixes(mainRoad);
    addPrefixes(streetName);
    addPrefixes(region);
    addPrefixes(locationName);
    addPrefixes(phone);
    addPrefixes(whatsappNumber);
    addPrefixes(custCode);
    addPrefixes(orderId);

    print('Keywords: $keywords');
    print('keywords');
    return keywords;
  }

  // Add this new method to reset all form values
  void _resetFormValues() {
    // Reset text controllers
    customerMsgController.clear();
    customerNameController.clear();
    mobileNumberController.clear();
    whatsAppNumberController.clear();
    emailController.clear();
    remarkController.clear();
    streetNameController.clear();
    mainRoadController.clear();
    landMarkController.clear();
    buildingNumberController.clear();
    floorController.clear();
    roomController.clear();
    selectedDeliveryDays.clear();
    _selectedDeliveryDays.clear();
    customerDeliveryDayNameController.text = '';
    customerBuildingLocation.clear();
    buildingLocationController.clear();
    // Reset selection values
    _selectedRoutes = "";
    _selectedLocations = "";
    _selectedBuildingName = "";
    _buildingId = "";
    clearCustomerSearchData();
    // Reset checkboxes

    // _isDoNotDistrub = false;
    _isDoNotDisturb = 'no';
    _isUrgent = false;

    // Reset dropdown selections
    _selectedPaymentMethod = "Cash";
    _selectedCustomerType = "PERSONAL";
    _assignedTo = "";

    // Reset product-related fields
    if (selectedIndex == 0) {
      // New customer
      currentSupplierController.clear();
      enquiryCustomerCurrentSupplierIdCt.clear();
      currentWeeklyConsumptionAmountController.clear();
      weeklyConsumptionController.clear();
      previousAmountController.clear();
      currentSupplierNewController.clear();
      bottlePriceController.clear();
      noOfDispenserController.clear();
      selectedProductsForCC.clear();
      _bottleCountNewForm = 0;
    } else {
      // Existing customer
      weeklyConsumptionController.clear();
      previousAmountController.clear();
      currentSupplierNewController.clear();
      currentSupplierController.clear();
      enquiryCustomerCurrentSupplierIdCt.clear();
      bottlePriceController.clear();
      miniDispenserSaleController.clear();
      miniDispenserFacilityController.clear();
      hotCoolDispenserSaleController.clear();
      hotCoolDispenserFacilityController.clear();
      manualPumpSaleController.clear();
      manualPumpFacilityController.clear();
      bottleRackSaleController.clear();
      bottleRackFacilityController.clear();
      fiveGallonDepositController.clear();
      fiveGallonFacilityController.clear();
      _bottleCountNewForm = 0;
    }

    // Reset delivery date to current date or default date
    _selectedDeliveryDate = DateTime.now();

    selectedAgents.clear();
    selectedExecutive.clear();
    selectedAll = false;
    selectSalesExecutiveAll = false;
    selectedPhoneOrderRouteId = null;
    selectedPhoneOrderRegionId = '';
    selectedPhoneOrderRegionName = '';
    for (var r in jobRollsList) {
      r.isJobRollSelected = false;
    }

    // Update UI
    notifyListeners();
  }

  bool searchLoader = false;
  List<Customer> searchResults = []; // To store search results
  int loadMoreCount = 250; // To track how many times load more has been called
  int searchCurrentPage = 0; // Track current page for pagination
  int pageSize = 100; // Items per page (BigQuery scans same MB for 50 or 100, saving repeat scans)
  int maxBigQueryPages = 2; // Capped to 2 pages (200 records max) to prevent repeat scan charges
  bool hasMoreResults = false; // Track if there are more results to load
  int totalSearchCount = 0;
  int totalSearchPages = 0;
  bool navLoader = false;

  void navLoginLoading(bool value) {
    navLoader = value;
    notifyListeners();
  }

  setAdvanceSearchLoadMore(bool hasMore) {
    hasMoreResults = hasMore;
    notifyListeners();
  }

  void increaseLoadMoreCount() {
    if (hasMoreResults) {
      searchCurrentPage++;
      print(
          'DEBUG: Load more clicked - searchCurrentPage: $searchCurrentPage, hasMoreResults: $hasMoreResults');
      notifyListeners();
    } else {
      print('DEBUG: Load more clicked but hasMoreResults is false');
    }
  }

  void resetPagination() {
    searchCurrentPage = 0;
    hasMoreResults = false;
    searchResults.clear();
  }

  void startNewSearch() {
    resetPagination();
    print(
        'DEBUG: Starting new search - hasMoreResults: $hasMoreResults, searchCurrentPage: $searchCurrentPage');
    notifyListeners();
  }

  void clearSearchResults() {
    searchResults.clear();
    resetPagination();
    notifyListeners();
  }

  static final SearchClient enquiryClient = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
  );

  static final SearchClient customerClient = SearchClient(
    appId: 'KAB6856A75',
    apiKey: 'bb2ba37e0cdad2bfdfc672867a895a65',
  );

// Define this once and listen to it from your UI or call manually in the function

  // Initialize Algolia client

  /// Refactored searchCustomers method with improved modularity and performance
  ///
  /// This method performs complex multi-field search using Algolia with:
  /// - Modular field mapping and normalization
  /// - Structured logging instead of scattered prints
  /// - Optimized pagination logic
  /// - Cleaner fallback filtering
  // Future<List<Customer>> searchCustomers({
  //   String? nameQuery,
  //   String? emailQuery,
  //   String? placeQuery,
  //   String? phoneQuery,
  //   String? streetQuery,
  //   String? buildingQuery,
  //   String? whatsappQuery,
  //   String? emiratesQuery,
  //   String? routeQuery,
  //   String? floorQuery,
  //   String? roomQuery,
  //   String? landmarkQuery,
  //   String? serviceDayQuery,
  //   String? locationNameQuery,
  //   String? customerCategoryQuery,
  //   String? customerIdQuery,
  //   String? mainRoadQuery,
  //   String? buildingNoQuery,
  // }) async {
  //   // Build field queries map
  //   final fieldQueries = _buildFieldQueriesMap(
  //     nameQuery: nameQuery,
  //     emailQuery: emailQuery,
  //     placeQuery: placeQuery,
  //     phoneQuery: phoneQuery,
  //     streetQuery: streetQuery,
  //     buildingQuery: buildingQuery,
  //     whatsappQuery: whatsappQuery,
  //     emiratesQuery: emiratesQuery,
  //     routeQuery: routeQuery,
  //     floorQuery: floorQuery,
  //     roomQuery: roomQuery,
  //     landmarkQuery: landmarkQuery,
  //     serviceDayQuery: serviceDayQuery,
  //     locationNameQuery: locationNameQuery,
  //     customerCategoryQuery: customerCategoryQuery?.toLowerCase(),
  //     customerIdQuery: customerIdQuery,
  //     mainRoadQuery: mainRoadQuery,
  //     buildingNoQuery: buildingNoQuery,
  //   );
  //   // Filter out empty fields
  //   final nonEmptyFields = fieldQueries.entries
  //       .where((entry) => entry.value != null && entry.value!.isNotEmpty)
  //       .toList();

  //   if (nonEmptyFields.isEmpty) {
  //     _logSearch('No search criteria provided', 'INFO');
  //     return [];
  //   }

  //   try {
  //     searchLoader = true;
  //     notifyListeners();

  //     _logSearch('Starting search', 'INFO', {
  //       'fields': nonEmptyFields.map((f) => f.key).toList(),
  //       'page': searchCurrentPage,
  //       'pageSize': pageSize,
  //     });

  //     // Build search parameters
  //     final searchParams = _buildSearchParameters(nonEmptyFields);

  //     // Execute primary search with filters
  //     final response = await _executeAlgoliaSearch(searchParams);
  //     final hits = response.results.first['hits'] as List<dynamic>;

  //     // print(hits);
  //     // print("djnckjdnkjndsjkc");
  //     // final hasResults = hits.isNotEmpty;
  //     // print('✅ Search Result Found: $hasResults (${hits.length} hits)');
  //     //
  //     // if (!hasResults) {
  //     //   print('⚠️ No matching records found for query: $searchParams');
  //     // }
  //     //
  //     // print('ALGOLIA RAW RESPONSE: $response');
  //     _logSearch('Primary search completed', 'INFO', {
  //       'hitsCount': hits.length,
  //       'hasFilters': true,
  //     });

  //     List<Customer> results = [];
  //     bool usedFallback = false;
  //     List<dynamic> activeHits = hits;

  //     if (hits.isEmpty) {
  //       // Try fallback search without filters
  //       usedFallback = true;
  //       final fallbackResponse = await _executeFallbackSearch(searchParams);
  //       activeHits = fallbackResponse.results.first['hits'] as List<dynamic>;

  //       _logSearch('Fallback search completed', 'INFO', {
  //         'hitsCount': activeHits.length,
  //       });

  //       // Debug: Log all fallback hits to see actual field names and values
  //       if (activeHits.isNotEmpty) {
  //         _logSearch('All fallback hits', 'DEBUG', {
  //           'totalHits': activeHits.length,
  //           'hits': activeHits.map((hit) {
  //             final hitMap = hit as Map<String, dynamic>;
  //             return {
  //               'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
  //               'floorValue': hitMap['FLOOR'] ?? 'N/A',
  //               'roomValue': hitMap['ROOM_NUMBER'] ?? 'N/A',
  //               'allFloorVariations': {
  //                 'FLOOR': hitMap['FLOOR'] ?? 'N/A',
  //                 'floor': hitMap['floor'] ?? 'N/A',
  //               },
  //               'allRoomVariations': {
  //                 'ROOM_NUMBER': hitMap['ROOM_NUMBER'] ?? 'N/A',
  //                 'roomNumber': hitMap['roomNumber'] ?? 'N/A',
  //                 'room_number': hitMap['room_number'] ?? 'N/A',
  //               },
  //               'completeRecord': hitMap,
  //             };
  //           }).toList(),
  //         });
  //       }
  //     } else {
  //       _logSearch('Using direct results', 'INFO', {'count': hits.length});
  //       // Debug: Log first hit to see actual field names
  //       if (hits.isNotEmpty) {
  //         final firstHit = hits.first as Map<String, dynamic>;
  //         _logSearch('First hit field names', 'DEBUG', {
  //           'availableFields': firstHit.keys.toList(),
  //           'floorValue': firstHit['FLOOR'] ?? 'N/A',
  //           'roomValue': firstHit['ROOM_NUMBER'] ?? 'N/A',
  //         });
  //       }
  //     }

  //     if (activeHits.isNotEmpty) {
  //       // Always apply manual filtering to ensure "contains" fields like Building Name are correctly filtered
  //       results = _applyManualFiltering(activeHits, nonEmptyFields);
  //       _logSearch('Manual filtering completed', 'INFO', {
  //         'originalCount': activeHits.length,
  //         'filteredCount': results.length,
  //       });

  //       // Sort results by relevance - prioritize exact field matches
  //       results = _sortResultsByRelevance(results, nonEmptyFields);
  //       _logSearch('Results sorted by relevance', 'INFO', {
  //         'sortedCount': results.length,
  //       });
  //     }

  //     // Update search results with pagination
  //     _updateSearchResults(results);

  //     // Update pagination state - Fixed logic here
  //     final currentPageHitsCount = usedFallback ? results.length : hits.length;
  //     hasMoreResults = currentPageHitsCount == pageSize;

  //     _logSearch('Search completed', 'INFO', {
  //       'totalResults': searchResults.length,
  //       'currentPageHits': currentPageHitsCount,
  //       'hasMoreResults': hasMoreResults,
  //       'usedFallback': usedFallback,
  //     });

  //     return searchResults;
  //   } catch (e) {
  //     _logSearch('Search error', 'ERROR', {'error': e.toString()});
  //     return [];
  //   } finally {
  //     searchLoader = false;
  //     notifyListeners();
  //   }
  // =========================================================================
  // ✅ BIGQUERY ADVANCED SEARCH FOR CUSTOMER CARE
  // Endpoint: POST /api/admin/search-customers-bigquery
  // Source View: riviere-a1ff4.CUSTOMERS.customers_search_live
  // =========================================================================
  Future<List<Customer>> searchCustomersAdvancedBigQuery({
    String? nameQuery,
    String? emailQuery,
    String? placeQuery,
    String? phoneQuery,
    String? streetQuery,
    String? buildingQuery,
    String? whatsappQuery,
    String? emiratesQuery,
    String? routeQuery,
    String? floorQuery,
    String? roomQuery,
    String? landmarkQuery,
    String? serviceDayQuery,
    String? locationNameQuery,
    String? customerCategoryQuery,
    String? customerIdQuery,
    String? mainRoadQuery,
    String? buildingNoQuery,
    String? salesManQuery,
    String? salesExecutiveQuery,
    String? customerPriceQuery,
    String? customerTypeQuery,
    int? page,
  }) async {
    try {
      searchLoader = true;
      notifyListeners();

      final uri = Uri.parse('$backendUrl/api/customer-care/customers-adv-search-bigquery');
      final targetPage = page ?? searchCurrentPage;

      // Extract text search query across identifier fields (Priority: ID > Phone > WhatsApp > Name > Email)
      String queryText = "";
      if (customerIdQuery != null && customerIdQuery.trim().isNotEmpty) {
        queryText = customerIdQuery.trim();
      } else if (phoneQuery != null && phoneQuery.trim().isNotEmpty) {
        queryText = phoneQuery.trim();
      } else if (whatsappQuery != null && whatsappQuery.trim().isNotEmpty) {
        queryText = whatsappQuery.trim();
      } else if (nameQuery != null && nameQuery.trim().isNotEmpty) {
        queryText = nameQuery.trim();
      } else if (emailQuery != null && emailQuery.trim().isNotEmpty) {
        queryText = emailQuery.trim();
      }

      final effectiveRegion = (emiratesQuery == null ||
              emiratesQuery == 'All' ||
              emiratesQuery == 'Region' ||
              emiratesQuery == 'Select Region')
          ? ''
          : emiratesQuery.trim();

      final effectiveRoute = (routeQuery == null ||
              routeQuery == 'All' ||
              routeQuery == 'Route' ||
              routeQuery == 'Select Route')
          ? ''
          : routeQuery.trim();

      final effectiveCategory = (customerCategoryQuery == null ||
              customerCategoryQuery == 'All' ||
              customerCategoryQuery == 'Customer Category' ||
              customerCategoryQuery == 'Customer Type')
          ? ''
          : customerCategoryQuery.trim();

      final effectiveBuildingName = (buildingQuery == null ||
              buildingQuery == 'All' ||
              buildingQuery == 'Building Name' ||
              buildingQuery == 'Select Building')
          ? ''
          : buildingQuery.trim();

      final effectiveBuildingNumber = (buildingNoQuery == null ||
              buildingNoQuery == 'All' ||
              buildingNoQuery == 'Building Number' ||
              buildingNoQuery == 'Select Building Number')
          ? ''
          : buildingNoQuery.trim();

      String effectiveLocation = (locationNameQuery ?? placeQuery ?? '').trim();
      if (effectiveLocation == 'All' ||
          effectiveLocation == 'Location' ||
          effectiveLocation == 'Select Location') {
        effectiveLocation = '';
      }

      final effectiveServiceDay = (serviceDayQuery == null ||
              serviceDayQuery == 'All' ||
              serviceDayQuery == 'Service Day' ||
              serviceDayQuery == 'Delivery Day')
          ? ''
          : serviceDayQuery.trim();

      final body = {
        'queryText': queryText,
        'searchTerm': queryText,
        'customerName': nameQuery?.trim() ?? '',
        'name': nameQuery?.trim() ?? '',
        'customerPhone': phoneQuery?.trim() ?? '',
        'phone': phoneQuery?.trim() ?? '',
        'phoneNumber': phoneQuery?.trim() ?? '',
        'whatsappNumber': whatsappQuery?.trim() ?? '',
        'whatsapp': whatsappQuery?.trim() ?? '',
        'customerId': customerIdQuery?.trim() ?? '',
        'customerCode': customerIdQuery?.trim() ?? '',
        'email': emailQuery?.trim() ?? '',
        'emailId': emailQuery?.trim() ?? '',
        'region': effectiveRegion,
        'regionQuery': effectiveRegion,
        'routeNumber': effectiveRoute,
        'route': effectiveRoute,
        'customerCategory': effectiveCategory,
        'customerType': customerTypeQuery?.trim() ?? effectiveCategory,
        'buildingName': effectiveBuildingName,
        'building': effectiveBuildingName,
        'buildingNumber': effectiveBuildingNumber,
        'customerLocation': effectiveLocation,
        'location': effectiveLocation,
        'serviceDay': effectiveServiceDay,
        'serviceDayQuery': effectiveServiceDay,
        'floor': floorQuery?.trim() ?? '',
        'floorNumber': floorQuery?.trim() ?? '',
        'room': roomQuery?.trim() ?? '',
        'roomNumber': roomQuery?.trim() ?? '',
        'streetName': streetQuery?.trim() ?? '',
        'street': streetQuery?.trim() ?? '',
        'mainRoad': mainRoadQuery?.trim() ?? '',
        'landmark': landmarkQuery?.trim() ?? '',
        'landMark': landmarkQuery?.trim() ?? '',
        'salesMan': salesManQuery?.trim() ?? '',
        'salesExecutive': salesExecutiveQuery?.trim() ?? '',
        'customerPrice': customerPriceQuery?.trim() ?? '',
        'page': targetPage,
        'pageSize': pageSize,
      };

      print('''
==================================================
🔍 [BIGQUERY ADVANCED SEARCH] POST => $uri
==================================================
queryText       : "$queryText"
customerId      : "${body['customerId']}"
name            : "${body['customerName']}"
phone           : "${body['customerPhone']}"
region          : "${body['region']}"
route           : "${body['routeNumber']}"
building        : "${body['buildingName']}"
buildingNo      : "${body['buildingNumber']}"
floor           : "${body['floor']}"
room            : "${body['room']}"
street          : "${body['streetName']}"
mainRoad        : "${body['mainRoad']}"
landmark        : "${body['landmark']}"
location        : "${body['customerLocation']}"
category/type   : "${body['customerCategory']}"
email           : "${body['email']}"
page            : $targetPage
pageSize        : $pageSize
==================================================
''');

      final stopwatch = Stopwatch()..start();
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true) {
          totalSearchCount = decoded['totalCount'] ?? 0;
          totalSearchPages = decoded['totalPages'] ?? 1;
          searchCurrentPage = decoded['currentPage'] ?? targetPage;
          hasMoreResults = (searchCurrentPage + 1) < totalSearchPages && (searchCurrentPage + 1) < maxBigQueryPages;

          final rawList = (decoded['data'] as List<dynamic>?) ?? [];
          debugPrint(
              "⚡ [BigQuery Advanced Search] Page $targetPage loaded ${rawList.length} customers in ${stopwatch.elapsedMilliseconds}ms (Total count: $totalSearchCount, Total pages: $totalSearchPages)");

          final results = rawList.map((item) {
            final mapData = Map<String, dynamic>.from(item as Map);
            return Customer.fromMap(mapData);
          }).toList();

          if (targetPage == 0) {
            searchResults = results;
          } else {
            searchResults.addAll(results);
          }

          return results;
        } else {
          debugPrint("❌ BigQuery Search returned success: false: ${decoded['message']}");
        }
      } else {
        debugPrint("❌ BigQuery Search HTTP ${response.statusCode}: ${response.body}");
      }
      return [];
    } catch (e, st) {
      debugPrint("❌ BigQuery Customer Search Error: $e\n$st");
      return [];
    } finally {
      searchLoader = false;
      notifyListeners();
    }
  }

  Future<List<Customer>> searchCustomers({
    String? nameQuery,
    String? emailQuery,
    String? placeQuery,
    String? phoneQuery,
    String? streetQuery,
    String? buildingQuery,
    String? whatsappQuery,
    String? emiratesQuery,
    String? routeQuery,
    String? floorQuery,
    String? roomQuery,
    String? landmarkQuery,
    String? serviceDayQuery,
    String? locationNameQuery,
    String? customerCategoryQuery,
    String? customerIdQuery,
    String? mainRoadQuery,
    String? buildingNoQuery,
    int? page,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'searchCustomers',
    );
    try {
      searchLoader = true;
      notifyListeners();

      // Determine the correct ID field based on the search type and prefix
      String idField = 'CUSTOMER_ID';
      if (selectedSearchType == "ENQUIRY" && customerIdQuery != null) {
        if (customerIdQuery.trim().toUpperCase().startsWith('EN')) {
          idField = 'ENQUIRY_ID';
        }
      }

      bool useAlgolia = (nameQuery != null && nameQuery.trim().isNotEmpty) ||
          (customerIdQuery != null && customerIdQuery.trim().isNotEmpty) ||
          (emailQuery != null && emailQuery.trim().isNotEmpty);

      if (!useAlgolia) {
        print(
            "----------------------------------------------------------------");
        print("🔍 [ADVANCED SEARCH PATH] => FIRESTORE (Not Using Algolia)");
        print(
            "   Parameters: Route: $routeQuery, Region/Emirates: $emiratesQuery, Day: $serviceDayQuery");
        print("   Phone: $phoneQuery, Whatsapp: $whatsappQuery");
        print(
            "   Category: $customerCategoryQuery, Building: $buildingQuery, BldgNo: $buildingNoQuery");
        print(
            "   Floor: $floorQuery, Room: $roomQuery, Place/LocName: $placeQuery/$locationNameQuery");
        print(
            "   MainRoad: $mainRoadQuery, Street: $streetQuery, Landmark: $landmarkQuery");
        print(
            "----------------------------------------------------------------");

        final collectionName =
            selectedSearchType == "ENQUIRY" ? "ENQUIRIES" : "CUSTOMERS";
        firestore.Query query = db.collection(collectionName);

        // Apply index-safe filters directly in Firestore where possible
        if (routeQuery != null && routeQuery.trim().isNotEmpty) {
          query = query.where('ROUTE_NUMBER', isEqualTo: routeQuery.trim());
        }
        if (emiratesQuery != null && emiratesQuery.trim().isNotEmpty) {
          query = query.where('REGION', isEqualTo: emiratesQuery.trim());
        }
        if (customerCategoryQuery != null &&
            customerCategoryQuery.trim().isNotEmpty) {
          query = query.where('CUSTOMER_CATEGORY',
              isEqualTo: customerCategoryQuery.trim());
        }
        if (buildingQuery != null && buildingQuery.trim().isNotEmpty) {
          query = query.where('BUILDING_NAME', isEqualTo: buildingQuery.trim());
        }
        if (buildingNoQuery != null && buildingNoQuery.trim().isNotEmpty) {
          query =
              query.where('BUILDING_NUMBER', isEqualTo: buildingNoQuery.trim());
        }
        if (floorQuery != null && floorQuery.trim().isNotEmpty) {
          query = query.where('FLOOR', isEqualTo: floorQuery.trim());
        }
        if (roomQuery != null && roomQuery.trim().isNotEmpty) {
          query = query.where('ROOM_NUMBER', isEqualTo: roomQuery.trim());
        }
        if (phoneQuery != null && phoneQuery.trim().isNotEmpty) {
          query = query.where('CUSTOMER_PHONE', isEqualTo: phoneQuery.trim());
        }
        if (whatsappQuery != null && whatsappQuery.trim().isNotEmpty) {
          query =
              query.where('WHATSAPP_NUMBER', isEqualTo: whatsappQuery.trim());
        }

        // Fetch documents from Firestore (up to a limit of 1000 to save reads billing)
        final snapshot = await query.limit(1000).get();
        session.trackRead(collectionName, 'get', snapshot.docs.length);
        print(
            "📂 [FIRESTORE READ COUNT] => Read ${snapshot.docs.length} documents from collection '$collectionName'");

        List<Customer> allFilteredResults = [];
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          // Ensure correct ID field is populated
          if (collectionName == "ENQUIRIES") {
            data['ENQUIRY_ID'] = doc.id;
          } else {
            data['CUSTOMER_ID'] = doc.id;
          }

          final customer = Customer.fromMap(data);

          // In-memory filtering for remaining fields (location, landmark, street, service day, etc.)
          bool matches = true;

          if (placeQuery != null && placeQuery.trim().isNotEmpty) {
            final q = placeQuery.trim().toLowerCase();
            if (customer.location == null ||
                !customer.location!.toLowerCase().contains(q)) {
              matches = false;
            }
          }
          if (streetQuery != null && streetQuery.trim().isNotEmpty) {
            final q = streetQuery.trim().toLowerCase();
            if (customer.streetName == null ||
                !customer.streetName!.toLowerCase().contains(q)) {
              matches = false;
            }
          }
          if (landmarkQuery != null && landmarkQuery.trim().isNotEmpty) {
            final q = landmarkQuery.trim().toLowerCase();
            if (customer.landMark == null ||
                !customer.landMark!.toLowerCase().contains(q)) {
              matches = false;
            }
          }
          if (locationNameQuery != null &&
              locationNameQuery.trim().isNotEmpty) {
            final q = locationNameQuery.trim().toLowerCase();
            if (customer.location == null ||
                !customer.location!.toLowerCase().contains(q)) {
              matches = false;
            }
          }
          if (mainRoadQuery != null && mainRoadQuery.trim().isNotEmpty) {
            final q = mainRoadQuery.trim().toLowerCase();
            if (customer.mainRoad == null ||
                !customer.mainRoad!.toLowerCase().contains(q)) {
              matches = false;
            }
          }
          if (serviceDayQuery != null && serviceDayQuery.trim().isNotEmpty) {
            final q = serviceDayQuery.trim().toLowerCase();
            final deliveryDays = customer.deliveryDay
                    ?.map((d) => d.toString().toLowerCase())
                    .toList() ??
                [];
            if (!deliveryDays.contains(q)) {
              matches = false;
            }
          }

          if (matches) {
            allFilteredResults.add(customer);
          }
        }

        print(
            "🎯 [FILTER RESULT] => In-Memory filters matched ${allFilteredResults.length} out of ${snapshot.docs.length} documents");

        // Apply pagination parameters to in-memory filtered list
        final targetPage = page ?? searchCurrentPage;
        totalSearchCount = allFilteredResults.length;
        totalSearchPages = (totalSearchCount / pageSize).ceil();
        searchCurrentPage = targetPage;
        hasMoreResults = searchCurrentPage + 1 < totalSearchPages;

        final startIndex = searchCurrentPage * pageSize;
        final endIndex = min(startIndex + pageSize, totalSearchCount);
        final resultsSlice = (startIndex < totalSearchCount)
            ? allFilteredResults.sublist(startIndex, endIndex)
            : <Customer>[];

        if (targetPage == 0) {
          searchResults = resultsSlice;
        } else {
          searchResults.addAll(resultsSlice);
        }

        print(
            "📄 [PAGINATION STATS] => Page: $searchCurrentPage / $totalSearchPages, Slice Size: ${resultsSlice.length}, Has More: $hasMoreResults");
        print(
            "----------------------------------------------------------------");
        return resultsSlice;
      }

      /// ✅ FILTERABLE FIELDS (ALGOLIA PATH)
      final filterableFields = {
        'CUSTOMER_NAME': nameQuery,
        'EMAIL_ID': emailQuery,
        'PLACE': placeQuery,
        'CUSTOMER_PHONE': phoneQuery,
        'STREET_NAME': streetQuery,
        'BUILDING_NAME': buildingQuery,
        'WHATSAPP_NUMBER': whatsappQuery,
        'REGION': emiratesQuery,
        'ROUTE_NUMBER': routeQuery,
        'FLOOR': floorQuery,
        'ROOM_NUMBER': roomQuery,
        'LAND_MARK': landmarkQuery,
        'DELIVERY_DAY': serviceDayQuery,
        'LOCATION': locationNameQuery,
        'CUSTOMER_CATEGORY_LOWERCASE': customerCategoryQuery?.toLowerCase(),
        idField: customerIdQuery,
        'MAIN_ROAD': mainRoadQuery,
        'BUILDING_NUMBER': buildingNoQuery,
      };

      /// ✅ FILTERS
      List<String> filtersList = [];

      /// ✅ QUERY
      String queryText = "";

      /// ✅ SEARCHABLE ATTRIBUTES
      List<String> searchableAttributes = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          final normalizedValue = value.toString().trim();

          /// ✅ CUSTOMER NAME SEARCH
          if (key == 'CUSTOMER_NAME') {
            queryText = normalizedValue;
            searchableAttributes = ['CUSTOMER_NAME'];
          }

          /// ✅ EMAIL SEARCH
          else if (key == 'EMAIL_ID') {
            queryText = normalizedValue;
            searchableAttributes = ['EMAIL_ID'];
          }

          /// ✅ PLACE SEARCH
          else if (key == 'PLACE') {
            queryText = normalizedValue;
            searchableAttributes = ['PLACE'];
          }

          /// ✅ PHONE SEARCH
          else if (key == 'CUSTOMER_PHONE') {
            queryText = normalizedValue;
            searchableAttributes = ['CUSTOMER_PHONE'];
          }

          /// ✅ STREET SEARCH
          else if (key == 'STREET_NAME') {
            queryText = normalizedValue;
            searchableAttributes = ['STREET_NAME'];
          }

          /// ✅ BUILDING SEARCH
          else if (key == 'BUILDING_NAME') {
            queryText = normalizedValue;
            searchableAttributes = ['BUILDING_NAME'];
          }

          /// ✅ WHATSAPP SEARCH
          else if (key == 'WHATSAPP_NUMBER') {
            queryText = normalizedValue;
            searchableAttributes = ['WHATSAPP_NUMBER'];
          }

          /// ✅ LANDMARK SEARCH
          else if (key == 'LAND_MARK') {
            queryText = normalizedValue;
            searchableAttributes = ['LAND_MARK'];
          }

          /// ✅ LOCATION SEARCH
          else if (key == 'LOCATION') {
            queryText = normalizedValue;
            searchableAttributes = ['LOCATION'];
          }

          /// ✅ MAIN ROAD SEARCH
          else if (key == 'MAIN_ROAD') {
            queryText = normalizedValue;
            searchableAttributes = ['MAIN_ROAD'];
          }

          /// ✅ EXACT FILTERS
          else {
            filtersList.add('$key:"$normalizedValue"');
          }
        }
      });

      /// ✅ FINAL FILTERS
      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      /// ✅ EMPTY SEARCH PREVENT
      if (queryText.isEmpty && filters == null) {
        return [];
      }

      final targetPage = page ?? searchCurrentPage;

      final client =
          selectedSearchType == "ENQUIRY" ? enquiryClient : customerClient;

      final indexToUse = selectedSearchType == "ENQUIRY"
          ? 'new enquiries report in report admin'
          : 'customers search in admin';

      /// ✅ SEARCH PARAMS
      final searchParams = SearchForHits(
        indexName: indexToUse,
        query: queryText,
        hitsPerPage: pageSize,
        page: targetPage,
        filters: filters,
        restrictSearchableAttributes: searchableAttributes,
      );

      /// ✅ ALGOLIA SEARCH
      print("----------------------------------------------------------------");
      print("🔍 [ADVANCED SEARCH PATH] => ALGOLIA (Billing Applies)");
      print("   Query: '$queryText', Filters: '$filters'");
      print("   Restricted attributes: $searchableAttributes");
      print("----------------------------------------------------------------");

      final response = await client.search(
        searchMethodParams: SearchMethodParams(
          requests: [searchParams],
        ),
      );

      final result = response.results.first;

      final hits = result['hits'] as List;

      print("✅ CUSTOMER/ENQUIRY ALGOLIA SEARCH SUCCESS");
      print(
          "🎯 [ALGOLIA RESULTS] => Returned ${hits.length} hits. Total matching hits: ${result['nbHits']}");

      /// ✅ PAGINATION
      totalSearchCount = result['nbHits'] ?? hits.length;

      totalSearchPages = result['nbPages'] ?? 1;

      searchCurrentPage = result['page'] ?? 0;

      hasMoreResults = searchCurrentPage + 1 < totalSearchPages;

      /// ✅ MAP RESULTS
      final results = hits
          .map(
            (hit) => Customer.fromMap(
              Map<String, dynamic>.from(hit as Map),
            ),
          )
          .toList();

      if (targetPage == 0) {
        searchResults = results;
      } else {
        searchResults.addAll(results);
      }

      print(
          "📄 [PAGINATION STATS] => Page: $searchCurrentPage / $totalSearchPages, Slice Size: ${results.length}, Has More: $hasMoreResults");
      print("----------------------------------------------------------------");
      return results;
    } catch (e, st) {
      print("❌ CUSTOMER SEARCH ERROR: $e");
      print(st);
      return [];
    } finally {
      searchLoader = false;
      notifyListeners();
      session.end();
    }
  }

  /// Builds the field queries map from search parameters
  Map<String, String?> _buildFieldQueriesMap({
    String? nameQuery,
    String? emailQuery,
    String? placeQuery,
    String? phoneQuery,
    String? streetQuery,
    String? buildingQuery,
    String? whatsappQuery,
    String? emiratesQuery,
    String? routeQuery,
    String? floorQuery,
    String? roomQuery,
    String? landmarkQuery,
    String? serviceDayQuery,
    String? locationNameQuery,
    String? customerCategoryQuery,
    String? customerIdQuery,
    String? mainRoadQuery,
    String? buildingNoQuery,
  }) {
    return {
      'CUSTOMER_NAME': nameQuery,
      'EMAIL_ID': emailQuery,
      'CUSTOMER_PHONE': phoneQuery,
      'STREET_NAME': streetQuery,
      'BUILDING_NAME': buildingQuery,
      'WHATSAPP_NUMBER': whatsappQuery,
      'REGION': emiratesQuery,
      'ROUTE_NUMBER': routeQuery,
      'FLOOR': floorQuery,
      'ROOM_NUMBER': roomQuery,
      'LAND_MARK': landmarkQuery,
      'DELIVERY_DAY': serviceDayQuery,
      'LOCATION': locationNameQuery,
      'CUSTOMER_CATEGORY_LOWERCASE': customerCategoryQuery,
      'CUSTOMER_ID': customerIdQuery,
      'MAIN_ROAD': mainRoadQuery,
      'BUILDING_NUMBER': buildingNoQuery,
    };
  }

  /// Builds search parameters for Algolia
  SearchForHits _buildSearchParameters(
      List<MapEntry<String, String?>> nonEmptyFields) {
    final fieldFilters = <String>[];
    final searchQueries = <String>[];

    for (final field in nonEmptyFields) {
      final normalizedValue =
          _normalizeFieldValue(field.key, field.value!.trim());
      final fieldVariations = _getFieldVariations(field.key);

      // Build filters based on field type
      final filters =
          _buildFieldFilters(field.key, fieldVariations, normalizedValue);
      fieldFilters.addAll(filters);
      searchQueries.add(normalizedValue);
    }

    // Group filters by logical field
    final groupedFilters =
        _groupFiltersByLogicalField(fieldFilters, nonEmptyFields);
    final combinedFilter = groupedFilters.join(' AND ');
    final combinedQuery = searchQueries.join(' ');

    _logSearch('Search parameters built', 'DEBUG', {
      'filter': combinedFilter,
      'query': combinedQuery,
      'fieldCount': nonEmptyFields.length,
      'individualFilters': fieldFilters,
      'groupedFilters': groupedFilters,
    });

    return SearchForHits(
      indexName: 'customers search in admin',
      query: combinedQuery,
      hitsPerPage: pageSize,
      page: searchCurrentPage,
      filters: combinedFilter,
    );
  }

  /// Executes Algolia search with the given parameters
  Future<dynamic> _executeAlgoliaSearch(SearchForHits searchParams) async {
    return await customerClient.search(
      searchMethodParams: SearchMethodParams(
        requests: [searchParams],
      ),
    );
  }

  /// Executes fallback search without filters
  Future<dynamic> _executeFallbackSearch(SearchForHits originalParams) async {
    final fallbackParams = SearchForHits(
      indexName: originalParams.indexName,
      query: originalParams.query,
      hitsPerPage: originalParams.hitsPerPage,
      page: originalParams.page,
      // No filters for fallback
    );

    return await customerClient.search(
      searchMethodParams: SearchMethodParams(
        requests: [fallbackParams],
      ),
    );
  }

  /// Applies manual filtering to fallback results
  List<Customer> _applyManualFiltering(
      List<dynamic> hits, List<MapEntry<String, String?>> nonEmptyFields) {
    final filteredHits = <Map<String, dynamic>>[];

    for (final hit in hits) {
      final hitMap = hit as Map<String, dynamic>;

      _logSearch('Checking hit for filtering', 'DEBUG', {
        'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
        'floor': hitMap['FLOOR'] ?? 'N/A',
        'roomNumber': hitMap['ROOM_NUMBER'] ?? 'N/A',
      });

      if (_allFieldsMatch(hitMap, nonEmptyFields)) {
        _logSearch('Hit passed filtering', 'DEBUG', {
          'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
        });
        filteredHits.add(hitMap);
      } else {
        _logSearch('Hit rejected by filtering', 'DEBUG', {
          'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
        });
      }
    }

    return filteredHits.map((hit) => Customer.fromMap(hit)).toList();
  }

  /// Checks if all search fields match in a hit
  bool _allFieldsMatch(Map<String, dynamic> hitMap,
      List<MapEntry<String, String?>> nonEmptyFields) {
    _logSearch('Starting field matching', 'DEBUG', {
      'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
      'nonEmptyFields': nonEmptyFields.map((f) => f.key).toList(),
    });

    for (final field in nonEmptyFields) {
      final fieldName = field.key;
      final searchValue = _normalizeFieldValue(fieldName, field.value!.trim());

      final fieldValue = _findFieldValue(hitMap, fieldName);

      _logSearch('Checking field', 'DEBUG', {
        'fieldName': fieldName,
        'searchValue': searchValue,
        'fieldValue': fieldValue ?? 'NULL',
        'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
      });

      if (fieldValue == null) {
        // If any required field is missing, reject this record
        // Only STREET_NAME is optional due to data inconsistency
        if (fieldName != 'STREET_NAME') {
          _logSearch('Field not found in record', 'DEBUG', {
            'fieldName': fieldName,
            'searchValue': searchValue,
            'availableFields': hitMap.keys.toList(),
            'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
          });
          return false;
        }
        continue;
      }

      final matches = _fieldMatches(fieldName, fieldValue, searchValue);
      _logSearch('Field match result', 'DEBUG', {
        'fieldName': fieldName,
        'searchValue': searchValue,
        'fieldValue': fieldValue,
        'matches': matches,
        'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
      });

      if (!matches) {
        _logSearch('Field does not match - REJECTING', 'DEBUG', {
          'fieldName': fieldName,
          'searchValue': searchValue,
          'fieldValue': fieldValue,
          'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
        });
        return false;
      }
    }

    _logSearch('All fields matched - ACCEPTING', 'DEBUG', {
      'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
    });
    return true;
  }

  /// Updates search results with pagination
  void _updateSearchResults(List<Customer> newResults) {
    if (searchCurrentPage == 0) {
      searchResults = newResults;
    } else {
      searchResults.addAll(newResults);
    }
  }

  /// Normalizes field value based on field type
  String _normalizeFieldValue(String fieldName, String value) {
    final lowercaseFields = {
      'CUSTOMER_NAME',
      'BUILDING_NAME',
      'LANDMARK',
      'DELIVERY_DAY',
      'REGION',
      'LOCATION',
      'STREET_NAME',
      'MAIN_ROAD'
    };

    final lowercaseSuffixFields = ['LOWERCASE'];

    if (lowercaseFields.contains(fieldName) ||
        lowercaseSuffixFields.any((suffix) => fieldName.contains(suffix))) {
      return value.toLowerCase();
    }

    return value;
  }

  /// Gets field name variations for Algolia compatibility
  List<String> _getFieldVariations(String fieldName) {
    const fieldVariations = {
      'CUSTOMER_NAME': [
        'CUSTOMER_NAME',
        'customerName',
        'customer_name',
        'CUSTOMER_NAME_LOWERCASE'
      ],
      'CUSTOMER_PHONE': ['CUSTOMER_PHONE', 'customerPhone', 'customer_phone'],
      'ROOM_NUMBER': ['ROOM_NUMBER', 'roomNumber', 'room_number'],
      'WHATSAPP_NUMBER': [
        'WHATSAPP_NUMBER',
        'whatsappNumber',
        'whatsapp_number'
      ],
      'BUILDING_NAME': [
        'BUILDING_NAME',
        'buildingName',
        'building_name',
        'BUILDING_NAME_LOWERCASE'
      ],
      'FLOOR': ['FLOOR', 'floor'],
      'CUSTOMER_ID': ['CUSTOMER_ID', 'customerId', 'customer_id'],
      'ROUTE_NUMBER': ['ROUTE_NUMBER', 'routeNumber', 'route_number'],
      'REGION': ['REGION', 'region'],
      'DELIVERY_DAY': ['DELIVERY_DAY', 'deliveryDay', 'delivery_day'],
      'LANDMARK': ['LANDMARK', 'landmark', 'LANDMARK_LOWERCASE'],
      'STREET_NAME': [
        'STREET_NAME',
        'streetName',
        'street_name',
        'STREET_NAME_LOWERCASE'
      ],
      'MAIN_ROAD': [
        'MAIN_ROAD',
        'mainRoad',
        'main_road',
        'MAIN_ROAD_LOWERCASE'
      ],
      'BUILDING_NUMBER': [
        'BUILDING_NUMBER',
        'buildingNumber',
        'building_number',
        'BUILDING_NO',
        'building_no',
        'BUILDING_NO_LOWERCASE',
        'BUILDING_NUMBER_LOWERCASE'
      ],
      'EMAIL_ID': ['EMAIL_ID', 'emailId', 'email_id'],
      'LOCATION': [
        'LOCATION',
        'location',
        'BUILDING_LOCATION',
        'buildingLocation',
        'building_location',
        'BUILDING_LOCATION_LOWERCASE'
      ],
      'CUST'
          'OMER_CATEGORY': [
        'CUSTOMER_CATEGORY',
        'customerCategory',
        'customer_category'
      ],
    };

    return fieldVariations[fieldName] ?? [fieldName];
  }

  /// Builds field filters based on field type
  List<String> _buildFieldFilters(
      String fieldName, List<String> fieldVariations, String normalizedValue) {
    const exactSearchFields = {
      'REGION',
      'ROUTE_NUMBER',
      'FLOOR',
      'ROOM_NUMBER',
      'DELIVERY_DAY',
      'CUSTOMER_ID',
      'CUSTOMER_CATEGORY',
      'EMAIL_ID',
      'LOCATION',
      'MAIN_ROAD',
      'LANDMARK',
      'BUILDING_NUMBER'
    };

    const containsSearchFields = {
      'CUSTOMER_NAME',
      'BUILDING_NAME',
      'STREET_NAME'
    };

    final filters = <String>[];

    if (exactSearchFields.contains(fieldName)) {
      // Exact match fields
      for (final variation in fieldVariations) {
        filters.add('$variation:"$normalizedValue"');
      }
    } else if (containsSearchFields.contains(fieldName)) {
      // Contains search fields - use query-only approach to avoid wildcard issues with spaces
      // Don't add filters for contains search fields, let Algolia handle them through the query
      // This prevents syntax errors with spaces in wildcard patterns like "*burj khaleefa*"
    } else {
      // Default exact matching
      for (final variation in fieldVariations) {
        filters.add('$variation:"$normalizedValue"');
      }
    }

    return filters;
  }

  /// Groups filters by logical field for OR logic
  List<String> _groupFiltersByLogicalField(List<String> fieldFilters,
      List<MapEntry<String, String?>> nonEmptyFields) {
    // Build field to logical field mapping
    final fieldToLogicalField = <String, String>{};
    for (final entry in nonEmptyFields) {
      final fieldName = entry.key;
      final variations = _getFieldVariations(fieldName);
      for (final variation in variations) {
        fieldToLogicalField[variation] = fieldName;
      }
    }

    // Group filters by logical field
    final fieldGroups = <String, List<String>>{};
    for (final filter in fieldFilters) {
      final actualFieldName = filter.split(':')[0];
      final logicalFieldName =
          fieldToLogicalField[actualFieldName] ?? actualFieldName;

      fieldGroups.putIfAbsent(logicalFieldName, () => []).add(filter);
    }

    // Build grouped filter strings
    final groupedFilters = <String>[];
    for (final group in fieldGroups.values) {
      if (group.length == 1) {
        groupedFilters.add(group.first);
      } else {
        groupedFilters.add('(${group.join(' OR ')})');
      }
    }

    return groupedFilters;
  }

  /// Finds field value in hit map using field variations
  String? _findFieldValue(Map<String, dynamic> hitMap, String fieldName) {
    final variations = _getFieldVariations(fieldName);

    _logSearch('Looking for field value', 'DEBUG', {
      'fieldName': fieldName,
      'variations': variations,
      'availableFields': hitMap.keys.toList(),
      'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
    });

    for (final variation in variations) {
      if (hitMap.containsKey(variation) && hitMap[variation] != null) {
        final value = hitMap[variation]?.toString();
        _logSearch('Found field value', 'DEBUG', {
          'fieldName': fieldName,
          'variation': variation,
          'value': value,
          'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
        });
        return value;
      }
    }

    _logSearch('Field value not found', 'DEBUG', {
      'fieldName': fieldName,
      'variations': variations,
      'customerName': hitMap['CUSTOMER_NAME'] ?? 'Unknown',
    });
    return null;
  }

  /// Checks if a field matches the search value based on field type
  bool _fieldMatches(String fieldName, String fieldValue, String searchValue) {
    const exactSearchFields = {
      'REGION',
      'ROUTE_NUMBER',
      'FLOOR',
      'ROOM_NUMBER',
      'DELIVERY_DAY',
      'CUSTOMER_ID',
      'CUSTOMER_CATEGORY',
      'EMAIL_ID',
      'LOCATION',
      'MAIN_ROAD',
      'LANDMARK',
      'BUILDING_NUMBER'
    };

    const containsSearchFields = {
      'CUSTOMER_NAME',
      'BUILDING_NAME',
      'STREET_NAME'
    };

    if (exactSearchFields.contains(fieldName)) {
      return _isExactMatch(fieldName, fieldValue, searchValue);
    } else if (containsSearchFields.contains(fieldName)) {
      return _isContainsMatch(fieldValue, searchValue);
    } else if (fieldName == 'CUSTOMER_PHONE' ||
        fieldName == 'WHATSAPP_NUMBER') {
      return _isPhoneMatch(fieldValue, searchValue);
    } else {
      return _isExactMatch(fieldName, fieldValue, searchValue);
    }
  }

  /// Checks for exact match
  bool _isExactMatch(String fieldName, String fieldValue, String searchValue) {
    final cleanFieldValue = fieldValue.trim();
    final cleanSearchValue = searchValue.trim();

    // Case-insensitive exact string match
    bool matches =
        cleanFieldValue.toLowerCase() == cleanSearchValue.toLowerCase();

    _logSearch('Exact match check', 'DEBUG', {
      'fieldName': fieldName,
      'originalFieldValue': fieldValue,
      'originalSearchValue': searchValue,
      'cleanFieldValue': cleanFieldValue,
      'cleanSearchValue': cleanSearchValue,
      'lowerFieldValue': cleanFieldValue.toLowerCase(),
      'lowerSearchValue': cleanSearchValue.toLowerCase(),
      'exactMatch': matches,
    });

    // For numeric fields, also try numeric exact match
    if (!matches && _isNumericField(fieldName)) {
      final numericFieldValue =
          cleanFieldValue.replaceAll(RegExp(r'[^0-9]'), '');
      final numericSearchValue =
          cleanSearchValue.replaceAll(RegExp(r'[^0-9]'), '');
      matches = numericFieldValue == numericSearchValue;

      _logSearch('Numeric match check', 'DEBUG', {
        'fieldName': fieldName,
        'numericFieldValue': numericFieldValue,
        'numericSearchValue': numericSearchValue,
        'numericMatch': matches,
      });
    }

    return matches;
  }

  /// Checks for contains match
  bool _isContainsMatch(String fieldValue, String searchValue) {
    return fieldValue.toLowerCase().contains(searchValue.toLowerCase());
  }

  /// Checks for phone number match
  bool _isPhoneMatch(String fieldValue, String searchValue) {
    final cleanFieldValue = fieldValue.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    final cleanSearchValue = searchValue.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    return cleanFieldValue.contains(cleanSearchValue);
  }

  /// Checks if field is numeric
  bool _isNumericField(String fieldName) {
    // Only include fields that are truly numeric (contain only digits)
    // FLOOR and ROOM_NUMBER can contain letters (like "TZ", "GZ"), so they're not purely numeric
    const numericFields = {'ROUTE_NUMBER', 'BUILDING_NUMBER'};
    return numericFields.contains(fieldName);
  }

  /// Sorts results by relevance - prioritizing exact field matches
  List<Customer> _sortResultsByRelevance(
      List<Customer> results, List<MapEntry<String, String?>> nonEmptyFields) {
    // Create a scoring system for relevance
    final scoredResults = results.map((customer) {
      int score = 0;

      for (final field in nonEmptyFields) {
        final fieldName = field.key;
        final searchValue = field.value!.trim().toLowerCase();

        // Get customer field value
        String? customerValue;
        switch (fieldName) {
          case 'FLOOR':
            customerValue = customer.floor?.toLowerCase();
            break;
          case 'ROOM_NUMBER':
            customerValue = customer.roomNumber?.toLowerCase();
            break;
          case 'CUSTOMER_NAME':
            customerValue = customer.customerName?.toLowerCase();
            break;
          case 'CUSTOMER_PHONE':
            customerValue = customer.customerPhone?.toLowerCase();
            break;
          case 'WHATSAPP_NUMBER':
            customerValue = customer.custWhatsppNumber?.toLowerCase();
            break;
          case 'BUILDING_NAME':
            customerValue = customer.buildingName?.toLowerCase();
            break;
          case 'STREET_NAME':
            customerValue = customer.streetName?.toLowerCase();
            break;
          case 'MAIN_ROAD':
            customerValue = customer.mainRoad?.toLowerCase();
            break;
          case 'BUILDING_NUMBER':
            customerValue = customer.building_numbert?.toLowerCase();
            break;
          case 'REGION':
            customerValue = customer.region?.toLowerCase();
            break;
          case 'ROUTE_NUMBER':
            customerValue = customer.route_number?.toLowerCase();
            break;
          case 'LANDMARK':
            customerValue = customer.landMark?.toLowerCase();
            break;
          case 'DELIVERY_DAY':
            customerValue = customer.deliveryDay?.join(', ').toLowerCase();
            break;
          case 'LOCATION':
            customerValue = customer.location?.toLowerCase();
            break;
          case 'CUSTOMER_CATEGORY_LOWERCASE':
            customerValue = customer.customer_category?.toLowerCase();
            break;
          case 'CUSTOMER_ID':
            customerValue = customer.id.toLowerCase();
            break;
          case 'EMAIL_ID_LOWERCASE':
            customerValue = customer.email?.toLowerCase();
            break;
        }

        if (customerValue != null) {
          // Exact match gets highest score
          if (customerValue == searchValue) {
            score += 100;
          }
          // Contains match gets medium score
          else if (customerValue.contains(searchValue)) {
            score += 50;
          }
          // Starts with gets lower score
          else if (customerValue.startsWith(searchValue)) {
            score += 25;
          }
        }
      }

      return MapEntry(customer, score);
    }).toList();

    // Sort by score (highest first), then by customer name for ties
    scoredResults.sort((a, b) {
      final scoreComparison = b.value.compareTo(a.value);
      if (scoreComparison != 0) return scoreComparison;

      // If scores are equal, sort by customer name alphabetically
      final nameA = a.key.customerName?.toLowerCase() ?? '';
      final nameB = b.key.customerName?.toLowerCase() ?? '';
      return nameA.compareTo(nameB);
    });

    return scoredResults.map((entry) => entry.key).toList();
  }

  /// Structured logging for search operations
  void _logSearch(String message, String level,
      [Map<String, dynamic>? context]) {
    final timestamp = DateTime.now().toIso8601String();
    final contextStr = context != null ? ' | Context: $context' : '';
    print('[$timestamp] SEARCH_$level: $message$contextStr');
  }

// Helper method to build filters - DEPRECATED: Now using field-specific exact matching
  // This method is kept for backward compatibility but is no longer used in the new search implementation
  String? _buildFilters({
    String? nameQuery,
    String? emailQuery,
    String? placeQuery,
    String? phoneQuery,
    String? streetQuery,
    String? buildingQuery,
    String? whatsappQuery,
    String? emiratesQuery,
    String? routeQuery,
    String? floorQuery,
    String? roomQuery,
    String? landmarkQuery,
    String? serviceDayQuery,
    String? locationNameQuery,
    String? customerCategoryQuery,
    String? customerIdQuery,
    String? mainRoadQuery,
    String? buildingNoQuery,
  }) {
    // This method is deprecated and no longer used
    // Field-specific exact matching is now implemented directly in searchCustomers
    return null;
  }

  // static final SearchClient _client = SearchClient(
  //   appId: 'Z1LKBOALVV',
  //   apiKey: 'f164031d32ef57a50209bebddca37df1',
  // );

// Define this once and listen to it from your UI or call manually in the function

  //
  // // Initialize Algolia client
  // Future<List<Customer>> searchCustomers({
  //   String? nameQuery,
  //   String? emailQuery,
  //   String? placeQuery,
  //   String? phoneQuery,
  //   String? streetQuery,
  //   String? buildingQuery,
  //   String? whatsappQuery,
  //   String? emiratesQuery,
  //   String? routeQuery,
  //   String? floorQuery,
  //   String? roomQuery,
  //   String? landmarkQuery,
  //   String? serviceDayQuery,
  //   String? locationNameQuery,
  //   String? customerCategoryQuery,
  //   String? customerIdQuery,
  //   String? mainRoadQuery,
  // }) async {
  //   final combinedQuery = [
  //     nameQuery, emailQuery, placeQuery, phoneQuery, streetQuery, buildingQuery,
  //     whatsappQuery, emiratesQuery, routeQuery, floorQuery, roomQuery,
  //     landmarkQuery, serviceDayQuery, locationNameQuery, customerCategoryQuery,
  //     customerIdQuery, mainRoadQuery,
  //   ].where((q) => q != null && q.isNotEmpty).join(' ').toLowerCase().trim();
  //
  //   if (combinedQuery.isEmpty) {
  //     print('Empty query, returning empty results');
  //     return [];
  //   }
  //
  //   try {
  //     searchLoader = true;
  //     notifyListeners();
  //
  //     final filters = _buildFilters(
  //       nameQuery: nameQuery,
  //       emailQuery: emailQuery,
  //       placeQuery: placeQuery,
  //       phoneQuery: phoneQuery,
  //       streetQuery: streetQuery,
  //       buildingQuery: buildingQuery,
  //       whatsappQuery: whatsappQuery,
  //       emiratesQuery: emiratesQuery,
  //       routeQuery: routeQuery,
  //       floorQuery: floorQuery,
  //       roomQuery: roomQuery,
  //       landmarkQuery: landmarkQuery,
  //       serviceDayQuery: serviceDayQuery,
  //       locationNameQuery: locationNameQuery,
  //       customerCategoryQuery: customerCategoryQuery,
  //       customerIdQuery: customerIdQuery,
  //       mainRoadQuery: mainRoadQuery,
  //     );
  //     print('Generated filters: $filters');
  //
  //     final searchParams = SearchForHits(
  //       indexName: 'customer care advanced search',
  //       query: combinedQuery,
  //       hitsPerPage: 20,
  //       filters: filters,
  //     );
  //
  //     final searchParamsNoFilters = SearchForHits(
  //       indexName: 'customer care advanced search',
  //       query: combinedQuery,
  //       hitsPerPage: 20,
  //     );
  //
  //     print('Search params (with filters): $searchParams');
  //     print('Search params (no filters): $searchParamsNoFilters');
  //
  //     final response = await _client.search(
  //       searchMethodParams: SearchMethodParams(
  //         requests: [searchParams, searchParamsNoFilters],
  //       ),
  //     );
  //
  //     // Safely cast results to List<Map<String, dynamic>>
  //     final results = (response.results as List<dynamic>)
  //         .map((result) => result as Map<String, dynamic>)
  //         .toList();
  //
  //     print('Full response: ${response.toString()}');
  //     final hitsWithFilters = results[0]['hits'] as List<dynamic>? ?? [];
  //     final hitsNoFilters = results[1]['hits'] as List<dynamic>? ?? [];
  //
  //     print('Hits with filters: $hitsWithFilters');
  //     print('Hits without filters: $hitsNoFilters');
  //
  //     searchResults = hitsWithFilters
  //         .map((hit) => Customer.fromMap(hit as Map<String, dynamic>))
  //         .toList();
  //
  //     print('Algolia hits (with filters): ${searchResults.length}');
  //     print('Algolia hits (no filters): ${hitsNoFilters.length}');
  //     return searchResults;
  //   } catch (e) {
  //     print('Search failed: $e');
  //     return [];
  //   } finally {
  //     searchLoader = false;
  //     notifyListeners();
  //   }
  // }
  // // Helper method to build filters
  // String? _buildFilters({
  // String? nameQuery,
  // String? emailQuery,
  // String? placeQuery,
  // String? phoneQuery,
  // String? streetQuery,
  // String? buildingQuery,
  // String? whatsappQuery,
  // String? emiratesQuery,
  // String? routeQuery,
  // String? floorQuery,
  // String? roomQuery,
  // String? landmarkQuery,
  // String? serviceDayQuery,
  // String? locationNameQuery,
  // String? customerCategoryQuery,
  // String? customerIdQuery,
  // String? mainRoadQuery,
  // }) {
  // List<String> filters = [];
  // if (nameQuery != null && nameQuery.isNotEmpty) {
  // filters.add('CUSTOMER_NAME:${nameQuery.toLowerCase()}');
  // }
  // if (emailQuery != null && emailQuery.isNotEmpty) {
  // filters.add('EMAIL_ID_LOWERCASE:${emailQuery.toLowerCase()}');
  // }
  // if (placeQuery != null && placeQuery.isNotEmpty) {
  // filters.add('BUILDING_LOCATION_LOWERCASE:${placeQuery.toLowerCase()}');
  // }
  // if (phoneQuery != null && phoneQuery.isNotEmpty) {
  // filters.add('CUSTOMER_PHONE:${phoneQuery.trim()}');
  // }
  // if (streetQuery != null && streetQuery.isNotEmpty) {
  // filters.add('STREET_NAME_LOWERCASE:${streetQuery.toLowerCase()}');
  // }
  // if (buildingQuery != null && buildingQuery.isNotEmpty) {
  // filters.add('BUILDING_NAME_LOWERCASE:${buildingQuery.toLowerCase()}');
  // }
  // if (whatsappQuery != null && whatsappQuery.isNotEmpty) {
  // filters.add('CUSTOMER_WHATSAPP_NUMBERS:${whatsappQuery.trim()}');
  // }
  // if (emiratesQuery != null && emiratesQuery.isNotEmpty) {
  // filters.add('REGION_LOWERCASE:${emiratesQuery.toLowerCase()}');
  // }
  // if (routeQuery != null && routeQuery.isNotEmpty) {
  // filters.add('ROUTE_NUMBER:${routeQuery.trim()}');
  // }
  // if (floorQuery != null && floorQuery.isNotEmpty) {
  // filters.add('FLOOR:${floorQuery.trim()}');
  // }
  // if (roomQuery != null && roomQuery.isNotEmpty) {
  // filters.add('ROOM_NUMBER:${roomQuery.trim()}');
  // }
  // if (landmarkQuery != null && landmarkQuery.isNotEmpty) {
  // filters.add('LAND_MARK_LOWERCASE:${landmarkQuery.toLowerCase()}');
  // }
  // if (serviceDayQuery != null && serviceDayQuery.isNotEmpty) {
  // filters.add('DELIVERY_DAY:${serviceDayQuery.toLowerCase()}');
  // }
  // if (locationNameQuery != null && locationNameQuery.isNotEmpty) {
  // filters.add('LOCATION_LOWERCASE:${locationNameQuery.toLowerCase()}');
  // }
  // if (customerCategoryQuery != null && customerCategoryQuery.isNotEmpty) {
  // filters.add('CUSTOMER_CATEGORY_LOWERCASE:${customerCategoryQuery.toLowerCase()}');
  // }
  // if (customerIdQuery != null && customerIdQuery.isNotEmpty) {
  // filters.add('CUSTOMER_ID:${customerIdQuery.trim()}');
  // }
  // if (mainRoadQuery != null && mainRoadQuery.isNotEmpty) {
  // filters.add('MAIN_ROAD_LOWERCASE:${mainRoadQuery.toLowerCase()}');
  // }
  //
  // return filters.isNotEmpty ? filters.join(' AND ') : null;
  // }

  ///for searching
  TextEditingController searchController = TextEditingController();
  TextEditingController searchControllerForCallback = TextEditingController();

  bool isTyping = false;

  // Future<Map<String, String?>?> fetchCustomerDetails(String id) async {
  //   // try {
  //     print("Fetchinghjikbolp");
  //     print(searchController);
  //
  //     errorMessage = '';
  //     notifyListeners();
  //     var querySnapshot =
  //         await db.collection("CUSTOMERS").where("CUSTOMER_PHONE", isEqualTo: id).get();
  //
  //
  //     // var querySnapshot = await db
  //     //     .collection("customers_test")
  //     //     .where("CUSTOMER_PHONE", isEqualTo: id)
  //     //     .get();
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       Map<String, dynamic> data =
  //           querySnapshot.docs.first.data() as Map<String, dynamic>;
  //       customerDetails = data;
  //
  //       print("Customer found with ID: ${customerDetails!["CUSTOMER_ID"]}");
  //   // Create CustomerModel from the fetched data
  //   CustomerModel customer = CustomerModel(
  //   customerCategory: data['CUSTOMER_CATEGORY'] ?? '-',
  //   customerName: data['CUSTOMER_NAME'] ?? '-',
  //   bachelorStatus: data['BACHELOR'] ?? '-',
  //   customerPhone: data['CUSTOMER_PHONE'] ?? '-',
  //   customerWhatsapp: data['WHATSAPP_NUMBER'] ?? '-',
  //   customerEmail: data['EMAIL'] ?? '-',
  //   customerLatitude: _parseToNum(data['LATITUDE']),
  //   customerLongitude: _parseToNum(data['LONGITUDE']),
  //   customerStreet: data['STREET_NAME'] ?? '-',
  //   customerMainRoad: data['MAIN_ROAD'] ?? '-',
  //   customerLandmark: data['LANDMARK'] ?? '-',
  //   customerBuildingName: data['BUILDING_NAME'] ?? '-',
  //   // customerBuildingNumber: data['BUILDING_NUMBER'] ?? 0,
  //     customerBuildingNumber: _parseToNum(data['BUILDING_NUMBER']),
  //   customerRegion: data['REGION'] ?? '-',
  //   customerRoute: data['ROUTE_NUMBER'] ?? '-',
  //   customerDeliveryDay: data['DELIVERY_DAY'] ?? '-',
  //     customerFloor: _parseToNum(data['FLOOR']),
  //   // customerRoomNo: data['ROOM_NUMBER'] ?? 0,
  //   customerRoomNo: _parseToNum(data['ROOM_NUMBER']),
  //   customerCurrentSupplier: data['CURRENT_SUPPLIER'] ?? '-',
  //   customerCurrentWeeklyConsumption: data['CURRENT_WEEKLY_CONSUMPTION'] ?? '-',
  //   // customerRequiredBottleCount: data['REQUIRED_BOTTLES'] ?? 0,
  //   customerRequiredBottleCount: _parseToNum(data['REQUIRED_BOTTLES']),
  //   customerBottlePrice: _parseToNum(data['BOTTLE_PRICE']),
  //   customerTypeOfDispenser: data['NUMBER_OF_DISPENSER'] ?? '-',
  //   customerDndStatus: data['DND_STATUS'] ?? '-',
  //   customerFollowupDate: (data['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
  //   customerId: id,
  //   customerStatus: data['CUSTOMER_STATUS'] ?? '-',
  //   addedById: data['ADDED_BY_ID'] ?? '-',
  //   addedByName: data['ADDED_BY_NAME'] ?? '-',
  //   addedByPhone: data['ADDED_BY_PHONE'] ?? '-',
  //   addedByDate: (data['ADDED_BY_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
  //   addedAdminType: data['ADDED_ADMIN_TYPE'] ?? '-',
  //   addedByDateMillis: data['ADDED_BY_DATE_MILLIS'] ?? 0,
  //   );
  //
  //   // If you need to add it to a list (assuming customerDataList is accessible here)
  //   customerDataList.add(customer);
  //
  //
  //       notifyListeners();
  //       return {
  //         "CUSTOMER_ID": customerDetails!["CUSTOMER_ID"] as String?,
  //         "REGION": customerDetails!["REGION"] as String?,
  //       }; // Return both CUSTOMER_ID and REGION
  //     } else {
  //       customerDetails = null;
  //       errorMessage = "Customer not found.";
  //       print("No customer found with identifier: $id");
  //       notifyListeners();
  //       return null; // Return null if no customer found
  //     // }
  //   }
  //   // catch (e) {
  //   //   errorMessage = "Unable to fetch customer details.";
  //   //   print("Unable to fetch the customerDetails");
  //   //   notifyListeners();
  //   //   return null; // Return null on error
  //   // }
  // }
  void initRecentSearches() {
    loadRecentSearches();
  }

  // Save recent searches to shared preferences
  Future<void> saveRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> jsonList =
        recentSearches.map((search) => search.toJson()).toList();
    await prefs.setString('recent_searches', jsonEncode(jsonList));
    for (CustomerSearch i in recentSearches) {
      print(i.custId);
    }

    print(r"ecentSearches");
    print(
        r"/////////////////////////////////////////////////////////////////////////////////////////");
  }

// Load recent searches from shared preferences
  Future<void> loadRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    final String? searchesJson = prefs.getString('recent_searches');

    if (searchesJson != null) {
      final List<dynamic> jsonList = jsonDecode(searchesJson);
      recentSearches =
          jsonList.map((json) => CustomerSearch.fromJson(json)).toList();
      notifyListeners();
    }
  }

  void removeRecentSearch(int index) {
    recentSearches.removeAt(index);
    saveRecentSearches(); // Save after removing
    notifyListeners();
  }

  List<CustomerSearch> recentSearches = [];
  List<Map<String, dynamic>> _customerData = [];
  String errorMessage = '';
  Map<String, dynamic>? customerDetails;
  Map<String, dynamic>? customerDetailsForExistingCustomer;

  bool messageSavedBool = false;

  List<Map<String, dynamic>> get customerData => _customerData;

  // Future<Map<String, String?>?> fetchCustomerDetails(String id) async {
  //   try {
  //     print("Fetchinghjikbolp");
  //     print(id);
  //     print(searchController);
  //
  //     errorMessage = '';
  //     notifyListeners();
  //
  //     // First, try to find the customer by CUSTOMER_ID
  //     // var querySnapshot = await db.collection("CUSTOMERS").where("CUSTOMER_ID", isEqualTo: id).get();
  //
  //     // If no customer found by ID, try finding by phone number
  //     // if (querySnapshot.docs.isEmpty) {
  //     var   querySnapshot = await db.collection("CUSTOMERS").where("CUSTOMER_PHONE", isEqualTo: id).get();
  //     // }
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       Map<String, dynamic> data =
  //       querySnapshot.docs.first.data() as Map<String, dynamic>;
  //       customerDetails = data;
  //
  //       print("Customer found with ID: ${customerDetails!["CUSTOMER_ID"]}");
  //       // Create CustomerModel from the fetched data
  //       CustomerModel customer = CustomerModel(
  //         customerCategory: data['CUSTOMER_CATEGORY'] ?? '-',
  //         customerName: data['CUSTOMER_NAME'] ?? '-',
  //         bachelorStatus: data['BACHELOR'] ?? '-',
  //         customerPhone: data['CUSTOMER_PHONE'] ?? '-',
  //         customerWhatsapp: data['WHATSAPP_NUMBER'] ?? '-',
  //         customerEmail: data['EMAIL'] ?? '-',
  //         customerLatitude: _parseToNum(data['LATITUDE']),
  //         customerLongitude: _parseToNum(data['LONGITUDE']),
  //         customerStreet: data['STREET_NAME'] ?? '-',
  //         customerMainRoad: data['MAIN_ROAD'] ?? '-',
  //         customerLandmark: data['LANDMARK'] ?? '-',
  //         customerBuildingName: data['BUILDING_NAME'] ?? '-',
  //         customerBuildingNumber: _parseToNum(data['BUILDING_NUMBER']),
  //         customerRegion: data['REGION'] ?? '-',
  //         customerRoute: data['ROUTE_NUMBER'] ?? '-',
  //         customerDeliveryDay: data['DELIVERY_DAY'] ?? '-',
  //         customerFloor: _parseToNum(data['FLOOR']),
  //         customerRoomNo: _parseToNum(data['ROOM_NUMBER']),
  //         customerCurrentSupplier: data['CURRENT_SUPPLIER'] ?? '-',
  //         customerCurrentWeeklyConsumption: data['CURRENT_WEEKLY_CONSUMPTION'] ?? '-',
  //         customerRequiredBottleCount: _parseToNum(data['REQUIRED_BOTTLES']),
  //         customerBottlePrice: _parseToNum(data['BOTTLE_PRICE']),
  //         customerTypeOfDispenser: data['NUMBER_OF_DISPENSER'] ?? '-',
  //         customerDndStatus: data['DND_STATUS'] ?? '-',
  //         customerFollowupDate: (data['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
  //         customerId: id,
  //         customerStatus: data['CUSTOMER_STATUS'] ?? '-',
  //         addedById: data['ADDED_BY_ID'] ?? '-',
  //         addedByName: data['ADDED_BY_NAME'] ?? '-',
  //         addedByPhone: data['ADDED_BY_PHONE'] ?? '-',
  //         addedByDate: (data['ADDED_BY_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
  //         addedAdminType: data['ADDED_ADMIN_TYPE'] ?? '-',
  //         addedByDateMillis: data['ADDED_BY_DATE_MILLIS'] ?? 0,
  //       );
  //
  //       // If you need to add it to a list (assuming customerDataList is accessible here)
  //       customerDataList.add(customer);
  //       // ðŸ”½ Add to recentSearches
  //       CustomerSearch search = CustomerSearch(
  //         customer.customerId,
  //         customer.customerName,
  //         customer.customerPhone,
  //         customer.customerRegion,
  //         customer.customerMainRoad,
  //         customer.customerBuildingName,
  //         customer.customerBuildingNumber.toString(),
  //         customer.customerRoute,
  //         customer.customerFloor.toString(),
  //         customer.customerRoomNo.toString(),
  //         customer.customerDeliveryDay
  //
  //       );
  //
  //       // Add to start of the list (most recent first)
  //       recentSearches.insert(0, search);
  //
  //       // Remove duplicates by CUSTOMER_ID (optional)
  //       final seen = <String>{};
  //       recentSearches = recentSearches.where((entry) => seen.add(entry.custId)).toList();
  //
  //       // Keep only latest 3
  //       if (recentSearches.length > 3) {
  //         recentSearches = recentSearches.sublist(0, 3);
  //       }
  //       // Save to shared prefs
  //       await saveRecentSearches();
  //
  //
  //       notifyListeners();
  //       return {
  //         "CUSTOMER_ID": customerDetails!["CUSTOMER_ID"] as String?,
  //         "REGION": customerDetails!["REGION"] as String?,
  //       }; // Return both CUSTOMER_ID and REGION
  //     } else {
  //       customerDetails = null;
  //       errorMessage = "Customer not found.";
  //       print("No customer found with identifier: $id");
  //       notifyListeners();
  //       return null; // Return null if no customer found
  //     }
  //   }
  //   catch (e) {
  //     errorMessage = "Unable to fetch customer details: ${e.toString()}";
  //     print("Unable to fetch the customerDetails: ${e.toString()}");
  //     notifyListeners();
  //     return null; // Return null on error
  //   }
  // }
  //

  // Future<List<Map<String, dynamic>>?> fetchCustomerDetails(
  //     String phoneNumber) async {
  //   // try {
  //          errorMessage = '';
  //         notifyListeners();
  //
  //         // First, try to find the customer by CUSTOMER_ID
  //         // var querySnapshot = await db.collection("CUSTOMERS").where("CUSTOMER_ID", isEqualTo: id).get();
  //
  //         // If no customer found by ID, try finding by phone number
  //         // if (querySnapshot.docs.isEmpty) {
  //         var   querySnapshot = await db.collection("CUSTOMERS").where("CUSTOMER_PHONE", isEqualTo: phoneNumber).get();
  //         // }
  //
  //         if (querySnapshot.docs.isNotEmpty) {
  //           Map<String, dynamic> data =
  //           querySnapshot.docs.first.data() as Map<String, dynamic>;
  //           customerDetails = data;
  //
  //           print("Customer found with ID: ${customerDetails!["CUSTOMER_ID"]}");
  //           // Create CustomerModel from the fetched data
  //           CustomerModel2 customer = CustomerModel2(
  //             customerCategory: data['CUSTOMER_CATEGORY'] ?? '-',
  //             customerName: data['CUSTOMER_NAME'] ?? '-',
  //             bachelorStatus: data['BACHELOR'] ?? '-',
  //             customerPhone: data['CUSTOMER_PHONE_NUMBERS'] ?? '-',
  //             customerWhatsapp: data['WHATSAPP_NUMBER'] ?? '-',
  //             customerEmail: data['EMAIL'] ?? '-',
  //             customerLatitude: _parseToNum(data['LATITUDE'] ?? 0), // Default to 0 since LATITUDE is missing
  //             customerLongitude: _parseToNum(data['LONGITUDE'] ?? 0), // Default to 0 since LONGITUDE is missin
  //             customerStreet: data['STREET_NAME'] ?? '-',
  //             customerMainRoad: data['MAIN_ROAD'] ?? '-',
  //             customerLandmark: data['LANDMARK'] ?? '-',
  //             customerBuildingName: data['BUILDING_NAME'] ?? '-',
  //             customerBuildingNumber: data['BUILDING_NUMBER'],
  //             customerRegion: data['REGION'] ?? '-',
  //             customerRoute: data['ROUTE_NUMBER'] ?? '-',
  //             customerDeliveryDay: data['DELIVERY_DAY'] ?? '-',
  //             customerFloor: data['FLOOR'] ?? '-',
  //             customerRoomNo: data['ROOM_NUMBER'] ?? '-',
  //             customerCurrentSupplier: data['CURRENT_SUPPLIER'] ?? '-',
  //             customerCurrentWeeklyConsumption: data['CURRENT_WEEKLY_CONSUMPTION'] ?? '-',
  //             customerRequiredBottleCount: _parseToNum(data['REQUIRED_BOTTLES']??0),
  //             customerBottlePrice: data['CUSTOMER_PRICE'],
  //             customerTypeOfDispenser: data['NUMBER_OF_DISPENSER'] ?? '-',
  //             customerDndStatus: data['DND_STATUS'] ?? '-',
  //             customerFollowupDate: (data['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
  //             customerId: data['CUSTOMER_ID'],
  //             customerStatus: data['CUSTOMER_STATUS'] ?? '-',
  //             addedById: data['ADDED_BY_ID'] ?? '-',
  //             addedByName: data['ADDED_BY_NAME'] ?? '-',
  //             addedByPhone: data['ADDED_BY_PHONE'] ?? '-',
  //             addedByDate: (data['ADDED_BY_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
  //             addedAdminType: data['ADDED_ADMIN_TYPE'] ?? '-',
  //             addedByDateMillis: data['ADDED_BY_DATE_MILLIS'] ?? 0,
  //             customerMainNumber: data['CUSTOMER_PHONE'] ?? "",
  //
  //           );
  //
  //           // If you need to add it to a list (assuming customerDataList is accessible here)
  //           customerDataList.add(customer);
  //           // ðŸ”½ Add to recentSearches
  //           // CustomerSearch search = CustomerSearch(
  //           //   customer.customerId,
  //           //   customer.customerName,
  //           //   customer.customerPhone,
  //           //   customer.customerRegion,
  //           //   customer.customerMainRoad,
  //           //   customer.customerBuildingName,
  //           //   customer.customerBuildingNumber.toString(),
  //           //   customer.customerRoute,
  //           //   customer.customerFloor.toString(),
  //           //   customer.customerRoomNo.toString(),
  //           //   customer.customerDeliveryDay
  //           //
  //           // );
  //
  //           // Add to start of the list (most recent first)
  //           // recentSearches.insert(0, search);
  //
  //           // Remove duplicates by CUSTOMER_ID (optional)
  //           // final seen = <String>{};
  //           // recentSearches = recentSearches.where((entry) => seen.add(entry.customerPhone[0])).toList();
  //           //
  //           // // Keep only latest 3
  //           // if (recentSearches.length > 3) {
  //           //   recentSearches = recentSearches.sublist(0, 3);
  //           // }
  //           // // Save to shared prefs
  //           // await saveRecentSearches();
  //
  //
  //           notifyListeners();
  //           // return {
  //           //   "CUSTOMER_ID": customerDetails!["CUSTOMER_ID"] as String?,
  //           //   "REGION": customerDetails!["REGION"] as String?,
  //           // }; // Return both CUSTOMER_ID and REGION
  //         } else {
  //           customerDetails = null;
  //           errorMessage = "Customer not found.";
  //           print("No customer found with identifier: $phoneNumber");
  //           notifyListeners();
  //           return null; // Return null if no customer found
  //         }
  //       // }
  //       // catch (e) {
  //       //   errorMessage = "Unable to fetch customer details: ${e.toString()}";
  //       //   // print("Unable to fetch the customerDetails: ${e.toString()}");
  //       //   notifyListeners();
  //       //   return null; // Return null on error
  //       // }
  //     }

  // In-memory cache for customer lookups
  final Map<String, Map<String, dynamic>> _cachedCustomerPhoneMap = {};
  final Map<String, Map<String, dynamic>> _cachedCustomerIdMap = {};

  Future<List<Map<String, dynamic>>?> fetchCustomerDetails(
      String phoneNumber, {bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerDetails',
    );
    try {
      errorMessage = '';
      notifyListeners();

      if (!forceRefresh && _cachedCustomerPhoneMap.containsKey(phoneNumber)) {
        log("⚡ [CACHE HIT] Returning cached customer details for phone: $phoneNumber");
        customerDetails = _cachedCustomerPhoneMap[phoneNumber];
        session.end();
        notifyListeners();
        return [
          {
            "CUSTOMER_ID": customerDetails?['CUSTOMER_ID']?.toString(),
            "REGION": customerDetails?['REGION']?.toString(),
          }
        ];
      }

      var querySnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_PHONE", isEqualTo: phoneNumber)
          .get();
      session.trackRead("CUSTOMERS", "get", querySnapshot.docs.length);

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, dynamic> data =
            querySnapshot.docs.first.data() as Map<String, dynamic>;
        customerDetails = data;
        _cachedCustomerPhoneMap[phoneNumber] = data;

        // Debug: Log the entire data map
        print("Firestore data: $data");

        CustomerModel2 customer = CustomerModel2(
          customerCode: data['CUSTOMER_CODE'] ?? '-',
          customerCategory: data['CUSTOMER_CATEGORY']?.toString() ?? '-',
          customerName: data['CUSTOMER_NAME']?.toString() ?? '-',
          bachelorStatus: data['BACHELOR']?.toString() ?? '-',
          customerPhone: data['CUSTOMER_PHONE_NUMBERS'] ?? [],
          customerWhatsapp: data['WHATSAPP_NUMBER']?.toString() ?? '-',
          customerEmail: data['EMAIL']?.toString() ?? '-',
          customerLatitude: _parseToNum(data['LATITUDE'] ?? 0),
          // Default to 0 since LATITUDE is missing
          customerLongitude: _parseToNum(data['LONGITUDE'] ?? 0),
          // Default to 0 since LONGITUDE is missing
          customerStreet: data['STREET_NAME']?.toString() ?? '-',
          customerMainRoad: data['MAIN_ROAD']?.toString() ?? '-',
          customerLocation:
              (data['BUILDING_LOCATION']?.toString().trim().isNotEmpty ?? false)
                  ? data['BUILDING_LOCATION'].toString().trim()
                  : (data['LOCATION']?.toString().trim().isNotEmpty ?? false)
                      ? data['LOCATION'].toString().trim()
                      : '-',
          customerLandmark: data['LANDMARK']?.toString() ?? '-',
          customerBuildingName: data['BUILDING_NAME']?.toString() ?? '-',
          customerBuildingNumber: data['BUILDING_NUMBER']?.toString() ?? '-',
          // Convert to String
          customerRegion: data['REGION']?.toString() ?? '-',
          customerRoute: data['ROUTE_NUMBER']?.toString() ?? '-',
          customerDeliveryDay: data['DELIVERY_DAY'] ?? [],
          customerFloor: data['FLOOR']?.toString() ?? '-',
          customerRoomNo: data['ROOM_NUMBER']?.toString() ?? '-',
          customerCurrentSupplier: data['CURRENT_SUPPLIER']?.toString() ?? '-',
          customerCurrentWeeklyConsumption:
              data['CURRENT_WEEKLY_CONSUMPTION']?.toString() ?? '-',
          customerRequiredBottleCount:
              _parseToNum(data['REQUIRED_BOTTLES'] ?? 0),
          customerBottlePrice: data['CUSTOMER_PRICE'] ?? '-',
          // Convert to String
          customerTypeOfDispenser:
              data['NUMBER_OF_DISPENSER']?.toString() ?? '-',
          customerDndStatus: data['DND_STATUS']?.toString() ?? '-',
          customerFollowupDate:
              (data['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ??
                  DateTime.now(),
          customerId: data['CUSTOMER_ID']?.toString() ?? '-',
          // Convert to String
          customerStatus: data['CUSTOMER_STATUS']?.toString() ?? '-',
          addedById: data['ADDED_BY_ID']?.toString() ?? '-',
          addedByName: data['ADDED_BY_NAME']?.toString() ?? '-',
          addedByPhone: data['ADDED_BY_PHONE']?.toString() ?? '-',
          addedByDate:
              (data['ADDED_BY_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
          addedAdminType: data['ADDED_ADMIN_TYPE']?.toString() ?? '-',
          addedByDateMillis: data['ADDED_BY_DATE_MILLIS'] is int
              ? data['ADDED_BY_DATE_MILLIS']
              : 0,
          customerMainNumber: data['CUSTOMER_PHONE']?.toString() ?? '',
        );

        customerDataList.add(customer);
        notifyListeners();
        return [
          {
            "CUSTOMER_ID": data['CUSTOMER_ID']?.toString(),
            "REGION": data['REGION']?.toString(),
          }
        ];
      } else {
        customerDetails = null;
        errorMessage = "Customer not found.";
        print("No customer found with identifier: $phoneNumber");
        notifyListeners();
        return null;
      }
    } catch (e) {
      errorMessage = "Unable to fetch customer details: ${e.toString()}";
      print("Error fetching customer details: ${e.toString()}");
      notifyListeners();
      return null;
    } finally {
      session.end();
    }
  }

  Future<List<Map<String, dynamic>>?> fetchCustomerDetailsForExistingCusNew(
      String cusID, {bool forceRefresh = false}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerDetailsForExistingCusNew',
    );
    errorMessage = '';
    notifyListeners();

    try {
      if (!forceRefresh && _cachedCustomerIdMap.containsKey(cusID)) {
        log("⚡ [CACHE HIT] Returning cached customer details for cusID: $cusID");
        customerDetailsForExistingCustomer = _cachedCustomerIdMap[cusID];
        tempRemarkController.text =
            customerDetailsForExistingCustomer?["CUSTOMER_COMMON_REMARK"] ?? "";
        remarkSavedBool = tempRemarkController.text.isNotEmpty;
        session.end();
        notifyListeners();
        return [
          {
            "CUSTOMER_ID": customerDetailsForExistingCustomer?['CUSTOMER_ID']?.toString(),
            "REGION": customerDetailsForExistingCustomer?['REGION']?.toString(),
          }
        ];
      }

      final querySnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_ID", isEqualTo: cusID)
          .get();
      session.trackRead('CUSTOMERS', 'get', querySnapshot.docs.length);
      if (querySnapshot.docs.isNotEmpty) {
        final data = querySnapshot.docs.first.data() as Map<String, dynamic>;
        customerDetailsForExistingCustomer = data;
        _cachedCustomerIdMap[cusID] = data;
        tempRemarkController.text = data["CUSTOMER_COMMON_REMARK"] ?? "";
        remarkSavedBool = tempRemarkController.text.isNotEmpty;
        final customer = CustomerModel3(
          customerPhones: data['CUSTOMER_PHONE_NUMBERS'] ?? [],
          customerWhatsapp:
              data['WHATSAPP_NUMBER'] ?? data['CUSTOMER_WHATSAP'] ?? "",
          customerEmail: data['EMAIL'] ?? '-',
          customerFloor: (data['FLOOR']?.toString() ?? '-'),
          customerRoomNo: data['ROOM_NUMBER'] ?? '-',
        );
        customerDataListForExistingCustomerNew.add(customer);
        notifyListeners();
        return [data];
      } else {
        customerDetailsForExistingCustomer = null;
        errorMessage = "Customer not found.";
        notifyListeners();
        return null;
      }
    } catch (e) {
      errorMessage = "Error fetching customer details: $e";
      notifyListeners();
      return null;
    } finally {
      session.end();
      notifyListeners();
    }
  }

  /// Reusable function to fetch coupons from CUSTOMERS/{customerId}/COUPONS subcollection
  Future<Map<String, dynamic>> fetchCouponsForCustomer(String customerId,
      {String collectionName = "CUSTOMERS"}) async {
    if (customerId.isEmpty) return {};
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCouponsForCustomer',
    );
    try {
      final couponSnapshot = await db
          .collection(collectionName)
          .doc(customerId)
          .collection('COUPONS')
          .get();
      session.trackRead('COUPONS', 'get', couponSnapshot.docs.length);
      if (couponSnapshot.docs.isNotEmpty) {
        Map<String, dynamic> couponsMap = {};
        for (var doc in couponSnapshot.docs) {
          couponsMap[doc.id] = CouponModel.fromJson(doc.data());
        }
        return couponsMap;
      }
    } catch (e) {
      log("Error fetching coupons for $collectionName $customerId: $e");
    } finally {
      session.end();
    }
    return {};
  }

  Future<List<Map<String, dynamic>>?> fetchCustomerDetailsForExistingCus(
      String cusID,
      {String collectionName = "CUSTOMERS"}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerDetailsForExistingCus',
    );
    try {
      errorMessage = '';
      notifyListeners();

      final idField = (collectionName == "ENQUIRIES" &&
              cusID.toUpperCase().startsWith("EN"))
          ? "ENQUIRY_ID"
          : "CUSTOMER_ID";
      var querySnapshot = await db
          .collection(collectionName)
          .where(idField, isEqualTo: cusID)
          .get();
      session.trackRead(collectionName, 'get', querySnapshot.docs.length);

      if (querySnapshot.docs.isEmpty) {
        final fallbackCollection =
            collectionName == "CUSTOMERS" ? "ENQUIRIES" : "CUSTOMERS";
        final fallbackIdField = (fallbackCollection == "ENQUIRIES" &&
                cusID.toUpperCase().startsWith("EN"))
            ? "ENQUIRY_ID"
            : "CUSTOMER_ID";
        print(
            "⚠️ Not found in $collectionName. Trying fallback collection: $fallbackCollection");
        var fallbackSnapshot = await db
            .collection(fallbackCollection)
            .where(fallbackIdField, isEqualTo: cusID)
            .get();
        session.trackRead(fallbackCollection, 'get', fallbackSnapshot.docs.length);
        if (fallbackSnapshot.docs.isNotEmpty) {
          querySnapshot = fallbackSnapshot;
          collectionName = fallbackCollection;
        }
      }

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, dynamic> data =
            querySnapshot.docs.first.data() as Map<String, dynamic>;
        customerDetailsForExistingCustomer = data;
        tempRemarkController.text = data["CUSTOMER_COMMON_REMARK"] ?? "";
        remarkSavedBool = tempRemarkController.text.isNotEmpty;
        isEnableRemarkFeild = !remarkSavedBool;
        print(
            "Customer found in $collectionName with ID: ${customerDetailsForExistingCustomer!["CUSTOMER_ID"] ?? customerDetailsForExistingCustomer!["ENQUIRY_ID"]}");

        // Clear and fetch coupons from subcollection
        couponData = {};
        final customerId =
            (data['CUSTOMER_ID'] ?? data['ENQUIRY_ID'])?.toString() ?? '';
        couponData = await fetchCouponsForCustomer(customerId,
            collectionName: collectionName);

        CustomerModel2 customer = CustomerModel2(
          customerCategory: data['CUSTOMER_CATEGORY'] ?? '-',
          customerName: data['CUSTOMER_NAME'] ?? '-',
          bachelorStatus: data['BACHELOR'] ?? '-',
          customerPhone: data['CUSTOMER_PHONE_NUMBERS'] ?? [],
          customerCode: data["CUSTOMER_CODE"]?.toString(),
          customerWhatsapp: data['WHATSAPP_NUMBER']?.toString() ??
              data['CUSTOMER_WHATSAP']?.toString() ??
              "",

          customerEmail: data['EMAIL'] ?? '-',

          // 🔥 FIXED numeric conversions
          customerLatitude: toDouble(data['LATITUDE']),
          customerLongitude: toDouble(data['LONGITUDE']),
          customerRequiredBottleCount: toNum(data['REQUIRED_BOTTLES']),
          customerBottlePrice: toNum(data['BOTTLE_PRICE']),
          addedByDateMillis: toNum(data['ADDED_BY_DATE_MILLIS']),

          customerStreet: data['STREET_NAME'] ?? '-',
          customerMainRoad: data['MAIN_ROAD'] ?? '-',
          customerLocation:
              (data['BUILDING_LOCATION']?.toString().trim().isNotEmpty ?? false)
                  ? data['BUILDING_LOCATION'].toString().trim()
                  : (data['LOCATION']?.toString().trim().isNotEmpty ?? false)
                      ? data['LOCATION'].toString().trim()
                      : '-',
          customerLandmark: data['LANDMARK'] ?? '-',
          customerBuildingName: data['BUILDING_NAME'] ?? '-',
          customerBuildingNumber: data['BUILDING_NUMBER']?.toString() ?? '-',
          customerRegion: data['REGION'] ?? '-',
          customerRoute: data['ROUTE_NUMBER']?.toString() ?? '-',
          customerDeliveryDay: data['DELIVERY_DAY'] == null
              ? []
              : data['DELIVERY_DAY'] is List
                  ? data['DELIVERY_DAY']
                  : [data['DELIVERY_DAY'].toString()],
          customerFloor: data['FLOOR']?.toString() ?? '-',
          customerRoomNo: data['ROOM_NUMBER']?.toString() ?? '-',
          customerCurrentSupplier: data['CURRENT_SUPPLIER'] ?? '-',
          customerCurrentWeeklyConsumption:
              data['CURRENT_WEEKLY_CONSUMPTION']?.toString() ?? "0",
          customerTypeOfDispenser:
              data['NUMBER_OF_DISPENSER']?.toString() ?? '-',
          customerDndStatus: data['DND_STATUS'] ?? '-',

          customerFollowupDate:
              (data['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ??
                  DateTime.now(),

          customerId:
              (data['CUSTOMER_ID'] ?? data['ENQUIRY_ID'])?.toString() ?? '-',
          customerStatus:
              (data['CUSTOMER_STATUS'] ?? data['ENQUIRY_STATUS'])?.toString() ??
                  '-',
          addedById: data['ADDED_BY_ID']?.toString() ?? '-',
          addedByName: data['ADDED_BY_NAME']?.toString() ?? '-',
          addedByPhone: data['ADDED_BY_PHONE']?.toString() ?? '-',
          addedByDate: data['ADDED_BY_DATE'] == null
              ? DateTime.now()
              : data['ADDED_BY_DATE'] is Timestamp
                  ? (data['ADDED_BY_DATE'] as Timestamp).toDate()
                  : DateTime.tryParse(data['ADDED_BY_DATE'].toString()) ??
                      DateTime.now(),
          addedAdminType: data['ADDED_ADMIN_TYPE']?.toString() ?? '-',
          customerMainNumber: data['CUSTOMER_PHONE']?.toString() ?? "",
        );

        print(
            "Customer found with IDadddddddd: ${customerDetailsForExistingCustomer!["CUSTOMER_ID"] ?? customerDetailsForExistingCustomer!["ENQUIRY_ID"]}");

        customerDataListForExistingCustomer.add(customer);

        // ðŸ”½ Add to recentSearches
        print("reached here1111");

        CustomerSearch search = CustomerSearch(
          customer.customerId,
          customer.customerName,
          customer.customerMainNumber ?? "",
          customer.customerRegion,
          customer.customerLocation,
          customer.customerBuildingName,
          customer.customerBuildingNumber,
          // Already a String
          customer.customerRoute,
          customer.customerFloor,
          // Already a String
          customer.customerRoomNo,
          customer.customerDeliveryDay,
          customer.customerCode,
        );
        print("reached here");

        // Add to start of the list (most recent first)
        recentSearches.insert(0, search);

        print(recentSearches.length.toString() +
            "asdasdasdasaaaaaassdiuokjbuftydyd");

        // Remove duplicates by CUSTOMER_ID (o  ptional)
// Remove duplicates by CUSTOMER_ID
        final seen = <String>{};
        recentSearches =
            recentSearches.where((entry) => seen.add(entry.custId)).toList();

        // Keep only latest 3
        if (recentSearches.length > 10) {
          recentSearches = recentSearches.sublist(0, 10);
        }

        // Save to shared prefs
        await saveRecentSearches();

        notifyListeners();
      } else {
        customerDetailsForExistingCustomer = null;
        errorMessage = "Customer not found.";
        notifyListeners();
        return null;
      }
    } catch (e) {
      errorMessage = "Unable to fetch customer details: ${e.toString()}";
      print(
          "Unable to fetch the customerDetailssssssssssssssssssss: ${e.toString()}");
      notifyListeners();
      return null; // Return null on error
    } finally {
      session.end();
    }
  }

  num toNum(dynamic v) {
    if (v == null) return 0;
    if (v is num) return v;
    if (v is String) return num.tryParse(v) ?? 0;
    return 0;
  }

  double toDouble(dynamic v) {
    if (v == null) return 0.0;
    if (v is double) return v;
    if (v is int) return v.toDouble();
    if (v is String) return double.tryParse(v) ?? 0.0;
    return 0.0;
  }

  int _selectedIndexForNewStructure = 0;

  // Selected action index for Call/WhatsApp/Mail/App/Other
  int _selectedActionIndex = 0; // Default to Call (index 0)

  int get selectedActionIndex => _selectedActionIndex;

  // Get the selected action label (Call, WhatsApp, Mail, App, Other)
  String get selectedActionLabel {
    switch (_selectedActionIndex) {
      case 0:
        return 'Call';
      case 1:
        return 'WhatsApp';
      case 2:
        return 'Mail';
      case 3:
        return 'App';
      case 4:
        return 'Other';
      default:
        return 'Call';
    }
  }

  // Check if a specific action is selected
  bool isActionSelected(String actionName) {
    return selectedActionLabel.toLowerCase() == actionName.toLowerCase();
  }

  void setSelectedActionIndex(int index) {
    _selectedActionIndex = index;
    notifyListeners();
  }

  int get selectedIndexForNewStructure => _selectedIndexNewStructure;

  int get selectedIndexForUserTabs => _selectedIndexNewStructureForSelectionTab;

  void changeTab(int index) {
    _selectedIndexNewStructure = index;
    notifyListeners();
  }

  List<Map<String, dynamic>> customerDataForNewStructireHome = [];
  int _selectedIndexNewStructure =
      -1; // Track the index of the selected customer (-1 for none)
  int _selectedIndexNewStructureForSelectionTab =
      -1; // Track the index of the selected customer (-1 for none)

  List<Map<String, dynamic>> get customerDataForNewStructire => _customerData;

  int get selectedIndex => _selectedIndexNewStructure;

  void setSelectedIndex(int index) {
    _selectedIndexNewStructure = index;
    notifyListeners();
  }

  String selectedCustomerIDForNewStructure = "";
  String selectedCustomerRegionForNewStructure = "";

  // Setter for selected index
  void setSelectedIndexNewStructure(int index) {
    if (index >= 0 && index < customerDataForNewStructireHome.length) {
      _selectedIndexNewStructureForSelectionTab = index;
      selectedCustomerRegionForNewStructure =
          customerDataForNewStructireHome[index]['REGION'] ?? '';
      selectedCustomerIDForNewStructure =
          customerDataForNewStructireHome[index]['CUSTOMER_ID'] ?? '';
    } else {
      _selectedIndexNewStructureForSelectionTab = -1;
      selectedCustomerRegionForNewStructure = "";
      selectedCustomerIDForNewStructure = "";
    }

    notifyListeners(); // Notify UI to rebuild
  }

  void clearCustomerSearchData() {
    customerDataForNewStructireHome.clear();
    _selectedIndexNewStructureForSelectionTab = -1;
    selectedCustomerIDForNewStructure = "";
    selectedCustomerRegionForNewStructure = "";
    notifyListeners();
  }

  // Existing fetch method
  // Future<List<Map<String, dynamic>>?> fetchCustomerDetailsNewStructure(
  //     String phoneNumber,BuildContext context) async {
  //   final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
  //
  //   try {
  //     errorMessage = '';
  //     notifyListeners();
  //
  //     var querySnapshot = await db.collection("CUSTOMERS").where(
  //         "CUSTOMER_PHONE_NUMBERS", arrayContains:   phoneNumber).get();
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       print("sadasdads");
  //       customerDataForNewStructireHome =
  //           querySnapshot.docs.map((doc) => doc.data() as Map<String, dynamic>)
  //               .toList();
  //       setSelectedIndexNewStructure(0); // Set the first index as selected
  //
  //       // Set selectedCustomerID to the CUSTOMER_ID of the first customer
  //       if (customerDataForNewStructireHome.isNotEmpty) {
  //         pro.selectedCustomerID = customerDataForNewStructireHome[0]['CUSTOMER_ID'] ?? '';
  //         pro.selectedCustomerRegion = customerDataForNewStructireHome[0]['REGION'] ?? '';
  //         print(customerDataForNewStructireHome[0]['CUSTOMER_PHONE'] );
  //         print("customer phone number");
  //        fetchCustomerDetailsForExistingCus(pro.selectedCustomerID);
  //
  //         print("Selected Customer ID: ${pro.selectedCustomerID}");
  //       } else {
  //         pro.selectedCustomerID = '';
  //         print("No customers found in the list.");
  //       }
  //
  //       notifyListeners();
  //       return customerDataForNewStructireHome;
  //     } else {
  //       customerDataForNewStructireHome = [];
  //       errorMessage = "No customer found.";
  //       print(errorMessage);
  //       setSelectedIndexNewStructure(-1); // Reset selection if no data
  //       notifyListeners();
  //       return null;
  //     }
  //   } catch (e) {
  //     errorMessage = "Unable to fetch customer details: ${e.toString()}";
  //     print(errorMessage);
  //     this.setSelectedIndexNewStructure(-1); // Reset selection on error
  //     notifyListeners();
  //     return null;
  //   }
  // }
  bool isLoadingCustomerData = false;

//   Future<List<Map<String, dynamic>>?> fetchCustomerDetailsNewStructure(
//       String phoneNumber, BuildContext context) async {
//     final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
//
//     try {
//       errorMessage = '';
//       isLoadingCustomerData = true;
//       notifyListeners();
//
//       // Query for customers with matching phone number
//       var querySnapshot = await db
//           .collection("CUSTOMERS")
//           .where("CUSTOMER_PHONE_NUMBERS", arrayContains: phoneNumber)
//           .get();
//
//       // Initialize customerDataForNewStructireHome
//       customerDataForNewStructireHome = [];
//       Set<String> existingDocIds = {};
//
//       // Add matching customers from phone number query and track document IDs
//       if (querySnapshot.docs.isNotEmpty) {
//         customerDataForNewStructireHome = querySnapshot.docs
//             .map((doc) {
//           // print(doc.id + "sadadsadsasads");
//           existingDocIds.add(doc.id);
//           return doc.data() as Map<String, dynamic>;
//         })
//             .toList();
//       }
//
//       // Check for additional customers where CONNECTION_IDS contains any CUSTOMER_ID
//       if (customerDataForNewStructireHome.isNotEmpty) {
//         List<String> customerIds = customerDataForNewStructireHome
//             .map((customer) => customer['CUSTOMER_ID']?.toString() ?? '')
//             .where((id) => id.isNotEmpty)
//             .toList();
//         print(customerIds);
//         print("customerIds");
//
//         if (customerIds.isNotEmpty) {
//           // Split customerIds into chunks of 10 due to Firestore's whereIn/arrayContainsAny limit
//           for (var i = 0; i < customerIds.length; i += 10) {
//             var chunk = customerIds.sublist(
//                 i, i + 10 > customerIds.length ? customerIds.length : i + 10);
//
//             // Query for customers where CONNECTION_IDS contains any CUSTOMER_ID
//             var connectionIdsQuerySnapshot = await db
//                 .collection("CUSTOMERS")
//                 .where("CONNECTION_IDS", arrayContainsAny: chunk)
//                 .get();
//
//             // Add customers from CONNECTION_IDS query, excluding existing doc IDs
//             if (connectionIdsQuerySnapshot.docs.isNotEmpty) {
//               customerDataForNewStructireHome.addAll(
//                 connectionIdsQuerySnapshot.docs
//                     .where((doc) => !existingDocIds.contains(doc.id))
//                     .map((doc) {
//                   existingDocIds.add(doc.id);
//                   return doc.data() as Map<String, dynamic>;
//                 }),
//               );
//             }
//           }
//         }
//       }
//
//       // Process the combined customer data
//       if (customerDataForNewStructireHome.isNotEmpty) {
//         setSelectedIndexNewStructure(0); // Set the first index as selected
//         pro.selectedCustomerID = customerDataForNewStructireHome[0]['CUSTOMER_ID'] ?? '';
//         pro.selectedCustomerRegion =
//             customerDataForNewStructireHome[0]['REGION'] ?? '';
//
//         fetchCustomerDetailsForExistingCus(pro.selectedCustomerID);
//       } else {
//         pro.selectedCustomerID = '';
//         print("No customers found in the list.");
//         setSelectedIndexNewStructure(-1); // Reset selection if no data
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             backgroundColor: Colors.red,
//             content: Text('No customers found for the provided data.'),
//             duration: Duration(seconds: 3),
//           ),
//         );
//       }
// print(customerDataForNewStructireHome.length.toString()+"heya sdiasdiaisdiasdi1111111111111111");
//       notifyListeners();
//       return customerDataForNewStructireHome;
//     } catch (e) {
//       errorMessage = "Unable to fetch customer details: ${e.toString()}";
//       print(errorMessage);
//       setSelectedIndexNewStructure(-1); // Reset selection on error
//       notifyListeners();
//       return null;
//     }finally {
//       isLoadingCustomerData = false; // Stop loader
//       notifyListeners();
//     }
//   }
  Map<String, dynamic> couponData = {};
  Future<List<Map<String, dynamic>>?> fetchCustomerDetailsNewStructure(
      String phoneNumber, BuildContext context,
      {String collectionName = "CUSTOMERS",
      bool navigateOnEmpty = true}) async {
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerDetailsNewStructure',
    );
    print(
        "🚀 fetchCustomerDetailsNewStructure Entry: input=$phoneNumber, collection=$collectionName");
    try {
      errorMessage = '';
      isLoadingCustomerData = true;
      navLoginLoading(true);

      notifyListeners();

      // var queryDoc = await db
      //     .collection("CUSTOMERS");
      // .where("CUSTOMER_PHONE_NUMBERS", arrayContains: phoneNumber)
      // .get();

      final cleanedPhone = phoneNumber.replaceAll(RegExp(r'\D'), '');
      final isPhone = RegExp(r'^\d{5,15}$').hasMatch(cleanedPhone);

      customerDataForNewStructireHome = [];
      Set<String> existingDocIds = {};
      var querySnapshot;

      // First, try searching by phone number if it matches phone pattern
      if (isPhone) {
        print("h342322323 - Searching by phone number in $collectionName");

        String dialCode = "+971";
        String rawDialCode = "971";
        String baseNumber = cleanedPhone;
        if (baseNumber.startsWith(rawDialCode)) {
          baseNumber = baseNumber.substring(rawDialCode.length);
        }

        String variationWithZero =
            baseNumber.startsWith('0') ? baseNumber : '0' + baseNumber;
        String variationWithoutZero =
            baseNumber.startsWith('0') ? baseNumber.substring(1) : baseNumber;

        List<String> variations = [
          phoneNumber,
          cleanedPhone,
          '+' + cleanedPhone,
          dialCode + variationWithZero,
          dialCode + variationWithoutZero,
          variationWithZero,
          variationWithoutZero,
        ];
        variations = variations.where((e) => e.isNotEmpty).toSet().toList();
        print("Search phone variations: $variations");

        querySnapshot = await db
            .collection(collectionName)
            .where("CUSTOMER_PHONE_NUMBERS", arrayContainsAny: variations)
            .get();
        session.trackRead(collectionName, 'get', querySnapshot.docs.length);

        print("here111111111233333");
        if (querySnapshot.docs.isNotEmpty) {
          print("here2222222s - Found results by phone");

          customerDataForNewStructireHome = querySnapshot.docs
              .map((doc) {
                var data = Map<String, dynamic>.from(doc.data() as Map);
                existingDocIds.add(doc.id);
                return data;
              })
              .whereType<Map<String, dynamic>>()
              .toList();

          // Fetch coupons from subcollection for each customer found by phone
          for (var customerMap in customerDataForNewStructireHome) {
            final custId = customerMap['CUSTOMER_ID']?.toString() ?? '';
            customerMap['COUPONS'] = await fetchCouponsForCustomer(custId,
                collectionName: collectionName);
          }
        }
      }

      // If no results from phone search (or not a phone pattern), try customer ID search
      if (customerDataForNewStructireHome.isEmpty) {
        final idField = (collectionName == "ENQUIRIES" &&
                phoneNumber.toUpperCase().startsWith("EN"))
            ? "ENQUIRY_ID"
            : "CUSTOMER_ID";
        print("hii1111 - Searching by ID ($idField) in $collectionName");

        List<String> idQueries = [phoneNumber.toUpperCase()];
        if (phoneNumber.startsWith('+')) {
          idQueries.add(phoneNumber.substring(1));
          if (phoneNumber.startsWith('+971')) {
            idQueries.add(phoneNumber.substring(4));
          } else if (phoneNumber.startsWith('+91')) {
            idQueries.add(phoneNumber.substring(3));
          }
        }
        idQueries = idQueries.where((e) => e.isNotEmpty).toSet().toList();

        querySnapshot = await db
            .collection(collectionName)
            .where(idField, whereIn: idQueries)
            .get();
        session.trackRead(collectionName, 'get', querySnapshot.docs.length);

        print("here1111111144444");
        if (querySnapshot.docs.isNotEmpty) {
          print("here2222222s - Found results by ID");

          customerDataForNewStructireHome = querySnapshot.docs
              .map((doc) {
                var data = Map<String, dynamic>.from(doc.data() as Map);
                existingDocIds.add(doc.id);
                return data;
              })
              .whereType<Map<String, dynamic>>()
              .toList();

          print(
              "🔍 ID Search returned: ${customerDataForNewStructireHome.length} items");
          // Fetch coupons from subcollection for each customer found by ID
          for (var customerMap in customerDataForNewStructireHome) {
            final custId =
                (customerMap['CUSTOMER_ID'] ?? customerMap['ENQUIRY_ID'])
                        ?.toString() ??
                    '';
            print(
                "🔍 Fetching coupons for ID search item: $custId in $collectionName");
            customerMap['COUPONS'] = await fetchCouponsForCustomer(custId,
                collectionName: collectionName);
            print(
                "🔍 Coupons fetched successfully for ID search item: $custId");
          }
        }
      }
      if (customerDataForNewStructireHome.isEmpty) {
        print("hii1111 - Searching by Customer Code in $collectionName");

        List<String> codeQueries = [phoneNumber.toUpperCase()];
        if (phoneNumber.startsWith('+')) {
          codeQueries.add(phoneNumber.substring(1));
          if (phoneNumber.startsWith('+971')) {
            codeQueries.add(phoneNumber.substring(4));
          } else if (phoneNumber.startsWith('+91')) {
            codeQueries.add(phoneNumber.substring(3));
          }
        }
        codeQueries = codeQueries.where((e) => e.isNotEmpty).toSet().toList();

        querySnapshot = await db
            .collection(collectionName)
            .where("CUSTOMER_CODE", whereIn: codeQueries)
            .get();
        session.trackRead(collectionName, 'get', querySnapshot.docs.length);

        print("here1111111155555");
        if (querySnapshot.docs.isNotEmpty) {
          print("here2222222s - Found results by customer code");

          customerDataForNewStructireHome = querySnapshot.docs
              .map((doc) {
                var data = Map<String, dynamic>.from(doc.data() as Map);
                existingDocIds.add(doc.id);
                return data;
              })
              .whereType<Map<String, dynamic>>()
              .toList();

          // Fetch coupons from subcollection for each customer found by ID
          for (var customerMap in customerDataForNewStructireHome) {
            final custId = customerMap['CUSTOMER_ID']?.toString() ?? '';
            customerMap['COUPONS'] = await fetchCouponsForCustomer(custId,
                collectionName: collectionName);
          }
        }
      }
      // If still no results, try the other collection as fallback
      if (customerDataForNewStructireHome.isEmpty) {
        final fallbackCollection =
            collectionName == "CUSTOMERS" ? "ENQUIRIES" : "CUSTOMERS";
        print(
            "⚠️ Not found in $collectionName. Trying fallback collection: $fallbackCollection");

        final cleanedPhone = phoneNumber.replaceAll(RegExp(r'\D'), '');
        final isPhone = RegExp(r'^\d{5,15}$').hasMatch(cleanedPhone);
        if (isPhone) {
          String dialCode = "+971";
          String rawDialCode = "971";
          String baseNumber = cleanedPhone;
          if (baseNumber.startsWith(rawDialCode)) {
            baseNumber = baseNumber.substring(rawDialCode.length);
          }

          String variationWithZero =
              baseNumber.startsWith('0') ? baseNumber : '0' + baseNumber;
          String variationWithoutZero =
              baseNumber.startsWith('0') ? baseNumber.substring(1) : baseNumber;

          List<String> variations = [
            phoneNumber,
            cleanedPhone,
            '+' + cleanedPhone,
            dialCode + variationWithZero,
            dialCode + variationWithoutZero,
            variationWithZero,
            variationWithoutZero,
          ];
          variations = variations.where((e) => e.isNotEmpty).toSet().toList();
          print("Fallback search phone variations: $variations");

          querySnapshot = await db
              .collection(fallbackCollection)
              .where("CUSTOMER_PHONE_NUMBERS", arrayContainsAny: variations)
              .get();
          session.trackRead(fallbackCollection, 'get', querySnapshot.docs.length);
          if (querySnapshot.docs.isNotEmpty) {
            customerDataForNewStructireHome = querySnapshot.docs
                .map((doc) => Map<String, dynamic>.from(doc.data() as Map))
                .whereType<Map<String, dynamic>>()
                .toList();
          }
        }

        if (customerDataForNewStructireHome.isEmpty) {
          final idField = (fallbackCollection == "ENQUIRIES" &&
                  phoneNumber.toUpperCase().startsWith("EN"))
              ? "ENQUIRY_ID"
              : "CUSTOMER_ID";
          querySnapshot = await db
              .collection(fallbackCollection)
              .where(idField, isEqualTo: phoneNumber.toUpperCase())
              .get();
          session.trackRead(fallbackCollection, 'get', querySnapshot.docs.length);
          if (querySnapshot.docs.isNotEmpty) {
            customerDataForNewStructireHome = querySnapshot.docs
                .map((doc) => Map<String, dynamic>.from(doc.data() as Map))
                .whereType<Map<String, dynamic>>()
                .toList();
          }
        }

        if (customerDataForNewStructireHome.isEmpty) {
          querySnapshot = await db
              .collection(fallbackCollection)
              .where("CUSTOMER_CODE", isEqualTo: phoneNumber.toUpperCase())
              .get();
          session.trackRead(fallbackCollection, 'get', querySnapshot.docs.length);
          if (querySnapshot.docs.isNotEmpty) {
            customerDataForNewStructireHome = querySnapshot.docs
                .map((doc) => Map<String, dynamic>.from(doc.data() as Map))
                .whereType<Map<String, dynamic>>()
                .toList();
          }
        }

        if (customerDataForNewStructireHome.isNotEmpty) {
          collectionName = fallbackCollection;
          // Fetch coupons from subcollection for fallback
          for (var customerMap in customerDataForNewStructireHome) {
            final custId =
                (customerMap['CUSTOMER_ID'] ?? customerMap['ENQUIRY_ID'])
                        ?.toString() ??
                    '';
            customerMap['COUPONS'] = await fetchCouponsForCustomer(custId,
                collectionName: collectionName);
          }
        }
      }

      // If still no results, show advanced search
      if (customerDataForNewStructireHome.isEmpty && navigateOnEmpty) {
        loadMoreCount = 10;
        callNext(const AdvancedSearch(), context);
      }

      if (customerDataForNewStructireHome.isNotEmpty) {
        List<String> customerIds = customerDataForNewStructireHome
            .map((customer) => customer['CUSTOMER_ID']?.toString() ?? '')
            .where((id) => id.isNotEmpty)
            .toList();

        for (var i = 0; i < customerIds.length; i += 10) {
          var chunk = customerIds.sublist(
              i, i + 10 > customerIds.length ? customerIds.length : i + 10);

          var connectionIdsQuerySnapshot = await db
              .collection(collectionName)
              .where("CONNECTION_IDS", arrayContainsAny: chunk)
              .get();
          session.trackRead(collectionName, 'get', connectionIdsQuerySnapshot.docs.length);

          if (connectionIdsQuerySnapshot.docs.isNotEmpty) {
            customerDataForNewStructireHome.addAll(
              connectionIdsQuerySnapshot.docs
                  .where((doc) => !existingDocIds.contains(doc.id))
                  .map((doc) {
                    var data = Map<String, dynamic>.from(doc.data() as Map);
                    existingDocIds.add(doc.id);
                    return data;
                  })
                  .whereType<Map<String, dynamic>>()
                  .toList(),
            );
          }
        }
      }

      print("🔍 final list size: ${customerDataForNewStructireHome.length}");
      if (customerDataForNewStructireHome.isNotEmpty) {
        print("opopopopopopoopopo");
        setSelectedIndexNewStructure(0);
        pro.selectedCustomerID = customerDataForNewStructireHome[0]
                ['CUSTOMER_ID'] ??
            customerDataForNewStructireHome[0]['ENQUIRY_ID'] ??
            '';
        pro.selectedCustomerRegion =
            customerDataForNewStructireHome[0]['REGION'] ?? '';

        print(
            "🔍 Calling fetchCustomerDetailsForExistingCus for selectedCustomerID: ${pro.selectedCustomerID} inside $collectionName");
        await fetchCustomerDetailsForExistingCus(pro.selectedCustomerID,
            collectionName: collectionName);
        print("🔍 Completed fetchCustomerDetailsForExistingCus");
      } else {
        print("🔍 final list is empty!");
        pro.selectedCustomerID = '';
        setSelectedIndexNewStructure(-1);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text('No customers found for the provided data.'),
            duration: Duration(seconds: 3),
          ),
        );
      }
      // print("Fetched customer data length: ${customerDataForNewStructireHome.length}");
      // print("Fetched customer data : ${customerDataForNewStructireHome}");
      notifyListeners();
      return customerDataForNewStructireHome;
    } catch (e, st) {
      print("❌ CRASH ERROR: $e");
      print(st);
      print("eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
      errorMessage = "Unable to fetch customer details: ${e.toString()}";
      setSelectedIndexNewStructure(-1);
      navLoginLoading(false);

      notifyListeners();
      return null;
    } finally {
      isLoadingCustomerData = false;
      navLoginLoading(false);
      session.end();
      notifyListeners();
    }
  }

  Future<List<Map<String, dynamic>>?> fetchCustomerAfterAddNewCustomer(
      String addedID, BuildContext context) async {
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerAfterAddNewCustomer',
    );
    try {
      errorMessage = '';
      isLoadingCustomerData = true;
      navLoginLoading(true);

      notifyListeners();

      // var queryDoc = await db
      //     .collection("CUSTOMERS");
      // .where("CUSTOMER_PHONE_NUMBERS", arrayContains: phoneNumber)
      // .get();

      var query;

      query =
          db.collection("CUSTOMERS").where("CUSTOMER_ID", isEqualTo: addedID);

      var querySnapshot = await query.get();
      session.trackRead('CUSTOMERS', 'get', querySnapshot.docs.length);

      customerDataForNewStructireHome = [];
      Set<String> existingDocIds = {};

      if (querySnapshot.docs.isNotEmpty) {
        customerDataForNewStructireHome = querySnapshot.docs
            .map((doc) {
              var data = doc.data() as Map<String, dynamic>;
              if (data.containsKey('CUSTOMER_PHONE') &&
                  data.containsKey('CUSTOMER_NAME')) {
                existingDocIds.add(doc.id);
                return data;
              }
              return null;
            })
            .whereType<Map<String, dynamic>>()
            .toList();
      }

      if (customerDataForNewStructireHome.isNotEmpty) {
        List<String> customerIds = customerDataForNewStructireHome
            .map((customer) => customer['CUSTOMER_ID']?.toString() ?? '')
            .where((id) => id.isNotEmpty)
            .toList();

        for (var i = 0; i < customerIds.length; i += 10) {
          var chunk = customerIds.sublist(
              i, i + 10 > customerIds.length ? customerIds.length : i + 10);

          var connectionIdsQuerySnapshot = await db
              .collection("CUSTOMERS")
              .where("CONNECTION_IDS", arrayContainsAny: chunk)
              .get();
          session.trackRead('CUSTOMERS', 'get', connectionIdsQuerySnapshot.docs.length);

          if (connectionIdsQuerySnapshot.docs.isNotEmpty) {
            customerDataForNewStructireHome.addAll(
              connectionIdsQuerySnapshot.docs
                  .where((doc) => !existingDocIds.contains(doc.id))
                  .map((doc) {
                    var data = doc.data() as Map<String, dynamic>;
                    if (data.containsKey('CUSTOMER_PHONE') &&
                        data.containsKey('CUSTOMER_NAME')) {
                      existingDocIds.add(doc.id);
                      return data;
                    }
                    return null;
                  })
                  .whereType<Map<String, dynamic>>()
                  .toList(),
            );
          }
        }
      }

      if (customerDataForNewStructireHome.isNotEmpty) {
        print("opopopopopopoopopo");
        setSelectedIndexNewStructure(0);
        pro.selectedCustomerID =
            customerDataForNewStructireHome[0]['CUSTOMER_ID'] ?? '';
        pro.selectedCustomerRegion =
            customerDataForNewStructireHome[0]['REGION'] ?? '';
        await fetchCustomerDetailsForExistingCus(pro.selectedCustomerID);
      } else {
        pro.selectedCustomerID = '';
        setSelectedIndexNewStructure(-1);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text('No customers found for the provided data.'),
            duration: Duration(seconds: 3),
          ),
        );
      }
      // print("Fetched customer data length: ${customerDataForNewStructireHome.length}");
      // print("Fetched customer data : ${customerDataForNewStructireHome}");
      notifyListeners();
      return customerDataForNewStructireHome;
    } catch (e) {
      notifyListeners();
      return null;
    } finally {
      isLoadingCustomerData = false;
      session.end();
      notifyListeners();
    }
  }

  /// customerdetails screen time

  String getGreetingMessage() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return "Good morning!";
    } else if (hour >= 12 && hour < 17) {
      return "Good afternoon!";
    } else if (hour >= 17 && hour < 21) {
      return "Good evening!";
    } else {
      return "Good night!";
    }
  }

  Future<void> setCustomerID(
      String customerStatus,
      String cutomerID,
      BuildContext context,
      String region,
      String routeId,
      String routeName,
      String customerPrice,
      int dsrBottles,
      {String customerCode = ''}) async {
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
    pro.selectedCustomerID = cutomerID;
    pro.selectedCustomerCode = customerCode;
    pro.selectedCustomerRegion = region;
    pro.selectedCustomerRouteId = routeId;
    pro.selectedCustomerRouteName = routeName;
    pro.selectedCustomerPrice = customerPrice;
    pro.selectedCustomerDsrBottles = dsrBottles;
    print("selected customeridddddddd +${pro.selectedCustomerID}");
    print("selected customer code +${pro.selectedCustomerCode}");
    print("selected customeridddddddd12121 +${pro.selectedCustomerRegion}");
    print("selected customerid11111111111 +${pro.selectedCustomerRouteId}");
    print("selected customerid +${pro.selectedCustomerRouteName}");
    print("selected custoemrPrice +${pro.selectedCustomerPrice}");
    print("selected custoemrPrice +${pro.selectedCustomerDsrBottles}");
    notifyListeners();
  }

  num _parseToNum(dynamic value) {
    if (value is num) return value;
    if (value is String) return num.tryParse(value) ?? 0;
    return 0;
  }

  Future<Map<String, String?>?> fetchCustomerDetailsNew(String id) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerDetailsNew',
    );
    try {
      print("Fetchingnmbjvh");
      print(searchController);
      print("dsf");
      errorMessage = '';
      print("kjhg");
      notifyListeners();
      var querySnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_ID", isEqualTo: id)
          .get();
      session.trackRead('CUSTOMERS', 'get', querySnapshot.docs.length);
      print("sdfg");
      if (querySnapshot.docs.isNotEmpty) {
        Map<String, dynamic> data =
            querySnapshot.docs.first.data() as Map<String, dynamic>;
        customerDetails = data;
        print(customerDetails!["CUSTOMER_ID"]);
        print("datass:${data}");
        notifyListeners();
        return {
          "CUSTOMER_ID": customerDetails!["CUSTOMER_ID"] as String?,
          "REGION": customerDetails!["REGION"] as String?,
        }; // Return both CUSTOMER_ID and REGION
      } else {
        customerDetails = null;
        errorMessage = "Customer not found.";
        notifyListeners();
        return null; // Return null if no customer found
      }
    } catch (e) {
      errorMessage = "Unable to fetch customer details.";
      print("Unable to fetch the customerDetails");
      notifyListeners();
      return null; // Return null on error
    } finally {
      session.end();
    }
  }

  String getCustomerValue(String key, String defaultValue, {String? key1}) {
    final data = customerDetailsForExistingCustomer;

    if (data == null) {
      return defaultValue;
    }

    dynamic rawValue = data[key1] ?? data[key];
    if (rawValue == null) {
      return defaultValue;
    }

    if (rawValue is List) {
      if (rawValue.isEmpty) return defaultValue;
      return rawValue.join(', ');
    }

    final value = rawValue.toString().trim();

    if (value.isEmpty) {
      return defaultValue;
    }

    return value;
  }
  // String getCustomerValue(String key, String defaultValue) {
  //   if (customerDetailsForExistingCustomer == null) {
  //     return "no customer found";
  //   }
  //   // print("key   $key");
  //   if (customerDetailsForExistingCustomer!.containsKey(key) &&
  //       customerDetailsForExistingCustomer![key] != null) {
  //     String value = customerDetailsForExistingCustomer![key].toString();
  //     // print("key   $key   nnnnnnnnnn  value: $value");
  //     return value.trim().isNotEmpty ? value : defaultValue;
  //   }
  //
  //   return defaultValue;
  // }

  String getCustomerStatus() {
    if (customerDetailsForExistingCustomer == null) {
      return "no customer found";
    }

    String status = customerDetailsForExistingCustomer?['CUSTOMER_STATUS']
            ?.toString()
            .trim() ??
        '';

    if (status.isEmpty) {
      return "PENDING";
    }

    // if (status == "VACATION") {
    final vacationFrom = customerDetailsForExistingCustomer?['VACATION_FROM'];

    final vacationTo = customerDetailsForExistingCustomer?['VACATION_TO'];

    if (vacationFrom is Timestamp && vacationTo is Timestamp) {
      final now = DateTime.now();
      final fromDate = vacationFrom.toDate();
      final toDate = vacationTo.toDate();

      if (now.isAfter(fromDate) && now.isBefore(toDate)) {
        return "VACATION";
      } else {
        return "ACTIVE";
      }
      // }
      // If date info is missing, treat as ACTIVE
      // return "ACTIVE";
    }

    return status; // For all other statuses
  }

  // New method for list values
  List<String> getCustomerListValue(String key, List<String> defaultValue) {
    if (customerDetailsForExistingCustomer == null) {
      return defaultValue;
    }

    if (customerDetailsForExistingCustomer!.containsKey(key) &&
        customerDetailsForExistingCustomer![key] != null) {
      // Check if the value is a List
      if (customerDetailsForExistingCustomer![key] is List) {
        // Convert List<dynamic> to List<String>, filtering out null or invalid entries
        return (customerDetailsForExistingCustomer![key] as List<dynamic>)
            .where((item) => item != null && item.toString().trim().isNotEmpty)
            .map((item) => item.toString())
            .toList();
      }
    }

    return defaultValue;
  }

  List<CustomerModel2> customerDataList = [];
  List<CustomerModel2> customerDataListForExistingCustomer = [];
  List<CustomerModel3> customerDataListForExistingCustomerNew = [];

  Future<void> loadCustomerForEdit(String customerId) async {
    fetchCustomerDetailsForExistingCusNew(customerId);
    if (customerDetailsForExistingCustomer != null) {
      messageController.text = getCustomerValue("CUSTOMER_MESSAGE", "");
      customerNameController.text = getCustomerValue("CUSTOMER_NAME", "");
      mobileNumberController.text = getCustomerValue("CUSTOMER_PHONE", "");
      whatsAppNumberController.text = getCustomerValue("WHATSAPP_NUMBER", "");
      emailController.text = getCustomerValue("EMAIL_ID", "");
      floorController.text = getCustomerValue("FLOOR", "");
      roomController.text = getCustomerValue("ROOM_NUMBER", "");
    }
    notifyListeners();
  }

  bool editBool = false;

  void editLoading() {
    editBool = !editBool;
    notifyListeners();
  }

  void notifyCustomerDetailsChanged() {
    notifyListeners();
  }

  Future<void> submitAfterEditCustomerDetails(
      BuildContext context, String cusID) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'submitAfterEditCustomerDetails',
    );
    try {
      editLoading();
      final prefs = await SharedPreferences.getInstance();
      String forwardedById = prefs.getString('id') ?? 'Unknown';
      String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';
      String? type = prefs.getString('Designation');
      String? phone = prefs.getString('phone');

      // First attempt to find customer by CUSTOMER_ID
      var querySnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_ID", isEqualTo: cusID)
          .get();
      session.trackRead('CUSTOMERS', 'get', querySnapshot.docs.length);

      // If not found by ID, try by phone number (using the first phone number as a fallback)
      if (querySnapshot.docs.isEmpty) {
        final firstPhone =
            customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS']
                        ?.isNotEmpty ==
                    true
                ? customerDetailsForExistingCustomer!['CUSTOMER_PHONE_NUMBERS']
                    [0]
                : cusID;
        querySnapshot = await db
            .collection("CUSTOMERS")
            .where("CUSTOMER_PHONE_NUMBERS", arrayContains: firstPhone)
            .get();
        session.trackRead('CUSTOMERS', 'get', querySnapshot.docs.length);
      }

      if (querySnapshot.docs.isNotEmpty) {
        String docId = querySnapshot.docs.first.id;

        // Create a map of the updated fields, including the list of phone numbers
        final phoneNumbers =
            customerDetailsForExistingCustomer?['CUSTOMER_PHONE_NUMBERS']
                    as List<dynamic>? ??
                [];
        Map<String, dynamic> updatedFields = {
          "CUSTOMER_MESSAGE": messageController.text,
          "CUSTOMER_NAME": customerNameController.text,
          "CUSTOMER_PHONE_NUMBERS": phoneNumbers,
          "CUSTOMER_PHONE": phoneNumbers.isNotEmpty
              ? phoneNumbers[0]
              : "", // Sync primary phone
          if (customerDetailsForExistingCustomer?['COUNTRY_CODE'] != null)
            "COUNTRY_CODE": customerDetailsForExistingCustomer!['COUNTRY_CODE'],
          "WHATSAPP_NUMBER": whatsAppNumberController.text,
          "EMAIL_ID": emailController.text,
          "FLOOR": floorController.text,
          "ROOM_NUMBER": roomController.text,
          "EDITED_DATE": DateTime.now(),
          "EDITED_BY_ID": forwardedById,
          "EDITED_BY_NAME": forwardedByName,
          "EDITED_BY_PHONE": phone,
          "EDITED_BY_ADMIN_TYPE": type,
          "EDITED_BY_DATE_MILLIS": DateTime.now().microsecondsSinceEpoch,
        };

        // Update the CUSTOMERS collection
        await db.collection("CUSTOMERS").doc(docId).update(updatedFields);

        // Update CUSTOMER_CARE_LOGS collection
        var careLogsSnapshot = await db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CUSTOMER_ID", isEqualTo: cusID)
            .get();
        session.trackRead('CUSTOMER_CARE_LOGS', 'get', careLogsSnapshot.docs.length);

        // If not found by ID, try by phone number (using the first phone as a fallback)
        if (careLogsSnapshot.docs.isEmpty) {
          final firstPhone = customerDetailsForExistingCustomer?[
                          'CUSTOMER_PHONE_NUMBERS']
                      ?.isNotEmpty ==
                  true
              ? customerDetailsForExistingCustomer!['CUSTOMER_PHONE_NUMBERS'][0]
              : cusID;
          careLogsSnapshot = await db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CUSTOMER_PHONE_NUMBERS", arrayContains: firstPhone)
              .get();
          session.trackRead('CUSTOMER_CARE_LOGS', 'get', careLogsSnapshot.docs.length);
        }

        if (careLogsSnapshot.docs.isNotEmpty) {
          String careLogsDocId = careLogsSnapshot.docs.first.id;
          await db
              .collection("CUSTOMER_CARE_LOGS")
              .doc(careLogsDocId)
              .update(updatedFields);
          print("Updated both collections successfully");
        } else {
          print(
              "Customer care log not found, only updated CUSTOMERS collection");
        }

        // Show success message
        showGreenSnackbar(context, "Customer details updated successfully");

        // Close the dialog and refresh data
        Navigator.pop(context);
        await fetchCustomerDetailsForExistingCus(cusID);
      } else {
        print("No customer found with ID or phone: $cusID");
        showSnackbar(context, "Customer not found");
      }
    } catch (e) {
      print("Error updating customer: $e");
      showSnackbar(context, "Failed to update customer: $e");
    } finally {
      editLoading();
      session.end();
      notifyListeners();
    }
  }

  String getFormattedDate(String key, String defaultValue) {
    // if (customerDetails == null) {
    if (customerDetailsForExistingCustomer == null) {
      return "no customer found";
    }

    // if (customerDetails!.containsKey(key) && customerDetails![key] != null) {
    //   var value = customerDetails![key];
    dynamic value;
    if (customerDetailsForExistingCustomer!.containsKey(key) &&
        customerDetailsForExistingCustomer![key] != null) {
      value = customerDetailsForExistingCustomer![key];
    } else if (key == "ADDED_BY_DATE_MILLIS") {
      value = customerDetailsForExistingCustomer!['CUSTOMER_JOINED_DATE'] ??
          customerDetailsForExistingCustomer!['JOINED_DATE'] ??
          customerDetailsForExistingCustomer!['customerJoinedDate'] ??
          customerDetailsForExistingCustomer!['joinedDate'] ??
          customerDetailsForExistingCustomer!['ADDED_DATE'] ??
          customerDetailsForExistingCustomer!['ADDED_DATE_MILLIS'] ??
          customerDetailsForExistingCustomer!['SALE_DATE'] ??
          customerDetailsForExistingCustomer!['SALE_DATE_MILLI'] ??
          customerDetailsForExistingCustomer!['ENQUIRY_DATE'] ??
          customerDetailsForExistingCustomer!['DATE'] ??
          customerDetailsForExistingCustomer!['ADDED_BY_DATE'];
    }

    if (value != null) {
      print("${value.runtimeType} kjkjkjj");
      // If value is a Firestore Timestamp
      if (value is Timestamp) {
        DateTime dateTime = value.toDate();
        return DateFormat("dd-MM-yyyy")
            .format(dateTime); // Format: "12-02-2022"
      }

      // If value is DateTime
      if (value is DateTime) {
        return DateFormat("dd-MM-yyyy").format(value);
      }

      // If value is int/number
      if (value is int) {
        final ms = value < 10000000000 ? value * 1000 : value;
        DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(ms);
        return DateFormat("dd-MM-yyyy").format(dateTime);
      }

      // If value is already a string
      String stringValue = value.toString();
      return stringValue.trim().isNotEmpty ? stringValue : defaultValue;
    }

    return defaultValue;
  }

  String getServiceDay(String key, String defaultValue) {
    if (customerDetails == null) {
      return "no customer found";
    }

    if (customerDetails!.containsKey(key) && customerDetails![key] != null) {
      var value = customerDetails![key];

      // If value is a Firestore Timestamp
      if (value is Timestamp) {
        DateTime dateTime = value.toDate();
        return DateFormat("EEEE").format(dateTime); // Format: "Monday"
      }

      // If value is already a string
      String stringValue = value.toString();
      return stringValue.trim().isNotEmpty ? stringValue : defaultValue;
    }

    return defaultValue;
  }

  TextEditingController messageController = TextEditingController();
  TextEditingController phoneOrderAmountController = TextEditingController();
  TextEditingController phoneOrderReferenceCodeController = TextEditingController();

  clearCustomerMessage() {
    messageController.clear();
    tempCustomerMessageController.clear();
    customerMsgController.clear();
    messageSavedBool = false;
    notifyListeners();
  }

  Future<void> addCustomerMessage(
      BuildContext context, String customerId) async {
    print("Add message started for ID: $customerId");
    try {
      messageController.text = tempCustomerMessageController.text;
      customerMsgController.text = tempCustomerMessageController.text;

      String message = messageController.text.trim();

      if (message.isEmpty) {
        errorMessage = "Please enter a message.";
        notifyListeners();
        return;
      }

      messageSavedBool = true;
      notifyListeners();
      errorMessage = "Message saved successfully.";

      if (customerId.isNotEmpty) {
        // Update the existing document with the new message
        await db
            .collection("CUSTOMERS")
            .doc(customerId)
            .set({"CUSTOMER_MESSAGE": message}, SetOptions(merge: true));
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(customerId)
            .set({"CUSTOMER_MESSAGE": message}, SetOptions(merge: true));

        print("Customer Message Added: $message");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.green,
          ),
        );
        messageSavedBool = true;
        notifyListeners();
        print("sdsdfasdfasdf555 $errorMessage  $messageSavedBool");
      } else {
        // messageSavedBool = false;
        errorMessage = "Customer not found.";
        notifyListeners();
      }
    } catch (e) {
      errorMessage = "Failed to save message: ${e.toString()}";
      print("Error saving customer message: $e");
      // messageSavedBool = false;
      notifyListeners();
    }
  }

  int _selectedRegionIndex = -1;

  int get selectedRegionIndex => _selectedRegionIndex;

  void updateSelectedRegion(int index) {
    _selectedRegionIndex = index;
    filterOffersByRegion();
    notifyListeners();
  }

  List<OfferModel> filteredOffersList = [];

  void updateSelectedOfferRegion(int index) {
    _selectedRegionIndex = index;
    filterOffersByRegion(); // call filtering when region changes
    notifyListeners();
  }

  void filterOffersByRegion() {
    if (_selectedRegionIndex == -1) {
      // Show all offers
      filteredOffersList = List.from(offerslList);
    } else {
      final selectedRegion = regionsList[_selectedRegionIndex].regionName;
      filteredOffersList = offerslList
          .where((offer) => offer.regionName == selectedRegion)
          .toList();
    }
  }

  ///fetch offer
  List<OfferModel> offerslList = [];

  Future<void> getOffersForCC() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getOffersForCC',
    );
    try {
      final value = await db
          .collection("OFFERS")
          .orderBy("ADDED_DATE", descending: true)
          .get();
      session.trackRead('OFFERS', 'get', value.docs.length);
      offerslList.clear();
      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          Map<String, dynamic> offer = element.data() as Map<String, dynamic>;

          offerslList.add(OfferModel(element.id, offer["OFFER_REGION"] ?? "",
              offer["OFFER_IMAGE"] ?? ""));
        }
      }

      // After fetching offers, apply current region filter
      filterOffersByRegion();
      notifyListeners();
    } catch (error) {
      print("Error fetching offers: $error");
    } finally {
      session.end();
    }
  }

  // Future<void> getOffersForCC() async {
  //   db
  //       .collection("OFFERS")
  //       .orderBy("ADDED_DATE", descending: true)
  //       .get()
  //       .then((value) {
  //     print("Fetched ${value.docs.length} offers from Firestore");
  //     offerslList.clear();
  //     if (value.docs.isNotEmpty) {
  //       for (var element in value.docs) {
  //         Map<String, dynamic> offer = element.data() as Map<String, dynamic>;
  //
  //         offerslList.add(OfferModel
  //           (
  //             element.id,
  //             offer["OFFER_REGION"] ?? "",
  //             offer["OFFER_IMAGE"] ?? ""
  //         )
  //         );
  //       }
  //       print("Processedeeeeeeeeeeeeeeee ${offerslList.length} offers");
  //     }
  //     notifyListeners();
  //   }).catchError((error) {
  //     print("Error fetching offers: $error");
  //   });
  // }

  TextEditingController titleController = TextEditingController();
  TextEditingController subtitleController = TextEditingController();

  Future<void> addInformation(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? userName = prefs.getString('user_name');
    String? phone = prefs.getString('phone');
    String? Id = prefs.getString('id');
    String id = DateTime.now().microsecondsSinceEpoch.toString();

    Map<String, dynamic> map = Map();
    map["TITLE"] = titleController.text;
    map["DESCRIPTION"] = subtitleController.text;
    map["PHOTO"] = "";
    map["ADDED_BY_ID"] = Id;
    map["ADDED_BY_NAME"] = userName;
    map["ADDED_BY_PHONE"] = phone;
    map["ADDED_BY_DATE"] = DateTime.now();
    map["INFORMATION_FOR"] = "";
    db.collection("INFORMATIONS").doc(id).set(map, SetOptions(merge: true));
    showGreenSnackbar(context, "Successfully added new information");
    print("Added info: $map");
    titleController.clear();
    subtitleController.clear();
    notifyListeners();
  }

  bool isAddRemark = false;
  Future<void> addRemark(
      BuildContext context, String customerId, bool isFromAdd) async {
    print("Add remark started for ID: $customerId");
    try {
      isAddRemark = true;
      notifyListeners();
      remarkController.text = tempRemarkController.text;

      String remark = remarkController.text.trim();
      print("Remark to add: $remark");

      remarkSavedBool = true;
      notifyListeners();

      if (customerId.isNotEmpty) {
        // Update the existing document with the new remark
        await db
            .collection("CUSTOMERS")
            .doc(customerId)
            .set({"CUSTOMER_COMMON_REMARK": remark}, SetOptions(merge: true));
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(customerId)
            .set({"CUSTOMER_COMMON_REMARK": remark}, SetOptions(merge: true));
        customerDetailsForExistingCustomer?['CUSTOMER_COMMON_REMARK'] = remark;
        print("Remark Added successfully for $customerId");
        errorMessage = isFromAdd
            ? "Remark saved successfully."
            : "Remark Removed successfully.";
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.green,
          ),
        );

        await fetchCustomerDetailsForExistingCus(customerId);
      } else {
        print("Error: customerId is empty");
      }
      isAddRemark = false;
      notifyListeners();
    } catch (e) {
      isAddRemark = false;
      notifyListeners();
      print("Error adding remark: $e");
    }
  }

  clearRemark() {
    tempRemarkController.clear();
    remarkController.clear();
    remarkSavedBool = false;
    notifyListeners();
  }

  ///-----------------------------------------ACTIVITY-----------------

  // Filter variables
  DateTime? fromDate =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  DateTime? toDate =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  String? selectedWeek;
  String? selectedActivityMonth;

  // Date range for week/month filters
  DateTime? weekStart;
  DateTime? weekEnd;
  DateTime? monthStart;
  DateTime? monthEnd;

  // Firestore instance

  // Methods to set filter values
  void setActivityFromDate(DateTime? date) {
    fromDate = date;
    notifyListeners();
  }

  void setActivityAllDate(dynamic args) {
    fromDate = args.value.startDate;
    if (args.value.endDate == null) {
      toDate = args.value.startDate;
    } else {
      toDate = args.value.endDate;
    }

    notifyListeners();
  }

  void setActivityAllDateClear() {
    fromDate =
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    toDate =
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    selectedWeek = "Select Week";
    selectedActivityMonth = "Select Month";
    notifyListeners();
  }

  void setActivityToDate(DateTime? date) {
    toDate = date;
    notifyListeners();
  }

  // Date picker methods
  Future<void> selectCusFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: fromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setActivityFromDate(picked);
    }
  }

  Future<void> selectCusToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: toDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setActivityToDate(picked);
    }
  }

  void setSelectedWeek(String? week, {DateTime? start, DateTime? end}) {
    selectedWeek = week;
    weekStart = start;
    weekEnd = end;
    notifyListeners();
  }

  void setSelectedMonth(String? month, {DateTime? start, DateTime? end}) {
    selectedActivityMonth = month;
    monthStart = start;
    monthEnd = end;
    notifyListeners();
  }

  void selectCusWeekDate(String option) {
    print(option);
    selectedWeek = option;
    if (selectedWeek != "Select Week") {
      List<String> dates = selectedWeek!.split(" To ");
      DateFormat dateFormat = DateFormat("dd-MM-yyyy");
      fromDate = dateFormat.parse(dates[0]);
      DateTime parsedEndDate = dateFormat.parse(dates[1]);
      toDate = DateTime(
        parsedEndDate.year,
        parsedEndDate.month,
        parsedEndDate.day,
        23,
        59,
        59,
      );
    } else {
      fromDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
      toDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
    }
    print(fromDate);
    print(toDate);
    print("wifhwfweuwe");
    notifyListeners();
    // fetchInitialCustomerReports();
  }

  void weekClear() {
    selectedActivityMonth = "Select Month";

    notifyListeners();
  }

  void monthClear() {
    selectedWeek = "Select Week";

    notifyListeners();
  }

  List<String> get dateRangesdd => dateRanges;

  List<String> dateRanges = [];
  String? _selectedDateRange;

  String? get selectedDateRange => _selectedDateRange;

  void _generateDateRangesForCurrentMonth() {
    DateTime now = fromDate ?? DateTime.now();
    int daysInMonth = DateTime(now.year, now.month + 1, 0).day;

    dateRanges = [];
    for (int i = 1; i <= daysInMonth; i += 7) {
      DateTime customerStartDate = DateTime(now.year, now.month, i);
      DateTime customerEndDate = DateTime(
        now.year,
        now.month,
        (i + 6 > daysInMonth) ? daysInMonth : i + 6,
      );
      dateRanges.add(
        '${DateFormat('dd-MM-yyyy').format(customerStartDate)} To ${DateFormat('dd-MM-yyyy').format(customerEndDate)}',
      );
    }
    dateRanges.insert(0, "Select Week");
    notifyListeners();
  }

  void selectMonth(String month) {
    selectedActivityMonth = month;
    if (selectedActivityMonth == "Select Month") {
      fromDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
      toDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
    } else {
      int monthIndex = _getMonthIndex(month);
      fromDate = DateTime(DateTime.now().year, monthIndex, 1);
      toDate = DateTime(DateTime.now().year, monthIndex + 1, 0);
    }
    _generateDateRangesForCurrentMonth();

    // showSelectedDate1=formatter.format(startDate!);
    // showSelectedDate2=formatter.format(endDate!);

    notifyListeners();
  }

  int _getMonthIndex(String month) {
    List<String> months = [
      // "Select Month",
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months.indexOf(month) + 1;
  }

  Future<void> selectCusMonthDate(BuildContext context) async {
    // Define months
    final months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    final now = DateTime.now();
    final year = now.year;
    List<String> monthOptions = [];
    List<Map<String, DateTime>> monthRanges = [];

    // Generate month options up to the current month
    for (int i = 0; i < months.length; i++) {
      DateTime monthStart = DateTime(year, i + 1, 1);
      DateTime monthEnd = DateTime(year, i + 2, 0); // Last day of the month

      // Only include months up to the current month
      if (monthStart.isBefore(now) || monthStart.month == now.month) {
        monthOptions.add("${months[i]} $year");
        monthRanges.add({
          'start': monthStart,
          'end': monthEnd,
        });
      }
    }

    // Show dialog with dropdown
    String? selected = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            String? tempSelectedMonth;
            return AlertDialog(
              title: const Text("Select Month"),
              content: DropdownButton2<String>(
                value: tempSelectedMonth,
                hint: const Text("Select a month"),
                isExpanded: true,
                items: monthOptions.map((String month) {
                  return DropdownMenuItem<String>(
                    value: month,
                    child: Text(month),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    tempSelectedMonth = newValue;
                  });
                },
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text("Cancel"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(tempSelectedMonth);
                  },
                  child: const Text("OK"),
                ),
              ],
            );
          },
        );
      },
    );

    if (selected != null) {
      int monthIndex = monthOptions.indexOf(selected);
      setSelectedMonth(
        selected,
        start: monthRanges[monthIndex]['start'],
        end: monthRanges[monthIndex]['end'],
      );
    }
  }

  /// Fetch regions
  List<RegionModel> activityRegionList = [];
  List<String> routeList = [];
  ValueNotifier<String?> selectedActivityRegion = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityRoute = ValueNotifier<String?>(null);
  ValueNotifier<String?> selectedActivityComplaint =
      ValueNotifier<String?>(null);

  String? selectedActivityRegionn;
  String? selectedActivityRoutee;
  String? selectedActivityComplaintt;

  // Additional filter variables
  String? selectedChannelFilter;
  String? selectedAgentFilter;
  String? selectedAcknowledgmentFilter;
  String? selectedAddedByFilter;

  // Methods to set additional filter values
  void setChannelFilter(String? channel) {
    selectedChannelFilter = channel;
    notifyListeners();
  }

  void setAgentFilter(String? agent) {
    selectedAgentFilter = agent;
    notifyListeners();
  }

  void setAcknowledgmentFilter(String? status) {
    selectedAcknowledgmentFilter = status;
    notifyListeners();
  }

  void setAddedByFilter(String? addedBy) {
    selectedAddedByFilter = addedBy;
    notifyListeners();
  }

  BillModel? phoneOrderedBill;
  bool isBillsLoading = false;
  String? lastFetchedBillPhoneOrderId;

  Future<void> fetchBillsByPhoneOrderId(String phoneOrderId) async {
    lastFetchedBillPhoneOrderId = phoneOrderId;
    isBillsLoading = true;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBillsByPhoneOrderId',
    );
    try {
      final snapshot = await db
          .collection('BILLS')
          .where('PHONE_ORDER_ID', isEqualTo: phoneOrderId)
          .get();
      session.trackRead('BILLS', 'get', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        phoneOrderedBill = BillModel.fromMap(snapshot.docs.first.data());
      } else {
        phoneOrderedBill = null;
      }
    } catch (e) {
      debugPrint('Error fetching bills: $e');
    } finally {
      isBillsLoading = false;
      session.end();
      notifyListeners();
    }
  }

  Future<void> fetchActivityRegions() async {
    print("asdasd");
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchActivityRegions',
    );
    try {
      final snapshot = await db.collection("REGIONS").get();
      session.trackRead('REGIONS', 'get', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        activityRegionList.clear();
        for (var doc in snapshot.docs) {
          Map<String, dynamic> regionData = doc.data();
          activityRegionList.add(
            RegionModel(
                doc.id, regionData["REGION_NAME"].toString() ?? "", false),
          );
          // print("activity region: ${regionData}");
        }
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching activity regions: $e');
    } finally {
      session.end();
    }
  }

  String? _lastFetchedRegion;

  /// Fetch routes based on the selected region
  Future<void> fetchRoutesByRegion(String regionName) async {
    if (regionName.isEmpty) {
      print("No region selected, no routes to display");
      return;
    }
    if (_lastFetchedRegion == regionName && routeList.isNotEmpty) return;
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegion',
    );
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();
      session.trackRead('ROUTES', 'get', querySnapshot.docs.length);
      final List<String> tempRoutes = querySnapshot.docs
          .map((doc) => doc.data()["ROUTE_NO"] as String)
          .toList();
      routeList = tempRoutes;

      print("Routes for region $regionName: $routeList");
      // Reset the selected route to avoid inconsistencies
      if (selectedActivityRoute.value != null) {
        selectedActivityRoute.value = null;
      }
      _lastFetchedRegion = regionName;
      notifyListeners(); // Update the UI
    } catch (e) {
      print("Error fetching routes for region $regionName: $e");
    } finally {
      session.end();
    }
  }

  int activityPageSize = 50;
  DocumentSnapshot? activityLastDocument;
  List<List<DocumentSnapshot>> activityPages = [];
  int activityCurrentPageIndex = -1;
  bool isLoadingFetchActivity = false;
  int activityDocCount = 0;
  List<ActivityModel> activityList = [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> allFilteredActivityList =
      [];
  List<ActivityModel> completeActivityList = [];

  List<ActivityModel> filterActivityList = [];

  TextEditingController activitySearchController = TextEditingController();
  TextEditingController activitySearchNewController = TextEditingController();

  void clearActivityController() {
    activitySearchNewController.clear();
    notifyListeners();
  }

  int pendingCount = 0;
  int resolvedCount = 0;

  void fetchTicketCounts() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchTicketCounts',
    );
    try {
      final uri =
          Uri.parse('$backendUrl/api/admin/fetch-ticket-counts-bigquery');

      String? startDateStr;
      String? endDateStr;

      if (fromDate != null) {
        startDateStr = fromDate!.toIso8601String();
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        endDateStr = endOfDay.toIso8601String();
      }

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'startDate': startDateStr,
          'endDate': endDateStr,
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true) {
          final data = (decoded['data'] as Map<String, dynamic>?) ?? decoded;
          pendingCount = _parseToInt(data['pendingCount']);
          resolvedCount = _parseToInt(data['resolvedCount']);
        }
      } else {
        print(
            "BigQuery fetchTicketCounts error: ${response.statusCode} - ${response.body}");
      }
    } catch (e) {
      print("Unable to fetch ticket counts via BigQuery: $e");
    } finally {
      session.end();
      notifyListeners();
    }
  }

  DateTime _parseDateTime(dynamic value) {
    if (value == null) return DateTime(1970);
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) {
      String trimmed = value.trim();
      if (trimmed.isEmpty || trimmed == 'null' || trimmed == '-') {
        return DateTime(1970);
      }
      DateTime? parsed = DateTime.tryParse(trimmed);
      if (parsed != null) return parsed;
      try {
        return DateFormat('dd-MM-yyyy').parse(trimmed);
      } catch (_) {}
      try {
        return DateFormat('dd/MM/yy').parse(trimmed);
      } catch (_) {}
      try {
        return DateFormat('dd-MM-yy').parse(trimmed);
      } catch (_) {}
      try {
        return DateFormat('dd/MM/yyyy').parse(trimmed);
      } catch (_) {}
    }
    return DateTime(1970);
  }

  Future<void> fetchInitalActivities(String callType) async {
    print("Activity fetch started via BigQuery for call type: $callType");
    await applyInitialActivityFilter(callType);
  }

  // Future<void> fetchInitalActivities(String callType) async {
  //   print("Activity fetch started for call type: $callType");
  //
  //   activityPages.clear();
  //   activityList.clear();
  //   filterActivityList.clear();
  //   activityCurrentPageIndex = 0;
  //
  //   isLoadingFetchActivity = true;
  //   notifyListeners(); // 🔄 show loader
  //
  //   final baseCollection = db.collection("CUSTOMER_CARE_LOGS");
  //
  //   try {
  //     // 🔹 Build collectionRef (for count)
  //     dynamic collectionRef;
  //     if (callType == "Pending" || callType == "") {
  //       collectionRef = baseCollection;
  //     } else if (callType == "MARK VACATION") {
  //       collectionRef = baseCollection
  //           .where("CALL_TYPE", isEqualTo: "MARK VACATION")
  //           .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
  //     } else {
  //       collectionRef = baseCollection.where("CALL_TYPE", isEqualTo: callType);
  //     }
  //
  //     // 🔹 Build main query
  //     dynamic query;
  //     if(callType != "ALL") {
  //       if (callType == "Pending" || callType == "") {
  //         query = baseCollection
  //             .orderBy("CREATED_AT", descending: true)
  //             .limit(activityPageSize);
  //       } else if (callType == "MARK VACATION") {
  //         query = baseCollection
  //             .where("CALL_TYPE", isEqualTo: "MARK VACATION")
  //             .where("VACATION_STATUS", isEqualTo: "ON_VACATION")
  //             .orderBy("CREATED_AT", descending: true)
  //             .limit(activityPageSize);
  //       } else {
  //         print(callType+'dhfvghvghf');
  //         query = baseCollection
  //             .where("CALL_TYPE", isEqualTo: callType)
  //             .orderBy("CREATED_AT", descending: true)
  //             .limit(activityPageSize);
  //       }
  //     }
  //     else{
  //       query = baseCollection
  //           .orderBy("CREATED_AT", descending: true)
  //           .limit(activityPageSize);
  //     }
  //
  //     // 🚀 Fetch MAIN DATA FIRST (blocking)
  //     final value = await query.get();
  //
  //     if (value.docs.isNotEmpty) {
  //       activityPages = [value.docs];
  //       activityCurrentPageIndex = 0;
  //       activityLastDocument = value.docs.last;
  //
  //       processFetchedActivities(value.docs);
  //
  //       print("Fetched ${value.docs.length} documents");
  //     } else {
  //       activityList.clear();
  //       filterActivityList.clear();
  //       print("No documents found for CALL_TYPE: $callType");
  //     }
  //   } catch (e) {
  //     print("Unable to fetch the activities: $e");
  //   } finally {
  //     // ✅ STOP LOADING IMMEDIATELY AFTER DATA FETCH
  //     isLoadingFetchActivity = false;
  //     notifyListeners();
  //   }
  //
  //   // 🟢 RUN COUNT AFTER LOADER STOPS (true background)
  //   _fetchActivityCountInBackground(callType, baseCollection);
  // }

  void _fetchActivityCountInBackground(
      String callType, [CollectionReference? baseCollection]) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchActivityCountInBackground',
    );
    try {
      final uri =
          Uri.parse('$backendUrl/api/admin/fetch-activity-count-bigquery');

      String? startDateStr;
      String? endDateStr;

      if (fromDate != null) {
        startDateStr = fromDate!.toUtc().toIso8601String();
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59, 999);
        endDateStr = endOfDay.toUtc().toIso8601String();
      }

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'callType': callType,
          'startDate': startDateStr,
          'endDate': endDateStr,
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true && decoded['count'] != null) {
          activityDocCount = decoded['count'] is num
              ? (decoded['count'] as num).toInt()
              : int.tryParse(decoded['count'].toString()) ?? 0;
        }
      } else {
        print("BigQuery count error: ${response.statusCode} - ${response.body}");
      }

      notifyListeners();
    } catch (e) {
      print("Count error: $e");
    } finally {
      session.end();
    }
  }

  // void _fetchActivityCountInBackground(
  //     String callType, CollectionReference baseCollection) async {
  //   try {
  //     dynamic collectionRef;
  //       if (callType == "Pending" || callType == "") {
  //         collectionRef = baseCollection;
  //       } else if (callType == "MARK VACATION") {
  //         collectionRef = baseCollection
  //             .where("CALL_TYPE", isEqualTo: "MARK VACATION")
  //             .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
  //       } else {
  //         collectionRef =
  //             baseCollection.where("CALL_TYPE", isEqualTo: callType);
  //       }
  //
  //
  //     final snapshot = await collectionRef.count().get();
  //     activityDocCount = snapshot.count ?? 0;
  //
  //     notifyListeners(); // 🔄 update only count UI
  //   } catch (e) {
  //     print("Count error: $e");
  //   }
  // }

  void fetchInitalActivitySearch(String type) {
    if (type == "All") {
      type = "ALL";
    } else if (type == "Phone Orders") {
      type = "PHONEORDER";
    } else if (type == "Tickets Raised") {
      type = "TICKET";
    } else if (type == "Location Shifted") {
      type = "SHIFT_LOCATION";
    } else if (type == "Return Product") {
      type = "PRODUCT RETURN";
    } else if (type == "Service Request") {
      type = "SERVICE_REQUEST";
    } else if (type == "New Customer") {
      type = "NEW CUSTOMER";
    } else if (type == "New Connection") {
      type = "NEW_CONNECTION";
    } else if (type == "Other") {
      type = "OTHERCALL";
    } else if (type == "On Vacation") {
      type = "MARK VACATION";
    }

    // Set some initial filter values

    // Apply the filter and fetch data
    applyInitialActivityFilter(type);
  }

// String SelectedNewStatus="ACTIVE";
  ValueNotifier<String?> SelectedNewStatus =
      ValueNotifier<String?>("Select Status");

  bool isActivityFilterActive = false;

  Map<String, dynamic> _normalizeDocDataForMockSnapshot(
      Map<String, dynamic> json) {
    final result = Map<String, dynamic>.from(json);
    result.forEach((key, val) {
      if (val is Map) {
        final mapVal = Map<String, dynamic>.from(val);
        if (mapVal.containsKey('_seconds')) {
          int sec = (mapVal['_seconds'] as num).toInt();
          int nanosec = (mapVal['_nanoseconds'] as num?)?.toInt() ?? 0;
          result[key] = Timestamp(sec, nanosec);
        }
      }
    });
    return result;
  }

  Future<void> applyInitialActivityFilter(String callType) async {
    // Normalize callType (mapped from UI category names to database call types)
    if (callType == "All" || callType == "ALL") {
      callType = "ALL";
    } else if (callType == "Phone Orders") {
      callType = "PHONEORDER";
    } else if (callType == "Tickets Raised") {
      callType = "TICKET";
    } else if (callType == "Location Shifted") {
      callType = "SHIFT_LOCATION";
    } else if (callType == "Return Product") {
      callType = "PRODUCT RETURN";
    } else if (callType == "Service Request") {
      callType = "SERVICE_REQUEST";
    } else if (callType == "New Customer") {
      callType = "NEW CUSTOMER";
    } else if (callType == "New Connection") {
      callType = "NEW_CONNECTION";
    } else if (callType == "Other") {
      callType = "OTHERCALL";
    } else if (callType == "On Vacation") {
      callType = "MARK VACATION";
    }

    print("Applying initial pending filter via BigQuery for call type: $callType");
    isLoadingFetchActivity = true;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'applyInitialActivityFilter',
    );
    try {
      activityPages.clear();
      activityList.clear();
      filterActivityList.clear();
      allFilteredActivityList.clear();
      activityCurrentPageIndex = 0;

      if (activitySearchController.text.isNotEmpty ||
          (selectedProductName.value != null &&
              selectedProductName.value?.productName != "Product") ||
          (selectedComplaintType.value != null &&
              selectedComplaintType.value?.name != "Complaint") ||
          fromDate != null ||
          toDate != null ||
          (selectedActivityRegionn != null &&
              selectedActivityRegionn!.isNotEmpty &&
              selectedActivityRegionn != "Select Region") ||
          (selectedChannelFilter != null &&
              selectedChannelFilter != "Channel") ||
          (selectedAgentFilter != null && selectedAgentFilter != "Agent") ||
          (selectedAddedByFilter != null &&
              selectedAddedByFilter != "Added By") ||
          (selectedActivityRoute.value != null &&
              selectedActivityRoute.value!.isNotEmpty &&
              selectedActivityRoute.value != "Select Route") ||
          selectedActivityComplaint.value != null ||
          (selectedStatusFilter != null && selectedStatusFilter != "Status") ||
          (selectedAcknowledgmentFilter != null &&
              selectedAcknowledgmentFilter != 'Acknowledgement')) {
        isActivityFilterActive = true;
      } else {
        isActivityFilterActive = false;
      }

      await fetchSpecificActivityPage(0, callType);

      if (activityPages.isNotEmpty && activityPages[0].isNotEmpty) {
        activityCurrentPageIndex = 0;
        activityLastDocument = activityPages[0].last;
        processFetchedActivities(activityPages[0]);
      } else {
        activityList.clear();
        filterActivityList.clear();
      }
    } catch (e) {
      print("Error fetching activities via BigQuery: $e");
    } finally {
      isLoadingFetchActivity = false;
      session.end();
      notifyListeners();
    }
  }

  void resetActivityFilters({bool resetDate = true}) {
    print("======= RESETTING FILTERS =======");
    selectedProductName.value = null;
    selectedProductName.value?.productName = "Product";
    selectedProductName = ValueNotifier<ProductSelection?>(null);
    selectedComplaintType.value = null;
    _selectedStatusFilter = null;
    // Reset date filters
    if (resetDate) {
      fromDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
      toDate = DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day);
      selectedWeek = "Select Week";
      selectedActivityMonth = "Select Month";
    }
    searchController.clear();
    // Reset region and route selections
    selectedActivityRegion.value = null;
    selectedActivityRegionn = "Select Region";
    selectedActivityRoute.value = null;
    routeList.clear();

    // Clear search text
    activitySearchController.clear();
    selectedActivityComplaint.value = null;

    // Reset additional filters
    selectedChannelFilter = null;
    selectedAgentFilter = null;
    selectedAcknowledgmentFilter = null;
    selectedAddedByFilter = null;

    // Reset pagination
    activityLastDocument = null;
    activityPages.clear();
    activityCurrentPageIndex = -1;

    // Reset counters
    activityDocCount = 0;

    // Clear lists
    activityList.clear();
    filterActivityList.clear();

    print("All activity filters have been reset");

    // Print the state after reset
    print("Search text: '${activitySearchController.text}'");
    print("From date: ${fromDate?.toString() ?? 'null'}");
    print("To date: ${toDate?.toString() ?? 'null'}");
    print("Selected week: ${selectedWeek ?? 'null'}");
    print("Selected month: ${selectedActivityMonth ?? 'null'}");
    print("Selected region: ${selectedActivityRegion.value ?? 'null'}");
    print("Selected route: ${selectedActivityRoute.value ?? 'null'}");
    print("Selected products: ${selectedProductName.value ?? 'null'}");

    // Notify listeners to update UI
    notifyListeners();
    print("======= RESET COMPLETE =======");
  }

  void clearFilterTabChange() {
    resetActivityFilters();
    isActivityFilterActive = false;
    notifyListeners();
  }

// You might want to add a function to re-fetch initial data after resetting
  void resetAndFetchActivities(String type, {bool resetDate = false}) {
    if (type == "All") {
      type = "ALL";
    } else if (type == "Phone Orders") {
      type = "PHONEORDER";
    } else if (type == "Tickets Raised") {
      type = "TICKET";
    } else if (type == "Location Shifted") {
      type = "SHIFT_LOCATION";
    } else if (type == "Return Product") {
      type = "PRODUCT RETURN";
    } else if (type == "Service Request") {
      type = "SERVICE_REQUEST";
    } else if (type == "New Customer") {
      type = "NEW CUSTOMER";
    } else if (type == "New Connection") {
      type = "NEW_CONNECTION";
    } else if (type == "Other") {
      type = "OTHERCALL";
    } else if (type == "On Vacation") {
      type = "MARK VACATION";
    } else if (type == "Existing Customer") {
      type = "EXISTING CUSTOMER";
    }

    resetActivityFilters(resetDate: resetDate);
    applyInitialActivityFilter(type);
    fetchAllActivitiesCount();
    isActivityFilterActive = false;
    notifyListeners();
  }

  Future<void> fetchActivityAtPages(int pageIndex, String callType) async {
    if (pageIndex < 0 ||
        pageIndex >= (activityDocCount / activityPageSize).ceil()) {
      print(
          "Invalid pageIndex: $pageIndex, max pages: ${(activityDocCount / activityPageSize).ceil()}");
      return;
    }

    print(
        "Fetching page: $pageIndex, PageSize: $activityPageSize, CallType: $callType");

    // Check if the page is already cached and has data
    if (pageIndex < activityPages.length &&
        activityPages[pageIndex].isNotEmpty) {
      print("Using cached page $pageIndex");
      isLoadingFetchActivity = true;
      notifyListeners();
      activityCurrentPageIndex = pageIndex;
      processFetchedActivities(activityPages[pageIndex]);
      isLoadingFetchActivity = false;
      notifyListeners();
      return;
    } else if (pageIndex < activityPages.length &&
        activityPages[pageIndex].isEmpty) {
      print("Cached page $pageIndex is empty, refetching...");
      // Remove the empty cached page so it gets refetched
      activityPages[pageIndex] = [];
    }

    // Prevent concurrent fetches
    if (isLoadingFetchActivity) {
      print("Fetch skipped: Already loading for page $pageIndex");
      return;
    }

    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      // Fetch the specific page directly
      await fetchSpecificActivityPage(pageIndex, callType);

      // Check if the page was successfully fetched
      if (pageIndex < activityPages.length) {
        activityCurrentPageIndex = pageIndex;
        processFetchedActivities(activityPages[pageIndex]);
      } else {
        print("Failed to fetch page $pageIndex: Not added to activityPages");
      }
    } catch (e) {
      print("Error fetching page $pageIndex: $e");
    } finally {
      isLoadingFetchActivity = false;
      notifyListeners();
    }
  }

  Future<void> fetchActivityAtPage(int pageIndex, String callType) async {
    int totalPages = (activityDocCount / activityPageSize).ceil();

    if (pageIndex < 0 || pageIndex >= totalPages) {
      print("Invalid pageIndex");
      return;
    }

    // ✅ If already cached → use directly
    if (pageIndex < activityPages.length &&
        activityPages[pageIndex].isNotEmpty) {
      print("Using cached page $pageIndex");

      activityCurrentPageIndex = pageIndex;
      processFetchedActivities(activityPages[pageIndex]);
      notifyListeners();
      return;
    }

    // ❌ Prevent multiple calls
    if (isLoadingFetchActivity) return;

    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      // 🔥 IMPORTANT: Fetch missing pages sequentially
      for (int i = 0; i <= pageIndex; i++) {
        if (i < activityPages.length && activityPages[i].isNotEmpty) {
          continue; // already cached
        }

        print("Fetching page $i");

        await fetchSpecificActivityPage(i, callType);
      }

      // ✅ Show requested page
      if (pageIndex < activityPages.length) {
        activityCurrentPageIndex = pageIndex;
        processFetchedActivities(activityPages[pageIndex]);
      }
    } catch (e) {
      print("Error: $e");
    }

    isLoadingFetchActivity = false;
    notifyListeners();
  }

  Future<void> fetchSpecificActivityPage(int pageIndex, String callType) async {
    // Normalize callType
    if (callType == "All" || callType == "ALL") {
      callType = "ALL";
    } else if (callType == "Phone Orders") {
      callType = "PHONEORDER";
    } else if (callType == "Tickets Raised") {
      callType = "TICKET";
    } else if (callType == "Location Shifted") {
      callType = "SHIFT_LOCATION";
    } else if (callType == "Return Product") {
      callType = "PRODUCT RETURN";
    } else if (callType == "Service Request") {
      callType = "SERVICE_REQUEST";
    } else if (callType == "New Customer") {
      callType = "NEW CUSTOMER";
    } else if (callType == "New Connection") {
      callType = "NEW_CONNECTION";
    } else if (callType == "Other") {
      callType = "OTHERCALL";
    } else if (callType == "On Vacation") {
      callType = "MARK VACATION";
    }

    try {
      print("Fetching specific activity page: $pageIndex for callType: $callType via BigQuery");

      String? startDateStr;
      String? endDateStr;
      if (fromDate != null) {
        startDateStr = fromDate!.toUtc().toIso8601String();
      }
      if (toDate != null) {
        DateTime endOfDay = DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59, 999);
        endDateStr = endOfDay.toUtc().toIso8601String();
      }

      String reg = selectedActivityRegionn ?? selectedActivityRegion.value ?? "";
      String rt = selectedActivityRoute.value ?? "";
      String comp = selectedActivityComplaint.value ?? "";

      final uri = Uri.parse('$backendUrl/api/admin/fetch-activities-bigquery');
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'callType': callType,
          'searchText': activitySearchController.text,
          'productId': selectedProductName.value?.productId ?? "",
          'complaintTypeId': selectedComplaintType.value?.id ?? "",
          'startDate': startDateStr,
          'endDate': endDateStr,
          'region': reg,
          'channel': selectedChannelFilter ?? "",
          'agent': selectedAgentFilter ?? "",
          'addedBy': selectedAddedByFilter ?? "",
          'route': rt,
          'complaint': comp,
          'status': selectedStatusFilter ?? "",
          'acknowledgment': selectedAcknowledgmentFilter ?? "",
          'page': pageIndex,
          'pageSize': activityPageSize,
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true) {
          activityDocCount = _parseToInt(decoded['count']);
          final rawDocs = (decoded['data'] as List<dynamic>?) ?? [];
          final docs = rawDocs.map((item) {
            final mapData = _normalizeDocDataForMockSnapshot(Map<String, dynamic>.from(item as Map));
            return MockDocumentSnapshot(mapData);
          }).toList();

          while (activityPages.length <= pageIndex) {
            activityPages.add([]);
          }
          activityPages[pageIndex] = docs;
          activityCurrentPageIndex = pageIndex;
          if (docs.isNotEmpty) {
            activityLastDocument = docs.last;
          }
        }
      }
    } catch (e) {
      print("Error fetching specific activity page $pageIndex via BigQuery: $e");
      rethrow;
    }
  }

  Future<void> fetchSpecificActivityPages(
      int pageIndex, String callType) async {
    // Normalize callType (mapped from UI category names to database call types)
    if (callType == "All" || callType == "ALL") {
      callType = "ALL";
    } else if (callType == "Phone Orders") {
      callType = "PHONEORDER";
    } else if (callType == "Tickets Raised") {
      callType = "TICKET";
    } else if (callType == "Location Shifted") {
      callType = "SHIFT_LOCATION";
    } else if (callType == "Return Product") {
      callType = "PRODUCT RETURN";
    } else if (callType == "Service Request") {
      callType = "SERVICE_REQUEST";
    } else if (callType == "New Customer") {
      callType = "NEW CUSTOMER";
    } else if (callType == "New Connection") {
      callType = "NEW_CONNECTION";
    } else if (callType == "Other") {
      callType = "OTHERCALL";
    } else if (callType == "On Vacation") {
      callType = "MARK VACATION";
    }

    try {
      print(
          "Fetching specific activity page: $pageIndex for callType: $callType");

      // Build the base query with filters
      firestore.Query<Map<String, dynamic>> query =
          db.collection("CUSTOMER_CARE_LOGS");

      // Apply call type filter
      if (callType != "ALL") {
        if (callType == "Pending") {
          // No additional filter for pending
        } else if (callType == "MARK VACATION") {
          query = query
              .where("CALL_TYPE", isEqualTo: "MARK VACATION")
              .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
        } else if (callType == "PRODUCT RETURN") {
          query = query.where("CALL_TYPE", isEqualTo: "PRODUCT RETURN");
        } else {
          query = query.where("CALL_TYPE", isEqualTo: callType);
        }
      }

      // Apply search filter
      if (activitySearchController.text.isNotEmpty) {
        query = query.where("SEARCHABLE_FIELD",
            arrayContainsAny: [activitySearchController.text.toLowerCase()]);
      }

      // Apply date filters
      if (fromDate != null) {
        if (callType != "SHIFT_LOCATION") {
          query = query.where("EFFECTIVE_DATE",
              isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
        }
      }
      if (toDate != null) {
        if (callType != "SHIFT_LOCATION") {
          DateTime endOfDay =
              DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
          query = query.where("EFFECTIVE_DATE",
              isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
        }
      }

      // Apply region filter
      if (selectedActivityRegion.value != null &&
          selectedActivityRegion.value!.isNotEmpty &&
          selectedActivityRegion.value != "Select Region") {
        query = query.where("REGION", isEqualTo: selectedActivityRegion.value);
      }

      // Apply route filter
      if (selectedActivityRoute.value != null &&
          selectedActivityRoute.value!.isNotEmpty &&
          selectedActivityRoute.value != "Select Route") {
        query = query.where("ROUTE", isEqualTo: selectedActivityRoute.value);
      }

      // Order by date descending
      query = query.orderBy("EFFECTIVE_DATE", descending: true);

      // For direct page navigation, we need to skip to the specific page
      // Calculate how many documents to skip
      int documentsToSkip = pageIndex * activityPageSize;

      if (documentsToSkip > 0) {
        // Get a cursor document by fetching documents up to the skip position
        var cursorQuery = query.limit(documentsToSkip);
        var cursorSnapshot = await cursorQuery.get();

        if (cursorSnapshot.docs.length == documentsToSkip) {
          // Use the last document as cursor for the actual query
          query = query.startAfterDocument(cursorSnapshot.docs.last);
        } else {
          // Not enough documents to skip to this page
          print("Not enough documents to reach page $pageIndex");
          return;
        }
      }

      // Limit to page size
      query = query.limit(activityPageSize);

      // Execute the query
      final snapshot = await query.get();
      final documents = snapshot.docs;
      print("Fetched ${documents.length} documents for page $pageIndex");

      // Ensure activityPages has enough slots
      while (activityPages.length <= pageIndex) {
        activityPages.add([]); // Add empty lists for unfetched pages
      }

      // Store the fetched documents
      activityPages[pageIndex] = documents;
    } catch (e) {
      print("Error fetching specific activity page $pageIndex: $e");
      throw e;
    }
  }

  bool _isFetching = false;

  bool get isFetching => _isFetching;

  Future<void> fetchNextActivity(String callType) async {
    // Normalize callType (mapped from UI category names to database call types)
    if (callType == "All" || callType == "ALL") {
      callType = "ALL";
    } else if (callType == "Phone Orders") {
      callType = "PHONEORDER";
    } else if (callType == "Tickets Raised") {
      callType = "TICKET";
    } else if (callType == "Location Shifted") {
      callType = "SHIFT_LOCATION";
    } else if (callType == "Return Product") {
      callType = "PRODUCT RETURN";
    } else if (callType == "Service Request") {
      callType = "SERVICE_REQUEST";
    } else if (callType == "New Customer") {
      callType = "NEW CUSTOMER";
    } else if (callType == "New Connection") {
      callType = "NEW_CONNECTION";
    } else if (callType == "Other") {
      callType = "OTHERCALL";
    } else if (callType == "On Vacation") {
      callType = "MARK VACATION";
    }

    if (_isFetching) return; // Prevent multiple fetches
    _isFetching = true;
    print("Next activity fetch started");

    // Check if we've reached the total number of pages
    int totalPages = (activityDocCount / activityPageSize).ceil();
    if (activityCurrentPageIndex >= totalPages) {
      print("Reached end of pages");
      _isFetching = false;
      return;
    }

    isLoadingFetchActivity = true;
    notifyListeners();

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchNextActivity',
    );
    try {
      // Use startAfterDocument to ensure we get the next set of documents
      dynamic query = db
          .collection("CUSTOMER_CARE_LOGS")
          .where("CALL_TYPE", isEqualTo: callType)
          .orderBy("EFFECTIVE_DATE", descending: true)
          .startAfterDocument(activityLastDocument!)
          .limit(activityPageSize);

      final value1 = await query.get();
      session.trackRead('CUSTOMER_CARE_LOGS', 'get', value1.docs.length);

      if (value1.docs.isNotEmpty) {
        // Clear the existing activity list instead of appending
        // activityList.clear();
        // filterActivityList.clear();

        // Add the new page of documents to activityPages
        activityPages.add(value1.docs);

        // Update the last document for subsequent pagination
        activityLastDocument = value1.docs.last;

        // Increment current page index
        activityCurrentPageIndex++;

        // Process the new documents, replacing the existing data
        processFetchedActivities(value1.docs);

        print(
            "Fetched ${value1.docs.length} documents for page $activityCurrentPageIndex");
      } else {
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next activity: $error");
    } finally {
      isLoadingFetchActivity = false;
      _isFetching = false;
      session.end();
      notifyListeners();
    }
  }

  void fetchPreviousActivity() {
    print("Previous activity");

    // Ensure we don't go below the first page
    if (activityCurrentPageIndex <= 1) return;

    // Decrement page index
    activityCurrentPageIndex--;

    // Clear existing list
    activityList.clear();
    filterActivityList.clear();

    // If we have the page in our loaded pages, use it
    if (activityPages.isNotEmpty &&
        activityCurrentPageIndex - 1 < activityPages.length) {
      // Update last document to the last document of the previous page
      activityLastDocument = activityPages[activityCurrentPageIndex - 1].last;

      // Process the documents for this page, replacing existing data
      processFetchedActivities(activityPages[activityCurrentPageIndex - 1]);
    }

    notifyListeners();
  }

  ///old code
  // void  processFetchedActivities(List<DocumentSnapshot> docs) {
  //   print("Fetch dataaa");
  //   activityList.clear();
  //   filterActivityList.clear();
  //
  //   // Correctly calculate the start serial number
  //   int startSerialNumber =
  //       (activityCurrentPageIndex - 1) * activityPageSize + 1;
  //
  //   // Counters
  //   int newCustomerFiveGallonTotal = 0;
  //   int existingCustomerFiveGallonTotal = 0;
  //   int phoneOrderCustomerFiveGallonTotal = 0;
  //   int newCustomerMiniDispenserTotal = 0;
  //   int existingCustomerMiniDispenserTotal = 0;
  //   int phoneOrderCustomerMiniDispenserTotal = 0;
  //
  //   for (int i = 0; i < docs.length; i++) {
  //     try {
  //       var doc = docs[i];
  //       Map<String, dynamic> map = doc.data() as Map<String, dynamic>;
  //       String callType = map["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";
  //
  //       String createdAt = "-";
  //       if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
  //         createdAt = (map["CREATED_AT"] as Timestamp).toDate().toString();
  //       }
  //       String formattedTime = "-";
  //       if (map["TIME"] != null && map["TIME"] is String) {
  //         try {
  //           DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
  //           formattedTime = DateFormat('hh:mm a').format(parsedTime);
  //         } catch (e) {
  //           formattedTime =
  //               map["TIME"]; // Fallback to raw value if parsing fails
  //         }
  //       }
  //       String formattedDate = "-";
  //       if (map["DATE"] != null) {
  //         if (map["DATE"] is Timestamp) {
  //           formattedDate = DateFormat('dd-MM-yyyy')
  //               .format((map["DATE"] as Timestamp).toDate());
  //         } else if (map["DATE"] is String) {
  //           try {
  //             DateTime parsedDate = DateTime.parse(map["DATE"]);
  //             formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //           } catch (e) {
  //             formattedDate = map["DATE"]; // Fallback if parsing fails
  //           }
  //         }
  //       }
  //       String formattedVacationFromDate = "-";
  //       if (map["VACATION_FROM"] != null) {
  //         if (map["VACATION_FROM"] is Timestamp) {
  //           formattedVacationFromDate = DateFormat('dd-MM-yyyy')
  //               .format((map["VACATION_FROM"] as Timestamp).toDate());
  //         } else if (map["VACATION_FROM"] is String) {
  //           try {
  //             DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
  //             formattedVacationFromDate =
  //                 DateFormat('dd-MM-yyyy').format(parsedDate);
  //           } catch (e) {
  //             formattedVacationFromDate =
  //                 map["VACATION_FROM"]; // Fallback if parsing fails
  //           }
  //         }
  //       }
  //       String formattedNextDeliveryDate = "-";
  //       if (map["VACATION_NEXT_DELIVERY_DATE"] != null) {
  //         if (map["VACATION_NEXT_DELIVERY_DATE"] is Timestamp) {
  //           formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format(
  //               (map["VACATION_NEXT_DELIVERY_DATE"] as Timestamp).toDate());
  //         } else if (map["VACATION_NEXT_DELIVERY_DATE"] is String) {
  //           try {
  //             DateTime parsedDate =
  //                 DateTime.parse(map["VACATION_NEXT_DELIVERY_DATE"]);
  //             formattedNextDeliveryDate =
  //                 DateFormat('dd-MM-yyyy').format(parsedDate);
  //           } catch (e) {
  //             formattedNextDeliveryDate = map[
  //                 "VACATION_NEXT_DELIVERY_DATE"]; // Fallback if parsing fails
  //           }
  //         }
  //       }
  //       String formattedVacationToDate = "-";
  //       if (map["VACATION_TO"] != null) {
  //         if (map["VACATION_TO"] is Timestamp) {
  //           formattedVacationToDate = DateFormat('dd-MM-yyyy')
  //               .format((map["VACATION_TO"] as Timestamp).toDate());
  //         } else if (map["VACATION_TO"] is String) {
  //           try {
  //             DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
  //             formattedVacationToDate =
  //                 DateFormat('dd-MM-yyyy').format(parsedDate);
  //           } catch (e) {
  //             formattedVacationToDate =
  //                 map["VACATION_TO"]; // Fallback if parsing fails
  //           }
  //         }
  //       }
  //       String shiftedDate = "-";
  //       if (map["SHIFTING_DATE"] != null) {
  //         if (map["SHIFTING_DATE"] is Timestamp) {
  //           shiftedDate = DateFormat('dd-MM-yyyy')
  //               .format((map["SHIFTING_DATE"] as Timestamp).toDate());
  //         } else if (map["SHIFTING_DATE"] is String) {
  //           try {
  //             DateTime parsedDate = DateTime.parse(map["SHIFTING_DATE"]);
  //             shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //           } catch (e) {
  //             shiftedDate = map["SHIFTING_DATE"]; // Fallback if parsing fails
  //           }
  //         }
  //       }
  //       print("sssssssssss  $shiftedDate");
  //       String deliveryDate = "-";
  //       if (map["DELIVARY_DATE"] != null) {
  //         deliveryDate = map["DELIVARY_DATE"] ?? "-";
  //       }
  //
  //       // String phoneOrderDeliveryDate = "-";
  //       // if (map["PHONE_ORDER_DELIVERY_DATE"] != null) {
  //       //   phoneOrderDeliveryDate = (map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate().toString();
  //       //
  //       // }
  //       String phoneOrderDeliveryDate = "-";
  //       if (map["PHONE_ORDER_DELIVERY_DATE"] != null) {
  //         if (map["PHONE_ORDER_DELIVERY_DATE"] is Timestamp) {
  //           phoneOrderDeliveryDate = DateFormat('dd-MM-yyyy')
  //               .format((map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate());
  //         } else if (map["PHONE_ORDER_DELIVERY_DATE"] is String) {
  //           try {
  //             DateTime parsedDate = DateTime.parse(map["PHONE_ORDER_DELIVERY_DATE"]);
  //             phoneOrderDeliveryDate = DateFormat('dd-MM-yyyy').format(parsedDate);
  //           } catch (e) {
  //             phoneOrderDeliveryDate = map["PHONE_ORDER_DELIVERY_DATE"]; // Fallback if parsing fails
  //           }
  //         }
  //       }
  //
  //
  //       String  calledStatus= "";
  //       if ( map["CALLED_STATUS"] != null) {
  //         calledStatus = map["CALLED_STATUS"] ?? "-";
  //       }
  //
  //       String fiveGallonCount = "";
  //
  //       if (map != null && map.containsKey("FIVE_GALLON_BOTTLE")) {
  //         var fiveGallonData = map["FIVE_GALLON_BOTTLE"];
  //         int bottleCount = fiveGallonData["COUNT"] ?? 0;
  //
  //         fiveGallonCount =
  //             bottleCount.toString(); // Assign value to fiveGallonCount
  //         print("Five Gallon Bottle Quantity: $fiveGallonCount");
  //       } else {
  //         print("No Five Gallon Bottle data found.");
  //       }
  //
  //
  //
  //       bool isUrgentOrder=false;
  //       if(map["URGENT_ORDER"] !=null){
  //         isUrgentOrder = map["URGENT_ORDER"]?.toString().toLowerCase() == "yes";
  //       }
  //       List<SelectedProduct> selectedProductsForCC = [];
  //
  //       if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
  //         Map<String, dynamic> productsMap = Map<String, dynamic>.from(map["PRODUCTS"]);
  //         productsMap.forEach((productId, productData) {
  //           selectedProductsForCC.add(
  //             SelectedProduct.fromMap(productId, Map<String, dynamic>.from(productData)),
  //           );
  //         });
  //       }
  //       print("hhhhhhhhhh ${deliveryDate}");
  //
  //       dynamic imageData = map["image"];
  //
  //       String? imageUrl;
  //       Uint8List? imageBytes;
  //
  //       if (imageData != null) {
  //         try {
  //           if (imageData is Blob) {
  //             imageBytes =
  //                 (imageData as Blob).bytes; // Convert Blob to Uint8List
  //           } else if (imageData is String) {
  //             imageUrl = imageData; // It's already a URL
  //           }
  //         } catch (e) {
  //           print("Error handling image data: $e");
  //         }
  //       }
  //
  //       String custMessage="";
  //       if(map["CUSTOMER_MESSAGE"] !=null){
  //         custMessage=map["CUSTOMER_MESSAGE"];
  //       }
  //
  //
  //
  //       int miniDispenserCount = 0;
  //
  //       if (map.containsKey("PRODUCTS")) {
  //         var products = map["PRODUCTS"];
  //         if (products is Map) {
  //           products.forEach((key, value) {
  //             // Case insensitive check for any product containing "mini" and "dispenser"
  //             if (key.toString().toLowerCase().contains("mini") &&
  //                 key.toString().toLowerCase().contains("dispenser")) {
  //               if (value is Map && value.containsKey("QUANTITY")) {
  //                 var quantity = value["QUANTITY"];
  //                 miniDispenserCount = int.tryParse(quantity.toString()) ?? 0;
  //               }
  //             }
  //           });
  //         }
  //       }
  //
  //
  //
  //       if (callType == "NEW CUSTOMER") {
  //         newCustomerMiniDispenserTotal += miniDispenserCount;
  //       } else {
  //         existingCustomerMiniDispenserTotal += miniDispenserCount;
  //       }
  //
  //
  //       int bottleRack = 0;
  //       int hotcoolDispenser = 0;
  //
  //       // if (map.containsKey("PRODUCTS")) {
  //       //   var products = map["PRODUCTS"];
  //       //   if (products is Map) {
  //       //     products.forEach((key, value) {
  //       //       String lowerKey = key.toString().toLowerCase();
  //       //
  //       //       // MINI DISPENSER
  //       //       if (lowerKey.contains("mini") && lowerKey.contains("dispenser")) {
  //       //         if (value is Map && value.containsKey("QUANTITY")) {
  //       //           var quantity = value["QUANTITY"];
  //       //           miniDispenserCount = int.tryParse(quantity.toString()) ?? 0;
  //       //         }
  //       //       }
  //       //
  //       //       // HOT AND COOL DISPENSER
  //       //       else if (lowerKey.contains("hot") && lowerKey.contains("cool")) {
  //       //         if (value is Map && value.containsKey("QUANTITY")) {
  //       //           var quantity = value["QUANTITY"];
  //       //           hotcoolDispenser = int.tryParse(quantity.toString()) ?? 0;
  //       //         }
  //       //       }
  //       //
  //       //       // BOTTLE RACK
  //       //       else if (lowerKey.contains("bottle") && lowerKey.contains("rack")) {
  //       //         if (value is Map && value.containsKey("QUANTITY")) {
  //       //           var quantity = value["QUANTITY"];
  //       //           bottleRack = int.tryParse(quantity.toString()) ?? 0;
  //       //         }
  //       //       }
  //       //     });
  //       //   }
  //       // }
  //
  //       if (map.containsKey("PRODUCTS")) {
  //         var products = map["PRODUCTS"];
  //         if (products is Map) {
  //           products.forEach((key, value) {
  //             if (value is Map && value.containsKey("NAME") && value.containsKey("QUANTITY")) {
  //               String name = value["NAME"].toString().toLowerCase();
  //               var quantity = int.tryParse(value["QUANTITY"].toString()) ?? 0;
  //
  //               if (name.contains("mini") && name.contains("dispenser")) {
  //                 miniDispenserCount = quantity;
  //               } else if (name.contains("hot") && name.contains("cool")) {
  //                 hotcoolDispenser = quantity;
  //               } else if (name.contains("bottle") && name.contains("rack")) {
  //                 bottleRack = quantity;
  //               }
  //             }
  //           });
  //         }
  //       }
  //       if(callType=="PHONEORDER"){
  //         phoneOrderCustomerFiveGallonTotal+=miniDispenserCount;
  //         print("Mini Dispenser Count: $miniDispenserCount");
  //         print("Hot and Cool Dispenser Count: $hotcoolDispenser");
  //         print("Bottle Rack Count: $bottleRack");
  //       }
  //
  //       activityList.add(ActivityModel(
  //         startSerialNumber + i, // Correct serial number calculation
  //         doc.id,
  //         map["CALL_TYPE"] ?? "-",
  //         map["COMPLAINT_BRIEF"] ?? "-",
  //         createdAt,
  //         map["CUSTOMER_ID"] ?? "-",
  //         custMessage,
  //         map["NAME"] ?? "-",
  //         map["PHONE"] ?? "-",
  //         map["REGION"] ?? "-",
  //         map["ROUTE"] ?? "-",
  //         formattedDate,
  //         map["FORWARDED_BY_ID"] ?? "-",
  //         map["ADDED_BY_NAME"] ?? "-",
  //         map["ISSUE"] ?? "-",
  //         map["ROLE"] ?? "-",
  //         formattedTime,
  //         map["BUILDING_NAME"] ?? "-",
  //         map["CUSTOMER_CATEGORY"] ?? "-",
  //         map["DELIVARY_DAY"] ?? "-",
  //         map["FLOOR"] ?? "-",
  //         map["ROOM_NUMBER"] ?? "-",
  //         formattedVacationFromDate,
  //         formattedVacationToDate,
  //         map["ASSIGNED_TO"] ?? "-",
  //         map["DELIVERY_DAY"] ?? "-",
  //         map["DSR_IN_SHIFT"] ?? "-",
  //         map["LAND_MARK"] ?? "-",
  //         shiftedDate,
  //         map["SHIFTED_BUILDING_NAME"] ?? "-",
  //         map["SHIFTED_BUILDING_NUMBER"] ?? "-",
  //         map["SHIFTED_FLOOR"] ?? "-",
  //         map["SHIFTED_LAND_MARK"] ?? "-",
  //         map["SHIFTED_ROOM_NUMBER"] ?? "-",
  //         map["SHIFTED_STREET_NAME"] ?? "-",
  //         map["SHIFTED_REGION"] ?? "-",
  //         map["SHIFTED_ROUTE"] ?? "-",
  //         map["WEEKLY_CONSUMPTION"] ?? "-",
  //         map["LOCATION"] ?? "-",
  //         map["STREET_NAME"] ?? "-",
  //         map["MAIN_ROAD"] ?? "-",
  //         fiveGallonCount.toString(),
  //         miniDispenserCount.toString(),
  //         bottleRack.toString(),
  //         hotcoolDispenser.toString(),
  //           deliveryDate,
  //           map["CUSTOMER_STATUS"]??"-",
  //           formattedNextDeliveryDate,
  //           imageBytes,
  //         map["PAYMENT_TYPE"]??"-",
  //         map["REQUIRED_BOTTLES"]??"-",
  //         map["NEW_REGION"]??"-",
  //         map["NEW_ROUTE"]??"-",
  //         map["NEW_CUSTOMERCATEGORY"]??"-",
  //         map["NEW_BUILDINGNAME"]??"-",
  //         map["NEW_CUSTOMERNAME"]??"-",
  //           selectedProductsForCC,
  //           isUrgentOrder,
  //           phoneOrderDeliveryDate,
  //           calledStatus
  //
  //
  //
  //
  //
  //
  //
  //       ));
  //       print("dateeeee:     $deliveryDate");
  //
  //       print("act=={$map}");
  //       notifyListeners();
  //     } catch (e) {
  //       print("Unabble to fetch activity datass $e");
  //     }
  //   }
  //   filterActivityList = List.from(activityList);
  //   notifyListeners();
  // }
  ///2
//   void processFetchedActivities(List<DocumentSnapshot> docs) {
//     print("Fetch data");
//     activityList.clear();
//     filterActivityList.clear();
//
//     // Correctly calculate the start serial number
//     int startSerialNumber =
//         (activityCurrentPageIndex - 1) * activityPageSize + 1;
//
//     // Counters
//     int newCustomerFiveGallonTotal = 0;
//     int existingCustomerFiveGallonTotal = 0;
//     int phoneOrderCustomerFiveGallonTotal = 0;
//     int newCustomerMiniDispenserTotal = 0;
//     int existingCustomerMiniDispenserTotal = 0;
//     int phoneOrderCustomerMiniDispenserTotal = 0;
//
//     for (int i = 0; i < docs.length; i++) {
//       try {
//         var doc = docs[i];
//         Map<String, dynamic> map = doc.data() as Map<String, dynamic>;
//         String callType = map["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";
//
//         String createdAt = "-";
//         if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
//           createdAt = (map["CREATED_AT"] as Timestamp).toDate().toString();
//         }
//         String formattedTime = "-";
//         if (map["TIME"] != null && map["TIME"] is String) {
//           try {
//             DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
//             formattedTime = DateFormat('hh:mm a').format(parsedTime);
//           } catch (e) {
//             formattedTime = map["TIME"]; // Fallback to raw value if parsing fails
//           }
//         }
//         String formattedDate = "-";
//         if (map["DATE"] != null) {
//           if (map["DATE"] is Timestamp) {
//             formattedDate = DateFormat('dd-MM-yyyy')
//                 .format((map["DATE"] as Timestamp).toDate());
//           } else if (map["DATE"] is String) {
//             try {
//               DateTime parsedDate = DateTime.parse(map["DATE"]);
//               formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//             } catch (e) {
//               formattedDate = map["DATE"]; // Fallback if parsing fails
//             }
//           }
//         }
//         String formattedVacationFromDate = "-";
//         if (map["VACATION_FROM"] != null) {
//           if (map["VACATION_FROM"] is Timestamp) {
//             formattedVacationFromDate = DateFormat('dd-MM-yyyy')
//                 .format((map["VACATION_FROM"] as Timestamp).toDate());
//           } else if (map["VACATION_FROM"] is String) {
//             try {
//               DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
//               formattedVacationFromDate =
//                   DateFormat('dd-MM-yyyy').format(parsedDate);
//             } catch (e) {
//               formattedVacationFromDate = map["VACATION_FROM"]; // Fallback if parsing fails
//             }
//           }
//         }
//         String formattedNextDeliveryDate = "-";
//         if (map["VACATION_NEXT_DELIVERY_DATE"] != null) {
//           if (map["VACATION_NEXT_DELIVERY_DATE"] is Timestamp) {
//             formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format(
//                 (map["VACATION_NEXT_DELIVERY_DATE"] as Timestamp).toDate());
//           } else if (map["VACATION_NEXT_DELIVERY_DATE"] is String) {
//             try {
//               DateTime parsedDate = DateTime.parse(map["VACATION_NEXT_DELIVERY_DATE"]);
//               formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//             } catch (e) {
//               formattedNextDeliveryDate = map["VACATION_NEXT_DELIVERY_DATE"]; // Fallback if parsing fails
//             }
//           }
//         }
//         String formattedVacationToDate = "-";
//         if (map["VACATION_TO"] != null) {
//           if (map["VACATION_TO"] is Timestamp) {
//             formattedVacationToDate = DateFormat('dd-MM-yyyy')
//                 .format((map["VACATION_TO"] as Timestamp).toDate());
//           } else if (map["VACATION_TO"] is String) {
//             try {
//               DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
//               formattedVacationToDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//             } catch (e) {
//               formattedVacationToDate = map["VACATION_TO"]; // Fallback if parsing fails
//             }
//           }
//         }
//         String shiftedDate = "-";
//         if (map["SHIFTING_DATE"] != null) {
//           if (map["SHIFTING_DATE"] is Timestamp) {
//             shiftedDate = DateFormat('dd-MM-yyyy')
//                 .format((map["SHIFTING_DATE"] as Timestamp).toDate());
//           } else if (map["SHIFTING_DATE"] is String) {
//             try {
//               DateTime parsedDate = DateTime.parse(map["SHIFTING_DATE"]);
//               shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//             } catch (e) {
//               shiftedDate = map["SHIFTING_DATE"]; // Fallback if parsing fails
//             }
//           }
//         }
//
//         String deliveryDate = "-";
//         if (map["DELIVARY_DATE"] != null) {
//           deliveryDate = map["DELIVARY_DATE"] ?? "-";
//         }
//
//         String phoneOrderDeliveryDate = "-";
//         if (map["PHONE_ORDER_DELIVERY_DATE"] != null) {
//           if (map["PHONE_ORDER_DELIVERY_DATE"] is Timestamp) {
//             phoneOrderDeliveryDate = DateFormat('dd-MM-yyyy')
//                 .format((map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate());
//           } else if (map["PHONE_ORDER_DELIVERY_DATE"] is String) {
//             try {
//               DateTime parsedDate = DateTime.parse(map["PHONE_ORDER_DELIVERY_DATE"]);
//               phoneOrderDeliveryDate = DateFormat('dd-MM-yyyy').format(parsedDate);
//             } catch (e) {
//               phoneOrderDeliveryDate = map["PHONE_ORDER_DELIVERY_DATE"]; // Fallback if parsing fails
//             }
//           }
//         }
//
//         String calledStatus = "";
//         if (map["CALLED_STATUS"] != null) {
//           calledStatus = map["CALLED_STATUS"] ?? "-";
//         }
//
//         // Fixed Five Gallon Bottle processing
//         String fiveGallonCount = "0"; // Default to "0"
//         if (map.containsKey("FIVE_GALLON_BOTTLE") && map["FIVE_GALLON_BOTTLE"] != null) {
//           var fiveGallonData = map["FIVE_GALLON_BOTTLE"];
//           if (fiveGallonData is Map && fiveGallonData.containsKey("COUNT")) {
//             var count = fiveGallonData["COUNT"];
//             // Simply convert to string - don't try to use numeric methods
//             fiveGallonCount = count?.toString() ?? "0";
//             print("Five Gallon Bottle Quantity: $fiveGallonCount");
//           } else {
//             print("No Five Gallon Bottle data found.");
//           }
//         } else {
//           print("No Five Gallon Bottle data found.");
//         }
//
//         bool isUrgentOrder = false;
//         if (map["URGENT_ORDER"] != null) {
//           if (map["URGENT_ORDER"] is bool) {
//             isUrgentOrder = map["URGENT_ORDER"];
//           } else {
//             isUrgentOrder = map["URGENT_ORDER"]?.toString().toLowerCase() == "yes" ||
//                 map["URGENT_ORDER"]?.toString().toLowerCase() == "true";
//           }
//         }
//
//         List<SelectedProduct> selectedProductsForCC = [];
//         if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
//           Map<String, dynamic> productsMap = Map<String, dynamic>.from(map["PRODUCTS"]);
//           productsMap.forEach((productId, productData) {
//             if (productData is Map) {
//               try {
//                 selectedProductsForCC.add(
//                   SelectedProduct.fromMap(productId, Map<String, dynamic>.from(productData)),
//                 );
//               } catch (e) {
//                 print("Error processing product $productId: $e");
//               }
//             }
//           });
//         }
//
//         dynamic imageData = map["image"];
//         String? imageUrl;
//         Uint8List? imageBytes;
//
//         if (imageData != null) {
//           try {
//             if (imageData is Blob) {
//               imageBytes = (imageData as Blob).bytes; // Convert Blob to Uint8List
//             } else if (imageData is String) {
//               imageUrl = imageData; // It's already a URL
//             }
//           } catch (e) {
//             print("Error handling image data: $e");
//           }
//         }
//
//         String custMessage = "";
//         if (map["CUSTOMER_MESSAGE"] != null) {
//           custMessage = map["CUSTOMER_MESSAGE"].toString();
//         }
//
//         // Fixed product counting logic - HANDLE SPECIFIC ISSUE WITH "8" and "4"
//         int miniDispenserCount = 0;
//         int bottleRack = 0;
//         int hotcoolDispenser = 0;
//
//         if (map.containsKey("PRODUCTS") && map["PRODUCTS"] is Map) {
//           var products = map["PRODUCTS"];
//           products.forEach((key, value) {
//             if (value is Map) {
//               String productName = "";
//               String quantityStr = "0";
//
//               // Get product name
//               if (value.containsKey("NAME")) {
//                 productName = value["NAME"]?.toString().toLowerCase() ?? "";
//               } else {
//                 productName = key.toString().toLowerCase();
//               }
//
//               // Get quantity AS STRING first - this is where the error happens
//               if (value.containsKey("QUANTITY")) {
//                 // Just convert directly to string, avoid any numeric methods
//                 quantityStr = value["QUANTITY"]?.toString() ?? "0";
//
//                 // NOW parse from string to int safely
//                 try {
//                   int quantity = int.parse(quantityStr);
//
//                   // Categorize products
//                   if (productName.contains("mini") && productName.contains("dispenser")) {
//                     miniDispenserCount = quantity;
//                   } else if (productName.contains("hot") && productName.contains("cool")) {
//                     hotcoolDispenser = quantity;
//                   } else if (productName.contains("bottle") && productName.contains("rack")) {
//                     bottleRack = quantity;
//                   }
//                 } catch (e) {
//                   print("Error parsing quantity '$quantityStr' for $productName: $e");
//                   // Keep the default 0 value
//                 }
//               }
//             }
//           });
//         }
//
//         // Update totals based on call type
//         if (callType == "NEW CUSTOMER") {
//           newCustomerMiniDispenserTotal += miniDispenserCount;
//         } else if (callType == "EXISTING CUSTOMER") {
//           existingCustomerMiniDispenserTotal += miniDispenserCount;
//         } else if (callType == "PHONEORDER") {
//           phoneOrderCustomerFiveGallonTotal += miniDispenserCount;
//         }
//
//         // Add to activity list
//         activityList.add(ActivityModel(
//             startSerialNumber + i, // Correct serial number calculation
//             doc.id,
//             map["CALL_TYPE"] ?? "-",
//             map["COMPLAINT_BRIEF"] ?? "-",
//             createdAt,
//             map["CUSTOMER_ID"] ?? "-",
//             custMessage,
//             map["NAME"] ?? "-",
//             map["PHONE"] ?? "-",
//             map["REGION"] ?? "-",
//             map["ROUTE"] ?? "-",
//             formattedDate,
//             map["FORWARDED_BY_ID"] ?? "-",
//             map["ADDED_BY_NAME"] ?? "-",
//             map["ISSUE"] ?? "-",
//             map["ROLE"] ?? "-",
//             formattedTime,
//             map["BUILDING_NAME"] ?? "-",
//             map["CUSTOMER_CATEGORY"] ?? "-",
//             map["DELIVARY_DAY"] ?? "-",
//             map["FLOOR"] ?? "-",
//             map["ROOM_NUMBER"] ?? "-",
//             formattedVacationFromDate,
//             formattedVacationToDate,
//             map["ASSIGNED_TO"] ?? "-",
//             map["DELIVERY_DAY"] ?? "-",
//             map["DSR_IN_SHIFT"] ?? "-",
//             map["LAND_MARK"] ?? "-",
//             shiftedDate,
//             map["SHIFTED_BUILDING_NAME"] ?? "-",
//             map["SHIFTED_BUILDING_NUMBER"] ?? "-",
//             map["SHIFTED_FLOOR"] ?? "-",
//             map["SHIFTED_LAND_MARK"] ?? "-",
//             map["SHIFTED_ROOM_NUMBER"] ?? "-",
//             map["SHIFTED_STREET_NAME"] ?? "-",
//             map["SHIFTED_REGION"] ?? "-",
//             map["SHIFTED_ROUTE"] ?? "-",
//             map["WEEKLY_CONSUMPTION"] ?? "-",
//             map["LOCATION"] ?? "-",
//             map["STREET_NAME"] ?? "-",
//             map["MAIN_ROAD"] ?? "-",
//             fiveGallonCount,
//             miniDispenserCount.toString(),
//             bottleRack.toString(),
//             hotcoolDispenser.toString(),
//             deliveryDate,
//             map["CUSTOMER_STATUS"] ?? "-",
//             formattedNextDeliveryDate,
//             imageBytes,
//             map["PAYMENT_TYPE"] ?? "-",
//             map["REQUIRED_BOTTLES"] ?? "-",
//             map["NEW_REGION"] ?? "-",
//             map["NEW_ROUTE"] ?? "-",
//             map["NEW_CUSTOMERCATEGORY"] ?? "-",
//             map["NEW_BUILDINGNAME"] ?? "-",
//             map["NEW_CUSTOMERNAME"] ?? "-",
//             selectedProductsForCC,
//             isUrgentOrder,
//             phoneOrderDeliveryDate,
//             calledStatus
//         ));
//
//       } catch (e, stacktrace) {
//         print("Unable to fetch activity data: $e");
//         print("Stack trace: $stacktrace"); // Print stack trace to better identify the issue
//       }
//     }
//
//     filterActivityList = List.from(activityList);
//     notifyListeners();
//   }
  ///3
  Future<void> processFetchedActivities(List<DocumentSnapshot> docs) async {
    print("Fetch data");
    activityList.clear();
    filterActivityList.clear();

    // Correctly calculate the start serial number
    int startSerialNumber = activityCurrentPageIndex * activityPageSize + 1;

    // Counters
    int newCustomerFiveGallonTotal = 0;
    int existingCustomerFiveGallonTotal = 0;
    int phoneOrderCustomerFiveGallonTotal = 0;
    int newCustomerMiniDispenserTotal = 0;
    int existingCustomerMiniDispenserTotal = 0;
    int phoneOrderCustomerMiniDispenserTotal = 0;

    for (int i = 0; i < docs.length; i++) {
      try {
        var doc = docs[i];
        Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

        ///shib commented dont delete
        //fetching dsr bottle count
        String dsrCount = '-';
        // if(map["CUSTOMER_ID"] != null){
        //   String customerId = map["CUSTOMER_ID"];
        //   await db.collection("CUSTOMERS").doc(customerId).get().then((value){
        //     if(value.exists){
        //       Map<String, dynamic> custMap = value.data() as Map<String, dynamic>;
        //       if(custMap['DSR_BOTTLES'] != null){
        //         dsrCount = custMap['DSR_BOTTLES'].toString();
        //       }
        //     }
        //   });
        // }

        if (map['DSR_BOTTLES'] != null) {
          dsrCount = (map["DSR_BOTTLES"] ?? 0).toString();
        }

        String callType =
            map["CALL_TYPE"]?.toString().toUpperCase() ?? "EXISTING CUSTOMER";

        String createdAt = "-";
        if (map["CREATED_AT"] != null && map["CREATED_AT"] is Timestamp) {
          createdAt = (map["CREATED_AT"] as Timestamp).toDate().toString();
        }
        String formattedTime = "-";
        if (map["TIME"] != null && map["TIME"] is String) {
          try {
            DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
            formattedTime = DateFormat('hh:mm a').format(parsedTime);
          } catch (e) {
            formattedTime =
                map["TIME"]; // Fallback to raw value if parsing fails
          }
        }
        String formattedDate = "-";
        if (map["DATE"] != null) {
          if (map["DATE"] is Timestamp) {
            formattedDate = DateFormat('dd MMMM yyyy')
                .format((map["DATE"] as Timestamp).toDate());
          } else if (map["DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["DATE"]);
              formattedDate = DateFormat('dd MMMM yyyy').format(parsedDate);
            } catch (e) {
              formattedDate = map["DATE"]; // Fallback if parsing fails
            }
          }
        }
        String formattedVacationFromDate = "-";
        if (map["VACATION_FROM"] != null) {
          if (map["VACATION_FROM"] is Timestamp) {
            formattedVacationFromDate = DateFormat('dd-MM-yyyy')
                .format((map["VACATION_FROM"] as Timestamp).toDate());
          } else if (map["VACATION_FROM"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["VACATION_FROM"]);
              formattedVacationFromDate =
                  DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedVacationFromDate =
                  map["VACATION_FROM"]; // Fallback if parsing fails
            }
          }
        }
        String formattedNextDeliveryDate = "-";
        if (map["VACATION_NEXT_DELIVERY_DATE"] != null) {
          if (map["VACATION_NEXT_DELIVERY_DATE"] is Timestamp) {
            formattedNextDeliveryDate = DateFormat('dd-MM-yyyy').format(
                (map["VACATION_NEXT_DELIVERY_DATE"] as Timestamp).toDate());
          } else if (map["VACATION_NEXT_DELIVERY_DATE"] is String) {
            try {
              DateTime parsedDate =
                  DateTime.parse(map["VACATION_NEXT_DELIVERY_DATE"]);
              formattedNextDeliveryDate =
                  DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedNextDeliveryDate = map[
                  "VACATION_NEXT_DELIVERY_DATE"]; // Fallback if parsing fails
            }
          }
        }
        String formattedVacationToDate = "-";
        DateTime? vacationTo;
        if (map["VACATION_TO"] != null) {
          if (map["VACATION_TO"] is Timestamp) {
            vacationTo = (map["VACATION_TO"] as Timestamp).toDate();
            formattedVacationToDate = DateFormat('dd-MM-yyyy')
                .format((map["VACATION_TO"] as Timestamp).toDate());
          } else if (map["VACATION_TO"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["VACATION_TO"]);
              vacationTo = parsedDate;
              formattedVacationToDate =
                  DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              formattedVacationToDate =
                  map["VACATION_TO"]; // Fallback if parsing fails
            }
          }
        }
        String shiftedDate = "-";
        dynamic shiftDateVal = map["EFFECTIVE_DATE"] ?? map["SHIFTING_DATE"];
        if (shiftDateVal != null) {
          if (shiftDateVal is Timestamp) {
            shiftedDate = DateFormat('dd-MM-yyyy')
                .format((shiftDateVal as Timestamp).toDate());
          } else if (shiftDateVal is DateTime) {
            shiftedDate = DateFormat('dd-MM-yyyy').format(shiftDateVal);
          } else if (shiftDateVal is String) {
            try {
              DateTime parsedDate = DateTime.parse(shiftDateVal);
              shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              shiftedDate = shiftDateVal; // Fallback if parsing fails
            }
          }
        }

        String deliveryDate = "-";
        if (map["DELIVARY_DATE"] != null) {
          deliveryDate = map["DELIVARY_DATE"] ?? "-";
        }

        // String phoneOrderDeliveryDate = "-";
        // if (map["PHONE_ORDER_DELIVERY_DATE"] != null) {
        //   if (map["PHONE_ORDER_DELIVERY_DATE"] is Timestamp) {
        //     phoneOrderDeliveryDate = DateFormat('dd-MM-yyyy')
        //         .format(
        //         (map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp).toDate());
        //   } else if (map["PHONE_ORDER_DELIVERY_DATE"] is String) {
        //     try {
        //       DateTime parsedDate = DateTime.parse(
        //           map["PHONE_ORDER_DELIVERY_DATE"]);
        //       phoneOrderDeliveryDate =
        //           DateFormat('dd-MM-yyyy').format(parsedDate);
        //     } catch (e) {
        //       phoneOrderDeliveryDate =
        //       map["PHONE_ORDER_DELIVERY_DATE"]; // Fallback if parsing fails
        //     }
        //   }
        // }
        String phoneOrderDeliveryDate = "-";
        if (map["PHONE_ORDER_DELIVERY_DATE"] != null) {
          phoneOrderDeliveryDate =
              (map["PHONE_ORDER_DELIVERY_DATE"] as Timestamp)
                  .toDate()
                  .toString();
        }
        String calledStatus = "";
        if (map["CALLED_STATUS"] != null) {
          calledStatus = map["CALLED_STATUS"] ?? "-";
        }

        String calledBy = "";
        if (map["CALLED_BY"] != null) {
          calledBy = map["CALLED_BY"] ?? "-";
        }
        String calledDate = "";
        if (map["CALLED_DATE"] != null) {
          calledDate = map["CALLED_DATE"] ?? "-";
        }
        String calledTime = "";
        if (map["CALLED_TIME"] != null) {
          calledTime = map["CALLED_TIME"] ?? "-";
        }

        String subIssue = "";
        if (map["SUB_ISSUE"] != null) {
          subIssue = map["SUB_ISSUE"] ?? "-";
        }
        String subDetaiIssue = "";
        if (map["SUB_DETAILS_ISSUE"] != null) {
          subDetaiIssue = map["SUB_DETAILS_ISSUE"] ?? "-";
        }

        String mainIssue = "";
        if (map["MAIN_ISSUE"] != null) {
          mainIssue = map["MAIN_ISSUE"] ?? "-";
        }
        String phoneOrderStatus = map["PHONE_ORDER_STATUS"]?.toString() ?? "-";
        String phoneOrderPaymentStatus =
            map["PHONE_ORDER_PAYMENT_STATUS"]?.toString() ?? "-";

        // Handle CREATED_AT as DateTime
        DateTime createdAtDateTime =
            DateTime.now(); // Default to current time if null
        if (map["EFFECTIVE_DATE"] != null &&
            map["EFFECTIVE_DATE"] is Timestamp) {
          createdAtDateTime = (map["EFFECTIVE_DATE"] as Timestamp).toDate();
        }

        // IMPROVED: Comprehensive Five Gallon Bottle Count handling
        String fiveGallonCount = "0"; // Default to "0"

        // Method 1: Direct FIVE_GALLON_BOTTLE map (for phone orders)
        if (map.containsKey("FIVE_GALLON_BOTTLE") &&
            map["FIVE_GALLON_BOTTLE"] != null) {
          try {
            var fiveGallonData = map["FIVE_GALLON_BOTTLE"];
            if (fiveGallonData is Map && fiveGallonData.containsKey("COUNT")) {
              var count = fiveGallonData["COUNT"];
              fiveGallonCount = count?.toString() ?? "0";
            }
          } catch (e) {
            print("Error processing direct Five Gallon data: $e");
          }
        }
        // Method 2: Look in PRODUCTS for five gallon bottles (for new and existing customers)
        else if (map.containsKey("PRODUCTS") && map["PRODUCTS"] is Map) {
          try {
            Map<String, dynamic> products =
                Map<String, dynamic>.from(map["PRODUCTS"]);

            // Look for products with "five" and "gallon" or "5" and "gallon" in the name/key
            products.forEach((key, value) {
              String productKey = key.toString().toLowerCase();
              String productName = "";

              if (value is Map && value.containsKey("NAME")) {
                productName = value["NAME"]?.toString().toLowerCase() ?? "";
              }

              // Check both key and name for five gallon
              bool isFiveGallon = (productKey.contains("five") &&
                      productKey.contains("gallon")) ||
                  (productKey.contains("5") && productKey.contains("gallon")) ||
                  (productName.contains("five") &&
                      productName.contains("gallon")) ||
                  (productName.contains("5") && productName.contains("gallon"));

              if (isFiveGallon &&
                  value is Map &&
                  value.containsKey("QUANTITY")) {
                String qty = value["QUANTITY"]?.toString() ?? "0";
                // Only update if we found something
                if (qty != "0") {
                  fiveGallonCount = qty;
                }
              }
            });
          } catch (e) {
            print("Error finding Five Gallon in products: $e");
          }
        }

        // Method 3: Check for direct fields
        if (fiveGallonCount == "0") {
          List<String> possibleFieldNames = [
            "FIVE_GALLON_COUNT",
            "FIVE_GALLON",
            "5_GALLON_COUNT",
            "5_GALLON",
            "BOTTLE_COUNT",
            "FIVEGALLON"
          ];

          for (String fieldName in possibleFieldNames) {
            if (map.containsKey(fieldName) && map[fieldName] != null) {
              fiveGallonCount = map[fieldName].toString();
              break;
            }
          }
        }

        // Method 4: Look for a REQUIRED_BOTTLES field
        if (fiveGallonCount == "0" &&
            map.containsKey("REQUIRED_BOTTLES") &&
            map["REQUIRED_BOTTLES"] != null) {
          fiveGallonCount = map["REQUIRED_BOTTLES"].toString();
        }

        // Method 5: Look for WEEKLY_CONSUMPTION as a fallback
        if (fiveGallonCount == "0" &&
            map.containsKey("WEEKLY_CONSUMPTION") &&
            map["WEEKLY_CONSUMPTION"] != null) {
          String weeklyConsumption = map["WEEKLY_CONSUMPTION"].toString();
          if (weeklyConsumption != "-" && weeklyConsumption.isNotEmpty) {
            fiveGallonCount = weeklyConsumption;
          }
        }

        // If we still have no value, keep it as "0"
        if (fiveGallonCount == "0") {
          print("No Five Gallon Bottle data found.");
        }

        bool isUrgentOrder = false;
        if (map["URGENT_ORDER"] != null) {
          if (map["URGENT_ORDER"] is bool) {
            isUrgentOrder = map["URGENT_ORDER"];
          } else {
            isUrgentOrder =
                map["URGENT_ORDER"]?.toString().toLowerCase() == "yes" ||
                    map["URGENT_ORDER"]?.toString().toLowerCase() == "true";
          }
        }

        List<SelectedProduct> selectedProductsForCC = [];
        if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
          Map<String, dynamic> productsMap =
              Map<String, dynamic>.from(map["PRODUCTS"]);
          productsMap.forEach((productId, productData) {
            if (productData is Map) {
              try {
                selectedProductsForCC.add(
                  SelectedProduct.fromMap(
                      productId, Map<String, dynamic>.from(productData)),
                );
              } catch (e) {
                print("Error processing product $productId: $e");
              }
            }
          });
        }

        dynamic imageData = map["TRANSACTION_IMAGE"] ??
            map["DOCUMENT_IMAGE"] ??
            map["image"] ??
            map["photo"] ??
            map["TRANSACTION_IMAGE_BYTES"] ??
            map["DOCUMENT_IMAGE_BYTES"];
        String? imageUrl;
        Uint8List? imageBytes;

        if (imageData != null) {
          try {
            if (imageData is Blob) {
              imageBytes = (imageData as Blob).bytes;
            } else if (imageData is Uint8List) {
              imageBytes = imageData;
            } else if (imageData is List<int>) {
              imageBytes = Uint8List.fromList(imageData);
            } else if (imageData is List) {
              imageBytes = Uint8List.fromList(List<int>.from(imageData));
            } else if (imageData is Map && imageData.containsKey('data')) {
              final dataList = imageData['data'];
              if (dataList is List) {
                imageBytes = Uint8List.fromList(List<int>.from(dataList));
              }
            } else if (imageData is String && imageData.trim().isNotEmpty) {
              if (imageData.startsWith('http')) {
                imageUrl = imageData;
              } else {
                try {
                  String base64Str = imageData.trim();
                  if (base64Str.contains(',')) {
                    base64Str = base64Str.split(',').last;
                  }
                  imageBytes = base64Decode(base64Str);
                } catch (_) {
                  imageUrl = imageData;
                }
              }
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }

        String custMessage = "";

        if (map["CUSTOMER_MESSAGE"] != null) {
          custMessage = map["CUSTOMER_MESSAGE"].toString();
        }
        print("kfhvkjskjvskd" + custMessage);

        // Product counting logic with error handling
        int miniDispenserCount = 0;
        int bottleRack = 0;
        int hotcoolDispenser = 0;

        if (map.containsKey("PRODUCTS") && map["PRODUCTS"] is Map) {
          try {
            var products = map["PRODUCTS"];
            products.forEach((key, value) {
              if (value is Map) {
                String productName = "";
                String quantityStr = "0";

                // Get product name
                if (value.containsKey("NAME")) {
                  productName = value["NAME"]?.toString().toLowerCase() ?? "";
                } else {
                  productName = key.toString().toLowerCase();
                }

                // Get quantity AS STRING first
                if (value.containsKey("QUANTITY")) {
                  quantityStr = value["QUANTITY"]?.toString() ?? "0";

                  // Parse from string to int safely
                  try {
                    int quantity = int.parse(quantityStr);

                    // Categorize products
                    if (productName.contains("mini") &&
                        productName.contains("dispenser")) {
                      miniDispenserCount = quantity;
                    } else if (productName.contains("hot") &&
                        productName.contains("cool")) {
                      hotcoolDispenser = quantity;
                    } else if (productName.contains("bottle") &&
                        productName.contains("rack")) {
                      bottleRack = quantity;
                    }
                  } catch (e) {
                    print(
                        "Error parsing quantity '$quantityStr' for $productName: $e");
                    // Keep the default 0 value
                  }
                }
              }
            });
          } catch (e) {
            print("Error processing products: $e");
          }
        }

        String addedByRegion = map["ADDED_BY_REGION"]?.toString() ?? "-";
        String addedByRoute =
            (map["ADDED_BY_ROUTE"]?.toString().isEmpty ?? true)
                ? (map["ADDED_BY_ROUTE_NUMBER"]?.toString() ?? "-")
                : (map["ADDED_BY_ROUTE"]?.toString() ?? "-");

        String addedByCustomerType =
            (map["ADDED_BY_CUSTOMER_TYPE"]?.toString().isEmpty ?? true)
                ? (map["ADDED_BY_CUSTOMER_CATEGORY"]?.toString() ?? "-")
                : (map["ADDED_BY_CUSTOMER_TYPE"]?.toString() ?? "-");

        String addedByCustomerName =
            map["ADDED_BY_CUSTOMER_NAME"]?.toString() ?? "-";
        String addedByBuildingName =
            map["ADDED_BY_BUILDING_NAME"]?.toString() ?? "-";
        // Update totals based on call type
        try {
          int fiveGallonCountInt = int.tryParse(fiveGallonCount) ?? 0;

          if (callType == "NEW CUSTOMER") {
            newCustomerFiveGallonTotal += fiveGallonCountInt;
            newCustomerMiniDispenserTotal += miniDispenserCount;
          } else if (callType == "EXISTING CUSTOMER") {
            existingCustomerFiveGallonTotal += fiveGallonCountInt;
            existingCustomerMiniDispenserTotal += miniDispenserCount;
          } else if (callType == "PHONEORDER") {
            phoneOrderCustomerFiveGallonTotal += fiveGallonCountInt;
            phoneOrderCustomerMiniDispenserTotal += miniDispenserCount;
          }
        } catch (e) {
          print("Error updating totals: $e");
        }

        double shiftLocLat = (map["SHIFTED_STREET_LAT"]) ?? 0;
        double shiftLocLong = (map["SHIFTED_STREET_LONG"]) ?? 0;
        String shiftedStatus = map["SHIFTED_STATUS"]?.toString() ?? "-";

        // Handle SCHEDULED DATE
        String phoneRescheduledDate = "-";
        if (map["PHONE_ORDER_RESCHEDULED_DATE"] != null) {
          if (map["PHONE_ORDER_RESCHEDULED_DATE"] is Timestamp) {
            phoneRescheduledDate = DateFormat('dd-MM-yyyy').format(
                (map["PHONE_ORDER_RESCHEDULED_DATE"] as Timestamp).toDate());
          } else if (map["PHONE_ORDER_RESCHEDULED_DATE"] is String) {
            String str = (map["PHONE_ORDER_RESCHEDULED_DATE"] as String).trim();
            if (str.isNotEmpty && str != "-" && str != "null") {
              DateTime? parsed = DateTime.tryParse(str);
              if (parsed != null) {
                phoneRescheduledDate =
                    DateFormat('dd-MM-yyyy').format(parsed);
              } else {
                try {
                  DateTime parsedDMY = DateFormat('dd-MM-yyyy').parse(str);
                  phoneRescheduledDate =
                      DateFormat('dd-MM-yyyy').format(parsedDMY);
                } catch (_) {
                  try {
                    DateTime parsedSlash = DateFormat('dd/MM/yyyy').parse(str);
                    phoneRescheduledDate =
                        DateFormat('dd-MM-yyyy').format(parsedSlash);
                  } catch (_) {
                    phoneRescheduledDate = str;
                  }
                }
              }
            }
          }
        }
        String rescheduledDate = "-";
        dynamic rawRescheduledVal = map["PHONE_ORDER_RESCHEDULED_DATE"] ??
            map["RESCHEDULED_DATE"] ??
            map["RESCHEDULED_DATE_STR"] ??
            map["PHONE_ORDER_RESCHEDULED_DATE_TIME"] ??
            map["RESCHEDULED_BY_DATE"] ??
            map["RescheduledByDate"] ??
            map["PHONE_ORDER_SCHEDULED_DATE"];
        if (rawRescheduledVal != null) {
          final bool isDateOnlyString = rawRescheduledVal is String &&
              RegExp(r'^\d{2,4}[-/]\d{2}[-/]\d{2,4}$')
                  .hasMatch(rawRescheduledVal.trim());
          if ((callType == 'TICKET' || callType == 'TICKETS RAISED') &&
              callType != 'PHONEORDER' &&
              callType != 'PHONE ORDER' &&
              callType != 'PHONE_ORDER' &&
              !isDateOnlyString) {
            rescheduledDate =
                ActivityModel.formatToUAEFormattedTime(rawRescheduledVal);
            if (rescheduledDate == "-" && rawRescheduledVal is String) {
              rescheduledDate = rawRescheduledVal.trim();
            }
          } else {
            if (rawRescheduledVal is Timestamp) {
              rescheduledDate = DateFormat('dd-MM-yyyy')
                  .format(rawRescheduledVal.toDate());
            } else if (rawRescheduledVal is DateTime) {
              rescheduledDate = DateFormat('dd-MM-yyyy').format(rawRescheduledVal);
            } else if (rawRescheduledVal is String) {
              String str = rawRescheduledVal.trim();
              if (str.isNotEmpty && str != "-" && str != "null" && str != "N/A") {
                DateTime? parsed = DateTime.tryParse(str);
                if (parsed != null) {
                  rescheduledDate = DateFormat('dd-MM-yyyy').format(parsed);
                } else {
                  try {
                    DateTime parsedDMY = DateFormat('dd-MM-yyyy').parse(str);
                    rescheduledDate = DateFormat('dd-MM-yyyy').format(parsedDMY);
                  } catch (_) {
                    try {
                      DateTime parsedSlash = DateFormat('dd/MM/yyyy').parse(str);
                      rescheduledDate = DateFormat('dd-MM-yyyy').format(parsedSlash);
                    } catch (_) {
                      rescheduledDate = str;
                    }
                  }
                }
              }
            }
          }
        }

        String cancelledOrderStatus =
            map["CANCELLED_ORDER_STATUS"]?.toString() ?? "-";

        // Handle image
        Uint8List? transactionBytes = imageBytes;

        Map<String, dynamic>? productReturnData;
        if (map["PRODUCT_RETURN_DATA"] != null &&
            map["PRODUCT_RETURN_DATA"] is Map) {
          productReturnData =
              Map<String, dynamic>.from(map["PRODUCT_RETURN_DATA"]);
          // Ensure nested structure is preserved
          if (productReturnData!['fiveGallonBottle'] != null &&
              productReturnData!['fiveGallonBottle'] is Map) {
            productReturnData!['fiveGallonBottle'] = Map<String, dynamic>.from(
                productReturnData!['fiveGallonBottle']);
          }
          if (productReturnData!['products'] != null &&
              productReturnData!['products'] is Map) {
            productReturnData!['products'] =
                Map<String, dynamic>.from(productReturnData!['products']);
          }
        }

        Uint8List? transactionImage = imageBytes;
        DateTime? returnDate;
        if (map["RETURN_DATE"] != null) {
          if (map["RETURN_DATE"] is Timestamp) {
            returnDate = (map["RETURN_DATE"] as Timestamp).toDate();
          } else if (map["RETURN_DATE"] is String) {
            try {
              returnDate = DateTime.parse(map["RETURN_DATE"]);
            } catch (e) {
              returnDate = null;
            }
          }
        }
        String completedBy = map["COMPLETED_BY_NAME"]?.toString() ?? "";
        String completedById = map["COMPLETED_BY_ID"]?.toString() ?? "";
        String acknowledgedBy = map["ACKNOWLEDGED_BY"]?.toString() ?? "-";

        // Handle ACKNOWLEDGED_AT
        String acknowledgedAt = "-";
        dynamic rawAcknowledgedAt = map["ACKNOWLEDGED_AT"] ??
            map["ACKNOWLEDGED_DATE"] ??
            map["ACCEPTED_DATE"] ??
            map["ACCEPTED_AT"] ??
            map["REJECTED_DATE"] ??
            map["REJECTED_AT"] ??
            map["APPROVED_REJECTED_DATE"] ??
            map["ATTENDED_DATE"] ??
            map["ATTENDED_AT"];
        final bool isTargetAckType = (callType == 'TICKET' ||
                callType == 'TICKETS RAISED' ||
                callType == 'SHIFT_LOCATION' ||
                callType == 'LOCATION SHIFTED' ||
                callType == 'PRODUCT RETURN' ||
                callType == 'RETURN PRODUCT' ||
                callType == 'NEW_CONNECTION' ||
                callType == 'NEW CONNECTION' ||
                callType == 'OTHERCALL' ||
                callType == 'OTHER' ||
                callType == 'OTHER CALL') &&
            callType != 'PHONEORDER' &&
            callType != 'PHONE ORDER' &&
            callType != 'PHONE_ORDER';
        if (rawAcknowledgedAt != null) {
          if (isTargetAckType) {
            acknowledgedAt =
                ActivityModel.formatToUAEFormattedTime(rawAcknowledgedAt);
            if (acknowledgedAt == "-" && rawAcknowledgedAt is String) {
              String str = rawAcknowledgedAt.trim();
              if (str.isNotEmpty && str != 'null' && str != '-') {
                acknowledgedAt = str;
              }
            }
          } else {
            if (rawAcknowledgedAt is Timestamp) {
              acknowledgedAt = DateFormat('dd MMM yyyy, hh:mm a')
                  .format(rawAcknowledgedAt.toDate());
            } else if (rawAcknowledgedAt is DateTime) {
              acknowledgedAt =
                  DateFormat('dd MMM yyyy, hh:mm a').format(rawAcknowledgedAt);
            } else if (rawAcknowledgedAt is String &&
                rawAcknowledgedAt.trim().isNotEmpty &&
                rawAcknowledgedAt != 'null' &&
                rawAcknowledgedAt != '-') {
              DateTime? parsed = DateTime.tryParse(rawAcknowledgedAt);
              if (parsed != null) {
                acknowledgedAt =
                    DateFormat('dd MMM yyyy, hh:mm a').format(parsed);
              } else {
                acknowledgedAt = rawAcknowledgedAt;
              }
            }
          }
        }

        String deliveryTime = "-";
        final rawDelTime = map["DELIVERY_TIME"] ??
            map["PHONE_ORDER_DELIVERY_TIME"] ??
            map["DELIVERY_TIME_SLOT"] ??
            map["TIME_SLOT"] ??
            map["DELIVERY_SLOT"] ??
            map["PREFERED_DELIVERY_TIME"] ??
            map["PREFERRED_DELIVERY_TIME"] ??
            map["PREFERED_TIME"] ??
            map["PREFERRED_TIME"] ??
            map["SLOT"];
        if (rawDelTime != null &&
            rawDelTime.toString().trim().isNotEmpty &&
            rawDelTime.toString().trim() != "-" &&
            rawDelTime.toString().trim() != "null" &&
            rawDelTime.toString().trim() != "N/A") {
          if (rawDelTime is Timestamp) {
            deliveryTime = DateFormat('hh:mm a')
                .format((rawDelTime as Timestamp).toDate());
          } else if (rawDelTime is DateTime) {
            deliveryTime = DateFormat('hh:mm a').format(rawDelTime as DateTime);
          } else if (rawDelTime is String) {
            String rawStr = (rawDelTime as String).trim();
            if (rawStr.isNotEmpty && rawStr != "-" && rawStr != "null" && rawStr != "N/A") {
              DateTime? parsed = DateTime.tryParse(rawStr);
              if (parsed != null) {
                deliveryTime = DateFormat('hh:mm a').format(parsed);
              } else {
                try {
                  DateTime parsedTime = DateFormat('yyyy-MM-dd HH:mm:ss').parse(rawStr);
                  deliveryTime = DateFormat('hh:mm a').format(parsedTime);
                } catch (_) {
                  try {
                    DateTime parsedSimple = DateFormat('HH:mm:ss').parse(rawStr);
                    deliveryTime = DateFormat('hh:mm a').format(parsedSimple);
                  } catch (_) {
                    try {
                      DateTime parsedHM = DateFormat('HH:mm').parse(rawStr);
                      deliveryTime = DateFormat('hh:mm a').format(parsedHM);
                    } catch (_) {
                      deliveryTime = rawStr;
                    }
                  }
                }
              }
            }
          }
        }
        if ((deliveryTime == "-" || deliveryTime.isEmpty) && map["COMPLETED_BY_DATE"] != null) {
          if (map["COMPLETED_BY_DATE"] is Timestamp) {
            try {
              DateTime completedDateTime =
                  (map["COMPLETED_BY_DATE"] as Timestamp).toDate();
              deliveryTime = DateFormat('hh:mm a').format(completedDateTime);
            } catch (e) {
              deliveryTime = "-";
            }
          } else if (map["COMPLETED_BY_DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["COMPLETED_BY_DATE"]);
              deliveryTime = DateFormat('hh:mm a').format(parsedDate);
            } catch (e) {
              deliveryTime = "-";
            }
          }
        }
        String rejectionRemark = map["REJECTION_REMARK"]?.toString() ?? "";

        DateTime effectiveDate = _parseDateTime(map["EFFECTIVE_DATE"]);

        if (effectiveDate.year == 1970) {
          effectiveDate = createdAtDateTime;
        }

        final activityObj = ActivityModel(
          startSerialNumber + i,
          // Correct serial number calculation
          doc.id,
          map["CALL_TYPE"]?.toString() ?? "-",
          map["COMPLAINT_BRIEF"]?.toString() ?? "-",
          createdAt,
          map["CUSTOMER_ID"]?.toString() ?? "-",
          custMessage,
          map["CUSTOMER_NAME"]?.toString() ?? "-",
          map["CUSTOMER_WHATSAP"]?.toString() ?? "-",
          map["CUSTOMER_PHONE_NUMBERS"] is List
              ? map["CUSTOMER_PHONE_NUMBERS"]
              : [],
          map["REGION"]?.toString() ?? "-",
          map["ROUTE"]?.toString() ?? map["ROUTE_NUMBER"]?.toString() ?? "-",
          formattedDate,
          (map["BOOKING_AGENT_ID"] ?? map["FORWARDED_BY_ID"] ?? "-").toString(),
          (map["BOOKING_AGENT"]?.toString().trim().isNotEmpty == true &&
                  map["BOOKING_AGENT"]?.toString().trim() != "-" &&
                  map["BOOKING_AGENT"]?.toString().trim() != "null")
              ? map["BOOKING_AGENT"].toString().trim()
              : (map["ADDED_BY_NAME"]?.toString().trim().isNotEmpty == true &&
                      map["ADDED_BY_NAME"]?.toString().trim() != "-" &&
                      map["ADDED_BY_NAME"]?.toString().trim() != "null")
                  ? map["ADDED_BY_NAME"].toString().trim()
                  : (map["ORDER_BY_NAME"]?.toString() ?? "-"),
          map["ISSUE"]?.toString() ?? "-",
          map["ROLE"]?.toString() ?? "-",
          formattedTime,
          map["BUILDING_NAME"]?.toString() ?? "-",
          map["CUSTOMER_CATEGORY"]?.toString() ?? "-",
          map["DELIVARY_DAY"] is List
              ? map["DELIVARY_DAY"]
              : (map["DELIVARY_DAY"] != null ? [map["DELIVARY_DAY"]] : []),
          map["FLOOR"]?.toString() ?? "-",
          map["ROOM_NUMBER"]?.toString() ?? "-",
          formattedVacationFromDate,
          formattedVacationToDate,
          vacationTo,
          map["ASSIGNED_TO"]?.toString() ?? "-",
          List<String>.from(map["ASSIGNED_STAFF_NAME"] ?? []),
          List<String>.from(map["DELIVERY_DAYS"] ?? []),

          map["DELIVERY_DAY"] is List
              ? map["DELIVERY_DAY"]
              : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"]] : []),
          map["DSR_IN_SHIFT"]?.toString() ?? "-",
          map["LAND_MARK"]?.toString() ?? "-",
          shiftedDate,
          map["SHIFTED_BUILDING_NAME"]?.toString() ?? "-",
          map["SHIFTED_BUILDING_NUMBER"]?.toString() ?? "-",
          map["SHIFTED_FLOOR"]?.toString() ?? "-",
          map["SHIFTED_LAND_MARK"]?.toString() ?? "-",
          map["SHIFTED_ROOM_NUMBER"]?.toString() ?? "-",
          map["SHIFTED_STREET_NAME"]?.toString() ?? "-",
          map["SHIFTED_REGION"]?.toString() ?? "-",
          map["SHIFTED_ROUTE"]?.toString() ?? "-",
          //map["WEEKLY_CONSUMPTION"] ?? "-",
          dsrCount,
          map["LOCATION"]?.toString() ?? "-",
          map["STREET_NAME"]?.toString() ?? "-",
          map["MAIN_ROAD"]?.toString() ?? "-",
          fiveGallonCount,
          miniDispenserCount.toString(),
          bottleRack.toString(),
          hotcoolDispenser.toString(),
          deliveryDate,
          // map["COMPLAINT_STATUS"] ?? "-",
          map["COMPLAINT_STATUS"] ??
              map["CUSTOMER_STATUS"]?.toString() ??
              "PENDING",
          formattedNextDeliveryDate,
          imageBytes,
          map["PAYMENT_TYPE"] is List
              ? (map["PAYMENT_TYPE"] as List).isNotEmpty
                  ? map["PAYMENT_TYPE"][0].toString()
                  : "-"
              : map["PAYMENT_TYPE"]?.toString() ?? "-",
          _parseToInt(map["REQUIRED_BOTTLES"]),
          map["NEW_REGION"]?.toString() ?? "-",
          map["NEW_ROUTE"]?.toString() ?? "-",
          map["NEW_CUSTOMERCATEGORY"]?.toString() ?? "-",
          map["NEW_BUILDINGNAME"]?.toString() ?? "-",
          map["NEW_CUSTOMERNAME"]?.toString() ?? "-",
          selectedProductsForCC,
          isUrgentOrder,
          phoneOrderDeliveryDate,
          map["PHONE_ORDER_ID"]?.toString() ?? "-",
          calledStatus,
          calledBy,
          calledDate,
          calledTime,
          subIssue,
          subDetaiIssue,
          mainIssue,
          createdAtDateTime,
          phoneOrderStatus,
          phoneOrderPaymentStatus,
          map["CUSTOMER_PHONE"]?.toString() ?? "-",
          map["SHIFTING_LOCATION"]?.toString() ?? "No Location selected",
          map["CANCELLATION_REASON"]?.toString() ?? "",
          shiftLocLat,
          shiftLocLong,
          shiftedStatus,
          addedByRegion,
          addedByRoute,
          addedByCustomerType,
          addedByCustomerName,
          addedByBuildingName,
          map["ADDED_BY_BUILDING_NUMBER"]?.toString() ?? "-",
          map["VACATION_STATUS"]?.toString() ?? "",
          map["COMPLAINT_STATUS"]?.toString() ?? "",
          phoneRescheduledDate,
          rescheduledDate,
          int.tryParse(map["DSR_BOTTLES"]?.toString() ?? "0") ?? 0,
          map["ATTENDED_BY_NAME"]?.toString() ?? "",
          cancelledOrderStatus,
          map["ASSIGNED_ROUTE"]?.toString() ?? "",
          map["RETURN_STATUS"]?.toString() ?? "PENDING",
          productReturnData,
          map['CALL_TYPE_STATUS']?.toString() ?? "PENDING",
          transactionBytes,
          returnDate,
          effectiveDate,
          map["remark"]?.toString() ?? "-",
          map["SELECTED_CHANNEL"]?.toString() ?? "-",
          map["ORDERED_PRODUCTS"] != null
              ? Map<String, dynamic>.from(map["ORDERED_PRODUCTS"])
              : null,
          map["BUILDING_NUMBER"]?.toString() ?? "-",
          map["BUILDING_LOCATION"]?.toString() ?? "-",
          map["EMAIL_ID"]?.toString() ?? "-",
          _parseToInt(map["CUSTOMER_PRICE"]),
          map["DND_STATUS"]?.toString() ?? "-",
          map["CURRENT_SUPPLIER"]?.toString() ?? "-",
          int.tryParse(map["ADDED_BY_DSR"]?.toString() ?? "0") ?? 0,
          map["NEW_CONNECTION_ADDED_BY"]?.toString() ?? "-",
          map["ADDED_BY_CUSTOMER_PHONE"]?.toString() ?? "-",
          map["ADDED_BY_FLOOR_NUMBER"]?.toString() ?? "-",
          map["ADDED_BY_ROOM_NUMBER"]?.toString() ?? "-",
          map["ADDED_BY_SERVICE_DAY"] is List
              ? map["ADDED_BY_SERVICE_DAY"]
              : (map["ADDED_BY_SERVICE_DAY"] != null
                  ? [map["ADDED_BY_SERVICE_DAY"]]
                  : []),
          map["WEEKLY_CONSUMPTION"]?.toString() ?? "-",
          map["ADDED_BY_BUILDING_LOCATION"]?.toString() ?? "-",
          map["ADDED_ADMIN_TYPE"]?.toString() ?? "-",
          map["CREDIT_LIMIT"]?.toString() ?? "-",
          map["PAYMENT_TERM"]?.toString() ?? "-",
          map["PAYMENT_MODE"]?.toString() ?? "-",
          map["CREDIT_CUSTOMER"]?.toString() ?? "-",
          completedBy,
          completedById,
          map["ACKNOWLEDGMENT_STATUS"]?.toString() ?? "PENDING",
          rejectionRemark,
          deliveryTime,
          (map["COMPLETED_REMARK"]?.toString().trim().isNotEmpty == true
                  ? map["COMPLETED_REMARK"]
                  : (map["COMPLETION_REMARK"]?.toString().trim().isNotEmpty ==
                          true
                      ? map["COMPLETION_REMARK"]
                      : map["CUSTOMER_CARE_COMPLETION_REMARK"]))
              ?.toString() ??
              "-",
          map["CANCELLED_BY_NAME"]?.toString() ?? "-",
          acknowledgedBy,
          acknowledgedAt,
          map["CANCELLED_BY_ID"]?.toString() ?? "-",
          map["RESCHEDULED_BY_NAME"]?.toString() ?? "-",
          (map["RESCHEDULED_BY_ID"] ?? map["RESCHEDULED_BY"])?.toString() ??
              "-",
          map["ORDER_NUMBER"]?.toString() ?? "-",
          map["SHIFTED_LOCATION"]?.toString() ?? "-",
          map["SHIFTING_DELIVERY"] is List
              ? map["SHIFTING_DELIVERY"]
              : (map["SHIFTING_DELIVERY"] != null
                  ? [map["SHIFTING_DELIVERY"]]
                  : []),
        );
        activityObj.assignedExecutiveStaffName =
            map["ASSIGNED_EXECUTIVE_STAFF_NAME"] is List
                ? List<String>.from(map["ASSIGNED_EXECUTIVE_STAFF_NAME"])
                : (map["ASSIGNED_EXECUTIVE_STAFF_NAME"] != null
                    ? [map["ASSIGNED_EXECUTIVE_STAFF_NAME"].toString()]
                    : []);
        activityObj.customerCode =
            (map["CUSTOMER_CODE"] ?? map["CUSTOMER_CODE"])?.toString() ?? "";
        activityObj.bankTransferStatus =
            map["BANK_TRANSFER_STATUS"]?.toString() ?? "";
        activityObj.paymentLinkStatus =
            map["PAYMENT_LINK_STATUS"]?.toString() ?? "";
        activityObj.paymentLinkAmount = int.tryParse(
                (map["PAYMENT_LINK_AMOUNT"] ?? map["paymentLinkAmount"] ?? 0)
                    .toString()) ??
            0;
        activityObj.bankTransferAmount = int.tryParse(
                (map["BANK_TRANSFER_AMOUNT"] ?? map["AMOUNT"] ?? map["bankTransferAmount"] ?? 0)
                    .toString()) ??
            0;
        activityObj.referenceCode = (map["REFERENCE_CODE"] ??
                map["REF_CODE"] ??
                map["referenceCode"])
            ?.toString() ??
            "";
        activityObj.phoneOrderDeliveryTime = deliveryTime;
        activityObj.deliveredDate = map["DELIVERED_DATE"] ?? "-";
        activityObj.replacementBottleCount = int.tryParse(
                (map["REPLACEMENT_BOTTLE_COUNT"] ?? map["BOTTLE_COUNT"] ?? "0")
                    .toString()) ??
            0;
        final rawExpected = map["EXPECTED_DELIVERY"];
        if (rawExpected != null &&
            rawExpected.toString().trim().isNotEmpty &&
            rawExpected.toString().trim() != "-" &&
            rawExpected.toString().trim() != "null" &&
            rawExpected.toString().trim() != "N/A") {
          final rawExpectedStr = rawExpected.toString().trim();
          activityObj.expectedDelivery = rawExpectedStr;
        }
        final rawCompleted = map["COMPLETED_BY_DATE"] ?? map["TASK_COMPLETED_BY_DATE"];
        if (rawCompleted != null) {
          String uaeComp = ActivityModel.formatToUAEFormattedTime(
              rawCompleted, map["DELIVERY_DATE"] ?? map["DATE"]);
          activityObj.completedByDate = uaeComp != "-" ? uaeComp : rawCompleted.toString().trim();
        }
        final bool isRescheduledStatus =
            activityObj.customerStatus.trim().toUpperCase() == "RESCHEDULED" ||
                activityObj.phoneOrderDeliveryStatus.trim().toUpperCase() ==
                    "RESCHEDULED" ||
                activityObj.calledStatus.trim().toUpperCase() == "RESCHEDULED" ||
                activityObj.cancelledOrderStatus.trim().toUpperCase() ==
                    "RESCHEDULED" ||
                activityObj.complaintStatus.trim().toUpperCase() ==
                    "RESCHEDULED";
        activityObj.rescheduledReason = (map["RESCHEDULED_MESSAGE"] ??
                    map["RESCHEDULED_REMARK"] ??
                    map["RESCHEDULE_REASON"] ??
                    map["RESCHEDULED_REASON"] ??
                    map["RESCHEDULE_REMARK"] ??
                    map["RESCHEDULED_REMARKS"] ??
                    (isRescheduledStatus
                        ? (map["REMARKS"] ?? map["REMARK"] ?? map["remark"])
                        : null))
                ?.toString()
                .trim() ??
            "-";
        if (activityObj.rescheduledReason.isEmpty ||
            activityObj.rescheduledReason == "null") {
          activityObj.rescheduledReason = "-";
        }

        activityObj.cancelledDate = map["CANCELLED_DATE"] ??
            map["CANCELLED_DATE_MILLIS"] ??
            map["VACATION_CANCELLED_DATE"] ??
            map["CANCEL_DATE"] ??
            map["CANCELLATION_DATE"] ??
            map["CANCELLED_AT"] ??
            map["STATUS_ACTION_DATE_TIME"] ??
            map["cancelledDate"] ??
            map["cancelled_date"] ??
            "-";

        activityList.add(activityObj);
      } catch (e, stacktrace) {
        print(
            "Unable to fetch activity data for document ID ${docs[i].id}: $e");
        print("Stack trace: $stacktrace");
      }
    }

    // Sort list: PENDING first, then ATTENDING, then others, then COMPLETED/RESOLVED/VERIFIED/ACTIVE/DELIVERED
    int getStatusWeight(ActivityModel task) {
      String ackStatus = (task.acknowledgmentStatus ?? "").toUpperCase().trim();
      String mainStatus = "";

      String callType = task.callType.toUpperCase();
      switch (callType) {
        case 'PHONEORDER':
        case 'PHONE ORDER':
        case 'PHONE ORDERS':
          mainStatus = task.phoneOrderDeliveryStatus;
          break;
        case 'TICKET':
        case 'TICKETS RAISED':
          mainStatus = task.customerStatus;
          break;
        case 'REGISTER COMPLAINT':
          mainStatus = task.otherCallStatus;
          break;
        case 'SERVICE_REQUEST':
        case 'SERVICE REQUEST':
          mainStatus = task.customerStatus;
          break;
        case 'NEW CUSTOMER':
        case 'NEW_CUSTOMER':
          mainStatus = task.customerStatus;
          break;
        case 'SHIFT_LOCATION':
        case 'SHIFT LOCATION':
        case 'LOCATION SHIFTED':
          mainStatus = task.shiftedStatus;
          break;
        case 'PRODUCT RETURN':
        case 'RETURN PRODUCT':
          mainStatus = task.returnStatus;
          break;
        case 'NEW_CONNECTION':
        case 'NEW CONNECTION':
          mainStatus = task.customerStatus;
          break;
        case 'OTHERCALL':
        case 'OTHER':
        case 'OTHER CALL':
          mainStatus = task.otherCallStatus;
          break;
        case 'MARK VACATION':
        case 'ON VACATION':
        case 'VACATION':
          mainStatus = task.vacationStatus;
          break;
        default:
          mainStatus = task.customerStatus;
      }
      mainStatus = mainStatus.toUpperCase().trim();

      if (ackStatus == 'PENDING' || mainStatus == 'PENDING') {
        return 0;
      }

      if (mainStatus == 'ATTENDING') {
        return 1;
      }

      if (mainStatus == 'COMPLETED' ||
          mainStatus == 'RESOLVED' ||
          mainStatus == 'VERIFIED' ||
          mainStatus == 'ACTIVE' ||
          mainStatus == 'DELIVERED') {
        return 3;
      }

      return 2;
    }

    List<ActivityModel> sortedList = List.from(activityList);
    sortedList.sort((a, b) {
      int weightA = getStatusWeight(a);
      int weightB = getStatusWeight(b);
      if (weightA != weightB) {
        return weightA.compareTo(weightB);
      }
      return a.sl.compareTo(b
          .sl); // Secondary sort by serial number ascending (latest first, matches query order)
    });

    filterActivityList = sortedList;
    print('${filterActivityList.length} filterActivityList LIST LENGTH');
    notifyListeners();
  }

  Future<void> exportActivityReportToExcel(String callType) async {
    // Define headers and field mappings for each call type
    Map<String, dynamic> callTypeConfigurations = {
      "Pending": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": 'route',
          "Agent Name": "agentName",
          "Customer Category": 'customerCategory',
          "Customer Name": "customerName",
          "Customer ID": 'customerId',
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage",
        }
      },
      " cunsumption history": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": 'route',
          "Agent Name": "agentName",
          "Customer Category": 'customerCategory',
          "Customer Name": "customerName",
          "Customer ID": 'customerId',
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage",
        }
      },
      "TICKET": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "Ticket Raised Date",
          "Ticket Raised Time",
          "Issue",
          "Complaint Brief",
          "Assigned To"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Ticket Raised Date": "date",
          "Ticket Raised Time": "time",
          "Issue": "issue",
          "Complaint Brief": "complaintBrief",
          "Assigned To": "assignedTo"
        }
      },
      "MARK VACATION": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Vacation Start Date",
          "Vacation End Date",
          "Next Delivery Date",
          "Assigned To",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Date": "date",
          "Time": "time",
          "Vacation Start Date": "vacationFromDate",
          "Vacation End Date": "vacationToDate",
          "Next Delivery Date": "nextDeliveryDate",
          "Assigned To": "assignedTo",
          "Customer Message": "customerMessage"
        }
      },
      "OTHERCALL": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage"
        }
      },
      "NEW CUSTOMER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Address",
          "Building Name",
          "Floor",
          "Room No",
          "Date Of Enquiry",
          "Follow Up Date",
          "5 Gallon Water",
          "Mini dispenser",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "DSR Bottles": "dsrBottles",
          "Address": "address",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Date Of Enquiry": "date",
          "Follow Up Date": "deliveryDate",
          "5 Gallon Water": "fiveGallonBottle",
          "Mini dispenser": "minidispenser",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus",
        }
      },
      "EXISTING CUSTOMER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "5 Gallon Bottle",
          "Mini dispenser",
          "Address",
          "Building Name",
          "Floor",
          "Room No",
          "Customer Message",
          "Assigned To",
          "Date",
          "Time",
          "Customer Status",
          "Assigned To"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "DSR Bottles": "dsrBottles",
          "5 Gallon Water": "followUpDate",
          "Mini dispenser": "minidispenser",
          "Address": "address",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Date": "date",
          "Time": "time",
          "Customer Status": "customerStatus"
        }
      },
      "SPLITACCOUNT": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Existing Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "New Customer Name",
          "Customer Message",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "New Customer Name": "newCustomerName",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus"
        }
      },
      "LOCATIONSHIFT": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Previous Region",
          "Prevoius Route",
          "Previous Building",
          "Previous Floor",
          "Date",
          "Time",
          "Shifted Region",
          "Shifted Route",
          "Address",
          "Location",
          "Shifted Building",
          "Shifted Floor",
          "Shifted Room",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "DSR Bottles": "dsrShift",
          "Previous Region": "region",
          "Prevoius Route": "route",
          "Previous Building": "customerBuildingName",
          "Previous Floor": "customerFloorNo",
          "shiftedDate": "shiftedDate",
          "Time": "time",
          "Shifted Region": "shiftedRegion",
          "Shifted Route": "shiftedRoute",
          "Address": "address",
          "Location": "location",
          "Shifted Building": "shiftedbuilding",
          "Shifted Floor": "shiftedfloor",
          "Shifted Room": "shiftedRoom",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus"
        }
      },
      "SERVICE_REQUEST": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "Requested Date",
          "Requested Time",
          "Issue",
          "Complaint Brief",
          "Assigned To"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Requested Date": "date",
          "Requested Time": "time",
          "Issue": "issue",
          "Complaint Brief": "complaintBrief",
          "Assigned To": "assignedTo"
        }
      },
      "NEW_CONNECTION": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "Requested Date",
          "Requested Time",
          "Issue",
          "Complaint Brief",
          "Assigned To"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Requested Date": "date",
          "Requested Time": "time",
          "Issue": "issue",
          "Complaint Brief": "complaintBrief",
          "Assigned To": "assignedTo"
        }
      },
    };
    print("Excel started");
    // Get configuration for the specific call type
    var config = callTypeConfigurations[callType];
    if (config == null) {
      print("Invalid call type: $callType");
      return;
    }

    List<String> headers = List<String>.from(config["headers"]);
    Map<String, String> fieldMapping =
        Map<String, String>.from(config["fieldMapping"]);

    // Create a new Excel workbook and worksheet
    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];
    sheet.name = callType; // Name based on callType

    // Main Heading (Merged and Centered)
    sheet.getRangeByIndex(1, 1, 1, headers.length).merge();
    final mainHeading = sheet.getRangeByIndex(1, 1);
    mainHeading.setText('$callType Report');
    mainHeading.cellStyle.fontSize = 20;
    mainHeading.cellStyle.bold = true;
    mainHeading.cellStyle.hAlign = xlsio.HAlignType.center;

    // Header Row in Bold (Row 2)
    final headerRow = sheet.getRangeByIndex(2, 1, 2, headers.length);
    headerRow.cellStyle.bold = true;

    // Set headers dynamically
    for (int i = 0; i < headers.length; i++) {
      sheet.getRangeByIndex(2, i + 1).setText(headers[i]);
      sheet.setColumnWidthInPixels(
          i + 1, 150); // Set each column to 200 pixels wide
    }

    // Populate data rows dynamically
    for (int i = 0; i < activityList.length; i++) {
      final rowData = activityList[i];
      final rowIndex = i + 3;

      for (int j = 0; j < headers.length; j++) {
        String headerName = headers[j];
        String modelField = fieldMapping[headerName] ?? "";

        // Use reflection to get the value dynamically
        dynamic value = _getValueByFieldName(rowData, modelField);

        if (value is num) {
          sheet.getRangeByIndex(rowIndex, j + 1).setNumber(value.toDouble());
        } else {
          sheet
              .getRangeByIndex(rowIndex, j + 1)
              .setText(value?.toString() ?? "");
        }
      }
    }

    // Save and download the Excel file
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();
    //
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', '${callType}_Report.xlsx')
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  Future<void> exportActivityReportToExcelForCunsumption(
      String callType) async {
    // Define headers and field mappings for each call type
    Map<String, dynamic> callTypeConfigurations = {
      "Pending": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": 'route',
          "Agent Name": "agentName",
          "Customer Category": 'customerCategory',
          "Customer Name": "customerName",
          "Customer ID": 'customerId',
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage",
        }
      },
      "consumption history": {
        "headers": [
          "Sl. No",
          "Product",
          "Quantity",
          "Sale Type",
          "Amount",
          "Total Amount",
          "Date",
          "Time",
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Product": "product",
          "Quantity": "quantity",
          "Sale Type": "saleType",
          "Amount": "amount",
          "Total Amount": "totalAmount",
          "Date": "date",
          "Time": "time",
        }
      },
      "TICKET": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "Ticket Raised Date",
          "Ticket Raised Time",
          "Issue",
          "Complaint Brief",
          "Assigned To"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Ticket Raised Date": "date",
          "Ticket Raised Time": "time",
          "Issue": "issue",
          "Complaint Brief": "complaintBrief",
          "Assigned To": "assignedTo"
        }
      },
      "MARK VACATION": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Vacation Start Date",
          "Vacation End Date",
          "Next Delivery Date",
          "Assigned To",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Date": "date",
          "Time": "time",
          "Vacation Start Date": "vacationFromDate",
          "Vacation End Date": "vacationToDate",
          "Next Delivery Date": "nextDeliveryDate",
          "Assigned To": "assignedTo",
          "Customer Message": "customerMessage"
        }
      },
      "OTHERCALL": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Date",
          "Time",
          "Customer Message"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Date": "date",
          "Time": "time",
          "Customer Message": "customerMessage"
        }
      },
      "NEW CUSTOMER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Address",
          "Building Name",
          "Floor",
          "Room No",
          "Date Of Enquiry",
          "Follow Up Date",
          "5 Gallon Water",
          "Mini dispenser",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "DSR Bottles": "dsrBottles",
          "Address": "address",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Date Of Enquiry": "date",
          "Follow Up Date": "deliveryDate",
          "5 Gallon Water": "fiveGallonBottle",
          "Mini dispenser": "minidispenser",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus",
        }
      },
      "EXISTING CUSTOMER": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Region",
          "Route",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "5 Gallon Bottle",
          "Mini dispenser",
          "Address",
          "Building Name",
          "Floor",
          "Room No",
          "Customer Message",
          "Assigned To",
          "Date",
          "Time",
          "Customer Status",
          "Assigned To"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Region": "region",
          "Route": "route",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "DSR Bottles": "dsrBottles",
          "5 Gallon Water": "followUpDate",
          "Mini dispenser": "minidispenser",
          "Address": "address",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Date": "date",
          "Time": "time",
          "Customer Status": "customerStatus"
        }
      },
      "SPLITACCOUNT": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Existing Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "New Customer Name",
          "Customer Message",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "New Customer Name": "newCustomerName",
          "Customer Message": "customerMessage",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus"
        }
      },
      "LOCATIONSHIFT": {
        "headers": [
          "Sl. No",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "DSR Bottles",
          "Previous Region",
          "Prevoius Route",
          "Previous Building",
          "Previous Floor",
          "Date",
          "Time",
          "Shifted Region",
          "Shifted Route",
          "Address",
          "Location",
          "Shifted Building",
          "Shifted Floor",
          "Shifted Room",
          "Assigned To",
          "Customer Status"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "DSR Bottles": "dsrShift",
          "Previous Region": "region",
          "Prevoius Route": "route",
          "Previous Building": "customerBuildingName",
          "Previous Floor": "customerFloorNo",
          "shiftedDate": "shiftedDate",
          "Time": "time",
          "Shifted Region": "shiftedRegion",
          "Shifted Route": "shiftedRoute",
          "Address": "address",
          "Location": "location",
          "Shifted Building": "shiftedbuilding",
          "Shifted Floor": "shiftedfloor",
          "Shifted Room": "shiftedRoom",
          "Assigned To": "assignedTo",
          "Customer Status": "customerStatus"
        }
      },
      "SERVICE_REQUEST": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "Requested Date",
          "Requested Time",
          "Issue",
          "Complaint Brief",
          "Assigned To"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Requested Date": "date",
          "Requested Time": "time",
          "Issue": "issue",
          "Complaint Brief": "complaintBrief",
          "Assigned To": "assignedTo"
        }
      },
      "NEW_CONNECTION": {
        "headers": [
          "Sl. No",
          "Region",
          "Route",
          "Agent Name",
          "Customer Category",
          "Customer Name",
          "Customer ID",
          "Mobile Number",
          "Service Day",
          "Building Name",
          "Floor",
          "Room No",
          "Requested Date",
          "Requested Time",
          "Issue",
          "Complaint Brief",
          "Assigned To"
        ],
        "fieldMapping": {
          "Sl. No": "sl",
          "Region": "region",
          "Route": "route",
          "Agent Name": "agentName",
          "Customer Category": "customerCategory",
          "Customer Name": "customerName",
          "Customer ID": "customerId",
          "Mobile Number": "customerPhoneNumber",
          "Service Day": "deliveryDay",
          "Building Name": "customerBuildingName",
          "Floor": "customerFloorNo",
          "Room No": "customerRoomNo",
          "Requested Date": "date",
          "Requested Time": "time",
          "Issue": "issue",
          "Complaint Brief": "complaintBrief",
          "Assigned To": "assignedTo"
        }
      },
    };
    print("Excel started");
    // Get configuration for the specific call type
    var config = callTypeConfigurations[callType];
    if (config == null) {
      print("Invalid call type: $callType");
      return;
    }

    List<String> headers = List<String>.from(config["headers"]);
    Map<String, String> fieldMapping =
        Map<String, String>.from(config["fieldMapping"]);

    // Create a new Excel workbook and worksheet
    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];
    sheet.name = callType; // Name based on callType

    // Main Heading (Merged and Centered)
    sheet.getRangeByIndex(1, 1, 1, headers.length).merge();
    final mainHeading = sheet.getRangeByIndex(1, 1);
    mainHeading.setText('$callType Report');
    mainHeading.cellStyle.fontSize = 20;
    mainHeading.cellStyle.bold = true;
    mainHeading.cellStyle.hAlign = xlsio.HAlignType.center;

    // Header Row in Bold (Row 2)
    final headerRow = sheet.getRangeByIndex(2, 1, 2, headers.length);
    headerRow.cellStyle.bold = true;

    // Set headers dynamically
    for (int i = 0; i < headers.length; i++) {
      sheet.getRangeByIndex(2, i + 1).setText(headers[i]);
      sheet.setColumnWidthInPixels(
          i + 1, 150); // Set each column to 200 pixels wide
    }

    // Populate data rows dynamically
    if (callType == "consumption history") {
      // Special handling for consumption history - create multiple rows per consumption record
      int currentRowIndex = 3;
      int slNo = 1;

      for (int i = 0; i < filterConsumptionList.length; i++) {
        final activity = filterConsumptionList[i];

        // Collect all products/items for this consumption record
        List<Map<String, dynamic>> productsList = [];

        // Separate filled five gallon by Deposit and Facility
        Map<String, dynamic> filledFiveGallonDeposit = {};
        Map<String, dynamic> filledFiveGallonFacility = {};
        Map<String, dynamic> waterProduct = {};

        // EXACTLY LIKE SERVICE AGREEMENT: Check fiveGallonBottle map first
        if (activity.fiveGallonBottle != null &&
            activity.fiveGallonBottle!.isNotEmpty) {
          // Check for DEPOSIT
          if (activity.fiveGallonBottle!.containsKey('DEPOSIT') &&
              (double.tryParse(
                          activity.fiveGallonBottle!['DEPOSIT']!.toString() ??
                              '0') ??
                      0) >
                  0) {
            double depositCount = double.tryParse(
                    activity.fiveGallonBottle!['DEPOSIT']?.toString() ?? '0') ??
                0;
            double depositPrice = double.tryParse(
                    activity.fiveGallonBottle!['DEPOSIT_PRICE']?.toString() ??
                        '0') ??
                0;
            filledFiveGallonDeposit = {
              'product': 'Five Gallon (Deposit)',
              'quantity': depositCount.toStringAsFixed(0),
              'amount': (depositPrice * depositCount).toStringAsFixed(2),
              'saleType': 'Deposit',
            };
          }

          // Check for FACILITY
          if (activity.fiveGallonBottle!.containsKey('FACILITY') &&
              (double.tryParse(
                          activity.fiveGallonBottle!['FACILITY']!.toString() ??
                              '0') ??
                      0) >
                  0) {
            double facilityCount = double.tryParse(
                    activity.fiveGallonBottle!['FACILITY']?.toString() ??
                        '0') ??
                0;
            filledFiveGallonFacility = {
              'product': 'Five Gallon (Facility)',
              'quantity': facilityCount.toStringAsFixed(0),
              'amount': '0.00',
              'saleType': 'Facility',
            };
          }

          // Add Water row if TOTAL_COUNT exists and > 0
          if (activity.fiveGallonBottle!.containsKey('TOTAL_COUNT') &&
              (double.tryParse(activity.fiveGallonBottle!['TOTAL_COUNT']
                              ?.toString() ??
                          '0') ??
                      0) >
                  0) {
            double totalCount = double.tryParse(
                    activity.fiveGallonBottle!['TOTAL_COUNT']?.toString() ??
                        '0') ??
                0;
            double customerPrice = double.tryParse(activity.customerPrice) ?? 0;
            double filledFiveGallonCount =
                double.tryParse(activity.filledFiveGallonCount) ?? 0;
            waterProduct = {
              'product': 'Water',
              'quantity': filledFiveGallonCount.toStringAsFixed(0),
              'amount': (customerPrice * totalCount).toStringAsFixed(2),
              'saleType': activity.paymentType.isNotEmpty
                  ? activity.paymentType
                  : 'Sale',
            };
          }
        } else {
          // Fallback: Use filledFiveGallonCount if fiveGallonBottle map doesn't exist
          if (activity.filledFiveGallonCount != "" &&
              activity.filledFiveGallonCount != '0') {
            double calculatedPrice =
                ((double.tryParse(activity.customerPrice) ?? 0) *
                    (double.tryParse(activity.filledFiveGallonCount) ?? 0));

            if (calculatedPrice > 0) {
              // Has price = Deposit
              filledFiveGallonDeposit = {
                'product': 'Water',
                'quantity': activity.filledFiveGallonCount.toString(),
                'amount': calculatedPrice.toStringAsFixed(2),
                'saleType': activity.paymentType.isNotEmpty
                    ? activity.paymentType
                    : 'Deposit',
              };
            } else {
              // No price = Facility
              filledFiveGallonFacility = {
                'product': 'Five Gallon (Facility)',
                'quantity': activity.filledFiveGallonCount.toString(),
                'amount': '0.00',
                'saleType': 'Facility',
              };
            }
          }
        }

        // Add Five Gallon details to productsList if populated
        if (filledFiveGallonDeposit.isNotEmpty) {
          productsList.add(filledFiveGallonDeposit);
        }
        if (filledFiveGallonFacility.isNotEmpty) {
          productsList.add(filledFiveGallonFacility);
        }
        if (waterProduct.isNotEmpty) {
          productsList.add(waterProduct);
        }

        // Add all OTHER products from activity.productModel (excluding Five Gallon bottles)
        for (var product in activity.productModel) {
          bool isFiveGallon =
              product.productName.toUpperCase().contains('FIVE GALLON') ||
                  product.productCategory.toUpperCase().contains('FIVE GALLON');

          if (product.quantity > 0 && !isFiveGallon) {
            productsList.add({
              'product': product.productName,
              'quantity': product.quantity.toString(),
              'amount': product.productPlan == 'Facility'
                  ? '0.00'
                  : '${(product.quantity * product.productPrice).toStringAsFixed(2)}',
              'saleType': product.productPlan == 'Facility'
                  ? 'Facility'
                  : (activity.paymentType.isNotEmpty
                      ? activity.paymentType
                      : (product.productPlan ?? 'Deposit')),
            });
          }
        }

        // Add all coupons from activity.couponData
        if (activity.couponData != null && activity.couponData.isNotEmpty) {
          for (var coupon in activity.couponData) {
            productsList.add({
              'product': coupon.name,
              'quantity': coupon.quantity.toString(),
              'amount': (coupon.quantity * coupon.price).toStringAsFixed(2),
              'saleType': activity.paymentType.isNotEmpty
                  ? activity.paymentType
                  : 'Sale',
            });
          }
        }

        // Add FOC Bottles if exists
        if (activity.focBottles != null && activity.focBottles > 0) {
          productsList.add({
            'product': 'FOC Bottles',
            'quantity': activity.focBottles.toString(),
            'amount': '0.00',
            'saleType': 'FOC',
          });
        }

        // Create one row per product/item
        for (var productItem in productsList) {
          for (int j = 0; j < headers.length; j++) {
            String headerName = headers[j];
            String modelField = fieldMapping[headerName] ?? "";

            dynamic value;
            if (modelField == "sl") {
              value = slNo;
            } else if (modelField == "product") {
              value = productItem['product'] ?? "";
            } else if (modelField == "quantity") {
              value =
                  double.tryParse(productItem['quantity']?.toString() ?? '') ??
                      productItem['quantity'] ??
                      "";
            } else if (modelField == "saleType") {
              value = productItem['saleType'] ?? "";
            } else if (modelField == "amount") {
              value =
                  double.tryParse(productItem['amount']?.toString() ?? '') ??
                      productItem['amount'] ??
                      "";
            } else {
              value = _getValueByFieldNameForCunsumption(activity, modelField);
              // Also format totalAmount to numeric if it's parsed from string
              if (modelField == "totalAmount") {
                value = double.tryParse(value?.toString() ?? '') ?? value;
              }
            }

            if (value is num) {
              sheet
                  .getRangeByIndex(currentRowIndex, j + 1)
                  .setNumber(value.toDouble());
            } else {
              sheet
                  .getRangeByIndex(currentRowIndex, j + 1)
                  .setText(value?.toString() ?? "");
            }
          }
          currentRowIndex++;
        }

        // Only increment SL.No once per consumption record
        slNo++;
      }
    } else {
      // Original logic for other call types
      for (int i = 0; i < filterConsumptionList.length; i++) {
        print(filterConsumptionList.length.toString() + "asdadsdwwwwwwww");
        final rowData = filterConsumptionList[i];
        final rowIndex = i + 3;

        for (int j = 0; j < headers.length; j++) {
          String headerName = headers[j];
          String modelField = fieldMapping[headerName] ?? "";

          // Use reflection to get the value dynamically
          dynamic value =
              _getValueByFieldNameForCunsumption(rowData, modelField);

          if (value is num) {
            sheet.getRangeByIndex(rowIndex, j + 1).setNumber(value.toDouble());
          } else {
            sheet
                .getRangeByIndex(rowIndex, j + 1)
                .setText(value?.toString() ?? "");
          }
        }
      }
    }

    // Save and download the Excel file
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();
    //
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', '${callType}_Report.xlsx')
      ..click();
    html.Url.revokeObjectUrl(url);
  }

// Helper method to get value by field name using reflection
  dynamic _getValueByFieldName(ActivityModel model, String fieldName) {
    switch (fieldName) {
      case 'sl':
        return model.sl;
      case 'id':
        return model.id;
      case 'callType':
        return model.callType;
      case 'complaintBrief':
        return model.complaintBrief;
      case 'createdAt':
        return model.createdAt;
      case 'customerId':
        return model.customerId;
      case 'customerMessage':
        return model.customerMessage;
      case 'customerName':
        return model.customerName;
      case 'customerPhoneNumber':
        return model.customerPhoneNumber;
      case 'region':
        return model.customerRegion;
      case 'route':
        return model.customerRoute;
      case 'date':
        return model.date;
      case 'forwardedById':
        return model.forwardedById;
      case 'agentName':
        return model.agentName;
      case 'issue':
        return model.issue;
      case 'role':
        return model.role;
      case 'time':
        return model.time;
      case 'customerBuildingName':
        return model.customerBuildingName;
      case 'customerCategory':
        return model.customerCategory;
      case 'deliveryDay':
        return model.deliveryDay;
      case 'deliveryDate':
        return model.deliveryDate;
      case 'customerFloorNo':
        return model.customerFloorNo;
      case 'customerRoomNo':
        return model.customerRoomNo;
      case 'vacationFromDate':
        return model.vacationFromDate;
      case 'vacationToDate':
        return model.vacationToDate;
      case 'assignedTo':
        return model.assignedTo;
      case 'deliveryDay':
        return model.deliveryDay;
      case 'dsrShift':
        return model.dsrShift;
      case 'shiftedDate':
        return model.shiftedDate;
      case 'dsrBottles':
        return model.dsrBottles;
      case 'streetName':
        return model.streetName;
      case 'mainRoad':
        return model.mainRoad;
      case 'landMark':
        return model.landMark;
      case 'address':
        List<String> addressParts = [];
        if (model.streetName?.isNotEmpty == true)
          addressParts.add(model.streetName!);
        if (model.mainRoad?.isNotEmpty == true)
          addressParts.add(model.mainRoad!);
        if (model.landMark?.isNotEmpty == true)
          addressParts.add(model.landMark!);
        return addressParts.join(", ");
      // case 'followUpDate': return model.followUpDate;
      case 'fiveGallonBottle':
        return model.fiveGallon;
      // case 'minidispenser': return model.minidispenser;
      // case 'customerStatus': return model.customerStatus;
      // case 'newCustomerName': return model.newCustomerName;
      case 'shiftedRegion':
        return model.shiftedRegion;
      case 'shiftedRoute':
        return model.shiftedRoute;
      case 'shiftedbuilding':
        return model.shiftedBuildingName;
      case 'shiftedfloor':
        return model.shiftedFloor;
      case 'shiftedfloor':
        return model.shiftedRoomNo;
      case 'location':
        return model.location;
      default:
        return "";
    }
  }

  dynamic _getValueByFieldNameForCunsumption(
      ConsumptionModel model, String fieldName) {
    switch (fieldName) {
      case 'sl':
        return model.saledCount; // or index+1 if you want serial number
      case 'quantity':
        return model.filledFiveGallonCount;
      case 'payment type':
        return model.paymentType;
      case 'total amount':
      case 'totalAmount':
        return model.totalAmount;
      case 'date':
        return model.date;
      case 'time':
        return model.time;

      // If you also want to expose customer price, dsr count, etc.
      case 'customer price':
        return model.customerPrice;
      case 'dsr count':
        return model.dsrCount;
