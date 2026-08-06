// import 'dart:io' as html;

import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:permission_handler/permission_handler.dart';
import 'package:printing/printing.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/modals.dart';
import 'package:riviere/Services/firestore_logger.dart';

import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/models/adminModels.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class CustomerCareWebProvider with ChangeNotifier {
  CustomerCareWebProvider() {
    getCustomerTypes();
    // getCustomerPhoneOrder();
    // fetchData();
    fetchActivityRegions();
  }
  final FirebaseFirestore db = FirebaseFirestore.instance;
// customer message controller...........
  TextEditingController customerMessageController = TextEditingController();

  // for Add Product DropDown.....

  bool _isDropdownVisible = false;

  bool get isDropdownVisible => _isDropdownVisible;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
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
    notifyListeners();
  }

  // urgent order..........
  bool isUrgentOrderSelected = false;

  void toggleUrgentOrder() {
    isUrgentOrderSelected = !isUrgentOrderSelected;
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

  // for add Product count.............

  List<int> _counters = List.generate(10, (index) => 0);

  int getCount(int index) => _counters[index];

  void increment(int index) {
    _counters[index]++;

    selectedProducts[index].quantity = _counters[index].toDouble();
    notifyListeners();
  }

  void decrement(int index) {
    if (_counters[index] > 0) {
      _counters[index]--;
      selectedProducts[index].quantity = _counters[index].toDouble();
      notifyListeners();
    }
  }

  // customer selected Product..........
  List<SelectedProduct> selectedProducts = [];
  //
  // void addProductToOrder(
  //     String name, String category, AdminProvider adminProvider) {
  //   String price = '0.0';
  //   int productIndex = -1;
  //
  //   if (category == 'Accessories') {
  //     productIndex = adminProvider.accessoriesNames.indexOf(name);
  //     if (productIndex != -1 &&
  //         productIndex < adminProvider.accessoriesLocationPrices.length) {
  //       price = adminProvider
  //           .accessoriesLocationPrices[productIndex].dubai.offerPrice;
  //     }
  //   } else if (category == 'Pet Bottles') {
  //     productIndex = adminProvider.petBottlesNames.indexOf(name);
  //     if (productIndex != -1 &&
  //         productIndex < adminProvider.petBottlesLocationPrices.length) {
  //       price = adminProvider
  //           .petBottlesLocationPrices[productIndex].dubai.offerPrice;
  //     }
  //   } else if (category == 'Coupons') {
  //     price = '0.0';
  //   }
  //
  //   int existingIndex = selectedProducts.indexWhere((product) =>
  //       product.productName == name && product.productCategory == category);
  //
  //   if (existingIndex != -1) {
  //     selectedProducts[existingIndex].quantity =
  //         (selectedProducts[existingIndex].quantity ?? 0) + 1;
  //     ;
  //     _counters[existingIndex]++;
  //   } else {
  //     selectedProducts.add(SelectedProduct(
  //       productID: ,
  //       productName: name,
  //       productCategory: category,
  //       price: price,
  //       productPlan: 'Sale',
  //     ));
  //     _counters[selectedProducts.length - 1] = 1;
  //   }
  //
  //   notifyListeners();
  // }
  // selected Product add.........

  void addCustomerPhoneOrder() async {
    String phoneOrderId = DateTime.now().millisecondsSinceEpoch.toString();

    String formattedDate = _selectedDate != null
        ? DateFormat('dd/MM/yy').format(_selectedDate!)
        : '';

    // seleted products in map..........

    Map<String, Map<String, dynamic>> productsMap = {};
    for (var product in selectedProducts) {
      productsMap[product.productName!] = {
        'NAME': product.productName,
        'PRICE': product.productPrice,
        'TOTAL_PRICE': product.priceForFirebase,
        'CATEGORY': product.productCategory,
        'QUANTITY': product.quantity
      };
    }

    // create assigned list..............

    List<String> assignedTo = [];
    if (isSalesmanSelected) assignedTo.add('Salesman');
    if (isSalesManagerSelected) assignedTo.add('Sales Manager');
    if (isSalesExecutiveSelected) assignedTo.add('Sales Executive');
    if (isBranchManagerSelected) assignedTo.add('Branch Manager');
    if (isCallCenterSelected) assignedTo.add('Call Center');

    Map<String, dynamic> phoneOrderData = {
      "PHONE_ORDER_ID": phoneOrderId,
      "DELIVERY_DATE": formattedDate,
      "PRODUCTS": productsMap,
      "DOCUMENT_IMAGE": '',
      "URGENT_ORDER": isUrgentOrderSelected ? "Yes" : "No",
      "PAYMENT_TYPE": _radioVal,
      "CUSTOMER_MESSAGE": customerMessageController.text,
      "ASSIGN_TO": assignedTo,
      "ORDER_TIME": DateTime.now(),
    };
    await FirebaseFirestore.instance
        .collection("PHONE_ORDER_CUSTOMER")
        .doc(phoneOrderId)
        .set(phoneOrderData);
    // clearPhoneOrder();
    getCustomerPhoneOrder();
    notifyListeners();
  }

  // clear phone order field..........

  void clearPhoneOrder() {
    customerMessageController.clear();
    _selectedDate = null;
    selectedProducts.clear();
    _counters = List.generate(10, (index) => 0);
    isUrgentOrderSelected = false;
    _radioSelected = 1;
    _radioVal = 'Cash';
    isSalesmanSelected = false;
    isSalesManagerSelected = false;
    isSalesExecutiveSelected = false;
    isBranchManagerSelected = false;
    isCallCenterSelected = false;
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
        print("Data dwwwwwww: $element");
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

  String _selectedCustomerType = '';
  String get selectedCustomerType => _selectedCustomerType;
  void updateCustomerType(String customerType) {
    _selectedCustomerType = customerType;
    notifyListeners();
  }

  List<CustomerTypeModel> _customerTypes = [];
  List<String> get customerTypeNames =>
      _customerTypes.map((type) => type.custName).toList();

  Future<void> getCustomerTypes() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getCustomerTypes',
    );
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

        print('Fetched ${_customerTypes.length} customer types');
      } else {
        print('No customer types found in Firestore');
      }

      notifyListeners();
    } catch (e) {
      print('Error fetching customer types: $e');
      _customerTypes = [];
      notifyListeners();
    } finally {
      session.end();
    }
  }

  ///----------------service agreement------------

  ///shib commented
  // Future<List<ServiceAgreementModel>> fetchServiceAgreementsByType(String type,
  //     {String? customerId}) async {
  //   final stopwatch = Stopwatch()..start();
  //
  //   print("return");
  //
  //   // print("Fetching agreements of type: $type, customerId: $customerId");
  //   try {
  //
  //     // final sampleQuery = await db.collection("SERVICE_AGREEMENTS").limit(3).get();
  //     // // print("Database check: Found ${sampleQuery.docs.length} documents in SERVICE_AGREEMENTS");
  //     //
  //     // if (sampleQuery.docs.isNotEmpty) {
  //     //   // print("Sample document fields:");
  //     //   final sampleDoc = sampleQuery.docs.first.data() as Map<String, dynamic>;
  //     //   sampleDoc.forEach((key, value) {
  //     //     print("  $key: $value");
  //     //   });
  //     // }
  //
  //
  //
  //     // Build the query with conditional filtering
  //     Query query = db
  //         .collection("SERVICE_AGREEMENTS")
  //         .where("AGREEMENT_TYPE", isEqualTo: type);
  //
  //
  //     print("return1");
  //     print("return2" +type);
  //     if (customerId?.isNotEmpty ?? false) {
  //       query = query.where("CUSTOMER_ID", isEqualTo: customerId);
  //       print("return2" );
  //     }
  //
  //     QuerySnapshot querySnapshot = await query.get();
  //     // print("Query returned ${querySnapshot.docs.length} documents");
  //
  //     // Map Firestore data to model objects
  //     List<ServiceAgreementModel> serviceAgreements =
  //         querySnapshot.docs.map((doc) {
  //       // print("return3");
  //       final data = doc.data() as Map<String, dynamic>? ?? {};
  //
  //       // Extract FIVE_GALLON_BOTTLE data with null safety
  //
  //       int addedByDateMillis = data["ADDED_BY_DATE_MILLIS"] as int? ?? 0;
  //       // print('addedByDateMillis: $addedByDateMillis');
  //
  //       // Optional: print as readable DateTime
  //       DateTime date = DateTime.fromMillisecondsSinceEpoch(addedByDateMillis);
  //       // print('Readable Date: $date');
  //
  //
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
  //         fiveGallonBottleData["DEPOSIT_PRICE"] = data["DEPOSIT_PRICE"] ?? 0;
  //         fiveGallonBottleData["FACILITY_PRICE"] = data["FACILITY_PRICE"] ?? 0;
  //       }
  //
  //       return ServiceAgreementModel(
  //         floorNumber: data["FLOOR"] as String? ?? "",
  //         roomNumber: data["ROOM_NUMBER"] as String? ?? "",
  //         agreementId: data["AGREEMENT_ID"] as String? ?? "",
  //         agreementType: data["AGREEMENT_TYPE"] as String? ?? "",
  //         customerId: data["CUSTOMER_ID"] as String? ?? "",
  //         customerName: data["CUSTOMER_NAME"] as String? ?? "",
  //         customerPhone: data["CUSTOMER_PHONE"] as String? ?? "",
  //         customerType: data["CUSTOMER_CATEGORY"] as String? ?? "",
  //         route: data["ROUTE_NUMBER"] as String? ?? "",
  //         region: data["REGION"] as String? ?? "",
  //         buildingName: data["BUILDING_NAME"] as String? ?? "",
  //         buildingNumber: data["BUILDING_NUMBER"] as String? ?? "",
  //         addedById: data["ADDED_BY_ID"] as String? ?? "",
  //         addedByName: data["ADDED_BY_NAME"] as String? ?? "",
  //         totalPrice: (data["TOTAL_PRICE"] as num?)?.toDouble() ?? 0.0,
  //         addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] as int? ?? 0,
  //         products: (data["PRODUCTS"] as Map<String, dynamic>?) ?? {},
  //         fiveGallonBottle: fiveGallonBottleData,
  //         dsrBottle: data["DSR_BOTTLES"] ?? 0,
  //         requiredBottle: data["REQUIRED_BOTTLES"] ?? 0, serialNumber: 1,
  //         remark: data["CANCELLED_REMARKS"] as String? ?? "",
  //         addedByPhone: data['ADDED_BY_PHONE']as String? ?? "",
  //         serviceDay: data['DELIVERY_DAY']as String? ?? "",
  //       );
  //
  //     }).toList();
  //
  //
  //     // Sort by date, newest first
  //     serviceAgreements
  //         .sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
  //     // print("return4");
  //
  //     stopwatch.stop();
  //     print("fetchServiceAgreementsByType completed in.......... ${stopwatch.elapsedMilliseconds}ms");
  //     print("Total documents processed: ${serviceAgreements.length}");
  //
  //     return serviceAgreements;
  //   } catch (e) {
  //     stopwatch.stop();
  //
  //     // debugPrint("Error fetching $type agreements: $e");
  //     rethrow; // Allows error to propagate further for better debugging
  //   }
  // }
  ///
  Future<List<ServiceAgreementModel>> fetchServiceAgreementsByType(String type,
      {String? customerId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchServiceAgreementsByType',
    );
    print("entered fetchServiceAgreementsByType $type");

    final stopwatch = Stopwatch()..start();
    final db = FirebaseFirestore.instance;

    try {
      var query = await db
          .collection('SERVICE_AGREEMENTS')
          .where('TYPE', isEqualTo: type);

      if (customerId?.isNotEmpty ?? false) {
        query = query.where("CUSTOMER_ID", isEqualTo: customerId);
        print("return2");
      }

      QuerySnapshot querySnapshot = await query.get();
      session.trackRead('SERVICE_AGREEMENTS', 'get', querySnapshot.docs.length);

      print("kkkkkkkkkkkkkkkk ${querySnapshot.docs.length}");

      // Extract raw maps from Firestore docs
      final docs = querySnapshot.docs
          .map((d) =>
              Map<String, dynamic>.from(d.data() as Map<String, dynamic>))
          .toList();

      final models = await compute<List<Map<String, dynamic>>,
          List<ServiceAgreementModel>>(
        _mapDocsToModels,
        docs,
      );

      stopwatch.stop();
      print(
          "fetchServiceAgreementsByType completed in.......... ${stopwatch.elapsedMilliseconds}ms");
      print("Total documents processed: ${models.length}");

      return models;
    } catch (e, st) {
      print("Error in fetchServiceAgreementsByType: $e");
      print(st);
      return [];
    } finally {
      session.end();
    }
  }

