import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// import 'package:universal_html/html.dart' as html;
import 'package:algolia_client_search/algolia_client_search.dart';

import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
import 'package:universal_html/html.dart';

import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../Sales Executive/models/EnquiryModel.dart';
import '../models/adminModels.dart';
import '../widgets/filter_buttons_for_admin.dart';
import 'admin_controllers.dart';

class AdminWebProvider with ChangeNotifier {
  String _selectedCategoryyy = "Inventory In";

  String get selectedCategoryy => _selectedCategoryyy;

  void setSelectedCategory(String category) {
    _selectedCategoryyy = category;
    notifyListeners();
  }

  bool isenquiryListLoading = false;
  enquiryListLoaderOn() {
    isenquiryListLoading = true;
    notifyListeners();
  }

  enquiryListLoaderOff() {
    isenquiryListLoading = false;
    notifyListeners();
  }

  ///edit enquiry ///
  TextEditingController enqcustomerNameController = TextEditingController();
  TextEditingController phoneNumber1Controller = TextEditingController();
  TextEditingController phoneNumber2Controller = TextEditingController();
  TextEditingController phoneNumber3Controller = TextEditingController();
  TextEditingController phoneNumber4Controller = TextEditingController();
  TextEditingController whatsappNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController streetNameController = TextEditingController();
  TextEditingController buildingNumbersController = TextEditingController();
  TextEditingController floorController = TextEditingController();
  TextEditingController roomNumberController = TextEditingController();
  TextEditingController requiredBottlesController = TextEditingController();
  TextEditingController focBottlesController = TextEditingController();
  TextEditingController customerPriceController = TextEditingController();
  TextEditingController customerTypeController = TextEditingController();
  TextEditingController regionController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController buildingNamesController = TextEditingController();
  TextEditingController buildingLocationController = TextEditingController();
  TextEditingController landmarkController = TextEditingController();
  TextEditingController mainRoadController = TextEditingController();
  TextEditingController serviceDayController = TextEditingController();
  TextEditingController remarkController = TextEditingController();
  TextEditingController currentSupplierController = TextEditingController();
  TextEditingController currentWeeklyConsumptionController = TextEditingController();
  TextEditingController currentAmountController = TextEditingController();
  TextEditingController followUpController = TextEditingController();

  DateTime? followUpDate;

