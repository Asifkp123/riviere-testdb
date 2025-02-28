import 'package:ant_design_flutter/ant_design_flutter.dart';

class SalesManProvider extends ChangeNotifier{
  String selectedCategory = "Customers";

  categorySelection(String category){
    selectedCategory=category;
    notifyListeners();
  }


}