// runs in background isolate
  List<ServiceAgreementModel> _mapDocsToModels(
      List<Map<String, dynamic>> docs) {
    return docs.asMap().entries.map((entry) {
      return ServiceAgreementModel.fromMap(entry.value, entry.key);
    }).toList();
  }

  int servicePageSize = 6;

  DocumentSnapshot? serviceLastDocument;

  List<List<DocumentSnapshot>> servicePages = [];
  int serviceCurrentPageIndex = -1;
  bool isLoadingService = false;
  int serviceDocCount = 0;
  List<ServiceAgreementModel> serviceAgreementList = [];
  List<ServiceAgreementModel> filterServiceAgreementList = [];

  Future<List<ServiceAgreementModel>> fetchExtraAgreements(
      {String? customerId}) {
    // print("Trying without customer filter");
    return fetchServiceAgreementsByType("EXTRA", customerId: customerId);
  }

  Future<List<ServiceAgreementModel>> fetchReturnAgreements(
      {String? customerId}) {
    print("returndfndfnr");
    return fetchServiceAgreementsByType("RETURN", customerId: customerId);
  }

  Future<List<ServiceAgreementModel>> fetchNewAgreements({String? customerId}) {
    print("new agrement testing");
    return fetchServiceAgreementsByType("NEW", customerId: customerId);
  }

  Future<List<ServiceAgreementModel>> fetchCancelAgreements(
      {String? customerId}) {
    print("cancelfndfnr");
    return fetchServiceAgreementsByType("CANCEL", customerId: customerId);
  }

  Future<List<ServiceAgreementModel>> fetchLostAgreements(
      {String? customerId}) {
    return fetchServiceAgreementsByType("LOST", customerId: customerId);
  }

  Future<Map<String, List<ServiceAgreementModel>>>
      fetchAllAgreementsForCustomerrrrrrrrrrrrrr(String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllAgreementsForCustomerrrrrrrrrrrrrr',
    );
    if (customerId.isEmpty) {
      session.end();
      return {"NEW": [], "EXTRA": [], "RETURN": [], "LOST": [], "CANCEL": []};
    }

    Map<String, List<ServiceAgreementModel>> result = {};

    result["NEW"] = await fetchNewAgreements(customerId: customerId);
    result["EXTRA"] = await fetchExtraAgreements(customerId: customerId);
    result["RETURN"] = await fetchReturnAgreements(customerId: customerId);
    result["LOST"] = await fetchLostAgreements(customerId: customerId);
    result["CANCEL"] = await fetchCancelAgreements(customerId: customerId);

    Query query = db
        .collection("SERVICE_AGREEMENTS")
        .where("AGREEMENT_TYPE", isEqualTo: "CANCEL")
        .where("CUSTOMER_ID", isEqualTo: customerId);

    QuerySnapshot querySnapshot = await query.get();
    session.trackRead('SERVICE_AGREEMENTS', 'get', querySnapshot.docs.length);
    List<ServiceAgreementModel> cancelAgreements = [];

    for (var doc in querySnapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      // Extract FIVE_GALLON_BOTTLE data with null safety
      Map<String, dynamic> fiveGallonBottleData = {};
      if (data["FIVE_GALLON_BOTTLE"] is Map) {
        final bottleData =
            data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>? ?? {};
        // Only include fields that exist in the data
        if (bottleData.containsKey("DEPOSIT")) {
          fiveGallonBottleData["DEPOSIT"] = bottleData["DEPOSIT"];
        }
        if (bottleData.containsKey("FACILITY")) {
          fiveGallonBottleData["FACILITY"] = bottleData["FACILITY"];
        }
        if (bottleData.containsKey("TOTAL_PRICE")) {
          fiveGallonBottleData["TOTAL_PRICE"] = bottleData["TOTAL_PRICE"];
        }
        if (bottleData.containsKey("TOTAL_COUNT")) {
          fiveGallonBottleData["TOTAL_COUNT"] = bottleData["TOTAL_COUNT"];
        }
      }

      cancelAgreements.add(ServiceAgreementModel(
        filledFiveGallonBottle: data['FILLED_FIVE_GALLON_BOTTLE'] is int
            ? data['FILLED_FIVE_GALLON_BOTTLE']
            : int.tryParse(
                    data['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0') ??
                0,
        floorNumber: data["FLOOR"] ?? "",
        roomNumber: data["ROOM_NUMBER"] ?? "",
        agreementId: data["AGREEMENT_ID"] ?? "",
        agreementType: data["AGREEMENT_TYPE"] ?? "",
        customerId: data["CUSTOMER_ID"] ?? "",
        customerCode: data["CUSTOMER_CODE"] ?? "",
        customerName: data["CUSTOMER_NAME"] ?? "",
        customerPhone: data["CUSTOMER_PHONE"] ?? "",
        customerEmail: data["EMAIL_ID"] ?? "",
        customerType: data["CUSTOMER_TYPE"] ?? "",
        route: data["ROUTE_NUMBER"] ?? "",
        region: data["REGION"] ?? "",
        buildingName: data["BUILDING_NAME"] ?? "",
        buildingNumber: data["BUILDING_NUMBER"] ?? "",
        addedById: data["ADDED_BY_ID"] ?? "",
        addedByName: data["ADDED_BY_NAME"] ?? "",
        totalPrice: (data["TOTAL_PRICE"] ?? 0).toDouble(),
        addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] ?? 0,
        products: data["PRODUCTS"] as Map<String, dynamic>?,
        fiveGallonBottle: fiveGallonBottleData,
        dsrBottle: data["DSR_BOTTLES"] ?? 0,
        requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,
        serialNumber: 1,
        remark: data["CANCELLED_REMARKS"]?.toString() ?? "",
        addedByPhone: data['ADDED_BY_PHONE']?.toString() ?? "",
        serviceDay: data['DELIVERY_DAY'] is List
            ? (data['DELIVERY_DAY'] as List).join(', ')
            : data['DELIVERY_DAY']?.toString() ?? "",
        streetName: data['STREET']?.toString() ?? "",
        addedByType: data['ADDED_ADMIN_TYPE']?.toString() ?? "",
      ));
    }

    cancelAgreements
        .sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
    result["CANCEL"] = cancelAgreements;

    session.end();
    return result;
  }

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
  List<ServiceAgreementModel> _newAgreements = [];
  List<ServiceAgreementModel> _extraAgreements = [];
  List<ServiceAgreementModel> _returnAgreements = [];
  List<ServiceAgreementModel> _lostAgreements = [];
  List<ServiceAgreementModel> _cancelAgreements = [];
  bool _isLoading = true;
  String? _searchQuery;
  String? _selectedRegion = 'Selected Region';
  String? _selectedRoute = 'Selected Rout';

  // Getters
  List<ServiceAgreementModel> get newAgreements => _newAgreements;
  List<ServiceAgreementModel> get extraAgreements => _extraAgreements;
  List<ServiceAgreementModel> get returnAgreements => _returnAgreements;
  List<ServiceAgreementModel> get lostAgreements => _lostAgreements;
  List<ServiceAgreementModel> get cancelAgreements => _cancelAgreements;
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
    notifyListeners();
  }

  // Set selected route
  void setSelectedRoute(String? route) {
    _selectedRoute = route;
    notifyListeners();
  }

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
  //     debugPrint("Error fetching extra agreements: $e");
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> fetchData() async {
    _isLoading = true;
    notifyListeners();

    try {
      String? customerId;

      final newAgreements = await fetchNewAgreements(customerId: customerId);
      final agreements = await fetchExtraAgreements(customerId: customerId);
      final agreementsReturn =
          await fetchReturnAgreements(customerId: customerId);
      final agreementsLost = await fetchLostAgreements(customerId: customerId);
      final agreementsCancel =
          await fetchCancelAgreements(customerId: customerId);

      var filteredAgreementsNew = newAgreements;
      var filteredAgreements = agreements;
      var filteredAgreementsReturn = agreementsReturn;
      var filteredAgreementsLost = agreementsLost;
      var filteredAgreementsCancel = agreementsCancel;

      _newAgreements = filteredAgreementsNew;
      _extraAgreements = filteredAgreements;
      _returnAgreements = filteredAgreementsReturn;
      _lostAgreements = filteredAgreementsLost;
      _cancelAgreements = filteredAgreementsCancel;
    } catch (e) {
      debugPrint("Error fetching extra agreements: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search agreements with current filters
  void searchAgreements() {
    fetchData();
  }

  // Future<List<ServiceAgreementModel>> searchServiceAgreements({
  //   String? query,
  //   String? type,
  //   String? region,
  //   String? route,
  //   String? customerId,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  // }) async {
  //   try {
  //     print("Searching for service agreements with filters:");
  //     print("Query: $query, Type: $type, Region: $region, Route: $route");
  //     print("Customer ID: $customerId");
  //     print("Date range: ${fromDate?.toString()} to ${toDate?.toString()}");
  //
  //     // Start with base query
  //     Query baseQuery = db.collection("SERVICE_AGREEMENTS");
  //
  //     // Apply filters conditionally
  //     if (type != null && type.isNotEmpty) {
  //       baseQuery = baseQuery.where("AGREEMENT_TYPE", isEqualTo: type);
  //     }
  //
  //     if (region != null && region.isNotEmpty && region != "Select Region") {
  //       baseQuery = baseQuery.where("REGION", isEqualTo: region);
  //     }
  //
  //     if (route != null && route.isNotEmpty && route != "Select Route") {
  //       baseQuery = baseQuery.where("ROUTE_NUMBER", isEqualTo: route);
  //     }
  //
  //     if (customerId != null && customerId.isNotEmpty) {
  //       baseQuery = baseQuery.where("CUSTOMER_ID", isEqualTo: customerId);
  //     }
  //
  //     // Apply date range filters (assuming we use the ADDED_BY_DATE_MILLIS field)
  //     if (fromDate != null) {
  //       int fromMillis = fromDate.millisecondsSinceEpoch;
  //       baseQuery = baseQuery.where("ADDED_BY_DATE_MILLIS", isGreaterThanOrEqualTo: fromMillis);
  //     }
  //
  //     if (toDate != null) {
  //       // Set to end of day for the toDate
  //       DateTime endOfDay = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
  //       int toMillis = endOfDay.millisecondsSinceEpoch;
  //       baseQuery = baseQuery.where("ADDED_BY_DATE_MILLIS", isLessThanOrEqualTo: toMillis);
  //     }
  //
  //     // For search query, we need to check if there is a searchable field like in your activities
  //     // If not, we might need to do additional client-side filtering
  //     if (query != null && query.isNotEmpty) {
  //       // Option 1: If you have a SEARCHABLE_FIELD array like in your activities
  //       baseQuery = baseQuery.where("SEARCHABLE_FIELD", arrayContainsAny: [query]);
  //
  //       // Option 2: If you don't have a searchable field, we'll get all results and filter client-side
  //       // (Note: This is less efficient and might need pagination considerations)
  //     }
  //
  //     // Execute final query with ordering by date (newest first)
  //     QuerySnapshot querySnapshot = await baseQuery
  //         .orderBy("ADDED_BY_DATE_MILLIS", descending: true)
  //         .get();
  //
  //     print("Query returned ${querySnapshot.docs.length} documents");
  //
  //     // Map Firestore data to model objects (reusing your existing mapping logic)
  //     List<ServiceAgreementModel> serviceAgreements = querySnapshot.docs.map((doc) {
  //       final data = doc.data() as Map<String, dynamic>? ?? {};
  //
  //       // Extract FIVE_GALLON_BOTTLE data with null safety
  //       Map<String, dynamic> fiveGallonBottleData = {};
  //       if (data["FIVE_GALLON_BOTTLE"] is Map) {
  //         final bottleData = data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>? ?? {};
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
  //         fiveGallonBottleData["DEPOSIT_PRICE"] = data["DEPOSIT_PRICE"] ?? 0;
  //         fiveGallonBottleData["FACILITY_PRICE"] = data["FACILITY_PRICE"] ?? 0;
  //       }
  //
  //       return ServiceAgreementModel(
  //         floorNumber: data["FLOOR"] as String? ?? "",
  //         roomNumber: data["ROOM_NUMBER"] as String? ?? "",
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
  //         totalPrice: (data["TOTAL_PRICE"] as num?)?.toDouble() ?? 0.0,
  //         addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] as int? ?? 0,
  //         products: (data["PRODUCTS"] as Map<String, dynamic>?) ?? {},
  //         fiveGallonBottle: fiveGallonBottleData,
  //         dsrBottle: data["DSR_BOTTLES"] ?? 0,
  //         requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,
  //       );
  //     }).toList();
  //
  //     // If we've done a text search but couldn't use Firestore's built-in query capabilities,
  //     // perform client-side filtering here
  //     if (query != null && query.isNotEmpty && !baseQuery.toString().contains("SEARCHABLE_FIELD")) {
  //       final lowercaseQuery = query.toLowerCase();
  //       serviceAgreements = serviceAgreements.where((agreement) {
  //         return agreement.customerName.toLowerCase().contains(lowercaseQuery) ||
  //             agreement.customerId.toLowerCase().contains(lowercaseQuery) ||
  //             agreement.customerPhone.toLowerCase().contains(lowercaseQuery) ||
  //             agreement.buildingName.toLowerCase().contains(lowercaseQuery) ||
  //             agreement.agreementId.toLowerCase().contains(lowercaseQuery);
  //       }).toList();
  //     }
  //
  //     return serviceAgreements;
  //   } catch (e) {
  //     debugPrint("Error searching service agreements: $e");
  //     rethrow;
  //   }
  // }

  // Reset all filters and fetch data
  TextEditingController activitySearchController = TextEditingController();
  void resetFilters() {
    activitySearchController.clear();
    // _searchQuery = null;
    selectedActivityRegion.value = null;
    selectedActivityRoute.value = null;
    _extraCurrentPage = 1;
    _lostCurrentPage = 1;
    _returnCurrentPage = 1;
    notifyListeners();
    fetchData();
  }
  // Helper function to clear all filters and restore original data
  // In your CustomerCareWebProvider class

  String formatDate(DateTime? date) {
    return date != null
        ? "${date.day}/${date.month}/${date.year}"
        : "From Date";
  }

  // Filter variables
  DateTime? fromDate;
  DateTime? toDate;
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
      fromDate = null;
      toDate = null;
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

  List<String> dateRanges = [];
  String? _selectedDateRange;

  String? get selectedDateRange => _selectedDateRange;

  void _generateDateRangesForCurrentMonth() {
    DateTime now = DateTime.now();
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
      fromDate = null;
      toDate = null;
    } else {
      int monthIndex = _getMonthIndex(month);
      fromDate = DateTime(DateTime.now().year, monthIndex, 1);
      toDate = DateTime(DateTime.now().year, monthIndex + 1, 0);
    }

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

  void fetchActivityRegions() {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchActivityRegions',
    );
    print("Fetching the regions");
    db.collection("REGIONS").get().then((snapshot) {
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
      session.end();
    });
  }

  /// Fetch routes based on the selected region
  Future<void> fetchRoutesByRegion(String regionName) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegion',
    );
    if (regionName.isEmpty) {
      print("No region selected, no routes to display");
      return;
    }
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();
      session.trackRead('ROUTES', 'get', querySnapshot.docs.length);

      routeList.clear();
      for (var doc in querySnapshot.docs) {
        String routeNo = doc.data()["ROUTE_NO"];
        routeList.add(routeNo);
      }

      print("Routes for region $regionName: $routeList");
      // Reset the selected route to avoid inconsistencies
      selectedActivityRoute.value = null;
      notifyListeners(); // Update the UI
    } catch (e) {
      print("Error fetching routes for region $regionName: $e");
    } finally {
      session.end();
    }
  }

  Future<void> searchAgreementsForService() async {
    print("Starting searchAgreementsForService function");

    try {
      print("Initial agreements count: ${newAgreements.length}");

      // Reset pagination to first page
      _extraCurrentPage = 1;
      print("Reset pagination to page 1");

      // Store the original agreements list
      List<ServiceAgreementModel> filteredAgreements = List.from(newAgreements);
      print(
          "Created initial filtered list with ${filteredAgreements.length} items");

      // 1. Apply date-related filters
      if (fromDate != null && toDate != null) {
        print("Applying from/to date filter: ${fromDate} to ${toDate}");

        // Convert to DateTime objects with complete time information
        final startDate =
            DateTime(fromDate!.year, fromDate!.month, fromDate!.day, 0, 0, 0);
        final endDate =
            DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);

        print("Date range: ${startDate} to ${endDate}");

        int beforeCount = filteredAgreements.length;
        filteredAgreements = filteredAgreements.where((agreement) {
          final agreementDate =
              DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
          bool matches = agreementDate.isAfter(startDate) &&
                  agreementDate.isBefore(endDate) ||
              agreementDate.isAtSameMomentAs(startDate) ||
              agreementDate.isAtSameMomentAs(endDate);
          return matches;
        }).toList();

        print(
            "After date filtering: ${filteredAgreements.length} items (removed ${beforeCount - filteredAgreements.length})");
      } else {
        print("No from/to date filters applied, checking week/month filters");

        // 2. Apply week filter
        if (selectedWeek != null && selectedWeek != "Select Week") {
          print(
              "Applying week filter: $selectedWeek (weekStart: $weekStart, weekEnd: $weekEnd)");

          int beforeCount = filteredAgreements.length;
          filteredAgreements = filteredAgreements.where((agreement) {
            final agreementDate = DateTime.fromMicrosecondsSinceEpoch(
                agreement.addedByDateMillis);
            bool matches = (weekStart != null && weekEnd != null)
                ? (agreementDate.isAfter(weekStart!) ||
                        agreementDate.isAtSameMomentAs(weekStart!)) &&
                    (agreementDate.isBefore(weekEnd!) ||
                        agreementDate.isAtSameMomentAs(weekEnd!))
                : true;
            return matches;
          }).toList();

          print(
              "After week filtering: ${filteredAgreements.length} items (removed ${beforeCount - filteredAgreements.length})");
        }
        // 3. Apply month filter
        else if (selectedActivityMonth != null &&
            selectedActivityMonth != "Select Month") {
          print(
              "Applying month filter: $selectedActivityMonth (monthStart: $monthStart, monthEnd: $monthEnd)");

          int beforeCount = filteredAgreements.length;
          filteredAgreements = filteredAgreements.where((agreement) {
            final agreementDate = DateTime.fromMicrosecondsSinceEpoch(
                agreement.addedByDateMillis);
            bool matches = (monthStart != null && monthEnd != null)
                ? (agreementDate.isAfter(monthStart!) ||
                        agreementDate.isAtSameMomentAs(monthStart!)) &&
                    (agreementDate.isBefore(monthEnd!) ||
                        agreementDate.isAtSameMomentAs(monthEnd!))
                : true;
            return matches;
          }).toList();

          print(
              "After month filtering: ${filteredAgreements.length} items (removed ${beforeCount - filteredAgreements.length})");
        }
      }

      // 4. Apply region filter
      if (selectedActivityRegionn != null &&
          selectedActivityRegionn!.isNotEmpty &&
          selectedActivityRegionn != "Select region") {
        print("Applying region filter: $selectedActivityRegionn");

        int beforeCount = filteredAgreements.length;
        filteredAgreements = filteredAgreements.where((agreement) {
          bool matches = agreement.region.toLowerCase() ==
              selectedActivityRegionn!.toLowerCase();
          return matches;
        }).toList();

        print(
            "After region filtering: ${filteredAgreements.length} items (removed ${beforeCount - filteredAgreements.length})");
      }

      // 5. Apply route filter
      if (selectedActivityRoutee != null &&
          selectedActivityRoutee!.isNotEmpty &&
          selectedActivityRoutee != "Select Route") {
        print("Applying route filter: $selectedActivityRoutee");

        int beforeCount = filteredAgreements.length;

        filteredAgreements = filteredAgreements.where((agreement) {
          bool matches = agreement.route.toLowerCase() ==
              selectedActivityRoutee!.toLowerCase();
          return matches;
        }).toList();

        print(
            "After route filtering: ${filteredAgreements.length} items (removed ${beforeCount - filteredAgreements.length})");
      }

      // 6. Apply text search filters (name, phone, ID, salesman)
      if (searchQuery != null && searchQuery!.isNotEmpty) {
        print("Applying text search filter: '$searchQuery'");

        final query = searchQuery!.toLowerCase();
        int beforeCount = filteredAgreements.length;
        filteredAgreements = filteredAgreements.where((agreement) {
          return agreement.customerName.toLowerCase().contains(query) ||
              agreement.customerId.toLowerCase().contains(query) ||
              agreement.customerPhone.toLowerCase().contains(query) ||
              agreement.addedByName.toLowerCase().contains(query) ||
              agreement.customerType.toLowerCase().contains(query) ||
              agreement.region.toLowerCase().contains(query) ||
              agreement.route.toLowerCase().contains(query);
        }).toList();

        print(
            "After text search filtering: ${filteredAgreements.length} items (removed ${beforeCount - filteredAgreements.length})");
      }

      print("Final filtered count: ${filteredAgreements.length}");

      // Update the displayed list
      print("Updating newAgreements list with filtered results");
      List<ServiceAgreementModel> originalAgreements = List.from(newAgreements);
      _newAgreements = filteredAgreements;

      // Update pagination
      print(
          "Updating pagination with total items: ${filteredAgreements.length}");
      setExtraTotalItems(filteredAgreements.length);

      print("Notifying listeners of changes");
      notifyListeners();

      print("Search function completed successfully");
    } catch (e) {
      print('Error applying filters: $e');
      print('Error stack trace: ${StackTrace.current}');
    }
  }

  // Add pagination properties for each screen
  static const int itemsPerPage = 50;

  // Extra agreements pagination
  int _extraCurrentPage = 1;
  int _extraTotalItems = 0;

  // Lost agreements pagination
  int _lostCurrentPage = 1;
  int _lostTotalItems = 0;

  // Return agreements pagination
  int _returnCurrentPage = 1;
  int _returnTotalItems = 0;

  // New agreements pagination
  int _newCurrentPage = 1;
  int _newTotalItems = 0;

  // Cancel agreements pagination
  int _cancelCurrentPage = 1;
  int _cancelTotalItems = 0;

  // Getters for Extra
  int get extraCurrentPage => _extraCurrentPage;
  int get extraTotalPages => (_extraTotalItems / itemsPerPage).ceil();
  int get extraStartIndex => (_extraCurrentPage - 1) * itemsPerPage;
  int get extraEndIndex => extraStartIndex + itemsPerPage;

  // Getters for Lost
  int get lostCurrentPage => _lostCurrentPage;
  int get lostTotalPages => (_lostTotalItems / itemsPerPage).ceil();
  int get lostStartIndex => (_lostCurrentPage - 1) * itemsPerPage;
  int get lostEndIndex => lostStartIndex + itemsPerPage;

  // Getters for Return
  int get returnCurrentPage => _returnCurrentPage;
  int get returnTotalPages => (_returnTotalItems / itemsPerPage).ceil();
  int get returnStartIndex => (_returnCurrentPage - 1) * itemsPerPage;
  int get returnEndIndex => returnStartIndex + itemsPerPage;

  // Getters for New
  int get newCurrentPage => _newCurrentPage;
  int get newTotalPages => (_newTotalItems / itemsPerPage).ceil();
  int get newStartIndex => (_newCurrentPage - 1) * itemsPerPage;
  int get newEndIndex => newStartIndex + itemsPerPage;

  // Getters for Cancel
  int get cancelCurrentPage => _cancelCurrentPage;
  int get cancelTotalPages => (_cancelTotalItems / itemsPerPage).ceil();
  int get cancelStartIndex => (_cancelCurrentPage - 1) * itemsPerPage;
  int get cancelEndIndex => cancelStartIndex + itemsPerPage;

  // Methods for Extra pagination
  void setExtraTotalItems(int total) {
    _extraTotalItems = total;
    notifyListeners();
  }

  void nextExtraPage() {
    if (_extraCurrentPage < extraTotalPages) {
      _extraCurrentPage++;
      notifyListeners();
    }
  }

  void previousExtraPage() {
    if (_extraCurrentPage > 1) {
      _extraCurrentPage--;
      notifyListeners();
    }
  }

  // Methods for Lost pagination
  void setLostTotalItems(int total) {
    _lostTotalItems = total;
    notifyListeners();
  }

  void nextLostPage() {
    if (_lostCurrentPage < lostTotalPages) {
      _lostCurrentPage++;
      notifyListeners();
    }
  }

  void previousLostPage() {
    if (_lostCurrentPage > 1) {
      _lostCurrentPage--;
      notifyListeners();
    }
  }

  // Methods for Return pagination
  void setReturnTotalItems(int total) {
    _returnTotalItems = total;
    notifyListeners();
  }

  void nextReturnPage() {
    if (_returnCurrentPage < returnTotalPages) {
      _returnCurrentPage++;
      notifyListeners();
    }
  }

  void previousReturnPage() {
    if (_returnCurrentPage > 1) {
      _returnCurrentPage--;
      notifyListeners();
    }
  }

  // Methods for New pagination
  void setNewTotalItems(int total) {
    _newTotalItems = total;
    notifyListeners();
  }

  void nextNewPage() {
    if (_newCurrentPage < newTotalPages) {
      _newCurrentPage++;
      notifyListeners();
    }
  }

  void previousNewPage() {
    if (_newCurrentPage > 1) {
      _newCurrentPage--;
      notifyListeners();
    }
  }

  // Methods for Cancel pagination
  void setCancelTotalItems(int total) {
    _cancelTotalItems = total;
    notifyListeners();
  }

  void nextCancelPage() {
    if (_cancelCurrentPage < cancelTotalPages) {
      _cancelCurrentPage++;
      notifyListeners();
    }
  }

  void previousCancelPage() {
    if (_cancelCurrentPage > 1) {
      _cancelCurrentPage--;
      notifyListeners();
    }
  }

  List<CustomerDetails> _activeCustomers = [];
  List<CustomerDetails> get activeCustomers => _activeCustomers;

  Future<void> fetchActiveCustomers() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchActiveCustomers',
    );
    try {
      final QuerySnapshot snapshot = await db
          .collection("CUSTOMERS")
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();
      session.trackRead('CUSTOMERS', 'get', snapshot.docs.length);
      _activeCustomers = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return CustomerDetails(
          slNO: 0,
          customerId: doc.id,
          customerCode: data['CUSTOMER_CODE']?.toString() ?? '',
          addedAdminType: data['ADDED_ADMIN_TYPE'] ?? '',
          customerName: data['NAME'] ?? '',
          region: data['REGION'] ?? '',
          routeNumber: data['ROUTE'] ?? '',
          location: data['LOCATION'] ?? '',
          streetName: data['STREET_NAME'] ?? '',
          mainRoad: data['MAIN_ROAD'] ?? '',
          mobileNumbers: data['PHONE'] ?? '',
          whatsappNumber: data['WHATSAPP_NUMBER'] ?? '',
          buildingName: data['BUILDING_NAME'] ?? '',
          buildingNumber: data['BUILDING_NUMBER'] ?? '',
          floor: data['FLOOR'] ?? '',
          roomNumber: data['ROOM_NUMBER'] ?? '',
          email: data['EMAIL'] ?? '',
          currentSupplier: data['CURRENT_SUPPLIER'] ?? '',
          weeklyConsumption: data['WEEKLY_CONSUMPTION'] ?? 0,
          currentWeeklyConsumption: data['CURRENT_WEEKLY_CONSUMPTION'] ?? 0,
          bottlePrice: (data['BOTTLE_PRICE'] ?? 0).toDouble(),
          numberOfDispensers: data['NUMBER_OF_DISPENSERS'] ?? 0,
          landMark: data['LAND_MARK'] ?? '',
          remark: data['REMARK'] ?? '',
          isBachelor: data['IS_BACHELOR'] ?? false,
          isExistingCustomer: data['IS_EXISTING_CUSTOMER'] ?? false,
          doNotDisturb: data['DO_NOT_DISTURB'] ?? false,
          addedDate:
              (data['ADDED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
          buildingLocation: data['BUILDING_LOCATION'] ?? '',
          customerType: data['CUSTOMER_TYPE'] ?? '',
          status: data['STATUS'] ?? '',
          serviceDay: data['DELIVERY_DAY'] ?? '',
          mobilenumber: data['CUSTOMER_PHONE'] ?? '',
          dsrBottleCount: _toInt(data['DSR_BOTTLES']),
          followUpDate: (data['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ??
              DateTime.now(),
          enquiryDate:
              (data['ENQUIRY_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
        );
      }).toList();

      // Sort customers by name
      _activeCustomers.sort((a, b) => a.customerName.compareTo(b.customerName));
    } catch (e) {
      debugPrint('Error fetching active customers: $e');
      _activeCustomers = [];
    } finally {
      notifyListeners();
      session.end();
    }
  }

  Future<Map<String, List<ServiceAgreementModel>>> fetchCustomerAgreements(
      String customerId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCustomerAgreements',
    );
    Map<String, List<ServiceAgreementModel>> agreements = {
      'NEW': [],
      'EXTRA': [],
      'LOST': [],
      'RETURN': [],
      'CANCEL': []
    };

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .get();
      session.trackRead('SERVICE_AGREEMENTS', 'get', snapshot.docs.length);
      for (final doc in snapshot.docs) {
        final data = doc.data();

        /// 🔹 Optimized product filtering
        Map<String, dynamic>? filteredProducts;
        final products = data['PRODUCTS'];

        if (products is Map<String, dynamic>) {
          final filtered = Map.fromEntries(
            products.entries.where((entry) {
              final value = entry.value;
              if (value is! Map) return false;

              final plan = value['PLAN']?.toString().toUpperCase();
              return plan == 'FACILITY';
            }),
          );

          if (filtered.isNotEmpty) {
            filteredProducts = filtered;
          }
        }

        /// 🔹 Faster int parsing
        final filledBottleRaw = data['FILLED_FIVE_GALLON_BOTTLE'];
        final filledBottle = filledBottleRaw is int
            ? filledBottleRaw
            : int.tryParse('$filledBottleRaw') ?? 0;

        final agreement = ServiceAgreementModel(
          filledFiveGallonBottle: filledBottle,
          floorNumber: data['FLOOR'] ?? '',
          roomNumber: data['ROOM_NUMBER'] ?? '',
          agreementId: data['AGREEMENT_ID'] ?? '',
          agreementType:
              (data['AGREEMENT_TYPE'] ?? data['TYPE'])?.toString() ?? '',
          customerId: data['CUSTOMER_ID'] ?? '',
          customerCode: data['CUSTOMER_CODE'] ?? '',
          customerName: data['CUSTOMER_NAME'] ?? '',
          customerPhone: data['CUSTOMER_PHONE'] ?? '',
          customerEmail: data['EMAIL_ID'] ?? '',
          customerType: data['CUSTOMER_TYPE'] ?? '',
          route: data['ROUTE'] ?? '',
          region: data['REGION'] ?? '',
          buildingName: data['BUILDING_NAME'] ?? '',
          buildingNumber: data['BUILDING_NUMBER'] ?? '',
          addedById: data['ADDED_BY_ID'] ?? '',
          addedByName: data['ADDED_BY_NAME'] ?? '',
          totalPrice: (data['TOTAL_PRICE'] ?? 0).toDouble(),
          dsrBottle: data['DSR_BOTTLES'] ?? 0,
          requiredBottle: data['REQUIRED_BOTTLES'] ?? 0,
          addedByDateMillis: data['ADDED_BY_DATE_MILLIS'] ?? 0,
          products: filteredProducts,
          fiveGallonBottle: data['FIVE_GALLON_BOTTLE'],
          serialNumber: 1,
          remark: data["CANCELLED_REMARKS"] ?? "",
          addedByPhone: data['ADDED_BY_PHONE'] ?? "",
          serviceDay: data['DELIVERY_DAY'] is List
              ? (data['DELIVERY_DAY'] as List).join(', ')
              : data['DELIVERY_DAY']?.toString() ?? "",
          streetName: data['STREET'] ?? "",
          addedByType: data['ADDED_ADMIN_TYPE'] ?? "",
        );

        /// 🔹 Add to correct group (same logic, normalized to uppercase with fallback to NEW)
        var type = agreement.agreementType.toUpperCase();
        if (type.isEmpty || !agreements.containsKey(type)) {
          type = 'NEW';
        }
        agreements[type]!.add(agreement);
      }

      // Sort each list in-memory descending
      for (final list in agreements.values) {
        list.sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
      }

      return agreements;
    } catch (e) {
      print('Error fetching agreements: $e');
      return agreements;
    } finally {
      session.end();
    }
  }

  bool _isLoadingAgreements = false;
  String? _agreementError;
  Map<String, List<ServiceAgreementModel>> _customerAgreements = {};

  bool get isLoadingAgreements => _isLoadingAgreements;
  String? get agreementError => _agreementError;
  Map<String, List<ServiceAgreementModel>> get customerAgreements =>
      _customerAgreements;

  Future<void> loadCustomerAgreements(String customerId) async {
    if (_isLoadingAgreements) return;
    _isLoadingAgreements = true;
    _agreementError = null;
    notifyListeners();

    try {
      final data = await fetchCustomerAgreements(customerId);
      _customerAgreements = data;
      _agreementError = null;
    } catch (e) {
      _agreementError = e.toString();
      _customerAgreements = {};
    }
    _isLoadingAgreements = false;
    notifyListeners();
  }

  Future<void> exportReportToPDF(
      ServiceAgreementModel agreement, int index, String type) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('Service Agreement Report',
                style: pw.TextStyle(fontSize: 24)),
            pw.SizedBox(height: 20),
            pw.Text('Customer Name: ${agreement.customerName}'),
            pw.Text('Customer ID: ${agreement.customerId}'),
            pw.Text('Phone: ${agreement.customerPhone}'),
            pw.Text('Added By: ${agreement.addedByName}'),
            pw.Text('Region: ${agreement.region}'),
            pw.Text('Route: ${agreement.route}'),
            pw.Text('DSR: ${agreement.dsrBottle}'),
            pw.Text('Total Price: ${agreement.totalPrice} AED'),
            pw.SizedBox(height: 10),
            pw.Text(
                'Date: ${DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis)}'),
          ],
        ),
      ),
    );

    // Check storage permission
    var status = await Permission.storage.request();
    if (status.isGranted) {
      // Get external storage directory
      // final directory = await getExternalStorageDirectory();
      // final downloadPath = "${directory!.path}/ServiceAgreement_${agreement.customerName}_$index.pdf";
      //
      // final file = html.File(downloadPath);
      // await file.writeAsBytes(await pdf.save());

      // print("PDF saved at: $downloadPath");
    } else {
      print("Storage permission not granted");
    }
  }

  int _toInt(dynamic val) {
    if (val == null || val.toString().isEmpty) return 0;
    return int.tryParse(val.toString()) ?? 0;
  }
}

