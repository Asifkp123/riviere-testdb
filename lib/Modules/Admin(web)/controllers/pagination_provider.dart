import 'package:flutter/material.dart';

class PaginationProvider extends ChangeNotifier {
  int _currentPage = 1;
  int _itemsPerPage = 12;
  String _currentTableType = 'Sales'; // Default table type

  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  String get currentTableType => _currentTableType;

  void setTableType(String tableType) {
    if (_currentTableType != tableType) {
      _currentTableType = tableType;
      _currentPage = 1; // Reset to first page when table changes
      notifyListeners();
    }
  }

  void setPage(int page) {
    _currentPage = page;
    notifyListeners();
  }

  void nextPage(int totalPages) {
    if (_currentPage < totalPages) {
      _currentPage++;
      notifyListeners();
    }
  }

  void previousPage() {
    if (_currentPage > 1) {
      _currentPage--;
      notifyListeners();
    }
  }

  List<T> getPaginatedData<T>(List<T> items) {
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;

    if (startIndex >= items.length) {
      _currentPage = 1; // Reset to first page if current page is invalid
      return items.take(_itemsPerPage).toList();
    }

    return items.sublist(
        startIndex, endIndex > items.length ? items.length : endIndex);
  }
}
