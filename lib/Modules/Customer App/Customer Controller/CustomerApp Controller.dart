import 'package:ant_design_flutter/ant_design_flutter.dart';

class CustomerController extends ChangeNotifier{

  // Bottom Navigation Bar For CustomerApp
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void updatedIndexForCustomerAppBottomBar(int index){
    _currentIndex = index;
    notifyListeners();
  }

  //service agreement tabs
  String _selectedSalesMenCategory = "New";
  String get selectedSalesMenCategory => _selectedSalesMenCategory;


  bool isExtraExpanded(int index) => _isExpandedList[index];
  bool isCancelExpanded(int index) => _isExpandedList[index];
  bool isLostExpanded(int index) => _isExpandedList[index];
  bool isReturnExpanded(int index) => _isExpandedList[index];
  List<bool> _isExpandedList = List.filled(5, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];
  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }
}