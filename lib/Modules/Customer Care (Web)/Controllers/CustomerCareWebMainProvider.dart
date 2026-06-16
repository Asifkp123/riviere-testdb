import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:math' hide log;
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart' as firestore;
import 'package:excel/excel.dart';
import 'package:firebase_database/firebase_database.dart' hide Query;
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTaskProviderNew.dart';
import 'package:syncfusion_flutter_xlsio/xlsio.dart' as xlsio;
// import 'dart:html' as html;
import 'package:universal_html/html.dart' as html;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/mapProvider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/modals.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../Constants/myColors.dart';
import '../../../Models/ComplaintTypeModel.dart';
import '../../../Models/callBackModel.dart';
import '../../../Models/newProductModel.dart';
import '../../../Models/productModel.dart';
import '../../../add_customer.dart';
import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/models/adminModels.dart';
import '../../Customer App/Models/myOrdersModel.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Sales Executive/models/buildingModel.dart' hide ProductClass;
import '../../SalesManager/modalClass/coupenModel.dart';
import '../../Store Operator/modals/class.dart';
import '../../Store Operator/modals/staffDetails.dart';
import '../Widgets/Container/resultContainer.dart';
import '../Widgets/showDialogs/MarkVacation_showDialog.dart';
import '../Widgets/showDialogs/SplitAccount_showDialogue.dart';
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
import 'mapProvider.dart';
import 'package:algolia_helper_flutter/algolia_helper_flutter.dart';
import 'package:algoliasearch/algoliasearch.dart';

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
      fetchCustomerCareStaffNames();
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
    if (label != 'Bank Transfer') {
      phoneOrderAmountController.clear();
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
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedRescheduleDate ?? DateTime.now(),
      firstDate: DateTime.now(),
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

  // Route selection for phone orders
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
    routesLoader = true;
    notifyListeners();
    try {
      QuerySnapshot snapshot = await db.collection("ROUTES").get();
      print("📋 Fetched ${snapshot.docs.length} routes from ROUTES collection");

      phoneOrderRoutesList = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>?;
        print("📋 Route ${doc.id} data: $data");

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

      print("📋 Final routes list: $phoneOrderRoutesList");
      routesLoader = false;

      notifyListeners();
    } catch (e) {
      print('❌ Error fetching routes: $e');
      routesLoader = false;
      notifyListeners();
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
      'Image': 'assets/icons/ticketRaiseBlackColor.png',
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
      'Image': 'assets/icons/phoneoRDERbLACKcOLOR.png',
      'tab': 'PHONEORDER',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesPhoneOrderCount();
        carePro.fetchInitalActivities("PHONEORDER");
      },
    },
    {
      'label': 'Location Shifted',
      'Image': 'assets/icons/locationShiftedBlbColor.jpg',
      'tab': 'SHIFT_LOCATION',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesLocationShiftedCount();
        carePro.fetchInitalActivities("SHIFT_LOCATION");
      },
    },
    {
      'label': 'On vacation',
      'Image': 'assets/icons/onVactionBlkColor.jpg',
      'tab': 'MARK VACATION',
      'action': (CustomerCareWebMainProvider carePro) {
        print("ithabeeeeee");
        // carePro.fetchActivityRegions();
        carePro.fetchInitalActivities("MARK VACATION");
      },
    },
    // {
    //   'label': 'Split Account',
    //   'Image': 'assets/icons/splitAcountBlkColor.png',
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
      'Image': 'assets/icons/otherIconBlkColor.png',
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
      'Image': 'assets/icons/serviceBlKcOLORIcons.jpg',
      'tab': 'SERVICE_REQUEST',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesServiceRequestCount();
        carePro.fetchInitalActivities("SERVICE_REQUEST");
      },
    },
    {
      'label': 'New Customer',
      'Image': 'assets/icons/newCusBlkColor.jpg',
      'tab': 'NEW CUSTOMER',
      'action': (CustomerCareWebMainProvider carePro) {
        // carePro.fetchActivityRegions();
        carePro.fetchAllActivitiesNewCustomerCount();
        carePro.fetchInitalActivities("NEW CUSTOMER");
      },
    },
    {
      'label': 'Existing Customer',
      'Image': 'assets/icons/personBlkColor.jpg',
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
      {bool isEditDetails = false}) async {
    if (!context.mounted) return;

    addCustomerPhoneOrderLoading = true;
    notifyListeners();

    try {
      final activityLogsPro =
          Provider.of<ActivityLogsProvider>(context, listen: false);
      final pendingTasksProvider =
          Provider.of<PendingTasksProvider>(context, listen: false);
      final prefs = await SharedPreferences.getInstance();
      final db = FirebaseFirestore.instance;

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
      final now = DateTime.now();

      final formattedDate = selectedDate != null
          ? DateFormat('dd/MM/yy').format(selectedDate!)
          : '';

      /// ✅ FIX: USE customerId PARAMETER

      final customerDoc = await db
          .collection('CUSTOMERS')
          .doc(activityLogsPro.selectedCustomerID)
          .get();

      final customerData = customerDoc.data() ?? {};

      /// -------- OLD PRODUCTS (FOR EDIT) --------
      Map<String, dynamic> oldProducts = {};
      Map<String, dynamic>? oldDocData;
      if (isEdit) {
        final oldDoc =
            await db.collection('PHONE_ORDERS').doc(phoneOrderId).get();
        oldDocData = oldDoc.data();
        oldProducts = (oldDocData?['PRODUCTS'] as Map<String, dynamic>?) ?? {};

        // Also try to get from CUSTOMER_CARE_LOGS if not found in PHONE_ORDERS
        if (oldDocData == null || !oldDoc.exists) {
          final careLogsDoc =
              await db.collection('CUSTOMER_CARE_LOGS').doc(phoneOrderId).get();
          if (careLogsDoc.exists) {
            oldDocData = careLogsDoc.data();
            oldProducts =
                (oldDocData?['PRODUCTS'] as Map<String, dynamic>?) ?? {};
          }
        }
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
        for (int i = 1; i <= str.length; i++) {
          prefixes.add(str.substring(0, i));
        }
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes((customerData['CUSTOMER_CODE'] ?? '').toString());
      addPrefixes(phoneOrderId.toLowerCase());
      addPrefixes(customerId.toLowerCase());

      final newProducts = convertProductsToMap(selectedProductsForCC);

      final Map<String, dynamic> phoneOrderData = {
        'ORDER_NUMBER': isEdit
            ? (oldDocData?['ORDER_NUMBER'] ?? generateShortOrderNumber('PH'))
            : generateShortOrderNumber('PH'),
        'DELIVERY_DATE': formattedDate,
        'EFFECTIVE_DATE': selectedDate,
        'PHONE_ORDER_PAYMENT_STATUS': "PENDING",
        'DELIVERY_DATE_MILLIES': selectedDate,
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
        'BANK_TRANSFER_AMOUNT': phoneOrderAmountController.text.isNotEmpty ||
                phoneOrderAmountController.text != ""
            ? int.parse(phoneOrderAmountController.text)
            : 0,
        // 'BANK_TRANSFER_AMOUNT':int.parse(phoneOrderAmountController.text),
        // -- Assignment
        'ASSIGNED_TO': selectedJobRoll.jobRollName,
        // 'ASSIGNED_ROUTE': (selectedAgents.isEmpty ||selectedExecutive.isEmpty) ? routeId : '',
        'ASSIGNED_STAFF_ID': selectedAgents.isNotEmpty
            ? selectedAgents.map((a) => a.agentID).toList()
            : selectedExecutive.map((a) => a.agentID).toList(),
        "ASSIGNED_STAFF_NAME": selectedAgents.isNotEmpty
            ? selectedAgents.map((a) => a.agentName).toList()
            : selectedExecutive.map((a) => a.agentName).toList(),
        'ADDED_ADMIN_TYPE': adminType,
        'ORDER_TIME': now,
        'CALL_TYPE': 'PHONEORDER',
        'CALL_TYPE_STATUS': 'PENDING',
        'PHONE_ORDER_DELIVERY_DATE': selectedDate,

        // -- Customer details
        'CUSTOMER_ID': activityLogsPro.selectedCustomerID,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'REGION_ID': customerData['REGION_ID'] ?? '',
        'CUSTOMER_PRICE': _parseToInt(customerData['CUSTOMER_PRICE']),
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? [],
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '-',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'LOCATION': customerData['LOCATION'] ?? '',
        'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '',
        'STREET_NAME': customerData['STREET_NAME'] ?? '',
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'LAND_MARK': customerData['LAND_MARK'] ?? '',
        'CUSTOMER_CODE': customerData['CUSTOMER_CODE'] ?? '',

        'ADDED_BY_NAME': forwardedByName,
        'ORDER_BY_NAME': forwardedByName,

        'FORWARDED_BY_ID': forwardedById,
        'ID': phoneOrderId,
        'DOC_ID': phoneOrderId,
        'PHONE_ORDER_ID': phoneOrderId,
        'CUSTOMER_STATUS': 'PENDING',
        'PHONE_ORDER_STATUS': 'PENDING',
        'CUSTOMER_CARE_ID': phoneOrderId,
        'CUSTOMER_LOGS_ID': phoneOrderId,
        'FROM_WHERE': "CUSTOMER_CARE",
        'DSR_BOTTLES': cusDsrBottles,
        'VIEWED_BY': null,
        'SEARCHABLE_FIELD': prefixes.toList(),
        'SELECTED_CHANNEL': selectedActionLabel,
      };
      if (selectedAgents.isEmpty && selectedExecutive.isEmpty) {
        if (selectedPhoneOrderRouteId != null) {
          phoneOrderData['ASSIGNED_ROUTE'] = selectedPhoneOrderRouteId;
        } else {
          phoneOrderData['ASSIGNED_ROUTE'] = routeId;
        }
      } else {
        phoneOrderData['ASSIGNED_ROUTE'] = FieldValue.delete();
      }

      if (isEdit == false) {
        phoneOrderData['CREATED_AT'] = FieldValue.serverTimestamp();
        phoneOrderData['DATE'] = now.toLocal().toString().split(' ')[0];
        phoneOrderData['TIME'] = now.toLocal().toString().split(' ')[1];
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
            phoneOrderData['CREATED_AT'] = FieldValue.serverTimestamp();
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
          phoneOrderData['CREATED_AT'] = FieldValue.serverTimestamp();
        }
      }

      if (compressedImage != null) {
        phoneOrderData['TRANSACTION_IMAGE'] = Blob(compressedImage!);
        phoneOrderData['PHONE_ORDER_PAYMENT_STATUS'] = "PAID";
      }
      final phoneOrderRef = db.collection('PHONE_ORDERS').doc(phoneOrderId);
      final customerLogRef = db.collection('CUSTOMER_LOGS').doc(phoneOrderId);
      final carePendingDoc =
          db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(phoneOrderId);
      final batch = db.batch();

      if (isEdit) {
        final removedIds =
            oldProducts.keys.toSet().difference(newProducts.keys.toSet());

        for (final pid in removedIds) {
          batch.update(phoneOrderRef, {
            'PRODUCTS.$pid': FieldValue.delete(),
          });

          batch.update(customerLogRef, {
            'PRODUCTS.$pid': FieldValue.delete(),
          });

          // ✅ THIS WAS MISSING
          batch.update(carePendingDoc, {
            'PRODUCTS.$pid': FieldValue.delete(),
          });
        }
      }

      batch.set(customerLogRef, phoneOrderData, SetOptions(merge: true));
      batch.set(phoneOrderRef, phoneOrderData, SetOptions(merge: true));

      await batch.commit();

      print(phoneOrderId);
      print("phoneOrderId1234");
      final careLogsDoc = db.collection("CUSTOMER_CARE_LOGS").doc(phoneOrderId);
      // phoneOrderData.remove('PRODUCTS');
      if (isEdit) {
        if (designationID != selectedJobRoll.jobRollID) {
          print("here reached");
          try {
            print(
                "📝 Attempting to write to CUSTOMER_CARE_LOGS: $phoneOrderId");
            print("📝 phoneOrderData keys: ${phoneOrderData.keys.toList()}");
            print(
                "📝 designationID: $designationID, selectedJobRoll.jobRollID: ${selectedJobRoll.jobRollID}");
            await careLogsDoc.set(phoneOrderData, SetOptions(merge: true));
            print("✅ Successfully wrote to CUSTOMER_CARE_LOGS");

            // Verify the write
            final verifyDoc = await careLogsDoc.get();
            if (verifyDoc.exists) {
              print("✅ Verified: Document exists in CUSTOMER_CARE_LOGS");
              print(
                  "✅ Document data keys: ${verifyDoc.data()?.keys.toList() ?? 'null'}");
            } else {
              print("⚠️ WARNING: Document not found after write!");
            }
          } catch (e, stackTrace) {
            print("❌ ERROR writing to CUSTOMER_CARE_LOGS: $e");
            print("❌ Stack trace: $stackTrace");
            rethrow; // Re-throw to be caught by outer catch block
          }
          await carePendingDoc.delete();
        } else {
          await carePendingDoc.set(phoneOrderData, SetOptions(merge: true));
        }
      } else {
        if (designationID == selectedJobRoll.jobRollID) {
          await carePendingDoc.set(phoneOrderData, SetOptions(merge: true));
        } else {
          try {
            print(
                "📝 Attempting to write to CUSTOMER_CARE_LOGS (new order): $phoneOrderId");
            await careLogsDoc.set(phoneOrderData, SetOptions(merge: true));
            print("✅ Successfully wrote to CUSTOMER_CARE_LOGS (new order)");

            // Verify the write
            final verifyDoc = await careLogsDoc.get();
            if (verifyDoc.exists) {
              print("✅ Verified: Document exists in CUSTOMER_CARE_LOGS");
            } else {
              print("⚠️ WARNING: Document not found after write!");
            }
          } catch (e, stackTrace) {
            print("❌ ERROR writing to CUSTOMER_CARE_LOGS (new order): $e");
            print("❌ Stack trace: $stackTrace");
            rethrow;
          }
        }
      }

      if (isEdit) {
        await pendingTasksProvider.fetchInitalPendingTasks(
            selectedCategory, context);
      }

      activityLogsPro.fetchLastThreeActivityLogs(customerId);

      clearPhoneOrder();
      clearCustomerMessage();
      notifyListeners();
      // if (isEditDetails) {
      //   back(context);
      // }
      back(context);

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
      addCustomerPhoneOrderLoading = false;
      notifyListeners();
    }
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
    selectedAll = false;

    // Reset the editing flag
    _isEditingPhoneOrder = false;

    notifyListeners();
  }

  // get phoneOrder Details.........

  List<PhoneOrderDetailsClass> phoneOrderList = [];

  Future<void> getCustomerPhoneOrder() async {
    var datas = await FirebaseFirestore.instance
        .collection("PHONE_ORDER_CUSTOMER")
        .get();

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

  List<String> get customerTypeNames =>
      _customerTypes.map((type) => type.custName).toList();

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

  Future<void> getCustomerTypes() async {
    print("customer care called");
    try {
      final QuerySnapshot snapshot =
          await db.collection("CUSTOMER_TYPES").get();

      if (snapshot.docs.isNotEmpty) {
        _customerTypes.clear();

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _customerTypes.add(CustomerTypeModel(
            doc.id,
            data['CUSTOMER_NAME'] ?? '',
          ));
        }

        print('Fetched ${_customerTypes.length} customer types');
      } else {
        print('No customer types found in Firestore');
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching customer types: $e');
      _customerTypes = [];
      notifyListeners();
    }
  }

  // Supplier related methods
  Future<void> getSuppliers() async {
    try {
      final QuerySnapshot snapshot = await db.collection("SUPPLIERS").get();

      if (_suppliersList.isNotEmpty) return;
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

  Future<void> fetchSuppliers(String region) async {
    print("Fetching suppliers for region: $region");
    try {
      filteredCurrentSupplierList.clear();
      currentSupplierList.clear();

      final QuerySnapshot querySnapshot =
          await db.collection("SUPPLIERS").get();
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
    _regionName = regionName;
    _regionId = regionIdddd;
    print("🟢 Region Set: $_regionName ($_regionId)");

    // ✅ Do not clear route data unless user actually changes region
    routesList.clear();
    routeController.clear();
    buildingNameController.clear();
    buildingNumberController.clear();
    locationController.clear();
    _selectedLocations = null;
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

  Future<void> getRegionsForAddNewCustomer() async {
    final value = await db.collection("REGIONS").get();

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
      BuildContext context, String region) async {
    try {
      toggleRoutesLoading(true);
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: region) // Use region, not regionName
          .get();

      print("Found ${querySnapshot.docs.length} routes for region $region");

      availableRoutes = querySnapshot.docs
          .map((doc) =>
              RouteModel.fromFirestore(doc.data() as Map<String, dynamic>))
          .toList();
      // return routes;
      toggleRoutesLoading(false);
    } catch (e) {
      print("Error fetching routes by region: $e");
    }
  }

  Future<List<String>> getRoutesByRegionCC(
      BuildContext context, String region) async {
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

        // Process the results
        List<String> routesList = [];

        for (var doc in querySnapshot.docs) {
          // Assuming ROUTE_NO is the field you want to extract
          String routeNo = doc.data()["ROUTE_NO"];
          routesList.add(routeNo);
        }

        print("Routes for region $region: $routesList");
        return routesList;
      } catch (e) {
        print("Error fetching routes for region $region: $e");
        return [];
      }
    }
  }

  Future<List<String>> fetchCustomerCareStaffNames() async {
    try {
      final querySnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_JOB_ROLE", isEqualTo: "Customer Care")
          .get();

      List<String> staffNames = [];

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        if (data != null && data.containsKey("STAFF_NAME")) {
          final String staffName = data["STAFF_NAME"]?.toString() ?? "";
          if (staffName.isNotEmpty) {
            staffNames.add(staffName);
          }
        }
      }

      customerCareStaffNamesList = staffNames;
      notifyListeners();

      print("Fetched Customer Care staff names: $customerCareStaffNamesList");
      return customerCareStaffNamesList;
    } catch (e) {
      print("Error fetching Customer Care staff names: $e");
      return [];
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
      BuildContext context, String route) async {
    if (route.isEmpty) {
      print("No Routes selected, no Location to display");
      return [];
    } else {
      try {
        // Query Firestore for routes matching the region
        final querySnapshot = await db
            .collection("LOCATIONS")
            .where("LOCATION_ROUTE", isEqualTo: route)
            .get();

        // Process the results
        List<String> locationList = [];

        for (var doc in querySnapshot.docs) {
          // Assuming ROUTE_NO is the field you want to extract
          String location = doc.data()["LOCATION_NAME"] ?? "-";
          locationList.add(location);
        }

        print("Location for Routes $route: $locationList");
        availableLoc = locationList;
        notifyListeners();
        return locationList;
      } catch (e) {
        print("Error fetching Location for Routes $route: $e");
        return [];
      }
    }
  }

  Future<List<String>> getLocationByRegionCC(
      BuildContext context, String region) async {
    if (region.isEmpty) {
      print("No region selected, no Location to display");
      availableLoc = [];
      notifyListeners();
      return [];
    } else {
      try {
        // Query Firestore for locations matching the region
        final querySnapshot = await db
            .collection("LOCATIONS")
            .where("LOCATION_REGION", isEqualTo: region)
            .get();

        // Process the results
        List<String> locationList = [];

        for (var doc in querySnapshot.docs) {
          String location = doc.data()["LOCATION_NAME"] ?? "-";
          if (location != "-") {
            locationList.add(location);
          }
        }

        print("Location for Region $region: $locationList");
        availableLoc = locationList;
        notifyListeners();
        return locationList;
      } catch (e) {
        print("Error fetching Location for Region $region: $e");
        return [];
      }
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
      buildingsList.clear();
      buildingNumberController.clear();
    }
    notifyListeners();
  }

  Future<List<String>> getBuldingNameByLocationCC(
      BuildContext context, String loc) async {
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
      }
    }
  }

  List<BuildingModel> buildingsList = [];
  List<BuildingModel> filteredBuildingsList = [];

  // List<BuildingModel> availablenames = [];

  Future<List<BuildingModel>> getBuldingNameByLocationCCForNew(
    String region,
    String route,
    String location, {
    bool filterByRoute = true,
  }) async {
    try {
      // filteredBuildingsList.clear();
      // buildingsList.clear();

      // 🔹 Base query
      var query = db.collection("BUILDINGS").where("REGION", isEqualTo: region);

      // 🔹 Apply route filter ONLY when true
      if (filterByRoute && route.isNotEmpty) {
        query = query.where("ROUTE_NUMBER", isEqualTo: route);
      }

      final QuerySnapshot querySnapshot = await query.get();
      if (querySnapshot.docs.isEmpty) {
        return [];
      }
      final List<BuildingModel> tempList = querySnapshot.docs.map((doc) {
        double parseDouble(dynamic value) {
          if (value is num) return value.toDouble();
          if (value is String) return double.tryParse(value) ?? 0.0;
          return 0.0;
        }

        final data = doc.data() as Map<String, dynamic>;
        String buildingId = data["BUILDING_ID"]?.toString() ?? doc.id;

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

      notifyListeners(); // ✅ only once

      return tempList;
    } catch (error) {
      debugPrint("Error fetching buildings: $error");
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
    buildingNameController.clear();
    buildingNumberController.clear();
    fiveGallonDepositController.clear();
    fiveGallonFacilityController.clear();
    customerBuildingLocation.clear();
    streetNameController.clear();
    landMarkController.clear();
    whatsappNumbers.clear(); // Use clear() instead of reassigning
    _regionName = '';
    _regionId = '';
    isBachelor = false;
    isPetBottleCustomer = false;
    isCreditCustomer = false;
    _selectedCustomerType = '';
    selectedProductsForCC.clear();
    couponSelections.clear();
    _isDoNotDisturb = 'no';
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
    try {
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance.collection("COUPONS").get();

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
    }
  }

  List<ProductClass> fiveGallonProducts = [];
  List<ProductClass> petBottleProducts = [];
  List<ProductClass> accessoryProducts = [];

  // Separated name lists for dropdown
  List<String> accessoryProductNames = [];
  List<String> petBottleProductNames = [];

  Future<void> fetchAllProducts() async {
    try {
      // Clear existing lists using a single method
      _clearProductLists();

      // Fetch products from Firestore
      QuerySnapshot querySnapshot = await db.collection("PRODUCTS").get();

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
          (product) => product.productId == productId,
          orElse: () => NewProduct(
            productId: '',
            productName: productName,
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

      // Toggle selection
      bool productExists =
          selectedProductsForCC.any((item) => item.productID == foundProductId);
      if (productExists) {
        selectedProductsForCC
            .removeWhere((item) => item.productID == foundProductId);
        print(
            'Removed $productName (ID: $foundProductId) from selectedProductsForCC');
      } else {
        print(
            "selectedProduct.productPrices[region] ${selectedProduct.productPrices[region]}");
        // Get price from productPrices
        final priceData = selectedProduct.productPrices[region] ??
            ProductPrice(price: 0.0, offerPrice: 0.0, offPrice: 0.0);
        final price = priceData.price;

        final selected = SelectedProduct(
          productID: foundProductId,
          productName: foundProductName,
          productCategory: category,
          price: "${price.toStringAsFixed(2)} AED",
          quantity: 0.0,
          offerPrice: priceData.offerPrice > 0
              ? "${priceData.offerPrice.toStringAsFixed(2)} AED"
              : null,
          offerPercentage: priceData.offerPrice > 0 && priceData.price > 0
              ? "${(((priceData.price - priceData.offerPrice) / priceData.price) * 100).toStringAsFixed(0)}%"
              : null,
        );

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
    notifyListeners();

    print(
        "ðŸ”´ After clear - products left: ${selectedProductsForCC.map((e) => e.productName).toList()}");
  }

  void clearSelectedStaffIDs() {
    selectedExecutive.clear();
    selectedAgents.clear();

    notifyListeners();
  }

  bool isProductSelected(String productId) {
    print(productId);
    print("productIdproductId");
    print(selectedProductsForCC.map(
      (e) => e.productID,
    ));
    print(selectedProductsForCC.map((item) => item.productID).toList());
    print("productIdproductIddddddddddd");

    return selectedProductsForCC.any((item) => item.productID == productId);
  }

  void updateProductPricesForRegion(String newRegion) async {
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
        selectedProductsForCC[i] = SelectedProduct(
          productID: 'FIVE_GALLON_BOTTLE_$newRegion',
          productName: 'Filled Five Gallon Bottle',
          productCategory: product.productCategory,
          price: "${waterPrice.toStringAsFixed(2)} AED",
          quantity: product.quantity,
          offerPrice: null,
          offerPercentage: null,
        );

        // Also update in selectedProducts if it exists there
        int selectedIndex = selectedProducts.indexWhere(
            (p) => p.productCategory.toLowerCase() == 'five gallon bottle');
        if (selectedIndex >= 0) {
          selectedProducts[selectedIndex] = selectedProductsForCC[i];
        }

        print(
            '✅ Updated Five Gallon Bottle price for region $newRegion to $waterPrice AED');
      } else if (originalProduct != null &&
          originalProduct.productId.isNotEmpty) {
        // Store in local variable to avoid null safety issues
        final foundOriginalProduct = originalProduct;

        // Get price for new region from PRODUCTS collection
        final priceData = foundOriginalProduct.productPrices[newRegion] ??
            ProductPrice(offPrice: 0.0, price: 0.0, offerPrice: 0.0);

        print('Updating ${product.productName} price for region $newRegion');
        print(
            'Price data: ${priceData.price}, Offer price: ${priceData.offerPrice}');

        final price =
            priceData.offerPrice > 0 ? priceData.offerPrice : priceData.price;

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
    print('Updated prices for all products for region: $newRegion');
  }

  void addDefaultFiveGallonBottle(String region) async {
    // First, check if a five gallon bottle is already in the list
    int existingBottleIndex = selectedProductsForCC.indexWhere((product) =>
        product.productCategory.toLowerCase() == 'five gallon bottle');

    try {
      // Fetch Five Gallon Bottle from FIVE_GALLON_BOTTLE collection
      final fiveGallonDoc =
          await db.collection('FIVE_GALLON_BOTTLE').doc(region).get();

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

      if (existingBottleIndex >= 0) {
        // Bottle exists - update its price based on the new region
        SelectedProduct existingProduct =
            selectedProductsForCC[existingBottleIndex];

        // Update the existing product with new price from FIVE_GALLON_BOTTLE collection
        selectedProductsForCC[existingBottleIndex] = SelectedProduct(
          productID: 'FIVE_GALLON_BOTTLE_$region',
          productName: 'Filled Five Gallon Bottle',
          productCategory: 'Five Gallon Bottle',
          price: "${waterPrice.toStringAsFixed(2)} AED",
          quantity: existingProduct.quantity,
          offerPrice: null,
          offerPercentage: null,
        );

        // Also update in selectedProducts if it exists there
        int selectedIndex = selectedProducts.indexWhere(
            (p) => p.productCategory.toLowerCase() == 'five gallon bottle');
        if (selectedIndex >= 0) {
          selectedProducts[selectedIndex] =
              selectedProductsForCC[existingBottleIndex];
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
          },
        );

        // Add to fiveGallonListNew if not already present (BEFORE calling addProductForCC)
        if (!fiveGallonListNew
            .any((p) => p.productId == fiveGallonProduct.productId)) {
          fiveGallonListNew.add(fiveGallonProduct);
        }

        // Also add to accessoriesListNew so it appears in AddotherProduct_DropDown
        if (!accessoriesListNew
            .any((p) => p.productId == fiveGallonProduct.productId)) {
          accessoriesListNew.add(fiveGallonProduct);
          print(
              "🔵 Added Filled Five Gallon Bottle to accessoriesListNew from addDefaultFiveGallonBottle");
        }

        // Add it directly to selectedProductsForCC (automatically selected)
        if (!selectedProductsForCC
            .any((p) => p.productID == 'FIVE_GALLON_BOTTLE_$region')) {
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
            product.productCategory.toLowerCase() == 'five gallon bottle');

        // If found, make sure it's also in selectedProducts for the controller synchronization
        if (newBottleIndex >= 0) {
          SelectedProduct addedProduct = selectedProductsForCC[newBottleIndex];

          // Check if it's already in selectedProducts
          bool alreadyInSelected = selectedProducts
              .any((product) => product.productID == addedProduct.productID);

          if (!alreadyInSelected) {
            // Add to selectedProducts list with the same controller
            selectedProducts.add(addedProduct);
            print(
                '✅ Five gallon bottle synchronized with selectedProducts list');
          }
        }
      }
    } catch (e) {
      print(
          '❌ Error fetching Five Gallon Bottle from FIVE_GALLON_BOTTLE collection: $e');
    }

    notifyListeners();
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
    customerMobileNumbers = numbers;
    selectedWhatsAppIndexes = whatsappIndexes;

    // Convert indexes to actual WhatsApp numbers
    whatsappNumbers = [];
    if (whatsappIndexes.isNotEmpty) {
      int latestIndex = whatsappIndexes.last; // Get the last selected index
      if (latestIndex < numbers.length) {
        whatsappNumbers.add(numbers[latestIndex]);
        whatsAppNumberController.text = numbers[
            latestIndex]; // Update controller with the latest selected number
      }
    }

    // Append manual WhatsApp numbers
    if (whatsappIndexes.isEmpty) whatsappNumbers.addAll(manualWhatsappNumbers);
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
      List<ExistingProductModel> existingAccessoriesList) async {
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

      // Handle image upload for NEW_CONNECTION
      if (compressedImage != null) {
        map['image'] = Blob(compressedImage!);
        print('New connection image added to database');
      }
      print("askmndkjansdkndjkwjndsnass");
      DateTime now = DateTime.now();
      String formattedTime = DateFormat('h:mm a').format(now);
      print(selectedExecutive.map((e) => e.agentID));
      print("selectedExecutive.map((e) => e.agentID)");
      // 'ASSIGNED_STAFF_ID': selectedAgents.map((a) => a.agentID).toList(),

      map["CUSTOMER_ID"] = id;
      map["ORDER_NUMBER"] = generateShortOrderNumber('NC');
      map["SELECTED_CHANNEL"] = selectedActionLabel;
      map["TIME"] = formattedTime;
      map["SECTION"] = sectionNo ?? "";
      map["CREATED_AT"] = FieldValue.serverTimestamp();
      map["EFFECTIVE_DATE"] = FieldValue.serverTimestamp();
      map["DATE"] = FieldValue.serverTimestamp();
      map["ADDED_BY_DATE"] = now;
      map["ADDED_DATE"] = now;
      map["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
      map["DATE"] = formattedDate;
      map["CUSTOMER_STATUS"] = "PENDING";
      map["CUSTOMER_MESSAGE"] = messageController.text.trim();
      map["CUSTOMER_NAME"] = customerNameController.text.trim();
      map["CUSTOMER_NAME_LOWERCASE"] =
          customerNameController.text.trim().toLowerCase();
      map["NAME_SEARCH"] = customerNameController.text.trim().toLowerCase();
      // String mainNumber = mobileNumberController.text.trim();
      String mainNumber = customerMobileNumbers.isNotEmpty
          ? customerMobileNumbers[0]
          : mobileNumberController.text.trim();

      // Ensure we always have at least one phone number
      if (customerMobileNumbers.isEmpty &&
          mobileNumberController.text.trim().isNotEmpty) {
        customerMobileNumbers = [mobileNumberController.text.trim()];
      }

      // Ensure we always have at least one whatsapp number
      if (whatsappNumbers.isEmpty) {
        if (isSameAsMobile && customerMobileNumbers.isNotEmpty) {
          whatsappNumbers = [customerMobileNumbers[0]];
        } else if (whatsAppNumberController.text.trim().isNotEmpty) {
          whatsappNumbers = [whatsAppNumberController.text.trim()];
        } else if (customerMobileNumbers.isNotEmpty) {
          whatsappNumbers = [customerMobileNumbers[0]];
        }
      }

      print("Final customerMobileNumbers: $customerMobileNumbers");
      print("Final whatsappNumbers: $whatsappNumbers");

      map["CUSTOMER_PHONE"] =
          customerMobileNumbers.isNotEmpty ? customerMobileNumbers[0] : "";
      map["CUSTOMER_PHONE_NUMBERS"] = customerMobileNumbers;
      map["CUSTOMER_WHATSAP"] =
          whatsappNumbers.isNotEmpty ? whatsappNumbers[0] : mainNumber;
      map["CUSTOMER_WHATSAPP_NUMBERS"] = whatsappNumbers;
      map["WHATSAPP_NUMBER"] = isSameAsMobile
          ? (customerMobileNumbers.isNotEmpty ? customerMobileNumbers[0] : "")
          : (whatsappNumbers.isNotEmpty ? whatsappNumbers[0] : "");
      map["EMAIL_ID"] = emailController.text.trim();
      map["EMAIL_ID_LOWERCASE"] = emailController.text.trim().toLowerCase();
      map["REMARKS"] = remarkController.text.trim();
      map["ADDED_BY_NAME"] = userName ?? "Unknown";
      // map["ADDED_BY_DSR"] = customerData["DSR_BOTTLES"] ?? "";?? "Unknown";
      map["ADDED_ADMIN_TYPE"] = "Customer Care";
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
      map["LOCATION"] = (_selectedLocations != null && _selectedLocations!.isNotEmpty)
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
      map["BUILDING_NAME"] = (_selectedBuildingName != null && _selectedBuildingName!.isNotEmpty)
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
      // map["ASSIGNED_STAFF_ID"] =selectedAgents.map((a) => a.agentID ?? "").toList();
      map['ASSIGNED_EXECUTIVE_STAFF_ID'] = selectedAgents.isNotEmpty
          ? selectedAgents.map((a) => a.agentID).toList()
          : selectedExecutive.map((a) => a.agentID).toList();
      // map["ASSIGNED_STAFF_ID"] =selectedExecutive.map((a) => a.agentID ?? "").toList();
      map["ASSIGNED_STAFF_ID"] = selectedAgents.isNotEmpty
          ? selectedAgents.map((a) => a.agentID).toList()
          : selectedExecutive.map((a) => a.agentID).toList();
      map["ASSIGNED_STAFF_NAME"] = selectedAgents.isNotEmpty
          ? selectedAgents.map((a) => a.agentName).toList()
          : selectedExecutive.map((a) => a.agentName).toList();
      map["LATITUDE"] = enquiryBuildingLocationLatitude ?? "";
      map["LONGITUDE"] = enquiryBuildingLocationLongitude ?? "";
      map["CURRENT_SUPPLIER_ID"] =
          enquiryCustomerCurrentSupplierIdCt?.text ?? "";

      map["EFFECTIVE_DATE"] = selectedDeliveryDate ?? DateTime.now();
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
      // Corporate and credit-related fields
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
          // Set default values if not explicitly selected
          final paymentMode = selectedPaymentMode ?? paymentModeOptions.first;
          final paymentTerm = selectedPaymentTerm ?? paymentTermOptions.first;
          map["PAYMENT_MODE"] = paymentMode;
          map["PAYMENT_TERM"] = paymentTerm;
          print("💾 Saving Payment Mode: $paymentMode, Payment Term: $paymentTerm");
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
      map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim();
      map["remark"] = remarkController.text.trim();
      map["ENQUIRY_DATE"] = DateTime.now();
      map["ENQUIRY_STATUS"] = "SAVED";
      map["ENQUIRY_ID"] = id;
      map["CUSTOMER_ID"] = id;
      map["ADDED_DATE"] = DateTime.now();
      map["ADDED_BY_ID"] = prefs.getString('userId') ?? "";
      map["ADDED_BY_PHONE"] = prefs.getString('phoneNumber') ?? "";
      map["ADDED_BY_DATE"] = FieldValue.serverTimestamp();
      map["ADDED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;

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
        map["CURRENT_SUPPLIER"] = currentSupplierController.text.trim().isEmpty
            ? '-'
            : currentSupplierController.text.trim();
        map["CURRENT_PRICE"] = previousAmountController.text.trim();
        map["CUSTOMER_PRICE"] =
            int.tryParse(previousAmountController.text.trim()) ?? 0;
        map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text.trim();

        batch.set(
          db.collection("CUSTOMERS").doc(connectionAddedBy),
          {
            "CONNECTION_IDS": FieldValue.arrayUnion([id])
          },
          SetOptions(merge: true),
        );
        batch.set(
          db.collection("CUSTOMERS").doc(id),
          {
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
      }

      if (selectedIndex == 0) {
        print(currentSupplierController.text);
        print("currentSupplierController.text");
        map["CALL_TYPE"] = "NEW CUSTOMER";
        map["CURRENT_WEEKLY_CONSUMPTION"] =
            int.tryParse(weeklyConsumptionController.text.trim()) ?? 0;
        map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text.trim();
        // Save CURRENT_PRICE same as addEnquiry function - as a number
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

        // Add Pet Bottle Products to PRODUCTS map (NEW CUSTOMER)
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

        // Add Pet Bottle Products to PRODUCTS map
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
            if (connectionAddedBy != null && connectionAddedBy.isNotEmpty) {
              fetchCustomerAfterAddNewCustomer(connectionAddedBy, context);
            }
            notifyListeners();
          }
        });
      }
      print("mapppp");
      Customer cust = Customer.fromMap(map);
      // if (context.mounted) {
      //   await showAutoCloseAlert(context, cust);
      // }

      log("Enquiry Id: $id");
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
          db.collection("CUSTOMERS").doc(id),
          map,
          SetOptions(merge: true),
        );
        batch.set(
          db.collection("EXISTING_CUSTOMER").doc(id),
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
        if (connectionAddedBy != null && connectionAddedBy.isNotEmpty) {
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
      print(currentSupplierController.text);
      print("currentSupplierController.text");
      batch.set(
        db.collection("CUSTOMER_LOGS").doc(id),
        map,
        SetOptions(merge: true),
      );
      
      // Execute all batched database updates atomically
      await batch.commit();

      if (connectionAddedBy != null && connectionAddedBy.isNotEmpty) {
        pro.fetchLastThreeActivityLogs(connectionAddedBy);
      }
      debugPrint("Added customer with ID: $id");
      showGreenSnackbar(context, "Successfully added customer.");
      _resetFormValues();
      clearCustomerMessage();
      mobPro.clearAll();
      if (fromWhere == "New Connection") {
        back(context);
        back(context);
      } else {
        back(context);
      }
      notifyListeners();
    } catch (e) {
      print("Failed to add the customer: $e");
      showGreenSnackbar(context, "Failed to add customer: $e");
    } finally {
      addNewCustomerForCCloader = false;
      notifyListeners();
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
      map["CUSTOMER_MESSAGE"] = messageController.text.trim();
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
      map["CUSTOMER_WHATSAP"] =
          whatsappNumbers.isNotEmpty ? whatsappNumbers[0] : mainNumber;
      map["CUSTOMER_WHATSAPP_NUMBERS"] = whatsappNumbers;
      map["EMAIL_ID"] = emailController.text.trim();
      map["EMAIL_ID_LOWERCASE"] = emailController.text.trim().toLowerCase();
      map["REMARKS"] = remarkController.text.trim();
      map["ADDED_BY_NAME"] = userName ?? "Unknown";
      map["ADDED_ADMIN_TYPE"] = "Customer Care";
      map["REGION"] = regionName ?? "";
      map["REGION_ID"] = regionId ?? "";
      map["ROUTE_ID"] = routeID ?? "";
      map["ROUTE_NUMBER"] = _selectedRoutes ?? "";
      map["LOCATION"] = (_selectedLocations != null && _selectedLocations!.isNotEmpty)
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
      map["BUILDING_NAME"] = (_selectedBuildingName != null && _selectedBuildingName!.isNotEmpty)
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

      map["BUILDING_LOCATION"] = customerBuildingLocation.text.trim();
      map["BUILDING_LOCATION_LOWERCASE"] =
          customerBuildingLocation.text.trim().toLowerCase();
      String customerCategory = selectedCustomerType ?? "Unknown";
      map["CUSTOMER_CATEGORY"] = customerCategory;
      map["CUSTOMER_CATEGORY_LOWERCASE"] = customerCategory.toLowerCase();
      map["CALLED_STATUS"] = "Pending";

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

        WriteBatch batch = db.batch();
        batch.set(
          db.collection("CUSTOMERS").doc(connectionAddedBy),
          {
            "CONNECTION_IDS": FieldValue.arrayUnion([id])
          },
          SetOptions(merge: true),
        );
        batch.set(
          db.collection("CUSTOMERS").doc(id),
          {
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

    _fiveGallonSubscription = db
        .collection("FIVE_GALLON_BOTTLE")
        .doc(region)
        .snapshots()
        .listen((docSnapshot) {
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

        notifyListeners(); // ✅ only when needed
      }
    }, onError: (e) {});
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

    // Update UI
    notifyListeners();
  }

  bool searchLoader = false;
  List<Customer> searchResults = []; // To store search results
  int loadMoreCount = 250; // To track how many times load more has been called
  int searchCurrentPage = 0; // Track current page for pagination
  int pageSize = 50; // Items per page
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

  static final SearchClient _client = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: 'f164031d32ef57a50209bebddca37df1',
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
  // }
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
    try {
      searchLoader = true;
      notifyListeners();

      /// ✅ FILTERABLE FIELDS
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
        'CUSTOMER_ID': customerIdQuery,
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
        print("⚠️ No customer search filters");
        return [];
      }

      print("📌 QUERY TEXT: $queryText");
      print("📌 SEARCHABLE ATTRIBUTES: $searchableAttributes");
      print("📌 FILTERS: $filters");

      final targetPage = page ?? searchCurrentPage;

      /// ✅ SEARCH PARAMS
      final searchParams = SearchForHits(
        indexName: 'customer care advanced search',
        query: queryText,
        hitsPerPage: pageSize,
        page: targetPage,
        filters: filters,
        restrictSearchableAttributes: searchableAttributes,
      );

      /// ✅ ALGOLIA SEARCH
      final response = await _client.search(
        searchMethodParams: SearchMethodParams(
          requests: [searchParams],
        ),
      );

      final result = response.results.first;

      final hits = result['hits'] as List;

      print("✅ CUSTOMER SEARCH SUCCESS");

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

      return results;
    } catch (e, st) {
      print("❌ CUSTOMER SEARCH ERROR: $e");
      print(st);
      return [];
    } finally {
      searchLoader = false;
      notifyListeners();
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
      indexName: 'customer care advanced search',
      query: combinedQuery,
      hitsPerPage: pageSize,
      page: searchCurrentPage,
      filters: combinedFilter,
    );
  }

  /// Executes Algolia search with the given parameters
  Future<dynamic> _executeAlgoliaSearch(SearchForHits searchParams) async {
    return await _client.search(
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

    return await _client.search(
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

  Future<List<Map<String, dynamic>>?> fetchCustomerDetails(
      String phoneNumber) async {
    try {
      errorMessage = '';
      notifyListeners();

      var querySnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_PHONE", isEqualTo: phoneNumber)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, dynamic> data =
            querySnapshot.docs.first.data() as Map<String, dynamic>;
        customerDetails = data;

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
    }
  }

  Future<List<Map<String, dynamic>>?> fetchCustomerDetailsForExistingCusNew(
      String cusID) async {
    errorMessage = '';
    notifyListeners();

    try {
      final querySnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_ID", isEqualTo: cusID)
          .get();
      if (querySnapshot.docs.isNotEmpty) {
        final data = querySnapshot.docs.first.data() as Map<String, dynamic>;
        customerDetailsForExistingCustomer = data;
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
    }
    notifyListeners();
  }

  /// Reusable function to fetch coupons from CUSTOMERS/{customerId}/COUPONS subcollection
  Future<Map<String, dynamic>> fetchCouponsForCustomer(String customerId,
      {String collectionName = "CUSTOMERS"}) async {
    if (customerId.isEmpty) return {};
    try {
      final couponSnapshot = await db
          .collection(collectionName)
          .doc(customerId)
          .collection('COUPONS')
          .get();
      if (couponSnapshot.docs.isNotEmpty) {
        Map<String, dynamic> couponsMap = {};
        for (var doc in couponSnapshot.docs) {
          couponsMap[doc.id] = CouponModel.fromJson(doc.data());
        }
        return couponsMap;
      }
    } catch (e) {
      log("Error fetching coupons for $collectionName $customerId: $e");
    }
    return {};
  }

  Future<List<Map<String, dynamic>>?> fetchCustomerDetailsForExistingCus(
      String cusID,
      {String collectionName = "CUSTOMERS"}) async {
    try {
      errorMessage = '';
      notifyListeners();

      // First, try to find the customer by CUSTOMER_ID
      // var querySnapshot = await db.collection("CUSTOMERS").where("CUSTOMER_ID", isEqualTo: id).get();

      // If no customer found by ID, try finding by phone number
      // if (querySnapshot.docs.isEmpty) {
      var querySnapshot = await db
          .collection(collectionName)
          .where("CUSTOMER_ID", isEqualTo: cusID)
          .get();
      // }

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, dynamic> data =
            querySnapshot.docs.first.data() as Map<String, dynamic>;
        customerDetailsForExistingCustomer = data;
        tempRemarkController.text = data["CUSTOMER_COMMON_REMARK"] ?? "";
        remarkSavedBool = tempRemarkController.text.isNotEmpty;
        isEnableRemarkFeild = !remarkSavedBool;
        print(
            "Customer found in $collectionName with ID: ${customerDetailsForExistingCustomer!["CUSTOMER_ID"]}");

        // Clear and fetch coupons from subcollection
        couponData = {};
        final customerId = data['CUSTOMER_ID']?.toString() ?? '';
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

          customerId: data['CUSTOMER_ID']?.toString() ?? '-',
          customerStatus: data['CUSTOMER_STATUS']?.toString() ?? '-',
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
            "Customer found with IDadddddddd: ${customerDetailsForExistingCustomer!["CUSTOMER_ID"]}");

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
    try {
      errorMessage = '';
      isLoadingCustomerData = true;
      navLoginLoading(true);

      notifyListeners();

      // var queryDoc = await db
      //     .collection("CUSTOMERS");
      // .where("CUSTOMER_PHONE_NUMBERS", arrayContains: phoneNumber)
      // .get();

      // Phone numbers are typically 5-12 digits, longer numbers are treated as customer IDs
      final isPhone = RegExp(r'^\d{5,12}$').hasMatch(phoneNumber);

      customerDataForNewStructireHome = [];
      Set<String> existingDocIds = {};
      var querySnapshot;

      // First, try searching by phone number if it matches phone pattern
      if (isPhone) {
        print("h342322323 - Searching by phone number in $collectionName");

        querySnapshot = await db
            .collection(collectionName)
            .where("CUSTOMER_PHONE_NUMBERS", arrayContains: phoneNumber)
            .get();

        print("here111111111233333");
        if (querySnapshot.docs.isNotEmpty) {
          print("here2222222s - Found results by phone");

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
        print("hii1111 - Searching by customer ID in $collectionName");

        querySnapshot = await db
            .collection(collectionName)
            .where("CUSTOMER_ID", isEqualTo: phoneNumber.toUpperCase())
            .get();

        print("here1111111144444");
        if (querySnapshot.docs.isNotEmpty) {
          print("here2222222s - Found results by customer ID");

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

          // Fetch coupons from subcollection for each customer found by ID
          for (var customerMap in customerDataForNewStructireHome) {
            final custId = customerMap['CUSTOMER_ID']?.toString() ?? '';
            customerMap['COUPONS'] = await fetchCouponsForCustomer(custId,
                collectionName: collectionName);
          }
        }
      }
      if (customerDataForNewStructireHome.isEmpty) {
        print("hii1111 - Searching by Customer Code in $collectionName");

        querySnapshot = await db
            .collection(collectionName)
            .where("CUSTOMER_CODE", isEqualTo: phoneNumber.toUpperCase())
            .get();

        print("here1111111155555");
        if (querySnapshot.docs.isNotEmpty) {
          print("here2222222s - Found results by customer code");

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

          // Fetch coupons from subcollection for each customer found by ID
          for (var customerMap in customerDataForNewStructireHome) {
            final custId = customerMap['CUSTOMER_ID']?.toString() ?? '';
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

          if (connectionIdsQuerySnapshot.docs.isNotEmpty) {
            customerDataForNewStructireHome.addAll(
              connectionIdsQuerySnapshot.docs
                  .where((doc) => !existingDocIds.contains(doc.id))
                  .map((doc) {
                    var data = doc.data();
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

        await fetchCustomerDetailsForExistingCus(pro.selectedCustomerID,
            collectionName: collectionName);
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
      print(e);
      print("eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
      errorMessage = "Unable to fetch customer details: ${e.toString()}";
      setSelectedIndexNewStructure(-1);
      navLoginLoading(false);

      notifyListeners();
      return null;
    } finally {
      isLoadingCustomerData = false;
      navLoginLoading(false);

      notifyListeners();
    }
  }

  Future<List<Map<String, dynamic>>?> fetchCustomerAfterAddNewCustomer(
      String addedID, BuildContext context) async {
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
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
      int dsrBottles) async {
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
    pro.selectedCustomerID = cutomerID;
    pro.selectedCustomerRegion = region;
    pro.selectedCustomerRouteId = routeId;
    pro.selectedCustomerRouteName = routeName;
    pro.selectedCustomerPrice = customerPrice;
    pro.selectedCustomerDsrBottles = dsrBottles;
    print("selected customeridddddddd +${pro.selectedCustomerID}");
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
    print(status);
    print("status");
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

  Future<void> submitAfterEditCustomerDetails(
      BuildContext context, String cusID) async {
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
    if (customerDetailsForExistingCustomer!.containsKey(key) &&
        customerDetailsForExistingCustomer![key] != null) {
      var value = customerDetailsForExistingCustomer![key];

      print("${value.runtimeType} kjkjkjj");
      // If value is a Firestore Timestamp
      if (value is Timestamp) {
        DateTime dateTime = value.toDate();
        return DateFormat("dd-MM-yyyy")
            .format(dateTime); // Format: "12-02-2022"
      }

      // If value is int/number
      if (value is int) {
        DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(value);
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
    db
        .collection("OFFERS")
        .orderBy("ADDED_DATE", descending: true)
        .get()
        .then((value) {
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
    }).catchError((error) {
      print("Error fetching offers: $error");
    });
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
  DateTime? fromDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  DateTime? toDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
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
    fromDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    toDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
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
      fromDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
      toDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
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
      fromDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
      toDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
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

    try {
      final snapshot = await db
          .collection('BILLS')
          .where('PHONE_ORDER_ID', isEqualTo: phoneOrderId)
          .get();

      if (snapshot.docs.isNotEmpty) {
        phoneOrderedBill = BillModel.fromMap(snapshot.docs.first.data());
      } else {
        phoneOrderedBill = null;
      }
    } catch (e) {
      debugPrint('Error fetching bills: $e');
    }

    isBillsLoading = false;
    notifyListeners();
  }

  Future<void> fetchActivityRegions() async {
    print("asdasd");
    db.collection("REGIONS").get().then((snapshot) {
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
    });
  }

  String? _lastFetchedRegion;

  /// Fetch routes based on the selected region
  Future<void> fetchRoutesByRegion(String regionName) async {
    if (regionName.isEmpty) {
      print("No region selected, no routes to display");
      return;
    }
    if (_lastFetchedRegion == regionName && routeList.isNotEmpty) return;
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();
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
    try {
      // // Get total count (activityDocCount)
      // final totalQuery = db.collection("CUSTOMER_CARE_LOGS").count();
      // final totalSnapshot = await totalQuery.get();
      // activityDocCount = totalSnapshot.count!;

      // Get resolved count
      final resolvedQuery = db
          .collection("CUSTOMER_CARE_LOGS")
          .where("COMPLAINT_STATUS", isEqualTo: "COMPLETED")
          .where("CALL_TYPE", isEqualTo: "TICKET")
          .count();
      final resolvedSnapshot = await resolvedQuery.get();
      resolvedCount = resolvedSnapshot.count!;

      // Get pending count
      final pendingQuery = db
          .collection("CUSTOMER_CARE_LOGS")
          .where("COMPLAINT_STATUS", isEqualTo: "PENDING")
          .where("CALL_TYPE", isEqualTo: "TICKET")
          .count();
      final pendingSnapshot = await pendingQuery.get();
      pendingCount = pendingSnapshot.count!;
    } catch (e) {
      print("Unable to fetch ticket counts: $e");
    } finally {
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
    print("Activity fetch started for call type: $callType");

    activityPages.clear();
    activityList.clear();
    filterActivityList.clear();
    activityCurrentPageIndex = 0;

    isLoadingFetchActivity = true;
    notifyListeners();

    final baseCollection = db.collection("CUSTOMER_CARE_LOGS");

    try {
      // 🔹 Build main query
      dynamic query;

      if (callType == "ALL") {
        if (fromDate == null && toDate == null) {
          // ⚠️ Firestore can't do OR queries directly for pagination
          // Fetch both separately and merge
          final nonVacationQuery = await baseCollection
              .where("CALL_TYPE", isNotEqualTo: "MARK VACATION")
              .orderBy("CALL_TYPE") // required when using isNotEqualTo
              .orderBy("EFFECTIVE_DATE", descending: true)
              .limit(activityPageSize)
              .get();

          final onVacationQuery = await baseCollection
              .where("CALL_TYPE", isEqualTo: "MARK VACATION")
              .where("VACATION_STATUS", isEqualTo: "ON_VACATION")
              .orderBy("EFFECTIVE_DATE", descending: true)
              .limit(activityPageSize)
              .get();

          // Merge + sort by CREATED_AT descending + limit to page size
          final mergedDocs = [
            ...nonVacationQuery.docs,
            ...onVacationQuery.docs,
          ]..sort((a, b) {
              final aTime = _parseDateTime(a["EFFECTIVE_DATE"]);
              final bTime = _parseDateTime(b["EFFECTIVE_DATE"]);
              return bTime.compareTo(aTime); // descending
            });

          final pagedDocs = mergedDocs.take(activityPageSize).toList();

          if (pagedDocs.isNotEmpty) {
            activityPages = [pagedDocs];
            activityCurrentPageIndex = 0;
            activityLastDocument = pagedDocs.last;
            processFetchedActivities(pagedDocs);
            print("Fetched ${pagedDocs.length} documents");
          } else {
            activityList.clear();
            filterActivityList.clear();
            print("No documents found for CALL_TYPE: $callType");
          }
        } else {
          // If we have date filters, do a single simple query and filter in-memory to avoid Firestore multi-field inequality index issues
          var query = baseCollection.orderBy("EFFECTIVE_DATE", descending: true);
          if (fromDate != null) {
            query = query.where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
          }
          if (toDate != null) {
            DateTime endOfDay = DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
            query = query.where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
          }
          final result = await query.get();

          final filteredDocs = result.docs.where((doc) {
            final data = doc.data() as Map<String, dynamic>;
            if (data["CALL_TYPE"] == "MARK VACATION") {
              return data["VACATION_STATUS"] == "ON_VACATION";
            }
            return true;
          }).toList();

          final pagedDocs = filteredDocs.take(activityPageSize).toList();

          if (pagedDocs.isNotEmpty) {
            activityPages = [pagedDocs];
            activityCurrentPageIndex = 0;
            activityLastDocument = pagedDocs.last;
            processFetchedActivities(pagedDocs);
            print("Fetched ${pagedDocs.length} documents (filtered by date and in-memory call type check)");
          } else {
            activityList.clear();
            filterActivityList.clear();
            print("No documents found for CALL_TYPE: $callType in the given date range");
          }
        }
      } else {
        // 🔹 Single query for all other call types
        if (callType == "Pending" || callType == "") {
          query = baseCollection;
        } else if (callType == "MARK VACATION") {
          query = baseCollection
              .where("CALL_TYPE", isEqualTo: "MARK VACATION")
              .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
        } else {
          query = baseCollection
              .where("CALL_TYPE", isEqualTo: callType);
        }

        if (fromDate != null) {
          query = query.where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
        }
        if (toDate != null) {
          DateTime endOfDay = DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
          query = query.where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
        }

        query = query.orderBy("EFFECTIVE_DATE", descending: true).limit(activityPageSize);
        final value = await query.get();

        if (value.docs.isNotEmpty) {
          activityPages = [value.docs];
          activityCurrentPageIndex = 0;
          activityLastDocument = value.docs.last;

          processFetchedActivities(value.docs);
          print("Fetched ${value.docs.length} documents");
        } else {
          activityList.clear();
          filterActivityList.clear();
          print("No documents found for CALL_TYPE: $callType");
        }
      }
    } catch (e) {
      print("Unable to fetch the activities: $e");
    } finally {
      isLoadingFetchActivity = false;
      notifyListeners();
    }

    _fetchActivityCountInBackground(callType, baseCollection);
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
      String callType, CollectionReference baseCollection) async {
    try {
      dynamic collectionRef;

      if (callType == "ALL") {
        if (fromDate == null && toDate == null) {
          // Query 1: All non-MARK VACATION docs
          final nonVacationSnapshot = await baseCollection
              .where("CALL_TYPE", isNotEqualTo: "MARK VACATION")
              .count()
              .get();

          // Query 2: MARK VACATION docs that ARE on vacation
          final onVacationSnapshot = await baseCollection
              .where("CALL_TYPE", isEqualTo: "MARK VACATION")
              .where("VACATION_STATUS", isEqualTo: "ON_VACATION")
              .count()
              .get();

          // Combine both counts
          activityDocCount =
              (nonVacationSnapshot.count ?? 0) + (onVacationSnapshot.count ?? 0);
        } else {
          // Total we want = A - B + C
          // Query A: all docs in date range
          dynamic queryA = baseCollection;
          // Query B: all MARK VACATION in date range
          var queryB = baseCollection.where("CALL_TYPE", isEqualTo: "MARK VACATION");
          // Query C: all MARK VACATION ON_VACATION in date range
          var queryC = baseCollection.where("CALL_TYPE", isEqualTo: "MARK VACATION").where("VACATION_STATUS", isEqualTo: "ON_VACATION");

          if (fromDate != null) {
            queryA = queryA.where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
            queryB = queryB.where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
            queryC = queryC.where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
          }
          if (toDate != null) {
            DateTime endOfDay = DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
            queryA = queryA.where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
            queryB = queryB.where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
            queryC = queryC.where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
          }

          final snapA = await queryA.count().get();
          final snapB = await queryB.count().get();
          final snapC = await queryC.count().get();

          final countA = snapA.count ?? 0;
          final countB = snapB.count ?? 0;
          final countC = snapC.count ?? 0;

          activityDocCount = countA - countB + countC;
        }
      } else {
        if (callType == "Pending" || callType == "") {
          collectionRef = baseCollection;
        } else if (callType == "MARK VACATION") {
          collectionRef = baseCollection
              .where("CALL_TYPE", isEqualTo: "MARK VACATION")
              .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
        } else {
          collectionRef =
              baseCollection.where("CALL_TYPE", isEqualTo: callType);
        }

        if (fromDate != null) {
          collectionRef = collectionRef.where("EFFECTIVE_DATE", isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
        }
        if (toDate != null) {
          DateTime endOfDay = DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
          collectionRef = collectionRef.where("EFFECTIVE_DATE", isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
        }

        final snapshot = await collectionRef.count().get();
        activityDocCount = snapshot.count ?? 0;
      }

      notifyListeners();
    } catch (e) {
      print("Count error: $e");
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

    print("Applying initial pending filter for call type: $callType");
    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      var baseQuery;
      if (callType != "ALL") {
        if (callType == "Pending") {
          baseQuery = db.collection("CUSTOMER_CARE_LOGS");
        } else if (callType == "MARK VACATION") {
          baseQuery = db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: "MARK VACATION")
              .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
        } else {
          baseQuery = db
              .collection("CUSTOMER_CARE_LOGS")
              .where("CALL_TYPE", isEqualTo: callType);
        }
      } else {
        baseQuery = db.collection("CUSTOMER_CARE_LOGS");
      }

      if (activitySearchController.text.isNotEmpty) {
        baseQuery = baseQuery.where("SEARCHABLE_FIELD",
            arrayContainsAny: [activitySearchController.text.toLowerCase()]);
        isActivityFilterActive = true;
      }

      if (selectedProductName.value != null &&
          selectedProductName.value?.productName != "Product") {
        baseQuery = baseQuery.where("PRODUCTS_IDS",
            arrayContains: selectedProductName.value?.productId!);
        isActivityFilterActive = true;
      }

      if (selectedComplaintType.value != null &&
          selectedComplaintType.value?.name != "Complaint") {
        baseQuery = baseQuery.where("MAIN_ISSUE_ID",
            isEqualTo: selectedComplaintType.value?.id);
        isActivityFilterActive = true;
      }

      if (fromDate != null) {
        baseQuery = baseQuery.where("EFFECTIVE_DATE",
            isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
        isActivityFilterActive = true;
      }

      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        baseQuery = baseQuery.where("EFFECTIVE_DATE",
            isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
        isActivityFilterActive = true;
      }

      if (selectedActivityRegionn != null &&
          selectedActivityRegionn!.isNotEmpty &&
          selectedActivityRegionn != "Select Region") {
        baseQuery =
            baseQuery.where("REGION", isEqualTo: selectedActivityRegionn);
        isActivityFilterActive = true;
      }

      if (selectedChannelFilter != null && selectedChannelFilter != "Channel") {
        baseQuery = baseQuery.where("SELECTED_CHANNEL",
            isEqualTo: selectedChannelFilter);
        isActivityFilterActive = true;
      }

      if (selectedAgentFilter != null && selectedAgentFilter != "Agent") {
        baseQuery =
            baseQuery.where("ADDED_BY_NAME", isEqualTo: selectedAgentFilter);
        isActivityFilterActive = true;
      }

      if (selectedAddedByFilter != null && selectedAddedByFilter != "Added By") {
        baseQuery =
            baseQuery.where("ADDED_BY_NAME", isEqualTo: selectedAddedByFilter);
        isActivityFilterActive = true;
      }

      if (selectedActivityRoute.value != null &&
          selectedActivityRoute.value!.isNotEmpty &&
          selectedActivityRoute.value != "Select Route") {
        if (callType == "SHIFT_LOCATION") {
          baseQuery = baseQuery.where("SHIFTED_ROUTE",
              isEqualTo: selectedActivityRoute.value);
        } else {
          baseQuery = baseQuery.where("ROUTE_NUMBER",
              isEqualTo: selectedActivityRoute.value);
        }
        isActivityFilterActive = true;
      }
      if (callType == "TICKET" || callType == "SERVICE_REQUEST") {
        if (selectedActivityComplaint.value != null) {
          baseQuery = baseQuery.where("ISSUE",
              isEqualTo: selectedActivityComplaint.value);
          isActivityFilterActive = true;
        }
      }
      // if (callType == "NEW CUSTOMER") {
      //   print("Clicking status");
      //   if (SelectedNewStatus.value != null &&
      //       SelectedNewStatus.value!.isNotEmpty) {
      //     baseQuery = baseQuery.where("CUSTOMER_STATUS",
      //         isEqualTo: SelectedNewStatus.value);
      //     isActivityFilterActive = true;
      //   }
      // }
      // final countFuture = baseQuery.count().get();
      // Get total document count

      // Execute final query with ordering and pagination
      final dataFuture = baseQuery
          .orderBy("EFFECTIVE_DATE", descending: true)
          // .limit(activityPageSize)
          .get();

      final querySnapshot = await dataFuture;
      List<QueryDocumentSnapshot<Map<String, dynamic>>> results =
          querySnapshot.docs;
      // ✅ APPLY MULTI-FIELD STATUS FILTER HERE
      if (selectedStatusFilter != null && selectedStatusFilter != "Status") {
        final status = selectedStatusFilter?.toUpperCase();
        if (callType == 'ALL' || callType == 'All') {
          results = results.where((doc) {
            final data = doc.data() as Map<String, dynamic>;

            final callType = data["CALL_TYPE"]?.toString().toUpperCase();

            switch (callType) {
              case "PHONEORDER":
                return data["PHONE_ORDER_STATUS"]?.toString().toUpperCase() ==
                    status;

              case "TICKET":
              case "OTHERCALL":
                return data["CALL_TYPE_STATUS"]?.toString().toUpperCase() ==
                    status;

              case "SHIFT_LOCATION":
                return data["SHIFTED_STATUS"]?.toString().toUpperCase() ==
                    status;

              case "NEW CUSTOMER":
              case "SERVICE_REQUEST":
              case "NEW_CONNECTION":
                return data["CUSTOMER_STATUS"]?.toString().toUpperCase() ==
                    status;

              case "PRODUCT RETURN":
                return data["RETURN_STATUS"]?.toString().toUpperCase() ==
                    status;

              default:
                return false;
            }
          }).toList();
        } else {
          results = results.where((doc) {
            final data = doc.data() as Map<String, dynamic>;

            switch (callType) {
              case "PHONEORDER":
                return data["PHONE_ORDER_STATUS"]?.toString().toUpperCase() ==
                    status;

              case "TICKET":
              case "OTHERCALL":
                return data["CALL_TYPE_STATUS"]?.toString().toUpperCase() ==
                    status;

              case "SHIFT_LOCATION":
                return data["SHIFTED_STATUS"]?.toString().toUpperCase() ==
                    status;

              case "NEW CUSTOMER":
              case "SERVICE_REQUEST":
              case "NEW_CONNECTION":
                return data["CUSTOMER_STATUS"]?.toString().toUpperCase() ==
                    status;

              case "PRODUCT RETURN":
                return data["RETURN_STATUS"]?.toString().toUpperCase() ==
                    status;

              default:
                return false;
            }
          }).toList();
        }

        isActivityFilterActive = true;
      }

      // ✅ APPLY ACKNOWLEDGMENT STATUS FILTER
      if (selectedAcknowledgmentFilter != null &&
          selectedAcknowledgmentFilter != 'Acknowledgement') {
        results = results.where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final ackStatus =
              data['ACKNOWLEDGMENT_STATUS']?.toString().toUpperCase() ??
                  'PENDING';
          return ackStatus == selectedAcknowledgmentFilter!.toUpperCase();
        }).toList();
        isActivityFilterActive = true;
      }

      allFilteredActivityList.clear();
      activityDocCount = results.length ?? 0;
      allFilteredActivityList = results;
      // 🔹 Apply final page size after filtering
      results = results.take(activityPageSize).toList();
      // Process results
      if (results.isNotEmpty) {
        activityList.clear();
        filterActivityList.clear();
        // ✅ Reset pages only for initial load
        activityPages.clear();
        // ✅ Ensure index 0 exists
        while (activityPages.length <= 0) {
          activityPages.add([]);
        }
        // ✅ Store first page
        activityPages[0] = results;
        activityCurrentPageIndex = 0;
        // ✅ Safe last document
        activityLastDocument = results.isNotEmpty ? results.last : null;
        processFetchedActivities(results);
      } else {
        activityList.clear();
        filterActivityList.clear();
      }
      isLoadingFetchActivity = false;
      notifyListeners();
      // 🔥 Now await count in background
      // final countSnapshot = await countFuture;
      print("Total documents found: $activityDocCount");
      notifyListeners(); // update UI later
    } catch (e) {
      print("Error fetching activities: $e");
      isLoadingFetchActivity = false;
      notifyListeners();
    }
  }

  void resetActivityFilters() {
    print("======= RESETTING FILTERS =======");
    selectedProductName.value = null;
    selectedProductName.value?.productName = "Product";
    selectedProductName = ValueNotifier<ProductSelection?>(null);
    selectedComplaintType.value = null;
    _selectedStatusFilter = null;
    // Reset date filters
    fromDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    toDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    selectedWeek = "Select Week";
    selectedActivityMonth = "Select Month";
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
  void resetAndFetchActivities(String type) {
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
    else if (type == "Existing Customer") {
      type = "EXISTING CUSTOMER";
    }

    resetActivityFilters();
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
    try {
      if (allFilteredActivityList.isNotEmpty) {
        List<QueryDocumentSnapshot> result = List.from(allFilteredActivityList);

        int skip = pageIndex * activityPageSize;

        result = result.skip(skip).take(activityPageSize).toList();

        // ✅ Ensure page exists
        while (activityPages.length <= pageIndex) {
          activityPages.add([]);
        }

        activityPages[pageIndex] = result;
        activityCurrentPageIndex = pageIndex;
      } else {
        // Fallback to Firebase pagination for unfiltered initial load
        await fetchSpecificActivityPages(pageIndex, callType);
      }
    } catch (e) {
      print("Error fetching page $pageIndex: $e");
      throw e;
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
            arrayContainsAny: [activitySearchController.text]);
      }

      // Apply date filters
      if (fromDate != null) {
        query = query.where("EFFECTIVE_DATE",
            isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
      }
      if (toDate != null) {
        DateTime endOfDay =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        query = query.where("EFFECTIVE_DATE",
            isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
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
      return;
    }

    isLoadingFetchActivity = true;
    notifyListeners();

    try {
      // Use startAfterDocument to ensure we get the next set of documents
      dynamic query = db
          .collection("CUSTOMER_CARE_LOGS")
          .where("CALL_TYPE", isEqualTo: callType)
          .orderBy("EFFECTIVE_DATE", descending: true)
          .startAfterDocument(activityLastDocument!)
          .limit(activityPageSize);

      final value1 = await query.get();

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
        if (map["SHIFTING_DATE"] != null) {
          if (map["SHIFTING_DATE"] is Timestamp) {
            shiftedDate = DateFormat('dd-MM-yyyy')
                .format((map["SHIFTING_DATE"] as Timestamp).toDate());
          } else if (map["SHIFTING_DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["SHIFTING_DATE"]);
              shiftedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              shiftedDate = map["SHIFTING_DATE"]; // Fallback if parsing fails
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
        if (map["EFFECTIVE_DATE"] != null && map["EFFECTIVE_DATE"] is Timestamp) {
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

        dynamic imageData = map["image"];
        String? imageUrl;
        Uint8List? imageBytes;

        if (imageData != null) {
          try {
            if (imageData is Blob) {
              imageBytes =
                  (imageData as Blob).bytes; // Convert Blob to Uint8List
            } else if (imageData is String) {
              imageUrl = imageData; // It's already a URL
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
        if (map["PHONE_ORDER_SCHEDULED_DATE"] != null &&
            map["PHONE_ORDER_SCHEDULED_DATE"] != null) {
          if (map["PHONE_ORDER_SCHEDULED_DATE"] is Timestamp) {
            phoneRescheduledDate = DateFormat('dd-MM-yyyy').format(
                (map["PHONE_ORDER_SCHEDULED_DATE"] as Timestamp).toDate());
          } else if (map["PHONE_ORDER_SCHEDULED_DATE"] is String) {
            try {
              DateTime parsedDate =
                  DateTime.parse(map["PHONE_ORDER_SCHEDULED_DATE"]);
              phoneRescheduledDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              phoneRescheduledDate = map["PHONE_ORDER_SCHEDULED_DATE"];
            }
          }
        }
        String rescheduledDate = "-";
        if (map["RESCHEDULED_DATE"] != null &&
            map["RESCHEDULED_DATE"] != null) {
          if (map["RESCHEDULED_DATE"] is Timestamp) {
            rescheduledDate = DateFormat('dd-MM-yyyy').format(
                (map["RESCHEDULED_DATE"] as Timestamp).toDate());
          } else if (map["RESCHEDULED_DATE"] is String) {
            try {
              DateTime parsedDate =
                  DateTime.parse(map["RESCHEDULED_DATE"]);
              rescheduledDate = DateFormat('dd-MM-yyyy').format(parsedDate);
            } catch (e) {
              rescheduledDate = map["RESCHEDULED_DATE"];
            }
          }
        }

        String cancelledOrderStatus =
            map["CANCELLED_ORDER_STATUS"]?.toString() ?? "-";

        // Handle image
        Uint8List? transactionBytes;
        if (map["TRANSACTION_IMAGE"] != null) {
          try {
            if (map["TRANSACTION_IMAGE"] is Blob) {
              transactionBytes = (map["TRANSACTION_IMAGE"] as Blob).bytes;
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }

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

        Uint8List? transactionImage;
        if (map["TRANSACTION_IMAGE"] != null) {
          try {
            if (map["TRANSACTION_IMAGE"] is Blob) {
              transactionImage = (map["TRANSACTION_IMAGE"] as Blob).bytes;
            }
          } catch (e) {
            print("Error handling image data: $e");
          }
        }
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
        dynamic rawAcknowledgedAt = map["ACKNOWLEDGED_AT"];
        if (rawAcknowledgedAt != null) {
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

        String deliveryTime = "-";
        if (map["COMPLETED_BY_DATE"] != null) {
          if (map["COMPLETED_BY_DATE"] is Timestamp) {
            try {
              DateTime completedDateTime =
                  (map["COMPLETED_BY_DATE"] as Timestamp).toDate();
              deliveryTime = DateFormat('hh:mm a').format(completedDateTime);
            } catch (e) {
              deliveryTime = map["DELIVERY_TIME"]?.toString() ?? "-";
            }
          } else if (map["COMPLETED_BY_DATE"] is String) {
            try {
              DateTime parsedDate = DateTime.parse(map["COMPLETED_BY_DATE"]);
              deliveryTime = DateFormat('hh:mm a').format(parsedDate);
            } catch (e) {
              deliveryTime = map["DELIVERY_TIME"]?.toString() ?? "-";
            }
          }
        } else {
          deliveryTime = map["DELIVERY_TIME"]?.toString() ?? "-";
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
          map["FORWARDED_BY_ID"]?.toString() ?? "-",
          map["ADDED_BY_NAME"]?.toString() ?? "-",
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
          map["CUSTOMER_CARE_COMPLETION_REMARK"]?.toString() ?? "-",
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
        activityObj.assignedExecutiveStaffName = map["ASSIGNED_EXECUTIVE_STAFF_NAME"] is List
            ? List<String>.from(map["ASSIGNED_EXECUTIVE_STAFF_NAME"])
            : (map["ASSIGNED_EXECUTIVE_STAFF_NAME"] != null ? [map["ASSIGNED_EXECUTIVE_STAFF_NAME"].toString()] : []);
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
      return b.sl.compareTo(a.sl); // Secondary sort by serial number descending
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

        // Handle Five Gallon Bottle - Deposit
        Map<String, dynamic>? filledFiveGallonDeposit;
        if (activity.fiveGallonBottle != null &&
            activity.fiveGallonBottle!.isNotEmpty) {
          if (activity.fiveGallonBottle!.containsKey('DEPOSIT') &&
              (double.tryParse(
                          activity.fiveGallonBottle!['DEPOSIT']?.toString() ??
                              '0') ??
                      0) >
                  0) {
            double depositCount = (double.tryParse(
                    activity.fiveGallonBottle!['DEPOSIT']?.toString() ?? '0') ??
                0);
            double depositPrice = (double.tryParse(
                    activity.fiveGallonBottle!['DEPOSIT_PRICE']?.toString() ??
                        '0') ??
                0);
            double facilityPrice = (double.tryParse(
                    activity.fiveGallonBottle!['FACILITY_PRICE']?.toString() ??
                        '0') ??
                0);
            double totalPrice =
                (depositPrice * depositCount) + (facilityPrice * depositCount);

            filledFiveGallonDeposit = {
              'product': 'Five Gallon (Deposit)',
              'quantity': depositCount.toStringAsFixed(0),
              'saleType': 'Deposit',
              'amount': totalPrice.toStringAsFixed(2),
            };
            productsList.add(filledFiveGallonDeposit);
          }

          // Handle Five Gallon Bottle - Facility
          if (activity.fiveGallonBottle!.containsKey('FACILITY') &&
              (double.tryParse(
                          activity.fiveGallonBottle!['FACILITY']?.toString() ??
                              '0') ??
                      0) >
                  0) {
            double facilityCount = (double.tryParse(
                    activity.fiveGallonBottle!['FACILITY']?.toString() ??
                        '0') ??
                0);
            double facilityPrice = (double.tryParse(
                    activity.fiveGallonBottle!['FACILITY_PRICE']?.toString() ??
                        '0') ??
                0);
            double totalPrice = facilityPrice * facilityCount;

            productsList.add({
              'product': 'Five Gallon (Facility)',
              'quantity': facilityCount.toStringAsFixed(0),
              'saleType': 'Facility',
              'amount': totalPrice.toStringAsFixed(2),
            });
          }
        } else {
          // Fallback: Use filledFiveGallonCount if fiveGallonBottle map doesn't exist
          if (activity.filledFiveGallonCount != "" &&
              activity.filledFiveGallonCount != '0') {
            double count = double.tryParse(activity.filledFiveGallonCount) ?? 0;
            double price = double.tryParse(activity.customerPrice) ?? 0;
            double calculatedPrice = price * count;

            if (calculatedPrice > 0) {
              productsList.add({
                'product': 'Five Gallon (Deposit)',
                'quantity': count.toStringAsFixed(0),
                'saleType': 'Deposit',
                'amount': calculatedPrice.toStringAsFixed(2),
              });
            } else {
              productsList.add({
                'product': 'Five Gallon (Facility)',
                'quantity': count.toStringAsFixed(0),
                'saleType': 'Facility',
                'amount': '0',
              });
            }
          }
        }

        // Add all OTHER products from activity.productModel (excluding Five Gallon bottles)
        for (var product in activity.productModel) {
          bool isFiveGallon =
              product.productName.toUpperCase().contains('FIVE GALLON') ||
                  product.productCategory.toUpperCase().contains('FIVE GALLON');

          if (product.quantity > 0 && !isFiveGallon) {
            String amount = product.productPlan == 'Facility'
                ? '0'
                : (product.quantity * product.productPrice).toStringAsFixed(2);

            productsList.add({
              'product': product.productName,
              'quantity': product.quantity.toStringAsFixed(0),
              'saleType': product.productPlan ?? 'Facility',
              'amount': amount,
            });
          }
        }

        // Add all coupons from activity.couponData
        if (activity.couponData != null && activity.couponData.isNotEmpty) {
          for (var coupon in activity.couponData) {
            productsList.add({
              'product': coupon.name,
              'quantity': coupon.quantity.toString(),
              'saleType': 'Deposit',
              'amount': (coupon.quantity * coupon.price).toStringAsFixed(2),
            });
          }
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
              value = productItem['quantity'] ?? "";
            } else if (modelField == "saleType") {
              value = productItem['saleType'] ?? "";
            } else if (modelField == "amount") {
              value = productItem['amount'] ?? "";
            } else {
              value = _getValueByFieldNameForCunsumption(activity, modelField);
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

      default:
        return "";
    }
  }

  ///old fetch function
  // void fetchActivities(String callType)async{
  //   print("Activity fetch started for call type: $callType");
  //   try{
  //
  //     QuerySnapshot snapshot =await db.collection("CUSTOMER_CARE_LOGS")
  //         .where("CALL_TYPE",isEqualTo: callType)
  //         .get();
  //     print("Total documents found: ${snapshot.docs.length}");
  //     if(snapshot.docs.isNotEmpty){
  //       activityList.clear();
  //       for(var element in snapshot.docs){
  //         Map<String,dynamic>map= element.data() as Map<String, dynamic>;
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
  //
  //         activityList.add(ActivityModel(
  //           element.id,
  //           map["CALL_TYPE"]??"-",
  //           map["COMPLAINT_BRIEF"]??"-",
  //           // map["CREATED_AT"]??"-",
  //           // map["CREATED_AT"] != null ? (map["CREATED_AT"] as Timestamp).toDate() : DateTime.now(),
  //           createdAt,
  //           map["CUSTOMER_ID"]??"-",
  //           map["CUSTOMER_MESSAGE"]??"-",
  //           map["CUSTOMER_NAME"]??"-",
  //           map["CUSTOMER_PHONE_NUMBER"]??"-",
  //           map["CUSTOMER_REGION"]??"-",
  //           map["CUSTOMER_ROUTE"]??"-",
  //           formattedDate,
  //           map["FORWARDED_BY_ID"]??"-",
  //           map["FORWARDED_BY_NAME"]??"-",
  //           map["ISSUE"]??"-",
  //           map["ROLE"]??"-",
  //           formattedTime,
  //           map["CUSTOMER_BUILDING_NAME"]??"-",
  //           map["CUSTOMER_CATEGORY"]??"-",
  //           map["CUSTOMER_DELIVERY_DAY"]??"-",
  //           map["CUSTOMER_FLOOR_NO"]??"-",
  //           map["CUSTOMER_ROOM_NO"]??"-",
  //           // map["image"]??"-"
  //         ));
  //         print("act=={$map}");
  //         notifyListeners();
  //       }
  //       print("Activity list length after fetching: ${activityList.length}");
  //       notifyListeners();
  //     }
  //     else {
  //       print("No documents found for CALL_TYPE: $callType");
  //     }
  //   }
  //   catch(e){
  //     print("Unable to fetch the activites $e");
  //   }
  // }

  ///for update mark vacation
  bool vacationBool = false;

  void loadingVacation(bool value) {
    vacationBool = value;
    notifyListeners();
  }

  Future<void> updateVacationDetails(
      String key,
      String customerMessage,
      String fromDate,
      String toDate,
      String nextDeliveryDate,
      String calltype,
      BuildContext context) async {
    loadingVacation(true);
    final prefs = await SharedPreferences.getInstance();
    String forwardedById = prefs.getString('id') ?? 'Unknown';
    String forwardedByName = prefs.getString('user_name') ?? 'Unknown';

    try {
      // Check if document exists in Firestore
      DocumentSnapshot docSnapshot =
          await db.collection("MARK VACATION").doc(key).get();

      if (!docSnapshot.exists) {
        print("Document with key $key does not exist! Cannot update.");
        return; // Stop execution if the document does not exist
      } else {
        print("âœ… Existing Document Data: ${docSnapshot.data()}");
      }
      String formattedTime = DateFormat('h:mm a').format(DateTime.now());
      // Construct updated data
      Map<String, dynamic> updatedData = {
        "CUSTOMER_MESSAGE": customerMessage,
        "VACATION_FROM": fromDate,
        "VACATION_TO": toDate,
        'VACATION_NEXT_DELIVERY_DATE': nextDeliveryDate,
        "EDITED_BY_NAME": forwardedByName,
        "EDITED_BY_ID": forwardedById,
        "EDITED_TIME": formattedTime,
      };

      //  Ensure the same ID is updated
      db.collection("MARK VACATION").doc(key).update(updatedData);

      // Also update the other collections
      db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(key).update(updatedData);
      db.collection("CUSTOMER_CARE_LOGS").doc(key).update(updatedData);

      // Fetch updated data for verification
      // DocumentSnapshot updatedDoc = await db.collection("MARK VACATION").doc(key).get();
      showGreenSnackbar(context, "Edited Successfully");
      fetchInitalActivities(calltype);
      // print("Updated Firestore Data: ${updatedDoc.data()}");
      loadingVacation(false);
      print("Vacation details updated successfully!");
    } catch (e) {
      print("Error updating vacation details: $e");
    }
  }

  int? _selectedValue;

  int? get selectedValue => _selectedValue;

  void updateSelectedValue(int value) {
    _selectedValue = value;
    notifyListeners();
  }

  void setInitialAssignedRoles(String assignedTo) {
    if (hasInitialized) return; // Skip if already initialized

    if (assignedTo.isEmpty) return;

    // Split the assigned roles string by comma and trim whitespace
    final List<String> assignedRoles =
        assignedTo.split(',').map((role) => role.trim()).toList();

    // Update each role's selection status
    for (int i = 0; i < jobRollsList.length; i++) {
      jobRollsList[i].isJobRollSelected =
          assignedRoles.contains(jobRollsList[i].jobRollName);
    }
    notifyListeners();
  }

  bool hasInitialized = false;

  bool checkAndSetInitialized() {
    if (!hasInitialized) {
      hasInitialized = true;
      return true;
    }
    return false;
  }

// Update ticket
//   Future<Map<String, dynamic>> updateTicket({
//     required BuildContext context,
//     required String id,
//     required String customerMessage,
//     required String issue,
//     required String briefComplaint,
//     // required String assignedTo,
//     Uint8List? imageBytes,
//     required String callType,
//     required String mainIssue,
//     required String subIssue,
//     required String subDrtailIssue,
//
//   }) async {
//     PendingTasksProvider pendingTasksProvider=Provider.of<PendingTasksProvider>(context,listen: false);
//
//     final prefs = await SharedPreferences.getInstance();
//     String forwardedById = prefs.getString('id') ?? 'Unknown';
//     String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
//     final db = FirebaseFirestore.instance;
// print(_mainComplaint);
// print(_subComplaint);
// print(_subDetailComplaint);
// print(_subDetailComplaint);
//     try {
//       String formattedTime = DateFormat('h:mm a').format(DateTime.now());
//       Map<String, dynamic> updatedData = {
//         'CUSTOMER_MESSAGE': messageController.text,
//         'COMPLAINT_BRIEF': briefForTicketsController.text,
//         'MAIN_ISSUE': _mainComplaint,
//         'SUB_ISSUE': _subComplaint,
//         'SUB_DETAILS_ISSUE': _subDetailComplaint,
//         'COMPLAINT_BRIEF': briefComplaint,
//         // 'ASSIGNED_TO': assignedTo,
//         'EDITED_BY_NAME': forwardedByName,
//         'EDITED_BY_ID': forwardedById,
//         'EDITED_TIME': formattedTime,
//       // 'image': Blob(compressedImage!)
//       };
//
//       if (compressedImage != null) {
//         updatedData['image'] = Blob(compressedImage!); // Use imageBytes
//       }
// print(id);
// print("iddddddddddddddd");
//
//       // Update Firestore documents
//        db.collection('CUSTOMER_CARE_PENDING_TASKS').doc(id).update(
//           updatedData);
//        db.collection('CUSTOMER_CARE_LOGS').doc(id).update(updatedData);
//       pendingTasksProvider.fetchInitalPendingTasks(callType,context);
//
//       print("âœ… Ticket updated successfully");
//       return {
//         'message': 'Ticket updated successfully',
//         'success': true,
//       };
//     } catch (e) {
//       print("âŒ Failed to update ticket: $e");
//       return {
//         'message': 'Failed to update ticket: $e',
//         'success': false,
//       };
//     }
//   }

  bool editTicketLoading = false;

  void setEditTicketLoading(bool value) {
    editTicketLoading = value;
    notifyListeners();
  }

  Future<Map<String, dynamic>> updateTicket({
    required BuildContext context,
    required String id,
    required String customerMessage,
    required String issue,
    required String briefComplaint,
    Uint8List? imageBytes,
    required String callType,
    required String mainIssue,
    required String subIssue,
    required String subDetailIssue,
  }) async {
    setEditTicketLoading(true);
    PendingTasksProvider pendingTasksProvider =
        Provider.of<PendingTasksProvider>(context, listen: false);

    final prefs = await SharedPreferences.getInstance();
    String forwardedById = prefs.getString('id') ?? 'Unknown';
    String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
    final db = FirebaseFirestore.instance;
    String designationID = prefs.getString('Designation_id') ?? 'Unknown';

    try {
      String formattedTime = DateFormat('h:mm a').format(DateTime.now());

      final selectedJobRoll = jobRollsList.firstWhere(
        (role) => role.isJobRollSelected,
        orElse: () => JobRolls(
            isJobRollSelected: false, jobRollID: '', jobRollName: 'No Role'),
      );

      print(
          "ssssssssssssselectedJobRoll.jobRollName ${selectedJobRoll.jobRollName} ");
      print("designationID $designationID");
      print("selectedJobRoll.jobRollID ${selectedJobRoll.jobRollID}");
      print("id= $id");

      DocumentSnapshot oldDoc = await db.collection("TICKETS").doc(id).get();
      Map<String, dynamic>? oldDocData = oldDoc.data() as Map<String, dynamic>?;

      Map<String, dynamic> updatedData = {
        'ORDER_NUMBER':
            (oldDocData?['ORDER_NUMBER'] ?? generateShortOrderNumber('TK')),
        "ASSIGNED_TO": selectedJobRoll.jobRollName,
        'ASSIGNED_EXECUTIVE_STAFF_ID': selectedAgents.isNotEmpty
            ? selectedAgents.map((a) => a.agentID).toList()
            : selectedExecutive.map((a) => a.agentID).toList(),
        'ASSIGNED_STAFF_ID': selectedAgents.isNotEmpty
            ? selectedAgents.map((a) => a.agentID).toList()
            : selectedExecutive.map((a) => a.agentID).toList(),
        'ASSIGNED_STAFF_NAME': selectedAgents.isNotEmpty
            ? selectedAgents.map((a) => a.agentName).toList()
            : selectedExecutive.map((a) => a.agentName).toList(),
        'CUSTOMER_MESSAGE': customerMessage,
        'COMPLAINT_BRIEF': briefComplaint,
        'MAIN_ISSUE': mainIssue,
        'MAIN_ISSUE_ID': _mainComplaintID,
        'SUB_ISSUE': subIssue,
        'SUB_DETAILS_ISSUE': subDetailIssue,
        'EDITED_BY_NAME': forwardedByName,
        'EDITED_BY_ID': forwardedById,
        'EDITED_TIME': formattedTime,
      };

      if (imageBytes != null) {
        updatedData['image'] = Blob(imageBytes);
      }

      // Update both collections with updatedData
      await db
          .collection('CUSTOMER_CARE_PENDING_TASKS')
          .doc(id)
          .update(updatedData);
      // await db.collection('CUSTOMER_CARE_LOGS').doc(id).update(updatedData);
      await db.collection('TICKETS').doc(id).update(updatedData);

      // Fetch selected job role

      try {
        db
            .collection("CUSTOMER_LOGS")
            .doc(id)
            .set(updatedData, SetOptions(merge: true));
      } catch (e) {
        print("Error writing to CUSTOMER_LOGS: $e");
      }

      // Transfer data based on designationID condition
      if (designationID != selectedJobRoll.jobRollID) {
        // Fetch data from CUSTOMER_CARE_PENDING_TASKS
        final pendingDoc =
            await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id).get();

        final pendingData = pendingDoc.data() ?? {};

        // Transfer full pendingData to CUSTOMER_CARE_LOGS
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(id)
            .set(pendingData, SetOptions(merge: true));

        // Optionally, delete the document from CUSTOMER_CARE_PENDING_TASKS
        await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(id).delete();
      }

      // Fetch updated pending tasks
      await pendingTasksProvider.fetchInitalPendingTasks(callType, context);

      setEditTicketLoading(false);

      // finish(context);
      return {
        'message': 'Ticket updated successfully',
        'success': true,
      };
    } catch (e) {
      return {
        'message': 'Failed to update ticket: $e',
        'success': false,
      };
    }
  }

  List<String> selectedRoles = [];

  String getSelectedAssignedRoles() {
    return jobRollsList
        .where((role) => role.isJobRollSelected)
        .map((role) => role.jobRollName)
        .join(", ");
  }

  ///---------------------------------------------------------------------------------------------------------------------------------------------------------
  ///shib commented
  // Future<List<ServiceAgreementModel>> fetchServiceAgreementsByType(String type,
  //     {String? customerId}) async {
  //   try {
  //     // Build the query with conditional filtering
  //     firestore.Query query = db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("AGREEMENT_TYPE", isEqualTo: type);
  //
  //     if (customerId?.isNotEmpty ?? false) {
  //       query = query.where("CUSTOMER_ID", isEqualTo: customerId);
  //       print("return2");
  //     }
  //
  //     QuerySnapshot querySnapshot = await query.get();
  //
  //     // Map Firestore data to model objects
  //     List<ServiceAgreementModel> serviceAgreements =
  //         querySnapshot.docs.map((doc) {
  //       // print("return3");
  //       final data = doc.data() as Map<String, dynamic>? ?? {};
  //
  //       // Extract FIVE_GALLON_BOTTLE data with null safety
  //       Map<String, dynamic> fiveGallonBottleData = {};
  //       if (data["FIVE_GALLON_BOTTLE"] is Map) {
  //         final bottleData =
  //             data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>? ?? {};
  //         // Only include fields that exist in the data
  //         if (bottleData.containsKey("DEPOSIT")) {
  //           fiveGallonBottleData["DEPOSIT"] = bottleData["DEPOSIT"];
  //         }
  //         if (bottleData.containsKey("FACILITY")) {
  //           fiveGallonBottleData["FACILITY"] = bottleData["FACILITY"];
  //         }
  //         if (bottleData.containsKey("TOTAL_PRICE")) {
  //           fiveGallonBottleData["TOTAL_PRICE"] = bottleData["TOTAL_PRICE"];
  //         }
  //         if (bottleData.containsKey("TOTAL_COUNT")) {
  //           fiveGallonBottleData["TOTAL_COUNT"] = bottleData["TOTAL_COUNT"];
  //         }
  //       }
  //
  //       return ServiceAgreementModel(
  //         roomNumber: data['ROOM_NUMBER'] as String? ?? "",
  //         floorNumber: data['FLOOR'] as String? ?? "",
  //         agreementId: data["AGREEMENT_ID"] as String? ?? "",
  //         agreementType: data["AGREEMENT_TYPE"] as String? ?? "",
  //         customerId: data["CUSTOMER_ID"] as String? ?? "",
  //         customerName: data["CUSTOMER_NAME"] as String? ?? "",
  //         customerPhone: data["CUSTOMER_PHONE"] as String? ?? "",
  //         customerType: data["CUSTOMER_TYPE"] as String? ?? "",
  //         route: data["ROUTE_NUMBER"] as String? ?? "",
  //         region: data["REGION"] as String? ?? "",
  //         buildingName: data["BUILDING_NAME"] as String? ?? "",
  //         buildingNumber: data["BUILDING_NUMBER"] as String? ?? "",
  //         addedById: data["ADDED_BY_ID"] as String? ?? "",
  //         addedByName: data["ADDED_BY_NAME"] as String? ?? "",
  //         totalPrice: (data["TOTAL_PRICE"] is num)
  //             ? (data["TOTAL_PRICE"] as num).toDouble()
  //             : double.tryParse(data["TOTAL_PRICE"]?.toString() ?? '') ?? 0.0,
  //         addedByDateMillis: (data["ADDED_BY_DATE_MILLIS"] is int)
  //             ? data["ADDED_BY_DATE_MILLIS"] as int
  //             : int.tryParse(data["ADDED_BY_DATE_MILLIS"]?.toString() ?? '') ??
  //                 0,
  //         products: (data["PRODUCTS"] as Map<String, dynamic>?) ?? {},
  //         fiveGallonBottle: fiveGallonBottleData,
  //         dsrBottle: data["DSR_BOTTLES"] ?? 0,
  //         requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,
  //         serialNumber: 1,
  //         remark: data["CANCELLED_REMARKS"] as String? ?? "",
  //         addedByPhone: data['ADDED_BY_PHONE'] as String? ?? "",
  //         serviceDay: data['DELIVERY_DAY'] as String? ?? "",
  //       );
  //     }).toList();
  //
  //     // Sort by date, newest first
  //     serviceAgreements
  //         .sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
  //     // print("return4");
  //     return serviceAgreements;
  //   } catch (e) {
  //     debugPrint("Error fetching $type agreements: $e");
  //     rethrow; // Allows error to propagate further for better debugging
  //   }
  // }
  //
  // Future<List<ServiceAgreementModel>> fetchExtraAgreements(
  //     {String? customerId}) {
  //   return fetchServiceAgreementsByType("EXTRA", customerId: customerId);
  // }
  //
  // Future<List<ServiceAgreementModel>> fetchReturnAgreements(
  //     {String? customerId}) {
  //   return fetchServiceAgreementsByType("RETURN", customerId: customerId);
  // }
  //
  // Future<List<ServiceAgreementModel>> fetchLostAgreements(
  //     {String? customerId}) {
  //   return fetchServiceAgreementsByType("LOST", customerId: customerId);
  // }
  //
  // Future<Map<String, List<ServiceAgreementModel>>>
  //     fetchAllAgreementsForCustomer(String customerId) async {
  //   if (customerId.isEmpty) {
  //     return {"EXTRA": [], "RETURN": [], "LOST": [], "CANCEL": []};
  //   }
  //
  //   Map<String, List<ServiceAgreementModel>> result = {};
  //
  //   result["EXTRA"] = await fetchExtraAgreements(customerId: customerId);
  //   result["RETURN"] = await fetchReturnAgreements(customerId: customerId);
  //   result["LOST"] = await fetchLostAgreements(customerId: customerId);
  //
  //   firestore.Query query = db
  //       .collection("SERVICE_AGREEMENTS")
  //       .where("AGREEMENT_TYPE", isEqualTo: "CANCEL")
  //       .where("CUSTOMER_ID", isEqualTo: customerId);
  //
  //   QuerySnapshot querySnapshot = await query.get();
  //   List<ServiceAgreementModel> cancelAgreements = [];
  //
  //   for (var doc in querySnapshot.docs) {
  //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //
  //     // Extract FIVE_GALLON_BOTTLE data with null safety
  //     Map<String, dynamic> fiveGallonBottleData = {};
  //     if (data["FIVE_GALLON_BOTTLE"] is Map) {
  //       final bottleData =
  //           data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>? ?? {};
  //       // Only include fields that exist in the data
  //       if (bottleData.containsKey("DEPOSIT")) {
  //         fiveGallonBottleData["DEPOSIT"] = bottleData["DEPOSIT"];
  //       }
  //       if (bottleData.containsKey("FACILITY")) {
  //         fiveGallonBottleData["FACILITY"] = bottleData["FACILITY"];
  //       }
  //       if (bottleData.containsKey("TOTAL_PRICE")) {
  //         fiveGallonBottleData["TOTAL_PRICE"] = bottleData["TOTAL_PRICE"];
  //       }
  //       if (bottleData.containsKey("TOTAL_COUNT")) {
  //         fiveGallonBottleData["TOTAL_COUNT"] = bottleData["TOTAL_COUNT"];
  //       }
  //     }
  //
  //     cancelAgreements.add(ServiceAgreementModel(
  //       roomNumber: data['ROOM_NUMBER'] as String? ?? "",
  //       floorNumber: data['FLOOR'] as String? ?? "",
  //       agreementId: data["AGREEMENT_ID"] ?? "",
  //       agreementType: data["AGREEMENT_TYPE"] ?? "",
  //       customerId: data["CUSTOMER_ID"] ?? "",
  //       customerName: data["CUSTOMER_NAME"] ?? "",
  //       customerPhone: data["CUSTOMER_PHONE"] ?? "",
  //       customerType: data["CUSTOMER_TYPE"] ?? "",
  //       route: data["ROUTE_NUMBER"] ?? "",
  //       region: data["REGION"] ?? "",
  //       buildingName: data["BUILDING_NAME"] ?? "",
  //       buildingNumber: data["BUILDING_NUMBER"] ?? "",
  //       addedById: data["ADDED_BY_ID"] ?? "",
  //       addedByName: data["ADDED_BY_NAME"] ?? "",
  //       totalPrice: (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //       addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] ?? 0,
  //       products: data["PRODUCTS"] as Map<String, dynamic>?,
  //       fiveGallonBottle: fiveGallonBottleData,
  //       dsrBottle: data["DSR_BOTTLES"] ?? 0,
  //       requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,
  //       serialNumber: 1,
  //       remark: data["CANCELLED_REMARKS"] as String? ?? "",
  //       addedByPhone: data['ADDED_BY_PHONE'] as String? ?? "",
  //       serviceDay: data['DELIVERY_DAY'] as String? ?? "",
  //     ));
  //   }
  //
  //   cancelAgreements
  //       .sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
  //   result["CANCEL"] = cancelAgreements;
  //
  //   return result;
  // }
  ///*///////////////////////////

  // Future<List<ServiceAgreementModel>> fetchExtraAgreements({String? customerId}) {
  //   return fetchServiceAgreementsByType("EXTRA", customerId: customerId);
  // }
  //
  // Future<List<ServiceAgreementModel>> fetchReturnAgreements({String? customerId}) {
  //   print("returndfndfnr");
  //   return fetchServiceAgreementsByType("RETURN", customerId: customerId);
  // }
  //
  // Future<List<ServiceAgreementModel>> fetchLostAgreements({String? customerId}) {
  //   return fetchServiceAgreementsByType("LOST", customerId: customerId);
  // }
  //
  // Future<Map<String, List<ServiceAgreementModel>>> fetchAllAgreementsForCustomer(String customerId) async {
  //   if (customerId.isEmpty) {
  //     return {
  //       "EXTRA": [],
  //       "RETURN": [],
  //       "LOST": [],
  //       "CANCEL": []
  //     };
  //   }
  //
  //   Map<String, List<ServiceAgreementModel>> result = {};
  //
  //   result["EXTRA"] = await fetchExtraAgreements(customerId: customerId);
  //   result["RETURN"] = await fetchReturnAgreements(customerId: customerId);
  //   result["LOST"] = await fetchLostAgreements(customerId: customerId);
  //
  //
  //   Query query = db.collection("SERVICE_AGREEMENTS")
  //       .where("AGREEMENT_TYPE", isEqualTo: "CANCEL")
  //       .where("CUSTOMER_ID", isEqualTo: customerId);
  //
  //   QuerySnapshot querySnapshot = await query.get();
  //   List<ServiceAgreementModel> cancelAgreements = [];
  //
  //   for (var doc in querySnapshot.docs) {
  //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //
  //     cancelAgreements.add(
  //         ServiceAgreementModel(
  //           agreementId: data["AGREEMENT_ID"] ?? "",
  //           agreementType: data["AGREEMENT_TYPE"] ?? "",
  //           customerId: data["CUSTOMER_ID"] ?? "",
  //           customerName: data["CUSTOMER_NAME"] ?? "",
  //           customerPhone: data["CUSTOMER_PHONE"] ?? "",
  //           customerType: data["CUSTOMER_TYPE"] ?? "",
  //           route: data["ROUTE_NUMBER"] ?? "",
  //           region: data["REGION"] ?? "",
  //           buildingName: data["BUILDING_NAME"] ?? "",
  //           buildingNumber: data["BUILDING_NUMBER"] ?? "",
  //           addedById: data["ADDED_BY_ID"] ?? "",
  //           addedByName: data["ADDED_BY_NAME"] ?? "",
  //           totalPrice: (data["TOTAL_PRICE"] ?? 0).toDouble(),
  //           addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] ?? 0,
  //           products: data["PRODUCTS"] as Map<String, dynamic>?,
  //           fiveGallonBottle: data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>?,
  //           dsrBottle: data["DSR_BOTTLES"] ?? 0 ,
  //           requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,
  //         )
  //     );
  //   }
  //
  //   cancelAgreements.sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
  //   result["CANCEL"] = cancelAgreements;
  //
  //   return result;
  // }
  List<ServiceAgreementModel> _extraAgreements = [];
  List<ServiceAgreementModel> _returnAgreements = [];
  List<ServiceAgreementModel> _lostAgreements = [];
  bool _isLoading = true;
  String? _searchQuery;
  String? _selectedRegion = 'Selected Region';

  // String? _selectedRoute = 'Selected Rout';

  // Getters
  List<ServiceAgreementModel> get extraAgreements => _extraAgreements;

  List<ServiceAgreementModel> get returnAgreements => _returnAgreements;

  List<ServiceAgreementModel> get lostAgreements => _lostAgreements;

  bool get isLoading => _isLoading;

  String? get searchQuery => _searchQuery;

  String? get selectedRegion => _selectedRegion;

  String? get selectedRoute => _selectedRoute;

  // Set search query
  void setSearchQuery(String? query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Set selected region
  void setSelectedRegion(String? region) {
    _selectedRegion = region;
    _regionName = region!;
    notifyListeners();
  }

  // Set selected route
  void setSelectedRoute(String? route) {
    _selectedRoute = route!;
    notifyListeners();
  }

  ///shib commented
  // Fetch data with optional filters
  // Future<void> fetchData1() async {
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     // Build filter parameters based on search and selections
  //     String? customerId;
  //     if (_searchQuery != null && _searchQuery!.isNotEmpty) {
  //       // You might need additional logic to determine if search is ID or name
  //       customerId = _searchQuery;
  //     }
  //
  //     // Fetch agreements from the database
  //     final agreements = await fetchExtraAgreements(customerId: customerId);
  //
  //     // Apply additional filters that couldn't be done at database level
  //     var filteredAgreements = agreements;
  //
  //     if (_selectedRegion != null &&
  //         _selectedRegion != 'All' &&
  //         _selectedRegion != 'Selected Region') {
  //       filteredAgreements = filteredAgreements
  //           .where((agreement) => agreement.region == _selectedRegion)
  //           .toList();
  //     }
  //
  //     if (_selectedRoute != null &&
  //         _selectedRoute != 'All' &&
  //         _selectedRoute != 'Selected Rout') {
  //       filteredAgreements = filteredAgreements
  //           .where((agreement) => agreement.route == _selectedRoute)
  //           .toList();
  //     }
  //
  //     _extraAgreements = filteredAgreements;
  //   } catch (e) {
  //     debugPrint("1111111111Error fetching extra agreements: $e");
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }
  //
  // Future<void> fetchData() async {
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   try {
  //     String? customerId;
  //     print("aaaaaaaaaa");
  //     final agreements = await fetchExtraAgreements(customerId: customerId);
  //     print("bbbbbbbbbbb");
  //     final agreementsReturn =
  //         await fetchReturnAgreements(customerId: customerId);
  //     print("cccccccccccc");
  //     final agreementsLost = await fetchLostAgreements(customerId: customerId);
  //     print("ddddddddddd");
  //
  //     var filteredAgreements = agreements;
  //     var filteredAgreementsReturn = agreementsReturn;
  //     var filteredAgreementsLost = agreementsLost;
  //
  //     _extraAgreements = filteredAgreements;
  //     _returnAgreements = filteredAgreementsReturn;
  //     _lostAgreements = filteredAgreementsLost;
  //   } catch (e) {
  //     debugPrint("Error fetching extra agreements123: $e");
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }

  // Search agreements with current filtersx
  // void searchAgreements() {
  //   fetchData();
  // }

  // Reset all filters and fetch data
  void resetFilters() {
    _searchQuery = null;
    _selectedRegion = 'Selected Region';
    _selectedRoute = 'Selected Route';
    isActiveCustomerFilterBool = false;
    notifyListeners();
    // fetchData();
  }

  resetActiveCusFilter() {
    _selectedCustomerRegion = '';
    _selectedCustomerRoute = '';
    _selectedStatusForFilterActiveCustomer = 'Selected Status';
    _searchQuery = null;
    notifyListeners();
  }

  DateTime? vacationFromDate;
  DateTime? vacationToDate;
  DateTime? vacationNextDeliveryDate;
  TextEditingController vacationRemarkController = TextEditingController();

  void setVacationNextDeliveryDate(DateTime date) {
    vacationNextDeliveryDate = date;
    notifyListeners();
  }

  void setVacationFromDate(DateTime date) {
    vacationNextDeliveryDate = null;
    vacationFromDate = date;
    notifyListeners();
  }

  void setVacationToDate(DateTime date) {
    vacationNextDeliveryDate = null;
    vacationToDate = date;
    notifyListeners();
  }

  void clearVacationData() {
    vacationFromDate = DateTime.now();
    vacationToDate = null;
    vacationNextDeliveryDate = null;
    vacationRemarkController.clear();
    notifyListeners();
  }

  void initialiseMarkVacation({
    required BuildContext context,
    required String customerId,
    bool isEdit = false,
    String? docId,
    String? vacationFromDate,
    String? vacationToDate,
    String? customerNextDeliveryDate,
    String? customerMessage,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return MarkVacation_showDialog(
          customer: customerId,
          isEdit: isEdit,
          docId: isEdit ? docId : null,
          vacationFromDate: vacationFromDate,
          vacationToDate: vacationToDate,
          customerNextDeliveryDate: customerNextDeliveryDate,
          customerMessage: customerMessage,
        );
      },
    );
  }

  void setVacationDates({
    String? fromDate,
    String? toDate,
    String? nextDeliveryDate,
    String? customerMessage,
  }) {
    print('Input fromDate: $fromDate');
    print('Input toDate: $toDate');
    print('Input nextDeliveryDate: $nextDeliveryDate');

    final dateFormat = DateFormat('dd-MM-yyyy'); // Match your date format

    // Proper try-catch blocks
    try {
      vacationFromDate = fromDate != null ? dateFormat.parse(fromDate) : null;
    } catch (e) {
      print('Error parsing fromDate: $e');
      vacationFromDate = null;
    }

    try {
      vacationToDate = toDate != null ? dateFormat.parse(toDate) : null;
    } catch (e) {
      print('Error parsing toDate: $e');
      vacationToDate = null;
    }

    try {
      vacationNextDeliveryDate =
          nextDeliveryDate != null ? dateFormat.parse(nextDeliveryDate) : null;
    } catch (e) {
      print('Error parsing nextDeliveryDate: $e');
      vacationNextDeliveryDate = null;
    }

    // Set the remark controller text
    if (customerMessage != null) {
      vacationRemarkController.text = customerMessage;
    } else {
      vacationRemarkController.clear();
    }

    print('Parsed vacationFromDate: $vacationFromDate');
    print('Parsed vacationToDate: $vacationToDate');
    print('Parsed vacationNextDeliveryDate: $vacationNextDeliveryDate');

    notifyListeners();
  }

  // Future<bool> markCustomerVacation(String customerId, {
  //   String? remark,
  //   String? customerMessage,
  //   String? selectedRole,
  //   String? selectedJobRollID,
  // String? docId,
  //   required BuildContext context
  // }) async {
  //   if (vacationFromDate == null ||
  //       vacationToDate == null ||
  //       vacationNextDeliveryDate == null) {
  //     debugPrint('Vacation dates not set');
  //     return false;
  //   }
  //
  //   final prefs = await SharedPreferences.getInstance();
  //   String forwardedById = prefs.getString('id') ?? 'Unknown';
  //   String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
  //   String designationID = prefs.getString('Designation_id') ?? 'Unknown';
  //   String? type = prefs.getString('Designation');
  //   final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
  //
  //
  //   try {
  //     // Update vacation status
  //     db.collection('CUSTOMERS').doc(customerId).update({
  //       // 'VACATION_STATUS': 'On Vacation',
  //       'VACATION_STATUS': 'YES',
  //       'CUSTOMER_STATUS': 'VACATION',
  //       'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
  //       'VACATION_TO': Timestamp.fromDate(vacationToDate!),
  //       'VACATION_NEXT_DELIVERY_DATE': Timestamp.fromDate(vacationNextDeliveryDate!),
  //       'VACATION_REMARKS': vacationRemarkController.text.trim(),
  //       'CUSTOMER_MESSAGE': vacationRemarkController.text,
  //       'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
  //       'VACATION_UPDATED_BY': forwardedById,
  //     });
  //
  //     // Fetch customer data
  //     DocumentSnapshot customerDoc =
  //     await db.collection("CUSTOMERS").doc(customerId).get();
  //     if (!customerDoc.exists) {
  //       debugPrint('Customer $customerId not found');
  //       return false;
  //     }
  //     Map<String, dynamic> customerData =
  //     customerDoc.data() as Map<String, dynamic>;
  //
  //     // Ticket data
  //     final ticketData = {
  //       'CUSTOMER_ID': customerId,
  //       'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
  //       'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
  //       'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
  //       'FLOOR': customerData['FLOOR'] ?? '',
  //       'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
  //       'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
  //       'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
  //       'REGION': customerData['REGION'] ?? '',
  //       'REGION_ID': customerData['REGION_ID'] ?? '',
  //       'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
  //       'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
  //       'ADDED_BY_NAME': forwardedByName,
  //       'ADDED_BY_ID': forwardedById,
  //       'ADDED_BY_DESIGNATION': designationID,
  //
  //
  //
  //       'SEARCHABLE_FIELD': [
  //         customerData['CUSTOMER_NAME']?.toLowerCase(),
  //         customerData['CUSTOMER_PHONE'],
  //         customerId
  //       ],
  //
  //       'DATE': DateTime.now().toLocal().toString().split(' ')[0],
  //       'TIME': DateTime.now().toLocal().toString().split(' ')[1],
  //       'FORWARDED_BY_ID': forwardedById,
  //       'ROLE': selectedRole ?? '',
  //       'COMPLAINT_BRIEF': remark ?? '',
  //       'CUSTOMER_MESSAGE': customerMessage ?? '',
  //       'ADDED_BY_DATE_MILLIS': FieldValue.serverTimestamp(),
  //       'CREATED_AT': FieldValue.serverTimestamp(),
  //       'CALL_TYPE': "MARK VACATION",
  //       'VACATION_STATUS': 'ON_VACATION',
  //       'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
  //       'VACATION_TO': Timestamp.fromDate(vacationToDate!),
  //       'VACATION_NEXT_DELIVERY_DATE':
  //       Timestamp.fromDate(vacationNextDeliveryDate!),
  //       'VACATION_REMARKS': vacationRemarkController.text.trim(),
  //       'CUSTOMER_MESSAGE': vacationRemarkController.text,
  //
  //       'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
  //       // '-doneVACATION_UPDATED_BY': forwardedById, // Consistent with customer update
  //       'ADDED_ADMIN_TYPE': type,
  //
  //     };
  //
  //     String key = DateTime.now()
  //         .millisecondsSinceEpoch
  //         .toString();
  //     if(docId ==""){
  //       docId=key;
  //     }
  //     // Generate a key for the ticket
  //
  //
  //     // Write ticket data
  //      db.collection("MARK VACATION").doc(key).set(ticketData, SetOptions(merge: true));
  //     // if (designationID == selectedJobRollID) {
  //     // db
  //     //     .collection("CUSTOMER_CARE_PENDING_TASKS")
  //     //     .doc(key)
  //     //     .set(ticketData, SetOptions(merge: true));
  //     // } else {
  //     db.collection("CUSTOMER_CARE_LOGS")
  //         .doc(key)
  //         .set(ticketData, SetOptions(merge: true));
  //     db.collection("CUSTOMER_LOGS").doc(key).set(ticketData, SetOptions(merge: true));
  //     pro.fetchLastThreeActivityLogs(pro.selectedCustomerID);
  //     // }
  //     //
  //
  //     if(docId !="") {
  //       PendingTasksProvider pendingTaskPro = Provider.of<PendingTasksProvider>(
  //           context, listen: false);
  //       pendingTaskPro.fetchInitalPendingTasks("MARK VACATION",context);      }
  //       clearVacationData();
  //     debugPrint('Vacation marked successfully');
  //     return true;
  //   } catch (e) {
  //     debugPrint('Error marking vacation: $e');
  //     return false;
  //   }
  // }
  bool markLoading = false;

  void markLoadingFun(bool value) {
    markLoading = value;
    notifyListeners();
  }

  Future<bool> markCustomerVacation(
    String customerId, {
    String? remark,
    String? customerMessage,
    String? selectedRole,
    String? selectedJobRollID,
    String? docId,
    required BuildContext context,
  }) async {
    markLoadingFun(true);
    if (vacationFromDate == null
        // ||
        // vacationToDate == null
     // || vacationNextDeliveryDate == null
    ) {
      debugPrint('Vacation dates not set');
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    String forwardedById = prefs.getString('id') ?? 'Unknown';
    String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
    String designationID = prefs.getString('Designation_id') ?? 'Unknown';
    String? type = prefs.getString('Designation');
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);

    try {
      // Create a Firestore batch
      WriteBatch batch = db.batch();

      // Update customer status
      final customerRef = db.collection('CUSTOMERS').doc(customerId);

      final Map<String, dynamic> customerUpdate = {
        // 'VACATION_STATUS': 'YES',
        // 'CUSTOMER_STATUS': 'VACATION',
        'EFFECTIVE_DATE': vacationFromDate,
        'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
        // 'VACATION_TO': Timestamp.fromDate(vacationToDate!),
        // 'VACATION_NEXT_DELIVERY_DATE':
        //     Timestamp.fromDate(vacationNextDeliveryDate!),
        'VACATION_REMARKS': vacationRemarkController.text.trim(),
        'CUSTOMER_MESSAGE': messageController.text,
        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
        'VACATION_UPDATED_BY': forwardedById,
      };
      if (vacationToDate != null) {
        customerUpdate['VACATION_TO'] = Timestamp.fromDate(vacationToDate!);
      }
      batch.update(customerRef, customerUpdate);

      // Fetch customer data
      DocumentSnapshot customerDoc = await customerRef.get();
      if (!customerDoc.exists) {
        debugPrint('Customer $customerId not found');
        return false;
      }
      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      // -- Prefixes for search
      Set<String> prefixes = {};
      void addPrefixes(String str) {
        for (int i = 1; i <= str.length; i++) {
          prefixes.add(str.substring(0, i));
        }
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes((customerData['CUSTOMER_CODE'] ?? '').toString());
      addPrefixes(customerId.toLowerCase());

      // Ticket data
      final ticketData = {
        'ORDER_NUMBER': generateShortOrderNumber('VC'),
        'CUSTOMER_ID': customerId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'REGION_ID': customerData['REGION_ID'] ?? '',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? '',
        'LOCATION': customerData['LOCATION'] ?? '',
        'ADDED_BY_NAME': forwardedByName,
        'ADDED_BY_ID': forwardedById,
        'ADDED_BY_DESIGNATION': designationID,
        'SEARCHABLE_FIELD': prefixes.toList(),
        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': forwardedById,
        'ROLE': selectedRole ?? '',
        'COMPLAINT_BRIEF': remark ?? '',
        'CUSTOMER_MESSAGE': customerMessage ?? '',
        'ADDED_BY_DATE_MILLIS': FieldValue.serverTimestamp(),
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "MARK VACATION",
        'VACATION_STATUS': 'ON_VACATION',
        'EFFECTIVE_DATE': vacationFromDate,
        'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
        // 'VACATION_TO': Timestamp.fromDate(vacationToDate!),
        // 'VACATION_NEXT_DELIVERY_DATE':
        //     Timestamp.fromDate(vacationNextDeliveryDate!),
        'VACATION_REMARKS': vacationRemarkController.text.trim(),
        'CUSTOMER_MESSAGE': messageController.text,
        'VACATION_UPDATED_AT': FieldValue.serverTimestamp(),
        'ADDED_ADMIN_TYPE': type,
        'SELECTED_CHANNEL': selectedActionLabel,
      };
      if (vacationToDate != null) {
        ticketData['VACATION_TO'] = Timestamp.fromDate(vacationToDate!);
      }
      String key = docId ?? DateTime.now().millisecondsSinceEpoch.toString();

      // Add ticket data to collections

      batch.set(db.collection("MARK VACATION").doc(key), ticketData,
          SetOptions(merge: true));
      batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(key), ticketData,
          SetOptions(merge: true));
      batch.set(db.collection("CUSTOMER_LOGS").doc(key), ticketData,
          SetOptions(merge: true));

      customerDetailsForExistingCustomer!["CUSTOMER_STATUS"] = "VACATION";
      customerDetailsForExistingCustomer!['VACATION_FROM'] =
          Timestamp.fromDate(vacationFromDate!);
      if (vacationToDate != null) {
        customerDetailsForExistingCustomer!['VACATION_TO'] =
            Timestamp.fromDate(vacationToDate!);
      }

      // Commit the batch
      await batch.commit();
      print("here1111111");
      // Fetch updated logs and tasks
      pro.fetchLastThreeActivityLogs(pro.selectedCustomerID);
      if (docId != null && docId.isNotEmpty) {
        print("here2222222");

        PendingTasksProvider pendingTaskPro =
            Provider.of<PendingTasksProvider>(context, listen: false);
        pendingTaskPro.fetchInitalPendingTasks(selectedCategory, context);
      }
      print("here333333333333");

      markLoadingFun(false);
      print("here44444444444");
      clearCustomerMessage();
      clearVacationData();
      print("here5555555555");

      debugPrint('Vacation marked successfully');
      return true;
    } catch (e) {
      debugPrint('Error marking vacation: $e');
      return false;
    }
  }

  Future<bool> editCustomerVacation(
    String customerId, {
    required String docId,
    required BuildContext context,
  }) async {
    markLoadingFun(true);
    print(docId);
    print(customerId);
    print("customerId");

    if (vacationFromDate == null ||
        vacationToDate == null ||
        vacationNextDeliveryDate == null) {
      debugPrint('Vacation dates not set');
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    String updatedById = prefs.getString('id') ?? 'Unknown';
    String updatedByName = prefs.getString('user_name') ?? 'Unknown';
    String designationID = prefs.getString('Designation_id') ?? 'Unknown';
    String? type = prefs.getString('Designation');
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);

    try {
      final oldDoc = await db.collection("MARK VACATION").doc(docId).get();
      final oldDocData = oldDoc.data() as Map<String, dynamic>?;

      // Update customer vacation fields
      await db.collection('CUSTOMERS').doc(customerId).update({
        'VACATION_STATUS': 'YES',
        'CUSTOMER_STATUS': 'VACATION',
        'EFFECTIVE_DATE': vacationFromDate,
        'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
        'VACATION_TO': Timestamp.fromDate(vacationToDate!),
        'VACATION_NEXT_DELIVERY_DATE':
            Timestamp.fromDate(vacationNextDeliveryDate!),
        'VACATION_REMARKS': vacationRemarkController.text.trim(),
        'CUSTOMER_MESSAGE': vacationRemarkController.text,
      });

      // Create updated ticket data for logs
      final ticketData = {
        'ORDER_NUMBER':
            (oldDocData?['ORDER_NUMBER'] ?? generateShortOrderNumber('VC')),
        'EFFECTIVE_DATE': vacationFromDate,
        'VACATION_FROM': Timestamp.fromDate(vacationFromDate!),
        'VACATION_TO': Timestamp.fromDate(vacationToDate!),
        'VACATION_NEXT_DELIVERY_DATE':
            Timestamp.fromDate(vacationNextDeliveryDate!),
        'VACATION_REMARKS': vacationRemarkController.text.trim(),
        'CUSTOMER_MESSAGE': vacationRemarkController.text,
        'EDITED_AT': FieldValue.serverTimestamp(),
        'EDITED_BY_NAME': updatedByName,
        'EDITED_BY_ID': updatedById,
        'EDITED_BY_DESIGNATION': designationID,
        'EDITED_BY_TYPE': type,
      };
      print("hwew1111");
      // Update log collections if docId is provided
      if (docId.isNotEmpty) {
        await db.collection("MARK VACATION").doc(docId).update(ticketData);
        await db.collection("CUSTOMER_CARE_LOGS").doc(docId).update(ticketData);
        await db.collection("CUSTOMER_LOGS").doc(docId).update(ticketData);

        customerDetailsForExistingCustomer!["CUSTOMER_STATUS"] = "VACATION";
        customerDetailsForExistingCustomer!['VACATION_FROM'] =
            Timestamp.fromDate(vacationFromDate!);
        customerDetailsForExistingCustomer!['VACATION_TO'] =
            Timestamp.fromDate(vacationToDate!);
      }
      print("hwew2222222");

      pro.fetchLastThreeActivityLogs(customerId);
      clearVacationData();
      clearCustomerMessage();
      markLoadingFun(false);
      print("hwew333333");

      debugPrint('Vacation updated successfully');
      return true;
    } catch (e) {
      debugPrint('Error updating vacation: $e');
      return false;
    }
  }

  void markVacationLoading(bool value) {
    markLoading = value;
    notifyListeners();
  }

  String markVacationId = "";

  Future<bool> checkCustomerOnVacation(String customerId) async {
    try {
      markVacationId = "";
      markVacationLoading(true);
      print("xccbj customerId $customerId");
      // Get the customer document
      QuerySnapshot customerSnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .get();

      if (customerSnapshot.docs.isEmpty) {
        return false;
      }

      var customerData =
          customerSnapshot.docs.first.data() as Map<String, dynamic>;

      if (customerData["CUSTOMER_STATUS"] == "VACATION" &&
          ((customerData['VACATION_TO'] as Timestamp)
              .toDate()
              .isAfter(DateTime.now()))) {
        // Assign dates
        vacationFromDate =
            (customerData['VACATION_FROM'] as Timestamp).toDate();
        vacationToDate = (customerData['VACATION_TO'] as Timestamp).toDate();
        if (customerData['VACATION_NEXT_DELIVERY_DATE'] != null) {
          vacationNextDeliveryDate =
              (customerData['VACATION_NEXT_DELIVERY_DATE'] as Timestamp)
                  .toDate();
        }
        vacationRemarkController.text = customerData['VACATION_REMARKS'] ?? '';

        QuerySnapshot logSnapshot = await db
            .collection("CUSTOMER_CARE_LOGS")
            .where("CUSTOMER_ID", isEqualTo: customerId)
            .orderBy("CREATED_AT", descending: true)
            .limit(1)
            .get();

        if (logSnapshot.docs.isNotEmpty) {
          markVacationId = logSnapshot.docs.first.id;
        }
        markVacationLoading(false);

        notifyListeners();
        return true;
      } else {
        markVacationLoading(false);

        return false;
      }
    } catch (error) {
      print("Error checking vacation status: $error");
      return false;
    }
    notifyListeners();
  }

  // void setVacationDates({
  //   String? fromDate,
  //   String? toDate,
  //   String? nextDeliveryDate,
  // }) {
  //   vacationFromDate = fromDate;
  //   vacationToDate = toDate;
  //   customerNextDeliveryDate = nextDeliveryDate; // Assuming this field exists
  //   notifyListeners();
  // }
  // Get the selected option's value (if any)

  Uint8List? selectedTicetImage;
  Uint8List? selectedOtherCallImage;
  Uint8List? selectedServiceImage;
  Uint8List? selectedPhoneOrderImage;
  Uint8List? selectedShiftLocationImage;
  Uint8List? selectedNewConnectionImage;
  Uint8List? selectedActivityLogsPhoneOrderImage;
  String? selectedActivityLogsPhoneOrderImageUrl;

  Uint8List? selectedReturnProductImage;
  String? selectedReturnProductImageUrl;

  String? ticketImageUrl;
  String? phoneOrderImageUrl;
  Uint8List? compressedImage;

  void clearRaisaTicketFormData() {
    // Reset ticket options
    clearForm();
    briefForTicketsController.clear();
    selectedComplaint = "";
    selectedTicetImage = null;

    // Clear compressed image
    compressedImage = null;

    // Optionally clear roles if needed
    for (var role in jobRollsList) {
      role.isJobRollSelected = false;
    }

    print("Form data cleared");
    notifyListeners();
  }

  void clearCallOtherFormData() {
    // Reset ticket options
    otherCallLoaded();
    remarkForCallOtherCT.clear();
    customerMessageForCallOtherCT.clear();
    messageController.clear();

    // Clear compressed image
    compressedImage = null;
    selectedOtherCallImage = null;

    // Clear job roles
    for (var role in jobRollsList) {
      role.isJobRollSelected = false;
    }

    // Clear other call job roles
    for (var role in fetchOtherCallJobRolesList) {
      role.isJobRollSelected = false;
    }

    // Clear selected agents
    selectedAgents.clear();

    selectedPhoneOrderRouteId = null;
    selectedPhoneOrderRegionId = "";
    selectedPhoneOrderRegionName = "";

    selectedComplaint = "";

    print("Form data cleared");
    notifyListeners();
  }

  Future<void> pickTicketImage(
      BuildContext context, String from, String docID, int index) async {
    print(from);
    print("ssssssssssaaaaa");
    print(docID);
    print("ssssssssssaaaaa");
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png'],
        allowMultiple: false,
      );

      if (result != null && result.files.first.bytes != null) {
        String? extension = result.files.first.extension?.toLowerCase();

        if (extension == 'jpg' || extension == 'jpeg' || extension == 'png') {
          if (from == "ticket") {
            selectedTicetImage = Uint8List.fromList(result.files.first.bytes!);
            compressedImage = await compressImage(selectedTicetImage!);
          } else if (from == "othercall") {
            selectedOtherCallImage =
                Uint8List.fromList(result.files.first.bytes!);
            compressedImage = await compressImage(selectedOtherCallImage!);
          } else if (from == "service_request") {
            selectedServiceImage =
                Uint8List.fromList(result.files.first.bytes!);
            compressedImage = await compressImage(selectedServiceImage!);
          } else if (from == "new_connection") {
            selectedNewConnectionImage =
                Uint8List.fromList(result.files.first.bytes!);
            compressedImage = await compressImage(selectedNewConnectionImage!);
          } else if (from == "shift_location") {
            selectedShiftLocationImage =
                Uint8List.fromList(result.files.first.bytes!);
            compressedImage = await compressImage(selectedShiftLocationImage!);
          } else if (from == "phone_order") {
            selectedPhoneOrderImage =
                Uint8List.fromList(result.files.first.bytes!);
            compressedImage = await compressImage(selectedPhoneOrderImage!);
          } else if (from == "return_product") {
            selectedReturnProductImage =
                Uint8List.fromList(result.files.first.bytes!);
            compressedImage = await compressImage(selectedReturnProductImage!);
          } else if (from == "activityPhoneOrder") {
            print("here activityPhoneOrder");
            selectedActivityLogsPhoneOrderImage =
                Uint8List.fromList(result.files.first.bytes!);
            compressedImage =
                await compressImage(selectedActivityLogsPhoneOrderImage!);
            updateTransactionStatus(docID, compressedImage, index, context);
          }

          notifyListeners();
        } else {
          print("Invalid image format. Please select JPG or PNG files only");
        }
      }
    } catch (e) {
      print("Error picking staff image: $e");
    }
  }

  Future<void> updateTransactionStatus(
    String logId,
    Uint8List? compressedImage,
    int index,
    BuildContext context,
  ) async {
    print(logId);
    print("logId");
    try {
      final Map<String, dynamic> updateData = {
        'PHONE_ORDER_PAYMENT_STATUS': "PAID",
        'updatedAt': FieldValue.serverTimestamp(),
        if (compressedImage != null) 'TRANSACTION_IMAGE': Blob(compressedImage),
      };

      final pendingTasksDocRef =
          db.collection('CUSTOMER_CARE_PENDING_TASKS').doc(logId);
      final careLogsDocRef = db.collection('CUSTOMER_CARE_LOGS').doc(logId);
      final customerLogsDocRef = db.collection('CUSTOMER_LOGS').doc(logId);

      final pendingTasksDoc = await pendingTasksDocRef.get();
      final careLogsDoc = await careLogsDocRef.get();
      final customerLogsDoc = await customerLogsDocRef.get();

      if (pendingTasksDoc.exists && compressedImage != null) {
        await pendingTasksDocRef.set(updateData, SetOptions(merge: true));
      }

      if (careLogsDoc.exists && compressedImage != null) {
        await careLogsDocRef.set(updateData, SetOptions(merge: true));
      }

      if (customerLogsDoc.exists && compressedImage != null) {
        await customerLogsDocRef.set(updateData, SetOptions(merge: true));
      }

      if (pendingTasksDoc.exists ||
          careLogsDoc.exists ||
          customerLogsDoc.exists) {
        print(customerLogsDoc.toString() + "asdasddeeeedd");
        final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
        print(index.toString() + "assssaaswqwqwqaaaaaa");
        print(pro.ThreeitemfilteractivityLogsList[index]
                .phoneOrderTransactionStatus +
            "paalaallalala");

        pro.ThreeitemfilteractivityLogsList[index].phoneOrderTransactionStatus =
            "PAID";
        print(pro.ThreeitemfilteractivityLogsList[index]
                .phoneOrderTransactionStatus +
            "asasdwwdwdxwdwdwdw");

        pro.notifyListeners(); // Notify ActivityLogsProvider listeners
      }
    } catch (e) {
      print("Error updating transaction status: $e");
    }
  }

  Future<String?> uploadCompressedImage({
    required Uint8List imageBytes,
    required String folder,
    required String docId,
  }) async {
    try {
      final storageRef =
          FirebaseStorage.instance.ref().child('$folder/$docId.jpg');

      UploadTask uploadTask = storageRef.putData(
        imageBytes,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();

      return downloadUrl;
    } catch (e) {
      print("Image upload failed: $e");
      return null;
    }
  }

  TextEditingController customerMessageForTicketsController =
      TextEditingController();
  TextEditingController briefForTicketsController = TextEditingController();

  Uint8List? imageBytes;
  String? _errorMessage;

  // Future<void> fetchTicketImage() async {
  //
  //   print("asdfasfsdfsd");
  //         _isLoading = true;
  //     _errorMessage = null;
  //
  //     DocumentSnapshot doc = await FirebaseFirestore.instance
  //         .collection("TICKETS")
  //         .doc("1742868890365000")
  //         .get();
  //
  //     if (doc.exists && doc.data() != null) {
  //       Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //       if (data['image'] != null) {
  //         imageBytes = (data['image'] as Blob).bytes; // Use .bytes instead of toUint8List()        } else {
  //
  //         print(imageBytes);
  //         print("_imageBytes");
  //         _errorMessage = 'No image found for this ticket';
  //       }
  //     } else {
  //         _errorMessage = 'Ticket not found';
  //
  //     }
  //
  // }
  bool addTicketToloader = false;

  /// Add Customer Complaint - Similar to SalesManProvider
  Future<void> addCustomerComplaint(
    String userId,
    String userName,
    String selectedComplaints,
    String bottleType,
    int bottleCount,
    String mainSubIssue,
    String complaintDetails,
    String fiveGallonId, {
    Map<String, dynamic>? additionalData,
    Map<String, dynamic>? customerDataSalesMan,
  }) async {
    String complaintId =
        'Complaint${DateTime.now().millisecondsSinceEpoch.toString()}';
    String complaintIdSale = DateTime.now().millisecondsSinceEpoch.toString();

    final prefs = await SharedPreferences.getInstance();

    // Staff Details
    String? staffId = prefs.getString('id');
    String? staffName = prefs.getString('user_name');
    String? staffRole = prefs.getString('Designation');

    debugPrint('--- Step 1: Staff Info ---');
    debugPrint('Staff ID: $staffId, Role: $staffRole');

    final isBottleRelated =
        ['Replacement', 'Quality'].contains(selectedComplaints);

    if ((bottleType == "Water Quality") && (bottleCount > 0)) {
      bottleType = 'Five Gallon Bottle';
    }

    // 1. Fetch Customer Data from Firestore
    debugPrint('--- Step 2: Fetching Customer Doc for ID: $userId ---');
    DocumentSnapshot customerDoc =
        await db.collection("CUSTOMERS").doc(userId).get();

    if (customerDoc.exists && customerDoc.data() != null) {
      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      // Prioritize ID from customerDataSalesMan, then Firestore customerData
      String customerRegion =
          customerDataSalesMan?['REGION'] ?? customerData['REGION'] ?? '';
      String customerRegionId =
          customerDataSalesMan?['REGION_ID'] ?? customerData['REGION_ID'] ?? '';
      String customerRoute = (customerDataSalesMan?['ROUTE_NUMBER'] ??
              customerDataSalesMan?['ROUTE'] ??
              customerData['ROUTE_NUMBER'] ??
              customerData['ROUTE'] ??
              '')
          .toString();

      debugPrint('--- Step 3: Regional Data extracted ---');
      debugPrint('REGION: $customerRegion');
      debugPrint('REGION_ID: $customerRegionId'); // CHECK THIS IN LOG
      debugPrint('ROUTE: $customerRoute');

      // Complaint Data Object
      Map<String, dynamic> complaintData = {
        "COMPLAINT_ID": complaintId,
        "COMPLAINT_TYPES": selectedComplaints,
        "BOTTLE_TYPE": isBottleRelated ? bottleType : '',
        "BOTTLE_COUNT": isBottleRelated ? bottleCount : 0,
        "MAIN_ISSUE": !isBottleRelated ? bottleType : '',
        "SUB_ISSUE": !isBottleRelated ? mainSubIssue : '',
        "COMPLAINT_DETAILS": complaintDetails,
        "STATUS": "PENDING",
        "CALL_TYPE_STATUS": "PENDING",
        "CUSTOMER_ID": userId,
        "CUSTOMER_NAME": userName,
        "ADDED_DATE": DateTime.now(),
        "EFFECTIVE_DATE": DateTime.now(),
        "ADDED_BY": staffId,
        'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
      };

      if (additionalData != null) {
        complaintData.addAll(additionalData);
      }

      // Complaint Logic for Salesman/Route Logs
      Map<String, dynamic> complaintDataSalesManMap = {
        "COMPLAINT_ID": complaintIdSale,
        "DOC_ID": complaintIdSale,
        "CALLED_STATUS": "Pending",
        "ADDED_BY_ID": staffId,
        "ADDED_BY": staffRole,
        "ADDED_BY_NAME": staffName,
        "REGION_ID": customerRegionId, // THIS IS SAVED HERE
        "CALL_TYPE":
            selectedComplaints == "Other" ? "OTHERCALL" : selectedComplaints,
        "BOTTLE_TYPE": isBottleRelated ? bottleType : '',
        "BOTTLE_COUNT": isBottleRelated ? bottleCount : 0,
        "MAIN_ISSUE": !isBottleRelated ? bottleType : '',
        "SUB_ISSUE": !isBottleRelated ? mainSubIssue : '',
        "COMPLAINT_DETAILS": complaintDetails,
        "CALL_TYPE_STATUS": "PENDING",
        "ADDED_DATE": DateTime.now(),
        "CREATED_AT": DateTime.now(),
        "EFFECTIVE_DATE": DateTime.now(),
        'FILLED_FIVE_GALLON_BOTTLE_ID': fiveGallonId,
        "ASSIGNED_ROUTE": customerRoute,
        "CUSTOMER_PHONE": customerData['CUSTOMER_PHONE'] ?? '',
        "CUSTOMER_NAME": customerData['CUSTOMER_NAME'] ?? '',
        "CUSTOMER_ID": userId,
        "REGION": customerRegion,
        "ROUTE_NUMBER": customerRoute,
        "LOCATION": customerData['LOCATION'] ?? '',
        "BUILDING_NAME": customerData['BUILDING_NAME'] ?? '',
      };

      // Ticket Data Object
      final ticketData = {
        'CUSTOMER_ID': userId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerRegion,
        'REGION_ID': customerRegionId,
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'ROUTE': customerRoute,
        'ADDED_BY_ID': staffId,
        'ADDED_BY': staffRole,
        'ADDED_BY_NAME': staffName,
        'SEARCHABLE_FIELD': [
          customerData['CUSTOMER_NAME']?.toLowerCase() ?? '',
          customerData['CUSTOMER_PHONE'] ?? '',
          customerData['CUSTOMER_CODE'].toString() ?? '',
          complaintIdSale.toLowerCase(),
          userId.toLowerCase()
        ],
        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': staffId,
        'FORWARDED_BY_NAME': staffName,
        'MAIN_ISSUE': bottleType,
        'SUB_ISSUE':
            (additionalData != null && additionalData.values.isNotEmpty)
                ? additionalData.values.first.toString()
                : '',
        'CREATED_AT': FieldValue.serverTimestamp(),
        'EFFECTIVE_DATE': FieldValue.serverTimestamp(),
        'CALL_TYPE': isBottleRelated
            ? (selectedComplaints == "Other" ? "OTHERCALL" : selectedComplaints)
            : "TICKET",
        'CUSTOMER_STATUS': "PENDING",
        'ADDED_ADMIN_TYPE': staffRole,
      };

      debugPrint('--- Step 4: Final Check before Firestore Upload ---');
      debugPrint('Final REGION_ID being saved: ${ticketData['REGION_ID']}');

      // Batch Write to Firestore
      await db
          .collection("CUSTOMER_LOGS")
          .doc(complaintIdSale)
          .set(ticketData, SetOptions(merge: true));
      await db
          .collection("CUSTOMER_COMPLAINTS")
          .doc(complaintId)
          .set(complaintData, SetOptions(merge: true));
      await db
          .collection("CUSTOMER_CARE_LOGS")
          .doc(complaintIdSale)
          .set(complaintDataSalesManMap, SetOptions(merge: true));

      debugPrint('--- Step 5: Upload Complete ---');
    } else {
      debugPrint(
          '!!! ERROR: Customer Document does not exist in Firestore for ID: $userId');
    }

    notifyListeners();
  }

  Future<TicketResult> addTicketToFirestore(
      {required String customerId,
      String? complaintBrief,
      String? customerMessage,
      required BuildContext context}) async {
    addTicketToloader = true;
    notifyListeners();

    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);

    final selectedJobRoll = fetchRaiseTicketJobRolesList.firstWhere(
      (role) => role.isJobRollSelected == true,
      orElse: () => JobRolls(
          isJobRollSelected: false, jobRollID: "", jobRollName: 'No Role'),
    );

    String selectedRole = selectedJobRoll.jobRollName; // Selected Role Name
    String selectedJobRollID = selectedJobRoll.jobRollID; // Selected Role ID

    String key = DateTime.now().microsecondsSinceEpoch.toString();

    try {
      // Fetch customer details from Firestore
      DocumentSnapshot customerDoc =
          await db.collection("CUSTOMERS").doc(pro.selectedCustomerID).get();

      if (!customerDoc.exists) {
        return TicketResult(
            success: false, message: 'Customer not found in the database zzzz');
      }

      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      // Retrieve forwarded user details from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      String forwardedById = prefs.getString('id') ?? 'Unknown';
      String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';
      String? type = prefs.getString('Designation');

      // -- Prefixes for search
      Set<String> prefixes = {};
      void addPrefixes(String str) {
        for (int i = 1; i <= str.length; i++) {
          prefixes.add(str.substring(0, i));
        }
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes((customerData['CUSTOMER_CODE'] ?? '').toString());
      addPrefixes(key.toLowerCase());
      addPrefixes(customerId.toLowerCase());

      String ticketOrderNum = generateShortOrderNumber('TK');

      final ticketData = {
        'ORDER_NUMBER': ticketOrderNum,
        'CUSTOMER_ID': pro.selectedCustomerID,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? 0,
        'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? 0,
        'CUSTOMER_PRICE': _parseToInt(customerData['CUSTOMER_PRICE']),
        'LAND_MARK': customerData['LAND_MARK'] ?? 0,
        'ADDED_BY_NAME': forwardedByName,
        'SEARCHABLE_FIELD': prefixes.toList(),
        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': forwardedById,
        'FORWARDED_BY_NAME': forwardedByName,
        'MAIN_ISSUE': _mainComplaint,
        'MAIN_ISSUE_ID': _mainComplaintID,
        'SUB_ISSUE': _subComplaint,
        'SUB_DETAILS_ISSUE': _subDetailComplaint,
        'ROLE': selectedRole,
        'ASSIGNED_TO': selectedRole,
        // 'ASSIGNED_STAFF_ID': selectedAgents.map((a) => a.agentID).toList(),
        'ASSIGNED_EXECUTIVE_STAFF_ID': selectedAgents.isNotEmpty
            ? selectedAgents.map((a) => a.agentID).toList()
            : selectedExecutive.map((a) => a.agentID).toList(),

        'ASSIGNED_STAFF_ID': selectedAgents.isNotEmpty
            ? selectedAgents.map((a) => a.agentID).toList()
            : selectedExecutive.map((a) => a.agentID).toList(),
        'ASSIGNED_STAFF_NAME': selectedAgents.isNotEmpty
            ? selectedAgents.map((a) => a.agentName).toList()
            : selectedExecutive.map((a) => a.agentName).toList(),
        'ASSIGNED_ROUTE': selectedRole == 'Route'
            ? (selectedPhoneOrderRouteId != null &&
                    selectedPhoneOrderRouteId!.isNotEmpty
                ? selectedPhoneOrderRouteId!
                : (customerData['ROUTE_NUMBER'] ?? customerData['ROUTE'] ?? '')
                    .toString())
            : (customerData['ROUTE_NUMBER'] ?? customerData['ROUTE'] ?? '')
                .toString(),

        'COMPLAINT_BRIEF': complaintBrief ?? '',
        'CUSTOMER_MESSAGE': customerMessage ?? '',
        'CREATED_AT': FieldValue.serverTimestamp(),
        'EFFECTIVE_DATE': FieldValue.serverTimestamp(),
        'CALL_TYPE': "TICKET",
        'COMPLAINT_STATUS': "PENDING",
        'ADDED_ADMIN_TYPE': type,
        'LOCATION': customerData['LOCATION'] ?? '-',
        'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '-',
        'STREET_NAME': customerData['STREET_NAME'] ?? '-',
        'REGION_ID': customerData['REGION_ID'] ?? '-',
        'CALL_TYPE_STATUS': 'PENDING',
        'DOC_ID': key,
        'CALLED_STATUS': 'Pending',
        'REPLACEMENT_BOTTLE_COUNT': bottleQuantity,
        'SELECTED_CHANNEL': selectedActionLabel,
      };

      String? uploadedImageUrl;

      if (compressedImage != null) {
        uploadedImageUrl = await uploadCompressedImage(
          imageBytes: compressedImage!,
          folder: "COMPLAINT_IMAGES",
          docId: key,
        );
      }
      String complaintId = 'Complaint${key}';
      Map<String, dynamic> complaintData = {
        "ORDER_NUMBER": ticketOrderNum,
        "COMPLAINT_ID": complaintId,
        "COMPLAINT_TYPES": _mainComplaint,
        "MAIN_ISSUE": _mainComplaint,
        "SUB_ISSUE": _subComplaint,
        "COMPLAINT_DETAILS": complaintBrief ?? '',
        "STATUS": "PENDING",
        "CALL_TYPE_STATUS": "PENDING",
        "CUSTOMER_ID": pro.selectedCustomerID,
        "CUSTOMER_NAME": customerData['CUSTOMER_NAME'] ?? '',
        "ADDED_DATE": DateTime.now(),
        "EFFECTIVE_DATE": DateTime.now(),
        "ADDED_BY": 'CUSTOMER',
      };
      // Handle image upload to Firebase Storage
      if (compressedImage != null) {
        ticketData['image'] = Blob(compressedImage!);
        ticketData['COMPLAINT_IMAGE'] = uploadedImageUrl;
      }

      db
          .collection("TICKETS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));
      db
          .collection("CUSTOMER_COMPLAINTS")
          .doc(complaintId)
          .set(complaintData, SetOptions(merge: true));
      if (designationID == selectedJobRollID) {
        db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(key)
            .set(ticketData, SetOptions(merge: true));
        try {
          db
              .collection("CUSTOMER_LOGS")
              .doc(key)
              .set(ticketData, SetOptions(merge: true));
        } catch (e) {
          print("Error writing to CUSTOMER_LOGS: $e");
        }
        pro.fetchLastThreeActivityLogs(pro.selectedCustomerID);
      } else {
        db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(key)
            .set(ticketData, SetOptions(merge: true));
        db
            .collection("CUSTOMER_LOGS")
            .doc(key)
            .set(ticketData, SetOptions(merge: true));
        pro.fetchLastThreeActivityLogs(pro.selectedCustomerID);
      }
      clearCustomerMessage();

      return TicketResult(success: true, message: 'Ticket raised successfully');
    } catch (e) {
      return TicketResult(
          success: false, message: 'Failed to raise ticket: $e');
    } finally {
      addTicketToloader = false;
      notifyListeners();
    }
  }

  TextEditingController remarkForCallOtherCT = TextEditingController();
  TextEditingController customerMessageForCallOtherCT = TextEditingController();

  bool isOtherCallLoad = false;

  void otherCallLoading() {
    isOtherCallLoad = true;
    notifyListeners();
  }

  void otherCallLoaded() {
    isOtherCallLoad = false;
    notifyListeners();
  }

  Future<TicketResult> addOtherCallToFirestore({
    required String customerId,
    String? remark,
    String? customerMessage,
    String? routeNumber,
    String? docId, // NEW: Add docId parameter for editing
    required BuildContext context,
  }) async {
    print("1111111FGHFGFHGD $customerId");
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);

    otherCallLoading();

    final selectedJobRoll = fetchOtherCallJobRolesList.firstWhere(
      (role) => role.isJobRollSelected == true,
      orElse: () => JobRolls(
          isJobRollSelected: false, jobRollID: "", jobRollName: 'No Role'),
    );

    String selectedRole = selectedJobRoll.jobRollName; // Selected Role Name
    String selectedJobRollID = selectedJobRoll.jobRollID; // Selected Role ID

    // MODIFIED: Use provided docId or generate new one
    String key = docId ?? DateTime.now().microsecondsSinceEpoch.toString();
    bool isEditing = docId != null && docId.isNotEmpty;

    try {
      DocumentSnapshot? oldDoc;
      if (isEditing) {
        oldDoc = await db.collection("OTHERCALL").doc(key).get();
        if (!oldDoc.exists) {
          oldDoc =
              await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(key).get();
        }
        if (!oldDoc.exists) {
          oldDoc = await db.collection("CUSTOMER_CARE_LOGS").doc(key).get();
        }
      }
      Map<String, dynamic>? oldDocData = (oldDoc != null && oldDoc.exists)
          ? (oldDoc.data() as Map<String, dynamic>?)
          : null;

      // Fetch customer details from Firestore
      DocumentSnapshot customerDoc =
          await db.collection("CUSTOMERS").doc(customerId).get();

      if (!customerDoc.exists) {
        return TicketResult(
            success: false,
            message: 'Customer not found in the database yyyyy');
      }

      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      // Retrieve forwarded user details from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      String forwardedById = prefs.getString('id') ?? 'Unknown';
      String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';

      // -- Prefixes for search
      Set<String> prefixes = {};
      void addPrefixes(String str) {
        for (int i = 1; i <= str.length; i++) {
          prefixes.add(str.substring(0, i));
        }
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes((customerData['CUSTOMER_CODE'] ?? '').toString());
      addPrefixes(key.toLowerCase());
      addPrefixes(customerId.toLowerCase());

      final ticketData = {
        'ORDER_NUMBER': isEditing
            ? (oldDocData?['ORDER_NUMBER'] ?? generateShortOrderNumber('OT'))
            : generateShortOrderNumber('OT'),
        'CUSTOMER_ID': customerId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? 0,
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? 0,
        'ROUTE': customerData['ROUTE_NUMBER'] ?? 0,
        'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? 0,
        'ADDED_BY_NAME': forwardedByName,
        'ADDED_BY_DATE': DateTime.now(),
        'ADDED_DATE': DateTime.now(),

        // MODIFIED: Only set DATE, TIME, CREATED_AT if creating new
        if (!isEditing)
          'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        if (!isEditing)
          'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': forwardedById,
        'FORWARDED_BY_NAME': forwardedByName,
        // 'ISSUE': selectedComplaint,
        'ROLE': selectedRole,
        'ASSIGNED_TO': selectedRole,
        'ASSIGNED_ROUTE': selectedRole == "Route" ? routeNumber : '',
        'ASSIGNED_EXECUTIVE_STAFF_ID':
            selectedAgents.map((a) => a.agentID).toList(),
        'ASSIGNED_STAFF_ID': selectedAgents.map((a) => a.agentID).toList(),
        "ASSIGNED_STAFF_NAME": selectedAgents.map((a) => a.agentName).toList(),

        'COMPLAINT_BRIEF': remark ?? '',
        'remark': remark ?? '',
        'CUSTOMER_MESSAGE': customerMessage ?? '',
        if (!isEditing) 'CREATED_AT': FieldValue.serverTimestamp(),
        if (!isEditing) 'EFFECTIVE_DATE': FieldValue.serverTimestamp(),
        'CALL_TYPE': "OTHERCALL",
        'SEARCHABLE_FIELD': prefixes.toList(),

        'LOCATION': customerData['LOCATION'] ?? '-',
        'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '-',
        'STREET_NAME': customerData['STREET_NAME'] ?? '-',
        'REGION_ID': customerData['REGION_ID'] ?? '-',
        'LAND_MARK': customerData['LAND_MARK'] ?? '-',
        'CALL_TYPE_STATUS': 'PENDING',
        'DOC_ID': key,
        'CALLED_STATUS': 'Pending',
        'SELECTED_CHANNEL': selectedActionLabel,
      };

      if (selectedPhoneOrderRouteId != null &&
          selectedPhoneOrderRouteId!.isNotEmpty) {
        ticketData['ASSIGNED_ROUTE'] = selectedPhoneOrderRouteId;
      } else {
        ticketData['ASSIGNED_ROUTE'] = (selectedRole == "Route" &&
                routeNumber != null &&
                routeNumber.isNotEmpty)
            ? routeNumber
            : (customerData['ROUTE_NUMBER'] ?? customerData['ROUTE'] ?? '')
                .toString();
      }

      // Handle image upload to Firebase Storage
      if (compressedImage != null) {
        ticketData['image'] = Blob(compressedImage!);
      }

      // Always update OTHERCALL and CUSTOMER_LOGS collections
      await db
          .collection("OTHERCALL")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));
      await db
          .collection("CUSTOMER_LOGS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));

      // Handle CUSTOMER_CARE_PENDING_TASKS and CUSTOMER_CARE_LOGS based on designation
      if (isEditing) {
        // When editing, check if designation changed
        if (designationID != selectedJobRollID) {
          // Different designation - move from pending to logs
          print(
              "🔄 Moving other call from PENDING_TASKS to LOGS (designation changed)");
          print(
              "   designationID: $designationID, selectedJobRollID: $selectedJobRollID");

          final pendingDoc =
              await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(key).get();

          if (pendingDoc.exists) {
            final pendingData = pendingDoc.data() ?? <String, dynamic>{};
            // Merge ticketData with pendingData, ticketData takes precedence
            final mergedData = <String, Object?>{...pendingData, ...ticketData};
            await db
                .collection("CUSTOMER_CARE_LOGS")
                .doc(key)
                .set(mergedData, SetOptions(merge: true));
            await db
                .collection("CUSTOMER_CARE_PENDING_TASKS")
                .doc(key)
                .delete();
            print("✅ Moved other call from PENDING_TASKS to LOGS");
          } else {
            // Document not in pending tasks, just update logs
            await db
                .collection("CUSTOMER_CARE_LOGS")
                .doc(key)
                .set(ticketData, SetOptions(merge: true));
            print("✅ Updated other call in LOGS (was not in PENDING_TASKS)");
          }
        } else {
          // Same designation - update both pending tasks and logs
          print(
              "✅ Updating other call in both PENDING_TASKS and LOGS (same designation)");

          // Check if document exists in CUSTOMER_CARE_LOGS and merge with existing data
          final existingLogsDoc =
              await db.collection("CUSTOMER_CARE_LOGS").doc(key).get();

          if (existingLogsDoc.exists) {
            final existingData = existingLogsDoc.data() ?? <String, dynamic>{};
            // Merge existing data with ticketData, ticketData takes precedence
            final mergedLogsData = <String, Object?>{
              ...existingData,
              ...ticketData
            };
            await db
                .collection("CUSTOMER_CARE_LOGS")
                .doc(key)
                .set(mergedLogsData, SetOptions(merge: true));
          } else {
            await db
                .collection("CUSTOMER_CARE_LOGS")
                .doc(key)
                .set(ticketData, SetOptions(merge: true));
          }

          await db
              .collection("CUSTOMER_CARE_PENDING_TASKS")
              .doc(key)
              .set(ticketData, SetOptions(merge: true));
        }
      } else {
        // New entry - add to appropriate collection based on designation
        if (designationID == selectedJobRollID) {
          print("✅ Adding new other call to PENDING_TASKS");
          await db
              .collection("CUSTOMER_CARE_PENDING_TASKS")
              .doc(key)
              .set(ticketData, SetOptions(merge: true));
        } else {
          print("✅ Adding new other call to LOGS");
          await db
              .collection("CUSTOMER_CARE_LOGS")
              .doc(key)
              .set(ticketData, SetOptions(merge: true));
        }
      }

      pro.fetchLastThreeActivityLogs(customerId);
      if (docId != null && docId.isNotEmpty) {
        print("🔄 Refreshing pending tasks after edit");
        PendingTasksProvider pendingTaskPro =
            Provider.of<PendingTasksProvider>(context, listen: false);
        PendingTaskProviderNew pendingTaskNew =
            Provider.of<PendingTaskProviderNew>(context, listen: false);
        await pendingTaskPro.fetchInitalPendingTasks(
            pendingTaskNew.selectedCategory, context);
      }
      return TicketResult(
        success: true,
        message: isEditing
            ? 'Other call updated successfully'
            : 'Other call added successfully',
      );
    } catch (e) {
      return TicketResult(success: false, message: 'Failed Other call: $e');
    }
  }

  Future<String> uploadImageToStorage(Uint8List imageBytes) async {
    try {
      String fileName = "tickets/${DateTime.now().millisecondsSinceEpoch}.jpg";
      Reference ref = FirebaseStorage.instance.ref().child(fileName);

      // Upload file
      UploadTask uploadTask = ref.putData(imageBytes);
      TaskSnapshot snapshot = await uploadTask;

      // Get download URL
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      print("Error uploading image: $e");
      return "";
    }
  }

  Future<Uint8List> compressImage(Uint8List imageBytes) async {
    return await FlutterImageCompress.compressWithList(
      imageBytes,
      minWidth: 600,
      minHeight: 1200,
      quality: 70, // Reduce quality to speed up upload
    );
  }

  final List<Map<String, dynamic>> roles = [
    {'label': 'Salesman', 'selected': false},
    {'label': 'Sales Manager', 'selected': false},
    {'label': 'Branch Manager', 'selected': false},
    {'label': 'Call Center Team', 'selected': false},
  ];

  // void toggleRole(int index) {
  //   for (int i = 0; i < jobRollsList.length; i++) {
  //     jobRollsList[i].isJobRollSelected =
  //         (i == index); // Select only the clicked role
  //   }
  //   notifyListeners(); // Notify UI to update
  // }

  void toggleRole(int index) {
    if (index >= 0 && index < jobRollsList.length) {
      jobRollsList[index].isJobRollSelected =
          !jobRollsList[index].isJobRollSelected;
      notifyListeners();
    }
  }

  ///fetch Complaint

  List<ComplaintModel> complaintCategoryList = [];

  Future<void> getComplaintCategory() async {
    db
        .collection("COMPLAINT_CATEGORY")
        .orderBy("ADDED_DATE", descending: true)
        .get()
        .then(
      (value) {
        if (value.docs.isNotEmpty) {
          complaintCategoryList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> complaint = element.data();
            complaintCategoryList.add(ComplaintModel(
                element.id, complaint["COMPLAINT"].toString() ?? "", false));
          }
          notifyListeners();
        }
      },
    );
  }

  String selectedComplaint = "";

  TextEditingController briefTheComplaintCT = TextEditingController();
  TextEditingController customerMessageForServiceRequestCT =
      TextEditingController();
  String selectedComplaintForComplaintForm = '';

  void complaintSelection(String complaint) {
    selectedComplaintForComplaintForm = complaint;
    notifyListeners();
  }

  bool submitServiceRequestloader = false;

  Future<TicketResult> submitServiceRequest(
      BuildContext context, String customerId) async {
    submitServiceRequestloader = true;
    notifyListeners();
    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);

    final selectedJobRoll = jobRollsList.firstWhere(
      (role) => role.isJobRollSelected == true,
      orElse: () => JobRolls(
          isJobRollSelected: false, jobRollID: "", jobRollName: 'No Role'),
    );

    String selectedRole = selectedJobRoll.jobRollName; // Selected Role Name
    String selectedJobRollID = selectedJobRoll.jobRollID; // Selected Role ID

    // if (briefTheComplaintCT.text.isEmpty) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(content: Text("Brief the complaint is required.")),
    //   );
    //   return TicketResult(success: false, message: 'Failed to raise ticket: Complaint brief required');
    // }

    String key = DateTime.now().microsecondsSinceEpoch.toString();

    try {
      print(customerId);
      print(pro.selectedCustomerID);
      print("pro.selectedCustomerID");
      // Fetch customer details from Firestore
      DocumentSnapshot customerDoc =
          await db.collection("CUSTOMERS").doc(pro.selectedCustomerID).get();

      if (!customerDoc.exists) {
        return TicketResult(
            success: false, message: 'Customer not found in the database ssss');
      }

      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      // Retrieve forwarded user details from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      String forwardedById = prefs.getString('id') ?? 'Unknown';
      String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';
      String? type = prefs.getString('Designation');

      // -- Prefixes for search
      Set<String> prefixes = {};
      void addPrefixes(String str) {
        for (int i = 1; i <= str.length; i++) {
          prefixes.add(str.substring(0, i));
        }
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes((customerData['CUSTOMER_CODE'] ?? '').toString());
      addPrefixes(key.toLowerCase());
      addPrefixes(customerId.toLowerCase());

      final ticketData = {
        'ORDER_NUMBER': generateShortOrderNumber('SR'),
        'CUSTOMER_ID': customerData['CUSTOMER_ID'] ?? "",
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? '',
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'ADDED_BY_NAME': forwardedByName,
        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': forwardedById,
        'FORWARDED_BY_NAME': forwardedByName,
        // 'ISSUE': selectedComplaintForComplaintForm,
        'MAIN_ISSUE': selectedComplaintForComplaintForm,
        // 'SUB_ISSUE': _subComplaint,
        // 'SUB_DETAILS_ISSUE': _subDetailComplaint,
        'ROLE': selectedRole,
        'ASSIGNED_TO': selectedRole,
        'ASSIGNED_STAFF_ID': selectedAgents.map((a) => a.agentID).toList(),
        "ASSIGNED_STAFF_NAME": selectedAgents.map((a) => a.agentName).toList(),

        'COMPLAINT_BRIEF': briefTheComplaintCT.text,
        'CUSTOMER_MESSAGE': messageController.text,
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "SERVICE_REQUEST",
        "CUSTOMER_STATUS": "PENDING",
        "REQUEST_STATUS": "PENDING",
        'ADDED_ADMIN_TYPE': type,
        'SERVICE_REQUEST_ID': key,
        'LOCATION': customerData['LOCATION'] ?? '-',
        'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '-',
        'STREET_NAME': customerData['STREET_NAME'] ?? '-',
        'REGION_ID': customerData['REGION_ID'] ?? '-',
        'CALL_TYPE_STATUS': 'PENDING',
        'CALLED_STATUS': 'Pending',
        'DOC_ID': key,

        'SEARCHABLE_FIELD': prefixes.toList(),
        'SELECTED_CHANNEL': selectedActionLabel,
        'SERVICE_REQUEST_DATE': selectedServiceRequestDate,
        'EFFECTIVE_DATE': selectedServiceRequestDate,
      };

      // Handle image upload to Firebase Storage
      if (compressedImage != null) {
        ticketData['image'] = Blob(compressedImage!);
      }

      await db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));

      print("CUSTOMER_CARE_PENDING_TASKS");
      print(key);
      print(ticketData);
      db
          .collection("SERVICE_REQUEST")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));
// ✅ SPARE_PARTS sub-collection
      final sparePartsSnapshot = await db
          .collection("PRODUCT")
          .where("PRODUCT_CATEGORY_NAME", isEqualTo: "Spare Parts")
          .get();

      for (var doc in sparePartsSnapshot.docs) {
        Map<String, dynamic> productData =
            Map.from(doc.data() as Map<String, dynamic>)
              ..remove("PRODUCT_PRICE");

        await db
            .collection("SERVICE_REQUEST")
            .doc(key)
            .collection("SPARE_PARTS")
            .doc(doc.id)
            .set(productData);
      }
      db
          .collection("CUSTOMER_LOGS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));
      pro.fetchLastThreeActivityLogs(pro.selectedCustomerID);

      if (designationID == selectedJobRollID) {
        db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(key)
            .set(ticketData, SetOptions(merge: true));
      } else {
        db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(key)
            .set(ticketData, SetOptions(merge: true));
      }

      // Clear fields after submission
      clearServiceRequest();
      clearCustomerMessage();
      notifyListeners();

      // finish(context);

      return TicketResult(
          success: true, message: 'Service request added successfully');
    } catch (e) {
      return TicketResult(
          success: false, message: 'Failed to add service request ticket: $e');
    } finally {
      submitServiceRequestloader = false;
      notifyListeners();
    }
  }

  Future<void> fetchServiceRequestDataToEdit(String requestId) async {
    try {
      final doc = await db.collection("SERVICE_REQUEST").doc(requestId).get();
      if (!doc.exists) return;

      final data = doc.data() as Map<String, dynamic>;

      messageController.text = data['CUSTOMER_MESSAGE'] ?? '';
      briefTheComplaintCT.text = data['COMPLAINT_BRIEF'] ?? '';
      selectedComplaintForComplaintForm = data['MAIN_ISSUE'] ?? '';

      print('Service Request Data Loaded:');
      print('MAIN_ISSUE: ${data['MAIN_ISSUE']}');
      print(
          'selectedComplaintForComplaintForm: $selectedComplaintForComplaintForm');

      // Set selected job role
      final role = data['ROLE'] ?? '';
      for (var r in jobRollsList) {
        r.isJobRollSelected = r.jobRollName == role;
      }

      // Set assigned agents if needed
      final List assignedIds = data['ASSIGNED_STAFF_ID'] ?? [];
      // selectedAgents = allAgentsList.where((a) => assignedIds.contains(a.agentID)).toList();

      // Load the image if it exists
      if (data['image'] != null) {
        try {
          Blob imageBlob = data['image'] as Blob;
          selectedServiceImage = Uint8List.fromList(imageBlob.bytes);
          compressedImage =
              selectedServiceImage; // Set compressed image as well
          print('Service request image loaded successfully');
        } catch (e) {
          print('Error loading service request image: $e');
          selectedServiceImage = null;
          compressedImage = null;
        }
      } else {
        selectedServiceImage = null;
        compressedImage = null;
        print('No image found for this service request');
      }

      notifyListeners();
    } catch (e) {
      debugPrint('Error loading service request for edit: $e');
    }
  }

  Future<TicketResult> updateServiceRequest(
      BuildContext context, String requestId, String customerId) async {
    print("Updating service request: $requestId");
    submitServiceRequestloader = true;
    notifyListeners();

    final pendingTasksProvider =
        Provider.of<PendingTasksProvider>(context, listen: false);
    final pendingTasksProviderNew =
        Provider.of<PendingTaskProviderNew>(context, listen: false);
    Provider.of<ActivityLogsProvider>(context, listen: false);

    final selectedJobRoll = jobRollsList.firstWhere(
      (role) => role.isJobRollSelected,
      orElse: () => JobRolls(
          isJobRollSelected: false, jobRollID: "", jobRollName: 'No Role'),
    );

    try {
      final doc = await db.collection("SERVICE_REQUEST").doc(requestId).get();
      final oldDocData = doc.data();

      final prefs = await SharedPreferences.getInstance();
      final ticketData = <String, Object?>{
        'ORDER_NUMBER':
            (oldDocData?['ORDER_NUMBER'] ?? generateShortOrderNumber('SR')),
        'CUSTOMER_ID': customerId,
        'EDITED_BY_NAME': prefs.getString('user_name') ?? 'Unknown',
        'EDITED_BY_DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'EDITED_BY_TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': prefs.getString('id') ?? 'Unknown',
        'FORWARDED_BY_NAME': prefs.getString('user_name') ?? 'Unknown',
        'MAIN_ISSUE': selectedComplaintForComplaintForm,
        'ROLE': selectedJobRoll.jobRollName,
        'ASSIGNED_TO': selectedJobRoll.jobRollName,
        'ASSIGNED_STAFF_ID': selectedAgents.map((a) => a.agentID).toList(),
        "ASSIGNED_STAFF_NAME": selectedAgents.map((a) => a.agentName).toList(),
        'COMPLAINT_BRIEF': briefTheComplaintCT.text,
        'CUSTOMER_MESSAGE': messageController.text,
        'UPDATED_AT': FieldValue.serverTimestamp(),
        'SERVICE_REQUEST_DATE': selectedServiceRequestDate,
        'EFFECTIVE_DATE': selectedServiceRequestDate,
      };

      // Add image if it exists (either existing or newly uploaded)
      if (compressedImage != null) {
        ticketData['image'] = Blob(compressedImage!);
        print('Image included in service request update');
      }

      // Perform Firestore writes in a batch for efficiency
      final batch = db.batch();

      // Always update these collections
      batch.set(db.collection("SERVICE_REQUEST").doc(requestId), ticketData,
          SetOptions(merge: true));
      batch.set(db.collection("CUSTOMER_LOGS").doc(requestId), ticketData,
          SetOptions(merge: true));

      print(" ");
      print(ticketData);

      if (prefs.getString('Designation_id') != selectedJobRoll.jobRollID) {
        // Different designation - move from pending to logs
        final pendingDoc = await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(requestId)
            .get();
        if (pendingDoc.exists) {
          final pendingData = pendingDoc.data() ?? <String, dynamic>{};
          // Merge ticketData with pendingData, ticketData takes precedence
          final mergedData = <String, Object?>{...pendingData, ...ticketData};
          batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(requestId),
              mergedData, SetOptions(merge: true));
          batch.delete(
              db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(requestId));
        } else {
          batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(requestId),
              ticketData, SetOptions(merge: true));
        }
      } else {
        // Same designation - update both pending tasks and logs
        // Check if document exists in CUSTOMER_CARE_LOGS and merge with existing data
        final existingLogsDoc =
            await db.collection("CUSTOMER_CARE_LOGS").doc(requestId).get();

        print(
            "🔍 Checking CUSTOMER_CARE_LOGS document: exists=${existingLogsDoc.exists}");

        if (existingLogsDoc.exists) {
          final existingData = existingLogsDoc.data() ?? <String, dynamic>{};
          print(
              "📋 Existing CUSTOMER_CARE_LOGS data keys: ${existingData.keys.toList()}");
          // Merge existing data with ticketData, ticketData takes precedence for updates
          final mergedLogsData = <String, Object?>{
            ...existingData,
            ...ticketData
          };
          print("📝 Merged data keys: ${mergedLogsData.keys.toList()}");
          print(
              "📝 Merged EDITED_BY_NAME: ${mergedLogsData['EDITED_BY_NAME']}");
          print(
              "📝 Merged COMPLAINT_BRIEF: ${mergedLogsData['COMPLAINT_BRIEF']}");
          batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(requestId),
              mergedLogsData, SetOptions(merge: true));
        } else {
          print(
              "📝 Document doesn't exist in CUSTOMER_CARE_LOGS, creating new");
          batch.set(db.collection("CUSTOMER_CARE_LOGS").doc(requestId),
              ticketData, SetOptions(merge: true));
        }

        batch.set(db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(requestId),
            ticketData, SetOptions(merge: true));
      }

      await batch.commit();

      // Debug: Verify what was written to CUSTOMER_CARE_LOGS
      final verifyDoc =
          await db.collection("CUSTOMER_CARE_LOGS").doc(requestId).get();
      if (verifyDoc.exists) {
        print("✅ CUSTOMER_CARE_LOGS updated successfully:");
        print(verifyDoc.data());
      } else {
        print("⚠️ CUSTOMER_CARE_LOGS document not found after update");
      }

      print(selectedCategory);
      print("selectedCategory");
      await pendingTasksProvider.fetchInitalPendingTasks(
          pendingTasksProviderNew.selectedCategory, context);

      clearCustomerMessage();
      notifyListeners();
      print("hrere reahced");
      return TicketResult(
          success: true, message: 'Service request updated successfully');
    } catch (e) {
      print("Error updating service request: $e");
      return TicketResult(success: false, message: 'Failed to update: $e');
    } finally {
      submitServiceRequestloader = false;
      notifyListeners();
    }
  }

  void clearServiceRequest() {
    selectedComplaint = "";
    selectedComplaintForComplaintForm = "";
    briefTheComplaintCT.clear();
    customerMessageForServiceRequestCT.clear();
    selectedServiceImage = null;
    compressedImage = null;

    for (var role in jobRollsList) {
      role.isJobRollSelected = false;
    }
    _chosenComplaint = null;
    _selectedSubOption = null;
    _selectedSubOptionDetails.clear();
    selectedSubOptionDetails.clear();
    _bottleQuantity = 0;
    _otherComplaintText = '';
    _error = null;
    otherComplaintController.clear();
    briefForTicketsController.clear();
    selectedTicetImage = null;
    selectedAgents.clear();
    selectedAll = false;
    // messageController.clear();
    notifyListeners();
  }

  bool isLoadingJobRoles = false;
  bool hasError = false;
  List<JobRolls> jobRollsList = [];
  List<JobRolls> fetchPhoneOrderJobRolesList = [];
  List<JobRolls> fetchReturnJobRolesList = [];
  List<JobRolls> fetchShiftLocationJobRolesList = [];
  String? errorMessageNew;

  // Future<void> fetchJobRoles() async {
  //   try {
  //     // Set loading state
  //     isLoadingJobRoles = true;
  //     hasError = false;
  //     errorMessageNew = null;
  //     notifyListeners();
  //
  //     // Fetch data from Firestore
  //     final QuerySnapshot snapshot = await db.collection("JOBROLLS").get();
  //     jobRollsList.clear();
  //
  //     if (snapshot.docs.isNotEmpty) {
  //       for (var doc in snapshot.docs) {
  //         final data = doc.data() as Map<String, dynamic>;
  //         if (data['JOBROLL_TITLE'] != null) {
  //           // Create JobRolls object and add it to the list
  //           JobRolls jobRoll = JobRolls(
  //             isJobRollSelected: false,
  //             jobRollID: data['JOBROLL_ID'].toString(),
  //             jobRollName: data['JOBROLL_TITLE'].toString(),
  //           );
  //           jobRollsList.add(jobRoll);
  //         }
  //       }
  //       print('Fetched ${jobRollsList.length} job roles');
  //     } else {
  //       print('No job roles found in Firestore');
  //     }
  //   } catch (e) {
  //     print('Error fetching job roles: $e');
  //     jobRollsList = [];
  //     hasError = true;
  //     errorMessage = e.toString();
  //   } finally {
  //     // Reset loading state
  //     isLoadingJobRoles = false;
  //     notifyListeners();
  //   }
  // }
  Future<void> fetchJobRoles() async {
    try {
      // Set loading state
      isLoadingJobRoles = true;
      hasError = false;
      errorMessageNew = null;
      notifyListeners();

      // Fetch data from Firestore
      final QuerySnapshot snapshot = await db.collection("JOBROLLS").get();
      jobRollsList.clear();

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          if (data['JOBROLL_TITLE'] != null) {
            String jobRollTitle = data['JOBROLL_TITLE'].toString();
            // Filter for only Sales Manager and Customer Care
            if (jobRollTitle == "Sales Manager" ||
                jobRollTitle == "Customer Care") {
              JobRolls jobRoll = JobRolls(
                isJobRollSelected: false,
                jobRollID: data['JOBROLL_ID'].toString(),
                jobRollName: jobRollTitle,
              );
              jobRollsList.add(jobRoll);
            }
          }
        }
        jobRollsList.forEach((e) {
          print(e.jobRollName);
        });
        print('Fetched ${jobRollsList} job roles');
      } else {
        print('No job roles found in Firestore');
      }
    } catch (e) {
      print('Error fetching job roles: $e');
      jobRollsList = [];
      hasError = true;
      errorMessage = e.toString();
    } finally {
      // Reset loading state
      isLoadingJobRoles = false;
      notifyListeners();
    }
  }

  Future<void> fetchJobRolesForNewConnection() async {
    try {
      // Set loading state
      isLoadingJobRoles = true;
      hasError = false;
      errorMessageNew = null;
      notifyListeners();

      // Fetch data from Firestore
      final snapshot = await db.collection("JOBROLLS").where("JOBROLL_TITLE",
          whereIn: ["Sales Manager", "Sales Executive", "Customer Care"]).get();

      jobRollsList = snapshot.docs.map((doc) {
        final data = doc.data();

        return JobRolls(
          isJobRollSelected: false,
          jobRollID: data['JOBROLL_ID']?.toString() ?? '',
          jobRollName: data['JOBROLL_TITLE']?.toString() ?? '',
        );
      }).toList();

      // Clear route selection
      selectedPhoneOrderRouteId = null;

      // Manually add "Route" to jobRollsList
      JobRolls routeJobRole = JobRolls(
        isJobRollSelected: false,
        jobRollID: '123456789',
        jobRollName: "Route",
      );
      jobRollsList.insert(0, routeJobRole);

      // jobRollsList.forEach((e) {
      //   print(e.jobRollName);
      // });
      print('Fetched ${jobRollsList} job roles');
    } catch (e) {
      print('Error fetching job roles: $e');
      jobRollsList = [];
      hasError = true;
      errorMessage = e.toString();
    } finally {
      // Reset loading state
      isLoadingJobRoles = false;
      notifyListeners();
    }
  }

  Future<void> fetchPhoneOrderJobRoles() async {
    try {
      if(isLoadingJobRoles)return;
      // Set loading state
      isLoadingJobRoles = true;
      hasError = false;
      errorMessageNew = null;
      notifyListeners();

      fetchPhoneOrderJobRolesList.clear();
      notifyListeners();

      // Manually add job role
      JobRolls manualJobRole = JobRolls(
        isJobRollSelected: false,
        jobRollID: '123456789',
        jobRollName: "Route",
      );
      fetchPhoneOrderJobRolesList.add(manualJobRole);

      // Fetch data from Firestore
      final QuerySnapshot snapshot = await db.collection("JOBROLLS").get();

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          if (data['JOBROLL_TITLE'] != null) {
            String jobRollTitle = data['JOBROLL_TITLE'].toString();
            // Filter for only "Customer Care"
            if (jobRollTitle == "Customer Care" ||
                jobRollTitle == "Sales Executive" ||
                jobRollTitle == "Sales Manager") {
              JobRolls jobRoll = JobRolls(
                isJobRollSelected: false,
                jobRollID: data['JOBROLL_ID'].toString(),
                jobRollName: jobRollTitle,
              );
              fetchPhoneOrderJobRolesList.add(jobRoll);
              print(fetchPhoneOrderJobRolesList.map((e) => e.jobRollID));
              print("fetchPhoneOrderJobRolesList.map((e) => e.jobRollID)");
            }
          }
        }
        print(
            'Fetched ${fetchPhoneOrderJobRolesList.first.jobRollName} job roles');
      } else {
        print('No job roles found in Firestore');
      }
    } catch (e) {
      print('Error fetching job roles: $e');
      jobRollsList = [];
      hasError = true;
      errorMessage = e.toString();
    } finally {
      isLoadingJobRoles = false;
      notifyListeners();
    }
  }

  Future<void> fetchReturnJobRoles() async {
    try {
      // Set loading state
      isLoadingJobRoles = true;
      hasError = false;
      errorMessageNew = null;
      notifyListeners();

      fetchReturnJobRolesList.clear();
      notifyListeners();

      // Manually add job role
      JobRolls manualJobRole = JobRolls(
        isJobRollSelected: false,
        jobRollID: '123456789',
        jobRollName: "Route",
      );
      fetchReturnJobRolesList.add(manualJobRole);

      // Fetch data from Firestore
      final QuerySnapshot snapshot = await db.collection("JOBROLLS").get();

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          if (data['JOBROLL_TITLE'] != null) {
            String jobRollTitle = data['JOBROLL_TITLE'].toString();
            // Filter for only "Customer Care"
            if (jobRollTitle == "Customer Care"
                ||
                jobRollTitle == "Sales Executive"
            ) {
              // jobRollTitle == "Sales Executive") {
              JobRolls jobRoll = JobRolls(
                isJobRollSelected: false,
                jobRollID: data['JOBROLL_ID'].toString(),
                jobRollName: jobRollTitle,
              );
              fetchReturnJobRolesList.add(jobRoll);
            }
          }
        }
        print('Fetched ${fetchReturnJobRolesList.first.jobRollName} job roles');
      } else {
        print('No job roles found in Firestore');
      }
    } catch (e) {
      print('Error fetching job roles: $e');
      jobRollsList = [];
      hasError = true;
      errorMessage = e.toString();
    } finally {
      isLoadingJobRoles = false;
      notifyListeners();
    }
  }

  Future<void> fetchShiftLocationJobRoles() async {
    try {
      // Set loading state
      isLoadingJobRoles = true;
      hasError = false;
      errorMessageNew = null;
      notifyListeners();

      fetchShiftLocationJobRolesList.clear();
      notifyListeners();

      // Manually add job role
      JobRolls manualJobRole = JobRolls(
        isJobRollSelected: false,
        jobRollID: '123456789',
        jobRollName: "Route",
      );
      fetchShiftLocationJobRolesList.add(manualJobRole);

      // Fetch data from Firestore
      final QuerySnapshot snapshot = await db.collection("JOBROLLS").get();

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          if (data['JOBROLL_TITLE'] != null) {
            String jobRollTitle = data['JOBROLL_TITLE'].toString();
            // Filter for only "Customer Care"
            if (jobRollTitle == "Customer Care" ||
                jobRollTitle == "Sales Manager") {
              JobRolls jobRoll = JobRolls(
                isJobRollSelected: false,
                jobRollID: data['JOBROLL_ID'].toString(),
                jobRollName: jobRollTitle,
              );
              fetchShiftLocationJobRolesList.add(jobRoll);
            }
          }
        }
        print('Fetched ${fetchShiftLocationJobRolesList.map(
          (e) => e.jobRollName,
        )} job roles');
      } else {
        print('No job roles found in Firestore');
      }
    } catch (e) {
      print('Error fetching job roles: $e');
      fetchShiftLocationJobRolesList = [];
      hasError = true;
      errorMessage = e.toString();
    } finally {
      isLoadingJobRoles = false;
      notifyListeners();
    }
  }

  List<JobRolls> fetchOtherCallJobRolesList = [];

  Future<void> fetchOtherCallJobRoles() async {
    try {
      // Set loading state
      isLoadingJobRoles = true;
      hasError = false;
      errorMessageNew = null;
      notifyListeners();

      fetchOtherCallJobRolesList.clear();
      notifyListeners();

      // Manually add job role
      JobRolls manualJobRole = JobRolls(
        isJobRollSelected: false,
        jobRollID: '123456789',
        jobRollName: "Route",
      );
      fetchOtherCallJobRolesList.add(manualJobRole);

      // Fetch data from Firestore
      final QuerySnapshot snapshot = await db.collection("JOBROLLS").get();

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;

          if (data['JOBROLL_TITLE'] != null) {
            String jobRollTitle = data['JOBROLL_TITLE'].toString();
            // Filter for only "Customer Care"
            if (jobRollTitle == "Customer Care" ||
                jobRollTitle == "Sales Manager") {
              JobRolls jobRoll = JobRolls(
                isJobRollSelected: false,
                jobRollID: data['JOBROLL_ID'].toString(),
                jobRollName: jobRollTitle,
              );
              fetchOtherCallJobRolesList.add(jobRoll);
            }
          }
        }
        print(
            'Fetched ${fetchOtherCallJobRolesList.first.jobRollName} job roles');
      } else {
        print('No job roles found in Firestore');
      }
    } catch (e) {
      print('Error fetching job roles: $e');
      fetchOtherCallJobRolesList = [];
      hasError = true;
      errorMessage = e.toString();
    } finally {
      isLoadingJobRoles = false;
      notifyListeners();
    }
  }

  List<JobRolls> fetchRaiseTicketJobRolesList = [];

  Future<void> fetchRaiseTicketJobRoles() async {
    try {
      // Set loading state
      isLoadingJobRoles = true;
      hasError = false;
      errorMessageNew = null;
      notifyListeners();

      fetchRaiseTicketJobRolesList.clear();
      notifyListeners();

      // Manually add job role
      JobRolls manualJobRole = JobRolls(
        isJobRollSelected: false,
        jobRollID: '123456789',
        jobRollName: "Route",
      );
      fetchRaiseTicketJobRolesList.add(manualJobRole);

      // Fetch data from Firestore
      final QuerySnapshot snapshot = await db.collection("JOBROLLS").get();

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;

          if (data['JOBROLL_TITLE'] != null) {
            String jobRollTitle = data['JOBROLL_TITLE'].toString();
            // Filter for only "Customer Care"
            if (jobRollTitle == "Customer Care" ||
                jobRollTitle == "Sales Manager" ||
                jobRollTitle == "Sales Executive") {
              JobRolls jobRoll = JobRolls(
                isJobRollSelected: false,
                jobRollID: data['JOBROLL_ID'].toString(),
                jobRollName: jobRollTitle,
              );
              fetchRaiseTicketJobRolesList.add(jobRoll);
            }
          }
        }
        print(
            'Fetched ${fetchRaiseTicketJobRolesList.first.jobRollName} job roles');
      } else {
        print('No job roles found in Firestore');
      }
    } catch (e) {
      print('Error fetching job roles: $e');
      fetchRaiseTicketJobRolesList = [];
      hasError = true;
      errorMessage = e.toString();
    } finally {
      isLoadingJobRoles = false;
      notifyListeners();
    }
  }

  // Add these properties for pagination
  static const int itemsPerPage = 5;
  int _currentPage = 1;
  int _totalItems = 0;

  // Add these properties for date filtering
  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;
  DateTime? _selectedWeekStart;
  DateTime? _selectedMonth;

  // Getters
  int get currentPage => _currentPage;

  int get totalPages => (_totalItems / itemsPerPage).ceil();

  int get startIndex => (_currentPage - 1) * itemsPerPage;

  int get endIndex => startIndex + itemsPerPage;

  DateTime? get selectedFromDate => _selectedFromDate;

  DateTime? get selectedToDate => _selectedToDate;

  DateTime? get selectedWeekStart => _selectedWeekStart;

  DateTime? get selectedMonth => _selectedMonth;

  // Pagination methods
  void nextPage() {
    if (_currentPage < totalPages) {
      _currentPage++;
      notifyListeners();
    }
  }

  void previousPage() {
    if (_currentPage > 1) {
      _currentPage--;
      notifyListeners();
    }
  }

  void setTotalItems(int count) {
    _totalItems = count;
    notifyListeners();
  }

  // Date filter methods
  void setFromDate(DateTime? date) {
    _selectedFromDate = date;
    notifyListeners();
  }

  void setToDate(DateTime? date) {
    _selectedToDate = date;
    notifyListeners();
  }

  void clearDateFilters() {
    _selectedFromDate = null;
    _selectedToDate = null;
    _selectedWeekStart = null;
    _selectedMonth = null;
    notifyListeners();
  }

  void setActiveCusJoinedAllDate(dynamic args) {
    _selectedFromDate = args.value.startDate;
    if (args.value.endDate == null) {
      _selectedToDate = args.value.startDate;
    } else {
      _selectedToDate = args.value.endDate;
    }

    notifyListeners();
  }

  void setActiveCusJoinedAllDateClear() {
    _selectedFromDate = null;
    _selectedToDate = null;
    notifyListeners();
  }

  bool isDateInRange(DateTime date) {
    if (_selectedFromDate != null && _selectedToDate != null) {
      return date.isAfter(_selectedFromDate!.subtract(Duration(days: 1))) &&
          date.isBefore(_selectedToDate!.add(Duration(days: 1)));
    }
    // if (fromDate != null && toDate != null) {
    //   return date.isAfter(fromDate!.subtract(Duration(days: 1))) &&
    //       date.isBefore(toDate!.add(Duration(days: 1)));
    // }

    return true;
  }

  List<CustomerDetails> getFilteredCustomers(List<CustomerDetails> filtered) {
    if (filtered.isEmpty) {
      filtered = List<CustomerDetails>.from(_allCustomers);
    }

    // Apply date filter
    filtered = filtered
        .where((customer) => isDateInRange(customer.addedDate))
        .toList();

    // Apply region filter
    if (selectedCustomerRegion.isNotEmpty &&
        selectedCustomerRegion != "Select Region") {
      filtered = filtered
          .where((customer) => customer.region == selectedCustomerRegion)
          .toList();
    }

    // Apply route filter
    if (selectedCustomerRoute.isNotEmpty &&
        selectedCustomerRoute != "Select Route") {
      filtered = filtered
          .where((customer) => customer.routeNumber == selectedCustomerRoute)
          .toList();
    }

    // Apply status filter
    if (_selectedStatusForFilterActiveCustomer != null &&
        _selectedStatusForFilterActiveCustomer != 'Selected Status') {
      filtered = filtered
          .where((customer) =>
              customer.status == _selectedStatusForFilterActiveCustomer)
          .toList();
    }

    // Apply search filter if exists
    if (_searchQuery != null && _searchQuery!.isNotEmpty) {
      final query = _searchQuery!.toLowerCase();
      filtered = filtered
          .where((customer) =>
              customer.customerName.toLowerCase().contains(query) ||
              customer.customerId.toLowerCase().contains(query))
          .toList();
    }

    // setTotalItems(filtered.length);
    _totalItems = filtered.length;

    // Apply pagination
    final start = startIndex;
    final end = endIndex > filtered.length ? filtered.length : endIndex;
    // return filtered.sublist(start, end);
    return filtered;
  }

  Future<void> getCustomerData() async {
    try {
      _isLoading = true;
      notifyListeners();

      var snapshot = await db
          .collection("CUSTOMERS") //.collection("customers_test")
          // .where("CUSTOMER_STATUS", isEqualTo: "ACTIVE")
          .get();

      _allCustomers.clear();
      customerList.clear();

      if (snapshot.docs.isNotEmpty) {
        for (var doc in snapshot.docs) {
          Map<String, dynamic> data = doc.data();
          List<dynamic> mobilenumbers = [];
          if (data['CUSTOMER_PHONE_NUMBERS'] is String) {
            mobilenumbers.add(data['CUSTOMER_PHONE_NUMBERS']);
          } else if (data['CUSTOMER_PHONE_NUMBERS'] is List) {
            mobilenumbers = data['CUSTOMER_PHONE_NUMBERS'];
          }
          List<dynamic> whatsapp = [];
          if (data['WHATSAPP_NUMBER'] is String) {
            whatsapp.add(data['WHATSAPP_NUMBER']);
          } else if (data['WHATSAPP_NUMBER'] is List) {
            whatsapp = data['WHATSAPP_NUMBER'];
          }

          int weekly_consumption = 0;
          if (data['WEEKLY_CONSUMPTION'] != "" &&
              data['WEEKLY_CONSUMPTION'] != null) {
            weekly_consumption =
                int.tryParse(data['WEEKLY_CONSUMPTION'].toString()) ?? 0;
          }
          int current_weekly_consumption = 0;
          if (data['CURRENT_WEEKLY_CONSUMPTION'] != "" &&
              data['CURRENT_WEEKLY_CONSUMPTION'] != null) {
            current_weekly_consumption =
                int.tryParse(data['CURRENT_WEEKLY_CONSUMPTION'].toString()) ??
                    0;
          }
          int dispenser_count = 0;
          if (data['NUMBER_OF_DISPENSER'] != "" &&
              data['NUMBER_OF_DISPENSER'] != null) {
            dispenser_count =
                int.tryParse(data['NUMBER_OF_DISPENSER'].toString()) ?? 0;
          }

          CustomerDetails customer = CustomerDetails(
            slNO: 0,
            customerId: doc.id,
            customerName: data['CUSTOMER_NAME'] ?? '',
            region: data['REGION'] ?? '',
            routeNumber: data['ROUTE_NUMBER'] ?? '',
            location: data['LOCATION'] ?? '',
            streetName: data['STREET_NAME'] ?? '',
            mainRoad: data['MAIN_ROAD'] ?? '',
            mobileNumbers: mobilenumbers,
            whatsappNumber: whatsapp,
            //data['WHATSAPP_NUMBER'] ?? '',
            buildingName: data['BUILDING_NAME'] ?? '',
            buildingNumber: data['BUILDING_NUMBER'] ?? '',
            floor: data['FLOOR'] ?? '',
            roomNumber: data['ROOM_NUMBER'] ?? '',
            email: data['EMAIL_ID'] ?? '',
            currentSupplier: data['CURRENT_SUPPLIER'] ?? '',
            // weeklyConsumption: int.tryParse(data['WEEKLY_CONSUMPTION'].toString()?? '0') ?? 0,
            weeklyConsumption: weekly_consumption,
            currentWeeklyConsumption: current_weekly_consumption,
            // currentWeeklyConsumption: int.tryParse(data['CURRENT_WEEKLY_CONSUMPTION'].toString()?? '0') ?? 0,
            bottlePrice:
                double.tryParse(data['BOTTLE_PRICE']?.toString() ?? '0') ?? 0.0,
            numberOfDispensers: dispenser_count,
            landMark: data['LAND_MARK'] ?? '',
            remark: data['REMARKS'] ?? '',
            isBachelor: data['BACHELOR'] == 'YES',
            isExistingCustomer: data['EXISTING_CUSTOMER'] == 'YES',
            doNotDisturb: data['DND_STATUS'] == 'YES',
            addedDate:
                (data['ADDED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
            buildingLocation: data['BUILDING_LOCATION'] ?? '',
            customerType: data['CUSTOMER_CATEGORY'] ?? '',
            status: data['CUSTOMER_STATUS'] ?? '',
            addedAdminType: data['ADDED_ADMIN_TYPE'] ?? '',
            serviceDay: data['DELIVERY_DAY'] is List
                ? data['DELIVERY_DAY']
                : (data['DELIVERY_DAY'] != null ? [data['DELIVERY_DAY']] : []),
            mobilenumber: data['CUSTOMER_PHONE']?.toString() ?? '',
            dsrBottleCount: _toInt(data['DSR_BOTTLES']),
            followUpDate: (data['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ??
                DateTime.now(),
            enquiryDate: (data['ENQUIRY_DATE'] as Timestamp?)?.toDate() ??
                DateTime.now(),
            customerCode: data['CUSTOMER_CODE']?.toString() ?? '',
          );
          _allCustomers.add(customer);
          // customerList.add(customer);
        }
        print('Fetched ${customerList.length} customers');
      }
    } catch (e) {
      print('Error fetching customer data: $e');
      _allCustomers.clear();
      customerList.clear();
    } finally {
      _isLoading = false;
      // print("Customer data fetched" + customerList.toString());
      notifyListeners();
    }
  }

  void searchCustomer(String query) {
    print("1111111111111 $query");
    print("customerList.length = ${customerList.length}");
    if (query.isEmpty) {
      customerList = List.from(_allCustomers);
    } else {
      customerList = _allCustomers.where((customer) {
        final customerName = customer.customerName.toLowerCase();
        final customerId = customer.customerId.toLowerCase();
        final searchLower = query.toLowerCase();

        return customerName.contains(searchLower) ||
            customerId.contains(searchLower);
      }).toList();
    }
    notifyListeners();
  }

  ///*******************************************************///
  int customerPageSize = 10;
  DocumentSnapshot? customerLastDocument;
  List<List<DocumentSnapshot>> customerPages = [];
  int customerCurrentPageIndex = -1;
  bool isLoadingCustomer = false;
  int customerDocCount = 0;

  // List<CustomerDetails> customerList = [];
  List<CustomerDetails> completeCustomerList = [];
  TextEditingController searchCustomerCtrl = TextEditingController();

  List<CustomerDetails> _allCustomers = []; // Store all customers
  List<CustomerDetails> customerList = []; // Store filtered customers
  int get totalCustomers => customerList.length;

  int activeCustomers = 0;
  int onVacationCustomers = 0;
  int notActiveCustomers = 0;
  int deactivatedCustomers = 0;

  // int get activeCustomers =>
  //     customerList.where((c) => c.status == 'ACTIVE').length;
  //
  // int get onVacationCustomers =>
  //     customerList.where((c) => c.status == 'ON_VACATION').length;
  //
  // int get notActiveCustomers =>
  //     customerList.where((c) => c.status == 'IN_ACTIVE').length;
  //
  // int get deactivatedCustomers =>
  //     customerList.where((c) => c.status == 'DEACTIVATED').length;

  // List<ActivityModel> filterActivityList = [];

  bool isActiveCustomerFilterBool = false;

  Future<void> fetchInitialCustomers() async {
    _isLoading = true;
    notifyListeners();

    String? selectedStatus;
    print(_selectedStatusForFilterActiveCustomer.toString());
    print('_selectedStatusForFilterActiveCustomer');
    switch (_selectedStatusForFilterActiveCustomer) {
      case 'ACTIVE':
        selectedStatus = 'ACTIVE';
        break;
      case 'INACTIVE':
        selectedStatus = 'INACTIVE';
        break;
      case 'ON VACATION':
        selectedStatus = 'VACATION';
        break;
      default:
        selectedStatus = 'ACTIVE';
        break;
    }
    try {
      // Check if we have a search query - use Algolia search
      final query = _searchQuery?.toLowerCase().trim() ?? '';

      if (query.isNotEmpty) {
        print("Using Algolia search for query: $_searchQuery");
        await _fetchCustomersWithAlgoliaSearch(query, selectedStatus);
        isActiveCustomerFilterBool = true;
      } else {
        // Use regular Firestore query when no search query
        await _fetchCustomersWithFirestore(selectedStatus);
      }

      await _fetchFilteredCounts();
    } catch (e) {
      print("Error fetching initial customers: $e");
      _allCustomers.clear();
      customerList.clear();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _fetchCustomersWithAlgoliaSearch(
      String query, String? selectedStatus) async {
    try {
      List<Customer> results = [];

      // Strategy 1: Try searching by name first (most common case)
      results = await searchCustomers(nameQuery: query);

      if (results.isEmpty) {
        // Strategy 2: If no results by name, try searching by customer ID
        results = await searchCustomers(customerIdQuery: query);
      }

      if (results.isEmpty) {
        // Strategy 3: If still no results, try searching by phone
        results = await searchCustomers(phoneQuery: query);
      }

      if (results.isEmpty) {
        // Strategy 4: If still no results, try searching by place/location
        results = await searchCustomers(placeQuery: query);
      }

      if (results.isEmpty) {
        // Strategy 5: If still no results, try searching by building
        results = await searchCustomers(buildingQuery: query);
      }

      if (results.isNotEmpty) {
        // Convert Customer objects to CustomerDetails objects
        _allCustomers.clear();
        customerList.clear();

        for (int i = 0; i < results.length; i++) {
          Customer customer = results[i];
          final customerDetails = CustomerDetails(
            slNO: i + 1,
            customerId: customer.id,
            customerCode: customer.customerCode ?? '',
            customerName: customer.customerName ?? '',
            region: customer.region ?? '',
            routeNumber: customer.route_number ?? '',
            location: customer.location ?? '',
            streetName: customer.streetName ?? '',
            mainRoad: customer.mainRoad ?? '',
            mobileNumbers:
                customer.customerPhone != null ? [customer.customerPhone!] : [],
            whatsappNumber: customer.custWhatsppNumber != null
                ? [customer.custWhatsppNumber!]
                : [],
            buildingName: customer.buildingName ?? '',
            buildingNumber: customer.building_numbert ?? '',
            floor: customer.floor ?? '',
            roomNumber: customer.roomNumber ?? '',
            email: customer.email ?? '',
            currentSupplier: '',
            weeklyConsumption:
                int.tryParse(customer.weekly_consumption ?? '0') ?? 0,
            currentWeeklyConsumption: 0,
            bottlePrice: customer.customer_price ?? 0.0,
            numberOfDispensers: 0,
            landMark: customer.landMark ?? '',
            remark: '',
            isBachelor: false,
            isExistingCustomer: true,
            doNotDisturb: false,
            addedDate: DateTime.now(),
            buildingLocation: '',
            customerType: customer.customer_category ?? '',
            status: selectedStatus ?? 'ACTIVE',
            addedAdminType: '',
            serviceDay: customer.deliveryDay ?? [],
            mobilenumber: customer.customerPhone ?? '',
            dsrBottleCount: 0,
            followUpDate: DateTime.now(),
            enquiryDate: DateTime.now(),
          );

          _allCustomers.add(customerDetails);
          customerList.add(customerDetails);
        }

        // Create mock pages for pagination compatibility
        customerPages = [
          results
              .map((customer) => _createMockDocumentSnapshot(customer))
              .toList()
        ];
        customerCurrentPageIndex = 0;
        customerDocCount = results.length;

        print('Processed ${customerList.length} customers from Algolia search');
        print(customerPages);
      } else {
        _allCustomers.clear();
        customerList.clear();
        customerDocCount = 0;
      }
    } catch (e) {
      print("Error in Algolia search: $e");
      // Fallback to Firestore search
      await _fetchCustomersWithFirestore(selectedStatus);
    }
  }

  // Helper method to create mock DocumentSnapshot from Customer object
  DocumentSnapshot _createMockDocumentSnapshot(Customer customer) {
    final data = {
      'CUSTOMER_ID': customer.id,
      'CUSTOMER_NAME': customer.customerName,
      'REGION': customer.region,
      'ROUTE_NUMBER': customer.route_number,
      'LOCATION': customer.location,
      'STREET_NAME': customer.streetName,
      'MAIN_ROAD': customer.mainRoad,
      'CUSTOMER_PHONE': customer.customerPhone,
      'WHATSAPP_NUMBER': customer.custWhatsppNumber,
      'BUILDING_NAME': customer.buildingName,
      'BUILDING_NUMBER': customer.building_numbert,
      'FLOOR': customer.floor,
      'ROOM_NUMBER': customer.roomNumber,
      'EMAIL': customer.email,
      'CURRENT_SUPPLIER': '',
      'WEEKLY_CONSUMPTION': customer.weekly_consumption,
      'CURRENT_WEEKLY_CONSUMPTION': 0,
      'BOTTLE_PRICE': customer.customer_price,
      'NUMBER_OF_DISPENSERS': 0,
      'LANDMARK': customer.landMark,
      'CUSTOMER_STATUS': customer.customer_status ?? 'ACTIVE',
      'ADDED_ADMIN_TYPE': '',
      'DELIVERY_DAY': customer.deliveryDay,
      'DSR_BOTTLES': 0,
      'FOLLOW_UP_DATE': DateTime.now(),
      'ENQUIRY_DATE': DateTime.now(),
      'ADDED_DATE': DateTime.now(),
    };
    return MockDocumentSnapshot(data);
  }

  Future<void> _fetchCustomersAtPageWithAlgolia(int pageIndex) async {
    try {
      final query = _searchQuery?.toLowerCase().trim() ?? '';
      List<Customer> results = [];

      // Use the same search strategy as in _fetchCustomersWithAlgoliaSearch
      // Strategy 1: Try searching by name first (most common case)
      results = await searchCustomers(nameQuery: query);

      if (results.isEmpty) {
        // Strategy 2: If no results by name, try searching by customer ID
        results = await searchCustomers(customerIdQuery: query);
      }

      if (results.isEmpty) {
        // Strategy 3: If still no results, try searching by phone
        results = await searchCustomers(phoneQuery: query);
      }

      if (results.isEmpty) {
        // Strategy 4: If still no results, try searching by place/location
        results = await searchCustomers(placeQuery: query);
      }

      if (results.isEmpty) {
        // Strategy 5: If still no results, try searching by building
        results = await searchCustomers(buildingQuery: query);
      }

      if (results.isNotEmpty) {
        // Convert Customer objects to CustomerDetails objects
        _allCustomers.clear();
        customerList.clear();

        final startIndex = pageIndex * customerPageSize;
        final endIndex =
            (startIndex + customerPageSize).clamp(0, results.length);
        final pageResults = results.sublist(startIndex, endIndex);

        for (int i = 0; i < pageResults.length; i++) {
          Customer customer = pageResults[i];
          final index = startIndex + i;
          final customerDetails = CustomerDetails(
            slNO: index + 1,
            customerId: customer.id,
            customerCode: customer.customerCode ?? '',
            customerName: customer.customerName ?? '',
            region: customer.region ?? '',
            routeNumber: customer.route_number ?? '',
            location: customer.location ?? '',
            streetName: customer.streetName ?? '',
            mainRoad: customer.mainRoad ?? '',
            mobileNumbers:
                customer.customerPhone != null ? [customer.customerPhone!] : [],
            whatsappNumber: customer.custWhatsppNumber != null
                ? [customer.custWhatsppNumber!]
                : [],
            buildingName: customer.buildingName ?? '',
            buildingNumber: customer.building_numbert ?? '',
            floor: customer.floor ?? '',
            roomNumber: customer.roomNumber ?? '',
            email: customer.email ?? '',
            currentSupplier: '',
            weeklyConsumption:
                int.tryParse(customer.weekly_consumption ?? '0') ?? 0,
            currentWeeklyConsumption: 0,
            bottlePrice: customer.customer_price ?? 0.0,
            numberOfDispensers: 0,
            landMark: customer.landMark ?? '',
            remark: '',
            isBachelor: false,
            isExistingCustomer: true,
            doNotDisturb: false,
            addedDate: DateTime.now(),
            buildingLocation: '',
            customerType: customer.customer_category ?? '',
            status: 'ACTIVE',
            addedAdminType: '',
            serviceDay: customer.deliveryDay ?? [],
            mobilenumber: customer.customerPhone ?? '',
            dsrBottleCount: 0,
            followUpDate: DateTime.now(),
            enquiryDate: DateTime.now(),
          );

          _allCustomers.add(customerDetails);
          customerList.add(customerDetails);
        }

        // Update pagination data
        if (pageIndex >= customerPages.length) {
          while (customerPages.length <= pageIndex) {
            customerPages.add([]);
          }
        }

        customerPages[pageIndex] = pageResults
            .map((customer) => _createMockDocumentSnapshot(customer))
            .toList();
        customerCurrentPageIndex = pageIndex;

        print(
            'Algolia pagination returned ${pageResults.length} results for page $pageIndex');
      } else {
        _allCustomers.clear();
        customerList.clear();
      }
    } catch (e) {
      print("Error in Algolia pagination: $e");
      _allCustomers.clear();
      customerList.clear();
    }
  }

  Future<void> _fetchCustomersWithFirestore(String? selectedStatus) async {
    try {
      firestore.Query baseQuery = db
          .collection('CUSTOMERS')
          .where("CUSTOMER_STATUS", isNotEqualTo: "PENDING");

      if (selectedCustomerRegion.isNotEmpty &&
          selectedCustomerRegion != "Select Region") {
        baseQuery =
            baseQuery.where("REGION", isEqualTo: selectedCustomerRegion);
        isActiveCustomerFilterBool = true;
      }

      if (selectedCustomerRoute.isNotEmpty &&
          selectedCustomerRoute != "Select Route") {
        baseQuery =
            baseQuery.where("ROUTE_NUMBER", isEqualTo: selectedCustomerRoute);
        isActiveCustomerFilterBool = true;
      }

      print(
          "_selectedStatusForFilterActiveCustomer $_selectedStatusForFilterActiveCustomer");
      if (_selectedStatusForFilterActiveCustomer != null &&
          _selectedStatusForFilterActiveCustomer != 'Selected Status') {
        // baseQuery = baseQuery.where("CUSTOMER_STATUS", isEqualTo: _selectedStatusForFilterActiveCustomer);
        baseQuery =
            baseQuery.where("CUSTOMER_STATUS", isEqualTo: selectedStatus);
        isActiveCustomerFilterBool = true;
      }

      print(
          " selectedFromDate $selectedFromDate    selectedToDate $selectedToDate ");
      // Date filter
      if (selectedFromDate != null && selectedToDate != null) {
        baseQuery = baseQuery
            .where('ADDED_DATE', isGreaterThanOrEqualTo: selectedFromDate)
            .where('ADDED_DATE',
                isLessThanOrEqualTo: selectedToDate!.add(Duration(days: 1)));
        isActiveCustomerFilterBool = true;
      }

      ///for count status
      await _fetchFilteredCounts();

      firestore.Query dataQuery = baseQuery
          .orderBy("ADDED_DATE", descending: true)
          .limit(customerPageSize);

      final snapshot = await dataQuery.get();

      if (snapshot.docs.isNotEmpty) {
        customerPages = [snapshot.docs];
        customerCurrentPageIndex = 0;
        customerLastDocument = snapshot.docs.last;
        await _processCustomers(snapshot.docs, customerCurrentPageIndex);
      } else {
        _allCustomers.clear();
        customerList.clear();
      }

      final countSnap = await baseQuery.count().get();
      customerDocCount = countSnap.count ?? 0;
    } catch (e) {
      print("Error fetching initial customers: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchInitialCustomersBranchWise() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    String? selectedStatus;

    switch (_selectedStatusForFilterActiveCustomer) {
      case 'ACTIVE':
        selectedStatus = 'ACTIVE';
        break;
      case 'INACTIVE':
        selectedStatus = 'INACTIVE';

      case 'VACATION':
        selectedStatus = 'VACATION';
        break;
    }
    print(_selectedStatusForFilterActiveCustomer);
    print(selectedStatus);
    print('selectedStatus');

    try {
      // ðŸ”¹ Get counts first

      await _fetchFilteredCountsBranchWise();
      print(' WKFMLKRMFLKERMF ' + selectedStatus.toString());
      // ðŸ”¹ Base query (for branch)
      firestore.Query baseQuery = db
          .collection('CUSTOMERS')
          .where("REGION_ID", isEqualTo: regionID)
          .where("CUSTOMER_STATUS", isEqualTo: selectedStatus);
      print(' FKMRELKFNERLNF ');

      final query = _searchQuery?.toLowerCase().trim() ?? '';
      if (query.isNotEmpty) {
        print("dfsdfgdfghdfghfdghf $_searchQuery");
        baseQuery = baseQuery.where('SEARCHABLE_FIELD', arrayContains: query);
        isActiveCustomerFilterBool = true;
      }

      firestore.Query dataQuery = baseQuery
          .orderBy("ADDED_DATE", descending: true)
          .limit(customerPageSize);
      final snapshot = await dataQuery.get();

      if (snapshot.docs.isNotEmpty) {
        print(' LKFLKERFR ');

        customerPages = [snapshot.docs];
        customerCurrentPageIndex = 0;
        customerLastDocument = snapshot.docs.last;
        print(' LKFRKLFNRENFER ');

        await _processCustomers(snapshot.docs, customerCurrentPageIndex);
      } else {
        _allCustomers.clear();
        customerList.clear();
      }

      final countSnap = await baseQuery.count().get();
      customerDocCount = countSnap.count ?? 0;
    } catch (e) {
      print("Error fetching initial customers: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchInitialCustomersBranchWiseGM() async {
    _isLoading = true;
    notifyListeners();

    String? selectedStatus;

    switch (_selectedStatusForFilterActiveCustomer) {
      case 'ACTIVE':
        selectedStatus = 'ACTIVE';
        break;
      case 'INACTIVE':
        selectedStatus = 'INACTIVE';

      case 'VACATION':
        selectedStatus = 'VACATION';
        break;
    }
    print(_selectedStatusForFilterActiveCustomer);
    print(selectedStatus);
    print('selectedStatus');

    try {
      // ðŸ”¹ Get counts first

      await _fetchFilteredCountsBranchWiseGM();
      print(' WKFMLKRMFLKERMF ' + selectedStatus.toString());
      // ðŸ”¹ Base query (for branch)
      firestore.Query baseQuery = db
          .collection('CUSTOMERS')
          // .where("REGION_ID", isEqualTo: regionID)
          .where("CUSTOMER_STATUS", isEqualTo: selectedStatus);
      print(' FKMRELKFNERLNF ');

      final query = _searchQuery?.toLowerCase().trim() ?? '';
      if (query.isNotEmpty) {
        print("dfsdfgdfghdfghfdghf $_searchQuery");
        baseQuery = baseQuery.where('SEARCHABLE_FIELD', arrayContains: query);
        isActiveCustomerFilterBool = true;
      }

      firestore.Query dataQuery = baseQuery
          .orderBy("ADDED_DATE", descending: true)
          .limit(customerPageSize);
      final snapshot = await dataQuery.get();

      if (snapshot.docs.isNotEmpty) {
        print(' LKFLKERFR ');

        customerPages = [snapshot.docs];
        customerCurrentPageIndex = 0;
        customerLastDocument = snapshot.docs.last;
        print(' LKFRKLFNRENFER ');

        await _processCustomers(snapshot.docs, customerCurrentPageIndex);
      } else {
        _allCustomers.clear();
        customerList.clear();
      }

      final countSnap = await baseQuery.count().get();
      customerDocCount = countSnap.count ?? 0;
    } catch (e) {
      print("Error fetching initial customers: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _fetchFilteredCountsBranchWise() async {
    print(' IFJRIFRFN ');
    final prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();
    try {
      // Reset counts
      counts = {
        'ACTIVE': 0,
        'INACTIVE': 0,
        'VACATION': 0,
        'DEACTIVATED': 0,
      };

      // Remove any existing status condition from baseQuery
      firestore.Query countBaseQuery =
          db.collection('CUSTOMERS').where("REGION_ID", isEqualTo: regionID);

      int activeCount = 0;
      int inactiveCount = 0;
      int vacationCount = 0;

      final activeQuery = await countBaseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .count()
          .get();
      activeCount = activeQuery.count ?? 0;

      final inactiveQuery = await countBaseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
          .count()
          .get();
      inactiveCount = inactiveQuery.count ?? 0;

      final vacationQuery = await countBaseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'VACATION')
          .count()
          .get();
      vacationCount = vacationQuery.count ?? 0;

      counts = {
        'ACTIVE': activeCount,
        'INACTIVE': inactiveCount,
        'VACATION': vacationCount,
      };

      print("Filtered counts Branch Wise : $counts");

      notifyListeners();
    } catch (e) {
      print("Error fetching filtered counts: $e");
    }
  }

  Future<void> _fetchFilteredCountsBranchWiseGM() async {
    try {
      // Reset counts
      counts = {
        'ACTIVE': 0,
        'INACTIVE': 0,
        'VACATION': 0,
        'DEACTIVATED': 0,
      };

      // Remove any existing status condition from baseQuery
      firestore.Query countBaseQuery = db.collection('CUSTOMERS');

      int activeCount = 0;
      int inactiveCount = 0;
      int vacationCount = 0;

      final activeQuery = await countBaseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .count()
          .get();
      activeCount = activeQuery.count ?? 0;

      final inactiveQuery = await countBaseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
          .count()
          .get();
      inactiveCount = inactiveQuery.count ?? 0;

      final vacationQuery = await countBaseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'VACATION')
          .count()
          .get();
      vacationCount = vacationQuery.count ?? 0;

      counts = {
        'ACTIVE': activeCount,
        'INACTIVE': inactiveCount,
        'VACATION': vacationCount,
      };

      print("Filtered counts Branch Wise : $counts");

      notifyListeners();
    } catch (e) {
      print("Error fetching filtered counts: $e");
    }
  }

  Future<void> fetchNextCustomers(BuildContext context, String from) async {
    print("rtrrtrtrtr $customerLastDocument");
    if (customerLastDocument == null && customerPages.isNotEmpty) return;
    // if (customerLastDocument == null && customerPages.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    _isLoading = true;
    notifyListeners();

    String? selectedStatus;
    switch (_selectedStatusForFilterActiveCustomer) {
      case 'ACTIVE':
        selectedStatus = 'ACTIVE';
        break;
      case 'INACTIVE':
        selectedStatus = 'INACTIVE';
        break;
      case 'VACATION':
        selectedStatus = 'VACATION';
        break;
      default:
        selectedStatus = 'ACTIVE';
        break;
    }

    try {
      firestore.Query baseQuery;
      if (from == 'BRANCH_MANAGER') {
        print(' OFJRIOFJRF ');
        baseQuery =
            db.collection('CUSTOMERS').where('REGION_ID', isEqualTo: regionID);
      } else {
        baseQuery = db.collection('CUSTOMERS');
      }

      final query = _searchQuery?.toLowerCase().trim() ?? '';
      if (query.isNotEmpty) {
        baseQuery = baseQuery.where('SEARCHABLE_FIELD', arrayContains: query);
        isActiveCustomerFilterBool = true;
      }

      if (selectedCustomerRegion.isNotEmpty &&
          selectedCustomerRegion != "Select Region") {
        baseQuery =
            baseQuery.where("REGION", isEqualTo: selectedCustomerRegion);
        isActiveCustomerFilterBool = true;
      }

      if (selectedCustomerRoute.isNotEmpty &&
          selectedCustomerRoute != "Select Route") {
        baseQuery =
            baseQuery.where("ROUTE_NUMBER", isEqualTo: selectedCustomerRoute);
        isActiveCustomerFilterBool = true;
      }
      print(
          "fdgdfgdfiouiooi _selectedStatusForFilterActiveCustomer=$_selectedStatusForFilterActiveCustomer");
      if (_selectedStatusForFilterActiveCustomer != null &&
          _selectedStatusForFilterActiveCustomer != 'Selected Status') {
        baseQuery =
            baseQuery.where("CUSTOMER_STATUS", isEqualTo: selectedStatus);
        isActiveCustomerFilterBool = true;
      }
      if (_selectedFromDate != null && _selectedToDate != null) {
        baseQuery = baseQuery
            .where('ADDED_DATE', isGreaterThanOrEqualTo: _selectedFromDate)
            .where('ADDED_DATE',
                isLessThanOrEqualTo: _selectedToDate!.add(Duration(days: 1)));
        isActiveCustomerFilterBool = true;
      }

      // print("..................");
      // final snapshot1 = await baseQuery.get();
      // print("ggggggggggggggg  ${snapshot1.docs.isNotEmpty}");
      // print("$baseQuery");

      firestore.Query queryPaginated = baseQuery
          .orderBy("ADDED_DATE", descending: true)
          .startAfterDocument(customerLastDocument!)
          .limit(customerPageSize);

      final snapshot = await queryPaginated.get();

      print(
          "fsdcvdfdfasdfasdfasdfasdf snapshot.docs.isNotEmpty = ${snapshot.docs.isNotEmpty}");

      if (snapshot.docs.isNotEmpty) {
        customerPages.add(snapshot.docs);
        customerLastDocument = snapshot.docs.last;
      }
    } catch (e) {
      print("Error fetching next customers page: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCustomersAtPageBranchWise(
      int pageIndex, BuildContext context, String from) async {
    if (pageIndex < 0 ||
        pageIndex >= (customerDocCount / customerPageSize).ceil()) return;

    _isLoading = true;
    notifyListeners();

    if (pageIndex < customerPages.length) {
      // ðŸ”¹ Already cached
      customerCurrentPageIndex = pageIndex;
      await _processCustomers(customerPages[pageIndex], pageIndex);
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      // ðŸ”¹ Load missing pages until target page is reached
      for (int i = customerPages.length; i <= pageIndex; i++) {
        await fetchNextCustomersBranchWise(context, from);
      }

      if (pageIndex < customerPages.length) {
        customerCurrentPageIndex = pageIndex;
        await _processCustomers(customerPages[pageIndex], pageIndex);
      }

      // ðŸ”¹ Refresh filtered counts
      await _fetchFilteredCountsBranchWise();
    } catch (e) {
      print("âŒ Customer pagination error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCustomersAtPageBranchWiseGM(
      int pageIndex, BuildContext context, String from) async {
    if (pageIndex < 0 ||
        pageIndex >= (customerDocCount / customerPageSize).ceil()) return;

    _isLoading = true;
    notifyListeners();

    if (pageIndex < customerPages.length) {
      // ðŸ”¹ Already cached
      customerCurrentPageIndex = pageIndex;
      await _processCustomers(customerPages[pageIndex], pageIndex);
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      // ðŸ”¹ Load missing pages until target page is reached
      for (int i = customerPages.length; i <= pageIndex; i++) {
        await fetchNextCustomersBranchWiseGM(context, from);
      }

      if (pageIndex < customerPages.length) {
        customerCurrentPageIndex = pageIndex;
        await _processCustomers(customerPages[pageIndex], pageIndex);
      }

      // ðŸ”¹ Refresh filtered counts
      await _fetchFilteredCountsBranchWiseGM();
    } catch (e) {
      print("âŒ Customer pagination error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextCustomersBranchWise(
      BuildContext context, String from) async {
    print(
        "âž¡ï¸ fetchNextCustomersBranchWise called | lastDocument = $customerLastDocument");

    // ðŸ§  Prevent duplicate fetch when already on the last page
    if (customerLastDocument == null && customerPages.isNotEmpty) return;

    final prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('regionId').toString();

    _isLoading = true;
    notifyListeners();

    // ðŸ”¹ Determine selected status
    String? selectedStatus;
    switch (_selectedStatusForFilterActiveCustomer) {
      case 'ACTIVE':
        selectedStatus = 'ACTIVE';
        break;
      case 'INACTIVE':
        selectedStatus = 'INACTIVE';
        break;
      case 'ON VACATION':
        selectedStatus = 'VACATION';
        break;
      default:
        selectedStatus = 'ACTIVE';
        break;
    }

    try {
      firestore.Query baseQuery;

      if (from == 'BRANCH_MANAGER') {
        print('ðŸ“ Branch Manager Mode');
        baseQuery =
            db.collection('CUSTOMERS').where('REGION_ID', isEqualTo: regionID);
      } else {
        baseQuery = db.collection('CUSTOMERS');
      }

      // ðŸ”¹ Pagination query
      firestore.Query queryPaginated = baseQuery
          .orderBy("ADDED_DATE", descending: true)
          .startAfterDocument(customerLastDocument!)
          .limit(customerPageSize);

      final snapshot = await queryPaginated.get();

      print(
          "ðŸ“„ Next page snapshot.docs.isNotEmpty = ${snapshot.docs.isNotEmpty}");

      if (snapshot.docs.isNotEmpty) {
        customerPages.add(snapshot.docs);
        customerLastDocument = snapshot.docs.last;
      }
    } catch (e) {
      print("âŒ Error fetching next customers page: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextCustomersBranchWiseGM(
      BuildContext context, String from) async {
    print(
        "fetchNextCustomersgmwiseeeeeeeeeeeWise called | lastDocument = $customerLastDocument");

    if (customerLastDocument == null && customerPages.isNotEmpty) return;

    _isLoading = true;
    notifyListeners();

    // ðŸ”¹ Determine selected status
    String? selectedStatus;
    switch (_selectedStatusForFilterActiveCustomer) {
      case 'ACTIVE':
        selectedStatus = 'ACTIVE';
        break;
      case 'INACTIVE':
        selectedStatus = 'INACTIVE';
        break;
      case 'ON VACATION':
        selectedStatus = 'VACATION';
        break;
      default:
        selectedStatus = 'ACTIVE';
        break;
    }

    try {
      firestore.Query baseQuery;

      if (from == 'BRANCH_MANAGER') {
        print('ðŸ“ Branch Manager Mode');
        baseQuery = db.collection('CUSTOMERS');
      } else {
        baseQuery = db.collection('CUSTOMERS');
      }

      // ðŸ”¹ Pagination query
      firestore.Query queryPaginated = baseQuery
          // .where('STATUS', isEqualTo: selectedStatus)
          .orderBy("ADDED_DATE", descending: true)
          .startAfterDocument(customerLastDocument!)
          .limit(customerPageSize);

      final snapshot = await queryPaginated.get();

      print(
          "ðŸ“„ Next page snapshot.docs.isNotEmpty = ${snapshot.docs.isNotEmpty}");

      if (snapshot.docs.isNotEmpty) {
        customerPages.add(snapshot.docs);
        customerLastDocument = snapshot.docs.last;
      }
    } catch (e) {
      print("âŒ Error fetching next customers page: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCustomersAtPage(
      int pageIndex, BuildContext context, String from) async {
    print(
        "bnnbnbnn pageIndex= $pageIndex, customerDocCount= $customerDocCount, customerPageSize= $customerPageSize customerPages.length= ${customerPages.length}");

    print((customerDocCount / customerPageSize).ceil().toString());
    if (pageIndex < 0 ||
        pageIndex >= (customerDocCount / customerPageSize).ceil()) return;

    _isLoading = true;
    notifyListeners();

    if (pageIndex < customerPages.length) {
      customerCurrentPageIndex = pageIndex;

      await _processCustomers(customerPages[pageIndex], pageIndex);
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      // Check if we have a search query - use Algolia pagination
      final query = _searchQuery?.toLowerCase().trim() ?? '';

      if (query.isNotEmpty) {
        // Use Algolia pagination for search results
        await _fetchCustomersAtPageWithAlgolia(pageIndex);
      } else {
        // Use regular Firestore pagination
        for (int i = customerPages.length; i <= pageIndex; i++) {
          await fetchNextCustomers(context, from);
        }

        if (pageIndex < customerPages.length) {
          customerCurrentPageIndex = pageIndex;
          await _processCustomers(customerPages[pageIndex], pageIndex);
        }
      }
    } catch (e) {
      print("Customer pagination error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Map<String, int> counts = {};

  Future<void> getCustomerStatusCountsOld() async {
    try {
      final statuses = [
        'ACTIVE',
        'VACATION',
        'INACTIVE',
        'DEACTIVATED',
        'PENDING'
      ];
      final futures = statuses.map((status) => FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .where('CUSTOMER_STATUS', isEqualTo: status)
          .get());
      final results = await Future.wait(futures);

      counts = results
          .asMap()
          .map((index, snapshot) => MapEntry(statuses[index], snapshot.size));
      print('Active Customers: ${counts['ACTIVE']}');
      print('On Vacation Customers: ${counts['VACATION']}');
      print('Not Active Customers: ${counts['INACTIVE']}');
      print('Deactivated Customers: ${counts['DEACTIVATED']}');
    } catch (e) {
      print('Error fetching counts: $e');
    }
    notifyListeners();
  }

  Future<void> getCustomerStatusCounts() async {
    final activeQuery = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
        .count()
        .get();

    final inactiveQuery = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
        .count()
        .get();

    final vacationQuery = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where('CUSTOMER_STATUS', isEqualTo: 'VACATION')
        .count()
        .get();

    final deactivatedQuery = await FirebaseFirestore.instance
        .collection('CUSTOMERS')
        .where('CUSTOMER_STATUS', isEqualTo: 'DEACTIVATED')
        .count()
        .get();

    counts = {
      'ACTIVE': activeQuery.count ?? 0,
      'INACTIVE': inactiveQuery.count ?? 0,
      'VACATION': vacationQuery.count ?? 0,
      'DEACTIVATED': deactivatedQuery.count ?? 0,
    };
    notifyListeners();
  }

  Future<void> _fetchFilteredCountsOld(firestore.Query baseQuery) async {
    try {
      // Reset counts
      counts = {
        'ACTIVE': 0,
        'INACTIVE': 0,
        'VACATION': 0,
        'DEACTIVATED': 0,
      };

      final activeQuery = await baseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
          .count()
          .get();

      final inactiveQuery = await baseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
          .count()
          .get();

      final vacationQuery = await baseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'VACATION')
          .count()
          .get();

      final deactivatedQuery = await baseQuery
          .where('CUSTOMER_STATUS', isEqualTo: 'DEACTIVATED')
          .count()
          .get();

      counts = {
        'ACTIVE': activeQuery.count ?? 0,
        'INACTIVE': inactiveQuery.count ?? 0,
        'VACATION': vacationQuery.count ?? 0,
        'DEACTIVATED': deactivatedQuery.count ?? 0,
      };

      print("countssssssssss $counts");

      notifyListeners();
    } catch (e) {
      print("Error fetching filtered counts: $e");
    }
  }

  Future<void> _fetchFilteredCounts() async {
    try {
      // Reset counts
      counts = {
        'ACTIVE': 0,
        'INACTIVE': 0,
        'VACATION': 0,
        'DEACTIVATED': 0,
      };

      // Remove any existing status condition from baseQuery
      firestore.Query countBaseQuery = db.collection('CUSTOMERS');

      // Reapply filters except CUSTOMER_STATUS
      final filters = <String, dynamic>{
        'SEARCHABLE_FIELD': _searchQuery?.toLowerCase().trim(),
        'REGION': selectedCustomerRegion != "Select Region"
            ? selectedCustomerRegion
            : null,
        'ROUTE_NUMBER': selectedCustomerRoute != "Select Route"
            ? selectedCustomerRoute
            : null,
      };

      filters.forEach((key, value) {
        if (value != null && value.toString().isNotEmpty) {
          if (key == 'SEARCHABLE_FIELD') {
            countBaseQuery = countBaseQuery.where(key, arrayContains: value);
          } else {
            countBaseQuery = countBaseQuery.where(key, isEqualTo: value);
          }
        }
      });

      // Date filter
      if (selectedFromDate != null && selectedToDate != null) {
        countBaseQuery = countBaseQuery
            .where('ADDED_DATE', isGreaterThanOrEqualTo: selectedFromDate)
            .where('ADDED_DATE',
                isLessThanOrEqualTo: selectedToDate!.add(Duration(days: 1)));
      }

      // // Now count separately for each status
      // final activeQuery = await countBaseQuery.where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE').count().get();
      // final inactiveQuery = await countBaseQuery.where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE').count().get();
      // final vacationQuery = await countBaseQuery.where('CUSTOMER_STATUS', isEqualTo: 'VACATION').count().get();
      // final deactivatedQuery = await countBaseQuery.where('CUSTOMER_STATUS', isEqualTo: 'DEACTIVATED').count().get();

      int activeCount = 0;
      int inactiveCount = 0;
      int vacationCount = 0;
      int deactivatedCount = 0;

      switch (_selectedStatusForFilterActiveCustomer) {
        case null:
          final activeQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
              .count()
              .get();
          final inactiveQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
              .count()
              .get();
          final vacationQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'VACATION')
              .count()
              .get();
          final deactivatedQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'DEACTIVATED')
              .count()
              .get();
          activeCount = activeQuery.count ?? 0;
          inactiveCount = inactiveQuery.count ?? 0;
          vacationCount = vacationQuery.count ?? 0;
          deactivatedCount = deactivatedQuery.count ?? 0;
          break;
        case 'ACTIVE':
          final activeQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
              .count()
              .get();
          activeCount = activeQuery.count ?? 0;
          break;
        case 'INACTIVE':
          final inactiveQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
              .count()
              .get();
          inactiveCount = inactiveQuery.count ?? 0;
          break;
        case 'ON VACATION':
          final vacationQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'VACATION')
              .count()
              .get();
          vacationCount = vacationQuery.count ?? 0;
          break;
        case 'DEACTIVATED':
          final deactivatedQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'DEACTIVATED')
              .count()
              .get();
          deactivatedCount = deactivatedQuery.count ?? 0;
          break;
        default:
          final activeQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'ACTIVE')
              .count()
              .get();
          final inactiveQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'INACTIVE')
              .count()
              .get();
          final vacationQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'VACATION')
              .count()
              .get();
          final deactivatedQuery = await countBaseQuery
              .where('CUSTOMER_STATUS', isEqualTo: 'DEACTIVATED')
              .count()
              .get();
          activeCount = activeQuery.count ?? 0;
          inactiveCount = inactiveQuery.count ?? 0;
          vacationCount = vacationQuery.count ?? 0;
          deactivatedCount = deactivatedQuery.count ?? 0;
          break;
      }

      counts = {
        'ACTIVE': activeCount,
        'INACTIVE': inactiveCount,
        'VACATION': vacationCount,
        'DEACTIVATED': deactivatedCount,
      };

      // counts = {
      //   'ACTIVE': activeQuery.count ?? 0,
      //   'INACTIVE': inactiveQuery.count ?? 0,
      //   'VACATION': vacationQuery.count ?? 0,
      //   'DEACTIVATED': deactivatedQuery.count ?? 0,
      // };

      print("Filtered counts: $counts");

      notifyListeners();
    } catch (e) {
      print("Error fetching filtered counts: $e");
    }
  }

  Future<void> _processCustomers(
      List<DocumentSnapshot> docs, int pageIndex) async {
    print("Processing pageIndex: $pageIndex");
    customerList.clear();
    activeCustomers = 0;
    onVacationCustomers = 0;
    notActiveCustomers = 0;
    deactivatedCustomers = 0;

    try {
      int startSerialNumber = pageIndex * customerPageSize + 1;

      for (var i = 0; i < docs.length; i++) {
        var doc = docs[i];
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        final status = data['CUSTOMER_STATUS']?.toString().toUpperCase() ?? '';
        print("CUSTOMER STATUS $status");

        // Count based on status
        switch (status) {
          case 'ACTIVE':
            activeCustomers++;
            break;
          case 'VACATION':
            onVacationCustomers++;
            break;
          case 'NOT ACTIVE':
            notActiveCustomers++;
            break;
          case 'DEACTIVATED':
            deactivatedCustomers++;
            break;
          case 'INACTIVE':
            notActiveCustomers++;
            break;
        }

        // ðŸ”¹ Null-safe CustomerDetails creation
        CustomerDetails customer = CustomerDetails(
          slNO: startSerialNumber + i,
          customerId: doc.id,
          customerCode: data['CUSTOMER_CODE']?.toString() ?? '',
          customerName: data['CUSTOMER_NAME']?.toString() ?? '',
          region: data['REGION']?.toString() ?? '',
          routeNumber: data['ROUTE_NUMBER']?.toString() ?? '',
          location: data['LOCATION']?.toString() ?? '',
          streetName: data['STREET_NAME']?.toString() ?? '',
          mainRoad: data['MAIN_ROAD']?.toString() ?? '',
          mobileNumbers: _toListSafe(data['CUSTOMER_PHONE_NUMBERS']),
          whatsappNumber: _toListSafe(data['WHATSAPP_NUMBER']),
          buildingName: data['BUILDING_NAME']?.toString() ?? '',
          buildingNumber: data['BUILDING_NUMBER']?.toString() ?? '',
          floor: data['FLOOR']?.toString() ?? '',
          roomNumber: data['ROOM_NUMBER']?.toString() ?? '',
          email: data['EMAIL_ID']?.toString() ?? '',
          currentSupplier: data['CURRENT_SUPPLIER']?.toString() ?? '',
          weeklyConsumption: _toIntSafe(data['WEEKLY_CONSUMPTION']),
          currentWeeklyConsumption:
              _toIntSafe(data['CURRENT_WEEKLY_CONSUMPTION']),
          bottlePrice: _toDoubleSafe(data['BOTTLE_PRICE']),
          numberOfDispensers: _toIntSafe(data['NUMBER_OF_DISPENSER']),
          landMark: data['LAND_MARK']?.toString() ?? '',
          remark: data['REMARKS']?.toString() ?? '',
          isBachelor: data['BACHELOR']?.toString() == 'YES',
          isExistingCustomer: data['EXISTING_CUSTOMER']?.toString() == 'YES',
          doNotDisturb: data['DND_STATUS']?.toString() == 'YES',
          addedDate: _toDateSafe(data['ADDED_DATE']),
          buildingLocation: data['BUILDING_LOCATION']?.toString() ?? '',
          customerType: data['CUSTOMER_CATEGORY']?.toString() ?? '',
          status: status,
          addedAdminType: data['ADDED_ADMIN_TYPE']?.toString() ?? '',
          serviceDay: _toListSafe(data['DELIVERY_DAY']),
          mobilenumber: data['CUSTOMER_PHONE']?.toString() ?? '',
          dsrBottleCount: _toIntSafe(data['DSR_BOTTLES']),
          followUpDate: _toDateSafe(data['FOLLOW_UP_DATE']),
          enquiryDate: _toDateSafe(data['ENQUIRY_DATE']),
        );

        customerList.add(customer);
      }

      print("Total customers processed: ${customerList.length}");
    } catch (e) {
      print('Error processing customers: $e');
    }

    notifyListeners();
  }

  int _toIntSafe(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    if (value is double) return value.toInt();
    return 0;
  }

  List<dynamic> _toListSafe(dynamic value) {
    if (value == null) return [];
    if (value is List) return value;
    return [value];
  }

  double _toDoubleSafe(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  DateTime _toDateSafe(dynamic value) {
    if (value == null) return DateTime.now();
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    return DateTime.now();
  }

  Future<void> addAddedDateToAllCustomers() async {
    print('started adding date');
    final FirebaseFirestore firestore = FirebaseFirestore.instance;
    final CollectionReference customersRef = firestore.collection('CUSTOMERS');

    try {
      final QuerySnapshot snapshot = await customersRef.get();

      for (final doc in snapshot.docs) {
        // Only update if ADDED_DATE doesn't exist
        if (!doc.data().toString().contains('ADDED_DATE')) {
          await customersRef.doc(doc.id).update({
            'ADDED_DATE': FieldValue.serverTimestamp(),
          });
          print("Updated ${doc.id} with ADDED_DATE");
          await Future.delayed(const Duration(
              milliseconds: 100)); // Optional: avoid quota issues
        }
      }

      print("All documents updated with ADDED_DATE.");
    } catch (e) {
      print("Error updating documents: $e");
    }
  }

  Future<void> addPrefixSearchableFieldToCustomers() async {
    print("started search field adding");
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      final snapshot = await firestore.collection('CUSTOMERS').get();
      int updatedCount = 0;

      for (var doc in snapshot.docs) {
        final data = doc.data();

        final customerName =
            (data['CUSTOMER_NAME'] ?? '').toString().toLowerCase().trim();
        final customerId =
            (data['CUSTOMER_ID'] ?? '').toString().toLowerCase().trim();
        final phone =
            (data['CUSTOMER_PHONE'] ?? '').toString().toLowerCase().trim();
        final buildingName =
            (data['BUILDING_NAME'] ?? '').toString().toLowerCase().trim();
        final mainRoad =
            (data['MAIN_ROAD'] ?? '').toString().toLowerCase().trim();
        final whatsapp = (data['CUSTOMER_WHATSAP'] ?? '').toLowerCase().trim();
        final streetName = (data['STREET_NAME_LOWERCASE'] ?? '')
            .toString()
            .toLowerCase()
            .trim();
        final region = (data['REGION'] ?? '').toString().toLowerCase().trim();
        final location =
            (data['LOCATION'] ?? '').toString().toLowerCase().trim();
        final email =
            (data['EMAIL_ID_LOWERCASE'] ?? '').toString().toLowerCase().trim();

        print(
            "reached tillllllllllllllllllll here $updatedCount  : $customerId");

        final Set<String> prefixes = {};

        // Generate prefixes for customer name
        for (int i = 1; i <= customerName.length; i++) {
          prefixes.add(customerName.substring(0, i));
        }

        // Generate prefixes for customer ID
        for (int i = 1; i <= customerId.length; i++) {
          prefixes.add(customerId.substring(0, i));
        }

        for (int i = 1; i <= phone.length; i++) {
          prefixes.add(phone.substring(0, i));
        }

        for (int i = 1; i <= buildingName.length; i++) {
          prefixes.add(buildingName.substring(0, i));
        }

        for (int i = 1; i <= mainRoad.length; i++) {
          prefixes.add(mainRoad.substring(0, i));
        }

        for (int i = 1; i <= whatsapp.length; i++) {
          prefixes.add(whatsapp.substring(0, i));
        }

        for (int i = 1; i <= streetName.length; i++) {
          prefixes.add(streetName.substring(0, i));
        }

        for (int i = 1; i <= region.length; i++) {
          prefixes.add(region.substring(0, i));
        }

        for (int i = 1; i <= location.length; i++) {
          prefixes.add(location.substring(0, i));
        }

        for (int i = 1; i <= email.length; i++) {
          prefixes.add(email.substring(0, i));
        }

        await firestore.collection('CUSTOMERS').doc(doc.id).update({
          'SEARCHABLE_FIELD': prefixes.toList(),
        });

        updatedCount++;
      }

      print(
          'âœ… Added prefix-based SEARCHABLE_FIELD to $updatedCount customers.');
    } catch (e) {
      print('âŒ Error adding searchable prefixes: $e');
    }
  }

  List<String> _parseWhatsapp(dynamic val) {
    if (val is String) return [val];
    if (val is List) return List<String>.from(val);
    return [];
  }

  List<String> _parseMobile(dynamic val) {
    if (val is String) return [val];
    if (val is List) return List<String>.from(val);
    return [];
  }

  int _toInt(dynamic val) {
    if (val == null || val.toString().isEmpty) return 0;
    return int.tryParse(val.toString()) ?? 0;
  }

  Future<void> refreshCustomers() async {
    customerPages.clear();
    customerCurrentPageIndex = 0;
    customerLastDocument = null;
    customersDocCount = 0;
    customerCounts = {'ACTIVE': 0, 'VACATION': 0, 'INACTIVE': 0};
    _searchQuery = '';
    searchCustomerCtrl.clear();
    _selectedCustomerRegion = '';
    _selectedCustomerRoute = '';
    _selectedStatusForFilterActiveCustomer = null;
    customersReportList.clear();
    filterCustomersReportList.clear();
  }

  Future<void> refreshBmViewCustomers(String from) async {
    customerPages.clear();
    customerCurrentPageIndex = 0;
    customerLastDocument = null;
    customerDocCount = 0;
    _searchQuery = '';
    searchCustomerCtrl.clear();
    _selectedCustomerRegion = '';
    _selectedCustomerRoute = '';
    setSelectedStatus(from);
    await fetchInitialCustomersBranchWise();
  }

  Future<void> refreshBmViewCustomersGM(String from) async {
    customerPages.clear();
    customerCurrentPageIndex = 0;
    customerLastDocument = null;
    customerDocCount = 0;
    _searchQuery = '';
    searchCustomerCtrl.clear();
    _selectedCustomerRegion = '';
    _selectedCustomerRoute = '';
    setSelectedStatus(from);
    await fetchInitialCustomersBranchWiseGM();
  }

  ///*******************************************///

  Future<void> selectFromDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedFromDate = pickedDate;
      _activeDateFilter = 'range';
      notifyListeners();
    }
  }

  void setSelectedStatus(String status) {
    _selectedStatusForFilterActiveCustomer = status;
    notifyListeners();
  }

  String _activeDateFilter = '';

  Future<void> selectToDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedToDate = pickedDate;
      _activeDateFilter = 'range';
      notifyListeners();
    }
  }

  DateTimeRange? getActiveDateRange() {
    switch (_activeDateFilter) {
      case 'range':
        if (_selectedFromDate != null && _selectedToDate != null) {
          return DateTimeRange(
              start: _selectedFromDate!, end: _selectedToDate!);
        }
        break;
    }
    return null;
  }

  String get formattedSelectedFromDate => _selectedFromDate != null
      ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
      : "From Date";

  String get formattedSelectedToDate => _selectedToDate != null
      ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
      : "To Date";

  // String? _selectedRegionForFilterActiveCustomer = 'Selected Region';
  // String? _selectedRouteForFilterActiveCustomer = 'Selected Rout';
  String? _selectedStatusForFilterActiveCustomer = 'Selected Status';

  // String? get selectedRegionForFilterActiveCustomer =>
  //     _selectedRegionForFilterActiveCustomer;
  // String? get selectedRouteForFilterActiveCustomer =>
  //     _selectedRouteForFilterActiveCustomer;
  String? get selectedStatusForFilterActiveCustomer =>
      _selectedStatusForFilterActiveCustomer;

  // void setSelectedRegionForFilterActiveCustomer(String? region) async {
  //   _selectedRegionForFilterActiveCustomer = region;
  //   _selectedRouteForFilterActiveCustomer = 'Selected Rout'; // Reset route

  //   notifyListeners();
  // }

  // // Set selected route
  // void setSelectedRouteForFilterActiveCustomer(String? route) {
  //   _selectedRouteForFilterActiveCustomer = route;
  //   notifyListeners();
  // }

  // void setSelectedStatus(String? status) {
  //   _selectedStatusForFilterActiveCustomer = status;
  //   notifyListeners();
  // }

  // List<String> _regions = ['Selected Region', 'All'];
  // List<String> get regions => _regions;

  // Future<void> fetchRegions() async {
  //   try {
  //     final snapshot = await db.collection("REGIONS").get();
  //     _regions = ['Selected Region', 'All'];

  //     for (var doc in snapshot.docs) {
  //       final regionName = doc.data()["REGION_NAME"] as String?;
  //       if (regionName != null && regionName.isNotEmpty) {
  //         _regions.add(regionName);
  //       }
  //     }
  //     print("Fetched regions: $_regions");
  //     notifyListeners();
  //   } catch (e) {
  //     print('Error fetching regions: $e');
  //     _regions = ['Selected Region', 'All'];
  //     notifyListeners();
  //   }
  // }
  String _selectedRegionForFilterCustomer = '';

  String get selectedRegionForFilterCustomer =>
      _selectedRegionForFilterCustomer;
  String? selectedRegionId;
  String _selectedCustomerRegion = '';

  String get selectedCustomerRegion => _selectedCustomerRegion;
  List<RegionModel> regionModelList = [];

  Future<void> getRegionsForAdmin() async {
    db.collection("REGIONS").orderBy("ADDED_DATE", descending: true).get().then(
      (value) {
        if (value.docs.isNotEmpty) {
          regionModelList.clear();
          for (var element in value.docs) {
            Map<String, dynamic> reg = element.data();
            regionModelList.add(RegionModel(
                element.id, reg["REGION_NAME"].toString() ?? "", false));
          }
          if (selectedRegionForFilterCustomer != null &&
              regionModelList.any((region) =>
                  region.regionId == selectedRegionForFilterCustomer)) {
            selectedRegionId = selectedRegionForFilterCustomer;
          }
        }
        notifyListeners();
      },
    );
  }

  void updateCustomerRegion(String newRegion) {
    _selectedCustomerRegion = newRegion;
    _selectedCustomerRoute = ''; // Clear the selected route when region changes
    // Clear location when region changes
    notifyListeners();
  }

  List<RouteDetails> routeDetailsList = [];
  String _selectedCustomerRoute = '';

  String get selectedCustomerRoute => _selectedCustomerRoute;

  List<String> getRoutesByRegion(BuildContext context, String region) {
    if (region.isEmpty) {
      // If no region is selected, return an empty list
      return [];
    } else {
      // Filter routes by the selected region
      return routeDetailsList
          .where((route) => route.region == region)
          .map((route) => route.routeNo)
          .toSet()
          .toList();
    }
  }

  void updateCustomerRoute(String route) {
    _selectedCustomerRoute = route;

    notifyListeners();
  }

  Future<void> getRouteDetails() async {
    try {
      QuerySnapshot querySnapshot = await db.collection("ROUTES").get();

      if (querySnapshot.docs.isNotEmpty) {
        routeDetailsList.clear(); // âœ… Clear old data

        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> map = doc.data() as Map<String, dynamic>;

          routeDetailsList.add(RouteDetails(
            map["ROUTE_ID"] ?? '',
            map["ROUTE_NO"] ?? '',
            map["REGION_NAME"] ?? '',
            map["REGION_ID"] ?? '',
            map["ROUTE_NAME"] ?? '',
            map["ADDED_BY"] ?? '',
            (map["ADDED_DATE"] as Timestamp?)?.toDate() ?? DateTime.now(),
          ));
        }

        notifyListeners(); // âœ… Notify UI updates
      } else {
        print("No routes found in Firestore.");
      }
    } catch (e) {
      print("Error fetching routes: $e");
    }
    notifyListeners();
  }

  ///dont delete - excel function for version 4.0.6
  // void exportCustomersToExcel(List customers) {
  //   final random = Random();
  //   const minAscii = 65; // ASCII value of 'A'
  //   const maxAscii = 90; // ASCII value of 'Z'
  //   final randomUppercase =
  //       String.fromCharCode(random.nextInt(maxAscii - minAscii + 1) + minAscii);
  //
  //   final excel = Excel.createExcel();
  //   final sheet = excel['Customers']; // Sheet name
  //
  //   // Define headers matching the table columns
  //   final headers = [
  //     "SL.No",
  //     "Region",
  //     "Route",
  //     "Customer Name",
  //     "Customer ID",
  //     "Joined Date",
  //     "Mobile Number",
  //     "Service Day",
  //     "DSR Bottles",
  //     "Address",
  //     "Building Name",
  //     "Floor Number",
  //     "Room Number",
  //     "Date Of Enquiry",
  //     "Follow Up Date",
  //     "Customer Status",
  //   ];
  //
  //   // Style for headers
  //   final headerStyle = CellStyle(
  //     bold: true,
  //     backgroundColorHex: ExcelColor.blue,
  //     fontColorHex: ExcelColor.white,
  //     horizontalAlign: HorizontalAlign.Center,
  //   );
  //
  //   // Add headers
  //   for (var i = 0; i < headers.length; i++) {
  //     var cell =
  //         sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0));
  //     cell.value = TextCellValue(headers[i]);
  //     cell.cellStyle = headerStyle;
  //   }
  //
  //   // Style for data cells
  //   final dataStyle = CellStyle(
  //     horizontalAlign: HorizontalAlign.Center,
  //     verticalAlign: VerticalAlign.Center,
  //   );
  //
  //   // Add data rows
  //   for (var i = 0; i < customers.length; i++) {
  //     final customer = customers[i];
  //
  //     // Format date as DD/MM/YYYY
  //     final formattedJoinedDate = customer.addedDate != null
  //         ? "${customer.addedDate!.day.toString().padLeft(2, '0')}/"
  //             "${customer.addedDate!.month.toString().padLeft(2, '0')}/"
  //             "${customer.addedDate!.year}"
  //         : "";
  //
  //     // Prepare row data matching headers
  //     List<dynamic> rowData = [
  //       (i + 1).toString(),
  //       customer.region,
  //       customer.routeNumber,
  //       customer.customerName,
  //       customer.customerId,
  //       formattedJoinedDate,
  //       customer.mobileNumber,
  //       "Monday", // Hardcoded service day as in the original table
  //       customer.weeklyConsumption.toString(),
  //       customer.location,
  //       customer.buildingName,
  //       customer.floor,
  //       customer.roomNumber,
  //       formattedJoinedDate,
  //       formattedJoinedDate,
  //       customer.status,
  //     ];
  //
  //     // Add each cell in the row
  //     for (var j = 0; j < rowData.length; j++) {
  //       var cell = sheet
  //           .cell(CellIndex.indexByColumnRow(columnIndex: j, rowIndex: i + 1));
  //       cell.value = TextCellValue(rowData[j].toString());
  //       cell.cellStyle = dataStyle;
  //     }
  //   }
  //
  //   // Adjust column widths
  //   for (var i = 0; i < headers.length; i++) {
  //     sheet.setColumnWidth(i, 20);
  //   }
  //
  //   try {
  //     // Save the excel file
  //     final excelBytes = excel.encode();
  //     if (excelBytes == null) {
  //       print("Failed to generate Excel bytes");
  //       return;
  //     }
  //
  //     // Create download
  //     final blob = html.Blob(
  //       [excelBytes],
  //       'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  //     );
  //     final url = html.Url.createObjectUrlFromBlob(blob);
  //
  //     // Create anchor element and trigger download
  //     final anchor = html.AnchorElement()
  //       ..href = url
  //       ..setAttribute('download', 'customer_report_$randomUppercase.xlsx')
  //       ..click();
  //
  //     // Clean up
  //     html.Url.revokeObjectUrl(url);
  //     print("Customer Excel download initiated successfully");
  //   } catch (e) {
  //     print("Error during customer Excel save/download: $e");
  //   }
  // }
  ///
  /// excel function for version 2.1.0
  // void exportCustomersToExcel(List customers) {
  //   final random = Random();
  //   const minAscii = 65;
  //   const maxAscii = 90;
  //   final randomUppercase =
  //   String.fromCharCode(random.nextInt(maxAscii - minAscii + 1) + minAscii);
  //
  //   final excel = Excel.createExcel();
  //   final Sheet sheet = excel['Customers'];
  //
  //   final headers = [
  //     "SL.No",
  //     "Region",
  //     "Route",
  //     "Customer Name",
  //     "Customer ID",
  //     "Joined Date",
  //     "Mobile Number",
  //     "Service Day",
  //     "DSR Bottles",
  //     "Address",
  //     "Building Name",
  //     "Floor Number",
  //     "Room Number",
  //     "Date Of Enquiry",
  //     "Follow Up Date",
  //     "Customer Status",
  //   ];
  //
  //   // Add headers (no styling in 2.1.0)
  //   sheet.appendRow(headers);
  //
  //   // Add data rows
  //   for (var i = 0; i < customers.length; i++) {
  //     final customer = customers[i];
  //
  //     final formattedJoinedDate = customer.addedDate != null
  //         ? "${customer.addedDate!.day.toString().padLeft(2, '0')}/"
  //         "${customer.addedDate!.month.toString().padLeft(2, '0')}/"
  //         "${customer.addedDate!.year}"
  //         : "";
  //
  //     final rowData = [
  //       (i + 1).toString(),
  //       customer.region,
  //       customer.routeNumber,
  //       customer.customerName,
  //       customer.customerId,
  //       formattedJoinedDate,
  //       customer.mobileNumber,
  //       "Monday",
  //       customer.weeklyConsumption.toString(),
  //       customer.location,
  //       customer.buildingName,
  //       customer.floor,
  //       customer.roomNumber,
  //       formattedJoinedDate,
  //       formattedJoinedDate,
  //       customer.status,
  //     ];
  //
  //     sheet.appendRow(rowData);
  //   }
  //
  //   try {
  //     final excelBytes = excel.encode();
  //     if (excelBytes == null) {
  //       print("Failed to generate Excel bytes");
  //       return;
  //     }
  //
  //     final blob = html.Blob(
  //       [excelBytes],
  //       'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  //     );
  //     final url = html.Url.createObjectUrlFromBlob(blob);
  //
  //     final anchor = html.AnchorElement()
  //       ..href = url
  //       ..setAttribute('download', 'customer_report_$randomUppercase.xlsx')
  //       ..click();
  //
  //     html.Url.revokeObjectUrl(url);
  //     print("Customer Excel download initiated successfully");
  //   } catch (e) {
  //     print("Error during customer Excel save/download: $e");
  //   }
  // }

  // Region list for dropdown
  ///excel exporting function using xlsio
  void exportCustomersToExcel(List<CustomerDetails> customers) {
    print("dfsdfsdfsdopioiutuyt ${customers.length}");
    // Create a new Excel workbook
    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];
    sheet.name = 'Customers';

    // Define headers
    final headers = [
      "SL.No",
      "Region",
      "Route",
      "Customer Name",
      "Customer ID",
      "Joined Date",
      "Mobile Number",
      "Service Day",
      "DSR Bottles",
      "Address",
      "Building Name",
      "Floor Number",
      "Room Number",
      "Date Of Enquiry",
      "Follow Up Date",
      "Customer Status",
    ];

    // Merge and set main heading
    sheet.getRangeByIndex(1, 1, 1, headers.length).merge();
    final mainHeading = sheet.getRangeByIndex(1, 1);
    mainHeading.setText('Customer Report');
    mainHeading.cellStyle.bold = true;
    mainHeading.cellStyle.fontSize = 20;
    mainHeading.cellStyle.hAlign = xlsio.HAlignType.center;

    // Set header row (row 2)
    final headerRow = sheet.getRangeByIndex(2, 1, 2, headers.length);
    headerRow.cellStyle.bold = true;

    for (int i = 0; i < headers.length; i++) {
      sheet.getRangeByIndex(2, i + 1).setText(headers[i]);
      sheet.setColumnWidthInPixels(i + 1, 150);
    }

    // Add customer rows
    for (int i = 0; i < customers.length; i++) {
      final customer = customers[i];
      final rowIndex = i + 3; // Data starts from row 3

      String formatDate(DateTime? date) {
        if (date == null) return '';
        return '${date.day.toString().padLeft(2, '0')}/'
            '${date.month.toString().padLeft(2, '0')}/'
            '${date.year}';
      }

      String mobile = '';
      if (customer.mobilenumber is List) {
        if (customer.mobileNumbers.isNotEmpty) {
          mobile = customer.mobileNumbers[0];
        }
      } else {
        mobile = customer.mobilenumber;
      }

      final List<String> rowData = [
        (i + 1).toString(),
        customer.region,
        customer.routeNumber,
        customer.customerName,
        customer.customerId,
        formatDate(customer.addedDate),
        mobile,
        customer.serviceDay.join(', '),
        customer.dsrBottleCount.toString(),
        customer.location,
        customer.buildingName,
        customer.floor,
        customer.roomNumber,
        formatDate(customer.addedDate),
        formatDate(customer.addedDate),
        customer.status,
      ];

      for (int j = 0; j < rowData.length; j++) {
        sheet.getRangeByIndex(rowIndex, j + 1).setText(rowData[j]);
      }
    }

    // Save the workbook and trigger download
    final List<int> bytes = workbook.saveAsStream();
    workbook.dispose();

    final blob = html.Blob([bytes],
        'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..setAttribute('download', 'Customer_Report.xlsx')
      ..click();

    html.Url.revokeObjectUrl(url);
  }

  ///

  List<RegionModel> _regionsList = [];

  List<RegionModel> get regionsList => _regionsList;

  Future<void> fetchRegions() async {
    try {
      final QuerySnapshot snapshot = await db
          .collection("REGIONS")
          .orderBy("ORDER_NO", descending: false)
          .get();

      if (snapshot.docs.isNotEmpty) {
        _regionsList.clear();
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _regionsList
              .add(RegionModel(doc.id, data['REGION_NAME'] ?? '', false));
        }
        notifyListeners();
      }
    } catch (e) {
      print('Error fetching regions: $e');
      _regionsList = [];
      notifyListeners();
    }
  }

  Future<void> fetchRegionsForLocation() async {
    try {
      final QuerySnapshot snapshot = await db
          .collection("REGIONS")
          .orderBy("ORDER_NO", descending: false)
          .get();

      if (snapshot.docs.isNotEmpty) {
        _regionsList.clear();
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _regionsList
              .add(RegionModel(doc.id, data['REGION_NAME'] ?? '', false));
        }
        if (_selectedShiftedRegion != null) {
          for (var r in regionList) {
            r.isSelected = r.regionName == _selectedShiftedRegion;
          }
        }
        notifyListeners();
      }
    } catch (e) {
      print('Error fetching regions: $e');
      _regionsList = [];
      notifyListeners();
    }
  }

  ///shib commented
  // void selectRegion(int index) {
  //   print(index);
  //   for (int i = 0; i < _regionsList.length; i++) {
  //     _regionsList[i].isSelected = (i == index);
  //   }
  //   _regionsList = List.from(_regionsList); // Force new reference
  //   notifyListeners();
  // }
  ///shib commented
  void selectRegion(int index) {
    print(index);
    for (int i = 0; i < regionList.length; i++) {
      regionList[i].isSelected = (i == index);
    }
    regionList = List.from(regionList); // Force new reference
    notifyListeners();
  }

  final TextEditingController streetNameForShiftCustomerController =
      TextEditingController();
  final TextEditingController landmarkShiftCustomerController =
      TextEditingController();
  final TextEditingController buildingNameShiftCustomerController =
      TextEditingController();
  final TextEditingController buildingNumberShiftCustomerController =
      TextEditingController();
  TextEditingController buildingNameAutoController = TextEditingController();

  TextEditingController buildingNumberAutoController = TextEditingController();
  final TextEditingController floorNumberShiftCustomerController =
      TextEditingController();
  final TextEditingController roomNumberShiftCustomerController =
      TextEditingController();
  final TextEditingController bottlesCarriedShiftCustomerController =
      TextEditingController();
  final TextEditingController bottlesNeededShiftCustomerController =
      TextEditingController();
  String? shiftingDateError;

  void setShiftingDateError(String? value) {
    shiftingDateError = value;
    notifyListeners();
  }

  String? jobRollValidationShiftLocations() {
    bool isSelected =
        fetchShiftLocationJobRolesList.any((role) => role.isJobRollSelected);
    if (!isSelected) {
      return "Please select a job role";
    }
    return null;
  }

//   Future<TicketResult> addShiftLocation(
//     String customerId,
//     BuildContext context,
//     String routeId,
//   ) async {
//     print(routeId);
//     print("routeId");
//     final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
//     final mapPro = Provider.of<MapProvider>(context, listen: false);
//
//     final selectedJobRoll = fetchShiftLocationJobRolesList.firstWhere(
//       (role) => role.isJobRollSelected == true,
//       orElse: () => JobRolls(
//           isJobRollSelected: false, jobRollID: "", jobRollName: 'No Role'),
//     );
//
//     String selectedRole = selectedJobRoll.jobRollName; // Selected Role Name
//     String selectedJobRollID = selectedJobRoll.jobRollID; // Selected Role ID
//
//     String selectedShiftedRegion = regionsList
//         .firstWhere(
//           (region) => region.isSelected,
//           orElse: () => RegionModel("", "", false), // Provide default values
//         )
//         .regionName;
//
//     String key = DateTime.now().microsecondsSinceEpoch.toString();
//
//     // try {
//     // Fetch customer details from Firestore
//     DocumentSnapshot customerDoc =
//         await db.collection("CUSTOMERS").doc(pro.selectedCustomerID).get();
//
//     if (!customerDoc.exists) {
//       return TicketResult(
//           success: false, message: 'Customer not found in the database cccc');
//     }
//
//     Map<String, dynamic> customerData =
//         customerDoc.data() as Map<String, dynamic>;
//
//     // Retrieve forwarded user details from SharedPreferences
//     final prefs = await SharedPreferences.getInstance();
//     String forwardedById = prefs.getString('id') ?? 'Unknown';
//     String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
//     String designationID = prefs.getString('Designation_id') ?? 'Unknown';
//     String? type = prefs.getString('Designation');
//
//     DateTime shiftingDate = DateTime.now();
//     final formattedDate = DateFormat('dd-MM-yyyy').format(shiftingDate!);
//
//     Map<String, dynamic> productsMap = {};
//
//     // -- Prefixes for search
//     Set<String> prefixes = {};
//     void addPrefixes(String str) {
//       for (int i = 1; i <= str.length; i++) {
//         prefixes.add(str.substring(0, i));
//       }
//     }
//
//     addPrefixes((customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
//     addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
//     addPrefixes(customerId.toLowerCase());
//
//     final ticketData = {
//       'CUSTOMER_MESSAGE': messageController.text,
//       'CUSTOMER_ID': pro.selectedCustomerID,
//       'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
//       'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
//       'FLOOR': customerData['FLOOR'] ?? '',
//       'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
//       'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
//       'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
//       'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
//       'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
//       'REGION': customerData['REGION'] ?? '',
//       'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
//       'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? 0,
//       'CUSTOMER_PRICE': customerData['CUSTOMER_PRICE'] ?? 0,
//       'ADDED_BY_NAME': forwardedByName,
//       'DATE': DateTime.now().toLocal().toString().split(' ')[0],
//       'TIME': DateTime.now().toLocal().toString().split(' ')[1],
//       'FORWARDED_BY_ID': forwardedById,
//       'FORWARDED_BY_NAME': forwardedByName,
//       'ROLE': selectedRole,
//       'ASSIGNED_TO': selectedRole,
//       'ASSIGNED_STAFF_ID': selectedAgents.map((a) => a.agentID).toList(),
//       'ASSIGNED_ROUTE': routeId,
//       'CREATED_AT': FieldValue.serverTimestamp(),
//       'CALL_TYPE': "SHIFT_LOCATION",
//       'PAYMENT_TYPE': _radioVal,
//       // 'SHIFTING_DATE': _shiftingDate,
//       'SHIFTING_DATE': formattedDate,
//       'ADDED_ADMIN_TYPE': type,
//
//       'SEARCHABLE_FIELD': prefixes.toList(),
//
//       'SHIFTED_STATUS': "PENDING",
//       'LOCATION': customerData['LOCATION'] ?? '-',
//       'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '-',
//       'STREET_NAME': customerData['STREET_NAME'] ?? '-',
//       'REGION_ID': customerData['REGION_ID'] ?? '-',
//       'CALL_TYPE_STATUS': 'PENDING',
//       'DOC_ID': key,
//       'CALLED_STATUS': "Pending",
//     };
//
//     for (var product in selectedProductsForCC) {
//       productsMap[product.productName] = {
//         'NAME': product.productName,
//         'PRICE': product.productPrice.toString(),
//         'PLAN': product.productPlan,
//         'TOTAL_PRICE': product.priceForFirebase.toString(),
//         'CATEGORY': product.productCategory,
//         'QUANTITY': product.quantity.toString(),
//       };
//     }
//     // Add the products map to the main map for new customers
//
//     ticketData["PRODUCTS"] = productsMap;
//
// // Add only non-empty values
//     ///asif 111
//
//     if (streetNameForShiftCustomerController.text.isNotEmpty) {
//       print("here 0000000000000");
//
//       ticketData['SHIFTED_STREET_NAME'] =
//           streetNameForShiftCustomerController.text;
//     }
//
//     final loc = mapPro.selectedLocation;
//     if (loc != null && loc.latitude != 0.0 && loc.longitude != 0.0) {
//       ticketData['SHIFTED_STREET_LAT'] = loc.latitude;
//       ticketData['SHIFTED_STREET_LONG'] = loc.longitude;
//     }
//
//     if (mapPro.address.isNotEmpty) {
//       print("here 1111111");
//       ticketData['SHIFTING_LOCATION'] = mapPro.address;
//     }
//
//     if (landmarkShiftCustomerController.text.isNotEmpty) {
//       ticketData['SHIFTED_LAND_MARK'] = landmarkShiftCustomerController.text;
//     }
//     if (buildingNameShiftCustomerController.text.isNotEmpty) {
//       ticketData['SHIFTED_BUILDING_NAME'] =
//           buildingNameShiftCustomerController.text;
//     }
//     if (buildingNumberShiftCustomerController.text.isNotEmpty) {
//       ticketData['SHIFTED_BUILDING_NUMBER'] =
//           buildingNumberShiftCustomerController.text;
//     }
//     if (floorNumberShiftCustomerController.text.isNotEmpty) {
//       ticketData['SHIFTED_FLOOR'] = floorNumberShiftCustomerController.text;
//     }
//
//     if (roomNumberShiftCustomerController.text.isNotEmpty) {
//       ticketData['SHIFTED_ROOM_NUMBER'] =
//           roomNumberShiftCustomerController.text;
//     }
//     if (bottlesCarriedShiftCustomerController.text.isNotEmpty) {
//       ticketData['DSR_IN_SHIFT'] = bottlesCarriedShiftCustomerController.text;
//     }
//     if (bottlesNeededShiftCustomerController.text.isNotEmpty) {
//       final parsedBottles =
//           int.tryParse(bottlesNeededShiftCustomerController.text);
//       ticketData['REQUIRED_BOTTLES'] = parsedBottles;
//     }
//     if (selectedShiftedRegion != null) {
//       ticketData['SHIFTED_REGION'] = selectedShiftedRegion;
//     }
//     if (routeNo != null) {
//       ticketData['SHIFTED_ROUTE'] = routeNo;
//     }
//
//     ///asif 111
//
//     // Handle image upload to Firebase Storage
//     if (compressedImage != null) {
//       ticketData['image'] = Blob(compressedImage!);
//     }
//
//     // db
//     //     .collection("CUSTOMERS")
//     //     .doc(pro.selectedCustomerID)
//     //     .set(ticketData, SetOptions(merge: true));
//
//     print(designationID + selectedJobRoll.jobRollID + "jgdfjsgdjfsgdjfhhj");
//     if (designationID == selectedJobRoll.jobRollID) {
//       db
//           .collection("CUSTOMER_CARE_PENDING_TASKS")
//           .doc(key)
//           .set(ticketData, SetOptions(merge: true));
//     } else {
//       db
//           .collection("CUSTOMER_CARE_LOGS")
//           .doc(key)
//           .set(ticketData, SetOptions(merge: true));
//     }
//
//     // } else {
//     db
//         .collection("CUSTOMER_LOGS")
//         .doc(key)
//         .set(ticketData, SetOptions(merge: true));
//     pro.fetchLastThreeActivityLogs(pro.selectedCustomerID);
//     clearCustomerMessage();
//     return TicketResult(success: true, message: 'Added successfully');
//     // }
//     // catch (e) {
//     //   return TicketResult(
//     //       success: false, message: 'Failed to add shift location: $e');
//     // }
//   }

  Future<void> updateCustomerRoutes(
    String customerId,
    String newRoute,
    String newRegion,
  ) async {
    final custRef = db.collection('CUSTOMERS').doc(customerId);
    final snap = await custRef.get();

    // Build a clean List<Map<String,dynamic>>
    final List<Map<String, dynamic>> routes = [];

    final existing = snap.data()?['previousRoutes'];
    if (existing is List) {
      for (final r in existing) {
        if (r is Map) {
          routes.add({
            'ROUTE': r['ROUTE'],
            'REGION': r['REGION'],
            'STATUS': 'PREVIOUS',
            // 'ADDED_AT': r['ADDED_AT'], // keep old timestamp if any
          });
        }
      }
    }

    // Add the new current route
    routes.add({
      'ROUTE': newRoute,
      'REGION': newRegion,
      'STATUS': 'CURRENT',
      // 'ADDED_AT': FieldValue.serverTimestamp(),
    });

    // Merge into the document
    await custRef.set({'previousRoutes': routes}, SetOptions(merge: true));
  }

  bool _isShiftLocationLoading = false;

  bool get isShiftLocationLoading => _isShiftLocationLoading;

  set isShiftLocationLoading(bool val) {
    _isShiftLocationLoading = val;
    notifyListeners();
  }

  Future<TicketResult> addShiftLocation(
    String customerId,
    BuildContext context,
    String routeId,
  ) async {
    isShiftLocationLoading = true;

    final pro = Provider.of<ActivityLogsProvider>(context, listen: false);
    final mapPro = Provider.of<MapProvider>(context, listen: false);
    final salesExPro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);

    print(regionsList.map(
      (e) => e.regionName,
    ));
    print(regionsList.map(
      (e) => e.isSelected,
    ));
    print("regionsList.map((e) => e.regionName,)");
    final selectedJobRoll = fetchShiftLocationJobRolesList.firstWhere(
      (role) => role.isJobRollSelected,
      orElse: () => JobRolls(
          isJobRollSelected: false, jobRollID: "", jobRollName: 'No Role'),
    );

    final selectedRole = selectedJobRoll.jobRollName;
    final key = DateTime.now().microsecondsSinceEpoch.toString();

    // Get customer snapshot
    final customerDoc =
        await db.collection("CUSTOMERS").doc(pro.selectedCustomerID).get();
    if (!customerDoc.exists) {
      return TicketResult(success: false, message: 'Customer not found');
    }
    final customerData = customerDoc.data() as Map<String, dynamic>;

    final prefs = await SharedPreferences.getInstance();
    final forwardedById = prefs.getString('id') ?? 'Unknown';
    final forwardedByName = prefs.getString('user_name') ?? 'Unknown';
    final designationID = prefs.getString('Designation_id') ?? 'Unknown';
    final type = prefs.getString('Designation');

    final formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    Map<String, dynamic> previousRouteMap = {};

    // Prefixes for search
    final prefixes = <String>{};
    void addPrefixes(String s) {
      for (int i = 1; i <= s.length; i++) prefixes.add(s.substring(0, i));
    }

    addPrefixes((customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
    addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
    addPrefixes((customerData['CUSTOMER_CODE'] ?? '').toString());
    addPrefixes(key.toLowerCase());
    addPrefixes(customerId.toLowerCase());

    // Build products map
    final Map<String, dynamic> productsMap = {};
    for (var product in selectedProductsForCC) {
      productsMap[product.productName] = {
        'NAME': product.productName,
        'PRICE': product.productPrice.toString(),
        'PLAN': product.productPlan,
        'TOTAL_PRICE': product.priceForFirebase.toString(),
        'CATEGORY': product.productCategory,
        'QUANTITY': product.quantity.toString(),
      };
    }

    final ticketData = <String, dynamic>{
      'ORDER_NUMBER': generateShortOrderNumber('SL'),
      'CUSTOMER_MESSAGE': messageController.text,
      'CUSTOMER_ID': pro.selectedCustomerID,
      'CUSTOMER_ADDED_BY_ID': customerData['ADDED_BY_ID'] ?? '',
      'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
      'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
      'FLOOR': customerData['FLOOR'] ?? '',
      'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
      'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? [],
      'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
      'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
      'ROUTE': customerData['ROUTE_NUMBER'] ?? '',
      'REGION': customerData['REGION'] ?? '',
      'REGION_ID': customerData['REGION_ID'] ?? '-',
      'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
      'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? 0,
      'CUSTOMER_PRICE': _parseToInt(customerData['CUSTOMER_PRICE']),
      'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? 0,
      'LAND_MARK': customerData['LAND_MARK'] ?? 0,
      'ADDED_BY_NAME': forwardedByName,
      'DATE': DateTime.now().toLocal().toString().split(' ')[0],
      'TIME': DateTime.now().toLocal().toString().split(' ')[1],
      'FORWARDED_BY_ID': forwardedById,
      'FORWARDED_BY_NAME': forwardedByName,
      'ROLE': selectedRole,
      'ASSIGNED_TO': selectedRole,
      'ASSIGNED_STAFF_ID': selectedRole == 'Route'
          ? []
          : selectedAgents.map((a) => a.agentID).toList(),
      "ASSIGNED_STAFF_NAME": selectedRole == 'Route'
          ? []
          : selectedAgents.map((a) => a.agentName).toList(),
      'ASSIGNED_ROUTE':
          selectedRole == 'Route' ? (selectedPhoneOrderRouteId ?? '') : '',

      // 'ASSIGNED_ROUTE': routeId,
      'CREATED_AT': FieldValue.serverTimestamp(),
      'EFFECTIVE_DATE': shiftingDate,
      'CALL_TYPE': "SHIFT_LOCATION",
      'PAYMENT_TYPE': _radioVal,
      'SHIFTING_DATE': formattedDate,
      'ADDED_ADMIN_TYPE': type,
      'SEARCHABLE_FIELD': prefixes.toList(),
      'SHIFTED_STATUS': "PENDING",
      'LOCATION': customerData['LOCATION'] ?? '-',
      'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '-',
      'STREET_NAME': customerData['STREET_NAME'] ?? '-',
      'REGION_ID': customerData['REGION_ID'] ?? '-',
      'CALL_TYPE_STATUS': 'PENDING',
      'DOC_ID': key,
      'CALLED_STATUS': "Pending",
      'PRODUCTS': productsMap,
      'SELECTED_CHANNEL': selectedActionLabel,
      'DELIVERY_DAY': salesExPro.selectedDeliveryDays,
      'SHIFTING_DELIVERY': salesExPro.selectedDeliveryDays,
    };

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

    ticketData['ORDERED_PRODUCTS'] =
        convertProductsToMap(selectedProductsForCC);

    // Always save all shift details, even if empty (set to "" or 0)
    ticketData['SHIFTED_STREET_NAME'] =
        streetNameForShiftCustomerController.text.trim();

    final loc = mapPro.selectedLocation;
    if (loc != null && loc.latitude != 0.0 && loc.longitude != 0.0) {
      ticketData['SHIFTED_STREET_LAT'] = loc.latitude;
      ticketData['SHIFTED_STREET_LONG'] = loc.longitude;
    } else {
      ticketData['SHIFTED_STREET_LAT'] = 0.0;
      ticketData['SHIFTED_STREET_LONG'] = 0.0;
    }

    ticketData['SHIFTING_LOCATION'] = mapPro.address.trim();
    ticketData['SHIFTED_LOCATION'] =
        salesExPro.enquiryCustomerLocationCt.text.trim();
    ticketData['SHIFTED_LAND_MARK'] =
        landmarkShiftCustomerController.text.trim();
    ticketData['SHIFTED_BUILDING_NAME'] =
        buildingNameShiftCustomerController.text.trim();
    ticketData['SHIFTED_BUILDING_NUMBER'] =
        buildingNumberShiftCustomerController.text.trim();
    ticketData['SHIFTED_FLOOR'] =
        floorNumberShiftCustomerController.text.trim();
    ticketData['SHIFTED_ROOM_NUMBER'] =
        roomNumberShiftCustomerController.text.trim();
    ticketData['DSR_IN_SHIFT'] =
        bottlesCarriedShiftCustomerController.text.trim();

    // REQUIRED_BOTTLES should always be an int (0 if empty)
    final parsedBottles =
        int.tryParse(bottlesNeededShiftCustomerController.text.trim()) ?? 0;
    ticketData['REQUIRED_BOTTLES'] = parsedBottles;

    // SHIFTED_REGION and SHIFTED_REGION_ID
    if (regionList.any((r) => r.isSelected)) {
      final selectedRegion = regionList.firstWhere((r) => r.isSelected);
      ticketData['SHIFTED_REGION'] = selectedRegion.regionName;
      ticketData['SHIFTED_REGION_ID'] = selectedRegion.regionId;
    } else {
      ticketData['SHIFTED_REGION'] = "";
      ticketData['SHIFTED_REGION_ID'] = "";
    }

    // SHIFTED_ROUTE (always set, even if empty)
    ticketData['SHIFTED_ROUTE'] = routeNo?.trim() ?? "";

    // SHIFTED_ROUTE_ID (get from route if available, otherwise empty)
    String? routeIdValue = "";
    final resolvedRouteNo = routeNo?.trim() ?? "";
    if (resolvedRouteNo.isNotEmpty) {
      // Try to get ROUTE_ID from ROUTES collection
      try {
        var routeDoc = await db
            .collection("ROUTES")
            .where("ROUTE_NO", isEqualTo: resolvedRouteNo)
            .limit(1)
            .get();
        if (routeDoc.docs.isEmpty) {
          final parsedInt = int.tryParse(resolvedRouteNo);
          if (parsedInt != null) {
            routeDoc = await db
                .collection("ROUTES")
                .where("ROUTE_NO", isEqualTo: parsedInt)
                .limit(1)
                .get();
          }
        }
        if (routeDoc.docs.isNotEmpty) {
          routeIdValue = routeDoc.docs.first.id;
        }
      } catch (e) {
        print("Error fetching ROUTE_ID: $e");
      }
    }
    ticketData['SHIFTED_ROUTE_ID'] = routeIdValue;

    // SHIFTED_BUILDING_ID (use building document ID if available)
    if (selectedBuilding != null && selectedBuilding!.id.isNotEmpty) {
      ticketData['SHIFTED_BUILDING_ID'] = selectedBuilding!.id;
    } else {
      ticketData['SHIFTED_BUILDING_ID'] = "";
    }

    // --- Firestore writes ---
    print("--- SHIFT_LOCATION Details ---");
    print("SHIFTED_ROUTE: ${ticketData['SHIFTED_ROUTE']}");
    print("SHIFTED_ROUTE_ID: ${ticketData['SHIFTED_ROUTE_ID']}");
    print("SHIFTED_REGION: ${ticketData['SHIFTED_REGION']}");
    print("SHIFTED_REGION_ID: ${ticketData['SHIFTED_REGION_ID']}");
    print("SHIFTING_LOCATION: ${ticketData['SHIFTING_LOCATION']}");
    print("SHIFTED_BUILDING_NAME: ${ticketData['SHIFTED_BUILDING_NAME']}");
    print("SHIFTED_BUILDING_NUMBER: ${ticketData['SHIFTED_BUILDING_NUMBER']}");
    print("SHIFTED_BUILDING_ID: ${ticketData['SHIFTED_BUILDING_ID']}");
    print("SHIFTED_FLOOR: ${ticketData['SHIFTED_FLOOR']}");
    print("SHIFTED_ROOM_NUMBER: ${ticketData['SHIFTED_ROOM_NUMBER']}");
    print("SHIFTED_STREET_NAME: ${ticketData['SHIFTED_STREET_NAME']}");
    print("DSR_IN_SHIFT: ${ticketData['DSR_IN_SHIFT']}");
    print("REQUIRED_BOTTLES: ${ticketData['REQUIRED_BOTTLES']}");
    print("---------------------------------------");
    if (designationID == selectedJobRoll.jobRollID) {
      await db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));
    } else {
      await db
          .collection("CUSTOMER_CARE_LOGS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));
    }

    await db
        .collection("CUSTOMER_LOGS")
        .doc(key)
        .set(ticketData, SetOptions(merge: true));

    // âœ… Update the route history AFTER ticket is saved
    await updateCustomerRoutes(
      pro.selectedCustomerID,
      routeId,
      customerData['REGION'] ?? '',
    );

    pro.fetchLastThreeActivityLogs(pro.selectedCustomerID);
    clearCustomerMessage();
    isShiftLocationLoading = false;

    return TicketResult(success: true, message: 'Added successfully');
  }

  bool isEditing = false;

  // Future<TicketResult> editShiftLocation(
  //   String customerId,
  //   String callType,
  //   String docId,
  //   context,
  //   String routeId,
  // ) async {
  //   print("regionsList.map((e) => e.regionName,111111111)");

  //   final mapPro = Provider.of<MapProvider>(context, listen: false);

  //   try {
  //     PendingTasksProvider pendingTaskPro =
  //         Provider.of<PendingTasksProvider>(context, listen: false);

  //     print("Editing started");
  //     final prefs = await SharedPreferences.getInstance();
  //     String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
  //     String forwardedById = prefs.getString('id') ?? 'Unknown';
  //     String designationID = prefs.getString('Designation_id') ?? 'Unknown';

  //     final selectedJobRoll = fetchShiftLocationJobRolesList.firstWhere(
  //       (role) => role.isJobRollSelected == true,
  //       orElse: () => JobRolls(
  //           isJobRollSelected: false, jobRollID: "", jobRollName: 'No Role'),
  //     );

  //     String selectedRole = selectedJobRoll.jobRollName;
  //     String selectedJobRollID = selectedJobRoll.jobRollID;

  //     String selectedShiftedRegion = regionsList
  //         .firstWhere((region) => region.isSelected,
  //             orElse: () => RegionModel("", "", false))
  //         .regionName;

  //     String formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

  //     DocumentSnapshot customerDoc =
  //         await db.collection("CUSTOMERS").doc(customerId).get();

  //     if (!customerDoc.exists) {
  //       return TicketResult(
  //           success: false,
  //           message: 'Customer not found in database    zzzzzxxxx');
  //     }

  //     Map<String, dynamic> customerData =
  //         customerDoc.data() as Map<String, dynamic>;
  //     // print("âœ… Previous Data:");
  //     // customerData.forEach((key, value) {
  //     //   print("  $key: $value");
  //     // });
  //     Map<String, dynamic> updatedData = {
  //       'SHIFTING_DATE': formattedDate,
  //       'PAYMENT_TYPE': _radioVal,
  //       'ASSIGNED_TO': selectedRole,
  //     };
  //     // print("\nâœï¸ Updated Data:");
  //     // updatedData.forEach((key, value) {
  //     //   print("  $key: $value");
  //     // });

  //     // Always save all shift details, even if empty (set to "" or 0)
  //     updatedData['SHIFTING_LOCATION'] = mapPro.address.trim();
  //     updatedData['SHIFTED_STREET_NAME'] =
  //         streetNameForShiftCustomerController.text.trim();
  //     updatedData['SHIFTED_LAND_MARK'] =
  //         landmarkShiftCustomerController.text.trim();
  //     updatedData['SHIFTED_BUILDING_NAME'] =
  //         buildingNameShiftCustomerController.text.trim();
  //     updatedData['SHIFTED_BUILDING_NUMBER'] =
  //         buildingNumberShiftCustomerController.text.trim();
  //     updatedData['SHIFTED_FLOOR'] =
  //         floorNumberShiftCustomerController.text.trim();
  //     updatedData['SHIFTED_ROOM_NUMBER'] =
  //         roomNumberShiftCustomerController.text.trim();
  //     updatedData['DSR_IN_SHIFT'] =
  //         bottlesCarriedShiftCustomerController.text.trim();

  //     // REQUIRED_BOTTLES should always be an int (0 if empty)
  //     final parsedBottles =
  //         int.tryParse(bottlesNeededShiftCustomerController.text.trim()) ?? 0;
  //     updatedData['REQUIRED_BOTTLES'] = parsedBottles;

  //     // SHIFTED_REGION and SHIFTED_REGION_ID
  //     updatedData['SHIFTED_REGION'] = selectedShiftedRegion.trim();
  //     if (selectedShiftedRegion.isNotEmpty) {
  //       final selectedRegionObj = regionList.firstWhere(
  //         (r) => r.regionName == selectedShiftedRegion,
  //         orElse: () => RegionModel("", "", false),
  //       );
  //       updatedData['SHIFTED_REGION_ID'] = selectedRegionObj.regionId.isNotEmpty
  //           ? selectedRegionObj.regionId
  //           : "";
  //     } else {
  //       updatedData['SHIFTED_REGION_ID'] = "";
  //     }

  //     // SHIFTED_ROUTE (always set, even if empty)
  //     // SHIFTED_ROUTE (always set, even if empty)
  //     updatedData['SHIFTED_ROUTE'] = routeNo?.trim() ?? "";
  //     updatedData['ASSIGNED_ROUTE'] =
  //         selectedRole == 'Route' ? (selectedPhoneOrderRouteId ?? '') : '';

  //     if (compressedImage != null) {
  //       updatedData['image'] = Blob(compressedImage!);
  //     }

  //     if (selectedShiftDeliveryDays.isNotEmpty) {
  //       updatedData['DELIVERY_DAY'] = selectedShiftDeliveryDays;
  //     }

  //     Map<String, Map<String, dynamic>> convertProductsToMap(
  //         List<SelectedProduct> products) {
  //       return {
  //         for (var product in products)
  //           product.productID ?? 'unknown': {
  //             'NAME': product.productName ?? '',
  //             'PRICE': product.productPrice ?? 0.0,
  //             'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
  //             'CATEGORY': product.productCategory ?? '',
  //             'QUANTITY': product.quantity ?? 0,
  //           }
  //       };
  //     }

  //     updatedData['ORDERED_PRODUCTS'] =
  //         convertProductsToMap(selectedProductsForCC);

  //     /// Update in CUSTOMERS
  //     await db
  //         .collection("CUSTOMERS")
  //         .doc(docId)
  //         .set(updatedData, SetOptions(merge: true));

  //     String key = DateTime.now().millisecondsSinceEpoch.toString();

  //     /// Build complete ticket data for updating logs
  //     final fullTicketData = {
  //       ...customerData,
  //       ...updatedData,
  //       'CUSTOMER_ID': customerId,
  //       'FORWARDED_BY_ID': forwardedById,
  //       'FORWARDED_BY_NAME': forwardedByName,
  //       'ROLE': selectedRole,
  //       'DATE': DateTime.now().toLocal().toString().split(' ')[0],
  //       'TIME': DateTime.now().toLocal().toString().split(' ')[1],
  //       'CALL_TYPE': "SHIFT_LOCATION",
  //       'CREATED_AT': FieldValue.serverTimestamp(),
  //       'SEARCHABLE_FIELD': [
  //         customerData['CUSTOMER_NAME']?.toLowerCase() ?? '',
  //         customerData['CUSTOMER_PHONE'] ?? '',
  //         customerId.toLowerCase()
  //       ],
  //       'CUSTOMER_STATUS': 'PENDING',
  //       'LOCATION': customerData['LOCATION'] ?? '-',
  //       'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '-',
  //       'STREET_NAME': customerData['STREET_NAME'] ?? '-',
  //       'REGION_ID': customerData['REGION_ID'] ?? '-',
  //       'DOC_ID': key,
  //     };
  //     // print("\nðŸ“¦ Final Merged Ticket Data to Update:");
  //     // fullTicketData.forEach((key, value) {
  //     //   print("  $key: $value");
  //     // });

  //     /// Update in task or log based on designation
  //     if (designationID != selectedJobRoll.jobRollID) {
  //       final pendingDoc =
  //           await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docId).get();

  //       final pendingData = pendingDoc.data() ?? {};

  //       // Transfer full pendingData to CUSTOMER_CARE_LOGS
  //       await db
  //           .collection("CUSTOMER_CARE_LOGS")
  //           .doc(docId)
  //           .set(pendingData, SetOptions(merge: true));

  //       // Optionally, delete the document from CUSTOMER_CARE_PENDING_TASKS
  //       await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docId).delete();
  //     }

  //     print(designationID + selectedJobRoll.jobRollID);
  //     if (designationID == selectedJobRoll.jobRollID) {
  //       await db
  //           .collection("CUSTOMER_CARE_PENDING_TASKS")
  //           .doc(docId)
  //           .set(fullTicketData, SetOptions(merge: true));
  //     } else {
  //       await db
  //           .collection("CUSTOMER_CARE_LOGS")
  //           .doc(docId)
  //           .set(fullTicketData, SetOptions(merge: true));
  //     }

  //     print("Editing completed");
  //     fetchInitalActivities(callType);
  //     pendingTaskPro.fetchInitalPendingTasks(callType, context);
  //     resetAndFetchActivities(callType);
  //     clearCustomerMessage();
  //     return TicketResult(
  //         success: true, message: 'Shift details updated successfully');
  //   } catch (e) {
  //     return TicketResult(
  //         success: false, message: 'Failed to update shift: $e');
  //   }
  // }

  Future<TicketResult> editShiftLocation(
    String customerId,
    String callType,
    String docId,
    context,
    String routeId,
  ) async {
    print("=========================================================");
    print("=== [DEBUG START] editShiftLocation ===");
    print(
        "Received Arguments -> customerId: '$customerId', docId: '$docId', callType: '$callType', routeId: '$routeId'");
    print("=========================================================");

    final mapPro = Provider.of<MapProvider>(context, listen: false);
    final salesExPro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);

    try {
      PendingTasksProvider pendingTaskPro =
          Provider.of<PendingTasksProvider>(context, listen: false);

      print("[DEBUG] Fetching SharedPreferences...");
      final prefs = await SharedPreferences.getInstance();
      String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      String forwardedById = prefs.getString('id') ?? 'Unknown';
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';
      print(
          "[DEBUG] Prefs -> Name: $forwardedByName, ID: $forwardedById, Designation ID: $designationID");

      print("[DEBUG] Evaluating Selected Job Roll...");
      final selectedJobRoll = fetchShiftLocationJobRolesList.firstWhere(
        (role) => role.isJobRollSelected == true,
        orElse: () => JobRolls(
            isJobRollSelected: false, jobRollID: "", jobRollName: 'No Role'),
      );

      String selectedRole = selectedJobRoll.jobRollName;
      String selectedJobRollID = selectedJobRoll.jobRollID;
      print(
          "[DEBUG] Selected Job Roll -> Name: $selectedRole, ID: $selectedJobRollID");

      print("[DEBUG] Evaluating Selected Region...");
      String selectedShiftedRegion = regionsList
          .firstWhere((region) => region.isSelected,
              orElse: () => RegionModel("", "", false))
          .regionName;
      print("[DEBUG] Selected Shifted Region Name: '$selectedShiftedRegion'");

      String formattedDate = DateFormat('dd-MM-yyyy').format(DateTime.now());

      print(
          "[DEBUG] STEP 1: Fetching CUSTOMERS document using customerId: '$customerId'");
      DocumentSnapshot customerDoc =
          await db.collection("CUSTOMERS").doc(customerId).get();

      print("[DEBUG] Customer Doc Exists? : ${customerDoc.exists}");
      if (!customerDoc.exists) {
        print(
            "[⛔ ERROR] Customer document does NOT exist for ID: '$customerId'");
        print("=== [DEBUG END - FAILED] ===");
        return TicketResult(
            success: false, message: 'Customer not found in database');
      }

      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;
      print(
          "[DEBUG] Customer Data fetched successfully. Name: ${customerData['CUSTOMER_NAME']}");

      DocumentSnapshot oldDoc =
          await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docId).get();
      if (!oldDoc.exists) {
        oldDoc = await db.collection("CUSTOMER_CARE_LOGS").doc(docId).get();
      }
      Map<String, dynamic>? oldDocData = oldDoc.data() as Map<String, dynamic>?;

      // ✅ updatedData with CUSTOMER_MESSAGE fix
      Map<String, dynamic> updatedData = {
        'EFFECTIVE_DATE': shiftingDate,
        'SHIFTING_DATE': formattedDate,
        'PAYMENT_TYPE': _radioVal,
        'ASSIGNED_TO': selectedRole,
        'CUSTOMER_MESSAGE': messageController.text.trim(), // ✅ message save
      };

      updatedData['SHIFTING_LOCATION'] = mapPro.address.trim();
      updatedData['SHIFTED_LOCATION'] =
          salesExPro.enquiryCustomerLocationCt.text.trim();
      updatedData['SHIFTED_STREET_NAME'] =
          streetNameForShiftCustomerController.text.trim();
      updatedData['SHIFTED_LAND_MARK'] =
          landmarkShiftCustomerController.text.trim();
      updatedData['SHIFTED_BUILDING_NAME'] =
          buildingNameShiftCustomerController.text.trim();
      updatedData['SHIFTED_BUILDING_NUMBER'] =
          buildingNumberShiftCustomerController.text.trim();
      updatedData['SHIFTED_FLOOR'] =
          floorNumberShiftCustomerController.text.trim();
      updatedData['SHIFTED_ROOM_NUMBER'] =
          roomNumberShiftCustomerController.text.trim();
      updatedData['DSR_IN_SHIFT'] =
          bottlesCarriedShiftCustomerController.text.trim();

      final parsedBottles =
          int.tryParse(bottlesNeededShiftCustomerController.text.trim()) ?? 0;
      updatedData['REQUIRED_BOTTLES'] = parsedBottles;

      updatedData['SHIFTED_REGION'] = selectedShiftedRegion.trim();
      if (selectedShiftedRegion.isNotEmpty) {
        final selectedRegionObj = regionList.firstWhere(
          (r) => r.regionName == selectedShiftedRegion,
          orElse: () => RegionModel("", "", false),
        );
        updatedData['SHIFTED_REGION_ID'] = selectedRegionObj.regionId.isNotEmpty
            ? selectedRegionObj.regionId
            : "";
      } else {
        updatedData['SHIFTED_REGION_ID'] = "";
      }

      updatedData['SHIFTED_ROUTE'] = routeNo?.trim() ?? "";
      updatedData['ASSIGNED_ROUTE'] =
          selectedRole == 'Route' ? (selectedPhoneOrderRouteId ?? '') : '';

      if (compressedImage != null) {
        updatedData['image'] = Blob(compressedImage!);
      }

      updatedData['DELIVERY_DAY'] = salesExPro.selectedDeliveryDays;
      updatedData['SHIFTING_DELIVERY'] = salesExPro.selectedDeliveryDays;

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

      updatedData['ORDERED_PRODUCTS'] =
          convertProductsToMap(selectedProductsForCC);

      // ✅ FIX 1: Update CUSTOMERS using customerId (not docId)
      print(
          "[DEBUG] STEP 2: Updating CUSTOMERS collection using customerId: '$customerId'");
      await db
          .collection("CUSTOMERS")
          .doc(customerId) // ✅ customerId, not docId
          .set(updatedData, SetOptions(merge: true));
      print("[DEBUG] CUSTOMERS document updated successfully.");

      // ✅ FIX 2: Use existing docId + preserve CUSTOMER_STATUS
      final fullTicketData = {
        ...customerData,
        ...updatedData,
        'ORDER_NUMBER':
            oldDocData?['ORDER_NUMBER'] ?? generateShortOrderNumber('SL'),
        'CUSTOMER_ID': customerId,
        'FORWARDED_BY_ID': forwardedById,
        'FORWARDED_BY_NAME': forwardedByName,
        'ROLE': selectedRole,
        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'CALL_TYPE': "SHIFT_LOCATION",
        'CREATED_AT': FieldValue.serverTimestamp(),
        'SEARCHABLE_FIELD': [
          customerData['CUSTOMER_NAME']?.toLowerCase() ?? '',
          customerData['CUSTOMER_PHONE'] ?? '',
          customerId.toLowerCase()
        ],
        'CUSTOMER_STATUS':
            customerData['CUSTOMER_STATUS'] ?? 'PENDING', // ✅ preserve status
        'LOCATION': customerData['LOCATION'] ?? '-',
        'MAIN_ROAD': customerData['MAIN_ROAD'] ?? '-',
        'STREET_NAME': customerData['STREET_NAME'] ?? '-',
        'REGION_ID': customerData['REGION_ID'] ?? '-',
        'DOC_ID': docId, // ✅ existing docId, not new timestamp
      };

      print(
          "[DEBUG] STEP 3: Managing Pending Tasks and Logs. designationID: '$designationID', selectedJobRollID: '$selectedJobRollID'");

      if (designationID != selectedJobRoll.jobRollID) {
        print(
            "[DEBUG] Designation mismatch. Moving task from PENDING_TASKS to LOGS for docId: '$docId'");
        final pendingDoc =
            await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docId).get();

        final pendingData = pendingDoc.data() ?? {};

        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(docId)
            .set(pendingData, SetOptions(merge: true));

        await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docId).delete();
        print("[DEBUG] Moved and deleted from PENDING_TASKS.");
      }

      if (designationID == selectedJobRoll.jobRollID) {
        print(
            "[DEBUG] Writing to CUSTOMER_CARE_PENDING_TASKS for docId: '$docId'");
        await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(docId) // ✅ existing docId
            .set(fullTicketData, SetOptions(merge: true));
      } else {
        print("[DEBUG] Writing to CUSTOMER_CARE_LOGS for docId: '$docId'");
        await db
            .collection("CUSTOMER_CARE_LOGS")
            .doc(docId) // ✅ existing docId
            .set(fullTicketData, SetOptions(merge: true));
      }

      await db
          .collection("CUSTOMER_LOGS")
          .doc(docId)
          .set(fullTicketData, SetOptions(merge: true));

      print("[DEBUG] STEP 4: Refreshing UI Providers & Activities...");
      fetchInitalActivities(callType);
      pendingTaskPro.fetchInitalPendingTasks(callType, context);
      resetAndFetchActivities(callType);
      clearCustomerMessage();

      print("=== [DEBUG END - SUCCESS] ===");
      print("=========================================================");
      return TicketResult(
          success: true, message: 'Shift details updated successfully');
    } catch (e, stacktrace) {
      print(
          "[⛔ CRITICAL ERROR] Catch Block Triggered in editShiftLocation: $e");
      print("Stacktrace: $stacktrace");
      print("=== [DEBUG END - EXCEPTION] ===");
      print("=========================================================");
      return TicketResult(
          success: false, message: 'Failed to update shift: $e');
    }
  }

  /// SalesManager: Edit Shift Location (only update fields shown in `EditShiftLocationScreen`)
  /// - Updates ONLY: SHIFTING_DATE, SHIFTING_LOCATION, SHIFTED_* fields, DSR_IN_SHIFT, REQUIRED_BOTTLES, image
  /// - Does NOT touch: ASSIGNED_TO, PAYMENT_TYPE, ORDERED_PRODUCTS, etc.
  /// - Writes ONLY to `CUSTOMER_CARE_LOGS/{taskDocId}`
  Future<TicketResult> editShiftLocationSalesManager({
    required String taskDocId,
    required BuildContext context,
  }) async {
    final mapPro = Provider.of<MapProvider>(context, listen: false);

    try {
      final updatedData = <String, dynamic>{};

      if (shiftingDate != null) {
        updatedData['SHIFTING_DATE'] =
            DateFormat('dd-MM-yyyy').format(shiftingDate!);
      }

      // SHIFTING_LOCATION from MapProvider
      final addr = mapPro.address.trim();
      if (addr.isNotEmpty) {
        updatedData['SHIFTING_LOCATION'] = addr;
      } else if (mapPro.selectedLocation != null) {
        // Fallback: if address is empty but location is selected, use coordinates as string
        updatedData['SHIFTING_LOCATION'] =
            '${mapPro.selectedLocation!.latitude}, ${mapPro.selectedLocation!.longitude}';
      }

      // Always save all shift details, even if empty (set to "" or 0)
      updatedData['SHIFTED_STREET_NAME'] =
          streetNameForShiftCustomerController.text.trim();
      updatedData['SHIFTED_LAND_MARK'] =
          landmarkShiftCustomerController.text.trim();
      updatedData['SHIFTED_BUILDING_NAME'] =
          buildingNameShiftCustomerController.text.trim();
      updatedData['SHIFTED_BUILDING_NUMBER'] =
          buildingNumberShiftCustomerController.text.trim();
      updatedData['SHIFTED_FLOOR'] =
          floorNumberShiftCustomerController.text.trim();
      updatedData['SHIFTED_ROOM_NUMBER'] =
          roomNumberShiftCustomerController.text.trim();
      updatedData['DSR_IN_SHIFT'] =
          bottlesCarriedShiftCustomerController.text.trim();

      // REQUIRED_BOTTLES should always be an int (0 if empty)
      final requiredBottles =
          int.tryParse(bottlesNeededShiftCustomerController.text.trim()) ?? 0;
      updatedData['REQUIRED_BOTTLES'] = requiredBottles;

      // SHIFTED_REGION and SHIFTED_REGION_ID from selected region
      final selectedShiftedRegion = regionList
          .firstWhere((r) => r.isSelected,
              orElse: () => RegionModel("", "", false))
          .regionName;
      updatedData['SHIFTED_REGION'] = selectedShiftedRegion.trim();
      if (selectedShiftedRegion.trim().isNotEmpty) {
        final selectedRegionObj = regionList.firstWhere(
          (r) => r.regionName == selectedShiftedRegion,
          orElse: () => RegionModel("", "", false),
        );
        updatedData['SHIFTED_REGION_ID'] = selectedRegionObj.regionId.isNotEmpty
            ? selectedRegionObj.regionId
            : "";
      } else {
        updatedData['SHIFTED_REGION_ID'] = "";
      }

      // SHIFTED_ROUTE - prioritize routeController.text (what user sees/selects)
      final routeFromController = routeController.text.trim();
      final routeFromNo = routeNo.trim();
      // Use controller first (user's selection), fallback to routeNo
      final selectedRoute =
          routeFromController.isNotEmpty ? routeFromController : routeFromNo;

      debugPrint(
          "🔵 Route Debug - routeController: '$routeFromController', routeNo: '$routeFromNo', selected: '$selectedRoute'");

      // Always save SHIFTED_ROUTE, even if empty
      updatedData['SHIFTED_ROUTE'] = selectedRoute;
      if (selectedRoute.isNotEmpty) {
        debugPrint("✅ Saving SHIFTED_ROUTE: '$selectedRoute'");
      } else {
        debugPrint("⚠️ No route selected - saving empty SHIFTED_ROUTE");
      }

      // SHIFTED_ROUTE_ID (get from route if available, otherwise empty)
      String? routeIdValue = "";
      if (selectedRoute.isNotEmpty) {
        try {
          var routeDoc = await db
              .collection("ROUTES")
              .where("ROUTE_NO", isEqualTo: selectedRoute)
              .limit(1)
              .get();
          if (routeDoc.docs.isEmpty) {
            final parsedInt = int.tryParse(selectedRoute);
            if (parsedInt != null) {
              routeDoc = await db
                  .collection("ROUTES")
                  .where("ROUTE_NO", isEqualTo: parsedInt)
                  .limit(1)
                  .get();
            }
          }
          if (routeDoc.docs.isNotEmpty) {
            routeIdValue = routeDoc.docs.first.id;
          }
        } catch (e) {
          print("Error fetching ROUTE_ID: $e");
        }
      }
      updatedData['SHIFTED_ROUTE_ID'] = routeIdValue;

      // Image
      if (compressedImage != null) {
        updatedData['image'] = Blob(compressedImage!);
      }

      // Delivery Days
      if (selectedShiftDeliveryDays.isNotEmpty) {
        updatedData['DELIVERY_DAY'] = selectedShiftDeliveryDays;
        debugPrint(
            "DEBUG: Saving DELIVERY_DAY to Firestore: $selectedShiftDeliveryDays");
      } else {
        debugPrint("âš ï¸  No delivery days selected for shift");
      }

      if (updatedData.isEmpty) {
        return TicketResult(success: false, message: 'Nothing to update');
      }

      print("--- EDIT SHIFT_LOCATION Updated Details ---");
      updatedData.forEach((key, value) {
        print("$key: $value");
      });
      print("-------------------------------------------");

      final logsRef = db.collection("CUSTOMER_CARE_LOGS").doc(taskDocId);
      await logsRef.set(updatedData, SetOptions(merge: true));

      // Also update PENDING_TASKS if it exists there, so salesman sees the updates
      final pendingRef =
          db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(taskDocId);
      await pendingRef.set(updatedData, SetOptions(merge: true));

      debugPrint(
          "âœ… Successfully updated CUSTOMER_CARE_LOGS and PENDING_TASKS for ID: $taskDocId");

      return TicketResult(success: true, message: 'Updated successfully');
    } catch (e) {
      debugPrint("Error updating shift location (SalesManager): $e");
      return TicketResult(success: false, message: 'Update failed: $e');
    }
  }

//   Future<TicketResult> addShiftLocation(String customerId) async {
//     print("asdasda");
//
//     final selectedJobRoll = jobRollsList.firstWhere(
//       (role) => role.isJobRollSelected == true,
//       orElse: () => JobRolls(
//           isJobRollSelected: false, jobRollID: "", jobRollName: 'No Role'),
//     );
//
//     String selectedRole = selectedJobRoll.jobRollName; // Selected Role Name
//     String selectedJobRollID = selectedJobRoll.jobRollID; // Selected Role ID
//
//     String selectedShiftedRegion = regionsList
//         .firstWhere(
//           (region) => region.isSelected,
//           orElse: () => RegionModel("", "", false), // Provide default values
//         )
//         .regionName;
//
//
//     String key = DateTime.now().microsecondsSinceEpoch.toString();
//
//     try {
//       // Fetch customer details from Firestore
//       DocumentSnapshot customerDoc =
//           await db.collection("CUSTOMERS").doc(customerId).get();
//
//       if (!customerDoc.exists) {
//         return TicketResult(
//             success: false, message: 'Customer not found in the database');
//       }
//
//       Map<String, dynamic> customerData =
//           customerDoc.data() as Map<String, dynamic>;
//
//       // Retrieve forwarded user details from SharedPreferences
//       final prefs = await SharedPreferences.getInstance();
//       String forwardedById = prefs.getString('id') ?? 'Unknown';
//       String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
//       String designationID = prefs.getString('Designation_id') ?? 'Unknown';
//       DateTime shiftingDate = DateTime.now();
//       final formattedDate = DateFormat('dd-MM-yyyy').format(shiftingDate!);
//       final ticketData = {
//         'CUSTOMER_ID': customerId,
//         'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
//         'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
//         'FLOOR': customerData['FLOOR'] ?? '',
//         'NAME': customerData['NAME'] ?? '',
//         'PHONE': customerData['PHONE'] ?? '',
//         'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
//         'ROUTE': customerData['ROUTE'] ?? '',
//         'REGION': customerData['REGION'] ?? '',
//         'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
//         'ADDED_BY_NAME': forwardedByName,
//         'DATE': DateTime.now().toLocal().toString().split(' ')[0],
//         'TIME': DateTime.now().toLocal().toString().split(' ')[1],
//         'FORWARDED_BY_ID': forwardedById,
//         'FORWARDED_BY_NAME': forwardedByName,
//         'ROLE': selectedRole,
//         'ASSIGNED_TO': selectedRole,
//         'CREATED_AT': FieldValue.serverTimestamp(),
//         'CALL_TYPE': "SHIFT_LOCATION",
//         'PAYMENT_TYPE': _radioVal,
//         // 'SHIFTING_DATE': _shiftingDate,
//         'SHIFTING_DATE': formattedDate,
//
//         'SEARCHABLE_FIELD': [
//           customerData['NAME']?.toLowerCase(),
//           customerData['PHONE'],
//           customerId
//         ],
//         'CUSTOMER_STATUS':"PENDING"
//       };
//
// // Add only non-empty values
//       if (streetNameForShiftCustomerController.text.isNotEmpty) {
//         ticketData['SHIFTED_STREET_NAME'] = streetNameForShiftCustomerController.text;
//       }
//       if (landmarkShiftCustomerController.text.isNotEmpty) {
//         ticketData['SHIFTED_LAND_MARK'] = landmarkShiftCustomerController.text;
//       }
//       if (buildingNameShiftCustomerController.text.isNotEmpty) {
//         ticketData['SHIFTED_BUILDING_NAME'] = buildingNameShiftCustomerController.text;
//       }
//       if (buildingNumberShiftCustomerController.text.isNotEmpty) {
//         ticketData['SHIFTED_BUILDING_NUMBER'] =
//             buildingNumberShiftCustomerController.text;
//       }
//       if (floorNumberShiftCustomerController.text.isNotEmpty) {
//         ticketData['SHIFTED_FLOOR'] = floorNumberShiftCustomerController.text;
//       }
//       if (roomNumberShiftCustomerController.text.isNotEmpty) {
//         ticketData['SHIFTED_ROOM_NUMBER'] = roomNumberShiftCustomerController.text;
//       }
//       if (bottlesCarriedShiftCustomerController.text.isNotEmpty) {
//         ticketData['DSR_IN_SHIFT'] = bottlesCarriedShiftCustomerController.text;
//       }
//       if (bottlesNeededShiftCustomerController.text.isNotEmpty) {
//         ticketData['REQUIRED_BOTTLES'] =
//             bottlesNeededShiftCustomerController.text;
//       }
//       if (selectedShiftedRegion != null) {
//         ticketData['SHIFTED_REGION'] = selectedShiftedRegion;
//       }
//       if (routeNo != null) {
//         ticketData['SHIFTED_ROUTE'] = routeNo;
//       }
//
//       // Handle image upload to Firebase Storage
//       if (compressedImage != null) {
//         ticketData['image'] = Blob(compressedImage!);
//       }
//       print(customerId);
//
//       print("asfvsdfafsdfds");
//
//       db
//           .collection("CUSTOMERS")
//           .doc(customerId)
//           .set(ticketData, SetOptions(merge: true));
//
//       if (designationID == selectedJobRollID) {
//         db
//             .collection("CUSTOMER_CARE_PENDING_TASKS")
//             .doc(key)
//             .set(ticketData, SetOptions(merge: true));
//       } else {
//         db
//             .collection("CUSTOMER_CARE_LOGS")
//             .doc(key)
//             .set(ticketData, SetOptions(merge: true));
//       }
//       return TicketResult(success: true, message: 'Ticket raised successfully');
//     } catch (e) {
//       return TicketResult(
//           success: false, message: 'Failed to raise ticket: $e');
//     }
//   }
  String? selectedRole;
  String? _selectedShiftedRegion;

  String? get selectedShiftedRegion => _selectedShiftedRegion;

  void updateShiftLocation(ActivityModel item, [BuildContext? context]) {
    if (context != null) {
      try {
        final salesExPro =
            Provider.of<SalesExecutiveProvider>(context, listen: false);
        if (item.shiftingDelivery != null) {
          salesExPro.selectedDeliveryDays =
              List<String>.from(item.shiftingDelivery!);
          salesExPro.enquiryCustomerDeliveryDayCt.text =
              salesExPro.selectedDeliveryDays.join(", ");
        } else {
          salesExPro.selectedDeliveryDays = [];
          salesExPro.enquiryCustomerDeliveryDayCt.clear();
        }

        if (item.shiftedLocation != null && item.shiftedLocation != "-") {
          salesExPro.enquiryCustomerLocationCt.text = item.shiftedLocation;

          final resolvedRegion = item.shiftedRegion?.isNotEmpty == true
              ? item.shiftedRegion!
              : item.customerRegion ?? '';
          final resolvedRoute = item.shiftedRoute?.isNotEmpty == true
              ? item.shiftedRoute!
              : item.customerRoute ?? '';
          if (resolvedRegion.isNotEmpty && resolvedRoute.isNotEmpty) {
            salesExPro.fetchLocation(resolvedRoute, resolvedRegion);
          }

          getBuildingsByRegion(resolvedRegion, item.shiftedLocation);
        }
      } catch (e) {
        print("Error updating shifted location in provider: $e");
      }
    }
    // Fix 1: Fall back to customerRegion/customerRoute when shifted fields are empty
    _selectedShiftedRegion = (item.shiftedRegion?.isNotEmpty == true)
        ? item.shiftedRegion
        : item.customerRegion;

    final resolvedRoute = (item.shiftedRoute?.isNotEmpty == true)
        ? item.shiftedRoute!
        : item.customerRoute ?? '';

    _routeNo = resolvedRoute;
    routeController.text = resolvedRoute;

    print(_routeNo + "asdasdasasdassssd");

    // Fix 2: Actually mark the correct region as selected in the list
    for (var region in _regionsList) {
      region.isSelected = region.regionName == _selectedShiftedRegion;
    }

    streetNameForShiftCustomerController.text = item.shiftedStreet ?? '';
    landmarkShiftCustomerController.text = item.shiftedLandmark ?? '';
    buildingNameShiftCustomerController.text = item.shiftedBuildingName ?? '';
    buildingNumberShiftCustomerController.text =
        item.shiftedBuildingNumber ?? '';
    floorNumberShiftCustomerController.text = item.shiftedFloor ?? '';
    roomNumberShiftCustomerController.text = item.shiftedRoomNo ?? '';
    bottlesCarriedShiftCustomerController.text = item.dsrShift ?? '';
    bottlesNeededShiftCustomerController.text =
        item.requiredBottles?.toString() ?? '0';

    if (item.shiftedDate is Timestamp) {
      _shiftingDate = (item.shiftedDate as Timestamp).toDate();
    } else if (item.shiftedDate is String && item.shiftedDate.isNotEmpty) {
      try {
        _shiftingDate = DateFormat('dd-MM-yyyy').parse(item.shiftedDate);
      } catch (e) {
        print('Error parsing shiftedDate: ${item.shiftedDate}, Error: $e');
        _shiftingDate = null;
      }
    } else {
      _shiftingDate = null;
    }

    messageController.text = item.customerMessage ?? '';

    if (item.paymentType is String) {
      _radioVal = item.paymentType;
      switch (_radioVal) {
        case 'Cash':
          _radioSelected = 1;
          break;
        case 'Card':
          _radioSelected = 2;
          break;
        case 'Coupon':
          _radioSelected = 3;
          break;
        case 'Bank Transfer':
          _radioSelected = 4;
          break;
        default:
          _radioSelected = 1;
      }
    }

    String assignedRole = item.assignedTo ?? '';

    for (int i = 0; i < fetchShiftLocationJobRolesList.length; i++) {
      fetchShiftLocationJobRolesList[i].isJobRollSelected = false;
    }

    if (assignedRole.isNotEmpty) {
      for (int i = 0; i < fetchShiftLocationJobRolesList.length; i++) {
        if (fetchShiftLocationJobRolesList[i].jobRollName == assignedRole) {
          fetchShiftLocationJobRolesList[i].isJobRollSelected = true;
          selectedRole = assignedRole;
          break;
        }
      }
    }

    notifyListeners();
  }

  void prefillSameBuildingData(
      bool value,
      Map<String, dynamic>? customerDetails,
      MapProvider mapPro,
      BuildContext context) {
    toggleSameBuilding(value);
    if (value == true && customerDetails != null) {
      // 1. Select Region
      final String customerRegionName =
          customerDetails['REGION']?.toString() ?? '';
      if (customerRegionName.isNotEmpty) {
        final int regionIndex =
            regionList.indexWhere((r) => r.regionName == customerRegionName);
        if (regionIndex != -1) {
          final region = regionList[regionIndex];
          selectRegion(regionIndex);
          updateRegionForProductPriceChange(region.regionName);
          toggleRegion(region.regionName, region.regionId);
          getRoutesByRegionCCForRoute(context, region.regionName);
        }
      }

      // 2. Route
      final String routeNum = customerDetails['ROUTE_NUMBER']?.toString() ??
          customerDetails['ROUTE_ID']?.toString() ??
          '';
      if (routeNum.isNotEmpty) {
        routeController.text = routeNum;
        routeNo = routeNum;
      }

      // 3. Building Number
      final String bNum = customerDetails['BUILDING_NUMBER']?.toString() ?? '';
      if (bNum.isNotEmpty) {
        buildingNumberShiftCustomerController.text = bNum;
        buildingNumberAutoController.text = bNum;
      }

      // 4. Street, Landmark, Building Name
      streetNameForShiftCustomerController.text =
          customerDetails['STREET_NAME']?.toString() ?? '';
      landmarkShiftCustomerController.text =
          customerDetails['LANDMARK']?.toString() ?? '';

      final String bName = customerDetails['BUILDING_NAME']?.toString() ?? '';
      if (bName.isNotEmpty) {
        buildingNameShiftCustomerController.text = bName;
        buildingNameAutoController.text = bName;
      }

      // 5. Location
      final String address =
          customerDetails['BUILDING_LOCATION']?.toString() ?? '';
      final latVal = customerDetails['LATITUDE']?.toString() ?? '';
      final lngVal = customerDetails['LONGITUDE']?.toString() ?? '';

      final lat = double.tryParse(latVal);
      final lng = double.tryParse(lngVal);

      if (lat != null && lng != null) {
        mapPro.setLocationAndAddress(LatLng(lat, lng), address);
      } else if (address.isNotEmpty) {
        mapPro.setSelectedAddress(address);
      }

      final String profileLocation =
          customerDetails['LOCATION']?.toString() ?? '';
      final salesExPro =
          Provider.of<SalesExecutiveProvider>(context, listen: false);
      if (profileLocation.isNotEmpty) {
        salesExPro.enquiryCustomerLocationCt.text = profileLocation;

        if (customerRegionName.isNotEmpty && routeNum.isNotEmpty) {
          salesExPro.fetchLocation(routeNum, customerRegionName);
        }

        getBuildingsByRegion(customerRegionName, profileLocation);
      }

      final dynamic rawDeliveryDay = customerDetails['DELIVERY_DAY'] ??
          customerDetails['DELIVARY_DAY'] ??
          customerDetails['SERVICE_DAY'];
      if (rawDeliveryDay != null) {
        if (rawDeliveryDay is List) {
          salesExPro.selectedDeliveryDays =
              List<String>.from(rawDeliveryDay.map((e) => e.toString()));
        } else if (rawDeliveryDay is String &&
            rawDeliveryDay.trim().isNotEmpty) {
          salesExPro.selectedDeliveryDays = [rawDeliveryDay.trim()];
        } else {
          salesExPro.selectedDeliveryDays = [];
        }
        salesExPro.enquiryCustomerDeliveryDayCt.text =
            salesExPro.selectedDeliveryDays.join(", ");
      }
    } else if (value == false) {
      clearSameBuildingData(mapPro, context);
    }
  }

  void clearSameBuildingData(MapProvider mapPro, [BuildContext? context]) {
    if (context != null) {
      try {
        final salesExPro =
            Provider.of<SalesExecutiveProvider>(context, listen: false);
        salesExPro.enquiryCustomerLocationCt.clear();
        salesExPro.selectedDeliveryDays = [];
        salesExPro.enquiryCustomerDeliveryDayCt.clear();
      } catch (e) {
        print("Error clearing shifted location: $e");
      }
    }
    routeController.clear();
    routeNo = '';
    buildingNumberShiftCustomerController.clear();
    buildingNumberAutoController.clear();
    streetNameForShiftCustomerController.clear();
    landmarkShiftCustomerController.clear();
    buildingNameShiftCustomerController.clear();
    buildingNameAutoController.clear();
    mapPro.clearMapControllers();
    isSameBuilding = false;
    notifyListeners();
  }

  void clearShiftCustomer() {
    _radioSelected = 1;
    _radioVal = 'Cash';
    setAllQuantitiesToOne();
    routeController.clear();
    streetNameForShiftCustomerController.clear();
    landmarkShiftCustomerController.clear();
    buildingNameShiftCustomerController.clear();
    buildingNumberShiftCustomerController.clear();
    buildingNameAutoController.clear();
    buildingNumberAutoController.clear();
    floorNumberShiftCustomerController.clear();
    roomNumberShiftCustomerController.clear();
    bottlesCarriedShiftCustomerController.clear();
    bottlesNeededShiftCustomerController.clear();
    selectedShiftLocationImage = null;
    isSameBuilding = false;

    // Clear compressed image
    compressedImage = null;
    selectedAgents.clear();
    selectedAll = false;

    // Reset dropdown selections if needed
    for (var role in jobRollsList) {
      role.isJobRollSelected = false;
    }
    for (var region in regionsList) {
      region.isSelected = false;
    }
    for (var region in regionList) {
      region.isSelected = false;
    }
    _regionName = '';

    // Reset date and payment type if applicable
    _shiftingDate = DateTime.now(); // Set current date as default shifting date
    _radioVal = ''; // Same here
    clearShiftDeliveryDays();
    notifyListeners();
  }

  // bool jobRollValidation() {
  //   bool hasSelection = false;
  //   for (var role in jobRollsList) {
  //     if (role.isJobRollSelected) {
  //       hasSelection = true;
  //       break; // Exit loop early since we found a selection
  //     }
  //   }
  //   return hasSelection;
  // }

  String? jobRollValidation(
      {required List<Callbackmodel> selectedAgents,
      List<JobRolls>? rolesList}) {
    print(selectedAgents);
    print("selectedAgents");

    // Use provided rolesList or default to jobRollsList
    List<JobRolls> rolesToCheck = rolesList ?? jobRollsList;

    print(rolesToCheck.map((e) => e.jobRollName));
    print(rolesToCheck.map((e) => e.isJobRollSelected));

    for (var role in rolesToCheck) {
      if (role.isJobRollSelected) {
        print(role.jobRollName);
        if (role.jobRollName == 'Sales Manager' && selectedAgents.isEmpty) {
          return "Please assign to at least one staff for Sales Manager.";
        }
        return null; // valid
      }
    }
    return "Please select a job role.";
  }

  String? jobRollValidationShiftLocation(
      {required List<Callbackmodel> selectedAgents}) {
    for (var role in fetchShiftLocationJobRolesList) {
      if (role.isJobRollSelected) {
        if (role.jobRollName == 'Sales Manager' && selectedAgents.isEmpty) {
          return "Please assign to at least one staff for Sales Manager.";
        }
        return null; // valid
      }
    }
    return "Please select a job role.";
  }

  void jobrollSelectionFalse() {
    for (var role in jobRollsList) {
      role.isJobRollSelected = false;
    }
    notifyListeners();
  }

  DateTime? _shiftingDate;

  // Getters
  DateTime? get shiftingDate => _shiftingDate;

  // Setter for date
  void setShiftingDate(DateTime value) {
    _shiftingDate = value;
    notifyListeners();
  }

  DateTime? _returnProductDate;

  // Getters
  DateTime? get returnProductDate => _returnProductDate;

  // Setter for date
  void setReturnProductDate(DateTime value) {
    _returnProductDate = value;
    returnProductDateNew = value;
    notifyListeners();
  }

  String dsrBottle = "0";

  Future<void> fetchDSRbottle(String userID) async {
    try {
      // Query the CUSTOMERS collection where CUSTOMER_ID matches userID
      QuerySnapshot querySnapshot = await db
          .collection("CUSTOMERS")
          .where("CUSTOMER_ID", isEqualTo: userID)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        // Assuming the DSR bottles are stored in a field named "REQUIRED_BOTTLES"
        // Adjust the field name based on your Firestore schema
        var customerData =
            querySnapshot.docs.first.data() as Map<String, dynamic>;
        // dsrBottle = customerData['REQUIRED_BOTTLES']?.toString() ?? "0";
        dsrBottle = customerData['DSR_BOTTLES']?.toString() ?? "0";
      } else {
        dsrBottle = "0"; // Default value if no customer is found
      }
    } catch (e) {
      print("Error fetching DSR bottles: $e");
      dsrBottle = "0"; // Default value in case of error
    }

    notifyListeners(); // Notify listeners to update the UI
  }

  // New controllers for SplitAccount_showDialogue
  final customerNameSplitAccountController = TextEditingController();
  final mobileNumberSplitAccountController = TextEditingController();
  final whatsAppNumberSplitAccountController = TextEditingController();
  final emailSplitAccountController = TextEditingController();
  final locationSplitAccountController = TextEditingController();
  final streetSplitAccountNameController = TextEditingController();
  final roadNameSplitAccountController = TextEditingController();
  final landmarkSplitAccountController = TextEditingController();
  final buildingSplitAccountNameController = TextEditingController();
  final routeSplitAccountController = TextEditingController();
  final buildingSplitAccountNumberController = TextEditingController();
  final floorSplitAccountController = TextEditingController();
  final roomNumberSplitAccountController = TextEditingController();
  final currentlySharingWithSplitAccountController = TextEditingController();
  final currentWeeklyConsumptionSplitAccountController =
      TextEditingController();
  final weeklyConsumptionSplitAccountController = TextEditingController();
  final bottlePriceSplitAccountController = TextEditingController();
  final numberOfDispensersSplitAccountController = TextEditingController();
  final remarksSplitAccountController = TextEditingController();
  DateTime? followUpDate;

  void setFollowUpDate(DateTime date) {
    followUpDate = date;
    notifyListeners();
  }

  void clearSplitAccount() {
    customerNameSplitAccountController.clear();
    mobileNumberSplitAccountController.clear();
    whatsAppNumberSplitAccountController.clear();
    emailSplitAccountController.clear();
    locationSplitAccountController.clear();
    streetSplitAccountNameController.clear();
    roadNameSplitAccountController.clear();
    landmarkSplitAccountController.clear();
    buildingSplitAccountNameController.clear();
    routeSplitAccountController.clear();
    buildingSplitAccountNumberController.clear();
    floorSplitAccountController.clear();
    roomNumberSplitAccountController.clear();
    currentlySharingWithSplitAccountController.clear();
    currentWeeklyConsumptionSplitAccountController.clear();
    weeklyConsumptionSplitAccountController.clear();
    bottlePriceSplitAccountController.clear();
    numberOfDispensersSplitAccountController.clear();
    remarksSplitAccountController.clear();
    followUpDate = null; // Reset date if applicable
    notifyListeners();
  }

  List<NewProduct> couponsListNew = [];
  List<CouponModelNew> couponsListNewForPhoneOrder = [];
  List<CouponSelection> couponSelections = [];
  List<NewProduct> accessoriesListNew = [];
  List<NewProduct> petBottlesListNew = [];
  List<NewProduct> fiveGallonListNew = [];
  List<NewProduct> othersListNew = [];
  bool isLoadingProducts = false;

  List<ProductSelection> allProductNames = [];

  // ValueNotifier for selected product name
  ValueNotifier<ProductSelection?> selectedProductName = ValueNotifier(null);

  // Future<void> getAllProducts() async {
  //   isLoadingProducts = true;
  //   notifyListeners();
  //
  //   try {
  //     QuerySnapshot snapshot = await db.collection('PRODUCTS').get();
  //     couponsListNew.clear();
  //     accessoriesListNew.clear();
  //     petBottlesListNew.clear();
  //     fiveGallonListNew.clear();
  //
  //     for (var doc in snapshot.docs) {
  //       NewProduct product = NewProduct.fromFirestore(
  //           doc.data() as Map<String, dynamic>, doc.id);
  //       switch (product.productCategoryName.toLowerCase()) {
  //         case 'coupons':
  //           couponsListNew.add(product);
  //           break;
  //         case 'accessories':
  //           accessoriesListNew.add(product);
  //           break;
  //         case 'pet bottles':
  //           petBottlesListNew.add(product);
  //           break;
  //         case 'five gallon bottle':
  //           fiveGallonListNew.add(product);
  //           break;
  //       }
  //     }
  //   } catch (e) {
  //     print('Error fetching products: $e');
  //   } finally {
  //     isLoadingProducts = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> getCoupenProducts(String religion) async {
    try {
      final snapshot = await db
          .collection('COUPONS')
          .where("REGION", isEqualTo: religion)
          .get();

      couponsListNewForPhoneOrder.clear();
      allProductNames.clear();
      couponSelections.clear();

      for (var doc in snapshot.docs) {
        final data = doc.data();
        final coupon = CouponModelNew.fromFirestore(data, doc.id);

        couponsListNewForPhoneOrder.add(coupon);

        allProductNames.add(ProductSelection(
          productId: coupon.documentId,
          productName: coupon.name,
        ));
        couponSelections.add(CouponSelection(coupon));
      }
    } catch (e) {
      print('Error fetching coupon products: $e');
    }
  }

  // Future<void> getAllProducts(String? religion, String? customerPrice) async {
  //   print("🔵 ========== getAllProducts START ==========");
  //   print(
  //       "🔵 Parameters - religion: '$religion', customerPrice: '$customerPrice'");
  //
  //   isLoadingProducts = true;
  //   notifyListeners();
  //
  //   try {
  //     // Clear all product lists at the start
  //     print("🔵 Clearing all product lists...");
  //     couponsListNew.clear();
  //     accessoriesListNew.clear();
  //     petBottlesListNew.clear();
  //     fiveGallonListNew.clear();
  //     couponsListNewForPhoneOrder.clear();
  //     couponSelections.clear();
  //     allProductNames.clear();
  //     print(
  //         "🔵 All lists cleared. allProductNames.length: ${allProductNames.length}");
  //
  //     // DON'T clear selectedProductsForCC when editing a phone order!
  //     if (_isEditingPhoneOrder) {
  //       print(
  //           "✅ getAllProducts - Preserving selectedProductsForCC (${selectedProductsForCC.length} products - EDIT MODE)");
  //     } else {
  //       selectedProductsForCC.clear(); // Clear to avoid duplicates
  //     }
  //
  //     // Fetch products from PRODUCTS collection
  //     QuerySnapshot snapshot = await db.collection('PRODUCTS').get();
  //
  //     int couponsCount = 0;
  //     int accessoriesCount = 0;
  //     int petBottlesCount = 0;
  //     int fiveGallonCount = 0;
  //
  //     for (var doc in snapshot.docs) {
  //       NewProduct product = NewProduct.fromFirestore(
  //         doc.data() as Map<String, dynamic>,
  //         doc.id,
  //       );
  //       print(
  //           "🔵 Product: ${product.productName} | Category: ${product.productCategoryName}");
  //       print(
  //           "product.productCategoryNameproduct.productCategoryName   customerPrice $customerPrice");
  //
  //       switch (product.productCategoryName.toLowerCase()) {
  //         case 'coupons':
  //           couponsCount++;
  //           couponsListNew.add(product);
  //           allProductNames.add(ProductSelection(
  //             productId: product.productId,
  //             productName: product.productName,
  //           ));
  //           print("🔵 Added to couponsListNew: ${product.productName}");
  //           break;
  //         case 'accessories':
  //           accessoriesCount++;
  //           accessoriesListNew.add(product);
  //           allProductNames.add(ProductSelection(
  //             productId: product.productId,
  //             productName: product.productName,
  //           ));
  //           print("🔵 Added to accessoriesListNew: ${product.productName}");
  //           break;
  //         case 'pet bottles':
  //           petBottlesCount++;
  //           petBottlesListNew.add(product);
  //           allProductNames.add(ProductSelection(
  //             productId: product.productId,
  //             productName: product.productName,
  //           ));
  //           print("🔵 Added to petBottlesListNew: ${product.productName}");
  //           break;
  //         case 'five gallon bottle':
  //         // Skip adding five gallon bottle from PRODUCTS collection
  //         // It will be fetched from FIVE_GALLON_BOTTLE collection instead
  //           break;
  //         default:
  //           print("🔵 ⚠️ Unknown category: ${product.productCategoryName}");
  //       }
  //     }
  //
  //     // Remove product named "Empty Five Gallon Bottle"
  //     selectedProductsForCC.removeWhere(
  //           (product) =>
  //       product.productName.trim().toLowerCase() ==
  //           'empty five gallon bottle',
  //     );
  //
  //     // Fetch coupons from COUPONS collection (filtered by region)
  //     if (religion != null && religion.isNotEmpty) {
  //       print("🔵 ========== Fetching from COUPONS collection ==========");
  //       print("🔵 religion: '$religion'");
  //       print("religionreligion");
  //
  //       final couponSnapshot = await db
  //           .collection('COUPONS')
  //           .where("REGION", isEqualTo: religion)
  //           .get();
  //
  //       print(
  //           "🔵 COUPONS collection - Total documents: ${couponSnapshot.docs.length}");
  //
  //       int couponsFromCouponsCollection = 0;
  //       for (var doc in couponSnapshot.docs) {
  //         final data = doc.data() as Map<String, dynamic>;
  //         print("sdsdasdasdasdasdasdasd");
  //         final coupon = CouponModelNew.fromFirestore(data, doc.id);
  //
  //         couponsListNewForPhoneOrder.add(coupon);
  //         couponsFromCouponsCollection++;
  //
  //         allProductNames.add(ProductSelection(
  //           productId: coupon.documentId,
  //           productName: coupon.name,
  //         ));
  //         print("🔵 Added coupon from COUPONS collection: ${coupon.name}");
  //       }
  //
  //       couponsListNewForPhoneOrder.forEach((c) {
  //         couponSelections.add(CouponSelection(c));
  //       });
  //     } else {
  //       print("🔵 ⚠️ Skipping COUPONS collection - religion is null or empty");
  //     }
  //
  //     // Fetch Five Gallon Bottle from FIVE_GALLON_BOTTLE collection based on region
  //     if (religion != null && religion.isNotEmpty) {
  //       print(
  //           "🔵 ========== Fetching Five Gallon Bottle from FIVE_GALLON_BOTTLE collection ==========");
  //       print("🔵 Region: '$religion'");
  //
  //       try {
  //         // First, fetch the product image from PRODUCTS collection
  //         String productImageUrl = '';
  //         try {
  //           final productsSnapshot = await db
  //               .collection('PRODUCTS')
  //               .where('PRODUCT_NAME', isEqualTo: 'Filled Five Gallon Bottle')
  //               .limit(1)
  //               .get();
  //
  //           if (productsSnapshot.docs.isNotEmpty) {
  //             final productData = productsSnapshot.docs.first.data();
  //             productImageUrl = productData['PRODUCT_IMAGE']?.toString() ?? '';
  //             print(
  //                 "🔵 Found Filled Five Gallon Bottle image in PRODUCTS: $productImageUrl");
  //           } else {
  //             print(
  //                 "🔵 ⚠️ Filled Five Gallon Bottle not found in PRODUCTS collection");
  //           }
  //         } catch (e) {
  //           print("🔵 ⚠️ Error fetching product image from PRODUCTS: $e");
  //         }
  //
  //         final fiveGallonDoc =
  //         await db.collection('FIVE_GALLON_BOTTLE').doc(religion).get();
  //
  //         if (fiveGallonDoc.exists) {
  //           final data = fiveGallonDoc.data();
  //           if (data != null) {
  //             final dataMap = data as Map<String, dynamic>;
  //             final waterPrice =
  //             (dataMap['WATER_PRICE'] as num? ?? 0).toDouble();
  //             final bottlePrice =
  //             (dataMap['BOTTLE_PRICE'] as num? ?? 0).toDouble();
  //
  //             print("🔵 Water Price: $waterPrice, Bottle Price: $bottlePrice");
  //
  //             // Create a NewProduct entry for Five Gallon Bottle
  //             final fiveGallonProduct = NewProduct(
  //               productId: 'FIVE_GALLON_BOTTLE_${religion}',
  //               productName: 'Filled Five Gallon Bottle',
  //               productCategoryName: 'Five Gallon Bottle',
  //               productCategoryId: '',
  //               productImage: productImageUrl,
  //               productDescription: '',
  //               addedBy: '',
  //               addedByName: '',
  //               addedTime: DateTime.now(),
  //               productPrices: {
  //                 religion: ProductPrice(
  //                   price: waterPrice,
  //                   offerPrice: 0.0,
  //                   offPrice: 0.0,
  //                 ),
  //               },
  //             );
  //
  //             fiveGallonListNew.add(fiveGallonProduct);
  //             fiveGallonCount++;
  //
  //             // Also add to accessoriesListNew so it appears in AddotherProduct_DropDown
  //             if (!accessoriesListNew
  //                 .any((p) => p.productId == fiveGallonProduct.productId)) {
  //               accessoriesListNew.add(fiveGallonProduct);
  //               accessoriesCount++;
  //               print(
  //                   "🔵 Added Filled Five Gallon Bottle to accessoriesListNew from FIVE_GALLON_BOTTLE collection");
  //             }
  //
  //             // Add to selectedProductsForCC with WATER_PRICE as price (automatically selected)
  //             if (isEditingPhoneOrder == false) {
  //               if (!selectedProductsForCC.any(
  //                       (p) => p.productID == 'FIVE_GALLON_BOTTLE_${religion}')) {
  //                 final selectedProduct = SelectedProduct(
  //                   productID: 'FIVE_GALLON_BOTTLE_${religion}',
  //                   productName: 'Filled Five Gallon Bottle',
  //                   productCategory: 'Five Gallon Bottle',
  //                   price: "${waterPrice.toStringAsFixed(2)} AED",
  //                   quantity: 1.0,
  //                 );
  //                 // Ensure proQuantity controller is initialized with the quantity value
  //                 selectedProduct.proQuantity.text = "0";
  //                 selectedProductsForCC.add(selectedProduct);
  //                 print(
  //                     "🔵 Added Filled Five Gallon Bottle to selectedProductsForCC (automatically selected) with price: $waterPrice AED, quantity: ${selectedProduct.proQuantity.text}");
  //               }
  //             }
  //
  //             allProductNames.add(ProductSelection(
  //               productId: 'FIVE_GALLON_BOTTLE_${religion}',
  //               productName: 'Filled Five Gallon Bottle',
  //             ));
  //
  //             print(
  //                 "🔵 ✅ Successfully fetched Five Gallon Bottle from FIVE_GALLON_BOTTLE collection");
  //           } else {
  //             print("🔵 ⚠️ Document data is null for region: $religion");
  //           }
  //         } else {
  //           print(
  //               "🔵 ⚠️ No document found in FIVE_GALLON_BOTTLE collection for region: $religion");
  //         }
  //       } catch (e) {
  //         print(
  //             '❌ Error fetching Five Gallon Bottle from FIVE_GALLON_BOTTLE collection: $e');
  //       }
  //     } else {
  //       print(
  //           "🔵 ⚠️ Skipping FIVE_GALLON_BOTTLE collection - religion is null or empty");
  //     }
  //   } catch (e) {
  //     print('❌ Error fetching products: $e');
  //     print('❌ Stack trace: ${StackTrace.current}');
  //   } finally {
  //     isLoadingProducts = false;
  //     notifyListeners();
  //   }
  // }
  Future<void> getAllProducts(String? religion, String? customerPrice) async {
    print("🔵 ========== getAllProducts START ==========");

    isLoadingProducts = true;
    notifyListeners();

    try {
      // 1. Prepare temporary lists to avoid modifying state incrementally
      final List<NewProduct> tempCoupons = [];
      final List<NewProduct> tempAccessories = [];
      final List<NewProduct> tempPetBottles = [];
      final List<NewProduct> tempFiveGallon = [];
      final List<NewProduct> tempOthers = [];
      final List<CouponModelNew> tempCouponsPhoneOrder = [];
      final List<ProductSelection> tempAllProductNames = [];

      // 2. Start all independent network requests in parallel
      final bool hasReligion = religion != null && religion.isNotEmpty;

      final List<Future> futures = [
        db.collection('PRODUCTS').get(),
      ];

      if (hasReligion) {
        futures.add(db
            .collection('COUPONS')
            .where("REGION", isEqualTo: religion)
            .get());
        futures.add(db.collection('FIVE_GALLON_BOTTLE').doc(religion).get());
        // Specific query for the image to avoid searching the whole list later
        futures.add(db
            .collection('PRODUCTS')
            .where('PRODUCT_NAME', isEqualTo: 'Filled Five Gallon Bottle')
            .limit(1)
            .get());
      }

      final results = await Future.wait(futures);

      // 3. Process PRODUCTS Collection
      final QuerySnapshot productsSnapshot = results[0];
      for (var doc in productsSnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final product = NewProduct.fromFirestore(data, doc.id);
        final category = product.productCategoryName.toLowerCase();

        // Logic: Only add to category lists, skip Five Gallon (handled separately)
        if (category == 'coupons') {
          tempCoupons.add(product);
        } else if (category == 'accessories') {
          tempAccessories.add(product);
        } else if (category == 'pet bottles') {
          tempPetBottles.add(product);
        } else if (category == 'others') {
          tempOthers.add(product);
        }

        if (category != 'five gallon bottle') {
          tempAllProductNames.add(ProductSelection(
            productId: product.productId,
            productName: product.productName,
          ));
        }
      }

      // 4. Process COUPONS and Five Gallon (if religion exists)
      if (hasReligion) {
        final QuerySnapshot couponSnapshot = results[1];
        final DocumentSnapshot fiveGallonDoc = results[2];
        final QuerySnapshot imageSnapshot = results[3];

        // Process Coupons
        for (var doc in couponSnapshot.docs) {
          final coupon = CouponModelNew.fromFirestore(
              doc.data() as Map<String, dynamic>, doc.id);
          tempCouponsPhoneOrder.add(coupon);
          tempAllProductNames.add(ProductSelection(
              productId: coupon.documentId, productName: coupon.name));
        }

        // Process Five Gallon Bottle
        if (fiveGallonDoc.exists) {
          final dataMap = fiveGallonDoc.data() as Map<String, dynamic>?;
          if (dataMap != null) {
            final waterPrice = (dataMap['WATER_PRICE'] as num? ?? 0).toDouble();
            String productImageUrl = '';

            if (imageSnapshot.docs.isNotEmpty) {
              productImageUrl =
                  imageSnapshot.docs.first.get('PRODUCT_IMAGE')?.toString() ??
                      '';
            }

            final fiveGallonProduct = NewProduct(
              productId: 'FIVE_GALLON_BOTTLE_$religion',
              productName: 'Filled Five Gallon Bottle',
              productCategoryName: 'Five Gallon Bottle',
              productCategoryId: '',
              productImage: productImageUrl,
              productDescription: '',
              addedBy: '',
              addedByName: '',
              addedTime: DateTime.now(),
              productPrices: {
                religion!: ProductPrice(
                    price: waterPrice, offerPrice: 0.0, offPrice: 0.0),
              },
            );

            tempFiveGallon.add(fiveGallonProduct);
            tempAccessories.add(fiveGallonProduct); // Logic preserved
            tempAllProductNames.add(ProductSelection(
              productId: fiveGallonProduct.productId,
              productName: fiveGallonProduct.productName,
            ));

            // Handle selectedProductsForCC
            if (!_isEditingPhoneOrder) {
              final exists = selectedProductsForCC
                  .any((p) => p.productID == fiveGallonProduct.productId);
              if (!exists) {
                final selectedProduct = SelectedProduct(
                  productID: fiveGallonProduct.productId,
                  productName: 'Filled Five Gallon Bottle',
                  productCategory: 'Five Gallon Bottle',
                  price: "${waterPrice.toStringAsFixed(2)} AED",
                  quantity: 1.0,
                );
                selectedProduct.proQuantity.text = "0";
                selectedProductsForCC.add(selectedProduct);
              }
            }
          }
        }
      }

      // 5. Update State all at once
      couponsListNew = tempCoupons;
      accessoriesListNew = tempAccessories;
      petBottlesListNew = tempPetBottles;
      fiveGallonListNew = tempFiveGallon;
      othersListNew = tempOthers;
      couponsListNewForPhoneOrder = tempCouponsPhoneOrder;
      allProductNames = tempAllProductNames;

      couponSelections.clear();
      couponSelections
          .addAll(tempCouponsPhoneOrder.map((c) => CouponSelection(c)));

      if (!_isEditingPhoneOrder) {
        // Remove specific items if not in edit mode
        selectedProductsForCC.removeWhere(
          (p) =>
              p.productName.trim().toLowerCase() == 'empty five gallon bottle',
        );
      }

      print(
          "✅ getAllProducts - Successfully processed ${allProductNames.length} items.");
    } catch (e) {
      print('❌ Error fetching products: $e');
    } finally {
      isLoadingProducts = false;
      notifyListeners();
    }
  }

  // void updateQuantity(int index, double newQuantity) {
  //   if (newQuantity > 0) {
  //     selectedProducts[index].quantity = newQuantity;
  //     notifyListeners();
  //   }
  // }
  bool _isEditingPhoneOrder = false;

  bool get isEditingPhoneOrder => _isEditingPhoneOrder;

  Future<void>  updatePhoneOrder(ActivityModel item) async {
    print("Updateeeeeeeeeee");
    print(item);
    print(item.phoneOrderDeliveryDate);
    print("item.phoneOrderDeliveryDate");

    // Set flag to indicate we're editing a phone order
    _isEditingPhoneOrder = true;

    if (item.phoneOrderDeliveryDate.isNotEmpty &&
        item.phoneOrderDeliveryDate != '-') {
      try {
        _selectedDate = DateTime.parse(item.phoneOrderDeliveryDate);
      } catch (e) {
        try {
          final parts = item.phoneOrderDeliveryDate.split('-');
          if (parts.length == 3) {
            int day = int.parse(parts[0]);
            int month = int.parse(parts[1]);
            int year = int.parse(parts[2]);
            _selectedDate = DateTime(year, month, day);
          } else {
            _selectedDate = DateTime.now();
          }
        } catch (_) {
          _selectedDate = DateTime.now();
        }
      }
    } else {
      _selectedDate = DateTime.now();
    }

    // Set selectedProductsForCC from the activity model
    selectedProductsForCC = item.productModel;

    // ALWAYS update the TextEditingController for each product's quantity
    for (int i = 0; i < selectedProductsForCC.length; i++) {
      // Force update the controller text to match the quantity (don't check if empty)
      final correctQuantity =
          selectedProductsForCC[i].quantity.toStringAsFixed(0);
      selectedProductsForCC[i].proQuantity.text = correctQuantity;
      print(
          "âœ… FORCE SET Product ${i}: ${selectedProductsForCC[i].productName}, Quantity: ${selectedProductsForCC[i].quantity}, Controller text NOW: '${selectedProductsForCC[i].proQuantity.text}'");
    }

    messageController.text = item.customerMessage;
    // customerMessageController.text =  item.customerMessage;

    isUrgentOrderSelected = item.urgentOrder;
    print("asdasdfasdfferr");

    selectedPhoneOrderImage = item.transactionImage;

    messageController.text = item.customerMessage ?? "";
    _radioVal = item.paymentType;
    print("asdadads");
    if (item.paymentType is String) {
      _radioVal = item.paymentType;

      // Set the corresponding _radioSelected value based on _radioVal
      switch (_radioVal) {
        case 'Cash':
          _radioSelected = 1;
          break;
        case 'Card':
          _radioSelected = 2;
          break;
        case 'Coupon':
          _radioSelected = 3;
          break;
        case 'Bank Transfer':
          _radioSelected = 4;
          break;
        default:
          _radioSelected = 1; // Default to Cash
      }
    }
    print("lskdm,c;sd;ds;");

    // selectedRole=item.assignedTo;
    String assignedRole = item.assignedTo;

    print("lskdmcsds");

// Set the correct role as selected
    if (assignedRole != null && assignedRole.isNotEmpty) {
      for (int i = 0; i < fetchPhoneOrderJobRolesList.length; i++) {
        if (fetchPhoneOrderJobRolesList[i].jobRollName == assignedRole) {
          fetchPhoneOrderJobRolesList[i].isJobRollSelected = true;
          selectedRole = assignedRole;
          break;
        }
      }
    }
    print("klasmdals,d;lasd");

    notifyListeners();

    // Final verification that all data is set
    print("ðŸŸ¢ updatePhoneOrder COMPLETE - Final state:");
    print("ðŸŸ¢   _selectedDate: $_selectedDate");
    print("ðŸŸ¢   messageController: ${messageController.text}");
    print("ðŸŸ¢   _radioVal: $_radioVal");
    print("ðŸŸ¢   isUrgentOrderSelected: $isUrgentOrderSelected");
    print(
        "ðŸŸ¢   selectedProductsForCC count: ${selectedProductsForCC.length}");
    if (selectedProductsForCC.isNotEmpty && selectedProductsForCC.length > 2) {
      print(
          "ðŸŸ¢   Five Gallon Bottle controller: '${selectedProductsForCC[2].proQuantity.text}'");
    }
  }

  void updateActivityPhoneOrder(ActivityModel item) {
    print("to view the previous fields ${item.phoneOrderDeliveryDate}");

    // _selectedDate =  DateTime.parse(item.phoneOrderDeliveryDate);
    if (item.phoneOrderDeliveryDate != null &&
        item.phoneOrderDeliveryDate.isNotEmpty &&
        item.phoneOrderDeliveryDate != '-') {
      try {
        _selectedDate = DateTime.parse(item.phoneOrderDeliveryDate);
      } catch (e) {
        try {
          final parts = item.phoneOrderDeliveryDate.split('-');
          if (parts.length == 3) {
            int day = int.parse(parts[0]);
            int month = int.parse(parts[1]);
            int year = int.parse(parts[2]);
            _selectedDate = DateTime(year, month, day);
          } else {
            _selectedDate = DateTime.now();
          }
        } catch (_) {
          _selectedDate = DateTime.now();
        }
      }
    } else {
      _selectedDate = null;
    }

    print("date parsed successfully");
    print("date errorrrr");
    selectedProductsForCC = item.productModel;
    messageController.text = item.customerMessage;

    isUrgentOrderSelected = item.urgentOrder;
    print("asdasdfasdfferr");

    selectedPhoneOrderImage = item.photo;

    messageController.text = item.customerMessage ?? "";
    _radioVal = item.paymentType;
    print("asdadads");
    if (item.paymentType is String) {
      _radioVal = item.paymentType;

      // Set the corresponding _radioSelected value based on _radioVal
      switch (_radioVal) {
        case 'Cash':
          _radioSelected = 1;
          break;
        case 'Card':
          _radioSelected = 2;
          break;
        case 'Coupon':
          _radioSelected = 3;
          break;
        case 'Bank Transfer':
          _radioSelected = 4;
          break;
        default:
          _radioSelected = 1; // Default to Cash
      }
    }
    print("lskdm,c;sd;ds;");

    // selectedRole=item.assignedTo;
    String assignedRole = item.assignedTo;

    print("lskdmcsds");

// Set the correct role as selected
    if (assignedRole != null && assignedRole.isNotEmpty) {
      for (int i = 0; i < jobRollsList.length; i++) {
        if (jobRollsList[i].jobRollName == assignedRole) {
          jobRollsList[i].isJobRollSelected = true;
          selectedRole = assignedRole;
          break;
        }
      }
    }
    print("klasmdals,d;lasd");

    notifyListeners();
  }

  Future<void> updateCustomerMessage(
      ActivityModel log, String newMessage) async {
    final db = FirebaseFirestore.instance;
    WriteBatch batch = db.batch();

    // 1. Universal Collections (Data exists here for almost all types)
    List<String> universalCollections = [
      'CUSTOMER_LOGS',
      'CUSTOMER_CARE_PENDING_TASKS',
      'CUSTOMER_CARE_LOGS',
    ];

    for (String coll in universalCollections) {
      batch.set(
        db.collection(coll).doc(log.id),
        {'CUSTOMER_MESSAGE': newMessage},
        SetOptions(merge: true),
      );
    }

    // 2. Call-Type Specific Collections
    String callType = (log.callType ?? "").trim().toUpperCase();

    if (callType == "TICKET") {
      batch.set(
          db.collection("TICKETS").doc(log.id),
          {
            'CUSTOMER_MESSAGE': newMessage,
          },
          SetOptions(merge: true));
    } else if (callType == "PHONEORDER") {
      batch.set(db.collection("PHONE_ORDERS").doc(log.id),
          {'CUSTOMER_MESSAGE': newMessage}, SetOptions(merge: true));
    } else if (callType == "OTHERCALL") {
      batch.set(db.collection("OTHERCALL").doc(log.id),
          {'CUSTOMER_MESSAGE': newMessage}, SetOptions(merge: true));
    } else if (callType == "SERVICE_REQUEST") {
      batch.set(db.collection("SERVICE_REQUEST").doc(log.id),
          {'CUSTOMER_MESSAGE': newMessage}, SetOptions(merge: true));
    } else if (callType == "PRODUCT RETURN") {
      batch.set(
          db.collection("PRODUCT RETURN").doc(log.id),
          {
            'CUSTOMER_MESSAGE': newMessage,
          },
          SetOptions(merge: true));
    } else if (callType == "CALL_BACK") {
      batch.set(db.collection("CALL_BACK").doc(log.id),
          {'CUSTOMER_MESSAGE': newMessage}, SetOptions(merge: true));
    } else if (callType == "MARK VACATION") {
      batch.set(
          db.collection("MARK VACATION").doc(log.id),
          {
            'CUSTOMER_MESSAGE': newMessage,
          },
          SetOptions(merge: true));
    } else if (callType == "NEW_CONNECTION" || callType == "NEW CUSTOMER") {
      batch.set(db.collection("ENQUIRIES").doc(log.id),
          {'CUSTOMER_MESSAGE': newMessage}, SetOptions(merge: true));
      batch.set(db.collection("FOC_REQUESTS").doc(log.id),
          {'CUSTOMER_MESSAGE': newMessage}, SetOptions(merge: true));
      batch.set(db.collection("CUSTOMERS").doc(log.id),
          {'CUSTOMER_MESSAGE': newMessage}, SetOptions(merge: true));
    } else if (callType == "SHIFT_LOCATION") {
      batch.set(db.collection("CUSTOMER_LOGS").doc(log.id),
          {'CUSTOMER_MESSAGE': newMessage}, SetOptions(merge: true));
    }

    await batch.commit();

    // Update local model for immediate UI refresh
    log.customerMessage = newMessage;
    notifyListeners();
  }

  Future<void> transferData() async {
    try {
      // Reference to source and target collections
      CollectionReference customersTest = db.collection('customers_test');
      CollectionReference customers = db.collection('CUSTOMERS');

      // Fetch all documents from customers_test
      QuerySnapshot querySnapshot = await customersTest.get();

      // Loop through each document and add to CUSTOMERS
      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        // Get document data
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        // Insert into CUSTOMERS collection
        await customers.add(data);
      }

      // Show success message
    } catch (e) {
      // Show error message
    }
  }

  bool isOrderclicked = false;

  void selectionOnProduct() {
    isOrderclicked = !isOrderclicked;
    notifyListeners();
  }

  bool isLoadingAgents = false;
  bool isLoadingExecutive = false;
  bool isLoadingPreviousRoutes = false;
  List<Callbackmodel> agentsList = [];
  List<Callbackmodel> salesAgentList = [];
  List<Callbackmodel> salesExecutiveList = [];
  bool selectedAll = false;
  bool selectSalesExecutiveAll = false;
  Callbackmodel? selectedAgent;
  Callbackmodel? selectedSalesExecutive;
  List<Callbackmodel> selectedAgentsList = [];
  List<Callbackmodel> selectedExecutiveList = [];

// Fetch agents using the new function

  void setSelectedAgent(Callbackmodel? agent) {
    selectedAgent = agent;
    notifyListeners();
  }

  void setSelectedExecutive(Callbackmodel? agent) {
    selectedSalesExecutive = agent;
    notifyListeners();
  }

  void setSelectedAllAgents() {
    selectedAll = true;
    selectedAgent = null;
    notifyListeners();
  }

  void setSelectedAllExecutives() {
    selectSalesExecutiveAll = true;
    selectedSalesExecutive = null;
    notifyListeners();
  }

  void selectAgent(Callbackmodel? agent) {
    selectedAll = false;
    selectedAgent = agent;
    selectedAgentsList.add(agent!);
    notifyListeners();
  }

  void selectExecutive(Callbackmodel? agent) {
    selectSalesExecutiveAll = false;
    selectedSalesExecutive = agent;
    selectedExecutiveList.add(agent!);
    notifyListeners();
  }

  void toggleSelectedAgents(Callbackmodel agent) {
    ///for call back function
    if (selectedAgentsList.contains(agent)) {
      selectedAgentsList.remove(agent);
    } else {
      selectedAgentsList.add(agent);
    }
    selectedAll = false;
    notifyListeners();
  }

  void toggleSelectedExecutive(Callbackmodel agent) {
    ///for call back function
    if (selectedExecutiveList.contains(agent)) {
      selectedExecutiveList.remove(agent);
    } else {
      selectedExecutiveList.add(agent);
    }
    selectSalesExecutiveAll = false;
    notifyListeners();
  }

  bool isSelectedAgents(Callbackmodel agent) {
    return selectedAgentsList.any((a) => a.agentID == agent.agentID);
  }

  bool isSelectedExecutive(Callbackmodel agent) {
    return selectedExecutiveList.any((a) => a.agentID == agent.agentID);
  }

  void clearSelectedAgentsList() {
    selectedAgent = null;
    selectedAgentsList = [];
  }

  void clearSelectedExecutiveList() {
    selectedSalesExecutive = null;
    selectedExecutiveList = [];
  }

  String getSelectedAgentsDisplayText(List<Callbackmodel>? agents) {
    if (agents == null || agents.isEmpty) return '';
    print("jjjjjjjjjjjjj .....................${agents.length}");
    if (agents.length >= 3) {
      final names = agents.map((e) => e.agentName).join(', ');
      return '$names';
    } else {
      return agents.map((e) => e.agentName).join(', ');
    }
  }

  List<Callbackmodel> selectedAgents = [];

  void toggleAgentSelection(Callbackmodel agent) {
    print("this workds agent selectecton");
    if (selectedAgents.contains(agent)) {
      selectedAgents.remove(agent);
    } else {
      selectedAgents.add(agent);
    }
    selectedAll = false;
    notifyListeners();
  }

  List<Callbackmodel> selectedExecutive = [];

  void toggleSalesExecutiveSelection(Callbackmodel agent) {
    if (selectedExecutive.contains(agent)) {
      selectedExecutive.remove(agent);
    } else {
      selectedExecutive.add(agent);
    }
    print(agent.agentName);
    print("agentsssssssssssssssss.agentName");
    selectSalesExecutiveAll = false;
    notifyListeners();
  }

  // void selectAllAgents() {
  //   selectedAll = true;
  //   selectedAgents.clear();
  //   notifyListeners();
  // }

  void selectAllAgents() {
    selectedAll = true;
    selectedAgents.clear();
    for (var agent in salesAgentList) {
      if (!selectedAgents.any((a) => a.agentID == agent.agentID)) {
        selectedAgents.add(agent);
      }
    }
    notifyListeners();
  }

  void selectAllExecutive() {
    selectSalesExecutiveAll = true;
    selectedExecutive.clear();
    for (var agent in salesExecutiveList) {
      if (!selectedExecutive.any((a) => a.agentID == agent.agentID)) {
        selectedExecutive.add(agent);
      }
    }
    notifyListeners();
  }

  bool isAgentSelected(Callbackmodel agent) {
    return selectedAgents.any((a) => a.agentID == agent.agentID);
  }

  bool isSalesExecutiveSelectedFun(Callbackmodel agent) {
    print(agent.agentName);
    print("selectedExecutive");
    return selectedExecutive.any((a) => a.agentID == agent.agentID);
  }

  Future<void> fetchAgentsData(String query, BuildContext context) async {
    try {
      CollectionReference users = db.collection('STAFF_DETAILS');
      QuerySnapshot querySnapshot = await users
          // .where('STAFF_NAME', isGreaterThanOrEqualTo: query)
          // .where('STAFF_NAME', isLessThanOrEqualTo: '$query\uf8ff')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Customer Care')
          .get();
      print("lkenbwrknbtrb");
      isLoadingAgents = true;

      agentsList.clear();
      if (querySnapshot.docs.isNotEmpty) {
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          agentsList.add(Callbackmodel(
            agentName: data['STAFF_NAME'] ?? '',
            agentID: doc.id,
            agentPhone: data['STAFF_PHONE'] ?? '',
          ));
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching agents: $e')),
      );
      print(e);
      print("asdaaa");
    }
    isLoadingAgents = false;
  }

  // Future<void> fetchSalesMangerData(String query, BuildContext context, String routeId) async {
  //   print(query+"  Fetching Sales Manager for Route ID: $routeId");
  //
  //   try {
  //     isLoadingAgents = true;
  //     salesAgentList.clear();
  //
  //     QuerySnapshot querySnapshot;
  //
  //     if (query == 'PHONEORDER') {
  //       // Use `whereIn` to get both 'Driver' and 'Sales Man'
  //       querySnapshot = await db
  //           .collection('STAFF_DETAILS')
  //           .where('STAFF_JOB_ROLE', whereIn: ['Driver', 'Salesman'])
  //           .where('STAFF_ROUTE_ID', arrayContains: routeId)
  //           .get();
  //     } else {
  //       querySnapshot = await db
  //           .collection('STAFF_DETAILS')
  //           .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Manager')
  //           .where('STAFF_ROUTE_ID', arrayContains: routeId)
  //           .get();
  //     }
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       for (var doc in querySnapshot.docs) {
  //         Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //         salesAgentList.add(
  //           Callbackmodel(
  //             agentName: data['STAFF_NAME'] ?? '',
  //             agentID: doc.id,
  //             agentPhone: data['STAFF_PHONE'] ?? '',
  //           ),
  //         );
  //       }
  //     }
  //   } catch (e) {
  //     print("Error fetching Sales Managers: $e");
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('Error fetching agents: $e')),
  //     );
  //   } finally {
  //     isLoadingAgents = false;
  //   }
  // }

  Future<void> fetchSalesMangerData(
      String query, BuildContext context, String routeId) async {
    print("Fetching Sales Manager for Route ID: $routeId");

    try {
      isLoadingAgents = true;
      salesAgentList.clear();

      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Manager')
          // .where('STAFF_ROUTE_ID', arrayContains: routeId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        print("hehasjdasd");
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          salesAgentList.add(
            Callbackmodel(
              agentName: data['STAFF_NAME'] ?? '',
              agentID: doc.id,
              agentPhone: data['STAFF_PHONE'] ?? '',
            ),
          );
        }
      }
    } catch (e) {
      print("Error fetching Sales Managers: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching agents: $e')),
      );
    } finally {
      isLoadingAgents = false;
    }
    notifyListeners();
  }

  Future<void> fetchSalesExecitiveData(String query, BuildContext context,
      String routeId, String routeNO) async {
    print("Fetching Sales Executive for Route ID: $routeId, Route NO: $routeNO");

    try {
      isLoadingExecutive = true;
      salesExecutiveList.clear();
      notifyListeners();

      QuerySnapshot? querySnapshot;

      // 1. Try querying by routeId first if not empty
      if (routeId.isNotEmpty) {
        try {
          querySnapshot = await db
              .collection('STAFF_DETAILS')
              .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
              .where('STAFF_ROUTE_ID', arrayContains: routeId)
              .get();
        } catch (e) {
          print("Query 1 (STAFF_ROUTE_ID) failed: $e");
        }
      }

      // 2. Try matching by STAFF_ROUTE array contains routeNO
      if ((querySnapshot == null || querySnapshot.docs.isEmpty) && routeNO.isNotEmpty) {
        try {
          querySnapshot = await db
              .collection('STAFF_DETAILS')
              .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
              .where('STAFF_ROUTE', arrayContains: routeNO.trim())
              .get();
        } catch (e) {
          print("Query 2 (STAFF_ROUTE exact) failed: $e");
        }
      }

      // 3. Try matching by STAFF_ROUTE_LOWERCASE array contains routeNO.toLowerCase()
      if ((querySnapshot == null || querySnapshot.docs.isEmpty) && routeNO.isNotEmpty) {
        try {
          querySnapshot = await db
              .collection('STAFF_DETAILS')
              .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
              .where('STAFF_ROUTE_LOWERCASE', arrayContains: routeNO.toLowerCase().trim())
              .get();
        } catch (e) {
          print("Query 3 (STAFF_ROUTE_LOWERCASE) failed: $e");
        }
      }

      // 4. Try matching by STAFF_ROUTE array contains routeNO.toLowerCase()
      if ((querySnapshot == null || querySnapshot.docs.isEmpty) && routeNO.isNotEmpty) {
        try {
          querySnapshot = await db
              .collection('STAFF_DETAILS')
              .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
              .where('STAFF_ROUTE', arrayContains: routeNO.toLowerCase().trim())
              .get();
        } catch (e) {
          print("Query 4 (STAFF_ROUTE lowercase) failed: $e");
        }
      }

      // 5. Fallback: Fetch all Sales Executives
      if (querySnapshot == null || querySnapshot.docs.isEmpty) {
        try {
          querySnapshot = await db
              .collection('STAFF_DETAILS')
              .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
              .get();
        } catch (e) {
          print("Query 5 (All Sales Executives) failed: $e");
        }
      }

      if (querySnapshot != null && querySnapshot.docs.isNotEmpty) {
        print("Fetched ${querySnapshot.docs.length} Sales Executives");
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          salesExecutiveList.add(
            Callbackmodel(
              agentName: data['STAFF_NAME'] ?? '',
              agentID: doc.id,
              agentPhone: data['STAFF_PHONE_NUMBER'] ?? data['STAFF_PHONE'] ?? '',
            ),
          );
        }
      }
    } catch (e) {
      print("Error fetching Sales Executives: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching agents: $e')),
      );
    } finally {
      isLoadingExecutive = false;
      notifyListeners();
    }
  }

  Future<void> fetchSalesExecitiveDataByRegion(
      String query, BuildContext context, String regionId) async {
    print("Fetching Sales Executive for Region ID: $regionId");

    try {
      isLoadingExecutive = true;
      salesExecutiveList.clear();
      notifyListeners();

      QuerySnapshot? querySnapshot;

      if (regionId.isNotEmpty) {
        try {
          querySnapshot = await db
              .collection('STAFF_DETAILS')
              .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
              .where('STAFF_REGION_ID', isEqualTo: regionId)
              .get();
        } catch (e) {
          print("Query Sales Executive by regionId failed: $e");
        }
      }

      // Fallback: Fetch all Sales Executives
      if (querySnapshot == null || querySnapshot.docs.isEmpty) {
        try {
          querySnapshot = await db
              .collection('STAFF_DETAILS')
              .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
              .get();
        } catch (e) {
          print("Query Fallback (All Sales Executives) failed: $e");
        }
      }

      if (querySnapshot != null && querySnapshot.docs.isNotEmpty) {
        print("Fetched ${querySnapshot.docs.length} Sales Executives by Region/Fallback");
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          salesExecutiveList.add(
            Callbackmodel(
              agentName: data['STAFF_NAME'] ?? '',
              agentID: doc.id,
              agentPhone: data['STAFF_PHONE_NUMBER'] ?? data['STAFF_PHONE'] ?? '',
            ),
          );
        }
      }
    } catch (e) {
      print("Error fetching Sales Executives by region: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching agents: $e')),
      );
    } finally {
      isLoadingExecutive = false;
      notifyListeners();
    }
  }

  Future<String> fetchSalesExecutiveName(
      String routeNumber, String region) async {
    print("Fetching Sales Manager for Route ID: $routeNumber");
    String salesExecutive = '';
    try {
      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .where('STAFF_REGION', isEqualTo: region)
          .where('STAFF_ROUTE', arrayContains: routeNumber)
          .where('STATUS', isEqualTo: 'ACTIVE')
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, dynamic> data =
            querySnapshot.docs.first.data() as Map<String, dynamic>;
        salesExecutive = data['STAFF_NAME'] ?? '';
        print(salesExecutive);
        print("salesExecutive");
      }
    } catch (e) {
      print("Error fetching Sales Executive: $e");
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Error fetching agents: $e')),
      // );
    }
    return salesExecutive;
  }

  String salesmanPhone = "-";
  String salesmanName = "-";
  Future<String> fetchSalesManName(
      String routeNumber, String region, String section) async {
    print("Fetching Sales Manager for Route ID11111111111111: $routeNumber");
    String salesExecutive = '';
    try {
      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_REGION', isEqualTo: region)
          .where('STAFF_ROUTE', arrayContains: routeNumber)
          .where('SECTION', isEqualTo: section)
          .where('STATUS', isEqualTo: 'ACTIVE')
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        Map<String, dynamic> data =
            querySnapshot.docs.first.data() as Map<String, dynamic>;
        salesExecutive = data['STAFF_NAME'] ?? '';
        salesmanName = data['STAFF_NAME'] ?? '';
        salesmanPhone = data['STAFF_PHONE_NUMBER'] ?? '-';
      }
    } catch (e) {
      print("Error fetching Sales Executive: $e");
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Error fetching agents: $e')),
      // );
    }
    return salesExecutive;
  }

  Future<TicketResult> addCustomerMessageToFirestore({
    required String customerId,
    String? complaintBrief,
    String? customerMessage,
    String? from,
    String? selectedAgentID,
    List<String>? selectedAgentIDList,
    required BuildContext context,
  }) async {
    print("1111111" + from!);

    String key = DateTime.now().microsecondsSinceEpoch.toString();

    try {
      // Fetch customer details from Firestore
      DocumentSnapshot customerDoc =
          await db.collection("CUSTOMERS").doc(customerId).get();

      if (!customerDoc.exists) {
        return TicketResult(
            success: false,
            message: 'Customer not found in the database bbbbb');
      }

      CustomerCareWebMainProvider pro =
          Provider.of<CustomerCareWebMainProvider>(context, listen: false);

      final activityLogsPro =
          Provider.of<ActivityLogsProvider>(context, listen: false);

      String message = pro.messageController.text.trim();
      String message1 = pro.tempCustomerMessageController.text.trim();
      print("wsadasdasdasdasdds");

      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      // Retrieve forwarded user details from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      String forwardedById = prefs.getString('id') ?? 'Unknown';
      String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';
      Set<String> prefixes = {};
      void addPrefixes(String str) {
        for (int i = 1; i <= str.length; i++) {
          prefixes.add(str.substring(0, i));
        }
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes(customerId.toLowerCase());

      final ticketData = {
        'CUSTOMER_ID': customerId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'ADDED_BY_NAME': forwardedByName,
        'seen': false,
        'SEARCHABLE_FIELD': prefixes.toList(),
        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': forwardedById,
        'FORWARDED_BY_NAME': forwardedByName,
        'CUSTOMER_MESSAGE': message1,
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "CALL_BACK",
        'CALLED_STATUS': "Pending",
      };

      if (from == "ToOne") {
        // ticketData["SPECIFIED_ASSIGNED_ID"] = selectedAgentID;
        ticketData["SPECIFIED_ASSIGNED_ID"] = selectedAgentIDList;
      }
      print("selectedAgentID");
      print(selectedAgentID);
      print("selectedAgentIDList.................");
      print(selectedAgentIDList);
      db
          .collection("CALL_BACK")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));

      db
          .collection("CUSTOMER_LOGS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));

      // if(designationID==selectedJobRollID){
      db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(key)
          .set(ticketData, SetOptions(merge: true));

      activityLogsPro.fetchLastThreeActivityLogs(customerId);

      print(key);
      print("keykeykeykeykey");
      // // }else{
      // db.collection("CUSTOMER_CARE_LOGS").doc(key).set(
      //     ticketData, SetOptions(merge: true));

      // }

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Call back  raised successfully!"),
            backgroundColor: Colors.green,
          ),
        );
        messageController.clear();
        tempCustomerMessageController.clear();
        finish(context);
      }

      return TicketResult(success: true, message: 'Added successfully');
    } catch (e) {
      return TicketResult(
          success: false, message: 'Failed to raise ticket: $e');
    }
  }

  void selectSingleRole(int selectedIndex) {
    for (int i = 0; i < jobRollsList.length; i++) {
      jobRollsList[i].isJobRollSelected = (i == selectedIndex);
    }
    notifyListeners();
  }

  void selectOtherCallSingleRole(int selectedIndex) {
    for (int i = 0; i < fetchOtherCallJobRolesList.length; i++) {
      fetchOtherCallJobRolesList[i].isJobRollSelected = (i == selectedIndex);
    }
    notifyListeners();
  }

  void selectRaiseTicketSingleRole(int selectedIndex) {
    for (int i = 0; i < fetchRaiseTicketJobRolesList.length; i++) {
      fetchRaiseTicketJobRolesList[i].isJobRollSelected = (i == selectedIndex);
    }
    selectedAgents.clear();
    selectedExecutive.clear();
    notifyListeners();
  }

  void resetPhoneOrderJobRoles() {
    for (var role in fetchPhoneOrderJobRolesList) {
      role.isJobRollSelected = false;
    }

    selectedAgents.clear();
    selectedExecutive.clear();
    selectedPhoneOrderRouteId = null;

    notifyListeners();
  }

  void selectSingleRolePhoneOrder(int selectedIndex) {
    if (selectedIndex < 0 ||
        selectedIndex >= fetchPhoneOrderJobRolesList.length) return;

    for (int i = 0; i < fetchPhoneOrderJobRolesList.length; i++) {
      fetchPhoneOrderJobRolesList[i].isJobRollSelected = (i == selectedIndex);
    }
    notifyListeners();
  }

  void selectSingleRoleProductReturn(int selectedIndex) {
    if (selectedIndex < 0 || selectedIndex >= fetchReturnJobRolesList.length)
      return;

    for (int i = 0; i < fetchReturnJobRolesList.length; i++) {
      fetchReturnJobRolesList[i].isJobRollSelected = (i == selectedIndex);
    }
    notifyListeners();
  }

  void selectSingleRoleShiftLocation(int selectedIndex) {
    if (selectedIndex < 0 ||
        selectedIndex >= fetchShiftLocationJobRolesList.length) return;

    for (int i = 0; i < fetchShiftLocationJobRolesList.length; i++) {
      fetchShiftLocationJobRolesList[i].isJobRollSelected =
          (i == selectedIndex);
    }
    selectedAgents.clear();
    selectedExecutive.clear();
    notifyListeners();
  }

// Sample script to seed Firestore (run this once to populate the database)
//   Future<void> seedComplaintTypes() async {
//     final complaintTypes = [
//       {
//         'id': 'quality',
//         'name': 'Quality',
//         'subOptions': ['Water Quality', 'Bottle Quality'],
//         'subOptionDetails': {
//           'Water Quality': ['Taste', 'Odor', 'Contamination'],
//           'Bottle Quality': ['Leakage', 'Damaged Bottle'],
//         },
//       },
//       {
//         'id': 'service_issue',
//         'name': 'Service Issue',
//         'subOptions': ['Delivery Problems', 'Salesman Behavior', 'Subscription Issues'],
//         'subOptionDetails': {
//           'Delivery Problems': ['late delivery', 'missed delivery'],
//           'Salesman Behavior': ['rude behavior', 'incorrect order handling'],
//           'Subscription Issues': ['incorrect billing', 'plan mismatch'],
//         },
//       },
//       {
//         'id': 'equipment_issue',
//         'name': 'Equipment Issue',
//         'subOptions': ['Cooler Problems', 'Bottle Dispenser Issues'],
//         'subOptionDetails': {
//           'Cooler Problems': ['not cooling', 'leakage'],
//           'Bottle Dispenser Issues': ['malfunctioning parts', 'not dispensing water'],
//         },
//       },
//       {
//         'id': 'support_agent',
//         'name': 'Support Agent',
//         'subOptions': [
//           'Rude Behavior',
//           'Issue Not Resolved',
//           'Delayed Response',
//           'Gave Incorrect Information',
//           'Ignored Complaint'
//         ],
//         'subOptionDetails': {},
//       },
//       {
//         'id': 'replacement',
//         'name': 'Replacement',
//         'subOptions': ['5 Gallon Bottle', 'Hot & Cool Dispenser'],
//         'subOptionDetails': {},
//       },
//       {
//         'id': 'other',
//         'name': 'Other',
//         'subOptions': [],
//         'subOptionDetails': {},
//       },
//     ];
//
//     for (var type in complaintTypes) {
//       await db.collection('COMPLAINT_TYPES').doc(type['id'] as String).set({
//         'name': type['name'],
//         'subOptions': type['subOptions'],
//         'subOptionDetails': type['subOptionDetails'],
//       });
//     }
// }

  String? _mainComplaint; // Renamed from _selectedComplaint
  String? get mainComplaint => _mainComplaint;

  String? _mainComplaintID; // Renamed from _selectedComplaint
  String? get mainComplaintID => _mainComplaintID;

  String? _subComplaint; // Renamed from _selectedComplaint
  String? get subComplaint => _subComplaint;

  String? _subDetailComplaint; // Renamed from _selectedComplaint
  String? get subDetailComplaint => _subDetailComplaint;

  void mainComplaintFun(String complaint, String complaintID) {
    _mainComplaint = complaint;
    _mainComplaintID = complaintID;
    notifyListeners();
  }

  void subComplaintFun(String complaint) {
    _subComplaint = complaint;
    notifyListeners();
  }

  void subDetailComplaintFun(String complaint) {
    _subDetailComplaint = complaint;
    notifyListeners();
  }

  ValueNotifier<String?> selectedCancelledStatusName = ValueNotifier(null);

  String? _selectedStatusFilter; // null means "All"

  String? get selectedStatusFilter => _selectedStatusFilter;

  List<String> get availableStatuses => [
        'Status',
        'Pending',
        'Completed',
        'Attending',
      ]; // Optional: dynamic statuses
  void setStatusFilter(String? status) {
    _selectedStatusFilter = status;
    selectedCancelledStatusName.value = status;
    print(_selectedStatusFilter.toString() + "filter status");
    notifyListeners();
  }

  String? _selectedCancelledFilter; // null means "All"

  String? get selectedCancelledFilter => _selectedCancelledFilter;

  List<String> get availableCancelledStatuses => [
        'Cancelled',
        'Rescheduled',
      ]; // Optional: dynamic statuses
  void setCancelledFilter(String? status) {
    _selectedCancelledFilter = status;
    print(_selectedCancelledFilter.toString() + "filter cancelled status");
    notifyListeners();
  }

  List<ComplaintType> complaintTypes = [];
  ValueNotifier<ComplaintType?> selectedComplaintType = ValueNotifier(null);
  String? _chosenComplaint; // Renamed from _selectedComplaint
  String? _chosenComplaintID; // Renamed from _selectedComplaint
  String? _selectedSubOption;
  Map<String, List<String>> _selectedSubOptionDetails = {};
  int _bottleQuantity = 0; // Renamed from _bottleCount
  String _otherComplaintText = '';
  String? _error;

  // Getters
  String? get chosenComplaint => _chosenComplaint; // Renamed getter
  String? get chosenComplaintID => _chosenComplaintID; // Renamed getter
  String? get selectedSubOption => _selectedSubOption;

  Map<String, List<String>> get selectedSubOptionDetails =>
      _selectedSubOptionDetails;

  int get bottleQuantity => _bottleQuantity; // Renamed getter
  String get otherComplaintText => _otherComplaintText;

  String? get error => _error;

  // Update complaint selection
  // Update complaint selection

  void clearForm() {
    print(_chosenComplaint);
    print("_chosenComplaint");
    _chosenComplaint = null;
    _selectedSubOption = null;
    _selectedSubOptionDetails.clear();
    selectedSubOptionDetails.clear();
    _bottleQuantity = 0;
    _otherComplaintText = '';
    _error = null;
    otherComplaintController.clear();
    briefForTicketsController.clear();
    selectedTicetImage = null;

    notifyListeners();
  }

  void updateComplaintSelection(
      String complaint, bool isSelected, String complaintID) {
    if (isSelected) {
      _chosenComplaint = complaint; // Updated field name
      mainComplaintFun(complaint, complaintID);
      // Reset other fields to avoid stale data
      _selectedSubOption = null;
      _selectedSubOptionDetails.clear();
      _bottleQuantity = 0; // Updated field name
      _otherComplaintText = '';
    } else {
      _chosenComplaint = null; // Updated field name
      _selectedSubOption = null;
      _selectedSubOptionDetails.clear();
      _bottleQuantity = 0; // Updated field name
      _otherComplaintText = '';
    }
    notifyListeners();
  }

  // Update sub-option selection
  void updateSubOptionSelection(
      String subOption, String parentComplaint, bool isSelected) {
    if (isSelected) {
      _selectedSubOption = subOption;
      subComplaintFun(subOption);

      if (!_selectedSubOptionDetails.containsKey(parentComplaint)) {
        _selectedSubOptionDetails[parentComplaint] = [];
      }
    } else {
      _selectedSubOption = null;
      _selectedSubOptionDetails[parentComplaint]?.clear();
    }
    notifyListeners();
  }

  // Update sub-option detail selection
  void updateSubOptionDetailSelection(
      String detail, List<String> selectedDetails, bool isSelected) {
    selectedDetails.clear(); // Clear all previous selections
    if (isSelected) {
      subDetailComplaintFun(detail);

      selectedDetails.add(detail); // Add only the newly selected detail
    }
    notifyListeners();
  }

  // Update bottle count
  void updateBottleQuantity(int count) {
    // Renamed method
    if (count >= 0) {
      _bottleQuantity = count; // Updated field name
      notifyListeners();
    }
  }

  // Update other complaint text
  TextEditingController otherComplaintController = TextEditingController();

  void updateOtherComplaintText(String text) {
    _otherComplaintText = text;
    notifyListeners();
  }

  // Future<void> fetchComplaintTypes() async {
  //   try {
  //     QuerySnapshot snapshot = await db.collection('COMPLAINT_TYPES').get();
  //     complaintTypes =
  //         snapshot.docs.map((doc) => ComplaintType.fromFirestore(doc)).toList();
  //   } catch (e) {
  //     print('Error fetching complaint types: $e');
  //   }
  // }
  Future<void> fetchComplaintTypes() async {
    try {
      QuerySnapshot snapshot = await db.collection('COMPLAINT_TYPES').get();

      complaintTypes = snapshot.docs
          .map((doc) => ComplaintType.fromFirestore(doc))
          .where((type) => type.name != "Equipment Issue") // remove here
          .toList();

      notifyListeners(); // if using Provider
    } catch (e) {
      print('Error fetching complaint types: $e');
    }
  }

  String _validationError = "";

// Validation logic
  bool validateForm() {
    // Check if a complaint is selected
    if (_chosenComplaint == null) {
      _validationError = 'Please select a complaint type.';
      notifyListeners();
      return false;
    }

    // Find the selected complaint type
    final selectedComplaint = complaintTypes.firstWhere(
      (type) => type.name == _chosenComplaint,
    );

    // Validate sub-options if required
    if (selectedComplaint.subOptions.isNotEmpty && _selectedSubOption == null) {
      _validationError =
          'Please select a sub-option for ${selectedComplaint.name}.';
      notifyListeners();
      return false;
    }

    // Validate sub-option details if required
    if (selectedComplaint.subOptionDetails.containsKey(_selectedSubOption) &&
        (_selectedSubOptionDetails[selectedComplaint.name]?.isEmpty ?? true)) {
      _validationError =
          'Please select at least one issue for $_selectedSubOption.';
      notifyListeners();
      return false;
    }

    // Validate bottle count if required
    // if (selectedComplaint.requiresBottleCount && _bottleQuantity <= 0) {
    if (_selectedSubOption == '5 Gallon Bottle' && _bottleQuantity <= 0) {
      _validationError = 'Please specify a valid bottle quantity.';
      notifyListeners();
      return false;
    }

    // Validate text input if required
    if (selectedComplaint.name == "Other" &&
        (otherComplaintController.text?.trim().isEmpty ?? true)) {
      _validationError = 'Please enter additional complaint details.';
      notifyListeners();
      return false;
    }

    // Clear error message if all validations pass
    _validationError = "";
    notifyListeners();
    return true;
  }

  // Clear validation error
  void clearValidationError() {
    _validationError = "";
    notifyListeners();
  }

  void initializeTicketData({
    required String mainIssue,
    required String subIssue,
    required String subDetailsIssue,
    required String briefComplaint,
    required String customerMessage,
    required String assignedTo,
    Uint8List? photo,
    String? subOption,
    List<String>? subOptionDetails,
    int? bottleQuantity,
  }) {
    // Find the main complaint type
    final selectedType = complaintTypes.firstWhere(
      (type) => type.name == mainIssue,
      orElse: () => ComplaintType(
        name: mainIssue,
        subOptions: [],
        subOptionDetails: {},
        requiresBottleCount: false,
        id: 'default_id',
        requiresTextInput: false,
      ),
    );

    // Set the main complaint
    _chosenComplaint = selectedType.name;

    // Set the sub-issue (subOption)
    _selectedSubOption = subIssue;

    // Set the sub-details issue
    if (subDetailsIssue.isNotEmpty && mainIssue.isNotEmpty) {
      _selectedSubOptionDetails[mainIssue] = [subDetailsIssue];
    }

    // Set other fields
    _bottleQuantity = bottleQuantity ?? 0;
    _otherComplaintText = briefComplaint;
    otherComplaintController.text = briefComplaint;
    briefForTicketsController.text = briefComplaint;
    messageController.text = customerMessage;
    selectedTicetImage = photo;

    // // Handle assigned roles

    // Split the assigned roles string by comma and trim whitespace
    final List<String> assignedRoles =
        assignedTo.split(',').map((role) => role.trim()).toList();

    // Update each role's selection status
    for (int i = 0; i < jobRollsList.length; i++) {
      jobRollsList[i].isJobRollSelected =
          assignedRoles.contains(jobRollsList[i].jobRollName);
    } //
    // // Mark initialization as complete
    // _hasInitialized = true;

    print(
      "Initialized with chosenComplaint: $_chosenComplaint, selectedSubOption: $_selectedSubOption, subDetailsIssue: ${_selectedSubOptionDetails[mainIssue]}",
    );

    notifyListeners();
  }

  // Fetch Other Call data for editing
  Future<void> fetchOtherCallDataToEdit(String docId) async {
    try {
      // Try to fetch from OTHERCALL collection first
      DocumentSnapshot? doc = await db.collection("OTHERCALL").doc(docId).get();

      // If not found, try CUSTOMER_CARE_PENDING_TASKS
      if (!doc.exists) {
        doc =
            await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(docId).get();
      }

      // If still not found, try CUSTOMER_CARE_LOGS
      if (!doc.exists) {
        doc = await db.collection("CUSTOMER_CARE_LOGS").doc(docId).get();
      }

      if (!doc.exists) {
        print('Other call document not found: $docId');
        return;
      }

      final data = doc.data() as Map<String, dynamic>;

      // Set customer message
      messageController.text = data['CUSTOMER_MESSAGE']?.toString() ?? '';

      // Set remark
      remarkForCallOtherCT.text = data['remark']?.toString() ??
          data['COMPLAINT_BRIEF']?.toString() ??
          '';

      // Set selected job role
      final role = data['ROLE']?.toString() ?? '';
      String? selectedRoleName;
      for (var jobRole in fetchOtherCallJobRolesList) {
        jobRole.isJobRollSelected = jobRole.jobRollName == role;
        if (jobRole.isJobRollSelected) {
          selectedRoleName = jobRole.jobRollName;
        }
      }

      // Load the image if it exists
      if (data['image'] != null) {
        try {
          Blob imageBlob = data['image'] as Blob;
          selectedOtherCallImage = Uint8List.fromList(imageBlob.bytes);
          compressedImage = selectedOtherCallImage;
          print('Other call image loaded successfully');
        } catch (e) {
          print('Error loading other call image: $e');
          selectedOtherCallImage = null;
          compressedImage = null;
        }
      } else {
        selectedOtherCallImage = null;
        compressedImage = null;
        print('No image found for this other call');
      }

      // Set assigned agents
      final List<dynamic> assignedIds = data['ASSIGNED_STAFF_ID'] ?? [];
      final List<dynamic> assignedNames = data['ASSIGNED_STAFF_NAME'] ?? [];

      // Clear current selection
      selectedAgents.clear();

      // Match agents by ID or name from all available agent lists
      // Note: If lists are empty, agents will be matched when they're loaded via job role selection
      // Check agentsList (Customer Care agents)
      for (var agent in agentsList) {
        if (assignedIds.contains(agent.agentID) ||
            assignedNames.contains(agent.agentName)) {
          if (!selectedAgents.any((a) => a.agentID == agent.agentID)) {
            selectedAgents.add(agent);
          }
        }
      }

      // Check salesAgentList (Sales Manager)
      for (var agent in salesAgentList) {
        if (assignedIds.contains(agent.agentID) ||
            assignedNames.contains(agent.agentName)) {
          if (!selectedAgents.any((a) => a.agentID == agent.agentID)) {
            selectedAgents.add(agent);
          }
        }
      }

      // Check salesExecutiveList (Sales Executive)
      for (var agent in salesExecutiveList) {
        if (assignedIds.contains(agent.agentID) ||
            assignedNames.contains(agent.agentName)) {
          if (!selectedAgents.any((a) => a.agentID == agent.agentID)) {
            selectedAgents.add(agent);
          }
        }
      }

      print(
          'Other call data loaded: message=${messageController.text}, remark=${remarkForCallOtherCT.text}, role=$role');
      print('Matched ${selectedAgents.length} agents from available lists');
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading other call for edit: $e');
    }
  }

  // Initialize Other Call data for editing
  void initializeOtherCallData({
    required String customerMessage,
    required String remark,
    required String role,
    required List<String> assignedStaffNames,
    Uint8List? photo,
  }) {
    // Set the customer message
    messageController.text = customerMessage;

    // Set the remark
    remarkForCallOtherCT.text = remark;

    // Set the image if exists
    selectedOtherCallImage = photo;

    // Set the selected job role
    for (var jobRole in fetchOtherCallJobRolesList) {
      if (jobRole.jobRollName == role) {
        jobRole.isJobRollSelected = true;
      } else {
        jobRole.isJobRollSelected = false;
      }
    }

    // Note: Agent selection is handled separately in _handleOtherCallEdit
    // as we need to fetch agents first and then match by names

    notifyListeners();
  }

  DateTime? returnProductDateNew;

// Initialize for editing
//   void initializeReturnProduct(ActivityModel activity) {
//     clearReturnControllers();
//     messageController.text = activity.customerMessage ?? '';
//     print('Activity date: ${activity.date}, Type: ${activity.date.runtimeType}');
//
//     if (activity.date != null) {
//       try {
//         if (activity.date is Timestamp) {
//           returnProductDateNew = (activity.date as Timestamp).toDate().toLocal();
//           print('Parsed date from Timestamp: $returnProductDateNew');
//         } else if (activity.date is String) {
//           // Handle DD-MM-YYYY format
//           final dateParts = (activity.date as String).split('-');
//           if (dateParts.length == 3) {
//             returnProductDateNew = DateTime.parse('${dateParts[2]}-${dateParts[1]}-${dateParts[0]}').toLocal();
//             print('Parsed date from String (DD-MM-YYYY): $returnProductDateNew');
//           } else {
//             returnProductDateNew = null;
//             print('Invalid date format, setting to null');
//           }
//         } else {
//           returnProductDateNew = null;
//           print('Date is neither Timestamp nor String, setting to null');
//         }
//       } catch (e) {
//         print('Error parsing return date: ${activity.date}, Error: $e');
//         returnProductDateNew = null;
//       }
//     } else {
//       returnProductDateNew = null;
//       print('Activity.date is null');
//     }
//
//     if (activity.productReturnData != null) {
//       final fiveGallonQuantity = activity.productReturnData!['fiveGallonBottle']?['quantity'] ?? 0.0;
//       fiveGallonReturnController.text = fiveGallonQuantity.toStringAsFixed(0);
//       print('Five Gallon Quantity: $fiveGallonQuantity');
//
//       final products = activity.productReturnData!['products'] as Map<String, dynamic>? ?? {};
//       products.forEach((productId, productData) {
//         final quantity = productData['quantity'] ?? 0.0;
//         productReturnControllers[productId] = TextEditingController(text: quantity.toStringAsFixed(0));
//         print('Product $productId Quantity: $quantity');
//       });
//     }
//
//     final selectedJobRoll = fetchPhoneOrderJobRolesList.firstWhere(
//           (role) => role.jobRollName == activity.assignedTo,
//       orElse: () => JobRolls(isJobRollSelected: false, jobRollID: '', jobRollName: ''),
//     );
//     if (selectedJobRoll.jobRollID.isNotEmpty) {
//       selectSingleRolePhoneOrder(fetchPhoneOrderJobRolesList.indexOf(selectedJobRoll));
//     }
//
//     selectedReturnProductImage = activity.photo;
//     compressedImage = null;
//     print('Selected Image: ${selectedReturnProductImage != null ? 'Loaded' : 'Null'}');
//
//     notifyListeners();
//   }
  Future<void> initializeReturnProduct(
      String customerId, String? docId, ActivityModel activity) async {
    clearReturnControllers(); // Reset to avoid stale data

    // Use productReturnData from ActivityModel if available
    if (activity.productReturnData != null) {
      final returnData = activity.productReturnData!;

      // Set return date
      if (returnData['returnDate'] != null) {
        returnProductDateNew = DateTime.parse(returnData['returnDate']);
      }

      // Set five gallon return
      final fiveGallonReturn = returnData['fiveGallonBottle']?['return'] ?? 0.0;
      fiveGallonReturnController.text = fiveGallonReturn.toStringAsFixed(0);

      // Set product returns
      final products = returnData['products'] as Map<String, dynamic>? ?? {};
      products.forEach((productId, value) {
        final returnQty = value['return'] ?? 0.0;
        getProductReturnController(productId).text =
            returnQty.toStringAsFixed(0);
      });

      // Set selected job role based on assignedTo from activity
      final selectedJobRoll = fetchPhoneOrderJobRolesList.firstWhere(
        (role) => role.jobRollName == activity.assignedTo,
        orElse: () =>
            JobRolls(isJobRollSelected: false, jobRollID: '', jobRollName: ''),
      );
      if (selectedJobRoll.jobRollID.isNotEmpty) {
        selectSingleRolePhoneOrder(
            fetchPhoneOrderJobRolesList.indexOf(selectedJobRoll));
      }

      // Set customer message
      messageController.text = returnData['customerMessage'] ?? '';

      // Set image if available from activity
      selectedReturnProductImage = activity.photo;
      compressedImage = null; // Reset compressed image if needed
      print(
          'Selected Image: ${selectedReturnProductImage != null ? 'Loaded' : 'Null'}');
    } else {
      debugPrint('No product return data found in ActivityModel');
    }

    notifyListeners();
  }

  void fetchActivityLogs() {}

  // List<ConsumptionModel> consumption3List = [];
  // List<ConsumptionModel> consumptionList = [];
  // List<ConsumptionModel> filterConsumptionList = [];
  //
  // fetchConsumptionHistory(String customerId) async {
  //   consumption3List.clear();
  //   final querySnapshot = await db
  //       .collection("BILLS")
  //       .where("CUSTOMER_ID", isEqualTo: customerId)
  //       .where("STATUS", isEqualTo: "COMPLETED")
  //       .orderBy("ADDED_BY_DATE", descending: true)
  //       .limit(3)
  //       .get();
  //   if (querySnapshot.docs.isNotEmpty) {
  //     for (var element in querySnapshot.docs) {
  //       Map<dynamic, dynamic> map = element.data();
  //       DateTime addedDate = DateTime.now();
  //       if (map['ADDED_BY_DATE'] is Timestamp) {
  //         addedDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
  //       }
  //       String paymentType = '';
  //       if (map['PAYMENT_TYPE'] != null) {
  //         paymentType = map['PAYMENT_TYPE'].join(", ");
  //       }
  //
  //       consumption3List.add(ConsumptionModel(
  //         dsrCount: (map["DSR_BOTTLES"].toString()) ?? "",
  //         paymentType: paymentType,
  //         date: addedDate,
  //         totalAmount: (map["GRAND_TOTAL"].toString()) ?? "",
  //         saledCount: (map["FILLED_FIVE_GALLON_BOTTLE"])??0,
  //       ));
  //     }
  //     print("list length : ${consumption3List.length}");
  //     notifyListeners();
  //   }
  // }
  /// consumption history functions ////////////////
  List<ConsumptionModel> consumption3List = [];
  List<ConsumptionModel> consumptionList = [];
  List<ConsumptionModel> filterConsumptionList = [];

  int consumptionPageSize = 10; // number of rows per page
  int consumptionCurrentPageIndex = 0;
  List<List<ConsumptionModel>> consumptionPages = [];
  DocumentSnapshot? consumptionLastDocument;
  int totalConsumptionDocCount = 0; // total count for pagination dots
  int totalConsumptionPages = 0;

  bool isLoadingConsumption = false;

  DocumentSnapshot? _lastConsumptionDoc;
  DocumentSnapshot? _firstConsumptionDoc;

  // final int _pageSize = 10;
  List<DocumentSnapshot> _consumptionPageDocs = [];

  bool get hasNextPage =>
      _lastConsumptionDoc != null &&
      consumptionList.length == consumptionPageSize;
  bool get hasPreviousPage =>
      _firstConsumptionDoc != null && consumptionCurrentPageIndex > 0;

  void _updatePageIndex(bool isNext) {
    if (isNext) {
      consumptionCurrentPageIndex++;
    } else {
      consumptionCurrentPageIndex--;
    }
  }

  Future<firestore.Query<Map<String, dynamic>>> _buildConsumptionBaseQuery(
    String customerId, {
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    print(customerId);
    print("customerIdcustomerId");
    var query = db
        .collection("BILLS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .where("STATUS", isEqualTo: "COMPLETED");

    print(
        "gggggggggggggg fromDate=$fromDate  toDate=$toDate  customerId= $customerId");

    if (fromDate != null) {
      query = query.where("ADDED_BY_DATE",
          isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate));
    }
    if (toDate != null) {
      query = query.where("ADDED_BY_DATE",
          isLessThanOrEqualTo: Timestamp.fromDate(toDate));
    }
    return query;
  }

  /// Initial page fetch
  Future<void> fetchInitialConsumptionHistory(
    String customerId, {
    DateTime? fromDate,
    DateTime? toDate,
    bool isInitial = false,
  }) async {
    DateTime? initialDate = fromDate;
    DateTime? endDate = toDate;
    if (isInitial) {
      initialDate = DateTime.now().subtract(const Duration(days: 180));
      endDate = DateTime.now();
      // selectedProductName.value!
      //   ..productName = "Filled Five Gallon Bottle"
      //   ..productId = "1747818474929";
    }

    print("entered fetchInitialConsumptionHistory");
    consumptionList.clear();
    _consumptionPageDocs.clear();
    isLoadingConsumption = true;
    consumptionCurrentPageIndex = 0;
    notifyListeners();

    try {
      var query = db
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("STATUS", isEqualTo: "COMPLETED");

      if (fromDate != null) {
        query = query.where("ADDED_BY_DATE",
            isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate));
      }

      if (toDate != null) {
        query = query.where("ADDED_BY_DATE",
            isLessThanOrEqualTo: Timestamp.fromDate(toDate));
      }
      if (selectedProductName.value != null) {
        query = query.where(
          "PRODUCT_CATEGORIES",
          arrayContains: selectedProductName.value!.productName,
        );
      }

      // Count total documents
      final countSnap = await query.count().get();
      totalConsumptionDocCount = countSnap.count ?? 0;
      print("Total documents found with filters: $totalConsumptionDocCount");

      // Get first page
      var firstPageQuery = query
          .orderBy("ADDED_BY_DATE", descending: true)
          .limit(consumptionPageSize);

      final querySnapshot = await firstPageQuery.get();

      if (querySnapshot.docs.isNotEmpty) {
        _lastConsumptionDoc = querySnapshot.docs.last;
        _firstConsumptionDoc = querySnapshot.docs.first;
        _consumptionPageDocs = querySnapshot.docs;
        print(_firstConsumptionDoc!.id);
        print("_firstConsumptionDoc_firstConsumptionDoc");
        consumptionList = _mapConsumptionDocs(querySnapshot.docs);
        filterConsumptionList = consumptionList;
        totalConsumptionPages =
            (totalConsumptionDocCount / consumptionPageSize).ceil();
      }
    } catch (e) {
      print("Error fetching initial history: $e");
    } finally {
      isLoadingConsumption = false;
      notifyListeners();
    }
  }

  // Future<void> fetchInitialConsumptionHistory(String customerId) async {
  //   print("entered fetchInitialConsumptionHistory");
  //   consumptionList.clear();
  //   _consumptionPageDocs.clear();
  //   isLoadingConsumption = true;
  //   consumptionCurrentPageIndex = 0; // reset page index
  //   notifyListeners();
  //
  //   try {
  //     var baseQuery;
  //     baseQuery = await db
  //         .collection("BILLS")
  //         .where("CUSTOMER_ID", isEqualTo: customerId)
  //         .where("STATUS", isEqualTo: "COMPLETED");
  //         // .orderBy("ADDED_BY_DATE", descending: true)
  //         // .limit(consumptionPageSize)
  //         // .get();
  //     // Count total documents
  //     final countSnap = await baseQuery.count().get();
  //     totalConsumptionDocCount = countSnap.count ?? 0;
  //     print("Total documents found with filters: $totalConsumptionDocCount");
  //
  //     // Get first page of results
  //     var firstPageQuery = baseQuery
  //         .orderBy("ADDED_BY_DATE", descending: true)
  //         .limit(consumptionPageSize);
  //
  //     final querySnapshot = await firstPageQuery.get();
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       _lastConsumptionDoc = querySnapshot.docs.last;
  //       _firstConsumptionDoc = querySnapshot.docs.first;
  //       _consumptionPageDocs = querySnapshot.docs;
  //       consumptionList =  _mapConsumptionDocs(querySnapshot.docs);
  //       filterConsumptionList = consumptionList;
  //       totalConsumptionPages = (totalConsumptionDocCount / consumptionPageSize).ceil();
  //     }
  //   } catch (e) {
  //     print("Error fetching initial history: $e");
  //     isLoadingConsumption = false;
  //     notifyListeners();
  //   }
  //   finally{
  //     isLoadingConsumption = false;
  //     notifyListeners();
  //   }
  //
  //
  // }

  /// Next page fetch
  Future<void> fetchNextConsumptionPage(
    String customerId, {
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (_lastConsumptionDoc == null) return;

    isLoadingConsumption = true;
    notifyListeners();

    try {
      var query = db
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("STATUS", isEqualTo: "COMPLETED");

      print(
          "gggggggggggggg fromDate=$fromDate  toDate=$toDate  customerId= $customerId");

      if (fromDate != null) {
        query = query.where("ADDED_BY_DATE",
            isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate));
      }
      if (toDate != null) {
        query = query.where("ADDED_BY_DATE",
            isLessThanOrEqualTo: Timestamp.fromDate(toDate));
      }
      if (selectedProductName.value != null) {
        query = query.where(
          "PRODUCT_CATEGORIES",
          arrayContains: selectedProductName.value!.productName,
        );
      }

      final querySnapshot = await query
          .orderBy("ADDED_BY_DATE", descending: true)
          .startAfterDocument(_lastConsumptionDoc!)
          .limit(consumptionPageSize)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        _lastConsumptionDoc = querySnapshot.docs.last;
        _firstConsumptionDoc = querySnapshot.docs.first;
        _consumptionPageDocs = querySnapshot.docs;
        consumptionList = _mapConsumptionDocs(querySnapshot.docs);
        filterConsumptionList = consumptionList;
        _updatePageIndex(true);
      }
    } catch (e) {
      print("Error fetching next history page: $e");
    } finally {
      isLoadingConsumption = false;
      notifyListeners();
    }
  }

  // Future<void> fetchNextConsumptionPage(String customerId) async {
  //   if (_lastConsumptionDoc == null) return;
  //
  //   isLoadingConsumption = true;
  //   notifyListeners();
  //
  //   try {
  //     final querySnapshot = await db
  //         .collection("BILLS")
  //         .where("CUSTOMER_ID", isEqualTo: customerId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .orderBy("ADDED_BY_DATE", descending: true)
  //         .startAfterDocument(_lastConsumptionDoc!)
  //         .limit(consumptionPageSize)
  //         .get();
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       _lastConsumptionDoc = querySnapshot.docs.last;
  //       _firstConsumptionDoc = querySnapshot.docs.first;
  //       _consumptionPageDocs = querySnapshot.docs;
  //       consumptionList = _mapConsumptionDocs(querySnapshot.docs);
  //       filterConsumptionList = consumptionList;
  //       _updatePageIndex(true); // increase page index
  //     }
  //   } catch (e) {
  //     isLoadingConsumption = false;
  //     notifyListeners();
  //     print("Error fetching next history page: $e");
  //   }
  //
  //   finally{
  //     isLoadingConsumption = false;
  //     notifyListeners();
  //   }
  // }

  /// Previous page fetch
  Future<void> fetchPreviousConsumptionPage(
    String customerId, {
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (_firstConsumptionDoc == null) return;

    isLoadingConsumption = true;
    notifyListeners();

    try {
      var query = db
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("STATUS", isEqualTo: "COMPLETED");

      print(
          "gggggggggggggg fromDate=$fromDate  toDate=$toDate  customerId= $customerId");

      if (fromDate != null) {
        query = query.where("ADDED_BY_DATE",
            isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate));
      }
      if (toDate != null) {
        query = query.where("ADDED_BY_DATE",
            isLessThanOrEqualTo: Timestamp.fromDate(toDate));
      }

      final querySnapshot = await query
          .orderBy("ADDED_BY_DATE", descending: true)
          .endBeforeDocument(_firstConsumptionDoc!)
          .limitToLast(consumptionPageSize)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        _lastConsumptionDoc = querySnapshot.docs.last;
        _firstConsumptionDoc = querySnapshot.docs.first;
        _consumptionPageDocs = querySnapshot.docs;
        consumptionList = _mapConsumptionDocs(querySnapshot.docs);
        filterConsumptionList = consumptionList;
        _updatePageIndex(false);
      }
    } catch (e) {
      print("Error fetching previous history page: $e");
    } finally {
      isLoadingConsumption = false;
      notifyListeners();
    }
  }

  // Future<void> fetchPreviousConsumptionPage(String customerId) async {
  //   if (_firstConsumptionDoc == null) return;
  //
  //   isLoadingConsumption = true;
  //   notifyListeners();
  //
  //   try {
  //     final querySnapshot = await db
  //         .collection("BILLS")
  //         .where("CUSTOMER_ID", isEqualTo: customerId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .orderBy("ADDED_BY_DATE", descending: true)
  //         .endBeforeDocument(_firstConsumptionDoc!)
  //         .limitToLast(consumptionPageSize)
  //         .get();
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       _lastConsumptionDoc = querySnapshot.docs.last;
  //       _firstConsumptionDoc = querySnapshot.docs.first;
  //       _consumptionPageDocs = querySnapshot.docs;
  //       consumptionList = _mapConsumptionDocs(querySnapshot.docs);
  //       filterConsumptionList = consumptionList;
  //       _updatePageIndex(false); // decrease page index
  //     }
  //   } catch (e) {
  //     isLoadingConsumption = false;
  //     notifyListeners();
  //     print("Error fetching previous history page: $e");
  //   }
  //   finally{
  //     isLoadingConsumption = false;
  //     notifyListeners();
  //   }
  //
  // }

  List<ConsumptionModel> _mapConsumptionDocs(List<QueryDocumentSnapshot> docs) {
    isLoadingConsumption = true;
    notifyListeners();
    print("entered _mapConsumptionDocs");
    return docs.where((element) {
      Map<String, dynamic> map = element.data() as Map<String, dynamic>;
      return map["AGREEMENT_TYPE"]?.toString() != 'RETURN';
    }).map((element) {
      Map<String, dynamic> map = element.data() as Map<String, dynamic>;

      DateTime addedDate = DateTime.now();
      if (map['ADDED_BY_DATE'] is Timestamp) {
        addedDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
      } else if (map['ADDED_BY_DATE'] is String) {
        addedDate = DateTime.tryParse(map['ADDED_BY_DATE']) ?? DateTime.now();
      }

      String paymentType = '';
      if (map['PAYMENT_TYPE'] != null) {
        paymentType = (map['PAYMENT_TYPE'] as List).join(", ");
      }

      // Handle TIME
      String formattedTime = "-";
      if (map["ADDED_BY_DATE"] != null && map['ADDED_BY_DATE'] is Timestamp) {
        try {
          // DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
          DateTime parsedTime = (map['ADDED_BY_DATE'] as Timestamp).toDate();
          formattedTime = DateFormat('hh:mm a').format(parsedTime);
        } catch (e) {
          formattedTime = '-';
        }
      }

      // Handle DATE
      String formattedDate = "-";
      if (map["ADDED_BY_DATE"] != null) {
        if (map["ADDED_BY_DATE"] is Timestamp) {
          formattedDate = DateFormat('dd-MM-yyyy')
              .format((map["ADDED_BY_DATE"] as Timestamp).toDate());
        } else if (map["ADDED_BY_DATE"] is String) {
          try {
            DateTime parsedDate = DateTime.parse(map["ADDED_BY_DATE"]);
            formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
          } catch (e) {
            formattedDate = '-';
          }
        }
      }

      List<SelectedProduct> selectedProductsForCC = [];
      if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
        Map<String, dynamic> productsMap =
            Map<String, dynamic>.from(map["PRODUCTS"]);
        productsMap.forEach((productId, productData) {
          selectedProductsForCC.add(
            SelectedProduct.fromMap(
                productId, Map<String, dynamic>.from(productData)),
          );
        });
      }

      // Extract COUPON_DATA
      List<CouponData> couponDataList = [];
      if (map["COUPON_DATA"] != null && map["COUPON_DATA"] is Map) {
        Map<String, dynamic> couponMap =
            Map<String, dynamic>.from(map["COUPON_DATA"]);
        couponMap.forEach((couponId, couponDataMap) {
          couponDataList.add(
            CouponData.fromMap(
                couponId, Map<String, dynamic>.from(couponDataMap)),
          );
        });
      }

      // Extract FIVE_GALLON_BOTTLE map (like service agreements)
      Map<String, dynamic>? fiveGallonBottleMap;
      if (map["FIVE_GALLON_BOTTLE"] != null &&
          map["FIVE_GALLON_BOTTLE"] is Map) {
        fiveGallonBottleMap =
            Map<String, dynamic>.from(map["FIVE_GALLON_BOTTLE"]);
        print("FIVE_GALLON_BOTTLE map found: $fiveGallonBottleMap");
      }

      // Extract FOC_BOTTLES
      int focBottles = 0;
      if (map["FOC_BOTTLES"] != null) {
        focBottles = (map["FOC_BOTTLES"] is int)
            ? map["FOC_BOTTLES"] as int
            : (int.tryParse(map["FOC_BOTTLES"].toString()) ?? 0);
      }

      return ConsumptionModel(
        dsrCount: (map["DSR_BOTTLES"]?.toString()) ?? "",
        paymentType: paymentType,
        addedDate: addedDate,
        date: formattedDate,
        time: formattedTime,
        totalAmount: (map["GRAND_TOTAL"]?.toString()) ?? "",
        saledCount: (map["FILLED_FIVE_GALLON_BOTTLE"]) ?? 0,
        productModel: selectedProductsForCC,
        filledFiveGallonCount:
            (map['FILLED_FIVE_GALLON_BOTTLE']?.toString()) ?? '0',
        customerPrice: (map['CUSTOMER_PRICE']?.toString()) ?? '0',
        couponData: couponDataList,
        fiveGallonBottle: fiveGallonBottleMap, // Add this field
        focBottles: focBottles, // Extract FOC_BOTTLES
        billId: (map["BILL_ID"]?.toString()) ?? "",
        agreementType: (map["AGREEMENT_TYPE"]?.toString()) ?? "",
        bottleDeposit: (map["DEPOSIT_TOTAL"]) ?? 0,
      );
    }).toList();
  }

  /// Jump to a specific page index
  Future<void> goToConsumptionPage(
    String customerId,
    int pageIndex, {
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (pageIndex < 0) return;

    isLoadingConsumption = true;
    notifyListeners();

    try {
      var query = db
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("STATUS", isEqualTo: "COMPLETED");

      print(
          "gggggggggggggg fromDate=$fromDate  toDate=$toDate  customerId= $customerId");

      if (fromDate != null) {
        query = query.where("ADDED_BY_DATE",
            isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate));
      }
      if (toDate != null) {
        query = query.where("ADDED_BY_DATE",
            isLessThanOrEqualTo: Timestamp.fromDate(toDate));
      }

      query = query.orderBy("ADDED_BY_DATE", descending: true);

      // Calculate how many docs to skip
      int itemsToSkip = pageIndex * consumptionPageSize;
      firestore.Query<Map<String, dynamic>> queries =
          query.limit(consumptionPageSize);

      if (itemsToSkip > 0) {
        final skippedDocs = await query.limit(itemsToSkip).get();
        if (skippedDocs.docs.isNotEmpty) {
          queries = queries.startAfterDocument(skippedDocs.docs.last);
        }
      }

      final querySnapshot = await queries.get();

      if (querySnapshot.docs.isNotEmpty) {
        _lastConsumptionDoc = querySnapshot.docs.last;
        _firstConsumptionDoc = querySnapshot.docs.first;
        _consumptionPageDocs = querySnapshot.docs;
        consumptionList = _mapConsumptionDocs(querySnapshot.docs);
        filterConsumptionList = consumptionList;

        consumptionCurrentPageIndex = pageIndex;
      }
    } catch (e) {
      print("Error going to page $pageIndex: $e");
    } finally {
      isLoadingConsumption = false;
      notifyListeners();
    }
  }

  // Future<void> goToConsumptionPage(String customerId, int pageIndex) async {
  //   if (pageIndex < 0) return;
  //
  //   isLoadingConsumption = true;
  //   notifyListeners();
  //
  //   try {
  //     firestore.Query query = db
  //         .collection("BILLS")
  //         .where("CUSTOMER_ID", isEqualTo: customerId)
  //         .where("STATUS", isEqualTo: "COMPLETED")
  //         .orderBy("ADDED_BY_DATE", descending: true)
  //         .limit(consumptionPageSize);
  //
  //     // Skip pages using startAt
  //     int itemsToSkip = pageIndex * consumptionPageSize;
  //     if (itemsToSkip > 0) {
  //       final skippedDocs = await db
  //           .collection("BILLS")
  //           .where("CUSTOMER_ID", isEqualTo: customerId)
  //           .where("STATUS", isEqualTo: "COMPLETED")
  //           .orderBy("ADDED_BY_DATE", descending: true)
  //           .limit(itemsToSkip)
  //           .get();
  //
  //       if (skippedDocs.docs.isNotEmpty) {
  //         query = query.startAfterDocument(skippedDocs.docs.last);
  //       }
  //     }
  //
  //     final querySnapshot = await query.get();
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       _lastConsumptionDoc = querySnapshot.docs.last;
  //       _firstConsumptionDoc = querySnapshot.docs.first;
  //       _consumptionPageDocs = querySnapshot.docs;
  //       consumptionList = _mapConsumptionDocs(querySnapshot.docs);
  //       filterConsumptionList = consumptionList;
  //
  //       consumptionCurrentPageIndex = pageIndex;
  //     }
  //   } catch (e) {
  //     isLoadingConsumption = false;
  //     notifyListeners();
  //     print("Error going to page $pageIndex: $e");
  //   }
  //   finally {
  //     isLoadingConsumption = false;
  //     notifyListeners();
  //   }
  // }

  // Function to filter consumption history by selected date or date range
  void filterConsumptionByDate(DateTimeRange? selectedRange) {
    print("selectedRange $selectedRange  ${consumptionList.first.addedDate}");
    filterConsumptionList.clear();

    if (selectedRange == null) {
      filterConsumptionList.addAll(consumptionList);
    } else {
      // Normalize range
      DateTime startDate = DateTime(selectedRange.start.year,
          selectedRange.start.month, selectedRange.start.day, 0, 0, 0);
      DateTime endDate = DateTime(selectedRange.end.year,
          selectedRange.end.month, selectedRange.end.day, 23, 59, 59);

      print(
          "startDate $startDate | endDate $endDate  ${startDate.subtract(const Duration(seconds: 1))}");
      print("consumption.addedDate is Timestamp");

      print(
          "consumption.addedDate is Timestamp ${consumptionList.first.addedDate.runtimeType}");
      filterConsumptionList = consumptionList.where((consumption) {
        DateTime billDate;
        print("consumption.addedDate ${consumption.addedDate}");
        if (consumption.addedDate is Timestamp) {
          billDate = (consumption.addedDate as Timestamp).toDate();
        } else if (consumption.addedDate is String) {
          billDate = DateTime.parse(consumption.addedDate as String);
        } else {
          billDate = consumption.addedDate as DateTime;
        }

        print(
            "Checking billDate: $billDate | startDate: $startDate | endDate: $endDate");

        return billDate.isAtSameMomentAs(startDate) ||
            billDate.isAtSameMomentAs(endDate) ||
            (billDate.isAfter(startDate) && billDate.isBefore(endDate));
      }).toList();
    }

    notifyListeners();
  }

  void resetConsumptionHistory(String customerId) async {
    // selectedConsumptionDateRange = null; // clear date filter
    fromDate = DateTime.now().subtract(const Duration(days: 180));
    toDate = DateTime.now();
    consumptionCurrentPageIndex = 0;
    _lastConsumptionDoc = null;
    _firstConsumptionDoc = null;
    selectedProductName = ValueNotifier(null);
    _consumptionPageDocs = [];

    await fetchInitialConsumptionHistory(customerId);
  }

  /// Fetch all consumption history
  Future<void> fetchAllConsumptionHistory(String customerId) async {
    consumptionList.clear();
    isLoadingConsumption = true;
    notifyListeners();

    try {
      final querySnapshot = await db
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .orderBy("ADDED_BY_DATE", descending: true)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        for (var element in querySnapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          DateTime addedDate = DateTime.now();
          if (map['ADDED_BY_DATE'] is Timestamp) {
            addedDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
          } else if (map['ADDED_BY_DATE'] is String) {
            addedDate = DateTime.tryParse(map['ADDED_BY_DATE']) ?? DateTime.now();
          }

          String paymentType = '';
          if (map['PAYMENT_TYPE'] != null) {
            paymentType = (map['PAYMENT_TYPE'] as List).join(", ");
          }

          // Handle TIME
          String formattedTime = "-";
          if (map["ADDED_BY_DATE"] != null &&
              map['ADDED_BY_DATE'] is Timestamp) {
            try {
              // DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
              DateTime parsedTime =
                  (map['ADDED_BY_DATE'] as Timestamp).toDate();
              formattedTime = DateFormat('hh:mm a').format(parsedTime);
            } catch (e) {
              formattedTime = '-';
            }
          }

          // Handle DATE
          String formattedDate = "-";
          if (map["ADDED_BY_DATE"] != null) {
            if (map["ADDED_BY_DATE"] is Timestamp) {
              formattedDate = DateFormat('dd-MM-yyyy')
                  .format((map["ADDED_BY_DATE"] as Timestamp).toDate());
            } else if (map["ADDED_BY_DATE"] is String) {
              try {
                DateTime parsedDate = DateTime.parse(map["ADDED_BY_DATE"]);
                formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
              } catch (e) {
                formattedDate = '-';
              }
            }
          }

          List<SelectedProduct> selectedProductsForCC = [];
          if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
            Map<String, dynamic> productsMap =
                Map<String, dynamic>.from(map["PRODUCTS"]);
            productsMap.forEach((productId, productData) {
              selectedProductsForCC.add(
                SelectedProduct.fromMap(
                    productId, Map<String, dynamic>.from(productData)),
              );
            });
          }

          // Extract COUPON_DATA
          List<CouponData> couponDataList = [];
          if (map["COUPON_DATA"] != null && map["COUPON_DATA"] is Map) {
            Map<String, dynamic> couponMap =
                Map<String, dynamic>.from(map["COUPON_DATA"]);
            couponMap.forEach((couponId, couponDataMap) {
              couponDataList.add(
                CouponData.fromMap(
                    couponId, Map<String, dynamic>.from(couponDataMap)),
              );
            });
          }

          // Extract FOC_BOTTLES
          int focBottles = 0;
          if (map["FOC_BOTTLES"] != null) {
            focBottles = (map["FOC_BOTTLES"] is int)
                ? map["FOC_BOTTLES"] as int
                : (int.tryParse(map["FOC_BOTTLES"].toString()) ?? 0);
          }

          consumptionList.add(ConsumptionModel(
            dsrCount: (map["DSR_BOTTLES"]?.toString()) ?? "",
            paymentType: paymentType,
            addedDate: addedDate,
            date: formattedDate,
            time: formattedTime,
            totalAmount: (map["GRAND_TOTAL"]?.toString()) ?? "",
            saledCount: (map["FILLED_FIVE_GALLON_BOTTLE"]) ?? 0,
            productModel: selectedProductsForCC,
            filledFiveGallonCount:
                (map['FILLED_FIVE_GALLON_BOTTLE']?.toString()) ?? '0',
            customerPrice: (map['CUSTOMER_PRICE']?.toString()) ?? '0',
            couponData: couponDataList,
            focBottles: focBottles, // Extract FOC_BOTTLES
            billId: (map["BILL_ID"]?.toString()) ?? "",
            agreementType: (map["AGREEMENT_TYPE"]?.toString()) ?? "",
            bottleDeposit: (map["DEPOSIT_TOTAL"]) ?? 0,
          ));
        }
      }

      print("Total history length : ${consumptionList.length}");
      notifyListeners();
    } catch (e) {
      print("Error fetching all history: $e");
    }
    isLoadingConsumption = false;
    notifyListeners();
  }

  /// Fetch last 3 consumption history
  Future<void> fetchLast3ConsumptionHistory(String customerId) async {
    consumption3List.clear();

    try {
      final querySnapshot = await db
          .collection("BILLS")
          .where("CUSTOMER_ID", isEqualTo: customerId)
          .where("STATUS", isEqualTo: "COMPLETED")
          .orderBy("ADDED_BY_DATE", descending: true)
          .limit(3)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        for (var element in querySnapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          if (map["AGREEMENT_TYPE"]?.toString() == 'RETURN') continue;

          DateTime addedDate = DateTime.now();
          if (map['ADDED_BY_DATE'] is Timestamp) {
            addedDate = (map['ADDED_BY_DATE'] as Timestamp).toDate();
          } else if (map['ADDED_BY_DATE'] is String) {
            addedDate = DateTime.tryParse(map['ADDED_BY_DATE']) ?? DateTime.now();
          }

          String paymentType = '';
          if (map['PAYMENT_TYPE'] != null) {
            paymentType = (map['PAYMENT_TYPE'] as List).join(", ");
          }

          // Handle TIME
          String formattedTime = "-";
          if (map["ADDED_BY_DATE"] != null &&
              map['ADDED_BY_DATE'] is Timestamp) {
            try {
              // DateTime parsedTime = DateTime.parse("2000-01-01 ${map["TIME"]}");
              DateTime parsedTime =
                  (map['ADDED_BY_DATE'] as Timestamp).toDate();
              formattedTime = DateFormat('hh:mm a').format(parsedTime);
            } catch (e) {
              formattedTime = '-';
            }
          }

          // Handle DATE
          String formattedDate = "-";
          if (map["ADDED_BY_DATE"] != null) {
            if (map["ADDED_BY_DATE"] is Timestamp) {
              formattedDate = DateFormat('dd-MM-yyyy')
                  .format((map["ADDED_BY_DATE"] as Timestamp).toDate());
            } else if (map["ADDED_BY_DATE"] is String) {
              try {
                DateTime parsedDate = DateTime.parse(map["ADDED_BY_DATE"]);
                formattedDate = DateFormat('dd-MM-yyyy').format(parsedDate);
              } catch (e) {
                formattedDate = '-';
              }
            }
          }

          List<SelectedProduct> selectedProductsForCC = [];
          if (map["PRODUCTS"] != null && map["PRODUCTS"] is Map) {
            Map<String, dynamic> productsMap =
                Map<String, dynamic>.from(map["PRODUCTS"]);
            productsMap.forEach((productId, productData) {
              selectedProductsForCC.add(
                SelectedProduct.fromMap(
                    productId, Map<String, dynamic>.from(productData)),
              );
            });
          }

          // Extract COUPON_DATA
          List<CouponData> couponDataList = [];
          if (map["COUPON_DATA"] != null && map["COUPON_DATA"] is Map) {
            Map<String, dynamic> couponMap =
                Map<String, dynamic>.from(map["COUPON_DATA"]);
            couponMap.forEach((couponId, couponDataMap) {
              couponDataList.add(
                CouponData.fromMap(
                    couponId, Map<String, dynamic>.from(couponDataMap)),
              );
            });
          }

          // Extract FOC_BOTTLES
          int focBottles = 0;
          if (map["FOC_BOTTLES"] != null) {
            focBottles = (map["FOC_BOTTLES"] is int)
                ? map["FOC_BOTTLES"] as int
                : (int.tryParse(map["FOC_BOTTLES"].toString()) ?? 0);
          }

          consumption3List.add(ConsumptionModel(
            dsrCount: (map["DSR_BOTTLES"]?.toString()) ?? "",
            paymentType: paymentType,
            addedDate: addedDate,
            date: formattedDate,
            time: formattedTime,
            totalAmount: (map["GRAND_TOTAL"]?.toString()) ?? "",
            saledCount: (map["FILLED_FIVE_GALLON_BOTTLE"]) ?? 0,
            productModel: selectedProductsForCC,
            filledFiveGallonCount:
                (map['FILLED_FIVE_GALLON_BOTTLE']?.toString()) ?? '0',
            customerPrice: (map['CUSTOMER_PRICE']?.toString()) ?? '0',
            couponData: couponDataList,
            focBottles: focBottles, // Extract FOC_BOTTLES
            billId: (map["BILL_ID"]?.toString()) ?? "",
            agreementType: (map["AGREEMENT_TYPE"]?.toString()) ?? "",
            bottleDeposit: (map["DEPOSIT_TOTAL"]) ?? 0,
          ));
        }
      }

      print("Last 3 history length : ${consumption3List.length}");
      notifyListeners();
    } catch (e) {
      print("Error fetching last 3 history: $e");
    }
  }

  List<String> fetchedMobileNumbers = [];
  List<String> fetchedWhatsAppNumbers = [];
  bool isSameAsMobileNumber = false;

  // Future<void> fetchDataForEdit(BuildContext context, String documentId) async {
  //   print("fjhbkjdnkjdnkj");
  //   fetchedMobileNumbers.clear();
  //   fetchedWhatsAppNumbers.clear();
  //   try {
  //     DocumentSnapshot doc = await db
  //         .collection("CUSTOMER_CARE_PENDING_TASKS")
  //         .doc(documentId)
  //         .get();
  //     if (doc.exists) {
  //       Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //
  //       // Fetch mobile numbers
  //       // if (data["CUSTOMER_PHONE_NUMBERS"] != null) {
  //       //   fetchedMobileNumbers = List<String>.from(data["CUSTOMER_PHONE_NUMBERS"]);
  //       // } else if (data["CUSTOMER_PHONE"] != null) {
  //       //   fetchedMobileNumbers = [data["CUSTOMER_PHONE"]];
  //       // }
  //       // if (data["CUSTOMER_WHATSAPP_NUMBERS"] != null) {
  //       //   fetchedWhatsAppNumbers = List<String>.from(data["CUSTOMER_WHATSAPP_NUMBERS"]);
  //       // } else if (data["CUSTOMER_WHATSAP"] != null) {
  //       //   fetchedWhatsAppNumbers = [data["CUSTOMER_WHATSAP"]];
  //       // }
  //       // selectedWhatsAppIndexes.clear();
  //       // for (int i = 0; i < fetchedMobileNumbers.length; i++) {
  //       //   if (fetchedWhatsAppNumbers.contains(fetchedMobileNumbers[i])) {
  //       //     selectedWhatsAppIndexes.add(i);
  //       //   }
  //       // }
  //
  //
  //       // bool areAllWhatsAppNumbersInMobileNumbers(
  //       //     List<String> mobileNumbers, List<String> whatsappNumbers) {
  //       //   List<String> normalize(List<String> list) =>
  //       //       list.map((e) => e.trim()).toList(); // Add +91 stripping if needed
  //       //   final normalizedMobile = normalize(mobileNumbers);
  //       //   final normalizedWhatsApp = normalize(whatsappNumbers);
  //       //
  //       //   return normalizedWhatsApp.every(
  //       //           (whatsAppNum) => normalizedMobile.contains(whatsAppNum));
  //       // }
  //       //
  //       // isSameAsMobileNumber = areAllWhatsAppNumbersInMobileNumbers(
  //       //   fetchedMobileNumbers,
  //       //   fetchedWhatsAppNumbers,
  //       // );
  //
  //       print("87583y4thi34");
  //
  //
  //       // Set controller values from fetched data
  //       weeklyConsumptionController.text = data["WEEKLY_CONSUMPTION"] ?? "";
  //       bottlePriceController.text = data["CUSTOMER_PRICE"] ?? "";
  //       customerNameController.text = data["CUSTOMER_NAME"] ?? "";
  //       remarkController.text = data["REMARKS"] ?? "";
  //       customerBuildingLocation.text = data["BUILDING_LOCATION"] ?? "";
  //       streetNameController.text = data["STREET_NAME"] ?? "";
  //       mainRoadController.text = data["MAIN_ROAD"] ?? "";
  //       landMarkController.text = data["LAND_MARK"] ?? "";
  //       buildingNumberController.text = data["BUILDING_NUMBER"] ?? "";
  //       floorController.text = data["FLOOR"] ?? "";
  //       roomController.text = data["ROOM_NUMBER"] ?? "";
  //       mobileNumberController.text = data["CUSTOMER_PHONE"] ?? "";
  //       whatsAppNumberController.text = data["CUSTOMER_WHATSAP"] ?? "";
  //       emailController.text = data["EMAIL_ID"] ?? "";
  //       final route = data["ROUTE_NUMBER"];
  //       if (route != null && route is String) {
  //         setRouteSelection(route);
  //       }
  //       final location = data["LOCATION"];
  //       if (location != null && location is String) {
  //         setLocationSelection(location);
  //       }
  //       final buildingName = data["BUILDING_NAME"];
  //       if (buildingName != null && buildingName is String) {
  //         setBuildingNameSelection(buildingName);
  //         final buildingId = buildingIdMap[buildingName] ?? "";
  //         setBuildingId(buildingId);
  //       }
  //       final bottleMap = data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>?;
  //       if (bottleMap != null) {
  //         _bottleCountNewForm = bottleMap["DEPOSIT"] ?? 0;
  //
  //         bottlePriceController.text =
  //         (bottleMap["DEPOSIT_PRICE"] != null && _bottleCountNewForm != 0)
  //             ? (double.parse(bottleMap["DEPOSIT_PRICE"].toString()) / _bottleCountNewForm).toStringAsFixed(2)
  //             : "";
  //
  //         fiveGallonFacilityController.text =
  //             (bottleMap["FACILITY"] ?? "").toString();
  //
  //         fiveGallonDepositController.text =
  //             ((bottleMap["TOTAL_COUNT"] ?? 0) -
  //                 (_bottleCountNewForm.toDouble()) -
  //                 (double.tryParse(fiveGallonFacilityController.text) ?? 0))
  //                 .toString();
  //       }
  //       final facilityProducts = data["PRODUCTS"] as Map<String, dynamic>?;
  //       if (facilityProducts != null && facilityProducts.containsKey("Mini Water Dispenser")) {
  //         final miniDispenser = facilityProducts["Mini Water Dispenser"] as Map<String, dynamic>;
  //         final quantity = miniDispenser["QUANTITY"] ?? 0;
  //         miniDispenserFacilityController.text = quantity.toString();
  //       }
  //       final dnd = data["DND_STATUS"];
  //       if (dnd != null && (dnd == "yes" || dnd == "no")) {
  //         toggleDND(dnd);
  //       }
  //       // Populate selectedProductsForCC from ORDERED_PRODUCTS
  //       final orderedProducts = data["ORDERED_PRODUCTS"] as Map<String, dynamic>?;
  //       if (orderedProducts != null) {
  //         selectedProductsForCC = orderedProducts.entries.map((entry) {
  //           return SelectedProduct.fromMap(entry.key, entry.value);
  //         }).toList();
  //       }
  //       print(selectedProductsForCC.map((e) => e.productName,));
  //       notifyListeners();
  //       print("âœ… Data fetched successfully for edit");
  //       print("Mobile Numbers: $fetchedMobileNumbers");
  //       print("WhatsApp Numbers: $fetchedWhatsAppNumbers");
  //       print("Selected WhatsApp Indexes: $selectedWhatsAppIndexes");
  //       print("Same as Mobile: $isSameAsMobileNumber");
  //     } else {
  //       print("âš ï¸ Document does not exist");
  //     }
  //   } catch (e) {
  //     print("âŒ Error fetching data: $e");
  //   }
  // }
  // Future<void> fetchDataForEdit(BuildContext context, String documentId) async {
  //   print("Fetching data for edit: $documentId");
  //   final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
  //   provider.fetchedMobileNumbers.clear();
  //   provider.fetchedWhatsAppNumbers.clear();
  //   provider.selectedProductsForCC.clear(); // Clear existing products
  //   try {
  //     DocumentSnapshot doc = await FirebaseFirestore.instance
  //         .collection("CUSTOMER_CARE_PENDING_TASKS")
  //         .doc(documentId)
  //         .get();
  //     if (doc.exists) {
  //       Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //
  //       if (data["CUSTOMER_PHONE_NUMBERS"] != null) {
  //         provider.fetchedMobileNumbers = List<String>.from(data["CUSTOMER_PHONE_NUMBERS"]);
  //       } else if (data["CUSTOMER_PHONE"] != null) {
  //         provider.fetchedMobileNumbers = [data["CUSTOMER_PHONE"]];
  //       }
  //       if (data["CUSTOMER_WHATSAPP_NUMBERS"] != null) {
  //         provider.fetchedWhatsAppNumbers = List<String>.from(data["CUSTOMER_WHATSAPP_NUMBERS"]);
  //       } else if (data["CUSTOMER_WHATSAP"] != null) {
  //         provider.fetchedWhatsAppNumbers = [data["CUSTOMER_WHATSAP"]];
  //       }
  //       provider.selectedWhatsAppIndexes.clear();
  //       for (int i = 0; i < provider.fetchedMobileNumbers.length; i++) {
  //         if (provider.fetchedWhatsAppNumbers.contains(provider.fetchedMobileNumbers[i])) {
  //           provider.selectedWhatsAppIndexes.add(i);
  //         }
  //       }
  //
  //       provider.isSameAsMobileNumber = provider.areAllWhatsAppNumbersInMobileNumbers(
  //         provider.fetchedMobileNumbers,
  //         provider.fetchedWhatsAppNumbers,
  //       );
  //
  //       // Populate form fields (existing logic)
  //       provider.weeklyConsumptionController.text = data["WEEKLY_CONSUMPTION"] ?? "";
  //       provider.bottlePriceController.text = data["CUSTOMER_PRICE"] ?? "";
  //       provider.customerNameController.text = data["CUSTOMER_NAME"] ?? "";
  //       provider.remarkController.text = data["REMARKS"] ?? "";
  //       provider.customerBuildingLocation.text = data["BUILDING_LOCATION"] ?? "";
  //       provider.streetNameController.text = data["STREET_NAME"] ?? "";
  //       provider.mainRoadController.text = data["MAIN_ROAD"] ?? "";
  //       provider.landMarkController.text = data["LAND_MARK"] ?? "";
  //       provider.buildingNumberController.text = data["BUILDING_NUMBER"] ?? "";
  //       provider.floorController.text = data["FLOOR"] ?? "";
  //       provider.roomController.text = data["ROOM_NUMBER"] ?? "";
  //       provider.mobileNumberController.text = data["CUSTOMER_PHONE"] ?? "";
  //       provider.whatsAppNumberController.text = data["CUSTOMER_WHATSAP"] ?? "";
  //       provider.emailController.text = data["EMAIL_ID"] ?? "";
  //       if (data["ROUTE_NUMBER"] != null && data["ROUTE_NUMBER"] is String) {
  //         provider.setRouteSelection(data["ROUTE_NUMBER"]);
  //       }
  //       if (data["LOCATION"] != null && data["LOCATION"] is String) {
  //         provider.setLocationSelection(data["LOCATION"]);
  //       }
  //       if (data["BUILDING_NAME"] != null && data["BUILDING_NAME"] is String) {
  //         provider.setBuildingNameSelection(data["BUILDING_NAME"]);
  //         final buildingId = provider.buildingIdMap[data["BUILDING_NAME"]] ?? "";
  //         provider.setBuildingId(buildingId);
  //       }
  //       final bottleMap = data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>?;
  //       if (bottleMap != null) {
  //         provider._bottleCountNewForm = bottleMap["DEPOSIT"] ?? 0;
  //         provider.bottlePriceController.text = (bottleMap["DEPOSIT_PRICE"] != null && provider._bottleCountNewForm != 0)
  //             ? (double.parse(bottleMap["DEPOSIT_PRICE"].toString()) / provider._bottleCountNewForm).toStringAsFixed(2)
  //             : "";
  //         provider.fiveGallonFacilityController.text = (bottleMap["FACILITY"] ?? "").toString();
  //         provider.fiveGallonDepositController.text = ((bottleMap["TOTAL_COUNT"] ?? 0) -
  //             (provider._bottleCountNewForm.toDouble()) -
  //             (double.tryParse(provider.fiveGallonFacilityController.text) ?? 0))
  //             .toString();
  //       }
  //       final facilityProducts = data["PRODUCTS"] as Map<String, dynamic>?;
  //       if (facilityProducts != null && facilityProducts.containsKey("Mini Water Dispenser")) {
  //         final miniDispenser = facilityProducts["Mini Water Dispenser"] as Map<String, dynamic>;
  //         final quantity = miniDispenser["QUANTITY"] ?? 0;
  //         provider.miniDispenserFacilityController.text = quantity.toString();
  //       }
  //       final dnd = data["DND_STATUS"];
  //       if (dnd != null && (dnd == "yes" || dnd == "no")) {
  //         provider.toggleDND(dnd);
  //       }
  //
  //       // Populate selectedProductsForCC from ORDERED_PRODUCTS
  //       final orderedProducts = data["ORDERED_PRODUCTS"] as Map<String, dynamic>?;
  //       if (orderedProducts != null) {
  //         provider.selectedProductsForCC = orderedProducts.entries.map((entry) {
  //           return SelectedProduct.fromMap(entry.key, entry.value);
  //         }).toList();
  //       }
  //
  //       provider.notifyListeners();
  //       print("âœ… Data fetched successfully for edit");
  //       print("Mobile Numbers: ${provider.fetchedMobileNumbers}");
  //       print("WhatsApp Numbers: ${provider.fetchedWhatsAppNumbers}");
  //       print("Selected WhatsApp Indexes: ${provider.selectedWhatsAppIndexes}");
  //       print("Same as Mobile: ${provider.isSameAsMobileNumber}");
  //       print("Selected Products: ${provider.selectedProductsForCC.map((p) => p.productName).toList()}");
  //     } else {
  //       print("âš ï¸ Document does not exist");
  //     }
  //   } catch (e) {
  //     print("âŒ Error fetching data: $e");
  //   }
  // }
  /// commented on 30/10/2025 -don't remove

//   Future<void> fetchDataForEdit(BuildContext context, String documentId) async {
//     print(
//         "Fetching data for edit111111111111111111111111111111111: $documentId");
//     final provider =
//     Provider.of<CustomerCareWebMainProvider>(context, listen: false);
//     final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
//     final salesProvider =
//     Provider.of<SalesExecutiveProvider>(context, listen: false);
//     provider.fetchedMobileNumbers.clear();
//     provider.fetchedWhatsAppNumbers.clear();
//     provider.selectedProductsForCC.clear();
//     salesProvider.existingAccessoriesList.clear();
//
//     try {
//       DocumentSnapshot doc = await FirebaseFirestore.instance
//           .collection("CUSTOMER_CARE_PENDING_TASKS")
//           .doc(documentId)
//           .get();
//       if (doc.exists) {
//         Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//
//         // Populate mobile and WhatsApp numbers
//         if (data["CUSTOMER_PHONE_NUMBERS"] != null) {
//           provider.fetchedMobileNumbers =
//           List<String>.from(data["CUSTOMER_PHONE_NUMBERS"]);
//         } else if (data["CUSTOMER_PHONE"] != null) {
//           provider.fetchedMobileNumbers = [data["CUSTOMER_PHONE"]];
//         }
//         if (data["CUSTOMER_WHATSAPP_NUMBERS"] != null) {
//           provider.fetchedWhatsAppNumbers =
//           List<String>.from(data["CUSTOMER_WHATSAPP_NUMBERS"]);
//         } else if (data["CUSTOMER_WHATSAP"] != null) {
//           provider.fetchedWhatsAppNumbers = [data["CUSTOMER_WHATSAP"]];
//         }
//         provider.selectedWhatsAppIndexes.clear();
//
//         for (int i = 0; i < provider.fetchedMobileNumbers.length; i++) {
//           if (provider.fetchedWhatsAppNumbers
//               .contains(provider.fetchedMobileNumbers[i])) {
//             provider.selectedWhatsAppIndexes.add(i);
//           }
//         }
//
//         provider.isSameAsMobileNumber =
//             provider.areAllWhatsAppNumbersInMobileNumbers(
//               provider.fetchedMobileNumbers,
//               provider.fetchedWhatsAppNumbers,
//             );
//
//
//         // Populate form fields
//         provider.weeklyConsumptionController.text =
//             data["WEEKLY_CONSUMPTION"] ?? "";
//
//
//
//         provider.bottlePriceController.text =
//             (data["CUSTOMER_PRICE"] ?? "").toString();
//         provider.customerNameController.text = data["CUSTOMER_NAME"] ?? "";
//         provider.remarkController.text = data["REMARKS"] ?? "";
//         provider.customerBuildingLocation.text =
//             data["BUILDING_LOCATION"] ?? "";
//         provider.streetNameController.text = data["STREET_NAME"] ?? "";
//         provider.mainRoadController.text = data["MAIN_ROAD"] ?? "";
//         provider.landMarkController.text = data["LAND_MARK"] ?? "";
//         provider.buildingNumberController.text = data["BUILDING_NUMBER"] ?? "";
//         provider.floorController.text = data["FLOOR"] ?? "";
//         provider.roomController.text = data["ROOM_NUMBER"] ?? "";
//         // provider.mobileNumberController.text = data["CUSTOMER_PHONE"] ?? "";
//         provider.mobileNumberController.text =
//         fetchedMobileNumbers.isNotEmpty ? fetchedMobileNumbers[0] : "";
//         mobPro.mobileController.text =
//         fetchedMobileNumbers.isNotEmpty ? fetchedMobileNumbers[0] : "";
//         provider.whatsAppNumberController.text =
//         fetchedWhatsAppNumbers.isNotEmpty ? fetchedWhatsAppNumbers[0] : "";
//         // provider.whatsAppNumberController.text = data["CUSTOMER_WHATSAP"] ?? "";
//         provider.emailController.text = data["EMAIL_ID"] ?? "";
//         provider.customerfocController.text =
//             data["NUMBER_OF_BOTTLES"]?.toString() ?? "";
//         provider.noOfDispenserController.text =
//             (data["REQUIRED_BOTTLES"] ?? "").toString();
//         provider.currentSupplierController.text =
//             data["CURRENT_SUPPLIER"] ?? "";
//         provider.currentWeeklyConsumptionAmountController.text =
//             (data["CURRENT_WEEKLY_CONSUMPTION"] ?? "").toString();
//         provider.weeklyConsumptionController.text =
//             (data["WEEKLY_CONSUMPTION"] ?? "").toString();
//         provider.bottlePriceController.text =
//             (data["BOTTLE_PRIZE"] ?? "0").toString();
//         toggleDND(data["DND_STATUS"] ?? "yes");
//         toggleUrgency(data['URGENT_ORDER'] ?? false);
//         selectJobRole(data['ASSIGNED_TO'] ?? "Customer Care");
//         // provider.isUrgent = data['URGENT_ORDER'] ?? false;
//         // isDoNotDisturb = data["DND_STATUS"].toString() ?? "yes";
//         print("dsdfsdfookok ${bottlePriceController.text}");
//         provider.updateCustomerType(data["CUSTOMER_CATEGORY"] ?? "Normal");
//
//         if (data["ROUTE_NUMBER"] != null && data["ROUTE_NUMBER"] is String) {
//           provider.setRouteSelection(data["ROUTE_NUMBER"]);
//         }
//         if (data["LOCATION"] != null && data["LOCATION"] is String) {
//           provider.setLocationSelection(data["LOCATION"]);
//         }
//         if (data["BUILDING_NAME"] != null && data["BUILDING_NAME"] is String) {
//           provider.setBuildingNameSelection(data["BUILDING_NAME"]);
//           final buildingId =
//               provider.buildingIdMap[data["BUILDING_NAME"]] ?? "";
//           provider.setBuildingId(buildingId);
//         }
//         if (data["REGION"] != null && data["REGION"] is String) {
//           provider.regionName = data["REGION"];
//         }
//         print(
//             "44444444444444444444444444444444444444444444444444444444444444444444444444444444");
//         fetchFiveGallonBottlePrice(provider.regionName);
//         // Populate Five Gallon Bottle data
//         final bottleMap = data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>?;
//         if (bottleMap != null) {
//           provider._bottleCountNewForm = bottleMap["DEPOSIT"] ?? 0;
//           provider.fiveGallonFacilityController.text =
//               (bottleMap["FACILITY"] ?? 0).toString();
//           provider.bottlePriceController.text =
//           (bottleMap["DEPOSIT_PRICE"] != null &&
//               provider._bottleCountNewForm != 0)
//               ? (double.parse(bottleMap["DEPOSIT_PRICE"].toString()) /
//               provider._bottleCountNewForm)
//               .toStringAsFixed(2)
//               : "";
//           provider.fiveGallonDepositController.text =
//               ((bottleMap["TOTAL_COUNT"] ?? 0) -
//                   (provider._bottleCountNewForm.toDouble()) -
//                   (double.tryParse(
//                       provider.fiveGallonFacilityController.text) ??
//                       0))
//                   .toString();
//         }
//
//         // Populate selected products (ORDERED_PRODUCTS)
//         final orderedProducts =
//         data["ORDERED_PRODUCTS"] as Map<String, dynamic>?;
//         if (orderedProducts != null) {
//           provider.selectedProductsForCC = orderedProducts.entries.map((entry) {
//             print(
//                 "Processing SelectedProduct for productId: ${entry
//                     .key}, data: ${entry.value}");
//             return SelectedProduct.fromMap(entry.key, entry.value);
//           }).toList();
//         }
//
//         // Populate accessory products (PRODUCTS)
//         final productsMap = data["PRODUCTS"] as Map<String, dynamic>?;
//         // convertProductsMapToListAndSetQuantity(productsMap,salesProvider.existingAccessoriesList);
//
// // Merge existing data
//         if (data["ORDERED_PRODUCTS"] != null && data["ORDERED_PRODUCTS"] is Map<String, dynamic>) {
//           orderedProducts.addAll(Map<String, dynamic>.from(data["ORDERED_PRODUCTS"]));
//         }
//
// // Add/replace with selected products
//         for (var product in provider.selectedProductsForCC) {
//           if (product.productID == null) continue;
//
//           orderedProducts[product.productID!] = {
//             'NAME': product.productName ?? '',
//             'PRICE': product.productPrice ?? 0.0,
//             'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
//             'CATEGORY': product.productCategory ?? '',
//             'PLAN': product.productPlan ?? '',
//             'QUANTITY': product.quantity ?? 0,
//           };
//         }
//
//         data["ORDERED_PRODUCTS"] = orderedProducts;
//
//         if (data["PRODUCTS"] != null && data["PRODUCTS"] is Map<String, dynamic>) {
//           productsMap.addAll(Map<String, dynamic>.from(data["PRODUCTS"]));
//         }
//
//         for (var product in provider.selectedProductsForCC) {
//           if (product.productName == null) continue;
//
//           productsMap[product.productName!] = {
//             'PRODUCT_ID': product.productID ?? '',
//             'NAME': product.productName ?? '',
//             'PRICE': product.productPrice ?? 0.0,
//             'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
//             'CATEGORY': product.productCategory ?? '',
//             'PLAN': product.productPlan ?? '',
//             'QUANTITY': product.quantity ?? 1,
//           };
//         }
//
//         data["PRODUCTS"] = productsMap;
//
//         // print(" wwwwwwwwwwwwwwwww productsMap: $productsMap");
//         // if (productsMap != null && accessoriesListNew.isNotEmpty) {
//         //   // Initialize existingAccessoriesList based on accessoriesListNew
//         //   salesProvider.existingAccessoriesList =
//         //       accessoriesListNew.map((product) {
//         //         final priceData = product.productPrices[provider.regionName] ??
//         //             ProductPrice(price: 0.0, offerPrice: 0.0, offPrice: 0.0);
//         //         final price = priceData.offerPrice > 0
//         //             ? priceData.offerPrice
//         //             : priceData.price;
//         //
//         //         return ExistingProductModel(
//         //           product.productId,
//         //           product.productImage,
//         //           product.productName.trim(),
//         //           price,
//         //           0,
//         //           false,
//         //           '',
//         //           product.productCategoryName,
//         //           priceData.offerPrice,
//         //           priceData.offPrice,
//         //           provider.regionName,
//         //           TextEditingController(),
//         //           TextEditingController(),
//         //         );
//         //       }).toList();
//         //
//         //   print(
//         //       "Initial existingAccessoriesList: ${salesProvider
//         //           .existingAccessoriesList.map((p) => '${p
//         //           .productName}: Sale=${p.productSaleQuantity
//         //           .text}, Facility=${p.productFacilityQuantity
//         //           .text}, SalesCount=${p.salesCount}, Plans=${p
//         //           .plans}, IsSelected=${p.isSelected}').toList()}");
//         //
//         //   // Normalize productsMap keys for matching
//         //   final normalizedProductsMap = <String, Map<String, dynamic>>{};
//         //   productsMap.forEach((key, value) {
//         //     print("555555555555 : key= $key");
//         //     final normalizedKey = key.trim();
//         //     normalizedProductsMap[normalizedKey] = value;
//         //     final nameKey = (value['NAME']?.toString() ?? key).trim();
//         //     normalizedProductsMap[nameKey] =
//         //         value; // Allow overwrite to prioritize NAME field
//         //   });
//         //   print("Normalized productsMap keys: ${normalizedProductsMap.keys}");
//         //   print(
//         //       "Normalized productsMap values: ${normalizedProductsMap.values}");
//         //
//         //   // Populate sale and facility quantities for accessories
//         //   for (var product in salesProvider.existingAccessoriesList) {
//         //     int saleQty = 0;
//         //     int facilityQty = 0;
//         //     List<String> plansList = [];
//         //
//         //     // Try multiple key formats
//         //     final trimmedProductName = product.productName.trim();
//         //     final normalizedProductName = trimmedProductName
//         //         .replaceAll(RegExp(r'[\s&]'), '')
//         //         .toLowerCase();
//         //     final keysToCheck = [
//         //       trimmedProductName, // e.g., "Used Hot & Cool Dispenser"
//         //       ' ${trimmedProductName}', // e.g., " Used Hot & Cool Dispenser"
//         //       '${trimmedProductName}_Sale',
//         //       '${trimmedProductName}_Facility',
//         //       ' ${trimmedProductName}_Sale',
//         //       ' ${trimmedProductName}_Facility',
//         //       normalizedProductName, // e.g., "usedhotcooldispenser"
//         //       '${normalizedProductName}_sale',
//         //       '${normalizedProductName}_facility',
//         //       '${normalizedProductName}_Sale',
//         //       '${normalizedProductName}_Facility',
//         //       ' ${normalizedProductName}_Sale',
//         //       ' ${normalizedProductName}_Facility',
//         //     ];
//         //
//         //     print("Checking keys for ${product.productName}: $keysToCheck");
//         //
//         //     // Check suffixed keys first to prioritize explicit Sale/Facility
//         //     bool quantityAssigned = false;
//         //     for (var key in keysToCheck) {
//         //       if (normalizedProductsMap.containsKey(key) &&
//         //           normalizedProductsMap[key]!['CATEGORY'] == 'Accessories') {
//         //         final qty = int.tryParse(
//         //             normalizedProductsMap[key]!['QUANTITY']?.toString() ??
//         //                 '0') ??
//         //             0;
//         //         final plan =
//         //         (normalizedProductsMap[key]!['PLAN']?.toString() ?? '')
//         //             .toLowerCase();
//         //         print(
//         //             "Found key: $key, Quantity: $qty, Plan: $plan, quantityAssigned: $quantityAssigned");
//         //
//         //         // if ((key.endsWith('_Sale') || key.endsWith('_sale') || plan == 'sale') && !quantityAssigned) {
//         //         if ((key.endsWith('_Sale') ||
//         //             key.endsWith('_sale') ||
//         //             plan == 'sale')) {
//         //           saleQty = qty;
//         //           product.productSaleQuantity.text = qty.toString();
//         //           if (qty > 0 && !plansList.contains('Sale')) {
//         //             plansList.add('Sale');
//         //           }
//         //           quantityAssigned = true; // Prevent further assignments
//         //         }
//         //         print("arrivedddddddddddddddddd $quantityAssigned");
//         //         // if ((key.endsWith('_Facility') || key.endsWith('_facility') || plan == 'facility') && !quantityAssigned) {
//         //         if ((key.endsWith('_Facility') ||
//         //             key.endsWith('_facility') ||
//         //             plan == 'facility')) {
//         //           print("dfgsdfg5464 $qty");
//         //           facilityQty = qty;
//         //           product.productFacilityQuantity.text = qty.toString();
//         //           if (qty > 0 && !plansList.contains('Facility')) {
//         //             plansList.add('Facility');
//         //           }
//         //           quantityAssigned = true; // Prevent further assignments
//         //         }
//         //       }
//         //     }
//         //
//         //     // Check unsuffixed keys only if no suffixed keys were found
//         //     if (!quantityAssigned) {
//         //       for (var key in [
//         //         trimmedProductName,
//         //         ' ${trimmedProductName}',
//         //         normalizedProductName
//         //       ]) {
//         //         if (normalizedProductsMap.containsKey(key) &&
//         //             normalizedProductsMap[key]!['CATEGORY'] == 'Accessories') {
//         //           final qty = int.tryParse(
//         //               normalizedProductsMap[key]!['QUANTITY']?.toString() ??
//         //                   '0') ??
//         //               0;
//         //           final plan =
//         //           (normalizedProductsMap[key]!['PLAN']?.toString() ?? '')
//         //               .toLowerCase();
//         //           print(
//         //               "Found key (unsuffixed): $key, Quantity: $qty, Plan: $plan");
//         //
//         //           // Default unsuffixed keys to Sale
//         //           saleQty = qty;
//         //           product.productSaleQuantity.text = qty.toString();
//         //           if (qty > 0 && !plansList.contains('Sale')) {
//         //             plansList.add('Sale');
//         //           }
//         //           break; // Exit after first match to avoid duplicates
//         //         }
//         //       }
//         //     }
//         //
//         //     // Update salesCount, isSelected, and plans
//         //     product.salesCount = saleQty + facilityQty;
//         //     product.isSelected = saleQty > 0 || facilityQty > 0;
//         //     product.plans = plansList.isEmpty ? '' : plansList.join(',');
//         //     print(
//         //         "Updated ${product.productName}: Sale=${product
//         //             .productSaleQuantity.text}, Facility=${product
//         //             .productFacilityQuantity.text}, SalesCount=${product
//         //             .salesCount}, Plans=${product.plans}, IsSelected=${product
//         //             .isSelected}");
//         //   }
//         //
//         //   print(
//         //       "Post-update existingAccessoriesList: ${salesProvider
//         //           .existingAccessoriesList.map((p) => '${p
//         //           .productName}: Sale=${p.productSaleQuantity
//         //           .text}, Facility=${p.productFacilityQuantity
//         //           .text}, SalesCount=${p.salesCount}, Plans=${p
//         //           .plans}, IsSelected=${p.isSelected}').toList()}");
//         // } else {
//         //   print("âš ï¸ No PRODUCTS data found or accessoriesListNew is empty");
//         //   salesProvider.existingAccessoriesList = [];
//         // }
//
//         salesProvider.notifyListeners();
//         print("âœ… Data fetched successfully for edit");
//         print("Mobile Numbers: ${provider.fetchedMobileNumbers}");
//         print("WhatsApp Numbers: ${provider.fetchedWhatsAppNumbers}");
//         print("Selected WhatsApp Indexes: ${provider.selectedWhatsAppIndexes}");
//         print("Same as Mobile: ${provider.isSameAsMobileNumber}");
//         print(
//             "Selected Products: ${provider.selectedProductsForCC.map((p) =>
//             p.productName).toList()}");
//         print(
//             "Final Accessory Products: ${salesProvider.existingAccessoriesList
//                 .map((p) => '${p.productName}: Sale=${p.productSaleQuantity
//                 .text}, Facility=${p.productFacilityQuantity
//                 .text}, SalesCount=${p.salesCount}, Plans=${p
//                 .plans}, IsSelected=${p.isSelected}').toList()}");
//       } else {
//         print("âš ï¸ Document does not exist");
//       }
//     } catch (e) {
//       print("âŒ Error fetching data: $e");
//     }
//   }
  String _formattedDeliveryDate = '';

  String get formattedDeliveryDate => _formattedDeliveryDate;

  void loadDeliveryDate(dynamic value) {
    if (value == null) return;

    if (value is Timestamp) {
      _selectedDeliveryDate = value.toDate();
    } else if (value is String && value.isNotEmpty) {
      _selectedDeliveryDate = DateFormat('dd-MM-yyyy').parse(value);
    }

    _formattedDeliveryDate =
        DateFormat('dd-MM-yyyy').format(_selectedDeliveryDate!);
    notifyListeners();
  }

  ///
  Future<void> fetchDataForEdit(BuildContext context, String documentId) async {
    print("Fetching data for edit: $documentId");

    final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
    final salesProvider =
        Provider.of<SalesExecutiveProvider>(context, listen: false);

    // 🔹 Reset provider lists

    fetchedMobileNumbers.clear();
    fetchedWhatsAppNumbers.clear();
    selectedProductsForCC.clear();
    selectedWhatsAppIndexes = {}; // Create new mutable set instead of clearing

    salesProvider.existingAccessoriesList.clear();

    try {
      final doc = await FirebaseFirestore.instance
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(documentId)
          .get();

      if (!doc.exists) {
        print("⚠️ Document does not exist");
        return;
      }

      final data = doc.data() as Map<String, dynamic>;

      // -------------------------------
      // 🔹 Populate Mobile & WhatsApp Numbers
      // -------------------------------
      fetchedMobileNumbers = List<String>.from(
        data["CUSTOMER_PHONE_NUMBERS"] ??
            (data["CUSTOMER_PHONE"] != null ? [data["CUSTOMER_PHONE"]] : []),
      );

      fetchedWhatsAppNumbers = List<String>.from(
        data["CUSTOMER_WHATSAPP_NUMBERS"] ??
            (data["CUSTOMER_WHATSAP"] != null
                ? [data["CUSTOMER_WHATSAP"]]
                : []),
      );

      for (int i = 0; i < fetchedMobileNumbers.length; i++) {
        if (fetchedWhatsAppNumbers.contains(fetchedMobileNumbers[i])) {
          selectedWhatsAppIndexes.add(i);
        }
      }

      isSameAsMobileNumber = areAllWhatsAppNumbersInMobileNumbers(
        fetchedMobileNumbers,
        fetchedWhatsAppNumbers,
      );

      weeklyConsumptionController.text =
          data["WEEKLY_CONSUMPTION"]?.toString() ?? "";

      bottlePriceController.text = (data["CUSTOMER_PRICE"] ?? "").toString();

      customerNameController.text = data["CUSTOMER_NAME"] ?? "";
      _isDoNotDisturb = data["DND_STATUS"] ?? "";
      remarkController.text = data["REMARKS"] ?? "";
      customerBuildingLocation.text = data["BUILDING_LOCATION"] ?? "";
      streetNameController.text = data["STREET_NAME"] ?? "";
      mainRoadController.text = data["MAIN_ROAD"] ?? "";
      landMarkController.text = data["LAND_MARK"] ?? "";
      buildingNumberController.text = data["BUILDING_NUMBER"] ?? "";
      floorController.text = data["FLOOR"] ?? "";
      roomController.text = data["ROOM_NUMBER"] ?? "";
      _selectedDeliveryDays = data["DELIVERY_DAY"] is List
          ? List<String>.from(data["DELIVERY_DAY"])
          : (data["DELIVERY_DAY"] != null
              ? [data["DELIVERY_DAY"].toString()]
              : []);
      customerDeliveryDayNameController.text = _selectedDeliveryDays.join(', ');
      landMarkController.text = data["LAND_MARK"] ?? "";
      currentSupplierController.text = data["CURRENT_SUPPLIER"] ?? "";
      messageController.text = data["CUSTOMER_MESSAGE"] ?? "";
      mobileNumberController.text =
          fetchedMobileNumbers.isNotEmpty ? fetchedMobileNumbers[0] : "";
      mobPro.mobileController.text =
          fetchedMobileNumbers.isNotEmpty ? fetchedMobileNumbers[0] : "";
      whatsAppNumberController.text =
          fetchedWhatsAppNumbers.isNotEmpty ? fetchedWhatsAppNumbers[0] : "";

      emailController.text = data["EMAIL_ID"] ?? "";
      customerfocController.text = data["NUMBER_OF_BOTTLES"]?.toString() ?? "";
      noOfDispenserController.text = data["REQUIRED_BOTTLES"]?.toString() ?? "";
      currentSupplierController.text = data["CURRENT_SUPPLIER"] ?? "";
      currentWeeklyConsumptionAmountController.text =
          data["CURRENT_WEEKLY_CONSUMPTION"]?.toString() ?? "";
      weeklyConsumptionController.text =
          data["WEEKLY_CONSUMPTION"]?.toString() ?? "";
      previousAmountController.text = (data["CURRENT_PRICE"] ?? "0").toString();
      loadDeliveryDate(data["DELIVARY_DATE"]);
      toggleDND(data["DND_STATUS"] ?? "yes");
      toggleUrgency(data['URGENT_ORDER'] ?? false);
      selectJobRole(data['ASSIGNED_TO'] ?? "Customer Care");

      // if (data["ASSIGNED_STAFF_ID"] != null) {
      //   selectedAgents = List<String>.from(data["ASSIGNED_STAFF_ID"]);
      // }
      // if (data["ASSIGNED_STAFF_ID"] != null && data["ASSIGNED_STAFF_NAME"] != null) {
      //   selectedAgents = List.generate(
      //     data["ASSIGNED_STAFF_ID"].length,
      //         (i) => Callbackmodel(
      //       agentID: data["ASSIGNED_STAFF_ID"][i] ?? '',
      //       agentName: data["ASSIGNED_STAFF_NAME"][i] ?? '',
      //     ),
      //   );
      // }
      updateCustomerType(data["CUSTOMER_CATEGORY"] ?? "Normal");

      if (data["ROUTE_NUMBER"] is String) {
        setRouteSelection(data["ROUTE_NUMBER"]);
      }
      if (data["ROUTE_NUMBER"] is String) _routeNo = data["ROUTE_NUMBER"];
      if (data["ROUTE_ID"] is String) _routeID = data["ROUTE_ID"];
      if (data["LOCATION"] is String) setLocationSelection(data["LOCATION"]);
      if (data["BUILDING_NAME"] is String) {
        setBuildingNameSelection(data["BUILDING_NAME"]);
        setBuildingId(buildingIdMap[data["BUILDING_NAME"]] ?? "");
      }
      if (data["REGION"] is String) _regionName = data["REGION"];
      if (data["REGION_ID"] is String) _regionId = data["REGION_ID"];

      print("Region detected: ${regionName}");
      fetchFiveGallonBottlePrice(regionName);

      // Fetch products and accessories region-wise
      await getAllProducts(regionName, "");
      await salesProvider.fetchPetBottlesAndAccessories(regionName);

      // -------------------------------
      // 🔹 Process Five Gallon Bottle Data
      // -------------------------------
      final bottleMap = data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>?;
      if (bottleMap != null) {
        _bottleCountNewForm = bottleMap["DEPOSIT"] ?? 0;
        fiveGallonFacilityController.text =
            (bottleMap["FACILITY"] ?? 0).toString();

        if (bottleMap["DEPOSIT_PRICE"] != null && _bottleCountNewForm != 0) {
          final depositPrice =
              double.parse(bottleMap["DEPOSIT_PRICE"].toString());
          bottlePriceController.text =
              (depositPrice / _bottleCountNewForm).toStringAsFixed(2);
        } else {
          bottlePriceController.text = "";
        }
        final totalCount = bottleMap["TOTAL_COUNT"] ?? 0;
        fiveGallonDepositController.text = (totalCount -
                _bottleCountNewForm.toDouble() -
                (double.tryParse(fiveGallonFacilityController.text) ?? 0))
            .toString();
      }

      // -------------------------------
      // 🔹 Process Ordered Products
      // -------------------------------
      selectedProductsForCC.clear();

      final orderedProducts = Map<String, dynamic>.from(
          data["ORDERED_PRODUCTS"] ?? <String, dynamic>{});

      if (orderedProducts.isNotEmpty) {
        selectedProductsForCC = orderedProducts.entries.map((entry) {
          print("Processing SelectedProduct for productId: ${entry.key}");
          final value = Map<String, dynamic>.from(entry.value ?? {});
          return SelectedProduct.fromMap(entry.key, value);
        }).toList();
      }

      print("✅ Loaded ORDERED_PRODUCTS:");
      for (var p in selectedProductsForCC) {
        print(
            "  → ${p.productName} | Qty: ${p.quantity} | Price: ${p.productPrice}");
      }

      // -------------------------------
      // 🔹 Merge ORDERED_PRODUCTS and PRODUCTS
      // -------------------------------
      final productsMap =
          Map<String, dynamic>.from(data["PRODUCTS"] ?? <String, dynamic>{});

      for (var product in selectedProductsForCC) {
        if (product.productID == null) continue;

        orderedProducts[product.productID!] = {
          'NAME': product.productName ?? '',
          'PRICE': product.productPrice ?? 0.0,
          'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
          'CATEGORY': product.productCategory ?? '',
          'PLAN': product.productPlan ?? '',
          'QUANTITY': product.quantity ?? 0,
        };

        productsMap[product.productName ?? ""] = {
          'PRODUCT_ID': product.productID ?? '',
          'NAME': product.productName ?? '',
          'PRICE': product.productPrice ?? 0.0,
          'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
          'CATEGORY': product.productCategory ?? '',
          'PLAN': product.productPlan ?? '',
          'QUANTITY': product.quantity ?? 1,
        };
      }

      data["ORDERED_PRODUCTS"] = orderedProducts;
      data["PRODUCTS"] = productsMap;
      // _selectedPaymentMethod = data["PAYMENT_METHOD"];
      isCreditCustomer = data["CREDIT_CUSTOMER"] == "YES" ? true : false;

      final bool isCorporate =
          data["CUSTOMER_CATEGORY"] == "Corporate Customer" ||
              data["CUSTOMER_CATEGORY"] == "Corporate" ||
              data["CUSTOMER_CATEGORY"] == "CORPORATE";
      if (isCorporate) {
        authorityNameController.text = data["AUTHORITY_NAME"] ?? "";
        authorityNumberController.text = data["AUTHORITY_NUMBER"] ?? "";
        designationController.text = data["DESIGNATION"] ?? "";

        if (isCreditCustomer == true) {
          creditLimitController.text = data["CREDIT_LIMIT"] ?? "";
          selectedPaymentMode = data["PAYMENT_MODE"];
          selectedPaymentTerm = data["PAYMENT_TERM"];
        }
      }

      // -------------------------------
      // 🔹 Populate Existing Accessories (In Hand Products)
      // -------------------------------
      if (productsMap.isNotEmpty && salesProvider.existingAccessoriesList.isNotEmpty) {
        // Normalize productsMap keys for matching
        final normalizedProductsMap = <String, Map<String, dynamic>>{};
        productsMap.forEach((key, val) {
          if (val is Map) {
            final valMap = Map<String, dynamic>.from(val);
            final normalizedKey = key.trim().toLowerCase();
            normalizedProductsMap[normalizedKey] = valMap;
            final nameKey = (valMap['NAME']?.toString() ?? key).trim().toLowerCase();
            normalizedProductsMap[nameKey] = valMap;
          }
        });

        for (var product in salesProvider.existingAccessoriesList) {
          int saleQty = 0;
          int facilityQty = 0;
          List<String> plansList = [];

          final prodNameLower = product.productName.trim().toLowerCase();
          
          if (normalizedProductsMap.containsKey(prodNameLower)) {
            final matchedVal = normalizedProductsMap[prodNameLower]!;
            final qty = int.tryParse(matchedVal['QUANTITY']?.toString() ?? '0') ?? 0;
            final plan = (matchedVal['PLAN']?.toString() ?? 'sale').trim().toLowerCase();

            if (plan == 'sale') {
              saleQty = qty;
              product.productSaleQuantity.text = qty.toString();
              if (qty > 0) plansList.add('Sale');
            } else if (plan == 'facility') {
              facilityQty = qty;
              product.productFacilityQuantity.text = qty.toString();
              if (qty > 0) plansList.add('Facility');
            }
          }

          product.salesCount = saleQty + facilityQty;
          product.isSelected = saleQty > 0 || facilityQty > 0;
          product.plans = plansList.isEmpty ? '' : plansList.join(',');
        }
      }

      salesProvider.notifyListeners();

      // -------------------------------
      // 🔹 Final Logging
      // -------------------------------
      notifyListeners();
      print("✅ Data fetched successfully for edit");
      print("Mobile Numbers: ${fetchedMobileNumbers}");
      print("WhatsApp Numbers: ${fetchedWhatsAppNumbers}");
      print("Selected WhatsApp Indexes: ${selectedWhatsAppIndexes}");
      print("Same as Mobile: ${isSameAsMobileNumber}");
      print(
          "Selected Products: ${selectedProductsForCC.map((p) => p.productName).toList()}");
      print(
          "Accessory Products: ${salesProvider.existingAccessoriesList.map((p) => '${p.productName}: Sale=${p.productSaleQuantity.text}, Facility=${p.productFacilityQuantity.text}, SalesCount=${p.salesCount}, Plans=${p.plans}, IsSelected=${p.isSelected}').toList()}");
    } catch (e) {
      print("❌ Error fetching data: $e");
    }
  }

  ///new
  // Future<void> fetchDataForEdit(BuildContext context, String documentId) async {
  //   print("Fetching data for edit: $documentId");
  //
  //   final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
  //   final salesProvider = Provider.of<SalesExecutiveProvider>(context, listen: false);
  //
  //   // 🔹 Reset provider lists
  //   fetchedMobileNumbers.clear();
  //   fetchedWhatsAppNumbers.clear();
  //   selectedProductsForCC.clear();
  //   selectedWhatsAppIndexes.clear();
  //   salesProvider.existingAccessoriesList.clear();
  //
  //   try {
  //     final doc = await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(documentId).get();
  //
  //     if (!doc.exists) {
  //       print("⚠️ Document does not exist");
  //       return;
  //     }
  //
  //     final data = doc.data() as Map<String, dynamic>;
  //
  //     // -------------------------------
  //     // 🔹 Populate Mobile & WhatsApp Numbers
  //     // -------------------------------
  //     fetchedMobileNumbers = List<String>.from(
  //       data["CUSTOMER_PHONE_NUMBERS"] ??
  //           (data["CUSTOMER_PHONE"] != null ? [data["CUSTOMER_PHONE"]] : []),
  //     );
  //
  //     fetchedWhatsAppNumbers = List<String>.from(
  //       data["CUSTOMER_WHATSAPP_NUMBERS"] ??
  //           (data["CUSTOMER_WHATSAP"] != null ? [data["CUSTOMER_WHATSAP"]] : []),
  //     );
  //
  //     selectedWhatsAppIndexes.clear();
  //     for (int i = 0; i < fetchedMobileNumbers.length; i++) {
  //       if (fetchedWhatsAppNumbers.contains(fetchedMobileNumbers[i])) {
  //         selectedWhatsAppIndexes.add(i);
  //       }
  //     }
  //
  //     isSameAsMobileNumber = areAllWhatsAppNumbersInMobileNumbers(
  //       fetchedMobileNumbers,
  //       fetchedWhatsAppNumbers,
  //     );
  //
  //     // -------------------------------
  //     // 🔹 Basic Field Assignments
  //     // -------------------------------
  //     customerNameController.text = data["CUSTOMER_NAME"] ?? "";
  //     messageController.text = data["CUSTOMER_MESSAGE"] ?? "";
  //     _selectedCustomerType = data["CUSTOMER_CATEGORY"] ?? "";
  //     _isDoNotDisturb = data["DND_STATUS"] ?? "";
  //     remarkController.text = data["REMARKS"] ?? "";
  //
  //     customerBuildingLocation.text = data["BUILDING_LOCATION"] ?? "";
  //     streetNameController.text = data["STREET_NAME"] ?? "";
  //     mainRoadController.text = data["MAIN_ROAD"] ?? "";
  //     landMarkController.text = data["LAND_MARK"] ?? "";
  //     buildingNumberController.text = data["BUILDING_NUMBER"] ?? "";
  //     buildingNameController.text = data["BUILDING_NAME"] ?? "";
  //     floorController.text = data["FLOOR"] ?? "";
  //     roomController.text = data["ROOM_NUMBER"] ?? "";
  //     currentSupplierController.text = data["CURRENT_SUPPLIER"] ?? "";
  //     emailController.text = data["EMAIL_ID"] ?? "";
  //
  //     _selectedDeliveryDay = data["DELIVERY_DAY"] ?? "";
  //     locationController.text = data["LOCATION"] ?? "";
  //
  //     // -------------------------------
  //     // 🔹 Mobile & WhatsApp Controllers
  //     // -------------------------------
  //     mobileNumberController.text =
  //     fetchedMobileNumbers.isNotEmpty ? fetchedMobileNumbers.first : "";
  //     mobPro.mobileController.text = mobileNumberController.text;
  //     whatsAppNumberController.text =
  //     fetchedWhatsAppNumbers.isNotEmpty ? fetchedWhatsAppNumbers.first : "";
  //
  //     // -------------------------------
  //     // 🔹 Financial & Consumption Fields
  //     // -------------------------------
  //     weeklyConsumptionController.text =
  //         data["WEEKLY_CONSUMPTION"]?.toString() ?? "";
  //     previousAmountController.text = (data["CUSTOMER_PRICE"] ?? "").toString();
  //     currentWeeklyConsumptionAmountController.text =
  //         data["CURRENT_WEEKLY_CONSUMPTION"]?.toString() ?? "";
  //     customerfocController.text = data["NUMBER_OF_BOTTLES"]?.toString() ?? "";
  //     noOfDispenserController.text = data["REQUIRED_BOTTLES"]?.toString() ?? "";
  //     previousAmountController.text = (data["CURRENT_PRICE"] ?? "0").toString();
  //
  //     loadDeliveryDate(data["DELIVARY_DATE"]);
  //     toggleDND(data["DND_STATUS"] ?? "yes");
  //     toggleUrgency(data['URGENT_ORDER'] ?? false);
  //     selectJobRole(data['ASSIGNED_TO'] ?? "Customer Care");
  //
  //     // -------------------------------
  //     // 🔹 Payment & Credit Details
  //     // -------------------------------
  //     _selectedPaymentMethod = data["PAYMENT_METHOD"];
  //     isCreditCustomer = data["CREDIT_CUSTOMER"];
  //     String customerCategory = _selectedCustomerType ?? "Unknown";
  //
  //     final bool isCorporate = customerCategory.toUpperCase().contains("CORPORATE");
  //     if (isCorporate) {
  //       authorityNameController.text = data["AUTHORITY_NAME"] ?? "";
  //       authorityNumberController.text = data["AUTHORITY_NUMBER"] ?? "";
  //       designationController.text = data["DESIGNATION"] ?? "";
  //
  //       if (isCreditCustomer == true) {
  //         creditLimitController.text = data["CREDIT_LIMIT"] ?? "";
  //         selectedPaymentMode = data["PAYMENT_MODE"];
  //         selectedPaymentTerm = data["PAYMENT_TERM"];
  //       }
  //     }
  //
  //     // -------------------------------
  //     // 🔹 Route, Region & Building Setup
  //     // -------------------------------
  //     if (data["ROUTE_NUMBER"] is String) {
  //       setRouteSelection(data["ROUTE_NUMBER"]);
  //       _routeNo = data["ROUTE_NUMBER"];
  //     }
  //
  //     if (data["ROUTE_ID"] is String) _routeID = data["ROUTE_ID"];
  //     if (data["LOCATION"] is String) setLocationSelection(data["LOCATION"]);
  //
  //     if (data["BUILDING_NAME"] is String) {
  //       setBuildingNameSelection(data["BUILDING_NAME"]);
  //       setBuildingId(buildingIdMap[data["BUILDING_NAME"]] ?? "");
  //     }
  //
  //     if (data["REGION"] is String) _regionName = data["REGION"];
  //     if (data["REGION_ID"] is String) _regionId = data["REGION_ID"];
  //
  //     print("Region detected: $_regionName");
  //     fetchFiveGallonBottlePrice(_regionName);
  //
  //     // -------------------------------
  //     // 🔹 Process Five Gallon Bottle Data
  //     // -------------------------------
  //     final bottleMap = data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>?;
  //     if (bottleMap != null) {
  //       _bottleCountNewForm = bottleMap["DEPOSIT"] ?? 0;
  //       fiveGallonFacilityController.text =
  //           (bottleMap["FACILITY"] ?? 0).toString();
  //
  //       if (bottleMap["DEPOSIT_PRICE"] != null && _bottleCountNewForm != 0) {
  //         final depositPrice = double.tryParse(bottleMap["DEPOSIT_PRICE"].toString()) ?? 0.0;
  //         bottlePriceController.text =
  //             (depositPrice / _bottleCountNewForm).toStringAsFixed(2);
  //       } else {
  //         bottlePriceController.text = "";
  //       }
  //
  //       final totalCount = bottleMap["TOTAL_COUNT"] ?? 0;
  //       fiveGallonDepositController.text = (totalCount -
  //           _bottleCountNewForm.toDouble() -
  //           (double.tryParse(fiveGallonFacilityController.text) ?? 0))
  //           .toString();
  //     }
  //
  //     // -------------------------------
  //     // 🔹 Process Ordered Products
  //     // -------------------------------
  //     selectedProductsForCC.clear();
  //     final orderedProducts =
  //     Map<String, dynamic>.from(data["ORDERED_PRODUCTS"] ?? <String, dynamic>{});
  //
  //     if (orderedProducts.isNotEmpty) {
  //       selectedProductsForCC = orderedProducts.entries.map((entry) {
  //         final value = Map<String, dynamic>.from(entry.value ?? {});
  //         return SelectedProduct.fromMap(entry.key, value);
  //       }).toList();
  //     }
  //
  //     print("✅ Loaded ORDERED_PRODUCTS:");
  //     for (var p in selectedProductsForCC) {
  //       print("  → ${p.productName} | Qty: ${p.quantity} | Price: ${p.productPrice}");
  //     }
  //
  //     // -------------------------------
  //     // 🔹 Merge ORDERED_PRODUCTS and PRODUCTS
  //     // -------------------------------
  //     final productsMap =
  //     Map<String, dynamic>.from(data["PRODUCTS"] ?? <String, dynamic>{});
  //
  //     for (var product in selectedProductsForCC) {
  //       if (product.productID == null) continue;
  //
  //       orderedProducts[product.productID!] = {
  //         'NAME': product.productName ?? '',
  //         'PRICE': product.productPrice ?? 0.0,
  //         'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
  //         'CATEGORY': product.productCategory ?? '',
  //         'PLAN': product.productPlan ?? '',
  //         'QUANTITY': product.quantity ?? 0,
  //       };
  //
  //       productsMap[product.productName ?? ""] = {
  //         'PRODUCT_ID': product.productID ?? '',
  //         'NAME': product.productName ?? '',
  //         'PRICE': product.productPrice ?? 0.0,
  //         'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
  //         'CATEGORY': product.productCategory ?? '',
  //         'PLAN': product.productPlan ?? '',
  //         'QUANTITY': product.quantity ?? 1,
  //       };
  //     }
  //
  //     data["ORDERED_PRODUCTS"] = orderedProducts;
  //     data["PRODUCTS"] = productsMap;
  //
  //     // -------------------------------
  //     // 🔹 Final Logging
  //     // -------------------------------
  //     notifyListeners();
  //     print("✅ Data fetched successfully for edit");
  //     print("Mobile Numbers: $fetchedMobileNumbers");
  //     print("WhatsApp Numbers: $fetchedWhatsAppNumbers");
  //     print("Selected WhatsApp Indexes: $selectedWhatsAppIndexes");
  //     print("Same as Mobile: $isSameAsMobileNumber");
  //     print("Selected Products: ${selectedProductsForCC.map((p) => p.productName).toList()}");
  //     print(
  //         "Accessory Products: ${salesProvider.existingAccessoriesList.map((p) => '${p.productName}: Sale=${p.productSaleQuantity.text}, Facility=${p.productFacilityQuantity.text}, SalesCount=${p.salesCount}, Plans=${p.plans}, IsSelected=${p.isSelected}').toList()}");
  //
  //   } catch (e, stack) {
  //     print("❌ Error fetching data: $e");
  //     print(stack);
  //   }
  // }

  ///
  List<Object> convertProductsMapToListAndSetQuantity(
    Map<String, dynamic>? productsMap,
    List<ExistingProductModel> accessoriesListNew,
  ) {
    List<NewProduct> productList = [];

    if (productsMap == null) return [];

    print("productsMap:");
    print(productsMap);

    print("accessoriesListNew:");
    print(accessoriesListNew);

    productsMap.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        final keyNameTrimmed = key.toString().trim().toLowerCase();

        for (final accessory in accessoriesListNew) {
          print(
              "Comparing: key = ${key.toString()}, accessory.productName = ${accessory.productName}");
        }

        final match = accessoriesListNew.firstWhere(
          (accessory) =>
              accessory.productName.trim().toLowerCase() == keyNameTrimmed,
          orElse: () => ExistingProductModel(
            '',
            '',
            '',
            0.0,
            0,
            false,
            '',
            '',
            0.0,
            0.0,
            '',
            TextEditingController(text: '0'),
            TextEditingController(text: '0'),
          ),
        );

        if (match.productName.isNotEmpty) {
          print("âœ… Match found for key = $key");

          // Set custom quantity fields
          value['${key.toString().trim()}_sale'] =
              match.productSaleQuantity.text;
          value['${key.toString().trim()}_facility'] =
              match.productFacilityQuantity.text;
        }

        final newProduct = NewProduct.fromFirestore(value, key);
        print("111111111111122222222222222222333333333333333333");
        print("newProduct : $newProduct");
        productList.add(newProduct);
      }
    });

    return productList;
  }

// Function to assign fixed values to existingAccessoriesList
  void assignFixedAccessories(BuildContext context, String region) {
    final salesProvider =
        Provider.of<SalesExecutiveProvider>(context, listen: false);

    // Define fixed accessories list
    final fixedAccessories = [
      ExistingProductModel(
        'prod1',
        'https://example.com/hot_cool.jpg',
        'Fresh Hot & Cool Dispenser',
        100.0,
        1,
        // salesCount = saleQty (1) + facilityQty (0)
        true,
        // isSelected = true if salesCount > 0
        'Sale',
        // plans
        'Accessories',
        90.0,
        // offerPrice
        0.0,
        // offPrice
        region,
        TextEditingController(text: '1'),
        // Sale quantity
        TextEditingController(text: '0'), // Facility quantity
      ),
      ExistingProductModel(
        'prod2',
        'https://example.com/fresh_hot_cool.jpg',
        'Fresh Hot & Cool Dispenser_Sale',
        120.0,
        1,
        // salesCount = saleQty (1) + facilityQty (0)
        true,
        'Sale',
        'Accessories',
        110.0,
        0.0,
        region,
        TextEditingController(text: '1'),
        TextEditingController(text: '0'),
      ),
      ExistingProductModel(
        'prod3',
        'https://example.com/manual_pump.jpg',
        'Fresh Hot & Cool Dispenser_Sale',
        50.0,
        2,
        // salesCount = saleQty (2) + facilityQty (0)
        true,
        'Sale',
        'Accessories',
        45.0,
        0.0,
        region,
        TextEditingController(text: '2'),
        TextEditingController(text: '0'),
      ),
    ];

    // Assign the fixed list to the provider
    salesProvider.setExistingAccessoriesList(fixedAccessories);
  }

  bool areAllWhatsAppNumbersInMobileNumbers(
      List<String> mobileNumbers, List<String> whatsappNumbers) {
    List<String> normalize(List<String> list) =>
        list.map((e) => e.trim()).toList();
    final normalizedMobile = normalize(mobileNumbers);
    final normalizedWhatsApp = normalize(whatsappNumbers);
    return normalizedWhatsApp
        .every((whatsAppNum) => normalizedMobile.contains(whatsAppNum));
  }

  bool isSubmitting = false;

  void setIsSubmitting(bool value) {
    isSubmitting = value;
    notifyListeners();
  }

  ///dont remove
  Future<bool> submitData(
      BuildContext context, String documentId, String from) async {
    setIsSubmitting(true);
    PendingTasksProvider pendingTaskPro =
        Provider.of<PendingTasksProvider>(context, listen: false);
    print("✅ Data fetched successfully");

    try {
      Map<String, dynamic> map = {};

      final prefs = await SharedPreferences.getInstance();
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';
      // Handle image upload for NEW_CONNECTION
      if (compressedImage != null) {
        map['image'] = Blob(compressedImage!);
        print('New connection image updated to database');
      }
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

      map["ASSIGNED_STAFF_ID"] = selectedAgents.isNotEmpty
          ? selectedAgents.map((a) => a.agentID).toList()
          : selectedExecutive.map((a) => a.agentID).toList();
      map["ASSIGNED_STAFF_NAME"] = selectedAgents.isNotEmpty
          ? selectedAgents.map((a) => a.agentName).toList()
          : selectedExecutive.map((a) => a.agentName).toList();
      map["ASSIGNED_TO"] = selectedJobRoll.jobRollName;

      map["BUILDING_ID"] = buildingId ?? '';
      map["BUILDING_LOCATION"] = customerBuildingLocation.text;
      map["BUILDING_LOCATION_LOWERCASE"] =
          customerBuildingLocation.text.toLowerCase().trim();
      map["BUILDING_NAME"] = buildingNameController.text;
      map["BUILDING_NAME_LOWERCASE"] =
          buildingNameController.text.toLowerCase().trim();
      map["BUILDING_NUMBER"] = buildingNumberController.text;

      map["CURRENT_PRICE"] =
          int.tryParse(previousAmountController.text.trim()) ?? 0;
      map["CURRENT_SUPPLIER"] = currentSupplierController.text;
      map["CURRENT_WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;
      map["CUSTOMER_CATEGORY"] = _selectedCustomerType;
      map["CUSTOMER_CATEGORY_LOWERCASE"] = _selectedCustomerType.toLowerCase();
      map["CUSTOMER_MESSAGE"] = messageController.text;
      map["CUSTOMER_NAME"] = customerNameController.text;
      map["CUSTOMER_NAME_LOWERCASE"] =
          customerNameController.text.toLowerCase();
      map["CUSTOMER_PHONE"] = mobileNumberController.text;
      map["CUSTOMER_PRICE"] =
          int.tryParse(previousAmountController.text.trim()) ?? 0;
      map["CUSTOMER_WHATSAP"] = whatsAppNumberController.text;

      map["DELIVERY_DAYS"] = selectedDeliveryDays;
      map["DELIVARY_DATE"] = selectedDeliveryDate != null
          ? DateFormat('dd-MM-yyyy').format(selectedDeliveryDate!)
          : '';
      map["DESIGNATION"] = designationController.text.trim();
      map["DND_STATUS"] = isDoNotDisturb;
      map["EMAIL_ID"] = emailController.text;
      map["EMAIL_ID_LOWERCASE"] = emailController.text.trim().toLowerCase();

      map["FIVE_GALLON_BOTTLE"] = {
        "DEPOSIT": _bottleCountNewForm,
        "DEPOSIT_PRICE": bottlePriceController.text,
        "FACILITY": fiveGallonFacilityController.text,
        "TOTAL_COUNT": (_bottleCountNewForm.toDouble() +
            (double.tryParse(fiveGallonDepositController.text) ?? 0.0) +
            (double.tryParse(fiveGallonFacilityController.text) ?? 0.0)),
      };

      map["FLOOR"] = floorController.text;
      map["LAND_MARK"] = landMarkController.text;
      map["LAND_MARK_LOWERCASE"] = landMarkController.text.toLowerCase().trim();
      map["LOCATION"] = locationController.text.toLowerCase().trim();
      map["MAIN_ROAD"] = mainRoadController.text.trim();
      map["MAIN_ROAD_LOWERCASE"] = mainRoadController.text.trim().toLowerCase();
      map["REGION"] = regionName;
      map["REGION_ID"] = regionId;
      map["REMARKS"] = remarkController.text;
      map["remark"] = remarkController.text;
      map["ROOM_NUMBER"] = roomController.text;
      map["ROUTE_ID"] = routeID;
      map["ROUTE_NUMBER"] = _selectedRoutes;
      map["STREET_NAME"] = streetNameController.text;
      map["STREET_NAME_LOWERCASE"] =
          streetNameController.text.toLowerCase().trim();
      map["UPDATED_AT"] = FieldValue.serverTimestamp();
      map["UPDATED_BY_DATE_MILLIS"] = DateTime.now().millisecondsSinceEpoch;
      map["URGENT_ORDER"] = isUrgent ?? false;
      map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;

      String customerCategory = selectedCustomerType ?? "Unknown";
      final bool isCorporate = customerCategory == "Corporate Customer" ||
          customerCategory == "Corporate" ||
          customerCategory == "CORPORATE";

      if (isCorporate) {
        map["AUTHORITY_NAME"] = authorityNameController.text.trim();
        map["AUTHORITY_NUMBER"] = authorityNumberController.text.trim();
        map["DESIGNATION"] = designationController.text.trim();
        map["CREDIT_CUSTOMER"] = isCreditCustomer ? "YES" : "NO";

        if (isCreditCustomer) {
          map["CREDIT_LIMIT"] = creditLimitController.text.trim();
          // Set default values if not explicitly selected
          final paymentMode = selectedPaymentMode ?? paymentModeOptions.first;
          final paymentTerm = selectedPaymentTerm ?? paymentTermOptions.first;
          map["PAYMENT_MODE"] = paymentMode;
          map["PAYMENT_TERM"] = paymentTerm;
          map["PAYMENT_METHOD"] = paymentTerm;
          print(
              "💾 Saving Payment Mode: $paymentMode, Payment Term: $paymentTerm (submitData)");
          print(
              "   (selectedPaymentMode was: ${selectedPaymentMode ?? 'null'}, selectedPaymentTerm was: ${selectedPaymentTerm ?? 'null'})");
        } else {
          map["CREDIT_LIMIT"] = '';
          map["PAYMENT_MODE"] = "";
          map["PAYMENT_TERM"] = "";
          map["PAYMENT_METHOD"] = "";
        }
      } else {
        map["AUTHORITY_NAME"] = '';
        map["AUTHORITY_NUMBER"] = '';
        map["DESIGNATION"] = '';
        map["CREDIT_CUSTOMER"] = "NO";
      }

      if (miniDispenserFacilityController.text.isNotEmpty) {
        map["PRODUCTS"] = {
          "Mini Water Dispenser": {
            "QUANTITY": int.tryParse(miniDispenserFacilityController.text) ?? 0
          }
        };
      }

      final existingDoc = await db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(documentId)
          .get();
      final existingData = existingDoc.data() ?? {};
      final existingOrderedProducts =
          Map<String, dynamic>.from(existingData["ORDERED_PRODUCTS"] ?? {});
      final existingProducts =
          Map<String, dynamic>.from(existingData["PRODUCTS"] ?? {});

      Map<String, dynamic> productsMap = {};
      Map<String, dynamic> orderedProductsMap = {};

      for (var product in selectedProductsForCC) {
        final productNameKey = product.productName ?? 'unknown';
        final productIDKey = product.productID ?? 'unknown';
        productsMap[productNameKey] = {
          'PRODUCT_ID': product.productID ?? '',
          'NAME': product.productName ?? '',
          'PRICE': product.productPrice ?? 0.0,
          'QUANTITY': product.quantity ?? 1,
          'PLAN': product.productPlan ?? '',
          'CATEGORY': product.productCategory ?? '',
        };
        orderedProductsMap[productIDKey] = {
          'NAME': product.productName ?? '',
          'PRICE': product.productPrice ?? 0.0,
          'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
          'CATEGORY': product.productCategory ?? '',
          'QUANTITY': product.quantity ?? 0,
          'PLAN': product.productPlan ?? '',
        };
      }

      final removedOrderedProductIDs = existingOrderedProducts.keys
          .where((key) => !orderedProductsMap.keys.contains(key))
          .toList();

      final Map<String, dynamic> updateData = {};
      for (final key in removedOrderedProductIDs) {
        updateData["ORDERED_PRODUCTS.$key"] = FieldValue.delete();
      }
      updateData["ORDERED_PRODUCTS"] = orderedProductsMap;

      if (from == "New") {
        final removedProductIDs = existingProducts.keys
            .where((key) => !productsMap.keys.contains(key))
            .toList();
        for (final key in removedProductIDs) {
          updateData["PRODUCTS.$key"] = FieldValue.delete();
        }
        updateData["PRODUCTS"] = productsMap;
      }
      await db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(documentId)
          .set(updateData, SetOptions(merge: true));

      await db
          .collection("CUSTOMER_CARE_PENDING_TASKS")
          .doc(documentId)
          .set(map, SetOptions(merge: true));
      if (from == "New") {
        await db
            .collection("ENQUIRIES")
            .doc(documentId)
            .set(map, SetOptions(merge: true));
        await db
            .collection("FOC_REQUESTS")
            .doc(documentId)
            .set(map, SetOptions(merge: true));
      } else if (from == "New Connection") {
        await db
            .collection("CUSTOMERS")
            .doc(documentId)
            .set(map, SetOptions(merge: true));
      }
      if (designationID != selectedJobRoll.jobRollID) {
        final pendingDoc = await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(documentId)
            .get();
        if (pendingDoc.exists) {
          final pendingData = pendingDoc.data() ?? {};
          map.addAll(pendingData);
          await db
              .collection("CUSTOMER_CARE_LOGS")
              .doc(documentId)
              .set(map, SetOptions(merge: true));
          await db
              .collection("CUSTOMER_CARE_PENDING_TASKS")
              .doc(documentId)
              .delete();
        } else {
          await db
              .collection("CUSTOMER_CARE_LOGS")
              .doc(documentId)
              .set(map, SetOptions(merge: true));
        }
      } else {
        await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(documentId)
            .set(map, SetOptions(merge: true));
      }

      await pendingTaskPro.fetchInitalPendingTasks(selectedCategory, context);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Customer details updated successfully!"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }

      return true;
    } catch (e) {
      print("❌ Error submitting data: $e");
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Failed to update data."),
            backgroundColor: Colors.red,
          ),
        );
      }
      return false;
    } finally {
      setIsSubmitting(false);
    }
  }

  // Future<bool>  submitData(BuildContext context, String documentId) async {
  //   setIsSubmitting(true);
  //   PendingTasksProvider pendingTaskPro =
  //   Provider.of<PendingTasksProvider>(context, listen: false);
  //   print("âœ… Data fetched successfully");
  //   try {
  //     Map<String, dynamic> map = {};
  //
  //     final prefs = await SharedPreferences.getInstance();
  //     String designationID = prefs.getString('Designation_id') ?? 'Unknown';
  //
  //     final selectedJobRoll = jobRollsList.isNotEmpty
  //         ? jobRollsList.firstWhere(
  //           (role) => role.isJobRollSelected,
  //       orElse: () => JobRolls(
  //           isJobRollSelected: false,
  //           jobRollID: '',
  //           jobRollName: 'No Role'),
  //     )
  //         : JobRolls(
  //         isJobRollSelected: false, jobRollID: '', jobRollName: 'No Role');
  //
  //     // Populate map with form data
  //     map["WEEKLY_CONSUMPTION"] = weeklyConsumptionController.text;
  //     map["CUSTOMER_NAME"] = customerNameController.text;
  //     map["CUSTOMER_NAME_LOWERCASE"] = customerNameController.text.toLowerCase();
  //     map["REMARKS"] = remarkController.text;
  //     map["CUSTOMER_PRICE"] = int.tryParse(bottlePriceController.text.trim()) ?? 0;
  //     map["EMAIL_ID"] = emailController.text;
  //     map["BUILDING_LOCATION"] = customerBuildingLocation.text;
  //     map["STREET_NAME"] = streetNameController.text;
  //     map["MAIN_ROAD"] = mainRoadController.text;
  //     map["LAND_MARK"] = landMarkController.text;
  //     map["BUILDING_NUMBER"] = buildingNumberController.text;
  //     map["FLOOR"] = floorController.text;
  //     map["ROOM_NUMBER"] = roomController.text;
  //     map["CUSTOMER_WHATSAP"] = whatsAppNumberController.text;
  //     map["CUSTOMER_PHONE"] = mobileNumberController.text;
  //     map["REGION"] = regionName;
  //     map["REGION_ID"] = regionId;
  //     map["ROUTE_ID"] = routeID;
  //     map["ROUTE_NUMBER"] = _selectedRoutes;
  //     map["BUILDING_NAME"] = buildingNameController.text;
  //     // if (selectedRoute != null) map["ROUTE_NUMBER"] = selectedRoute;
  //     if (_selectedLocations != null) map["LOCATION"] = _selectedLocations;
  //     if (selectedBuildingName != null)
  //       map["BUILDING_NAME"] = selectedBuildingName;
  //     if (buildingId != null) map["BUILDING_ID"] = buildingId;
  //
  //     map["FIVE_GALLON_BOTTLE"] = {
  //       "DEPOSIT": _bottleCountNewForm,
  //       "DEPOSIT_PRICE": bottlePriceController.text,
  //       "FACILITY": fiveGallonFacilityController.text,
  //       "TOTAL_COUNT": (_bottleCountNewForm.toDouble() +
  //           (double.tryParse(fiveGallonDepositController.text) ?? 0.0) +
  //           (double.tryParse(fiveGallonFacilityController.text) ?? 0.0)),
  //     };
  //
  //     if (miniDispenserFacilityController.text.isNotEmpty) {
  //       map["PRODUCTS"] = {
  //         "Mini Water Dispenser": {
  //           "QUANTITY": int.tryParse(miniDispenserFacilityController.text) ?? 0
  //         }
  //       };
  //     }
  //     /// ✅ Convert ordered product list into Firestore map format
  //     Map<String, Map<String, dynamic>> convertProductsToMap(
  //         List<SelectedProduct> products) {
  //       return {
  //         for (var product in products)
  //           product.productID ?? 'unknown': {
  //             'NAME': product.productName ?? '',
  //             'PRICE': product.productPrice ?? 0.0,
  //             'TOTAL_PRICE': product.priceForFirebase ?? 0.0,
  //             'CATEGORY': product.productCategory ?? '',
  //             'QUANTITY': product.quantity ?? 0,
  //             'PLAN': product.productPlan ?? '',
  //           }
  //       };
  //     }
  //
  //     /// ✅ Assign ORDERED_PRODUCTS to map
  //     print(selectedProductsForCC.map((e) => e.productName,));
  //     print("selectedProductsForCC.map((e) => e.productName,)");
  //     map["ORDERED_PRODUCTS"] = convertProductsToMap(selectedProductsForCC);
  //
  //   map["DND_STATUS"] = isDoNotDisturb;
  //     map["UPDATED_AT"] = FieldValue.serverTimestamp();
  //     map["UPDATED_BY_DATE_MILLIS"] = DateTime
  //         .now()
  //         .millisecondsSinceEpoch;
  //
  //     print(documentId);
  //     print("documentIddocumentId");
  //     // Transfer data if designationID != selectedJobRoll.jobRollID
  //     if (designationID != selectedJobRoll.jobRollID) {
  //       // Fetch data from CUSTOMER_CARE_PENDING_TASKS
  //       final pendingDoc = await db
  //           .collection("CUSTOMER_CARE_PENDING_TASKS")
  //           .doc(documentId)
  //           .get();
  //
  //       if (pendingDoc.exists) {
  //         final pendingData = pendingDoc.data() ?? {};
  //         // Merge pendingData with map
  //         map.addAll(pendingData);
  //
  //         // Write merged data to CUSTOMER_CARE_LOGS
  //         await db
  //             .collection("CUSTOMER_CARE_LOGS")
  //             .doc(documentId)
  //             .set(map, SetOptions(merge: true));
  //
  //         // Delete the document from CUSTOMER_CARE_PENDING_TASKS
  //         await db
  //             .collection("CUSTOMER_CARE_PENDING_TASKS")
  //             .doc(documentId)
  //             .delete();
  //       } else {
  //         // If pending document doesn't exist, write map to CUSTOMER_CARE_LOGS
  //         await db
  //             .collection("CUSTOMER_CARE_LOGS")
  //             .doc(documentId)
  //             .set(map, SetOptions(merge: true));
  //       }
  //     } else {
  //       // Update CUSTOMER_CARE_PENDING_TASKS when job role matches
  //       print("hrer reachedddddd calltype= NEW_CONNECTION");
  //       await db
  //           .collection("CUSTOMER_CARE_PENDING_TASKS")
  //           .doc(documentId)
  //           .set(map, SetOptions(merge: true));
  //     }
  //
  //     // Fetch updated pending tasks
  //     await pendingTaskPro.fetchInitalPendingTasks(selectedCategory, context);
  //
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("Customer details updated successfully!"),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //       Navigator.pop(context);
  //     }
  //
  //     return true;
  //   } catch (e) {
  //     print("âŒ Error submitting data: $e");
  //     if (context.mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         const SnackBar(
  //           content: Text("Failed to update data."),
  //           backgroundColor: Colors.red,
  //         ),
  //       );
  //     }
  //     return false;
  //   } finally {
  //     setIsSubmitting(false);
  //   }
  // }
  ///
  /// tickets raised status change
  Future<void> updateCustomerCareTicketStatus(
    String docId,
    String newStatus, // Pass the ID of the user making the change
  ) async {
    final prefs = await SharedPreferences.getInstance();
    String calledByID = prefs.getString('id') ?? 'Unknown';
    String calledBYName = prefs.getString('user_name') ?? 'Unknown';
    final taskRef = FirebaseFirestore.instance
        .collection('CUSTOMER_CARE_PENDING_TASKS')
        .doc(docId);

    try {
      if (newStatus == "COMPLETED") {
        await taskRef.update({
          'COMPLAINT_STATUS': newStatus,
          'CALL_TYPE_STATUS': newStatus,
          'STATUS_CHANGED_BY_ID': calledByID,
          'STATUS_CHANGED_BY_NAME': calledBYName,
          'STATUS_CHANGED_TIME': FieldValue.serverTimestamp(),
        });
      } else if (newStatus == "PENDING") {
        await taskRef.update({
          'COMPLAINT_STATUS': newStatus,
          'CALL_TYPE_STATUS': newStatus,
          'STATUS_CHANGED_BY_ID': FieldValue.delete(),
          'STATUS_CHANGED_BY_NAME': FieldValue.delete(),
          'STATUS_CHANGED_TIME': FieldValue.delete(),
        });
      } else {
        // fallback: update only status
        await taskRef.update({
          'COMPLAINT_STATUS': newStatus,
        });
      }
      print("Status updated to $newStatus for doc $docId");
    } catch (e) {
      print("Error updating status: $e");
      rethrow;
    }
  }

  List<RouteModel> availableRoutes = []; // Add this to store routes
  List<String> availableLoc = [];

  List<String> complaintList = [];
  bool isLoadingComplaints = false;

  Future<void> fetchComplaintCategories() async {
    try {
      isLoadingComplaints = true;
      notifyListeners();

      final docSnapshot = await FirebaseFirestore.instance
          .collection('DEFAULTS')
          .doc('COMPLAINTS')
          .get();

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        if (data != null && data['COMPLAINTS'] is List) {
          complaintList = List<String>.from(data['COMPLAINTS']);
        }
      }
      print(complaintList.length.toString());
      print("complaintList");

      isLoadingComplaints = false;
      notifyListeners();
    } catch (e) {
      print("âŒ Error fetching complaint categories: $e");
      complaintList = [];
      isLoadingComplaints = false;
      notifyListeners();
    }
  }

  TextEditingController customerDeliveryDayNameController =
      TextEditingController();

  // day selection drop down........

  // void setDeliveryDayName(String? dayName, int index) {
  //   if (dayName != null &&
  //       !['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Saturday', 'Sunday']
  //           .contains(dayName)) {
  //     debugPrint('Invalid delivery day: $dayName');
  //     _selectedDeliveryDay = null; // Reset to null for invalid day
  //     customerDeliveryDayNameController.text = ''; // Clear controller
  //   } else {
  //     _selectedDeliveryDay = dayName;
  //     customerDeliveryDayNameController.text =
  //         dayName ?? ''; // Use empty string if null
  //   }
  //   notifyListeners();
  // }

  ///activities counts
  ///activities ticket raised counts
  int ticketRaised_ResolvedCount = 0;
  int ticketRaised_PendingCount = 0;
  int ticketRaised_RequestedCount = 0;

  ///activities phone orders counts
  int phoneOrders_DeliveredCount = 0;
  int phoneOrders_PendingCount = 0;
  int phoneOrders_CancelledCount = 0;
  int phoneOrders_RecheduledCount = 0;

  ///activities location shifted counts
  int locationShifted_VerifiedCount = 0;
  int locationShifted_PendingCount = 0;

  ///activities new customer counts
  int newCustomer_ActiveCount = 0;
  int newCustomer_PendingCount = 0;

  ///activities service request counts
  int serviceRequest_ResolvedCount = 0;
  int serviceRequest_PendingCount = 0;
  int serviceRequest_TotalCount = 0;

  ///activities return product counts
  int returnProduct_CompletedCount = 0;
  int returnProduct_PendingCount = 0;
  int returnProduct_AllCount = 0;

  ///activities new connection counts
  int newConnection_CompletedCount = 0;
  int newConnection_PendingCount = 0;
  int newConnection_AllCount = 0;

  ///activities other call counts
  int other_CompletedCount = 0;
  int other_PendingCount = 0;

  int vacationCount = 0;
// ── Variables ──
  int allActivities_ResolvedCount = 0;
  int allActivities_PendingCount = 0;
  int allActivities_RequestedCount = 0;
  int allActivities_RescheduledCount = 0;
  int allActivities_ActiveCount = 0;
  int allActivities_CancelledCount = 0;
  int allActivities_VacationCount = 0;
  int allActivities_TotalPhoneOrderCount = 0;
  int allActivities_TotalReturnProductCount = 0;
  int allActivities_TotalNewConnectionCount = 0;

  firestore.Query _buildFilteredCountQuery({
    required CollectionReference collection,
    required String callType,
    String? statusField,
    String? statusValue,
  }) {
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

    firestore.Query q = collection;

    // ── CALL_TYPE filter ──
    if (callType != "ALL" && callType != "Pending") {
      if (callType == "MARK VACATION") {
        q = q
            .where("CALL_TYPE", isEqualTo: "MARK VACATION")
            .where("VACATION_STATUS", isEqualTo: "ON_VACATION");
      } else {
        q = q.where("CALL_TYPE", isEqualTo: callType);
      }
    }

    // ── Status filter (e.g. CALL_TYPE_STATUS, PHONE_ORDER_STATUS, etc.) ──
    if (statusField != null && statusValue != null) {
      q = q.where(statusField, isEqualTo: statusValue);
    }

    // ── Search ──
    if (activitySearchController.text.isNotEmpty) {
      q = q.where("SEARCHABLE_FIELD",
          arrayContainsAny: [activitySearchController.text.toLowerCase()]);
    }

    // ── Product ──
    if (selectedProductName.value != null &&
        selectedProductName.value?.productName != "Product") {
      q = q.where("PRODUCTS_IDS",
          arrayContains: selectedProductName.value?.productId!);
    }

    // ── Complaint type ──
    if (selectedComplaintType.value != null &&
        selectedComplaintType.value?.name != "Complaint") {
      q = q.where("MAIN_ISSUE_ID", isEqualTo: selectedComplaintType.value?.id);
    }

    // ── Date range ──
    if (fromDate != null) {
      q = q.where("EFFECTIVE_DATE",
          isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate!));
    }
    if (toDate != null) {
      final endOfDay =
          DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
      q = q.where("EFFECTIVE_DATE",
          isLessThanOrEqualTo: Timestamp.fromDate(endOfDay));
    }

    // ── Region ──
    if (selectedActivityRegionn != null &&
        selectedActivityRegionn!.isNotEmpty &&
        selectedActivityRegionn != "Select Region") {
      q = q.where("REGION", isEqualTo: selectedActivityRegionn);
    }

    // ── Channel ──
    if (selectedChannelFilter != null && selectedChannelFilter != "Channel") {
      q = q.where("SELECTED_CHANNEL", isEqualTo: selectedChannelFilter);
    }

    // ── Agent ──
    if (selectedAgentFilter != null && selectedAgentFilter != "Agent") {
      q = q.where("ADDED_BY_NAME", isEqualTo: selectedAgentFilter);
    }

    // ── Route ──
    if (selectedActivityRoute.value != null &&
        selectedActivityRoute.value!.isNotEmpty &&
        selectedActivityRoute.value != "Select Route") {
      final routeField =
          callType == "SHIFT_LOCATION" ? "SHIFTED_ROUTE" : "ROUTE_NUMBER";
      q = q.where(routeField, isEqualTo: selectedActivityRoute.value);
    }

    // ── Complaint issue (TICKET / SERVICE_REQUEST only) ──
    if ((callType == "TICKET" || callType == "SERVICE_REQUEST") &&
        selectedActivityComplaint.value != null) {
      q = q.where("ISSUE", isEqualTo: selectedActivityComplaint.value);
    }

    return q;
  }

  Future<void> fetchAllActivitiesCount({String callType = "ALL"}) async {
    // Reset all variables
    allActivities_ResolvedCount = allActivities_PendingCount =
        allActivities_RequestedCount = allActivities_RescheduledCount =
            allActivities_ActiveCount = allActivities_CancelledCount =
                allActivities_VacationCount = allActivities_TotalPhoneOrderCount =
                    allActivities_TotalReturnProductCount = allActivities_TotalNewConnectionCount =
                        ticketRaised_ResolvedCount = ticketRaised_PendingCount =
                            ticketRaised_RequestedCount = phoneOrders_DeliveredCount =
                                phoneOrders_PendingCount = phoneOrders_CancelledCount =
                                    phoneOrders_RecheduledCount = locationShifted_VerifiedCount = locationShifted_PendingCount = newCustomer_ActiveCount = newCustomer_PendingCount = serviceRequest_ResolvedCount = serviceRequest_PendingCount = returnProduct_CompletedCount = returnProduct_PendingCount = returnProduct_AllCount = newConnection_CompletedCount = newConnection_PendingCount = newConnection_AllCount = other_CompletedCount = other_PendingCount = vacationCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    // Helper shorthand
    Future<AggregateQuerySnapshot> count(
            String ct, String? field, String? value) =>
        _buildFilteredCountQuery(
                collection: collection,
                callType: ct,
                statusField: field,
                statusValue: value)
            .count()
            .get();

    final results = await Future.wait([
      // [0] TICKET
      count("TICKET", "CALL_TYPE_STATUS", "COMPLETED"),
      count("TICKET", "CALL_TYPE_STATUS", "PENDING"),
      count("TICKET", "CALL_TYPE_STATUS", "REQUESTED"),

      // [3] PHONEORDER
      count("PHONEORDER", "PHONE_ORDER_STATUS", "COMPLETED"),
      count("PHONEORDER", "PHONE_ORDER_STATUS", "PENDING"),
      count("PHONEORDER", "PHONE_ORDER_STATUS", "CANCELLED"),
      count("PHONEORDER", "PHONE_ORDER_STATUS", "Rescheduled"),

      // [7] SHIFT_LOCATION
      count("SHIFT_LOCATION", "SHIFTED_STATUS", "COMPLETED"),
      count("SHIFT_LOCATION", "SHIFTED_STATUS", "PENDING"),

      // [9] NEW CUSTOMER
      count("NEW CUSTOMER", "CUSTOMER_STATUS", "ACTIVE"),
      count("NEW CUSTOMER", "CUSTOMER_STATUS", "PENDING"),

      // [11] SERVICE_REQUEST
      count("SERVICE_REQUEST", "CUSTOMER_STATUS", "COMPLETED"),
      count("SERVICE_REQUEST", "CUSTOMER_STATUS", "PENDING"),

      // [13] PRODUCT RETURN
      count("PRODUCT RETURN", "RETURN_STATUS", "COMPLETED"),
      count("PRODUCT RETURN", "RETURN_STATUS", "PENDING"),
      count("PRODUCT RETURN", null, null), // total

      // [16] NEW_CONNECTION
      count("NEW_CONNECTION", "CUSTOMER_STATUS", "COMPLETED"),
      count("NEW_CONNECTION", "CUSTOMER_STATUS", "PENDING"),
      count("NEW_CONNECTION", null, null), // total

      // [19] OTHERCALL
      count("OTHERCALL", "CALL_TYPE_STATUS", "COMPLETED"),
      count("OTHERCALL", "CALL_TYPE_STATUS", "PENDING"),

      // [21] MARK VACATION
      count("MARK VACATION", null, null),
    ]);

    // ── Per-category variables (unchanged) ──
    ticketRaised_ResolvedCount = results[0].count ?? 0;
    ticketRaised_PendingCount = results[1].count ?? 0;
    ticketRaised_RequestedCount = results[2].count ?? 0;

    phoneOrders_DeliveredCount = results[3].count ?? 0;
    phoneOrders_PendingCount = results[4].count ?? 0;
    phoneOrders_CancelledCount = results[5].count ?? 0;
    phoneOrders_RecheduledCount = results[6].count ?? 0;

    locationShifted_VerifiedCount = results[7].count ?? 0;
    locationShifted_PendingCount = results[8].count ?? 0;

    newCustomer_ActiveCount = results[9].count ?? 0;
    newCustomer_PendingCount = results[10].count ?? 0;

    serviceRequest_ResolvedCount = results[11].count ?? 0;
    serviceRequest_PendingCount = results[12].count ?? 0;

    returnProduct_CompletedCount = results[13].count ?? 0;
    returnProduct_PendingCount = results[14].count ?? 0;
    returnProduct_AllCount = results[15].count ?? 0;

    newConnection_CompletedCount = results[16].count ?? 0;
    newConnection_PendingCount = results[17].count ?? 0;
    newConnection_AllCount = results[18].count ?? 0;

    other_CompletedCount = results[19].count ?? 0;
    other_PendingCount = results[20].count ?? 0;

    vacationCount = results[21].count ?? 0;

    // ── Aggregated totals (unchanged) ──
    allActivities_ResolvedCount = ticketRaised_ResolvedCount +
        phoneOrders_DeliveredCount +
        locationShifted_VerifiedCount +
        serviceRequest_ResolvedCount +
        returnProduct_CompletedCount +
        newConnection_CompletedCount +
        other_CompletedCount;

    allActivities_PendingCount = ticketRaised_PendingCount +
        phoneOrders_PendingCount +
        locationShifted_PendingCount +
        newCustomer_PendingCount +
        serviceRequest_PendingCount +
        returnProduct_PendingCount +
        newConnection_PendingCount +
        other_PendingCount;

    allActivities_RequestedCount = ticketRaised_RequestedCount;
    final rescheduledCountSnap = await _buildFilteredCountQuery(
            collection: collection,
            callType: "ALL",
            statusField: "CALLED_STATUS",
            statusValue: "Rescheduled")
        .count()
        .get();
    allActivities_RescheduledCount = rescheduledCountSnap.count ?? 0;
    allActivities_ActiveCount = newCustomer_ActiveCount;
    allActivities_CancelledCount = phoneOrders_CancelledCount;
    allActivities_VacationCount = vacationCount;

    allActivities_TotalPhoneOrderCount = phoneOrders_DeliveredCount +
        phoneOrders_PendingCount +
        phoneOrders_CancelledCount;
    allActivities_TotalReturnProductCount = returnProduct_AllCount;
    allActivities_TotalNewConnectionCount = newConnection_AllCount;

    notifyListeners();
  }

  Future<void> fetchAllActivitiesTicketRaisedCount() async {
    ticketRaised_ResolvedCount = 0;
    ticketRaised_PendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final completedCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'TICKET')
        .where("CALL_TYPE_STATUS", isEqualTo: 'COMPLETED')
        .count()
        .get();

    final pendingCountFuture = collection
        .where("CALL_TYPE", isEqualTo: 'TICKET')
        .where("CALL_TYPE_STATUS", isEqualTo: 'PENDING')
        .count()
        .get();

    final requestedCount = collection
        .where("CALL_TYPE", isEqualTo: 'TICKET')
        .where("CALL_TYPE_STATUS", isEqualTo: 'REQUESTED')
        .count()
        .get();

    final results = await Future.wait(
        [completedCountFuture, pendingCountFuture, requestedCount]);

    ticketRaised_ResolvedCount = results[0].count ?? 0;
    ticketRaised_PendingCount = results[1].count ?? 0;
    ticketRaised_RequestedCount = results[2].count ?? 0;
    notifyListeners();
  }

  Future<void> fetchAllActivitiesPhoneOrderCount() async {
    phoneOrders_DeliveredCount = 0;
    phoneOrders_PendingCount = 0;
    phoneOrders_CancelledCount = 0;
    phoneOrders_RecheduledCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'CANCELLED')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'PHONEORDER')
          .where("PHONE_ORDER_STATUS", isEqualTo: 'Rescheduled')
          .count()
          .get(),
    ]);

    phoneOrders_DeliveredCount = results[0].count ?? 0;
    phoneOrders_PendingCount = results[1].count ?? 0;
    phoneOrders_CancelledCount = results[2].count ?? 0;
    phoneOrders_RecheduledCount = results[3].count ?? 0;
    notifyListeners();
  }

  Future<void> fetchAllActivitiesLocationShiftedCount() async {
    locationShifted_VerifiedCount = 0;
    locationShifted_PendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
          .where("SHIFTED_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'SHIFT_LOCATION')
          .where("SHIFTED_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),
    ]);

    locationShifted_VerifiedCount = results[0].count ?? 0;
    locationShifted_PendingCount = results[1].count ?? 0;

    notifyListeners();
  }

  Future<void> fetchAllActivitiesNewCustomerCount() async {
    newCustomer_ActiveCount = 0;
    newCustomer_PendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
          .where("CUSTOMER_STATUS", isEqualTo: 'ACTIVE')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW CUSTOMER')
          .where("CUSTOMER_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),
    ]);

    newCustomer_ActiveCount = results[0].count ?? 0;
    newCustomer_PendingCount = results[1].count ?? 0;

    notifyListeners();
  }

// Assuming selectedCategoryNotifier is a separate ValueNotifier

  Future<void> fetchAllActivitiesServiceRequestCount() async {
    serviceRequest_ResolvedCount = 0;
    serviceRequest_PendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'SERVICE_REQUEST')
          .where("CUSTOMER_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'SERVICE_REQUEST')
          .where("CUSTOMER_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),
    ]);

    serviceRequest_ResolvedCount = results[0].count ?? 0;
    serviceRequest_PendingCount = results[1].count ?? 0;

    notifyListeners();
  }

  Future<void> fetchAllActivitiesReturnProductCount() async {
    returnProduct_CompletedCount = 0;
    returnProduct_PendingCount = 0;
    returnProduct_AllCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'PRODUCT RETURN')
          .where("RETURN_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'PRODUCT RETURN')
          .where("RETURN_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),
      collection.where("CALL_TYPE", isEqualTo: 'PRODUCT RETURN').count().get(),
    ]);
    print(returnProduct_CompletedCount);
    print(returnProduct_PendingCount);
    print("returnProduct_PendingCount");
    returnProduct_CompletedCount = results[0].count ?? 0;
    returnProduct_PendingCount = results[1].count ?? 0;
    returnProduct_AllCount = results[2].count ?? 0;

    notifyListeners();
  }

  Future<void> fetchAllNewConnectionCount() async {
    newConnection_CompletedCount = 0;
    newConnection_PendingCount = 0;
    newConnection_AllCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW_CONNECTION')
          .where("CUSTOMER_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'NEW_CONNECTION')
          .where("CUSTOMER_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),
      collection.where("CALL_TYPE", isEqualTo: 'NEW_CONNECTION').count().get(),
    ]);

    newConnection_CompletedCount = results[0].count ?? 0;
    newConnection_PendingCount = results[1].count ?? 0;
    newConnection_AllCount = results[2].count ?? 0;
    notifyListeners();
  }

  Future<void> fetchAllActivitiesOtherCount() async {
    other_CompletedCount = 0;
    other_PendingCount = 0;

    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'OTHERCALL')
          .where("CALL_TYPE_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),
      collection
          .where("CALL_TYPE", isEqualTo: 'OTHERCALL')
          .where("CALL_TYPE_STATUS", isEqualTo: 'PENDING')
          .count()
          .get(),
    ]);

    other_CompletedCount = results[0].count ?? 0;
    other_PendingCount = results[1].count ?? 0;

    notifyListeners();
  }

  Future<void> fetchAllVacationCount() async {
    print("cliledd");
    vacationCount = 0;
    final collection =
        FirebaseFirestore.instance.collection("CUSTOMER_CARE_LOGS");

    final results = await Future.wait([
      collection
          .where("CALL_TYPE", isEqualTo: 'MARK VACATION')
          // .where("CUSTOMER_STATUS", isEqualTo: 'COMPLETED')
          .count()
          .get(),
    ]);

    vacationCount = results[0].count ?? 0;
    print(vacationCount);
    print("vacationCountvacationCount");
    notifyListeners();
  }

  List<NotificationModelCustCare> notificationModelList = [];
  bool loadNotifications = false;

  Future<void> fetchNotifications() async {
    notificationModelList.clear();
    loadNotifications = true;
    notifyListeners();
    try {
      var query = await db
          .collection("NOTIFICATIONS")
          .where("NOTIFICATION_JOB_ROLE", arrayContains: "Customer Care")
          .get();

      final String trimmedRegion = _regionId.trim();

      List<NotificationModelCustCare> list = [];
      if (query.docs.isNotEmpty) {
        for (var doc in query.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final regions =
              List<String>.from(data["NOTIFICATION_REGION_ID"] ?? []);
          if (trimmedRegion.isNotEmpty &&
              !regions.any((r) => r.trim() == trimmedRegion)) {
            continue;
          }
          list.add(NotificationModelCustCare(
              docId: doc.id,
              title: data["NOTIFICATION_TITLE"] ?? "",
              description: data["NOTIFICATION_DESCRIPTION"] ?? "",
              dateTime:
                  (data["NOTIFICATION_ADDED_TIME"] as Timestamp?)?.toDate() ??
                      DateTime.now()));
        }
      }
      list.sort((a, b) => b.dateTime.compareTo(a.dateTime));
      notificationModelList = list;
    } catch (e) {
      print("failed to fetch notifications :$e");
    }
    loadNotifications = false;
    notifyListeners();
  }

  ///return product section

// Text controllers for return quantities
  TextEditingController fiveGallonReturnController = TextEditingController();
  Map<String, TextEditingController> productReturnControllers = {};

// Method to get or create a controller for a specific product
  TextEditingController getProductReturnController(String productId) {
    if (!productReturnControllers.containsKey(productId)) {
      productReturnControllers[productId] = TextEditingController();
    }
    return productReturnControllers[productId]!;
  }

// Method to clear all return controllers
  void clearReturnControllers() {
    fiveGallonReturnController.clear();
    selectedPhoneOrderRouteId = null;
    productReturnControllers.forEach((key, controller) {
      controller.clear();
    });
  }

// Method to dispose controllers
  void disposeReturnControllers() {
    fiveGallonReturnController.dispose();
    productReturnControllers.forEach((key, controller) {
      controller.dispose();
    });
    productReturnControllers.clear();
  }

// Method to get return data for submission
  Map<String, dynamic> getReturnData(Map<String, dynamic> inHandProductData) {
    print(inHandProductData);
    print("inHandProductDatainHandProductData");
    Map<String, dynamic> mainProductMap;
    Map<String, dynamic> allProductsMap;

    Map<String, dynamic> returnData = {
      'fiveGallonBottle': {
        'quantity': double.tryParse(fiveGallonReturnController.text) ?? 0.0,
      },
      'products': {},
      'returnDate': returnProductDate,
      'customerMessage': messageController.text,
    };

    // Add product return quantities
    productReturnControllers.forEach((productId, controller) {
      double quantity = double.tryParse(controller.text) ?? 0.0;
      if (quantity > 0) {
        returnData['products'][productId] = {
          'quantity': quantity,
          'productName': inHandProductData['products'][productId]['name'],
        };
      }
    });

    return returnData;
  }

  bool returnLoading = false;

  void returnLoadingFun(bool value) {
    returnLoading = value;
    notifyListeners();
  }

  Future<bool> submitReturnRequest(
    String customerId,
    String routeId,
    String routeNo, {
    required Map<String, dynamic> returnData,
    String? docId,
    required BuildContext context,
  }) async {
    try {
      markLoadingFun(true);
      if (returnData == null) {
        debugPrint('Return date not set');
        return false;
      }

      print("called1");

      final prefs = await SharedPreferences.getInstance();
      String forwardedById = prefs.getString('id') ?? 'Unknown';
      String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';
      String? type = prefs.getString('Designation');
      final pro = Provider.of<ActivityLogsProvider>(context, listen: false);

      PendingTaskProviderNew pendingTaskNew =
          Provider.of<PendingTaskProviderNew>(context, listen: false);

      // Get selected job role
      final selectedJobRoll = fetchReturnJobRolesList.firstWhere(
        (role) => role.isJobRollSelected,
        orElse: () => JobRolls(
            isJobRollSelected: false, jobRollID: '', jobRollName: 'No Role'),
      );
      print("called2222");

      // Fetch customer data
      final customerRef =
          FirebaseFirestore.instance.collection('CUSTOMERS').doc(customerId);
      DocumentSnapshot customerDoc = await customerRef.get();
      if (!customerDoc.exists) {
        debugPrint('Customer $customerId not found');
        markLoadingFun(false);
        return false;
      }
      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;
      print("called3333");
      print(routeId);
      String key = docId ?? DateTime.now().millisecondsSinceEpoch.toString();

      Map<String, dynamic>? oldDocData;
      if (docId != null) {
        DocumentSnapshot oldDoc = await FirebaseFirestore.instance
            .collection("PRODUCT RETURN")
            .doc(docId)
            .get();
        if (oldDoc.exists) {
          oldDocData = oldDoc.data() as Map<String, dynamic>?;
        } else {
          oldDoc = await FirebaseFirestore.instance
              .collection("CUSTOMER_CARE_PENDING_TASKS")
              .doc(docId)
              .get();
          if (oldDoc.exists) {
            oldDocData = oldDoc.data() as Map<String, dynamic>?;
          } else {
            oldDoc = await FirebaseFirestore.instance
                .collection("CUSTOMER_CARE_LOGS")
                .doc(docId)
                .get();
            if (oldDoc.exists) {
              oldDocData = oldDoc.data() as Map<String, dynamic>?;
            }
          }
        }
      }

      // -- Prefixes for search
      Set<String> prefixes = {};
      void addPrefixes(String str) {
        for (int i = 1; i <= str.length; i++) {
          prefixes.add(str.substring(0, i));
        }
      }

      addPrefixes(
          (customerData['CUSTOMER_NAME'] ?? '').toString().toLowerCase());
      addPrefixes((customerData['CUSTOMER_PHONE'] ?? '').toString());
      addPrefixes((customerData['CUSTOMER_CODE'] ?? '').toString());
      addPrefixes(key.toLowerCase());
      addPrefixes(customerId.toLowerCase());

      // Prepare ticket data
      final ticketData = {
        'ORDER_NUMBER': docId != null
            ? (oldDocData?['ORDER_NUMBER'] ?? generateShortOrderNumber('RP'))
            : generateShortOrderNumber('RP'),
        'CUSTOMER_ID': customerId,
        'BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? '',
        'CUSTOMER_PRICE': customerData['CUSTOMER_PRICE'] ?? 0.0,
        'BUILDING_NUMBER': customerData['BUILDING_NUMBER'] ?? '',
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] ?? '',
        'FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'REGION': customerData['REGION'] ?? '',
        'REGION_ID': customerData['REGION_ID'] ?? '',
        'ROUTE_NUMBER': customerData['ROUTE_NUMBER'] ?? '',
        'ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'LOCATION': customerData['LOCATION'] ?? '',
        'STREET_NAME': customerData['STREET_NAME'] ?? '',
        'LAND_MARK': customerData['LAND_MARK'] ?? '',
        'ADDED_BY_NAME': forwardedByName,
        'ADDED_BY_ID': forwardedById,
        'ADDED_BY_DESIGNATION': designationID,
        'SEARCHABLE_FIELD': prefixes.toList(),

        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': forwardedById,
        'ROLE': selectedJobRoll.jobRollID,
        'ASSIGNED_TO': selectedJobRoll.jobRollName,
        'ASSIGNED_ROUTE': routeId,
        'ASSIGNED_ROUTE_NO': routeNo,
        'ASSIGNED_EXECUTIVE_STAFF_ID':
            selectedExecutive.map((a) => a.agentID).toList(),
        'ASSIGNED_STAFF_ID': selectedExecutive.map((a) => a.agentID).toList(),
        "ASSIGNED_EXECUTIVE_STAFF_NAME":
            selectedExecutive.map((a) => a.agentName).toList(),
        "ASSIGNED_STAFF_NAME":
            selectedExecutive.map((a) => a.agentName).toList(),
        // selectedAgents.isNotEmpty ? selectedAgents.map((a) => a.agentName).toList()
        // : selectedExecutive.map((a) => a.agentName).toList(),
        'COMPLAINT_BRIEF': returnData['customerMessage'] ?? '',
        'CUSTOMER_MESSAGE': returnData['customerMessage'] ?? '',
        'ADDED_BY_DATE_MILLIS': FieldValue.serverTimestamp(),
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "PRODUCT RETURN",
        // 'PRODUCT_RETURN_DATE': returnData!.toIso8601String(),
        'PRODUCT_RETURN_DATA': returnData,
        'RETURN_STATUS': 'PENDING',
        'ADDED_ADMIN_TYPE': type,
        "CALLED_STATUS": "Pending",
        "RETURN_DATE": returnProductDateNew,
        "EFFECTIVE_DATE": returnProductDateNew,
        "ASSIGNED_ROUTE": routeNo,
        'SELECTED_CHANNEL': selectedActionLabel,
      };
      if (selectedPhoneOrderRouteId != null) {
        ticketData['ASSIGNED_ROUTE'] = selectedPhoneOrderRouteId;
        ticketData['ASSIGNED_REGION_ID'] = selectedPhoneOrderRegionId ?? '';
        ticketData['ASSIGNED_REGION'] = selectedPhoneOrderRegionName ?? '';
      } else {
        ticketData['ASSIGNED_ROUTE'] = routeNo;
      }

      if (compressedImage != null) {
        ticketData['image'] =
            Blob(compressedImage!); // Adjust if Blob is required
      }

      final db = FirebaseFirestore.instance;

      // Create a Firestore batch
      WriteBatch batch = db.batch();

      // Update or create ticket data
      batch.set(db.collection("PRODUCT RETURN").doc(key), ticketData,
          SetOptions(merge: true));
      batch.set(db.collection("CUSTOMER_LOGS").doc(key), ticketData,
          SetOptions(merge: true));
      print(designationID);
      print(selectedJobRoll.jobRollID);
      print("selectedJobRoll.jobRollID");
      if (designationID != selectedJobRoll.jobRollID) {
        // Fetch data from CUSTOMER_CARE_PENDING_TASKS
        final pendingDoc =
            await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(key).get();

        if (pendingDoc.exists) {
          final pendingData = pendingDoc.data() ?? {};
          // Merge pendingData with map
          ticketData.addAll(pendingData);

          // Write merged data to CUSTOMER_CARE_LOGS
          await db
              .collection("CUSTOMER_CARE_LOGS")
              .doc(key)
              .set(ticketData, SetOptions(merge: true));

          // Delete the document from CUSTOMER_CARE_PENDING_TASKS
          await db.collection("CUSTOMER_CARE_PENDING_TASKS").doc(key).delete();
        } else {
          // If pending document doesn't exist, write map to CUSTOMER_CARE_LOGS
          await db
              .collection("CUSTOMER_CARE_LOGS")
              .doc(key)
              .set(ticketData, SetOptions(merge: true));
        }
      } else {
        await db
            .collection("CUSTOMER_CARE_PENDING_TASKS")
            .doc(key)
            .set(ticketData, SetOptions(merge: true));
      }

      // Commit the batch
      await batch.commit();

      // Fetch updated logs and tasks
      pro.fetchLastThreeActivityLogs(pro.selectedCustomerID);
      if (docId != null && docId.isNotEmpty) {
        PendingTasksProvider pendingTaskPro =
            Provider.of<PendingTasksProvider>(context, listen: false);
        print(selectedCategory);
        print("selectedCategory111233");
        pendingTaskPro.fetchInitalPendingTasks(
            pendingTaskNew.selectedCategory, context);
      }

      markLoadingFun(false);
      clearCustomerMessage();
      clearReturnControllers();
      debugPrint(
          'Product return ${docId != null ? 'updated' : 'requested'} successfully');
      return true;
    } catch (e) {
      debugPrint(
          'Error ${docId != null ? 'updating' : 'requesting'} product return: $e');
      markLoadingFun(false);
      return false;
    }
  }

  String getNextDeliveryDate(String serviceDayString) {
    if (serviceDayString == "-" || serviceDayString.trim().isEmpty) return "-";

    // Map service day string to weekday number (Mon = 1, Sun = 7)
    // Use lowercase keys for case-insensitive lookup
    final Map<String, int> weekdayMap = {
      "monday": DateTime.monday,
      "tuesday": DateTime.tuesday,
      "wednesday": DateTime.wednesday,
      "thursday": DateTime.thursday,
      "friday": DateTime.friday,
      "saturday": DateTime.saturday,
      "sunday": DateTime.sunday,
    };

    List<String> days = serviceDayString
        .split(",")
        .map((e) => e.trim().toLowerCase())
        .where((e) => e.isNotEmpty)
        .toList();

    if (days.isEmpty) return "-";

    DateTime now = DateTime.now();
    // Use reset time to compare only dates
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime? soonestDate;

    for (String day in days) {
      if (!weekdayMap.containsKey(day)) continue;

      int todayWeekday = today.weekday; // 1 = Monday, ... 7 = Sunday
      int serviceWeekday = weekdayMap[day]!;

      DateTime nextDate;

      if (todayWeekday == serviceWeekday) {
        nextDate = today;
      } else if (todayWeekday < serviceWeekday) {
        int diff = serviceWeekday - todayWeekday;
        nextDate = today.add(Duration(days: diff));
      } else {
        int diff = (7 - todayWeekday) + serviceWeekday;
        nextDate = today.add(Duration(days: diff));
      }

      if (soonestDate == null || nextDate.isBefore(soonestDate)) {
        soonestDate = nextDate;
      }
    }

    if (soonestDate == null) return "-";

    return DateFormat("dd-MM-yyyy").format(soonestDate);
  }

  void selectJobRole(String roleName) {
    for (var role in jobRollsList) {
      role.isJobRollSelected = (role.jobRollName == roleName);
    }
  }

  Future<void> fetchSalesExecitiveAddCustomer(
    String query,
    BuildContext context,
  ) async {
    try {
      isLoadingExecutive = true;
      salesExecutiveList.clear();

      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Sales Executive')
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        print("hehasjdassadasdasdasd");
        for (var doc in querySnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          salesExecutiveList.add(
            Callbackmodel(
              agentName: data['STAFF_NAME'] ?? '',
              agentID: doc.id,
              agentPhone: data['STAFF_PHONE'] ?? '',
            ),
          );
        }
      }
    } catch (e) {
      print("Error fetching Sales Managers: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error fetching agents: $e')),
      );
    } finally {
      isLoadingExecutive = false;
    }
    notifyListeners();
  }

  Future<void> fixAddedDateForCustomers() async {
    final customersRef = FirebaseFirestore.instance.collection('CUSTOMERS');
    final now = DateTime.now();
    final threeMonthsAgo = now.subtract(const Duration(days: 90));
    final random = Random();

    firestore.QueryDocumentSnapshot? lastDoc;
    bool hasMore = true;
    int processed = 0;

    while (hasMore) {
      // Fetch 500 docs at a time
      firestore.Query query = customersRef.limit(500);
      if (lastDoc != null) {
        query = query.startAfterDocument(lastDoc);
      }

      final snapshot = await query.get();

      if (snapshot.docs.isEmpty) {
        hasMore = false;
        break;
      }

      final batch = FirebaseFirestore.instance.batch();

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;

        // Skip if already has ADDED_DATE
        if (data.containsKey('ADDED_DATE')) continue;

        Timestamp? addedDate;

        // Case 1: use ADDED_BY_DATE_MILLIS
        if (data.containsKey('ADDED_BY_DATE_MILLIS')) {
          try {
            final millis = data['ADDED_BY_DATE_MILLIS'];
            if (millis != null) {
              final dateTime = DateTime.fromMillisecondsSinceEpoch(millis);
              addedDate = Timestamp.fromDate(dateTime);
            }
          } catch (e) {
            print("Invalid millis for doc ${doc.id}: $e");
          }
        }

        // Case 2: fallback random date in last 3 months
        if (addedDate == null) {
          final daysDiff = now.difference(threeMonthsAgo).inDays;
          final randomDays = random.nextInt(daysDiff + 1);
          final randomDate = threeMonthsAgo.add(Duration(days: randomDays));
          addedDate = Timestamp.fromDate(randomDate);
        }

        batch.update(doc.reference, {'ADDED_DATE': addedDate});
        processed++;
      }

      // Commit the batch
      await batch.commit();
      print("âœ… Processed $processed docs so far...");

      lastDoc = snapshot.docs.last;
    }

    print("ðŸŽ‰ Migration finished. Total processed: $processed");
  }

  List<PreviousRouteModel> previousRouteList = [];

  PreviousRouteModel? selectedPreviousRoute;

  getPreviousRoutes(String customerId) async {
    previousRouteList.clear();
    isLoadingPreviousRoutes = true;
    notifyListeners();
    await db.collection('CUSTOMERS').doc(customerId).get().then((value) {
      if (value.exists) {
        final data = value.data();

        if (data != null && data.containsKey('ROUTE_NUMBER')) {
          final currentRoute = data['ROUTE_NUMBER'];
          previousRouteList.add(PreviousRouteModel(
            data['REGION_ID'] ?? "",
            data['REGION'] ?? "",
            data['ROUTE_ID'] ?? "",
            data['ROUTE_NUMBER'] ?? "",
            "CURRENT ROUTE",
          ));
        }

        if (data != null && data.containsKey('PREVIOUS_ROUTES')) {
          final List<dynamic> routes = data['PREVIOUS_ROUTES'];

          for (var ele in routes) {
            previousRouteList.add(
              PreviousRouteModel(
                ele['REGION_ID'] ?? '',
                ele['REGION'] ?? '',
                ele['ROUTE_ID'] ?? '',
                ele['ROUTE_NUMBER'] ?? '',
                ele['ROUTE_STATUS'] ?? '',
              ),
            );
          }
        }
      }
    });
    isLoadingPreviousRoutes = false;
    notifyListeners();
  }

  bool isPreviousRouteSelected(PreviousRouteModel route) {
    if (selectedPreviousRoute != null) {
      return selectedPreviousRoute!.routeId == route.routeId;
    } else {
      return false;
    }
  }

  void togglePreviousRouteSelection(PreviousRouteModel route) {
    selectedPreviousRoute = route;
    notifyListeners();
  }

  ///****************** NEW ACTIVITIES STRUCTURE**************************///
  String _selectedCategory = 'All';
  int _currentActivitiesPage = 1;
  int _totalPages = 10;
  String _searchActivitiesQuery = '';
  bool _isCollapsed = false;

  String get selectedCategory => _selectedCategory;

  int get currentActivitiesPage => _currentActivitiesPage;

  int get totalActivitiesPages => _totalPages;

  String get searchActivitiesQuery => _searchActivitiesQuery;

  bool get isCollapsed => _isCollapsed;

  int selectedTaskIndex = 0;
  int selectedActivityIndex = 0;

  ValueNotifier<String> thisPage = ValueNotifier("listing");

  changeThisPageValue(String page) {
    thisPage.value = page.toLowerCase();
    if (page == 'description') {
      _isCollapsed = true;
    }
    notifyListeners();
  }

  void selectActivityIndex(int index) {
    selectedActivityIndex = index;
    notifyListeners();
  }

  void selectCategory(String category) {
    print("selected categoryyyyyyyyyyyyyyyyyyyy $category");
    thisPage.value = 'listing';
    _selectedCategory = category;
    _currentActivitiesPage = 1;
    switch (category) {
      case 'All':
        // fetchActivityRegions();
        applyInitialActivityFilter("ALL");
        Future.microtask(() {
          fetchTicketCounts();
          fetchAllActivitiesTicketRaisedCount();
        });
        break;
      case 'Tickets Raised':
        // fetchActivityRegions();
        applyInitialActivityFilter("TICKET");
        Future.microtask(() {
          fetchTicketCounts();
          fetchAllActivitiesTicketRaisedCount();
        });
        break;
      case 'Phone Orders':
        // fetchActivityRegions();

        applyInitialActivityFilter("PHONEORDER");
        Future.microtask(() {
          fetchAllActivitiesPhoneOrderCount();
        });
        break;
      case 'Location Shifted':
        // fetchActivityRegions();
        applyInitialActivityFilter("SHIFT_LOCATION");
        Future.microtask(() {
          fetchAllActivitiesLocationShiftedCount();
        });
        break;
      case 'On Vacation':
        // fetchActivityRegions();
        applyInitialActivityFilter("MARK VACATION");
        Future.microtask(() {
          fetchAllVacationCount();
        });
        break;
      case 'Return Product':
        // fetchActivityRegions();

        applyInitialActivityFilter("PRODUCT RETURN");
        Future.microtask(() {
          fetchAllActivitiesReturnProductCount();
        });
        break;
      case 'Other':
        // fetchActivityRegions();

        applyInitialActivityFilter("OTHERCALL");
        Future.microtask(() {
          fetchAllActivitiesOtherCount();
        });
        break;
      case 'New Connection':
        // fetchActivityRegions();

        applyInitialActivityFilter("NEW_CONNECTION");
        Future.microtask(() {
          fetchAllNewConnectionCount();
        });
        break;
      case 'Service Request':
        // fetchActivityRegions();

        applyInitialActivityFilter("SERVICE_REQUEST");
        Future.microtask(() {
          fetchAllActivitiesServiceRequestCount();
        });
        break;
      case 'New Customer':
        // fetchActivityRegions();

        applyInitialActivityFilter("NEW CUSTOMER");
        Future.microtask(() {
          fetchAllActivitiesNewCustomerCount();
        });
        break;
      case 'Existing Customer':
        // fetchActivityRegions();
        applyInitialActivityFilter("EXISTING CUSTOMER");
        break;
      default:
        // fetchActivityRegions();
        // fetchAllActivitiesCount();
        applyInitialActivityFilter("");
        break;
    }
    notifyListeners();
  }

  void setCurrentPage(int page) {
    _currentActivitiesPage = page;
    notifyListeners();
  }

  void setActivitiesSearchQuery(String query) {
    _searchActivitiesQuery = query;
    notifyListeners();
  }

  void toggleCollapse() {
    _isCollapsed = !_isCollapsed;
    notifyListeners();
  }

// List<PendingTask> get filteredTasks {
//   List<PendingTask> tasks = _demoTasks;
//
//   if (_selectedCategory != 'All') {
//     tasks = tasks.where((task) => task.type == _selectedCategory).toList();
//   }
//
//   if (_searchQuery.isNotEmpty) {
//     tasks = tasks.where((task) =>
//     task.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
//         task.assignee.toLowerCase().contains(_searchQuery.toLowerCase())
//     ).toList();
//   }
//
//   return tasks;
// }

// Map<String, int> get categoryCounts {
//   Map<String, int> counts = {};
//   for (var task in _demoTasks) {
//     counts[task.type] = (counts[task.type] ?? 0) + 1;
//   }
//   counts['All'] = _demoTasks.length;
//   return counts;
// }
  ///fetch customers section
// 🔹 Customer data lists
  List<CustomerReportModel> customersReportList = [];
  List<CustomerReportModel> filterCustomersReportList = [];

// 🔹 Pagination
  int customersPageSize = 50;
  int customersCurrentPageIndex = 0;
  int customersTotalPages = 0;

// 🔹 Count info
  int customersDocCount = 0; // Total filtered count (nbHits)
  int currentPageCount = 0; // Current page item count

  Map<String, int> customerCounts = {'ACTIVE': 0, 'VACATION': 0, 'INACTIVE': 0};
  bool isLoadingCustomers = false;
// 🔹 Other states
  bool isUsingAlgolia = false;

  bool hasActiveFilters({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      regionQuery,
      statusQuery,
      routeNumber,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  void _processFetchedDataForCustomers(List<CustomerReportModel> results) {
    customersReportList = results;
    filterCustomersReportList = List<CustomerReportModel>.from(results);
    notifyListeners();
  }

  void assignSerialNumbers(List<CustomerReportModel> list, {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNo = start + i;
    }
  }

  Future<void> fetchInitialCustomersReport({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingCustomers = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveFilters(
        queryText: queryText,
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
      );

      isUsingAlgolia = true;
      customersCurrentPageIndex = 0;

      final results = await searchAllCustomers(
        queryText: queryText,
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
        page: 0,
      );
      assignSerialNumbers(results,
          start: customersCurrentPageIndex * customersPageSize + 1);
      _processFetchedDataForCustomers(results);
    } catch (e, st) {
      print("Error in fetchInitialCustomersReport: $e\n$st");
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

// ✅ ADD THESE NEW PROPERTIES:
  List<String> _selectedDeliveryDays =
      []; // Array to store multiple selected days
  List<String> get selectedDeliveryDays => _selectedDeliveryDays;

// ✅ WITH THIS NEW METHOD:
  void setDeliveryDayName(String? dayName, int index) {
    final validDays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Saturday',
      'Sunday'
    ];

    if (dayName != null && !validDays.contains(dayName)) {
      debugPrint('Invalid delivery day: $dayName');
      _selectedDeliveryDays.clear();
      customerDeliveryDayNameController.text = '';
    } else {
      // For multiple selection: add to array if not already present
      if (dayName != null) {
        if (!_selectedDeliveryDays.contains(dayName)) {
          _selectedDeliveryDays.add(dayName);
        }
        // Update controller to show all selected days
        customerDeliveryDayNameController.text =
            _selectedDeliveryDays.join(', ');
      } else {
        _selectedDeliveryDays.clear();
        customerDeliveryDayNameController.text = '';
      }
    }
    notifyListeners();
  }

// ✅ ADD THIS NEW METHOD to remove a day:
  void removeDeliveryDay(String dayName) {
    _selectedDeliveryDays.remove(dayName);

    if (_selectedDeliveryDays.isNotEmpty) {
      customerDeliveryDayNameController.text = _selectedDeliveryDays.join(', ');
    } else {
      customerDeliveryDayNameController.text = '';
    }
    notifyListeners();
  }

// ✅ ADD THIS NEW METHOD to clear all:
  void clearAllDeliveryDays() {
    _selectedDeliveryDays.clear();
    customerDeliveryDayNameController.text = '';
    notifyListeners();
  }

  void addAllDeliveryDays(List<String> days) {
    _selectedDeliveryDays.clear();
    _selectedDeliveryDays.addAll(days);
    customerDeliveryDayNameController.text = _selectedDeliveryDays.join(', ');
    notifyListeners();
  }

  Future<void> fetchCustomersReportAtPage(
    int pageIndex, {
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingAlgolia) return;
    if (pageIndex < 0 || pageIndex >= customersTotalPages) return;

    isLoadingCustomers = true;
    notifyListeners();

    try {
      final results = await searchAllCustomers(
        page: pageIndex,
        queryText: queryText,
        routeNumber: routeNumber,
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        fromDate: fromDate,
        toDate: toDate,
      );
      assignSerialNumbers(
        results,
        start: pageIndex * customersPageSize + 1,
      );
      customersCurrentPageIndex = pageIndex;

      _processFetchedDataForCustomers(results);
    } catch (e) {
      print("Error fetching Algolia page $pageIndex: $e");
    } finally {
      isLoadingCustomers = false;
      notifyListeners();
    }
  }

  ///search customers

  Future<List<CustomerReportModel>> searchAllCustomers({
    String? queryText,
    String? regionQuery,
    String? statusQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      // isLoadingCustomers = true;
      // notifyListeners();

      // 🔹 Step 1: Build filters dynamically
      final filters = buildAlgoliaFilters(
        regionQuery: regionQuery,
        statusQuery: statusQuery,
        routeNumber: routeNumber,
        fromDate: fromDate,
        toDate: toDate,
      );

      // 🔹 Step 4: Main Algolia search
      final searchParams = SearchForHits(
        indexName: 'customer care advanced search',
        query: queryText?.trim() ?? "",
        hitsPerPage: customersPageSize,
        page: page,
        filters: filters,
        restrictSearchableAttributes: [
          'CUSTOMER_NAME',
          'CUSTOMER_ID',
          'CUSTOMER_CODE',
          'CUSTOMER_PHONE'
        ],
      );

      final response = await _client.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      // Pagination info
      customersDocCount = result['nbHits'] ?? hits.length;
      customersTotalPages = result['nbPages'] ?? 1;
      customersCurrentPageIndex = result['page'] ?? 0;

      print(
          "✅ Total Filtered Customers: $customersDocCount | This Page: ${hits.length}");

      // 🔹 Step 5: Convert Algolia hits to model
      final customersList = hits.map((hit) {
        final map = Map<String, dynamic>.from(hit as Map);

        // 🧹 Clean up heavy image data
        // Remove heavy image
        final image = map['image'];
        if (image is Map && image.containsKey('_byteString') ||
            image is String && image.length > 5000) {
          map.remove('image');
        }

        return CustomerReportModel.fromMap(map);
      }).toList();

      _fetchStatusCounts(filters, queryText);

      return customersList;
    } catch (e, st) {
      print("❌ Algolia search error: $e\n$st");
      // isLoadingCustomers = false;
      // notifyListeners();
      return [];
    }
  }

  String? buildAlgoliaFilters({
    String? regionQuery,
    String? statusQuery,
    String? routeNumber,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    final filters = <String>[];

    final fields = {
      'ROUTE_NUMBER': routeNumber == "Route" ? null : routeNumber,
      'REGION': regionQuery == "Region" ? null : regionQuery,
      'CUSTOMER_STATUS': statusQuery == "Selected Status" ? null : statusQuery,
    };

    fields.forEach((key, value) {
      if (value != null && value.trim().isNotEmpty) {
        filters.add('$key:"$value"');
      }
    });

    if (fromDate != null && toDate != null) {
      final start = DateTime(fromDate.year, fromDate.month, fromDate.day);
      final end =
          DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);

      filters.add(
        'ADDED_DATE >= ${start.millisecondsSinceEpoch} AND ADDED_DATE <= ${end.millisecondsSinceEpoch}',
      );
    }

    return filters.isEmpty ? null : filters.join(' AND ');
  }

  Future<void> _fetchStatusCounts(
      String? baseFilters, String? queryText) async {
    final statuses = ['ACTIVE', 'VACATION', 'INACTIVE'];

    final futures = statuses.map((status) {
      final filter = [
        if (baseFilters != null) baseFilters,
        'CUSTOMER_STATUS:"$status"',
      ].join(' AND ');
      return _client.search(
        searchMethodParams: SearchMethodParams(
          requests: [
            SearchForHits(
                indexName: 'customer care advanced search',
                query: queryText?.trim() ?? "",
                hitsPerPage: 0,
                filters: filter,
                restrictSearchableAttributes: [
                  'CUSTOMER_NAME',
                  'CUSTOMER_ID',
                  'CUSTOMER_CODE',
                  'CUSTOMER_PHONE'
                ])
          ],
        ),
      );
    }).toList();

    final responses = await Future.wait(futures);

    final Map<String, int> counts = {};

    for (int i = 0; i < statuses.length; i++) {
      final result = responses[i].results.first;
      counts[statuses[i]] = result['nbHits'] ?? 0;
    }

    customerCounts = counts;
    notifyListeners();
  }

  ///get building by region
  List<BuildingNewModel> buildingList = [];
  BuildingNewModel? selectedBuilding;
  List<BuildingNewModel> buildingSuggestions = [];
  bool isSearchingBuildings = false;

  Future<void> searchBuildings(String query) async {
    if (query.isEmpty) {
      buildingSuggestions = [];
      notifyListeners();
      return;
    }

    isSearchingBuildings = true;
    notifyListeners();

    // If buildingList is already populated with all buildings, we can just filter it locally
    // Otherwise, we do a Firebase query
    if (buildingList.isNotEmpty) {
      buildingSuggestions = buildingList
          .where(
              (b) => b.buildingName.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } else {
      // Fallback to Firebase query if list is empty
      final snapshot = await FirebaseFirestore.instance
          .collection('BUILDINGS')
          .orderBy('BUILDING_NAME')
          .startAt([query.toLowerCase()])
          .endAt([query.toLowerCase() + '\uf8ff'])
          .limit(20)
          .get();

      buildingSuggestions = snapshot.docs
          .map((doc) => BuildingNewModel.fromFirestore(
              doc as QueryDocumentSnapshot<Map<String, dynamic>>))
          .toList();
    }

    isSearchingBuildings = false;
    notifyListeners();
  }

  List<BuildingNewModel> buildingNumberSuggestions = [];
  bool isSearchingBuildingNumbers = false;

  Future<void> searchBuildingNumbers(String query) async {
    if (query.isEmpty) {
      buildingNumberSuggestions = [];
      notifyListeners();
      return;
    }

    isSearchingBuildingNumbers = true;
    notifyListeners();

    if (buildingList.isNotEmpty) {
      buildingNumberSuggestions = buildingList
          .where((b) =>
              b.buildingNumber.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } else {
      final snapshot = await FirebaseFirestore.instance
          .collection('BUILDINGS')
          .orderBy('BUILDING_NUMBER')
          .startAt([query])
          .endAt([query + '\uf8ff'])
          .limit(20)
          .get();

      buildingNumberSuggestions = snapshot.docs
          .map((doc) => BuildingNewModel.fromFirestore(
              doc as QueryDocumentSnapshot<Map<String, dynamic>>))
          .toList();
    }

    isSearchingBuildingNumbers = false;
    notifyListeners();
  }

  Future<void> getBuildingsByRegion(String regionId,
      [String? locationName]) async {
    print(locationName);
    print("locationName123");
    buildingList.clear();
    selectedBuilding = null;

    if (regionId.isEmpty || regionId == '') {
      notifyListeners();
      return;
    }

    Query query = FirebaseFirestore.instance.collection('BUILDINGS');

    query = query.where('REGION', isEqualTo: regionId);
    if (locationName != null &&
        locationName.isNotEmpty &&
        locationName != '-') {
      query = query.where('LOCATION', isEqualTo: locationName);
    }

    final querySnapshot = await query.get();

    buildingList = querySnapshot.docs
        .map((doc) => BuildingNewModel.fromFirestore(
            doc as QueryDocumentSnapshot<Map<String, dynamic>>))
        .toList();

    print(buildingList.length);
    print("buildingList.length");
    notifyListeners();
  }

  Future<RouteModel?> fetchRouteModelByRouteNumber(
      String routeNumber, regionId) async {
    final snapshot = await FirebaseFirestore.instance
        .collection("ROUTES")
        .where("REGION_ID", isEqualTo: regionId)
        .where("ROUTE_NO", isEqualTo: routeNumber)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) return null;

    final doc = snapshot.docs.first;
    final data = doc.data() as Map<String, dynamic>;

    return RouteModel.fromFirestore(data);
  }

  Future<void> setRouteByRouteNumber(String routeNo, regionId) async {
    final routeModel = await fetchRouteModelByRouteNumber(routeNo, regionId);

    if (routeModel == null) {
      debugPrint("Route not found for route number: $routeNo");
      return;
    }
    _routeNo = routeModel.routeNo;
    _selectedRoutes = routeModel.routeNo;
    _routeID = routeModel.routeId;
    _regionId = routeModel.regionId;
    regionId = routeModel.regionId;

    notifyListeners();
  }

// bool addTicketToloader = false;

  void setLoading(bool value) {
    addTicketToloader = value;
    notifyListeners();
  }

  Future<void> exportCustomerReportExcel(
    BuildContext context,
    List<CustomerReportModel> customers,
  ) async {
    final workbook = xlsio.Workbook();
    final sheet = workbook.worksheets[0];

    sheet.name = "Customer Report";

    final headers = [
      "SL.No",
      "Region",
      "Route",
      "Customer Name",
      "Customer ID",
      "Joined Date",
      "Mobile Number",
      "Service Day",
      "DSR Bottles",
      "Address",
      "Building Name",
      "Floor Number",
      "Room Number",
      "Date Of Enquiry",
      "Follow Up Date",
      "Customer Status",
    ];

    // Title
    sheet.getRangeByIndex(1, 1, 1, headers.length).merge();

    final title = sheet.getRangeByIndex(1, 1);
    title.setText("Customer Report");
    title.cellStyle.bold = true;
    title.cellStyle.fontSize = 18;
    title.cellStyle.hAlign = xlsio.HAlignType.center;

    // Headers
    for (int i = 0; i < headers.length; i++) {
      final cell = sheet.getRangeByIndex(2, i + 1);

      cell.setText(headers[i]);
      cell.cellStyle.bold = true;
      cell.cellStyle.backColor = '#D9EAF7';
      cell.cellStyle.hAlign = xlsio.HAlignType.center;

      sheet.setColumnWidthInPixels(i + 1, 180);
    }

    // Data
    int row = 3;

    for (final customer in customers) {
      final joinedDate = customer.addedDate != null
          ? DateFormat('dd/MM/yyyy').format(customer.addedDate!)
          : '';

      final enquiryDate = customer.enquiryDate != null
          ? DateFormat('dd/MM/yyyy').format(customer.enquiryDate!)
          : '';

      final followUpDate = customer.followUpDate != null
          ? DateFormat('dd/MM/yyyy').format(customer.followUpDate!)
          : '';

      final rowData = [
        customer.serialNo.toString(),
        customer.region,
        customer.route,
        customer.customerName,
        customer.customerCode.isNotEmpty
            ? customer.customerCode
            : customer.customerId,
        joinedDate,
        customer.customerPhone,
        customer.serviceDay.join(', '),
        customer.dsrBottles.toString(),
        customer.location,
        customer.buildingName,
        customer.floor,
        customer.roomNumber,
        enquiryDate,
        followUpDate,
        customer.customerStatus,
      ];

      for (int col = 0; col < rowData.length; col++) {
        final cell = sheet.getRangeByIndex(row, col + 1);

        cell.setText(rowData[col]);
        cell.cellStyle.hAlign = xlsio.HAlignType.center;
        cell.cellStyle.vAlign = xlsio.VAlignType.center;
        cell.cellStyle.wrapText = true;
      }

      row++;
    }

    final bytes = workbook.saveAsStream();
    workbook.dispose();

    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    html.AnchorElement(href: url)
      ..setAttribute('download', 'Customer_Report.xlsx')
      ..click();

    html.Url.revokeObjectUrl(url);
  }

  void clearRemarkController() {
    tempRemarkController.clear();
    notifyListeners();
  }

  bool isEnableRemarkFeild = true;
  void disableRemarkFeild(bool value) {
    isEnableRemarkFeild = value;
    notifyListeners();
  }
}
