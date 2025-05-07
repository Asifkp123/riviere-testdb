import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
// import 'dart:html' as html;

import '../models/cashSettleMentModel.dart';

class CashierSettlementProvider with ChangeNotifier {
  final CollectionReference _settlementReports =
  FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');
  var outputDateFormat = DateFormat('dd-MM-yyyy');

  List<CashierSettlement> _settlements = [];
  bool _isLoading = false;
  bool _hasMoreData = true;
  DocumentSnapshot? _lastDocument;
  final int _pageSize = 10; // Number of documents per page
  String _searchQuery = ''; // For search functionality
  String? _filterDate; // For filtering by date
  String? _filterCashier; // For filtering by cashier

  List<CashierSettlement> get settlements => _settlements;
  bool get isLoading => _isLoading;
  bool get hasMoreData => _hasMoreData;

  // Fetch settlements with pagination, search, and filtering
  Future<void> fetchSettlements({bool isRefresh = false}) async {
    print("Fetching settlements, isRefresh: $isRefresh");
    if (_isLoading || (!isRefresh && !_hasMoreData)) {
      print("Exiting: _isLoading: $_isLoading, _hasMoreData: $_hasMoreData");
      return;
    }

    _isLoading = true;
    if (isRefresh) {
      print("Refreshing: Clearing settlements and resetting lastDocument");
      _settlements.clear();
      _lastDocument = null;
      _hasMoreData = true;
    }
    notifyListeners();

    try {
      Query query = _settlementReports;
      print("Collection Path: ${_settlementReports.path}");
      print("Search Query: $_searchQuery");
      print("Filter Date: $_filterDate");

      // Apply date filter and order by ADDED_DATE first
      if (_filterDate != null && _filterDate!.isNotEmpty) {
        try {
          List<String> dateParts = _filterDate!.split('/');
          if (dateParts.length == 3) {
            int day = int.parse(dateParts[0]);
            int month = int.parse(dateParts[1]);
            int year = int.parse(dateParts[2]);
            DateTime startDate = DateTime(year, month, day);
            DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);
            Timestamp startTimestamp = Timestamp.fromDate(startDate);
            Timestamp endTimestamp = Timestamp.fromDate(endDate);
            print("Applying date range filter: $startTimestamp to $endTimestamp");
            // Order by ADDED_DATE first
            query = query.orderBy('ADDED_DATE');
            query = query
                .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
                .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
          } else {
            print("Invalid date format: $_filterDate");
          }
        } catch (e) {
          print("Error parsing filterDate: $e");
        }
      }

      // Apply search query if provided (search on CASHIER)
      if (_searchQuery.isNotEmpty) {
        print("Applying search query on CASHIER");
        // Add secondary ordering by CASHIER
        query = query.orderBy('CASHIER');
        query = query
            .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
      } else if (_filterDate == null || _filterDate!.isEmpty) {
        // If no date filter, order by document ID
        print("Ordering by document ID");
        query = query.orderBy(FieldPath.documentId, descending: true);
      }

      // Apply pagination
      print("Page Size: $_pageSize, Last Document: ${_lastDocument?.id}");
      query = query.limit(_pageSize);
      if (_lastDocument != null) {
        query = query.startAfterDocument(_lastDocument!);
      }

      QuerySnapshot snapshot = await query.get();
      print("Docs fetched: ${snapshot.docs.length}");

      if (snapshot.docs.isEmpty) {
        print("No more data available");
        _hasMoreData = false;
      } else {
        _lastDocument = snapshot.docs.last;
        _settlements.addAll(snapshot.docs.map((doc) {
          return CashierSettlement.fromMap(doc.data() as Map<String, dynamic>, doc.id);
        }).toList());
        print("Settlements updated: ${_settlements.length}");
      }
    } catch (e) {
      print("Error fetching settlements: $e");
    } finally {
      _isLoading = false;
      print("Loading complete, notifying listeners");
      notifyListeners();
    }
  }
  void setSearchQuery(String query) {
    _searchQuery = query;
    fetchSettlements(isRefresh: true);
  }

  // Set date filter and refresh data
  void setDateFilter(String? date) {
    _filterDate = date;
    fetchSettlements(isRefresh: true);
  }

  // Set cashier filter and refresh data
  void setCashierFilter(String? cashier) {
    _filterCashier = cashier;
    fetchSettlements(isRefresh: true);
  }

  // Clear all filters and refresh data
  void clearFilters() {
    _searchQuery = '';
    _filterDate = null;
    _filterCashier = null;
    fetchSettlements(isRefresh: true);
  }


  Future<void> generateExcel() async {
    if (_settlements.isEmpty) {
      print("No settlements data to export");
      return;
    }

    // Create a new Excel workbook
    final excel = Excel.createExcel();
    final sheet = excel['Settlements'];

    // Title
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Cashier Settlements Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

    // Headers
    final headers = [
      'Doc ID',
      'Credit Limit',
      'Route Number',
      'Region',
      'Region ID',
      'Search Type',
      'Added Date',
      'Added Time',
      'Cashier',
      'Cashier ID',
      'Cashier Phone',
      'Salesman',
      'Penalty',
      'Company Adjustment',
      'Cash Received',
      'Credit',
      'Sales by Credit',
      'Sales by Offline Coupon',
      'Sales by Online Coupon',
      'Sales by Cash',
      'Sales by Card',
      'Document ID',
    ];

    for (var i = 0; i < headers.length; i++) {
      final cell = sheet.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 2));
      cell.value = headers[i];
      cell.cellStyle = CellStyle(bold: true, horizontalAlign: HorizontalAlign.Center);
    }

    // Data Rows
    int row = 3;
    for (var settlement in _settlements) {
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row)).value =
          settlement.docId;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.creditLimit)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: row)).value =
          settlement.routeNumber.join(', ');
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: row)).value =
          settlement.region;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: row)).value =
          settlement.regionId;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row)).value =
          settlement.searchType;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: row)).value =
          DateFormat('dd/MM/yyyy').format(settlement.addedDate);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row)).value =
          settlement.addedTime;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: row)).value =
          settlement.cashier;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: row)).value =
          settlement.cashierId;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: row)).value =
      '+${settlement.cashierPhone}';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: row)).value =
          settlement.salesman;
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.penalty)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.companyAdjustment)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.cashReceived)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.credit)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByCredit)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByOfflineCoupon)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 18, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByOnlineCoupon)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 19, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByCash)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 20, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByCard)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 21, rowIndex: row)).value =
          settlement.documentId;

      row++;
    }

    // Auto column width
    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    // Save the Excel file
    try {
      final bytes = excel.save();
      if (bytes != null) {
        // final blob = html.Blob(
        //     [bytes],
        //     'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet');
        // final url = html.Url.createObjectUrlFromBlob(blob);
        // final anchor = html.AnchorElement(href: url)
        //   ..setAttribute("download",
        //       "settlements_${DateFormat('dd_MM_yyyy').format(DateTime.now())}.xlsx")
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
  void resetAndFetchPendingTaskProvider() {
    resetPendingFilters();
    fetchSettlements();
  }
  final TextEditingController searchController = TextEditingController();


  void resetPendingFilters() {

    // Reset filter fields
    _searchQuery = '';
    _filterDate = null;
    _filterCashier = null;

    // Reset pagination
    _lastDocument = null;
    _hasMoreData = true;
    searchController.clear();
    // Clear settlements list
    _settlements.clear();


    // Notify listeners to update UI
    notifyListeners();
  }}