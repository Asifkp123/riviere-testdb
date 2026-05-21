import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:excel/excel.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

import '../../Head Cashier/model/StaffNameModel.dart';
import '../models/cashSettleMentModel.dart';

class CashierSettlementProvider with ChangeNotifier {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final CollectionReference _settlementReports = FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');
  var outputDateFormat = DateFormat('dd-MM-yyyy');
  var outputMonthFormat = DateFormat('MMMM yyyy');

  String loadingArrowDirection = '';

  List<CashierSettlement> _settlements = [];
  bool _isLoading = false;
  bool _hasMoreData = true;
  DocumentSnapshot? _lastDocument;
  final int _pageSize = 6;
  int _currentPageIndex = 1;
  int _totalDocs = 0;
  String _searchQuery = '';
  String? _filterDate;
  String? _filterCashier;
  List<List<DocumentSnapshot>> _settlementPages = [];

  List<CashierSettlement> get settlements => _settlements;
  bool get isLoading => _isLoading;
  bool get hasMoreData => _hasMoreData;
  int get currentPageIndex => _currentPageIndex;
  int get pageSize => _pageSize;
  int get totalDocs => _totalDocs;

  Future<void> fetchTotalDocCount({required String from}) async {
    Query query = _settlementReports;
    String? userRegionId;
    if (from == "head") {
      print("Search Query From Head  Working........");
      SharedPreferences prefs = await SharedPreferences.getInstance();
      userRegionId = prefs.getString('staffRegionId');
    } else {
      print("Search Query From Non Head  Working........");
      SharedPreferences prefs = await SharedPreferences.getInstance();
      userRegionId = prefs.getString('regionId');
    }



    if (userRegionId != null && userRegionId.isNotEmpty) {
      query = query.where('REGION_ID', isEqualTo: userRegionId);
    }
    if (filterSelectedStaffType != null && filterSelectedStaffType!.isNotEmpty) {
      if (filterSelectedStaffType == "Cashier") {
        // For Cashier, filter by CASHIER_ID if selectedStaffId is provided
        if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
          print("Applied Cashier ID filter: $selectedStaffId");
          query = query.where('CASHIER_ID', isEqualTo: selectedStaffId);
        }
      } else {
        // For other staff types, filter by STAFF_JOB_ROLE
        print("Applied Staff Type filter: $filterSelectedStaffType");
        query = query.where('STAFF_JOB_ROLE', isEqualTo: filterSelectedStaffType);

        // 4. Staff ID Filter (from selected staff) - only for non-Cashier types
        if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
          print("Applied Staff ID filter: $selectedStaffId");
          query = query.where('STAFF_ID', isEqualTo: selectedStaffId);
        }
      }
    }

    if (_searchQuery.isNotEmpty) {
      String searchQuery = _searchQuery.trim();

      if (searchQuery.isNotEmpty) {
        searchQuery =
            searchQuery[0].toUpperCase() + searchQuery.substring(1);
      }
      query = query
          .where('CASHIER', isGreaterThanOrEqualTo: searchQuery)
          .where('CASHIER', isLessThanOrEqualTo: '$searchQuery\uf8ff');
    }
    else if (startSettlementDate != null && endSettlementDate!=null) {
      try {

        DateTime day = startSettlementDate??DateTime.now();
        DateTime end = endSettlementDate??DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate = DateTime(
          end.year,
          end.month,
          end.day,
          23, 59, 59, 999,
        );
          Timestamp startTimestamp = Timestamp.fromDate(firstDate);
          Timestamp endTimestamp = Timestamp.fromDate(endDate);
          query = query
              .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
              .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);

        // List<String> dateParts = _filterDate!.split('/');
        // if (dateParts.length == 3) {
        //   int day = int.parse(dateParts[0]);
        //   int month = int.parse(dateParts[1]);
        //   int year = int.parse(dateParts[2]);
        //   DateTime startDate = DateTime(year, month, day);
        //   DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);
        //   Timestamp startTimestamp = Timestamp.fromDate(startDate);
        //   Timestamp endTimestamp = Timestamp.fromDate(endDate);
        //   query = query
        //       .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
        //       .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
        // }
      } catch (e) {
        print("Error parsing filterDate: $e");
      }
    }


    if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
      query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
    }

    AggregateQuerySnapshot snapshot = await query.count().get();
    _totalDocs = snapshot.count ?? 0;
    print("cfvrgjuhtriugh$_totalDocs");
    notifyListeners();
  }

  void _processFetchedSettlements(List<DocumentSnapshot> docs) {
    _settlements.clear();
    _settlements.addAll(docs.map((doc) {
      return CashierSettlement.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    }).toList());
  }

  // Future<void> fetchSettlements({bool isRefresh = false, int? pageNumber}) async {
  //   if (_isLoading && !isRefresh) return;
  //   print("Fetching settlements, isRefresh: $isRefresh, pageNumber: $pageNumber");
  //
  //   _isLoading = true;
  //   notifyListeners();
  //
  //   if (isRefresh) {
  //     print("Refreshing: Clearing settlements and resetting pagination");
  //     _settlements.clear();
  //     _settlementPages.clear();
  //     _lastDocument = null;
  //     _hasMoreData = true;
  //     _currentPageIndex = 1;
  //   }
  //
  //   if (pageNumber != null && pageNumber <= _settlementPages.length) {
  //     print("Using cached page: pageNumber=$pageNumber, _currentPageIndex=$_currentPageIndex");
  //     _currentPageIndex = pageNumber;
  //     _lastDocument = _settlementPages[pageNumber - 1].isNotEmpty ? _settlementPages[pageNumber - 1].last : null;
  //     _hasMoreData = pageNumber < (totalDocs / pageSize).ceil();
  //     _processFetchedSettlements(_settlementPages[pageNumber - 1]);
  //     _isLoading = false;
  //     notifyListeners();
  //     return;
  //   }
  //
  //
  //   try {
  //     Query query = _settlementReports;
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     String? userRegionId = prefs.getString('regionId');
  //     print("region id............" + userRegionId!);
  //
  //     if (userRegionId != null && userRegionId.isNotEmpty) {
  //       query = query.where('REGION_ID', isEqualTo: userRegionId);
  //     }
  //     if (_filterDate != null && _filterDate!.isNotEmpty) {
  //       try {
  //         List<String> dateParts = _filterDate!.split('/');
  //         if (dateParts.length == 3) {
  //           int day = int.parse(dateParts[0]);
  //           int month = int.parse(dateParts[1]);
  //           int year = int.parse(dateParts[2]);
  //           DateTime startDate = DateTime(year, month, day);
  //           DateTime endDate = DateTime(year, month, day, 23, 59, 59, 999);
  //           Timestamp startTimestamp = Timestamp.fromDate(startDate);
  //           Timestamp endTimestamp = Timestamp.fromDate(endDate);
  //           query = query.orderBy('ADDED_DATE');
  //           query = query
  //               .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
  //               .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
  //         }
  //       } catch (e) {
  //         print("Error parsing filterDate: $e");
  //       }
  //     }
  //
  //     if (_searchQuery.isNotEmpty) {
  //       query = query.orderBy('CASHIER');
  //       query = query
  //           .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
  //           .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
  //     } else if (_filterDate == null || _filterDate!.isEmpty) {
  //       query = query.orderBy(FieldPath.documentId, descending: true);
  //     }
  //     if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
  //       query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
  //     }
  //     query = query.limit(_pageSize);
  //     if (_lastDocument != null && pageNumber == null) {
  //       query = query.startAfterDocument(_lastDocument!);
  //     }
  //
  //     QuerySnapshot snapshot = await query.get();
  //     if (snapshot.docs.isEmpty) {
  //       _hasMoreData = false;
  //     } else {
  //       _lastDocument = snapshot.docs.last;
  //       if (pageNumber == null || pageNumber > _settlementPages.length) {
  //         _settlementPages.add(snapshot.docs);
  //         _currentPageIndex = pageNumber ?? 1;
  //       }
  //       _processFetchedSettlements(snapshot.docs);
  //       _hasMoreData = snapshot.docs.length == _pageSize && _currentPageIndex < (totalDocs / pageSize).ceil();
  //     }
  //   } catch (e) {
  //     print("Error fetching settlements: $e");
  //   } finally {
  //     _isLoading = false;
  //     notifyListeners();
  //   }
  // }
  Future<void> fetchSettlements({bool isRefresh = false, int? pageNumber, required String from}) async {
    if (_isLoading) return;
    print("Fetching settlements, isRefresh: $isRefresh, pageNumber: $pageNumber");

    _isLoading = true;
    notifyListeners();

    if (isRefresh) {
      print("Refreshing: Clearing settlements and resetting pagination");
      _settlements.clear();
      _settlementPages.clear();
      _lastDocument = null;
      _hasMoreData = true;
      _currentPageIndex = 1;
    }

    if (pageNumber != null && pageNumber <= _settlementPages.length) {
      print("Using cached page: $pageNumber");
      _currentPageIndex = pageNumber;
      _lastDocument = _settlementPages[pageNumber - 1].isNotEmpty
          ? _settlementPages[pageNumber - 1].last
          : null;
      _hasMoreData = pageNumber < (totalDocs / pageSize).ceil();
      _processFetchedSettlements(_settlementPages[pageNumber - 1]);
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      Query query = _settlementReports;

      String? userRegionId;

      if (from == "head") {
        print("Search Query From Head  Working........");
        SharedPreferences prefs = await SharedPreferences.getInstance();
        userRegionId = prefs.getString('staffRegionId');
      } else {
        print("Search Query From Non Head  Working........");
        SharedPreferences prefs = await SharedPreferences.getInstance();
        userRegionId = prefs.getString('regionId');
      }

      // 1. Region Filter
      if (userRegionId != null && userRegionId.isNotEmpty) {
        print("Search Query Filter Region Id $userRegionId Working........");
        query = query.where('REGION_ID', isEqualTo: userRegionId);
      }

      // 2. Route Filter
      if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
        print("Search Query Filter Rout Working........");
        query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
      }

      // 3. Staff Type Filter (STAFF_JOB_ROLE) or Cashier ID Filter
      if (filterSelectedStaffType != null && filterSelectedStaffType!.isNotEmpty) {
        if (filterSelectedStaffType == "Cashier") {
          // For Cashier, filter by CASHIER_ID if selectedStaffId is provided
          if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
            print("Applied Cashier ID filter: $selectedStaffId");
            query = query.where('CASHIER_ID', isEqualTo: selectedStaffId);
          }
        } else {
          // For other staff types, filter by STAFF_JOB_ROLE
          print("Applied Staff Type filter: $filterSelectedStaffType");
          query = query.where('STAFF_JOB_ROLE', isEqualTo: filterSelectedStaffType);

          // 4. Staff ID Filter (from selected staff) - only for non-Cashier types
          if (selectedStaffId != null && selectedStaffId!.isNotEmpty) {
            print("Applied Staff ID filter: $selectedStaffId");
            query = query.where('STAFF_ID', isEqualTo: selectedStaffId);
          }
        }
      }
      // ✅ FILTER CHECKS
      bool hasSearchQuery = _searchQuery.trim().isNotEmpty;
      bool hasMonthFilter = _selectedMonth != null;
      bool hasDateFilter = startSettlementDate != null && endSettlementDate != null;