///old code
// import 'package:ant_design_flutter/ant_design_flutter.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/modals.dart';
//
// import '../../Admin(web)/controllers/admin_controllers.dart';
// import '../../Admin(web)/models/adminModels.dart';
//
// class CustomerCareWebProvider with ChangeNotifier {
//   CustomerCareWebProvider() {
//     getCustomerTypes();
//     getCustomerPhoneOrder();
//     fetchData();
//   }
//   final FirebaseFirestore db = FirebaseFirestore.instance;
// // customer message controller...........
//   TextEditingController customerMessageController = TextEditingController();
//
//   // for Add Product DropDown.....
//
//   bool _isDropdownVisible = false;
//
//   bool get isDropdownVisible => _isDropdownVisible;
//
//   void toggleDropdown() {
//     _isDropdownVisible = !_isDropdownVisible;
//     notifyListeners();
//   }
//
// // delivery date picker.....
//   DateTime? _selectedDate;
//
//   DateTime? get selectedDate => _selectedDate;
//
//   void updateDate(DateTime newDate) {
//     _selectedDate = newDate;
//     notifyListeners();
//   }
//
//   // payment type radio botton....
//   int _radioSelected = 1; // Default selection
//   String _radioVal = 'Cash';
//
//   int get radioSelected => _radioSelected;
//   String get radioVal => _radioVal;
//
//   void setRadioSelection(int value, String label) {
//     _radioSelected = value;
//     _radioVal = label;
//     notifyListeners();
//   }
//
//   // urgent order..........
//   bool isUrgentOrderSelected = false;
//
//   void toggleUrgentOrder() {
//     isUrgentOrderSelected = !isUrgentOrderSelected;
//     notifyListeners();
//   }
//
//   // Reschedule date picker...........
//
//   DateTime? selectedRescheduleDate;
//   TextEditingController rescheduleMessageController = TextEditingController();
//
//   Future<void> selectRescheduleDate(BuildContext context) async {
//     DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: selectedRescheduleDate ?? DateTime.now(),
//       firstDate: DateTime.now(),
//       lastDate: DateTime(9999),
//     );
//
//     if (picked != null && picked != selectedRescheduleDate) {
//       selectedRescheduleDate = picked;
//       notifyListeners();
//     }
//   }
//
//   // Assign to check Box.......
//
//   bool isSalesmanSelected = false;
//   bool isSalesManagerSelected = false;
//   bool isSalesExecutiveSelected = false;
//   bool isBranchManagerSelected = false;
//   bool isCallCenterSelected = false;
//
//   void toggleSalesman(bool value) {
//     isSalesmanSelected = value;
//     notifyListeners();
//   }
//
//   void removeProduct(int index) {
//     // Implement the logic to remove the product at the given index
//     selectedProducts.removeAt(index);
//     notifyListeners();
//   }
//
//   void toggleSalesManager(bool value) {
//     isSalesManagerSelected = value;
//     notifyListeners();
//   }
//
//   void toggleSalesExecutive(bool value) {
//     isSalesExecutiveSelected = value;
//     notifyListeners();
//   }
//
//   void toggleBranchManager(bool value) {
//     isBranchManagerSelected = value;
//     notifyListeners();
//   }
//
//   void toggleCallCenter(bool value) {
//     isCallCenterSelected = value;
//     notifyListeners();
//   }
//
//   // for add Product count.............
//
//   List<int> _counters = List.generate(10, (index) => 0);
//
//   int getCount(int index) => _counters[index];
//
//   void increment(int index) {
//     _counters[index]++;
//
//     selectedProducts[index].quantity = _counters[index].toDouble();
//     notifyListeners();
//   }
//
//   void decrement(int index) {
//     if (_counters[index] > 0) {
//       _counters[index]--;
//       selectedProducts[index].quantity = _counters[index].toDouble();
//       notifyListeners();
//     }
//   }
//
//   // customer selected Product..........
//   List<SelectedProduct> selectedProducts = [];
//
//   void addProductToOrder(
//       String name, String category, AdminProvider adminProvider) {
//     String price = '0.0';
//     int productIndex = -1;
//
//     if (category == 'Accessories') {
//       productIndex = adminProvider.accessoriesNames.indexOf(name);
//       if (productIndex != -1 &&
//           productIndex < adminProvider.accessoriesLocationPrices.length) {
//         price = adminProvider
//             .accessoriesLocationPrices[productIndex].dubai.offerPrice;
//       }
//     } else if (category == 'Pet Bottles') {
//       productIndex = adminProvider.petBottlesNames.indexOf(name);
//       if (productIndex != -1 &&
//           productIndex < adminProvider.petBottlesLocationPrices.length) {
//         price = adminProvider
//             .petBottlesLocationPrices[productIndex].dubai.offerPrice;
//       }
//     } else if (category == 'Coupons') {
//       price = '0.0';
//     }
//
//     int existingIndex = selectedProducts.indexWhere((product) =>
//     product.productName == name && product.productCategory == category);
//
//     if (existingIndex != -1) {
//       selectedProducts[existingIndex].quantity =
//           (selectedProducts[existingIndex].quantity ?? 0) + 1;
//       ;
//       _counters[existingIndex]++;
//     } else {
//       selectedProducts.add(SelectedProduct(productID: '',
//         productName: name,
//         productCategory: category,
//         price: price,
//         productPlan: 'Sale',
//       ));
//       _counters[selectedProducts.length - 1] = 1;
//     }
//
//     notifyListeners();
//   }
//   // selected Product add.........
//
//   void addCustomerPhoneOrder() async {
//     String phoneOrderId = DateTime.now().millisecondsSinceEpoch.toString();
//
//     String formattedDate = _selectedDate != null
//         ? DateFormat('dd/MM/yy').format(_selectedDate!)
//         : '';
//
//     // seleted products in map..........
//
//     Map<String, Map<String, dynamic>> productsMap = {};
//     for (var product in selectedProducts) {
//       productsMap[product.productName!] = {
//         'NAME': product.productName,
//         'PRICE': product.productPrice,
//         'TOTAL_PRICE': product.priceForFirebase,
//         'CATEGORY': product.productCategory,
//         'QUANTITY': product.quantity
//       };
//     }
//
//     // create assigned list..............
//
//     List<String> assignedTo = [];
//     if (isSalesmanSelected) assignedTo.add('Salesman');
//     if (isSalesManagerSelected) assignedTo.add('Sales Manager');
//     if (isSalesExecutiveSelected) assignedTo.add('Sales Executive');
//     if (isBranchManagerSelected) assignedTo.add('Branch Manager');
//     if (isCallCenterSelected) assignedTo.add('Call Center');
//
//     Map<String, dynamic> phoneOrderData = {
//       "PHONE_ORDER_ID": phoneOrderId,
//       "DELIVERY_DATE": formattedDate,
//       "PRODUCTS": productsMap,
//       "DOCUMENT_IMAGE": '',
//       "URGENT_ORDER": isUrgentOrderSelected ? "Yes" : "No",
//       "PAYMENT_TYPE": _radioVal,
//       "CUSTOMER_MESSAGE": customerMessageController.text,
//       "ASSIGN_TO": assignedTo,
//       "ORDER_TIME": DateTime.now(),
//     };
//     await FirebaseFirestore.instance
//         .collection("PHONE_ORDER_CUSTOMER")
//         .doc(phoneOrderId)
//         .set(phoneOrderData);
//     // clearPhoneOrder();
//     getCustomerPhoneOrder();
//     notifyListeners();
//   }
//
//   // clear phone order field..........
//
//   void clearPhoneOrder() {
//     customerMessageController.clear();
//     _selectedDate = null;
//     selectedProducts.clear();
//     _counters = List.generate(10, (index) => 0);
//     isUrgentOrderSelected = false;
//     _radioSelected = 1;
//     _radioVal = 'Cash';
//     isSalesmanSelected = false;
//     isSalesManagerSelected = false;
//     isSalesExecutiveSelected = false;
//     isBranchManagerSelected = false;
//     isCallCenterSelected = false;
//     notifyListeners();
//   }
//
//   // get phoneOrder Details.........
//
//   List<PhoneOrderDetailsClass> phoneOrderList = [];
//
//   Future<void> getCustomerPhoneOrder() async {
//     var datas = await FirebaseFirestore.instance
//         .collection("PHONE_ORDER_CUSTOMER")
//         .get();
//
//     if (datas.docs.isNotEmpty) {
//       phoneOrderList.clear();
//
//       for (var element in datas.docs) {
//         print("Data: $element");
//         Map<String, dynamic> map = element.data();
//
//         if (map.containsKey("PRODUCTS")) {
//           Map<String, dynamic> productsMap = map["PRODUCTS"];
//
//           // Format the timestamp properly
//           String formattedDate = "No Date";
//           if (map["ORDER_TIME"] != null) {
//             DateTime orderTime = map["ORDER_TIME"].toDate();
//             formattedDate = DateFormat('dd-MM-yyyy  hh:mm a').format(orderTime);
//           }
//
//           productsMap.forEach((key, productData) {
//             phoneOrderList.add(
//               PhoneOrderDetailsClass(
//                 productData["NAME"] ?? "No Name",
//                 productData["PRICE"] != null
//                     ? productData["PRICE"].toString()
//                     : "0",
//                 productData["QUANTITY"] != null
//                     ? productData["QUANTITY"].toString()
//                     : "0",
//                 formattedDate,
//               ),
//             );
//           });
//         }
//       }
//     }
//     notifyListeners();
//   }
//
//   String _selectedCustomerType = '';
//   String get selectedCustomerType => _selectedCustomerType;
//   void updateCustomerType(String customerType) {
//     _selectedCustomerType = customerType;
//     notifyListeners();
//   }
//
//   List<CustomerTypeModel> _customerTypes = [];
//   List<String> get customerTypeNames =>
//       _customerTypes.map((type) => type.custName).toList();
//
//   Future<void> getCustomerTypes() async {
//     try {
//       final QuerySnapshot snapshot =
//       await db.collection("CUSTOMER_TYPES").get();
//
//       if (snapshot.docs.isNotEmpty) {
//         _customerTypes.clear();
//
//         for (var doc in snapshot.docs) {
//           final data = doc.data() as Map<String, dynamic>;
//           _customerTypes.add(CustomerTypeModel(
//             doc.id,
//             data['CUSTOMER_NAME'] ?? '',
//           ));
//         }
//
//         print('Fetched ${_customerTypes.length} customer types');
//       } else {
//         print('No customer types found in Firestore');
//       }
//
//       notifyListeners();
//     } catch (e) {
//       print('Error fetching customer types: $e');
//       _customerTypes = [];
//       notifyListeners();
//     }
//   }
//
//   Future<List<ServiceAgreementModel>> fetchServiceAgreementsByType(String type,
//       {String? customerId}) async {
//     print("return");
//     try {
//       // Build the query with conditional filtering
//       Query query = db
//           .collection("SERVICE_AGREEMENTS")
//           .where("AGREEMENT_TYPE", isEqualTo: type);
//
//       print("return1");
//       if (customerId?.isNotEmpty ?? false) {
//         query = query.where("CUSTOMER_ID", isEqualTo: customerId);
//         print("return2");
//       }
//
//       QuerySnapshot querySnapshot = await query.get();
//
//       // Map Firestore data to model objects
//       List<ServiceAgreementModel> serviceAgreements =
//       querySnapshot.docs.map((doc) {
//         print("return3");
//         final data = doc.data() as Map<String, dynamic>? ?? {};
//
//         // Extract FIVE_GALLON_BOTTLE data with null safety
//         Map<String, dynamic> fiveGallonBottleData = {};
//         if (data["FIVE_GALLON_BOTTLE"] is Map) {
//           final bottleData =
//               data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>? ?? {};
//           // Only include fields that exist in the data
//           if (bottleData.containsKey("DEPOSIT")) {
//             fiveGallonBottleData["DEPOSIT"] = bottleData["DEPOSIT"];
//           }
//           if (bottleData.containsKey("FACILITY")) {
//             fiveGallonBottleData["FACILITY"] = bottleData["FACILITY"];
//           }
//           if (bottleData.containsKey("TOTAL_PRICE")) {
//             fiveGallonBottleData["TOTAL_PRICE"] = bottleData["TOTAL_PRICE"];
//           }
//           if (bottleData.containsKey("TOTAL_COUNT")) {
//             fiveGallonBottleData["TOTAL_COUNT"] = bottleData["TOTAL_COUNT"];
//           }
//           fiveGallonBottleData["DEPOSIT_PRICE"] = data["DEPOSIT_PRICE"] ?? 0;
//           fiveGallonBottleData["FACILITY_PRICE"] = data["FACILITY_PRICE"] ?? 0;
//         }
//
//         return ServiceAgreementModel(
//           floorNumber: data["FLOOR"] as String? ?? "",
//           roomNumber: data["ROOM_NUMBER"] as String? ?? "",
//           agreementId: data["AGREEMENT_ID"] as String? ?? "",
//           agreementType: data["AGREEMENT_TYPE"] as String? ?? "",
//           customerId: data["CUSTOMER_ID"] as String? ?? "",
//           customerName: data["CUSTOMER_NAME"] as String? ?? "",
//           customerPhone: data["CUSTOMER_PHONE"] as String? ?? "",
//           customerType: data["CUSTOMER_TYPE"] as String? ?? "",
//           route: data["ROUTE_NUMBER"] as String? ?? "",
//           region: data["REGION"] as String? ?? "",
//           buildingName: data["BUILDING_NAME"] as String? ?? "",
//           buildingNumber: data["BUILDING_NUMBER"] as String? ?? "",
//           addedById: data["ADDED_BY_ID"] as String? ?? "",
//           addedByName: data["ADDED_BY_NAME"] as String? ?? "",
//           totalPrice: (data["TOTAL_PRICE"] as num?)?.toDouble() ?? 0.0,
//           addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] as int? ?? 0,
//           products: (data["PRODUCTS"] as Map<String, dynamic>?) ?? {},
//           fiveGallonBottle: fiveGallonBottleData,
//           dsrBottle: data["DSR_BOTTLES"] ?? 0,
//           requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,
//         );
//       }).toList();
//
//       // Sort by date, newest first
//       serviceAgreements
//           .sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
//       print("return4");
//       return serviceAgreements;
//     } catch (e) {
//       debugPrint("Error fetching $type agreements: $e");
//       rethrow; // Allows error to propagate further for better debugging
//     }
//   }
//
//   Future<List<ServiceAgreementModel>> fetchExtraAgreements(
//       {String? customerId}) {
//     return fetchServiceAgreementsByType("EXTRA", customerId: customerId);
//   }
//
//   Future<List<ServiceAgreementModel>> fetchReturnAgreements(
//       {String? customerId}) {
//     print("returndfndfnr");
//     return fetchServiceAgreementsByType("RETURN", customerId: customerId);
//   }
//
//   Future<List<ServiceAgreementModel>> fetchLostAgreements(
//       {String? customerId}) {
//     return fetchServiceAgreementsByType("LOST", customerId: customerId);
//   }
//
//   Future<Map<String, List<ServiceAgreementModel>>>
//   fetchAllAgreementsForCustomer(String customerId) async {
//     if (customerId.isEmpty) {
//       return {"EXTRA": [], "RETURN": [], "LOST": [], "CANCEL": []};
//     }
//
//     Map<String, List<ServiceAgreementModel>> result = {};
//
//     result["EXTRA"] = await fetchExtraAgreements(customerId: customerId);
//     result["RETURN"] = await fetchReturnAgreements(customerId: customerId);
//     result["LOST"] = await fetchLostAgreements(customerId: customerId);
//
//     Query query = db
//         .collection("SERVICE_AGREEMENTS")
//         .where("AGREEMENT_TYPE", isEqualTo: "CANCEL")
//         .where("CUSTOMER_ID", isEqualTo: customerId);
//
//     QuerySnapshot querySnapshot = await query.get();
//     List<ServiceAgreementModel> cancelAgreements = [];
//
//     for (var doc in querySnapshot.docs) {
//       Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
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
//       cancelAgreements.add(ServiceAgreementModel(
//         floorNumber: data["FLOOR"] ?? "",
//         roomNumber: data["ROOM_NUMBER"] ?? "",
//         agreementId: data["AGREEMENT_ID"] ?? "",
//         agreementType: data["AGREEMENT_TYPE"] ?? "",
//         customerId: data["CUSTOMER_ID"] ?? "",
//         customerName: data["CUSTOMER_NAME"] ?? "",
//         customerPhone: data["CUSTOMER_PHONE"] ?? "",
//         customerType: data["CUSTOMER_TYPE"] ?? "",
//         route: data["ROUTE_NUMBER"] ?? "",
//         region: data["REGION"] ?? "",
//         buildingName: data["BUILDING_NAME"] ?? "",
//         buildingNumber: data["BUILDING_NUMBER"] ?? "",
//         addedById: data["ADDED_BY_ID"] ?? "",
//         addedByName: data["ADDED_BY_NAME"] ?? "",
//         totalPrice: (data["TOTAL_PRICE"] ?? 0).toDouble(),
//         addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] ?? 0,
//         products: data["PRODUCTS"] as Map<String, dynamic>?,
//         fiveGallonBottle: fiveGallonBottleData,
//         dsrBottle: data["DSR_BOTTLES"] ?? 0,
//         requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,
//       ));
//     }
//
//     cancelAgreements
//         .sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
//     result["CANCEL"] = cancelAgreements;
//
//     return result;
//   }
//
//   // Future<List<ServiceAgreementModel>> fetchExtraAgreements({String? customerId}) {
//   //   return fetchServiceAgreementsByType("EXTRA", customerId: customerId);
//   // }
//   //
//   // Future<List<ServiceAgreementModel>> fetchReturnAgreements({String? customerId}) {
//   //   print("returndfndfnr");
//   //   return fetchServiceAgreementsByType("RETURN", customerId: customerId);
//   // }
//   //
//   // Future<List<ServiceAgreementModel>> fetchLostAgreements({String? customerId}) {
//   //   return fetchServiceAgreementsByType("LOST", customerId: customerId);
//   // }
//   //
//   // Future<Map<String, List<ServiceAgreementModel>>> fetchAllAgreementsForCustomer(String customerId) async {
//   //   if (customerId.isEmpty) {
//   //     return {
//   //       "EXTRA": [],
//   //       "RETURN": [],
//   //       "LOST": [],
//   //       "CANCEL": []
//   //     };
//   //   }
//   //
//   //   Map<String, List<ServiceAgreementModel>> result = {};
//   //
//   //   result["EXTRA"] = await fetchExtraAgreements(customerId: customerId);
//   //   result["RETURN"] = await fetchReturnAgreements(customerId: customerId);
//   //   result["LOST"] = await fetchLostAgreements(customerId: customerId);
//   //
//   //
//   //   Query query = db.collection("SERVICE_AGREEMENTS")
//   //       .where("AGREEMENT_TYPE", isEqualTo: "CANCEL")
//   //       .where("CUSTOMER_ID", isEqualTo: customerId);
//   //
//   //   QuerySnapshot querySnapshot = await query.get();
//   //   List<ServiceAgreementModel> cancelAgreements = [];
//   //
//   //   for (var doc in querySnapshot.docs) {
//   //     Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//   //
//   //     cancelAgreements.add(
//   //         ServiceAgreementModel(
//   //           agreementId: data["AGREEMENT_ID"] ?? "",
//   //           agreementType: data["AGREEMENT_TYPE"] ?? "",
//   //           customerId: data["CUSTOMER_ID"] ?? "",
//   //           customerName: data["CUSTOMER_NAME"] ?? "",
//   //           customerPhone: data["CUSTOMER_PHONE"] ?? "",
//   //           customerType: data["CUSTOMER_TYPE"] ?? "",
//   //           route: data["ROUTE_NUMBER"] ?? "",
//   //           region: data["REGION"] ?? "",
//   //           buildingName: data["BUILDING_NAME"] ?? "",
//   //           buildingNumber: data["BUILDING_NUMBER"] ?? "",
//   //           addedById: data["ADDED_BY_ID"] ?? "",
//   //           addedByName: data["ADDED_BY_NAME"] ?? "",
//   //           totalPrice: (data["TOTAL_PRICE"] ?? 0).toDouble(),
//   //           addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] ?? 0,
//   //           products: data["PRODUCTS"] as Map<String, dynamic>?,
//   //           fiveGallonBottle: data["FIVE_GALLON_BOTTLE"] as Map<String, dynamic>?,
//   //           dsrBottle: data["DSR_BOTTLES"] ?? 0 ,
//   //           requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,
//   //         )
//   //     );
//   //   }
//   //
//   //   cancelAgreements.sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
//   //   result["CANCEL"] = cancelAgreements;
//   //
//   //   return result;
//   // }
//   List<ServiceAgreementModel> _extraAgreements = [];
//   List<ServiceAgreementModel> _returnAgreements = [];
//   List<ServiceAgreementModel> _lostAgreements = [];
//   bool _isLoading = true;
//   String? _searchQuery;
//   String? _selectedRegion = 'Selected Region';
//   String? _selectedRoute = 'Selected Rout';
//
//   // Getters
//   List<ServiceAgreementModel> get extraAgreements => _extraAgreements;
//   List<ServiceAgreementModel> get returnAgreements => _returnAgreements;
//   List<ServiceAgreementModel> get lostAgreements => _lostAgreements;
//   bool get isLoading => _isLoading;
//   String? get searchQuery => _searchQuery;
//   String? get selectedRegion => _selectedRegion;
//   String? get selectedRoute => _selectedRoute;
//
//   // Set search query
//   void setSearchQuery(String? query) {
//     _searchQuery = query;
//     notifyListeners();
//   }
//
//   // Set selected region
//   void setSelectedRegion(String? region) {
//     _selectedRegion = region;
//     notifyListeners();
//   }
//
//   // Set selected route
//   void setSelectedRoute(String? route) {
//     _selectedRoute = route;
//     notifyListeners();
//   }
//
//   // Fetch data with optional filters
//   Future<void> fetchData1() async {
//     _isLoading = true;
//     notifyListeners();
//
//     try {
//       // Build filter parameters based on search and selections
//       String? customerId;
//       if (_searchQuery != null && _searchQuery!.isNotEmpty) {
//         // You might need additional logic to determine if search is ID or name
//         customerId = _searchQuery;
//       }
//
//       // Fetch agreements from the database
//       final agreements = await fetchExtraAgreements(customerId: customerId);
//
//       // Apply additional filters that couldn't be done at database level
//       var filteredAgreements = agreements;
//
//       if (_selectedRegion != null &&
//           _selectedRegion != 'All' &&
//           _selectedRegion != 'Selected Region') {
//         filteredAgreements = filteredAgreements
//             .where((agreement) => agreement.region == _selectedRegion)
//             .toList();
//       }
//
//       if (_selectedRoute != null &&
//           _selectedRoute != 'All' &&
//           _selectedRoute != 'Selected Rout') {
//         filteredAgreements = filteredAgreements
//             .where((agreement) => agreement.route == _selectedRoute)
//             .toList();
//       }
//
//       _extraAgreements = filteredAgreements;
//     } catch (e) {
//       debugPrint("Error fetching extra agreements: $e");
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
//
//   Future<void> fetchData() async {
//     _isLoading = true;
//     notifyListeners();
//
//     try {
//       String? customerId;
//
//       final agreements = await fetchExtraAgreements(customerId: customerId);
//       final agreementsReturn =
//       await fetchReturnAgreements(customerId: customerId);
//       final agreementsLost = await fetchLostAgreements(customerId: customerId);
//
//       var filteredAgreements = agreements;
//       var filteredAgreementsReturn = agreementsReturn;
//       var filteredAgreementsLost = agreementsLost;
//
//       _extraAgreements = filteredAgreements;
//       _returnAgreements = filteredAgreementsReturn;
//       _lostAgreements = filteredAgreementsLost;
//     } catch (e) {
//       debugPrint("Error fetching extra agreements: $e");
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
//
//   // Search agreements with current filters
//   void searchAgreements() {
//     fetchData();
//   }
//
//   // Reset all filters and fetch data
//   void resetFilters() {
//     _searchQuery = null;
//     _selectedRegion = 'Selected Region';
//     _selectedRoute = 'Selected Rout';
//     _extraCurrentPage = 1;
//     _lostCurrentPage = 1;
//     _returnCurrentPage = 1;
//     notifyListeners();
//     fetchData();
//   }
//
//   // Add pagination properties for each screen
//   static const int itemsPerPage = 50;
//
//   // Extra agreements pagination
//   int _extraCurrentPage = 1;
//   int _extraTotalItems = 0;
//
//   // Lost agreements pagination
//   int _lostCurrentPage = 1;
//   int _lostTotalItems = 0;
//
//   // Return agreements pagination
//   int _returnCurrentPage = 1;
//   int _returnTotalItems = 0;
//
//   // Getters for Extra
//   int get extraCurrentPage => _extraCurrentPage;
//   int get extraTotalPages => (_extraTotalItems / itemsPerPage).ceil();
//   int get extraStartIndex => (_extraCurrentPage - 1) * itemsPerPage;
//   int get extraEndIndex => extraStartIndex + itemsPerPage;
//
//   // Getters for Lost
//   int get lostCurrentPage => _lostCurrentPage;
//   int get lostTotalPages => (_lostTotalItems / itemsPerPage).ceil();
//   int get lostStartIndex => (_lostCurrentPage - 1) * itemsPerPage;
//   int get lostEndIndex => lostStartIndex + itemsPerPage;
//
//   // Getters for Return
//   int get returnCurrentPage => _returnCurrentPage;
//   int get returnTotalPages => (_returnTotalItems / itemsPerPage).ceil();
//   int get returnStartIndex => (_returnCurrentPage - 1) * itemsPerPage;
//   int get returnEndIndex => returnStartIndex + itemsPerPage;
//
//   // Methods for Extra pagination
//   void setExtraTotalItems(int total) {
//     _extraTotalItems = total;
//     notifyListeners();
//   }
//
//   void nextExtraPage() {
//     if (_extraCurrentPage < extraTotalPages) {
//       _extraCurrentPage++;
//       notifyListeners();
//     }
//   }
//
//   void previousExtraPage() {
//     if (_extraCurrentPage > 1) {
//       _extraCurrentPage--;
//       notifyListeners();
//     }
//   }
//
//   // Methods for Lost pagination
//   void setLostTotalItems(int total) {
//     _lostTotalItems = total;
//     notifyListeners();
//   }
//
//   void nextLostPage() {
//     if (_lostCurrentPage < lostTotalPages) {
//       _lostCurrentPage++;
//       notifyListeners();
//     }
//   }
//
//   void previousLostPage() {
//     if (_lostCurrentPage > 1) {
//       _lostCurrentPage--;
//       notifyListeners();
//     }
//   }
//
//   // Methods for Return pagination
//   void setReturnTotalItems(int total) {
//     _returnTotalItems = total;
//     notifyListeners();
//   }
//
//   void nextReturnPage() {
//     if (_returnCurrentPage < returnTotalPages) {
//       _returnCurrentPage++;
//       notifyListeners();
//     }
//   }
//
//   void previousReturnPage() {
//     if (_returnCurrentPage > 1) {
//       _returnCurrentPage--;
//       notifyListeners();
//     }
//   }
//
//   List<CustomerDetails> _activeCustomers = [];
//   List<CustomerDetails> get activeCustomers => _activeCustomers;
//
//   Future<void> fetchActiveCustomers() async {
//     try {
//       final QuerySnapshot snapshot = await db
//           .collection("CUSTOMERS")
//           .where("STATUS", isEqualTo: "ACTIVE")
//           .get();
//
//       _activeCustomers = snapshot.docs.map((doc) {
//         final data = doc.data() as Map<String, dynamic>;
//         return CustomerDetails(
//           customerId: doc.id,
//           addedAdminType: data['ADDED_ADMIN_TYPE'] ?? '',
//           customerName: data['NAME'] ?? '',
//           region: data['REGION'] ?? '',
//           routeNumber: data['ROUTE'] ?? '',
//           location: data['LOCATION'] ?? '',
//           streetName: data['STREET_NAME'] ?? '',
//           mainRoad: data['MAIN_ROAD'] ?? '',
//           mobileNumber: data['PHONE'] ?? '',
//           whatsappNumber: data['WHATSAPP_NUMBER'] ?? '',
//           buildingName: data['BUILDING_NAME'] ?? '',
//           buildingNumber: data['BUILDING_NUMBER'] ?? '',
//           floor: data['FLOOR'] ?? '',
//           roomNumber: data['ROOM_NUMBER'] ?? '',
//           email: data['EMAIL'] ?? '',
//           currentSupplier: data['CURRENT_SUPPLIER'] ?? '',
//           weeklyConsumption: data['WEEKLY_CONSUMPTION'] ?? 0,
//           currentWeeklyConsumption: data['CURRENT_WEEKLY_CONSUMPTION'] ?? 0,
//           bottlePrice: (data['BOTTLE_PRICE'] ?? 0).toDouble(),
//           numberOfDispensers: data['NUMBER_OF_DISPENSERS'] ?? 0,
//           landMark: data['LAND_MARK'] ?? '',
//           remark: data['REMARK'] ?? '',
//           isBachelor: data['IS_BACHELOR'] ?? false,
//           isExistingCustomer: data['IS_EXISTING_CUSTOMER'] ?? false,
//           doNotDisturb: data['DO_NOT_DISTURB'] ?? false,
//           addedDate:
//           (data['ADDED_DATE'] as Timestamp?)?.toDate() ?? DateTime.now(),
//           buildingLocation: data['BUILDING_LOCATION'] ?? '',
//           customerType: data['CUSTOMER_TYPE'] ?? '',
//           status: data['STATUS'] ?? '',
//         );
//       }).toList();
//
//       // Sort customers by name
//       _activeCustomers.sort((a, b) => a.customerName.compareTo(b.customerName));
//     } catch (e) {
//       debugPrint('Error fetching active customers: $e');
//       _activeCustomers = [];
//     } finally {
//       notifyListeners();
//     }
//   }
//
//   Future<Map<String, List<ServiceAgreementModel>>> fetchCustomerAgreements(
//       String customerId) async {
//     Map<String, List<ServiceAgreementModel>> agreements = {
//       'EXTRA': [],
//       'LOST': [],
//       'RETURN': [],
//       'CANCEL': []
//     };
//
//     try {
//       final QuerySnapshot snapshot = await FirebaseFirestore.instance
//           .collection('SERVICE_AGREEMENTS')
//           .where('CUSTOMER_ID', isEqualTo: customerId)
//           .get();
//
//       for (var doc in snapshot.docs) {
//         final data = doc.data() as Map<String, dynamic>;
//         final agreement = ServiceAgreementModel(
//           agreementId: data['AGREEMENT_ID'] ?? '',
//           agreementType: data['AGREEMENT_TYPE'] ?? '',
//           customerId: data['CUSTOMER_ID'] ?? '',
//           customerName: data['CUSTOMER_NAME'] ?? '',
//           customerPhone: data['CUSTOMER_PHONE'] ?? '',
//           customerType: data['CUSTOMER_TYPE'] ?? '',
//           route: data['ROUTE'] ?? '',
//           region: data['REGION'] ?? '',
//           buildingName: data['BUILDING_NAME'] ?? '',
//           buildingNumber: data['BUILDING_NUMBER'] ?? '',
//           addedById: data['ADDED_BY_ID'] ?? '',
//           addedByName: data['ADDED_BY_NAME'] ?? '',
//           totalPrice: (data['TOTAL_PRICE'] ?? 0.0).toDouble(),
//           dsrBottle: data['DSR_BOTTLES'] ?? 0,
//           requiredBottle: data['REQUIRED_BOTTLES'] ?? 0,
//           addedByDateMillis: data['ADDED_BY_DATE_MILLIS'] ?? 0,
//           products: data['PRODUCTS'],
//           fiveGallonBottle: data['FIVE_GALLON_BOTTLE'],
//         );
//
//         if (agreements.containsKey(agreement.agreementType)) {
//           agreements[agreement.agreementType]!.add(agreement);
//         }
//       }
//
//       // Sort each list by date
//       agreements.forEach((key, list) {
//         list.sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
//       });
//
//       notifyListeners();
//       return agreements;
//     } catch (e) {
//       print('Error fetching agreements: $e');
//       return agreements;
//     }
//   }
//
//   bool _isLoadingAgreements = false;
//   String? _agreementError;
//   Map<String, List<ServiceAgreementModel>> _customerAgreements = {};
//
//   bool get isLoadingAgreements => _isLoadingAgreements;
//   String? get agreementError => _agreementError;
//   Map<String, List<ServiceAgreementModel>> get customerAgreements =>
//       _customerAgreements;
//
//   Future<void> loadCustomerAgreements(String customerId) async {
//     _isLoadingAgreements = true;
//     _agreementError = null;
//     notifyListeners();
//
//     try {
//       _customerAgreements = await fetchCustomerAgreements(customerId);
//       _agreementError = null;
//     } catch (e) {
//       _agreementError = e.toString();
//       _customerAgreements = {};
//     } finally {
//       _isLoadingAgreements = false;
//       notifyListeners();
//     }
//   }
// }
