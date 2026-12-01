import 'package:riviere/Services/firestore_logger.dart';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:async';

import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:universal_html/html.dart' as html;
import 'package:algolia_client_search/algolia_client_search.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
// import 'package:universal_html/html.dart';

import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Models/allStoreDetailsModel.dart';
import '../../../utils/api_urls.dart';
import '../../Sales Executive/models/EnquiryModel.dart';
import '../../Store Operator/modals/staffDetails.dart';
import '../../store manager (Web)/modal/modalClass.dart';
import '../models/adminModels.dart';
import '../../Sales Executive/models/buildingModel.dart' hide ProductClass;
import '../widgets/filter_buttons_for_admin.dart';
import 'admin_controllers.dart';

class AdminWebProvider with ChangeNotifier {
  bool _isLoggedOut = false;
  bool get isLoggedOut => _isLoggedOut;

  String _selectedCategoryyy = "Inventory In";

  String get selectedCategoryy => _selectedCategoryyy;

  void setSelectedCategory(String category) {
    _selectedCategoryyy = category;
    notifyListeners();
  }

  /// Call this method before any fetch operation to check if user is logged out
  bool shouldAbortFetch() {
    return _isLoggedOut;
  }

  /// Call this method when logging out to stop all fetch operations
  void markAsLoggedOut() {
    _isLoggedOut = true;
    debugPrint(
        "AdminWebProvider marked as logged out - all fetch operations will be aborted");
    notifyListeners();
  }

