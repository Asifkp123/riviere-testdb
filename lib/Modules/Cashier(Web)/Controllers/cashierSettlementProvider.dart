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
    if (_isLoading || (!isRefresh && !_hasMoreData)) return;

    _isLoading = true;
    if (isRefresh) {
      _settlements.clear();
      _lastDocument = null;
      _hasMoreData = true;
    }
    notifyListeners();

    try {
      Query query = _settlementReports;

      // Apply search query if provided (search on CASHIER)
      if (_searchQuery.isNotEmpty) {
        print("hererer");

        query = query
            .orderBy('CASHIER') // Order by CASHIER to match the range query
            .where('CASHIER', isGreaterThanOrEqualTo: _searchQuery)
            .where('CASHIER', isLessThanOrEqualTo: '$_searchQuery\uf8ff');
      } else {
        // If no search query, order by document ID as before
        query = query.orderBy(FieldPath.documentId, descending: true);
      }

      // Apply filters if provided
// Apply date filter
      if (_filterDate != null && _filterDate!.isNotEmpty) {
        String formattedDate = _filterDate!;
        // If _filterDate is in "2025-05-03" format, convert to "03/05/2025"
        try {
          DateTime parsedDate = DateTime.parse(_filterDate!);
          formattedDate = "${parsedDate.day.toString().padLeft(2, '0')}/${parsedDate.month.toString().padLeft(2, '0')}/${parsedDate.year}";
        } catch (e) {
          print("Error parsing filterDate: $e");
        }
        print("Applying date filter: $formattedDate");
        query = query.where('ADDED_DATE', isEqualTo: formattedDate);
      }      // if (_filterCashier != null && _filterCashier!.isNotEmpty) {
      //   query = query.where('CASHIER', isEqualTo: _filterCashier);
      // }

      // Apply pagination
      query = query.limit(_pageSize);
      if (_lastDocument != null) {
        query = query.startAfterDocument(_lastDocument!);
      }

      QuerySnapshot snapshot = await query.get();

      if (snapshot.docs.isEmpty) {
        _hasMoreData = false;
      } else {
        _lastDocument = snapshot.docs.last;
        _settlements.addAll(snapshot.docs.map((doc) {
          return CashierSettlement.fromMap(doc.data() as Map<String, dynamic>, doc.id);
        }).toList());
      }
    } catch (e) {
      print("Error fetching settlements: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  // Set search query and refresh data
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
}