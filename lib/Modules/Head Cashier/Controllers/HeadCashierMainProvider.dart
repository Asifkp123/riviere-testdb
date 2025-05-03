import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Admin(web)/models/adminModels.dart';

import '../model/CorpurateCustomerListModel.dart';
import 'package:pdf/widgets.dart' as pw;
import 'dart:html' as html;

import 'headCashierDashboardScreenController.dart';

class HeadCashierMainProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;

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
            staff.staffPhoneNumber.toLowerCase().contains(searchText)).toList();
      }

      notifyListeners();
    }
  }

  Future<void> getHeadCashiers(String regionId) async {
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
          data['VACATION_STATUS'] ?? '',
          addedDate,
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

  Future<void> loadCurrentUserHeadCashierData() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? savedRegionId = prefs.getString('staffRegionId');

      if (savedRegionId != null && savedRegionId.isNotEmpty) {
        await getHeadCashiers(savedRegionId);
      }
    } catch (e) {
      print("Error loading head cashier data: $e");
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  /// fetch corpurate customer list

  List<CorporateCustomerModel> corporatesCustomerModelList = [];
  List<CorporateCustomerModel> filteredCorporateCustomerList = [];

  void fetchCorporateCustomer(DateTime startDate, DateTime endDate) async {
    // Adjust the range to include the entire endDate
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end =
        DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));

    print("Querying from $start to $end");

    try {
      print("Fetching corporate customers...");
      corporatesCustomerModelList.clear();
      filteredCorporateCustomerList.clear();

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
              map["CUSTOMER_NAME"]?.toString() ?? '',
              map["CUSTOMER_PHONE"]?.toString() ?? '',
              map["CUSTOMER_CATEGORY"]?.toString() ?? '',
              map["BUILDING_NAME"]?.toString() ?? '',
              map["BUILDING_NUMBER"]?.toString() ?? '',
              (map["timestamp"] as Timestamp).toDate(),
              bottleList,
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
  }

  /// search

  TextEditingController searchCorporateCustomerCT = TextEditingController();
  void searchCorporateCustomer(String query) {
    filteredCorporateCustomerList = corporatesCustomerModelList.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) || phone.contains(input);
    }).toList();
    notifyListeners();
  }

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
                      child: pw.Text('Building Name', style: pw.TextStyle(fontSize: 10))),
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
                          child:  pw.Text(customer.customerName),),

                      pw.Text(customer.customerPhone),
                      pw.Text(customer.buildingName),
                      pw.Text(customer.buildingNumber),
                      pw.Text(customer.fiveGallonBottle.isNotEmpty
                          ? '${customer.fiveGallonBottle.first.totalCount}'
                          : '0'),
                      pw.Text(customer.fiveGallonBottle.isNotEmpty
                          ? '${NumberFormat("#,##0.00").format(customer.fiveGallonBottle.first.totalPrice)} AED'
                          : '0 AED'),
                    ],
                  )),
            ],
          ),
        ]);
      },
    ));

    final bytes = await pdf.save();
    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download",
          "corporate_customers_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.pdf")
      ..click();
    html.Url.revokeObjectUrl(url);
  }
}