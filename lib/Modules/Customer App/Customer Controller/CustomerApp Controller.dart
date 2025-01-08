import 'package:ant_design_flutter/ant_design_flutter.dart';

class CustomerController extends ChangeNotifier{

  // Bottom Navigation Bar For CustomerApp
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void updatedIndexForCustomerAppBottomBar(int index){
    _currentIndex = index;
    notifyListeners();
  }


}