  /// Reset the logout flag when logging in
  void markAsLoggedIn() {
    _isLoggedOut = false;
    debugPrint("AdminWebProvider marked as logged in");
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
  TextEditingController currentWeeklyConsumptionController =
      TextEditingController();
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
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchDeliveryDays',
    );
    try {
      final doc = await FirebaseFirestore.instance
          .collection("DEFAULTS")
          .doc("DELIVERY_DAYS")
          .get();
          session.trackRead('DEFAULTS', 'query', 1);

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
    } finally {
      session.end();
    }
  }

  List<String> customerPhoneList = [];

  bool isLoadingEnquiry = false;
  Future<void> fetchAndAssignEnquiryData(String enquiryId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAndAssignEnquiryData',
    );
    isLoadingEnquiry = true;
    notifyListeners();

    final doc = await FirebaseFirestore.instance
        .collection("ENQUIRIES")
        .doc(enquiryId)
        .get();
        session.trackRead('ENQUIRIES', 'query', 1);

    if (!doc.exists) {
      print("No enquiry found for ID: $enquiryId");
      isLoadingEnquiry = false;
      notifyListeners();
      return;
    }

    final map = doc.data()!;
    print((map["EMAIL_ID"] ?? "") + " enquiry found ");

    // Assign directly to controllers
    enqcustomerNameController.text = map["CUSTOMER_NAME"] ?? "";

    // Handle PHONE NUMBERS
    // Fix: use the correct Firestore field key "CUSTOMER_PHONE_NUMBERS"
    if (map["CUSTOMER_PHONE_NUMBERS"] != null) {
      customerPhoneList = List<String>.from(map["CUSTOMER_PHONE_NUMBERS"]);
    } else {
      customerPhoneList = [];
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
    _selectedBuildingRegion = map["REGION"] ?? "";
    routeController.text = map["ROUTE_NUMBER"] ?? "";
    _routeNo = map["ROUTE_NUMBER"] ?? "";
    locationController.text = map["LOCATION"] ?? "";
    buildingNamesController.text = map["BUILDING_NAME"] ?? "";
    buildingLocationController.text = map["BUILDING_LOCATION"] ?? "";
    landmarkController.text = map["LAND_MARK"] ?? "";
    mainRoadController.text = map["MAIN_ROAD"] ?? "";
    serviceDayController.text = (map["DELIVERY_DAY"] is List)
        ? (map["DELIVERY_DAY"] as List).join(', ')
        : (map["DELIVERY_DAY"]?.toString() ?? "");
    remarkController.text = map["REMARKS"] ?? "";
    // currentSupplierController.text = map["CUSTOMER_STATUS"] ?? "";
    currentSupplierController.text = map["CURRENT_SUPPLIER"] ?? "";
    currentWeeklyConsumptionController.text =
        (map["CURRENT_WEEKLY_CONSUMPTION"] ?? "").toString();
    currentAmountController.text = (map["CURRENT_PRICE"] ?? "").toString();
    String dndStatus = map["DND_STATUS"] ?? "NO";

    dndStatus == "NO" ? isDndStatusActive = false : isDndStatusActive = true;
    print(isDndStatusActive);
    print(dndStatus);
    print("dsvhbjvdjhvdj");
    isLoadingEnquiry = false;
    notifyListeners();
    session.end();
  }

  void setFollowUpDate(DateTime date) {
    followUpDate = date;
    followUpController.text = DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }

  bool isDndStatusActive = false;
  setFollowupNotRequired(bool value) {
    isDndStatusActive = value;
    notifyListeners();
  }

  List<EnquiryModel> enquiriesList = [];
  List<EnquiryModel> filterEnquiriesList = [];
  List<EnquiryModel> followedUpEnquiriesList = [];
  String selectedCityRegion = 'All';
  List<String> routeNumbersList = [];
  bool isRoutesLoading = false;
  int enquiryStatusCount = 0;
  DateTime? fromEnquiryDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  DateTime? toEnquiryDate = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, 23, 59, 59);
  String selectedEnquiryPeriod =
      'Today'; // Period-wise filter: All, Today, Yesterday, Last 7 Days, This Month, Last Month, Custom

  // Available period options
  final List<String> enquiryPeriodOptions = [
    'All',
    'Today',
    'Yesterday',
    'Last 7 Days',
    'Last 30 Days',
    'This Month',
    'Last Month',
    'Custom'
  ];

  // Method to set enquiry period filter
  void setSelectedEnquiryPeriod(String period) {
    selectedEnquiryPeriod = period;

    // Calculate from and to dates based on period
    final now = DateTime.now();

    switch (period) {
      case 'All':
        fromEnquiryDate = null;
        toEnquiryDate = null;
        break;

      case 'Today':
        fromEnquiryDate = DateTime(now.year, now.month, now.day);
        toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
        break;

      case 'Yesterday':
        final yesterday = now.subtract(const Duration(days: 1));
        fromEnquiryDate =
            DateTime(yesterday.year, yesterday.month, yesterday.day);
        toEnquiryDate = DateTime(
            yesterday.year, yesterday.month, yesterday.day, 23, 59, 59);
        break;

      case 'Last 7 Days':
        toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
        fromEnquiryDate = toEnquiryDate!.subtract(const Duration(days: 6));
        break;

      case 'Last 30 Days':
        toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
        fromEnquiryDate = toEnquiryDate!.subtract(const Duration(days: 29));
        break;

      case 'This Month':
        fromEnquiryDate = DateTime(now.year, now.month, 1);
        toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
        break;

      case 'Last Month':
        final firstDayOfLastMonth = DateTime(now.year, now.month - 1, 1);
        final lastDayOfLastMonth = DateTime(now.year, now.month, 0);
        fromEnquiryDate = firstDayOfLastMonth;
        toEnquiryDate = DateTime(lastDayOfLastMonth.year,
            lastDayOfLastMonth.month, lastDayOfLastMonth.day, 23, 59, 59);
        break;

      case 'Custom':
        // For custom, keep existing fromEnquiryDate and toEnquiryDate
        // User will select via date picker
        break;
    }

    notifyListeners();

    // Trigger search with new dates (only if not Custom, as Custom will use date picker)
    if (period != 'Custom') {
      fetchNewEnquiriesFromBigQuery(
        queryText: searchController.text,
        fromDate: fromEnquiryDate,
        toDate: toEnquiryDate,
        regionQuery: selectedCityRegion,
        routeQuery: selectedRoute,
        addedByType: selectedEnquiryBy,
        salesExecutive: selectedExecutive,
        statusQuery: 'All',
        buildingNameQuery: selectedEnquiryBuildingName,
        buildingNumberQuery: selectedEnquiryBuildingNumber,
        locationQuery: selectedEnquiryLocation,
      );
    }
  }

  // Get display text for the period filter
  String getPeriodDisplayText() {
    if (selectedEnquiryPeriod == 'Custom' &&
        fromEnquiryDate != null &&
        toEnquiryDate != null) {
      if (DateFormat('dd/MM/yyyy').format(fromEnquiryDate!) ==
          DateFormat('dd/MM/yyyy').format(toEnquiryDate!)) {
        return DateFormat('dd/MM/yyyy').format(fromEnquiryDate!);
      }
      return '${DateFormat('dd/MM/yyyy').format(fromEnquiryDate!)} - ${DateFormat('dd/MM/yyyy').format(toEnquiryDate!)}';
    }
    return selectedEnquiryPeriod == 'All' ? 'All Time' : selectedEnquiryPeriod;
  }

  final FirebaseFirestore db = FirebaseFirestore.instance;

  String get selectedCity => selectedCityRegion;
  List<String> executiveList = [];

  Future<void> fetchExecutivesByRegion(String region, String role) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExecutivesByRegion',
    );
    var query = FirebaseFirestore.instance
        .collection('STAFF_DETAILS')
        .where('STAFF_JOB_ROLE', isEqualTo: role);

    if (region.isNotEmpty && region.toLowerCase() != 'all') {
      query = query.where(
        Filter.or(
          Filter('STAFF_REGION', isEqualTo: region),
          Filter('STAFF_REGION', arrayContains: region),
        ),
      );
    }

    final snapshot = await query.get();
    session.trackRead('STAFF_DETAILS', 'query', snapshot.docs.length);
    executiveList =
        snapshot.docs.map((doc) => doc['STAFF_NAME'] as String).toList();
    notifyListeners();
    session.end();
  }

  Future<void> fetchExecutivesByRegionRoute(
      String region, String role, String routeNo) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchExecutivesByRegionRoute',
    );
    try {
      debugPrint('Fetching executives (BigQuery) for $region | $role | $routeNo');

      final uri = Uri.parse('$backendUrl/api/admin/search-staff-bigquery');
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'queryText': '',
          'staffRegion': (region.isNotEmpty && region != 'All') ? region : '',
          'staffJobRole': (role.isNotEmpty && role != 'All') ? role : '',
          'status': '',
          'routeNumber': (routeNo.isNotEmpty && routeNo != 'All') ? routeNo : '',
          'page': 0,
          'pageSize': 5000,
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true) {
          final rawList = (decoded['data'] as List<dynamic>?) ?? [];
          executiveList = rawList
              .map((item) =>
                  (item['STAFF_NAME'] ?? item['staffName'] ?? '').toString().trim())
              .where((name) => name.isNotEmpty)
              .toSet()
              .toList();
          debugPrint(
              '✅ fetchExecutivesByRegionRoute (BigQuery) loaded ${executiveList.length} executives');
        }
      } else {
        debugPrint(
            '❌ fetchExecutivesByRegionRoute BigQuery HTTP ${response.statusCode}: ${response.body}');
        executiveList = [];
      }
      notifyListeners();
    } catch (e) {
      debugPrint('failed to fetch : $e');
      executiveList = [];
    } finally {
      session.end();
    }
  }

  Future<void> setSelectedCity(String city) async {
    print('Selected city: $city');
    selectedCityRegion = city;
    selectedEnquiryBy = null;
    selectedExecutive = null;
    selectedRoute = null; // Clear selected route when region changes
    executiveList.clear();
    routeController.clear();
    
    // Clear building lists synchronously to update UI at the same time
    enquiryBuildingNameList.clear();
    enquiryBuildingNumberList.clear();
    
    // Clear building and location filters when region changes
    selectedEnquiryBuildingName = null;
    selectedEnquiryBuildingNumber = null;
    selectedEnquiryLocation = null;
    buildingNameFilterController.clear();
    buildingNumberFilterController.clear();
    locationFilterController.clear();
    
    notifyListeners();

    fetchNewEnquiriesFromBigQuery(
      queryText: searchController.text,
      fromDate: fromEnquiryDate,
      toDate: toEnquiryDate,
      regionQuery: selectedCityRegion,
      addedByType: selectedEnquiryBy,
      salesExecutive: selectedExecutive,
      statusQuery: 'All',
      buildingNameQuery: selectedEnquiryBuildingName,
      buildingNumberQuery: selectedEnquiryBuildingNumber,
      locationQuery: selectedEnquiryLocation,
    );
    // fetchExecutivesByRegion(selectedCityRegion);
    await fetchRoutesByRegion(city);
    await fetchBuildingsRegionWise(city, location: selectedEnquiryLocation);
  }

  Future<void> fetchRoutesByRegion(String region) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRoutesByRegion',
    );
    try {
      isRoutesLoading = true;
      routeNumbersList.clear();
      notifyListeners();

      if (region == 'All' || region.isEmpty) {
        routeNumbersList = [];
      } else {
        final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
            .collection("ROUTES")
            .where("REGION_NAME", isEqualTo: region)
            .get();
        session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

        routeNumbersList = querySnapshot.docs
            .map((doc) => (doc.data() as Map<String, dynamic>)["ROUTE_NO"] as String? ?? "")
            .where((routeNo) => routeNo.isNotEmpty)
            .toList();
      }
    } catch (e) {
      print("Error fetching routes by region: $e");
      routeNumbersList = [];
    } finally {
      isRoutesLoading = false;
      session.end();
      notifyListeners();
    }
  }

  Future<void> fetchBuildingsRegionWise(String region, {String? location}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchBuildingsRegionWise',
    );
    try {
      print("fetchBuildingsRegionWise called with region: '$region', location: '$location'");
      enquiryBuildingNameList.clear();
      enquiryBuildingNumberList.clear();

      final bool hasRegion = region != 'All' && region.isNotEmpty;
      final bool hasLocation = location != null && location.isNotEmpty;

      if (!hasRegion && !hasLocation) {
        print("Region is 'All' or empty, and location is empty. Returning.");
        notifyListeners();
        return;
      }

      QuerySnapshot querySnapshot;

      if (hasRegion) {
        final String trimmedRegion = region.trim();
        final List<String> regionVariants = [
          trimmedRegion,
          trimmedRegion.toLowerCase(),
          trimmedRegion.toUpperCase(),
          trimmedRegion.split(' ').map((word) => word.isNotEmpty ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}' : '').join(' ')
        ].toSet().toList();

        print("Region variants for query: $regionVariants");

        String? regionId;
        final QuerySnapshot regionSnapshot = await db
            .collection("REGIONS")
            .where("REGION_NAME", whereIn: regionVariants)
            .get();
            session.trackRead('REGIONS', 'query', regionSnapshot.docs.length);
        if (regionSnapshot.docs.isNotEmpty) {
          regionId = regionSnapshot.docs.first.id;
          print("Found regionId: '$regionId' for region name: '$region'");
        } else {
          print("Could not find regionId in REGIONS collection for region name: '$region'");
        }

        // Diagnostic: print first 5 buildings in the collection to inspect field names
        final QuerySnapshot diagSnapshot = await db.collection("BUILDINGS").limit(5).get();
        session.trackRead('REGIONS', 'query', diagSnapshot.docs.length);
        print("Diagnostic: Printing first 5 buildings from collection 'BUILDINGS':");
        for (var doc in diagSnapshot.docs) {
          print("Doc ${doc.id}: ${doc.data()}");
        }

        Query query = db.collection("BUILDINGS").where("REGION", whereIn: regionVariants);
        if (hasLocation) {
          query = query.where("LOCATION", isEqualTo: location);
        }
        querySnapshot = await query.get();
        session.trackRead('REGIONS', 'query', 1);
        print("Query by REGION returned ${querySnapshot.docs.length} buildings.");

        if (querySnapshot.docs.isEmpty && regionId != null) {
          Query query2 = db.collection("BUILDINGS").where("REGION_ID", isEqualTo: regionId);
          if (hasLocation) {
            query2 = query2.where("LOCATION", isEqualTo: location);
          }
          querySnapshot = await query2.get();
          session.trackRead('REGIONS', 'query', 1);
          print("Query by REGION_ID (String) returned ${querySnapshot.docs.length} buildings.");
        }

        if (querySnapshot.docs.isEmpty && regionId != null) {
          final int? regionIdInt = int.tryParse(regionId);
          if (regionIdInt != null) {
            Query query3 = db.collection("BUILDINGS").where("REGION_ID", isEqualTo: regionIdInt);
            if (hasLocation) {
              query3 = query3.where("LOCATION", isEqualTo: location);
            }
            querySnapshot = await query3.get();
            session.trackRead('REGIONS', 'query', 1);
            print("Query by REGION_ID (int) returned ${querySnapshot.docs.length} buildings.");
          }
        }
      } else {
        // Only location filter
        querySnapshot = await db
            .collection("BUILDINGS")
            .where("LOCATION", isEqualTo: location)
            .get();
            session.trackRead('REGIONS', 'query', 1);
        print("Query by LOCATION returned ${querySnapshot.docs.length} buildings.");
      }

      if (querySnapshot.docs.isNotEmpty) {
        final List<String> names = [];
        final List<String> numbers = [];
        for (var doc in querySnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final String name = data["BUILDING_NAME"]?.toString() ?? "";
          final String number = data["BUILDING_NUMBER"]?.toString() ?? "";
          if (name.trim().isNotEmpty) names.add(name.trim());
          if (number.trim().isNotEmpty) numbers.add(number.trim());
        }
        enquiryBuildingNameList = names.toSet().toList();
        enquiryBuildingNameList.sort();

        enquiryBuildingNumberList = numbers.toSet().toList();
        enquiryBuildingNumberList.sort();
        
        print("Loaded ${enquiryBuildingNameList.length} unique names and ${enquiryBuildingNumberList.length} unique numbers.");
      } else {
        print("No buildings matched after all fallbacks.");
      }

      notifyListeners();
    } catch (e, st) {
      print("Error fetching buildings region/location wise: $e");
      print(st);
    } finally {
      session.end();
    }
  }

  String? selectedEnquiryBy;
  String? selectedExecutive;

  void setSelectedEnquiryBy(String? value) {
    selectedEnquiryBy = value;
    notifyListeners();
    fetchNewEnquiriesFromBigQuery(
      queryText: searchController.text,
      fromDate: fromEnquiryDate,
      toDate: toEnquiryDate,
      regionQuery: selectedCityRegion,
      addedByType: selectedEnquiryBy,
      salesExecutive: selectedExecutive,
      statusQuery: 'All',
      buildingNameQuery: selectedEnquiryBuildingName,
      buildingNumberQuery: selectedEnquiryBuildingNumber,
      locationQuery: selectedEnquiryLocation,
    );
  }

  void setSelectedExecutive(String? value) {
    selectedExecutive = value;
    notifyListeners();
    fetchNewEnquiriesFromBigQuery(
      queryText: searchController.text,
      fromDate: fromEnquiryDate,
      toDate: toEnquiryDate,
      regionQuery: selectedCityRegion,
      addedByType: selectedEnquiryBy,
      salesExecutive: selectedExecutive,
      statusQuery: 'All',
      buildingNameQuery: selectedEnquiryBuildingName,
      buildingNumberQuery: selectedEnquiryBuildingNumber,
      locationQuery: selectedEnquiryLocation,
    );
  }

  final TextEditingController routeController = TextEditingController();

  String? selectedRoute;

  void setSelectedRoute(String? val) {
    selectedRoute = val;
    if (val == null) {
      routeController.clear();
    } else {
      routeController.text = val;
    }
    notifyListeners();
    fetchNewEnquiriesFromBigQuery(
      queryText: searchController.text,
      fromDate: fromEnquiryDate,
      toDate: toEnquiryDate,
      regionQuery: selectedCityRegion,
      routeQuery: selectedRoute,
      addedByType: selectedEnquiryBy,
      salesExecutive: selectedExecutive,
      statusQuery: 'All',
      buildingNameQuery: selectedEnquiryBuildingName,
      buildingNumberQuery: selectedEnquiryBuildingNumber,
      locationQuery: selectedEnquiryLocation,
    );
  }

  String? selectedRegionId;
  void setSelectedRegion(String? val) {
    selectedRegionId = val;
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
    routeNumbersList.clear(); // Clear route list on refresh
    final now = DateTime.now();
    fromEnquiryDate = DateTime(now.year, now.month, now.day);
    toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
    selectedEnquiryPeriod = 'Today';
    searchController.clear();
    routeController.clear();
    buildingNameFilterController.clear();
    buildingNumberFilterController.clear();
    locationFilterController.clear();
    selectedEnquiryBuildingName = null;
    selectedEnquiryBuildingNumber = null;
    selectedEnquiryLocation = null;
    executiveList.clear();
    notifyListeners();

    await fetchNewEnquiriesFromBigQuery(
        fromDate: fromEnquiryDate, toDate: toEnquiryDate, statusQuery: 'All');

    print('Refreshing with selectedCityRegion: $selectedCityRegion');

    isFetching = false;
  }

  void refreshRouteWise(
      String regionID, String routeNo, String regionName) async {
    if (isFetching) return; // Prevent re-entry
    isFetching = true;
    selectedEnquiryBy = null;
    selectedExecutive = null;
    selectedRoute = null;
    final now = DateTime.now();
    fromEnquiryDate = DateTime(now.year, now.month, now.day, 0, 0, 0);
    toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
    selectedEnquiryPeriod = 'Today';
    searchController.clear();
    executiveList.clear();
    notifyListeners();

    selectedCityRegion = regionName;
    selectedRoute = routeNo;
    await fetchSavedEnquiriesForRegionAndRoute(
      regionID,
      routeNo,
      fromEnquiryDate,
      toEnquiryDate,
      pageIndex: 0,
      isNewQuery: true,
    );
    await fetchBuildingsRegionWise(regionName);

    print('Refreshing with selectedCityRegion: ROUTE $selectedCityRegion');

    isFetching = false;
  }

  void refreshRouteWiseGM(
      String routeNo, String regionID, String regionName) async {
    if (isFetching) return;
    isFetching = true;

    // Clear all filters
    selectedEnquiryBy = null;
    selectedExecutive = null;
    final now = DateTime.now();
    fromEnquiryDate = DateTime(now.year, now.month, now.day, 0, 0, 0);
    toEnquiryDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
    selectedEnquiryPeriod = 'Today';
    searchController.clear();
    executiveList.clear();

    // Set region and route
    selectedCityRegion = regionName;
    selectedRoute = routeNo;

    notifyListeners();

    await fetchSavedEnquiriesForRegionAndRoute(
      regionID,
      routeNo,
      fromEnquiryDate,
      toEnquiryDate,
      pageIndex: 0,
      isNewQuery: true,
    );
    await fetchBuildingsRegionWise(regionName);

    print('Refresh completed. selectedRoute: $selectedRoute');
    isFetching = false;
    notifyListeners();
  }

  void setBranchRouteDetails(String regionName, String routeNoSelected) {
    selectedCityRegion = regionName;
    selectedRoute = routeNoSelected;
    notifyListeners();
    fetchBuildingsRegionWise(regionName);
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
      final matchesDate = enquiryDate != null &&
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
  Future<void> downloadFilteredEnquiriesAsExcelApi() async {
    isLoadingEnquiries = true; // or whatever loading flag your UI checks
    notifyListeners();

    try {
      final queryParams = <String, String>{};

      // Reuses the same filter state you already pass into fetchInitialEnquiriesAlgolia.
      void addIfNotEmpty(String key, String? value) {
        if (value != null && value.trim().isNotEmpty) {
          queryParams[key] = value.trim();
        }
      }
      addIfNotEmpty('queryText', searchController.text,); // replace with your actual field names
      addIfNotEmpty('regionQuery', selectedCityRegion);
      addIfNotEmpty('routeQuery', selectedRoute);
      addIfNotEmpty('addedByType', selectedEnquiryBy);
      addIfNotEmpty('salesExecutive', selectedExecutive);
      addIfNotEmpty('statusQuery', 'All');
      addIfNotEmpty('buildingNameQuery', selectedEnquiryBuildingName);
      addIfNotEmpty('buildingNumberQuery', selectedEnquiryBuildingNumber);
      addIfNotEmpty('locationQuery', selectedEnquiryLocation);

      if (fromEnquiryDate != null && toEnquiryDate != null) {
        queryParams['fromDate'] = fromEnquiryDate!.toIso8601String();
        queryParams['toDate'] = toEnquiryDate!.toIso8601String();
      }

      // final uri = Uri.parse('$backendUrl/api/enquiries/report/enquiry-report/excel-direct')
      //     .replace(queryParameters: queryParams);
      final uri = Uri.parse('$backendUrl/api/enquiries-bq/report/enquiry-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint('📥 Requesting Excel export: $uri');

      final response = await http.get(uri);

      if (response.statusCode != 200) {
        // Server returns JSON { error, details } on failure — surface it.
        String message = 'Failed to generate report (${response.statusCode})';
        try {
          final body = jsonDecode(response.body);
          if (body is Map && body['details'] != null) {
            message = body['details'].toString();
          }
        } catch (_) {
          // response wasn't JSON (e.g. a raw 502/timeout page) — keep default message.
        }
        throw Exception(message);
      }

      final bytes = response.bodyBytes;
      final fileName =
          'enquiry_report_${DateTime.now().millisecondsSinceEpoch}.xlsx';

      if (kIsWeb) {
        final blob = html.Blob([bytes]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute('download', fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {

      }
    } catch (e, st) {
      debugPrint('❌ Error downloading enquiry Excel report: $e\n$st');
      // TODO: surface a snackbar/toast to the user here.
    } finally {
      isLoadingEnquiries = false;
      notifyListeners();
    }
  }
  Future<void> downloadFilteredEnquiriesAsExcel() async {
    final excel = Excel.createExcel();
    final customSheet = excel['Sheet1'];

    // Title row
    customSheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Enquiry Details Report';

    // Date range row
    customSheet
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
            .value =
        'Date Range: ${fromEnquiryDate != null ? '${DateFormat('dd/MM/yyyy').format(fromEnquiryDate!)} - ${DateFormat('dd/MM/yyyy').format(toEnquiryDate!)}' : 'All Dates'}';

    // Header row
    final headers = [
      'DATE',
      'REGION',
      'ROUTE',
      'CUSTOMER CODE',
      'CUST TYPE',
      'CUST NAME',
      'BUILDING NAME',
      'BUILDING NUMBER',
      'LOCATION',
      'FLOOR',
      'ROOM',
      'PHONE NUMBER',
      'EMAIL',
      'REQUIRED BOTTLES',
      'PRICE',
      'ENQUIRY STATUS',
      'ADDED BY',
    ];

    for (var i = 0; i < headers.length; i++) {
      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3))
          .value = headers[i];
    }

    // Data rows
    int row = 4;

    final enquiriesToExport = await fetchAllEnquiriesForExport();
    print("excelfucntion list "+filteradminEnquiriesList.length.toString());


    for (var enquiry in enquiriesToExport) {
      final hasCode = enquiry.customerCode.trim().isNotEmpty &&
          enquiry.customerCode.trim() != 'null' &&
          enquiry.customerCode.trim() != '-';
      final hasId = enquiry.customerId.trim().isNotEmpty &&
          enquiry.customerId.trim() != 'null' &&
          enquiry.customerId.trim() != '-';
      final customerIdOrCode = hasCode
          ? enquiry.customerCode.trim()
          : (hasId
              ? enquiry.customerId.trim()
              : (enquiry.enquiryId.trim().isNotEmpty &&
                      enquiry.enquiryId.trim() != 'null'
                  ? enquiry.enquiryId.trim()
                  : '-'));

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
          .value = enquiry.enquiryDate != null
              ? DateFormat('dd/MM/yyyy HH:mm').format(enquiry.enquiryDate!)
              : "-";

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
          .value = enquiry.region;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
          .value = enquiry.route;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
          .value = customerIdOrCode;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
          .value = enquiry.customerCategory;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
          .value = enquiry.customerName;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
          .value = enquiry.buildingName;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
          .value = enquiry.buildingNumber;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row))
          .value = enquiry.location;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row))
          .value = enquiry.floor;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row))
          .value = enquiry.roomNumber;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row))
          .value = enquiry.customerPhone.join(', ');

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row))
          .value = enquiry.email;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row))
          .value = enquiry.dsrBottles;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row))
          .value = enquiry.customerPrice;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row))
          .value = enquiry.enquiryStatus;

      customSheet
          .cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row))
          .value = enquiry.addedBy;

      row++;
    }
    try {
      final bytes = excel.save();

      if (kIsWeb && bytes != null) {
      } else if (bytes != null) {}
    } catch (e) {
      print('Error generating Excel: $e');
    }
  }

  Future<List<AdminEnquiryModel>> fetchAllEnquiriesForExport() async {
    final cleanAddedByType = (selectedEnquiryBy == null ||
            selectedEnquiryBy!.isEmpty ||
            selectedEnquiryBy!.toLowerCase() == "null")
        ? null
        : selectedEnquiryBy;

    final cleanSalesExecutive = (selectedExecutive == null ||
            selectedExecutive!.isEmpty ||
            selectedExecutive!.toLowerCase() == "null")
        ? null
        : selectedExecutive;

    final filterableFields = {
      'ENQUIRY_STATUS': 'SAVED',
      'REGION': (selectedCityRegion == null || selectedCityRegion == "All") ? null : selectedCityRegion,
      'ROUTE_NUMBER': (selectedRoute == null || selectedRoute!.isEmpty) ? null : selectedRoute,
      'ADDED_ADMIN_TYPE': cleanAddedByType,
      'ADDED_BY_NAME': cleanSalesExecutive,
      'BUILDING_NAME': (selectedEnquiryBuildingName == null || selectedEnquiryBuildingName!.isEmpty) ? null : selectedEnquiryBuildingName,
      'BUILDING_NUMBER': (selectedEnquiryBuildingNumber == null || selectedEnquiryBuildingNumber!.isEmpty) ? null : selectedEnquiryBuildingNumber,
      'LOCATION': (selectedEnquiryLocation == null || selectedEnquiryLocation!.isEmpty) ? null : selectedEnquiryLocation,
    };

    List<String> filtersList = [];
    filterableFields.forEach((key, value) {
      if (value != null && value.toString().trim().isNotEmpty) {
        filtersList.add('$key:"$value"');
      }
    });

    if (fromEnquiryDate != null && toEnquiryDate != null) {
      filtersList.add(
        'ENQUIRY_DATE >= ${fromEnquiryDate!.millisecondsSinceEpoch} AND ENQUIRY_DATE <= ${toEnquiryDate!.millisecondsSinceEpoch}',
      );
    }

    final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

    if (isUsingAlgoliaForEnquiries) {
      print("jhiiiii11111");

      try {
        List<AdminEnquiryModel> allEnquiries = [];
        int page = 0;
        int totalPages = 1;
        do {
          final searchParams = SearchForHits(
            indexName: 'new enquiries report in report admin',
            query: searchController.text.trim(),
            hitsPerPage: 1000,
            page: page,
            filters: filters,
          );

          SearchResponses response = await _service.search(
            searchMethodParams: SearchMethodParams(requests: [searchParams]),
          );

          final result = response.results.first;
          final hits = result['hits'] as List;
          totalPages = result['nbPages'] ?? 1;

          for (final element in hits) {
            final map = Map<String, dynamic>.from(element as Map);
            DateTime? enquiryDate = (map['ENQUIRY_DATE'] != null && map['ENQUIRY_DATE'] is int)
                ? DateTime.fromMillisecondsSinceEpoch(map['ENQUIRY_DATE'])
                : null;

            DateTime followUpDate = (map['FOLLOW_UP_DATE'] != null && map['FOLLOW_UP_DATE'] is int)
                ? DateTime.fromMillisecondsSinceEpoch(map['FOLLOW_UP_DATE'])
                : DateTime.now();

            final int bottleCount = _parseInt(map["REQUIRED_BOTTLES"]);
            final double customerPrice = _parseDouble(map["CUSTOMER_PRICE"]);
            final double latitude = _parseDouble(map["LATITUDE"]);
            final double longitude = _parseDouble(map["LONGITUDE"]);
            final int currentWeeklyConsumption = _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]);
            final int currentPrice = _parseInt(map["CURRENT_PRICE"]);

            final dynamic phoneData = map["CUSTOMER_PHONE"];
            final List<String> customerPhone = _parseStringList(phoneData) ?? [];

            allEnquiries.add(AdminEnquiryModel(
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
              bottleCount,
              customerPrice,
              enquiryDate,
              followUpDate,
              map["WHATSAPP_NUMBER"] ?? "",
              map["DELIVERY_DAY"] is List
                  ? map["DELIVERY_DAY"]
                  : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"].toString()] : []),
              map["EMAIL_ID"] ?? "",
              map["LOCATION"] ?? "",
              map["STREET_NAME"] ?? "",
              map["MAIN_ROAD"] ?? "",
              map["ADDED_BY_NAME"] ?? "",
              map["ADDED_BY_NAME"] ?? "",
              latitude,
              longitude,
              map["ADDED_ADMIN_TYPE"] ?? "",
              map["REGION"] ?? "",
              map["LAND_MARK"] ?? "",
              map["ADDED_BY_NAME"] ?? "",
              map["REMARKS"] ?? "",
              map["CUSTOMER_STATUS"] ?? "",
              currentWeeklyConsumption,
              map['CURRENT_SUPPLIER'] ?? "",
              currentPrice,
              map["CREDIT_CUSTOMER"] ?? "",
              map["CREDIT_LIMIT"] ?? "",
              map["PAYMENT_MODE"] ?? "",
              map["PAYMENT_TERM"] ?? "",
              map["ORDER_STATUS"] ?? "",
              map["CUSTOMER_CODE"] ?? "",
            ));
          }
          page++;
        } while (page < totalPages);

        assignSerialNumbersToEnquiries(allEnquiries, start: 1);
        return allEnquiries;
      } catch (e) {
        print("Error fetching all enquiries from Algolia for export: $e");
      }
    } else {
      print("jhiiiii");
      try {
        String regionId = currentRegionId ?? '';
        String routeNo = currentRouteNo ?? '';

        print(regionId);
        print(routeNo);
        print("routeNo123");
        if (regionId.isNotEmpty && routeNo.isNotEmpty) {
          Query query = db
              .collection('ENQUIRIES')
              .where('REGION_ID', isEqualTo: regionId)
              .where('ROUTE_NUMBER', isEqualTo: routeNo);

          if (currentStartDate != null && currentEndDate != null) {
            query = query
                .where('ENQUIRY_DATE', isGreaterThanOrEqualTo: currentStartDate)
                .where('ENQUIRY_DATE', isLessThanOrEqualTo: currentEndDate);
          }

          query = query.orderBy('ENQUIRY_DATE', descending: true);
          final snap = await query.get();

          List<AdminEnquiryModel> allEnquiries = [];
          for (final doc in snap.docs) {
            final map = doc.data() as Map<String, dynamic>;
            DateTime? enquiryDate = (map['ENQUIRY_DATE'] as Timestamp?)?.toDate();
            DateTime followUpDate = (map['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ?? DateTime.now();
            final dynamic phoneData = map['CUSTOMER_PHONE'];
            final List<String> customerPhone = _parseStringList(phoneData) ?? [];

            allEnquiries.add(AdminEnquiryModel(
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
              _parseInt(map["REQUIRED_BOTTLES"]),
              _parseInt(map["DSR_BOTTLES"]),
              _parseDouble(map["CUSTOMER_PRICE"]),
              enquiryDate,
              followUpDate,
              map["WHATSAPP_NUMBER"] ?? "",
              map["DELIVERY_DAY"] is List
                  ? map["DELIVERY_DAY"]
                  : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"].toString()] : []),
              map["EMAIL"] ?? "",
              map["LOCATION"] ?? "",
              map["STREET"] ?? "",
              map["ROAD"] ?? "",
              map["SALESMAN"] ?? "",
              map["SALESEXECUTIVE"] ?? "",
              _parseDouble(map["CUSTOMER_LAT"]),
              _parseDouble(map["CUSTOMER_LONG"]),
              map["ADDED_TYPE"] ?? "",
              map["REGION"] ?? "",
              map["LANDMARK"] ?? "",
              map["ADDED_BY"] ?? "",
              map["REMARK"] ?? "",
              map["CUSTOMER_STATUS"] ?? "",
              _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]),
              map['CURRENT_SUPPLIER'] ?? "",
              _parseInt(map["CURRENT_PRICE"]),
              map["CREDIT_CUSTOMER"] ?? "",
              map["CREDIT_LIMIT"] ?? "",
              map["PAYMENT_MODE"] ?? "",
              map["PAYMENT_TERM"] ?? "",
              map["ORDER_STATUS"] ?? "",
              map["CUSTOMER_CODE"] ?? "",
            ));
          }
          assignSerialNumbersToEnquiries(allEnquiries, start: 1);
          return allEnquiries;
        }
      } catch (e) {
        print("Error fetching all from Firestore for export: $e");
      }
    }

    return filteradminEnquiriesList;
  }

  TextEditingController searchController = TextEditingController();
  TextEditingController buildingNameFilterController = TextEditingController();
  TextEditingController buildingNumberFilterController =
      TextEditingController();
  TextEditingController locationFilterController = TextEditingController();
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

  String? selectedEnquiryBuildingName;
  String? selectedEnquiryBuildingNumber;
  String? selectedEnquiryLocation;
  List<String> enquiryBuildingNameList = [];
  List<String> enquiryBuildingNumberList = [];
  List<String> enquiryLocationList = [];

  void setSelectedEnquiryBuildingName(String? val) {
    selectedEnquiryBuildingName = val;
    if (val == null) {
      buildingNameFilterController.clear();
    } else {
      buildingNameFilterController.text = val;
    }
    notifyListeners();
    fetchNewEnquiriesFromBigQuery(
      queryText: searchController.text,
      fromDate: fromEnquiryDate,
      toDate: toEnquiryDate,
      regionQuery: selectedCityRegion,
      routeQuery: selectedRoute,
      addedByType: selectedEnquiryBy,
      salesExecutive: selectedExecutive,
      statusQuery: 'All',
      buildingNameQuery: selectedEnquiryBuildingName,
      buildingNumberQuery: selectedEnquiryBuildingNumber,
      locationQuery: selectedEnquiryLocation,
    );
  }

  void setSelectedEnquiryBuildingNumber(String? val) {
    selectedEnquiryBuildingNumber = val;
    if (val == null) {
      buildingNumberFilterController.clear();
    } else {
      buildingNumberFilterController.text = val;
    }
    notifyListeners();
    fetchNewEnquiriesFromBigQuery(
      queryText: searchController.text,
      fromDate: fromEnquiryDate,
      toDate: toEnquiryDate,
      regionQuery: selectedCityRegion,
      routeQuery: selectedRoute,
      addedByType: selectedEnquiryBy,
      salesExecutive: selectedExecutive,
      statusQuery: 'All',
      buildingNameQuery: selectedEnquiryBuildingName,
      buildingNumberQuery: selectedEnquiryBuildingNumber,
      locationQuery: selectedEnquiryLocation,
    );
  }

  void setSelectedEnquiryLocation(String? val) {
    selectedEnquiryLocation = val;
    if (val == null) {
      locationFilterController.clear();
    } else {
      locationFilterController.text = val;
    }
    
    // Clear building name & number selections when location changes
    selectedEnquiryBuildingName = null;
    selectedEnquiryBuildingNumber = null;
    buildingNameFilterController.clear();
    buildingNumberFilterController.clear();

    notifyListeners();
    fetchNewEnquiriesFromBigQuery(
      queryText: searchController.text,
      fromDate: fromEnquiryDate,
      toDate: toEnquiryDate,
      regionQuery: selectedCityRegion,
      routeQuery: selectedRoute,
      addedByType: selectedEnquiryBy,
      salesExecutive: selectedExecutive,
      statusQuery: 'All',
      buildingNameQuery: selectedEnquiryBuildingName,
      buildingNumberQuery: selectedEnquiryBuildingNumber,
      locationQuery: selectedEnquiryLocation,
    );
    
    fetchBuildingsRegionWise(selectedCityRegion, location: val);
  }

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
        final session = FirestoreLogger.I.startSession(
          functionName: 'saveEditedEnquiry',
        );
    print(customerTypeController.text);
    print('customerTypeController');
    editLoader = true;
    notifyListeners();
    final dashBoPro =
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    final providerweb = Provider.of<AdminWebProvider>(context, listen: false);
    final docID = enquiry.enquiryId;
    print("docId" + docID);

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
      'ROUTE_NUMBER': routeController.text.trim(),
      'LOCATION': locationController.text.trim(),
      'BUILDING_NAME': buildingNamesController.text.trim(),
      'BUILDING_LOCATION': buildingLocationController.text.trim(),
      'LAND_MARK': landmarkController.text.trim(),
      'MAIN_ROAD': mainRoadController.text.trim(),
      'DELIVERY_DAY': serviceDayController.text
          .trim()
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList(),
      'REMARKS': remarkController.text.trim(),
      'LAST_EDITED_AT': FieldValue.serverTimestamp(),
      'CURRENT_WEEKLY_CONSUMPTION':
          int.tryParse(currentWeeklyConsumptionController.text.trim()) ?? 0,
      'CURRENT_PRICE': int.tryParse(currentAmountController.text.trim()) ?? 0,
      'CURRENT_SUPPLIER': currentSupplierController.text.trim(),
      "FOLLOW_UP_DATE":
          followUpDate != null ? Timestamp.fromDate(followUpDate!) : null,
      'DND_STATUS': isDndStatusActive ? "YES" : "NO"
    };

    try {
      await FirebaseFirestore.instance
          .collection('ENQUIRIES')
          .doc(docID)
          .update(dataToUpdate);
          session.trackUpdate('ENQUIRIES', 'doc');
      debugPrint('Enquiry $docID updated successfully.');
      // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Enquiry updated successfully")));
      final index =
          filteradminEnquiriesList.indexWhere((e) => e.enquiryId == docID);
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
          serviceDayController.text.trim().isEmpty
              ? []
              : serviceDayController.text
                  .trim()
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList(),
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
          filteradminEnquiriesList[index].creditCustomer,
          filteradminEnquiriesList[index].paymentMode,
          filteradminEnquiriesList[index].paymentTerm,
          filteradminEnquiriesList[index].creditLimit,
          'PENDING',
          filteradminEnquiriesList[index].customerCode,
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
    } finally {
      session.end();
    }
  }

  int enquiryDocCount = 0;
  int enquiryPageSize = 10;
  // int enquiryPageSize = 50;
  int enquiryCurrentPageIndex = 0;
  DocumentSnapshot? lastEnquiryDocument;
  DocumentSnapshot? firstEnquiryDocument;
  List<DocumentSnapshot> pageSnapshots = []; // Store snapshots for each page
  String? currentRegionId;
  String? currentRouteNo;
  DateTime? currentStartDate;
  DateTime? currentEndDate;
  bool isFetchingEnquiries = false;
  String setRegionId = '';
  bool hasMoreEnquiries = true;
  bool isFetchingNextPage = false;

  Future<void> fetchSavedEnquiriesForRegionAndRoute(
    String regionId,
    String routeNo,
    DateTime? startDate,
    DateTime? endDate, {
    int pageIndex = 0,
    int pageSize = 10,
    bool isNewQuery = false,
    bool isLazy = false,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSavedEnquiriesForRegionAndRoute',
    );
    if (isFetchingEnquiries || (isLazy && !hasMoreEnquiries)) {
      print('⏳ Fetch already in progress or no more data, ignoring call.');
      return;
    }

    if (isLazy) {
      isFetchingNextPage = true;
    } else {
      isFetchingEnquiries = true;
    }

    print(
        'fetchSavedEnquiriesForRegionAndRoute called regionId: $regionId, routeNo: $routeNo, isLazy: $isLazy');

    if (isNewQuery || currentRegionId != regionId || currentRouteNo != routeNo) {
      pageSnapshots.clear();
      enquiryCurrentPageIndex = 0;
      currentRegionId = regionId;
      currentRouteNo = routeNo;
      currentStartDate = startDate;
      currentEndDate = endDate;
      pageIndex = 0;
      hasMoreEnquiries = true;
      filteradminEnquiriesList.clear();
      adminenquiriesList.clear();
      enquiryListLoaderOn();
    } else if (isLazy) {
      pageIndex = enquiryCurrentPageIndex + 1;
    } else {
      currentStartDate = startDate;
      currentEndDate = endDate;
      enquiryListLoaderOn();
    }

    try {
      Query query = db
          .collection('ENQUIRIES')
          .where('REGION_ID', isEqualTo: regionId)
          .where('ROUTE_NUMBER', isEqualTo: routeNo);

      if (startDate != null && endDate != null) {
        query = query
            .where('ENQUIRY_DATE', isGreaterThanOrEqualTo: startDate)
            .where('ENQUIRY_DATE', isLessThanOrEqualTo: endDate);
      }

      query = query.orderBy('ENQUIRY_DATE', descending: true);

      if (pageIndex == 0) {
        final countQuery = await query.count().get();
        enquiryDocCount = countQuery.count ?? 0;
        enquiryPageSize = pageSize;
        pageSnapshots.clear();
      }

      if (pageIndex > 0) {
        if (pageIndex <= pageSnapshots.length) {
          query = query.startAfterDocument(pageSnapshots[pageIndex - 1]);
        } else {
          // This part handles jumps, for infinite scroll we usually go one by one
          if (pageSnapshots.isNotEmpty) {
            query = query.startAfterDocument(pageSnapshots.last);
          }
        }
      }

      query = query.limit(pageSize);
      final snap = await query.get();
      session.trackRead('ENQUIRIES', 'query', snap.docs.length);

      print('Fetched ${snap.docs.length} docs for page $pageIndex');

      if (snap.docs.isEmpty) {
        hasMoreEnquiries = false;
      } else {
        if (pageIndex >= pageSnapshots.length) {
          pageSnapshots.add(snap.docs.last);
        }
        enquiryCurrentPageIndex = pageIndex;
        hasMoreEnquiries = snap.docs.length == pageSize;
      }

      List<AdminEnquiryModel> newEnquiries = [];
      for (final doc in snap.docs) {
        final map = doc.data() as Map<String, dynamic>;
        DateTime? enquiryDate =
            (map['ENQUIRY_DATE'] as Timestamp?)?.toDate();
        DateTime followUpDate =
            (map['FOLLOW_UP_DATE'] as Timestamp?)?.toDate() ?? DateTime.now();
        final dynamic phoneData = map['CUSTOMER_PHONE'];
        final List<String> customerPhone = _parseStringList(phoneData) ?? [];
        print('----------------');

        newEnquiries.add(AdminEnquiryModel(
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
            _parseInt(map["REQUIRED_BOTTLES"]),
                _parseInt(map["REQUIRED_BOTTLES"]),
          map["CUSTOMER_PRICE"] ?? 0,
          enquiryDate,
          followUpDate,
          map["WHATSAPP_NUMBER"] ?? "",
          map["DELIVERY_DAY"] is List
              ? map["DELIVERY_DAY"]
              : (map["DELIVERY_DAY"] != null
                  ? [map["DELIVERY_DAY"].toString()]
                  : []),
          map["EMAIL_ID"] ?? "",
          map["LOCATION"] ?? "",
          map["STREET_NAME"] ?? "",
          map["MAIN_ROAD"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          double.tryParse(map["LATITUDE"]?.toString() ?? "") ?? 0.0,
          double.tryParse(map["LONGITUDE"]?.toString() ?? "") ?? 0.0,
          map["ADDED_ADMIN_TYPE"] ?? "",
          map["REGION"] ?? "",
          map["LAND_MARK"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["REMARKS"] ?? "",
          map['CUSTOMER_STATUS'] ?? "",
          _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]),
          map['CURRENT_SUPPLIER'] ?? "",
          _parseInt(map["CURRENT_PRICE"]),
          _parseString(map["CREDIT_CUSTOMER"]),
          _parseString(map["PAYMENT_MODE"]),
          _parseString(map["PAYMENT_TERM"]),
          _parseString(map["CREDIT_LIMIT"]),
          _parseString(map["ORDER_STATUS"]),
          _parseString(map["CUSTOMER_CODE"]),
        ));
      }

      if (isLazy) {
        adminenquiriesList.addAll(newEnquiries);
        filteradminEnquiriesList = adminenquiriesList;
      } else {
        adminenquiriesList = newEnquiries;
        filteradminEnquiriesList = adminenquiriesList;
      }

      print(
          '${filteradminEnquiriesList.length} enquiries total after page $pageIndex');
    } catch (e, st) {
      print('Error fetchSavedEnquiriesForRegionAndRoute: $e\n$st');
    } finally {
      enquiryListLoaderOff();
      isFetchingEnquiries = false;
      isFetchingNextPage = false;
      notifyListeners();
      session.end();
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

  int enquiryTotalPages = 0;
  bool isLoadingEnquiries = false;
  bool isUsingAlgoliaForEnquiries = false;

  void _processFetchedDataForEnquiries(List<AdminEnquiryModel> results) {
    adminenquiriesList = results;
    filteradminEnquiriesList = List<AdminEnquiryModel>.from(results);

    // Extract unique building names and numbers for filtering
    // Only update these if we are not currently filtering by them to avoid losing options
    if (selectedCityRegion == 'All') {
      if (selectedEnquiryBuildingName == null ||
          selectedEnquiryBuildingName!.isEmpty) {
        enquiryBuildingNameList = results
            .map((e) => e.buildingName ?? "")
            .where((name) => name.isNotEmpty)
            .toSet()
            .toList();
        enquiryBuildingNameList.sort();
      }

      if (selectedEnquiryBuildingNumber == null ||
          selectedEnquiryBuildingNumber!.isEmpty) {
        enquiryBuildingNumberList = results
            .map((e) => e.buildingNumber ?? "")
            .where((num) => num.isNotEmpty)
            .toSet()
            .toList();
        enquiryBuildingNumberList.sort();
      }
    }

    if (selectedEnquiryLocation == null || selectedEnquiryLocation!.isEmpty) {
      enquiryLocationList = results
          .map((e) => e.location ?? "")
          .where((loc) => loc.isNotEmpty)
          .toSet()
          .toList();
      enquiryLocationList.sort();
    }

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
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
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
      buildingNameQuery,
      buildingNumberQuery,
      locationQuery,
    ].any((e) => e != null && e.toString().trim().isNotEmpty);
  }

  Future<void> fetchNewEnquiriesFromBigQuery({
    int page = 0,
    int pageSize = 50,
    String? queryText,
    DateTime? fromDate,
    DateTime? toDate,
    String? regionQuery,
    String? routeQuery,
    String? addedByType,
    String? salesExecutive,
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
    String? statusQuery,
    bool isLazy = false,
  }) async {
    isLoadingEnquiries = true;
    notifyListeners();

    try {
      // Backend endpoint for New Enquiries BigQuery
      final uri = Uri.parse('$backendUrl/api/admin/new-enquiries-bigquery');
      final Map<String, dynamic> requestBody = {
        'page': page,
        'pageSize': pageSize,
        'queryText': queryText,
        'fromDate': fromDate?.toIso8601String(),
        'toDate': toDate?.toIso8601String(),
        'regionQuery': regionQuery,
        'routeQuery': routeQuery,
        'addedByType': addedByType,
        'salesExecutive': salesExecutive,
        'buildingNameQuery': buildingNameQuery,
        'buildingNumberQuery': buildingNumberQuery,
        'locationQuery': locationQuery,
      };

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        
        final List<dynamic> enquiriesJson = data['data'] ?? [];
        final List<AdminEnquiryModel> fetchedEnquiries = enquiriesJson
            .map((e) => _mapMapToAdminEnquiryModel(e as Map<String, dynamic>))
            .toList();

        // Always replace the list on every page change (paged view, not infinite scroll).
        adminenquiriesList
          ..clear()
          ..addAll(fetchedEnquiries);
        filteradminEnquiriesList
          ..clear()
          ..addAll(fetchedEnquiries);

        enquiryDocCount = data['totalElements'] ?? filteradminEnquiriesList.length;
        enquiryTotalPages = data['totalPages'] ?? 1;
        enquiryCurrentPageIndex = page;
        hasMoreEnquiries = enquiryCurrentPageIndex < (enquiryTotalPages - 1);
      } else {
        print("Failed to fetch enquiries from BigQuery. Status code: ${response.statusCode}");
      }
    } catch (e, st) {
      print("Error in fetchNewEnquiriesFromBigQuery: $e\n$st");
    } finally {
      isLoadingEnquiries = false;
      notifyListeners();
    }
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
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
    bool isLazy = false,
  }) async {
    final effectiveFromDate = fromDate ?? fromEnquiryDate;
    final effectiveToDate = toDate ?? toEnquiryDate;
    final bool hasQueryText = queryText != null && queryText.trim().isNotEmpty;

    if (isLazy) {
      if (isFetchingNextPage || !hasMoreEnquiries) return;
      isFetchingNextPage = true;
    } else {
      isLoadingEnquiries = true;
      hasMoreEnquiries = true;
      enquiryCurrentPageIndex = 0;
    }
    notifyListeners();

    try {
      final hasFilters = hasActiveEnquiryFilters(
        queryText: queryText,
        routeQuery: routeQuery,
        regionQuery: regionQuery,
        addedByType: addedByType,
        statusQuery: statusQuery,
        salesExecutive: salesExecutive,
        fromDate: effectiveFromDate,
        toDate: effectiveToDate,
        buildingNameQuery: buildingNameQuery,
        buildingNumberQuery: buildingNumberQuery,
        locationQuery: locationQuery,
      );

      if (!hasFilters) {
        isUsingAlgoliaForEnquiries = false;
        adminenquiriesList.clear();
        filteradminEnquiriesList.clear();
        enquiryCurrentPageIndex = 0;
        enquiryTotalPages = 0;
        enquiryDocCount = 0;
        hasMoreEnquiries = false;
        notifyListeners();
        return;
      }

      isUsingAlgoliaForEnquiries = hasQueryText;
      int pageToFetch = isLazy ? enquiryCurrentPageIndex + 1 : 0;

      if (isLazy && hasQueryText && pageToFetch >= enquiryTotalPages) {
        hasMoreEnquiries = false;
        return;
      }

      final results = await searchAllEnquiries(
        page: pageToFetch,
        queryText: queryText,
        routeQuery: routeQuery,
        regionQuery: regionQuery,
        addedByType: addedByType,
        statusQuery: statusQuery,
        salesExecutive: salesExecutive,
        fromDate: effectiveFromDate,
        toDate: effectiveToDate,
        buildingNameQuery: buildingNameQuery,
        buildingNumberQuery: buildingNumberQuery,
        locationQuery: locationQuery,
      );

      if (isLazy) {
        if (results.isEmpty) {
          hasMoreEnquiries = false;
        } else {
          /*
          assignSerialNumbersToEnquiries(results,
              start: (enquiryCurrentPageIndex + 1) * enquiryPageSize + 1);
          adminenquiriesList.addAll(results);
          filteradminEnquiriesList.addAll(results);
          enquiryCurrentPageIndex++;
          */
          assignSerialNumbersToEnquiries(results,
              start: adminenquiriesList.length + 1);
          adminenquiriesList.addAll(results);
          filteradminEnquiriesList.addAll(results);

          // Algolia sets its own hasMoreEnquiries via enquiryTotalPages;
          // Firestore sets hasMoreEnquiries itself inside the search fn.
          if (hasQueryText) {
            hasMoreEnquiries = enquiryCurrentPageIndex < (enquiryTotalPages - 1);
          }
        }
      } else {
        assignSerialNumbersToEnquiries(results, start: 1);
        _processFetchedDataForEnquiries(results);
        if (hasQueryText) {
          hasMoreEnquiries = enquiryCurrentPageIndex < (enquiryTotalPages - 1);
        }
        // Firestore path already set hasMoreEnquiries inside the search fn.
      }
    } catch (e, st) {
      print("Error in fetchInitialEnquiriesAlgolia: $e\n$st");
    } finally {
      isLoadingEnquiries = false;
      isFetchingNextPage = false;
      notifyListeners();
    }
  }
  Future<List<AdminEnquiryModel>> searchAllEnquiries({
    String? queryText,
    String? routeQuery,
    String? regionQuery,
    String? addedByType,
    String? salesExecutive,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
    int page = 0,
    int? hitsPerPageOverride,
    bool isForExport = false,
  }) async {
    final hasQueryText = queryText != null && queryText.trim().isNotEmpty;

    if (hasQueryText) {
      return searchAllEnquiriesAlgolia(
        queryText: queryText,
        routeQuery: routeQuery,
        regionQuery: regionQuery,
        addedByType: addedByType,
        salesExecutive: salesExecutive,
        statusQuery: statusQuery,
        fromDate: fromDate,
        toDate: toDate,
        buildingNameQuery: buildingNameQuery,
        buildingNumberQuery: buildingNumberQuery,
        locationQuery: locationQuery,
        page: page,
        hitsPerPageOverride: hitsPerPageOverride,
        isForExport: isForExport,
      );
    }

    return _searchEnquiriesFirestoreCursorPaginated(
      routeQuery: routeQuery,
      regionQuery: regionQuery,
      addedByType: addedByType,
      salesExecutive: salesExecutive,
      statusQuery: statusQuery,
      fromDate: fromDate,
      toDate: toDate,
      buildingNameQuery: buildingNameQuery,
      buildingNumberQuery: buildingNumberQuery,
      locationQuery: locationQuery,
      page: page,
      hitsPerPageOverride: hitsPerPageOverride,
      isForExport: isForExport,
    );
  }
  // State fields — add these alongside your other enquiry state.
  DocumentSnapshot<Map<String, dynamic>>? _lastEnquiryFirestoreDoc;
  String? _lastEnquiryFirestoreSignature;

  AdminEnquiryModel _mapMapToAdminEnquiryModel(Map<String, dynamic> map) {
    DateTime? enquiryDate =
        (map['ENQUIRY_DATE'] != null && map['ENQUIRY_DATE'] is int)
            ? DateTime.fromMillisecondsSinceEpoch(map['ENQUIRY_DATE'])
            : null;

    DateTime followUpDate =
        (map['FOLLOW_UP_DATE'] != null && map['FOLLOW_UP_DATE'] is int)
            ? DateTime.fromMillisecondsSinceEpoch(map['FOLLOW_UP_DATE'])
            : DateTime.now();

    final int bottleCount = _parseInt(map["REQUIRED_BOTTLES"]);
    final double customerPrice = _parseDouble(map["CUSTOMER_PRICE"]);
    final double latitude = _parseDouble(map["LATITUDE"]);
    final double longitude = _parseDouble(map["LONGITUDE"]);
    final int currentWeeklyConsumption =
        _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]);
    final int currentPrice = _parseInt(map["CURRENT_PRICE"]);

    final dynamic phoneData = map["CUSTOMER_PHONE"];
    final List<String> customerPhone = _parseStringList(phoneData) ?? [];

    final String rawCustomerId = (map["CUSTOMER_ID"] ??
            map["customerId"] ??
            map["objectID"] ??
            map["id"] ??
            map["ENQUIRY_ID"] ??
            "")
        .toString();
    final String cleanCustomerId =
        (rawCustomerId == 'null') ? '' : rawCustomerId;

    final String rawCustomerCode =
        (map["CUSTOMER_CODE"] ?? map["customerCode"] ?? "").toString();
    final String cleanCustomerCode =
        (rawCustomerCode == 'null') ? '' : rawCustomerCode;

    return AdminEnquiryModel(
      1,
      map["ENQUIRY_ID"] ?? "",
      map["CUSTOMER_CATEGORY"] ?? "",
      map["BUILDING_NAME"] ?? "",
      map["BUILDING_ID"] ?? "",
      map["CUSTOMER_NAME"] ?? "",
      customerPhone,
      cleanCustomerId,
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
      bottleCount,
      customerPrice,
      enquiryDate,
      followUpDate,
      map["WHATSAPP_NUMBER"] ?? "",
      map["DELIVERY_DAY"] is List
          ? map["DELIVERY_DAY"]
          : (map["DELIVERY_DAY"] != null
              ? [map["DELIVERY_DAY"].toString()]
              : []),
      map["EMAIL_ID"] ?? "",
      map["LOCATION"] ?? "",
      map["STREET_NAME"] ?? "",
      map["MAIN_ROAD"] ?? "",
      map["ADDED_BY_NAME"] ?? "",
      map["ADDED_BY_NAME"] ?? "",
      latitude,
      longitude,
      map["ADDED_ADMIN_TYPE"] ?? "",
      map["REGION"] ?? "",
      map["LAND_MARK"] ?? "",
      map["ADDED_BY_NAME"] ?? "",
      map["REMARKS"] ?? "",
      map["CUSTOMER_STATUS"] ?? "",
      currentWeeklyConsumption,
      map['CURRENT_SUPPLIER'] ?? "",
      currentPrice,
      map['CREDIT_CUSTOMER'] ?? "",
      map['CREDIT_LIMIT'] ?? "",
      map['PAYMENT_MODE'] ?? "",
      map['PAYMENT_TERM'] ?? "",
      map['ORDER_STATUS'] ?? "",
      cleanCustomerCode,
    );
  }

  Future<List<AdminEnquiryModel>> _searchEnquiriesFirestoreCursorPaginated({
    String? routeQuery,
    String? regionQuery,
    String? addedByType,
    String? salesExecutive,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
    required int page,
    int? hitsPerPageOverride,
    bool isForExport = false,
  }) async {
    try {
      final pageSize = hitsPerPageOverride ?? enquiryPageSize;

      final signature = [
        routeQuery, regionQuery, addedByType, salesExecutive, statusQuery,
        fromDate?.millisecondsSinceEpoch, toDate?.millisecondsSinceEpoch,
        buildingNameQuery, buildingNumberQuery, locationQuery,
      ].join('|');

      // page 0 = fresh start; also reset the cursor if filters changed
      // under us (e.g. user picked a new region mid-scroll).
      if (page == 0 || signature != _lastEnquiryFirestoreSignature) {
        _lastEnquiryFirestoreDoc = null;
        _lastEnquiryFirestoreSignature = signature;
      }

      Query<Map<String, dynamic>> query = _buildEnquiryBaseQuery(
        routeQuery: routeQuery,
        regionQuery: regionQuery,
        addedByType: addedByType,
        salesExecutive: salesExecutive,
        statusQuery: statusQuery,
        fromDate: fromDate,
        toDate: toDate,
        buildingNameQuery: buildingNameQuery,
        buildingNumberQuery: buildingNumberQuery,
        locationQuery: locationQuery,
      ).limit(pageSize);

      if (_lastEnquiryFirestoreDoc != null) {
        query = query.startAfterDocument(_lastEnquiryFirestoreDoc!);
      }

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        _lastEnquiryFirestoreDoc = snapshot.docs.last;
      }

      if (!isForExport) {
        enquiryCurrentPageIndex = page;
        // No cheap total-count for infinite scroll — a full page means
        // "there might be more", a short page means "this is the end".
        hasMoreEnquiries = snapshot.docs.length == pageSize;
      }

      List<AdminEnquiryModel> tempList = [];

      for (final doc in snapshot.docs) {
        final map = doc.data();

        /*
        DateTime? enquiryDate =
        (map['ENQUIRY_DATE'] != null && map['ENQUIRY_DATE'] is int)
            ? DateTime.fromMillisecondsSinceEpoch(map['ENQUIRY_DATE'])
            : null;

        DateTime followUpDate =
        (map['FOLLOW_UP_DATE'] != null && map['FOLLOW_UP_DATE'] is int)
            ? DateTime.fromMillisecondsSinceEpoch(map['FOLLOW_UP_DATE'])
            : DateTime.now();

        final int bottleCount = _parseInt(map["REQUIRED_BOTTLES"]);
        final double customerPrice = _parseDouble(map["CUSTOMER_PRICE"]);
        final double latitude = _parseDouble(map["LATITUDE"]);
        final double longitude = _parseDouble(map["LONGITUDE"]);
        final int currentWeeklyConsumption = _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]);
        final int currentPrice = _parseInt(map["CURRENT_PRICE"]);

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
          bottleCount,
          customerPrice,
          enquiryDate,
          followUpDate,
          map["WHATSAPP_NUMBER"] ?? "",
          map["DELIVERY_DAY"] is List
              ? map["DELIVERY_DAY"]
              : (map["DELIVERY_DAY"] != null ? [map["DELIVERY_DAY"].toString()] : []),
          map["EMAIL_ID"] ?? "",
          map["LOCATION"] ?? "",
          map["STREET_NAME"] ?? "",
          map["MAIN_ROAD"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          latitude,
          longitude,
          map["ADDED_ADMIN_TYPE"] ?? "",
          map["REGION"] ?? "",
          map["LAND_MARK"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["REMARKS"] ?? "",
          map["CUSTOMER_STATUS"] ?? "",
          currentWeeklyConsumption,
          map['CURRENT_SUPPLIER'] ?? "",
          currentPrice,
          map['CREDIT_CUSTOMER'] ?? "",
          map['PAYMENT_MODE'] ?? "",
          map['PAYMENT_TERM'] ?? "",
          map['CREDIT_LIMIT'] ?? "",
          map['ORDER_STATUS'] ?? "",
          map['CUSTOMER_CODE'] ?? "",
        ));
        */
        tempList.add(_mapMapToAdminEnquiryModel(map));
      }

      tempList.sort((a, b) {
        if (a.enquiryDate == null && b.enquiryDate == null) return 0;
        if (a.enquiryDate == null) return 1;
        if (b.enquiryDate == null) return -1;
        return b.enquiryDate!.compareTo(a.enquiryDate!);
      });

      return tempList;
    } catch (e, st) {
      debugPrint("❌ Firestore cursor pagination error (Enquiries): $e\n$st");
      return [];
    }
  }
  Query<Map<String, dynamic>> _buildEnquiryBaseQuery({
    String? routeQuery,
    String? regionQuery,
    String? addedByType,
    String? salesExecutive,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
  }) {
    Query<Map<String, dynamic>> ref = db.collection("ENQUIRIES");

    if (statusQuery != null && statusQuery.isNotEmpty && statusQuery != "All") {
      ref = ref.where('ENQUIRY_STATUS', isEqualTo: statusQuery);
    }
    if (regionQuery != null && regionQuery.isNotEmpty && regionQuery != "All") {
      ref = ref.where('REGION', isEqualTo: regionQuery);
    }
    if (routeQuery != null && routeQuery.isNotEmpty && routeQuery != "All") {
      ref = ref.where('ROUTE_NUMBER', isEqualTo: routeQuery);
    }
    if (addedByType != null && addedByType.isNotEmpty && addedByType != "All" && addedByType.toLowerCase() != "null") {
      ref = ref.where('ADDED_ADMIN_TYPE', isEqualTo: addedByType);
    }
    if (salesExecutive != null && salesExecutive.isNotEmpty && salesExecutive != "All" && salesExecutive.toLowerCase() != "null" && salesExecutive != "No staff found") {
      ref = ref.where('ADDED_BY_NAME', isEqualTo: salesExecutive);
    }
    if (buildingNameQuery != null && buildingNameQuery.isNotEmpty) {
      ref = ref.where('BUILDING_NAME', isEqualTo: buildingNameQuery);
    }
    if (buildingNumberQuery != null && buildingNumberQuery.isNotEmpty) {
      ref = ref.where('BUILDING_NUMBER', isEqualTo: buildingNumberQuery);
    }
    if (locationQuery != null && locationQuery.isNotEmpty) {
      ref = ref.where('LOCATION', isEqualTo: locationQuery);
    }
    if (fromDate != null && toDate != null) {
      ref = ref
          .where('ENQUIRY_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(fromDate))
          .where('ENQUIRY_DATE', isLessThanOrEqualTo: Timestamp.fromDate(toDate));
    }

    return ref.orderBy('ENQUIRY_DATE', descending: true);
  }
  // Future<void> fetchInitialEnquiriesAlgolia({
  //   String? queryText,
  //   String? regionQuery,
  //   String? routeQuery,
  //   String? addedByType,
  //   String? statusQuery,
  //   String? salesExecutive,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   String? buildingNameQuery,
  //   String? buildingNumberQuery,
  //   String? locationQuery,
  //   bool isLazy = false,
  // }) async {
  //   final effectiveFromDate = fromDate ?? fromEnquiryDate;
  //   final effectiveToDate = toDate ?? toEnquiryDate;
  //
  //   print("📢 fetchInitialEnquiriesAlgolia called with statusQuery: '$statusQuery'");
  //
  //   if (isLazy) {
  //     if (isFetchingNextPage || !hasMoreEnquiries) return;
  //     isFetchingNextPage = true;
  //   } else {
  //     isLoadingEnquiries = true;
  //     hasMoreEnquiries = true;
  //     enquiryCurrentPageIndex = 0;
  //   }
  //   notifyListeners();
  //
  //   try {
  //     final hasFilters = hasActiveEnquiryFilters(
  //       queryText: queryText,
  //       routeQuery: routeQuery,
  //       regionQuery: regionQuery,
  //       addedByType: addedByType,
  //       statusQuery: statusQuery,
  //       salesExecutive: salesExecutive,
  //       fromDate: effectiveFromDate,
  //       toDate: effectiveToDate,
  //       buildingNameQuery: buildingNameQuery,
  //       buildingNumberQuery: buildingNumberQuery,
  //       locationQuery: locationQuery,
  //     );
  //
  //     if (!hasFilters) {
  //       isUsingAlgoliaForEnquiries = false;
  //       adminenquiriesList.clear();
  //       filteradminEnquiriesList.clear();
  //       enquiryCurrentPageIndex = 0;
  //       enquiryTotalPages = 0;
  //       enquiryDocCount = 0;
  //       hasMoreEnquiries = false;
  //       notifyListeners();
  //       return;
  //     }
  //
  //     isUsingAlgoliaForEnquiries = true;
  //     int pageToFetch = isLazy ? enquiryCurrentPageIndex + 1 : 0;
  //
  //     if (isLazy && pageToFetch >= enquiryTotalPages) {
  //       hasMoreEnquiries = false;
  //       return;
  //     }
  //
  //     final results = await searchAllEnquiriesAlgolia(
  //       page: pageToFetch,
  //       queryText: queryText,
  //       routeQuery: routeQuery,
  //       regionQuery: regionQuery,
  //       addedByType: addedByType,
  //       statusQuery: statusQuery,
  //       salesExecutive: salesExecutive,
  //       fromDate: effectiveFromDate,
  //       toDate: effectiveToDate,
  //       buildingNameQuery: buildingNameQuery,
  //       buildingNumberQuery: buildingNumberQuery,
  //       locationQuery: locationQuery,
  //     );
  //
  //     if (isLazy) {
  //       if (results.isEmpty) {
  //         hasMoreEnquiries = false;
  //       } else {
  //         assignSerialNumbersToEnquiries(results,
  //             start: (enquiryCurrentPageIndex + 1) * enquiryPageSize + 1);
  //         adminenquiriesList.addAll(results);
  //         filteradminEnquiriesList.addAll(results);
  //         enquiryCurrentPageIndex++;
  //         hasMoreEnquiries = enquiryCurrentPageIndex < (enquiryTotalPages - 1);
  //       }
  //     } else {
  //       assignSerialNumbersToEnquiries(results, start: 1);
  //       _processFetchedDataForEnquiries(results);
  //       hasMoreEnquiries = enquiryCurrentPageIndex < (enquiryTotalPages - 1);
  //     }
  //   } catch (e, st) {
  //     print("Error in fetchInitialEnquiriesAlgolia: $e\n$st");
  //   } finally {
  //     isLoadingEnquiries = false;
  //     isFetchingNextPage = false;
  //     notifyListeners();
  //   }
  // }

  Future<void> fetchInitialEnquiriesAlgoliaGM({
    String? queryText,
    String? regionQuery,
    String? routeQuery,
    String? addedByType,
    String? statusQuery,
    String? salesExecutive,
    DateTime? fromDate,
    DateTime? toDate,
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
  }) async {
    final effectiveFromDate = fromDate ?? fromEnquiryDate;
    final effectiveToDate = toDate ?? toEnquiryDate;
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
        fromDate: effectiveFromDate,
        toDate: effectiveToDate,
        buildingNameQuery: buildingNameQuery,
        buildingNumberQuery: buildingNumberQuery,
        locationQuery: locationQuery,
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

      final results = await searchAllEnquiriesAlgoliaGM(
        page: 0,
        queryText: queryText,
        routeQuery: routeQuery,
        regionQuery: regionQuery,
        addedByType: addedByType,
        statusQuery: statusQuery,
        salesExecutive: salesExecutive,
        fromDate: effectiveFromDate,
        toDate: effectiveToDate,
        buildingNameQuery: buildingNameQuery,
        buildingNumberQuery: buildingNumberQuery,
        locationQuery: locationQuery,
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
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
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
        buildingNameQuery: buildingNameQuery,
        buildingNumberQuery: buildingNumberQuery,
        locationQuery: locationQuery,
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

  Future<void> fetchNextPageEnquiries() async {
    // Call new BigQuery function for pagination
    await fetchNewEnquiriesFromBigQuery(
      page: enquiryCurrentPageIndex + 1,
      pageSize: 50,
      queryText: searchController.text.trim().isNotEmpty ? searchController.text.trim() : null,
      fromDate: fromEnquiryDate,
      toDate: toEnquiryDate,
      regionQuery: selectedCityRegion,
      routeQuery: selectedRoute,
      addedByType: selectedEnquiryBy,
      salesExecutive: selectedExecutive,
      buildingNameQuery: selectedEnquiryBuildingName,
      buildingNumberQuery: selectedEnquiryBuildingNumber,
      locationQuery: selectedEnquiryLocation,
    );
    
    /* 
    // OLD ALGOLIA LOGIC
    // if (isUsingAlgoliaForEnquiries) {
      await fetchNewEnquiriesFromBigQuery(
        isLazy: true,
        queryText: searchController.text,
        fromDate: fromEnquiryDate,
        toDate: toEnquiryDate,
        regionQuery: selectedCityRegion,
        routeQuery: selectedRoute,
        addedByType: selectedEnquiryBy,
        salesExecutive: selectedExecutive,
        statusQuery: 'All',
        buildingNameQuery: selectedEnquiryBuildingName,
        buildingNumberQuery: selectedEnquiryBuildingNumber,
        locationQuery: selectedEnquiryLocation,
      );
    // } else if (currentRegionId != null && currentRouteNo != null) {
    //   await fetchSavedEnquiriesForRegionAndRoute(
    //     currentRegionId!,
    //     currentRouteNo!,
    //     currentStartDate,
    //     currentEndDate,
    //     isLazy: true,
    //   );
    // }
    */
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
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
    int page = 0,
    int? hitsPerPageOverride,
    bool isForExport = false,
  }) async {
    print('$statusQuery $regionQuery  $routeQuery $addedByType');
    print('called here');
    try {
      final filterableFields = {
        'ENQUIRY_STATUS':
            (statusQuery == null || statusQuery == "All") ? null : statusQuery,
        'REGION':
            (regionQuery == null || regionQuery == "All") ? null : regionQuery,
        'ROUTE_NUMBER':
            (routeQuery == null || routeQuery.isEmpty || routeQuery == "All") ? null : routeQuery,
        'ADDED_ADMIN_TYPE':
            (addedByType == null || addedByType.isEmpty || addedByType == "All" || addedByType.toLowerCase() == "null") ? null : addedByType,
        'ADDED_BY_NAME': (salesExecutive == null || salesExecutive.isEmpty || salesExecutive == "All" || salesExecutive.toLowerCase() == "null" || salesExecutive == "No staff found")
            ? null
            : salesExecutive,
        'BUILDING_NAME':
            (buildingNameQuery == null || buildingNameQuery.isEmpty)
                ? null
                : buildingNameQuery,
        'BUILDING_NUMBER':
            (buildingNumberQuery == null || buildingNumberQuery.isEmpty)
                ? null
                : buildingNumberQuery,
        'LOCATION': (locationQuery == null || locationQuery.isEmpty)
            ? null
            : locationQuery,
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
      print("🔍 ALGOLIA FILTERS: $filters");
      print("🔍 ALGOLIA QUERY: '${queryText?.trim() ?? ""}'");

      if (filters == null && (queryText == null || queryText.trim().isEmpty)) {
        print(" No filters or queryText — skipping Algolia request.");
        return [];
      }

      final searchParams = SearchForHits(
        indexName: 'new enquiries report in report admin',
        query: queryText?.trim() ?? "",
        hitsPerPage: hitsPerPageOverride ?? enquiryPageSize,
        page: page,
        filters: filters,
      );

      SearchResponses response = await _service.search(
        searchMethodParams: SearchMethodParams(requests: [searchParams]),
      );

      final result = response.results.first;
      final hits = result['hits'] as List;
      print("🔍 ALGOLIA RETURNED ${hits.length} HITS");
      for (var hit in hits.take(5)) {
        print("🔍 HIT STATUS: ${hit['ENQUIRY_STATUS']} | ID: ${hit['ENQUIRY_ID']}");
      }

      if (!isForExport) {
        enquiryDocCount = result['nbHits'] ?? hits.length;
        enquiryTotalPages = result['nbPages'] ?? 1;
        enquiryCurrentPageIndex = result['page'] ?? 0;
      }

      // map hits to your existing AdminEnquiryModel constructor
      List<AdminEnquiryModel> tempList = [];

      for (final element in hits) {
        final map = Map<String, dynamic>.from(element as Map);

        /*
        DateTime? enquiryDate =
            (map['ENQUIRY_DATE'] != null && map['ENQUIRY_DATE'] is int)
                ? DateTime.fromMillisecondsSinceEpoch(map['ENQUIRY_DATE'])
                : null;

        DateTime followUpDate =
            (map['FOLLOW_UP_DATE'] != null && map['FOLLOW_UP_DATE'] is int)
                ? DateTime.fromMillisecondsSinceEpoch(map['FOLLOW_UP_DATE'])
                : DateTime.now();

        // ✅ Safe integer parsing
        final int bottleCount = _parseInt(map["REQUIRED_BOTTLES"]);
        final double customerPrice = _parseDouble(map["CUSTOMER_PRICE"]);
        final double latitude = _parseDouble(map["LATITUDE"]);
        final double longitude = _parseDouble(map["LONGITUDE"]);
        final int currentWeeklyConsumption =
            _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]);
        final int currentPrice = _parseInt(map["CURRENT_PRICE"]);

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
          bottleCount,
          customerPrice,
          enquiryDate,
          followUpDate,
          map["WHATSAPP_NUMBER"] ?? "",
          map["DELIVERY_DAY"] is List
              ? map["DELIVERY_DAY"]
              : (map["DELIVERY_DAY"] != null
                  ? [map["DELIVERY_DAY"].toString()]
                  : []),
          map["EMAIL_ID"] ?? "",
          map["LOCATION"] ?? "",
          map["STREET_NAME"] ?? "",
          map["MAIN_ROAD"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          latitude,
          longitude,
          map["ADDED_ADMIN_TYPE"] ?? "",
          map["REGION"] ?? "",
          map["LAND_MARK"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["REMARKS"] ?? "",
          map["CUSTOMER_STATUS"] ?? "",
          currentWeeklyConsumption,
          map['CURRENT_SUPPLIER'] ?? "",
          currentPrice,
          map['CREDIT_CUSTOMER'] ?? "",
          map['PAYMENT_MODE'] ?? "",
          map['PAYMENT_TERM'] ?? "",
          map['CREDIT_LIMIT'] ?? "",
          map['ORDER_STATUS'] ?? "",
          map['CUSTOMER_CODE'] ?? "",
        ));
        */
        tempList.add(_mapMapToAdminEnquiryModel(map));
      }

      tempList.sort((a, b) {
        if (a.enquiryDate == null && b.enquiryDate == null) return 0;
        if (a.enquiryDate == null) return 1;
        if (b.enquiryDate == null) return -1;
        return b.enquiryDate!.compareTo(a.enquiryDate!);
      });
      return tempList;
    } catch (e, st) {
      print("Algolia search error in enquiries: $e\n$st");
      return [];
    }
  }

  Future<List<AdminEnquiryModel>> searchAllEnquiriesAlgoliaGM({
    String? queryText,
    String? routeQuery,
    String? regionQuery,
    String? addedByType,
    String? salesExecutive,
    String? statusQuery,
    DateTime? fromDate,
    DateTime? toDate,
    String? buildingNameQuery,
    String? buildingNumberQuery,
    String? locationQuery,
    int page = 0,
  }) async {
    // print('ALGOLIA SEARCH START');
    // print('statusQuery: $statusQuery, regionQuery: $regionQuery, routeQuery: $routeQuery, addedByType: $addedByType');
    // print('queryText: "$queryText"');

    try {
      final cleanAddedByType = (addedByType == null ||
              addedByType.isEmpty ||
              addedByType.toLowerCase() == "null")
          ? null
          : addedByType;

      final cleanSalesExecutive = (salesExecutive == null ||
              salesExecutive.isEmpty ||
              salesExecutive.toLowerCase() == "null")
          ? null
          : salesExecutive;

      final filterableFields = {
        'ENQUIRY_STATUS':
            (statusQuery == null || statusQuery == "All") ? null : statusQuery,
        'REGION':
            (regionQuery == null || regionQuery == "All") ? null : regionQuery,
        'ROUTE_NUMBER':
            (routeQuery == null || routeQuery.isEmpty) ? null : routeQuery,
        'ADDED_ADMIN_TYPE': cleanAddedByType,
        'ADDED_BY_NAME': cleanSalesExecutive,
        'BUILDING_NAME':
            (buildingNameQuery == null || buildingNameQuery.isEmpty)
                ? null
                : buildingNameQuery,
        'BUILDING_NUMBER':
            (buildingNumberQuery == null || buildingNumberQuery.isEmpty)
                ? null
                : buildingNumberQuery,
        'LOCATION': (locationQuery == null || locationQuery.isEmpty)
            ? null
            : locationQuery,
      };

      List<String> filtersList = [];

      filterableFields.forEach((key, value) {
        if (value != null && value.toString().trim().isNotEmpty) {
          filtersList.add('$key:"$value"');
          print('Added filter: $key:"$value"');
        } else {
          print('Skipped filter: $key (value is null/empty)');
        }
      });

      if (fromDate != null && toDate != null) {
        filtersList.add(
          'ENQUIRY_DATE >= ${fromDate.millisecondsSinceEpoch} AND ENQUIRY_DATE <= ${toDate.millisecondsSinceEpoch}',
        );
      }

      final filters = filtersList.isEmpty ? null : filtersList.join(' AND ');

      // print('Final filters: $filters');
      // print('Final query: "${queryText?.trim() ?? ""}"');

      final hasQuery = queryText != null && queryText.trim().isNotEmpty;
      final hasFilters = filters != null;

      if (!hasQuery && !hasFilters) {
        print(" No query text AND no filters - skipping search");
        return [];
      }

      final searchParams = SearchForHits(
        indexName: 'new enquiries report in report admin',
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

      // print('Algolia returned ${hits.length} hits (total: $enquiryDocCount)');

      List<AdminEnquiryModel> tempList = [];

      for (final element in hits) {
        final map = Map<String, dynamic>.from(element as Map);

        /*
        DateTime? enquiryDate =
            (map['ENQUIRY_DATE'] != null && map['ENQUIRY_DATE'] is int)
                ? DateTime.fromMillisecondsSinceEpoch(map['ENQUIRY_DATE'])
                : null;

        DateTime followUpDate =
            (map['FOLLOW_UP_DATE'] != null && map['FOLLOW_UP_DATE'] is int)
                ? DateTime.fromMillisecondsSinceEpoch(map['FOLLOW_UP_DATE'])
                : DateTime.now();

        final int bottleCount = _parseInt(map["REQUIRED_BOTTLES"]);
        final double customerPrice = _parseDouble(map["CUSTOMER_PRICE"]);
        final double latitude = _parseDouble(map["LATITUDE"]);
        final double longitude = _parseDouble(map["LONGITUDE"]);
        final int currentWeeklyConsumption =
            _parseInt(map["CURRENT_WEEKLY_CONSUMPTION"]);
        final int currentPrice = _parseInt(map["CURRENT_PRICE"]);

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
          bottleCount,
          customerPrice,
          enquiryDate,
          followUpDate,
          map["WHATSAPP_NUMBER"] ?? "",
          map["DELIVERY_DAY"] is List
              ? map["DELIVERY_DAY"]
              : (map["DELIVERY_DAY"] != null
                  ? [map["DELIVERY_DAY"].toString()]
                  : []),
          map["EMAIL_ID"] ?? "",
          map["LOCATION"] ?? "",
          map["STREET_NAME"] ?? "",
          map["MAIN_ROAD"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          latitude,
          longitude,
          map["ADDED_ADMIN_TYPE"] ?? "",
          map["REGION"] ?? "",
          map["LAND_MARK"] ?? "",
          map["ADDED_BY_NAME"] ?? "",
          map["REMARKS"] ?? "",
          map["CUSTOMER_STATUS"] ?? "",
          currentWeeklyConsumption,
          map['CURRENT_SUPPLIER'] ?? "",
          currentPrice,
          map['CREDIT_CUSTOMER'] ?? "",
          map['PAYMENT_MODE'] ?? "",
          map['PAYMENT_TERM'] ?? "",
          map['CREDIT_LIMIT'] ?? "",
          map['ORDER_STATUS'] ?? "",
          map['CUSTOMER_CODE'] ?? "",
        ));
        */
        tempList.add(_mapMapToAdminEnquiryModel(map));
      }

      tempList.sort((a, b) {
        if (a.enquiryDate == null && b.enquiryDate == null) return 0;
        if (a.enquiryDate == null) return 1;
        if (b.enquiryDate == null) return -1;
        return b.enquiryDate!.compareTo(a.enquiryDate!);
      });
      // print('Converted ${tempList.length} items to AdminEnquiryModel');
      return tempList;
    } catch (e, st) {
      print("Algolia search error: $e\n$st");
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

      fetchNewEnquiriesFromBigQuery(
          queryText: searchController.text,
          fromDate: fromEnquiryDate,
          toDate: toEnquiryDate,
          regionQuery: selectedCityRegion,
          addedByType: selectedEnquiryBy,
          salesExecutive: selectedExecutive,
          statusQuery: 'All');
    }
  }

  static final SearchClient _service = SearchClient(
    appId: 'XV2UFU1W8C',
    apiKey: '468a3d4be710482f82903645428056b7',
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
      fetchNewEnquiriesFromBigQuery(
          queryText: searchController.text,
          fromDate: fromEnquiryDate,
          toDate: toEnquiryDate,
          regionQuery: selectedCityRegion,
          addedByType: selectedEnquiryBy,
          salesExecutive: selectedExecutive,
          statusQuery: 'All');
    }
  }

  Future<void> selectDateFilter(BuildContext context,
      {bool fetchEnquiries = true}) async {
    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            bool isManual = false;

            final fromController = TextEditingController(
              text: fromEnquiryDate != null
                  ? "${fromEnquiryDate!.day.toString().padLeft(2, '0')}/${fromEnquiryDate!.month.toString().padLeft(2, '0')}/${fromEnquiryDate!.year}"
                  : "",
            );
            final toController = TextEditingController(
              text: toEnquiryDate != null
                  ? "${toEnquiryDate!.day.toString().padLeft(2, '0')}/${toEnquiryDate!.month.toString().padLeft(2, '0')}/${toEnquiryDate!.year}"
                  : "",
            );

            DateTime? pickedFrom;
            DateTime? pickedTo;

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Select Date Range",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isManual ? Icons.calendar_today : Icons.edit,
                      color: Colors.blue,
                    ),
                    onPressed: () => setState(() => isManual = !isManual),
                  ),
                ],
              ),
              content: SizedBox(
                height: 350,
                width: 350,
                child: isManual
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 10),
                          TextField(
                            controller: fromController,
                            keyboardType: TextInputType.datetime,
                            decoration: InputDecoration(
                              labelText: "From Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          TextField(
                            controller: toController,
                            keyboardType: TextInputType.datetime,
                            decoration: InputDecoration(
                              labelText: "To Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      )
                    : SfDateRangePicker(
                        selectionMode: DateRangePickerSelectionMode.range,
                        onSelectionChanged:
                            (DateRangePickerSelectionChangedArgs args) {
                          if (args.value is PickerDateRange) {
                            pickedFrom =
                                (args.value as PickerDateRange).startDate;
                            pickedTo = (args.value as PickerDateRange).endDate;
                          }
                        },
                        initialSelectedRange: PickerDateRange(
                          fromEnquiryDate,
                          toEnquiryDate,
                        ),
                        maxDate: DateTime.now(),
                        headerStyle: DateRangePickerHeaderStyle(
                          textStyle: GoogleFonts.inter(
                            color: black1111,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        monthViewSettings:
                            const DateRangePickerMonthViewSettings(
                          firstDayOfWeek: 1,
                        ),
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    fromEnquiryDate = null;
                    toEnquiryDate = null;
                    notifyListeners();

                    if (fetchEnquiries) {
                      fetchNewEnquiriesFromBigQuery(
                        queryText: searchController.text,
                        fromDate: fromEnquiryDate,
                        toDate: toEnquiryDate,
                        regionQuery: selectedCityRegion,
                        addedByType: selectedEnquiryBy,
                        salesExecutive: selectedExecutive,
                        statusQuery: 'All',
                      );
                    }

                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Clear",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                TextButton(
                  onPressed: () async {
                    DateTime? start;
                    DateTime? end;

                    if (isManual) {
                      try {
                        List<String> d1 = fromController.text.split('/');
                        List<String> d2 = toController.text.split('/');

                        if (d1.length == 3 && d2.length == 3) {
                          start = DateTime(
                            int.parse(d1[2]),
                            int.parse(d1[1]),
                            int.parse(d1[0]),
                          );
                          end = DateTime(
                            int.parse(d2[2]),
                            int.parse(d2[1]),
                            int.parse(d2[0]),
                            23,
                            59,
                            59,
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text("Invalid date format! Use DD/MM/YYYY"),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return;
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text("Invalid date format! Use DD/MM/YYYY"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                    } else {
                      start = pickedFrom;
                      end = pickedTo ?? pickedFrom;
                      if (start != null) {
                        start = DateTime(start.year, start.month, start.day);
                      }
                      if (end != null) {
                        end =
                            DateTime(end.year, end.month, end.day, 23, 59, 59);
                      }
                    }

                    if (start != null && end != null) {
                      fromEnquiryDate = start;
                      toEnquiryDate = end;
                      notifyListeners();

                      if (fetchEnquiries) {
                        fetchNewEnquiriesFromBigQuery(
                          queryText: searchController.text,
                          fromDate: fromEnquiryDate,
                          toDate: toEnquiryDate,
                          regionQuery: selectedCityRegion,
                          addedByType: selectedEnquiryBy,
                          salesExecutive: selectedExecutive,
                          statusQuery: 'All',
                        );
                      }
                    }

                    Navigator.pop(context);
                  },
                  child: const Text(
                    "OK",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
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
    _isLoggedOut = true; // Mark as logged out on dispose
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

  List<RouteModel> availableRoutes = [];

  bool routesLoading = false;

  void toggleRoutesLoading(bool value) {
    routesLoading = value;
    notifyListeners();
  }

  Future<void> getRoutesByRegionCCForRoute(
      BuildContext context, String region) async {
        final session = FirestoreLogger.I.startSession(
          functionName: 'getRoutesByRegionCCForRoute',
        );
    try {
      toggleRoutesLoading(true);
      print("Fetching routes for region: $region");
      print("1111111111111111111111111111111");
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          .where("REGION_NAME", isEqualTo: region) // Use region, not regionName
          .get();
          session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      print("Found ${querySnapshot.docs.length} routes for region $region");

      List<RouteModel> routes = [];
      for (var doc in querySnapshot.docs) {
        routes
            .add(RouteModel.fromFirestore(doc.data() as Map<String, dynamic>));
      }
      availableRoutes = routes;

      print(availableRoutes.map((e) => e.routeNo));
      print("availableRoutes.map((e) => e.routeNo)");
      // return routes;
      toggleRoutesLoading(false);
      notifyListeners();
    } catch (e) {
      print("Error fetching routes by region: $e");
    } finally{
      session.end();
    }
    notifyListeners();
  }

  String _selectedBuildingRegion = '';

  String get selectedBuildingRegion => _selectedBuildingRegion;

  void updateBuildingRegion(String newRegion) {
    _selectedBuildingRegion = newRegion;
    regionController.text = newRegion;
    _routeNo = '';
    _routeID = '';
    _selectedLocations = '';
    _selectedLocations = '';
    notifyListeners();
  }

  String _routeNo = "";

  String get routeNo => _routeNo;
  String _routeID = "";

  String get routeID => _routeID;

  void setRoute(String route, routeId) {
    _routeNo = route;
    _routeID = routeId;
    routeController.text = route;

    print("🟢 Route Set: $_routeNo ($_routeID)");
    notifyListeners();
  }

  String? _selectedRoutes; // Store selected route

  String? get selectedRoutes => _selectedRoutes;

  void setRouteSelection(String selection) {
    routeController.text = selection;
    notifyListeners();

    updateSelectedRoutes(selection);
    print("Set route selection1111111111:$selection");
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

  void updateSelectedLocations(String selection) {
    _selectedLocations = selection;

    if (locationController.text != selection) {
      locationController.text = selection;
    }
    notifyListeners();

    print("Set location selection: $selection");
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

  List<String> availableLoc = [];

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

  List<BuildingModel> buildingsList = [];
  List<BuildingModel> filteredBuildingsList = [];

  // List<BuildingModel> availablenames = [];

  Future<List<BuildingModel>> getBuldingNameByLocationCCForNew(
      String region, String route, String location) async {
    try {
      // print("jjjjjjjjjjddj region $region    route $route    location $location");
      print(region);
      print(route);
      print(location);
      print("dhdjvdshuhbfvhu");
      filteredBuildingsList.clear();
      buildingsList.clear();
      final QuerySnapshot querySnapshot = await db
          .collection("BUILDINGS")
          .where("REGION", isEqualTo: region)
          .where("ROUTE_NUMBER", isEqualTo: route)
          .where("LOCATION", isEqualTo: location)
          .get();
      if (querySnapshot.docs.isNotEmpty) {
        print("vlaue inddddddddd");
        buildingsList = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          // Safe conversion for latitude and longitude
          double latitude = 0.0;
          double longitude = 0.0;

          if (data["LATITUDE"] != null) {
            if (data["LATITUDE"] is num) {
              latitude = (data["LATITUDE"] as num).toDouble();
            } else if (data["LATITUDE"] is String) {
              latitude = double.tryParse(data["LATITUDE"]) ?? 0.0;
            }
          }

          if (data["LONGITUDE"] != null) {
            if (data["LONGITUDE"] is num) {
              longitude = (data["LONGITUDE"] as num).toDouble();
            } else if (data["LONGITUDE"] is String) {
              longitude = double.tryParse(data["LONGITUDE"]) ?? 0.0;
            }
          }

          return BuildingModel(
            data["BUILDING_ID"] ?? "",
            data["BUILDING_NAME"] ?? "",
            data["BUILDING_NUMBER"] ?? "",
            data["ROUTE_NUMBER"] ?? "",
            data["BUILDING_LOCATION"] ?? "",
            data["LOCATION"] ?? "",
            data["DELIVERY_DAY"] is List
                ? data["DELIVERY_DAY"]
                : (data["DELIVERY_DAY"] != null
                    ? [data["DELIVERY_DAY"].toString()]
                    : []),
            data["REGION"] ?? "",
            data["REGION_ID"] ?? "",
            latitude,
            longitude,
            data["SECTION"] ?? "",
          );
        }).toList();
        filteredBuildingsList = buildingsList;
        debugPrint(
            "fetching buildings length: ${filteredBuildingsList.length}");

        notifyListeners();
        return buildingsList;
      } else {
        filteredBuildingsList.clear();
        buildingsList.clear();
        return [];
      }
    } catch (error) {
      debugPrint("Error fetching buildings: $error");
      return buildingsList;
    }
  }

  String _buildingName = "";

  String get buildingName => _buildingName;

  void setBuildingNAme(BuildingModel building) {
    _buildingName = building.buildingName;
    buildingNumbersController.text = building.buildingNumber;
    notifyListeners();
  }

  String? _selectedBuildingName;

  String? get selectedBuildingName => _selectedBuildingName;

  void setBuildingNameSelection(String selection) {
    buildingNamesController.text = selection;
    _selectedBuildingName = selection;
    notifyListeners();
    updateSelectedBuildingName(selection);
    print("Set Building name selection:$selection");
  }

  void updateSelectedBuildingName(String selection) {
    _selectedBuildingName = selection;

    if (buildingNamesController.text != selection) {
      buildingNamesController.text = selection;
    }
    notifyListeners();

    print("Set Building name  selection: $selection");
  }

  String _sectionNo = "";

  String? get sectionNo => _sectionNo;

  void setSectionNo(String selectedSection) {
    _sectionNo = selectedSection;
    notifyListeners();
  }

  Map<String, String> _buildingIdMap = {};
  String _buildingId = "";

  String get buildingId => _buildingId;

  Map<String, String> get buildingIdMap => _buildingIdMap;

  void setBuildingId(String id) {
    _buildingId = id;
    notifyListeners();
  }

  void clearRegionValues() {
    mainRoadController.clear();
    buildingNamesController.clear();
    buildingNumbersController.clear();
    buildingsList.clear();
    availableLoc.clear();
    locationController.clear();
    floorController.clear();
    routeController.clear();
    _routeID = '';
    _routeNo = '';
    _selectedBuildingName = '';
    _selectedLocations = '';
    _buildingName = '';
    _selectedRoutes = '';
    _buildingId = '';
    roomNumberController.clear();
    buildingLocationController.clear();
    streetNameController.clear();
    landmarkController.clear();
    notifyListeners();
  }

  void clearRouteValues() {
    mainRoadController.clear();
    buildingNamesController.clear();
    buildingNumbersController.clear();
    buildingsList.clear();
    availableLoc.clear();
    locationController.clear();
    floorController.clear();
    _selectedBuildingName = '';
    _selectedLocations = '';
    _buildingName = '';
    _buildingId = '';
    roomNumberController.clear();
    buildingLocationController.clear();
    streetNameController.clear();
    landmarkController.clear();
    notifyListeners();
  }
}

class AdminProviderTwo with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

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

  void markAsLoggedOut() {
    allProducts.clear();
    notifyListeners();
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

  /// store report

  DateTime? fromDateCurrentReportInventoryIn;
  DateTime? fromDateCurrentReportInventoryOut;
  DateTime? toDateCurrentReportInventoryIn;
  DateTime? toDateCurrentReportInventoryOut;
  String? selectedRouteForCurrentReport;

  void clearDateFiltersCurrentReportRoute() {
    fromDateCurrentReportRoute = null;
    toDateCurrentReportRoute = null;
    notifyListeners();
  }

  void clearDateFiltersCurrentReportWareHouse() {
    fromDateCurrentReportWareHouse = null;
    toDateCurrentReportWareHouse = null;
    notifyListeners();
  }

  void clearAllTransferDateFilters() {
    transferAlReporFromDate = null;
    transferAlReporToDate = null;
    notifyListeners();
  }

  String _selected = '';

  String get selected => _selected;
  TextEditingController routeController = TextEditingController();
  void setFromDateCurrentReport(DateTime? date) {
    fromDateCurrentReportInventoryIn = date;
    notifyListeners();
  }

// in out...
  void setFromDateCurrentReportInventoryOut(DateTime? date) {
    fromDateCurrentReportInventoryOut = date;
    notifyListeners();
  }

  void setToDateCurrentReportInventoryOut(DateTime? date) {
    toDateCurrentReportInventoryOut = date;
    notifyListeners();
  }

  void setToDateCurrentReportInventoryIn(DateTime? date) {
    toDateCurrentReportInventoryIn = date;
    notifyListeners();
  }

  String _selectedRoute = '';
  bool _isRouteSelected = false;
  Map<String, String> _routeIdMap = {};
  List<String> assignedRoutes = [];

  Future<void> loadRoutesForRegion() async {
    assignedRoutes = await getRouteNumbersByRegion();

    if (assignedRoutes.isEmpty) {
      assignedRoutes = ['No routes found for your region'];
    }

    notifyListeners();
  }

  String get selectedForStock => _selected;

// for home screen routes ...
  Future<List<String>> getRouteNumbersByRegion() async {
    try {
      final QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("ROUTES")
          // .where("REGION_NAME", isEqualTo: regionName)
          .get();

      print("Found ${querySnapshot.docs.length} routes for region ");

      List<String> routes = [];
      for (var doc in querySnapshot.docs) {
        String routeNo = doc['ROUTE_NO'] ?? "";
        routes.add(routeNo);
      }
      return routes;
    } catch (e) {
      print("Error fetching routes by region: $e");
      return [];
    }
  }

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

  void applyAllFilters() {
    String currentFilter = selectedFilter;
    DateTime? fromDateFilter = fromDate;
    DateTime? toDateFilter = toDate;

    if (currentFilter == 'Inventory In') {
      String? productIdFilter = selectedProductInventoryIn;
      DateTime? fromDateFilter = fromDateCurrentReportInventoryIn;
      DateTime? toDateFilter = toDateCurrentReportInventoryIn;
      getInventoryInOutReports('Inventory In',
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'Inventory Out') {
      String? productIdFilter = selectedProductInventoryOut;
      DateTime? fromDateFilter = fromDateCurrentReportInventoryOut;
      DateTime? toDateFilter = toDateCurrentReportInventoryOut;

      getInventoryInOutReports('Inventory Out',
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'Route') {
      String? productIdFilter = selectedRouteProduct;
      getRouteTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'SalesExecutive') {
      String? productIdFilter = selectedSalesExecutiveProduct;
      getExecutiveTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'Warehouse') {
      String? productIdFilter = selectedWarehouseProduct;
      DateTime? fromDateFilter = fromDateCurrentReportWareHouse;
      DateTime? toDateFilter = toDateCurrentReportWareHouse;
      getWareHouseTransferReports(
          productId: productIdFilter,
          fromDate: fromDateFilter,
          toDate: toDateFilter);
    } else if (currentFilter == 'All') {
      getInventoryInOutReports('Inventory In',
          fromDate: fromDateFilter, toDate: toDateFilter);
      getInventoryInOutReports('Inventory Out',
          fromDate: fromDateFilter, toDate: toDateFilter);
    }
  }

  void setFromDateCurrentReportWareHouse(DateTime? date) {
    fromDateCurrentReportWareHouse = date;
    notifyListeners();
  }

  void setToDateCurrentReportWareHouse(DateTime? date) {
    toDateCurrentReportWareHouse = date;
    notifyListeners();
  }

  // executive ....

  void setFromDateExecutiveReport(DateTime? date) {
    fromDateExecutiveReport = date;
    notifyListeners();
  }

  void setToDateExecutiveReport(DateTime? date) {
    toDateExecutiveReport = date;
    notifyListeners();
  }

  // route....
  void setFromDateCurrentReportRoute(DateTime? date) {
    fromDateCurrentReportRoute = date;
    notifyListeners();
  }

  void setToDateCurrentReportRoute(DateTime? date) {
    toDateCurrentReportRoute = date;
    notifyListeners();
  }

  void setAllTransferFromDate(DateTime? date) {
    transferAlReporFromDate = date;
    notifyListeners();
  }

  bool _isLoading = false;

  bool get isLoading => _isLoading;
  StaffDetailsClass? currentStaffDetails;

  Future<void> fetchSalesExecutives() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSalesExecutives',
    );
    try {
      _isLoading = true;
      notifyListeners();

      salesExecutiveNames.clear();
      salesExecutiveIds.clear();

      final regionFilter = (selectedRegionId != null &&
              selectedRegionId != "All" &&
              selectedRegionId != "Region" &&
              selectedRegionId!.trim().isNotEmpty)
          ? selectedRegionId!.trim()
          : '';

      final uri = Uri.parse('$backendUrl/api/admin/search-staff-bigquery');
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'queryText': '',
          'staffRegion': regionFilter,
          'staffJobRole': 'Sales Executive',
          'status': '',
          'routeNumber': '',
          'page': 0,
          'pageSize': 5000,
        }),
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        if (decoded['success'] == true) {
          final rawList = (decoded['data'] as List<dynamic>?) ?? [];
          for (var item in rawList) {
            final data = Map<String, dynamic>.from(item as Map);
            final staffName =
                (data['STAFF_NAME'] ?? data['staffName'] ?? '').toString().trim();
            final staffId =
                (data['STAFF_ID'] ?? data['staffId'] ?? data['id'] ?? '').toString();
            if (staffName.isNotEmpty) {
              salesExecutiveNames.add(staffName);
              salesExecutiveIds.add(staffId);
            }
          }
          debugPrint(
              "✅ fetchSalesExecutives (BigQuery) loaded ${salesExecutiveNames.length} executives (region: ${regionFilter.isEmpty ? 'ALL' : regionFilter})");
        }
      } else {
        debugPrint(
            "❌ fetchSalesExecutives BigQuery HTTP ${response.statusCode}: ${response.body}");
      }
    } catch (e) {
      print("Error fetching sales executives: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
      session.end();
    }
  }

  String selectedExecutive = '';
  void setAllTransferToDate(DateTime? date) {
    transferAlReporToDate = date;
    if (transferAlReporFromDate != null && transferAlReporToDate != null) {
      print(' printsssss here ');
      allStoretransferWithDateFilter();
    }
    notifyListeners();
  }

  List<String> salesExecutiveNames = [];
  String selectedExecutiveId = '';
  List<String> salesExecutiveIds = [];
  void applyExecutiveReportFilters() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');

    List<List<String>> filteredRows = List.from(executiveRow);
    int originalCount = filteredRows.length;

    if (selectedExecutiveForCurrentReport != null &&
        selectedExecutiveForCurrentReport!.isNotEmpty) {
      filteredRows = filteredRows.where((row) {
        if (row.length > 2) {
          String executiveInRow = row[2].toString().toLowerCase();
          String selectedExecutive =
              selectedExecutiveForCurrentReport!.toLowerCase();
          bool matches = executiveInRow.contains(selectedExecutive);
          return matches;
        }
        return false;
      }).toList();
    }
    if (fromDateExecutiveReport != null && toDateExecutiveReport != null) {
      final fromDate = DateTime(fromDateExecutiveReport!.year,
          fromDateExecutiveReport!.month, fromDateExecutiveReport!.day);

      final toDate = DateTime(toDateExecutiveReport!.year,
          toDateExecutiveReport!.month, toDateExecutiveReport!.day, 23, 59, 59);

      filteredRows = filteredRows.where((row) {
        if (row.isEmpty || row[0].isEmpty) return false;

        try {
          final dateParts = row[0].split('/');
          if (dateParts.length == 3) {
            final year = int.tryParse(dateParts[0]);
            final month = int.tryParse(dateParts[1]);
            final day = int.tryParse(dateParts[2]);

            if (year != null && month != null && day != null) {
              final rowDate = DateTime(year, month, day);

              bool isInRange = (rowDate.isAtSameMomentAs(fromDate) ||
                      rowDate.isAfter(fromDate)) &&
                  (rowDate.isAtSameMomentAs(toDate) ||
                      rowDate.isBefore(toDate));
              return isInRange;
            }
          }
        } catch (e) {
          print("Error parsing date: $e for row: ${row[0]}");
        }
        return false;
      }).toList();
    }
    if (selectedSalesExecutiveProduct != null &&
        selectedSalesExecutiveProduct!.isNotEmpty &&
        selectedSalesExecutiveProduct != 'All') {
      String productId = selectedSalesExecutiveProduct!;

      String? productName;
      for (var product in allProducts) {
        if (product.productId == productId) {
          productName = product.productName;
          break;
        }
      }

      if (productName != null) {
        bool isFiveGallonBottleProduct =
            productName.toLowerCase().contains("five gallon") ||
                productName.toLowerCase().contains("5 gallon") ||
                productName.toLowerCase().contains("5-gallon");
        bool isFilledBottle = productName.toLowerCase().contains("filled");
        bool isEmptyBottle = productName.toLowerCase().contains("empty");
        if (isFiveGallonBottleProduct) {
          filteredRows = filteredRows.where((row) {
            if (row.length > 4) {
              String productNameInRow = row[4].toLowerCase();

              if (isFilledBottle) {
                return productNameInRow.contains('filled') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              } else if (isEmptyBottle) {
                return productNameInRow.contains('empty') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              }
            }
            return false;
          }).toList();
        } else {
          filteredRows = filteredRows.where((row) {
            if (row.length > 4) {
              String productNameInRow = row[4];
              return productNameInRow.toLowerCase() ==
                  productName!.toLowerCase();
            }
            return false;
          }).toList();
        }
      }
    }

    this.filteredExecutiveRows = filteredRows;
    notifyListeners();
  }

  Future<void> calculateTotalPages({String? regionId}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'calculateTotalPages',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');
    String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;

    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      Query query = await db
          // final countSnapshot = await db
          .collection('STOCK_TRANSFER')
          // .where('ADDED_BY_TYPE', whereIn: ["Store Manager", 'Store Operator'])
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate);
      // .where('REGION_ID', isEqualTo: staffRegionId)
      // .count()
      // .get();
      if (filterRegionId != null && filterRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: filterRegionId);
      }

      final countSnapshot = await query.count().get();
      session.trackRead('STOCK_TRANSFER', 'query', 1);

      int? totalDocs = countSnapshot.count;
      totalPageStoremanager = (totalDocs! / perPageLimit).ceil();

      // print('Total documents: $totalDocs → Total pages: $totalPageStoremanager');
      notifyListeners();
    } catch (e) {
      print('Error getting document count: $e');
    }finally{
      session.end();
    }
  }

  /// get routes ...
  Future<void> getRoutes(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRoutes',
    );
    try {
      // print("Clicked getRoutes()");
      // print("REGION ID USED: $regionId");

      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          // .where('REGION_ID', isEqualTo: regionId)
          .get();
          session.trackRead('ROUTES', 'query', querySnapshot.docs.length);

      // print("ROUTES QUERY DOCUMENTS COUNT: ${querySnapshot.docs.length}");

      assignedRoutes.clear();
      assignedRoutes.clear();

      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String routeName = data['ROUTE_NO']?.toString() ?? '';

        if (routeName.isNotEmpty) {
          assignedRoutes.add(routeName);
          _routeIdMap[routeName] = doc.id;
        }
      }
      //
      // print("Assigned Routes List: $assignedRoutes");

      notifyListeners();
    } catch (e) {
      print('Error fetching routes from Firebase: $e');
      assignedRoutes = ['Error loading routes'];
      notifyListeners();
    } finally {
      session.end();
    }
  }

  String get selectedRouteId {
    if (selectedRoute.isNotEmpty && _routeIdMap.containsKey(selectedRoute)) {
      String routeId = _routeIdMap[selectedRoute] ?? '';
      print("Selected Route: $selectedRoute, Route ID: $routeId");
      return routeId;
    }
    print("Route ID not found for: $selectedRoute");
    return '';
  }

  String get selectedRoute => _selectedRoute;

  bool get isRouteSelected => _isRouteSelected;

  void setSelectedRoute(
    String route,
  ) {
    _selectedRoute = route;
    _isRouteSelected = true;
    notifyListeners();
  }

  String _selectedRouteId = '';
  String get selectedRouteIdd => _selectedRouteId;
  void setSelectedRouteId(String routeId) {
    _selectedRouteId = routeId;
    notifyListeners();
  }

  void selectType(String value) {
    _selected = value;
    selectedRouteForCurrentReport = value;
    _isRouteSelected = true;
    _selectedRoute = value;
    notifyListeners();
  }

  void applyRouteReportFilters() async {
    print("Starting route report filtering process...");
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');

    List<List<String>> filteredRows = List.from(routeRows);
    int originalCount = filteredRows.length;
    if (selectedRouteForCurrentReport != null &&
        selectedRouteForCurrentReport!.isNotEmpty) {
      for (int i = 0; i < filteredRows.length && i < 3; i++) {
        // print("Row $i: ${filteredRows[i]}");
      }

      filteredRows = filteredRows.where((row) {
        if (row.length > 2) {
          String routeInRow = row[2].toString().toLowerCase();
          String selectedRoute = selectedRouteForCurrentReport!.toLowerCase();

          bool matches = routeInRow.contains(selectedRoute);
          return matches;
        }
        return false;
      }).toList();

      // print("DEBUG: After route filtering: ${filteredRows.length} rows");
    }

    // if (fromDateCurrentReportRoute != null &&
    //     toDateCurrentReportRoute != null) {
    // }

    if (selectedRouteProduct != null && selectedRouteProduct!.isNotEmpty && selectedRouteProduct != 'All') {
      String productId = selectedRouteProduct!;

      print("DEBUG: Applying product filter for ID: $productId");
      String? productName;
      for (var product in allProducts) {
        if (product.productId == productId) {
          productName = product.productName;
          break;
        }
      }

      if (productName != null) {
        // print("DEBUG: Product name found: $productName");

        bool isFiveGallonBottleProduct =
            productName.toLowerCase().contains("five gallon") ||
                productName.toLowerCase().contains("5 gallon");
        bool isFilledBottle = productName.toLowerCase().contains("filled");
        bool isEmptyBottle = productName.toLowerCase().contains("empty");

        // print("DEBUG: isFiveGallon: $isFiveGallonBottleProduct, isFilledBottle: $isFilledBottle, isEmptyBottle: $isEmptyBottle");

        if (isFiveGallonBottleProduct) {
          // Five gallon bottle filtering
          filteredRows = filteredRows.where((row) {
            if (row.length > 4) {
              String productNameInRow = row[4].toLowerCase();

              if (isFilledBottle) {
                return productNameInRow.contains('filled') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              } else if (isEmptyBottle) {
                return productNameInRow.contains('empty') &&
                    (productNameInRow.contains('gallon') ||
                        productNameInRow.contains('5'));
              }
            }
            return false;
          }).toList();
        } else {
          filteredRows = filteredRows.where((row) {
            if (row.length > 4) {
              String productNameInRow = row[4];
              return productNameInRow.toLowerCase() ==
                  productName!.toLowerCase();
            }
            return false;
          }).toList();
        }

        // print("DEBUG: After product filtering: ${filteredRows.length} rows");
      }
    }

    filteredRouteRows = filteredRows;
    notifyListeners();
  }

  void setSelectedRouteForCurrentReport(String route) {
    selectedRouteForCurrentReport = route;
    applyRouteReportFilters();
    notifyListeners();
  }

  void clearRouteSelection() {
    selectedRouteForCurrentReport = null;
    notifyListeners();
  }

  List<UnitModel> _productionUnits = [];
  List<UnitModel> get productionUnits => _productionUnits;

  String? selectedProductionUnitInventoryIn;
  String? selectedProductionUnitInventoryOut;
  void setSelectedProductionUnitInventoryIn(String? unitId) {
    selectedProductionUnitInventoryIn = unitId;
    notifyListeners();
  }

  void setSelectedProductionUnitInventoryOut(String? unitId) {
    selectedProductionUnitInventoryOut = unitId;
    notifyListeners();
  }

// 4. Clear production unit selection
  void clearProductionUnitSelection() {
    selectedProductionUnitInventoryIn = null;
    selectedProductionUnitInventoryOut = null;
    notifyListeners();
  }

  Future<void> fetchProductionUnits() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchProductionUnits',
    );
    try {
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection("PRODUCTION_UNIT").get();
          session.trackRead('PRODUCTION_UNIT', 'query', 1);

      _productionUnits = snapshot.docs
          .map((doc) => UnitModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      notifyListeners();
    } catch (e) {
      print("Error fetching production units: $e");
    } finally {
      session.end();
    }
  }

  // for report product dropdown .........
  List<List<String>> filteredExecutiveRows = [];

  String? selectedExecutiveForCurrentReport;

  void setSelectedForCurrentExecutiveReport(String executive) {
    selectedExecutiveForCurrentReport = executive;
    notifyListeners();
  }

  // Inventory In
  String? selectedProductInventoryIn;

  void setSelectedProductInventoryIn(String productId) {
    selectedProductInventoryIn = productId;
    notifyListeners();
  }

  // Inventory Out
  String? selectedProductInventoryOut;

  void setSelectedProductInventoryOut(String productId) {
    selectedProductInventoryOut = productId;
    notifyListeners();
  }

  String? selectedRouteProduct;

  void setSelectedRouteProduct(String productId) {
    selectedRouteProduct = productId;
    notifyListeners();
  }

  // Sales Executive
  String? selectedSalesExecutiveProduct;

  void setSelectedSalesExecutiveProduct(String productId) {
    selectedSalesExecutiveProduct = productId;
    notifyListeners();
  }

  // Warehouse
  String? selectedWarehouseProduct;

  void setSelectedWarehouseProduct(String productId) {
    selectedWarehouseProduct = productId;
    notifyListeners();
  }

  String? selectedProductAllTransfer;

  void setSelectedAllTransfer(String productId) {
    selectedProductAllTransfer = productId;
    notifyListeners();
  }

  DateTime? fromDateExecutiveReport;
  DateTime? toDateExecutiveReport;
  DateTime? fromDateCurrentReportWareHouse;
  DateTime? fromDateCurrentReportRoute;
  DateTime? toDateCurrentReportWareHouse;
  DateTime? toDateCurrentReportRoute;

  void clearDateFiltersExecutiveReport() {
    fromDateExecutiveReport = null;
    toDateExecutiveReport = null;
    notifyListeners();
  }

  void clearDate() {
    fromDateExecutiveReport = null;
    toDateExecutiveReport = null;
    fromDateCurrentReportRoute = null;
    toDateCurrentReportRoute = null;
    notifyListeners();
  }

  void clearDropdownSelection() {
    selectedProductInventoryIn = null;
    selectedProductInventoryOut = null;
    selectedRouteProduct = null;
    selectedSalesExecutiveProduct = null;
    selectedWarehouseProduct = null;
    selectedProductAllTransfer = null;
    notifyListeners();
  }

  void clearDateFiltersCurrentReportInventoryIn() {
    fromDateCurrentReportInventoryIn = null;
    toDateCurrentReportInventoryIn = null;
    notifyListeners();
  }

  void clearDateFiltersCurrentReportInventoryOut() {
    fromDateCurrentReportInventoryOut = null;
    toDateCurrentReportInventoryOut = null;
    notifyListeners();
  }

  var outputTimeFormate = DateFormat("h:mm a");
  List<List<String>> allRows = [];
  List<AllStoreDetailModel> allStoreTransferList = [];
  DocumentSnapshot? lastDocument;
  bool hasMore = true;
  bool loaderBool = false;
  List<DocumentSnapshot> pageSnapshots = [];
  List<ProductClass> allProducts = [];

  // Future<void> getAllProductsForCurrentReport() async {
  //   try {
  //     allProducts.clear();
  //     var productData =
  //         await FirebaseFirestore.instance.collection("PRODUCTS").get();
  //
  //     if (productData.docs.isNotEmpty) {
  //       for (var doc in productData.docs) {
  //         Map<String, dynamic> productMap = doc.data();
  //         ProductClass product = ProductClass(
  //           productMap['PRODUCT_ID'] ?? '',
  //           productMap["DOC_ID"] ?? "",
  //           productMap['PRODUCT_NAME'] ?? '',
  //           productMap['PRODUCT_CATEGORY_NAME'] ?? '',
  //           productMap['PRODUCT_CATEGORY_ID'] ?? '',
  //           productMap['PRODUCT_IMAGE'] ?? '',
  //           productMap['PRODUCT_DESCRIPTION'] ?? '',
  //           productMap['ADDED_BY'] ?? '',
  //           productMap['ADDED_BY_NAME'] ?? '',
  //           productMap['ADDED_TIME'] != null
  //               ? (productMap['ADDED_TIME'] as Timestamp).toDate()
  //               : DateTime.now(),
  //           {},
  //         );
  //
  //         allProducts.add(product);
  //       }
  //     }
  //     notifyListeners();
  //   } catch (error) {
  //     print("Error fetching products: $error");
  //   }
  // }
  Future<void> getAllProductsForCurrentReport() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getAllProductsForCurrentReport',
    );
    if (allProducts.isNotEmpty) return;
    try {
      allProducts.clear();

      // Fetch Products
      var productData =
          await FirebaseFirestore.instance.collection("PRODUCTS").get();
          session.trackRead('PRODUCTS', 'query', productData.docs.length);

      if (productData.docs.isNotEmpty) {
        for (var doc in productData.docs) {
          Map<String, dynamic> productMap = doc.data();
          ProductClass product = ProductClass(
            productMap['PRODUCT_ID'] ?? '',
            productMap["DOC_ID"] ?? "",
            productMap['PRODUCT_NAME'] ?? '',
            productMap['PRODUCT_CATEGORY_NAME'] ?? '',
            productMap['PRODUCT_CATEGORY_ID'] ?? '',
            productMap['PRODUCT_IMAGE'] ?? '',
            productMap['PRODUCT_DESCRIPTION'] ?? '',
            productMap['ADDED_BY'] ?? '',
            productMap['ADDED_BY_NAME'] ?? '',
            productMap['ADDED_TIME'] != null
                ? (productMap['ADDED_TIME'] as Timestamp).toDate()
                : DateTime.now(),
            {},
          );
          allProducts.add(product);
        }
      }

      // Fetch Coupons and add into allProducts
      var couponData =
          await FirebaseFirestore.instance.collection("COUPONS").get();
          session.trackRead('PRODUCTS', 'query', couponData.docs.length);

      if (couponData.docs.isNotEmpty) {
        for (var doc in couponData.docs) {
          Map<String, dynamic> couponMap = doc.data();
          ProductClass coupon = ProductClass(
            couponMap['COUPON_ID'] ?? '', // productId
            doc.id, // docId
            couponMap['NAME'] ?? '', // productName
            'Coupon', // categoryName
            '', // categoryId
            couponMap['COUPON_IMAGE'] ?? '', // productImage
            couponMap['DESCRIPTION'] ?? '', // productDescription
            couponMap['ADDED_BY'] ?? '', // addedBy
            couponMap['ADDED_BY_NAME'] ?? '', // addedByName
            couponMap['ADDED_TIME'] != null
                ? (couponMap['ADDED_TIME'] as Timestamp).toDate()
                : DateTime.now(),
            {},
          );
          allProducts.add(coupon);
        }
      }

      notifyListeners();
    } catch (error) {
      print("Error fetching products/coupons: $error");
    } finally {
      session.end();
    }
  }

  Future<void> fetchAllStoreTransferReport({
    bool isNextPage = false,
    bool isJump = false,
    DateTime? fromDate,
    DateTime? toDate,
    String? productId,
    String? regionId,
  }) async {
    if (loaderBool || !hasMore) return;
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllStoreTransferReport',
    );

    loaderBool = true;
    int serialNumber = 1;

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');
    String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;
    print("regionId" + regionId.toString());

    DateTime day = DateTime.now();
    DateTime queryFromDate;
    DateTime queryToDate;

    if (fromDate != null) {
      queryFromDate = DateTime(fromDate.year, fromDate.month, fromDate.day);
    } else {
      queryFromDate = DateTime(day.year, day.month, day.day);
    }

    if (toDate != null) {
      queryToDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
    } else if (fromDate == null) {
      queryToDate = DateTime(day.year, day.month, day.day, 23, 59, 59);
    } else {
      queryToDate =
          DateTime(fromDate.year, fromDate.month, fromDate.day, 23, 59, 59);
    }

    if (productId != null && !isNextPage && !isJump) {
      allStoreTransferList.clear();
      allRows.clear();
    }

    Query query = db
        .collection('STOCK_TRANSFER')
        // .where('REGION_ID', isEqualTo: staffRegionId)
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate);
    if (filterRegionId != null && filterRegionId != 'All') {
      query = query.where('REGION_ID', isEqualTo: filterRegionId);
    }

    query = query.orderBy('ADDED_DATE', descending: true).limit(5);

    // .orderBy('ADDED_DATE', descending: true)
    // .limit(5);

    if ((isNextPage || isJump) && lastDocument != null) {
      query = query.startAfterDocument(lastDocument!);
    }

    Query inventoryQuery = db
        .collection('STOCK_TRANSFER')
        // .where('REGION_ID', isEqualTo: staffRegionId)
        .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
        .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
        .where('INVENTORY_STATUS',
            whereIn: ["Inventory In", 'Inventory Out', "OUT"]);
    if (filterRegionId != null && filterRegionId != 'All') {
      inventoryQuery =
          inventoryQuery.where('REGION_ID', isEqualTo: filterRegionId);
    }

    inventoryQuery =
        inventoryQuery.orderBy('ADDED_DATE', descending: true).limit(5);
    // .orderBy('ADDED_DATE', descending: true)
    // .limit(5);

    if ((isNextPage || isJump) && lastDocument != null) {
      inventoryQuery = inventoryQuery.startAfterDocument(lastDocument!);
    }

    try {
      final snapshot = await query.get();
      final docs = snapshot.docs;
      session.trackRead('STOCK_TRANSFER', 'query', docs.length);

      final inventorySnapshot = await inventoryQuery.get();
      final inventoryDocs = inventorySnapshot.docs;
      session.trackRead('STOCK_TRANSFER', 'query', inventoryDocs.length);

      print('${docs.length} documents fetched for product filter');

      if (docs.isNotEmpty) {
        lastDocument = docs.last;
        if (isNextPage) {
          pageSnapshots.add(lastDocument!);
        }
      } else {
        hasMore = false;
      }

      String? selectedProductName;
      bool isFiveGallonBottleProduct = false;
      bool isFilledBottle = false;
      bool isEmptyBottle = false;

      if (productId != null) {
        try {
          final product = allProducts.firstWhere(
            (product) => product.productId == productId,
          );
          selectedProductName = product.productName;

          isFiveGallonBottleProduct =
              selectedProductName.toLowerCase().contains("five gallon") ||
                  selectedProductName.toLowerCase().contains("5 gallon");
          isFilledBottle = selectedProductName.toLowerCase().contains("filled");
          isEmptyBottle = selectedProductName.toLowerCase().contains("empty");
        } catch (e) {
          print('Error finding product: $e');
          selectedProductName = null;
        }
      }

      List<AllStoreDetailModel> tempTransferList = [];
      List<List<String>> tempRows = [];

      for (var element in docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

        DateTime date = dataMap['ADDED_DATE'] != null
            ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        if (emptyBottles > 0) {
          bool shouldAddEmpty = false;

          if (productId == null) {
            shouldAddEmpty = true;
          } else if (isFiveGallonBottleProduct && isEmptyBottle) {
            shouldAddEmpty = true;
          }

          if (shouldAddEmpty) {
            final modelEmpty = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              emptyBottles.toString(),
              '0',
              emptyBottles.toString(),
            );
            tempTransferList.add(modelEmpty);
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '${addedByType} - EMPTY BOTTLES',
              modelEmpty.inventryIn,
              modelEmpty.inventryOut,
              "0"
            ]);
          }
        }

        if (filledBottles > 0) {
          bool shouldAddFilled = false;

          if (productId == null) {
            shouldAddFilled = true;
          } else if (isFiveGallonBottleProduct && isFilledBottle) {
            shouldAddFilled = true;
          }

          if (shouldAddFilled) {
            String inventryIn = '0';
            String inventryOut = '0';

            if (transferType == 'LOADED') {
              inventryIn = filledBottles.toString();
            } else if (transferType == 'UNLOADED') {
              inventryOut = filledBottles.toString();
            }

            final modelFilled = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              inventryIn,
              inventryOut,
              transferType == 'UNLOADED'
                  ? filledBottles.toString()
                  : (-filledBottles).toString(),
            );
            tempTransferList.add(modelFilled);
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '${addedByType} - FILLED BOTTLES',
              modelFilled.inventryIn,
              modelFilled.inventryOut,
              "0"
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAddOtherProduct = false;

              if (productId == null) {
                shouldAddOtherProduct = true;
              } else if (!isFiveGallonBottleProduct &&
                  productIdFromData == productId) {
                shouldAddOtherProduct = true;
              }

              if (shouldAddOtherProduct) {
                final modelOther = AllStoreDetailModel(
                  element.id,
                  date,
                  addedByType,
                  transferType,
                  quantity,
                  '0',
                  quantity,
                );

                tempTransferList.add(modelOther);
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  '${addedByType} - $productName',
                  modelOther.inventryIn,
                  modelOther.inventryOut,
                  "0"
                ]);
              }
            }
          }
        }
      }
      for (var element in inventoryDocs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

        DateTime date = dataMap['ADDED_DATE'] != null
            ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
        String inventoryStatus = dataMap['INVENTORY_STATUS'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        if (emptyBottles > 0) {
          bool shouldAddEmpty = false;

          if (productId == null) {
            shouldAddEmpty = true;
          } else if (isFiveGallonBottleProduct && isEmptyBottle) {
            shouldAddEmpty = true;
          }

          if (shouldAddEmpty) {
            String inventryIn = '0';
            String inventryOut = '0';
            if (inventoryStatus == 'Inventory In') {
              inventryIn = emptyBottles.toString();
            } else if (inventoryStatus == 'Inventory Out' ||
                inventoryStatus == 'OUT') {
              inventryOut = emptyBottles.toString();
            }

            final modelEmpty = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              inventoryStatus,
              inventryIn,
              inventryOut,
              inventoryStatus == 'Inventory In'
                  ? emptyBottles.toString()
                  : (-emptyBottles).toString(),
            );

            tempTransferList.add(modelEmpty);
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '${addedByType} - EMPTY BOTTLES (${inventoryStatus})',
              modelEmpty.inventryIn,
              modelEmpty.inventryOut,
              "0"
            ]);
          }
        }

        if (filledBottles > 0) {
          bool shouldAddFilled = false;

          if (productId == null) {
            shouldAddFilled = true;
          } else if (isFiveGallonBottleProduct && isFilledBottle) {
            shouldAddFilled = true;
          }

          if (shouldAddFilled) {
            String inventryIn = '0';
            String inventryOut = '0';
            if (inventoryStatus == 'Inventory In') {
              inventryIn = filledBottles.toString();
            } else if (inventoryStatus == 'Inventory Out' ||
                inventoryStatus == 'OUT') {
              inventryOut = filledBottles.toString();
            }

            final modelFilled = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              inventoryStatus,
              inventryIn,
              inventryOut,
              inventoryStatus == 'Inventory In'
                  ? filledBottles.toString()
                  : (-filledBottles).toString(),
            );

            tempTransferList.add(modelFilled);
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '${addedByType} - FILLED BOTTLES (${inventoryStatus})',
              modelFilled.inventryIn,
              modelFilled.inventryOut,
              "0"
            ]);
          }
        }
        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAddOtherProduct = false;

              if (productId == null) {
                shouldAddOtherProduct = true;
              } else if (!isFiveGallonBottleProduct &&
                  productIdFromData == productId) {
                shouldAddOtherProduct = true;
              }

              if (shouldAddOtherProduct) {
                String inventryIn = '0';
                String inventryOut = '0';

                if (inventoryStatus == 'Inventory In') {
                  inventryIn = quantity;
                } else if (inventoryStatus == 'Inventory Out' ||
                    inventoryStatus == 'OUT') {
                  inventryOut = quantity;
                }

                final modelOther = AllStoreDetailModel(
                  element.id,
                  date,
                  addedByType,
                  inventoryStatus,
                  inventryIn,
                  inventryOut,
                  inventoryStatus == 'Inventory In'
                      ? quantity
                      : (-int.parse(quantity)).toString(),
                );

                tempTransferList.add(modelOther);
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  '${addedByType} - $productName (${inventoryStatus})',
                  modelOther.inventryIn,
                  modelOther.inventryOut,
                  "0"
                ]);
              }
            }
          }
        }
      }

      if (productId != null) {
        allStoreTransferList = tempTransferList;
        allRows = tempRows;
      } else {
        allStoreTransferList.addAll(tempTransferList);
        allRows.addAll(tempRows);
      }

      print('After filter - allRows length: ${allRows.length}');
      print('Filtered entries for product: $selectedProductName');
      print('Filtered entries for region: $regionId');

      notifyListeners();
    } catch (e) {
      print('Error fetching store transfers: $e');
    } finally {
      loaderBool = false;
      session.end();
    }
  }

  List<RegionModel> _regionsList = [];

  List<RegionModel> get regionsList => _regionsList;

  Future<void> fetchRegions() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchRegions',
    );
    try {
      final QuerySnapshot snapshot = await db
          .collection("REGIONS")
          .orderBy("ADDED_DATE", descending: true)
          .get();
          session.trackRead('REGIONS', 'query', snapshot.docs.length);

      if (snapshot.docs.isNotEmpty) {
        _regionsList.clear();
        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          _regionsList.add(RegionModel(
            doc.id,
            data['REGION_NAME'] ?? '',
            false,
          ));
        }
        notifyListeners();
      }
    } catch (e) {
      print('Error fetching regions: $e');
      _regionsList = [];
      notifyListeners();
    } finally {
      session.end();
    }
  }

  Future<void> applyAllFiltersUniformly() async {
    String currentFilter = selectedFilter;

    // Get all current filter values
    String? regionId = selectedRegionId;
    DateTime? fromDate;
    DateTime? toDate;
    String? productId;
    String? routeId = selectedRouteForCurrentReport;
    String? executiveId = selectedExecutiveForCurrentReport;
    String? productionUnitId; // NEW: Production Unit

    // Get dates based on current filter
    switch (currentFilter) {
      case 'Inventory In':
        fromDate = fromDateCurrentReportInventoryIn;
        toDate = toDateCurrentReportInventoryIn;
        productId = selectedProductInventoryIn;
        productionUnitId = selectedProductionUnitInventoryIn; // NEW
        isFilterChange:
        true;

        break;
      case 'Inventory Out':
        fromDate = fromDateCurrentReportInventoryOut;
        toDate = toDateCurrentReportInventoryOut;
        productId = selectedProductInventoryOut;
        productionUnitId = selectedProductionUnitInventoryOut; // NEW
        isFilterChange:
        true;

        break;
      case 'Route':
        fromDate = fromDateCurrentReportRoute;
        toDate = toDateCurrentReportRoute;
        productId = selectedRouteProduct;
        break;
      case 'SalesExecutive':
        fromDate = fromDateExecutiveReport;
        toDate = toDateExecutiveReport;
        productId = selectedSalesExecutiveProduct;
        break;
      case 'Warehouse':
        fromDate = fromDateCurrentReportWareHouse;
        toDate = toDateCurrentReportWareHouse;
        productId = selectedWarehouseProduct;
        break;
      case 'All':
        fromDate = transferAlReporFromDate;
        toDate = transferAlReporToDate;
        productId = selectedProductAllTransfer;
        break;
    }

    print('=== APPLYING FILTERS ===');
    print('Filter: $currentFilter');
    print('Region: $regionId');
    print('Product: $productId');
    print('Production Unit: $productionUnitId'); // NEW
    print('From Date: $fromDate');
    print('To Date: $toDate');
    print('Route: $routeId');
    print('Executive: $executiveId');

    // Reset to page 1
    // currentPage = 1;
    // currentPageRoute = 1;
    // currentPageExecutive = 1;
    // currentPageWareHouse = 1;
    resetPaginationState();

    // Apply filters based on current tab
    switch (currentFilter) {
      case 'Inventory In':
        await calculateTotalPagesInvetry(
          'Inventory In',
          regionId: regionId,
          productionUnitId: productionUnitId,
          productId: productId, // PASS PRODUCT ID
          fromDate: fromDate,
          toDate: toDate,
        );
        await getInventoryInOutReports(
          'Inventory In',
          regionId: regionId,
          productId: productId,
          fromDate: fromDate,
          toDate: toDate,
          productionUnitId: productionUnitId,
        );
        break;

      case 'Inventory Out':
        await calculateTotalPagesInvetry(
          'OUT',
          regionId: regionId,
          productionUnitId: productionUnitId,
          productId: productId, // PASS PRODUCT ID
          fromDate: fromDate,
          toDate: toDate,
        );
        await getInventoryInOutReports('OUT',
            regionId: regionId,
            productId: productId,
            fromDate: fromDate,
            toDate: toDate,
            productionUnitId: productionUnitId);
        break;

      case 'Route':
        await calculateTotalPagesRouteReports(regionId: regionId);
        await getRouteTransferReports(
          regionId: regionId,
          productId: productId,
          fromDate: fromDate,
          toDate: toDate,
        );
        // Apply route filter if selected
        if (routeId != null && routeId.isNotEmpty) {
          applyRouteReportFilters();
        }
        break;

      case 'SalesExecutive':
        await calculateTotalPagesExecutiveReports(regionId: regionId);
        await getExecutiveTransferReports(
          regionId: regionId,
          productId: productId,
          fromDate: fromDate,
          toDate: toDate,
        );
        // Apply executive filter if selected
        if (executiveId != null && executiveId.isNotEmpty) {
          applyExecutiveReportFilters();
        }
        break;

      case 'Warehouse':
        await calculateTotalPagesWareHouseReports(regionId: regionId);
        await getWareHouseTransferReports(
          regionId: regionId,
          productId: productId,
          fromDate: fromDate,
          toDate: toDate,
        );
        break;

      case 'All':
        await calculateTotalPages(regionId: regionId);
        await fetchAllStoreTransferReport(
          regionId: regionId,
          productId: productId,
          fromDate: fromDate,
          toDate: toDate,
        );
        break;
    }

    notifyListeners();
  }

  Future<void> fetchAllStoreTransferReportByProduct(
      String productId, String productName) async {
    print(
        'Fetching All Store Transfer Report for product: $productName (ID: $productId)');

    allStoreTransferList.clear();
    allRows.clear();

    await fetchAllStoreTransferReport(
      productId: productId,
      isNextPage: false,
      isJump: false,
    );
  }

  String _selectedFilter = 'Inventory In';

  String get selectedFilter => _selectedFilter;
  bool _hasInitializedStoreReport = false;

  void setSelectedFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  void initializeStoreReport() {
    if (!_hasInitializedStoreReport) {
      _hasInitializedStoreReport = true;
      getInventoryInOutReports("Inventory In");
      calculateTotalPagesInvetry('Inventory In');
    }
  }

  int currentPage = 1;
  DateTime? transferAlReporFromDate;
  DateTime? transferAlReporToDate;

  Future<void> goToNextPage() async {
    print('$selectedFilter KFJERKFERF');

    if (currentPage < totalPageStoremanager) {
      currentPage++;

      switch (selectedFilter) {
        case 'All':
          await fetchAllStoreTransferReport(isNextPage: true);
          break;
        case 'Inventory In':
          await getInventoryInOutReports(
            'Inventory In',
            isNextPage: true,
          );
          break;
        case 'Inventory Out':
          await getInventoryInOutReports(
            'Inventory Out',
            isNextPage: true,
          );
          break;
      }

      notifyListeners();
    }
  }

  Future<void> goToPreviousPage() async {
    if (currentPage > 1) {
      currentPage--;
      lastDocument = currentPage == 1 ? null : pageSnapshots[currentPage - 2];
      switch (selectedFilter) {
        case 'All':
          fetchAllStoreTransferReport(isNextPage: true);
          break;
        case 'Inventory In':
          await getInventoryInOutReports(
            'Inventory In',
            isNextPage: true,
          );
          break;
      }

      notifyListeners();
    }
  }

  void jumpToPage(int page) {
    if (page >= 1 && page <= totalPageStoremanager) {
      currentPage = page;
      lastDocument = page == 1 ? null : pageSnapshots[page - 2];
      switch (selectedFilter) {
        case 'All':
          fetchAllStoreTransferReport(isNextPage: true);
          break;
      }
      notifyListeners();
    }
  }

  Future<void> allStoretransferWithDateFilter() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'allStoretransferWithDateFilter',
    );
    print('Fetching Store Transfer Reports...');
    allStoreTransferList.clear();
    allRows.clear();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');

    if (transferAlReporFromDate == null || transferAlReporToDate == null) {
      print('Please select both From and To dates.');
      return;
    }

    DateTime startDate = DateTime(
      transferAlReporFromDate!.year,
      transferAlReporFromDate!.month,
      transferAlReporFromDate!.day,
      0,
      0,
      0,
    );

    DateTime endDate = DateTime(
      transferAlReporToDate!.year,
      transferAlReporToDate!.month,
      transferAlReporToDate!.day,
      23,
      59,
      59,
    );

    try {
      final value = await db
          .collection('STOCK_TRANSFER')
          // .where('REGION_ID', isEqualTo: staffRegionId)
          .where('ADDED_BY_TYPE', whereIn: ["Store Manager", 'Store Operator'])
          .where('ADDED_DATE', isGreaterThanOrEqualTo: startDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .orderBy('ADDED_DATE', descending: true)
          .get();
      session.trackRead('STOCK_TRANSFER', 'query', value.docs.length);

      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          print(element.id + ' KFMLERMFR ');
          final dataMap = element.data() as Map<String, dynamic>;
          final DateTime date = dataMap['ADDED_DATE'] != null
              ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
              : DateTime.now();
          final String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
          final String transferType = dataMap['TRANSFER_TYPE'] ?? '';

          int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
          int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

          // 🟦 Entry for EMPTY bottles
          if (emptyBottles > 0) {
            final modelEmpty = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              emptyBottles.toString(),
              '0',
              emptyBottles.toString(),
            );
            allStoreTransferList.add(modelEmpty);
            allRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              modelEmpty.inventryIn,
              modelEmpty.inventryOut,
              modelEmpty.balance,
            ]);
          }

          // 🟩 Entry for FILLED bottles
          if (filledBottles > 0) {
            final modelFilled = AllStoreDetailModel(
              element.id,
              date,
              addedByType,
              transferType,
              '0',
              filledBottles.toString(),
              (-filledBottles).toString(),
            );
            allStoreTransferList.add(modelFilled);
            allRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              modelFilled.inventryIn,
              modelFilled.inventryOut,
              modelFilled.balance,
            ]);
          }

          // 🟨 Entry for each item in OTHER_PRODUCTS
          if (dataMap.containsKey('OTHER_PRODUCTS')) {
            final List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];

            for (var product in otherProducts) {
              final String productName = product['productName'] ?? 'Unknown';
              final int quantity = product['quantity'] ?? 0;

              if (quantity > 0) {
                final productModel = AllStoreDetailModel(
                  element.id,
                  date,
                  addedByType,
                  productName,
                  quantity.toString(),
                  '0',
                  quantity.toString(),
                );
                allStoreTransferList.add(productModel);
                allRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  productName,
                  productModel.inventryIn,
                  productModel.inventryOut,
                  productModel.balance,
                ]);
              }
            }
          }
        }

        print('${allRows.length} rows fetched.');
        notifyListeners();
      } else {
        print('No store transfer records found in the selected date range.');
      }
    } catch (error) {
      print('Error fetching store transfers: $error');
    } finally {
      session.end();
    }
  }

  Future<void> routeWiseFilterStoreTrasnferData(String RoutID) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'routeWiseFilterStoreTrasnferData',
    );
    print('Fetching Store Transfer Reports...');
    allStoreTransferList.clear();
    allRows.clear();

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');

    print(staffRegionId.toString() + ' JKFERKFERF ');

    db
        .collection('STOCK_TRANSFER')
        // .where('REGION_ID',isEqualTo: staffRegionId)
        .where('ROUTE_NUMBER', isEqualTo: RoutID)
        .orderBy('ADDED_DATE', descending: true)
        .limit(20)
        .get()
        .then((value) {
        session.trackRead('STOCK_TRANSFER', 'query', value.docs.length);
      if (value.docs.isNotEmpty) {
        for (var element in value.docs) {
          Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

          String noOfItemsIn = '0';
          String noOfItemsOut = '0';

          final inventoryStatus =
              dataMap['INVENTORY_STATUS']?.toString().toUpperCase() ?? '';
          if (inventoryStatus == 'INVENTORY IN') {
            noOfItemsIn =
                dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
          } else if (inventoryStatus == 'OUT') {
            noOfItemsOut =
                dataMap['FILLED_FIVE_GALLON_BOTTLE']?.toString() ?? '0';
          }

          final int inCount = int.tryParse(noOfItemsIn) ?? 0;
          final int outCount = int.tryParse(noOfItemsOut) ?? 0;
          String balance = '0';
          if (inCount > 0 && outCount > 0) {
            balance = (inCount - outCount).toString();
          }

          allStoreTransferList.add(
            AllStoreDetailModel(
                element.id,
                dataMap['ADDED_DATE'] != null
                    ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
                    : DateTime.now(),
                dataMap['ADDED_BY_TYPE'] ?? '',
                dataMap['TRANSFER_TYPE'] ?? '',
                noOfItemsIn,
                noOfItemsOut,
                '0'
                // balance,
                ),
          );

          print('Loaded Store Transfer Entry: ${allStoreTransferList.length}');
        }
        for (var item in allStoreTransferList) {
          allRows.add([
            '${item.date.day.toString().padLeft(2, '0')}/${item.date.month.toString().padLeft(2, '0')}/${item.date.year}',
            outputTimeFormate.format(item.date).toString(),
            item.particulars,
            item.inventryIn,
            item.inventryOut,
            '0', // item.balance,
          ]);
        }

        print(allRows.length.toString() + ' MFKRFRKFMRKFRKN ');

        notifyListeners();
      } else {
        print('No store transfer records found.');
      }
    }).catchError((error) {
      print('Error fetching store transfers: $error');
    }).then((value) {
      session.end();
    });
  }

  int totalPageStoremanager = 0;
  int perPageLimit = 50;
  // Future<void> calculateTotalPagesInvetry(String status,{String? regionId,  String? productionUnitId // NEW parameter
  // }) async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? staffRegionId = prefs.getString('staffRegionId');
  //   String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;
  //
  //
  //   try {
  //     DateTime day = DateTime.now();
  //     DateTime firstDate = DateTime(day.year, day.month, day.day);
  //     DateTime endDate = firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
  //     // final countSnapshot = await  db
  //     //     .collection('STOCK_TRANSFER')
  //     //     .where('INVENTORY_STATUS', isEqualTo: status)
  //     //     .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
  //     //     .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
  //     //     // .where('REGION_ID', isEqualTo: staffRegionId)
  //     //     .count()
  //     //     .get();
  //     Query query = db
  //         .collection('STOCK_TRANSFER')
  //         .where('INVENTORY_STATUS', isEqualTo: status)
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
  //         .where('ADDED_DATE', isLessThanOrEqualTo: endDate);
  //
  //     // Apply region filter
  //     if (filterRegionId != null && filterRegionId != 'All') {
  //       query = query.where('REGION_ID', isEqualTo: filterRegionId);
  //     }
  //     if (productionUnitId != null && productionUnitId != 'All') {
  //       query = query.where('UNIT_ID', isEqualTo: productionUnitId);
  //     }
  //
  //     final countSnapshot = await query.count().get();
  //
  //     int? totalDocs = countSnapshot.count;
  //     totalPageStoremanager = (totalDocs! / perPageLimit).ceil();
  //
  //     // print('📄 Total documents: $totalDocs → Total pages: $totalPageStoremanager');
  //     notifyListeners();
  //   } catch (e) {
  //     print('❌ Error getting document count: $e');
  //   }
  // }

  Future<void> calculateTotalPagesInvetry(
    String status, {
    String? regionId,
    String? productionUnitId,
    DateTime? fromDate,
    DateTime? toDate,
    String? productId,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');
    String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;

    try {
      // Use the SAME date logic as getInventoryInOutReports
      DateTime day = DateTime.now();
      String queryFromDateStr;
      String queryToDateStr;

      if (fromDate != null) {
        queryFromDateStr =
            "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00";
      } else {
        queryFromDateStr =
            "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      }
      if (toDate != null) {
        queryToDateStr =
            "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59";
      } else if (fromDate == null) {
        queryToDateStr =
            "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";
      } else {
        queryToDateStr =
            "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 23:59:59";
      }

      Query query = db
          .collection('STOCK_TRANSFER')
          .where('INVENTORY_STATUS', isEqualTo: status)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDateStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDateStr);

      // Apply ALL filters that are used in getInventoryInOutReports
      if (filterRegionId != null && filterRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: filterRegionId);
      }

      if (productionUnitId != null && productionUnitId != 'All') {
        query = query.where('UNIT_ID', isEqualTo: productionUnitId);
      }

      final countSnapshot = await query.count().get();
      int? totalDocs = countSnapshot.count;

      // IMPORTANT: If productId filter is applied, we need to fetch and count manually
      // because product filtering happens in memory, not in the query
      if (productId != null && productId != 'All') {
        // Fetch all matching documents
        QuerySnapshot allDocs = await query.get();
        int filteredCount = 0;

        // Get selected product info
        String? selectedProductName;
        try {
          final product =
              allProducts.firstWhere((p) => p.productId == productId);
          selectedProductName = product.productName;
        } catch (e) {
          selectedProductName = null;
        }

        // Count documents that match the product filter
        for (var doc in allDocs.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
          int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
          int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
          List<dynamic> coupons = data['COUPONS'] ?? [];

          // Check if this document has the selected product
          bool hasProduct = false;

          // Check five gallon bottles
          if (selectedProductName != null) {
            String lowerName = selectedProductName.toLowerCase();
            bool isEmptyBottle = lowerName.contains('empty') &&
                lowerName.contains('gallon');
            bool isFilledBottle = lowerName.contains('filled') &&
                lowerName.contains('gallon');

            if (isEmptyBottle && emptyBottles > 0) hasProduct = true;
            if (isFilledBottle && filledBottles > 0) hasProduct = true;
          }

          // Check other products
          for (var product in otherProducts) {
            if (product['productId'] == productId) {
              hasProduct = true;
              break;
            }
          }

          // Check coupons - match by product name
          if (!hasProduct && data['COUPONS'] != null) {
            for (var coupon in coupons) {
              String couponName = coupon['couponName'] ?? '';
              // Find the coupon product in allProducts
              ProductClass? couponProduct;
              try {
                couponProduct = allProducts.firstWhere(
                  (p) => p.productName == couponName,
                );
              } catch (e) {
                couponProduct = null;
              }
              // Check if this coupon matches the selected product
              if (couponProduct != null && couponProduct.productId == productId) {
                hasProduct = true;
                break;
              }
            }
          }

          if (hasProduct) filteredCount++;
        }

        totalDocs = filteredCount;
      }

      totalPageStoremanager = (totalDocs! / pageSizeInventory).ceil();
      print(
          '📄 Total documents: $totalDocs → Total pages: $totalPageStoremanager');
      notifyListeners();
    } catch (e) {
      print('❌ Error getting document count: $e');
    }
  }

  Future<void> goToNextPageForInventoryReports() async {
    if (currentPage < totalPageStoremanager) {
      currentPage++;

      String? regionId = selectedRegionId;
      DateTime? fromDate;
      DateTime? toDate;
      String? productId;
      String? productionUnitId;

      switch (selectedFilter) {
        case 'Inventory In':
          fromDate = fromDateCurrentReportInventoryIn;
          toDate = toDateCurrentReportInventoryIn;
          productId = selectedProductInventoryIn;
          productionUnitId = selectedProductionUnitInventoryIn;

          await getInventoryInOutReports(
            'Inventory In',
            isNextPage: true,
            regionId: regionId,
            productId: productId,
            fromDate: fromDate,
            toDate: toDate,
            productionUnitId: productionUnitId,
          );
          break;
        case 'Inventory Out':
          fromDate = fromDateCurrentReportInventoryOut;
          toDate = toDateCurrentReportInventoryOut;
          productId = selectedProductInventoryOut;
          productionUnitId = selectedProductionUnitInventoryOut;

          await getInventoryInOutReports(
            'OUT',
            isNextPage: true,
            regionId: regionId,
            productId: productId,
            fromDate: fromDate,
            toDate: toDate,
            productionUnitId: productionUnitId,
          );
          break;
      }

      notifyListeners();
    }
  }

  DocumentSnapshot? lastInventoryReportDoc;
  bool hasMoreInventoryReports = true;
  bool isLoadingInventoryReports = false;
  int pageSizeInventory = 50;
  List<DocumentSnapshot> inventoryInPageSnapshots = [];
  List<DocumentSnapshot> inventoryOutPageSnapshots = [];

  Future<void> goToPreviousPageForInventoryReports() async {
    if (currentPage > 1) {
      currentPage--;

      String? regionId = selectedRegionId;
      DateTime? fromDate;
      DateTime? toDate;
      String? productId;
      String? productionUnitId;

      switch (selectedFilter) {
        case 'Inventory In':
          lastInventoryReportDoc = currentPage == 1
              ? null
              : inventoryInPageSnapshots[currentPage - 2];
          fromDate = fromDateCurrentReportInventoryIn;
          toDate = toDateCurrentReportInventoryIn;
          productId = selectedProductInventoryIn;
          productionUnitId = selectedProductionUnitInventoryIn;

          await getInventoryInOutReports(
            'Inventory In',
            isNextPage: true,
            regionId: regionId,
            productId: productId,
            fromDate: fromDate,
            toDate: toDate,
            productionUnitId: productionUnitId,
          );
          break;
        case 'Inventory Out':
          lastInventoryReportDoc = currentPage == 1
              ? null
              : inventoryOutPageSnapshots[currentPage - 2];
          fromDate = fromDateCurrentReportInventoryOut;
          toDate = toDateCurrentReportInventoryOut;
          productId = selectedProductInventoryOut;
          productionUnitId = selectedProductionUnitInventoryOut;

          await getInventoryInOutReports(
            'OUT',
            isNextPage: true,
            regionId: regionId,
            productId: productId,
            fromDate: fromDate,
            toDate: toDate,
            productionUnitId: productionUnitId,
          );
          break;
      }

      notifyListeners();
    }
  }

  void jumpToPageForInventoryReports(int page) {
    if (page >= 1 && page <= totalPageStoremanager) {
      currentPage = page;

      String? regionId = selectedRegionId;
      DateTime? fromDate;
      DateTime? toDate;
      String? productId;
      String? productionUnitId;

      switch (selectedFilter) {
        case 'Inventory In':
          lastInventoryReportDoc =
              page == 1 ? null : inventoryInPageSnapshots[page - 2];
          fromDate = fromDateCurrentReportInventoryIn;
          toDate = toDateCurrentReportInventoryIn;
          productId = selectedProductInventoryIn;
          productionUnitId = selectedProductionUnitInventoryIn;

          getInventoryInOutReports(
            'Inventory In',
            isNextPage: true,
            regionId: regionId,
            productId: productId,
            fromDate: fromDate,
            toDate: toDate,
            productionUnitId: productionUnitId,
          );
          break;
        case 'Inventory Out':
          lastInventoryReportDoc =
              page == 1 ? null : inventoryOutPageSnapshots[page - 2];
          fromDate = fromDateCurrentReportInventoryOut;
          toDate = toDateCurrentReportInventoryOut;
          productId = selectedProductInventoryOut;
          productionUnitId = selectedProductionUnitInventoryOut;

          getInventoryInOutReports(
            'OUT',
            isNextPage: true,
            regionId: regionId,
            productId: productId,
            fromDate: fromDate,
            toDate: toDate,
            productionUnitId: productionUnitId,
          );
          break;
      }

      notifyListeners();
    }
  }

  int currentPageWareHouse = 1;
  int totalPageWareHouse = 1;

  void setTotalPageWareHouse(int total) {
    totalPageWareHouse = total;
    notifyListeners();
  }  void goToNextPageForWareHouseReports() {
    if (currentPageWareHouse < totalPageWareHouse) {
      currentPageWareHouse++;
      notifyListeners();
      getWareHouseTransferReports(
        isNextPage: true,
        productId: selectedWarehouseProduct,
        fromDate: fromDateCurrentReportWareHouse,
        toDate: toDateCurrentReportWareHouse,
        regionId: selectedRegionId,
      );
    }
  }
  List<List<String>> wareHouseRow = [];
  DocumentSnapshot? lastWareHouseDoc;
  List<DocumentSnapshot> wareHousePageSnapshots = [];

  Future<List<List<String>>> getWareHouseTransferReports({
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isNextPage = false,
    bool isJump = false,
    bool isPreviousPage = false,
    String? regionId,
  }) async {
    if (productId == 'All') {
      productId = null;
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');
    String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;

    bool isFiveGallonBottleProduct = false;
    bool isFilledBottle = false;
    bool isEmptyBottle = false;

    if (productId != null) {
      String productName = '';
      try {
        final selectedProduct = allProducts.firstWhere(
          (product) => product.productId == productId,
        );
        productName = selectedProduct.productName.toLowerCase();
      } catch (e) {
        productName = '';
      }

      isFiveGallonBottleProduct = productName.contains("five gallon") ||
          productName.contains("5 gallon") ||
          productName.contains("5-gallon");

      isFilledBottle = productName.contains("filled");
      isEmptyBottle = productName.contains("empty");
    }
    Query query = FirebaseFirestore.instance
        .collection('STOCK_TRANSFER')
        .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
        .where('TRANSFER_STATUS', isEqualTo: "Approved")
        .where("TYPE", isEqualTo: 'wareHouse');

    if (fromDate != null) {
      String fromStr = DateFormat('yyyy-MM-dd 00:00:00').format(fromDate);
      query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: fromStr);
    }
    if (toDate != null) {
      String toStr = DateFormat('yyyy-MM-dd 23:59:59').format(toDate);
      query = query.where('ADDED_DATE', isLessThanOrEqualTo: toStr);
    }
    if (filterRegionId != null && filterRegionId != 'All') {
      query = query.where('REGION_ID', isEqualTo: filterRegionId);
    }

    // Add limit for pagination
    query = query.orderBy('ADDED_DATE', descending: true).limit(pageSize);

    // Pagination logic
    if ((isNextPage || isJump) && lastWareHouseDoc != null) {
      query = query.startAfterDocument(lastWareHouseDoc!);
    } else if (!isNextPage && isJump && wareHousePageSnapshots.length >= 2) {
      final prevDoc = wareHousePageSnapshots[wareHousePageSnapshots.length - 2];
      query = query.startAtDocument(prevDoc);
    }

    QuerySnapshot stockTransferSnapshot = await query.get();
    List combinedDocs = stockTransferSnapshot.docs;

    // Store last document for pagination
    if (combinedDocs.isNotEmpty) {
      lastWareHouseDoc = combinedDocs.last;
      if (isNextPage || (!isNextPage && !isJump)) {
        wareHousePageSnapshots.add(combinedDocs.first);
      } else if (!isNextPage && isJump && wareHousePageSnapshots.length > 1) {
        wareHousePageSnapshots.removeLast();
      }
    }

    // Only clear rows on fresh fetch, not when loading next page
    if (!isNextPage && !isJump && !isPreviousPage) {
      this.wareHouseRow.clear();
    }
    int docIndex = this.wareHouseRow.length;

    for (var doc in combinedDocs) {
      docIndex++;
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      DateTime addedDate = data['ADDED_DATE'] is Timestamp
          ? (data['ADDED_DATE'] as Timestamp).toDate()
          : DateTime.tryParse(data['ADDED_DATE']?.toString() ??
                  DateTime.now().toString()) ??
              DateTime.now();

      if (fromDate != null && addedDate.isBefore(fromDate)) {
        continue;
      }

      if (toDate != null) {
        DateTime endDate =
            DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
        if (addedDate.isAfter(endDate)) {
          continue;
        }
      }

      String transferTo = data['TRANSFER_TO'] ?? '';
      String regionName = data['REGION_NAME'] ?? '';
      final timeFormatter = DateFormat('hh:mm a');
      String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate);
      String formattedTime = timeFormatter.format(addedDate);

      int loadedFiveGallonBottle = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
      int emptyFiveGallonBottle = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;

      // Five gallon bottle filtering logic
      if (productId == null || isFiveGallonBottleProduct) {
        if (loadedFiveGallonBottle > 0) {
          if ((!isFilledBottle && !isEmptyBottle) || isFilledBottle) {
            wareHouseRow.add([
              formattedDate,
              formattedTime,
              // transferTo,
              regionName,
              transferTo,
              "Filled 5 Gallon Bottle",

              loadedFiveGallonBottle.toString(),
              '0',
              '0',
              docIndex.toString(),
            ]);
          }
        }

        if (emptyFiveGallonBottle > 0) {
          if ((!isFilledBottle && !isEmptyBottle) || isEmptyBottle) {
            wareHouseRow.add([
              formattedDate,
              formattedTime,
              // transferTo,
              regionName,
              transferTo,
              "Empty 5 Gallon Bottle",

              emptyFiveGallonBottle.toString(),
              '0',
              '0',
              docIndex.toString(),
            ]);
          }
        }
      }

      if (!isFiveGallonBottleProduct || productId == null) {
        List otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          String productID = product['productId'] ?? '';

          if (productId != null &&
              !isFiveGallonBottleProduct &&
              productId != productID) {
            continue;
          }

          int quantity = product['quantity'] ?? 0;
          String transferType = product['transferType'] ?? '';
          String productName = product['productName'] ?? '';

          if (quantity > 0) {
            wareHouseRow.add([
              formattedDate,
              formattedTime,
              // transferTo,
              regionName,
              transferTo,
              productName,

              transferType == 'LOADED' ? quantity.toString() : '0',
              transferType == 'UNLOADED' ? quantity.toString() : '0',

              "0",
              docIndex.toString(),
              // SL number added
            ]);
          }
        }
      }
    }

    notifyListeners();

    return this.wareHouseRow;
  }

  void goToPreviousPageForWareHouseReports() {
    if (currentPageWareHouse > 1) {
      currentPageWareHouse--;
      getWareHouseTransferReports(
        isPreviousPage: true,
        productId: selectedWarehouseProduct,
        fromDate: fromDateCurrentReportWareHouse,
        toDate: toDateCurrentReportWareHouse,
        regionId: selectedRegionId,
      );
      notifyListeners();
    }
  }

  bool isWareHousePaginationReady = false;
  int pageSize = 50;
  Future<void> calculateTotalPagesWareHouseReports({
    String? regionId,
    // DateTime? fromDate,
    // DateTime? toDate,
    // String? productId,
  }) async {
    final session = FirestoreLogger.I.startSession(
    functionName: 'calculateTotalPagesWareHouseReports',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');
    String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;

    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      // DateTime queryFromDate;
      // DateTime queryToDate;

      // if (fromDate != null) {
      //   queryFromDate = DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0);
      // } else {
      //   queryFromDate = DateTime(day.year, day.month, day.day, 0, 0, 0);
      // }
      //
      // if (toDate != null) {
      //   queryToDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
      // } else if (fromDate != null) {
      //   queryToDate = DateTime(fromDate.year, fromDate.month, fromDate.day, 23, 59, 59);
      // } else {
      //   queryToDate = DateTime(day.year, day.month, day.day, 23, 59, 59);
      // }
      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_BY_TYPE', isEqualTo: 'Store Manager')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('TYPE', isEqualTo: 'wareHouse');
      if (filterRegionId != null && filterRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: filterRegionId);
      }

      AggregateQuerySnapshot countSnapshot = await query.count().get();
      int? totalDocs = countSnapshot.count;
      session.trackRead('STOCK_TRANSFER', 'query', 1);

      totalPageWareHouse = (totalDocs! / pageSize).ceil();
      isWareHousePaginationReady = true;
      print(
          '🏷️ Total warehouse docs: $totalDocs → Pages: $totalPageWareHouse');

      notifyListeners();
    } catch (e) {
      print('❌ Error counting warehouse reports: $e');
    } finally {
      session.end();
    }
  }

  List<List<String>> filteredRouteRows = [];
  bool isLoadingRouteReports = false;
  bool hasMoreRouteDocs = true;
  DocumentSnapshot? lastRouteDoc;
  List<DocumentSnapshot> routePageSnapshots = [];
  List<List<String>> routeRows = [];

  // int pageSizeRoute = 50;
  int pageSizeRoute = 50;
  Future<List<List<String>>> getRouteTransferReports({
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isNextPage = false,
    bool isJump = false,
    bool isPreviousPage = false,
    String? regionId,
  }) async {
    if (productId == 'All') {
      productId = null;
    }
    final session = FirestoreLogger.I.startSession(
      functionName: 'getRouteTransferReports',
    );  
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');
    String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;

    isLoadingRouteReports = true;
    // Only clear rows on fresh fetch, not when loading next page
    if (!isNextPage && !isJump && !isPreviousPage) {
      filteredRouteRows.clear();
    }
    try {
      if (!isNextPage && !isJump && !isPreviousPage) {
        routeRows.clear();
      }
      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO', isEqualTo: "Route")
          .where('TRANSFER_STATUS', isEqualTo: "Approved");

      if (fromDate != null) {
        String fromStr = DateFormat('yyyy-MM-dd 00:00:00').format(fromDate);
        query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: fromStr);
      }
      if (toDate != null) {
        String toStr = DateFormat('yyyy-MM-dd 23:59:59').format(toDate);
        query = query.where('ADDED_DATE', isLessThanOrEqualTo: toStr);
      }
      if (filterRegionId != null && filterRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: filterRegionId);
      }

      query =
          query.orderBy('ADDED_DATE', descending: true).limit(pageSizeRoute);

      // .where('REGION_ID', isEqualTo: staffRegionId)
      // .orderBy('ADDED_DATE', descending: true)
      // .limit(pageSizeRoute);

      List<DocumentSnapshot> pageSnapshots = routePageSnapshots;

      if (isNextPage && lastRouteDoc != null) {
        query = query.startAfterDocument(lastRouteDoc!);
      } else if (isPreviousPage && pageSnapshots.length >= 2) {
        final prevPageStartDoc = pageSnapshots[pageSnapshots.length - 2];
        query = query.startAtDocument(prevPageStartDoc);
      }

      QuerySnapshot snapshot = await query.get();
      final docs = snapshot.docs;
      session.trackRead('STOCK_TRANSFER', 'query', docs.length);

      if (docs.isNotEmpty) {
        lastRouteDoc = docs.last;

        if (isNextPage || (!isNextPage && !isPreviousPage && !isJump)) {
          routePageSnapshots.add(docs.first);
        } else if (isPreviousPage && pageSnapshots.length > 1) {
          routePageSnapshots.removeLast();
        }

        if (docs.length < pageSizeRoute) {
          hasMoreRouteDocs = false;
        } else {
          hasMoreRouteDocs = true;
        }
      } else {
        hasMoreRouteDocs = false;
      }

      List<List<String>> rows = [];
      int docIndex = 0;
      String? selectedProductName;
      String? selectedProductType;
      bool hasAddedRowForDoc = false;
      if (productId != null) {
        try {
          final product = allProducts.firstWhere(
            (product) => product.productId == productId,
          );
          selectedProductName = product.productName;

          if (selectedProductName != null) {
            if (selectedProductName!.toLowerCase().contains('empty') &&
                selectedProductName!.toLowerCase().contains('gallon')) {
              selectedProductType = 'EMPTY_BOTTLE';
            } else if (selectedProductName!.toLowerCase().contains('filled') &&
                selectedProductName!.toLowerCase().contains('gallon')) {
              selectedProductType = 'FILLED_BOTTLE';
            }
          }
        } catch (e) {
          selectedProductName = null;
        }
      }

      for (var doc in docs) {
        docIndex++;
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        DateTime addedDate = DateTime.parse(data['ADDED_DATE'] as String); // ✅
        // Date filter
        if (fromDate != null &&
            addedDate.isBefore(
                DateTime(fromDate.year, fromDate.month, fromDate.day))) {
          continue;
        }

        if (toDate != null &&
            addedDate.isAfter(
                DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59))) {
          continue;
        }

        // docIndex++;

        String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate);
        String formattedTime = DateFormat('hh:mm a').format(addedDate);
        String routeNumber = '';
        if (data['TRANSFER_TO_ROUTE_NUMBER'] != null) {
          if (data['TRANSFER_TO_ROUTE_NUMBER'] is List) {
            List routeList = data['TRANSFER_TO_ROUTE_NUMBER'];
            if (routeList.isNotEmpty) {
              routeNumber = routeList[0].toString();
            }
          } else {
            routeNumber = data['TRANSFER_TO_ROUTE_NUMBER'].toString();
          }
        }

        int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';
        String transferToRouteNo = data['TRANSFER_TO_ROUTE_NUMBER'] ?? '';
        String addedByType = data['ADDED_BY_TYPE'] ?? '';
        String transferStatus = data['TRANSFER_STATUS'] ?? 'Pending';
        bool isFiveGallon = false;

        if (productId != null) {
          for (var product in allProducts) {
            if (product.productId == productId) {
              isFiveGallon =
                  product.productName.toLowerCase().contains("5 gallon") ||
                      product.productName.toLowerCase().contains("five gallon");
              print(
                  'Product found: ${product.productName}, isFiveGallon: $isFiveGallon');
              break;
            }
          }

          if (isFiveGallon) {
            for (var product in allProducts) {
              if (product.productId == productId) {
                if (product.productName.toLowerCase().contains("filled") &&
                    filled > 0) {
                  if (selectedProductType == null ||
                      selectedProductType == 'FILLED_BOTTLE') {
                    rows.add([
                      formattedDate,
                      formattedTime,
                      // routeNumber,
                      transferType == 'LOADED'
                          ? addedByType
                          : transferToRouteNo,
                      transferType == 'LOADED'
                          ? transferToRouteNo
                          : addedByType,
                      product.productName,

                      transferType == 'LOADED' ? filled.toString() : '0',
                      transferType == 'UNLOADED' ? filled.toString() : '0',
                      "0",
                      docIndex.toString(),
                    ]);
                  }
                } else if (product.productName
                        .toLowerCase()
                        .contains("empty") &&
                    empty > 0) {
                  if (selectedProductType == null ||
                      selectedProductType == 'EMPTY_BOTTLE') {
                    rows.add([
                      formattedDate,
                      formattedTime,
                      // routeNumber,
                      transferType == 'LOADED'
                          ? addedByType
                          : transferToRouteNo,
                      transferType == 'LOADED'
                          ? transferToRouteNo
                          : addedByType,
                      product.productName,

                      transferType == 'LOADED' ? empty.toString() : '0',
                      transferType == 'UNLOADED' ? empty.toString() : '0',
                      "0",
                      docIndex.toString(),
                    ]);
                  }
                }
                break;
              }
            }
          } else {
            print('Processing Other products...');

            List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
            print('Other products count: ${otherProducts.length}');

            for (var product in otherProducts) {
              print('Checking product: ${product['productId']} vs $productId');
              if (product['productId'] == productId) {
                int quantity = product['quantity'] ?? 0;
                String productTransferType =
                    product['transferType'] ?? transferType;
                if (quantity > 0) {
                  rows.add([
                    formattedDate,
                    formattedTime,
                    // routeNumber,
                    transferType == 'LOADED' ? addedByType : transferToRouteNo,
                    transferType == 'LOADED' ? transferToRouteNo : addedByType,
                    product['productName'] ?? 'Unknown Product',

                    productTransferType == 'LOADED' ? quantity.toString() : '0',
                    productTransferType == 'UNLOADED'
                        ? quantity.toString()
                        : '0',
                    "0",
                    docIndex.toString(),
                  ]);
                }
              }
            }
          }
        } else {
          if (filled > 0) {
            rows.add([
              formattedDate,
              formattedTime,
              // routeNumber,
              transferType == 'LOADED' ? addedByType : transferToRouteNo,
              transferType == 'LOADED' ? transferToRouteNo : addedByType,
              "Filled 5 Gallon Bottle",

              transferType == 'LOADED' ? filled.toString() : '0',
              transferType == 'UNLOADED' ? filled.toString() : '0',
              "0",
              docIndex.toString(),
            ]);
          }

          if (empty > 0) {
            rows.add([
              formattedDate,
              formattedTime,
              // routeNumber,
              transferType == 'LOADED' ? addedByType : transferToRouteNo,
              transferType == 'LOADED' ? transferToRouteNo : addedByType,
              "Empty 5 Gallon Bottle",

              transferType == 'LOADED' ? empty.toString() : '0',
              transferType == 'UNLOADED' ? empty.toString() : '0',
              "0",
              docIndex.toString(),
            ]);
          }

          List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
          print('Processing ${otherProducts.length} other products');

          for (var product in otherProducts) {
            int quantity = product['quantity'] ?? 0;
            String productTransferType =
                product['transferType'] ?? transferType;
            if (quantity > 0) {
              rows.add([
                formattedDate,
                formattedTime,
                // routeNumber,
                transferType == 'LOADED' ? addedByType : transferToRouteNo,
                transferType == 'LOADED' ? transferToRouteNo : addedByType,
                product['productName'] ?? 'Unknown Product',

                productTransferType == 'LOADED' ? quantity.toString() : '0',
                productTransferType == 'UNLOADED' ? quantity.toString() : '0',
                "0",
                docIndex.toString(),
              ]);
            }
          }
        }
      }

      for (int i = 0; i < rows.length && i < 5; i++) {
        print('Row $i: ${rows[i]}');
      }

      routeRows.addAll(rows);
      applyRouteReportFilters();
      return rows;
    } catch (e) {
      print('Error fetching route reports:sssss $e');
      return [];
    } finally {
      isLoadingRouteReports = false;
      session.end();
    }
  }

  int currentPageRoute = 1;
  int totalPageRoute = 1; // update this after each fetch

  void jumpToRoutePage(int pageNumber) {
    if (pageNumber == currentPageRoute) return;
    if (pageNumber < 1 || pageNumber > totalPageRoute) return;

    currentPageRoute = pageNumber;
    getRouteTransferReports(
      isJump: true,
      productId: selectedRouteProduct,
      fromDate: fromDateCurrentReportRoute,
      toDate: toDateCurrentReportRoute,
      regionId: selectedRegionId,
    );
    notifyListeners();
  }

  void goToNextPageForRouteReports() {
    if (currentPageRoute < totalPageRoute) {
      currentPageRoute++;
      getRouteTransferReports(
        isNextPage: true,
        productId: selectedRouteProduct,
        fromDate: fromDateCurrentReportRoute,
        toDate: toDateCurrentReportRoute,
        regionId: selectedRegionId,
      );
      notifyListeners();
    }
  }

  void goToPreviousPageForRouteReports() {
    if (currentPageRoute > 1) {
      currentPageRoute--;
      getRouteTransferReports(
        isPreviousPage: true,
        productId: selectedRouteProduct,
        fromDate: fromDateCurrentReportRoute,
        toDate: toDateCurrentReportRoute,
        regionId: selectedRegionId,
      );
      notifyListeners();
    }
  }

  bool isRoutePaginationReady = false;

  Future<void> calculateTotalPagesRouteReports({
    String? regionId,
    DateTime? fromDate,
    DateTime? toDate,
    String? productId,
  }) async {
    final session = FirestoreLogger.I.startSession(
    functionName: 'calculateTotalPagesRouteReports',
    );
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffRegionId = prefs.getString('staffRegionId');
      String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      if (fromDate != null) {
        firstDate =
            DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0);
      } else {
        firstDate = DateTime(day.year, day.month, day.day, 0, 0, 0);
      }

      if (toDate != null) {
        endDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
      } else if (fromDate != null) {
        endDate =
            DateTime(fromDate.year, fromDate.month, fromDate.day, 23, 59, 59);
      } else {
        endDate = DateTime(day.year, day.month, day.day, 23, 59, 59);
      }
      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          // .where('REGION_ID', isEqualTo: staffRegionId)
          .where('TRANSFER_TO', isEqualTo: 'Route');
      if (filterRegionId != null && filterRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: filterRegionId);
      }

      AggregateQuerySnapshot countSnapshot = await query.count().get();
      session.trackRead('QUERY', 'query', 1);

      final int? totalDocs = countSnapshot.count;
      totalPageRoute = (totalDocs! / pageSizeRoute).ceil();
      isRoutePaginationReady = true;

      print(
          '📦 Total Route Transfer docs: $totalDocs → Pages: $totalPageRoute');

      notifyListeners();
    } catch (e, stack) {
      print('❌ Error counting Route Transfer Reports: $e');
      print(stack);

      // Optional: fallback
      // totalPageRoute = 1;
      isRoutePaginationReady = true;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  int currentPageExecutive = 1;
  int totalPageExecutive = 1;
  bool isLoadingExecutiveReports = false;
  bool hasMoreExecutiveDocs = true;
  DocumentSnapshot? lastExecutiveDoc;
  List<DocumentSnapshot> executivePageSnapshots = [];
  // int pageSizeExecutive = 50; // You can adjust this as needed
  int pageSizeExecutive = 50;

  bool isExecutivePaginationReady = false;
  List<List<String>> executiveRow = [];
  List<List<String>> inventoryInRows = [];
  List<List<String>> inventoryOutRows = [];

  // Executive.....
  Future<List<List<String>>> getExecutiveTransferReports({
    String? productId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isNextPage = false,
    bool isJump = false,
    bool isPreviousPage = false,
    String? regionId,
  }) async {
    if (productId == 'All') {
      productId = null;
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');
    print("regionId: $staffRegionId");
    String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;

    isLoadingExecutiveReports = true;

    try {
      // Only clear rows on fresh fetch, not when loading next page
      if (!isNextPage && !isJump && !isPreviousPage) {
        executiveRow.clear();
        filteredExecutiveRows.clear();
      }
      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO', isEqualTo: "Sales Executive")
          .where('TRANSFER_STATUS', isEqualTo: "Approved");

      if (fromDate != null) {
        String fromStr = DateFormat('yyyy-MM-dd 00:00:00').format(fromDate);
        query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: fromStr);
      }
      if (toDate != null) {
        String toStr = DateFormat('yyyy-MM-dd 23:59:59').format(toDate);
        query = query.where('ADDED_DATE', isLessThanOrEqualTo: toStr);
      }
      // .where('REGION_ID', isEqualTo: staffRegionId)
      // .orderBy('ADDED_DATE', descending: true)
      // .limit(pageSizeExecutive);
      if (filterRegionId != null && filterRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: filterRegionId);
      }

      query = query
          .orderBy('ADDED_DATE', descending: true)
          .limit(pageSizeExecutive);

      List<DocumentSnapshot> pageSnapshots = executivePageSnapshots;

      if (isNextPage && lastExecutiveDoc != null) {
        query = query.startAfterDocument(lastExecutiveDoc!);
      } else if (isPreviousPage && pageSnapshots.length >= 2) {
        final prevPageStartDoc = pageSnapshots[pageSnapshots.length - 2];
        query = query.startAtDocument(prevPageStartDoc);
      }

      QuerySnapshot snapshot = await query.get();
      final docs = snapshot.docs;

      if (docs.isNotEmpty) {
        lastExecutiveDoc = docs.last;

        if (isNextPage || (!isNextPage && !isPreviousPage && !isJump)) {
          executivePageSnapshots.add(docs.first);
        } else if (isPreviousPage && pageSnapshots.length > 1) {
          executivePageSnapshots.removeLast();
        }

        if (docs.length < pageSizeExecutive) {
          hasMoreExecutiveDocs = false;
        } else {
          hasMoreExecutiveDocs = true;
        }
      } else {
        hasMoreExecutiveDocs = false;
      }

      List<List<String>> rows = [];
      int docIndex = 0;

      for (var doc in docs) {
        docIndex++;
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        DateTime addedDate = DateTime.parse(data['ADDED_DATE'] as String); // ✅
        String formattedDate = DateFormat('yyyy/MM/dd').format(addedDate);
        String formattedTime = DateFormat('hh:mm a').format(addedDate);
        String executiveName = data['SALES_EXECUTIVE_NAME'] ?? '';
        int filled = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
        int empty = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        String transferType = data['TRANSFER_TYPE'] ?? 'LOADED';
        String transferTo = data['TRANSFER_TO'] ?? '';
        String regionName = data['REGION_NAME'] ?? '';

        // Handle 5-gallon bottles
        if (filled > 0) {
          rows.add([
            formattedDate,
            formattedTime,
            // executiveName,
            transferType == 'LOADED' ? executiveName : regionName,
            transferType == 'LOADED' ? regionName : executiveName,
            "Filled 5 Gallon Bottle",

            transferType == 'LOADED' ? filled.toString() : '0',
            transferType == 'UNLOADED' ? filled.toString() : '0',
            "0",
            docIndex.toString(),
          ]);
        }
        if (empty > 0) {
          rows.add([
            formattedDate,
            formattedTime,
            // executiveName,
            transferType == 'LOADED' ? executiveName : regionName,
            transferType == 'LOADED' ? regionName : executiveName,
            "Empty 5 Gallon Bottle",

            transferType == 'LOADED' ? empty.toString() : '0',
            transferType == 'UNLOADED' ? empty.toString() : '0',
            "0",
            docIndex.toString(),
          ]);
        }

        // Handle other products
        List<dynamic> otherProducts = data['OTHER_PRODUCTS'] ?? [];
        for (var product in otherProducts) {
          int quantity = product['quantity'] ?? 0;
          String productTransferType = product['transferType'] ?? transferType;
          if (quantity > 0) {
            rows.add([
              formattedDate,
              formattedTime,
              // executiveName,
              transferType == 'LOADED' ? executiveName : regionName,
              transferType == 'LOADED' ? regionName : executiveName,
              product['productName'] ?? 'Unknown Product',

              productTransferType == 'LOADED' ? quantity.toString() : '0',
              productTransferType == 'UNLOADED' ? quantity.toString() : '0',
              "0",
              docIndex.toString(),
            ]);
          }
        }
      }

      executiveRow.addAll(rows);
      applyExecutiveReportFilters();
      return rows;
    } catch (e) {
      print('Error in getExecutiveTransferReports: $e');
      return [];
    } finally {
      isLoadingExecutiveReports = false;
    }
  }
  void jumpToExecutivePage(int pageNumber) {
    if (pageNumber == currentPageExecutive) return;
    if (pageNumber < 1 || pageNumber > totalPageExecutive) return;

    currentPageExecutive = pageNumber;
    getExecutiveTransferReports(
      isJump: true,
      productId: selectedSalesExecutiveProduct,
      fromDate: fromDateExecutiveReport,
      toDate: toDateExecutiveReport,
      regionId: selectedRegionId,
    );
    notifyListeners();
  }

  void goToNextPageForExecutiveReports() {
    if (currentPageExecutive < totalPageExecutive) {
      currentPageExecutive++;
      getExecutiveTransferReports(
        isNextPage: true,
        productId: selectedSalesExecutiveProduct,
        fromDate: fromDateExecutiveReport,
        toDate: toDateExecutiveReport,
        regionId: selectedRegionId,
      );
      notifyListeners();
    }
  }

  void goToPreviousPageForExecutiveReports() {
    if (currentPageExecutive > 1) {
      currentPageExecutive--;
      getExecutiveTransferReports(
        isPreviousPage: true,
        productId: selectedSalesExecutiveProduct,
        fromDate: fromDateExecutiveReport,
        toDate: toDateExecutiveReport,
        regionId: selectedRegionId,
      );
      notifyListeners();
    }
  }
