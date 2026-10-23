import 'package:riviere/Services/firestore_logger.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/utils/firebase_perf_helpers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';
import '../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../Customer Care (Web)/modalClass/Ticket.dart';
import '../../Customer Care (Web)/modalClass/activityModel.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../models/serviceAgreement_model.dart';

class CustomerDetailsProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  void fetchInHandProductData(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchInHandProductData',
    );
    inHandProductIsLoading = true;
    notifyListeners();
    try {
      final doc = await traceFuture(
        name: 'fetch_in_hand_product_data',
        operation: () => FirebaseFirestore.instance
            .collection('CUSTOMERS')
            .doc(customerId)
            .get(),
      );
      session.trackRead('CUSTOMERS', 'query', 1);
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        if (data["DSR_STATUS"] == "DSR_CLEARED" ||
            data["DSR_CLEARED"] == "YES" ||
            data["DSR_CLEARED"] == true) {
          inHandProductData = {};
        } else {
          inHandProductData = data['inHandProducts'] ?? {};
        }
        print('InHandProductData: $inHandProductData');
      } else {
        inHandProductData = {};
        print('No inHandProductData for customer $customerId');
      }
    } catch (e) {
      print('Error fetching inHandProductData: $e');
      inHandProductData = {};
    } finally {
      session.end();
    }
    inHandProductIsLoading = false;
    notifyListeners();
  }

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

  DateTime? _selectedfromDateforSales; // Default to current date

  // Getter
  DateTime? get selectedfromDaterorSales => _selectedfromDateforSales;

  // Method to update the date
  void fromDateforSales(DateTime? date) {
    _selectedfromDateforSales = date;
    notifyListeners();
  }

  DateTime? _selectedToDateforSales; // Default to current date

  // Getter
  DateTime? get selectedToDateforSales => _selectedToDateforSales;

  // Method to update the date
  void toDateforSales(DateTime? date) {
    _selectedToDateforSales = date;
    notifyListeners();
  }

  DateTime? _selectedfromDateforPhoneOrder; // Default to current date

  // Getter
  DateTime? get selectedfromDateforPhoneOrder => _selectedfromDateforPhoneOrder;

  // Method to update the date
  void fromDateforPhoneOrder(DateTime? date) {
    _selectedfromDateforPhoneOrder = date;
    notifyListeners();
  }

  DateTime? _selectedToDateforPhoneOrder; // Default to current date

  // Getter
  DateTime? get selectedToDateforPhoneOrder => _selectedToDateforPhoneOrder;

  // Method to update the date
  void toDateforPhoneOrder(DateTime? date) {
    _selectedToDateforPhoneOrder = date;
    notifyListeners();
  }

  TextEditingController marckVacationfromDate = TextEditingController();

  void clearField() {
    marckVacationfromDate.clear();
    notifyListeners();
  }

  DateTime? _selectedfromDateforPhoneOrderr; // Default to current date

  // Getter
  DateTime? get selectedfromDateforPhoneOrderr =>
      _selectedfromDateforPhoneOrder;

  // Method to update the date
  void fromDateforPhoneOrderr(DateTime? date) {
    _selectedfromDateforPhoneOrder = date;
    notifyListeners();
  }

  DateTime? _selectedToDateforPhoneOrderr; // Default to current date

  // Getter
  DateTime? get selectedToDateforPhoneOrderr => _selectedToDateforPhoneOrder;

  // Method to update the date
  void toDateforPhoneOrderr(DateTime? date) {
    _selectedToDateforPhoneOrder = date;
    notifyListeners();
  }

