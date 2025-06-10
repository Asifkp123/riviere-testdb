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
    print('Setting page to: $page, totalItems: $totalItems');
    if (totalItems != null) {
      final totalPages = (totalItems / _itemsPerPage).ceil();
      _currentPage = page.clamp(1, totalPages);
    } else {
      _currentPage = page;
    }
    print('New currentPage: $_currentPage');
    notifyListeners();
  }

  void nextPage(int totalItems) {
    final totalPages = (totalItems / _itemsPerPage).ceil();
    print('Next page called, currentPage: $_currentPage, totalPages: $totalPages, totalItems: $totalItems');
    if (_currentPage < totalPages) {
      _currentPage++;
      notifyListeners();
    }
  }

  void previousPage({int? totalItems}) {
    print('Previous page called, currentPage: $_currentPage, totalItems: $totalItems');
    if (_currentPage > 1) {
      _currentPage--;
      if (totalItems != null) {
        final totalPages = (totalItems / _itemsPerPage).ceil();
        _currentPage = _currentPage.clamp(1, totalPages);
      }
      notifyListeners();
    }
  }

  // New method to adjust page based on enquiries list
  void adjustPageForEnquiries(List<EnquiryModel> enquiries) {
    print('Adjusting page for enquiries: length=${enquiries.length}, currentPage: $_currentPage');
    if (enquiries.isEmpty && _currentPage != 1) {
      _currentPage = 1;
      notifyListeners();
      return;
    }

    final totalPages = (enquiries.length / _itemsPerPage).ceil();
    if (_currentPage > totalPages && totalPages > 0) {
      _currentPage = totalPages;
      notifyListeners();
    } else if (_currentPage < 1) {
      _currentPage = 1;
      notifyListeners();
    }
  }

  List<EnquiryModel> getPaginatedEnquiries(List<EnquiryModel> enquiries) {
    print('getPaginatedEnquiries: Current Page: $_currentPage, Items per Page: $_itemsPerPage, Enquiries Length: ${enquiries.length}');

    if (enquiries.isEmpty) {
      return [];
    }

    final startIndex = (_currentPage - 1) * _itemsPerPage;
    if (startIndex >= enquiries.length) {
      return enquiries.take(_itemsPerPage).toList();
    }

    final endIndex = math.min(startIndex + _itemsPerPage, enquiries.length);
    return enquiries.sublist(startIndex, endIndex);
  }

  List<T> getPaginatedData<T>(List<T> items) {
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;

    print('getPaginatedData: Current Page: $_currentPage, Items per Page: $_itemsPerPage, Items Length: ${items.length}');

    if (items.isEmpty) {
      if (_currentPage != 1) {
        _currentPage = 1;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          notifyListeners();
        });
      }
      return [];
    }

    final totalPages = (items.length / _itemsPerPage).ceil();
    if (_currentPage > totalPages) {
      print('Adjusting page: currentPage $_currentPage exceeds totalPages $totalPages');
      _currentPage = totalPages > 0 ? totalPages : 1;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }

    if (startIndex >= items.length) {
      print('startIndex $startIndex out of bounds, returning first page');
      return items.take(_itemsPerPage).toList();
    }

    return items.sublist(
        startIndex, endIndex > items.length ? items.length : endIndex);
  }


  void resetPagination() {
    print('Resetting pagination for $_currentTableType');
    _currentPage = 1;
    notifyListeners();
  }
}