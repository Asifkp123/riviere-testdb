import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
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
            staff.staffPhoneNumber.toLowerCase().contains(searchText)
        ).toList();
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


  List<CorporateCustomerModel> corporatesCustomerModelList=[];
  List<CorporateCustomerModel> filteredCorporateCustomerList=[];





  void fetchCorporateCustomer(DateTime startDate, DateTime endDate) async {
    // Adjust the range to include the entire endDate
    DateTime start = DateTime(startDate.year, startDate.month, startDate.day);
    DateTime end = DateTime(endDate.year, endDate.month, endDate.day).add(Duration(days: 1));

    print("Querying from $start to $end");

    try {
      print("Fetching corporate customers...");
      corporatesCustomerModelList.clear();
      filteredCorporateCustomerList.clear();

      final snapshot = await db.collection("CUSTOMERS")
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

TextEditingController searchCorporateCustomerCT=TextEditingController();
  void searchCorporateCustomer(String query) {
    filteredCorporateCustomerList = corporatesCustomerModelList.where((customer) {
      final name = customer.buildingName.toLowerCase();
      final phone = customer.customerPhone.toLowerCase();
      final input = query.toLowerCase();
      return name.contains(input) || phone.contains(input);
    }).toList();
    notifyListeners();
  }

  void filterSettlements(BuildContext context) {
    final dateProvider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    if (searchCorporateCustomerCT.text.isEmpty &&
        dateProvider.selectedDate == null ) {
      filteredCorporateCustomerList = List.from(corporatesCustomerModelList);
      notifyListeners();
      return;
    }

    filteredCorporateCustomerList = corporatesCustomerModelList.where((settlement) {
      bool matchesSearch = true;
      bool matchesDate = true;

      if (searchCorporateCustomerCT.text.isNotEmpty) {
        String searchTerm = searchCorporateCustomerCT.text.toLowerCase();
        matchesSearch =
            settlement.buildingName.toLowerCase().contains(searchTerm) ||
                settlement.customerPhone.toLowerCase().contains(searchTerm);
      }

      if ( dateProvider.selectedDate != null ) {
        matchesDate = settlement.addedTime.isAfter( dateProvider.selectedDate!) &&
            settlement.addedTime
                .isBefore( dateProvider.selectedDate!.add(const Duration(days: 1)));
      }

      return matchesSearch && matchesDate;
    }).toList();


    notifyListeners();
  }

  /// pdf & excel



  Future<void> downloadFilteredCorporateCustomerAsPDF(
      DateTime? startDate, DateTime? endDate) async {
    final pdf = pw.Document();

    pdf.addPage(pw.Page(
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              'Corporate Customer Report',
              style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 10),
            pw.Text((startDate != null && endDate != null)
                ? '${DateFormat('dd/MM/yyyy').format(startDate)} - ${DateFormat('dd/MM/yyyy').format(endDate)}'
                : 'All Dates'),
            pw.SizedBox(height: 20),
            pw.Table(
              border: pw.TableBorder.all(),
              children: [
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text('Date')),
                    pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text('Building Name')),
                    pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text('Phone Number')),
                    pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text('Total Price')),
                    pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text('Bottle Count')),
                    pw.Padding(
                        padding: const pw.EdgeInsets.all(4),
                        child: pw.Text('Due Date')),

                  ],
                ),
                ...filteredCorporateCustomerList.map((settlement) {
                  final totalPrice = settlement.fiveGallonBottle
                      .fold(0.0, (sum, b) => sum + b.totalPrice);
                  final totalCount = settlement.fiveGallonBottle
                      .fold(0.0, (sum, b) => sum + b.totalCount);

                  return pw.TableRow(
                    children: [
                      pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(DateFormat('dd/MM/yyyy')
                              .format(settlement.addedTime))),
                      pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(settlement.buildingName)),
                      pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(settlement.customerPhone)),
                      pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(
                              '${NumberFormat("#,##0.00").format(totalPrice)} AED')),
                      pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text('$totalCount Bottles')),

                      pw.Padding(
                          padding: const pw.EdgeInsets.all(4),
                          child: pw.Text(DateFormat('dd/MM/yyyy')
                              .format(settlement.addedTime))),
                    ],
                  );
                }),
              ],
            ),
          ],
        );
      },
    ));

    final bytes = await pdf.save();
    final blob = html.Blob([bytes], 'application/pdf');
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download", "CorporateCustomer_${DateTime.now()}.pdf")
      ..click();
    html.Url.revokeObjectUrl(url);
  }

  // Future<void> downloadFilteredCorporateCustomerAsExcel() async {
  //   final excel = Excel.createExcel();
  //   final sheet = excel['Corporate Customer'];
  //
  //   // Add title and style
  //   sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0)).value =
  //   'Corporate Customer Report';
  //   sheet
  //       .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
  //       .cellStyle = CellStyle(
  //     bold: true,
  //     fontSize: 14,
  //   );
  //
  //   // Add date range
  //   sheet
  //       .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1))
  //       .value = filterStartDate !=
  //       null
  //       ? '${DateFormat('dd/MM/yyyy').format(filterStartDate!)} - ${DateFormat('dd/MM/yyyy').format(filterEndDate!)}'
  //       : 'All Dates';
  //
  //   // Add summary
  //   sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 3)).value =
  //   'Total Credit Amount: ${NumberFormat("#,##0.00").format(totalCreditAmount)} AED';
  //   sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 4)).value =
  //   'Total Received Amount: ${NumberFormat("#,##0.00").format(totalReceivedAmount)} AED';
  //   sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 5)).value =
  //   'Total Pending Amount: ${NumberFormat("#,##0.00").format(totalPendingAmount)} AED';
  //
  //   // Add headers with styling
  //   final headers = [
  //     'Date',
  //     'Time',
  //     'Cashier',
  //     'Route',
  //     'Salesman',
  //     'Credit Amount',
  //     'Amount Paid',
  //     'Balance'
  //   ];
  //   for (var i = 0; i < headers.length; i++) {
  //     final cell =
  //     sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 7));
  //     cell.value = headers[i];
  //     cell.cellStyle =
  //         CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
  //   }
  //
  //   // Add data rows
  //   var row = 8;
  //   for (var settlement in filteredSettlements) {
  //     // Date
  //     sheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row))
  //         .value = DateFormat('dd/MM/yyyy').format(settlement.settlementDate);
  //
  //     // Time
  //     sheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row))
  //         .value = DateFormat('hh:mm a').format(settlement.settlementDate);
  //
  //     // Cashier
  //     sheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row))
  //         .value = settlement.addedByName;
  //
  //     // Route
  //     sheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row))
  //         .value = settlement.salesmanRoute;
  //
  //     // Salesman
  //     sheet
  //         .cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row))
  //         .value = settlement.salesmanName;
  //
  //     // Credit Amount
  //     sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row))
  //       ..value = NumberFormat("#,##0.00").format(settlement.totalCredit)
  //       ..cellStyle = CellStyle(horizontalAlign: HorizontalAlign.Right);
  //
  //     // Amount Paid
  //     sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row))
  //       ..value = NumberFormat("#,##0.00").format(settlement.receivedAmount)
  //       ..cellStyle = CellStyle(horizontalAlign: HorizontalAlign.Right);
  //
  //     // Balance
  //     sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row))
  //       ..value = NumberFormat("#,##0.00").format(settlement.pendingAmount)
  //       ..cellStyle = CellStyle(horizontalAlign: HorizontalAlign.Right);
  //
  //     row++;
  //   }
  //
  //   // Auto-fit columns
  //   sheet.setColWidth(0, 15); // Date
  //   sheet.setColWidth(1, 12); // Time
  //   sheet.setColWidth(2, 20); // Cashier
  //   sheet.setColWidth(3, 15); // Route
  //   sheet.setColWidth(4, 25); // Salesman
  //   sheet.setColWidth(5, 15); // Credit Amount
  //   sheet.setColWidth(6, 15); // Amount Paid
  //   sheet.setColWidth(7, 15); // Balance
  //
  //   try {
  //     // Save and download
  //     final bytes = excel.save();
  //     if (bytes != null) {
  //       final blob = html.Blob([
  //         bytes
  //       ], 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
  //       final url = html.Url.createObjectUrlFromBlob(blob);
  //       final anchor = html.AnchorElement(href: url)
  //         ..setAttribute("download",
  //             "credit_settlements_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx")
  //         ..style.display = 'none';
  //
  //       html.document.body?.children.add(anchor);
  //       anchor.click();
  //       html.document.body?.children.remove(anchor);
  //       html.Url.revokeObjectUrl(url);
  //     }
  //   } catch (e) {
  //     print('Error saving excel file: $e');
  //   }
  // }

}