// Residence Customer List ..........................
  int currentIndexCustomer = 0;

  void updateIndexCustomer(int index) {
    currentIndexCustomer = index;
    notifyListeners();
  }

  String _selectedPTCategoryCustomer = "Call Back";

  String get selectedPTCategoryCustomer => _selectedPTCategoryCustomer;

  void setSelectedCategoryCustomer(String category) {
    _selectedPTCategoryCustomer = category;
    notifyListeners();
  }

  bool isExistingCustomerSalesMen = false;

  void existingCustomerSalseMen(bool value) {
    isExistingCustomerSalesMen = value;
    notifyListeners();
  }

  bool isSameAsMobileSalesMen = false;
  String whatsappNumberSalesMen = '';
  String mobileNumberSalesMen = '';

  void toggleSameAsMobileSalesMen(bool value) {
    isSameAsMobileSalesMen = value;
    whatsappNumberSalesMen = isSameAsMobileSalesMen ? mobileNumberSalesMen : '';
    notifyListeners();
  }

  // watchman
  bool isBachelorSalesMen = false;

  void toggleBachelorSalesMen(bool value) {
    isBachelorSalesMen = value;
    notifyListeners();
  }

  bool isBachelor = false;

  void toggleBachelor(bool value) {
    isBachelor = value;
    notifyListeners();
  }

  // Add Enquiry
  String currentIndexEnquiry = "";

  void updateIndexCustomerEnquiry(String type) {
    currentIndexEnquiry = type;
    notifyListeners();
  }

  bool isButtonClicked = false;

  // Toggle the state of the button click
  void toggleButton() {
    isButtonClicked = !isButtonClicked;
    notifyListeners();
  }

  // flowUp List Fuctions

  bool? showEditButton = false;

  void updateShowEditButton() {
    showEditButton = true;
    notifyListeners();
  }

  DateTime? _selectedUpdatedFollowUpDate;
  final DateFormat _formatter = DateFormat('dd-MM-yyyy');

  String get formattedDate => _selectedUpdatedFollowUpDate != null
      ? _formatter.format(_selectedUpdatedFollowUpDate!)
      : 'Select Date';

  void pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedUpdatedFollowUpDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedUpdatedFollowUpDate = pickedDate;
      notifyListeners();
    }
  }

  String selectedContainer = '';
  bool isSearchBarFocused = false;
  final TextEditingController searchController = TextEditingController();

  CustomerSearchProvider() {
    searchController.addListener(_onSearchChanged);
  }

  void setSearchBarFocus(bool isFocused) {
    isSearchBarFocused = isFocused;
    notifyListeners();
  }

  void onContainerSelected(String containerName) {
    selectedContainer = containerName;
    notifyListeners();
  }

  void clearContainer() {
    selectedContainer = '';
    notifyListeners();
  }

  void _onSearchChanged() {
    notifyListeners();
  }

  bool get shouldShowContainers {
    return isSearchBarFocused && selectedContainer.isEmpty;
  }

  String _selectedCategory = "New";

  String get selectedCategory => _selectedCategory;

  void setSelectedCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify listeners to rebuild the UI
  }

  ///Submit Shift Location Request

  TextEditingController regionCt = TextEditingController();
  TextEditingController routeCt = TextEditingController();
  TextEditingController locationCt = TextEditingController();
  TextEditingController buildingNameCt = TextEditingController();
  TextEditingController buildingNumberCt = TextEditingController();
  TextEditingController roomNumberCt = TextEditingController();
  TextEditingController roadNameCt = TextEditingController();
  TextEditingController streetNameCt = TextEditingController();
  TextEditingController floorCt = TextEditingController();
  TextEditingController remarksCt = TextEditingController();

  void clearShiftLocationControllers() {
    regionCt.clear();
    routeCt.clear();
    locationCt.clear();
    buildingNameCt.clear();
    buildingNumberCt.clear();
    roomNumberCt.clear();
    roadNameCt.clear();
    streetNameCt.clear();
    floorCt.clear();
    remarksCt.clear();
    notifyListeners();
  }

  Future<void> submitShiftLocation(
      BuildContext context,
      String requestId,
      String customerId,
      String regionId,
      String addedById,
      String addedByPhone,
      String addedByType,
      String addedByName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'submitShiftLocation',
    );
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );

      final adminProvider = Provider.of<AdminProvider>(context, listen: false);

      final Map<String, dynamic> requestData = {
        'REQUEST_ID': requestId,
        'CUSTOMER_ID': customerId,
        'SHIFTED_REGION': adminProvider.selectedBuildingRegion,
        'SHIFTED_REGION_ID': regionId,
        'SHIFTED_ROUTE_NUMBER': adminProvider.selectedBuildingRoute,
        'SHIFTED_LOCATION': adminProvider.selectedBuildingLocation,
        'SHIFTED_STREET_NAME': streetNameCt.text.trim(),
        'SHIFTED_MAIN_ROAD': roadNameCt.text.trim(),
        'SHIFTED_BUILDING_NAME': buildingNameCt.text.trim(),
        'SHIFTED_BUILDING_NUMBER': buildingNumberCt.text.trim(),
        'SHIFTED_FLOOR': floorCt.text.trim(),
        'SHIFTED_ROOM_NUMBER': roomNumberCt.text.trim(),
        'SHIFTED_LOCATION_REMARKS': remarksCt.text.trim(),
        'REQUEST_STATUS': 'PENDING',
        'REQUESTED_DATE': DateTime.now(),
        'ADDED_BY_TYPE': addedByType,
        'ADDED_BY_NAME': addedByName,
        'ADDED_BY_PHONE': addedByPhone,
        'ADDED_BY_ID': addedById
      };
      DocumentSnapshot customerDoc =
          await db.collection("CUSTOMERS").doc(customerId).get();
      session.trackRead('CUSTOMERS', 'query', 1);

      if (!customerDoc.exists) {}

      Map<String, dynamic> customerData =
          customerDoc.data() as Map<String, dynamic>;

      // Retrieve forwarded user details from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      String forwardedById = prefs.getString('id') ?? 'Unknown';
      String forwardedByName = prefs.getString('user_name') ?? 'Unknown';
      String designationID = prefs.getString('Designation_id') ?? 'Unknown';
      String? type = prefs.getString('Designation');

      DateTime shiftingDate = DateTime.now();
      final formattedDate = DateFormat('dd-MM-yyyy').format(shiftingDate!);

      final shiftData = {
        'CUSTOMER_ID': customerId,
        'CUSTOMER_CATEGORY': customerData['CUSTOMER_CATEGORY'] ?? '',
        'DELIVERY_DAY': customerData['DELIVERY_DAY'] is List
            ? customerData['DELIVERY_DAY']
            : (customerData['DELIVERY_DAY'] != null
                ? [customerData['DELIVERY_DAY']]
                : []),
        'SHIFTED_FLOOR': customerData['FLOOR'] ?? '',
        'CUSTOMER_NAME': customerData['CUSTOMER_NAME'] ?? '',
        'CUSTOMER_PHONE_NUMBERS': customerData['CUSTOMER_PHONE_NUMBERS'] ?? '',
        'CUSTOMER_PHONE': customerData['CUSTOMER_PHONE'] ?? '',
        'SHIFTED_ROOM_NUMBER': customerData['ROOM_NUMBER'] ?? '',
        'SHIFTED_ROUTE': customerData['ROUTE_NUMBER'] ?? '',
        'SHIFTED_REGION': customerData['REGION'] ?? '',
        'SHIFTED_BUILDING_NAME': customerData['BUILDING_NAME'] ?? '',
        'SHIFTED_LOCATION': adminProvider.selectedBuildingLocation,
        'REMARKS': remarksCt.text.trim(),
        'DSR_BOTTLES': customerData['DSR_BOTTLES'] ?? '',
        'ADDED_BY_NAME': forwardedByName,
        'DATE': DateTime.now().toLocal().toString().split(' ')[0],
        'TIME': DateTime.now().toLocal().toString().split(' ')[1],
        'FORWARDED_BY_ID': forwardedById,
        'FORWARDED_BY_NAME': forwardedByName,
        'CREATED_AT': FieldValue.serverTimestamp(),
        'CALL_TYPE': "SHIFT_LOCATION",
        // 'SHIFTING_DATE': _shiftingDate,
        'SHIFTING_DATE': formattedDate,
        'ADDED_ADMIN_TYPE': type,
        'REMARKS': remarksCt.text.trim(),
        'SEARCHABLE_FIELD': [
          customerData['CUSTOMER_NAME']?.toLowerCase() ?? '',
          customerData['CUSTOMER_PHONE'] ?? '',
          customerId.toLowerCase()
        ],
        // 'CUSTOMER_STATUS': "PENDING"
      };

      String key = DateTime.now().millisecondsSinceEpoch.toString();
      db
          .collection("CUSTOMER_LOGS")
          .doc(key)
          .set(shiftData, SetOptions(merge: true));
      session.trackWrite('CUSTOMERS', 'doc', 1);
      // db.collection("CUSTOMER_CARE_LOGS").doc(key).set(shiftData, SetOptions(merge: true));
      session.trackWrite('CUSTOMERS', 'doc', 1);
      await db
          .collection('SHIFT_LOCATION_REQUEST')
          .doc(requestId)
          .set(requestData);
      session.trackWrite('CUSTOMERS', 'doc');
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shift Location Request send successfully'),
          backgroundColor: Colors.green,
        ),
      );

      clearLocationFormFields(context);

      Navigator.pop(context);
    } catch (e) {
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('Error sending shift location request: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
      print('Error submitting location shift request: $e');
    } finally {
      session.end();
    }
  }

  ///Clear Submit Shift Location Request

  void clearLocationFormFields(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    streetNameCt.clear();
    roadNameCt.clear();
    regionCt.clear();
    adminProvider.updateBuildingRegion('');
    adminProvider.updateBuildingRoute('');
    adminProvider.updateBuildingLocation('');
    routeCt.clear();
    locationCt.clear();
    buildingNameCt.clear();
    buildingNumberCt.clear();
    floorCt.clear();
    roomNumberCt.clear();
    remarksCt.clear();
    locationCt.clear();
    routeCt.clear();
    notifyListeners();
  }

  List<ServiceAgreementModelForSalesman> customerSalesList = [];

  fetchSalesForCustomer(String customerId, var startDate, var endDate) async {
    customerSalesList.clear();

    dynamic startVal = startDate;
    dynamic endVal = endDate;

    if (startDate is DateTime) {
      startVal =
          "${startDate.year}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')} 00:00:00";
    }
    if (endDate is DateTime) {
      endVal =
          "${endDate.year}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')} 23:59:59";
    }

    final billQuerySnapshot = await db
        .collection("BILLS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .where("STATUS", isEqualTo: "COMPLETED")
        .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: startVal)
        .where('ADDED_BY_DATE', isLessThanOrEqualTo: endVal)
        .orderBy('ADDED_BY_DATE', descending: true)
        .get();

    if (billQuerySnapshot.docs.isNotEmpty) {
      customerSalesList.clear();
      for (var element in billQuerySnapshot.docs) {
        Map<String, dynamic> map = element.data();
        if (map["AGREEMENT_TYPE"]?.toString() == 'RETURN') continue;
        customerSalesList.add(ServiceAgreementModelForSalesman.fromMap(map));
        print(map);
      }
      notifyListeners();
    } else {
      customerSalesList.clear();
      notifyListeners();
    }
  }

  List<PhoneOrderModelForSalesManager> customerPhoneOrdersList = [];

  fetchPhoneOrdersForCustomerDetailsById(String customerId) async {
    print("Fetching orders for customerId: $customerId");
    customerPhoneOrdersList.clear();

    final querySnapshot = await db
        .collection("PHONE_ORDERS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      print("Found ${querySnapshot.docs.length} orders");
      for (var element in querySnapshot.docs) {
        final map = element.data();
        print("Order data: $map");

        Map<String, ProductsModel> products = {};
        if (map['PRODUCTS'] != null) {
          try {
            final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
            productsMap.forEach((key, value) {
              products[key] =
                  ProductsModel.fromMap(value as Map<String, dynamic>);
            });
          } catch (e) {
            print('Error parsing PRODUCTS: $e');
          }
        }

        customerPhoneOrdersList.add(PhoneOrderModelForSalesManager(
          billId: map["BILL_ID"] ?? '',
          customerId: map["CUSTOMER_ID"] ?? '',
          customerName: map["CUSTOMER_NAME"] ?? '',
          customerPhone: map["CUSTOMER_PHONE"] ?? '',
          agreementType: map["AGREEMENT_TYPE"] ?? '',
          buildingName: map["BUILDING_NAME"] ?? '',
          buildingNumber: map["BUILDING_NUMBER"] ?? '',
          buildingId: map["BUILDING_ID"] ?? '',
          region: map["REGION"] ?? '',
          landMark: map["LANDMARK"] ?? "",
          roomNumber: map["ROOM_NUMBER"] ?? '',
          route: map["ROUTE_NUMBER"] ?? '',
          floor: map["FLOOR"] ?? '',
          addedDate: map["ADDED_DATE"]?.toDate() ?? DateTime.now(),
          products: products,
          isExpanded: false,
          totalPrice: (map["GRAND_TOTAL"] ?? 0).toDouble(),
          serviceDay: map["DELIVERY_DAY"] is List
              ? map["DELIVERY_DAY"]
              : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"]] : []),
          email: map["EMAIL_ID"] ?? '',
          fiveGallonBottle: map["FIVE_GALLON_BOTTLE"] ?? 0,
          focBottles: map["FOC_BOTTLES"] ?? 0,
        ));
      }

      notifyListeners();
    } else {
      print("No orders found for customer ID: $customerId");
    }
  }

  fetchPhoneOrdersForCustomer(
      String customerId, DateTime startDate, DateTime endDate) async {
    print("dssssssss" + customerId);
    customerPhoneOrdersList.clear();
    final querySnapshot = await db
        .collection("PHONE_ORDERS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
        .get();
    if (querySnapshot.docs.isNotEmpty) {
      customerPhoneOrdersList.clear();
      for (var element in querySnapshot.docs) {
        Map<dynamic, dynamic> map = element.data();
        Map<String, ProductsModel> products = {};
        if (map['PRODUCTS'] != null) {
          try {
            final productsMap = map['PRODUCTS'] as Map<String, dynamic>;
            productsMap.forEach((key, value) {
              products[key] =
                  ProductsModel.fromMap(value as Map<String, dynamic>);
            });
          } catch (e) {
            print('Error parsing PRODUCTS: $e');
          }
        }

        customerPhoneOrdersList.add(PhoneOrderModelForSalesManager(
          billId: map["BILL_ID"] ?? '',
          customerId: map["CUSTOMER_ID"] ?? '',
          customerName: map["CUSTOMER_NAME"] ?? '',
          customerPhone: map["CUSTOMER_PHONE"] ?? '',
          agreementType: map["AGREEMENT_TYPE"] ?? '',
          buildingName: map["BUILDING_NAME"] ?? '',
          buildingNumber: map["BUILDING_NUMBER"] ?? '',
          buildingId: map["BUILDING_ID"] ?? '',
          region: map["REGION"] ?? '',
          landMark: map["LANDMARK"] ?? "",
          roomNumber: map["ROOM_NUMBER"] ?? '',
          route: map["ROUTE_NUMBER"] ?? '',
          floor: map["FLOOR"] ?? '',
          addedDate: map["ADDED_DATE"].toDate(),
          fiveGallonBottle: map["FIVE_GALLON_BOTTLE"] ?? 0,
          products: products,
          isExpanded: false,
          totalPrice: (map["GRAND_TOTAL"] ?? 0).toDouble(),
          serviceDay: map["DELIVERY_DAY"] is List
              ? map["DELIVERY_DAY"]
              : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"]] : []),
          email: map["EMAIL_ID"] ?? '',
          focBottles: map["FOC_BOTTLES"] ?? 0,
        ));
      }
      notifyListeners();
    }
  }

  String phoneOrderFromDate = "";
  DateTime? phoneOrderFromDateTime = DateTime.now();

  defaultPhoneOrderDate(DateTime date) {
    phoneOrderFromDateTime = date;
    phoneOrderFromDate = DateFormat('dd-MM-yyyy').format(date);
    phoneOrderToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  setPhoneOrderFromDate(DateTime date) {
    phoneOrderToDate = "";
    phoneOrderFromDateTime = date;
    phoneOrderFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  String phoneOrderToDate = "";

  setPhoneOrderToDate(DateTime date) {
    phoneOrderToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  Future<Map<String, dynamic>> fetchInHandProducts(String customerId) async {
    double approvedFoc = 0.0;
    double approvedMfoc = 0.0;
    double additionalFocMfoc = 0.0;
    try {
      final customerDoc =
          await db.collection("CUSTOMERS").doc(customerId).get();
      if (customerDoc.exists) {
        final custData = customerDoc.data() as Map<String, dynamic>;
        if (custData["DSR_STATUS"] == "DSR_CLEARED" ||
            custData["DSR_CLEARED"] == "YES" ||
            custData["DSR_CLEARED"] == true) {
          return {
            'fiveGallonBottle': {
              'deposit': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
              'facility': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
              'foc': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
              'mfoc': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
              'total': 0.0,
              'image': '',
              'totalFiveGallon': 0.0,
            },
            'products': {},
            'productsTotal': 0.0,
            'productsCount': 0.0
          };
        }
        approvedFoc = (custData["APPROVED_FOC_BOTTLES"] ??
                custData["NUMBER_OF_FOC_BOTTLES"] ??
                0)
            .toDouble();
        approvedMfoc = (custData["APPROVED_MARKETING_FOC_BOTTLES"] ??
                custData["NUMBER_OF_MARKETING_FOC_BOTTLES"] ??
                0)
            .toDouble();
        additionalFocMfoc += (approvedFoc + approvedMfoc);

        print("🟣 CUSTOMERS approvedFoc: $approvedFoc");
        print("🟣 CUSTOMERS approvedMfoc: $approvedMfoc");
        print("🟣 additionalFocMfoc after CUSTOMERS: $additionalFocMfoc");
      }
    } catch (e) {
      debugPrint("Error fetching customer FOC/MFOC: $e");
    }

    final billQuerySnapshot = await db
        .collection("SERVICE_AGREEMENTS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .get();

    Map<String, dynamic> results = {
      'fiveGallonBottle': {
        'deposit': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
        'facility': {'issued': 0.0, 'return': 0.0, 'net': 0.0, 'total': 0.0},
        'foc': {
          'issued': approvedFoc,
          'return': 0.0,
          'net': approvedFoc,
          'total': 0.0
        },
        'mfoc': {
          'issued': approvedMfoc,
          'return': 0.0,
          'net': approvedMfoc,
          'total': 0.0
        },
        'total': 0.0,
        'image': '',
        'totalFiveGallon': 0.0,
      },
      'products': {},
      'productsTotal': 0.0,
      'productsCount': 0.0
    };

    if (billQuerySnapshot.docs.isEmpty) {
      results['fiveGallonBottle']['totalFiveGallon'] =
          approvedFoc + approvedMfoc;
      return results;
    }

    double depositIssuedCount = 0.0;
    double depositReturnCount = 0.0;
    double facilityIssuedCount = 0.0;
    double facilityReturnCount = 0.0;
    double focReturnCount = 0.0;
    double mfocReturnCount = 0.0;
    double depositPricePerUnit = 0.0;
    String productImage = "";

    for (var doc in billQuerySnapshot.docs) {
      final map = Map<String, dynamic>.from(doc.data());

      // double focBottles = (map["FOC_BOTTLES"] ?? 0).toDouble();
      // double mFocBottles = (map["M_FOC_BOTTLES"] ?? 0).toDouble();
      // additionalFocMfoc += (focBottles + mFocBottles);
      //
      // print("🟢 doc: ${doc.id} FOC_BOTTLES: $focBottles");
      // print("🟢 doc: ${doc.id} M_FOC_BOTTLES: $mFocBottles");
      // print("🟢 running additionalFocMfoc: $additionalFocMfoc");

      final agreementType = (map["AGREEMENT_TYPE"] ?? "").toString();
      final existingCustomer = (map["EXISTING_CUSTOMER"] ?? "").toString();
      final isNewOrExtra = agreementType == "NEW" || agreementType == "EXTRA";

      // ---- Handle Five Gallon Bottle ----
      if (map["FIVE_GALLON_BOTTLE"] is Map<String, dynamic>) {
        final bottleData = Map<String, dynamic>.from(map["FIVE_GALLON_BOTTLE"]);

        final deposit = (bottleData["DEPOSIT"] ?? 0).toDouble();
        final facility = (bottleData["FACILITY"] ?? 0).toDouble();
        final agreementReturnFoc =
            (bottleData["RETURN_FOC"] ?? map["CANCEL_FOC_BOTTLES"] ?? 0)
                .toDouble();
        productImage = (bottleData["PRODUCT_IMAGE"] ?? "").toString();
        depositPricePerUnit = (bottleData["DEPOSIT_PRICE"] ?? 0).toDouble();

        if (existingCustomer == "YES" && agreementType.isEmpty) {
          depositIssuedCount += deposit;
          facilityIssuedCount += facility;
        } else {
          if (isNewOrExtra) {
            depositIssuedCount += deposit;
            facilityIssuedCount += facility;
          } else if (agreementType == "LOST") {
            // Decrement from Issued
            depositIssuedCount -= deposit;
            facilityIssuedCount -= facility;
          } else if (agreementType == "RETURN" || agreementType == "CANCEL") {
            depositReturnCount += deposit;
            facilityReturnCount += facility;
            focReturnCount += agreementReturnFoc;
          }
        }
      }

      // ---- Handle Products ----
      if (map['PRODUCTS'] is Map<String, dynamic>) {
        try {
          final productsMap = Map<String, dynamic>.from(map['PRODUCTS']);

          for (var entry in productsMap.entries) {
            final productId = entry.key;
            final productData = Map<String, dynamic>.from(entry.value);

            final agreementType =
                (productData["AGREEMENT_TYPE"] ?? "").toString();
            final inHandProductId =
                (productData["INHAND_PRODUCT_ID"] ?? "").toString();
            final quantity = (productData["QUANTITY"] ?? 0).toDouble();
            final planType = (productData["PLAN"] ?? "").toString();
            final currentProductName = (productData["NAME"] ?? "").toString();
            if (agreementType == "RETURN" && inHandProductId.isNotEmpty) {
              print("🔵 RETURN BLOCK ENTERED");
              print("👉 INHAND_PRODUCT_ID: $inHandProductId");

              String originalKey = "";

              // 🔍 STEP 1: PRODUCT_ID MATCH
              results['products'].forEach((key, prod) {
                print("🔎 Checking PRODUCT_ID match:");
                print("   Current Product Key: $key");
                print("   Stored product_id: ${prod['product_id']}");

                if ((prod['product_id'] ?? "") == inHandProductId) {
                  originalKey = key;
                  print("✅ MATCH FOUND BY PRODUCT_ID → $key");
                }
              });

              if (originalKey.isEmpty) {
                print("⚠️ PRODUCT_ID MATCH FAILED → USING NAME MATCH");

                for (var entry in results['products'].entries) {
                  final key = entry.key;
                  final prod = entry.value;

                  final name = (prod['name'] ?? "").toString().toLowerCase();

                  print("🔎 Checking NAME match:");
                  print("   Product: $name");

                  if (name.contains("fresh hot") ||
                      name.contains("cool dispenser")) {
                    originalKey = key;
                    print("✅ FIRST MATCH STOPPED AT → $key");
                    break; // 🔥 THIS IS THE FIX
                  }
                }
              }

              if (originalKey.isNotEmpty) {
                final originalProduct = results['products'][originalKey];

                originalProduct['is_inhand'] = true;

                final hasFacility =
                    (originalProduct['facility']['issued'] ?? 0.0) > 0;

                final hasSale = (originalProduct['sale']['issued'] ?? 0.0) > 0;

                if (hasFacility) {
                  originalProduct['facility']['issued'] =
                      (originalProduct['facility']['issued'] ?? 0.0) - quantity;

                  originalProduct['facility']['return'] =
                      (originalProduct['facility']['return'] ?? 0.0) + quantity;

                  originalProduct['facility_inhand'] =
                      (originalProduct['facility_inhand'] ?? 0.0) + quantity;

                  print("✅ UPDATED FACILITY ONLY");
                } else if (hasSale) {
                  originalProduct['sale']['issued'] =
                      (originalProduct['sale']['issued'] ?? 0.0) - quantity;

                  originalProduct['sale']['return'] =
                      (originalProduct['sale']['return'] ?? 0.0) + quantity;

                  originalProduct['sale_inhand'] =
                      (originalProduct['sale_inhand'] ?? 0.0) + quantity;

                  print("✅ UPDATED SALE ONLY");
                }
              }
              continue;
            }

            // final productId = (productData["PRODUCT_ID"] ?? '').toString();
            // final planType = (productData["PLAN"] ?? '').toString();
            final category = (productData["CATEGORY"] ?? '').toString();
            final productName = (productData["NAME"] ?? '').toString();
            final imageUrl = (productData["IMAGE_URL"] ?? '').toString();
            // final quantity = (productData["QUANTITY"] ?? 0).toDouble();
            final price = (productData["PRICE"] ?? 0).toDouble();

            if ((category == "Accessories" ||
                    category == "Pet Bottles" ||
                    category == "PET BOTTLES") &&
                productName != "Tissue (5pcs)") {
              final uniqueKey = productName;

              results['products'].putIfAbsent(
                  uniqueKey,
                  () => {
                        'name': productName,
                        'image': imageUrl,
                        'price': price,
                        'facility': {'issued': 0.0, 'return': 0.0, 'net': 0.0},
                        'sale': {'issued': 0.0, 'return': 0.0, 'net': 0.0},
                        'total': 0.0,
                        'totalCount': 0.0
                      });

              final product = results['products'][uniqueKey];

              if (existingCustomer == "YES" && agreementType.isEmpty) {
                if (planType == "Facility") {
                  product['facility']['issued'] += quantity;
                } else if (planType == "Sale") {
                  product['sale']['issued'] += quantity;
                }
              } else {
                if (planType == "Facility") {
                  isNewOrExtra
                      ? product['facility']['issued'] += quantity
                      : (agreementType == "LOST")
                          ? product['facility']['issued'] -= quantity
                          : (agreementType == "RETURN" ||
                                  agreementType == "CANCEL")
                              ? product['facility']['return'] += quantity
                              : null;
                } else if (planType == "Sale") {
                  isNewOrExtra
                      ? product['sale']['issued'] += quantity
                      : (agreementType == "LOST")
                          ? product['sale']['issued'] -= quantity
                          : (agreementType == "RETURN" ||
                                  agreementType == "CANCEL")
                              ? product['sale']['return'] += quantity
                              : null;
                }
              }
            }
          }
        } catch (e, stackTrace) {
          debugPrint('Error parsing PRODUCTS: $e');
          debugPrintStack(stackTrace: stackTrace);
        }
      }
    }

    // ---- Final calculations ----
    final depositNet = depositIssuedCount - depositReturnCount;
    final facilityNet = facilityIssuedCount - facilityReturnCount;
    final focNet = approvedFoc;
    final mfocNet = approvedMfoc;
    final focIssuedCount = approvedFoc + focReturnCount;
    final mfocIssuedCount = approvedMfoc + mfocReturnCount;
    final totalFiveGallon = depositNet + facilityNet + focNet + mfocNet;

    results['fiveGallonBottle']['deposit'] = {
      'issued': depositIssuedCount,
      'return': depositReturnCount,
      'net': depositNet,
      'total': depositNet * depositPricePerUnit,
      'image': productImage,
    };

    results['fiveGallonBottle']['facility'] = {
      // 'issued': facilityIssuedCount,
      'issued': facilityIssuedCount + additionalFocMfoc,
      'return': facilityReturnCount,
      // 'net': facilityNet,
      'net': facilityNet + additionalFocMfoc,
      'total': 0.0,
      'image': productImage,
    };

    results['fiveGallonBottle']['foc'] = {
      'issued': focIssuedCount,
      'return': focReturnCount,
      'net': focNet,
      'total': 0.0,
      'image': productImage,
    };

    results['fiveGallonBottle']['mfoc'] = {
      'issued': mfocIssuedCount,
      'return': mfocReturnCount,
      'net': mfocNet,
      'total': 0.0,
      'image': productImage,
    };

    results['fiveGallonBottle']['total'] =
        results['fiveGallonBottle']['deposit']['total'];
    results['fiveGallonBottle']['totalFiveGallon'] = totalFiveGallon;

    double totalProductsAmount = 0.0;
    double totalProductsCount = 0.0;

    results['products'].forEach((_, product) {
      // product['facility']['net'] = (product['facility']['issued'] ?? 0.0) - (product['facility']['return'] ?? 0.0);
      //
      // product['sale']['net'] = (product['sale']['issued'] ?? 0.0) - (product['sale']['return'] ?? 0.0);
      final inhandF = (product['facility_inhand'] ?? 0.0);
      product['facility']['net'] = (product['facility']['issued'] ?? 0.0) -
          ((product['facility']['return'] ?? 0.0) - inhandF);

      final inhandS = (product['sale_inhand'] ?? 0.0);
      product['sale']['net'] = (product['sale']['issued'] ?? 0.0) -
          ((product['sale']['return'] ?? 0.0) - inhandS);

      product['total'] = product['sale']['net'] * (product['price'] ?? 0.0);

      product['totalCount'] =
          product['sale']['net'] + product['facility']['net'];

      product['total'] = product['sale']['net'] * (product['price'] ?? 0.0);
      product['totalCount'] =
          product['sale']['net'] + product['facility']['net'];
      print("🧮 FINAL NET → ${product['name']}");
      print(
          "   Facility: ${product['facility']['issued']} - ${product['facility']['return']} = ${product['facility']['net']}");
      totalProductsAmount += product['total'];
      totalProductsCount += product['totalCount'];
    });

    results['productsTotal'] = totalProductsAmount;
    results['productsCount'] = totalProductsCount;

    return results;
  }

  bool inHandProductIsLoading = false;
  Map<String, dynamic> inHandProductData = {};
  String? inHandProductCustomerId;

  Future<void> loadInHandProductData(String customerId) async {
    if (customerId.isEmpty) {
      inHandProductData = {};
      inHandProductIsLoading = false;
      inHandProductCustomerId = '';
      notifyListeners();
      return;
    }
    print("Loading in-hand products for customerId: $customerId");
    inHandProductIsLoading = true;
    inHandProductCustomerId = customerId;
    notifyListeners();
    try {
      final data = await fetchInHandProducts(customerId);
      inHandProductData = data;
      inHandProductIsLoading = false;
      notifyListeners();
    } catch (e) {
      print('Error loading product data: $e');
      inHandProductIsLoading = false;
      notifyListeners();
    }
  }

  /// weekly average (total bottles ÷ total weeks).

  double weeklyAverage = 0.0;

  Future<double> weeklyAverageConsumption(
    String customerId,
  ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'weeklyAverageConsumption',
    );
    // 1. Aggregate total bottles
    weeklyAverage = 0.0;
    final aggSnap = await db
        .collection('BILLS')
        .where('CUSTOMER_ID', isEqualTo: customerId)
        .aggregate(sum('FILLED_FIVE_GALLON_BOTTLE'))
        .get();
    session.trackRead('BILLS', 'query', 1);
    final totalBottles =
        (aggSnap.getSum('FILLED_FIVE_GALLON_BOTTLE'))?.toDouble();
    if (totalBottles == 0) return 0.0;

    final countAgg = await db
        .collection('BILLS')
        .where('CUSTOMER_ID', isEqualTo: customerId)
        .where('FILLED_FIVE_GALLON_BOTTLE', isGreaterThan: 0)
        .aggregate(count())
        .get();
    session.trackRead('BILLS', 'query', 1);
    final deliveryCount = countAgg.count ?? 0;
    if (deliveryCount == 0) return 0.0;
    weeklyAverage = totalBottles! / deliveryCount;
    print("weeklyAverage $weeklyAverage");
    notifyListeners();
    session.end();
    return totalBottles! / deliveryCount;
  }

  String salesFromDate = "";
  DateTime? salesFromDateTime = DateTime.now();

  defaultSalesDate(DateTime startDate, DateTime endDate) {
    salesFromDateTime = startDate;
    salesFromDate = DateFormat('dd-MM-yyyy').format(startDate);
    salesToDate = DateFormat('dd-MM-yyyy').format(endDate);
    notifyListeners();
  }

  setSalesFromDate(DateTime date) {
    salesToDate = "";
    salesFromDateTime = date;
    salesFromDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  String salesToDate = "";

  setSalesToDate(DateTime date) {
    salesToDate = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  List<ActivityModel> customerActivityList = [];

  // fetchCustomerActivities(String customerId) async {
  //   customerActivityList.clear();
  //   final querySnapshot = await db.collection("CUSTOMER_LOGS")
  //       .where("CUSTOMER_ID",isEqualTo:customerId).get();
  //   if(querySnapshot.docs.isNotEmpty){
  //     customerActivityList.clear();
  //     for(var element in querySnapshot.docs){
  //       Map<dynamic,dynamic>map=element.data();
  //       DateTime addedDate=DateTime.now();
  //       DateTime vacationToDate=DateTime.now();
  //       DateTime vacationFromDate=DateTime.now();
  //       if(map["CREATED_AT"]!=null){
  //         addedDate=map["CREATED_AT"].toDate();
  //       }
  //       if(map["VACATION_TO"]!=null){
  //         vacationToDate=map["VACATION_TO"].toDate();
  //       }
  //       if(map["VACATION_FROM"]!=null){
  //         vacationFromDate=map["VACATION_FROM"].toDate();
  //       }
  //       customerActivityList.add(ActivityModelForCustomer(
  //           docId: element.id,
  //           customerId: map["CUSTOMER_ID"]??"",
  //           customerName: map["CUSTOMER_NAME"]??"",
  //           customerPhone: map["CUSTOMER_PHONE"]??"",
  //           activityType: map["CALL_TYPE"]??"",
  //           remark: map["REMARKS"]??"",
  //           mainIssue: map["MAIN_ISSUE"]??"",
  //           shiftLocation: map["SHIFTED_LOCATION"]??"",
  //           addedDate: addedDate,
  //           vacationToDate: vacationToDate,
  //           vacationFromDate: vacationFromDate,));
  //     }
  //     notifyListeners();
  //   }
  //
  // }
  Future<void> fetchCustomerActivities(String customerId,
      {DateTime? startDate, DateTime? endDate}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerActivities',
    );
    customerActivityList.clear();

    DateTime start = startDate ??
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    DateTime end = endDate ??
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day,
            23, 59, 59, 999);

    final querySnapshot = await db
        .collection("CUSTOMER_LOGS")
        .where("CUSTOMER_ID", isEqualTo: customerId)
        .where('CREATED_AT', isGreaterThanOrEqualTo: start)
        .where('CREATED_AT', isLessThanOrEqualTo: end)
        .orderBy('CREATED_AT', descending: true)
        .get();
    session.trackRead('CUSTOMER_LOGS', 'query', querySnapshot.docs.length);

    if (querySnapshot.docs.isNotEmpty) {
      customerActivityList.clear();
      for (var element in querySnapshot.docs) {
        print("doc id ............${element.id}");
        Map<String, dynamic> map = Map<String, dynamic>.from(element.data());
        customerActivityList.add(ActivityModel.fromMap(map, docId: element.id));
      }

      print('Customer Activity List (Length: ${customerActivityList.length}):');
      notifyListeners();
    } else {
      customerActivityList.clear();
      print('No customer activities found for customerId: $customerId');
      notifyListeners();
    }
    session.end();
  }

  void clearReturnProduct(BuildContext context) {
    final pro =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);

    // Clear return product job roles (fetchReturnJobRolesList, not fetchPhoneOrderJobRolesList)
    for (var element in pro.fetchReturnJobRolesList) {
      element.isJobRollSelected = false;
    }

    // Clear related selections
    pro.selectedReturnProductImage = null;
    pro.returnProductDateNew =
        DateTime.now(); // Set current date as default return date
    pro.selectedPreviousRoute = null; // Clear selected route
    pro.selectedExecutive.clear(); // Clear selected executives
    pro.selectSalesExecutiveAll = false; // Clear "all executives" selection
    pro.clearReturnControllers(); // Clear return quantity controllers

    pro.notifyListeners();
    notifyListeners();
  }
}
