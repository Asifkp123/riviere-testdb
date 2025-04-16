import 'dart:io' as html;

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

import '../../Admin(web)/controllers/admin_controllers.dart';
import '../../Admin(web)/models/adminModels.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class CustomerCareWebProvider with ChangeNotifier {
  CustomerCareWebProvider() {
    getCustomerTypes();
    getCustomerPhoneOrder();
    fetchData();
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
    var datas = await FirebaseFirestore.instance
        .collection("PHONE_ORDER_CUSTOMER")
        .get();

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

  Future<List<ServiceAgreementModel>> fetchServiceAgreementsByType(String type,
      {String? customerId}) async {
    print("return");
    print("Fetching agreements of type: $type, customerId: $customerId");
    try {

      final sampleQuery = await db.collection("SERVICE_AGREEMENTS").limit(3).get();
      // print("Database check: Found ${sampleQuery.docs.length} documents in SERVICE_AGREEMENTS");

      if (sampleQuery.docs.isNotEmpty) {
        // print("Sample document fields:");
        final sampleDoc = sampleQuery.docs.first.data() as Map<String, dynamic>;
        sampleDoc.forEach((key, value) {
          print("  $key: $value");
        });
      }



      // Build the query with conditional filtering
      Query query = db
          .collection("SERVICE_AGREEMENTS")
          .where("AGREEMENT_TYPE", isEqualTo: type);


      print("return1");
      if (customerId?.isNotEmpty ?? false) {
        query = query.where("CUSTOMER_ID", isEqualTo: customerId);
        print("return2");
      }

      QuerySnapshot querySnapshot = await query.get();
      // print("Query returned ${querySnapshot.docs.length} documents");

      // Map Firestore data to model objects
      List<ServiceAgreementModel> serviceAgreements =
          querySnapshot.docs.map((doc) {
        // print("return3");
        final data = doc.data() as Map<String, dynamic>? ?? {};

        // Extract FIVE_GALLON_BOTTLE data with null safety

        int addedByDateMillis = data["ADDED_BY_DATE_MILLIS"] as int? ?? 0;
        // print('addedByDateMillis: $addedByDateMillis');

        // Optional: print as readable DateTime
        DateTime date = DateTime.fromMillisecondsSinceEpoch(addedByDateMillis);
        // print('Readable Date: $date');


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
          fiveGallonBottleData["DEPOSIT_PRICE"] = data["DEPOSIT_PRICE"] ?? 0;
          fiveGallonBottleData["FACILITY_PRICE"] = data["FACILITY_PRICE"] ?? 0;
        }

        return ServiceAgreementModel(
          floorNumber: data["FLOOR"] as String? ?? "",
          roomNumber: data["ROOM_NUMBER"] as String? ?? "",
          agreementId: data["AGREEMENT_ID"] as String? ?? "",
          agreementType: data["AGREEMENT_TYPE"] as String? ?? "",
          customerId: data["CUSTOMER_ID"] as String? ?? "",
          customerName: data["CUSTOMER_NAME"] as String? ?? "",
          customerPhone: data["CUSTOMER_PHONE"] as String? ?? "",
          customerType: data["CUSTOMER_TYPE"] as String? ?? "",
          route: data["ROUTE_NUMBER"] as String? ?? "",
          region: data["REGION"] as String? ?? "",
          buildingName: data["BUILDING_NAME"] as String? ?? "",
          buildingNumber: data["BUILDING_NUMBER"] as String? ?? "",
          addedById: data["ADDED_BY_ID"] as String? ?? "",
          addedByName: data["ADDED_BY_NAME"] as String? ?? "",
          totalPrice: (data["TOTAL_PRICE"] as num?)?.toDouble() ?? 0.0,
          addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] as int? ?? 0,
          products: (data["PRODUCTS"] as Map<String, dynamic>?) ?? {},
          fiveGallonBottle: fiveGallonBottleData,
          dsrBottle: data["DSR_BOTTLES"] ?? 0,
          requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,

        );

      }).toList();


      // Sort by date, newest first
      serviceAgreements
          .sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
      // print("return4");
      return serviceAgreements;
    } catch (e) {
      debugPrint("Error fetching $type agreements: $e");
      rethrow; // Allows error to propagate further for better debugging
    }
  }

  int servicePageSize=6;

  DocumentSnapshot? serviceLastDocument;

  List<List<DocumentSnapshot>> servicePages = [];
  int serviceCurrentPageIndex=-1;
  bool isLoadingService=false ;
  int serviceDocCount=0;
  List<ServiceAgreementModel> serviceAgreementList=[];
  List<ServiceAgreementModel> filterServiceAgreementList=[];


  void fetchInitialService(String type) async {
    print("fetching initial serviceagrement");
    isLoadingService = true;
    notifyListeners();

    print("Fetching agreements of type of service: $type");
    try {
      print("lllmmm");
      // dynamic collectionRef;
      // final collectionRef =  db.collection("SERVICE_AGREEMENTS").get();

     final  collectionRef =  db.collection("SERVICE_AGREEMENTS").where("AGREEMENT_TYPE",isEqualTo: type);
      print("hhhhjhg");
     // print("Database service check: Found ${collectionRef.docs.length} documents in SERVICE_AGREEMENTS");
      final countQuery = collectionRef.count();
      final snapshot = await countQuery.get();
      serviceDocCount=snapshot.count!;
      notifyListeners();


      // Modify query to avoid duplicate "where" condition
      dynamic query=db.collection("SERVICE_AGREEMENTS")
          .where("AGREEMENT_TYPE", isEqualTo: type)
          .orderBy("ADDED_BY_DATE",descending: true)
          .limit(servicePageSize);
      print("pkkk");
      final value1 = await query.get();
      if (value1.docs.isNotEmpty) {
        print("mookk");
        servicePages.clear();
        serviceAgreementList.clear();
        filterServiceAgreementList.clear();
        servicePages= [value1.docs];
        serviceCurrentPageIndex=1;
        serviceLastDocument= value1.docs.last;
        processFetchedServices(value1.docs);
        print("Fetched  service ${value1.docs.length} documents");
      }
      else{
        serviceAgreementList.clear();
        filterServiceAgreementList.clear();
        print("No documents found for CALL_TYPE: $type");

      }
      }
      catch(e){
        print("unable to fetch initial agreements :$e");
      }
      finally{
      isLoadingService=false;
      notifyListeners();
      }

  }
  void processFetchedServices(List<DocumentSnapshot> docs){
    print("Fetching serviceAgmt");

    serviceAgreementList.clear();
    filterServiceAgreementList.clear();
    int startSerialNumber =
        (serviceCurrentPageIndex - 1) * servicePageSize + 1;
    for(int i=0;i<docs.length;i++){
      try{
        var doc = docs[i];
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String callType = data["CALL_TYPE"]?.toString().toUpperCase() ?? "NEW";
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
          fiveGallonBottleData["DEPOSIT_PRICE"] = data["DEPOSIT_PRICE"] ?? 0;
          fiveGallonBottleData["FACILITY_PRICE"] = data["FACILITY_PRICE"] ?? 0;
        }
        serviceAgreementList.add(ServiceAgreementModel(
          floorNumber: data["FLOOR"] as String? ?? "",
          roomNumber: data["ROOM_NUMBER"] as String? ?? "",
          agreementId: data["AGREEMENT_ID"] as String? ?? "",
          agreementType: data["AGREEMENT_TYPE"] as String? ?? "",
          customerId: data["CUSTOMER_ID"] as String? ?? "",
          customerName: data["CUSTOMER_NAME"] as String? ?? "",
          customerPhone: data["CUSTOMER_PHONE"] as String? ?? "",
          customerType: data["CUSTOMER_TYPE"] as String? ?? "",
          route: data["ROUTE_NUMBER"] as String? ?? "",
          region: data["REGION"] as String? ?? "",
          buildingName: data["BUILDING_NAME"] as String? ?? "",
          buildingNumber: data["BUILDING_NUMBER"] as String? ?? "",
          addedById: data["ADDED_BY_ID"] as String? ?? "",
          addedByName: data["ADDED_BY_NAME"] as String? ?? "",
          totalPrice: (data["TOTAL_PRICE"] as num?)?.toDouble() ?? 0.0,
          addedByDateMillis: data["ADDED_BY_DATE_MILLIS"] as int? ?? 0,
          products: (data["PRODUCTS"] as Map<String, dynamic>?) ?? {},
          fiveGallonBottle: fiveGallonBottleData,
          dsrBottle: data["DSR_BOTTLES"] ?? 0,
          requiredBottle: data["REQUIRED_BOTTLES"] ?? 0,
        )
        );

      }catch(e){
        print("Unable to print the total service data $e");
      }
    }
    filterServiceAgreementList=List.from(serviceAgreementList);
    notifyListeners();
  }

  Future<void> fetchServiceAtPage(int pageIndex, String callType) async {
    if (pageIndex < 0 ||
        pageIndex >= (serviceDocCount / servicePageSize).ceil()) {
      return;
    }
    isLoadingService = true;
    notifyListeners();

    if (pageIndex < servicePages.length) {
      serviceCurrentPageIndex = pageIndex;
      processFetchedServices(servicePages[pageIndex]);
      isLoadingService = false;
      notifyListeners();
      return;
    }

    for (int i = servicePages.length; i <= pageIndex; i++) {
      await fetchNextService(callType);
    }

    if (pageIndex < servicePages.length) {
      serviceCurrentPageIndex = pageIndex;
      processFetchedServices(servicePages[pageIndex]);
    }
    isLoadingService = false;
    notifyListeners();
  }
  Future<void> fetchNextService(String callType) async {
    print("Next service fetch started");

    // Check if we've reached the total number of pages
    int totalPages = (serviceDocCount / servicePageSize).ceil();
    if (serviceCurrentPageIndex >= totalPages) {
      print("Reached end of service pages");
      return;
    }

    isLoadingService = true;
    notifyListeners();

    try {
      // Use startAfterDocument to ensure we get the next set of documents
      dynamic query = db
          .collection("SERVICE_AGREEMENTS")
          .where("CALL_TYPE", isEqualTo: callType)
          .orderBy("ADDED_BY_DATE", descending: true)
          .startAfterDocument(serviceLastDocument!)
          .limit(servicePageSize);

      final value1 = await query.get();

      if (value1.docs.isNotEmpty) {
        // Clear the existing activity list instead of appending
        // activityList.clear();
        // filterActivityList.clear();

        // Add the new page of documents to activityPages
        servicePages.add(value1.docs);

        // Update the last document for subsequent pagination
        serviceLastDocument = value1.docs.last;

        // Increment current page index
        serviceCurrentPageIndex++;

        // Process the new documents, replacing the existing data
        processFetchedServices(value1.docs);

        print(
            "Fetched ${value1.docs.length} documents for service page $serviceCurrentPageIndex");
      } else {
        print("No more documents to load service");
      }
    } catch (error) {
      print("Failed to fetch next service: $error");
    } finally {
      isLoadingService = false;
      notifyListeners();
    }
  }

  void fetchPreviousService() {
    print("Previous service");

    // Ensure we don't go below the first page
    if (serviceCurrentPageIndex <= 1) return;

    // Decrement page index
    serviceCurrentPageIndex--;

    // Clear existing list
    serviceAgreementList.clear();
    filterServiceAgreementList.clear();

    // If we have the page in our loaded pages, use it
    if (servicePages.isNotEmpty &&
        serviceCurrentPageIndex - 1 < servicePages.length) {
      // Update last document to the last document of the previous page
      serviceLastDocument = servicePages[serviceCurrentPageIndex - 1].last;

      // Process the documents for this page, replacing existing data
      processFetchedServices(servicePages[serviceCurrentPageIndex - 1]);
    }

    notifyListeners();
  }
  void resetAndFetchService(String callType) {
    resetServiceFilters();
    fetchInitialService(callType);
  }
  void resetServiceFilters() {
    print("======= RESETTING FILTERS =======");

    // Reset date filters
    fromDate = null;
    toDate = null;
    selectedWeek = "Select Week";
    selectedActivityMonth = "Select Month";

    // Reset region and route selections
    selectedActivityRegion.value = null;
    selectedActivityRoute.value = null;
    routeList.clear();

    // Clear search text
    activitySearchController.clear();
    selectedActivityComplaint.value = null;

    // Reset pagination
    serviceLastDocument = null;
    servicePages.clear();
    serviceCurrentPageIndex = -1;

    // Reset counters
    serviceDocCount = 0;

    // Clear lists
    serviceAgreementList.clear();
    filterServiceAgreementList.clear();

    print("All activity service filters have been reset");
    //
    // // Print the state after reset
    // print("Search text: '${activitySearchController.text}'");
    // print("From date: ${fromDate?.toString() ?? 'null'}");
    // print("To date: ${toDate?.toString() ?? 'null'}");
    // print("Selected week: ${selectedWeek ?? 'null'}");
    // print("Selected month: ${selectedActivityMonth ?? 'null'}");
    // print("Selected region: ${selectedActivityRegion.value ?? 'null'}");
    // print("Selected route: ${selectedActivityRoute.value ?? 'null'}");

    // Notify listeners to update UI
    notifyListeners();
    print("======= RESET COMPLETE =======");
  }

  Future<void> applyInitialServiceFilter(String callType) async {
    print("Applying initial pending filter for call type: $callType");
    isLoadingService = true;
    notifyListeners();

    try {
      // Base query for the collection
      var baseQuery;

        baseQuery = db
            .collection("SERVICE_AGREEMENTS")
            .where("AGREEMENT_TYPE", isEqualTo: callType);


      // Apply search filter (NAME, CUSTOMER_ID, PHONE)
      if (activitySearchController.text.isNotEmpty) {
        baseQuery = baseQuery.where("SEARCHABLE_FIELD",
            arrayContainsAny: [activitySearchController.text]);
      }

      // Apply date range filters
      if (fromDate != null) {
        baseQuery =
            baseQuery.where("ADDED_BY_DATE", isGreaterThanOrEqualTo: fromDate);
      }
      if (toDate != null) {
        DateTime endOfDay =
        DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);
        baseQuery =
            baseQuery.where("ADDED_BY_DATE", isLessThanOrEqualTo: endOfDay);
      }

      // Apply region and route filters if selected
      if (selectedActivityRegionn != null &&
          selectedActivityRegionn!.isNotEmpty &&
          selectedActivityRegionn != "Select Region") {
        print("Adding service REGION filter: $selectedActivityRegionn");
        baseQuery =
            baseQuery.where("REGION", isEqualTo: selectedActivityRegionn);
      }

      // Only add route if truly valid
      if (selectedActivityRoute.value != null &&
          selectedActivityRoute.value!.isNotEmpty &&
          selectedActivityRoute.value != "Select Route") {
        print("Adding ROUTE filter with  service value: '$selectedActivityRoute.value'");
        baseQuery =
            baseQuery.where("ROUTE", isEqualTo: selectedActivityRoute.value);
      }


      // Get total document count
      final countQuery = baseQuery.count();
      final snapshot = await countQuery.get();
      serviceDocCount = snapshot.count ?? 0;
      print("Total documents found with service filters: $serviceDocCount");
      notifyListeners();

      // Execute final query with ordering and pagination
      var finalQuery = baseQuery
          .orderBy("ADDED_BY_DATE", descending: true)
          .limit(servicePageSize);

      final querySnapshot = await finalQuery.get();

      // Process results
      if (querySnapshot.docs.isNotEmpty) {
        servicePages.clear();
        serviceAgreementList.clear();
        filterServiceAgreementList.clear();

        List<QueryDocumentSnapshot> results = querySnapshot.docs;

        servicePages = [results];
        serviceCurrentPageIndex = 1;
        serviceLastDocument = results.isNotEmpty ? results.last : null;
        processFetchedServices(results);
      } else {
        serviceAgreementList.clear();
        filterServiceAgreementList.clear();
        print(
            "No documents found with the applied service filters for CALL_TYPE: $callType");
      }
    } catch (e) {
      print("Error fetching service search: $e");
    } finally {
      isLoadingService = false;
      notifyListeners();
    }
    notifyListeners();
  }

  void fetchInitalServiceSearch(String type) {
    print(type + "sadfds");
    // Set some initial filter values

    // Apply the filter and fetch data
    applyInitialServiceFilter(type);
  }


  Future<List<ServiceAgreementModel>> fetchExtraAgreements(
      {String? customerId}) {
    // print("extrafndfnr");
    // return fetchServiceAgreementsByType("CANCEL", customerId: customerId);
    print("Trying without customer filter");
    // Ignore the customerId parameter temporarily
    return fetchServiceAgreementsByType("EXTRA", customerId: customerId);

  }

  Future<List<ServiceAgreementModel>> fetchReturnAgreements(
      {String? customerId}) {
    print("returndfndfnr");
    return fetchServiceAgreementsByType("RETURN", customerId: customerId);
  }

  Future<List<ServiceAgreementModel>> fetchNewAgreements(
      {String? customerId}) {
    print("newfndfnr");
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
      fetchAllAgreementsForCustomer(String customerId) async {
    if (customerId.isEmpty) {
      return {"NEW": [],"EXTRA": [], "RETURN": [], "LOST": [], "CANCEL": []};
    }

    Map<String, List<ServiceAgreementModel>> result = {};

    result["NEW"] = await fetchNewAgreements(customerId: customerId);
    result["EXTRA"] = await fetchExtraAgreements(customerId: customerId);
    result["RETURN"] = await fetchReturnAgreements(customerId: customerId);
    result["LOST"] = await fetchLostAgreements(customerId: customerId);
    result["CANCEL"] = await fetchLostAgreements(customerId: customerId);

    Query query = db
        .collection("SERVICE_AGREEMENTS")
        .where("AGREEMENT_TYPE", isEqualTo: "CANCEL")
        .where("CUSTOMER_ID", isEqualTo: customerId);

    QuerySnapshot querySnapshot = await query.get();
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
        floorNumber: data["FLOOR"] ?? "",
        roomNumber: data["ROOM_NUMBER"] ?? "",
        agreementId: data["AGREEMENT_ID"] ?? "",
        agreementType: data["AGREEMENT_TYPE"] ?? "",
        customerId: data["CUSTOMER_ID"] ?? "",
        customerName: data["CUSTOMER_NAME"] ?? "",
        customerPhone: data["CUSTOMER_PHONE"] ?? "",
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
      ));
    }

    cancelAgreements
        .sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
    result["CANCEL"] = cancelAgreements;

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
  List<ServiceAgreementModel> _extraAgreements = [];
  List<ServiceAgreementModel> _returnAgreements = [];
  List<ServiceAgreementModel> _lostAgreements = [];
  bool _isLoading = true;
  String? _searchQuery;
  String? _selectedRegion = 'Selected Region';
  String? _selectedRoute = 'Selected Rout';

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
    notifyListeners();
  }

  // Set selected route
  void setSelectedRoute(String? route) {
    _selectedRoute = route;
    notifyListeners();
  }

  // Fetch data with optional filters
  Future<void> fetchData1() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Build filter parameters based on search and selections
      String? customerId;
      if (_searchQuery != null && _searchQuery!.isNotEmpty) {
        // You might need additional logic to determine if search is ID or name
        customerId = _searchQuery;
      }

      // Fetch agreements from the database
      final agreements = await fetchExtraAgreements(customerId: customerId);

      // Apply additional filters that couldn't be done at database level
      var filteredAgreements = agreements;

      if (_selectedRegion != null &&
          _selectedRegion != 'All' &&
          _selectedRegion != 'Selected Region') {
        filteredAgreements = filteredAgreements
            .where((agreement) => agreement.region == _selectedRegion)
            .toList();
      }

      if (_selectedRoute != null &&
          _selectedRoute != 'All' &&
          _selectedRoute != 'Selected Rout') {
        filteredAgreements = filteredAgreements
            .where((agreement) => agreement.route == _selectedRoute)
            .toList();
      }

      _extraAgreements = filteredAgreements;
    } catch (e) {
      debugPrint("Error fetching extra agreements: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchData() async {
    _isLoading = true;
    notifyListeners();

    try {
      String? customerId;

      final agreements = await fetchExtraAgreements(customerId: customerId);
      final agreementsReturn = await fetchReturnAgreements(customerId: customerId);
      final agreementsLost = await fetchLostAgreements(customerId: customerId);

      var filteredAgreements = agreements;
      var filteredAgreementsReturn = agreementsReturn;
      var filteredAgreementsLost = agreementsLost;

      _extraAgreements = filteredAgreements;
      _returnAgreements = filteredAgreementsReturn;
      _lostAgreements = filteredAgreementsLost;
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
  TextEditingController activitySearchController=TextEditingController();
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
  String formatDate(DateTime? date) {
    return date != null ? "${date.day}/${date.month}/${date.year}" : "From Date";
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
    db.collection("REGIONS").get().then((snapshot) {
      if (snapshot.docs.isNotEmpty) {
        activityRegionList.clear();
        for (var doc in snapshot.docs) {
          Map<String, dynamic> regionData = doc.data();
          activityRegionList.add(
            RegionModel(
                doc.id, regionData["REGION_NAME"].toString() ?? "", false),
          );
          print("activity region: ${regionData}");
        }
      }
      notifyListeners();
    });
  }

  /// Fetch routes based on the selected region
  Future<void> fetchRoutesByRegion(String regionName) async {
    if (regionName.isEmpty) {
      print("No region selected, no routes to display");
      return;
    }
    try {
      final querySnapshot = await db
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: regionName)
          .get();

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
    }
  }

  // Add pagination properties for each screen
  static const int itemsPerPage = 5;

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
  int get cancelCurrentPage => _newCurrentPage;
  int get cancelTotalPages => (_newTotalItems / itemsPerPage).ceil();
  int get cancelStartIndex => (_newCurrentPage - 1) * itemsPerPage;
  int get cancelEndIndex => newStartIndex + itemsPerPage;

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
    try {
      final QuerySnapshot snapshot = await db
          .collection("CUSTOMERS")
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();

      _activeCustomers = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return CustomerDetails(
          customerId: doc.id,
          addedAdminType: data['ADDED_ADMIN_TYPE'] ?? '',
          customerName: data['NAME'] ?? '',
          region: data['REGION'] ?? '',
          routeNumber: data['ROUTE'] ?? '',
          location: data['LOCATION'] ?? '',
          streetName: data['STREET_NAME'] ?? '',
          mainRoad: data['MAIN_ROAD'] ?? '',
          mobileNumber: data['PHONE'] ?? '',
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
        );
      }).toList();

      // Sort customers by name
      _activeCustomers.sort((a, b) => a.customerName.compareTo(b.customerName));
    } catch (e) {
      debugPrint('Error fetching active customers: $e');
      _activeCustomers = [];
    } finally {
      notifyListeners();
    }
  }

  Future<Map<String, List<ServiceAgreementModel>>> fetchCustomerAgreements(
      String customerId) async {
    Map<String, List<ServiceAgreementModel>> agreements = {
      'NEW': [],
      'EXTRA': [],
      'LOST': [],
      'RETURN': [],
      'CANCEL': []
    };

    try {
      final QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('SERVICE_AGREEMENTS')
          .where('CUSTOMER_ID', isEqualTo: customerId)
          .get();

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final agreement = ServiceAgreementModel(
          agreementId: data['AGREEMENT_ID'] ?? '',
          agreementType: data['AGREEMENT_TYPE'] ?? '',
          customerId: data['CUSTOMER_ID'] ?? '',
          customerName: data['CUSTOMER_NAME'] ?? '',
          customerPhone: data['CUSTOMER_PHONE'] ?? '',
          customerType: data['CUSTOMER_TYPE'] ?? '',
          route: data['ROUTE'] ?? '',
          region: data['REGION'] ?? '',
          buildingName: data['BUILDING_NAME'] ?? '',
          buildingNumber: data['BUILDING_NUMBER'] ?? '',
          addedById: data['ADDED_BY_ID'] ?? '',
          addedByName: data['ADDED_BY_NAME'] ?? '',
          totalPrice: (data['TOTAL_PRICE'] ?? 0.0).toDouble(),
          dsrBottle: data['DSR_BOTTLES'] ?? 0,
          requiredBottle: data['REQUIRED_BOTTLES'] ?? 0,
          addedByDateMillis: data['ADDED_BY_DATE_MILLIS'] ?? 0,
          products: data['PRODUCTS'],
          fiveGallonBottle: data['FIVE_GALLON_BOTTLE'],

        );

        if (agreements.containsKey(agreement.agreementType)) {
          agreements[agreement.agreementType]!.add(agreement);
        }
      }

      // Sort each list by date
      agreements.forEach((key, list) {
        list.sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
      });

      notifyListeners();
      return agreements;
    } catch (e) {
      print('Error fetching agreements: $e');
      return agreements;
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
    _isLoadingAgreements = true;
    _agreementError = null;
    notifyListeners();

    try {
      _customerAgreements = await fetchCustomerAgreements(customerId);
      _agreementError = null;
    } catch (e) {
      _agreementError = e.toString();
      _customerAgreements = {};
    } finally {
      _isLoadingAgreements = false;
      notifyListeners();
    }
  }

  Future<void> exportReportToPDF(ServiceAgreementModel agreement, int index, String type) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text('Service Agreement Report', style: pw.TextStyle(fontSize: 24)),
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
            pw.Text('Date: ${DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis)}'),
          ],
        ),
      ),
    );

    // Check storage permission
    var status = await Permission.storage.request();
    if (status.isGranted) {
      // Get external storage directory
      final directory = await getExternalStorageDirectory();
      final downloadPath = "${directory!.path}/ServiceAgreement_${agreement.customerName}_$index.pdf";

      final file = html.File(downloadPath);
      await file.writeAsBytes(await pdf.save());

      print("PDF saved at: $downloadPath");
    } else {
      print("Storage permission not granted");
    }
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
