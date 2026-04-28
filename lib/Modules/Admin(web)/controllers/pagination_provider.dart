import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../Customer Care (Web)/modalClass/activityModel.dart';
import '../../Sales Executive/models/EnquiryModel.dart';
import '../models/adminModels.dart';
import '../models/phoneOrderModel.dart';

class PaginationProvider extends ChangeNotifier {

  int _currentPage = 1;
  int _itemsPerPage = 10;
  String _currentTableType = 'Sales';
  set currentPage(int value) {
    _currentPage = value;
    notifyListeners();
  }
  int get currentPage => _currentPage;
  int get itemsPerPage => _itemsPerPage;
  String get currentTableType => _currentTableType;
  void nextPages(int totalPages) {
    print('NextPage called: currentPage=$_currentPage, totalPages=$totalPages');
    if (_currentPage < totalPages) {
      _currentPage++;
      print('Moving to page: $_currentPage');
      notifyListeners();
    } else {
      print('Already at last page');
    }
  }
  void setPage(int page, {int? totalItems}) {
    print('Setting page to: $page, totalItems: $totalItems, itemsPerPage: $_itemsPerPage');
    if (totalItems != null) {
      final totalPages = (totalItems / _itemsPerPage).ceil();
      print('Total pages: $totalPages');
      _currentPage = page.clamp(1, totalPages);
    } else {
      _currentPage = page;
    }
    print('New currentPage: $_currentPage');
    notifyListeners();
    print('currentPage after notify: $_currentPage');
  }