// Calculate total pages for executive reports
  Future<void> calculateTotalPagesExecutiveReports({
    String? regionId,
    DateTime? fromDate,
    DateTime? toDate,
    String? productId,
  }) async {
    final session = FirestoreLogger.I.startSession(
    functionName: 'calculateTotalPagesExecutiveReports',
    );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? staffRegionId = prefs.getString('staffRegionId');
    String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;

    try {
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(Duration(hours: 23, seconds: 59, minutes: 59));
      if (fromDate != null) {
        firstDate =
            DateTime(fromDate.year, fromDate.month, fromDate.day, 0, 0, 0);
      } else {
        firstDate = DateTime(day.year, day.month, day.day, 0, 0, 0);
      }

      if (toDate != null) {
        endDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
      } else if (fromDate != null) {
        endDate =
            DateTime(fromDate.year, fromDate.month, fromDate.day, 23, 59, 59);
      } else {
        endDate = DateTime(day.year, day.month, day.day, 23, 59, 59);
      }
      Query query = FirebaseFirestore.instance
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: firstDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: endDate)
          // .where('REGION_ID', isEqualTo: staffRegionId)
          .where('TRANSFER_TO', isEqualTo: 'Sales Executive');
      if (filterRegionId != null && filterRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: filterRegionId);
      }

      AggregateQuerySnapshot countSnapshot = await query.count().get();
      session.trackRead('QUERY', 'query', 1);

      final int? totalDocs = countSnapshot.count;
      totalPageExecutive = (totalDocs! / pageSizeExecutive).ceil();
      isExecutivePaginationReady = true;

      print(
          '📦 Total Executive Transfer docs: $totalDocs → Pages: $totalPageExecutive');

      notifyListeners();
    } catch (e, stack) {
      print('❌ Error counting Executive Transfer Reports: $e');
      print(stack);

      isExecutivePaginationReady = true;
      notifyListeners();
    } finally {
      session.end();
    }
  }

  int currentPageStoreManager = 1;
  void setCurrentPageStoreManager(int page) {
    currentPageStoreManager = page;
    notifyListeners();
    fetchAllStoreTransferReport(); // or a related function
  }

  void setCurrentPageWareHouse(int page) {
    currentPageWareHouse = page;
    notifyListeners();
    getWareHouseTransferReports(
        isNextPage: false); // Reload warehouse data for selected page
  }