  final List<String> daysOfWeek = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Saturday',
    'Sunday',
  ];
  setSelectedDeliveryDay() {
    daysOfWeek
        .where((week) => week
            .toLowerCase()
            .contains(serviceDayController.text.toLowerCase()))
        .toList();
    notifyListeners();
  }

  List<DeliveryModel> deliveryDayList = [];

  void pickWeekkk(DeliveryModel selectedDay) {
    serviceDayController.text = selectedDay.day;
    notifyListeners();
  }

  Future<void> fetchDeliveryDays() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection("DEFAULTS")
          .doc("DELIVERY_DAYS")
          .get();

      if (doc.exists) {
        deliveryDayList.clear();
        print("Document found: ${doc.data()}");
        final List<dynamic> fetchedDays = doc.data()?['DELIVERY_DAYS'] ?? [];

        if (fetchedDays.isNotEmpty) {
          deliveryDayList =
              fetchedDays.map((e) => DeliveryModel(day: e.toString())).toList();
          // print("Mapped Days: ${deliveryDayList.map((e) => e.day).toList()}");
        } else {
          // print("No 'DELIVERY_DAYS' array found or it's empty.");
        }
      } else {
        // print("Document 'DELIVERY_DAYS' not found.");
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching DELIVERY_DAYS: $e");
    }
  }

  List<String> customerPhoneList = [];

  bool isLoadingEnquiry = false;
  Future<void> fetchAndAssignEnquiryData(String enquiryId) async {
    final doc = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .doc(enquiryId)
        .get();

    if (!doc.exists) {
      print("No enquiry found for ID: $enquiryId");
      return;
    }

    final map = doc.data()!;
    print(map["EMAIL_ID"] + "enquiry found ");

    // Assign directly to controllers
    enqcustomerNameController.text = map["CUSTOMER_NAME"] ?? "";

    // Handle PHONE NUMBERS

    if (map["CUSTOMER_PHONE"] != null) {
      customerPhoneList = List<String>.from(map["CUSTOMER_PHONE_NUMBERS"]);
    }
    phoneNumber1Controller.text =
        customerPhoneList.isNotEmpty ? customerPhoneList[0] : '';
    phoneNumber2Controller.text =
        customerPhoneList.length > 1 ? customerPhoneList[1] : '';
    phoneNumber3Controller.text =
        customerPhoneList.length > 2 ? customerPhoneList[2] : '';
    phoneNumber4Controller.text =
        customerPhoneList.length > 3 ? customerPhoneList[3] : '';

    if (map["FOLLOW_UP_DATE"] != null) {
      Timestamp ts = map["FOLLOW_UP_DATE"];
      followUpDate = ts.toDate();
      followUpController.text = DateFormat('dd-MM-yyyy').format(followUpDate!);
    } else {
      followUpDate = null;
      followUpController.text = '';
    }
    whatsappNumberController.text = map["WHATSAPP_NUMBER"] ?? "";
    emailController.text = map["EMAIL_ID"] ?? "";
    streetNameController.text = map["STREET_NAME"] ?? "";
    buildingNumbersController.text = map["BUILDING_NUMBER"] ?? "";
    floorController.text = map["FLOOR"] ?? "";
    roomNumberController.text = map["ROOM_NUMBER"] ?? "";
    requiredBottlesController.text = (map["REQUIRED_BOTTLES"] ?? "").toString();
    focBottlesController.text = (map["REQUIRED_BOTTLES"] ?? "").toString();
    customerPriceController.text = (map["CUSTOMER_PRICE"] ?? "").toString();
    customerTypeController.text = map["CUSTOMER_CATEGORY"] ?? "";
    regionController.text = map["REGION"] ?? "";
    locationController.text = map["LOCATION"] ?? "";
    buildingNamesController.text = map["BUILDING_NAME"] ?? "";
    buildingLocationController.text = map["BUILDING_LOCATION"] ?? "";
    landmarkController.text = map["LAND_MARK"] ?? "";
    mainRoadController.text = map["MAIN_ROAD"] ?? "";
    serviceDayController.text = map["DELIVERY_DAY"] ?? "";
    remarkController.text = map["REMARKS"] ?? "";
    // currentSupplierController.text = map["CUSTOMER_STATUS"] ?? "";
    currentSupplierController.text = map["CURRENT_SUPPLIER"] ?? "";
    currentWeeklyConsumptionController.text = (map["CURRENT_WEEKLY_CONSUMPTION"]??"").toString();
    currentAmountController.text = (map["CURRENT_PRICE"]??"").toString();
    String dndStatus = map["DND_STATUS"]??"NO";

    dndStatus == "NO"?isDndStatusActive = false:isDndStatusActive = true;
    print(isDndStatusActive);
    print(dndStatus);
    print("dsvhbjvdjhvdj");
    notifyListeners();
  }

  void setFollowUpDate(DateTime date) {
    followUpDate = date;
    followUpController.text = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  bool isDndStatusActive=false;
  setFollowupNotRequired(bool value){
    isDndStatusActive=value;
    notifyListeners();
  }

  List<EnquiryModel> enquiriesList = [];
  List<EnquiryModel> filterEnquiriesList = [];
  List<EnquiryModel> followedUpEnquiriesList = [];
  String selectedCityRegion = 'All';
  int enquiryStatusCount = 0;
  DateTime? fromEnquiryDate;
  DateTime? toEnquiryDate;
  final FirebaseFirestore db = FirebaseFirestore.instance;

  String get selectedCity => selectedCityRegion;
  List<String> executiveList = [];

  Future<void> fetchExecutivesByRegion(String region,String role) async {
    var query = FirebaseFirestore.instance
        .collection('STAFF_DETAILS')
        .where('STAFF_JOB_ROLE', isEqualTo: role);

    if (region.isNotEmpty && region.toLowerCase() != 'all') {
      query = query.where('STAFF_REGION', isEqualTo: region);
    }

    final snapshot = await query.get();
    executiveList = snapshot.docs.map((doc) => doc['STAFF_NAME'] as String).toList();
    notifyListeners();
  }

  void setSelectedCity(String city) {
    print('Selected city: $city');
    selectedCityRegion = city;
    selectedEnquiryBy = null;
    selectedExecutive = null;
    executiveList.clear();
    notifyListeners();

    fetchInitialEnquiriesAlgolia(
        queryText: searchController.text,
        fromDate: fromEnquiryDate ??
            DateTime.now().subtract(Duration(
                hours: DateTime.now().hour,
                minutes: DateTime.now().minute,
                seconds: DateTime.now().second)),
        toDate: toEnquiryDate ?? DateTime.now(),
        regionQuery: selectedCityRegion,
        addedByType: selectedEnquiryBy,
        salesExecutive: selectedExecutive,
        statusQuery: 'SAVED');
    // fetchExecutivesByRegion(selectedCityRegion);
  }

  String? selectedEnquiryBy;
  String? selectedExecutive;

  void setSelectedEnquiryBy(String? value) {
    selectedEnquiryBy = value;
    notifyListeners();
  }

  void setSelectedExecutive(String? value) {
    selectedExecutive = value;
    notifyListeners();
  }

  String? selectedRoute;

  void setSelectedRoute(String? val) {
    selectedRoute = val;
    notifyListeners();
  }

  // List<AdminEnquiryModel> getFilteredEnquiries() {
  //   print('Selected city: $selectedCityRegion'); // Debug print
  //   if (selectedCityRegion == null || selectedCityRegion == 'All') {
  //     return List<AdminEnquiryModel>.from(adminenquiriesList);
  //   }
  //   print(selectedCityRegion + "testtttdtstdstdtdtdtdt");
  //   return adminenquiriesList
  //       .where((enquiry) =>
  //   enquiry.region?.toLowerCase() == selectedCityRegion.toLowerCase())
  //       .toList();
  //
  // }
  bool isFetching = false; // Declare this at the controller level

  void refresh() async {
    if (isFetching) return; // Prevent re-entry
    isFetching = true;
    selectedEnquiryBy = null;
    selectedExecutive = null;
    selectedRoute = null;
    selectedCityRegion = 'All';
    fromEnquiryDate = null;
    toEnquiryDate = null;
    searchController.clear();
    executiveList.clear();
    notifyListeners();

    await fetchInitialEnquiriesAlgolia(
        fromDate: DateTime.now().subtract(Duration(
            hours: DateTime.now().hour,
            minutes: DateTime.now().minute,
            seconds: DateTime.now().second)),
        toDate: DateTime.now(),
        statusQuery: 'SAVED');

    print('Refreshing with selectedCityRegion: $selectedCityRegion');

    isFetching = false;
  }

  void performSearch({
    required BuildContext context,
    required DateTime fromDate,
    required DateTime toDate,
    String? selectedRoute,
    String? enquiryBy,
    String? executiveName,
  }) {
    // Normalize input parameters
    final normalizedRoute = selectedRoute?.trim();
    final normalizedEnquiryBy = enquiryBy?.toLowerCase().trim();
    final normalizedExecutiveName = executiveName?.trim();

    print('Search Parameters:');
    print('  Selected Route: $normalizedRoute');
    print('  Selected Enquiry By: $normalizedEnquiryBy');
    print('  Selected Executive Name: $normalizedExecutiveName');

    // Step 1: Filter the main list based on selected conditions
    final filteredList = adminenquiriesList.where((enquiry) {
      final matchesRoute = normalizedRoute == null ||
          normalizedRoute.isEmpty ||
          enquiry.route == normalizedRoute;
      final matchesEnquiryBy = normalizedEnquiryBy == null ||
          normalizedEnquiryBy.isEmpty ||
          enquiry.addedType.toLowerCase().trim() == normalizedEnquiryBy;
      final matchesExecutiveName = normalizedExecutiveName == null ||
          normalizedExecutiveName.isEmpty ||
          enquiry.addedBy == normalizedExecutiveName;
      final enquiryDate = enquiry.enquiryDate;
      final matchesDate =
          enquiryDate.isAfter(fromDate.subtract(const Duration(days: 1))) &&
              enquiryDate.isBefore(toDate.add(const Duration(days: 1)));

      // Enhanced debugging output
      print('Checking Enquiry: ${enquiry.toString()}');
      print(
          '  Route Match: ${matchesRoute ? "✔" : "✘"} (Selected: $normalizedRoute, Found: ${enquiry.route})');
      print(
          '  Enquiry By Match: ${matchesEnquiryBy ? "✔" : "✘"} (Selected: $normalizedEnquiryBy, Found: ${enquiry.addedType})');
      print(
          '  Executive Match: ${matchesExecutiveName ? "✔" : "✘"} (Selected: $normalizedExecutiveName, Found: ${enquiry.addedBy})');
      print(
          '  Date Match: ${matchesDate ? "✔" : "✘"} (Enquiry Date: $enquiryDate, From: $fromDate, To: $toDate)');

      return matchesRoute &&
          matchesEnquiryBy &&
          matchesExecutiveName &&
          matchesDate;
    }).toList();

    // Step 2: Print how many matched
    print('Filtered Enquiries Count: ${filteredList.length}');

    // Step 3: Set the filtered list for UI display
    setFilteredEnquiries(filteredList);
  }

  void setFilteredEnquiries(List<AdminEnquiryModel> filteredList) {
    filteradminEnquiriesList = filteredList;
    notifyListeners();
  }

  Future<void> downloadFilteredEnquiriesAsExcel() async {
    final excel = Excel.createExcel(); // Create without default sheet
    final customSheet = excel['Sheet1'];
    print("filterEnquiriesList length: ${filteradminEnquiriesList.length}");

    // Title row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Enquiry Details Report';

    // Date filter row
    customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
            .value =
        'Date Range: ${fromEnquiryDate != null ? '${DateFormat('dd/MM/yyyy').format(fromEnquiryDate!)} - ${DateFormat('dd/MM/yyyy').format(toEnquiryDate!)}' : 'All Dates'}';

    // Header row
    final headers = [
      'Date',
      'Customer Name',
      'Mobile Number',
      'Region',
      'Route',
      'Enquiry Added By',
      'Building Name',
      'Building No',
      'Floor No',
      'Room No'
    ];
    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    // Data rows
    var row = 4;
    // for (var settlement in filterEnquiriesList) {
    for (var settlement in filteradminEnquiriesList) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = DateFormat('dd/MM/yyyy').format(settlement.enquiryDate);
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = settlement.customerName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = settlement.customerPhone;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = settlement.region;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = settlement.route;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = settlement.addedBy;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = settlement.buildingName;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = settlement.buildingNumber;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = settlement.floor;
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = settlement.roomNumber;
      row++;
    }

    try {
      final bytes = excel.save();
      if (kIsWeb && bytes != null) {
        // final blob = html.Blob([bytes], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download", "enquiry_report.xlsx")
        //   ..click();
        // html.Url.revokeObjectUrl(url);
      } else if (bytes != null) {
        // Handle non-web platforms (e.g., save to local storage or share)
        // Example: await File('enquiry_report.xlsx').writeAsBytes(bytes);
      }
    } catch (e) {
      print('Error generating Excel: $e');
      // Optionally notify user of the error (e.g., via a snackbar or dialog)
    }
  }

  TextEditingController searchController = TextEditingController();
  // void searchEnquiries(String query) {
  //   print('Searching for: $query');
  //   if (query.isEmpty) {
  //     // If search query is empty, restore the original list
  //     filteradminEnquiriesList = List<AdminEnquiryModel>.from(adminenquiriesList);
  //     print('Restored original list with ${filteradminEnquiriesList.length} items');
  //   } else {
  //     // Filter the list based on the query
  //     filteradminEnquiriesList = adminenquiriesList.where((enquiry) {
  //       final customerName = enquiry.customerName?.toLowerCase() ?? '';
  //       // Join customerPhone list into a single string for searching
  //       final customerPhone = enquiry.customerPhone?.join(' ')?.toLowerCase() ?? '';
  //       final buildingName = enquiry.buildingName?.toLowerCase() ?? '';
  //       final queryLower = query.toLowerCase();
  //
  //       return customerName.contains(queryLower) ||
  //           customerPhone.contains(queryLower) ||
  //           buildingName.contains(queryLower);
  //     }).toList();
  //     print('Filtered list to ${filteradminEnquiriesList.length} items for query: $query');
  //   }
  //   notifyListeners(); // Update the UI
  // }
  List<AdminEnquiryModel> adminenquiriesList = [];
  List<AdminEnquiryModel> filteradminEnquiriesList = [];
  List<AdminEnquiryModel> followedUpadminEnquiriesList = [];
  static List<String> _parseStringList(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value.map((e) => _parseString(e as String? ?? '')).toList();
    }
    if (value is String) {
      return [value];
    }
    return [_parseString(value)];
  }

  static String _parseString(dynamic value) {
    if (value == null) return '';
    if (value is String) return value;
    if (value is int || value is double) return value.toString();
    return value.toString();
  }

  bool editLoader = false;
  Future<void> saveEditedEnquiry(
      BuildContext context, AdminEnquiryModel enquiry) async {
    print(customerTypeController.text);
    print('customerTypeController');
    editLoader = true;
    notifyListeners();
    final dashBoPro = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    final providerweb = Provider.of<AdminWebProvider>(context, listen: false);
    final docID = enquiry.enquiryId;

    final List<String> customerPhones = [];
    if (phoneNumber1Controller.text.trim().isNotEmpty)
      customerPhones.add(phoneNumber1Controller.text.trim());
    if (phoneNumber2Controller.text.trim().isNotEmpty)
      customerPhones.add(phoneNumber2Controller.text.trim());
    if (phoneNumber3Controller.text.trim().isNotEmpty)
      customerPhones.add(phoneNumber3Controller.text.trim());
    if (phoneNumber4Controller.text.trim().isNotEmpty)
      customerPhones.add(phoneNumber4Controller.text.trim());

    final dataToUpdate = {
      'CUSTOMER_NAME': enqcustomerNameController.text.trim(),
      'CUSTOMER_PHONE_NUMBERS': customerPhones,
      'CUSTOMER_PHONE': customerPhones[0],
      'WHATSAPP_NUMBER': whatsappNumberController.text.trim(),
      'EMAIL_ID': emailController.text.trim(),
      'STREET_NAME': streetNameController.text.trim(),
      'BUILDING_NUMBER': buildingNumbersController.text.trim(),
      'FLOOR': floorController.text.trim(),
      'ROOM_NUMBER': roomNumberController.text.trim(),
      'REQUIRED_BOTTLES':
          int.tryParse(requiredBottlesController.text.trim()) ?? 0,
      'CUSTOMER_PRICE':
          double.tryParse(customerPriceController.text.trim()) ?? 0.0,
      'CUSTOMER_CATEGORY': customerTypeController.text.trim(),
      'REGION': regionController.text.trim(),
      'LOCATION': locationController.text.trim(),
      'BUILDING_NAME': buildingNamesController.text.trim(),
      'BUILDING_LOCATION': buildingLocationController.text.trim(),
      'LAND_MARK': landmarkController.text.trim(),
      'MAIN_ROAD': mainRoadController.text.trim(),
      'DELIVERY_DAY': serviceDayController.text.trim(),
      'REMARKS': remarkController.text.trim(),
      'LAST_EDITED_AT': FieldValue.serverTimestamp(),
      'CURRENT_WEEKLY_CONSUMPTION':int.tryParse(currentWeeklyConsumptionController.text.trim()) ?? 0,
      'CURRENT_PRICE':int.tryParse(currentAmountController.text.trim()) ?? 0,
      'CURRENT_SUPPLIER': currentSupplierController.text.trim(),
      "FOLLOW_UP_DATE": followUpDate != null ? Timestamp.fromDate(followUpDate!) : null,
      'DND_STATUS':isDndStatusActive?"YES":"NO"

    };

    try {
      await FirebaseFirestore.instance
          .collection('ENQUIRIES')
          .doc(docID)
          .update(dataToUpdate);
      debugPrint('Enquiry $docID updated successfully.');
      // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Enquiry updated successfully")));
      final index = filteradminEnquiriesList.indexWhere((e) => e.enquiryId == docID);
      if (index != -1) {
        filteradminEnquiriesList[index] = AdminEnquiryModel(
          filteradminEnquiriesList[index].serialNumber,
          docID,
          customerTypeController.text.trim(),
          buildingNamesController.text.trim(),
          filteradminEnquiriesList[index].buildingId,
          enqcustomerNameController.text.trim(),
          customerPhones,
          filteradminEnquiriesList[index].customerId,
          filteradminEnquiriesList[index].route,
          buildingNumbersController.text.trim(),
          buildingLocationController.text.trim(),
          filteradminEnquiriesList[index].dndStatus,
          filteradminEnquiriesList[index].recentlyAdded,
          filteradminEnquiriesList[index].vacationStatus,
          filteradminEnquiriesList[index].enquiryStatus,
          filteradminEnquiriesList[index].followUpStatus,
          roomNumberController.text.trim(),
          floorController.text.trim(),
          int.tryParse(requiredBottlesController.text.trim()) ?? 0,
          int.tryParse(requiredBottlesController.text.trim()) ?? 0,
          double.tryParse(customerPriceController.text.trim()) ?? 0.0,
          DateTime.now(),
          filteradminEnquiriesList[index].followUpDate,
          whatsappNumberController.text.trim(),
          serviceDayController.text.trim(),
          emailController.text.trim(),
          locationController.text.trim(),
          streetNameController.text.trim(),
          mainRoadController.text.trim(),
          filteradminEnquiriesList[index].addedBy,
          filteradminEnquiriesList[index].addedBy,
          filteradminEnquiriesList[index].customerLat,
          filteradminEnquiriesList[index].customerLong,
          filteradminEnquiriesList[index].addedType,
          regionController.text.trim(),
          landmarkController.text.trim(),
          filteradminEnquiriesList[index].addedBy,
          remarkController.text.trim(),
          filteradminEnquiriesList[index].customerStatus,
          int.tryParse(currentWeeklyConsumptionController.text.trim()) ?? 0,
          currentSupplierController.text.trim(),
          int.tryParse(currentAmountController.text.trim()) ?? 0,
        );
        notifyListeners();
      }
      dashBoPro.backToPreviousScreen();
      editLoader = false;
      notifyListeners();
      finish(context);
    } catch (e) {
      print('Error updating enquiry: $e');
      // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to update enquiry")));
    }
  }

  Future<void> fetchSavedEnquiriesForRegionAndRoute(
    String regionId,
    String routeNo,
    DateTime startDate,
    DateTime endDate,
  ) async {
    print('fetchSavedEnquiriesForRegionAndRoute called '
        'regionId: $regionId, routeNo: $routeNo, ');

    enquiryListLoaderOn();
    filteradminEnquiriesList.clear();
    adminenquiriesList.clear();
    enquiryStatusCount = 0;

    try {
      Query query = db
          .collection('ENQUIRIES')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNo)
          .where('ENQUIRY_STATUS', isEqualTo: 'SAVED');
      if (startDate != null && endDate != null) {
        query = query
            .where('ENQUIRY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ENQUIRY_DATE', isLessThanOrEqualTo: endDate);
      }
      final snap = await query.orderBy('ENQUIRY_DATE', descending: true).get();
      print('Fetched ${snap.docs.length} docs');
      for (final doc in snap.docs) {
        final map = doc.data() as Map<String, dynamic>;
        DateTime enquiryDate = DateTime.now();
        if (map['ENQUIRY_DATE'] != null) {
          enquiryDate = (map['ENQUIRY_DATE'] as Timestamp).toDate();
        }
        DateTime followUpDate = DateTime.now();
        if (map['FOLLOW_UP_DATE'] != null) {
          followUpDate = (map['FOLLOW_UP_DATE'] as Timestamp).toDate();
        }

        // Bottles
        final int bottleCount = map['REQUIRED_BOTTLES'] ?? 0;

        // Phones
        final dynamic phoneData = map['CUSTOMER_PHONE'];
        final List<String> customerPhone = _parseStringList(phoneData) ?? [];

        adminenquiriesList.add(AdminEnquiryModel(
          1,
          doc.id,
          map["CUSTOMER_CATEGORY"] ?? "",
          map["BUILDING_NAME"] ?? "",
          map["BUILDING_ID"] ?? "",
          map["CUSTOMER_NAME"] ?? "",
          customerPhone,
          map["CUSTOMER_ID"] ?? "",
          map["ROUTE_NUMBER"] ?? "",
          map["BUILDING_NUMBER"] ?? "",
          map["BUILDING_LOCATION"] ?? "",
          map["DND_STATUS"] ?? "",
          map["RECENTLY_ADDED"] ?? "",
          map["VACATION_STATUS"] ?? "",
          map["ENQUIRY_STATUS"] ?? '',
          map["FOLLOWUP_STATUS"] ?? '',
          map["ROOM_NUMBER"] ?? '',
          map["FLOOR"] ?? '',
          bottleCount,
          map["REQUIRED_BOTTLES"] ?? 0,
          map["CUSTOMER_PRICE"] ?? 0,
          enquiryDate,
          followUpDate,
          map["WHATSAPP_NUMBER"] ?? "",
          map["DELIVERY_DAY"] ?? "",
          map["EMAIL_ID"] ?? "",
          map["LOCATION"] ?? "",
          map["STREET_NAME"] ?? "",
          map["MAIN_ROAD"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["LATITUDE"] ?? "",
          map["LONGITUDE"] ?? "",
          map["ADDED_ADMIN_TYPE"] ?? "",
          map["REGION"] ?? "",
          map["LAND_MARK"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["REMARKS"] ?? "",
          map['CUSTOMER_STATUS'] ?? "",
          _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]),
          map['CURRENT_SUPPLIER']??"",
          _parseInt(map["CURRENT_PRICE"]),
        ));
      }

      filteradminEnquiriesList = adminenquiriesList;
      print(filteradminEnquiriesList.length.toString() +
          "fetchSavedEnquiriesForRegionAndRoute");
      enquiryListLoaderOff();
      notifyListeners();
    } catch (e, st) {
      print('Error fetchSavedEnquiriesForRegionAndRoute: $e\n$st');
      filteradminEnquiriesList.clear();
      adminenquiriesList.clear();
      enquiryListLoaderOff();
      notifyListeners();
    }
  }

  // Future<void> fetchEnquiries(String enquiryStatus, DateTime startDate, DateTime endDate) async {
  //   print('fetchEnquiries called with status: $enquiryStatus, startDate: $startDate, endDate: $endDate, selectedCityRegion: $selectedCityRegion');
  //
  //   enquiryListLoaderOn();
  //   print('Loader turned ON');
  //
  //   filteradminEnquiriesList.clear();
  //   adminenquiriesList.clear();
  //   enquiryStatusCount = 0;
  //   print('Cleared enquiriesList, filterEnquiriesList, and reset enquiryStatusCount');
  //
  //   Query query; // Declare query outside the switch statement
  //   print('Building Firestore query for status: $enquiryStatus');
  //   switch (enquiryStatus) {
  //     case "FOLLOW_UP":
  //       query = db
  //           .collection("ENQUIRIES")
  //           .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
  //           .where("FOLLOW_UP_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("FOLLOW_UP_DATE", isLessThanOrEqualTo: endDate);
  //       break;
  //     case "SAVED":
  //       query = db
  //           .collection("ENQUIRIES")
  //           .where("ENQUIRY_STATUS", whereIn: ['SAVED', 'FOLLOW_UP'])
  //           .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate);
  //       break;
  //     case "CUSTOMERS":
  //       query = db
  //           .collection("CUSTOMERS")
  //           .where("ENQUIRY_STATUS", isEqualTo: 'SALE')
  //           .where("ENQUIRY_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("ENQUIRY_DATE", isLessThanOrEqualTo: endDate);
  //       break;
  //     default:
  //       query = db
  //           .collection("ENQUIRIES")
  //           .where("ENQUIRY_STATUS", isEqualTo: "SALE")
  //           .where("SALE_DATE", isGreaterThanOrEqualTo: startDate)
  //           .where("SALE_DATE", isLessThanOrEqualTo: endDate);
  //       break;
  //   }
  //
  //   // Apply region filter if not 'All'
  //   if (selectedCityRegion != 'All') {
  //     query = query.where("REGION", isEqualTo: selectedCityRegion);
  //   }
  //
  //   try {
  //     QuerySnapshot querySnapshot = await query.orderBy("FOLLOW_UP_DATE", descending: true).get();
  //     print('Fetched enquiries: ${querySnapshot.docs.length} documents');
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       print('Processing ${querySnapshot.docs.length} documents');
  //       for (var element in querySnapshot.docs) {
  //         Map<String, dynamic> map = element.data() as Map<String, dynamic>;
  //         DateTime enquiryDate = DateTime.now();
  //         DateTime followUpDate = DateTime.now();
  //         if (map['ENQUIRY_DATE'] != null) {
  //           Timestamp timestamp = map['ENQUIRY_DATE'];
  //           enquiryDate = timestamp.toDate();
  //           print('Parsed ENQUIRY_DATE for doc ${element.id}: $enquiryDate');
  //         }
  //         if (map['FOLLOW_UP_DATE'] != null) {
  //           Timestamp timestamp = map['FOLLOW_UP_DATE'];
  //           followUpDate = timestamp.toDate();
  //           print('Parsed FOLLOW_UP_DATE for doc ${element.id}: $followUpDate');
  //         }
  //         int bottleCount = 0;
  //         if (enquiryStatus == "CUSTOMERS" || enquiryStatus == "SALE") {
  //           bottleCount = map["DSR_BOTTLES"] ?? 0;
  //           print('Set bottleCount for ${element.id} (CUSTOMERS/SALE): $bottleCount');
  //         } else {
  //           bottleCount = map["REQUIRED_BOTTLES"] ?? 0;
  //           print('Set bottleCount for ${element.id} (non-CUSTOMERS/SALE): $bottleCount');
  //         }
  //         // Debug customerPhone
  //         dynamic phoneData = map["CUSTOMER_PHONE"];
  //         print('Raw customerPhone data for doc ${element.id}: $phoneData, Type: ${phoneData.runtimeType}');
  //         List<String> customerPhone = _parseStringList(phoneData) ?? [];
  //         print('Parsed customerPhone for doc ${element.id}: $customerPhone');
  //
  //         adminenquiriesList.add(AdminEnquiryModel(
  //           element.id,
  //           map["CUSTOMER_CATEGORY"] ?? "",
  //           map["BUILDING_NAME"] ?? "",
  //           map["BUILDING_ID"] ?? "",
  //           map["CUSTOMER_NAME"] ?? "",
  //           customerPhone, // Use the parsed list
  //           map["CUSTOMER_ID"] ?? "",
  //           map["ROUTE_NUMBER"] ?? "",
  //           map["BUILDING_NUMBER"] ?? "",
  //           map["BUILDING_LOCATION"] ?? "",
  //           map["DND_STATUS"] ?? "",
  //           map["RECENTLY_ADDED"] ?? "",
  //           map["VACATION_STATUS"] ?? "",
  //           map["ENQUIRY_STATUS"] ?? '',
  //           map["FOLLOWUP_STATUS"] ?? '',
  //           map["ROOM_NUMBER"] ?? '',
  //           map["FLOOR"] ?? '',
  //           bottleCount,
  //           map["REQUIRED_BOTTLES"] ?? 0,
  //           map["CUSTOMER_PRICE"] ?? 0,
  //           enquiryDate,
  //           followUpDate,
  //           map["WHATSAPP_NUMBER"] ?? "",
  //           map["DELIVERY_DAY"] ?? "",
  //           map["EMAIL_ID"] ?? "",
  //           map["LOCATION"] ?? "",
  //           map["STREET_NAME"] ?? "",
  //           map["MAIN_ROAD"] ?? "",
  //           map["ADDED_BY_NAME"] ?? "",
  //           "",
  //           map["LATITUDE"] ?? "",
  //           map["LONGITUDE"] ?? "",
  //           map["ADDED_ADMIN_TYPE"] ?? "",
  //           map["REGION"] ?? "",
  //           map["LAND_MARK"] ?? "",
  //           map["ADDED_BY_NAME"] ?? "",
  //           map["REMARKS"] ?? "",map['CUSTOMER_STATUS']??""
  //         ));
  //         print('Added EnquiryModel for doc ${element.id} to enquiriesList');
  //         print('REGION for doc ${element.id}: ${map["REGION"]}');
  //       }
  //
  //       if (enquiryStatus == "FOLLOW_UP") {
  //         filteradminEnquiriesList = adminenquiriesList.where((element) => element.followUpStatus == "NOT_VIEWED").toSet().toList();
  //         followedUpadminEnquiriesList = adminenquiriesList.where((element) => element.followUpStatus == "VIEWED").toSet().toList();
  //         print('Filtered FOLLOW_UP: ${filteradminEnquiriesList.length} NOT_VIEWED, ${followedUpadminEnquiriesList.length} VIEWED');
  //       } else {
  //         filteradminEnquiriesList = List<AdminEnquiryModel>.from(adminenquiriesList);
  //         print('Copied ${filteradminEnquiriesList.length} items to filterEnquiriesList');
  //       }
  //       enquiryListLoaderOff();
  //       print('Loader turned OFF');
  //       notifyListeners();
  //     } else {
  //       print('No documents found for query');
  //       filteradminEnquiriesList.clear();
  //       adminenquiriesList.clear();
  //       enquiryListLoaderOff();
  //       print('Cleared lists and turned loader OFF');
  //       notifyListeners();
  //     }
  //   } catch (e) {
  //     print('Error fetching enquiries: $e');
  //     filteradminEnquiriesList.clear();
  //     adminenquiriesList.clear();
  //     enquiryListLoaderOff();
  //     notifyListeners();
  //   }
  // }

  int enquiryPageSize = 10;
  int enquiryCurrentPageIndex = 0;
  int enquiryTotalPages = 0;
  int enquiryDocCount = 0;

  bool isLoadingEnquiries = false;
  bool isUsingAlgoliaForEnquiries = false;

  void _processFetchedDataForEnquiries(List<AdminEnquiryModel> results) {
    adminenquiriesList = results;
    filteradminEnquiriesList = List<AdminEnquiryModel>.from(results);
    notifyListeners();
  }

  void assignSerialNumbersToEnquiries(List<AdminEnquiryModel> list,
      {int start = 1}) {
    for (int i = 0; i < list.length; i++) {
      list[i].serialNumber = start + i;
    }
  }

  bool hasActiveEnquiryFilters({
    String? queryText,
    String? routeQuery,
    String? regionQuery,
    String? addedByType,
    String? statusQuery,
    String? salesExecutive,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    return [
      queryText,
      routeQuery,
      regionQuery,
      addedByType,
      statusQuery,
      salesExecutive,
      fromDate,
      toDate,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  Future<void> fetchInitialEnquiriesAlgolia({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? addedByType,
    String? statusQuery,
    String? salesExecutive,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    isLoadingEnquiries = true;
    notifyListeners();

    try {
      final hasFilters = hasActiveEnquiryFilters(
        queryText: queryText,
        routeQuery: routeQuery,
        regionQuery: regionQuery,
        addedByType: addedByType,
        statusQuery: statusQuery,
        salesExecutive: salesExecutive,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (!hasFilters) {
        isUsingAlgoliaForEnquiries = false;
        adminenquiriesList.clear();
        filteradminEnquiriesList.clear();
        enquiryCurrentPageIndex = 0;
        enquiryTotalPages = 0;
        enquiryDocCount = 0;
        notifyListeners();
        return;
      }

      isUsingAlgoliaForEnquiries = true;
      enquiryCurrentPageIndex = 0;

      final results = await searchAllEnquiriesAlgolia(
        page: 0,
        queryText: queryText,
        routeQuery: routeQuery,
        regionQuery: regionQuery,
        addedByType: addedByType,
        statusQuery: statusQuery,
        salesExecutive: salesExecutive,
        fromDate: fromDate,
        toDate: toDate,
      );

      assignSerialNumbersToEnquiries(results, start: 1);
      _processFetchedDataForEnquiries(results);
    } catch (e, st) {
      print("Error in fetchInitialEnquiriesAlgolia: $e\n$st");
    } finally {
      isLoadingEnquiries = false;
      notifyListeners();
    }
  }

  Future<void> fetchEnquiriesAtPageAlgolia(
    int pageIndex, {
    String? queryText,
    String? routeQuery,
    String? regionQuery,
    String? addedByType,
    String? statusQuery,
    String? salesExecutive,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    if (!isUsingAlgoliaForEnquiries) return;
    if (pageIndex < 0 || pageIndex >= enquiryTotalPages) return;

    isLoadingEnquiries = true;
    notifyListeners();

    try {
      final results = await searchAllEnquiriesAlgolia(
        page: pageIndex,
        queryText: queryText,
        routeQuery: routeQuery,
        regionQuery: regionQuery,
        addedByType: addedByType,
        salesExecutive: salesExecutive,
        statusQuery: statusQuery,
        fromDate: fromDate,
        toDate: toDate,
      );

      assignSerialNumbersToEnquiries(
        results,
        start: pageIndex * enquiryPageSize + 1,
      );

      enquiryCurrentPageIndex = pageIndex;
      _processFetchedDataForEnquiries(results);
    } catch (e) {
      print("Error fetching enquiries page $pageIndex: $e");
    } finally {
      isLoadingEnquiries = false;
      notifyListeners();
    }
  }

  Future<List<AdminEnquiryModel>> searchAllEnquiriesAlgolia({
    String? queryText,
    String? routeQuery,
    String? regionQuery,
    String? addedByType,
    String? salesExecutive,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
    int page = 0,
  }) async {
    try {
      final filterableFields = {
        'ENQUIRY_STATUS':
            (statusQuery == null || statusQuery == "All") ? null : statusQuery,
        'REGION':
            (regionQuery == null || regionQuery == "All") ? null : regionQuery,
        'ROUTE_NUMBER':
            (routeQuery == null || routeQuery.isEmpty) ? null : routeQuery,
        'ADDED_ADMIN_TYPE':
            (addedByType == null || addedByType.isEmpty) ? null : addedByType,
        'ADDED_BY_NAME': (salesExecutive == null || salesExecutive.isEmpty)
            ? null
            : salesExecutive,
      };
      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
        }
      });

      if (fromDate != null && toDate != null) {
        filtersList.add(
          'ENQUIRY_DATE >= ${fromDate.millisecondsSinceEpoch} AND ENQUIRY_DATE <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print(" No filters or queryText — skipping Algolia request.");
        return [];
      }

      final searchParams = SearchForHits(
        indexName: 'enquiry filters',
        query: queryText?.trim() ?? "",
        hitsPerPage: enquiryPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _service.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;

      enquiryDocCount = result['nbHits'] ?? hits.length;
      enquiryTotalPages = result['nbPages'] ?? 1;
      enquiryCurrentPageIndex = result['page'] ?? 0;

      // map hits to your existing AdminEnquiryModel constructor
      List<AdminEnquiryModel> tempList = [];

      for (final element in hits) {
        final map = Map<String, dynamic>.from(element as Map);
        DateTime enquiryDate =
            (map['ENQUIRY_DATE'] != null && map['ENQUIRY_DATE'] is int)
                ? DateTime.fromMillisecondsSinceEpoch(map['ENQUIRY_DATE'])
                : DateTime.now();

        DateTime followUpDate =
            (map['FOLLOW_UP_DATE'] != null && map['FOLLOW_UP_DATE'] is int)
                ? DateTime.fromMillisecondsSinceEpoch(map['FOLLOW_UP_DATE'])
                : DateTime.now();

        final int bottleCount = map["REQUIRED_BOTTLES"] ?? 0;
        final dynamic phoneData = map["CUSTOMER_PHONE"];
        final List<String> customerPhone = _parseStringList(phoneData) ?? [];

        tempList.add(AdminEnquiryModel(
          1,
          map["ENQUIRY_ID"] ?? "",
          map["CUSTOMER_CATEGORY"] ?? "",
          map["BUILDING_NAME"] ?? "",
          map["BUILDING_ID"] ?? "",
          map["CUSTOMER_NAME"] ?? "",
          customerPhone,
          map["CUSTOMER_ID"] ?? "",
          map["ROUTE_NUMBER"] ?? "",
          map["BUILDING_NUMBER"] ?? "",
          map["BUILDING_LOCATION"] ?? "",
          map["DND_STATUS"] ?? "",
          map["RECENTLY_ADDED"] ?? "",
          map["VACATION_STATUS"] ?? "",
          map["ENQUIRY_STATUS"] ?? '',
          map["FOLLOWUP_STATUS"] ?? '',
          map["ROOM_NUMBER"] ?? '',
          map["FLOOR"] ?? '',
          bottleCount,
          map["REQUIRED_BOTTLES"] ?? 0,
          map["CUSTOMER_PRICE"] ?? 0,
          enquiryDate,
          followUpDate,
          map["WHATSAPP_NUMBER"] ?? "",
          map["DELIVERY_DAY"] ?? "",
          map["EMAIL_ID"] ?? "",
          map["LOCATION"] ?? "",
          map["STREET_NAME"] ?? "",
          map["MAIN_ROAD"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          _parseDouble(map["LATITUDE"]),
          _parseDouble(map["LONGITUDE"]),
          map["ADDED_ADMIN_TYPE"] ?? "",
          map["REGION"] ?? "",
          map["LAND_MARK"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["REMARKS"] ?? "",
          map["CUSTOMER_STATUS"] ?? "",
          _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]),
          map['CURRENT_SUPPLIER']??"",
          _parseInt(map["CURRENT_PRICE"]),
        ));
      }

      return tempList;
    } catch (e, st) {
      print("Algolia search error in enquiries: $e\n$st");
      return [];
    }
  }
  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
  // Add methods to manage fromDate and toDate
  void selectFromDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: fromEnquiryDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      // Normalize picked date to start of day
      picked = DateTime(picked.year, picked.month, picked.day);

      // Validate if picked is after toEnquiryDate
      if (toEnquiryDate != null && picked.isAfter(toEnquiryDate!)) {
        return;
      }

      fromEnquiryDate = picked;

      // If no toEnquiryDate is set, set it to same date (end of that day)
      if (toEnquiryDate == null) {
        toEnquiryDate =
            DateTime(picked.year, picked.month, picked.day, 23, 59, 59);
      }

      notifyListeners();

      fetchInitialEnquiriesAlgolia(
          queryText: searchController.text,
          fromDate: fromEnquiryDate ??
              DateTime.now().subtract(Duration(
                  hours: DateTime.now().hour,
                  minutes: DateTime.now().minute,
                  seconds: DateTime.now().second)),
          toDate: toEnquiryDate ?? DateTime.now(),
          regionQuery: selectedCityRegion,
          addedByType: selectedEnquiryBy,
          salesExecutive: selectedExecutive,
          statusQuery: 'SAVED');
    }
  }

  static final SearchClient _service = SearchClient(
    appId: 'Z1LKBOALVV',
    apiKey: '3ca200ef387f4e30b765b2a82093ca4e',
  );

  void selectToDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: toEnquiryDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      // Normalize picked date to end of day
      picked = DateTime(picked.year, picked.month, picked.day, 23, 59, 59);
      if (fromEnquiryDate != null && picked.isBefore(fromEnquiryDate!)) {
        // ScaffoldMessenger.of(context).showSnackBar(
        //    SnackBar(content: Text('To date cannot be before From date')),
        // );
        return;
      }
      toEnquiryDate = picked;
      notifyListeners();
      fetchInitialEnquiriesAlgolia(
          queryText: searchController.text,
          fromDate: fromEnquiryDate ??
              DateTime.now().subtract(Duration(
                  hours: DateTime.now().hour,
                  minutes: DateTime.now().minute,
                  seconds: DateTime.now().second)),
          toDate: toEnquiryDate ?? DateTime.now(),
          regionQuery: selectedCityRegion,
          addedByType: selectedEnquiryBy,
          salesExecutive: selectedExecutive,
          statusQuery: 'SAVED');
    }
  }

  ///tabbar
  String _selectedCategory = "Inventory In";
  String get selectedCategory => _selectedCategory;

  int _selectedPageIndex = 0;
  int get selectedPageIndex => _selectedPageIndex;

  // Update the selected category
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setPageIndex(int index) {
    _selectedPageIndex = index;
    notifyListeners();
  }

  ///store manager web

  String _selectedtab = "Pending";
  String get selectedTab => _selectedtab;

  int _selectedtabIndex = 0;
  int get selectedTabIndex => _selectedtabIndex;

  void setTab(String category) {
    _selectedtab = category;
    notifyListeners();
  }

  void setTabIndex(int index) {
    _selectedtabIndex = index;
    notifyListeners();
  }

  /// Inventory Management
  String? _selectedUnit;
  final Map<String, TextEditingController> _controllers = {};

  String? get selectedUnit => _selectedUnit;

  final List<String> productionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Purchase",
  ];

  final Map<String, List<Map<String, dynamic>>> inventoryItems = {
    'Production Unit DXB': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleFilled_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon',
      },
    ],
    'Production Unit AUH': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleFilled_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Bottle Manufacturing Unit': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Purchase': [],
  };

  /// Inventory Out Management
  String? _selectedOutUnit;
  final Map<String, TextEditingController> _outControllers = {};

  String? get selectedOutUnit => _selectedOutUnit;

  final List<String> outProductionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Scrap",
  ];

  final Map<String, List<Map<String, dynamic>>> outInventoryItems = {
    'Production Unit DXB': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_five_gallon_out',
      },
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon_out',
      },
    ],
    'Production Unit AUH': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_five_gallon_out',
      },
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon_out',
      },
    ],
    'Bottle Manufacturing Unit': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon_out',
      },
    ],
    'Scrap': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon_out',
      },
    ],
  };

  StoreManagerWebController() {
    _initControllers();
  }

  void _initControllers() {
    inventoryItems.forEach((unit, items) {
      for (var item in items) {
        if (item['controllerId'] != null) {
          _controllers[item['controllerId']] = TextEditingController();
        }
      }
    });

    outInventoryItems.forEach((unit, items) {
      for (var item in items) {
        if (item['controllerId'] != null) {
          _outControllers[item['controllerId']] = TextEditingController();
        }
      }
    });
  }

  TextEditingController? getController(String controllerId) {
    return _controllers[controllerId];
  }

  TextEditingController? getOutController(String controllerId) {
    return _outControllers[controllerId];
  }

  void setSelectedUnit(String? unit) {
    _selectedUnit = unit;
    _controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  void setSelectedOutUnit(String? unit) {
    _selectedOutUnit = unit;
    _outControllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  @override
  void dispose() {
    _controllers.forEach((_, controller) => controller.dispose());
    _outControllers.forEach((_, controller) => controller.dispose());
    super.dispose();
  }

  /// filter chip for store manager
  String _selectedFilter = 'All';

  String get selectedFilter => _selectedFilter;

  void setSelectedFilter(String region) {
    print(
        "DEBUG: Setting selected filter to: $region, previous: $_selectedFilter");
    _selectedFilter = region;
    notifyListeners();
    print("DEBUG: notifyListeners called for filter: $_selectedFilter");
  }

  String _selectedAccessoriesFilter = 'Hot & Cool Dispenser';

  String get selectedAccessoriesFilter => _selectedAccessoriesFilter;

  void setSelectedAccessoriesFilter(String filter) {
    _selectedAccessoriesFilter = filter;
    notifyListeners();
  }

  String _selectedServiceAgreementFilter = 'New';

  String get selectedServiceAgreementFilter => _selectedServiceAgreementFilter;

  void setSelectedServiceAgreementFilter(String filter) {
    _selectedServiceAgreementFilter = filter;
    notifyListeners();
  }

  String _selectedCompanyAdjustmentFilter = 'Missing Adjustment';

  String get selectedCompanyAdjustmentFilter =>
      _selectedCompanyAdjustmentFilter;

  void setSelectedCompanyAdjustmentFilter(String filter) {
    _selectedCompanyAdjustmentFilter = filter;
    notifyListeners();
  }

  ///from date to date inventory report

  DateTime? _fromDate;
  DateTime? _toDate;

  DateTime? get fromDate => _fromDate;
  DateTime? get toDate => _toDate;

  void setFromDate(DateTime date) {
    _fromDate = date;
    notifyListeners();
  }

  void setToDate(DateTime date) {
    _toDate = date;
    notifyListeners();
  }

  ///toggle on
  bool _isDropdownVisible = false;
  bool _isDropdownVisible2 = false;
  bool get isDropdownVisible => _isDropdownVisible;
  bool get isDropdownVisible2 => _isDropdownVisible2;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners();
  }

  void toggleDropdown2() {
    _isDropdownVisible2 = !_isDropdownVisible2;
    notifyListeners();
  }

  final Map<String, TextEditingController> controllers = {};
  // String? _selectedUnit;
  //
  // String? get selectedUnit => _selectedUnit;

  void selectUnit(String? unit) {
    _selectedUnit = unit;
    notifyListeners();
  }

  void clearControllers() {
    controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  int depositQuantity = 0;
  int facilityQuantity = 0;
  int saleCount = 0;
  int paidBottlesFOC = 0;
  bool isclicked = false;
  int visibleContainerCount = 0;

  void incrementPaidBottlesFOC() {
    paidBottlesFOC++;
    notifyListeners();
  }

  void decrementPaidBottlesFOC() {
    if (paidBottlesFOC > 0) {
      paidBottlesFOC--;
      notifyListeners();
    }
  }

  bool showConsumption = false;
  void setLowConsumptionButtonClicked() {
    showConsumption = !showConsumption;
    notifyListeners();
  }
}

class AdminProviderTwo with ChangeNotifier {
  String selectedStatus = 'Active'; // Initial selected value

  List<String> statusItems = ['Active', 'Inactive', 'Pending'];

  void updateSelectedStatus(String newStatus) {
    selectedStatus = newStatus;
    notifyListeners();
  }

  List<String> options; // List of options for the dropdown
  String selectedValue;

  AdminProviderTwo({
    List<String>? options,
    String? initialValue,
  })  : options =
            options ?? ['Option 1', 'Option 2', 'Option 3'], // Default options
        selectedValue = initialValue ?? 'Option 1'; // Default initia

  // Method to update the selected value
  void updateSelectedValue(String value) {
    selectedValue = value;
    notifyListeners(); // Notify listeners about the change
  }

  DateTime? _followUpDate;
  DateTime? _selectedMonth;
  DateTime? _selectedWeek;
  DateTime? _selectedDay;

  // Getters for formatted dates
  String get formattedFollowUpDate => _followUpDate != null
      ? "${_followUpDate!.day}/${_followUpDate!.month}/${_followUpDate!.year}"
      : "Select Follow Up Date";

  String get formattedSelectedMonth => _selectedMonth != null
      ? "${_selectedMonth!.month}/${_selectedMonth!.year}"
      : "Select Month";

  String get formattedSelectedWeek => _selectedWeek != null
      ? "Week ${(_selectedWeek!.day / 7).ceil()} of ${_selectedWeek!.year}"
      : "Select Week";

  String get formattedSelectedDay => _selectedDay != null
      ? "${_selectedDay!.day}/${_selectedDay!.month}/${_selectedDay!.year}"
      : "Select Day";

  // Method to select follow-up date
  Future<void> selectFollowUpDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _followUpDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _followUpDate = pickedDate;
      notifyListeners();
    }
  }

  // Method to select month
  Future<void> selectMonth(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: _selectedMonth ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedMonth = pickedDate;
      notifyListeners();
    }
  }

  // Method to select week (you can customize this as needed)
  Future<void> selectWeek(BuildContext context) async {
    // For simplicity, we'll just use a date picker to select a day
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedWeek ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedWeek = pickedDate; // This could be the start of the week
      notifyListeners();
    }
  }

  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;

  DateTime? get selectedFromDate => _selectedFromDate;
  DateTime? get selectedToDate => _selectedToDate;

  String get formattedSelectedFromDate => _selectedFromDate != null
      ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
      : "From Date";

  String get formattedSelectedToDate => _selectedToDate != null
      ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
      : "To Date";

  Future<void> selectFromDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedFromDate = pickedDate;
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedToDate = pickedDate;
      notifyListeners();
    }
  }

  // Method to select day
  Future<void> selectDay(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDay ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedDay = pickedDate;
      notifyListeners();
    }
  }

  String _selectedRole = "Both";

  String get selectedRole => _selectedRole;

  void selectRole(String role) {
    _selectedRole = role;
    notifyListeners();
  }

  String _selectedCategory = "New";

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  String _selectedCallLoggTabCategory = "Incoming";

  String get selectedCallLoggTabCategory => _selectedCallLoggTabCategory;

  void selectCallLoggTabCategory(String category) {
    _selectedCallLoggTabCategory = category;
    notifyListeners();
  }

  bool isSaving = false;

  void setSaving(bool value) {
    isSaving = value;
    notifyListeners();
  }
}