// ✅ SEARCH (TOP PRIORITY)
      if (hasSearchQuery) {
        print("Search Query Working........");

        String searchQuery = _searchQuery.trim();
        print("Search Query1 Working........");
        if (searchQuery.isNotEmpty) {
          searchQuery =_searchQuery;
              // searchQuery[0].toUpperCase() + searchQuery.substring(1);
          print("Search Query $searchQuery Working........");
        }

        query = query
            .orderBy('CASHIER')
            .where('CASHIER', isGreaterThanOrEqualTo: searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$searchQuery\uf8ff');
        print("Search Query ${query.snapshots().length} Working........");
      }// ✅ DATE FILTER
      else if (hasDateFilter) {
        print("Date Search Working........");

        DateTime startDate = DateTime(
          startSettlementDate!.year,
          startSettlementDate!.month,
          startSettlementDate!.day,
        );

        DateTime endDate = DateTime(
          endSettlementDate!.year,
          endSettlementDate!.month,
          endSettlementDate!.day,
          23, 59, 59, 999,
        );

        query = query
            .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
            .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endDate));
      }

// // ✅ MONTH FILTER
//        if (hasMonthFilter) {
//         print("Month Searching Working........");
//
//         DateTime startDate = DateTime(_selectedMonth!.year, _selectedMonth!.month, 1);
//         DateTime endDate = DateTime(_selectedMonth!.year, _selectedMonth!.month + 1, 0, 23, 59, 59, 999);
//
//         query = query
//             .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
//             .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endDate));
//       }



