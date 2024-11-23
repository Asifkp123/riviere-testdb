import 'package:flutter/material.dart';

class PaginationScreenController with ChangeNotifier {
  int _currentPage = 1; // Current page
  int _totalPages = 10; // Total number of pages

  // Getters
  int get currentPage => _currentPage;
  int get totalPages => _totalPages;

  // Method to go to a specific page
  void goToPage(int page) {
    _currentPage = page.clamp(1, _totalPages);
    notifyListeners(); // Notify listeners of state change
  }

  // Increment page
  void nextPage() {
    if (_currentPage < _totalPages) {
      _currentPage++;
      notifyListeners();
    }
  }

  // Decrement page
  void previousPage() {
    if (_currentPage > 1) {
      _currentPage--;
      notifyListeners();
    }
  }

  // Go to first page
  void firstPage() {
    goToPage(1);
  }

  // Go to last page
  void lastPage() {
    goToPage(_totalPages);
  }
}
