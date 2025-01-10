

import 'package:ant_design_flutter/ant_design_flutter.dart';

class CustomerController extends ChangeNotifier{


  // Bottom Navigation Bar For CustomerApp
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void updatedIndexForCustomerAppBottomBar(int index){
    _currentIndex = index;
    notifyListeners();
  }

  //for increment and decrement for operations

  int _quantity = 1;

  int get quantity => _quantity;

  void increment() {
    _quantity++;
    notifyListeners();
  }

  void decrement() {
    if (_quantity > 1) {
      _quantity--;
      notifyListeners();
    }
  }


  final List<int> _counts = List.generate(4, (index) => 1);

  List<int> get counts => _counts;

  void incrementCount(int index) {
    _counts[index]++;
    notifyListeners();
  }

  void decrementCount(int index) {
    if (_counts[index] > 0) {
      _counts[index]--;
      notifyListeners();
    }
  }

  bool isExpanded = false;

  void toggle() {
    isExpanded = !isExpanded;
    notifyListeners();
  }


  String _selectedtab = "All Orders";
  String get selectedTab => _selectedtab;

  void setSelectedTab(String category) {
    _selectedtab = category;
    notifyListeners();
  }



  int _selectedIndextab = 0; // Default: No subject selected
  int get selectedIndexTab => _selectedIndextab;

  void setSelectedIndexTab(int index) {
    _selectedIndextab = index;
    notifyListeners();
  }

  bool isExpandedprof = false;

  void toggleprof() {
    isExpandedprof = !isExpandedprof;
    notifyListeners();
  }

  // bool isExtraExpanded(int index) => _isExpandedList[index];
  // bool isCancelExpanded(int index) => _isExpandedList[index];
  // bool isLostExpanded(int index) => _isExpandedList[index];
  // bool isReturnExpanded(int index) => _isExpandedList[index];
  // List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items
  //
  // bool isExpanded(int index) => _isExpandedList[index];
  // void toggle(int index) {
  //   _isExpandedList[index] = !_isExpandedList[index];
  //   notifyListeners();
  // }

//service agreement tabs
  String _selectedCustomerAppCategory = "New";
  String get selectedCustomerAppCategory => _selectedCustomerAppCategory;

  // service and pending change for previous complainPage

  // Maintain the status of each complaint (initially all are 'Pending')
  List<String> complaintStatus = List.generate(4, (_) => "Pending");

  // Function to change the status to 'Serviced' and notify listeners
  void changeStatusToServiced(int index) {
    complaintStatus[index] = "Serviced";
    notifyListeners();  // Notify all listeners (widgets) to rebuild
  }


}