// ✅ DEFAULT
      if(!hasSearchQuery) {
        print("DEfault worked");
        query = query.orderBy('ADDED_DATE', descending: true);
      }


if(!hasSearchQuery) {
  // 8. Pagination
  query = query.limit(_pageSize);
}
      if (_lastDocument != null && (pageNumber == null || pageNumber > _settlementPages.length)) {
        query = query.startAfterDocument(_lastDocument!);
      }

      print("Executing query...");
      QuerySnapshot snapshot = await query.get();
      print("Documents fetched: ${snapshot.docs.length}");

      if (snapshot.docs.isEmpty) {
        print("No documents found");
        _hasMoreData = false;
      } else {
        _lastDocument = snapshot.docs.last;

        if (pageNumber == null || pageNumber > _settlementPages.length) {
          _settlementPages.add(snapshot.docs);
          _currentPageIndex = _settlementPages.length;
        }

        _processFetchedSettlements(snapshot.docs);
        _hasMoreData = snapshot.docs.length == _pageSize &&
            _currentPageIndex < (totalDocs / pageSize).ceil();

        print("Current page: $_currentPageIndex, Has more: $_hasMoreData");
      }
    } catch (e) {
      print("Error fetching settlements: $e");
      print("Error details: ${e.toString()}");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

// Method to clear month filter
  void clearMonthFilter() {
    _selectedMonth = null;
    selectedMonth = null;
    notifyListeners();
    fetchSettlements(isRefresh: true,from: 'head');
  }

  Future<void> fetchNextPage() async {
    if (_isLoading || !_hasMoreData) return;
    print("Next page fetch started");

    loadingArrowDirection = 'next';
    _isLoading = true;
    notifyListeners();

    try {
      Query query = _settlementReports;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userRegionId = prefs.getString('regionId');
          query=query.where('REGION_ID', isEqualTo: userRegionId);
      if (startSettlementDate != null && endSettlementDate!=null) {
        try {
          List<String> dateParts = _filterDate!.split('/');

          DateTime startDate = DateTime(
            startSettlementDate!.year,
            startSettlementDate!.month,
            startSettlementDate!.day,
          );

          DateTime endDate = DateTime(
            endSettlementDate!.year,
            endSettlementDate!.month,
            endSettlementDate!.day,
            23, 59, 59, 999,
          );
            Timestamp startTimestamp = Timestamp.fromDate(startDate);
            Timestamp endTimestamp = Timestamp.fromDate(endDate);

            query = query
                .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
                .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp)
                .orderBy('ADDED_DATE',descending: true);

        } catch (e) {
          print("Error parsing filterDate: $e");
        }
      }

      if (_searchQuery.isNotEmpty) {
        query = query.orderBy('CASHIER');
        query = query
            .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
      } else if (startSettlementDate == null || endSettlementDate==null) {
        print("worked-------------------------");
        query = query.orderBy(FieldPath.documentId, descending: true);
      }
      query = query.limit(_pageSize);
      query = query.startAfterDocument(_lastDocument!);

      final snapshot = await query.get();

      if (snapshot.docs.isNotEmpty) {
        _settlementPages.add(snapshot.docs);
        _lastDocument = snapshot.docs.last;
        _currentPageIndex++;
        _processFetchedSettlements(snapshot.docs);
        _hasMoreData = snapshot.docs.length == _pageSize && _currentPageIndex < (totalDocs / pageSize).ceil();
        print("Fetched ${snapshot.docs.length} documents for page $_currentPageIndex");
      } else {
        _hasMoreData = false;
        print("No more documents to load");
      }
    } catch (error) {
      print("Failed to fetch next page: $error");
    } finally {
      _isLoading = false;
      loadingArrowDirection = '';
      notifyListeners();
    }
  }

  Future<void> fetchPreviousPage() async {
    if (_currentPageIndex <= 1 || _isLoading) return;
    print("Previous page fetch started");

    loadingArrowDirection = 'previous';
    _isLoading = true;
    notifyListeners();

    try {
      _currentPageIndex--;
      _lastDocument = _settlementPages[_currentPageIndex - 1].isNotEmpty
          ? _settlementPages[_currentPageIndex - 1].last
          : null;
      _processFetchedSettlements(_settlementPages[_currentPageIndex - 1]);
      _hasMoreData = _currentPageIndex < (totalDocs / pageSize).ceil();
    } catch (error) {
      print("Failed to fetch previous page: $error");
    } finally {
      _isLoading = false;
      loadingArrowDirection = '';
      notifyListeners();
    }
  }

  Timer? _debounceTimer;
  void setSearchQuery(String query) {
    _searchQuery = query;

    if (_debounceTimer?.isActive ?? false) {
      _debounceTimer!.cancel();
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      fetchSettlements(isRefresh: true,from: 'cashier');
      fetchTotalDocCount(from: 'cashier');
    });

    notifyListeners();
  }

  void setDateFilter(String? date) {
    _filterDate = date;
    fetchSettlements(isRefresh: true,from: 'cashier');
    fetchTotalDocCount(from: 'cashier');
  }


  void setHeadDateFilter(DateTime selectedStart,DateTime selectedEnd) {
    tempStartSettlementDate = selectedStart;
    tempEndSettlementDate = selectedEnd;
   notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _filterDate = null;
    _filterCashier = null;
    fetchSettlements(isRefresh: true,from: 'cashier');
    fetchTotalDocCount(from: 'cashier');
  }

  Future<void> generateExcel() async {
    if (_settlements.isEmpty) {
      print("No settlements data to export");
      return;
    }
    await _fetchAllSettlementsForExport();
    final excel = Excel.createExcel();
    final sheet = excel['Settlements'];

    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .value = 'Cashier Settlements Report';
    sheet
        .cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0))
        .cellStyle = CellStyle(bold: true, fontSize: 14);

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
      'Receivable Amount',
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
      '${NumberFormat("#,##0.00").format(settlement.totalSalesAmount)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.credit)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByCredit)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 18, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByOfflineCoupon)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 19, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByOnlineCoupon)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 20, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByCash)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 21, rowIndex: row)).value =
      '${NumberFormat("#,##0.00").format(settlement.salesByCard)} AED';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 22, rowIndex: row)).value =
          settlement.documentId;

      row++;
    }

    for (int i = 0; i < headers.length; i++) {
      sheet.setColAutoFit(i);
    }

    try {
      final bytes = excel.save();
      if (bytes != null) {

        // File saving logic (commented out as in original)
      }
    } catch (e) {
      print('Error downloading Excel: $e');
    }
  }
  Future<void> _fetchAllSettlementsForExport() async {
    print("Fetching all settlements for export...");

    try {
      Query query = _settlementReports;

      // 1. Region Filter
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userRegionId = prefs.getString('regionId');
      print("Export - Region ID: $userRegionId");

      if (userRegionId != null && userRegionId.isNotEmpty) {
        query = query.where('REGION_ID', isEqualTo: userRegionId);
      }

      if (_selectedRouteNo != null && _selectedRouteNo!.isNotEmpty) {
        query = query.where('ROUTE_NUMBER', arrayContains: _selectedRouteNo);
      }


      bool hasDateFilter = startSettlementDate != null && endSettlementDate != null;

      if (hasDateFilter) {
        print("Export - Date Range Filter Working........");

        DateTime startDate = DateTime(
          startSettlementDate!.year,
          startSettlementDate!.month,
          startSettlementDate!.day,
        );

        DateTime endDate = DateTime(
          endSettlementDate!.year,
          endSettlementDate!.month,
          endSettlementDate!.day,
          23, 59, 59, 999,
        );

        query = query
            .where('ADDED_DATE', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate))
            .where('ADDED_DATE', isLessThanOrEqualTo: Timestamp.fromDate(endDate));
      }

      else if (_filterDate != null && _filterDate!.isNotEmpty) {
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
            query = query.orderBy('ADDED_DATE');
            query = query
                .where('ADDED_DATE', isGreaterThanOrEqualTo: startTimestamp)
                .where('ADDED_DATE', isLessThanOrEqualTo: endTimestamp);
          }
        } catch (e) {
          print("Error parsing filterDate: $e");
        }
      }

      // 4. Search Filter
      if (_searchQuery.isNotEmpty) {
        query = query.orderBy('CASHIER');
        query = query
            .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
      }

      else if (!hasDateFilter && (_filterDate == null || _filterDate!.isEmpty)) {
        query = query.orderBy(FieldPath.documentId, descending: true);
      }


      QuerySnapshot snapshot = await query.get();

      _settlements.clear();
      _processFetchedSettlements(snapshot.docs);

      print("Fetched ${snapshot.docs.length} documents for export");

    } catch (e) {
      print("Error fetching all settlements for export: $e");
    }
  }
  void resetAndFetchPendingTaskProvider({required String from}) {
    resetPendingFilters();
    fetchSettlements(isRefresh: true,from: from);
    fetchTotalDocCount(from: from);
  }

  final TextEditingController searchController = TextEditingController();
  DateTime? startSettlementDate;
  DateTime? endSettlementDate;
  DateTime? tempStartSettlementDate;
  DateTime? tempEndSettlementDate;
  void resetPendingFilters() {

    _searchQuery = '';
    _filterDate = null;
    _filterCashier = null;
    _lastDocument = null;
    _hasMoreData = true;;
    searchController.clear();
    _settlements.clear();
    _settlementPages.clear();
    notifyListeners();
  }

  String? _selectedRouteNo;
  List<Map<String, dynamic>> _routes = [];

  String? get selectedRouteNo => _selectedRouteNo;
  List<Map<String, dynamic>> get routes => _routes;

  void setSelectedRouteNo(String? routeNo) {
    _selectedRouteNo = routeNo;
    notifyListeners();
  }

  Future<void> fetchRoutes(String regionId) async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('ROUTES')
          .where('REGION_ID', isEqualTo: regionId)
          .get();

      Map<String, Map<String, dynamic>> uniqueRoutes = {};

      for (var doc in snapshot.docs) {
        String routeNo = doc['ROUTE_NO'] as String;
        print("Fetched ROUTE_NO: $routeNo");

        uniqueRoutes[routeNo] = {
          'ROUTE_NO': routeNo,
        };
      }

      _routes = uniqueRoutes.values.toList();

      if (_selectedRouteNo != null && !uniqueRoutes.containsKey(_selectedRouteNo)) {
        _selectedRouteNo = null;
      }

      notifyListeners();
    } catch (e) {
      print("Error fetching routes: $e");
      _routes = [];
      _selectedRouteNo = null;
      notifyListeners();
    }
  }

  ValueNotifier<String?> selectedStaffType = ValueNotifier<String?>(null);
  String? filterSelectedStaffType ;
  String? tempFilterSelectedStaffType ;

  TextEditingController staffName = TextEditingController();
  bool _hasSearched = false;
  bool get hasSearched => _hasSearched;

  List<StaffNameModel> _staffList = [];
  List<StaffNameModel> get staffList => _staffList;

  String? _selectedStaffName;
  String? get selectedStaffName => _selectedStaffName;
  String? _tempSelectedStaffName;
  String? get tempSelectedStaffName => _tempSelectedStaffName;

  Future<void> getStaff(String from) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String regionID = prefs.getString('staffRegionId').toString();

    try {
      _staffList.clear();
      _selectedStaffName = null;
      _tempSelectedStaffName = null;
      notifyListeners();

      String searchType;
      if (from == "Executive") {
        searchType = "Sales Executive";
      } else if (from == "Driver") {
        searchType = "Driver";
      } else if (from == "Cashier") {
        searchType = "Cashier";
      } else {
        searchType = "Salesman";
      }

      final QuerySnapshot adminSnapshot = await db
          .collection("STAFF_DETAILS")
          .where("STAFF_REGION_ID", isEqualTo: regionID)
          .where("STAFF_JOB_ROLE", isEqualTo: searchType)
          .where("STATUS", isEqualTo: "ACTIVE")
          .get();

      for (var doc in adminSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        StaffNameModel staff = StaffNameModel(
          data["STAFF_ID"] ?? "",
          data["STAFF_NAME"] ?? "",
          data["STAFF_JOB_ROLE"] ?? "",
          data["STAFF_REGION_ID"] ?? "",
          data["STAFF_REGION"] ?? "",
        );

        _staffList.add(staff);
      }

      print(_staffList.length.toString() + ' F RFRFMRKFR ');

      // 🔥 VERY IMPORTANT FIX
      _hasSearched = true;

      notifyListeners();
    } catch (e) {
      print("Error fetching : $e");
      notifyListeners();
    }
  }

  String? selectedStaffId;
  String? tempSelectedStaffId;
  void setSelectedStaff(String name, String id) {
    _selectedStaffName = name;
    tempSelectedStaffId = id;
    notifyListeners();
  }

  void clearDropdownData() {
    _hasSearched = false;
    _staffList = [];
    _selectedStaffName = null;
    _tempSelectedStaffName = null;
    selectedStaffId = null;
    tempSelectedStaffId = null;
    selectedStaffType=ValueNotifier<String?>(null);
    _selectedMonth = null;
    selectedMonth = '';
    _selectedMonth = null;
    selectedMonth = null;

    // Clear date filter
    _filterDate = null;

    // Clear route filter
    _selectedRouteNo = null;

    // Clear staff type filter
    filterSelectedStaffType = null;
    tempFilterSelectedStaffType = null;

    // Clear staff ID filter
    selectedStaffId = null;
    tempSelectedStaffId = null;
    // Clear search query
    _searchQuery = '';
  }
  DateTime? _selectedMonth;
  DateTime? get selectedMonthDate => _selectedMonth!;
  String? selectedMonth;
  Future<void> selectMonth(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: _selectedMonth ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedMonth = pickedDate;
      // ✅ Start of month
      tempStartSettlementDate = DateTime(
        pickedDate.year,
        pickedDate.month,
        1,
      );

      // ✅ End of month
      tempEndSettlementDate = DateTime(
        pickedDate.year,
        pickedDate.month + 1,
        0, // 0 gives last day of previous month
      );

      selectedMonth = outputMonthFormat.format(pickedDate);
    notifyListeners();
    }
  }




}