  void nextPage(int totalItems) {
    final totalPages = (totalItems / _itemsPerPage).ceil();
    print('Next page called, currentPage: $_currentPage, totalPages: $totalPages, totalItems: $totalItems');
    if (_currentPage < totalPages) {
      _currentPage++;
      notifyListeners();
    } else {
      print('Already at last page');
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

  void setTableType(String tableType) {
    if (_currentTableType != tableType) {
      _currentTableType = tableType;
      _currentPage = 1;
      // notifyListeners();
    }
  }

  void adjustPageForEnquiries(List<AdminEnquiryModel> enquiries) {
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

  List<AdminEnquiryModel> getPaginatedEnquiries(List<AdminEnquiryModel> enquiries) {
    print('getPaginatedEnquiries: Current Page: $_currentPage, Items per Page: $_itemsPerPage, Enquiries Length: ${enquiries.length}');
    if (enquiries.isEmpty) {
      return [];
    }
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    if (startIndex >= enquiries.length) {
      print('startIndex ($startIndex) exceeds enquiries length, returning empty list');
      return   enquiries.take(_itemsPerPage).toList();
    }
    final endIndex = math.min(startIndex + _itemsPerPage, enquiries.length);
    // print('Slicing from startIndex: $startIndex to endIndex: $endIndex');
    return enquiries.sublist(startIndex, endIndex);
  }
  List<PhoneOrderModelAdmin> getPaginatedPhoneorders(List<PhoneOrderModelAdmin> phoneorders) {
    print('getPaginatedphoneorders: Current Page: $_currentPage, Items per Page: $_itemsPerPage, phoneorders Length: ${phoneorders.length}');
    if (phoneorders.isEmpty) {
      return [];
    }
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    if (startIndex >= phoneorders.length) {
      print('startIndex ($startIndex) exceeds enquiries length, returning empty list');
      return   phoneorders.take(_itemsPerPage).toList();
    }
    final endIndex = math.min(startIndex + _itemsPerPage, phoneorders.length);
    // print('Slicing from startIndex: $startIndex to endIndex: $endIndex');
    return phoneorders.sublist(startIndex, endIndex);
  }
  List<CustomerDetails> getPaginatedCustomers(List<CustomerDetails> customers) {
    print('getPaginatedEnquiries: Current Page: $_currentPage, Items per Page: $_itemsPerPage, Enquiries Length: ${customers.length}');

    if (customers.isEmpty) {
      return [];
    }

    final startIndex = (_currentPage - 1) * _itemsPerPage;
    if (startIndex >= customers.length) {
      return customers.take(_itemsPerPage).toList();
    }

    final endIndex = math.min(startIndex + _itemsPerPage, customers.length);
    return customers.sublist(startIndex, endIndex);
  }
  List<ActivityModel> getPaginatedPendingtasks(List<ActivityModel> pendingreq) {
    print('getPaginatedPendingtasks: Current Page: $_currentPage, Items per Page: $_itemsPerPage, Enquiries Length: ${pendingreq.length}');
    if (pendingreq.isEmpty) {
      return [];
    }
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    if (startIndex >= pendingreq.length) {
      print('startIndex ($startIndex) exceeds enquiries length, returning empty list');
      return   pendingreq.take(_itemsPerPage).toList();
    }
    final endIndex = math.min(startIndex + _itemsPerPage, pendingreq.length);
    // print('Slicing from startIndex: $startIndex to endIndex: $endIndex');
    return pendingreq.sublist(startIndex, endIndex);
  }
  List<FOCCModelAdmin> getPaginatedPendingFOC(List<FOCCModelAdmin> focrequests) {
    print('getPaginatedEnquiries: Current Page: $_currentPage, Items per Page: $_itemsPerPage, Enquiries Length: ${focrequests.length}');
    if (focrequests.isEmpty) {
      return [];
    }
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    if (startIndex >= focrequests.length) {
      print('startIndex ($startIndex) exceeds enquiries length, returning empty list');
      return   focrequests.take(_itemsPerPage).toList();
    }
    final endIndex = math.min(startIndex + _itemsPerPage, focrequests.length);
    // print('Slicing from startIndex: $startIndex to endIndex: $endIndex');
    return focrequests.sublist(startIndex, endIndex);
  }
  List<FOCCModelAdmin> getPaginatedApprovedFOC(List<FOCCModelAdmin> focapprovedrequests) {
    print('getPaginatedEnquiries: Current Page: $_currentPage, Items per Page: $_itemsPerPage, Enquiries Length: ${focapprovedrequests.length}');
    if (focapprovedrequests.isEmpty) {
      return [];
    }
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    if (startIndex >= focapprovedrequests.length) {
      print('startIndex ($startIndex) exceeds enquiries length, returning empty list');
      return   focapprovedrequests.take(_itemsPerPage).toList();
    }
    final endIndex = math.min(startIndex + _itemsPerPage, focapprovedrequests.length);
    // print('Slicing from startIndex: $startIndex to endIndex: $endIndex');
    return focapprovedrequests.sublist(startIndex, endIndex);
  }
  List<LocationsModel> getPaginatedLocation(List<LocationsModel> filteredLocationsModelList) {
    // print('getPaginatedLocations: Current Page: $_currentPage, Items per Page: $_itemsPerPage, Locations Length: ${filteredLocationsModelList.length}');
    if (filteredLocationsModelList.isEmpty) {
      return [];
    }
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    if (startIndex >= filteredLocationsModelList.length) {
      print('startIndex ($startIndex) exceeds locationsss length, returning empty list');
      return   filteredLocationsModelList.take(_itemsPerPage).toList();
    }
    final endIndex = math.min(startIndex + _itemsPerPage, filteredLocationsModelList.length);
    // print('Slicing from startIndex: $startIndex to endIndex: $endIndex');
    return filteredLocationsModelList.sublist(startIndex, endIndex);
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
  int getTotalPages(int totalItems) {
    return (totalItems / _itemsPerPage).ceil();
  }


  List<T> getPaginatedStaffList<T>(List<T> fullList) {
    if (fullList.isEmpty) return [];

    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = (_currentPage * _itemsPerPage).clamp(0, fullList.length);

    if (startIndex >= fullList.length) {
      // If current page is beyond available data, reset to last valid page
      final totalPages = getTotalPages(fullList.length);
      _currentPage = totalPages > 0 ? totalPages : 1;
      final newStartIndex = (_currentPage - 1) * _itemsPerPage;
      final newEndIndex = (_currentPage * _itemsPerPage).clamp(0, fullList.length);
      return fullList.sublist(newStartIndex, newEndIndex);
    }

    return fullList.sublist(startIndex, endIndex);
  }




}