//   Future<List<List<String>>> getInventoryInOutReports(
//       String status, {String? productId, String? regionId , DateTime? fromDate, DateTime? toDate, bool isNextPage = false, bool isJump = false,})
//   async {
//     try {
//       isLoadingInventoryReports = true;
//       inventoryInRows.clear();
//       inventoryOutRows.clear();
//
//       // SharedPreferences prefs = await SharedPreferences.getInstance();
//       // String? staffRegionId = prefs.getString('staffRegionId');
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       String? staffRegionId = prefs.getString('staffRegionId');
//       print("regionId11111"+regionId.toString());
//
// // Use provided regionId or fall back to staff's region
//       String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;
//
//       DateTime day = DateTime.now();
//       DateTime queryFromDate;
//       DateTime queryToDate;
//
//       if (fromDate != null) {
//         queryFromDate = DateTime(fromDate.year, fromDate.month, fromDate.day);
//       } else {
//         queryFromDate = DateTime(day.year, day.month, day.day);
//       }
//
//       if (toDate != null) {
//         queryToDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
//       } else if (fromDate == null) {
//         queryToDate = DateTime(day.year, day.month, day.day, 23, 59, 59);
//       } else {
//         return [];
//       }
//
//
//       Query query = db
//           .collection('STOCK_TRANSFER')
//           .where('INVENTORY_STATUS', isEqualTo: status)
//           .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
//           .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate);
//           // .where('REGION_ID', isEqualTo: staffRegionId)
//           // .orderBy('ADDED_DATE', descending: true)
//           // .limit(perPageLimit);
//       if (filterRegionId != null && filterRegionId != 'All') {
//         query = query.where('REGION_ID', isEqualTo: filterRegionId);
//       }
//
//       query = query.orderBy('ADDED_DATE', descending: true).limit(perPageLimit);
//       // .orderBy('ADDED_DATE', descending: true)
//
//
//       List<DocumentSnapshot> pageSnapshotList = status == 'Inventory In'
//           ? inventoryInPageSnapshots
//           : inventoryOutPageSnapshots;
//
//       if ((isNextPage || isJump) && lastInventoryReportDoc != null) {
//         query = query.startAfterDocument(lastInventoryReportDoc!);
//       } else if (!isNextPage && isJump && pageSnapshotList.length >= 2) {
//         final prevDoc = pageSnapshotList[pageSnapshotList.length - 2];
//         query = query.startAtDocument(prevDoc);
//       }
//
//       QuerySnapshot querySnapshot = await query.get();
//       final docs = querySnapshot.docs;
//
//       if (docs.isEmpty) {
//         return [];
//       }
//
//       if (docs.isNotEmpty) {
//         lastInventoryReportDoc = docs.last;
//         if (isNextPage || (!isNextPage && !isJump)) {
//           pageSnapshotList.add(docs.first);
//         } else if (!isNextPage && isJump && pageSnapshotList.length > 1) {
//           pageSnapshotList.removeLast();
//         }
//       } else {
//         hasMoreInventoryReports = false;
//       }
//       if (status == 'Inventory In') {
//         inventoryInRows.clear();
//       } else {
//         inventoryOutRows.clear();
//       }
//
//       List<List<String>> rows = [];
//       int docIndex = 0;
//
//
//       String? selectedProductName;
//       String? selectedProductType;
//       bool hasAddedRowForDoc = false;
//       if (productId != null) {
//         try {
//           final product = allProducts.firstWhere(
//                 (product) => product.productId == productId,
//           );
//           selectedProductName = product.productName;
//
//           if (selectedProductName != null) {
//             if (selectedProductName!.toLowerCase().contains('empty') &&
//                 selectedProductName!.toLowerCase().contains('gallon')) {
//               selectedProductType = 'EMPTY_BOTTLE';
//             } else if (selectedProductName!.toLowerCase().contains('filled') &&
//                 selectedProductName!.toLowerCase().contains('gallon')) {
//               selectedProductType = 'FILLED_BOTTLE';
//             }
//           }
//         } catch (e) {
//           selectedProductName = null;
//         }
//       }
//
//       for (var doc in docs) {
//         Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
//         DateTime documentDate = (data['ADDED_DATE'] as Timestamp).toDate();
//         bool passesDateFilter = true;
//         if (fromDate != null) {
//           DateTime fromDateStart = DateTime(fromDate.year, fromDate.month, fromDate.day);
//           if (documentDate.isBefore(fromDateStart)) {
//             passesDateFilter = false;
//           }
//         }
//         if (toDate != null && passesDateFilter) {
//           DateTime toDateEnd = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
//           if (documentDate.isAfter(toDateEnd)) {
//             passesDateFilter = false;
//           }
//         }
//
//         if (!passesDateFilter) {
//           continue;
//         }
//
//         docIndex++;
//         final timeFormatter = DateFormat('hh:mm a');
//         String dateStr = DateFormat('yyyy/MM/dd').format(documentDate);
//         String timeStr = timeFormatter.format(documentDate);
//         String unitName = data['UNIT_NAME'] ?? '';
//         String purchaseFrom = data['PURCHASE_FROM'] ?? '';
//         int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
//         int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
//         String particulars = unitName;
//         if (unitName == 'Purchase' && purchaseFrom.isNotEmpty) {
//           particulars = 'Purchase - ($purchaseFrom)';
//         }
//         //   String? originalProductId = productId;
//         //   int rowsAddedForThisDoc = 0;
//         //   if (emptyBottles > 0) {
//         //
//         //     if (selectedProductName == null || selectedProductType == 'EMPTY_BOTTLE') {
//         //       rows.add([dateStr, timeStr, unitName, 'Empty 5 Gallon Bottle', emptyBottles.toString(), '0', docIndex.toString()]);
//         //       hasAddedRowForDoc = true;
//         //     } else {
//         //       print('Skipped Empty Bottle - Filter Type: $selectedProductType');
//         //     }
//         //   }
//         //
//         //
//         //   if (filledBottles > 0) {
//         //     if (selectedProductName == null || selectedProductType == 'FILLED_BOTTLE') {
//         //       rows.add([dateStr, timeStr, unitName, 'Filled 5 Gallon Bottle', filledBottles.toString(), '0', docIndex.toString()]);
//         //       hasAddedRowForDoc = true;
//         //     } else {
//         //       print('Skipped Filled Bottle - Filter Type: $selectedProductType');
//         //     }
//         //   }
//         // if (data['OTHER_PRODUCTS'] != null) {
//         //   List<dynamic> products = data['OTHER_PRODUCTS'];
//         //   for (var product in products) {
//         //     String currentProductId = product['productId'] ?? '';
//         //     if (originalProductId == null || originalProductId == currentProductId) {
//         //       String productName = product['productName'] ?? 'Unknown Product';
//         //       rows.add([
//         //         dateStr,
//         //         timeStr,
//         //         unitName,
//         //         productName,
//         //         (product['quantity'] ?? 0).toString(),
//         //         '0',
//         //         docIndex.toString()
//         //       ]);
//         //       rowsAddedForThisDoc++;
//         //     } else {
//         //     }
//         //   }
//         // }
//         String? originalProductId = productId;
//         int rowsAddedForThisDoc = 0;
//         if (emptyBottles > 0) {
//
//           if (selectedProductName == null || selectedProductType == 'EMPTY_BOTTLE') {
//             rows.add([dateStr, timeStr, particulars, 'Empty 5 Gallon Bottle', emptyBottles.toString(), '0', docIndex.toString()]);
//             hasAddedRowForDoc = true;
//           } else {
//             print('Skipped Empty Bottle - Filter Type: $selectedProductType');
//           }
//         }
//
//
//         if (filledBottles > 0) {
//           if (selectedProductName == null || selectedProductType == 'FILLED_BOTTLE') {
//             rows.add([dateStr, timeStr, particulars, 'Filled 5 Gallon Bottle', filledBottles.toString(), '0', docIndex.toString()]);
//             hasAddedRowForDoc = true;
//           } else {
//             print('Skipped Filled Bottle - Filter Type: $selectedProductType');
//           }
//         }
//         if (data['OTHER_PRODUCTS'] != null) {
//           List<dynamic> products = data['OTHER_PRODUCTS'];
//           for (var product in products) {
//             String currentProductId = product['productId'] ?? '';
//             if (originalProductId == null || originalProductId == currentProductId) {
//               String productName = product['productName'] ?? 'Unknown Product';
//               rows.add([
//                 dateStr,
//                 timeStr,
//                 particulars,
//                 productName,
//                 (product['quantity'] ?? 0).toString(),
//                 '0',
//                 docIndex.toString()
//               ]);
//               rowsAddedForThisDoc++;
//             } else {
//             }
//           }
//         }
//       }
//       if (status == 'Inventory In') {
//         inventoryInRows.addAll(rows);
//       } else if (status == 'Inventory Out' || status == 'OUT') {
//         inventoryOutRows.addAll(rows);
//       }
//       notifyListeners();
//       return rows;
//
//     } catch (e) {
//       print('ERROR in getInventoryInOutReports: $e');
//       print('Stack trace: ${StackTrace.current}');
//       return [];
//     } finally {
//       isLoadingInventoryReports = false;
//       print("Set isLoadingInventoryReports = false");
//     }
//   }

  // Future<List<List<String>>> getInventoryInOutReports(
  //   String status, {
  //   String? productId,
  //   String? regionId,
  //   DateTime? fromDate,
  //   DateTime? toDate,
  //   bool isNextPage = false,
  //   bool isJump = false,
  //   String? productionUnitId, // NEW parameter
  // }) async {
  //   try {
  //     isLoadingInventoryReports = true;
  //
  //     inventoryInRows.clear();
  //     inventoryOutRows.clear();
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? staffRegionId = prefs.getString('staffRegionId');
  //     String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;
  //
  //     DateTime day = DateTime.now();
  //     DateTime queryFromDate;
  //     DateTime queryToDate;
  //
  //     if (fromDate != null) {
  //       queryFromDate = DateTime(fromDate.year, fromDate.month, fromDate.day);
  //     } else {
  //       queryFromDate = DateTime(day.year, day.month, day.day);
  //     }
  //
  //     if (toDate != null) {
  //       queryToDate =
  //           DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
  //     } else if (fromDate == null) {
  //       queryToDate = DateTime(day.year, day.month, day.day, 23, 59, 59);
  //     } else {
  //       return [];
  //     }
  //
  //     print('Query Date Range: $queryFromDate to $queryToDate');
  //
  //     Query query = db
  //         .collection('STOCK_TRANSFER')
  //         .where('INVENTORY_STATUS', isEqualTo: status)
  //         .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
  //         .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate);
  //
  //     if (filterRegionId != null && filterRegionId != 'All') {
  //       query = query.where('REGION_ID', isEqualTo: filterRegionId);
  //     }
  //     if (productionUnitId != null && productionUnitId != 'All') {
  //       query = query.where('UNIT_ID', isEqualTo: productionUnitId);
  //     }
  //
  //     query = query.orderBy('ADDED_DATE', descending: true);
  //     // limit(perPageLimit);
  //
  //     // Pagination logic
  //     List<DocumentSnapshot> pageSnapshotList = status == 'Inventory In'
  //         ? inventoryInPageSnapshots
  //         : inventoryOutPageSnapshots;
  //
  //     if ((isNextPage || isJump) && lastInventoryReportDoc != null) {
  //       query = query.startAfterDocument(lastInventoryReportDoc!);
  //     } else if (!isNextPage && isJump && pageSnapshotList.length >= 2) {
  //       final prevDoc = pageSnapshotList[pageSnapshotList.length - 2];
  //       query = query.startAtDocument(prevDoc);
  //     }
  //
  //     QuerySnapshot querySnapshot = await query.get();
  //     final docs = querySnapshot.docs;
  //
  //     if (docs.isEmpty) {
  //       return [];
  //     }
  //
  //     if (docs.isNotEmpty) {
  //       lastInventoryReportDoc = docs.last;
  //       if (isNextPage || (!isNextPage && !isJump)) {
  //         pageSnapshotList.add(docs.first);
  //       } else if (!isNextPage && isJump && pageSnapshotList.length > 1) {
  //         pageSnapshotList.removeLast();
  //       }
  //     } else {
  //       hasMoreInventoryReports = false;
  //     }
  //     if (status == 'Inventory In') {
  //       inventoryInRows.clear();
  //     } else {
  //       inventoryOutRows.clear();
  //     }
  //
  //     List<List<String>> rows = [];
  //     int docIndex = 0;
  //
  //     String? selectedProductName;
  //     String? selectedProductType;
  //     bool hasAddedRowForDoc = false;
  //     if (productId != null) {
  //       try {
  //         final product = allProducts.firstWhere(
  //           (product) => product.productId == productId,
  //         );
  //         selectedProductName = product.productName;
  //
  //         if (selectedProductName != null) {
  //           if (selectedProductName!.toLowerCase().contains('empty') &&
  //               selectedProductName!.toLowerCase().contains('gallon')) {
  //             selectedProductType = 'EMPTY_BOTTLE';
  //           } else if (selectedProductName!.toLowerCase().contains('filled') &&
  //               selectedProductName!.toLowerCase().contains('gallon')) {
  //             selectedProductType = 'FILLED_BOTTLE';
  //           }
  //         }
  //       } catch (e) {
  //         selectedProductName = null;
  //       }
  //     }
  //
  //     for (var doc in docs) {
  //       docIndex++;
  //
  //       Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
  //       DateTime documentDate = (data['ADDED_DATE'] as Timestamp).toDate();
  //       bool passesDateFilter = true;
  //       if (fromDate != null) {
  //         DateTime fromDateStart =
  //             DateTime(fromDate.year, fromDate.month, fromDate.day);
  //         if (documentDate.isBefore(fromDateStart)) {
  //           passesDateFilter = false;
  //         }
  //       }
  //       if (toDate != null && passesDateFilter) {
  //         DateTime toDateEnd =
  //             DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
  //         if (documentDate.isAfter(toDateEnd)) {
  //           passesDateFilter = false;
  //         }
  //       }
  //
  //       if (!passesDateFilter) {
  //         continue;
  //       }
  //
  //       final timeFormatter = DateFormat('hh:mm a');
  //       String dateStr = DateFormat('yyyy/MM/dd').format(documentDate);
  //       String timeStr = timeFormatter.format(documentDate);
  //       String unitName = data['UNIT_NAME'] ?? '';
  //       String regionName = data['REGION_NAME'] ?? '';
  //       String purchaseFrom = data['PURCHASE_FROM'] ?? '';
  //       int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
  //       int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;
  //
  //       String particulars = unitName;
  //       if (unitName == 'Purchase' && purchaseFrom.isNotEmpty) {
  //         particulars = 'Purchase - ($purchaseFrom)';
  //       }
  //       String? originalProductId = productId;
  //       int rowsAddedForThisDoc = 0;
  //
  //       if (status == 'Inventory In') {
  //         if (emptyBottles > 0) {
  //           if (selectedProductName == null ||
  //               selectedProductType == 'EMPTY_BOTTLE') {
  //             rows.add([
  //               dateStr, timeStr,
  //               // particulars,
  //
  //               unitName,
  //               regionName,
  //               'Empty 5 Gallon Bottle',
  //
  //               emptyBottles.toString(), '0',
  //               docIndex.toString(),
  //             ]);
  //             hasAddedRowForDoc = true;
  //           }
  //         }
  //       } else if (status == 'Inventory Out' || status == 'OUT') {
  //         if (emptyBottles > 0) {
  //           if (selectedProductName == null ||
  //               selectedProductType == 'EMPTY_BOTTLE') {
  //             rows.add([
  //               dateStr, timeStr,
  //               // particulars,
  //
  //               regionName,
  //               unitName,
  //               'Empty 5 Gallon Bottle',
  //
  //               emptyBottles.toString(), '0',
  //               docIndex.toString(),
  //             ]);
  //             hasAddedRowForDoc = true;
  //           }
  //         }
  //       }
  //
  //       // Add filled bottles
  //       if (status == 'Inventory In') {
  //         if (filledBottles > 0) {
  //           if (selectedProductName == null ||
  //               selectedProductType == 'FILLED_BOTTLE') {
  //             rows.add([
  //               dateStr, timeStr,
  //               // particulars,
  //
  //               unitName,
  //               regionName,
  //               'Filled 5 Gallon Bottle',
  //
  //               filledBottles.toString(), '0',
  //               docIndex.toString(),
  //             ]);
  //             hasAddedRowForDoc = true;
  //           }
  //         }
  //       } else if (status == 'Inventory Out' || status == 'OUT') {
  //         if (filledBottles > 0) {
  //           if (selectedProductName == null ||
  //               selectedProductType == 'FILLED_BOTTLE') {
  //             rows.add([
  //               dateStr, timeStr,
  //               // particulars,
  //               regionName,
  //               unitName,
  //               'Filled 5 Gallon Bottle',
  //
  //               filledBottles.toString(), '0',
  //               docIndex.toString(),
  //             ]);
  //             hasAddedRowForDoc = true;
  //           }
  //         }
  //       }
  //
  //       // Add other products
  //       if (status == 'Inventory In') {
  //         if (data['OTHER_PRODUCTS'] != null) {
  //           List<dynamic> products = data['OTHER_PRODUCTS'];
  //           for (var product in products) {
  //             String currentProductId = product['productId'] ?? '';
  //             if (productId == null ||
  //                 productId == 'All' ||
  //                 productId == currentProductId) {
  //               String productName =
  //                   product['productName'] ?? 'Unknown Product';
  //               rows.add([
  //                 dateStr, timeStr,
  //                 // particulars,
  //
  //                 unitName,
  //                 regionName,
  //                 productName,
  //
  //                 (product['quantity'] ?? 0).toString(), '0',
  //                 docIndex.toString(),
  //               ]);
  //               rowsAddedForThisDoc++;
  //             }
  //           }
  //         }
  //         // Add coupon details
  //         if (data['COUPONS'] != null) {
  //           List<dynamic> coupons = data['COUPONS'];
  //           for (var coupon in coupons) {
  //             String couponName = coupon['couponName'] ?? 'Unknown Coupon';
  //             int redeemedCount = coupon['quantity'] ?? 0;
  //             double totalAmount = 0.0;
  //
  //             if (redeemedCount > 0) {
  //               if (status == 'Inventory In') {
  //                 rows.add([
  //                   dateStr,
  //                   timeStr,
  //                   unitName,
  //                   regionName,
  //                   couponName,         // product name column
  //                   redeemedCount.toString(),       // quantity column
  //                   totalAmount.toStringAsFixed(2), // use the last col (was '0')
  //                   docIndex.toString(),
  //                 ]);
  //               }
  //               hasAddedRowForDoc = true;
  //             }
  //           }
  //         }
  //       } else if (status == 'Inventory Out' || status == 'OUT') {
  //         if (data['OTHER_PRODUCTS'] != null) {
  //           List<dynamic> products = data['OTHER_PRODUCTS'];
  //           for (var product in products) {
  //             String currentProductId = product['productId'] ?? '';
  //             if (productId == null ||
  //                 productId == 'All' ||
  //                 productId == currentProductId) {
  //               String productName =
  //                   product['productName'] ?? 'Unknown Product';
  //               rows.add([
  //                 dateStr, timeStr,
  //                 // particulars,]
  //
  //                 regionName,
  //                 unitName,
  //                 productName,
  //
  //                 (product['quantity'] ?? 0).toString(), '0',
  //                 docIndex.toString(),
  //               ]);
  //               rowsAddedForThisDoc++;
  //             }
  //           }
  //         }
  //       }
  //     }
  //     if (status == 'Inventory In') {
  //       inventoryInRows.addAll(rows);
  //     } else if (status == 'Inventory Out' || status == 'OUT') {
  //       inventoryOutRows.addAll(rows);
  //     }
  //     print('Total rows added: ${rows.length}');
  //     notifyListeners();
  //     return rows;
  //   } catch (e) {
  //     print('ERROR in getInventoryInOutReports: $e');
  //     print('Stack trace: ${StackTrace.current}');
  //     return [];
  //   } finally {
  //     isLoadingInventoryReports = false;
  //     notifyListeners();
  //   }
  // }
  Future<List<List<String>>> getInventoryInOutReports(
    String status, {
    String? productId,
    String? regionId,
    DateTime? fromDate,
    DateTime? toDate,
    bool isNextPage = false,
    bool isJump = false,
    String? productionUnitId,
    bool isFilterChange = false,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'getInventoryInOutReports',
    );
    try {
      isLoadingInventoryReports = true;

      // Only clear rows on fresh fetch, not when loading next page
      if (isFilterChange || (!isNextPage && !isJump)) {
        inventoryInRows.clear();
        inventoryOutRows.clear();
        lastInventoryReportDoc = null;
        inventoryInPageSnapshots.clear();
        inventoryOutPageSnapshots.clear();
        hasMoreInventoryReports = true;
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? staffRegionId = prefs.getString('staffRegionId');
      String? filterRegionId = regionId ?? selectedRegionId ?? staffRegionId;

      DateTime day = DateTime.now();
      String queryFromDateStr;
      String queryToDateStr;

      if (fromDate != null) {
        queryFromDateStr =
            "${fromDate.year}-${fromDate.month.toString().padLeft(2, '0')}-${fromDate.day.toString().padLeft(2, '0')} 00:00:00";
      } else {
        queryFromDateStr =
            "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";
      }
      if (toDate != null) {
        queryToDateStr =
            "${toDate.year}-${toDate.month.toString().padLeft(2, '0')}-${toDate.day.toString().padLeft(2, '0')} 23:59:59";
      } else if (fromDate == null) {
        queryToDateStr =
            "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";
      } else {
        return [];
      }

      print('Query Date Range: $queryFromDateStr to $queryToDateStr');

      Query query = db
          .collection('STOCK_TRANSFER')
          .where('INVENTORY_STATUS', isEqualTo: status)
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDateStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDateStr);

      if (filterRegionId != null && filterRegionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: filterRegionId);
      }
      if (productionUnitId != null && productionUnitId != 'All') {
        query = query.where('UNIT_ID', isEqualTo: productionUnitId);
      }

      query = query
          .orderBy('ADDED_DATE', descending: true)
          .limit(pageSizeInventory);
      List<DocumentSnapshot> pageSnapshotList = status == 'Inventory In'
          ? inventoryInPageSnapshots
          : inventoryOutPageSnapshots;

      if ((isNextPage || isJump) && lastInventoryReportDoc != null) {
        query = query.startAfterDocument(lastInventoryReportDoc!);
      } else if (!isNextPage && isJump && pageSnapshotList.length >= 2) {
        final prevDoc = pageSnapshotList[pageSnapshotList.length - 2];
        query = query.startAtDocument(prevDoc);
      }

      QuerySnapshot querySnapshot = await query.get();
      final docs = querySnapshot.docs;
      session.trackRead('QUERY', 'query', docs.length);

      if (docs.isEmpty) {
        hasMoreInventoryReports = false;
        notifyListeners();
        return [];
      }

      if (docs.length < pageSizeInventory) {
        hasMoreInventoryReports = false;
      } else {
        hasMoreInventoryReports = true;
      }

      lastInventoryReportDoc = docs.last;
      if (isNextPage || (!isNextPage && !isJump)) {
        pageSnapshotList.add(docs.first);
      } else if (!isNextPage && isJump && pageSnapshotList.length > 1) {
        pageSnapshotList.removeLast();
      }

      // Removed duplicate clear to allow proper pagination appending

      List<List<String>> rows = [];
      int docIndex = 0;

      String? selectedProductName;
      String? selectedProductType;
      bool hasAddedRowForDoc = false;

      if (productId != null) {
        try {
          final product = allProducts.firstWhere(
            (product) => product.productId == productId,
          );
          selectedProductName = product.productName;

          if (selectedProductName != null) {
            if (selectedProductName!.toLowerCase().contains('empty') &&
                selectedProductName!.toLowerCase().contains('gallon')) {
              selectedProductType = 'EMPTY_BOTTLE';
            } else if (selectedProductName!.toLowerCase().contains('filled') &&
                selectedProductName!.toLowerCase().contains('gallon')) {
              selectedProductType = 'FILLED_BOTTLE';
            }
          }
        } catch (e) {
          selectedProductName = null;
        }
      }

      for (var doc in docs) {
        docIndex++;

        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        DateTime documentDate = DateTime.parse(data['ADDED_DATE'] as String);
        bool passesDateFilter = true;
        if (fromDate != null) {
          DateTime fromDateStart =
              DateTime(fromDate.year, fromDate.month, fromDate.day);
          if (documentDate.isBefore(fromDateStart)) {
            passesDateFilter = false;
          }
        }
        if (toDate != null && passesDateFilter) {
          DateTime toDateEnd =
              DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59);
          if (documentDate.isAfter(toDateEnd)) {
            passesDateFilter = false;
          }
        }

        if (!passesDateFilter) {
          continue;
        }

        final timeFormatter = DateFormat('hh:mm a');
        String dateStr = DateFormat('yyyy/MM/dd').format(documentDate);
        String timeStr = timeFormatter.format(documentDate);
        String unitName = data['UNIT_NAME'] ?? '';
        String regionName = data['REGION_NAME'] ?? '';
        String purchaseFrom = data['PURCHASE_FROM'] ?? '';
        int emptyBottles = data['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = data['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        String particulars = unitName;
        if (unitName == 'Purchase' && purchaseFrom.isNotEmpty) {
          particulars = 'Purchase - ($purchaseFrom)';
        }

        int rowsAddedForThisDoc = 0;

        // Empty bottles
        if (status == 'Inventory In') {
          if (emptyBottles > 0) {
            if (selectedProductName == null ||
                selectedProductType == 'EMPTY_BOTTLE') {
              rows.add([
                dateStr,
                timeStr,
                unitName,
                regionName,
                'Empty 5 Gallon Bottle',
                emptyBottles.toString(),
                '0',
                doc.id,
              ]);
              hasAddedRowForDoc = true;
            }
          }
        } else if (status == 'Inventory Out' || status == 'OUT') {
          if (emptyBottles > 0) {
            if (selectedProductName == null ||
                selectedProductType == 'EMPTY_BOTTLE') {
              rows.add([
                dateStr,
                timeStr,
                regionName,
                unitName,
                'Empty 5 Gallon Bottle',
                emptyBottles.toString(),
                '0',
                doc.id,
              ]);
              hasAddedRowForDoc = true;
            }
          }
        }

        // Filled bottles
        if (status == 'Inventory In') {
          if (filledBottles > 0) {
            if (selectedProductName == null ||
                selectedProductType == 'FILLED_BOTTLE') {
              rows.add([
                dateStr,
                timeStr,
                unitName,
                regionName,
                'Filled 5 Gallon Bottle',
                filledBottles.toString(),
                '0',
                doc.id,
              ]);
              hasAddedRowForDoc = true;
            }
          }
        } else if (status == 'Inventory Out' || status == 'OUT') {
          if (filledBottles > 0) {
            if (selectedProductName == null ||
                selectedProductType == 'FILLED_BOTTLE') {
              rows.add([
                dateStr,
                timeStr,
                regionName,
                unitName,
                'Filled 5 Gallon Bottle',
                filledBottles.toString(),
                '0',
                doc.id,
              ]);
              hasAddedRowForDoc = true;
            }
          }
        }

        // Other products
        if (status == 'Inventory In') {
          if (data['OTHER_PRODUCTS'] != null) {
            List<dynamic> products = data['OTHER_PRODUCTS'];
            for (var product in products) {
              String currentProductId = product['productId'] ?? '';
              if (productId == null ||
                  productId == 'All' ||
                  productId == currentProductId) {
                String productName =
                    product['productName'] ?? 'Unknown Product';
                rows.add([
                  dateStr,
                  timeStr,
                  unitName,
                  regionName,
                  productName,
                  (product['quantity'] ?? 0).toString(),
                  '0',
                  doc.id,
                ]);
                rowsAddedForThisDoc++;
              }
            }
          }

          // Coupons - filter by product if productId is specified
          if (data['COUPONS'] != null) {
            List<dynamic> coupons = data['COUPONS'];
            for (var coupon in coupons) {
              String couponName = coupon['couponName'] ?? 'Unknown Coupon';
              int redeemedCount = coupon['quantity'] ?? 0;
              double totalAmount = (coupon['totalAmount'] ?? 0).toDouble();

              // Check if this coupon matches the selected product filter
              bool showCoupon = true;
              if (productId != null && productId != 'All') {
                // Find the coupon product in allProducts
                ProductClass? couponProduct;
                try {
                  couponProduct = allProducts.firstWhere(
                    (p) => p.productName == couponName,
                  );
                } catch (e) {
                  couponProduct = null;
                }
                // Show coupon only if it matches the selected product
                if (couponProduct != null && couponProduct.productId != productId) {
                  showCoupon = false;
                }
              }

              if (redeemedCount > 0 && showCoupon) {
                rows.add([
                  dateStr,
                  timeStr,
                  unitName,
                  regionName,
                  couponName,
                  redeemedCount.toString(),
                  totalAmount.toStringAsFixed(2),
                  doc.id,
                ]);
                hasAddedRowForDoc = true;
              }
            }
          }
        } else if (status == 'Inventory Out' || status == 'OUT') {
          if (data['OTHER_PRODUCTS'] != null) {
            List<dynamic> products = data['OTHER_PRODUCTS'];
            for (var product in products) {
              String currentProductId = product['productId'] ?? '';
              if (productId == null ||
                  productId == 'All' ||
                  productId == currentProductId) {
                String productName =
                    product['productName'] ?? 'Unknown Product';
                rows.add([
                  dateStr,
                  timeStr,
                  regionName,
                  unitName,
                  productName,
                  (product['quantity'] ?? 0).toString(),
                  '0',
                  doc.id,
                ]);
                rowsAddedForThisDoc++;
              }
            }
          }

          // Coupons - filter by product if productId is specified
          if (data['COUPONS'] != null) {
            List<dynamic> coupons = data['COUPONS'];
            for (var coupon in coupons) {
              String couponName = coupon['couponName'] ?? 'Unknown Coupon';
              int redeemedCount = coupon['quantity'] ?? 0;
              double totalAmount = (coupon['totalAmount'] ?? 0).toDouble();

              // Check if this coupon matches the selected product filter
              bool showCoupon = true;
              if (productId != null && productId != 'All') {
                // Find the coupon product in allProducts
                ProductClass? couponProduct;
                try {
                  couponProduct = allProducts.firstWhere(
                    (p) => p.productName == couponName,
                  );
                } catch (e) {
                  couponProduct = null;
                }
                // Show coupon only if it matches the selected product
                if (couponProduct != null && couponProduct.productId != productId) {
                  showCoupon = false;
                }
              }

              if (redeemedCount > 0 && showCoupon) {
                rows.add([
                  dateStr,
                  timeStr,
                  regionName,
                  unitName,
                  couponName,
                  redeemedCount.toString(),
                  totalAmount.toStringAsFixed(2),
                  doc.id,
                ]);
                hasAddedRowForDoc = true;
              }
            }
          }
        }
      }

      if (status == 'Inventory In') {
        inventoryInRows.addAll(rows);
      } else if (status == 'Inventory Out' || status == 'OUT') {
        inventoryOutRows.addAll(rows);
      }

      print('Total rows added: ${rows.length}');
      notifyListeners();
      return rows;
    } catch (e) {
      print('ERROR in getInventoryInOutReports: $e');
      print('Stack trace: ${StackTrace.current}');
      return [];
    } finally {
      isLoadingInventoryReports = false;
      notifyListeners();
    }
  }

  String? selectedRegionId;
  String? selectedRegionName;

  void setSelectedRegion(String? regionId, String? regionName) {
    print("regionId" + regionId.toString());
    selectedRegionId = regionId;
    selectedRegionName = regionName;
    notifyListeners();
  }

  // Add a method to reset pagination state
  void resetPaginationState() {
    currentPage = 1;
    currentPageRoute = 1;
    currentPageExecutive = 1;
    currentPageWareHouse = 1;
    currentPageStoreManager = 1;

    lastDocument = null;
    lastInventoryReportDoc = null;
    lastRouteDoc = null;
    lastExecutiveDoc = null;

    pageSnapshots.clear();
    inventoryInPageSnapshots.clear();
    inventoryOutPageSnapshots.clear();
    routePageSnapshots.clear();
    executivePageSnapshots.clear();

    hasMore = true;
    hasMoreInventoryReports = true;
    hasMoreRouteDocs = true;
    hasMoreExecutiveDocs = true;

    notifyListeners();
  }

  void clearRegionFilter() {
    selectedRegionId = null;
    selectedRegionName = null;
    notifyListeners();
  }

  String warehouseDocId = "";

  Future<void> downloadStoreReportAsExcel() async {
    try {
      final filterType = selectedFilter;

      // Fetch ALL data for the selected filter (bypass pagination)
      List<List<String>> rows = await _fetchAllRowsForExcel(filterType);

      // Check if there's data to download
      if (rows.isEmpty) {
        throw Exception('No data available to download');
      }

      // Get filter parameters
      final params = _getFilterParameters(filterType);

      // CSV Buffer
      StringBuffer csv = StringBuffer();

      // ========== TITLE ==========
      String title = _getReportTitle(filterType);
      csv.writeln(title);

      // ========== METADATA ==========
      int currentRow = 1;

      if (params['fromDate'] != null && params['toDate'] != null) {
        csv.writeln('Period: ${params['fromDate']} to ${params['toDate']}');
        currentRow++;
      }

      if (params['selectedProduct'] != null &&
          params['selectedProduct']!.isNotEmpty) {
        csv.writeln('Product: ${params['selectedProduct']}');
        currentRow++;
      }

      if (params['selectedRoute'] != null &&
          params['selectedRoute']!.isNotEmpty) {
        csv.writeln('Route: ${params['selectedRoute']}');
        currentRow++;
      }

      if (params['selectedExecutive'] != null &&
          params['selectedExecutive']!.isNotEmpty) {
        csv.writeln('Executive: ${params['selectedExecutive']}');
        currentRow++;
      }

      csv.writeln(); // empty row

      // ========== HEADERS ==========
      List<String> headers = _getHeaders(filterType);
      csv.writeln(headers.map((h) => h.replaceAll(",", ";")).join(","));

      // ========== DATA ROWS ==========
      int serialNumber = 1;

      for (var rowData in rows) {
        List<String> line = [];

        // SL number
        line.add(serialNumber.toString());

        for (var value in rowData) {
          line.add(value.toString().replaceAll(",", ";"));
        }

        csv.writeln(line.join(","));
        serialNumber++;
      }

      // ========== SUMMARY (same position as Excel) ==========
      csv.writeln();
      csv.writeln("Total Records: ${rows.length}");

      // ========== DOWNLOAD CSV ==========
      final fileName = "${_getFileName(filterType)}.csv";

      final blob = html.Blob(
        [csv.toString()],
        'text/csv;charset=utf-8',
      );
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", fileName)
        ..click();
      html.Url.revokeObjectUrl(url);
    } catch (e) {
      debugPrint(' Error generating CSV: $e');
      rethrow;
    }
  }

  /// Fetch ALL rows for Excel (no pagination limit)
  Future<List<List<String>>> _fetchAllRowsForExcel(String filterType) async {
    switch (filterType) {
      case 'Inventory In':
        return await _fetchAllInventoryInRows();
      case 'Inventory Out':
        return await _fetchAllInventoryOutRows();
      case 'Route':
        return await _fetchAllRouteRows();
      case 'SalesExecutive':
        return await _fetchAllExecutiveRows();
      case 'Warehouse':
        return await _fetchAllWarehouseRows();
      case 'All':
        return await _fetchAllTransferRows();
      default:
        return [];
    }
  }

  /// Fetch ALL transfer rows (for "All" filter) - NO LIMIT

  /// Fetch ALL transfer rows (for "All" filter) - NO PAGINATION
  Future<List<List<String>>> _fetchAllTransferRows() async {
    List<List<String>> tempRows = [];

    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchAllTransferRows',
    );

    try {
      DateTime day = DateTime.now();
      DateTime queryFromDate =
          transferAlReporFromDate ?? DateTime(day.year, day.month, day.day);
      DateTime queryToDate = transferAlReporToDate != null
          ? DateTime(transferAlReporToDate!.year, transferAlReporToDate!.month,
              transferAlReporToDate!.day, 23, 59, 59)
          : DateTime(day.year, day.month, day.day, 23, 59, 59);

      String? productId = selectedProductAllTransfer;

      // Query for transfers - NO LIMIT
      Query transferQuery = db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .orderBy('ADDED_DATE', descending: true);

      // Query for inventory - NO LIMIT
      Query inventoryQuery = db
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('INVENTORY_STATUS', whereIn: [
        "Inventory In",
        'Inventory Out',
        "OUT"
      ]).orderBy('ADDED_DATE', descending: true);

      final transferSnapshot = await transferQuery.get();
      final inventorySnapshot = await inventoryQuery.get();
      session.trackRead('STOCK_TRANSFER', 'query', transferSnapshot.docs.length);
      session.trackRead('STOCK_TRANSFER', 'query', inventorySnapshot.docs.length);

      String? selectedProductName;
      bool isFiveGallonBottleProduct = false;
      bool isFilledBottle = false;
      bool isEmptyBottle = false;

      if (productId != null) {
        try {
          final product =
              allProducts.firstWhere((p) => p.productId == productId);
          selectedProductName = product.productName;
          isFiveGallonBottleProduct =
              selectedProductName.toLowerCase().contains("five gallon") ||
                  selectedProductName.toLowerCase().contains("5 gallon");
          isFilledBottle = selectedProductName.toLowerCase().contains("filled");
          isEmptyBottle = selectedProductName.toLowerCase().contains("empty");
        } catch (e) {
          print('Error finding product: $e');
        }
      }

      // Process transfer documents
      for (var element in transferSnapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        DateTime date = dataMap['ADDED_DATE'] != null
            ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';
        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        // Empty bottles logic
        if (emptyBottles > 0) {
          bool shouldAdd =
              productId == null || (isFiveGallonBottleProduct && isEmptyBottle);
          if (shouldAdd) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '$addedByType - EMPTY BOTTLES',
              emptyBottles.toString(),
              '0',
            ]);
          }
        }

        // Filled bottles logic
        if (filledBottles > 0) {
          bool shouldAdd = productId == null ||
              (isFiveGallonBottleProduct && isFilledBottle);
          if (shouldAdd) {
            String inventryIn =
                transferType == 'LOADED' ? filledBottles.toString() : '0';
            String inventryOut =
                transferType == 'UNLOADED' ? filledBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '$addedByType - FILLED BOTTLES',
              inventryIn,
              inventryOut,
            ]);
          }
        }

        // Other products logic
        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAdd = productId == null ||
                  (!isFiveGallonBottleProduct &&
                      productIdFromData == productId);
              if (shouldAdd) {
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  '$addedByType - $productName',
                  quantity,
                  '0',
                ]);
              }
            }
          }
        }
      }

      // Process inventory documents
      for (var element in inventorySnapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        DateTime date = dataMap['ADDED_DATE'] != null
            ? (dataMap['ADDED_DATE'] as Timestamp).toDate()
            : DateTime.now();

        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';
        String inventoryStatus = dataMap['INVENTORY_STATUS'] ?? '';
        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        // Empty bottles
        if (emptyBottles > 0) {
          bool shouldAdd =
              productId == null || (isFiveGallonBottleProduct && isEmptyBottle);
          if (shouldAdd) {
            String inventryIn = inventoryStatus == 'Inventory In'
                ? emptyBottles.toString()
                : '0';
            String inventryOut =
                (inventoryStatus == 'Inventory Out' || inventoryStatus == 'OUT')
                    ? emptyBottles.toString()
                    : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '$addedByType - EMPTY BOTTLES ($inventoryStatus)',
              inventryIn,
              inventryOut,
            ]);
          }
        }

        // Filled bottles
        if (filledBottles > 0) {
          bool shouldAdd = productId == null ||
              (isFiveGallonBottleProduct && isFilledBottle);
          if (shouldAdd) {
            String inventryIn = inventoryStatus == 'Inventory In'
                ? filledBottles.toString()
                : '0';
            String inventryOut =
                (inventoryStatus == 'Inventory Out' || inventoryStatus == 'OUT')
                    ? filledBottles.toString()
                    : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              '$addedByType - FILLED BOTTLES ($inventoryStatus)',
              inventryIn,
              inventryOut,
            ]);
          }
        }

        // Other products
        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productName = product['productName'] ?? 'Unknown';
              String quantity = product['quantity']?.toString() ?? '0';
              String productIdFromData = product['productId'] ?? '';

              bool shouldAdd = productId == null ||
                  (!isFiveGallonBottleProduct &&
                      productIdFromData == productId);
              if (shouldAdd) {
                String inventryIn =
                    inventoryStatus == 'Inventory In' ? quantity : '0';
                String inventryOut = (inventoryStatus == 'Inventory Out' ||
                        inventoryStatus == 'OUT')
                    ? quantity
                    : '0';
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  '$addedByType - $productName ($inventoryStatus)',
                  inventryIn,
                  inventryOut,
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} total rows for Excel (All filter)');
    } catch (e) {
      print('❌ Error fetching all transfer rows: $e');
    } finally {
      session.end();
    }

    return tempRows;
  }

  /// Fetch ALL inventory in rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllInventoryInRows() async {
    List<List<String>> tempRows = [];

    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchAllInventoryInRows',
    );

    try {
      // DateTime day = DateTime.now();
      // DateTime queryFromDate = fromDateCurrentReportInventoryIn ??
      //     DateTime(day.year, day.month, day.day);
      // DateTime queryToDate = fromDateCurrentReportInventoryIn != null
      //     ? DateTime(
      //         toDateCurrentReportInventoryIn!.year,
      //         toDateCurrentReportInventoryIn!.month,
      //         toDateCurrentReportInventoryIn!.day,
      //         23,
      //         59,
      //         59)
      //     : DateTime(day.year, day.month, day.day, 23, 59, 59);

      DateTime day = DateTime.now();
      DateTime? from = fromDateCurrentReportInventoryIn;
      DateTime? to = toDateCurrentReportInventoryIn;

      String queryFromDate = from != null
          ? "${from.year}-${from.month.toString().padLeft(2, '0')}-${from.day.toString().padLeft(2, '0')} 00:00:00"
          : "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";

      String queryToDate = from != null && to != null
          ? "${to.year}-${to.month.toString().padLeft(2, '0')}-${to.day.toString().padLeft(2, '0')} 23:59:59"
          : "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      String? productId = selectedProductInventoryIn;

      // Query WITHOUT .limit()
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('INVENTORY_STATUS', isEqualTo: 'Inventory In')
          .orderBy('ADDED_DATE', descending: true);

      final snapshot = await query.get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        // DateTime date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        DateTime date = DateTime.parse(dataMap['ADDED_DATE']);
        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        // Apply product filter if needed
        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              'EMPTY BOTTLES',
              emptyBottles.toString(),
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              'FILLED BOTTLES',
              filledBottles.toString(),
            ]);
          }
        }

        // Other products
        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  addedByType,
                  product['productName'] ?? 'Unknown',
                  product['quantity']?.toString() ?? '0',
                ]);
              }
            }
          }
        }
        // Coupons
        if (dataMap.containsKey('COUPONS') && dataMap['COUPONS'] is List) {
          List<dynamic> coupons = dataMap['COUPONS'];
          for (var coupon in coupons) {
            if (coupon is Map<String, dynamic>) {
              String couponId = coupon['couponId'] ?? '';
              int redeemedCount = coupon['quantity'] ?? 0;
              double totalAmount = (coupon['totalAmount'] ?? 0).toDouble();
              String couponName = coupon['couponName'] ?? 'Unknown Coupon';

              if (redeemedCount > 0 &&
                  (matchesFilter || couponId == productId)) {
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  addedByType,
                  couponName,
                  redeemedCount.toString(),
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Inventory In rows for Excel');
    } catch (e) {
      print('❌ Error fetching inventory in rows: $e');
    } finally {
      session.end();
    }

    return tempRows;
  }

  /// Fetch ALL inventory out rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllInventoryOutRows() async {
    List<List<String>> tempRows = [];

    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchAllInventoryOutRows',
    );

    try {
      // DateTime day = DateTime.now();
      // DateTime queryFromDate = fromDateCurrentReportInventoryOut ??
      //     DateTime(day.year, day.month, day.day);
      // DateTime queryToDate = toDateCurrentReportInventoryOut != null
      //     ? DateTime(
      //         toDateCurrentReportInventoryOut!.year,
      //         toDateCurrentReportInventoryOut!.month,
      //         toDateCurrentReportInventoryOut!.day,
      //         23,
      //         59,
      //         59)
      //     : DateTime(day.year, day.month, day.day, 23, 59, 59);

      DateTime day = DateTime.now();
      DateTime? from = fromDateCurrentReportInventoryOut;
      DateTime? to = toDateCurrentReportInventoryOut;

      String queryFromDate = from != null
          ? "${from.year}-${from.month.toString().padLeft(2, '0')}-${from.day.toString().padLeft(2, '0')} 00:00:00"
          : "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";

      String queryToDate = from != null && to != null
          ? "${to.year}-${to.month.toString().padLeft(2, '0')}-${to.day.toString().padLeft(2, '0')} 23:59:59"
          : "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      String? productId = selectedProductInventoryOut;

      // Query WITHOUT .limit()
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .where('INVENTORY_STATUS', whereIn: ['Inventory Out', 'OUT']).orderBy(
              'ADDED_DATE',
              descending: true);

      final snapshot = await query.get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        // DateTime date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        DateTime date = DateTime.parse(dataMap['ADDED_DATE']);
        String addedByType = dataMap['ADDED_BY_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              'EMPTY BOTTLES',
              emptyBottles.toString(),
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              addedByType,
              'FILLED BOTTLES',
              filledBottles.toString(),
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  addedByType,
                  product['productName'] ?? 'Unknown',
                  product['quantity']?.toString() ?? '0',
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Inventory Out rows for Excel');
    } catch (e) {
      print('❌ Error fetching inventory out rows: $e');
    } finally {
      session.end();
    }

    return tempRows;
  }

  /// Fetch ALL route rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllRouteRows() async {
    List<List<String>> tempRows = [];

    try {
      // DateTime day = DateTime.now();
      // DateTime queryFromDate =
      //     fromDateCurrentReportRoute ?? DateTime(day.year, day.month, day.day);
      // DateTime queryToDate = toDateCurrentReportRoute != null
      //     ? DateTime(
      //         toDateCurrentReportRoute!.year,
      //         toDateCurrentReportRoute!.month,
      //         toDateCurrentReportRoute!.day,
      //         23,
      //         59,
      //         59)
      //     : DateTime(day.year, day.month, day.day, 23, 59, 59);

      DateTime day = DateTime.now();
      DateTime? from = fromDateCurrentReportRoute;
      DateTime? to = toDateCurrentReportRoute;

      String queryFromDate = from != null
          ? "${from.year}-${from.month.toString().padLeft(2, '0')}-${from.day.toString().padLeft(2, '0')} 00:00:00"
          : "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 00:00:00";

      String queryToDate = from != null && to != null
          ? "${to.year}-${to.month.toString().padLeft(2, '0')}-${to.day.toString().padLeft(2, '0')} 23:59:59"
          : "${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')} 23:59:59";

      String? productId = selectedRouteProduct;
      String? routeId = selectedForStock;

      // Query WITHOUT .limit()
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where('ADDED_DATE', isGreaterThanOrEqualTo: queryFromDate)
          .where('ADDED_DATE', isLessThanOrEqualTo: queryToDate)
          .orderBy('ADDED_DATE', descending: true);

      final snapshot = await query.get();

      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

        // Apply route filter
        String transferToId = dataMap['TRANSFER_TO_ID'] ?? '';
        if (routeId != null && transferToId != routeId) continue;

        // DateTime date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        DateTime date = DateTime.parse(dataMap['ADDED_DATE']);
        String routeName = dataMap['TRANSFER_TO'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            String loaded =
                transferType == 'LOADED' ? emptyBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? emptyBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              routeName,
              'EMPTY BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            String loaded =
                transferType == 'LOADED' ? filledBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? filledBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              routeName,
              'FILLED BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                String quantity = product['quantity']?.toString() ?? '0';
                String loaded = transferType == 'LOADED' ? quantity : '0';
                String unloaded = transferType == 'UNLOADED' ? quantity : '0';
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  routeName,
                  product['productName'] ?? 'Unknown',
                  loaded,
                  unloaded,
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Route rows for Excel');
    } catch (e) {
      print('❌ Error fetching route rows: $e');
    }

    return tempRows;
  }

  /// Fetch ALL executive rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllExecutiveRows() async {
    List<List<String>> tempRows = [];

    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchAllExecutiveRows',
    );

    try {
      DateTime day = DateTime.now();

      DateTime from = fromDateExecutiveReport ?? DateTime(day.year, day.month, day.day);
      DateTime to = toDateExecutiveReport ?? DateTime(day.year, day.month, day.day);

      String fromStr =
      DateFormat('yyyy-MM-dd 00:00:00').format(from);

      String toStr =
      DateFormat('yyyy-MM-dd 23:59:59').format(to);

      String? productId = selectedSalesExecutiveProduct;
      String? executiveId = selectedExecutiveForCurrentReport;
      String? regionId = selectedRegionId;
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_TO', isEqualTo: "Sales Executive")
          .where('TRANSFER_STATUS', isEqualTo: "Approved");

      query = query
          .where('ADDED_DATE', isGreaterThanOrEqualTo: fromStr)
          .where('ADDED_DATE', isLessThanOrEqualTo: toStr);
      // .where('REGION_ID', isEqualTo: staffRegionId)
      // .orderBy('ADDED_DATE', descending: true)
      // .limit(pageSizeExecutive);
      if (regionId != null && regionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: regionId);
      }

      query = query.orderBy('ADDED_DATE', descending: true);
      final snapshot = await query.get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);
      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;

        // Apply executive filter
        String transferToId = dataMap['TRANSFER_TO_ID'] ?? '';
        if (executiveId != null && transferToId != executiveId) continue;

        DateTime date = DateTime.parse(dataMap['ADDED_DATE']);
        String executiveName = dataMap['TRANSFER_TO'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            String loaded =
                transferType == 'LOADED' ? emptyBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? emptyBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              executiveName,
              'EMPTY BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            String loaded =
                transferType == 'LOADED' ? filledBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? filledBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              executiveName,
              'FILLED BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                String quantity = product['quantity']?.toString() ?? '0';
                String loaded = transferType == 'LOADED' ? quantity : '0';
                String unloaded = transferType == 'UNLOADED' ? quantity : '0';
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  executiveName,
                  product['productName'] ?? 'Unknown',
                  loaded,
                  unloaded,
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Executive rows for Excel');
    } catch (e) {
      print('❌ Error fetching executive rows: $e');
    } finally {
      session.end();
    }

    return tempRows;
  }

  /// Fetch ALL warehouse rows - NO PAGINATION
  Future<List<List<String>>> _fetchAllWarehouseRows() async {
    List<List<String>> tempRows = [];

    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchAllWarehouseRows',
    );

    try {
      // DateTime day = DateTime.now();
      // DateTime queryFromDate = fromDateCurrentReportWareHouse ??
      //     DateTime(day.year, day.month, day.day);
      // DateTime queryToDate = toDateCurrentReportWareHouse != null
      //     ? DateTime(
      //         toDateCurrentReportWareHouse!.year,
      //         toDateCurrentReportWareHouse!.month,
      //         toDateCurrentReportWareHouse!.day,
      //         23,
      //         59,
      //         59)
      //     : DateTime(day.year, day.month, day.day, 23, 59, 59);



      DateTime? from = fromDateCurrentReportWareHouse ;
      DateTime? to = toDateCurrentReportWareHouse ;

      // String fromStr =
      // DateFormat('yyyy-MM-dd 00:00:00').format(from!);
      //
      // String toStr =
      // DateFormat('yyyy-MM-dd 23:59:59').format(to!);

      String? productId = selectedWarehouseProduct;
      String? executiveId = selectedExecutiveForCurrentReport;
      String? regionId = selectedRegionId;

      // Query WITHOUT .limit()
      Query query = db
          .collection('STOCK_TRANSFER')
          .where('TRANSFER_STATUS', isEqualTo: "Approved")
          .where("ADDED_BY_TYPE", isEqualTo: "Store Manager")
          .where("TYPE", isEqualTo: 'wareHouse');
      if (from != null) {
        String fromStr = DateFormat('yyyy-MM-dd 00:00:00').format(from);
        query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: fromStr);
      }
      if (to != null) {
        String toStr = DateFormat('yyyy-MM-dd 23:59:59').format(to);
        query = query.where('ADDED_DATE', isLessThanOrEqualTo: toStr);
      }
      if (regionId != null && regionId != 'All') {
        query = query.where('REGION_ID', isEqualTo: regionId);
      }
      query.orderBy('ADDED_DATE', descending: true);

      final snapshot = await query.get();
      session.trackRead('STOCK_TRANSFER', 'query', snapshot.docs.length);

      for (var element in snapshot.docs) {
        Map<String, dynamic> dataMap = element.data() as Map<String, dynamic>;
        // DateTime date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        DateTime date;

        // ✅ SAFE parsing
        if (dataMap['ADDED_DATE'] is String) {
          date = DateTime.parse(dataMap['ADDED_DATE']);
        } else {
          date = (dataMap['ADDED_DATE'] as Timestamp).toDate();
        }
        String particulars = dataMap['TRANSFER_TO'] ?? '';
        String transferType = dataMap['TRANSFER_TYPE'] ?? '';

        int emptyBottles = dataMap['EMPTY_FIVE_GALLON_BOTTLE'] ?? 0;
        int filledBottles = dataMap['FILLED_FIVE_GALLON_BOTTLE'] ?? 0;

        bool matchesFilter = productId == null;

        if (emptyBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'empty')) {
            String loaded =
                transferType == 'LOADED' ? emptyBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? emptyBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              particulars,
              'EMPTY BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (filledBottles > 0) {
          if (matchesFilter || _matchesProductFilter(productId, 'filled')) {
            String loaded =
                transferType == 'LOADED' ? filledBottles.toString() : '0';
            String unloaded =
                transferType == 'UNLOADED' ? filledBottles.toString() : '0';
            tempRows.add([
              '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
              outputTimeFormate.format(date),
              particulars,
              'FILLED BOTTLES',
              loaded,
              unloaded,
            ]);
          }
        }

        if (dataMap.containsKey('OTHER_PRODUCTS') &&
            dataMap['OTHER_PRODUCTS'] is List) {
          List<dynamic> otherProducts = dataMap['OTHER_PRODUCTS'];
          for (var product in otherProducts) {
            if (product is Map<String, dynamic>) {
              String productIdFromData = product['productId'] ?? '';
              if (matchesFilter || productIdFromData == productId) {
                String quantity = product['quantity']?.toString() ?? '0';
                String loaded = transferType == 'LOADED' ? quantity : '0';
                String unloaded = transferType == 'UNLOADED' ? quantity : '0';
                tempRows.add([
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}',
                  outputTimeFormate.format(date),
                  particulars,
                  product['productName'] ?? 'Unknown',
                  loaded,
                  unloaded,
                ]);
              }
            }
          }
        }
      }

      print('✅ Fetched ${tempRows.length} Warehouse rows for Excel');
    } catch (e) {
      print('❌ Error fetching warehouse rows: $e');
    } finally {
      session.end();
    }

    return tempRows;
  }

  /// Helper method to check if product matches filter
  bool _matchesProductFilter(String? productId, String bottleType) {
    if (productId == null) return true;

    try {
      final product = allProducts.firstWhere((p) => p.productId == productId);
      String productName = product.productName.toLowerCase();
      bool isFiveGallon = productName.contains("five gallon") ||
          productName.contains("5 gallon");

      if (!isFiveGallon) return false;

      if (bottleType == 'empty') {
        return productName.contains("empty");
      } else if (bottleType == 'filled') {
        return productName.contains("filled");
      }
    } catch (e) {
      print('Error in product filter: $e');
    }

    return false;
  }

  /// Get filter parameters based on filter type
  Map<String, String?> _getFilterParameters(String filterType) {
    final dateFormatter = DateFormat('dd/MM/yyyy');

    switch (filterType) {
      case 'Inventory In':
        return {
          'fromDate': fromDateCurrentReportInventoryIn != null
              ? dateFormatter.format(fromDateCurrentReportInventoryIn!)
              : null,
          'toDate': toDateCurrentReportInventoryIn != null
              ? dateFormatter.format(toDateCurrentReportInventoryIn!)
              : null,
          'selectedProduct': selectedProductInventoryIn,
          'selectedRoute': null,
          'selectedExecutive': null,
        };

      case 'Inventory Out':
        return {
          'fromDate': fromDateCurrentReportInventoryOut != null
              ? dateFormatter.format(fromDateCurrentReportInventoryOut!)
              : null,
          'toDate': toDateCurrentReportInventoryOut != null
              ? dateFormatter.format(toDateCurrentReportInventoryOut!)
              : null,
          'selectedProduct': selectedProductInventoryOut,
          'selectedRoute': null,
          'selectedExecutive': null,
        };

      case 'Route':
        return {
          'fromDate': fromDateCurrentReportRoute != null
              ? dateFormatter.format(fromDateCurrentReportRoute!)
              : null,
          'toDate': toDateCurrentReportRoute != null
              ? dateFormatter.format(toDateCurrentReportRoute!)
              : null,
          'selectedProduct': selectedRouteProduct,
          'selectedRoute': selectedForStock,
          'selectedExecutive': null,
        };

      case 'SalesExecutive':
        return {
          'fromDate': fromDateExecutiveReport != null
              ? dateFormatter.format(fromDateExecutiveReport!)
              : null,
          'toDate': toDateExecutiveReport != null
              ? dateFormatter.format(toDateExecutiveReport!)
              : null,
          'selectedProduct': selectedSalesExecutiveProduct,
          'selectedRoute': null,
          'selectedExecutive': selectedExecutiveForCurrentReport,
        };

      case 'Warehouse':
        return {
          'fromDate': fromDateCurrentReportWareHouse != null
              ? dateFormatter.format(fromDateCurrentReportWareHouse!)
              : null,
          'toDate': toDateCurrentReportWareHouse != null
              ? dateFormatter.format(toDateCurrentReportWareHouse!)
              : null,
          'selectedProduct': selectedWarehouseProduct,
          'selectedRoute': null,
          'selectedExecutive': null,
        };

      case 'All':
        return {
          'fromDate': transferAlReporFromDate != null
              ? dateFormatter.format(transferAlReporFromDate!)
              : null,
          'toDate': transferAlReporToDate != null
              ? dateFormatter.format(transferAlReporToDate!)
              : null,
          'selectedProduct': selectedProductAllTransfer,
          'selectedRoute': null,
          'selectedExecutive': null,
        };

      default:
        return {
          'fromDate': null,
          'toDate': null,
          'selectedProduct': null,
          'selectedRoute': null,
          'selectedExecutive': null,
        };
    }
  }

  /// Get report title based on filter type
  String _getReportTitle(String filterType) {
    switch (filterType) {
      case 'Inventory In':
        return 'Store Report - Inventory In';
      case 'Inventory Out':
        return 'Store Report - Inventory Out';
      case 'Route':
        return 'Store Report - Route Transfer';
      case 'SalesExecutive':
        return 'Store Report - Sales Executive Transfer';
      case 'Warehouse':
        return 'Store Report - Warehouse Transfer';
      case 'All':
        return 'Store Report - All Transactions';
      default:
        return 'Store Report';
    }
  }

  /// Get headers based on filter type
  List<String> _getHeaders(String filterType) {
    switch (filterType) {
      case 'Inventory In':
        return ['SL', 'Date', 'Time', 'Particulars', 'Products', 'Count'];
      case 'Inventory Out':
        return ['SL', 'Date', 'Time', 'Particulars', 'Products', 'Count'];
      case 'Route':
        return [
          'SL',
          'Date',
          'Time',
          'Routes',
          'Products',
          'Loaded',
          'Unloaded'
        ];
      case 'SalesExecutive':
        return [
          'SL',
          'Date',
          'Time',
          'Executive',
          'Products',
          'Loaded',
          'Unloaded'
        ];
      case 'Warehouse':
        return [
          'SL',
          'Date',
          'Time',
          'Particulars',
          'Products',
          'Loaded',
          'Unloaded'
        ];
      case 'All':
        return [
          'SL',
          'Date',
          'Time',
          'Particulars',
          'Inventory In',
          'Inventory Out'
        ];
      default:
        return ['SL', 'Date', 'Time', 'Particulars', 'Details'];
    }
  }

  /// Get filename based on filter type
  String _getFileName(String filterType) {
    final dateStr = DateFormat('ddMMyyyy_HHmmss').format(DateTime.now());
    final filterName = filterType.toLowerCase().replaceAll(' ', '_');
    return 'store_report_${filterName}_$dateStr.xlsx';
  }

  /// Add summary rows
  void _addSummaryRows(
      Sheet sheet, String filterType, List<List<String>> rows, int startRow) {
    if (rows.isEmpty) return;

    startRow++;

    switch (filterType) {
      case 'Inventory In':
      case 'Inventory Out':
        int totalCount = 0;
        for (var row in rows) {
          if (row.length > 4 && row[4].isNotEmpty) {
            totalCount += int.tryParse(row[4]) ?? 0;
          }
        }

        var cell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: startRow));
        cell.value = 'Total Count:';
        cell.cellStyle = CellStyle(bold: true);

        var countCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: startRow));
        countCell.value = totalCount;
        countCell.cellStyle =
            CellStyle(bold: true, backgroundColorHex: "#FFFACD");
        break;

      case 'Route':
      case 'SalesExecutive':
      case 'Warehouse':
        int totalLoaded = 0;
        int totalUnloaded = 0;

        for (var row in rows) {
          if (row.length > 4 && row[4].isNotEmpty) {
            totalLoaded += int.tryParse(row[4]) ?? 0;
          }
          if (row.length > 5 && row[5].isNotEmpty) {
            totalUnloaded += int.tryParse(row[5]) ?? 0;
          }
        }

        var labelCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: startRow));
        labelCell.value = 'Total:';
        labelCell.cellStyle = CellStyle(bold: true);

        var loadedCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: startRow));
        loadedCell.value = totalLoaded;
        loadedCell.cellStyle =
            CellStyle(bold: true, backgroundColorHex: "#FFFACD");

        var unloadedCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: startRow));
        unloadedCell.value = totalUnloaded;
        unloadedCell.cellStyle =
            CellStyle(bold: true, backgroundColorHex: "#FFFACD");
        break;

      case 'All':
        int totalIn = 0;
        int totalOut = 0;

        for (var row in rows) {
          if (row.length > 3 && row[3].isNotEmpty) {
            totalIn += int.tryParse(row[3]) ?? 0;
          }
          if (row.length > 4 && row[4].isNotEmpty) {
            totalOut += int.tryParse(row[4]) ?? 0;
          }
        }

        var labelCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: startRow));
        labelCell.value = 'Total:';
        labelCell.cellStyle = CellStyle(bold: true);

        var inCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: startRow));
        inCell.value = totalIn;
        inCell.cellStyle = CellStyle(bold: true, backgroundColorHex: "#FFFACD");

        var outCell = sheet.cell(
            CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: startRow));
        outCell.value = totalOut;
        outCell.cellStyle =
            CellStyle(bold: true, backgroundColorHex: "#FFFACD");
        break;
    }
  }
}

