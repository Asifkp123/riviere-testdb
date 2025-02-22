import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SalesManagerMainProvider with ChangeNotifier{
  final FirebaseFirestore db = FirebaseFirestore.instance;


  // select building........ customer....
  String? selectedBuildingName;
  int? selectedIndex;
  TextEditingController buildingNameController = TextEditingController();

  void setBuildingName(String name, int index) {
    selectedBuildingName = name;
    selectedIndex = index;
    buildingNameController.text = name;
    notifyListeners();
  }

}