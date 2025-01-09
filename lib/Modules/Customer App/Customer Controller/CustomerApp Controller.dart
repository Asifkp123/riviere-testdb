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


}