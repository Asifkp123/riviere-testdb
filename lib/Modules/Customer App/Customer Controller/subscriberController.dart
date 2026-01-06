import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';

class SubscriberProvider extends ChangeNotifier {
  /// date picker for mark vacation

  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;

  DateTime? get selectedFromDate => _selectedFromDate;
  DateTime? get selectedToDate => _selectedToDate;

  String get formattedSelectedFromDate => _selectedFromDate != null
      ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
      : "From Date";

  String get formattedSelectedToDate => _selectedToDate != null
      ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
      : "To Date";

  Future<void> selectFromDate(BuildContext context) async {
    DateTime today = DateTime.now();
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? today,
      firstDate: today,
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedFromDate = pickedDate;
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    DateTime tomorrow = DateTime.now().add(const Duration(days: 1));
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedToDate ?? tomorrow,
      firstDate: tomorrow,
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedToDate = pickedDate;
      notifyListeners();
    }
  }


  ///for  vacation withdrawal instruction

  int? _selectedIndex;

  int? get selectedIndex => _selectedIndex;

  void selectIndex(int index) {
    _selectedIndex = index;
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

  // Bottom Navigation Bar For SubscriberApp
  int _subscriberCurrentIndex = 0;
  int get subscriberCurrentIndex => _subscriberCurrentIndex;

  void updateSubscriberAppBottomBarIndex(int index) {
    _subscriberCurrentIndex = index;
    notifyListeners();
  }

  // SubScriberApp home screen coupon expiry change container

  int numberForSub = 25;
  void updateNumber(int newValue) {
    numberForSub = newValue;
    notifyListeners();
  }

  /// for cart gif to go to cart

  String _buttonText = 'Add to Cart';

  String get buttonText => _buttonText;

  void updateButtonText(String newText) {
    _buttonText = newText;
    notifyListeners();
  }
}
