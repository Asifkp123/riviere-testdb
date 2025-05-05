import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
// import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';

import '../model/CorporateRequestModelClass.dart';
import '../model/CorpurateCustomerListModel.dart';
import 'package:pdf/widgets.dart' as pw;
// import 'dart:html' as html;


class HeadCashierMainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;


  /// lode Details............
  Future<void> loadCurrentUserHeadCashierData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedRegionId = prefs.getString('staffRegionId');

      if (savedRegionId != null && savedRegionId.isNotEmpty) {
        await getCashiers(savedRegionId);
        await getExecutives(savedRegionId);
        await getRoutes(savedRegionId);
      }
    } catch (e) {
      print("Error loading head cashier data: $e");
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// Head cashier fetch function ........

  List<StaffDetailsClass> headCashierList = [];
  List<StaffDetailsClass> filteredList = [];

  String searchText = '';
  bool isLoading = false;
  String errorMessage = 'Error fetching head cashier';

  void searchHeadCashier(String text, {bool executeSearch = false}) {
    if (executeSearch) {
      searchText = text.toLowerCase();

      if (searchText.isEmpty) {
        filteredList = List.from(headCashierList);
      } else {
        filteredList = headCashierList.where((staff) =>
        staff.staffName.toLowerCase().contains(searchText) ||
            staff.staffEmployeeId.toLowerCase().contains(searchText) ||
            staff.staffPhoneNumber.toLowerCase().contains(searchText)
        ).toList();
      }

      notifyListeners();

    }
  }

  Future<void> getCashiers(String regionId) async {
    try {
      isLoading = true;
      notifyListeners();

      headCashierList.clear();
      filteredList.clear();

      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Head Cashier")
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();

      print("Found ${staffSnapshot.docs.length} head cashiers");

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            Timestamp timestamp = data['ADDED_TIME'] as Timestamp;
            addedDate = timestamp.toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
        }

        StaffDetailsClass staff = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE'] ?? '',
          data['STAFF_LONGITUDE'] ?? '',
          (data['STAFF_ROUTE'] ?? []).cast<String>(),
          (data['STAFF_ROUTE_ID'] ?? []).cast<String>(),
          data['ACTIVE_CUSTOMER'] ?? '',
          '',
          addedDate,
          vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,
        );


        headCashierList.add(staff);
      }

      filteredList = List.from(headCashierList);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      print("Error fetching head cashiers: $e");
      notifyListeners();
    }
  }

  /// cashiers details page search ...........

  List<StaffDetailsClass> executivesList = [];
  List<StaffDetailsClass> filteredExecutivesList = [];

  void setSearchMode(bool value,TextEditingController controller) {
    isSearchingExecutive = value;
    if (isSearchingExecutive) {
      filteredExecutivesList = List.from(executivesList);
      clearSalesmen();
    } else {
      filteredRoutesList = List.from(routesList);
      clearSalesmen();
    }
    controller.clear();
    setHasSearched(false);
    setModeSelected(true);
    notifyListeners();
  }
  void clearSalesmen() {
    sectionASalesmanName = '';
    sectionBSalesmanName = '';
    selectedSalesmanSection = "Section A";
    notifyListeners();
  }


  List<RouteDetails> routesList = [];
  List<RouteDetails> filteredRoutesList = [];
  bool _hasSearched = false;
  bool get hasSearched => _hasSearched;
  bool isSearchingExecutive = true;
  bool _isModeSelected = false;
  bool get isModeSelected => _isModeSelected;
  String selectedSalesmanSection = "Section A";

  void setHasSearched(bool value) {
    _hasSearched = value;
    notifyListeners();
  }
  void setModeSelected(bool value) {
    _isModeSelected = value;
    notifyListeners();
  }

  Future<void> getExecutives(String regionId) async {
    try {
      isLoading = true;
      notifyListeners();

      executivesList.clear();
      filteredExecutivesList.clear();

      final QuerySnapshot staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: "Sales Executive")
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .get();

      print("Found ${staffSnapshot.docs.length} executives");

      for (var doc in staffSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String addedDate = "";
        if (data['ADDED_TIME'] != null) {
          if (data['ADDED_TIME'] is Timestamp) {
            Timestamp timestamp = data['ADDED_TIME'] as Timestamp;
            addedDate = timestamp.toDate().toString();
          } else {
            addedDate = data['ADDED_TIME'].toString();
          }
        }
        String vacationFrom = '';
        String vacationTo = '';

        if (data['VACATION_FROM'] != null && data['VACATION_FROM'] is Timestamp) {
          vacationFrom = DateFormat('dd-MM-yyyy').format((data['VACATION_FROM'] as Timestamp).toDate());
        }

        if (data['VACATION_TO'] != null && data['VACATION_TO'] is Timestamp) {
          vacationTo = DateFormat('dd-MM-yyyy').format((data['VACATION_TO'] as Timestamp).toDate());
        }


        StaffDetailsClass staff = StaffDetailsClass(
          data['TRANSFER_TO_ROUTE_NUMBER'] ?? '',
          data['SECTION'] ?? '',
          data['TRANSFER_TO_ROUTE_ID'] ?? '',
          data['STAFF_JOB_ROLE'] ?? '',
          data['STAFF_ID'] ?? '',
          data['STAFF_REGION'] ?? '',
          data['STAFF_REGION_ID'] ?? '',
          data['STAFF_EMPLOYEE_ID'] ?? '',
          data['STAFF_EMIRATES_ID'] ?? '',
          data['STAFF_NAME'] ?? '',
          data['STAFF_IMAGE'] ?? '',
          data['STAFF_PHONE_NUMBER'] ?? '',
          data['STAFF_WHATSAPP_NUMBER'] ?? '',
          data['STAFF_LATITUDE']?.toString() ?? '',
          data['STAFF_LONGITUDE']?.toString() ?? '',
          (data['STAFF_ROUTE'] ?? []).cast<String>(),
          (data['STAFF_ROUTE_ID'] ?? []).cast<String>(),
          data['ACTIVE_CUSTOMER'] ?? '',
          "",
          addedDate, vacationFrom,
          vacationTo,
          isDeactivated: data['IS_DEACTIVATED'] ?? false,
        );

        executivesList.add(staff);
      }

      filteredExecutivesList = List.from(executivesList);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      print("Errorrrrrrrrrrrrrrrr fetching executives: $e");
      notifyListeners();
    }
  }

  Future<void> getRoutes(String regionId) async {
    try {
      isLoading = true;
      notifyListeners();

      routesList.clear();
      filteredRoutesList.clear();

      final QuerySnapshot routesSnapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      print("Found ${routesSnapshot.docs.length} routes");

      for (var doc in routesSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        DateTime addedDate = DateTime.now();
        if (data['ADDED_DATE'] != null) {
          if (data['ADDED_DATE'] is Timestamp) {
            Timestamp timestamp = data['ADDED_DATE'] as Timestamp;
            addedDate = timestamp.toDate();
          }
        }

        RouteDetails route = RouteDetails(
          doc.id,
          data['ROUTE_NO'] ?? '',
          data['REGION_NAME'] ?? '',
          data['REGION_ID'] ?? '',
          data['ROUTE_NAME'] ?? '',
          data['ADDED_BY'] ?? '',
          addedDate,
        );

        routesList.add(route);
      }

      filteredRoutesList = List.from(routesList);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      print("Errorrrrrr fetching routes: $e");
      notifyListeners();
    }
  }


  void searchExecutives(String query) {
    if (query.isEmpty) {
      filteredExecutivesList = List.from(executivesList);
    } else {
      filteredExecutivesList = executivesList.where((executive) {
        return executive.staffName.toLowerCase().contains(query.toLowerCase()) ||
            executive.staffEmployeeId.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  void searchRoutes(String query) {
    if (query.isEmpty) {
      filteredRoutesList = List.from(routesList);
    } else {
      final lowerQuery = query.toLowerCase();
      filteredRoutesList = routesList.where((route) {
        return route.routeNo.toLowerCase().contains(lowerQuery) ||
            route.routeName.toLowerCase().contains(lowerQuery);
      }).toList();
    }
    notifyListeners();
  }

  /// get salesMen........

  String sectionASalesmanName = '';
  String sectionBSalesmanName = '';

  Future<void> getSalesmen(String route, String routeId) async {
    try {
      print("Querying with route: $route and routeId: $routeId");


      sectionASalesmanName = '';
      sectionBSalesmanName = '';
      selectedSalesmanSection = "Section A";

      QuerySnapshot querySnapshot = await db
          .collection('STAFF_DETAILS')
          .where('STAFF_JOB_ROLE', isEqualTo: 'Salesman')
          .where('STAFF_ROUTE', arrayContains: route)
          .where('SECTION', whereIn: ['Section A', 'Section B'])
          .get();

      for (var doc in querySnapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        List<dynamic> staffRouteIds = data['STAFF_ROUTE_ID'] ?? [];


        if (!staffRouteIds.contains(routeId)) {
          continue;
        }

        print("Document data: ${data['STAFF_NAME']} - ${data['SECTION']}");

        String section = data['SECTION'] ?? '';
        String name = data['STAFF_NAME'] ?? '';

        if (section == 'Section A' && sectionASalesmanName.isEmpty) {
          sectionASalesmanName = name;
          print("Set Section A: $name");
        } else if (section == 'Section B' && sectionBSalesmanName.isEmpty) {
          sectionBSalesmanName = name;
          print("Set Section B: $name");
        }

        if (sectionASalesmanName.isNotEmpty && sectionBSalesmanName.isNotEmpty) {
          break;
        }
      }

      print("FINAL Section A: '$sectionASalesmanName'");
      print("FINAL Section B: '$sectionBSalesmanName'");
      notifyListeners();
    } catch (e) {
      print('Error fetching salesman names: $e');
      print('Stack trace: ${StackTrace.current}');
    }
  }

  void switchSalesmanSection() {
    if (sectionASalesmanName.isNotEmpty && sectionBSalesmanName.isNotEmpty) {
      selectedSalesmanSection =
      selectedSalesmanSection == "Section A" ? "Section B" : "Section A";
      notifyListeners();
    }
  }














  /// fetch corpurate customer list

  List<CorporateCustomerModel> corporatesCustomerModelList = [];
  List<CorporateCustomerModel> filteredCorporateCustomerList = [];
  bool corporatesCustomerLoader=false;

  void fetchCorporateCustomer(DateTime startDate, DateTime endDate) async {
    // Adjust the range to include the entire endDate
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end =
    DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));

    print("Querying from $start to $end");

    try {
      corporatesCustomerModelList.clear();
      filteredCorporateCustomerList.clear();
      corporatesCustomerLoader = true;
      notifyListeners();

      final snapshot = await db
          .collection("CUSTOMERS")
          .where('CUSTOMER_CATEGORY', isEqualTo: "Corporate Customer")
          .where('timestamp', isGreaterThanOrEqualTo: start)
          .where('timestamp', isLessThan: end)
          .get();

      if (snapshot.docs.isNotEmpty) {
        for (var element in snapshot.docs) {
          Map<String, dynamic> map = element.data() as Map<String, dynamic>;

          List<FiveGallonBottleModel> bottleList = [];

          // ✅ Correct handling when FIVE_GALLON_BOTTLE is a Map
          if (map["FIVE_GALLON_BOTTLE"] is Map) {
            var item = map["FIVE_GALLON_BOTTLE"] as Map;

            double parseToDouble(dynamic value) {
              if (value == null) return 0.0;
              if (value is double) return value;
              if (value is int) return value.toDouble();
              if (value is String) return double.tryParse(value) ?? 0.0;
              return 0.0;
            }

            bottleList.add(
              FiveGallonBottleModel(
                parseToDouble(item["DEPOSIT_COUNT"]),
                parseToDouble(item["DEPOSIT_PRICE"]),
                parseToDouble(item["FACILITY_COUNT"]),
                parseToDouble(item["FACILITY_PRICE"]),
                parseToDouble(item["TOTAL_COUNT"]),
                parseToDouble(item["TOTAL_PRICE"]),
              ),
            );
          }

          corporatesCustomerModelList.add(
            CorporateCustomerModel(
              element.id,

              map["ADDED_BY_ID"]?.toString() ?? '',
              map["ADDED_BY_NAME"]?.toString() ?? '',
              map["ADDED_BY_PHONE"]?.toString() ?? '',
              map["ADDED_BY_DATE"]?.toString() ?? '',
              map["ADDED_BY_ADMIN_TYPE"]?.toString() ?? '',
              map["DESIGNATION"]?.toString() ?? '',
              map["AUTHORITY_NAME"]?.toString() ?? '',

              map["CUSTOMER_STATUS"]?.toString() ?? '',
              map["CUSTOMER_NAME"]?.toString() ?? '',
              map["CUSTOMER_PHONE"]?.toString() ?? '',
              map["CUSTOMER_CATEGORY"]?.toString() ?? '',
              map["BUILDING_NAME"]?.toString() ?? '',
              map["BUILDING_NUMBER"]?.toString() ?? '',
              (map["timestamp"] as Timestamp).toDate(),
              bottleList,
              map["EMAIL"]?.toString() ?? '',
              map["BACHELOR"]?.toString() ?? '',
              map["EXISTING_CUSTOMER"]?.toString() ?? '',
              map["WHATSAPP_NUMBER"]?.toString() ?? '',
              map["REGION"]?.toString() ?? '',
              map["REGION_ID"]?.toString() ?? '',
              map["ROUTE_NUMBER"]?.toString() ?? '',
              map["STREET_NAME"]?.toString() ?? '',
              map["MAIN_ROAD"]?.toString() ?? '',
              map["LAND_MARK"]?.toString() ?? '',
              map["FLOOR"]?.toString() ?? '',
              map["ROOM_NUMBER"]?.toString() ?? '',
              map["DND_STATUS"]?.toString() ?? '',
              map["REMARKS"]?.toString() ?? '',
              map["DELIVERY_DAY"]?.toString() ?? '',
              map["LOCATION"]?.toString() ?? '',
              map["CUSTOMER_PRICE"] != null
                  ? double.parse(map["CUSTOMER_PRICE"].toString())
                  : 0.0,
              map["CURRENT_WEEKLY_CONSUMPTION"] != null
                  ? double.parse(map["CURRENT_WEEKLY_CONSUMPTION"].toString())
                  : 0.0,
              map["CURRENT_PRIZE"] != null
                  ? double.parse(map["CURRENT_PRIZE"].toString())
                  : 0.0,
              map["LATITUDE"] != null
                  ? double.parse(map["LATITUDE"].toString())
                  : 0.0,
              map["LONGITUDE"] != null
                  ? double.parse(map["LONGITUDE"].toString())
                  : 0.0,
              map["BUILDING_LOCATION"]?.toString() ?? '',
              map["CURRENT_SUPPLIER"]?.toString() ?? '',
              map["FOLLOW_UP_DATE"] != null
                  ? (map["FOLLOW_UP_DATE"] as Timestamp).toDate()
                  : DateTime.now(),
            ),
          );
        }
        filteredCorporateCustomerList = corporatesCustomerModelList;
        notifyListeners();
      } else {
        print("No corporate customers found in this date range.");
      }
    } catch (e) {
      print("Error fetching data: $e");
    }
    corporatesCustomerLoader=false;
    notifyListeners();
  }

  /// search  corporate customers

  TextEditingController searchCorporateCustomerCT = TextEditingController();
  void searchCorporateCustomer(String query) {
    filteredCorporateCustomerList = corporatesCustomerModelList.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final cusname = customer.customerName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) || phone.contains(input)||cusname.contains(input);
    }).toList();
    notifyListeners();
  }
  /// pdf  corporate customers
  Future<void> downloadCorporateCustomerPDF() async {
    final pdf = pw.Document();

    // Add title and date range
    pdf.addPage(pw.Page(
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Corporate Customer Report',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 20),
          // Table
          pw.Table(
            border: pw.TableBorder.all(),
            children: [
              // Header row
              pw.TableRow(
                children: [
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Name', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Phone', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building Name', style:
                      pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building No', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Bottle Count', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Amount', style: pw.TextStyle(fontSize: 10))),
                ],
              ),
              // Data rows
              ...filteredCorporateCustomerList.map((customer) => pw.TableRow(
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.customerName),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text("+"+customer.customerPhone),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.buildingName),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.fiveGallonBottle.isNotEmpty
                        ? '${customer.fiveGallonBottle.first.totalCount}'
                        : '0'),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:    pw.Text(customer.fiveGallonBottle.isNotEmpty
                        ? '${NumberFormat("#,##0.00").format(customer.fiveGallonBottle.first.totalPrice)} AED'
                        : '0 AED'),),
                ],
              )),
            ],
          ),
        ]);
      },
    ));

    // final bytes = await pdf.save();
    // final blob = html.Blob([bytes], 'application/pdf');
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement(href: url)
    //   ..setAttribute("download",
    //       "corporate_customers_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
    //   ..click();
    // html.Url.revokeObjectUrl(url);
  }

  /// excel  corporate customers
  Future<void> downloadCorporateCustomerExcel() async {
    final excel = Excel.createExcel();
    final sheet = excel['Corporate Customers'];

    // Title
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Corporate Customer Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    // Headers
    final headers = [
      'Customer Name',
      'Customer Phone',
      'Building Name',
      'Building No',
      'Bottle Count',
      'Amount'
    ];

    for (var i = 0; i < headers.length; i++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    // Data Rows
    int row = 3;
    for (var customer in filteredCorporateCustomerList) {
      final bottle = customer.fiveGallonBottle.isNotEmpty
          ? customer.fiveGallonBottle.first
          : null;

      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
          customer.customerName;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
      '+${customer.customerPhone}';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
          customer.buildingName;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row)).value =
          customer.buildingNumber ?? '';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row)).value =
      bottle != null ? bottle.totalCount.toString() : '0';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row)).value =
      bottle != null
          ? '${NumberFormat("#,##0.00").format(bottle.totalPrice)} AED'
          : '0 AED';

      row++;
    }

    // Auto column width (approximation)
    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      if (bytes != null) {
        // final blob = html.Blob(
        //     [bytes],
        //     'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download",
        //       "corporate_customers_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx")
        //   ..style.display = 'none';
        // html.document.body?.children.add(anchor);
        // anchor.click();
        // html.document.body?.children.remove(anchor);
        // html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error downloading Excel: $e');
    }
  }

  /// fetch corporate customer requests


  List<CustomerEnquiry> corporateCustomerRequestDetails = [];
  List<CustomerEnquiry> filterCorporateCustomerRequestDetails = [];
  bool requestLoader=false;


  Future<List<CustomerEnquiry>> fetchCorporateCustomersDateWiseRequests(DateTime startDate, DateTime endDate) async {
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end =
    DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));

    print("Querying from $start to $end");
    try {
      corporateCustomerRequestDetails.clear();
      filterCorporateCustomerRequestDetails.clear();
      requestLoader = true;
      notifyListeners(); // Notify UI to show loader



      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('ENQUIRIES')
          .where('CUSTOMER_CATEGORY', isEqualTo: 'Corporate Customer')
          .where('ADDED_BY_DATE', isGreaterThanOrEqualTo: start)
          .where('ADDED_BY_DATE', isLessThan: end)
          .get();

      for (var doc in snapshot.docs) {
        corporateCustomerRequestDetails
            .add(CustomerEnquiry.fromMap(doc.data() as Map<String, dynamic>));
      }

      filterCorporateCustomerRequestDetails
          .addAll(corporateCustomerRequestDetails);

      return corporateCustomerRequestDetails;
    } catch (e) {
      print('Error fetching corporate customers: $e');
      return [];
    } finally {
      requestLoader = false;
      notifyListeners(); // Notify UI to hide loader
    }
  }

  /// search  corporate customers

  void searchCorporateCustomerRequests(String query) {
    filterCorporateCustomerRequestDetails = corporateCustomerRequestDetails.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final cusname = customer.customerName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) || phone.contains(input)||cusname.contains(input);
    }).toList();
    notifyListeners();
  }
  /// pdf  corporate customers request
  Future<void> downloadCorporateCustomerRequestPDF() async {
    final pdf = pw.Document();

    // Add title and date range
    pdf.addPage(pw.Page(
      build: (context) {
        return pw.Column(children: [
          pw.Text(
            'Corporate Customer  Request Report',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 20),
          // Table
          pw.Table(
            border: pw.TableBorder.all(),
            children: [
              // Header row
              pw.TableRow(
                children: [
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Name', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Phone', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building Name', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Building No', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Bottle Count', style: pw.TextStyle(fontSize: 10))),
                  pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.Text('Customer Prize', style: pw.TextStyle(fontSize: 10))),
                ],
              ),
              // Data rows
              ...filterCorporateCustomerRequestDetails.map((customer) => pw.TableRow(
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.customerName),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text("+"+customer.customerPhone),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.buildingName),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.buildingNumber),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:  pw.Text(customer.requiredBottles!=''
                        ? '${customer.requiredBottles}'
                        : '0'),),
                  pw.Padding(
                    padding: const pw.EdgeInsets.all(4),
                    child:    pw.Text(customer.currentPrize!=''
                        ? '${NumberFormat("#,##0.00").format(customer.currentPrize)} AED'
                        : '0 AED'),),
                ],
              )),
            ],
          ),
        ]);
      },
    ));
    //
    // final bytes = await pdf.save();
    // final blob = html.Blob([bytes], 'application/pdf');
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement(href: url)
    //   ..setAttribute("download",
    //       "corporate_customers_Request${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
    //   ..click();
    // html.Url.revokeObjectUrl(url);
  }

  /// excel  corporate customers request
  Future<void> downloadCorporateCustomerRequestExcel() async {
    final excel = Excel.createExcel();
    final sheet = excel['Corporate Customer  Request Report'];

    // Title
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Corporate Customer  Request Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    // Headers
    final headers = [
      'Customer Name',
      'Customer Phone',
      'Building Name',
      'Building No',
      'Bottle Count',
      'Customer Prize'
    ];

    for (var i = 0; i < headers.length; i++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    // Data Rows
    int row = 3;
    for (var customer in filterCorporateCustomerRequestDetails) {


      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
          customer.customerName;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
      '+${customer.customerPhone}';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
          customer.buildingName;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row)).value =
          customer.buildingNumber ?? '';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row)).value =
      customer.requiredBottles != '' ?customer.requiredBottles : '0';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row)).value =
      customer.currentPrize != ''
          ? '${NumberFormat("#,##0.00").format( customer.currentPrize)} AED'
          : '0 AED';

      row++;
    }

    // Auto column width (approximation)
    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      if (bytes != null) {
        // final blob = html.Blob(
        //     [bytes],
        //     'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download",
        //       "corporate_customers_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx")
        //   ..style.display = 'none';
        // html.document.body?.children.add(anchor);
        // anchor.click();
        // html.document.body?.children.remove(anchor);
        // html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      print('Error downloading Excel:$e');
    }
    }


    /// Fetch payment details for a customer
    List<Map<String, dynamic>> paymentDetails = [];
    bool paymentLoader = false;

    Future<void> getCustomerPaymentDetails(String customerId) async {
      try {
        paymentLoader = true;
        notifyListeners();

        paymentDetails.clear();

        final QuerySnapshot paymentSnapshot = await db
            .collection('BILLS')
            .where('CUSTOMER_ID', isEqualTo: customerId)
            .get();

        print("Found ${paymentSnapshot.docs.length} payment records for customer $customerId");

        for (var doc in paymentSnapshot.docs) {
          Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

          paymentDetails.add({
            'billId': doc.id,
            'amount': data['TOTAL_PRICE'] ?? 0.0,
            'date': data['ADDED_DATE'] != null
                ? (data['ADDED_DATE'] as Timestamp).toDate()
                : DateTime.now(),
            
            'paymentMethod': data['PAYMENT_TYPE'] ?? 'Unknown',
          });
        }

        paymentLoader = false;
        notifyListeners();
      } catch (e) {
        paymentLoader = false;
        print("Error fetching payment details: $e");
        notifyListeners();
      }
    }
}