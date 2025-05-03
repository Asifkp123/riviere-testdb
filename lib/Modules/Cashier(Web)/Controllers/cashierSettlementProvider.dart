import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../models/cashSettleMentModel.dart';

class CashierSettlementProvider with ChangeNotifier {
  final CollectionReference _settlementReports =
  FirebaseFirestore.instance.collection('CASHIER_SETTLEMENT');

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
  }  void setSearchQuery(String query) {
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
}