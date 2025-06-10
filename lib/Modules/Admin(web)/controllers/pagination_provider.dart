import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../Sales Executive/models/EnquiryModel.dart';

class PaginationProvider extends ChangeNotifier {
  int _currentPage = 1;
  int _itemsPerPage = 10;
  String _currentTableType = 'Sales';

  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  String get currentTableType => _currentTableType;

  void setTableType(String tableType) {
    if (_currentTableType != tableType) {
      _currentTableType = tableType;
      _currentPage = 1;
      notifyListeners();
    }
  }

  void setPage(int page, {int? totalItems}) {
    print('Setting page to: $page');
    if (totalItems != null) {
      final totalPages = (totalItems / _itemsPerPage).ceil();
      _currentPage = page.clamp(1, totalPages);
    } else {
      _currentPage = page;
    }
    notifyListeners();
  }

  void nextPage(int totalPages) {
    print('Next page called, currentPage: $_currentPage, totalPages: $totalPages');
    if (_currentPage < totalPages) {
      _currentPage++;
      notifyListeners();
    }
  }

  void previousPage({int? totalItems}) {
    print('Previous page called, currentPage: $_currentPage');
    if (_currentPage > 1) {
      _currentPage--;
      if (totalItems != null) {
        final totalPages = (totalItems / _itemsPerPage).ceil();
        _currentPage = _currentPage.clamp(1, totalPages);
      }
      notifyListeners();
    }
  }

  List<T> getPaginatedData<T>(List<T> items) {
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;

    if (startIndex >= items.length) {
      print('Resetting page: startIndex $startIndex is out of bounds');
      _currentPage = 1;

        notifyListeners();

      return items.take(_itemsPerPage).toList();
    }

    return items.sublist(
        startIndex, endIndex > items.length ? items.length : endIndex);
  }

  List<EnquiryModel> getPaginatedEnquiries(List<EnquiryModel> enquiries) {
    print('Current Page: $_currentPage, Items per Page: $_itemsPerPage, Enquiries Length: ${enquiries.length}');
    if (enquiries.isEmpty) {
      return [];
    }
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    if (startIndex >= enquiries.length) {
      print('Resetting page: startIndex $startIndex is out of bounds');
      _currentPage = 1;

        notifyListeners();

      return enquiries.take(_itemsPerPage).toList();
    }
    final endIndex = math.min(startIndex + _itemsPerPage, enquiries.length);
    return enquiries.sublist(startIndex, endIndex);
  }
}