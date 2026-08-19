import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:intl/intl.dart';
import 'package:excel/excel.dart';
import 'package:universal_html/html.dart' as html;
import 'package:flutter/foundation.dart' show kIsWeb;

import '../../../Constants/myColors.dart';
import '../../../Services/firestore_logger.dart';
import '../../Cashier(Web)/models/cashSettleMentModel.dart';

class FinanceManagerProvider with ChangeNotifier {
  /// tab for CorporateCustomers

  String _selectedTab = 'All';

  String get selectedTab => _selectedTab;

  void selectTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }
  void resetTabToAll() {
    _selectedTab = "All";
    notifyListeners();
  }

  ///view less / view more
  bool _isExpanded = false;

  bool get isExpanded => _isExpanded;

  void toggleExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  ///paymentMethod
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void updateSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  bool isSelected(int index) {
    return _selectedIndex == index;
  }
  String getSelectedPaymentMethod() {
    switch (_selectedIndex) {
      case 0:
        return 'Check';
      case 1:
        return 'Bank Transfer';
      default:
        return '';
    }
  }
  /// customer payment method update function...........

  bool isUpdatingPayment = false;
  final TextEditingController checkNumberController = TextEditingController();
  Future<void> updatePaymentFunction(
      String customerId,
      BuildContext context,
      double amount,
      String staffId,
      String staffJobRole,
      String customerName,
      String customerPhone,
      String customerRegion,
      String customerRegionId,
      String customerRouteNumber,
      ) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'updatePaymentFunction',
    );
    print("🔥 [FM Telemetry] updatePaymentFunction started (customerId=$customerId, amount=$amount)");
    try {

      isUpdatingPayment = true;
      notifyListeners();

      String id = DateTime.now().millisecondsSinceEpoch.toString();
      Map<String, dynamic> paymentUpdateData = {
        'CUSTOMER_ID': customerId,
        'CUSTOMER_NAME':customerName,
        'CUSTOMER_PHONE':customerPhone,
        "REGION":customerRegion,
        "REGION_ID":customerRegionId,
        "ROUTE_NUMBER":customerRouteNumber,
        'PAYMENT_METHOD': getSelectedPaymentMethod(),
        'PAYMENT_STATUS': 'Paid',
        'AMOUNT': amount,
        'PAYMENT_UPDATED_DATE': DateTime.now(),
        'UPDATED_BY_NAME': staffId,
        'UPDATED_BY_ID': staffJobRole,
      };

      if (_selectedIndex == 0 && checkNumberController.text.isNotEmpty) {
        paymentUpdateData['CHECK_NUMBER'] = checkNumberController.text.trim();
      }
      session.trackWrite('BILLS', id);
      await FirebaseFirestore.instance
          .collection('BILLS')
          .doc(id)
          .set(paymentUpdateData);
      checkNumberController.clear();
      _selectedIndex = 0;
      print("✅ [FM Telemetry] updatePaymentFunction completed successfully (billDocId=$id)");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [FM Telemetry] Error adding payment: $e');
    } finally {
      isUpdatingPayment = false;
      notifyListeners();
      session.end();
    }
  }

  /// credit sheet  function


  DateTime? fromDate;
  DateTime? toDate;
  List<CreditSheetModel> creditSheetList = [];
  bool isLoadingCreditSheet = false;
  bool isDownloadingExcel = false;
  String? selectedRegionId;
  String? selectedRegionName;

  void clearCreditSheetData() {
    selectedRegionId = null;
    selectedRegionName = null;
    fromDate = null;
    toDate = null;
    creditSheetList = [];
    notifyListeners();
  }

  void setCreditSheetDates(DateTime? start, DateTime? end) {
    fromDate = start;
    toDate = end;
    notifyListeners();
    if (selectedRegionId != null) {
      fetchCreditSheetDataFM(selectedRegionId!);
    }
  }

  void clearCreditSheetFilter() {
    fromDate = null;
    toDate = null;
    notifyListeners();
    if (selectedRegionId != null) {
      fetchCreditSheetDataFM(selectedRegionId!);
    }
  }

  Future<void> fetchCreditSheetDataFM(String regionId) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchCreditSheetDataFM',
    );
    print("🔥 [FM Telemetry] fetchCreditSheetDataFM started (regionId=$regionId)");
    selectedRegionId = regionId;
    isLoadingCreditSheet = true;
    creditSheetList = [];
    notifyListeners();

    try {
      final List<CreditSheetModel> tempList = [];

      session.trackQuery('STAFF_DETAILS', 'regionId: $regionId');
      final staffSnapshot = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_REGION_ID', isEqualTo: regionId)
          .where('STAFF_JOB_ROLE',
              whereIn: ["Sales Executive", "Driver", "Salesman"]).get();

      if (staffSnapshot.docs.isEmpty) {
        creditSheetList = [];
        isLoadingCreditSheet = false;
        notifyListeners();
        return;
      }

      final List<String> staffIds =
          staffSnapshot.docs.map((doc) => doc.id).toList();

      final Map<String, double> pendingAmountMap = {};

      for (int i = 0; i < staffIds.length; i += 10) {
        final chunk = staffIds.skip(i).take(10).toList();

        session.trackQuery('CASHIER_SETTLEMENT', 'chunk: ${chunk.length}');
        Query settlementQuery = FirebaseFirestore.instance
            .collection('CASHIER_SETTLEMENT')
            .where('STAFF_ID', whereIn: chunk);

        if (fromDate != null && toDate != null) {
          DateTime firstDate =
              DateTime(fromDate!.year, fromDate!.month, fromDate!.day, 0, 0, 0);
          DateTime endDate =
              DateTime(toDate!.year, toDate!.month, toDate!.day, 23, 59, 59);

          settlementQuery = settlementQuery
              .where("ADDED_BY_DATE",
                  isGreaterThanOrEqualTo: Timestamp.fromDate(firstDate))
              .where("ADDED_BY_DATE",
                  isLessThanOrEqualTo: Timestamp.fromDate(endDate));
        }

        final settlementSnapshot = await settlementQuery.get();

        for (var doc in settlementSnapshot.docs) {
          final staffId = doc['STAFF_ID'] as String?;
          final pending = (doc['PENDING_AMOUNT'] as num?)?.toDouble() ?? 0.0;

          if (staffId != null) {
            pendingAmountMap[staffId] =
                (pendingAmountMap[staffId] ?? 0.0) + pending;
          }
        }
      }

      for (var staffDoc in staffSnapshot.docs) {
        final staffId = staffDoc.id;
        final pendingAmount = pendingAmountMap[staffId] ?? 0.0;

        tempList.add(
          CreditSheetModel.fromMap(
            staffDoc.data() as Map<String, dynamic>,
            staffId,
            pendingAmount,
          ),
        );
      }

      creditSheetList = tempList;
      print("✅ [FM Telemetry] fetchCreditSheetDataFM completed: ${creditSheetList.length} items");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] Error fetching credit sheet: $e");
      creditSheetList = [];
    } finally {
      isLoadingCreditSheet = false;
      notifyListeners();
      session.end();
    }
  }

  double getTotalCreditAmount() {
    return creditSheetList.fold(0.0, (sum, item) => sum + item.amount);
  }

  Future<void> downloadCreditSheetAsExcel(BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'downloadCreditSheetAsExcel',
    );
    print("🔥 [FM Telemetry] downloadCreditSheetAsExcel started");
    if (isDownloadingExcel) return;

    isDownloadingExcel = true;
    notifyListeners();

    try {
      final excel = Excel.createExcel();
      final String sheetName = excel.getDefaultSheet()!;
      final Sheet sheetObject = excel[sheetName];

      int rowIndex = 0;

      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
          .value = 'Credit Sheet';
      rowIndex++;

      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
          .value = fromDate != null
          ? 'From: ${DateFormat('dd/MM/yyyy').format(fromDate!)}'
          : 'Filtered: Overall';
      rowIndex++;

      if (toDate != null) {
        sheetObject
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
            .value = 'To: ${DateFormat('dd/MM/yyyy').format(toDate!)}';
        rowIndex++;
      }

      rowIndex++;

      final headers = ['SL NO', 'ROUTE', 'NAME', 'AMOUNT'];

      for (int col = 0; col < headers.length; col++) {
        sheetObject
            .cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: rowIndex))
            .value = headers[col];
      }

      rowIndex++;

      for (int i = 0; i < creditSheetList.length; i++) {
        final item = creditSheetList[i];

        sheetObject
            .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
            .value = i + 1;

        sheetObject
            .cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
            .value = item.routes;

        sheetObject
            .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
            .value = item.staffName.toUpperCase();

        sheetObject
            .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
            .value = item.amount;

        rowIndex++;
      }

      rowIndex++;

      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
          .value = 'Total';

      sheetObject
          .cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
          .value = getTotalCreditAmount();

      final bytes = excel.encode();
      if (bytes != null) {
        final String fileName = "Credit_Sheet_${DateFormat('dd-MM-yyyy').format(DateTime.now())}.xlsx";
        final String mimeType = 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

        if (kIsWeb) {
          final blob = html.Blob([bytes], mimeType);
          final url = html.Url.createObjectUrlFromBlob(blob);
          html.AnchorElement(href: url)
            ..setAttribute("download", fileName)
            ..click();
          html.Url.revokeObjectUrl(url);
        } else {
          // Fallback if not on web
          print("Save file offline / share");
        }
      }
      print("✅ [FM Telemetry] downloadCreditSheetAsExcel completed");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [FM Telemetry] Error downloading Excel: $e');
    } finally {
      isDownloadingExcel = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> selectDateRange(BuildContext context) async {
    PickerDateRange? pickedRange;

    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                "Select Date Range",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                ),
              ),
              content: SizedBox(
                width: 300,
                height: 350,
                child: SfDateRangePicker(
                  headerStyle: DateRangePickerHeaderStyle(
                    textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  monthCellStyle: DateRangePickerMonthCellStyle(
                    blackoutDateTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    disabledDatesTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    leadingDatesTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    weekendTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    todayTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    trailingDatesTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                    specialDatesTextStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  rangeSelectionColor: blue3F9D.withOpacity(0.1),
                  todayHighlightColor: blue3F9D,
                  selectionColor: blue3F9D,
                  startRangeSelectionColor: blue3F9D,
                  endRangeSelectionColor: blue3F9D,
                  rangeTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  selectionMode: DateRangePickerSelectionMode.range,
                  initialSelectedRange: fromDate != null && toDate != null
                      ? PickerDateRange(fromDate!, toDate!)
                      : null,
                  minDate: DateTime(2020),
                  maxDate: DateTime.now(),
                  onSelectionChanged:
                      (DateRangePickerSelectionChangedArgs args) {
                    setDialogState(() {
                      pickedRange = args.value;
                    });
                  },
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(
                    "Cancel",
                    style: GoogleFonts.poppins(color: blue3F9D),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue3F9D,
                  ),
                  onPressed: (pickedRange != null &&
                          pickedRange!.startDate != null &&
                          pickedRange!.endDate != null)
                      ? () {
                          if (pickedRange != null) {
                            final selectedStart = pickedRange!.startDate!;
                            final selectedEnd =
                                pickedRange!.endDate ?? pickedRange!.startDate!;

                            Navigator.pop(dialogContext);

                            setCreditSheetDates(selectedStart, selectedEnd);
                          }
                        }
                      : null,
                  child: Text(
                    "OK",
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
