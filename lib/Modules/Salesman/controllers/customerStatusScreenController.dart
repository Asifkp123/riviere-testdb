import 'package:flutter/widgets.dart';

class CustomerStatusScreenController with ChangeNotifier{
   bool _showSpecialOrderSection = false;

  bool get showSpecialOrderSection => _showSpecialOrderSection;

  void toggleSpecialOrderSection() {
    _showSpecialOrderSection = !_showSpecialOrderSection;
    notifyListeners();
  }

  void showSection() {
    _showSpecialOrderSection = true;
    notifyListeners();
  }

  void hideSection() {
    _showSpecialOrderSection = false;
    notifyListeners();
  }



    bool _showShortageOrderSection = false;

  bool get showShortageOrderSection => _showShortageOrderSection;

  void showShortageSection() {
    _showShortageOrderSection = true;
    notifyListeners();
  }

  void hideShortageSection() {
    _showShortageOrderSection = false;
    notifyListeners();
  }


  ///for customer

   String selectedCategory = "Customers";
   String selectedContainer = "";
   TextEditingController searchController = TextEditingController();

   void onCategorySelected(String category) {
     selectedCategory = category;
     notifyListeners();
   }

   void onContainerSelected(String container) {
     selectedContainer = container;
     notifyListeners();
   }

   void clearContainer() {
     selectedContainer = "";
     searchController.clear();
     notifyListeners();
   }



   TextEditingController carton220mlController = TextEditingController();
   TextEditingController pcs330mlController = TextEditingController();
   TextEditingController pcs500mlController = TextEditingController();
   TextEditingController pcs1_5LtrController = TextEditingController();
   TextEditingController hotCoolDispenserController = TextEditingController();
   TextEditingController bottleRakController = TextEditingController();
   TextEditingController miniWaterDispenserController = TextEditingController();
   TextEditingController fiveGallonBottleController = TextEditingController();
   TextEditingController manualPumpController = TextEditingController();
   TextEditingController tissue150DoublePlyController = TextEditingController();
   List<Map<String, dynamic>> submittedOrders = [];

   // void addOrder(String name, int count) {
   //   // Check if the order already exists, update the count if it does
   //   final existingOrder = submittedOrders.firstWhere(
   //         (order) => order['name'] == name,
   //     orElse: () => {}, // Return an empty map instead of null
   //   );
   //
   //   if (existingOrder.isNotEmpty) {
   //     existingOrder['count'] += count;
   //   } else {
   //     submittedOrders.add({'name': name, 'count': count});
   //   }
   //   notifyListeners();
   // }
   void addOrder(String name, int count) {
     final newOrder = {"name": name, "count": count.toString()};
     submittedOrders.add(newOrder);
     notifyListeners();
   }
   bool isOrderSubmitted = false;
   void setOrderSubmitted(bool value) {
     isOrderSubmitted = value;
     notifyListeners();
   }
}